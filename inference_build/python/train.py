"""Train CNN and SNN for raw / FIR / IIR inputs, quantise, verify the integer references.

    python train.py                          # all 6 configurations, test user = igor (the deployed models)
    python train.py --model cnn --cond iir
    python train.py --louo                   # leave-one-user-out table (4 folds x 6 configs), metrics only
    python train.py --snn-theta-study iir    # SNN encoder threshold vs accuracy / spike activity

Outputs (results/):
    models/<model>_<cond>.pt          trained weights (float + quantisation fractions)
    models/<model>_<cond>_int.npz     integer parameters (what the hardware runs)
    metrics/<model>_<cond>.json       val/test accuracy, per-class precision/recall, confusion matrix,
                                      SNN spike activity, quantised-torch vs integer-reference agreement
"""
import argparse
import json
import time

import numpy as np
import torch
import torch.nn.functional as F

import data
import models

RES = data.IB / "results"
ROT_DEG = 45.0          # max random rotation (training augmentation)
GAIN = 0.4              # random amplitude gain 0.6 .. 1.4 (people move with different energy)


def to_t(Q):
    return torch.from_numpy(Q.transpose(0, 2, 1).astype(np.float32))     # [n, 6, 256]


def random_rotations(n, rng, max_deg):
    ax = rng.normal(size=(n, 3))
    ax /= np.linalg.norm(ax, axis=1, keepdims=True)
    th = np.deg2rad(rng.uniform(-max_deg, max_deg, n))
    K = np.zeros((n, 3, 3))
    K[:, 0, 1], K[:, 0, 2], K[:, 1, 2] = -ax[:, 2], ax[:, 1], -ax[:, 0]
    K = K - K.transpose(0, 2, 1)
    s, c = np.sin(th)[:, None, None], np.cos(th)[:, None, None]
    return np.eye(3) + s * K + (1 - c) * K @ K


def prep(W, norm, rng=None, aug=False):
    """int16 windows -> int8 model input (torch, [n, 6, 256]). With aug: random rotation + gain first."""
    if not aug:
        return to_t(data.normalise(W, norm))
    w = W.astype(np.float64)
    R = random_rotations(len(w), rng, ROT_DEG)
    w[..., :3] = np.einsum("nij,ntj->nti", R, w[..., :3])
    w[..., 3:] = np.einsum("nij,ntj->nti", R, w[..., 3:])
    w *= rng.uniform(1 - GAIN, 1 + GAIN, (len(w), 1, 1))
    return to_t(data.normalise(np.round(w).astype(np.int64), norm))


def run_epoch(model, W, y, norm, opt, rng, bs, aug):
    model.train()
    tot = 0.0
    idx = rng.permutation(len(y))
    for i in range(0, len(y), bs):
        b = idx[i:i + bs]
        out = model(prep(W[b], norm, rng, aug))
        loss = F.cross_entropy(out, torch.from_numpy(y[b]))
        opt.zero_grad()
        loss.backward()
        opt.step()
        tot += loss.item() * len(b)
    return tot / len(y)


@torch.no_grad()
def predict(model, X, spikes=None, bs=512):
    model.eval()
    out = []
    for i in range(0, len(X), bs):
        out.append(model(X[i:i + bs], spikes_in=spikes[i:i + bs]) if spikes is not None else model(X[i:i + bs]))
    return torch.cat(out).argmax(1).numpy()


def fit(model, Wtr, ytr, Xva, yva, norm, epochs, lr, bs, rng, aug, sp_va=None, tag=""):
    opt = torch.optim.Adam(model.parameters(), lr=lr, weight_decay=1e-4)
    sched = torch.optim.lr_scheduler.CosineAnnealingLR(opt, epochs)
    best, best_state = -1, None
    for ep in range(epochs):
        t0 = time.time()
        loss = run_epoch(model, Wtr, ytr, norm, opt, rng, bs, aug)
        sched.step()
        acc = (predict(model, Xva, sp_va) == yva).mean()
        if acc >= best:
            best, best_state = acc, {k: v.clone() for k, v in model.state_dict().items()}
        print(f"  {tag} ep {ep:2d} loss {loss:.3f} val {acc:.3f} ({time.time() - t0:.1f}s)", flush=True)
    model.load_state_dict(best_state)
    return best


