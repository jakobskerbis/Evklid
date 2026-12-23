"""Pljuča 56, korak 1: pet režnjev kot polja razdalj (mm). Lastna oblika po učbeniških merah: vodoravni obrisi po višini, prepona, srčna
zareza in jeziček levo, poševna in vodoravna špranja. x = leva stran telesa (+), y = navzgor, z = naprej (delovni okvir; rez je z = 0).
Raba: python reznji.py <mapa>  → reznji.npz"""
import sys, numpy as np
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf
from scipy.interpolate import PchipInterpolator, splprep, splev
from orodja import *

GL = Mreza((-140, -170, -84), (138, 126, 120), 1.0)
REZNJI = ["desni-zgornji", "desni-srednji", "desni-spodnji", "levi-zgornji", "levi-spodnji"]
# višina: sprednji rob u (od sredine telesa navzven), stranski, zadnji ob hrbtenici, hilus, srčni vtis, z spredaj, z zadaj
OBRIS = {"desni": {112: (23, 74, 24, 20, 19, 16, -52), 88: (17, 85, 22, 18, 18, 27, -59), 66: (13, 97, 20, 17, 16, 43, -67), 42: (13, 106, 20, 21, 18, 56, -73), 15: (16, 113, 21, 25, 22, 67, -77), -15: (22, 117, 22, 27, 29, 74, -79), -50: (22, 120, 24, 29, 33, 77, -79), -90: (31, 118, 30, 34, 39, 74, -78), -150: (52, 110, 36, 43, 52, 60, -74)},
         "levi": {112: (27, 71, 27, 25, 24, 16, -52), 88: (20, 80, 25, 24, 22, 27, -59), 66: (16, 91, 23, 23, 21, 43, -67), 42: (15, 100, 24, 27, 26, 55, -73), 20: (17, 106, 26, 29, 33, 64, -77), 5: (21, 109, 30, 33, 42, 68, -78), -10: (30, 110, 35, 38, 48, 66, -79), -22: (42, 112, 40, 42, 54, 62, -79), -34: (49, 113, 42, 45, 56, 60, -79), -46: (49, 114, 43, 46, 56, 60, -79), -56: (45, 115, 42, 46, 55, 63, -79), -66: (39, 115, 41, 46, 53, 67, -79), -76: (36, 115, 40, 45, 52, 68, -79), -88: (41, 115, 39, 45, 54, 66, -78), -100: (52, 114, 39, 46, 60, 62, -78), -150: (66, 106, 42, 48, 68, 54, -74)}}
VRH = {"desni": 110.0, "levi": 107.0}
HILUS = {"desni": (-36, 7), "levi": (47, 13)}  # (x, y) v ravnini reza: tu se režnji stikajo ob pljučni korenini


def korenina(P, r=14.0):
    """1 v pljučni korenini (vezivo okoli vstopa bronhijev in žil), 0 v pljučnem tkivu."""
    x, y, z = P[..., 0], P[..., 1], P[..., 2]; d = np.minimum(*[np.sqrt(((x - a) / 1.0) ** 2 + ((y - b) / 1.25) ** 2 + (z / 2.4) ** 2) for a, b in HILUS.values()]); return st(r + 4, r - 3, d)


def obris_y(stran, y):
    T = OBRIS[stran]; ys = np.array(sorted(T)); uf, ul, ub, um, uc, zf, zb = PchipInterpolator(ys, np.array([T[k] for k in ys]))(np.clip(y, ys[0], ys[-1])); s = 1.0
    w, v = ul - ub, ul - uf; C = np.array([(uf, .97 * zf), (uf + .13 * v, .985 * zf), (uf + .33 * v, .955 * zf), (uf + .60 * v, .81 * zf), (uf + .85 * v, .50 * zf), (ul, -2), (ub + .90 * w, .55 * zb), (ub + .58 * w, .93 * zb), (ub + .28 * w, 1.0 * zb), (ub + .05 * w, .84 * zb), (ub, .55 * zb), (um, -4), (uc, .42 * zf), (.62 * uc + .38 * uf + 4 * st(96, 58, y), .72 * zf)])  # prva točka je oster sprednji rob
    if y > 62: s = max(1 - ((y - 62) / (VRH[stran] - 62)) ** 3.0, 0) ** .43; c = np.array([.48 * (uf + ul), .5 * (zf + zb) - 4]); C = c + (C - c) * max(s, .02)
    Q = np.vstack([C, C[:1]]); t, _ = splprep(Q.T, s=0, k=3); return np.stack(splev(np.linspace(0, 1, 420, endpoint=False), t), 1)  # nesklenjen zlepek: v sprednjem robu ostane vogal


ROB = {"desni": [-86, -102, -126, -178, -180, -165, -138, -112, -98, -88, -82, -84], "levi": [-92, -106, -130, -180, -182, -167, -139, -113, -100, -92, -88, -92]}  # spodnji rob: zadaj in zadaj ob strani najnižji (žleb med rebri in prepono), spredaj ≈ 4 cm višji


def prepona(u, z, stran, d):
    """Višina spodnje ploskve: kupola prepone; najnižji je zadajšnji in stranski rob, spredaj se rob dviga proti sredini. d: razdalja do obrisa."""
    vr, c = (-65, (66, 2)) if stran == "desni" else (-73, (74, 0)); a = 1 + d / 47; kot = np.arctan2((z - c[1]) / 78, (u - c[0]) / 50)  # 0 = ob strani, π/2 spredaj, −π/2 zadaj, ±π ob sredini
    rob = np.interp(kot, [-np.pi, -2.75, -2.4, -np.pi / 2, -.8, 0, .6, 1.1, np.pi / 2, 2.1, 2.55, np.pi], ROB[stran]); return vr + (rob - vr) * np.clip(a, 0, 1.12) ** 2.4


