"""Ledvica 56, korak 1: anatomija leve ledvice kot polja razdalj (mm). Os x = lateralno, y = navzgor, z = naprej.
Razporeditev sedmih papil v ravnini prereza in njihove osi so iz HuBMAP HRA (VH, leva ledvica); vse drugo je lastna gradnja.
Raba: python anatomija.py <mapa>  → polja.npz, zile.pkl"""
import sys, os, pickle, numpy as np, numba as nb
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf, gaussian_filter1d as g1
from scipy.spatial import cKDTree
from orodja import *

rng = np.random.default_rng(56)
# papile: (konica, os proti skorji); prvih sedem leži v ravnini prereza (vrstni red a, b, c, e, g, h, i)
PAP = [((1.4, 19.0), (-.4983, .867)), ((10.6, 23.2), (.4983, .867)), ((15.0, 14.0), (.9243, .3818)), ((16.9, -.1), (.9988, -.0499)), ((14.4, -12.2), (.9243, -.3818)), ((11.3, -21.9), (.4512, -.8924)), ((2.6, -25.9), (-.3987, -.9171))]
PC = np.array([(*c, Z0) for c, _ in PAP] + [(11.4, .2, 6.8), (11.4, -.3, -5.2)])
PU = e(np.array([(*u, 0.0) for _, u in PAP] + [(.86, .02, .5), (.86, 0, -.5)]))
RP = 2.1; KOT = np.tan(np.radians(np.array([30, 27, 19.5, 19, 19.5, 27, 30, 22, 22.0]))); SKORJA = 8.7; STEBER = 2.3; DNO = 2.2  # polmer konice, polkot, debelina skorje, polovica stebra, globina čašice
OBRIS = [(2.5, 54), (15, 51.2), (26.5, 41.5), (34, 26), (37.2, 8), (36.8, -9), (33, -26), (25, -41), (14.5, -51), (3.5, -54), (-6.5, -50.6), (-13, -41.5), (-15.6, -30.5), (-13.6, -20.5), (-9.0, -11), (-7.5, -2), (-9.4, 7), (-14.8, 15.5), (-20.2, 26), (-19.6, 39.5), (-10.5, 50.2)]
SINUS = [(-40, 14.5), (-24, 13.6), (-15.5, 14.0), (-9.0, 16.6), (-4.0, 20.3), (0, 22.0), (4.4, 23.0), (6.3, 23.5), (8.2, 24.4), (12.2, 25.5), (13.7, 22.4), (14.7, 20.2), (16.9, 17.6), (17.2, 14.0), (17.6, 10.2), (18.3, 7.0), (19.4, 3.4), (19.4, -3.4), (18.4, -6.4), (17.0, -9.4), (16.4, -13), (15.9, -16), (15.1, -18.3), (14.2, -23.0), (11.0, -24.6), (8.6, -26.4), (7.0, -27.9), (2.8, -28.2), (-1.6, -26.4), (-5.5, -22.6), (-10, -18.8), (-16, -18.4), (-24, -18.6), (-40, -19)]

NAKLON = 0.42; CAS = 0.72  # papila je top stožec (naklon ob konici); CAS = širina špranje med papilo in steno čašice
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
            t = T[i, k]; r = R[i, k]; kon = (r - rp - (t * NAKLON + max(t - 3.0, 0.0) * (kot[k] - NAKLON) + max(min(t - 3.0, 7.0), 0.0) * 0.06)) * ck[k] if t > 0 else np.sqrt(r * r + 2.1 * t * t) - rp; w = min(max(t / 7, 0.0), 1.0); w = w * w * (3 - 2 * w); s = steber * w + 0.55 * (1 - w) - ((d2 if k == j1 else d1) - ras[k]) * 0.55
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
KR = {k: np.array(v) for k, v in dict(zg=(3.6, 10.2, .4), sr=(7.6, -.6, .5), sp=(3.4, -11.6, .3), meh=(-3.0, -2.0, -.3)).items()}  # stikališča velikih čašic
def _vrat(k, cilj, r=.98): c, u = PC[k], PU[k]; return ([c - u * 1.9, c - u * 4.4, (c - u * 6.0) * .45 + KR[cilj] * .55, KR[cilj]], [1.75, r, r * 1.04, 1.7])
VOTLO = [_vrat(0, "zg"), _vrat(1, "zg"), _vrat(2, "zg"), _vrat(3, "sr", 1.0), _vrat(4, "sp"), _vrat(5, "sp"), _vrat(6, "sp"), _vrat(7, "sr", .9), _vrat(8, "sr", .9),
    ([KR["zg"], (2.2, 5.6, .2), (-2.2, -.4, -.2)], [2.15, 1.18, 2.9]), ([KR["sr"], (3.6, -1.3, .1), (-2.0, -2.0, -.3)], [2.0, 1.12, 2.7]), ([KR["sp"], (1.7, -7.8, .1), (-2.6, -3.4, -.3)], [2.15, 1.18, 2.9]),
    ([(-2.4, -1.8, -.3), (-6.8, -4.4, -.7), (-11.6, -8.0, -.8), (-15.2, -12.4, -.4), (-17.6, -17.0, .1), (-18.9, -21.2, .5), (-19.7, -25.2, .6)], [3.5, 4.0, 3.65, 2.85, 2.05, 1.38, 1.0]),  # lijak do pieloureteričnega stika: v prerezu ostane svetlina odprta do y ≈ −33 mm
    ([(-18.9, -21.2, .5), (-20.0, -27.0, .55), (-20.5, -32.5, .1), (-20.3, -40, -2.2), (-19.6, -50, -3.6), (-20.4, -64, -4.4), (-19.6, -76, -4.8)], [1.32, .90, .94, 1.04, 1.06, 1.08, 1.06]),
]


