"""Ledvica 56, korak 1: anatomija leve ledvice kot polja razdalj (mm). Os x = lateralno, y = navzgor, z = naprej.
Razporeditev sedmih papil v ravnini prereza in njihove osi so iz HuBMAP HRA (VH, leva ledvica); vse drugo je lastna gradnja.
Raba: python anatomija.py <mapa>  → polja.npz, zile.pkl"""
import sys, os, pickle, numpy as np, numba as nb
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf, gaussian_filter1d as g1
from scipy.spatial import cKDTree
from orodja import *

rng = np.random.default_rng(56)
# papile: (konica, os proti skorji); prvih sedem leži v ravnini prereza (vrstni red a, b, c, e, g, h, i)
PAP = [((1.99, 17.56), (-.4983, .867)), ((10.41, 21.26), (.4983, .867)), ((12.92, 13.58), (.9243, .3818)), ((15.96, -.04), (.9988, -.0499)), ((12.27, -11.7), (.9243, -.3818)), ((11.95, -19.36), (.4512, -.8924)), ((5.91, -24.31), (-.3987, -.9171))]
PC = np.array([(*c, Z0) for c, _ in PAP] + [(10.5, .2, 6.8), (10.5, -.3, -5.2)])
PU = e(np.array([(*u, 0.0) for _, u in PAP] + [(.86, .02, .5), (.86, 0, -.5)]))
RP = 1.9; KOT = np.tan(np.radians(np.array([31, 30, 27, 28, 27, 30, 31, 26, 26.0]))); SKORJA = 8.7; STEBER = 2.3; DNO = 3.7  # polmer konice, polkot, debelina skorje, polovica stebra, globina čašice
OBRIS = [(2.5, 54), (15, 51.2), (26.5, 41.5), (34, 26), (37.2, 8), (36.8, -9), (33, -26), (25, -41), (14.5, -51), (3.5, -54), (-6.5, -50.6), (-13, -41.5), (-15.6, -30.5), (-13.6, -20.5), (-9.0, -11), (-7.5, -2), (-9.4, 7), (-14.8, 15.5), (-20.2, 26), (-19.6, 39.5), (-10.5, 50.2)]
SINUS = [(-40, 14.5), (-24, 13.6), (-15.5, 14.2), (-9.0, 17.2), (-3.2, 20.0), (0.6, 20.9), (4.6, 21.6), (6.2, 22.4), (8.0, 22.9), (11.8, 23.8), (13.0, 21.2), (13.9, 19.2), (15.6, 16.6), (15.8, 13.6), (16.4, 9.8), (17.6, 6.6), (18.6, 3.4), (18.6, -3.4), (17.4, -6.4), (15.7, -9.2), (15.0, -12.6), (14.6, -15.4), (14.6, -18.2), (13.8, -22.0), (10.9, -22.6), (8.9, -24.8), (7.2, -27.4), (3.2, -26.9), (-0.8, -24.6), (-5.0, -21.0), (-10, -18.2), (-16, -18.4), (-24, -18.6), (-40, -19)]

GB = Mreza((-46, -62, -22), (44, 78, 26), 0.4)
GS = Mreza((-50, -48, -13), (38, 48, 15), 0.22)
GM = Mreza((-30, -92, -11.5), (26, 34, 14), 0.24)
GN = Mreza((-36, 10, -9), (22, 78, 11), 0.25)


def telo():
    """Ledvica: obris v čelni ravnini, napihnjen v gladko telo, z rahlo zarodno režnjatostjo."""
    C = obris(OBRIS); x, y, z = GB.osi(); X, Y = np.meshgrid(x, y, indexing="ij"); Q = np.stack([X, Y], -1).reshape(-1, 2); d2 = razdalja2(C, Q).reshape(X.shape); D = 21.0
    q = np.maximum(0, 1 + gf(d2, 1.2) / D)[:, :, None]; zz = (z - 1.6)[None, None, :]; H = np.where(zz > 0, 18.2, 17.0); f = np.power(q**2.25 + (np.abs(zz) / H) ** 2.25, 1 / 2.25) - 1
    f = f.astype(np.float32); g = np.sqrt(sum(a * a for a in np.gradient(f, GB.k))) + 1e-3; fn = f / g; m = f < 0; ed = gf(((edt(~m) - edt(m)) * GB.k).astype(np.float32), 1.0); w = st(1.0, 2.5, np.abs(ed)); S = fn * (1 - w) + ed * w
    # režnji: plitve brazde nad ledvičnimi stebri (meje med sosednjima piramidama)
    def brazde(P):
        d = np.stack([np.arccos(np.clip(e(P - (PC[k] - PU[k] * 14)) @ PU[k], -1, 1)) for k in range(len(PC))]); d.sort(0); r = np.linalg.norm(P - [2, 0, 1], axis=1) + 14; delta = (d[1] - d[0]) * r * 0.5 + (sum3(P, 9, 2) - 0.5) * 5
        return 0.75 * np.exp(-((delta / 3.4) ** 2)) * st(-7, 2, P[:, 0] + 0.15 * np.abs(P[:, 1])) + (sum3(P, 15, 2) - 0.5) * 1.5 + (sum3(P, 5.5, 2) - 0.5) * 0.35
    b = gf(GB.po_kosih(lambda P: brazde(P.astype(float))), 2.4); return (S + b * st(-6, -1.0, S)).astype(np.float32)


