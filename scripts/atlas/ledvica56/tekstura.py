"""Ledvica 56, korak 4: slikanje tekstur po točkah površine (barva, normala, senca in hrapavost), senca okolice po ogliščih in izvoz GLB.
Raba: python tekstura.py <mapa> <racunalnik|telefon> <izhod.glb> [slike]"""
import sys, pickle, io, numpy as np, numba as nb
from PIL import Image
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf, gaussian_filter1d as g1
from scipy.spatial import cKDTree
from skimage.measure import find_contours
from orodja import *
from anatomija import GB, GS, GM, GN, PC, PU, DNO, SKORJA, RP, NAKLON, SIRNAD, piramide, dvojno
import mreza
from mreza import CILJ, polja_mrez, vzorci, SPOJ, SL
from sestavi import uv, deli, RAVNE, GOST
from zapis import zapisi

NAST = {"racunalnik": dict(kv=(88, 86, 82), zarki=96), "telefon": dict(kv=(80, 74, 66), zarki=64)}
GA = Mreza((-50, -88, -22), (46, 80, 26), 0.5)
TRAK = [("arterija", (.33, .035, .035), .35), ("vena", (.13, .10, .22), .35), ("meh", (.86, .74, .62), .4), ("skorja", (.50, .22, .17), .5)]
rng = np.random.default_rng(3)


@nb.njit(cache=True)
def rastr(uv, F, W, H, fid, bar, z0):
    for t in range(len(F)):
        x0, y0 = uv[F[t, 0]]; x1, y1 = uv[F[t, 1]]; x2, y2 = uv[F[t, 2]]; ar = (x1 - x0) * (y2 - y0) - (x2 - x0) * (y1 - y0)
        if ar == 0: continue
        for y in range(max(0, int(min(y0, y1, y2) - 0.5)), min(H - 1, int(max(y0, y1, y2) + 0.5)) + 1):
            for x in range(max(0, int(min(x0, x1, x2) - 0.5)), min(W - 1, int(max(x0, x1, x2) + 0.5)) + 1):
                p = x + 0.5; q = y + 0.5; w1 = ((p - x0) * (y2 - y0) - (x2 - x0) * (q - y0)) / ar; w2 = ((x1 - x0) * (q - y0) - (p - x0) * (y1 - y0)) / ar
                if w1 > -1e-6 and w2 > -1e-6 and w1 + w2 < 1 + 1e-6: fid[y, x] = t + z0; bar[y, x, 0] = w1; bar[y, x, 1] = w2


@nb.njit(cache=True)
def obrobi(uv, F, W, H, fid, bar, doseg=1.6):
    """Prazne pike do `doseg` od trikotnika dobijo barvo njegove najbližje točke (ozki trikotniki in rob kart nikoli ne vzamejo barve sosednje karte)."""
    D = np.full((H, W), 1e9, np.float32); prosto = fid < 0
    for t in range(len(F)):
        x = uv[F[t, 0], 0], uv[F[t, 1], 0], uv[F[t, 2], 0]; y = uv[F[t, 0], 1], uv[F[t, 1], 1], uv[F[t, 2], 1]
        for j in range(max(0, int(min(y) - doseg)), min(H - 1, int(max(y) + doseg)) + 1):
            for i in range(max(0, int(min(x) - doseg)), min(W - 1, int(max(x) + doseg)) + 1):
                if not prosto[j, i]: continue
                p = i + 0.5; q = j + 0.5
                for k in range(3):
                    l = (k + 1) % 3; dx = x[l] - x[k]; dy = y[l] - y[k]; L = dx * dx + dy * dy; s = 0.0 if L == 0 else min(1.0, max(0.0, ((p - x[k]) * dx + (q - y[k]) * dy) / L)); d = (x[k] + s * dx - p) ** 2 + (y[k] + s * dy - q) ** 2
                    if d < D[j, i] and d < doseg * doseg: D[j, i] = d; fid[j, i] = t; w = [0.0, 0.0, 0.0]; w[k] = 1 - s; w[l] = s; bar[j, i, 0] = w[1]; bar[j, i, 1] = w[2]


@nb.njit(cache=True, fastmath=True, parallel=True)
def zasencenost(U, lo, h, P, Nn, S, dol, nbl):
    """Delež prostega neba nad točko: žarki po polju razdalj."""
    n0, n1, n2 = U.shape; o = np.empty(len(P), np.float32)
    for i in nb.prange(len(P)):
        s = 0.0; w = 0.0
        for k in range(len(S)):
            dx, dy, dz = S[k]; c = dx * Nn[i, 0] + dy * Nn[i, 1] + dz * Nn[i, 2]
            if c < 0.05: continue
            w += c; t = nbl; pr = 1.0
            while t < dol:
                a = int((P[i, 0] + dx * t - lo[0]) / h + 0.5); b = int((P[i, 1] + dy * t - lo[1]) / h + 0.5); g = int((P[i, 2] + dz * t - lo[2]) / h + 0.5)
                if a < 0 or b < 0 or g < 0 or a >= n0 or b >= n1 or g >= n2: break
                v = U[a, b, g]
                if v < -0.12: pr = min(1.0, t / dol) ** 1.3; break
                t += max(0.35, v * 0.85)
            s += c * pr
        o[i] = s / max(w, 1e-6)
    return o


def mesaj(C, B, w): return C + (np.asarray(B) - C) * np.clip(w, 0, 1)[:, None]


