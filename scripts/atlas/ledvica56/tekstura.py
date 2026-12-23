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

NAST = {"racunalnik": dict(kv=(88, 86, 82), zarki=96), "telefon": dict(kv=(76, 66, 58), zarki=64)}
GA = Mreza((-50, -88, -22), (46, 80, 26), 0.5)
TRAK = [("arterija", (.33, .035, .035), .35), ("vena", (.13, .10, .22), .35), ("meh", (.86, .74, .62), .4), ("skorja", (.50, .22, .17), .5), ("rob-arterija", (.93, .70, .61), .5), ("rob-vena", (.585, .580, .745), .5)]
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
    c = celice(P + (sum3(P, 2.6, 2, 55)[:, None] - 0.5) * [1.2, -1.2, 1.2], 1.75); c2 = celice(P + 3.7, 0.8); lob = np.clip(1 - c[:, 0] ** 2 * 1.1, 0, 1); sten = st(-0.05, 0.40, c[:, 1] - c[:, 0])
    C = np.array([.905, .730, .430]) * (0.90 + 0.12 * c[:, 2:3]) * (0.80 + 0.16 * sten[:, None] + 0.08 * lob[:, None]) + (s8 - 0.5)[:, None] * [.05, .07, .10]; C = mesaj(C, (.84, .58, .36), 0.24 * st(0.50, 0.8, s8)); nit = np.abs(sum3(P, 4.5, 3, 31) - 0.5); C = mesaj(C, (.62, .18, .14), 0.16 * st(0.030, 0.0, nit) * st(0.42, 0.6, sum3(P, 9, 2, 77)))
    return C, 0.13 * lob + 0.02 * np.clip(1 - c2[:, 0] ** 2, 0, 1)