def metrics(y, p):
    k = models.N_CLASSES
    cm = np.zeros((k, k), int)
    for a, b in zip(y, p):
        cm[a, b] += 1
    prec = [float(cm[i, i] / max(cm[:, i].sum(), 1)) for i in range(k)]
    rec = [float(cm[i, i] / max(cm[i].sum(), 1)) for i in range(k)]
    return dict(accuracy=float((y == p).mean()), n=int(len(y)), precision=prec, recall=rec,
                macro_f1=float(np.mean([2 * a * b / max(a + b, 1e-9) for a, b in zip(prec, rec)])),
                confusion=cm.tolist(), classes=data.CLASSES)


def recording_vote(rid, p):
    out = {}
    for r in np.unique(rid):
        out[int(r)] = int(np.bincount(p[rid == r], minlength=models.N_CLASSES).argmax())
    return out


def train_model(kind, cond, sets, norm, seed=0, aug=True, **kw):
    torch.manual_seed(seed)
    rng = np.random.default_rng(seed)
    (Wtr, ytr, _), (Wva, yva, _) = sets["train"], sets["val"]
    Xva = prep(Wva, norm)
    if kind == "cnn":
        m = models.CNN()
        ep, qep = kw.get("epochs", 40), kw.get("qat_epochs", 12)
        fit(m, Wtr, ytr, Xva, yva, norm, ep, 2e-3, 128, rng, aug, tag=f"cnn/{cond} float")
        m.calibrate(prep(Wtr[:2048], norm))
        fit(m, Wtr, ytr, Xva, yva, norm, qep, 3e-4, 128, rng, aug, tag=f"cnn/{cond} qat")
    else:
        m = models.SNN(**{k: v for k, v in kw.items() if k in ("hidden", "theta", "dec", "l1", "l2", "rec")})
        ep, qep = kw.get("epochs", 30), kw.get("qat_epochs", 10)
        sp_va = m.encode(Xva)
        fit(m, Wtr, ytr, Xva, yva, norm, ep, 5e-3, 128, rng, aug, sp_va, tag=f"snn/{cond} float")
        m.calibrate()
        fit(m, Wtr, ytr, Xva, yva, norm, qep, 1e-3, 128, rng, aug, sp_va, tag=f"snn/{cond} qat")
    return m


def evaluate(kind, m, sets, norm, cond, parts=("val", "test")):
    p_int = m.export()
    res = {"model": kind, "cond": cond}
    for part in parts:
        W, y, rid = sets[part]
        Q = data.normalise(W, norm)
        Xt = to_t(Q)
        p_q = predict(m, Xt, m.encode(Xt) if kind == "snn" else None)
        t0 = time.time()
        if kind == "cnn":
            p_ref = np.array([models.cnn_int_ref(p_int, x.T).argmax() for x in Q])
            act = None
        else:
            outs = [models.snn_int_ref(p_int, x.T) for x in Q]
            p_ref = np.array([o[0].argmax() for o in outs])
            steps = 256 // p_int["dec"]
            act = dict(input_spikes_mean=float(np.mean([o[1] for o in outs])),
                       hidden_spikes_mean=float(np.mean([o[2] for o in outs])),
                       input_rate=float(np.mean([o[1] for o in outs]) / (12 * steps)),
                       hidden_rate=float(np.mean([o[2] for o in outs]) / (p_int["hidden"] * steps)))
        res[part] = metrics(y, p_ref)
        res[part]["torch_vs_int_agreement"] = float((p_q == p_ref).mean())
        res[part]["int_ref_seconds_per_window"] = (time.time() - t0) / len(Q)
        votes = recording_vote(rid, p_ref)
        lab = {int(r): int(y[rid == r][0]) for r in np.unique(rid)}
        res[part]["recording_vote_accuracy"] = float(np.mean([votes[r] == lab[r] for r in votes]))
        if act:
            res[part]["activity"] = act
    return res, p_int