def tangente(V, N_, F, px):
    a, b = V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]; u, v = px[F[:, 1]] - px[F[:, 0]], px[F[:, 2]] - px[F[:, 0]]; r = u[:, 0] * v[:, 1] - v[:, 0] * u[:, 1]; r = np.where(np.abs(r) < 1e-9, np.inf, r)
    du = (a * v[:, 1:] - b * u[:, 1:]) / r[:, None]; dv = (b * u[:, :1] - a * v[:, :1]) / r[:, None]; T1, T2 = np.zeros_like(V), np.zeros_like(V)
    for k in range(3): np.add.at(T1, F[:, k], du); np.add.at(T2, F[:, k], dv)
    t = e(T1 - N_ * (N_ * T1).sum(1, keepdims=True)); w = np.where((np.cross(N_, T1) * T2).sum(1) < 0, -1.0, 1.0); return t, w, du, dv


def mascoba_barva(P, s8):
    c = celice(P + (sum3(P, 2.6, 2, 55)[:, None] - 0.5) * [1.6, -1.6, 1.6], 2.3); c2 = celice(P + 3.7, 0.9); lob = np.clip(1 - c[:, 0] ** 2 * 1.1, 0, 1); sten = st(-0.05, 0.40, c[:, 1] - c[:, 0])
    C = np.array([.885, .735, .465]) * (0.90 + 0.12 * c[:, 2:3]) * (0.93 + 0.08 * sten[:, None]) + (s8 - 0.5)[:, None] * [.05, .07, .10]; C = mesaj(C, (.80, .50, .30), 0.26 * st(0.50, 0.8, s8)); nit = np.abs(sum3(P, 4.5, 3, 31) - 0.5); C = mesaj(C, (.62, .18, .14), 0.16 * st(0.030, 0.0, nit) * st(0.42, 0.6, sum3(P, 9, 2, 77)))
    return C, 0.21 * lob + 0.05 * np.clip(1 - c2[:, 0] ** 2, 0, 1)


# ---------- rezna ploskev
def medlobulne(f, zp):
    """Medlobulne arterije in vene v skorji: od ločnih žil pravokotno proti površini, izmenično, s stranskimi vejicami. Med njimi bledi sredični žarki (z). Vrne segmente po vrsti."""
    out = {"a": [], "v": [], "z": []}; h = 0.25; x = np.arange(-24, 40, h); y = np.arange(-56, 56, h); X, Y = np.meshgrid(x, y, indexing="ij"); P = np.stack([X, Y, np.full_like(X, Z0)], -1).reshape(-1, 3); S = GB.vz(f["S"], P); fk, t, _ = piramide(P, S); m = np.where((t > 6).max(1), fk.min(1), 9).reshape(X.shape); r2 = np.random.default_rng(12)
    for c in find_contours(fk.min(1).reshape(X.shape), 1.2):
        c = c * h + [x[0], y[0]]; s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(c, axis=0), axis=1))]
        if s[-1] < 20: continue
        q = np.arange(0.5, s[-1], 0.62); q = q + r2.uniform(-.12, .12, len(q))
        for i, a in enumerate(q):
            p = np.array([np.interp(a, s, c[:, 0]), np.interp(a, s, c[:, 1]), Z0]); s0 = GB.vz(f["S"], [p])[0]
            if s0 < -SKORJA - 1.9 or s0 > -5: continue
            vr = "azvz"[i % 4]; pot = [p]; w = r2.normal(0, .04); cilj = -r2.uniform(1.4, 3.4) if vr == "z" else -r2.uniform(.9, 2.8)
            for _ in range(60):
                g = GB.grad(f["S"], [pot[-1]], 2.5)[0]; g[2] = 0; w = 0.9 * w + r2.normal(0, .035); g = e(g + w * np.array([-g[1], g[0], 0])); pot.append(pot[-1] + g * 0.3)
                if GB.vz(f["S"], [pot[-1]])[0] > cilj: break
            pot = np.array(pot)
            if len(pot) < 6 or (len(pot) >= 60): continue
            if vr == "z": out[vr].append((pot, np.linspace(.26, .03, len(pot)))); continue
            pot = np.vstack([pot[0] - (pot[3] - pot[0]) * (.5 if vr == "a" else -.15), pot]); u = np.linspace(0, 1, len(pot)); r = (0.045 + (0.115 if vr == "a" else 0.13) * (1 - u) ** 1.6) * r2.uniform(.75, 1.2); out[vr].append((pot, r))
            for j in range(3, len(pot) - 3, 3):  # dovodnice glomerulov
                if r2.random() < 0.75 and vr == "a": g = pot[j + 1] - pot[j]; n = np.array([-g[1], g[0], 0]) * r2.choice([-1, 1]); k = e(n + g * 0.9) * r2.uniform(.25, .45); out[vr].append((np.array([pot[j], pot[j] + k]), np.array([.05, .035])))
    return out


def crte(P, sez, meja=1.2, meh=0.0):
    """Najmanjša razdalja / polmer do nabora poti (P: točke)."""
    A = []; R = []
    for p, r in sez:
        L = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; t = np.linspace(0, L[-1], max(2, int(L[-1] / 0.05))); A.append(np.stack([np.interp(t, L, p[:, c]) for c in range(3)], 1)); R.append(np.interp(t, L, r))
    A = np.vstack(A); R = np.concatenate(R); d, j = cKDTree(A).query(P, distance_upper_bound=meja, workers=4); ok = np.isfinite(d); o = np.full(len(P), 9.0); o[ok] = d[ok] / R[j[ok]]; return o


