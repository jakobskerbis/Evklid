"""Pljuča 56, korak 5: slikanje tekstur po točkah površine, senca okolice po ogliščih in izvoz GLB.
Raba: python tekstura.py <mapa> <racunalnik|telefon> <izhod.glb> [slike]"""
import sys, io, numpy as np
from PIL import Image
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf
from scipy.spatial import cKDTree
from orodja import *
from reznji import GL, REZNJI, korenina
import mreza
from mreza import CILJ, GC, GR, NAJ, VR, P_AR, P_VE, konec, vzorci, Hrustanec
from raster import *
from sestavi import uv, vozlisca, RAVNE, TRAK
from zapis import zapisi

NAST = {"racunalnik": dict(kv=(79, 72, 70), zarki=96), "telefon": dict(kv=(71, 70, 62), zarki=64)}
GA = Mreza((-128, -164, -84), (128, 150, 116), 1.3)


def zlij(C, *S):
    for b, w in S: C = mesaj(C, b, w)
    return C


def poligoni(P, m, vij, k):
    """Mreža nepravilnih režnjičev: razdalja do meje (0 na meji, v enotah celice), naključni ton, bližina stičišča."""
    W = P + (np.stack([sum3(P, m * .55, 2, k + q) for q in (3, 41, 77)], 1) - .5) * vij; c = celice(W + k, m); return c[:, 1] - c[:, 0], c[:, 2], c[:, 0]


def popljucnica(P, N, S_, cev, f):
    """Zunanja površina režnja: gladka, vlažna poprsnica s presevajočimi režnjiči in redkimi črnimi zrnci v pretinih."""
    s40, s14, s4, s1 = sum3(P, 40, 2), sum3(P, 14, 3), sum3(P, 4, 3), sum3(P, 1.1, 2); a, ta, _ = poligoni(P, 5.0, 1.0, 0); b, tb, _ = poligoni(P, 2.1, .5, 19); c = celice(P + 5, 1.25)
    C = np.array([.815, .580, .555]) * (1 + .15 * (s40 - .5) + .14 * (s14 - .5) + .07 * (s4 - .5))[:, None]; C = zlij(C, ((.70, .435, .430), .55 * st(.50, .74, s14)), ((.905, .735, .700), .50 * st(.50, .26, s14)), ((.66, .50, .53), .22 * st(.5, .75, s40)))
    C *= (1 + .045 * (ta - .5) + .035 * (tb - .5))[:, None]; moc = .85 + .15 * st(.35, .65, sum3(P, 30, 2, 91)); la = st(.10, .012, a) * moc; lb = st(.13, .02, b) * moc; C = zlij(C, ((.93, .78, .75), .10 * st(.28, .12, a) * (1 - la)), ((.590, .400, .420), .30 * la), ((.63, .43, .44), .17 * lb))
    bo = st(.62, .95, np.abs(N[:, 0]))[:, None] * .7; C = C * (1 - bo) + np.array([.800, .575, .548]) * (.4 * C.mean(1) / C.mean() + .6)[:, None] * bo  # ob strani, kjer je ploskev vidna poševno, je vzorec blažji
    zr = st(.60, .74, sum3(P, 7, 3, 33)) * st(.40, .62, sum3(P, 34, 2, 12)); pik = st(.42, .16, celice(P + 2.2, 1.7)[:, 0]); C = zlij(C, ((.27, .235, .27), .8 * zr * (.26 * la + .16 * lb + .28 * pik * st(.55, .1, b))))  # prašne lise vzdolž pretinov
    C = zlij(C, ((.94, .80, .775), .22 * st(.40, .12, c[:, 0])), ((.60, .40, .40), .16 * st(.10, .0, c[:, 1] - c[:, 0])))  # mešički pod mreno
    h = .055 * (s4 - .5) + .022 * st(.0, .20, a) + .014 * st(0, .22, b) + .012 * np.clip(.7 - c[:, 0], 0, 1); g = np.clip(-N[:, 2] * .5 + .5, 0, 1); C = zlij(C, ((.60, .36, .38), .16 * g))  # zadaj več krvi
    sp = st(-1.25, -.2, f) * st(-9, -5, S_); h = h - .22 * st(-2.6, -.2, f) * st(-9, -5, S_); C = zlij(C, ((.42, .19, .21), .72 * sp)); not_ = st(-.5, .2, f); C = zlij(C, ((.71, .44, .43), .45 * not_)); vh = st(5.5, .8, cev + (s4 - .5) * 3); C = zlij(C, ((.86, .72, .64), .80 * vh), ((.40, .30, .33), .30 * vh * st(.55, .7, s4)))
    return C, h, np.clip(.50 + .12 * (s4 - .5) + .10 * (s1 - .5) + .06 * la, .36, .75)


