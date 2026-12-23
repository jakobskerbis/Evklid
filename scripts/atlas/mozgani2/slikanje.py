"""Možgani 2: barva, drobni relief in hrapavost po točkah površine (mm MNI). Skorja: roza-bež krone, temnejše brazde in
drobne žilice; rez: barva iz posnetka 7T 0,1 mm (siva snov roza-siva, bela snov kremasta) z drobnim reliefom."""
import os, numpy as np
from scipy.ndimage import gaussian_filter as gf, grey_closing
from orodja import *
from mreza import nalozi, TU
from telo import vir_kabla

_s = nalozi("oko2_sum", os.path.join(TU, "..", "oko2", "sum.py")); sum3, SUM = _s.sum3, _s.SUM
mix = lambda C, B, w: C + (np.asarray(B, float) - C) * np.broadcast_to(np.clip(w, 0, 1), (len(C),))[:, None]
# (del): raven bele in sive snovi na posnetku (uint8, ×5)
RAVNI = dict(mali=(104, 182), deblo=(66, 128), zuljevo=(128, 235), talamus=(105, 205), hipotalamus=(85, 190), krizisce=(80, 200))
BELA, SIVA = np.array([0.93, 0.875, 0.795]), np.array([0.70, 0.485, 0.425])


def rez_barva(m, P, dl):
    M = np.load(f"{m}/pas100.npy", mmap_mode="r"); q = np.load(f"{m}/pas100-meta.npz"); o = q["A"][:, 3] + [0.1 * int(q["i0"]), 0, 0]; Q, s = vir_kabla(P); lo = np.maximum(((Q.min(0) - o) / 0.1).astype(int) - 12, 0); hi = np.minimum(((Q.max(0) - o) / 0.1).astype(int) + 13, M.shape[::-1])
    D = np.asarray(M[lo[2] : hi[2], lo[1] : hi[1], lo[0] : hi[0]]); f = Raster(D, o + 0.1 * lo, 0.1); I = f(Q) * 0.6 + 0.2 * (f(Q + [0.12, 0, 0]) + f(Q - [0.12, 0, 0]))  # drobna debelina rezine: manj šuma
    g = Raster(gf(D.astype(np.float32), [5, 5, 2]).astype(np.float32), f.o, 0.1)(Q); g2 = Raster(gf(D.astype(np.float32), [22, 22, 4]).astype(np.float32), f.o, 0.1)(Q); a = np.array([RAVNI.get(x, (105, 200))[0] for x in dl], float); b = np.array([RAVNI.get(x, (105, 200))[1] for x in dl], float)
    t = np.clip((I - a) / (b - a), -0.15, 1.15); r = np.clip((I - g) / (b - a), -0.4, 0.4); C = BELA + (SIVA - BELA) * np.clip(t + 0.45 * r, -0.1, 1.15)[:, None]
    s8 = sum3(SUM, P, 1.6, 3); C *= (1 + 0.05 * (s8 - 0.5))[:, None]; pot = gl(62, 42, I) * gl(0.5, 0.0, s) * (dl != "zuljevo"); C = mix(C, (0.36, 0.17, 0.15), 0.85 * pot); tanek = (dl == "zuljevo") & (I < 90); C[tanek] = mix(C[tanek], (0.86, 0.76, 0.68), 1.0)
    return C, 0.05 * (1 - np.clip(t, 0, 1)) - 0.10 * pot + 0.05 * -r, I