def pas(P, sez):
    """Predznačena razdalja (mm) do traku okoli poti s polmeri."""
    A, R = [], []
    for p, r in sez: L = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; t = np.linspace(0, L[-1], int(L[-1] / .05) + 2); A.append(np.stack([np.interp(t, L, p[:, c]) for c in range(3)], 1)); R.append(np.interp(t, L, r))
    o = np.full(len(P), 9.0)
    for a, r in zip(A, R): d, j = cKDTree(a).query(P, workers=4); o = np.minimum(o, d - r[j])
    return o


def rezna_barva(P, f, zp, ml):
    """Barva, višina (mm) in hrapavost ravne rezne ploskve za točke v ravnini prereza."""
    n = len(P); s30, s8, s2 = sum3(P, 26, 2), sum3(P, 8, 3), sum3(P, 2, 3); s05 = sum3(P, .45, 2); S = GB.vz(f["S"], P); vij = (np.stack([sum3(P, 3.0, 2, k) for k in (3, 41)], 1) - 0.5) * 1.1; Pw = P.copy(); Pw[:, :2] += vij
    fk, t, _ = piramide(P, S); k = fk.argmin(1); fm = fk[np.arange(n), k]; tm = t[np.arange(n), k]; D = e(P - (PC[k] - PU[k] * 3.4)); D[:, 2] = 0; D = e(D); gS = GB.grad(f["S"], P, 2.0); gS[:, 2] = 0; gS = e(gS)
    # skorja: smer sredičnih žarkov = nadaljevanje pahljače piramide, proti površini pravokotno na ovojnico
    glob = np.clip(-S / SKORJA, 0, 2); Ds = e(gS * (1.15 - 0.6 * np.clip(glob, 0, 1))[:, None] + D * (0.6 * np.clip(glob, 0, 1))[:, None] * ((gS * D).sum(1) > 0)[:, None]); z1 = proge(P, Ds, .42, 4.2, 11); z2 = proge(P + 13, Ds, .95, 5.0, 11); g1_ = proge(P + 5, Ds, .22, 1.6, 7)
    C = np.array([.665, .362, .285]) * (1 + 0.13 * (s8 - .5) + 0.12 * (s30 - .5) + 0.10 * (s2 - .5) + 0.12 * (s05 - .5))[:, None]; zar = st(1.2, 6.2, -S) * st(-.35, .55, 0.75 * z2 + 0.45 * z1); C = mesaj(C, (.835, .555, .440), .28 * zar); dz = crte(P + np.c_[vij * .12, 0 * s2], ml["z"], 1.0); C = mesaj(C, (.850, .600, .490), .46 * st(1.9, .4, dz) * st(1.4, 5.2, -S)); C = mesaj(C, (.560, .245, .195), .34 * np.clip(-0.7 * z2 - 0.5 * z1, 0, 1) * st(1.0, 2.5, -S)); C *= (1 + .055 * g1_)[:, None]
    C = mesaj(C, (.600, .270, .215), .55 * st(1.9, .55, -S) * (0.75 + .5 * (s2 - .5)))  # podovojnična plast: temnejša, brez žarkov
    c1 = celice(P * [1, 1, 0] + [0, 0, .37], .50); glom = st(.215, .12, c1[:, 0] + .05 * (s05 - .5)) * st(.9, 1.5, -S) * (1 - .8 * zar) * (c1[:, 2] > .18); obr = st(.34, .22, c1[:, 0]) * (c1[:, 2] > .18) * (1 - .8 * zar); C = mesaj(C, (.86, .60, .50), .22 * obr * (1 - glom)); C = mesaj(C, (.555, .150, .120), .66 * glom); h = .022 * glom - .012 * obr + .020 * z2 * st(1.5, 3, -S) + .03 * (s05 - .5) + .05 * (s2 - .5)
    for vr, b in (("v", (.425, .255, .325)), ("a", (.640, .175, .140))): d = crte(P + np.c_[vij * .10, 0 * s2], ml[vr]); gl = st(.8, 6.0, -S); w = st(1.8, .4, d); C = mesaj(C, b, (.25 + .50 * gl) * w); h += .034 * gl * np.sqrt(np.clip(1 - d * d, 0, 1))
    # piramide: progasta sredica, zunanji pas temnejši, notranji svetlejši, papila bleda
    p1 = proge(P, D, .30, 5.5, 13); p2 = proge(P + 9, D, .72, 7.0, 13); p3 = proge(P + 21, D, .16, 3.0, 9); gb = -(S + SKORJA) + (s8 - .5) * 1.4; zun = st(6.8, 3.0, gb + 1.1 * p2) * st(3.5, 8.0, tm); M = np.tile(np.array([.480, .150, .172]), (n, 1)); M = mesaj(M, (.375, .085, .112), .90 * zun); M = mesaj(M, (.775, .490, .440), .90 * st(3.4, -.6, tm + .5 * p2))
    pr = .62 * p1 + .55 * p2; mo = .35 + .65 * st(1.0, 6.0, tm); M = mesaj(M, (.690, .310, .300), .56 * np.clip(pr, 0, 1) * mo * (.55 + .45 * (1 - zun) + .35 * zun)); M = mesaj(M, (.265, .040, .075), .58 * np.clip(-pr, 0, 1) * mo * (.62 + .38 * zun)); M *= (1 + .07 * p3 + .12 * (s8 - .5) + .05 * (s05 - .5))[:, None]; hm = (.050 * p1 + .045 * p2 + .02 * p3) * mo
    rob = fm + (.55 * p2 + .40 * p1) * st(4, 8, tm) * st(3.0, .5, np.abs(gb)) * .8; wp = st(.13, -.13, rob); C = C * (1 - wp)[:, None] + M * wp[:, None]; h = h * (1 - wp) + hm * wp; C = mesaj(C, (.785, .490, .390), .30 * st(1.9, .3, fm) * st(1.0, 3.0, tm) * (1 - wp) * st(1.0, 3.0, gb)); C = mesaj(C, (.300, .050, .080), .45 * st(.75, .0, np.abs(fm + .3)) * st(1.5, 5, tm) * wp)
    pore = celice(P * [1, 1, 0] + 4.2, .40); C = mesaj(C, (.52, .25, .23), .62 * st(.30, .14, pore[:, 0]) * st(.25, -.25, tm) * wp)
    # ovojnica: svetla vezivna črta, pod njo tanka temna senca
    C = mesaj(C, (.47, .19, .155), .55 * st(.95, .5, -S)); wo = st(.47, .37, -S + .10 * (s2 - .5)); C = mesaj(C, np.array([.895, .790, .735]), wo * .95); h += .05 * wo; R = .44 + .12 * (s2 - .5) - .05 * wp + .05 * zar
    sn = GS.vz(f["sin"], P) + np.where((np.abs(P[:, 0]) > 37) | (np.abs(P[:, 1]) > 47), 9, 0); C = mesaj(C, (.86, .70, .56), .55 * st(.42, .1, sn) * (S < -.5) * (1 - st(.5, -.1, fm)))  # vezivo ob steni sinusa
    # maščoba (tam, kjer seže do ravnine)
    # stene čašic, meha in sečevoda
    Om, Lm = GM.vz(f["Om"], P), GM.vz(f["Lm"], P); zn = (P[:, 0] > GM.lo[0] + .5) & (P[:, 0] < 25.5) & (P[:, 1] < 33); wm = st(.06, -.06, Om) * zn; q = np.clip(-Om / np.maximum(-Om + Lm, .1), 0, 1); W = np.array([.905, .800, .700]) * (1 + .07 * (s2 - .5))[:, None]; W = mesaj(W, (.80, .53, .44), .60 * st(.30, .02, q)); W = mesaj(W, (.965, .905, .835), .75 * st(.55, .9, q)); C = mesaj(C, W, wm); h = h * (1 - wm) + wm * .05 * np.sin(np.pi * q); R = R * (1 - wm) + .38 * wm
    # žile ležijo v reliefu na rezu: pod njimi enakobarvna sled, ob njih le rahla dotikalna senca
    for vr, b in (("a", (.53, .12, .10)), ("v", (.26, .26, .40))): O = GS.vz(f[vr + "Op"], P); O = np.where((np.abs(P[:, 0]) > 49.5) | (np.abs(P[:, 1]) > 47.5) | (P[:, 0] > 37.5), 9, O); C = C * (1 - .20 * st(.42, .05, O))[:, None]; C = mesaj(C, b, st(.04, -.06, O))
    return C, h, R