def crte2(P, sez, meja=3.0):
    """Najmanjša razdalja do osi / polmer (P v ravnini) in polmer."""
    if not sez: return np.full(len(P), 9.0), np.zeros(len(P))
    A = np.vstack([p[:, :2] for p, r in sez]); R = np.concatenate([r for p, r in sez]); B = np.vstack([np.vstack([p[1:, :2], p[-1:, :2]]) for p, r in sez]); A = np.vstack([A, (A + B) / 2]); R = np.r_[R, R]; d, j = cKDTree(A).query(P[:, :2], k=3, distance_upper_bound=meja, workers=4); q = np.where(np.isfinite(d), d / np.r_[R, 1.0][np.minimum(j, len(R))], 9.0); i = q.argmin(1); k = np.arange(len(P)); return q[k, i], np.r_[R, 0][np.minimum(j[k, i], len(R))]


def rezna(P, F, f, X, najr=.26):
    """Ravna rezna ploskev režnjev: gobasto tkivo z mešički, sekundarni režnjiči, poprsnica, najdrobnejše vejice."""
    P = P * [1, 1, 0]; S = np.sort(np.stack([GL.vz(f[r], P) for r in REZNJI], 1), 1); sp = S[:, 1]; S = S[:, 0]; ko = korenina(P); S0 = S; S = S - 1.4 * ko; s30, s9, s3, s1 = sum3(P, 30, 2), sum3(P, 9, 3), sum3(P, 3, 3), sum3(P, .8, 2); vij = (np.stack([sum3(P, 2.2, 2, k) for k in (3, 41, 77)], 1) - .5) * [1.3, 1.3, 0]
    a, ta, sr = poligoni(P + [0, 0, .3], 10.5, 3.4, 7); a3, tb, _ = poligoni(P + [0, 0, 2.1], 3.4, 1.2, 23); c1, c2, c3 = celice(P + vij + [0, 0, .37], 1.05), celice(P + vij * .6 + [0, 0, 4.2], .55), celice(P + vij * .3 + [0, 0, 9.1], 2.1); rb_ = st(24, 5, -S0)
    C = np.array([.795, .520, .485]) * (1 + .13 * (s30 - .5) + .18 * (s9 - .5) + .12 * (s3 - .5) + .13 * (ta - .5) + .10 * (tb - .5))[:, None]; sat = st(.36, .62, sum3(P, 6, 2, 44))
    por = st(.46, .20, c1[:, 0] + .08 * (s1 - .5)) * (c1[:, 2] > .30); por2 = st(.44, .16, c2[:, 0]) * (c2[:, 2] > .15); por3 = st(.36, .16, c3[:, 0]) * (c3[:, 2] > .62) * sat
    gos = np.clip(.45 + 1.1 * ta, .4, 1.5); por, por2, por3 = np.clip(por * gos, 0, 1), np.clip(por2 * (1.75 - gos), 0, 1), np.clip(por3 * gos ** 2, 0, 1); C = zlij(C, ((.905, .690, .645), .42 * st(.20, .03, c1[:, 1] - c1[:, 0])), ((.90, .69, .645), .30 * st(.24, .03, c2[:, 1] - c2[:, 0])), ((.64, .350, .330), .44 * por2 * (1 - .5 * por)), ((.575, .285, .275), .46 * por * (.45 + .55 * st(.35, .65, s3))), ((.50, .225, .220), .50 * por3))
    h = -.16 * por - .07 * por2 - .14 * por3 + .06 * (s3 - .5); pr = st(.075, .015, a) * (.12 + .88 * rb_); C = zlij(C, ((.69, .425, .40), .26 * st(.22, .07, a) * (1 - pr) * (.3 + .7 * rb_)), ((.915, .765, .725), 0.50 * pr), ((.86, .65, .61), .18 * st(.09, .02, a3) * (1 - pr))); h += .05 * pr  # mnogokotni režnjiči, najjasnejši pod poprsnico
    ze = st(.60, .72, sum3(P, 5.5, 3, 33)) * st(.44, .62, sum3(P, 30, 2, 12)); C = zlij(C, ((.33, .27, .30), .42 * ze * st(.40, .12, sr)))  # prah ob središčih režnjičev
    C = zlij(C, ((.70, .40, .39), .28 * st(9, 1.5, -S)), ((.880, .735, .660), .50 * ko * (.7 + .6 * (s3 - .5))))  # proti robu nekoliko temnejše
    O = np.where((np.abs(P[:, 1] - 1) < 146) & (P[:, 0] < 121.5) & (P[:, 0] > -123.5), GR.vz(F["bOp"], P), 9); C = zlij(C, ((.905, .765, .705), .60 * st(1.5, .25, O))); h *= 1 - st(1.2, .2, O)  # peribronhialno vezivo
    zi = np.minimum(GR.vz(F["aOp"], P), GR.vz(F["vOp"], P)); zi = np.where((np.abs(P[:, 1] - 1) < 146) & (P[:, 0] < 121.5) & (P[:, 0] > -123.5), zi, 9); C *= (1 - .17 * st(1.3, .0, zi) - .12 * st(1.0, .1, O))[:, None]
    # najdrobnejše veje: mehke, zaobljene, proti koncu tanjše; bronhiolus najprej, žili čezenj
    m = lambda z, naj, k, q: [(x[0], np.maximum(x[1] * k, najr * q)) for x in X["p"][z] if x[1].max() < naj]
    d, r_ = crte2(P, m("bg", 9, 1.12, 1.0)); k = st(1.25, .8, d); C = zlij(C, ((.55, .30, .275), .42 * st(2.8, 1.1, d) * (1 - k)), ((.880, .745, .640), .85 * k)); h = h * (1 - k)
    for z, b in (("V", (.655, .150, .135)), ("A", (.270, .345, .610))): d, _ = crte2(P, m(z, 9, 1.0, .8)); k = st(1.2, .8, d) * st(-1.0, -1.8, S0); C = zlij(C, ((.50, .26, .25), .28 * st(2.6, 1.1, d) * (1 - k)), (b, .85 * k)); h = h * (1 - k)
    C = zlij(C, ((.60, .33, .33), .30 * st(1.1, .5, -S)), ((.935, .845, .815), .90 * st(.36, .22, -S + .06 * (s1 - .5)) * (1 - .55 * st(1.2, .8, sp)))); re = st(.36, .20, -S0) * st(1.0, .7, sp) * (1 - ko); C = zlij(C, ((.36, .165, .165), .72 * re)); h += .04 * st(.5, .3, -S) - .16 * re; return C, h, .56 + .10 * (s3 - .5) + .10 * por - .06 * st(1.0, .3, O)