def casice(P):
    """Skodelice malih čašic: papila, odmaknjena za špranjo, z zaobljenim forniksom na globini DNO."""
    f = np.full(len(P), 9.0, np.float32)
    for c, u in zip(PC, PU): d = P - c; t = d @ u; r = np.sqrt(np.maximum((d * d).sum(1) - t * t, 0)); q = np.where(t > 0, (r - RP - CAS - NAKLON * t) * .92, np.sqrt(r * r + 1.5 * t * t) - RP - CAS); f = np.minimum(f, smax(q, t - DNO, .8))
    return f


def votlo(G):
    """Svetlina čašic, meha in sečevoda (papile še niso odštete) in ista z vratom zadnje čašice (ta ima le zunanjo steno: odprtina, gledana v globino, je bila videti kot mehurček)."""
    L = G.prazno(); K = G.prazno()
    for i, (P, r) in enumerate(VOTLO): p, q = krivulja(P, r, 0.6); G.cev(K if i == 8 else L, p, q, 0.35 if i == len(VOTLO) - 1 else 1.0)
    L = smin(L, G.po_kosih(casice), 1.0).astype(np.float32); return L, smin(L, K, 1.0).astype(np.float32)


def dvojno(G, f, kos=24):
    A = G.prazno(); B = G.prazno()
    for i in range(0, G.n[0], kos): a, b = f(G.tocke(i, i + kos)); A[i : i + kos] = a.reshape(-1, *G.n[1:]); B[i : i + kos] = b.reshape(-1, *G.n[1:])
    return A, B


def SIRNAD(u): return 4.3 + 4.6 * np.exp(-(((np.asarray(u) - .47) / .15) ** 2)) - 1.1 * np.clip(np.asarray(u) - .7, 0, 1) / .3  # širina nadledvičnice v čelni ravnini: vitka kraka in debelejše telo


def brazda(N, L, s, U=(.13, .18, .23, .28)):
    """Točke na sprednji ploskvi nadledvične žleze ob spodnjem polu (tu se nadledvična vena ugrezne v žlezo)."""
    t = np.gradient(np.stack([g1(L[:, k], 12) for k in (0, 1)], 1), axis=0); n = e(np.c_[-t[:, 1], t[:, 0]]); n *= np.sign((n * (L - [5, 0])).sum(1).mean()); out = []; z = np.arange(-2, 9, .1)
    for u in U: h = SIRNAD(u) * .5; p = [np.interp(u, s, L[:, k]) + np.interp(u, s, n[:, k]) * h for k in (0, 1)]; v = GN.vz(N, np.c_[np.tile(p, (len(z), 1)), z]); out.append((*p, z[np.flatnonzero(v < 0)[-1]]))
    return np.array(out)


