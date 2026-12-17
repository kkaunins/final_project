"""CNN and SNN: float training models with integer-exact quantised forward, plus numpy integer references.

Input to both models: one window, int8 [6 channels, 256 samples] (normalised, 32 units per sigma).

CNN (integer form, what hls/cnn implements)
  conv1  6->16, k5, stride 2, zero pad 2  -> 128   a = clamp((acc + 2^(s-1)) >> s, 0, 127)
  conv2 16->32, k5, stride 2, zero pad 2  ->  64
  conv3 32->32, k3, stride 2, zero pad 1  ->  32
  gap    g_c = (sum_t a3[c,t]) >> 5                (floor)
  fc    32->5   logits = b + W g                   argmax -> class
  int8 weights (power-of-two scale per layer), int32 bias and accumulators.

SNN (integer form, what hls/snn implements)
  decimate by DEC (take every DEC-th sample)       T = 256 / DEC time steps
  delta encoder per channel, threshold THETA (int8 units), one spike per polarity per step:
        d = x[t] - ref; d >= THETA -> pos spike, ref += THETA; d <= -THETA -> neg spike, ref -= THETA
        ref starts at x[0]                         12 input lines (6 pos, 6 neg)
  hidden 12->64 LIF: v = v - (v >> L1) + W1 s_in; spike if v >= TH1, then v -= TH1   (reset by subtraction)
  output 64->5 leaky integrators: u = u - (u >> L2) + W2 s_h;  score_k = sum_t u_k(t)  -> argmax
  int8 weights; membrane int32; TH1 = 2^f1 (threshold 1.0 in weight scale)
"""
import math

import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F

N_CLASSES = 5


def ste_round(x):
    return x + (torch.round(x) - x).detach()


def ste_floor(x):
    return x + (torch.floor(x) - x).detach()


def pow2_frac(maxabs, limit=127):
    """Largest f such that maxabs * 2^f <= limit."""
    return int(math.floor(math.log2(limit / max(maxabs, 1e-12))))


# =================================================================== CNN
CNN_LAYERS = [  # name, cin, cout, k, stride, pad
    ("conv1", 6, 16, 5, 2, 2),
    ("conv2", 16, 32, 5, 2, 2),
    ("conv3", 32, 32, 3, 2, 1),
]
X_FRAC = 5            # input: 32 units per sigma = 2^5


class CNN(nn.Module):
    def __init__(self):
        super().__init__()
        self.convs = nn.ModuleList([nn.Conv1d(ci, co, k, s, p) for _, ci, co, k, s, p in CNN_LAYERS])
        self.fc = nn.Linear(CNN_LAYERS[-1][2], N_CLASSES)
        self.q = None            # quantisation parameters once calibrated

    # ---- float forward (x in sigma units)
    def forward_float(self, x):
        for c in self.convs:
            x = F.relu(c(x))
        return self.fc(x.mean(-1))

    # ---- calibration: choose power-of-two fractions
    @torch.no_grad()
    def calibrate(self, x_int):
        x = x_int.float() / 2 ** X_FRAC
        q = {"w": [], "a": []}
        for c in self.convs:
            q["w"].append(pow2_frac(c.weight.abs().max().item()))
            x = F.relu(c(x))
            q["a"].append(pow2_frac(torch.quantile(x.flatten()[::7], 0.999).item()))
        q["w"].append(pow2_frac(self.fc.weight.abs().max().item()))
        self.q = q

    # ---- quantised forward, exact integer arithmetic carried in float (values < 2^24)
    def forward(self, x_int):
        if self.q is None:
            return self.forward_float(x_int.float() / 2 ** X_FRAC)
        a = x_int.float()                      # integer valued
        fx = X_FRAC
        for i, c in enumerate(self.convs):
            fw, fa = self.q["w"][i], self.q["a"][i]
            w = torch.clamp(ste_round(c.weight * 2 ** fw), -127, 127)
            b = ste_round(c.bias * 2 ** (fx + fw))
            acc = F.conv1d(a, w, b, c.stride, c.padding)
            s = fx + fw - fa
            a = torch.clamp(ste_floor((acc + 2 ** (s - 1)) / 2 ** s), 0, 127)
            fx = fa
        g = ste_floor(a.sum(-1) / 32)
        fw = self.q["w"][-1]
        w = torch.clamp(ste_round(self.fc.weight * 2 ** fw), -127, 127)
        b = ste_round(self.fc.bias * 2 ** (fx + fw))
        return (g @ w.t() + b) / 2 ** (fx + fw)

    @torch.no_grad()
    def export(self):
        """Integer parameters for numpy reference / HLS."""
        p = {"layers": []}
        fx = X_FRAC
        for i, (c, (name, ci, co, k, s, pad)) in enumerate(zip(self.convs, CNN_LAYERS)):
            fw, fa = self.q["w"][i], self.q["a"][i]
            p["layers"].append(dict(name=name, cin=ci, cout=co, k=k, stride=s, pad=pad,
                                    w=np.clip(np.round(c.weight.numpy() * 2 ** fw), -127, 127).astype(np.int8),
                                    b=np.round(c.bias.numpy() * 2 ** (fx + fw)).astype(np.int32),
                                    shift=fx + fw - fa))
            fx = fa
        fw = self.q["w"][-1]
        p["fc_w"] = np.clip(np.round(self.fc.weight.numpy() * 2 ** fw), -127, 127).astype(np.int8)
        p["fc_b"] = np.round(self.fc.bias.numpy() * 2 ** (fx + fw)).astype(np.int32)
        return p


