"""Možgani 2: razdelitev na dele. Režnji, mali možgani in deblo po geodetskih oznakah (telo.py), strukture ob srednji ravnini
po obrisih v ravnini (y, z), narisanih po posnetku 0,1 mm (x = 0)."""
import numpy as np
from matplotlib.path import Path
from orodja import *

IMENA = ["celni", "temenski", "senceni", "zatilni", "limbicni", "otok", "mali", "deblo"]
px = lambda L: np.array(L, float) * [0.1, -0.1] + [-84.0, 57.0]  # piksli posnetka mid0 → (y, z) mm
ZULJ = px([(380, 505), (395, 415), (470, 330), (560, 308), (700, 288), (850, 272), (1000, 325), (1130, 420), (1200, 530), (1165, 612), (1080, 625), (1000, 612), (925, 600), (895, 632), (866, 634), (848, 580), (838, 500), (795, 432), (720, 393), (620, 380), (560, 400), (528, 440), (520, 500), (470, 534), (400, 522)])
TALAM = px([(500, 530), (524, 440), (560, 400), (620, 378), (720, 392), (795, 432), (838, 500), (850, 585), (770, 592), (690, 612), (612, 628), (603, 575), (560, 592), (505, 582)])
HIPO = px([(850, 585), (866, 632), (892, 636), (905, 700), (912, 745), (850, 745), (840, 850), (960, 850), (960, 950), (800, 950), (800, 770), (775, 748), (740, 742), (712, 700), (690, 662), (612, 628), (690, 612), (770, 592)])
KRIZ = px([(848, 738), (985, 738), (1010, 850), (842, 850)])
MALI = px([(300, 540), (440, 640), (452, 742), (478, 760), (462, 850), (425, 960), (404, 1060), (372, 1110), (372, 1300), (-200, 1300), (-200, 540)])
RAZR = ["zuljevo", "talamus", "hipotalamus", "krizisce"]
_v = {k: Path(p) for k, p in dict(zuljevo=ZULJ, talamus=TALAM, hipotalamus=HIPO, krizisce=KRIZ, mali=MALI).items()}
TKIVO = dict(zuljevo="bela", talamus="medmozgani", hipotalamus="medmozgani", krizisce="bela", mali="mali", deblo="deblo")


def _lobi(m, P):
    """Oznaka najbližjega tkiva (0,4 mm) za točke na ploskvi."""
    from scipy.ndimage import distance_transform_edt as edt
    L = np.load(f"{m}/deli04.npy"); o = np.load(f"{m}/polja-a.npz")["o"]; i = np.clip(((P - o) / 0.4).round().astype(int), 0, np.array(L.shape[::-1]) - 1); l = L[i[:, 2], i[:, 1], i[:, 0]]; m0 = l == 0
    if m0.any():
        from scipy.spatial import cKDTree
        B = np.zeros(L.shape, bool); q = L > 0; B[1:-1, 1:-1, 1:-1] = q[1:-1, 1:-1, 1:-1] & ~(q[2:, 1:-1, 1:-1] & q[:-2, 1:-1, 1:-1] & q[1:-1, 2:, 1:-1] & q[1:-1, :-2, 1:-1] & q[1:-1, 1:-1, 2:] & q[1:-1, 1:-1, :-2]); w = np.argwhere(B); _, j = cKDTree(w[:, ::-1] * 0.4 + o).query(P[m0], workers=-1); l[m0] = L[tuple(w[j].T)]
    return np.array(IMENA, object)[l.astype(int) - 1]


def zgladi(l, V, F, krogov=6):
    """Večinsko glajenje oznak trikotnikov po sosedih (mehkejše meje, brez otočkov)."""
    from scipy.sparse import coo_matrix
    im, k = np.unique(l.astype(str), return_inverse=True); n = len(F); A = coo_matrix((np.ones(3 * n), (np.tile(np.arange(n), 3), F.T.ravel())), (n, len(V))).tocsr(); W = np.maximum(np.asarray(A.sum(0)).ravel(), 1)
    for _ in range(krogov): H = np.eye(len(im))[k]; H = A @ ((A.T @ H) / W[:, None]) + 0.3 * H; k = H.argmax(1)
    return im[k].astype(object)


def sosednost(V, F):
    from scipy.sparse import coo_matrix, diags
    E = np.unique(np.sort(np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]], 1), axis=0); n = len(V); A = coo_matrix((np.ones(2 * len(E)), (np.r_[E[:, 0], E[:, 1]], np.r_[E[:, 1], E[:, 0]])), (n, n)).tocsr(); return diags(1 / np.maximum(np.asarray(A.sum(1)).ravel(), 1)) @ A


def oznake_oglisc(m, V, F, krogov=10):
    """Glajena pripadnost oglišč režnjem, malim možganom in deblu (N × 8)."""
    l = _lobi(m, V); L = np.stack([l == k for k in IMENA], 1).astype(float); A = sosednost(V, F)
    for _ in range(krogov): L = 0.3 * L + 0.7 * (A @ L)
    return L


def _razdalja(p, yz):
    """Predznačena razdalja do obrisa (znotraj +)."""
    a, b = p, np.roll(p, -1, 0); d = np.full(len(yz), 1e9)
    for u, v in zip(a, b): w = v - u; t = np.clip(((yz - u) @ w) / (w @ w), 0, 1); d = np.minimum(d, np.linalg.norm(yz - u - t[:, None] * w, axis=1))
    return np.where(Path(p).contains_points(yz), d, -d)


GLOBINA = dict(zuljevo=9.0, talamus=8.0, hipotalamus=7.0, krizisce=11.0)


def polja_delov(P, sr):
    """Polja struktur ob srednji ravnini (+ znotraj): obris v ravnini in globina od nje."""
    f = np.abs(P[:, 0] - sr(P[:, 1], P[:, 2])); return [np.minimum(_razdalja(p, P[:, 1:]), GLOBINA[k] - f) for k, p in zip(RAZR, (ZULJ, TALAM, HIPO, KRIZ))]


def deli_ploskve(C, L, sr):
    d = np.array(IMENA, object)[L.argmax(1)]; l = d.copy()
    for k, f in zip(RAZR, polja_delov(C, sr)): d[f > 0] = k
    d[(l == "deblo") & (C[:, 1] < -45.5) & (np.abs(C[:, 0]) < 3) & _v["mali"].contains_points(C[:, 1:])] = "mali"
    return d, np.array([TKIVO.get(x, "skorja") for x in d], object)


def deli_reza(C, meje=False):
    """Del za točke rezne ploskve; meje=True: točke na mejah delov (za triangulacijo)."""
    if meje:
        T = []
        for p in (ZULJ, TALAM, HIPO, KRIZ, MALI): q = np.vstack([p, p[:1]]); s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(q, axis=0), axis=1))]; t = np.arange(0, s[-1], 0.7); T.append(np.c_[np.interp(t, s, q[:, 0]), np.interp(t, s, q[:, 1])])
        return np.vstack(T)
    yz = C[:, 1:]; d = np.full(len(C), "deblo", object); d[(yz[:, 1] > 2) | (yz[:, 0] > 12)] = "limbicni"; d[_v["mali"].contains_points(yz)] = "mali"
    for k in RAZR: d[_v[k].contains_points(yz)] = k
    return d