def zile_osnova(S, B, SR):
    """Poti arterije in vene (vozlišča). Spredaj vena, za njo sprednja veja arterije, meh, za mehom le zadnja veja arterije. AP in VP: veje, ki v prerezu tečejo drugače.
    Medlobarni par leži v ravnini prereza na sredini stebra (mesto, kjer sta sosednji piramidi enako daleč); s = razdalja od konic."""
    M = {}; sv = np.arange(-2, 40, 0.2); ov = np.arange(-4, 4.01, 0.1)
    for ime, i, j in (("ab", 0, 1), ("bc", 1, 2), ("ce", 2, 3), ("eg", 3, 4), ("gh", 4, 5), ("hi", 5, 6)):
        m = (PC[i] + PC[j]) / 2; w = e(PU[i] + PU[j]); n = np.array([-w[1], w[0], 0])  # n kaže proti prvi piramidi
        Q = (m + sv[:, None, None] * w + ov[None, :, None] * n).reshape(-1, 3); f = piramide(Q, GB.vz(S, Q))[0]; d = np.abs(f[:, i] - f[:, j]).reshape(len(sv), -1); o = ov[d.argmin(1)]; o = np.clip(o, -2, 2); j3 = int(np.argmax(sv > 4)); o[:j3] = o[j3 : j3 + 8].mean(); o = g1(o, 12, mode="nearest"); M[ime] = (m, w, n, o if ime in ("ce", "eg") else o * st(-1.5, 5.0, sv))
    st_ = lambda ime, s, o, z=0.0: M[ime][0] + M[ime][1] * s + M[ime][2] * (o + np.interp(s, sv, M[ime][3])) + np.array([0, 0, z - .20])
    S0 = {im: float(sv[np.argmax((GB.vz(S, m + sv[:, None] * w) > -SKORJA - 0.4) & (sv > 5))]) for im, (m, w, _, _) in M.items()}; print("vrh stebra", {k: round(v, 1) for k, v in S0.items()})  # medlobarna žila sega do meje skorje
    da = .70; dv = -.74; A, V = {}, {}
    def steber(D, ime, pred, rp, vr, stars):  # sinus → osnova stebra → sredina stebra v ravnini prereza → meja skorje
        o, r, R = (da, .56, .38) if vr == "a" else (dv, .66, .40); sirok = ime in ("ce", "eg"); zn = -1 if vr == "a" else 1; q = S0[ime] - (.55 if vr == "a" else -.35)
        noter = [st_(ime, -1.4, o * .8, zn * 1.3), st_(ime, .8, o, zn * .25)] if sirok else [st_(ime, -1.9, o * .8, zn * 3.1), st_(ime, .3, o * .9, zn * 1.15), st_(ime, 2.3, o, zn * .15)]
        sr = [st_(ime, s, o) for s in np.arange(3.0 if sirok else 4.6, q - 1.6, 2.6)] + [st_(ime, q, o, .52 if vr == "v" else -.08)]; D[ime] = (pred + noter + sr, list(rp) + [r * 1.12] * len(noter) + list(np.linspace(r, R, len(sr))), stars)
    A["deblo"] = ([(-48, 2.4, -6.0), (-40, 4.3, -3.2), (-31, 6.5, -1.4), (-25, 7.9, -1.1), (-20.5, 8.9, -1.4)], [3.05, 3.0, 2.9, 2.6, 2.1], None)
    A["zad"] = ([(-20.5, 8.9, -1.4), (-15.8, 9.9, -3.2), (-10.8, 9.4, -5.2), (-6.0, 4.4, -7.3)], [1.85, 1.8, 1.7, 1.55], "deblo")
    A["zg"] = ([(-14.0, 10.4, -3.8), (-9.6, 12.2, -4.6), (-5.0, 13.4, -4.7), (-1.0, 14.6, -4.8)], [1.6, 1.45, 1.35, 1.25], "zad")
    steber(A, "ab", [(-1.0, 14.6, -4.8), (3.0, 17.0, -4.8)], [1.05, .8], "a", "zg")
    steber(A, "bc", [(-1.0, 14.6, -4.8), (5.0, 14.9, -5.4), (10.0, 16.6, -4.8)], [1.05, .88, .75], "a", "zg")
    steber(A, "ce", [(-6.0, 4.4, -7.3), (.4, 4.6, -7.2), (6.6, 5.7, -5.4), (11.4, 6.3, -2.8)], [1.3, 1.1, .92, .76], "a", "zad")
    steber(A, "eg", [(-6.0, 4.4, -7.3), (-.4, -2.6, -7.8), (6.0, -4.6, -5.8), (11.2, -5.5, -2.8)], [1.3, 1.1, .92, .76], "a", "zad")
    A["sp"] = ([(-6.0, 4.4, -7.3), (-5.2, -4.4, -8.2), (-3.6, -11.4, -6.8), (-1.8, -16.6, -4.8)], [1.5, 1.45, 1.35, 1.2], "zad")
    steber(A, "gh", [(-3.6, -11.4, -6.8), (3.6, -14.8, -5.6), (9.6, -15.8, -4.9)], [1.1, .9, .75], "a", "sp")
    steber(A, "hi", [(-1.8, -16.6, -4.8), (2.6, -20.0, -4.9)], [1.05, .8], "a", "sp")
    A["zg-med"] = ([(-9.6, 12.2, -4.6), (-7.4, 14.6, -2.2), (-5.5, 16.8, Z0 - .12), (-5.0, 18.6, Z0 - .02), (-5.2, 20.4, Z0 - .10)], [1.0, .75, .56, .50, .42], "zg")
    A["sp-med"] = ([(-1.8, -16.6, -4.8), (-2.9, -19.8, -2.2), (-3.3, -22.6, Z0 - .12), (-3.4, -25.2, Z0 - .02), (-3.6, -27.6, Z0 - .10)], [1.0, .75, .56, .50, .42], "sp")
    A["spr"] = ([(-20.5, 8.9, -1.4), (-16.2, 8.4, 2.0), (-11.0, 5.6, 4.2), (-4.6, 3.0, 5.2), (2.0, 2.4, 5.4), (8.4, 3.4, 6.6)], [1.9, 1.9, 1.7, 1.35, .85, .32], "deblo")
    A["spr-sp"] = ([(-11.0, 5.6, 4.2), (-6.6, -3.0, 5.4), (-1.4, -10.0, 5.0), (4.4, -15.6, 5.4)], [1.45, 1.25, .85, .32], "spr")
    A["spr-zg"] = ([(-11.0, 5.6, 4.2), (-6.4, 10.4, 4.8), (.0, 14.6, 5.2), (5.0, 17.4, 5.6)], [1.35, 1.12, .75, .32], "spr")
    V["deblo"] = ([(-46, -4.8, 8.6), (-38, -4.0, 5.0), (-31, -2.6, 3.7), (-23.8, -.7, 5.9), (-19.0, .6, 7.6)], [5.0, 4.9, 4.7, 4.1, 3.3], None)
    V["zg"] = ([(-19.0, .6, 7.6), (-14.4, 4.6, 8.4), (-9.0, 9.0, 8.4), (-3.0, 12.4, 8.0)], [2.75, 2.35, 2.1, 1.7], "deblo")
    V["zg-med"] = ([(-18.0, 1.4, 7.6), (-14.4, 7.8, 7.4), (-9.8, 12.8, 4.8), (-7.0, 16.0, 2.4), (-6.2, 18.4, 1.15), (-6.4, 20.8, Z0 - .05)], [1.6, 1.25, .92, .68, .52, .40], "zg")
    steber(V, "ab", [(-3.0, 12.4, 8.0), (2.0, 16.6, 6.8)], [1.35, 1.0], "v", "zg")
    steber(V, "bc", [(-3.0, 12.4, 8.0), (4.6, 14.6, 7.0), (10.2, 17.0, 5.4)], [1.35, 1.1, .9], "v", "zg")
    steber(V, "ce", [(-5.6, 11.0, 8.2), (-.4, 8.6, 8.2), (7.0, 6.6, 6.0), (12.0, 6.0, 3.4)], [1.6, 1.35, 1.1, .85], "v", "zg")
    V["sp"] = ([(-19.0, .6, 7.6), (-13.8, -2.6, 8.6), (-7.6, -7.0, 8.4), (-3.0, -12.4, 7.8)], [2.75, 2.35, 2.1, 1.7], "deblo")
    steber(V, "eg", [(-4.9, -9.8, 8.1), (.6, -7.4, 8.0), (7.6, -6.6, 5.8), (12.0, -6.9, 3.4)], [1.6, 1.35, 1.1, .85], "v", "sp")
    steber(V, "gh", [(-3.0, -12.4, 7.8), (4.0, -14.6, 6.8), (9.6, -16.6, 5.2)], [1.35, 1.1, .9], "v", "sp")
    steber(V, "hi", [(-3.0, -12.4, 7.8), (1.6, -18.6, 6.4)], [1.35, 1.0], "v", "sp")
    V["sp-med"] = ([(-3.0, -12.4, 7.8), (-3.6, -17.2, 5.8), (-3.9, -21.2, 2.7), (-4.4, -24.4, 1.05), (-4.7, -27.3, Z0 - .05)], [1.3, 1.0, .72, .56, .40], "sp")
    V["nadledvicna"] = ([(-33, -2.2, 7.0), (-32.6, 6.0, 7.2), (-30.4, 15.0, 6.2), (-27.6, 22.0, 5.4), *(B + np.array([0, 0, 1.0]) * np.array([.35, -.25, -1.1, -2.2])[:, None])], [1.5, 1.35, 1.25, 1.12, 1.0, .85, .65, .45], "deblo")
    V["nadledvicnaP"] = ([(-33, -2.2, 7.0), (-32.6, 6.0, 7.0), (-30.0, 14.0, 5.6), (-26.6, 20.4, 3.0), *SR], [1.5, 1.35, 1.2, 1.0, .72, .60, .50, .42, .32], "deblo")
    V["gonadna"] = ([(-36, -4.8, 4.0), (-35.6, -11.0, 5.4), (-34.6, -19.0, 5.2), (-34.2, -27.0, 4.4)], [1.6, 1.4, 1.35, 1.35], "deblo")
    # ---- prerez: vene tečejo skozi maščobo med čašicami do obeh velikih vej, zadnja dva para spredaj čez odprte čašice; sprednji segmentni arteriji (ce, eg) prečkata odprti meh spredaj
    AP, VP = {}, {}; Z = Z0
    def stebP(D, ime, pred, rp, vr, stars): K = {}; steber(K, ime, [], [], vr, stars); P, r, _ = K[ime]; n = 2 if ime in ("ce", "eg") else 3; o = da if vr == "a" else dv; noter = [st_(ime, -1.7, o * .8, .55), st_(ime, .9, o, .12)]; D[ime] = (pred + noter + P[n:], list(rp) + [r[0]] * 2 + r[n:], stars)
    AP["spr"] = ([(-20.5, 8.9, -1.4), (-16.0, 8.7, -.5), (-11.5, 8.2, .3)], [1.9, 1.8, 1.55], "deblo")
    stebP(AP, "ce", [(-11.5, 8.2, .3), (-5.0, 8.3, .8), (2.6, 8.0, 2.0), (8.5, 7.3, 1.2)], [1.3, 1.1, .95, .8], "a", "spr")
    stebP(AP, "eg", [(-11.5, 8.2, .3), (-6.8, 4.4, 1.9), (-1.6, -.4, 2.25), (3.2, -3.6, 2.1), (9.0, -4.9, 1.2)], [1.3, 1.15, 1.02, .9, .78], "a", "spr")
    VP["zg"] = ([(-19.0, .6, 7.6), (-14.6, 4.6, 6.6), (-10.0, 8.5, 4.0), (-5.5, 11.2, 2.4)], [2.65, 2.15, 1.9, 1.65], "deblo")
    stebP(VP, "bc", [(-5.5, 11.2, 2.4), (-1.0, 13.0, 1.5), (4.2, 13.9, 2.15), (8.2, 15.4, 1.7)], [1.45, 1.25, 1.05, .92], "v", "zg")
    stebP(VP, "ab", [(2.0, 13.5, 1.9), (4.9, 14.9, 2.0), (5.9, 17.0, 1.3)], [1.05, .92, .82], "v", "bc")
    stebP(VP, "ce", [(-5.5, 11.2, 2.4), (-4.4, 8.2, 3.3), (-2.0, 5.8, 2.7), (2.4, 4.6, 2.25), (8.5, 5.2, 1.1)], [1.35, 1.2, 1.12, 1.0, .85], "v", "zg")
    VP["zg-med"] = ([(-10.0, 8.5, 4.0), (-8.7, 12.4, 2.9), (-7.0, 16.0, 2.0), (-6.2, 18.4, 1.0), (-6.4, 20.8, Z - .12)], [1.2, .95, .72, .54, .40], "zg")
    VP["sp"] = ([(-19.0, .6, 7.6), (-14.6, -2.6, 6.4), (-9.8, -6.4, 3.8), (-5.6, -9.8, 2.7)], [2.55, 2.0, 1.75, 1.55], "deblo")
    stebP(VP, "eg", [(-5.6, -9.8, 2.7), (-1.4, -8.6, 2.3), (3.2, -7.4, 2.25), (8.8, -6.6, 1.1)], [1.3, 1.12, 1.0, .85], "v", "sp")
    stebP(VP, "gh", [(-5.6, -9.8, 2.7), (-1.4, -12.2, 1.6), (3.4, -14.1, 2.15), (7.8, -15.3, 1.7)], [1.4, 1.25, 1.05, .92], "v", "sp")
    stebP(VP, "hi", [(1.4, -13.4, 1.9), (4.7, -15.6, 2.0), (5.9, -18.8, 1.3)], [1.05, .92, .82], "v", "gh")
    VP["sp-med"] = ([(-1.4, -12.2, 1.6), (-2.8, -16.6, 1.5), (-3.9, -21.2, 1.3), (-4.4, -24.4, .9), (-4.7, -27.3, Z - .12)], [1.1, .9, .74, .56, .40], "gh")
    return A, V, AP, VP, M, S0