def rez_nadledvicne(P, f, nad):
    s8, s2, s05 = sum3(P, 6, 3), sum3(P, 1.6, 3), sum3(P, .4, 2); N_ = GN.vz(f["N"], P); L, s = nad; L = np.stack([g1(L[:, k], 12) for k in (0, 1)], 1); t = np.gradient(L, axis=0); nr = e(np.c_[-t[:, 1], t[:, 0]]); nr *= np.sign((nr * (L - [5, 0])).sum(1).mean())
    sr = lambda u: SIRNAD(u) * .5; mesto = lambda u, h: np.c_[np.interp(u, s, L[:, 0]) + np.interp(u, s, nr[:, 0]) * h, np.interp(u, s, L[:, 1]) + np.interp(u, s, nr[:, 1]) * h, np.full(np.shape(u), Z0)]
    u = np.linspace(.06, .94, 120); pot = [(mesto(u, sr(u) + (sum3(mesto(u, sr(u)), 12, 1, 17) - .5) * .5), .10 + .22 * np.sin(np.pi * (u - .06) / .88) + 1.35 * np.exp(-(((u - .47) / .13) ** 2)) * (1 + .15 * np.sin(u * 40)))]
    dm = pas(P + (np.stack([sum3(P, 2.6, 2, k) for k in (3, 41, 77)], 1) - .5) * .5, pot)
    g = GN.grad(f["N"], P, .8); g[:, 2] = 0; g = e(g); D = e(np.where((dm < 3)[:, None], g, g)); pr = proge(P, D, .20, 1.8, 9); pr2 = proge(P + 7, D, .5, 2.4, 9)
    C = np.array([.880, .690, .335]) * (1 + .09 * (s8 - .5) + .06 * (s05 - .5))[:, None]; C = mesaj(C, (.955, .820, .520), .55 * np.clip(.7 * pr + .5 * pr2, 0, 1)); C = mesaj(C, (.720, .500, .205), .45 * np.clip(-.7 * pr - .5 * pr2, 0, 1)); C = mesaj(C, (.735, .480, .225), .55 * st(.60, .25, -N_)); C = mesaj(C, (.90, .80, .66), .9 * st(.20, .10, -N_)); C = mesaj(C, (.640, .420, .250), .65 * st(.60, .10, dm)); md = st(.22, -.22, dm + .15 * (s2 - .5)); M = np.array([.470, .335, .290]) * (1 + .25 * (s2 - .5) + .2 * (s05 - .5))[:, None]; C = C * (1 - md)[:, None] + M * md[:, None]
    C = mesaj(C, (.55, .30, .27), .30 * md * st(.5, .7, sum3(P, 1.1, 2, 9))); return C, .035 * pr + .03 * pr2 - .05 * md, .46 + .1 * (s2 - .5) - .06 * md