# ---------- rezna ploskev
def medlobulne(f, zp):
    """Radialne žile skorje (izmenično arterija in vena, z dovodnicami glomerulov) od meje s sredico skoraj do ovojnice, različno dolge, tudi nasproti stebrom,
    in bledi sredični žarki (z) od osnov piramid. Vrne segmente po vrsti."""
    out = {"a": [], "v": [], "z": []}; h = 0.25; x = np.arange(-24, 40, h); y = np.arange(-56, 56, h); X, Y = np.meshgrid(x, y, indexing="ij"); P = np.stack([X, Y, np.full_like(X, Z0)], -1).reshape(-1, 3); S = GB.vz(f["S"], P); fk, t, _ = piramide(P, S); Fk = fk[:, :7].min(1).reshape(X.shape); SS = S.reshape(X.shape); r2 = np.random.default_rng(12)
    vz_ = lambda F, p: F[int(round((p[0] - x[0]) / h)), int(round((p[1] - y[0]) / h))]; Sin = GS.vz(f["sin"], np.where(np.abs(P) < [37, 47, 99], P, [-49, 0, Z0])).reshape(X.shape); Sin[(np.abs(X) > 37) | (np.abs(Y) > 47)] = 9
    def pot_(p, cilj, w0=.04, nem=.035, od=0.0):
        """Sprehod v krajevni smeri proti ovojnici z rahlim vijuganjem; od = začetni odklon veje (zbledi)."""
        pot = [p]; w = r2.normal(0, w0)
        for _ in range(60):
            g = GB.grad(f["S"], [pot[-1]], 2.5)[0]; g[2] = 0; w = 0.86 * w + r2.normal(0, nem); od *= .84; g = e(g + (w + od) * np.array([-g[1], g[0], 0])); q = pot[-1] + g * 0.25
            if vz_(Fk, q) < .12 or vz_(Sin, q) < .5: return np.array(pot)
            pot.append(q)
            if GB.vz(f["S"], [q])[0] > cilj: return np.array(pot)
        return np.array(pot)
    # medlobulne žile izhajajo iz ločnih (arterije iz ločnih arterij, vene iz ločnih ven), ena do dve veji, različno dolge
    for vr, razmik in (("a", 1.05), ("v", 1.45)):
        for (lp, lr, _), ime in zip(zp["zilP"][vr], zp["imenaP"][vr]):
            if not ime.startswith("loc-"): continue
            s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(lp, axis=0), axis=1))]; a = .9 + r2.uniform(0, razmik)
            while a < s[-1] - .2:
                p = np.array([np.interp(a, s, lp[:, 0]), np.interp(a, s, lp[:, 1]), Z0]); a += razmik * r2.uniform(.55, 1.5); s0 = vz_(SS, p)
                if s0 > -4.5: continue
                g = GB.grad(f["S"], [p], 2.5)[0]; g[2] = 0; p = p + e(g) * .1; dolga = r2.random() < .5; pot = pot_(p, -r2.uniform(1.2, 2.2) if dolga else -r2.uniform(2.6, 5.8), .10, .075)
                if len(pot) < 7: continue
                u = np.linspace(0, 1, len(pot)); m0 = r2.uniform(.75, 1.2); out[vr].append((pot, (.036 + (.052 if vr == "a" else .058) * (1 - u) ** 1.3) * m0))
                for _ in range(r2.integers(0, 3)):
                    j = r2.integers(3, max(4, int(len(pot) * .75))); v = pot_(pot[j], -r2.uniform(1.6, 5.0), .05, .075, r2.choice([-1, 1]) * r2.uniform(.5, .95))
                    if len(v) > 5: out[vr].append((v[: r2.integers(5, 20)], None))
    out = {k: [(p, r if r is not None else np.linspace(.048, .030, len(p))) for p, r in l] for k, l in out.items()}
    # sredični žarki: bledi, neenakomerno razmaknjeni snopi nad osnovami piramid
    for c in find_contours(Fk, .1):
        c = c * h + [x[0], y[0]]; s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(c, axis=0), axis=1))]; a = r2.uniform(.3, 1.4)
        while s[-1] > 20 and a < s[-1]:
            p = np.array([np.interp(a, s, c[:, 0]), np.interp(a, s, c[:, 1]), Z0]); a += r2.uniform(.9, 2.5); s0 = vz_(SS, p)
            if s0 < -SKORJA - 1.6 or s0 > -5: continue
            g = GB.grad(f["S"], [p], 2.5)[0]; g[2] = 0; pot = pot_(p + e(g) * .15, -r2.uniform(1.8, 4.6), .02, .02)
            if len(pot) > 6: out["z"].append((pot, np.linspace(.50, .10, len(pot)) * r2.uniform(.7, 1.3)))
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
    fk, t, _ = piramide(P, S); k = fk.argmin(1); fm = fk[np.arange(n), k]; tm = t[np.arange(n), k]; D = e(P - (PC[k] - PU[k] * 3.4)); D[:, 2] = 0; D = e(D); D0 = D; gS = GB.grad(f["S"], P, 2.0); gS[:, 2] = 0; gS = e(gS)
    # skorja: smer sredičnih žarkov = nadaljevanje pahljače piramide, proti površini pravokotno na ovojnico
    glob = np.clip(-S / SKORJA, 0, 2); Ds = e(gS * (1.15 - 0.6 * np.clip(glob, 0, 1))[:, None] + D * (0.6 * np.clip(glob, 0, 1))[:, None] * ((gS * D).sum(1) > 0)[:, None]); z1 = proge(P, Ds, .42, 4.2, 11); z2 = proge(P + 13, Ds, .95, 5.0, 11); g1_ = proge(P + 5, Ds, .22, 1.6, 7)
    C = np.array([.665, .362, .285]) * (1 + 0.13 * (s8 - .5) + 0.12 * (s30 - .5) + 0.10 * (s2 - .5) + 0.12 * (s05 - .5))[:, None]; zar = st(1.2, 6.2, -S) * st(-.35, .55, 0.75 * z2 + 0.45 * z1); C = mesaj(C, (.835, .555, .440), .09 * zar); dz = crte(P + np.c_[vij * .12, 0 * s2], ml["z"], 1.0); C = mesaj(C, (.840, .570, .455), .34 * st(1.9, .1, dz) * st(1.4, 5.2, -S)); C = mesaj(C, (.560, .245, .195), .05 * np.clip(-0.7 * z2 - 0.5 * z1, 0, 1) * st(1.0, 2.5, -S)); C *= (1 + .020 * g1_ + .30 * (sum3(P, .30, 2, 5) - .5) + .22 * (sum3(P, .75, 2, 25) - .5))[:, None]
    C = mesaj(C, (.600, .270, .215), .55 * st(1.9, .55, -S) * (0.75 + .5 * (s2 - .5)))  # podovojnična plast: temnejša, brez žarkov
    c1 = celice(P * [1, 1, 0] + [0, 0, .28] + np.c_[vij, 0 * s2] * .2, .58); vel = .155 + .09 * c1[:, 2]; je = (c1[:, 2] > .17) * st(1.0, 1.7, -S) * (1 - .75 * st(1.7, .7, dz)) * st(.05, .30, fm); glom = st(vel + .05, vel - .05, c1[:, 0] + .10 * (s05 - .5)) * je; obr = st(vel + .17, vel + .06, c1[:, 0]) * je; C = mesaj(C, (.86, .61, .50), .26 * obr * (1 - glom)); C = mesaj(C, (.520, .150, .115), (.42 + .22 * c1[:, 2]) * glom); h = .022 * glom - .012 * obr + .020 * z2 * st(1.5, 3, -S) + .03 * (s05 - .5) + .05 * (s2 - .5)
    for vr, b in (("v", (.425, .255, .325)), ("a", (.640, .175, .140))): d = crte(P + np.c_[vij * .10, 0 * s2], ml[vr]); gl = st(1.0, 6.0, -S); w = st(2.0, .3, d) * st(.02, .22, fm); C = mesaj(C, b, (.24 + .24 * gl) * w); h += .016 * gl * np.sqrt(np.clip(1 - d * d, 0, 1))
    # piramide: progasta sredica, zunanji pas temnejši, notranji svetlejši, papila bleda
    p1 = proge(P, D, .21, 5.5, 15); p2 = proge(P + 9, D, .50, 7.0, 13); p3 = proge(P + 21, D, .13, 3.2, 11); gb = -(S + SKORJA) + (s8 - .5) * 1.4; zun = st(7.6, 3.4, gb + 1.1 * p2) * st(3.0, 7.0, tm); M = np.tile(np.array([.560, .262, .248]), (n, 1)); M = mesaj(M, (.440, .172, .172), .92 * zun); M = mesaj(M, (.760, .490, .435), .92 * st(6.2, -.6, tm + .6 * p2))
    pr = .62 * p1 + .55 * p2; mo = .35 + .65 * st(1.0, 6.0, tm); M = mesaj(M, (.735, .430, .390), .62 * np.clip(pr, 0, 1) * mo * (.60 + .40 * (1 - zun) + .25 * zun)); M = mesaj(M, (.280, .075, .095), .56 * np.clip(-pr, 0, 1) * mo * (.62 + .38 * zun)); M *= (1 + .07 * p3 + .12 * (s8 - .5) + .05 * (s05 - .5))[:, None]; hm = (.026 * p1 + .030 * p2 + .010 * p3) * mo
    rob = fm + (.55 * p2 + .40 * p1) * st(4, 8, tm) * st(3.0, .5, np.abs(gb)) * .8; wp = st(.34, -.34, rob); C = C * (1 - wp)[:, None] + M * wp[:, None]; h = h * (1 - wp) + hm * wp; C = mesaj(C, (.785, .490, .390), .16 * st(1.9, .3, fm) * st(1.0, 3.0, tm) * (1 - wp) * st(1.0, 3.0, gb)); C = mesaj(C, (.330, .090, .100), .16 * st(.9, .0, np.abs(fm + .4)) * st(1.5, 5, tm) * wp)
    pore = celice(P * [1, 1, 0] + 4.2, .40); C = mesaj(C, (.60, .32, .29), .55 * st(.36, .14, pore[:, 0]) * st(.9, .1, tm) * wp); C = mesaj(C, (.86, .62, .56), .30 * st(1.0, .1, tm) * st(.36, .5, pore[:, 0]) * wp)
    # ovojnica: svetla vezivna črta, pod njo tanka temna senca
    C = mesaj(C, (.47, .19, .155), .55 * st(.95, .5, -S)); wo = st(.47, .37, -S + .10 * (s2 - .5)); C = mesaj(C, np.array([.895, .790, .735]), wo * .95); h += .05 * wo + .34 * (sum3(P, 4.6, 2, 83) - .5) + .10 * (sum3(P, 1.5, 2, 61) - .5); R = np.clip(.40 + .30 * (s8 - .5) + .22 * (s2 - .5) + .16 * (s05 - .5) - .05 * wp + .04 * zar, .24, .62)  # mokra ploskev: rahlo valovita, neenakomerno sijoča
    sn = GS.vz(f["sin"], P) + np.where((np.abs(P[:, 0]) > 37) | (np.abs(P[:, 1]) > 47), 9, 0); C = mesaj(C, (.86, .70, .56), .55 * st(.42, .1, sn) * (S < -.5) * (1 - st(.5, -.1, fm)))  # vezivo ob steni sinusa
    for ime, s_, o_, r_, vr in (("ab", 9.5, 1.75, .42, "a"), ("ab", 16.5, -1.70, .42, "v"), ("ce", 5.6, -1.75, .42, "a"), ("eg", 7.6, 1.75, .40, "v"), ("hi", 14.5, 1.75, .42, "a")):  # žilice, prerezane počez: arterija z debelo bledo steno, vena s tanko in sploščeno svetlino
        m_, w_, n_, _ = zp["M"][ime]; q = P - (m_ + w_ * s_ + n_ * o_); a_ = 1.0 if vr == "a" else 1.55; d = np.hypot((q @ w_) / a_, q @ n_) / r_ + .16 * (s05 - .5); C = C * (1 - .25 * st(1.6, .95, d))[:, None]; C = mesaj(C, (.86, .52, .45) if vr == "a" else (.52, .47, .60), .92 * st(1.08, .92, d) * st(.0, .3, fm)); C = mesaj(C, (.42, .10, .09) if vr == "a" else (.27, .24, .42), .85 * st(.62 if vr == "a" else .86, .46 if vr == "a" else .70, d) * st(.0, .3, fm)); h = h - .05 * st(.8, .4, d)
    # maščoba (tam, kjer seže do ravnine)
    # stene čašic, meha in sečevoda
    Om, Lm = GM.vz(f["Om"], P), GM.vz(f["Lm"], P); zn = (P[:, 0] > GM.lo[0] + .5) & (P[:, 0] < 25.5) & (P[:, 1] < 33); wm = st(.06, -.06, Om) * zn; q = np.clip(-Om / np.maximum(-Om + Lm, .1), 0, 1); W = np.array([.905, .800, .700]) * (1 + .07 * (s2 - .5))[:, None]; W = mesaj(W, (.80, .53, .44), .60 * st(.30, .02, q)); W = mesaj(W, (.965, .905, .835), .75 * st(.55, .9, q)); C = mesaj(C, W, wm); h = h * (1 - wm) + wm * .05 * np.sin(np.pi * q); R = R * (1 - wm) + .38 * wm
    # žile ležijo v reliefu na rezu: pod njimi enakobarvna sled, ob njih le rahla dotikalna senca
    for vr, b in (("a", (.53, .12, .10)), ("v", (.26, .26, .40))): O = GS.vz(f[vr + "Op"], P); O = np.where((np.abs(P[:, 0]) > 49.5) | (np.abs(P[:, 1]) > 47.5) | (P[:, 0] > 37.5), 9, O); C = C * (1 - .30 * st(.50, .0, O) - .07 * st(1.4, .3, O))[:, None]; C = mesaj(C, b, st(.02, -.06, O))
    return C, h, R