def odprtje(S, R):
    """Morfološko odprtje: vsak izbočen rob dobi polmer vsaj R (mm)."""
    d, i = edt(S > -R, return_indices=True); return np.maximum(S, d.astype(np.float32) * GL.k + np.minimum(S[tuple(i)] + R, 0) - R)


def zaobli(S, *W):
    """Zaobli izbočene robove: W = (polmer, utež) – kjer je utež 1, ima rob vsaj ta polmer."""
    Q = S
    for R, w in W: Q = np.maximum(Q, S + np.broadcast_to(w, S.shape) * (odprtje(S, R) - S))
    return gf(Q, .9).astype(np.float32)


def polje(stran):
    x, y, z = GL.xyz(); zn = -1 if stran == "desni" else 1; F = GL.prazno(); X, Z = np.meshgrid(x.ravel(), z.ravel(), indexing="ij"); Q = np.stack([X.ravel() * zn, Z.ravel()], 1).astype(float); T = GL.tocke()
    for j, h in enumerate(y.ravel()):
        if h < VRH[stran] + 6: F[:, j] = razdalja2(np.ascontiguousarray(obris_y(stran, min(h, VRH[stran] - .02))), Q).reshape(GL.n[0], GL.n[2]) + max(h - VRH[stran], 0)
    F = zaobli(F, (25.0, st(-4, -30, z) * st(98, 84, y)))  # zadnji rob ob hrbtenici je debel in okrogel (polmer ≈ 2,5 cm), sprednji ostane tanek
    D = gf(prepona(X * zn, Z, stran, gf(F[:, int((-108 - GL.lo[1]) / GL.k)], 3.7)), 6.5)[:, None, :]; F = smax(F, (D - y) * .72, 4.0 + 6.0 * st(5, -25, z) * st(80, 50, x * zn))
    if stran == "levi":  # srce: vtis v notranjo ploskev; zareza sprednjega roba in jeziček sta v OBRIS
        u = x; E = np.sqrt(((u - 18) / 42) ** 2 + ((y + 30) / 40) ** 2 + ((z - 36) / 38) ** 2); F = smax(F, (1 - E) * 40, 5.0)
    else: E = np.sqrt(((-x - 2) / 34) ** 2 + ((y + 34) / 42) ** 2 + ((z - 34) / 36) ** 2); F = smax(F, (1 - E) * 33, 7.0)
    F = gf(F.astype(np.float32), .8); w = st(80, 102, y); F = F * (1 - w) + gf(F, 4.0) * w; g = np.sqrt(sum(k * k for k in np.gradient(F, GL.k))); m = F < 0; dal = ((edt(~m) - edt(m)) * GL.k).astype(np.float32); bl = F / np.clip(g, .8, 3); w = st(4, 7, np.abs(dal)); S = bl * (1 - w) + dal * w
    S = zaobli(S, (5.5, st(-40, -62, y) * st(70, 30, z)), (3.5, st(-30, -50, y)))  # spodnji rob je tanek, a zaobljen
    return (S + ((sum3(T, 30, 2) - .5) * 1.8 + (sum3(T, 10, 2, 40) - .5) * .5).reshape(GL.n) * st(-9, -1, S)).astype(np.float32)


def spranji(stran):
    """Predznačeni oddaljenosti od poševne (> 0 nad njo) in vodoravne špranje (> 0 nad njo)."""
    x, y, z = GL.xyz(); u = x * (-1 if stran == "desni" else 1); T = GL.tocke(); v = ((sum3(T, 46, 2, 13) - .5) * 5).reshape(GL.n) * st(-70, -30, y) + ((sum3(T, 15, 2, 29) - .5) * 2.4).reshape(GL.n); zv = z + PchipInterpolator([-160, 0, 22, 40, 56, 72, 92, 170], [13, 13, 12.5, 5, -5, -11, -13, -13])(u) * st(-12, -72, y); g = PchipInterpolator([-90, -75, -40, 0, 18, 32, 44, 56, 120], [-58, -50, -29, 0, *((18, 46, 88, 160, 520) if stran == "desni" else (23, 54, 98, 172, 540))])(zv); na = np.interp(zv, [-80, 0, 40, 80], [.10, .40, .34, .22])
    yo = (-5 if stran == "desni" else 11) - na * (u - (30 if stran == "desni" else 47)) - g; q = y - yo - v; G = np.sqrt(sum(k * k for k in np.gradient(q, GL.k))); a = q / G
    b = y - (11.0 - .035 * (u - 30) - .06 * z + .6 * v); return a.astype(np.float32), (b / 1.01).astype(np.float32)


if __name__ == "__main__":
    m = sys.argv[1]; out = {}; K = korenina(GL.tocke()).reshape(GL.n)
    for stran in ("desni", "levi"):
        S = polje(stran); out["U-" + stran] = S; a, b = spranji(stran); D = {"desni-zgornji": np.maximum(-a, -b), "desni-srednji": np.maximum(-a, b), "desni-spodnji": a} if stran == "desni" else {"levi-zgornji": -a, "levi-spodnji": a}
        out["b-" + stran] = b
        for r, f in D.items(): out["f-" + r] = f.astype(np.float32); sp = .13 * (1 - .3 * K); out[r] = smax(S, f + sp, 1.1).astype(np.float32)
    np.savez(f"{m}/reznji.npz", **out)
