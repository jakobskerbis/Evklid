"""Možgani 2: žilice mehke ovojnice. Drevesa najcenejših poti po ploskvi (po brazdah ceneje kot čez krone, že uporabljene
poti ceneje), zato se kot prave korteksne veje združujejo v brazdah in tanke razhajajo čez vijuge. Arterije izstopajo iz
stranske brazde (a. cerebri media), izpred kolena žuljevega telesa (anterior) in izza debla (posterior, cerebelarne), vene
tečejo k zgornjemu sagitalnemu, prečnemu in stranskemu robu. Narisane so (barva + rahel relief), ne modelirane kot cevi.
Raba: python zile.py <mapa>  → zile.npz (P, r, vrsta)"""
import sys, numpy as np
from scipy.ndimage import gaussian_filter as gf
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import dijkstra
from scipy.spatial import cKDTree
from orodja import *


def drevo(V, E, cena, koren, cilji, krogov=3):
    """Drevo poti od korenov do ciljev: seznam (starš, otrok) in število ciljev za vsakim ogliščem."""
    L = np.linalg.norm(V[E[:, 0]] - V[E[:, 1]], axis=1); c = L * (cena[E[:, 0]] + cena[E[:, 1]]) / 2; n = len(V)
    for k in range(krogov):
        G = coo_matrix((np.r_[c, c], (np.r_[E[:, 0], E[:, 1]], np.r_[E[:, 1], E[:, 0]])), (n, n)).tocsr(); D, pr, _ = dijkstra(G, indices=koren, min_only=True, return_predecessors=True); tok = np.zeros(n); red = cilji[np.isfinite(D[cilji])]
        o = np.argsort(-D[np.isfinite(D)]); vsi = np.flatnonzero(np.isfinite(D))[o]; tok[red] += 1
        for v in vsi:
            if tok[v] and pr[v] >= 0: tok[pr[v]] += tok[v]
        q = (pr >= 0) & (tok > 0); par = set(zip(np.minimum(np.flatnonzero(q), pr[q]).tolist(), np.maximum(np.flatnonzero(q), pr[q]).tolist()))
        if k < krogov - 1: mn, mx = np.minimum(E[:, 0], E[:, 1]), np.maximum(E[:, 0], E[:, 1]); u = np.array([(a, b) in par for a, b in zip(mn.tolist(), mx.tolist())]); f = np.minimum(tok[E[:, 0]], tok[E[:, 1]]); c = L * (cena[E[:, 0]] + cena[E[:, 1]]) / 2; c[u] *= 0.35 + 0.35 / (1 + f[u] / 4)
    return pr, tok


def poti(pr, tok):
    """Drevo razreži na dolge veje: vsaka se začne v očetu, sledi največjemu toku."""
    n = len(pr); otroci = {}
    for v in np.flatnonzero((tok > 0) & (pr >= 0)): otroci.setdefault(int(pr[v]), []).append(int(v))
    izh = []; sk = [(int(v), -1) for v in otroci if pr[v] < 0]
    while sk:
        v, oce = sk.pop(); p = ([oce] if oce >= 0 else []) + [v]
        while v in otroci:
            o = sorted(otroci[v], key=lambda x: -tok[x]); sk += [(x, v) for x in o[1:]]; v = o[0]; p.append(v)
        if len(p) > 3: izh.append(np.array(p))
    return izh


