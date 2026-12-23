"""Jetra 56: barva, višina (mm) in hrapavost po točkah površine: ovojnica, rezna ploskev, žile, izvodila, žolčnik, vezi."""
import numpy as np
from scipy.spatial import cKDTree
from orodja import *
from raster import mesaj
from telo import GB, noter, ven, GOLA, TRIKOTNA, RAZCEP, srp, na_povrsino, ZOLCNIK, RZOL, do_poti
from drevo import ACIST
from mreza import GP, GC, GV, GZ, KONCI, VRAT, ravnina_konca, gube
from scipy.ndimage import gaussian_filter


def zlij(C, *S):
    for b, w in S: C = mesaj(C, b, w)
    return C


def znotraj(G, F, P, zunaj=9.0):
    lo, hi = G.lo + G.k, G.lo + G.k * (np.array(G.n) - 2); return np.where(((P > lo) & (P < hi)).all(1), G.vz(F, P), zunaj)


def crte(P, sez, meja=2.0, najr=0.0, d2=False):
    """Najmanjša razdalja do osi / polmer do nabora poti (d2: v ravnini)."""
    A, R = [], []
    for p, r in sez:
        L = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; t = np.linspace(0, L[-1], max(2, int(L[-1] / 0.12))); A.append(np.stack([np.interp(t, L, p[:, c]) for c in range(3)], 1)); R.append(np.maximum(np.interp(t, L, r), najr))
    if not A: return np.full(len(P), 9.0)
    A, R = np.vstack(A), np.concatenate(R); q = 2 if d2 else 3; d, j = cKDTree(A[:, :q]).query(P[:, :q], distance_upper_bound=meja, workers=4); o = np.full(len(P), 9.0); ok = np.isfinite(d); o[ok] = d[ok] / R[j[ok]]; return o