@nb.njit(cache=True, fastmath=True, parallel=True)
def _piramide(P, W1, W2, W3, S, SN, C, U, rp, kot, skorja, steber):
    n = len(P); K = len(C); f = np.empty((n, K), np.float32); T = np.empty((n, K), np.float32); R = np.empty((n, K), np.float32); ck = np.cos(np.arctan(kot))
    sm = lambda a, b, k: max(a, b) + max(k - abs(a - b), 0.0) ** 2 / k * 0.25
    for i in nb.prange(n):
        m = 1e9
        for k in range(K): m = min(m, (P[i, 0] - C[k, 0]) ** 2 + (P[i, 1] - C[k, 1]) ** 2 + (P[i, 2] - C[k, 2]) ** 2)
        m = min(max((np.sqrt(m) - 2) / 7, 0.0), 1.0); m = m * m * (3 - 2 * m) * 1.7; x = P[i, 0] + (W1[i] - 0.5) * m; y = P[i, 1] + (W2[i] - 0.5) * m; z = P[i, 2] + (W3[i] - 0.5) * m; d1 = 1e9; d2 = 1e9; j1 = 0; ras = np.empty(K)
        for k in range(K):
            a = x - C[k, 0]; b = y - C[k, 1]; c = z - C[k, 2]; t = a * U[k, 0] + b * U[k, 1] + c * U[k, 2]; r = np.sqrt(max(a * a + b * b + c * c - t * t, 0.0)); T[i, k] = t; R[i, k] = r; q = r if t > -2 else np.sqrt(r * r + (t + 2) ** 2); ras[k] = q
            if q < d1: d2 = d1; d1 = q; j1 = k
            elif q < d2: d2 = q
        for k in range(K):
            t = T[i, k]; r = R[i, k]; kon = (r - rp - (t * 0.27 + max(t - 3.0, 0.0) * (kot[k] - 0.27) + max(min(t - 3.0, 7.0), 0.0) * 0.20)) * ck[k] if t > 0 else np.sqrt(r * r + t * t) - rp; w = min(max(t / 7, 0.0), 1.0); w = w * w * (3 - 2 * w); s = steber * w + 0.55 * (1 - w) - ((d2 if k == j1 else d1) - ras[k]) * 0.55
            f[i, k] = sm(sm(kon, s, 1.2), S[i] + skorja + (SN[i] - 0.5) * 1.6, 3.6)
    return f, T, R


def piramide(P, S):
    """Polja piramid (n × 11), osna razdalja od konice t in oddaljenost od osi rho; steber med sosednjima piramidama je približno enako debel."""
    P = np.asarray(P, np.float64); return _piramide(P, sum3(P, 7, 2), sum3(P, 7, 2, 11), sum3(P, 7, 2, 22), np.asarray(S, np.float64), sum3(P, 6, 2, 50), PC, PU, RP, KOT, SKORJA, STEBER)


@nb.njit(cache=True, parallel=True)
def najblizja(f, T):
    o = np.empty(len(f), np.float32); t = np.empty(len(f), np.float32)
    for i in nb.prange(len(f)): k = f[i].argmin(); o[i] = f[i, k]; t[i] = T[i, k]
    return o, t


# ---- votli sistem: svetline (točke, polmeri)
VOTLO = [
    ([(4.5, 13.2, .8), (2.6, 8.4, .5)], [1.45, 2.0]), ([(7.9, 16.9, .8), (5.0, 12.2, .6), (2.6, 8.4, .5)], [1.45, 1.45, 2.0]), ([(8.3, 11.7, .8), (5.2, 9.7, .6), (2.6, 8.4, .5)], [1.45, 1.45, 1.9]),
    ([(2.6, 8.4, .5), (.9, 4.0, .1), (-2.4, -1.4, -.3)], [2.0, 2.3, 3.5]),
    ([(11.0, .2, .8), (5.6, -.8, .5), (1.2, -1.5, .1), (-2.4, -2.0, -.3)], [1.45, 1.35, 1.9, 3.4]),
    ([(7.7, -9.8, .8), (5.2, -9.5, .6), (3.2, -8.5, .4)], [1.45, 1.4, 1.9]), ([(9.7, -14.9, .8), (6.5, -11.6, .6), (3.2, -8.5, .4)], [1.45, 1.45, 1.9]), ([(7.9, -19.7, .8), (6.2, -14.2, .6), (3.2, -8.5, .4)], [1.45, 1.45, 2.0]),
    ([(3.2, -8.5, .4), (.6, -5.6, .1), (-2.4, -2.2, -.3)], [2.0, 2.4, 3.5]),
    ([(6.2, .1, 4.3), (2.6, -1.2, .9)], [1.4, 1.7]), ([(6.2, -.3, -2.7), (2.6, -1.4, -.4)], [1.4, 1.7]),
    ([(-2.4, -1.8, -.3), (-7.0, -5.0, -.6), (-11.4, -9.3, -.6), (-15.4, -14.2, -.3), (-18.4, -20.0, 0.1)], [3.6, 3.9, 3.3, 2.4, 1.6]),
    ([(-18.4, -20.0, .1), (-20.2, -27, .3), (-20.9, -37, -.5), (-20.0, -50, -2.6), (-20.8, -64, -4.2), (-19.6, -76, -4.8)], [1.6, 1.4, 1.35, 1.4, 1.35, 1.35]),
]