def dihalna(P, N, O, L, H, rez):
    """Stena sapnika in bronhijev: zunaj hrustanec in vezivo, znotraj sluznica z vzdolžnimi gubami, na rezu plasti."""
    ob, vis, c, r, k, D = H(P); s8, s2, s05 = sum3(P, 8, 3), sum3(P, 2, 3), sum3(P, .5, 2); pr = proge(P, D, .45, 4, 9); Kk = e(np.cross(D, N) + 1e-6); pk = proge(P, Kk, .35, 3, 7)
    C = np.array([.800, .600, .530]) * (1 + .12 * (s8 - .5) + .07 * pk)[:, None]; C = zlij(C, ((.66, .37, .335), .35 * np.clip(pk, 0, 1) + .25 * st(.5, .75, s8)), ((.915, .885, .815), .90 * ob), ((.98, .965, .92), .35 * ob * st(.5, .3, s8))); nit = np.abs(sum3(P, 4.5, 3, 31) - .5); C = zlij(C, ((.68, .25, .22), .30 * st(.014, .003, nit) * st(.45, .62, sum3(P, 9, 2, 5)))); h = .10 * (s2 - .5) + .05 * pk * (1 - ob)
    not_ = np.abs(L) < np.abs(O); I = np.array([.925, .725, .650]) * (1 + .10 * (s8 - .5) + .055 * pr)[:, None]; I = zlij(I, ((.965, .875, .800), .55 * ob), ((.74, .40, .37), .24 * st(.5, .78, s8) + .20 * np.clip(-pr, 0, 1) * (1 - ob))); vv = np.abs(sum3(P + (s2 * 1.5)[:, None], 5.5, 2, 12) - .5); I = zlij(I, ((.72, .26, .24), .28 * st(.014, .002, vv) * st(.45, .65, sum3(P, 10, 2, 64)))); C[not_] = I[not_]; h = np.where(not_, .07 * pr, h)
    if rez: k_ = (N[:, 2] > .93) & (np.abs(P[:, 2] - .22) < .06); q = np.clip(-O / np.maximum(L - O, .05), 0, 1); B = np.array([.850, .610, .555]) * (1 + .06 * (s2 - .5))[:, None]; B = zlij(B, ((.790, .430, .395), .65 * st(.78, .95, q)), ((.955, .935, .870), .97 * st(1.0, .72, ((q - .44) / .34) ** 2 + ((1 - ob) / .85) ** 2) * (vis > .3))); C[k_] = B[k_]; h[k_] = .03 * (s2 - .5)[k_]
    return C, h, np.where(not_, .36, .46) + .10 * (s2 - .5)