def ovojnica(P, N, S, f, naprava):
    """Vlažna Glissonova ovojnica: rdečerjava, s komaj zaznavnimi režnjiči; gola ploskev, robovi potrebušnice, vezivo v žlebovih."""
    Q = ven(P); s60, s20, s6, s2, s05 = sum3(P, 55, 2), sum3(P, 19, 3), sum3(P, 6, 3), sum3(P, 1.8, 2), sum3(P, .6, 2); W = P + (np.stack([sum3(P, 1.7, 2, k) for k in (3, 41, 77)], 1) - .5) * .9
    C = np.array([.375, .138, .100]) * (1 + .18 * (s60 - .5) + .09 * (s20 - .5) + .07 * (s6 - .5) + .10 * (s2 - .5) + .10 * (s05 - .5))[:, None]; C = zlij(C, ((.285, .088, .074), .14 * st(.50, .76, s20)), ((.465, .200, .138), .12 * st(.50, .25, s20)), ((.42, .20, .09), .08 * st(.52, .8, s60)))
    k = GB.vz(gaussian_filter(S, 5), P); k = np.clip((k - .22) / .9, -1, 1); C *= np.where(k < 0, 1 + .30 * k, 1 + .16 * k)[:, None]  # vbokline temnejše, grebeni svetlejši: vtisi sosednjih organov so berljivi
    c = celice(W, 1.5); rob = st(.17, .02, c[:, 1] - c[:, 0]); moc = .6 + .8 * st(.35, .65, sum3(P, 26, 2, 91)); C = zlij(C, ((.590, .285, .205), .27 * rob * moc), ((.280, .070, .060), .22 * st(.32, .10, c[:, 0]) * moc)); C *= (1 + .09 * (c[:, 2] - .5))[:, None]
    ni = np.abs(sum3(P, 13, 3, 14) - .5); C = zlij(C, ((.70, .46, .39), .050 + .07 * st(.55, .8, sum3(P, 30, 2, 29)) + .05 * st(.02, .0, ni)))  # tanko belkasto vezivo
    h = .014 * (s2 - .5) + .012 * (s6 - .5) - .013 * rob * moc; R = .45 + .04 * (s6 - .5) + .10 * (s2 - .5)
    # gola ploskev zadaj: brez potrebušnice, hrapava, rahlo bledejša, z ostanki veziva
    from telo import noter as nt; o = np.vstack([ven(na_povrsino(S, T, 3.0)) for T in GOLA] + [np.array([(-31, 4, -58), (-30, 22, -55), (-28, 42, -48), (-25, 60, -40)])]); d = razdalja2(o[:, :2].copy(), Q[:, :2].astype(float)); g = st(.6, -1.2, d) * st(-22, -32, Q[:, 2]) * st(.30, .55, N @ nt(np.array([0, 0, -1.0]))); sm = e(np.cross(N, [.3, .9, .2]) + .9 * (np.stack([sum3(P, 9, 1, k) for k in (3, 41, 77)], 1) - .5)); vl = proge(P, sm, .34, 3.0, 9); v2 = proge(P + 31, e(np.cross(N, sm)), .34, 2.4, 9); vt = np.maximum(vl, v2); C = zlij(C, (np.array([.485, .235, .175]) * (1 + .08 * (s2 - .5))[:, None], .88 * g), ((.70, .47, .37), g * .50 * np.clip(vt, 0, 1)), ((.36, .14, .11), g * .34 * np.clip(-vt - .1, 0, 1))); h = h * (1 - g) + g * .08 * vt; R = R * (1 - g) + .64 * g  # gola ploskev: medlo, drobno vlaknato vezivo
    for T in GOLA + [TRIKOTNA] + RAZCEP: sir = 1.0 if T in GOLA else 1.7; q = na_povrsino(S, T); u = np.linspace(0, len(q) - 1, len(q) * 8); q = np.stack([np.interp(u, np.arange(len(q)), q[:, c]) for c in range(3)], 1); dd = cKDTree(q).query(P, distance_upper_bound=9, workers=4)[0]; dd = np.where(np.isfinite(dd), dd, 9); C = zlij(C, ((.70, .48, .39), .72 * st(.95 * sir, .45 * sir, dd)), ((.27, .085, .07), .22 * st(2.6 * sir, .9 * sir, dd) * st(.6 * sir, 1.0 * sir, dd)))
    dd = cKDTree(f["dno"]).query(P, distance_upper_bound=9, workers=4)[0]; dd = np.where(np.isfinite(dd), dd, 9); C = zlij(C, ((.66, .43, .34), .45 * st(6, 2, dd)), ((.80, .62, .50), .75 * st(2.4, 1.5, dd)))  # venozna vez na dnu zareze
    # pripoj srpaste vezi, vezivo in maščoba v vratih ter ob žilah in žolčniku
    x = np.abs(Q[:, 0] - srp(Q[:, 1])); C = zlij(C, ((.70, .46, .38), .30 * st(1.5, .4, x + .5 * (s2 - .5)) * (Q[:, 2] > 6) * (N @ nt(np.array([0, .3, 1.0])) > .2)))
    zi = np.minimum.reduce([znotraj(GC, f[k], P) for k in ("pOc", "aOc", "zOc")]) + 9 * st(26, 36, np.linalg.norm(P - [-2, 2, -2], axis=1)); vr = st(3.4, .6, zi + 1.6 * (s2 - .5)); gb = znotraj(GZ, f["zO"], P); vc = znotraj(GV, f["vciO"], P); m = celice(W, 2.4); mas = np.array([.64, .43, .29]) * (.9 + .16 * m[:, 2:3]) * (1 - .10 * st(.15, .0, m[:, 1] - m[:, 0]))[:, None]
    C = zlij(C, ((.66, .42, .32), .55 * st(8, 2, zi)), (mas, .62 * vr), ((.58, .34, .25), .55 * st(1.9, .5, gb + .8 * (s2 - .5))), ((.56, .33, .27), .55 * st(2.0, .5, vc))); h += .10 * vr * np.clip(1 - m[:, 0], 0, 1)
    return C, h, np.clip(R, .30, .74)