def votlo(G, P_k):
    """Svetlina čašic, meha in sečevoda ter njihov zunanji obris (stena 0,6 mm, sečevod 0,95 mm); papile še niso odštete."""
    L = G.prazno()
    for P, r in VOTLO: p, q = krivulja(P, r, 0.6); G.cev(L, p, q, 1.1)
    for k in range(len(PC)):  # čašica: stožec okoli papile, odprt proti piramidi
        c, u = PC[k], PU[k]; t = np.linspace(-1.0, DNO, 12); G.cev(L, c + t[:, None] * u, RP + 1.0 + np.maximum(t, 0) * 0.27, 0.3); G.cev(L, [c - u * 1.0, c - u * 2.8, c - u * 5.0], [RP + 0.95, 2.1, 1.45], 0.8)
    return L


def dvojno(G, f, kos=24):
    A = G.prazno(); B = G.prazno()
    for i in range(0, G.n[0], kos): a, b = f(G.tocke(i, i + kos)); A[i : i + kos] = a.reshape(-1, *G.n[1:]); B[i : i + kos] = b.reshape(-1, *G.n[1:])
    return A, B


def zile_osnova(S):
    """Poti arterije in vene (vozlišča); medlobarne pare vodi razdalja od vrha stebra s v ravnini prereza."""
    M = {}
    for ime, i, j in (("ab", 0, 1), ("bc", 1, 2), ("ce", 2, 3), ("eg", 3, 4), ("gh", 4, 5), ("hi", 5, 6)):
        m = (PC[i] + PC[j]) / 2; w = e(PU[i] + PU[j]); n = np.array([-w[1], w[0], 0]); M[ime] = (m, w, n)  # n kaže proti prvi piramidi
    st_ = lambda ime, s, o, z=0.0: M[ime][0] + M[ime][1] * s + M[ime][2] * o + np.array([0, 0, z])
    sv = np.arange(3, 40, 0.1); S0 = {im: float(sv[np.argmax(GB.vz(S, m + sv[:, None] * w) > -SKORJA - 0.6)]) for im, (m, w, _) in M.items()}; print("vrh stebra", {k: round(v, 1) for k, v in S0.items()})  # medlobarna žila sega do meje skorje
    A, V = {}, {}
    A["deblo"] = ([(-48, 1.0, -6.0), (-40, 2.6, -5.4), (-31, 5.6, -3.8), (-24.5, 8.4, -1.4), (-20, 9.8, .1)], [3.05, 3.0, 2.95, 2.9, 2.7], None)
    A["zg"] = ([(-20, 9.8, .1), (-15, 11.6, -.6), (-10.5, 12.6, -2.2), (-6, 12.4, -4.2), (-1.5, 12.8, -5.8)], [2.5, 2.05, 1.8, 1.6, 1.45], "deblo")
    A["zg-med"] = ([(-10.5, 12.6, -2.2), (-7.5, 16.0, -1.6), (-6.6, 20.5, -.4), (-8.4, 26.5, -.1), (-11.4, 32.5, .0), (-11.9, 37.0, .0)], [1.35, 1.05, .95, .85, .7, .5], "zg")
    A["ab"] = ([(-1.5, 12.8, -5.8), (3.2, 16.2, -6.0), st_("ab", 1.5, .9, -5.2), st_("ab", 5.0, 1.0, -3.4), st_("ab", 7.6, 1.0, -.8), st_("ab", 9.6, 1.0), st_("ab", S0["ab"], 1.0)], [1.3, 1.05, .9, .84, .8, .74, .6], "zg")
    A["bc"] = ([(-1.5, 12.8, -5.8), (4.5, 13.0, -6.6), (9.4, 15.6, -5.8), st_("bc", 2.2, .85, -5.0), st_("bc", 5.2, .4, -3.8), st_("bc", 7.8, .45, -1.3), st_("bc", 9.4, .85), st_("bc", S0["bc"], .85)], [1.25, 1.05, .92, .86, .8, .74, .7, .6], "zg")
    A["zad"] = ([(-20, 9.8, .1), (-16.5, 7.4, -3.2), (-11.5, 4.4, -6.0), (-6.0, 1.4, -7.4)], [2.3, 2.0, 1.85, 1.7], "deblo")
    A["ce"] = ([(-6.0, 1.4, -7.4), (.5, 2.8, -7.0), (6.2, 4.9, -5.6), (10.6, 6.2, -2.0), st_("ce", 1.5, .95, -.4), st_("ce", 5.5, 1.0), st_("ce", S0["ce"], 1.0)], [1.4, 1.2, 1.05, .95, .85, .78, .62], "zad")
    A["eg"] = ([(-6.0, 1.4, -7.4), (.0, -2.2, -7.6), (6.0, -4.4, -5.8), (10.4, -5.0, -2.0), st_("eg", 1.5, .95, -.4), st_("eg", 5.5, 1.0), st_("eg", S0["eg"], 1.0)], [1.4, 1.2, 1.05, .95, .85, .78, .62], "zad")
    A["sp"] = ([(-6.0, 1.4, -7.4), (-4.8, -5.5, -7.8), (-2.4, -11.8, -5.4), (-.6, -15.6, -3.6)], [1.5, 1.45, 1.4, 1.3], "zad")
    A["gh"] = ([(-2.4, -11.8, -5.4), (4.0, -14.2, -5.4), (9.4, -14.6, -5.6), st_("gh", 2.2, .85, -5.2), st_("gh", 5.4, 1.9, -3.8), st_("gh", 7.8, 1.5, -1.0), st_("gh", 9.6, .85), st_("gh", S0["gh"], .85)], [1.15, 1.02, .92, .86, .8, .74, .7, .6], "sp")
    A["hi"] = ([(-.6, -15.6, -3.6), (3.6, -18.6, -4.6), st_("hi", 1.5, .8, -5.2), st_("hi", 5.4, 1.9, -3.8), st_("hi", 8.0, 1.6, -1.0), st_("hi", 10.0, .95), st_("hi", S0["hi"], .95)], [1.15, 1.02, .9, .84, .8, .72, .6], "sp")
    A["sp-med"] = ([(-.6, -15.6, -3.6), (-2.6, -20.0, -1.6), (-4.6, -25.5, -.3), (-6.2, -31.5, .0), (-6.6, -37.0, .0)], [1.15, 1.0, .9, .75, .5], "sp")
    A["spr"] = ([(-20, 9.8, .1), (-15.5, 8.2, 5.6), (-9.0, 5.4, 9.6), (-2.0, 3.0, 10.6), (4.0, 3.6, 10.2), (8.5, 2.0, 11.2)], [2.3, 2.0, 1.8, 1.6, 1.2, .8], "deblo")
    A["spr-sp"] = ([(-9.0, 5.4, 9.6), (-5.0, -3.0, 10.4), (.5, -9.5, 9.4), (5.5, -13.0, 10.2)], [1.5, 1.4, 1.2, .8], "spr")
    V["deblo"] = ([(-46, -4.4, 3.6), (-38, -3.4, 4.2), (-29, -1.0, 4.0), (-21.5, 1.4, 2.8), (-16.0, 3.2, 1.4)], [5.0, 4.9, 4.8, 4.4, 3.5], None)
    V["zg"] = ([(-16.0, 3.2, 1.4), (-11.4, 6.8, -.6), (-7.0, 9.2, -3.0), (-2.2, 9.8, -5.6)], [2.9, 2.3, 2.0, 1.8], "deblo")
    V["zg-med"] = ([(-11.4, 6.8, -.6), (-9.8, 11.2, .2), (-9.2, 16.0, -.2), (-9.0, 21.5, -.2), (-11.0, 27.6, .0), (-14.0, 33.0, .0)], [1.5, 1.3, 1.2, 1.1, 1.0, .75], "zg")
    V["ab"] = ([(-2.2, 9.8, -5.6), (4.6, 13.8, -6.4), st_("ab", 1.5, -1.2, -5.2), st_("ab", 5.0, -1.15, -3.5), st_("ab", 7.8, -1.1, -.9), st_("ab", 9.8, -1.1), st_("ab", S0["ab"], -1.1)], [1.55, 1.3, 1.1, 1.02, .98, .9, .76], "zg")
    V["bc"] = ([(-2.2, 9.8, -5.6), (4.8, 9.6, -6.6), (10.2, 12.6, -5.6), st_("bc", 2.2, -1.1, -5.2), st_("bc", 5.2, -1.5, -3.6), st_("bc", 7.8, -1.35, -1.1), st_("bc", 9.6, -1.0), st_("bc", S0["bc"], -1.0)], [1.45, 1.3, 1.12, 1.02, .98, .9, .85, .74], "zg")
    V["zad"] = ([(-16.0, 3.2, 1.4), (-12.6, 2.0, -3.4), (-8.4, -1.8, -6.6), (-5.0, -4.6, -8.8)], [2.8, 2.3, 2.0, 1.9], "deblo")
    V["ce"] = ([(-11.4, 6.8, -.6), (-6.0, 5.8, -4.6), (.0, 5.6, -6.2), (6.6, 7.6, -4.6), (10.4, 8.4, -2.0), st_("ce", 1.5, -1.25, -.4), st_("ce", 5.5, -1.2), st_("ce", S0["ce"], -1.2)], [1.6, 1.45, 1.3, 1.2, 1.1, 1.02, .95, .78], "zg")
    V["eg"] = ([(-5.0, -4.6, -8.8), (1.4, -5.4, -7.8), (6.8, -7.0, -5.4), (10.4, -7.4, -2.0), st_("eg", 1.5, -1.25, -.4), st_("eg", 5.5, -1.2), st_("eg", S0["eg"], -1.2)], [1.55, 1.4, 1.25, 1.12, 1.02, .95, .78], "zad")
    V["sp"] = ([(-5.0, -4.6, -8.8), (-5.8, -10.4, -6.6), (-3.8, -14.8, -4.4), (-2.6, -17.6, -3.6)], [1.75, 1.7, 1.6, 1.5], "zad")
    V["gh"] = ([(-5.8, -10.4, -6.6), (2.4, -11.8, -7.0), (8.4, -12.0, -6.6), (12.4, -16.6, -5.6), st_("gh", 5.4, .1, -4.6), st_("gh", 8.4, -.3, -1.9), st_("gh", 10.4, -.95), st_("gh", S0["gh"], -1.0)], [1.45, 1.3, 1.12, 1.0, .95, .9, .85, .74], "sp")
    V["hi"] = ([(-2.6, -17.6, -3.6), (2.6, -20.8, -4.8), st_("hi", 1.5, -1.3, -5.4), st_("hi", 5.4, 0, -4.6), st_("hi", 8.4, -.3, -2.0), st_("hi", 10.6, -1.0), st_("hi", S0["hi"], -1.1)], [1.4, 1.25, 1.1, 1.02, .98, .9, .76], "sp")
    V["sp-med"] = ([(-2.6, -17.6, -3.6), (-5.0, -21.6, -1.6), (-7.2, -26.5, -.3), (-9.2, -32.0, .0), (-9.6, -37.0, .0)], [1.35, 1.2, 1.1, .95, .7], "sp")
    V["spr"] = ([(-16.0, 3.2, 1.4), (-12.0, 1.4, 5.8), (-6.0, .6, 9.0), (1.0, -.6, 9.6), (7.0, -1.4, 10.4)], [2.9, 2.4, 2.0, 1.6, 1.0], "deblo")
    V["spr-zg"] = ([(-12.0, 1.4, 5.8), (-7.5, 9.0, 8.6), (-1.0, 12.5, 9.2), (5.0, 13.0, 10.4)], [1.9, 1.7, 1.4, .9], "spr")
    V["nadledvicna"] = ([(-33, -2.2, 6.2), (-32.6, 6.0, 6.6), (-30.6, 16.0, 5.2), (-28.4, 23.0, 5.1), (-25.0, 31.0, 2.7)], [1.5, 1.35, 1.3, 1.15, .85], "deblo")
    V["gonadna"] = ([(-36, -4.8, 3.6), (-35.6, -11.0, 5.2), (-34.6, -19.0, 5.0), (-34.2, -27.0, 4.2)], [1.6, 1.4, 1.35, 1.35], "deblo")
    return A, V, M