def razmakni(poti, OUT, STARS, n=260):
    """Rahlo odmakne poti, da se žili različnih dreves in stene votlega sistema ne dotikajo; pritrjene ostanejo točke v stebrih in prosti konci."""
    X = [p.copy() for _, _, p, _, _ in poti]; R = [r for _, _, _, r, _ in poti]; W = [w for *_, w in poti]; vr = np.concatenate([np.full(len(p), i) for i, p in enumerate(X)]); dr = np.concatenate([np.full(len(p), poti[i][0] == "v") for i, p in enumerate(X)]); r = np.concatenate(R); w = np.concatenate(W); lom = np.cumsum([0] + [len(p) for p in X]); P = np.vstack(X); P0 = P.copy()
    for it in range(n):
        F = np.zeros_like(P); T = cKDTree(P); par = T.query_pairs(8.0, output_type="ndarray"); a, b = par.T; m = dr[a] != dr[b]; a, b = a[m], b[m]; d = P[a] - P[b]; L = np.linalg.norm(d, axis=1) + 1e-6; q = r[a] + r[b] + np.clip(np.minimum(r[a], r[b]) * .5 - .2, .08, .55) - L; m = q > 0; a, b, d, q, L = a[m], b[m], d[m], q[m], L[m]; s = d / L[:, None] * q[:, None] * 0.25; np.add.at(F, a, s); np.add.at(F, b, -s)
        q = r + 0.45 - GS.vz(OUT, P); m = q > 0; F[m] += GS.grad(OUT, P[m]) * np.minimum(q[m], 1.5)[:, None] * 0.35; mag = np.linalg.norm(F, axis=1, keepdims=True); F *= np.minimum(1, 0.5 / (mag + 1e-9))
        for i in range(len(X)): s = slice(lom[i], lom[i + 1]); F[s] = g1(F[s], 1.6, axis=0, mode="nearest"); F[s] += (g1(P[s], 1.5, axis=0, mode="nearest") - P[s]) * 0.25
        P += F * w[:, None]
        for i, (vrsta, ime, p, _, _) in enumerate(poti):  # začetek veje ostane na starševski žili
            st_ = STARS.get((vrsta, ime))
            if st_ is not None: j = next(k for k, x in enumerate(poti) if x[0] == vrsta and x[1] == st_); q = P[lom[j] : lom[j + 1]]; z = q[np.linalg.norm(q - P[lom[i]], axis=1).argmin()]; dz = z - P[lom[i]]; k = min(8, lom[i + 1] - lom[i]); P[lom[i] : lom[i] + k] += dz * np.linspace(1, 0, k)[:, None]
    print("največji premik poti", np.linalg.norm(P - P0, axis=1).max().round(2)); return [P[lom[i] : lom[i + 1]] for i in range(len(X))]