def rez_nadledvicne(P, f, nad):
    s8, s2, s05 = sum3(P, 6, 3), sum3(P, 1.6, 3), sum3(P, .4, 2); N_ = GN.vz(f["N"], P); L, s = nad; L = np.stack([g1(L[:, k], 12) for k in (0, 1)], 1); t = np.gradient(L, axis=0); nr = e(np.c_[-t[:, 1], t[:, 0]]); nr *= np.sign((nr * (L - [5, 0])).sum(1).mean())
    sr = lambda u: SIRNAD(u) * .5; mesto = lambda u, h: np.c_[np.interp(u, s, L[:, 0]) + np.interp(u, s, nr[:, 0]) * h, np.interp(u, s, L[:, 1]) + np.interp(u, s, nr[:, 1]) * h, np.full(np.shape(u), Z0)]
    u = np.linspace(.06, .94, 120); pot = [(mesto(u, sr(u) + (sum3(mesto(u, sr(u)), 12, 1, 17) - .5) * .5), .09 + .10 * np.sin(np.pi * (u - .06) / .88) + .36 * np.exp(-(((u - .47) / .15) ** 2)) * (1 + .15 * np.sin(u * 40)))]
    dm = pas(P + (np.stack([sum3(P, 2.6, 2, k) for k in (3, 41, 77)], 1) - .5) * .5, pot)
    g = GN.grad(f["N"], P, .8); g[:, 2] = 0; g = e(g); D = e(np.where((dm < 3)[:, None], g, g)); pr = proge(P, D, .20, 1.8, 9); pr2 = proge(P + 7, D, .5, 2.4, 9)
    C = np.array([.880, .690, .335]) * (1 + .09 * (s8 - .5) + .06 * (s05 - .5))[:, None]; C = mesaj(C, (.955, .820, .520), .55 * np.clip(.7 * pr + .5 * pr2, 0, 1)); C = mesaj(C, (.720, .500, .205), .45 * np.clip(-.7 * pr - .5 * pr2, 0, 1)); C = mesaj(C, (.735, .480, .225), .55 * st(.60, .25, -N_)); C = mesaj(C, (.90, .80, .66), .9 * st(.20, .10, -N_)); C = mesaj(C, (.640, .420, .250), .65 * st(.60, .10, dm)); md = st(.22, -.22, dm + .15 * (s2 - .5)); M = np.array([.470, .335, .290]) * (1 + .25 * (s2 - .5) + .2 * (s05 - .5))[:, None]; C = C * (1 - md)[:, None] + M * md[:, None]
    C = mesaj(C, (.55, .30, .27), .30 * md * st(.5, .7, sum3(P, 1.1, 2, 9))); Sm = GB.vz(f["S"], P) + .7 * (s2 - .5); C = mesaj(C, (.50, .29, .15), .60 * st(.42, .1, np.abs(Sm - 1.3))); C = mesaj(C, mascoba_barva(P, s8)[0] * [1.05, 1.08, 1.15], st(1.3, 1.05, Sm)); return C, .035 * pr + .03 * pr2 - .05 * md, .46 + .1 * (s2 - .5) - .06 * md