def drobni_prerezi(S, f, r=np.random.default_rng(31)):
    """Majhni prečno prerezani izvodi na rezni ploskvi: portalna polja (vena, arterija, izvodilo v vezivu) in jetrne vene."""
    P = np.c_[r.uniform(-112, 92, 5000), r.uniform(-86, 78, 5000), np.zeros(5000)]; z = np.minimum.reduce([GP.vz(f[k + "Op"], P) for k in "pvaz"]); ok = (GB.vz(S, P) < -4.5) & (z > 3.0) & (P[:, 0] > GP.lo[0] + 2); P, vp = P[ok], (GP.vz(f["pOp"], P) < GP.vz(f["vOp"], P))[ok]; out = []
    for p, v in zip(P, vp):
        if all(np.linalg.norm(p - q[0]) > 13 for q in out): out.append((p, float(np.clip(r.lognormal(-.75, .45), .28, 1.15)), bool(v), r.uniform(0, 6.28), r.uniform(1, 1.7)))
    out = [(np.array([-60.0, 24.0, 0]), 1.25, True, .5, 1.8), (np.array([-80.0, -38.0, 0]), 1.2, True, 1.2, 1.5), (np.array([30.0, 50.5, 0]), 1.2, False, .3, 1.7), (np.array([-34.0, -30.0, 0]), 1.15, False, 1.0, 1.6)] + out; return out