# ---------- površine
def zvezdaste(V, F_, G):
    """Zvezdaste vene pod ovojnico: žarki iz središč, položeni na površino."""
    r = np.random.default_rng(8); P = V[r.permutation(len(V))]; iz = [P[0]]; d = np.linalg.norm(P - P[0], axis=1)
    while d.max() > 8.4: i = r.choice(np.flatnonzero(d > max(8.4, d.max() * .8))); iz.append(P[i]); d = np.minimum(d, np.linalg.norm(P - P[i], axis=1))
    out = []
    for c in iz:
        n = G.grad(F_, [c], 1.2)[0]; a = e(np.cross(n, [.3, .5, .8])); b = np.cross(n, a); k = r.integers(3, 8); moc = r.uniform(.45, 1.15); f0 = r.uniform(0, 6)
        for i in range(k):
            fi = f0 + i * 6.283 / k + r.normal(0, .25); w = a * np.cos(fi) + b * np.sin(fi); pot = [c]; L = r.uniform(1.0, 6.0) * (.6 + .5 * moc)
            for _ in range(int(L / .35)): nn = G.grad(F_, [pot[-1]], 1.2)[0]; w = e(w + r.normal(size=3) * .22); w = e(w - nn * (w @ nn)); x = pot[-1] + w * .35; x = x - nn * G.vz(F_, [x])[0]; pot.append(x)
            out.append((np.array(pot), np.linspace(.13 * moc, .03, len(pot)))); j = len(pot) // 2
            if r.random() < .7 and len(pot) > 6: w2 = e(w + .9 * np.cross(G.grad(F_, [pot[j]], 1.2)[0], w) * r.choice([-1, 1])); q = [pot[j]]; [q.append(q[-1] + w2 * .35) for _ in range(r.integers(3, 7))]; q = np.array(q); q = q - G.grad(F_, q, 1.2) * G.vz(F_, q)[:, None]; out.append((q, np.linspace(.07, .03, len(q))))
    I = np.array(iz); T_ = cKDTree(I)
    for i, c in enumerate(I):  # tanke vijugaste zveze med sosednjimi zvezdami
        for j in T_.query(c, k=5)[1][1:]:
            if j < i: continue
            n = max(6, int(np.linalg.norm(I[j] - c) / .35)); u = np.linspace(0, 1, n)[:, None]; q = c + u * (I[j] - c) + np.stack([g1(r.normal(size=n), 2.5) for _ in range(3)], 1) * 1.7 * np.sin(np.pi * u) ** .5
            for _ in range(3): q = q - G.grad(F_, q, 1.2) * G.vz(F_, q)[:, None]
            out.append((q, .065 + .05 * np.abs(np.linspace(-1, 1, n))))
    return out


def barva_ovojnice(P, N, f, zv):
    s30, s8, s2, s05 = sum3(P, 24, 2), sum3(P, 7, 3), sum3(P, 1.8, 3), sum3(P, .5, 2); vij = (np.stack([sum3(P, 2.6, 2, k) for k in (3, 41, 77)], 1) - .5) * 1.0; d = crte(P + vij, zv, 1.0)
    C = np.array([.440, .185, .140]) * (1 + .30 * (s30 - .5) + .26 * (s8 - .5) + .20 * (s2 - .5) + .16 * (s05 - .5))[:, None]; pik = celice(P, 1.05); C = mesaj(C, (.34, .085, .075), .20 * st(.42, .15, pik[:, 0])); C = mesaj(C, (.60, .28, .215), .28 * st(.52, .75, s8)); C = mesaj(C, (.36, .085, .095), .13 * st(4.0, .8, d)); C = mesaj(C, (.29, .060, .085), .52 * st(1.6, .4, d) * st(.28, .62, sum3(P, 11, 2, 66)))
    T = e(np.cross(N, [0.2, .1, 1])); ni = .6 * proge(P, T, .35, 5, 9) + .5 * proge(P + 3, e(np.cross(N, T)), .5, 6, 9); C = mesaj(C, (.80, .625, .565), .085 + .11 * np.clip(ni, 0, 1) + .12 * st(.55, .8, sum3(P, 13, 2, 19)))  # prosojna vezivna ovojnica
    sn = GS.vz(f["sin"], P); zn = (P[:, 0] < 0) & (np.abs(P[:, 1]) < 40) & (sn < 6); C = mesaj(C, (.56, .30, .235), .40 * st(3.4, 1.6, sn + 2 * (s8 - .5)) * zn); C = C * (1 - .55 * st(1.5, .25, sn + .5 * (s2 - .5)) * zn)[:, None]; Cm, hm = mascoba_barva(P, s8); C = mesaj(C, Cm * .80, st(.45, .05, sn + (s2 - .5) * .8) * zn)
    C = mesaj(C, (.84, .66, .53), .95 * st(-1.0, -2.2, GB.vz(f["S"], P)) * st(1.0, .3, sn))  # vezivo stene sinusa
    return C, .032 * ni + .08 * (s2 - .5) + .09 * (s05 - .5) + .03 * np.clip(.6 - pik[:, 0], 0, 1) + .02 * st(1.2, .2, d) + .03 * (sum3(P, 1.0, 2, 8) - .5), np.clip(.56 + .20 * (s8 - .5) + .20 * (s2 - .5) + .22 * (s05 - .5), .38, .82)