def locne(PYR, zac, sklenjeno):
    """Ločne žile v ravnini prereza: po robu vsake piramide (izočrta njenega polja) od žile na eni strani čez osnovo do žile na drugi.
    Vena je sklenjen lok (sklenjeno = False: s premorom na sredini), arteriji z obeh strani se stanjšata do konic. zac(vrsta, veja) = (zadnja, predpredzadnja točka) medlobarne žile."""
    from skimage.measure import find_contours
    h = 0.2; x = np.arange(-30, 42, h); y = np.arange(-58, 58, h); X, Y = np.meshgrid(x, y, indexing="ij"); f = PYR(np.stack([X, Y, np.full_like(X, Z0)], -1).reshape(-1, 3))[0]; out = []
    sos = [("zg-med", "ab"), ("ab", "bc"), ("bc", "ce"), ("ce", "eg"), ("eg", "gh"), ("gh", "hi"), ("hi", "sp-med")]
    for vr, niv, r0 in (("a", .24, .35), ("v", 1.0, .32)):
        for k in range(7):
            c = max(find_contours(f[:, k].reshape(X.shape), niv), key=len)[:-1] * h + [x[0], y[0]]; c = np.stack([g1(c[:, i], 2.0, mode="wrap") for i in (0, 1)], 1); t = (c - PC[k][:2]) @ PU[k][:2]; n = len(c); E = [zac(vr, v) for v in sos[k]]; J = [int(np.where(t > DNO + 1.2, np.linalg.norm(c - E_[0][:2], axis=1), 99).argmin()) for E_ in E]
            a = np.arange(J[0], J[0] + (J[1] - J[0]) % n + 1) % n; b = np.arange(J[0], J[0] - (J[0] - J[1]) % n - 1, -1) % n; I = a if t[a].max() > t[b].max() and len(a) > 5 and t[a].min() > t[b].min() else b; L = c[I]; m = len(L); med = [v.endswith("med") for v in sos[k]]
            if vr == "v" and sklenjeno: kosi = [(0, 0, m, 1)]
            elif vr == "v": kosi = [(0, 0, m // 2 - 6, 1), (1, m - 1, m // 2 + 6, -1)]
            else: d = (.56, .36) if med[0] else (.36, .56) if med[1] else (.46, .46); kosi = [(0, 0, int(m * d[0]), 1), (1, m - 1, m - 1 - int(m * d[1]), -1)]
            for str_, i0, i1, sm in kosi:
                q = L[np.arange(i0, i1, sm)[6::4]]; u = np.linspace(0, 1, len(q)); s_ = np.arange(len(q)) * .8 + 1.2; L_ = np.gradient(q, axis=0); L_ = e(np.c_[-L_[:, 1], L_[:, 0]]); L_ *= np.sign(((q - PC[k][:2]) * L_).sum(1).sum())  # L_ kaže iz piramide
                q = q + L_ * ((sum3(np.c_[q, 0 * q[:, 0]], 3.2, 2, 5) - .5) * .50 * np.sin(np.pi * u) ** .5)[:, None]; cel = vr == "v" and sklenjeno  # obe žili vijugata skupaj
                rz = .19 + (r0 - .19) * np.abs(np.linspace(-1, 1, len(q))) ** 1.6 if cel else .175 + (r0 - .175) * (1 - u) ** 1.05; rz = np.maximum(rz * (1 + (.45 if vr == "v" else .20) * (sum3(np.c_[q, 0 * u], 3.5, 2, 71) - .5)), .17); z = Z0 + .17 - .52 * rz  # polmer nad korakom mreže (sicer se cev razdrobi v kroglice); žila je do polovice ugreznjena v rez
                if vr == "a" and str_ == 0 and not med[0]: z -= .28 * np.exp(-(((s_ - 1.2) / 1.6) ** 2))  # arterija gre pod vejo vene, ki leži ob drugi piramidi
                if vr == "v": z += .45 * np.exp(-((s_ / 1.7) ** 2)) * (not med[str_]) + (.52 * np.exp(-((s_[::-1] / 1.7) ** 2)) * (not med[1]) if sklenjeno else 0)
                Q = np.vstack([E[str_][1], E[str_][0], np.c_[q, z]] + ([E[1][0], E[1][1]] if cel else [])); R = np.r_[r0, r0, rz, [r0, r0] if cel else []]
                p, r = krivulja(Q, R, .45); p = np.stack([g1(p[:, i], 1.6, mode="nearest") for i in range(3)], 1); out.append((vr, f"loc-{k}-{sos[k][str_]}", p, r))
    return out


def zgladi(p, s): u = np.linspace(0, 1, len(p))[:, None]; q = g1(p, s, axis=0, mode="nearest"); return q + (p[0] - q[0]) * (1 - u) ** 6 + (p[-1] - q[-1]) * u**6  # brez lomov; konca ostaneta


def polja_zil(poti, G, stena):
    """Zunanje in notranje polje drevesa; stena(r) = debelina stene."""
    O = G.prazno(); L = G.prazno(); vrst = sorted(poti, key=lambda x: -x[1].max())
    for p, r, lum in vrst:  # lum = koliko točk poti ima svetlino
        s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; zlit = np.clip(r * (0.32 + 0.42 * np.exp(-s / (1.6 * r[0]))), 0.05, 1.6); G.cev(O, p, r, zlit)  # mehak prehod v starševsko žilo; dlje polmer ostane r
        if lum: G.cev(L, p[:lum], np.maximum(r - stena(r), 0.12)[:lum], zlit[:lum])
    return O, L


def nadledvicnica(S):
    """Leva nadledvičnica: polmesečast list na zgornjem medialnem polu (spodnji rob ob ledvici), brazda spredaj, režnjasta."""
    C = obris(OBRIS); i0 = np.linalg.norm(C - [-20.4, 21.5], axis=1).argmin(); i1 = np.linalg.norm(C - [9.5, 53.2], axis=1).argmin()
    if i1 < i0: C = np.roll(C, -i0, 0); i1 = (i1 - i0) % len(C); i0 = 0
    L = C[i0 : i1 + 1]; s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(L, axis=0), axis=1))]; s /= s[-1]; T = cKDTree(L)
    def f(P):
        P = P.astype(float); W = P + (np.stack([sum3(P, 8, 2, 7 * k) for k in range(3)], 1) - 0.5) * 1.5; d, j = T.query(W[:, :2]); u = s[j]; h = np.abs(GB.vz(S, W)) * np.sign(GB.vz(S, W)); zr = W[:, 2] - 0.9 - 0.8 * np.sin(u * 3.1)
        kon = np.where(j == 0, np.linalg.norm(W[:, :2] - L[0], axis=1), np.where(j == len(L) - 1, np.linalg.norm(W[:, :2] - L[-1], axis=1), 0))
        kr = np.sqrt(np.clip(1 - np.clip((u - .80) / .20, 0, 1) ** 2, .05, 1)) * np.sqrt(np.clip(1 - np.clip((.10 - u) / .10, 0, 1) ** 2, .12, 1)); vis = SIRNAD(u) * kr + .6; h0 = -.6; mid = h0 + vis / 2; q = (h - mid) / (vis / 2); deb = (.35 + .65 * kr) * 2.3 + 3.4 * kr * st(1.05, -0.9, q) * (0.55 + 0.45 * np.sin(np.pi * np.clip(u, 0.06, 0.94)))
        a = (np.maximum(np.abs(q), 0) ** 2.4 + (np.abs(zr) / deb) ** 2.4) ** (1 / 2.4); g = 1 / (vis / 2) * 0.5 + 0.5 / deb; F = (a - 1) / g; F = np.maximum(F, h0 - h); F = smax(F, kon * 0.9 - 1.6, 2.4)
        br = np.exp(-(((q - 0.05 - 0.05 * np.sin(u * 9)) * vis / 2 / 0.75) ** 2)) * st(0.1, 0.3, u) * st(0.95, 0.75, u); F = F + br * 1.0 * (zr > 0) * st(0.3, 1.6, zr)  # hilusna brazda spredaj
        ce = celice(W, 3.0); F = F - 0.42 * (np.clip(1 - ce[:, 0], 0, 1) - 0.5) + (sum3(P, 1.7, 2) - 0.5) * 0.45; return F
    F = GN.po_kosih(f); return gf(F, 1.3), dict(L=L, s=s)