# ---------- površine
def zvezdaste(V, F_, G):
    """Zvezdaste vene pod ovojnico: žarki iz središč, položeni na površino."""
    r = np.random.default_rng(8); P = V[r.permutation(len(V))]; iz = [P[0]]; d = np.linalg.norm(P - P[0], axis=1)
    while d.max() > 11.5: i = r.choice(np.flatnonzero(d > max(11.5, d.max() * .72))); iz.append(P[i]); d = np.minimum(d, np.linalg.norm(P - P[i], axis=1))
    out = []
    for c in iz:
        n = G.grad(F_, [c], 1.2)[0]; a = e(np.cross(n, [.3, .5, .8])); b = np.cross(n, a); k = r.integers(3, 8); moc = r.uniform(.22, 1.2); f0 = r.uniform(0, 6)
        for i in range(k):
            fi = f0 + i * 6.283 / k + r.normal(0, .25); w = a * np.cos(fi) + b * np.sin(fi); pot = [c]; L = r.uniform(1.0, 6.0) * (.6 + .5 * moc)
            for _ in range(int(L / .35)): nn = G.grad(F_, [pot[-1]], 1.2)[0]; w = e(w + r.normal(size=3) * .22); w = e(w - nn * (w @ nn)); x = pot[-1] + w * .35; x = x - nn * G.vz(F_, [x])[0]; pot.append(x)
            out.append((np.array(pot), np.linspace(.155 * moc, .035, len(pot)))); j = len(pot) // 2
            if r.random() < .7 and len(pot) > 6: w2 = e(w + .9 * np.cross(G.grad(F_, [pot[j]], 1.2)[0], w) * r.choice([-1, 1])); q = [pot[j]]; [q.append(q[-1] + w2 * .35) for _ in range(r.integers(3, 7))]; q = np.array(q); q = q - G.grad(F_, q, 1.2) * G.vz(F_, q)[:, None]; out.append((q, np.linspace(.07, .03, len(q))))
    I = np.array(iz); T_ = cKDTree(I)
    for i, c in enumerate(I):  # tanke vijugaste zveze med sosednjimi zvezdami
        for j in T_.query(c, k=5)[1][1:]:
            if j < i or r.random() < .45: continue
            n = max(6, int(np.linalg.norm(I[j] - c) / .35)); u = np.linspace(0, 1, n)[:, None]; q = c + u * (I[j] - c) + np.stack([g1(r.normal(size=n), 2.5) for _ in range(3)], 1) * 1.7 * np.sin(np.pi * u) ** .5
            for _ in range(3): q = q - G.grad(F_, q, 1.2) * G.vz(F_, q)[:, None]
            out.append((q, .065 + .05 * np.abs(np.linspace(-1, 1, n))))
    return out


