"""Možgani 2, korak 2: tkivo iz MRI 0,2 mm. Tekočina teče od zunaj po pravi tekočini in po laseh tankih špranjah (dotikajoči se
vijugi, foliji), zato ostanejo beli listi folijev in bela snov polni. Izhod: polja-a.npz (raster 0,2 mm, uint8 zasedenost).
Raba: python polja.py <mapa>"""
import sys, time, numpy as np
from scipy.ndimage import maximum_filter, minimum_filter, gaussian_filter as gf, zoom, label
from orodja import *

OBSEG = [(-76.0, 76.0), (-108.0, 76.0), (-70.0, 84.0)]  # x, y, z (mm) možganov brez posode
POD = 130  # prazne rezine pod posnetkom (prostor za nadaljevanje hrbtenjače)


def vzporedno(f, D, osi=0, n=4, rob=8):
    """Filter po blokih vzdolž z v nitih (scipy sprosti GIL)."""
    from concurrent.futures import ThreadPoolExecutor
    m = np.linspace(0, D.shape[0], 9).astype(int); O = [None] * 8
    def g(i): a, b = m[i], m[i + 1]; a0, b0 = max(0, a - rob), min(D.shape[0], b + rob); O[i] = f(D[a0:b0])[a - a0 : b - a0]
    with ThreadPoolExecutor(n) as p: list(p.map(g, range(8)))
    return np.concatenate(O)


def main(m):
    t = time.time(); A = np.load(f"{m}/v200-A.npy"); M = np.load(f"{m}/v200.npy", mmap_mode="r"); h = 0.2; i = [[int(round((q - A[c, 3]) / h)) for q in OBSEG[c]] for c in range(3)]
    I = np.asarray(M[i[2][0] : i[2][1], i[1][0] : i[1][1], i[0][0] : i[0][1]]); o = np.array([A[c, 3] + h * i[c][0] for c in range(3)]); I = np.concatenate([np.zeros((POD, *I.shape[1:]), np.uint8), I]); o[2] -= POD * h; print("raster", I.shape, o, round(time.time() - t), "s", flush=True)
    G = vzporedno(lambda X: gf(X, 0.6), I)
    # krajevna raven tkiva (najsvetlejše v 2,4 mm, zglajeno): prag tekočine 0,45 × raven, vsaj 55 (posoda ≈ 45, most ≈ 80)
    g4 = G[::4, ::4, ::4]; r = gf(maximum_filter(g4, 7).astype(np.float32), 2.0); prag = np.clip(0.45 * r, 55, 110)
    prag = np.repeat(np.repeat(np.repeat(prag, 4, 0), 4, 1), 4, 2)[: I.shape[0], : I.shape[1], : I.shape[2]].astype(np.uint8)
    if prag.shape != I.shape: prag = np.pad(prag, [(0, a - b) for a, b in zip(I.shape, prag.shape)], mode="edge")
    tek = G < prag; print("prag", round(time.time() - t), "s", flush=True)
    # špranje: temna črta, ožja od ≈ 0,8 mm (zaprtje − slika)
    C = vzporedno(lambda X: minimum_filter(maximum_filter(X, 5), 5), G); sp = (C.astype(np.int16) - G) * 100 > 9 * C.astype(np.int16); del C; print("špranje", round(time.time() - t), "s", flush=True)
    # mali možgani: temne črte so beli listi v sredini folijev, ne špranje (te vreže foliji.py)
    r_ = np.load(f"{m}/reznji.npz"); P6 = gf(r_["P"][6].astype(np.float32), 0.8) > 90; j = [np.clip(((o[c] + h * np.arange(I.shape[2 - c]) - r_["o"][c]) / r_["h"]).round().astype(int), 0, P6.shape[2 - c] - 1) for c in range(3)]
    for a in range(I.shape[0]): sp[a] &= ~P6[j[2][a]][np.ix_(j[1], j[0])]
    zunaj_ = komp(tek)  # tekočina, povezana z zunanjostjo
    D = poplava(tek | sp, zunaj_, 45); T = ~(D < 255); del D; print("poplava 1", round(time.time() - t), "s", flush=True)
    # tanke opne (arahnoideja), žile, mehurčki in rob posode: odpiranje s kroglo; ob srednji ravnini tanke prave strukture ostanejo
    np.save(f"{m}/i200.npy", I); obl = I.shape; del I, G
    X = [o[c] + h * np.arange(obl[2 - c]) for c in range(3)]; z, y, x = np.ix_(*X[::-1])
    R = np.zeros(obl, np.uint8); R |= (y < -38) & (z < 0) & (np.abs(x) < 60)  # mali možgani: foliji ≈ 1–2 mm
    R[(np.abs(x) < 9) & (y > -42) & (y < 8) & (z > -22) & (z < 30)] = 2; R[(np.abs(x) < 10) & (y > -46) & (y < -13) & (z > 2) & (z < 24)] = 3  # horioidni pletež in žile okoli češerike
    R[(np.abs(x) < 12) & (y > -16) & (y < 12) & (z < -9) & (z > -30)] = 3  # dno tretjega prekata in medpecljna kotanja
    R[(np.abs(x) < 13) & (y > -36) & (y < -6) & (z < -45.5)] = 4; R[(x > 9) & (y > -44) & (y < 2) & (z < -45)] = 4  # bazilarna arterija, ostanek opne in rob posode
    pol = np.array([0.75, 0.5, 0.32, 0.6, 1.5], np.float32)  # pretin, obok, češerika, lijak
    T2 = vzporedno2(lambda T_, r_: odpri(T_, pol[r_], h), (T, R), 14); T2 = najvecja(T2); print("odpiranje", round(time.time() - t), "s", flush=True)
    # še enkrat voda od zunaj: skozi odstranjene opne v brazde, nato po špranjah
    tek |= T & ~T2; del T, T2; z0 = komp(tek); sp |= tek; del tek; D = poplava(sp, z0, 45); T = D == 255; del D, sp, z0; T = vzporedno2(lambda T_, r_: odpri(T_, pol[r_] * 0.6, h), (T, R), 14); T = najvecja(T)
    np.savez(f"{m}/polja-a.npz", o=o, h=h); np.save(f"{m}/tkivo200.npy", T); print("konec", round(time.time() - t), "s; prostornina", round(T.sum() * h**3 / 1000), "cm3 (MNI)")