def rezna(P, S, f, X, izv, najr):
    """Rezna ploskev: rdečerjav parenhim z drobnimi režnjiči, bela črta ovojnice, vezivna nožnica ob portalnih vejah, najdrobnejše veje, žolčnik."""
    s = GB.vz(S, P); s40, s12, s4, s1, s04 = sum3(P, 38, 2), sum3(P, 12, 3), sum3(P, 4, 3), sum3(P, 1.2, 2), sum3(P, .42, 2); W = P + (np.stack([sum3(P, 1.5, 2, k) for k in (3, 41, 77)], 1) - .5) * 1.0; c = celice(W + [0, 0, .31], 1.18); c2 = celice(W + 7.7, .52)
    C = np.array([.375, .142, .100]) * (1 + .12 * (s40 - .5) + .10 * (s12 - .5) + .08 * (s4 - .5) + .14 * (s1 - .5) + .14 * (s04 - .5))[:, None]; C = zlij(C, ((.460, .205, .140), .14 * st(.5, .76, s12)), ((.295, .092, .070), .14 * st(.5, .26, s12)))
    rob = st(.20, .03, c[:, 1] - c[:, 0]); sr = st(.30, .08, c[:, 0]); mo = .85 + .25 * st(.35, .65, sum3(P, 9, 2, 5)); C *= (1 + .10 * (c[:, 2] - .5))[:, None]; C = zlij(C, ((.530, .270, .190), .30 * rob * mo), ((.270, .062, .052), .40 * sr * mo), ((.36, .10, .08), .14 * st(.24, .06, c2[:, 0]))); h = -.014 * rob * mo + .010 * st(.5, .2, c[:, 0]) + .014 * (s1 - .5) + .008 * (s04 - .5); R = .50 + .10 * (s1 - .5) + .06 * rob
    vij = (np.stack([sum3(P, 2.0, 2, k) for k in (3, 41, 77)], 1) - .5) * [.22, .22, 0]; gl = st(.8, 5, -s)
    # najdrobnejše veje
    for t, b, w in (("v", (.180, .140, .270), .80), ("p", (.340, .200, .380), .74)):
        q = [(x[0], x[1]) for x in X["mali"][t]]; d = crte(P + vij, q, 2.4, najr, True)
        C = zlij(C, (b, w * st(1.25, .6, d) * gl)); h = h + .012 * st(1.6, .3, d) * gl
    # prečno prerezani izvodi
    if izv:
        A = np.array([q[0] for q in izv]); d, j = cKDTree(A[:, :2]).query((P + vij * .6)[:, :2], workers=4); r_ = np.array([q[1] for q in izv])[j]; por = np.array([q[2] for q in izv])[j]; k = np.array([q[3] for q in izv])[j]; rz = np.array([q[4] for q in izv])[j]; D = (P + vij * .6 - A[j])[:, :2]; u = D[:, 0] * np.cos(k) + D[:, 1] * np.sin(k); v = -D[:, 0] * np.sin(k) + D[:, 1] * np.cos(k); q = np.hypot(u / rz, v) / r_
        C = zlij(C, ((.740, .510, .400), .80 * st(1.75, 1.35, q) * por), ((.600, .330, .300), .80 * st(1.30, 1.10, q) * ~por), ((.200, .070, .085), .92 * st(1.02, .86, q))); C = zlij(C, ((.27, .16, .32), .55 * st(.8, .2, np.hypot(u / rz + .25 * r_, v - .3 * r_) / r_)))
        for du, dv, b in ((1.32, .35, (.60, .09, .07)), (1.25, -.45, (.40, .47, .16))): qq = np.hypot(u / rz - du * r_, v - dv * r_) / (.24 * r_); C = zlij(C, (b, .92 * st(1.1, .8, qq) * por))
        h = h - .16 * st(1.05, .7, q); R = R - .10 * st(1.0, .8, q)
    # nožnica ob triadi: ozek, komaj svetlejši vezivni pas; žile so pogreznjene, ob njih je dotikalna senca
    zi = [znotraj(GP, f[k + "Op"], P) for k in "pvaz"]; tr = np.minimum.reduce([zi[0], zi[2], zi[3]]); no = st(.85, .25, tr + .9 * (s1 - .5) + .6 * (s4 - .5)) * st(.0, 1.2, -s + .6); C = zlij(C, ((.600, .330, .245), .34 * no)); h = h * (1 - .6 * no); d = np.minimum.reduce([znotraj(GP, f[k + "Op"], P + [0, 0, .45]) for k in "pvaz"]); C = C * (1 - .16 * st(1.3, .1, d) - .26 * st(.35, .0, d))[:, None]
    for i, b in enumerate(((.20, .15, .28), (.13, .17, .30), (.36, .08, .06), (.24, .27, .10))): C = zlij(C, (b, st(.05, -.08, zi[i])))
    # ovojnica: pod njo ozek temnejši pas
    C = zlij(C, ((.420, .130, .100), .45 * st(2.4, .7, -s))); gb = znotraj(GZ, f["zO"], P); wo = st(.62, .44, -s + .16 * (s1 - .5)) * st(1.0, 2.2, gb); C = zlij(C, ((.770, .590, .490), .92 * wo), ((.610, .390, .290), .85 * st(1.05, .75, gb + .3 * (s1 - .5)))); h = h * (1 - wo) + .05 * wo
    # žolčnik: stena v plasteh
    zO, zL = znotraj(GZ, f["zO"], P), znotraj(GZ, f["zL"], P); w = st(.10, -.10, zO); q = np.clip(-zO / np.maximum(-zO + zL, .1), 0, 1); B = np.array([.640, .450, .310]) * (1 + .10 * (s1 - .5))[:, None]; B = zlij(B, ((.690, .505, .365), .7 * st(.26, .08, q)), ((.560, .330, .240), .55 * st(.25, .45, q) * st(.75, .55, q)), ((.450, .440, .160), .85 * st(.70, .90, q))); C = C * (1 - w)[:, None] + B * w[:, None]; h = h * (1 - w) + w * .05 * np.sin(np.pi * q); R = R * (1 - w) + .40 * w
    return C, h, np.clip(R, .26, .70)


ZUN = {"p": (.325, .262, .425), "v": (.225, .285, .455), "a": (.535, .115, .090), "z": (.400, .440, .175)}; SVE = {"p": (.55, .48, .68), "v": (.46, .54, .74), "a": (.87, .42, .34), "z": (.70, .74, .40)}; STE = {"p": (.70, .62, .76), "v": (.62, .68, .84), "a": (.90, .60, .52), "z": (.80, .80, .52)}