def podlaga(m):
    """Ledvica, votli sistem, sinus in nadledvičnica (počasni del; shrani osnova.npz)."""
    S = telo(); print("ledvica", [round(float(np.ptp(GB.osi()[c][np.any(S < 0, axis=tuple(k for k in range(3) if k != c))])), 1) for c in range(3)], "mm")
    PYR = lambda P: piramide(P, GB.vz(S, P))
    # votli sistem v obeh mrežah
    pol = {}
    for ime, G in (("s", GS), ("m", GM)):
        L, Lz = votlo(G); y = G.osi()[1]; w = (0.50 + 0.28 * st(-14, -19, y) + 0.14 * st(-21, -27, y))[None, :, None].astype(np.float32); O = Lz - w; pap, t = dvojno(G, lambda P: najblizja(*piramide(P, np.full(len(P), -99.0))[:2])); pap = np.maximum(pap, t - 13.0)  # stožec piramide velja le v ledvici (ne reže sečevoda)
        if ime == "s": konec = np.where(pap < 3.0, np.minimum(t - DNO - 0.7, 3.0 - pap), -9).astype(np.float32)  # za robom čašice je tkivo stebra, ne sinus
        if ime == "m":
            p, q = krivulja(*VOTLO[-1], .6); x_, y_, z_ = G.xyz(); yy = y_.ravel(); o = np.argsort(p[:, 1]); cx, cz = [np.interp(yy, p[o, 1], p[o, c])[None, :, None] for c in (0, 2)]; fi = np.arctan2(z_ - cz, x_ - cx); L = (L + .46 * (.5 + .5 * np.cos(5 * fi + .6)) * st(-40, -50, yy)[None, :, None] * np.minimum(1, np.hypot(x_ - cx, z_ - cz) / .5)).astype(np.float32)
        pol["L" + ime] = smax(L, -pap, 0.25).astype(np.float32); pol["O" + ime] = smax(O, -pap + 0.05, 0.25).astype(np.float32); pol["T" + ime] = O.astype(np.float32)
    # sinus: napihnjen obris okrog votlega sistema, odprt v hilus
    C = obris(SINUS); x, y, z = GS.osi(); X, Y = np.meshgrid(x, y, indexing="ij"); d2 = razdalja2(C, np.stack([X, Y], -1).reshape(-1, 2)).reshape(X.shape); D = 7.5; q = np.maximum(0, 1 + gf(d2, 2.0) / D)[:, :, None]; zz = (z - 0.9)[None, None, :]; H = np.where(zz > 0, 10.8, 9.6); f = np.power(q**2.4 + (np.abs(zz) / H) ** 2.4, 1 / 2.4) - 1; g = np.sqrt(sum(a * a for a in np.gradient(f.astype(np.float32), GS.k))) + 1e-3; sin = (f / g).astype(np.float32)
    sin = smin(sin, pol["Ts"] - 0.05, 1.0); fp = dvojno(GS, lambda P: najblizja(*PYR(P)[:2]))[0]; sin = smax(sin, -fp + 0.0, 0.6).astype(np.float32); sin = np.minimum(gf(np.maximum(sin, konec), 1.6), pol["Os"]).astype(np.float32)
    N_, nad = nadledvicnica(S); np.savez(f"{m}/osnova.npz", S=S, sin=sin, N=N_, nadL=nad["L"], nads=nad["s"], **pol)