def save(kind, cond, m, res, p_int, suffix=""):
    (RES / "models").mkdir(parents=True, exist_ok=True)
    (RES / "metrics").mkdir(parents=True, exist_ok=True)
    torch.save({"state": m.state_dict(), "q": m.q}, RES / "models" / f"{kind}_{cond}{suffix}.pt")
    flat = {}
    if kind == "cnn":
        for i, L in enumerate(p_int["layers"]):
            flat[f"w{i}"], flat[f"b{i}"], flat[f"s{i}"] = L["w"], L["b"], np.int32(L["shift"])
        flat["fc_w"], flat["fc_b"] = p_int["fc_w"], p_int["fc_b"]
    else:
        flat = {k: np.asarray(v) for k, v in p_int.items()}
    np.savez(RES / "models" / f"{kind}_{cond}{suffix}_int.npz", **flat)
    (RES / "metrics" / f"{kind}_{cond}{suffix}.json").write_text(json.dumps(res, indent=1))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--model", choices=["cnn", "snn", "both"], default="both")
    ap.add_argument("--cond", choices=data.CONDITIONS + ["all"], default="all")
    ap.add_argument("--louo", action="store_true")
    ap.add_argument("--no-aug", action="store_true")
    ap.add_argument("--snn-theta-study", choices=data.CONDITIONS)
    ap.add_argument("--tag", default="")
    args = ap.parse_args()
    aug = not args.no_aug
    kinds = ["cnn", "snn"] if args.model == "both" else [args.model]
    conds = data.CONDITIONS if args.cond == "all" else [args.cond]

    if args.snn_theta_study:
        cond = args.snn_theta_study
        sets, norm = data.build(cond)
        rows = []
        for theta in (2, 4, 8, 16):
            m = train_model("snn", cond, sets, norm, aug=aug, theta=theta, epochs=20, qat_epochs=6)
            res, p_int = evaluate("snn", m, sets, norm, cond)
            rows.append(dict(theta=theta, val_acc=res["val"]["accuracy"], test_acc=res["test"]["accuracy"],
                             **res["test"]["activity"]))
            print(rows[-1], flush=True)
        (RES / "metrics").mkdir(parents=True, exist_ok=True)
        (RES / "metrics" / f"snn_theta_study_{cond}.json").write_text(json.dumps(rows, indent=1))
        return

    if args.louo:
        rows = []
        for user in data.USERS:
            for cond in conds:
                sets, norm = data.build(cond, test_user=user)
                for kind in kinds:
                    m = train_model(kind, cond, sets, norm, aug=aug)
                    res, _ = evaluate(kind, m, sets, norm, cond, parts=("test",))
                    rows.append(dict(user=user, cond=cond, model=kind, acc=res["test"]["accuracy"],
                                     f1=res["test"]["macro_f1"], vote=res["test"]["recording_vote_accuracy"]))
                    print("LOUO", rows[-1], flush=True)
        (RES / "metrics").mkdir(parents=True, exist_ok=True)
        (RES / "metrics" / f"louo{args.tag}.json").write_text(json.dumps(rows, indent=1))
        return

    for cond in conds:
        sets, norm = data.build(cond)
        for kind in kinds:
            t0 = time.time()
            m = train_model(kind, cond, sets, norm, aug=aug)
            res, p_int = evaluate(kind, m, sets, norm, cond)
            res["norm"] = norm
            res["train_seconds"] = time.time() - t0
            save(kind, cond, m, res, p_int, args.tag)
            print(f"== {kind}/{cond}: val {res['val']['accuracy']:.3f} test {res['test']['accuracy']:.3f} "
                  f"(vote {res['test']['recording_vote_accuracy']:.3f}) f1 {res['test']['macro_f1']:.3f} "
                  f"agreement {res['test']['torch_vs_int_agreement']:.3f}", flush=True)


if __name__ == "__main__":
    main()