def razmakni(poti, OUT, n=260):
    """Rahlo odmakne poti, da se žili različnih dreves in stene votlega sistema ne dotikajo; pritrjene ostanejo točke v stebrih in prosti konci."""
    X = [p.copy() for _, _, p, _, _ in poti]; R = [r for _, _, _, r, _ in poti]; W = [w for *_, w in poti]; vr = np.concatenate([np.full(len(p), i) for i, p in enumerate(X)]); dr = np.concatenate([np.full(len(p), poti[i][0] == "v") for i, p in enumerate(X)]); r = np.concatenate(R); w = np.concatenate(W); lom = np.cumsum([0] + [len(p) for p in X]); P = np.vstack(X); P0 = P.copy()
    for it in range(n):
        F = np.zeros_like(P); T = cKDTree(P); par = T.query_pairs(8.0, output_type="ndarray"); a, b = par.T; m = dr[a] != dr[b]; a, b = a[m], b[m]; d = P[a] - P[b]; L = np.linalg.norm(d, axis=1) + 1e-6; q = r[a] + r[b] + 0.55 - L; m = q > 0; a, b, d, q, L = a[m], b[m], d[m], q[m], L[m]; s = d / L[:, None] * q[:, None] * 0.25; np.add.at(F, a, s); np.add.at(F, b, -s)
        q = r + 0.45 - GS.vz(OUT, P); m = q > 0; F[m] += GS.grad(OUT, P[m]) * np.minimum(q[m], 1.5)[:, None] * 0.35; mag = np.linalg.norm(F, axis=1, keepdims=True); F *= np.minimum(1, 0.5 / (mag + 1e-9))
        for i in range(len(X)): s = slice(lom[i], lom[i + 1]); F[s] = g1(F[s], 1.6, axis=0, mode="nearest"); F[s] += (g1(P[s], 1.5, axis=0, mode="nearest") - P[s]) * 0.25
        P += F * w[:, None]
        for i, (vrsta, ime, p, _, _) in enumerate(poti):  # začetek veje ostane na starševski žili
            st_ = STARS.get((vrsta, ime))
            if st_ is not None: j = next(k for k, x in enumerate(poti) if x[0] == vrsta and x[1] == st_); q = P[lom[j] : lom[j + 1]]; z = q[np.linalg.norm(q - P[lom[i]], axis=1).argmin()]; dz = z - P[lom[i]]; k = min(8, lom[i + 1] - lom[i]); P[lom[i] : lom[i] + k] += dz * np.linspace(1, 0, k)[:, None]
    print("največji premik poti", np.linalg.norm(P - P0, axis=1).max().round(2)); return [P[lom[i] : lom[i + 1]] for i in range(len(X))]