def cnn_int_ref(p, x):
    """Numpy integer reference. x int8 [6, 256] -> int32 logits [5]."""
    a = x.astype(np.int64)
    for L in p["layers"]:
        cin, T = a.shape
        k, s, pad = L["k"], L["stride"], L["pad"]
        ap = np.pad(a, ((0, 0), (pad, pad)))
        Tout = (T + 2 * pad - k) // s + 1
        cols = np.stack([ap[:, t * s:t * s + k] for t in range(Tout)])          # [Tout, cin, k]
        acc = np.einsum("tck,ock->ot", cols, L["w"].astype(np.int64)) + L["b"][:, None]
        a = np.clip((acc + (1 << (L["shift"] - 1))) >> L["shift"], 0, 127)
    g = a.sum(-1) >> 5
    return (p["fc_w"].astype(np.int64) @ g + p["fc_b"]).astype(np.int64)


# =================================================================== SNN
class SpikeFn(torch.autograd.Function):
    @staticmethod
    def forward(ctx, v):
        ctx.save_for_backward(v)
        return (v >= 0).float()

    @staticmethod
    def backward(ctx, g):
        (v,) = ctx.saved_tensors
        return g / (1 + 10 * v.abs()) ** 2            # fast-sigmoid surrogate, slope 10


spike = SpikeFn.apply


def delta_encode(x, theta):
    """x int-valued [B, 6, T] -> spikes [B, 12, T] (pos then neg). Torch or numpy compatible logic."""
    B, C, T = x.shape
    ref = x[:, :, 0].clone()
    out = torch.zeros(B, 2 * C, T)
    for t in range(T):
        d = x[:, :, t] - ref
        pos = (d >= theta).float()
        neg = (d <= -theta).float()
        ref = ref + theta * pos - theta * neg
        out[:, :C, t] = pos
        out[:, C:, t] = neg
    return out