def barva_ovojnice(P, N, f, zv):
    s30, s8, s2, s05 = sum3(P, 24, 2), sum3(P, 7, 3), sum3(P, 1.8, 3), sum3(P, .5, 2); vij = (np.stack([sum3(P, 2.6, 2, k) for k in (3, 41, 77)], 1) - .5) * 1.0; d = crte(P + vij, zv, 1.0)
    C = np.array([.440, .185, .140]) * (1 + .30 * (s30 - .5) + .26 * (s8 - .5) + .20 * (s2 - .5) + .16 * (s05 - .5))[:, None]; pik = celice(P, 1.05); C = mesaj(C, (.34, .085, .075), .20 * st(.42, .15, pik[:, 0])); C = mesaj(C, (.60, .28, .215), .28 * st(.52, .75, s8)); C = mesaj(C, (.36, .085, .095), .12 * st(5.0, .6, d)); C = mesaj(C, (.30, .065, .085), .46 * st(2.1, .2, d) * st(.22, .58, sum3(P, 11, 2, 66)))
    ni = 1.6 * (sum3(P, 2.2, 3, 14) - .5) + .8 * (sum3(P, 6, 2, 29) - .5); C = mesaj(C, (.80, .625, .565), .085 + .11 * np.clip(ni, 0, 1) + .12 * st(.55, .8, sum3(P, 13, 2, 19)))  # prosojna vezivna ovojnica
    sn = GS.vz(f["sin"], P); zn = (P[:, 0] < 0) & (np.abs(P[:, 1]) < 40) & (sn < 6); C = mesaj(C, (.56, .30, .235), .40 * st(3.4, 1.6, sn + 2 * (s8 - .5)) * zn); C = C * (1 - .55 * st(1.5, .25, sn + .5 * (s2 - .5)) * zn)[:, None]; Cm, hm = mascoba_barva(P, s8); C = mesaj(C, Cm * .80, st(.45, .05, sn + (s2 - .5) * .8) * zn)
    C = mesaj(C, (.84, .66, .53), .95 * st(-1.0, -2.2, GB.vz(f["S"], P)) * st(1.0, .3, sn))  # vezivo stene sinusa
    return C, .050 * (s2 - .5) + .040 * (s05 - .5) + .012 * np.clip(.6 - pik[:, 0], 0, 1) + .010 * st(1.2, .2, d), np.clip(.60 + .30 * (s8 - .5) + .34 * (s2 - .5) + .30 * (s05 - .5), .36, .86)