def cev(P, N, O, L, osi, t, konec, glob):
    """Zunanja stena (vzdolžna in krožna vlakna), svetlina, prerezani konec."""
    A, Rr, D = osi; j = cKDTree(A).query(P, workers=4)[1]; D, r = D[j], Rr[j]; s8, s2 = sum3(P, 9, 3), sum3(P, 1.7, 3); pr = proge(P, D, .38, 4.5, 9); pk = proge(P, e(np.cross(D, N) + 1e-6), .33, 2.4, 7); C = np.array(ZUN[t]) * (1 + .18 * (s8 - .5) + .11 * pr + .08 * pk + .08 * (s2 - .5))[:, None]; C = zlij(C, (SVE[t], (.09 if t == "v" else .16) * st(.48, .78, s8) + .13 * np.clip(pr, 0, 1)), (np.array(ZUN[t]) * .55, .22 * st(.5, .24, s8)))
    vv = np.abs(sum3(P, 4.2, 3, 90) - .5); C = zlij(C, ((.52, .14, .12), .16 * st(.013, .002, vv) * st(1.8, 3.0, r)))
    not_ = np.abs(L) < np.abs(O); I = np.array(SVE[t]) * .62 * (1 + .12 * (s8 - .5) + .08 * pr)[:, None]; I = zlij(I, (np.array(ZUN[t]) * .16, .95 * st(.5, 8.0, glob))); C[not_] = I[not_]; kon = konec < .3; not_ = not_ & ~kon; C = zlij(C, (STE[t], np.where(konec < .05, 1, .7 * st(1.2, .1, konec)))); return C, (.035 * pr + .015 * pk + .035 * (s2 - .5)) * ~kon, np.where(not_, .36, .45) + .14 * (s2 - .5)


def zilice(f, r=np.random.default_rng(17)):
    """Veje žolčnikove arterije na steni: od konca cevi (drevo.ACIST) površinska in globoka veja proti dnu, z mehkimi stranskimi vejami."""
    zol, rz = krivulja(ZOLCNIK, RZOL, 1.0); D = e(np.gradient(zol, axis=0)); a = e(np.cross(D, [0, 0, 1.0])); b = np.cross(D, a); out = []; K = np.array(ACIST[0][-1]); i0 = int(np.linalg.norm(zol - K, axis=1).argmin()); f0 = np.arctan2((K - zol[i0]) @ b[i0], (K - zol[i0]) @ a[i0])
    def poloz(q):
        for _ in range(4): q = q - GZ.grad(f["zO"], q, .7) * GZ.vz(f["zO"], q)[:, None]
        return q
    def veja(i0, f0, n, w0, nag, zavoj, gl):
        if n < 5: return
        L = np.arange(n) * 1.0; i = np.clip(i0 + np.cumsum(nag * np.ones(n)), 0, len(zol) - 1); m = lambda A: np.stack([np.interp(i, np.arange(len(zol)), A[:, c]) for c in range(3)], 1); R = np.interp(i, np.arange(len(zol)), rz); fi = f0 + np.cumsum(zavoj * np.exp(-L / (14.0 if gl == 0 else 9.0)) / np.maximum(R, 4) + (sum3(np.c_[L, 0 * L + f0 * 9 + gl * 50, 0 * L], 14, 1) - .5) * .8 / np.maximum(R, 4)); q = poloz(m(zol) + (m(a) * np.cos(fi)[:, None] + m(b) * np.sin(fi)[:, None]) * R[:, None]); out.append((q, w0 * (1 - .6 * L / n)))
        if gl < 2:
            for c, k in enumerate(range(5 if gl == 0 else 4, n - 6, 7 if gl == 0 else 6)): veja(i[k], fi[k], int(min(n - k, 26) * r.uniform(.55, .8) / (1 + .4 * gl)), w0 * (1 - .6 * k / n) * .66, .80, (1 if c % 2 else -1) * .75, gl + 1)
    for zav in (-1.15, .9): veja(i0, f0, 54, .50, .97, zav, 0)
    veja(i0, f0 + 2.6, 48, .38, .97, .3, 0); return out