def os_(P, zil):
    A = np.vstack([p for p, r, _ in zil]); T = np.vstack([np.gradient(p, axis=0) for p, r, _ in zil]); R = np.concatenate([r for _, r, _ in zil]); d, j = cKDTree(A).query(P, workers=4); return e(T[j]), R[j], d


def spletje(osi):
    """Drobne vzdolžne žile na površini meha in sečevoda: vijugaste poti okoli osi z redkimi povezavami."""
    r2 = np.random.default_rng(21); a_, ra = osi[-2]; m = int(np.linalg.norm(a_ - osi[-1][0][0], axis=1).argmin()); A, r = np.vstack([a_[:m], osi[-1][0]]), np.r_[ra[:m], osi[-1][1]]; s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(A, axis=0), axis=1))]; g = np.arange(0, s[-1], .3); A = np.stack([np.interp(g, s, g1(A[:, c], 2, mode="nearest")) for c in range(3)], 1); r = np.interp(g, s, r) + np.interp(A[:, 1], [-25, -19], [.95, .72]); D = e(np.gradient(A, axis=0)); a = e(np.cross(D, [0, 0, 1.0])); b = np.cross(D, a); out = []
    mesto = lambda i, f: A[i] + (a[i] * np.cos(f)[:, None] + b[i] * np.sin(f)[:, None]) * r[i][:, None]
    for f0 in np.arange(0, 6.28, 6.283 / 7):
        i = np.arange(len(g)); f = f0 + r2.uniform(-.2, .2) + .75 * (sum3(np.c_[g, np.full(len(g), f0 * 9), 0 * g], 14, 2) - .5) + .10 * (sum3(np.c_[g, np.full(len(g), f0 * 9), 0 * g + 50], 2.5, 1) - .5); p = mesto(i, f); w = .19 * np.clip(.75 + .9 * (sum3(p, 8, 2, 64) - .5), .5, 1.1)
        out.append((p, w))
        for k in r2.choice(np.arange(10, len(g) - 30), 4, replace=False): m = r2.integers(18, 30); q = np.arange(k, k + m); out.append((mesto(q, f[k] + np.linspace(0, r2.choice([-1, 1]) * .7, m)), np.linspace(.12, .05, m)))
    return out


def barva_zile(P, N, O, L, D, r, vr, konec):
    """Zunanja stena, svetlina in prerezani konec žile."""
    s8, s2 = sum3(P, 6, 3), sum3(P, 1.6, 3); pr = proge(P, D, .28, 3.5, 9); K = e(np.cross(D, N)); pk = proge(P, K, .30, 2.0, 7); a = vr == "a"; zun = np.array([.570, .130, .105]) if a else np.array([.262, .270, .415]); C = zun * (1 + .34 * (s8 - .5) + .16 * pr + .09 * pk + .10 * (s2 - .5))[:, None]; C = mesaj(C, (.86, .47, .40) if a else (.50, .49, .64), .24 * st(.5, .75, s8) + .20 * np.clip(pr, 0, 1)); vv = np.abs(sum3(P, 3.6, 3, 90) - .5); C = mesaj(C, (.48, .04, .04) if a else (.20, .14, .36), .14 * st(.014, .002, vv) * st(1.2, 2.2, r))
    not_ = np.abs(L) < np.abs(O); I = (np.array([.690, .235, .190]) if a else np.array([.345, .365, .600])) * (1 + .12 * (s8 - .5) + .08 * pr + .05 * pk)[:, None]; C[not_] = I[not_]; q = np.clip(-O / np.maximum(-O + np.maximum(-L, 0) * 0 + np.abs(L), .05), 0, 1); B = np.tile(np.array([.875, .560, .485] if a else [.640, .640, .790]), (len(P), 1)); B = mesaj(B, zun, st(.3, .05, q)); kon = konec < .12; C = mesaj(C, B, st(.34, .10, konec))
    return C, (.045 * pr + .035 * pk + .05 * (s2 - .5)) * (~kon), np.where(not_, .36, .47) + .16 * (s2 - .5)