class SNN(nn.Module):
    def __init__(self, hidden=64, theta=4, dec=2, l1=3, l2=3, rec=True):
        super().__init__()
        self.hidden, self.theta, self.dec, self.l1, self.l2, self.rec = hidden, theta, dec, l1, l2, rec
        self.fc1 = nn.Linear(12, hidden, bias=False)
        self.fc2 = nn.Linear(hidden, N_CLASSES, bias=False)
        nn.init.uniform_(self.fc1.weight, 0, 0.6)        # start with activity
        if rec:
            self.fcr = nn.Linear(hidden, hidden, bias=False)
            nn.init.normal_(self.fcr.weight, 0, 0.05)
        # output bias, added to every output potential every step: with no spikes at all (board at
        # rest) the class with the largest bias wins instead of class 0
        self.b2 = nn.Parameter(torch.zeros(N_CLASSES))
        self.q = None

    def encode(self, x_int):
        return delta_encode(x_int[:, :, ::self.dec].float(), self.theta)

    def forward(self, x_int, spikes_in=None, return_activity=False):
        s_in = self.encode(x_int) if spikes_in is None else spikes_in
        B, _, T = s_in.shape
        b1, b2 = 1 - 2 ** -self.l1, 1 - 2 ** -self.l2
        w1, w2 = self.fc1.weight, self.fc2.weight
        wr = self.fcr.weight if self.rec else None
        if self.q is not None:          # fake-quantised weights, threshold stays 1.0 (= 2^f1 in integers)
            f1 = self.q["f1"]
            w1 = torch.clamp(ste_round(w1 * 2 ** f1), -127, 127) / 2 ** f1
            w2 = torch.clamp(ste_round(w2 * 2 ** self.q["f2"]), -127, 127) / 2 ** self.q["f2"]
            if self.rec:                # recurrent weights share the hidden-layer scale 2^f1
                wr = torch.clamp(ste_round(wr * 2 ** f1), -127, 127) / 2 ** f1
        v = torch.zeros(B, self.hidden)
        u = torch.zeros(B, N_CLASSES)
        s = torch.zeros(B, self.hidden)
        score = torch.zeros(B, N_CLASSES)
        n_hidden = torch.zeros(B)
        for t in range(T):
            if self.q is None:
                v = b1 * v
            else:                       # exactly the hardware leak: v_int - (v_int >> L1), v_int = v * 2^f1
                f1 = self.q["f1"]
                v = v - ste_floor(v * 2 ** (f1 - self.l1)) / 2 ** f1
            v = v + s_in[:, :, t] @ w1.t()
            if self.rec:
                v = v + s @ wr.t()      # spikes of the previous step
            s = spike(v - 1.0)
            v = v - s                        # reset by subtraction
            if self.q is None:
                u = b2 * u + s @ w2.t() + self.b2
            else:
                f2 = self.q["f2"]
                bq = torch.clamp(ste_round(self.b2 * 2 ** f2), -32767, 32767) / 2 ** f2
                u = u - ste_floor(u * 2 ** (f2 - self.l2)) / 2 ** f2 + s @ w2.t() + bq
            score = score + u
            n_hidden = n_hidden + s.sum(1)
        score = score / T
        if return_activity:
            return score, s_in.sum((1, 2)), n_hidden
        return score

    @torch.no_grad()
    def calibrate(self):
        m1 = self.fc1.weight.abs().max().item()
        if self.rec:
            m1 = max(m1, self.fcr.weight.abs().max().item())
        self.q = {"f1": pow2_frac(m1), "f2": pow2_frac(self.fc2.weight.abs().max().item())}

    @torch.no_grad()
    def export(self):
        f1, f2 = self.q["f1"], self.q["f2"]
        q8 = lambda w, f: np.clip(np.round(w.numpy() * 2 ** f), -127, 127).astype(np.int8)
        h = self.hidden
        return dict(hidden=h, theta=self.theta, dec=self.dec, l1=self.l1, l2=self.l2,
                    w1=q8(self.fc1.weight, f1), w2=q8(self.fc2.weight, f2),
                    wr=q8(self.fcr.weight, f1) if self.rec else np.zeros((h, h), np.int8),
                    b2=np.clip(np.round(self.b2.numpy() * 2 ** f2), -32767, 32767).astype(np.int32),
                    th1=int(2 ** f1), f1=f1, f2=f2)


def snn_int_ref(p, x):
    """Numpy integer reference. x int8 [6, 256] -> (scores int64 [5], input spikes, hidden spikes)."""
    xd = x[:, ::p["dec"]].astype(np.int64)
    C, T = xd.shape
    ref = xd[:, 0].copy()
    w1 = p["w1"].astype(np.int64)
    w2 = p["w2"].astype(np.int64)
    wr = p["wr"].astype(np.int64)
    b2 = np.asarray(p.get("b2", np.zeros(N_CLASSES)), dtype=np.int64)
    v = np.zeros(p["hidden"], np.int64)
    u = np.zeros(N_CLASSES, np.int64)
    s = np.zeros(p["hidden"], np.int64)
    score = np.zeros(N_CLASSES, np.int64)
    n_in = n_h = 0
    for t in range(T):
        d = xd[:, t] - ref
        pos = d >= p["theta"]
        neg = d <= -p["theta"]
        ref += p["theta"] * pos - p["theta"] * neg
        s_in = np.concatenate([pos, neg]).astype(np.int64)
        n_in += int(s_in.sum())
        v = v - (v >> p["l1"]) + w1 @ s_in + wr @ s
        s = (v >= p["th1"]).astype(np.int64)
        v -= s * p["th1"]
        n_h += int(s.sum())
        u = u - (u >> p["l2"]) + w2 @ s + b2
        score += u
    return score, n_in, n_h