def os_(P, zil):
    A = np.vstack([p for p, r, _ in zil]); T = np.vstack([np.gradient(p, axis=0) for p, r, _ in zil]); R = np.concatenate([r for _, r, _ in zil]); d, j = cKDTree(A).query(P, workers=4); return e(T[j]), R[j], d


def na_steno(q, O):
    """Točke poti, položene na zunanjo steno (sicer je žilica črtkana)."""
    for _ in range(4): q = q - GM.grad(O, q, .5) * GM.vz(O, q)[:, None]
    return q


def spletje(osi):
    """Drobne vzdolžne žile na površini meha in sečevoda: vijugaste poti okoli osi z redkimi povezavami."""
    r2 = np.random.default_rng(21); a_, ra = osi[-2]; m = int(np.linalg.norm(a_ - osi[-1][0][0], axis=1).argmin()); A, r = np.vstack([a_[:m], osi[-1][0]]), np.r_[ra[:m], osi[-1][1]]; s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(A, axis=0), axis=1))]; g = np.arange(0, s[-1], .3); A = np.stack([np.interp(g, s, g1(A[:, c], 2, mode="nearest")) for c in range(3)], 1); r = np.interp(g, s, r) + np.interp(A[:, 1], [-25, -19], [.95, .72]); D = e(np.gradient(A, axis=0)); a = e(np.cross(D, [0, 0, 1.0])); b = np.cross(D, a); out = []
    mesto = lambda i, f: A[i] + (a[i] * np.cos(f)[:, None] + b[i] * np.sin(f)[:, None]) * r[i][:, None]
    for f0 in np.arange(0, 6.28, 6.283 / 7):
        i = np.arange(len(g)); f = f0 + r2.uniform(-.2, .2) + 1.9 * (sum3(np.c_[g, np.full(len(g), f0 * 9), 0 * g], 11, 2) - .5) + .55 * (sum3(np.c_[g, np.full(len(g), f0 * 9), 0 * g + 50], 2.5, 1) - .5); p = mesto(i, f); w = .115 * np.clip(.75 + .9 * (sum3(p, 8, 2, 64) - .5), .5, 1.1)
        out.append((p, w))
        for k in r2.choice(np.arange(10, len(g) - 30), 11, replace=False): m = r2.integers(18, 30); q = np.arange(k, k + m); out.append((mesto(q, f[k] + np.linspace(0, r2.choice([-1, 1]) * r2.uniform(.5, 1.3), m)), np.linspace(.085, .035, m)))
    return out