STARS = {}


def locne(vrsta, M, PYR, rng):
    """Ločne žile: po robu piramid v ravnini prereza (izočrta polja piramid), od vsakega stebra v obe smeri; iz njih kratke veje v globino."""
    from skimage.measure import find_contours
    h = 0.2; x = np.arange(-30, 42, h); y = np.arange(-58, 58, h); X, Y = np.meshgrid(x, y, indexing="ij"); P = np.stack([X, Y, np.full_like(X, Z0)], -1).reshape(-1, 3); niv = 0.6 if vrsta == "a" else 1.85; out = []
    f = PYR[0](P)
    for k in range(7):
        c = max(find_contours(f[:, k].reshape(X.shape), niv), key=len) * h + [x[0], y[0]]; q = (c - PC[k][:2]) @ PU[k][:2]; lat = (c - PC[k][:2]) @ np.array([-PU[k][1], PU[k][0]]); i0 = int(q.argmin()); c = np.roll(c[:-1], -i0, 0); q = (c - PC[k][:2]) @ PU[k][:2]; lat = (c - PC[k][:2]) @ np.array([-PU[k][1], PU[k][0]])
        s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(c, axis=0), axis=1))]; out.append(dict(k=k, c=c, q=q, lat=lat, s=s))
    return out


def polja_zil(poti, G, stena):
    """Zunanje in notranje polje drevesa; stena(r) = debelina stene."""
    O = G.prazno(); L = G.prazno(); vrst = sorted(poti, key=lambda x: -x[1].max())
    for p, r, lum in vrst:
        zlit = float(np.clip(r.max() * 0.7, 0.25, 1.6)); G.cev(O, p, r, zlit)
        if lum: G.cev(L, p, np.maximum(r - stena(r), 0.12), zlit)
    return O, L