def povecaj(s, obl): O = np.zeros(obl, bool); s = np.repeat(np.repeat(np.repeat(s, 2, 0), 2, 1), 2, 2)[: obl[0], : obl[1], : obl[2]]; O[: s.shape[0], : s.shape[1], : s.shape[2]] = s; return O


def komp(T):
    """Del maske, povezan z ogliščem rastra (raster 0,4 mm, nato nazaj)."""
    l, _ = label(T[::2, ::2, ::2]); return povecaj(l == l[-1, 0, 0], T.shape) & T


def najvecja(T): l, _ = label(T[::2, ::2, ::2]); st = np.bincount(l.ravel()); st[0] = 0; return povecaj(l == st.argmax(), T.shape) & T


def odpri(T, r, h):
    from scipy.ndimage import distance_transform_edt as edt
    if not T.any() or T.all(): return T
    j = edt(T, sampling=h).astype(np.float32) > r
    return edt(~j, sampling=h).astype(np.float32) <= r + 0.05 if j.any() else np.zeros_like(T)


def vzporedno2(f, X, rob, n=3, kosov=20):
    from concurrent.futures import ThreadPoolExecutor
    N = X[0].shape[0]; m = np.linspace(0, N, kosov + 1).astype(int); O = [None] * kosov
    def g(i): a, b = m[i], m[i + 1]; a0, b0 = max(0, a - rob), min(N, b + rob); O[i] = f(*[x[a0:b0] for x in X])[a - a0 : b - a0]
    with ThreadPoolExecutor(n) as p: list(p.map(g, range(kosov)))
    return np.concatenate(O)


if __name__ == "__main__": main(sys.argv[1])
