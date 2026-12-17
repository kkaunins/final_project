"""Serial link to the inference firmware: packet parser shared by replay_test.py and live_demo.py."""
import struct
import time

import serial

PORT = "COM6"
BAUD = 115200
SAMPLE, LIVE, REPLAY, ERROR, INFO = (0, 1, 2), 0x10, 0x11, 0x12, 0x13
LEN = {0: 22, 1: 22, 2: 22, LIVE: 82, REPLAY: 82, ERROR: 6, INFO: 10}


def parse_result(p):
    (pid, st, cc, sc, flags, tlc, tc, tls, ts, tcs, tss) = struct.unpack_from("<HBBBB6I", p, 3)
    cl = struct.unpack_from("<5i", p, 33)
    sl = struct.unpack_from("<5i", p, 53)
    nin, nh, tprep = struct.unpack_from("<HHI", p, 73)
    return dict(type=p[2], id=pid, set=st, cnn_cls=cc, snn_cls=sc, flags=flags, t_load_cnn=tlc, t_cnn=tc,
                t_load_snn=tls, t_snn=ts, t_cnn_sw=tcs, t_snn_sw=tss, cnn_logits=list(cl), snn_scores=list(sl),
                n_in=nin, n_hid=nh, t_prep=tprep)


def parse_sample(p):
    seq, ts = struct.unpack_from("<HI", p, 3)
    return dict(type=p[2], seq=seq, ts=ts, x=list(struct.unpack_from("<6h", p, 9)))


class Board:
    def __init__(self, port=PORT, baud=BAUD, timeout=0.05):
        self.s = serial.Serial(port, baud, timeout=timeout)
        self.buf = bytearray()
        self.text = []                      # "[fw] ..." lines seen between packets

    def close(self):
        self.s.close()

    def send(self, b):
        self.s.write(bytes(b))

    def packets(self):
        """Yield parsed packets available now (non-blocking-ish)."""
        self.buf += self.s.read(max(1, self.s.in_waiting))
        while True:
            i = self.buf.find(b"\xA5\x5A")
            if i < 0:
                if len(self.buf) > 1:
                    self._text(self.buf[:-1]); del self.buf[:-1]
                return
            if i > 0:
                self._text(self.buf[:i]); del self.buf[:i]
            if len(self.buf) < 3:
                return
            n = LEN.get(self.buf[2])
            if n is None:
                del self.buf[:2]; continue
            if len(self.buf) < n:
                return
            p = bytes(self.buf[:n])
            if sum(p[2:n - 1]) & 0xFF != p[n - 1]:
                del self.buf[:2]; continue
            del self.buf[:n]
            t = p[2]
            if t in SAMPLE:
                yield parse_sample(p)
            elif t in (LIVE, REPLAY):
                yield parse_result(p)
            elif t == ERROR:
                yield dict(type=ERROR, id=struct.unpack_from("<H", p, 3)[0])
            elif t == INFO:
                cps, st, vb = struct.unpack_from("<IBB", p, 3)
                yield dict(type=INFO, cps=cps, set=st, verbose=vb)

    def _text(self, b):
        s = b.decode("ascii", "replace")
        for line in s.splitlines():
            if line.strip():
                self.text.append(line.strip())

    def wait_for(self, pred, timeout):
        t0 = time.time()
        while time.time() - t0 < timeout:
            for p in self.packets():
                if pred(p):
                    return p
        return None

    def info(self, timeout=2.0):
        self.send(b"I")
        return self.wait_for(lambda p: p["type"] == INFO, timeout)