def nadledvicnica(S):
    """Leva nadledvičnica: polmesečast list na zgornjem medialnem polu (spodnji rob ob ledvici), brazda spredaj, režnjasta."""
    C = obris(OBRIS); i0 = np.linalg.norm(C - [-20.4, 21.5], axis=1).argmin(); i1 = np.linalg.norm(C - [9.5, 53.2], axis=1).argmin()
    if i1 < i0: C = np.roll(C, -i0, 0); i1 = (i1 - i0) % len(C); i0 = 0
    L = C[i0 : i1 + 1]; s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(L, axis=0), axis=1))]; s /= s[-1]; T = cKDTree(L)
    def f(P):
        P = P.astype(float); W = P + (np.stack([sum3(P, 8, 2, 7 * k) for k in range(3)], 1) - 0.5) * 2.2; d, j = T.query(W[:, :2]); u = s[j]; h = np.abs(GB.vz(S, W)) * np.sign(GB.vz(S, W)); zr = W[:, 2] - 0.9 - 0.8 * np.sin(u * 3.1)
        kon = np.where(j == 0, np.linalg.norm(W[:, :2] - L[0], axis=1), np.where(j == len(L) - 1, np.linalg.norm(W[:, :2] - L[-1], axis=1), 0))
        vis = 1.6 + 12.2 * np.sin(np.pi * np.clip(u * 0.94 + 0.03, 0, 1)) ** 0.75 * (1.06 - 0.32 * u); h0 = 0.4; mid = h0 + vis / 2; q = (h - mid) / (vis / 2); deb = 2.0 + 2.9 * st(1.05, -0.9, q) * (0.55 + 0.45 * np.sin(np.pi * np.clip(u, 0.06, 0.94)))
        a = (np.maximum(np.abs(q), 0) ** 2.4 + (np.abs(zr) / deb) ** 2.4) ** (1 / 2.4); g = 1 / (vis / 2) * 0.5 + 0.5 / deb; F = (a - 1) / g; F = np.maximum(F, h0 - h); F = smax(F, kon * 0.9 - 2.5, 2.0)
        br = np.exp(-(((q - 0.05 - 0.22 * np.sin(u * 9)) * vis / 2 / 1.0) ** 2)) * st(0.1, 0.3, u) * st(0.95, 0.75, u); F = F + br * 1.7 * (zr > 0) * st(0.3, 1.6, zr)  # hilusna brazda spredaj
        ce = celice(W, 4.2); F = F - 0.55 * (np.clip(1 - ce[:, 0], 0, 1) - 0.5) + 0.35 * st(0.18, 0.0, ce[:, 1] - ce[:, 0]) + (sum3(P, 2.4, 2) - 0.5) * 0.7; return F
    F = GN.po_kosih(f); return gf(F, 1.8), dict(L=L, s=s)