def celo(P, N, v, rez, X):
    """Točke na odrezanih čelih prostih koncev debel."""
    m = np.zeros(len(P), bool); O_ = (P_AR if v == "a" else P_VE) if rez else {"deblo": 0, **dict.fromkeys(X["c"]["Rv"], 1)}
    for k, (p, r) in X["p" if rez else "c"]["R" + v].items():
        if k not in O_ or (rez and O_[k][2] == 0): continue
        q, n = konec(p, 1.2, .55) if rez else konec(p, 3.0, .45) if k == "deblo" else konec(p, .8, .3); d = P - q; m |= (np.abs(d @ n) < .10) & ((N @ n) > .85) & (np.linalg.norm(d, axis=1) < 1.7 * r[0])
    return m


def zila(P, N, O, L, osi, vr, konec, gO, gL):
    A, R, D = osi; _, j = cKDTree(A).query(P, workers=4); D, r = D[j], R[j]; s8, s2 = sum3(P, 8, 3), sum3(P, 1.8, 3); pr = proge(P, D, .4, 4, 9); a = vr == "a"; zun = np.array([.235, .315, .600] if a else [.665, .135, .120]); C = zun * (1 + .20 * (s8 - .5) + .10 * pr)[:, None]; C = zlij(C, ((.50, .57, .82) if a else (.88, .43, .37), .22 * st(.5, .75, s8) + .13 * np.clip(pr, 0, 1)))
    konec = konec.astype(bool); not_ = ~konec & (np.abs(L) < np.abs(O)); I = np.array([.30, .37, .62] if a else [.70, .22, .19]) * (1 + .12 * (s8 - .5) + .08 * pr)[:, None]; C[not_] = I[not_]; B = np.tile(np.array([.50, .56, .78] if a else [.86, .52, .45]), (len(P), 1)); C[konec] = B[konec]; return C, .05 * pr * (~konec), np.where(not_, .36, .42) + .1 * (s2 - .5)