def main(m, naprava, izhod):
    T = mreza.main(m, naprava); W = CILJ[naprava]["tex"]; trak = W // 128; f = polja_mrez(m); zp = pickle.load(open(f"{m}/zile.pkl", "rb")); S, R = uv(T, W, trak); sir = W // len(TRAK); trakP = {k: ((i + .5) * sir, W - trak / 2) for i, (k, _, _) in enumerate(TRAK)}
    # rastriranje osnovnih mrež in ravnih kart
    fid = np.full((W, W), -1, np.int64); bar = np.zeros((W, W, 2)); imena = []; Vs, Ns, Fs, X = [], [], [], []; o = z0 = 0
    for ime, s in S.items(): Vs.append(s["V"]); Ns.append(s["N"]); Fs.append(s["F"] + o); X.append(s["px"]); imena.append((ime, z0, z0 + len(s["F"]))); o += len(s["V"]); z0 += len(s["F"])
    for ime, (x0, y0, x1, y1, _) in RAVNE.items(): V = np.array([(x0, y0, Z0), (x1, y0, Z0), (x1, y1, Z0), (x0, y1, Z0)]); Vs.append(V); Ns.append(np.tile([0, 0, 1.0], (4, 1))); Fs.append(np.array([[0, 1, 2], [0, 2, 3]]) + o); X.append(np.c_[V[:, :2], np.ones(4)] @ R[ime]); imena.append((ime + "|rez", z0, z0 + 2)); o += 4; z0 += 2
    V, Nn, F, px = np.vstack(Vs), np.vstack(Ns), np.vstack(Fs), np.vstack(X); rastr(px, F, W, W, fid, bar, 0); obrobi(px, F, W, W, fid, bar); y, x = np.nonzero(fid >= 0); t = fid[y, x]; b1, b2 = bar[y, x].T; b0 = 1 - b1 - b2; ip = lambda A: A[F[t, 0]] * b0[:, None] + A[F[t, 1]] * b1[:, None] + A[F[t, 2]] * b2[:, None]
    Tt, w, du, dv = tangente(V, Nn, F, px); P = ip(V); N = e(ip(Nn)); tan = e(ip(Tt)); bit = np.cross(N, tan) * w[F[t, 0]][:, None]; C = np.zeros((len(P), 3)); h = np.zeros(len(P)); Rh = np.full(len(P), .45); print("zasedenih pik", round(len(P) / W / W, 3)); fin = np.ones(len(P))
    ml = medlobulne(f, zp); zv = zvezdaste(S["ovojnica"]["V"], T["ovojnica"][2], GB); red = np.argsort(t, kind="stable"); ts = t[red]
    for ime, a, b in imena:
        I = red[np.searchsorted(ts, a) : np.searchsorted(ts, b)]
        if not len(I): continue
        p, n = P[I], N[I]; k = ime.split("-")[0]
        if ime == "nadledvicna|rez": z = np.load(f"{m}/osnova.npz"); r = rez_nadledvicne(p, f, (z["nadL"], z["nads"]))
        elif ime.endswith("|rez"): r = rezna_barva(p, f, zp, ml)
        elif k == "ovojnica": r = barva_ovojnice(p, n, f, zv)
        elif k in ("skorja", "piramida", "papila"):
            s8, s2 = sum3(p, 7, 3), sum3(p, 1.6, 3)
            if k == "skorja": g = celice(p, .9); c = np.array([.64, .325, .255]) * (1 + .2 * (s8 - .5) + .14 * (s2 - .5))[:, None]; c = mesaj(c, (.52, .13, .10), .6 * st(.25, .12, g[:, 0])); sn = GS.vz(f["sin"], p); c = mesaj(c, (.80, .56, .43), .45 * st(.6, .1, sn) * (np.abs(p[:, 1]) < 45)); r = c, .05 * (s2 - .5), .46 + 0 * s2
            else:
                i = int(ime.split("-")[1]); D = e(p - (PC[i] - PU[i] * 6)); tt = (p - PC[i]) @ PU[i]; p1, p2 = proge(p, D, .32, 5, 11), proge(p + 9, D, .8, 6, 11); c = np.tile(np.array([.60, .26, .235]), (len(p), 1)); c = mesaj(c, (.44, .125, .125), st(6, 12, tt)); c = mesaj(c, (.80, .52, .45), .9 * st(DNO + 3, DNO - 1.5, tt)); q = .6 * p1 + .55 * p2; mo = st(.5, 5, tt); c = mesaj(c, (.80, .44, .38), .5 * np.clip(q, 0, 1) * mo); c = mesaj(c, (.28, .05, .07), .5 * np.clip(-q, 0, 1) * mo); r = c * (1 + .1 * (s8 - .5))[:, None], .05 * q * mo, .40 - .06 * (tt < DNO)
        elif k in ("arterija", "vena", "arterijaP", "venaP"):
            vr = k[0]; zn = "p" if k[-1] == "P" else ""; O, L = GS.vz(f[vr + "O" + zn], p), GS.vz(f[vr + "L" + zn], p); D, rr, _ = os_(p, zp["zilP" if zn else "zil"][vr]); konec = np.full(len(p), 9.0)
            for veja, i, od in mreza.KONCI[vr]: q = zp["zil"][vr][zp["imena"][vr].index(veja)][0]; q0, tt = mreza.rez_konca(q, i, od); s = (p - q0) @ tt; konec = np.where((np.linalg.norm(p - q[i], axis=1) < 9) & (np.abs((n @ tt)) > .8), np.minimum(konec, np.abs(s)), konec)
            for q0, tt, rk in zp["konci"][vr] if zn else (): konec = np.where((np.linalg.norm(p - q0, axis=1) < 2.2 * rk + .3) & (np.abs(n @ tt) > .9), np.minimum(konec, np.abs((p - q0) @ tt)), konec)
            r = barva_zile(p, n, O, L, D, rr, vr, konec)
        elif k in ("meh", "secevod"):
            O, L = GM.vz(f["Om"], p), GM.vz(f["Lm"], p); s8, s2 = sum3(p, 6, 3), sum3(p, 1.5, 3); not_ = np.abs(L) < np.abs(O); from anatomija import VOTLO; osi = [krivulja(a_, b_, .6) for a_, b_ in VOTLO]; D, rr, _ = os_(p, [(a_, b_, 0) for a_, b_ in osi]); pr = proge(p, D, .35, 4, 9); pr2 = proge(p + 4, D, .8, 6, 9); c = np.array([.835, .665, .540]) * (1 + .14 * (s8 - .5) + .06 * pr)[:, None]; vv = crte(p, [(q_ - GM.grad(f["Om"], q_, .7) * GM.vz(f["Om"], q_)[:, None], r_) for q_, r_ in spletje(osi)], 1.0); c = mesaj(c, (.74, .36, .29), .20 * st(3.6, .6, vv)); c = mesaj(c, (.66, .24, .20), (.36 if naprava == "racunalnik" else .22) * st(1.9, .4, vv)); c = mesaj(c, (.93, .83, .73), .30 * np.clip(pr2, 0, 1))
            s = np.array([.905, .770, .670]) * (1 + .10 * (s8 - .5) + .05 * pr2)[:, None]; s = mesaj(s, (.84, .56, .48), .30 * st(.52, .75, s8) + .12 * np.clip(-pr2, 0, 1)); W_ = p + (np.stack([sum3(p, 1.6, 2, k_) for k_ in (3, 41, 77)], 1) - .5) * 1.1; vv = np.abs(sum3(W_, 5.5, 2, 12) - .5); s = mesaj(s, (.78, .42, .36), .26 * st(.016, .002, vv) * st(.45, .65, sum3(p, 8, 2, 64))); c[not_] = s[not_]; kon = (np.abs(n[:, 1]) > .8) & (p[:, 1] < mreza.KONEC + 1.5); c[kon] = (.90, .78, .66); r = c, np.where(not_, .05 * pr2 + .03 * pr, .04 * pr + .05 * st(1.3, .3, vv)), np.where(not_, .40, .42) + .08 * (s2 - .5)
        elif k in ("mascoba", "mascobaR"): c, hh = mascoba_barva(p, sum3(p, 7, 3)); r = c, hh, .50 + .1 * (sum3(p, 1.5, 2) - .5)
        else:
            s8, s2 = sum3(p, 6, 3), sum3(p, 1.5, 3); ce = celice(p, 1.0); c2 = celice(p, .45); c = np.array([.800, .580, .285]) * (1 + .22 * (s8 - .5) + .12 * (s2 - .5))[:, None] * (.93 + .08 * st(0, .3, ce[:, 1] - ce[:, 0]))[:, None]; c = mesaj(c, (.90, .735, .440), .32 * st(.5, .75, s8)); c = mesaj(c, (.63, .355, .185), .38 * st(.5, .3, s8)); nit = np.abs(sum3(p, 5, 3, 21) - .5); c = mesaj(c, (.58, .16, .13), .24 * st(.026, .0, nit) * st(.45, .6, sum3(p, 10, 2, 3))); r = c, .045 * np.clip(1 - ce[:, 0], 0, 1) + .03 * np.clip(1 - c2[:, 0], 0, 1) + .03 * (s2 - .5), .46 + .1 * (s2 - .5)
        C[I], h[I], Rh[I] = r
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
    print("slike", [len(k) // 1024 for k in webp], "kB")
    # ---- senca okolice po ogliščih, posebej za celoto in prerez
    q = {k: vzorci(GA, G_, f[k]) for k, G_ in [(v + s_, GS) for v in ("aO", "aL", "vO", "vL") for s_ in ("", "p")] + [("Om", GM), ("Lm", GM), ("N", GN)]}; ov = vzorci(GA, GB, T["ovojnica"][2]); fc = vzorci(GA, GS, T["mascoba"][2]); fr = vzorci(GA, GS, T["mascobaR"][2]); z = GA.xyz()[2]; y = GA.xyz()[1]
    zile = lambda s_: np.minimum(np.maximum(q["aO" + s_], -q["aL" + s_]), np.maximum(q["vO" + s_], -q["vL" + s_])); votel = np.maximum(q["Om"], -q["Lm"]); Uc = np.minimum.reduce([ov, fc, zile(""), votel, q["N"]]); Up = np.minimum.reduce([np.maximum(np.minimum.reduce([np.maximum(np.maximum(ov, -q["aOp"]), -q["vOp"]), fr, votel, q["N"]]), z - Z0), zile("p"), np.maximum(votel, y + 22.0)]); zar = e(np.random.default_rng(1).normal(size=(NAST[naprava]["zarki"] * 2, 3))); D = []
    for ime, tk, de, pogled, k in deli(T, S, R, trakP):
        ao = zasencenost(Uc if pogled == "c" else Up, GA.lo, GA.k, k["V"] + k["N"] * .55, k["N"], zar, 26.0, .35); ao = np.clip(ao * 1.12, .04, 1); pkV = np.zeros(len(k["V"]), bool); pkV[k["F"][k["pk"]]] = True; ao[pkV] = 1.0; ao = np.maximum(ao, .60) if tk.startswith("mascoba") else ao; ao = np.where(GB.vz(f["S"], k["V"]) < -1.5, np.maximum(ao, .85), ao) if tk in ("povrsina-p", "skorja-p") else ao; D.append((ime, tk, de, k["V"], k["N"], k["px"] / W, ao, k["F"]))
    zapisi(D, webp, izhod)


if __name__ == "__main__": main(*sys.argv[1:4])