def slikaj(m, P, N, tk, dl, leva, B, naprava):
    n = len(P); C = np.zeros((n, 3)); h = np.zeros(n); R = np.full(n, 0.5); ao = np.ones(n); s1 = sum3(SUM, P, 0.5, 3); s3 = sum3(SUM, P, 2.2, 3); s12 = sum3(SUM, P, 12.0, 3); vz_ = np.load(f"{m}/polja-a.npz"); I = Raster(np.load(f"{m}/i200.npy", mmap_mode="r"), vz_["o"], float(vz_["h"]))
    kr, br = gl(0.52, 0.36, B[:, 1]), gl(0.58, 0.86, B[:, 1]); g0 = gl(0.55, 0.80, B[:, 0])  # krona vijuge, brazda, ozka špranja
    q = tk == "skorja"
    if q.any():
        c = np.tile([0.80, 0.585, 0.525], (q.sum(), 1)); c = mix(c, (0.87, 0.695, 0.63), 0.75 * kr[q]); c = mix(c, (0.62, 0.36, 0.32), 0.75 * br[q]); c = mix(c, (0.40, 0.17, 0.15), 0.6 * br[q] * g0[q]); c *= (1 + 0.10 * (s3[q] - 0.5) + 0.12 * (s12[q] - 0.5) + 0.05 * (s1[q] - 0.5))[:, None]; C[q] = c; h[q] = 0.03 * (s1[q] - 0.5); R[q] = 0.46 + 0.10 * (s3[q] - 0.5)
    q = tk == "mali"
    if q.any():
        # špranje med foliji: temna črta v sivi skorji 0,5 mm pod ploskvijo (dotikajoči se foliji)
        Pq, Nq = P[q], N[q]; a = I(Pq - 0.5 * Nq); t1 = e(np.cross(Nq, [1.0, 0.05, 0.02])); ob = np.maximum.reduce([I(Pq - 0.5 * Nq + d * t1) for d in (-0.8, -0.5, 0.5, 0.8)]); v = np.clip((ob - a) / np.maximum(ob, 60), 0, 1); f = gl(0.03, 0.20, v)
        c = np.tile([0.76, 0.525, 0.46], (q.sum(), 1)); c = mix(c, (0.83, 0.63, 0.56), 0.6 * kr[q]); c = mix(c, (0.44, 0.21, 0.185), np.maximum(0.75 * f, 0.8 * np.maximum(br[q], g0[q]))); c *= (1 + 0.10 * (s3[q] - 0.5) + 0.10 * (s12[q] - 0.5))[:, None]; C[q] = c; h[q] = -0.10 * f; R[q] = 0.5; ao[q] = 1 - 0.35 * f
    q = tk == "deblo"
    if q.any():
        Q, s = vir_kabla(P[q]); a = I(Q - 0.8 * N[q]); vl = sum3(SUM, P[q] * [1, 1, 0.12], 0.5, 3); c = np.tile([0.855, 0.735, 0.645], (q.sum(), 1)); c = mix(c, (0.92, 0.845, 0.765), 0.6 * gl(100, 70, a)); c = mix(c, (0.74, 0.55, 0.48), 0.5 * gl(100, 150, a) * gl(1, 0, s)); c = mix(c, (0.52, 0.31, 0.27), 0.75 * br[q]); c *= (1 + 0.08 * (vl - 0.5) + 0.10 * (s3[q] - 0.5))[:, None]; C[q] = c; h[q] = 0.05 * (vl - 0.5); R[q] = 0.48
    q = tk == "bela"
    if q.any(): c = np.tile([0.90, 0.825, 0.74], (q.sum(), 1)); c = mix(c, (0.58, 0.36, 0.31), 0.75 * br[q]); c *= (1 + 0.08 * (s3[q] - 0.5))[:, None]; C[q] = c; R[q] = 0.45
    q = tk == "medmozgani"
    if q.any():
        a = I(P[q] - 0.6 * N[q]); c = np.tile([0.80, 0.625, 0.56], (q.sum(), 1)); c = mix(c, (0.89, 0.79, 0.70), 0.6 * gl(150, 100, a)); c = mix(c, (0.55, 0.33, 0.29), 0.7 * br[q]); c *= (1 + 0.10 * (s3[q] - 0.5) + 0.05 * (s1[q] - 0.5))[:, None]; C[q] = c; R[q] = 0.45
    q = tk == "rez"
    if q.any(): C[q], h[q], _ = rez_barva(m, P[q], dl[q]); R[q] = 0.55
    if os.path.exists(f"{m}/zile.npz") and not os.environ.get("BREZ_ZIL"): import zile; zile.narisi(m, P, tk, leva, C, h, R, naprava)
    return np.clip(C, 0, 1), h, np.clip(R, 0.08, 1), ao