def main(m):
    import fast_simplification as fs
    from skimage.measure import marching_cubes
    from mreza import Srednja, polje
    sr = Srednja(m); U = polje(m); X = U.os(); V, F, _, _ = marching_cubes(U.D, 0.5); V = (V[:, ::-1] * U.h + U.o).astype(np.float32); V, F = fs.simplify(V, F[:, ::-1].astype(np.uint32), target_count=900000, agg=4); V = V.astype(float); F = F.astype(np.int64)
    b1 = Raster(gf(U.D, 2.5).astype(np.float32), U.o, U.h)(V); b3 = Raster(gf(U.D, 7).astype(np.float32), U.o, U.h)(V); fi = V[:, 0] - sr(V[:, 1], V[:, 2]); zz, yy = np.meshgrid(X[2], X[1], indexing="ij"); BL = Raster(gf(U.D * (X[0][None, None] < sr(yy, zz)[..., None]), 7).astype(np.float32), U.o, U.h)(V); b3 = np.where((fi < 0) & (fi > -14), np.minimum(b3, BL), b3)
    E = np.unique(np.sort(np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]], 1), axis=0); rng = np.random.default_rng(4); K = cKDTree(V); L = np.load(f"{m}/deli04.npy"); po = np.load(f"{m}/polja-a.npz")["o"]; i = np.clip(((V - U.grad(V) * 0 - po) / 0.4).round().astype(int), 0, np.array(L.shape[::-1]) - 1)
    mali = (V[:, 1] < -36) & (V[:, 2] < 8) & (L[i[:, 2], i[:, 1], i[:, 0]] == 7); vel = ~mali & ((L[i[:, 2], i[:, 1], i[:, 0]] <= 6) | (V[:, 2] > 12)); vid = b3 < 0.72; print("graf", len(V), len(E), "vidnih", vid.sum())
    sum_ = gf(rng.random((60, 60, 60)), 1.2); sum_ = (sum_ - sum_.mean()) / sum_.std(); s = lambda k: sum_[tuple(((V + 120 + 37 * k) / 3.0).astype(int).T % 60)]
    cena0 = 1.0 + 2.2 * gl(0.60, 0.42, b3) + 6.0 * gl(0.70, 0.82, b3) + 1.5 * gl(0.78, 0.95, b1); O = []

    def rod(vrsta, koreni, maska, st, k, r0, rmax):
        kor = np.unique(K.query(np.array(koreni, float))[1]); c = cena0 * np.exp(0.35 * s(k)); c = np.where(maska, c, c * 30); w = np.flatnonzero(maska & vid); izb = rng.choice(w, min(st * 6, len(w)), replace=False); sel = []; t = cKDTree(V[izb])  # enakomerno raztreseni cilji (Poissonovi diski)
        ziv = np.ones(len(izb), bool); rp = np.sqrt(len(w) * 0.55 / st / np.pi) * 1.05
        for a in range(len(izb)):
            if ziv[a]: sel.append(izb[a]); ziv[t.query_ball_point(V[izb[a]], rp)] = False
        pr, tok = drevo(V, E, c, kor, np.array(sel)); n = 0
        for p in poti(pr, tok):
            Q = V[p]; r = np.minimum(r0 * np.maximum(tok[p], 1) ** 0.36, rmax); r[0] = r[1]; l = np.r_[0, np.cumsum(np.linalg.norm(np.diff(Q, axis=0), axis=1))]; g = np.arange(0, l[-1], 0.12)
            if len(g) < 12: continue
            S = np.stack([np.interp(g, l, Q[:, a]) for a in range(3)], 1); S0 = S.copy(); S = gf(S, [9, 0], mode="nearest"); rob = np.minimum(1, np.minimum(np.arange(len(g)), 60) / 18)[:, None]; S = S0 * (1 - rob) + S * rob
            for _ in range(3): G = U.grad(S, 0.4); u = U(S) - 0.5; S -= np.clip(u / np.maximum((G * G).sum(1), 0.05), -0.5, 0.5)[:, None] * G
            O.append(np.c_[S, gf(np.interp(g, l, r), 8), np.full(len(g), vrsta)]); n += 1
        print("  rod", vrsta, "cilji", len(sel), "veje", n, flush=True)
    for z in (-1, 1):
        ob = vel & (fi * z > 0); med = np.abs(fi) < 13
        rod(0, [(z * 48, 12, -2), (z * 56, 0, 4), (z * 60, -14, 8), (z * 60, -28, 14), (z * 57, -40, 20)], ob & (np.abs(V[:, 0]) > 16), 420, 1 + z, 0.13, 0.55)  # a. cerebri media
        rod(0, [(z * 4, 34, -6), (z * 4, 40, 6)], ob & (np.abs(V[:, 0]) < 22) & (V[:, 1] > -55), 150, 4 + z, 0.13, 0.50)  # anterior
        rod(0, [(z * 14, -38, -4)], ob & (np.abs(V[:, 0]) < 45) & (V[:, 1] < -30) & (V[:, 2] < 28), 130, 7 + z, 0.13, 0.50)  # posterior
        rod(1, [(z * 6, y, 200 - 0) for y in ()] + [(z * 7, y, zt) for y, zt in ((58, 34), (42, 48), (26, 60), (10, 67), (-6, 72), (-22, 76), (-38, 75), (-54, 68), (-72, 52), (-90, 30))] + [(z * 50, 14, -8), (z * 58, -50, -14)], ob, 330, 11 + z, 0.16, 0.75)
        rod(0, [(z * 20, -40, -20), (z * 14, -52, -58)], mali & (V[:, 0] * z > 0), 150, 15 + z, 0.10, 0.34); rod(1, [(z * 8, -60, -2), (z * 40, -78, -30)], mali & (V[:, 0] * z > 0), 80, 18 + z, 0.12, 0.42)
    Z = np.vstack(O).astype(np.float32); np.savez_compressed(f"{m}/zile.npz", Z=Z); print("žile", len(Z), "točk, polmeri", np.percentile(Z[:, 3], [5, 50, 95, 100]).round(2))


def narisi(m, P, tk, leva, C, h, R, naprava):
    Z = np.load(f"{m}/zile.npz")["Z"]; q = np.flatnonzero(np.isin(tk, ["skorja", "mali"])); mn = 0.10 if naprava == "racunalnik" else 0.22
    for v, barva, moc in ((1, (0.40, 0.19, 0.27), 0.62), (0, (0.60, 0.17, 0.14), 0.72)):  # vene pod arterijami
        z = Z[Z[:, 4] == v]; d, j = cKDTree(z[:, :3]).query(P[q], distance_upper_bound=1.2, workers=-1); ok = np.isfinite(d); i = q[ok]; d = d[ok]; r = z[j[ok], 3]; rr = np.maximum(r, mn); w = gl(1.15, 0.75, d / rr) * np.clip(r / mn, 0.35, 1) * moc * (0.6 + 0.4 * gl(0.12, 0.35, r))
        prof = np.sqrt(np.clip(1 - (d / rr) ** 2, 0, 1)); c = np.array(barva) * (0.75 + 0.45 * prof)[:, None]; C[i] += (c - C[i]) * w[:, None]; h[i] += 0.45 * r * prof * gl(0.10, 0.25, r); R[i] -= 0.08 * w


if __name__ == "__main__": main(sys.argv[1])