def zolcnik(P, N, f, z, not_):
    s14, s5, s1 = sum3(P, 14, 3), sum3(P, 5, 3), sum3(P, 1.3, 2); C = np.array([.285, .345, .125]) * (1 + .26 * (s14 - .5) + .14 * (s5 - .5) + .07 * (s1 - .5))[:, None]; C = zlij(C, ((.420, .455, .195), .40 * st(.5, .78, s14)), ((.190, .265, .080), .32 * st(.5, .24, s14))); d = crte(P, z, 2.2); C = zlij(C, ((.40, .27, .12), .16 * st(3.2, 1.0, d)), ((.50, .12, .08), .82 * st(1.2, .7, d))); h = .05 * (s5 - .5) + .03 * (s1 - .5) + .05 * st(1.5, .3, d); R = .46 + .16 * (s5 - .5) + .10 * (s1 - .5)
    if not_ is not None:  # sluznica: nizke gube, obarvane z žolčem; svetlina je prazna
        g, a, v = gube(P); W = P + (np.stack([sum3(P, 2.4, 2, k) for k in (3, 41, 77)], 1) - .5) * .8; b = celice(W, 1.15); fin = st(.26, .05, b[:, 1] - b[:, 0]) * (1 - v); glo = st(1, -11, P[:, 2]); M = np.array([.400, .345, .125]) * (1 + .22 * (s14 - .5) + .12 * (s5 - .5) + .06 * (s1 - .5))[:, None] * (1 - .42 * glo)[:, None]
        M = zlij(M, ((.520, .455, .200), .40 * fin * (1 - .4 * glo) + .12 * g * (1 - v)), ((.555, .490, .230), .55 * v * g), ((.250, .215, .065), .45 * v * (1 - g))); C[not_] = M[not_]; h[not_] = (.022 * fin + .03 * g)[not_]; R[not_] = (.68 + .06 * (s1 - .5))[not_]
    return C, h, np.clip(R, .16, .7)


def prehod_vrata(P, N, r, f, zi, cist, not_, konec, dol=9.0):
    """Žolčnikov vod se začne v barvah žolčnika (stena, sluznica, prerezani rob) in po `dol` mm preide v barvo izvodil."""
    d, j = cKDTree(cist).query(P, workers=4); w = np.where(d < 3.4, st(0, dol, (j - VRAT) * .5), 1.0); m = w < .999; C, h, R = [x.copy() for x in r]
    if not m.any(): return C, h, R
    g = zolcnik(P[m], N[m], f, zi, not_[m]); guba = np.clip(np.cos((j[m] * .5 - 1.6) / 3.3 * 6.283), -1, 1); nt = not_[m] & (j[m] > 2); C[not_] = C[not_] * np.array([.80, .80, .72]); B = zlij(g[0], ((.600, .525, .270), .60 * np.clip(guba, 0, 1) ** 3 * nt), ((.215, .180, .060), .45 * np.clip(-guba, 0, 1) * nt), ((.665, .480, .330), st(.62, .45, konec[m]))); u = w[m]; C[m] = C[m] * u[:, None] + B * (1 - u)[:, None]; h[m] = h[m] * u + g[1] * (1 - u) * (konec[m] > .6); R[m] = R[m] * u + g[2] * (1 - u); return C, h, R


def vez(P, N, obla):
    s8, s2 = sum3(P, 8, 3), sum3(P, 1.8, 2); D = noter(e(np.array([.05, -.75, .65]))); pr = proge(P, np.tile(D, (len(P), 1)), .45, 6, 9)
    if obla: C = np.array([.780, .600, .465]) * (1 + .14 * (s8 - .5) + .10 * pr)[:, None]; C = zlij(C, ((.90, .78, .64), .5 * np.clip(pr, 0, 1)), ((.55, .30, .24), .25 * st(.5, .3, s8))); return C, .07 * pr + .04 * (s2 - .5), .46 + .1 * (s2 - .5)
    C = np.array([.830, .640, .540]) * (1 + .12 * (s8 - .5) + .06 * pr)[:, None]; nit = np.abs(sum3(P, 7, 3, 31) - .5); C = zlij(C, ((.64, .24, .20), .35 * st(.020, .003, nit) * st(.42, .6, sum3(P, 14, 2, 5))), ((.90, .75, .52), .40 * st(.55, .75, s8))); return C, .04 * pr + .03 * (s2 - .5), .44 + .1 * (s2 - .5)