def podlaga(m):
    """Ledvica, votli sistem, sinus in nadledvičnica (počasni del; shrani osnova.npz)."""
    S = telo(); print("ledvica", [round(float(np.ptp(GB.osi()[c][np.any(S < 0, axis=tuple(k for k in range(3) if k != c))])), 1) for c in range(3)], "mm")
    PYR = lambda P: piramide(P, GB.vz(S, P))
    # votli sistem v obeh mrežah
    pol = {}
    for ime, G in (("s", GS), ("m", GM)):
        L = votlo(G, None); w = np.where(G.osi()[1] < -19, 1, 0)[None, :, None] * np.clip((-19 - G.osi()[1]) / 6, 0, 1)[None, :, None] * 0.4 + 0.55; O = L - w.astype(np.float32); pap, t = dvojno(G, lambda P: najblizja(*piramide(P, np.full(len(P), -99.0))[:2])); pap = np.maximum(pap, t - 13.0)  # stožec piramide velja le v ledvici (ne reže sečevoda)
        if ime == "s": konec = np.where(pap < 3.0, np.minimum(t - DNO - 0.8, 3.2 - pap), -9).astype(np.float32)  # za robom čašice je tkivo stebra, ne sinus
        pol["L" + ime] = smax(L, -pap, 0.25).astype(np.float32); pol["O" + ime] = smax(O, np.maximum(-pap + 0.05, np.minimum(t - DNO - 1.3, 1.9 - pap)), 0.5).astype(np.float32); pol["T" + ime] = O.astype(np.float32)
    # sinus: napihnjen obris okrog votlega sistema, odprt v hilus
    C = obris(SINUS); x, y, z = GS.osi(); X, Y = np.meshgrid(x, y, indexing="ij"); d2 = razdalja2(C, np.stack([X, Y], -1).reshape(-1, 2)).reshape(X.shape); D = 7.5; q = np.maximum(0, 1 + gf(d2, 2.0) / D)[:, :, None]; zz = (z - 0.9)[None, None, :]; H = 9.6; f = np.power(q**2.4 + (np.abs(zz) / H) ** 2.4, 1 / 2.4) - 1; g = np.sqrt(sum(a * a for a in np.gradient(f.astype(np.float32), GS.k))) + 1e-3; sin = (f / g).astype(np.float32)
    sin = smin(sin, pol["Ts"] - 0.05, 1.0); fp = dvojno(GS, lambda P: najblizja(*PYR(P)[:2]))[0]; sin = smax(sin, -fp + 0.0, 0.6).astype(np.float32); sin = np.minimum(gf(np.maximum(sin, konec), 1.6), pol["Os"]).astype(np.float32)
    N_, nad = nadledvicnica(S); np.savez(f"{m}/osnova.npz", S=S, sin=sin, N=N_, nadL=nad["L"], nads=nad["s"], **pol)