def main(m, naprava, izhod):
    T, F, X = mreza.main(m, naprava); W = CILJ[naprava]["tex"]; trak = W // 128; sir = W // len(TRAK); f = np.load(f"{m}/reznji.npz"); f = {k: f[k] for k in f.files if k[:2] not in ("U-", "b-")}; OSI = {v: (cKDTree(np.vstack([x[0] for x in L_])), np.concatenate([x[1] for x in L_])) for v in "av" for L_ in [list(X["p"]["R" + v].values()) + X["p"][VR[v]]]}; S, R = uv(T, F, W, trak, OSI, lambda P, N, v, rez: celo(P, N, v, rez, X))
    fid = np.full((W, W), -1, np.int64); bar = np.zeros((W, W, 2)); imena = []; Vs, Ns, Fs, px = [], [], [], []; o = z0 = 0
    for ime, s in S.items():
        q = s["F"][~(s["kapaV"] | s["trakV"])[s["F"][:, 0]]]
        if len(q): Vs.append(s["V"]); Ns.append(s["N"]); Fs.append(q + o); px.append(s["px"]); imena.append((ime, z0, z0 + len(q))); o += len(s["V"]); z0 += len(q)
    for ime, (x0, y0, x1, y1, _) in RAVNE.items(): V = np.array([(x0, y0, 0), (x1, y0, 0), (x1, y1, 0), (x0, y1, 0)], float); Vs.append(V); Ns.append(np.tile([0, 0, 1.0], (4, 1))); Fs.append(np.array([[0, 1, 2], [0, 2, 3]]) + o); px.append(np.c_[V[:, :2], np.ones(4)] @ R[ime]); imena.append(("rez|" + ime, z0, z0 + 2)); o += 4; z0 += 2
    V, Nn, Q, px = np.vstack(Vs), np.vstack(Ns), np.vstack(Fs), np.vstack(px); rastr(px, Q, W, W, fid, bar, 0); obrobi(px, Q, W, W, fid, bar); y, x = np.nonzero(fid >= 0); t = fid[y, x]; b1, b2 = bar[y, x].T; b0 = 1 - b1 - b2; ip = lambda A: A[Q[t, 0]] * b0[:, None] + A[Q[t, 1]] * b1[:, None] + A[Q[t, 2]] * b2[:, None]
    Tt, w, du, dv = tangente(V, Nn, Q, px); P = ip(V); N = e(ip(Nn)); tan = e(ip(Tt)); bit = np.cross(N, tan) * w[Q[t, 0]][:, None]; C = np.zeros((len(P), 3)); h = np.zeros(len(P)); Rh = np.full(len(P), .45); print("zasedenih pik", round(len(P) / W / W, 3), flush=True)
    red = np.argsort(t, kind="stable"); ts = t[red]; cev = np.minimum(np.minimum(F["bO"], F["aO"]), F["vO"]); Hc = Hrustanec(X["c"]["br"]); Hp = Hrustanec(X["p"]["br"], [x_ for x_ in X["p"]["bg"] if x_[1].max() >= NAJ])
    def osi(zn, v): L = list(X[zn]["R" + v].values()) + [(x_[0], x_[1]) for x_ in X[zn][VR[v]]]; return np.vstack([p for p, r in L]), np.concatenate([r for p, r in L]), np.vstack([e(np.gradient(p, axis=0)) for p, r in L])
    for ime, a, b in imena:
        I = red[np.searchsorted(ts, a) : np.searchsorted(ts, b)]
        if not len(I): continue
        p, n = P[I], N[I]; k, *z = ime.split("|")
        if k == "rez": r = rezna(p, F, f, X, .26 if naprava == "racunalnik" else .46)
        elif k in ("reženj", "prerez"): lo, hi = GC.lo, GC.lo + GC.k * (np.array(GC.n) - 1); cv = np.where(((p > lo) & (p < hi)).all(1), GC.vz(cev, p), 9.0); r = popljucnica(p, n, GL.vz(f[z[0]], p), cv if k == "reženj" else np.full(len(p), 9.0), GL.vz(f["f-" + z[0]], p))
        elif k in ("sapnik", "bronhiji", "sapnikP", "bronhijiP"): G, zn = (GR, "p") if k[-1] == "P" else (GC, ""); r = dihalna(p, n, G.vz(F["bO" + zn], p), G.vz(F["bL" + zn], p), Hp if zn else Hc, bool(zn))
        else:
            v = k[0]; G, zn = (GR, "p") if k[-1] == "P" else (GC, ""); O, L = G.vz(F[v + "O" + zn], p), G.vz(F[v + "L" + zn], p); r = zila(p, n, O, L, osi(zn or "c", v), v, celo(p, n, v, k[-1] == "P", X), G.grad(F[v + "O" + zn], p), G.grad(F[v + "L" + zn], p))
            if zn and v == "a": r[0][:] *= (1 - .55 * st(4.5, .2, G.vz(F["bOp"], p)) * st(1.5, -2.5, p[:, 2]) * (p[:, 1] > 9) * (p[:, 1] < 38) * (p[:, 0] > 44) * (p[:, 0] < 63))[:, None]  # stična senca ob obeh stenah zgornjega lobarnega bronhija
        C[I], h[I], Rh[I] = r
    q = {k: vzorci(GA, GR if k.endswith("p") else GC, F[k], 30) for k in ("bO", "bL", "aO", "aL", "vO", "vL", "bOp", "bLp", "aOp", "aLp", "vOp", "vLp")}; z = GA.xyz()[2]; stene = lambda s_: np.minimum(np.maximum(q["aO" + s_], -q["aL" + s_]), np.maximum(q["vO" + s_], -q["vL" + s_]))
    Uc = np.minimum.reduce([vzorci(GA, GL, F[k]) for k in ("U-desni", "U-levi")] + [stene(""), np.maximum(q["bO"], -q["bL"])]).astype(np.float32); Up = np.minimum.reduce([vzorci(GA, GL, f[r]) for r in REZNJI]); Up = np.minimum(np.minimum(np.maximum(np.maximum(Up, -q["bOp"]), z), stene("p")), np.maximum(np.maximum(q["bOp"], -q["bLp"]), z)).astype(np.float32); F.clear(); f.clear()
    H = np.full((W, W), np.nan); H[y, x] = h; rob = .5 * (np.roll(H, -1, 1) - np.roll(H, 1, 1)), .5 * (np.roll(H, -1, 0) - np.roll(H, 1, 0)); hx, hy = [np.clip(np.nan_to_num(r_[y, x]), -.25, .25) * 1.5 for r_ in rob]
    Px, Py = du[t], dv[t]; J = (np.cross(Px, Py) * N).sum(1); J = np.where(np.abs(J) < 1e-9, 1e9, J); G = (np.cross(Py, N) * hx[:, None] + np.cross(N, Px) * hy[:, None]) / J[:, None]; gl = np.linalg.norm(G, axis=1, keepdims=True); G *= np.minimum(1, .9 / (gl + 1e-9)); nd = e(N - G); nm = e(np.stack([(nd * tan).sum(1), -(nd * bit).sum(1), np.clip((nd * N).sum(1), .15, 1)], 1))
    hs = gf(np.nan_to_num(H), 3)[y, x]; fin = np.clip(1 - np.clip(hs - h, 0, .3) * 1.1, .45, 1); orm = np.stack([fin, np.clip(Rh, .12, 1), np.zeros(len(P))], 1)
    def slika(A, oz): I = np.zeros((W, W, 3), np.float32); I[:] = oz; I[y, x] = A; return I
    I = [slika(np.clip(C, 0, 1), 0), slika(nm * .5 + .5, (.5, .5, 1)), slika(orm, (1, .5, 0))]; ij = edt(fid < 0, return_distances=False, return_indices=True); I = [k[ij[0], ij[1]] for k in I]
    for i, (_, b_, r_) in enumerate(TRAK): I[0][W - trak :, i * sir : (i + 1) * sir] = b_; I[1][W - trak :, i * sir : (i + 1) * sir] = (.5, .5, 1); I[2][W - trak :, i * sir : (i + 1) * sir] = (1, r_, 0)
    img = [Image.fromarray((np.clip(k, 0, 1) * 255 + .5).astype(np.uint8)) for k in I]
    if len(sys.argv) > 4: [k.save(f"{m}/{naprava}-{i}.png") for k, i in zip(img, ("barva", "normala", "orm"))]
    webp = []
    for k, kv in zip(img, NAST[naprava]["kv"]): b = io.BytesIO(); k.save(b, "WEBP", quality=kv, method=5); webp.append(b.getvalue())
    print("slike", [len(k) // 1024 for k in webp], "kB", flush=True)
    # ---- senca okolice po ogliščih, posebej za celoto in prerez
    zar = e(np.random.default_rng(1).normal(size=(NAST[naprava]["zarki"] * 2, 3))); D = []
    for ime, tk, de, pogled, s in vozlisca(S):
        ao = zasencenost(Uc if pogled == "c" else Up, GA.lo, GA.k, s["V"] + s["N"] * 1.5, s["N"], zar, 60.0, .4); ao = np.clip(ao * 1.12, .10, 1); ao = np.where(s["kapaV"], 1.0, ao); ao = np.maximum(ao, .66) if tk in ("pljucna-arterija-p", "pljucna-vena-p") else ao; ao = np.full_like(ao, .92) if "|" not in ime and tk.endswith("-v") else ao; D.append((ime, tk, de, ven(s["V"]), ven(s["N"], False), s["px"] / W, ao, s["F"]))
    zapisi(D, webp, izhod)
    import resource; print("RSS", round(resource.getrusage(resource.RUSAGE_SELF).ru_maxrss / 1e6, 2), "GB")


if __name__ == "__main__": main(*sys.argv[1:4])
