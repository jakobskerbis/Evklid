"""Oko 2, korak 2: polja razdalj na mreži 0,1 mm (telo: stena zrkla s šarenico, vidni živec, kitni obroč, mišice, škripec;
leča; steklovina). Raba: python telo.py <mapa>  (piše <mapa>/polja.npz in <mapa>/misice.pkl)."""
import sys, time, pickle, numpy as np
from mere import *

K = 0.1


def deli_telesa(P, M):
    """Polja sestavnih delov telesa v točkah P (N×3): stena, šarenica, živec, obroč, mišice …, škripec, odrez vrha."""
    P = np.asarray(P, float).reshape(-1, 3); n = len(P); r = np.linalg.norm(P, axis=1); izh = {}
    W = np.full(n, 9.0); m = r < 13.8
    if m.any(): w, O, T = stena(P[m]); W[m] = w
    izh["stena"] = W
    I = np.full(n, 9.0); m = (np.hypot(P[:, 0], P[:, 1]) < 7.2) & (P[:, 2] > 6.5) & (P[:, 2] < 10.5)
    if m.any(): I[m] = sarenica(P[m])
    izh["sarenica"] = I
    Z = np.full(n, 9.0); lo = ZIVEC.min(0) - 3.2; hi = ZIVEC.max(0) + 3.2; m = ((P > lo) & (P < hi)).all(1)
    if m.any(): Z[m] = zivec(P[m])
    izh["zivec"] = Z
    R = np.full(n, 9.0); m = np.linalg.norm(P - A_VRH, axis=1) < 6
    if m.any(): R[m] = obroc(P[m])
    izh["obroc"] = R
    for k, x in M.items():
        D = np.full(n, 9.0); m = ((P > x.lo) & (P < x.hi)).all(1)
        if m.any(): D[m] = x.sdf(P[m])
        if k.startswith("rectus"): D = pod_kito(P, x, D, W, m)
        izh[k] = D
    D = np.full(n, 9.0); c, t = M["obliquus-superior"].troh; m = np.linalg.norm(P - c, axis=1) < 6
    if m.any(): D[m] = troh_sdf(P[m], (c, t))[0]
    izh["troh"] = D; izh["vrh"] = vrh_odrez(P)
    return izh


def pod_kito(P, x, D, W, m):
    """Zapolni režo med kito preme mišice in beločnico (do 0,9 mm; pri SR tudi 5 mm za kito): kjer gre SR čez kito poševne, bi rob kite visel nad zrklom."""
    m = np.flatnonzero(m & (np.abs(W) < 1.0) & (np.linalg.norm(P, axis=1) > 10.5) & (D > -0.05) & (D < 1.6))
    m = m[zunaj(P[m]) > -0.3]  # samo zunaj zrkla (notranja stena ostane mrežnica oziroma ciliarnik)
    if len(m):
        n = e(P[m])
        for h in (0.2, 0.4, 0.6, 0.8): d, s, *_ = x.sdf(P[m] + h * n, vse=True); D[m] = np.minimum(D[m], np.maximum(np.maximum(d, x.s_kita + (-5.0 if x.ime == "rectus-superior" else 0.5) - s), s - x.L + 2.8))  # zadnjih 2,8 mm se kita pogrezne v beločnico: narastišče ostane, kjer je
    return D


def sestavi(d):
    U = smin(d["stena"], d["sarenica"], 0.15); U = smin(U, d["zivec"], 1.2); U = smin(U, d["obroc"], 0.4)
    mis = None
    for k in d:  # mišice med seboj mehko (SR čez kito SO: brez spodrezane špranje)
        if k.startswith(("rectus", "obliquus")): mis = d[k] if mis is None else smin(mis, d[k], 0.4)
    U = smin(U, mis, 0.35); U = np.minimum(U, d["troh"]); return np.maximum(U, d["vrh"])


def polje(P, M): return sestavi(deli_telesa(P, M))


def mreza_polja(lo, hi, f, k=K):
    n = np.ceil((hi - lo) / k).astype(int) + 1; g = [lo[c] + k * np.arange(n[c]) for c in range(3)]; F = np.empty(n, np.float32)
    Y, Z = np.meshgrid(g[1], g[2], indexing="ij"); YZ = np.c_[Y.ravel(), Z.ravel()]
    for i, x in enumerate(g[0]): F[i] = f(np.c_[np.full(len(YZ), x), YZ]).reshape(n[1], n[2])
    return F


def main(m):
    t0 = time.time(); M = vse_misice(); print("mišice", round(time.time() - t0, 1), "s")
    # obseg: groba mreža 0,4 mm
    lo0 = np.array([-22.0, -22.0, -34.0]); hi0 = np.array([21.0, 23.0, 14.0]); G = mreza_polja(lo0, hi0, lambda P: polje(P, M), 0.4)
    idx = np.argwhere(G < 0.4); lo = lo0 + idx.min(0) * 0.4 - 0.6; hi = lo0 + idx.max(0) * 0.4 + 0.6; print("obseg", lo.round(1), hi.round(1))
    U = mreza_polja(lo, hi, lambda P: polje(P, M)); print("telo", U.shape, round(time.time() - t0, 1), "s")
    loo = np.array([-6.0, -6.0, 3.5]); hio = np.array([6.0, 6.0, 10.0]); L = mreza_polja(loo, hio, leca)
    los = np.array([-12.6, -12.6, -12.0]); his = np.array([12.6, 12.6, 8.1]); S = mreza_polja(los, his, lambda P: steklovina(P))
    np.savez(f"{m}/polja.npz", U=U, lo=lo, L=L, loL=loo, S=S, loS=los, K=K); pickle.dump(M, open(f"{m}/misice.pkl", "wb")); print("polja", round(time.time() - t0, 1), "s")


if __name__ == "__main__": main(sys.argv[1])