def main(m):
    if not os.path.exists(f"{m}/osnova.npz") or "--vse" in sys.argv: podlaga(m)
    d = dict(np.load(f"{m}/osnova.npz")); S = d["S"]; pol = d; PYR = lambda P: piramide(P, GB.vz(S, P))
    A, V, M = zile_osnova(S); poti = []
    for vr, D_ in (("a", A), ("v", V)):
        for ime, (P, r, stars) in D_.items():
            p, q = krivulja(P, r, 0.8); STARS[(vr, ime)] = stars; w = np.ones(len(p))
            if stars is None: w *= np.clip(np.linalg.norm(p - p[0], axis=1) / 30, 0, 1)
            if ime in M or ime.endswith("med"): zadnja = np.array(P[-3 if ime.endswith("med") or ime in ("ce", "eg") else -4]); j = np.linalg.norm(p - zadnja, axis=1).argmin(); w[j:] = 0; w[max(0, j - 6) : j] = np.linspace(1, 0, j - max(0, j - 6))
            if ime in ("nadledvicna", "gonadna"): w *= 0.0
            poti.append((vr, ime, p, q, w))
    nove = razmakni(poti, pol["Os"]); zil = {"a": [], "v": []}; imena = {"a": [], "v": []}
    for (vr, ime, _, r, _), p in zip(poti, nove):
        if STARS[(vr, ime)]: s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; r = r * (1 + 0.16 * np.exp(-s / (1.2 * r[0])))
        r = r * (1 + 0.035 * np.sin(np.arange(len(r)) * 0.55 + len(ime))) if vr == "v" else r; zil[vr].append([p, r, True]); imena[vr].append(ime)
    # ločne žile
    for vr in ("a", "v"):
        lo_ = locne(vr, M, [lambda P: PYR(P)[0]], rng); zac = {im: zil[vr][imena[vr].index(im)][0][-1] for im in list(M) + ["zg-med", "sp-med"]}
        sos = {0: ("zg-med", "ab"), 1: ("ab", "bc"), 2: ("bc", "ce"), 3: ("ce", "eg"), 4: ("eg", "gh"), 5: ("gh", "hi"), 6: ("hi", "sp-med")}
        for d in lo_:
            for ime in sos[d["k"]]:
                c = d["c"]; j = np.linalg.norm(c - zac[ime][:2], axis=1).argmin(); smer = 1 if d["q"][(j + 20) % len(c)] > d["q"][(j - 20) % len(c)] else -1  # proti osnovi piramide
                prva = ime.startswith("abceghi"[d["k"]]) and ime in M; bliz = (vr == "a") == prva if ime in M else (vr == "a"); w0 = abs(d["lat"][j]); L = w0 * (1.05 if vr == "a" else 1.15) + rng.uniform(-1.0, 1.0); kor = int(L / 0.2); r0 = 0.47 if vr == "a" else 0.6
                if kor < 12: continue
                idx = (j + smer * np.arange(6, kor, 6)) % len(c); q = c[idx]; u = np.linspace(0, 1, len(q)); z = Z0 - 0.05 + 0.10 * np.sin(u * rng.uniform(5, 9) + rng.uniform(0, 6)) * u - (0 if bliz else 2.0) * np.exp(-((u * L - 1.2) ** 2) / 7.0); q = np.c_[q, z]
                p, r = krivulja(np.vstack([zil[vr][imena[vr].index(ime)][0][-3], zac[ime], q]), 0.08 + (r0 - 0.08) * (1 - np.linspace(0, 1, len(q) + 2) ** 1.6), 0.5); p = g1(p, 1.4, axis=0, mode="nearest"); zil[vr].append([p, r, False]); imena[vr].append(f"loc-{d['k']}-{ime}")
    stA = lambda r: np.clip(0.13 * r + 0.10, 0.2, 0.55); stV = lambda r: np.clip(0.055 * r + 0.10, 0.17, 0.42)
    aO, aL = polja_zil(zil["a"], GS, stA); vO, vL = polja_zil(zil["v"], GS, stV)
    for k, l in zil.items():
        for (p, r, _), ime in zip(l, imena[k]):
            d = GS.vz(pol["Os"], p) - r
            if d.min() < -0.2 and GS.vz(pol["Os"], p).min() < 0.3: print("  žila v steni votlega sistema:", k, ime, d.min().round(2), "os", GS.vz(pol["Os"], p).min().round(2), p[d.argmin()].round(1))
    vm = -(pol["Os"] - 0.12); aO = smax(aO, vm, 0.25).astype(np.float32); aL = smax(aL, vm + 0.28, 0.25).astype(np.float32); vO = smax(vO, vm, 0.25).astype(np.float32); vL = smax(vL, vm + 0.26, 0.25).astype(np.float32)  # žile se ognejo steni čašic in meha
    ujem = -(aO - 0.10); vO = smax(vO, ujem, 0.25).astype(np.float32); vL = smax(vL, ujem + 0.26, 0.25).astype(np.float32)  # vena se ob križanju ugrezne okoli arterije
    for X_, ime in ((aO, "A"), (vO, "V")): d = GS.vz(X_, np.vstack([p for k, l in zil.items() if k != ime.lower() for p, r, _ in l])) - np.concatenate([r for k, l in zil.items() if k != ime.lower() for p, r, _ in l]); print(ime, "najmanjša reža do druge žile", d.min().round(2), "mm; pod 0:", int((d < 0).sum()))
    np.savez(f"{m}/zile.npz", aO=aO, aL=aL, vO=vO, vL=vL); pickle.dump(dict(zil=zil, imena=imena, M=M), open(f"{m}/zile.pkl", "wb"))


if __name__ == "__main__": main(sys.argv[1])