def main(m):
    if not os.path.exists(f"{m}/osnova.npz") or "--vse" in sys.argv: podlaga(m)
    d = dict(np.load(f"{m}/osnova.npz")); S = d["S"]; pol = d; PYR = lambda P: piramide(P, GB.vz(S, P)); L_, s_ = d["nadL"], d["nads"]; nL = np.stack([g1(L_[:, k], 12) for k in (0, 1)], 1); nr = np.gradient(nL, axis=0); nr = e(np.c_[-nr[:, 1], nr[:, 0]]); nr *= np.sign((nr * (nL - [5, 0])).sum(1).mean())
    SR = [(*[np.interp(u, s_, L_[:, k]) + np.interp(u, s_, nr[:, k]) * SIRNAD(u) * q for k in (0, 1)], Z0 + h) for u, q, h in ((.05, .60, .35), (.14, .50, -.10), (.23, .50, -.22), (.33, .50, -.40), (.43, .50, -.6))]
    A, V, AP, VP, M, S0 = zile_osnova(S, brazda(d["N"], L_, s_), SR); poti = []; STARS = {}
    for vr, D_ in (("a", A), ("v", V)):
        for ime, (P, r, stars) in D_.items():
            p, q = krivulja(P, r, 0.6); STARS[(vr, ime)] = stars; w = np.ones(len(p))
            if stars is None: w *= np.clip(np.linalg.norm(p - p[0], axis=1) / 30, 0, 1)
            if ime in M: j = int(np.argmax((p - M[ime][0]) @ M[ime][1] > 1.2)); w[j:] = 0; i = max(0, j - 16); w[i:j] = st(1, 0, np.linspace(0, 1, j - i))
            if ime.endswith("med"): i = min(21, len(w)); w[-i:] = st(1, .1, np.linspace(0, 1.2, i))
            if ime in ("nadledvicna", "nadledvicnaP", "gonadna"): w *= 0.0
            poti.append((vr, ime, p, q, w))
    nove = razmakni(poti, pol["Os"], STARS); zil = {"a": [], "v": []}; imena = {"a": [], "v": []}
    for (vr, ime, _, r, _), p in zip(poti, nove):
        if STARS[(vr, ime)]: s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; r = r * (1 + 0.16 * np.exp(-s / (1.2 * r[0])))
        r = r * (1 + 0.03 * np.sin(np.arange(len(r)) * 0.4 + len(ime))) if vr == "v" else r; p = zgladi(p, 3.0) if vr == "v" and ime != "deblo" else p; zil[vr].append([p, r, len(p) if r.max() > 1.45 else 0]); imena[vr].append(ime)
    # prerez: skupne poti ostanejo, veje skozi odprti sinus so svoje (nad ravnino je meh odprt, zato žila lahko teče čez svetlino)
    poti2 = []; ST2 = {}; cele = {}; odprt = np.maximum(pol["Os"], (GS.osi()[2] - Z0)[None, None, :]).astype(np.float32); skupne = {"a": [k for k in A if k not in ("ce", "eg", "spr", "spr-sp", "spr-zg")], "v": ["deblo", "nadledvicnaP", "gonadna"]}
    for vr, D_ in (("a", AP), ("v", VP)):
        for ime in skupne[vr]: p, r, lum = zil[vr][imena[vr].index(ime)]; ST2[(vr, ime)] = None; poti2.append((vr, ime, p, r, np.zeros(len(p)))); cele[(vr, ime)] = lum
        for ime, (P, r, stars) in D_.items():
            p, q = krivulja(P, r, 0.6); ST2[(vr, ime)] = stars; w = np.ones(len(p))
            if ime in M: j = int(np.argmax((p - M[ime][0]) @ M[ime][1] > 1.2)); w[j:] = 0; i = max(0, j - 16); w[i:j] = st(1, 0, np.linspace(0, 1, j - i))
            else: w[-12:] = st(1, .1, np.linspace(0, 1.2, 12)) if ime.endswith("med") else 1
            poti2.append((vr, ime, p, q, w))
    zilP = {"a": [], "v": []}; imenaP = {"a": [], "v": []}; konci = {"a": [], "v": []}
    for (vr, ime, _, r, _), p in zip(poti2, razmakni(poti2, odprt, ST2)):
        s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]
        if ST2[(vr, ime)]: r = r * (1 + .16 * np.exp(-s / (1.2 * r[0]))) * (1 + (.55 if vr == "v" else .3) * (sum3(p, 5.0, 2, 31) - .5) * st(2, 5, s))
        if ST2[(vr, ime)]: p = zgladi(p, 3.0); p[:, :2] += (np.stack([sum3(p * [1, 1, 0], 7.0, 2, k) for k in (3, 41)], 1) - .5) * 1.7 * (st(1, 6, s) * st(0, 4, s[-1] - s))[:, None]  # rahlo vijuganje (arterija in vena skupaj)
        zilP[vr].append([p, r, cele.get((vr, ime), 0)]); imenaP[vr].append(ime)
    def zac(vr, ime, Z=None, I=None): p = (Z or zil)[vr][(I or imena)[vr].index(ime)][0]; return p[-1], p[-4]
    for Z, I_, skl in ((zil, imena, False), (zilP, imenaP, True)):
        for vr, ime, p, r in locne(PYR, lambda vr, ime: zac(vr, ime, Z, I_), skl): Z[vr].append([p, r, 0]); I_[vr].append(ime)
    j = imena["v"].index("nadledvicnaP"); zil["v"].pop(j); imena["v"].pop(j)  # v prerezu teče v sredico žleze, v celoti v hilusno brazdo
    stA = lambda r: np.clip(0.21 * r + 0.05, 0.19, 0.70); stV = lambda r: np.clip(0.03 * r + 0.14, 0.15, 0.30); shrani = {}
    for zn, Z in (("", zil), ("p", zilP)):
        vm = 0.12 - (odprt if zn else pol["Os"])
        aO, aL = polja_zil(Z["a"], GS, stA); vO, vL = polja_zil(Z["v"], GS, stV)
        aO = smax(aO, vm, 0.25).astype(np.float32); aL = smax(aL, vm + 0.24, 0.25).astype(np.float32); vO = smax(vO, vm, 0.25).astype(np.float32); vL = smax(vL, vm + 0.22, 0.25).astype(np.float32)  # žile se ognejo steni čašic in meha
        ujem = -(aO - 0.08); vO = smax(vO, ujem, 0.25).astype(np.float32); vL = smax(vL, ujem + 0.22, 0.25).astype(np.float32)  # vena se ob križanju ugrezne okoli arterije
        for X_, ime in ((aO, "A"), (vO, "V")): d = GS.vz(X_, np.vstack([p for k, l in Z.items() if k != ime.lower() for p, r, _ in l])) - np.concatenate([r for k, l in Z.items() if k != ime.lower() for p, r, _ in l]); print(zn, ime, "najmanjša reža do druge žile", d.min().round(2), "mm; pod 0:", int((d < 0).sum()))
        shrani.update({"aO" + zn: aO, "aL" + zn: aL, "vO" + zn: vO, "vL" + zn: vL})
    for k, l in zil.items():
        for (p, r, _), ime in zip(l, imena[k]):
            d = GS.vz(pol["Os"], p) - r
            if d.min() < -0.2 and GS.vz(pol["Os"], p).min() < 0.3: print("  žila v steni votlega sistema:", k, ime, d.min().round(2), "os", GS.vz(pol["Os"], p).min().round(2), p[d.argmin()].round(1))
    np.savez(f"{m}/zile.npz", **shrani); pickle.dump(dict(zil=zil, imena=imena, zilP=zilP, imenaP=imenaP, M=M, konci=konci), open(f"{m}/zile.pkl", "wb"))


if __name__ == "__main__": main(sys.argv[1])