def barva_zile(P, N, O, L, D, r, vr, konec, glob, sosed):
    """Zunanja stena, svetlina in prerezani konec žile."""
    s8, s2 = sum3(P, 6, 3), sum3(P, 1.6, 3); pr = proge(P, D, .28, 3.5, 9); K = e(np.cross(D, N)); pk = proge(P, K, .30, 2.0, 7); a = vr == "a"; zun = np.array([.570, .130, .105]) if a else np.array([.262, .270, .415]); C = zun * (1 + .34 * (s8 - .5) + .16 * pr + .09 * pk + .10 * (s2 - .5))[:, None]; C = mesaj(C, (.86, .47, .40) if a else (.50, .49, .64), .24 * st(.5, .75, s8) + .20 * np.clip(pr, 0, 1)); vv = np.abs(sum3(P, 3.6, 3, 90) - .5); C = mesaj(C, (.48, .04, .04) if a else (.20, .14, .36), .14 * st(.014, .002, vv) * st(1.2, 2.2, r)); C = C * (1 - .24 * st(.8, .0, sosed))[:, None]
    not_ = np.abs(L) < np.abs(O); I = (np.array([.640, .200, .165]) if a else np.array([.235, .245, .420])) * (1 + .12 * (s8 - .5) + .08 * pr + .05 * pk)[:, None]; I = mesaj(I, (.150, .020, .022) if a else (.060, .055, .140), .90 * st(-.6 if vr == "v" else .0, 6.5, glob)); C[not_] = I[not_]; q = np.clip(-O / np.maximum(-O + np.abs(L), .05), 0, 1); B = np.tile(np.array([.890, .640, .560] if a else [.560, .560, .720]), (len(P), 1)); B = mesaj(B, (.965, .790, .710) if a else (.640, .640, .790), .5 * st(.45, .9, q)); kon = konec < .30; C = mesaj(C, B, .35 * st(1.0, .3, konec) * ~not_ * a)
    return C, (.045 * pr + .035 * pk + .05 * (s2 - .5)) * (~kon), np.where(not_ & (glob > 0), .92, .47) + .16 * (s2 - .5)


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
            vr = k[0]; zn = "p" if k[-1] == "P" else ""; O, L = GS.vz(f[vr + "O" + zn], p), GS.vz(f[vr + "L" + zn], p); D, rr, _ = os_(p, zp["zilP" if zn else "zil"][vr]); konec = np.full(len(p), 9.0); glob = np.zeros(len(p))
            for veja, i, od in mreza.KONCI[vr]: q = zp["zil"][vr][zp["imena"][vr].index(veja)][0]; q0, tt = mreza.rez_konca(q, i, od); s = (p - q0) @ tt; bl = np.linalg.norm(p - q[i], axis=1); konec = np.where(bl < 9, np.minimum(konec, np.abs(s)), konec); glob = np.where(bl < 16, np.maximum(glob, s), glob)
            for q0, tt, rk in zp["konci"][vr] if zn else (): konec = np.where((np.linalg.norm(p - q0, axis=1) < 2.2 * rk + .3) & (np.abs(n @ tt) > .9), np.minimum(konec, np.abs((p - q0) @ tt)), konec)
            r = barva_zile(p, n, O, L, D, rr, vr, konec, glob, GS.vz(f[("v" if vr == "a" else "a") + "O" + zn], p))
        elif k in ("meh", "secevod"):
            O, L = GM.vz(f["Om"], p), GM.vz(f["Lm"], p); s8, s2 = sum3(p, 6, 3), sum3(p, 1.5, 3); not_ = np.abs(L) < np.abs(O); from anatomija import VOTLO; osi = [krivulja(a_, b_, .6) for a_, b_ in VOTLO]; D, rr, _ = os_(p, [(a_, b_, 0) for a_, b_ in osi]); pr = proge(p, D, .35, 4, 9); pr2 = proge(p + 4, D, .8, 6, 9); c = np.array([.835, .665, .540]) * (1 + .14 * (s8 - .5) + .06 * pr)[:, None]; vv = crte(p, [(na_steno(q_, f["Om"]), r_) for q_, r_ in spletje(osi)], 1.0); c = mesaj(c, (.74, .36, .29), .08 * st(3.6, .6, vv)); c = mesaj(c, (.70, .33, .27), (.20 if naprava == "racunalnik" else .13) * st(2.0, .3, vv) * st(.32, .62, sum3(p, 4, 2, 91))); c = mesaj(c, (.93, .83, .73), .30 * np.clip(pr2, 0, 1))
            s = np.array([.905, .770, .670]) * (1 + .10 * (s8 - .5) + .05 * pr2)[:, None]; s = mesaj(s, (.84, .56, .48), .30 * st(.52, .75, s8) + .12 * np.clip(-pr2, 0, 1)); W_ = p + (np.stack([sum3(p, 1.6, 2, k_) for k_ in (3, 41, 77)], 1) - .5) * 1.1; vv = np.abs(sum3(W_, 5.5, 2, 12) - .5); s = mesaj(s, (.78, .42, .36), .26 * st(.016, .002, vv) * st(.45, .65, sum3(p, 8, 2, 64))); c[not_] = s[not_]; gz = np.clip(Z0 - p[:, 2], 0, 9) * (p[:, 1] > -30); zd = np.full(len(p), 9.0)
            for k_ in (.4, .8, 1.3, 1.9, 2.6, 3.4): zd = np.minimum(zd, np.minimum(*[GS.vz(f[v_ + "Op"], np.clip(p + np.array([-.16, .24, 1.0]) * k_, [-49.9, -47.9, -12.9], [37.9, 47.9, 14.9])) for v_ in "av"]) + .10 * k_)
            s = mesaj(s, (.60, .36, .29), .62 * st(.4, 5.0, gz)); s = s * (1 - .30 * st(1.1, -.2, zd) * (p[:, 2] < Z0) * (p[:, 1] > -30))[:, None]; c[not_] = s[not_]; ks = (p - [0, mreza.KONEC, 0]) @ e([-.05, 1, -.06]); c = mesaj(c, (.13, .030, .030), not_ * (.80 * st(-22, -33, p[:, 1]) * (p[:, 1] > -45) + .97 * st(.05, 2.5, ks) * (p[:, 1] <= -45))); c = mesaj(c, (1.0, .90, .79), np.where(ks < .05, 1, .7 * st(.8, .05, ks) * ~not_)); r = c, np.where(not_, .05 * pr2 + .03 * pr, .04 * pr + .05 * st(1.3, .3, vv)), np.where(not_, .40, .42) + .08 * (s2 - .5)
        elif k in ("mascoba", "mascobaR"): c, hh = mascoba_barva(p, sum3(p, 7, 3)); zd = np.minimum(GS.vz(f["aOp" if k[-1] == "R" else "aO"], p), GS.vz(f["vOp" if k[-1] == "R" else "vO"], p)); c = c * (1 - .40 * st(1.2, .0, zd)[:, None] * [.80, 1.0, 1.12]); c = c * ([1.05, 1.0, .88] if k == "mascoba" else [1, 1, 1]); r = c, hh, (.62 if k == "mascoba" else .50) + .1 * (sum3(p, 1.5, 2) - .5)
        else:
            s8, s2 = sum3(p, 6, 3), sum3(p, 1.5, 3); ce = celice(p, 1.0); c2 = celice(p, .45); c = np.array([.800, .580, .285]) * (1 + .22 * (s8 - .5) + .12 * (s2 - .5))[:, None] * (.93 + .08 * st(0, .3, ce[:, 1] - ce[:, 0]))[:, None]; c = mesaj(c, (.90, .735, .440), .32 * st(.5, .75, s8)); c = mesaj(c, (.63, .355, .185), .38 * st(.5, .3, s8)); nit = np.abs(sum3(p, 5, 3, 21) - .5); c = mesaj(c, (.58, .16, .13), .24 * st(.026, .0, nit) * st(.45, .6, sum3(p, 10, 2, 3))); c = mesaj(c, mascoba_barva(p, s8)[0], st(1.3, .8, GB.vz(f["S"], p) + 1.2 * (s2 - .5))); c = c * (1 - .50 * st(1.5, .1, np.where(np.abs(p[:, 1]) < 46, GS.vz(f["vO"], p), 9)))[:, None]; r = c, .045 * np.clip(1 - ce[:, 0], 0, 1) + .03 * np.clip(1 - c2[:, 0], 0, 1) + .03 * (s2 - .5), .46 + .1 * (s2 - .5)
        if k in ("arterija", "vena", "mascoba"): r = r[0] * (1 - .62 * st(3.6, .2, GB.vz(T["ovojnica"][2], p)) * st(-9, -2, GB.vz(f["S"], p)))[:, None], *r[1:]  # dotikalna senca pod robom hilusa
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
    zile = lambda s_: np.minimum(np.maximum(q["aO" + s_], -q["aL" + s_]), np.maximum(q["vO" + s_], -q["vL" + s_])); votel = np.maximum(q["Om"], -q["Lm"]); Uc = np.minimum.reduce([ov, fc, zile(""), votel, q["N"]]); Up = np.minimum.reduce([np.maximum(np.minimum.reduce([np.maximum(np.maximum(ov, -q["aOp"]), -q["vOp"]), fr, votel, q["N"]]), z - Z0), zile("p")]); zar = e(np.random.default_rng(1).normal(size=(NAST[naprava]["zarki"] * 2, 3))); D = []
    for ime, tk, de, pogled, k in deli(T, S, R, trakP):
        ao = zasencenost(Uc if pogled == "c" else Up, GA.lo, GA.k, k["V"] + k["N"] * .55, k["N"], zar, 26.0, .35); ao = np.clip(ao * 1.12, .04, 1); pkV = np.zeros(len(k["V"]), bool); pkV[k["F"][k["pk"]]] = True; ao[pkV] = 1.0; ao = np.maximum(ao, .50) if tk.startswith("mascoba") else ao; ao = np.where(GB.vz(f["S"], k["V"]) < -1.5, np.maximum(ao, .85), ao) if tk in ("povrsina-p", "skorja-p") else ao; ao = np.maximum(ao, .80 * st(-2.0, -8.0, GB.vz(f["S"], k["V"]))) if tk in ("arterija", "vena", "meh") else ao; D.append((ime, tk, de, k["V"], k["N"], k["px"] / W, ao, k["F"]))
    zapisi(D, webp, izhod)


if __name__ == "__main__": main(*sys.argv[1:4])
