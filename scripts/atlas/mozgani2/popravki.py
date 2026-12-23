"""Možgani 2, korak 5a: drobni popravki telesa. Odstrani ostanke mehkih ovojnic na malih možganih in ob češeriki ter z gladkimi
telesi dopolni, kar je na posnetku tanjše od mreže ali pri odvzemu odtrgano: dno in sprednja stena tretjega prekata, vidna
živca s križiščem (os po posnetku), hipofizni pecelj in hipofiza (dodana, na posnetku je ni), mamilarni telesci, vohalni progi z
betičema (na posnetku sta ob dnu čelnega režnja stisnjeni v brazdo; tu sta dopolnjeni po anatomskih merah). Raba: python popravki.py <mapa>"""
import sys, time, numpy as np
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf, label
from orodja import *
from polja import najvecja

ZIVEC = [((0, 5.0, -19.6), 1.7), ((2, 5.2, -20.3), 1.9), ((4, 7.6, -22.8), 1.75), ((6, 10, -25.0), 1.65), ((8, 12.4, -27.0), 1.65), ((9.6, 15.2, -28.8), 1.65)]
TRAKT = [((0, 4.8, -19.6), 1.7), ((3.5, 3.0, -19.2), 1.5), ((6.5, 0.4, -18.2), 1.3), ((9.0, -2.6, -16.8), 1.1)]
DNO = [((0, -5.4, -16.2), 0.7), ((0, -4.0, -16.5), 0.7), ((0, -1.6, -18.0), 0.75), ((0, 1.5, -19.9), 0.75), ((0, 3.6, -20.2), 0.8)]
STENA = [((0, 6.1, -19.6), 0.55), ((0, 5.9, -16.0), 0.55), ((0, 5.6, -12.0), 0.55), ((0, 5.0, -7.5), 0.6), ((0, 4.4, -4.2), 0.7)]  # lamina terminalis po posnetku
MAMILARNO = (2.7, -7.8, -15.4), (2.3, 2.5, 2.4)
# spodnji rob tkiva med mostom in križiščem (y, z): votlina pod njim je medpeclja kotanja, ne prekat
POD = [(-22, -12), (-16, -9.6), (-12, -10), (-9, -13), (-6, -15.8), (0, -19), (4.5, -21), (11, -21)]
# vodovod in četrti prekat po posnetku: kjer je v ravnini tekočina, je votlina, tudi če jo je maska zaprla
VODOVOD = [(-26.5, -3.0), (-31, -5.4), (-36.5, -11), (-36, -18), (-38.6, -23.4), (-45, -26.8), (-51, -28.4), (-46.6, -37), (-45.6, -44), (-42.6, -46), (-39.6, -40), (-37.4, -31), (-34.2, -21), (-32.6, -14), (-33.2, -10), (-29, -6.4)]
PECELJ = [((0, -1.3, -17.9), 1.6), ((0, -1.1, -20.0), 1.05), ((0, -0.8, -25.0), 0.95), ((0, 0.8, -29.5), 1.2)]
HIPOFIZA = (0, 2.6, -31.4), (6.0, 4.9, 3.1)
CESERIKA = (0, -28.6, 0.6)


def cev(P, L, polx=0.0):
    """Predznačena razdalja do cevi po lomljenki (x zrcaljen); polx raztegne os v ploščico |x| < polx."""
    Q = P.copy(); Q[:, 0] = np.maximum(np.abs(Q[:, 0]) - polx, 0); d = np.full(len(P), 1e3)
    for (a, ra), (b, rb) in zip(L, L[1:]): a, b = np.array(a, float), np.array(b, float); w = b - a; t = np.clip(((Q - a) @ w) / (w @ w), 0, 1); d = np.minimum(d, np.linalg.norm(Q - a - t[:, None] * w, axis=1) - ra - t * (rb - ra))
    return d


def elipsoid(P, c, r): q = (P - np.array(c, float)) / r; k = np.linalg.norm(q, axis=1); return (k - 1) * min(r)


def ceserika(P): y, z = P[:, 1] - CESERIKA[1], P[:, 2] - CESERIKA[2]; return elipsoid(np.c_[P[:, 0], y * 0.94 + z * 0.34, -y * 0.34 + z * 0.94], (0, 0, 0), (3.0, 4.2, 2.5))


def gladko(a, b, k=0.8): h = np.clip(0.5 + 0.5 * (b - a) / k, 0, 1); return b * (1 - h) + a * h - k * h * (1 - h)


def dodano(P):
    """Razdalje do dodanih teles (mm, znotraj −)."""
    return dict(krizisce=gladko(cev(P, ZIVEC), cev(P, TRAKT)), stena=np.minimum(cev(P, DNO, 2.2), cev(P, STENA, 1.2)), pecelj=cev(P, PECELJ), hipofiza=elipsoid(P, *HIPOFIZA), ceserika=ceserika(P), mamilarno=elipsoid(np.c_[np.abs(P[:, 0]), P[:, 1:]], *MAMILARNO))


def okno(o, h, n, lo, hi): i = [slice(max(int((a - o[c]) / h), 0), min(int((b - o[c]) / h) + 1, n[2 - c])) for c, (a, b) in enumerate(zip(lo, hi))]; return tuple(i[::-1])


def tocke(o, h, ix): z, y, x = np.meshgrid(*(o[c] + h * np.arange(s.start, s.stop) for c, s in zip((2, 1, 0), ix)), indexing="ij"); return np.c_[x.ravel(), y.ravel(), z.ravel()]


def ocisti(T, o, h, M):
    """Celo telo na 0,4 mm: tanki štrleči ostanki ovojnic in žil proč (odpiranje 1,5 mm, zunaj sredine), jamice brez pare v okolici
    zapolnjene, površina debla brez drobnih raztrganin."""
    n = [q // 2 * 2 for q in T.shape]; t4 = T[: n[0] : 2, : n[1] : 2, : n[2] : 2]; X = [o[c] + 2 * h * np.arange(t4.shape[2 - c]) for c in range(3)]; z, y, x = np.ix_(*X[::-1]); w = 2 * h
    sred = (np.abs(x) < 15) & (y > -46) & (y < 20) & (z > -40) & (z < 32); r = 1.5; O = edt(~(edt(t4, sampling=w).astype(np.float32) > r), sampling=w).astype(np.float32) <= r + 0.7; proc = t4 & ~O & ~sred; print("štrlečega", round(proc.sum() * w**3), "mm3", flush=True)
    j = np.zeros_like(t4); q = np.s_[:, : int((-84 - o[1]) / w), :]; B = np.pad(t4[q], 20); Z = edt(edt(~B, sampling=w).astype(np.float32) <= 4.5, sampling=w).astype(np.float32) > 4.5; J = Z & ~B; J = edt(~(edt(J, sampling=w).astype(np.float32) > 1.1), sampling=w) <= 1.5; J = (J & Z & ~B)[20:-20, 20:-20, 20:-20]; l, k = label(J); st = np.bincount(l.ravel()); st[0] = 0; J &= (st[l] > 12 / w**3) & (st[l] < 600 / w**3) & (np.abs(x) > 2.5); j[q] = J
    for i in np.flatnonzero((st > 12 / w**3) & (st < 600 / w**3)): c = np.argwhere(l == i).mean(0); print("  jamica", (c[::-1] * w + o).round(1), round(st[i] * w**3, 1), "mm3")
    vecja = lambda A: np.repeat(np.repeat(np.repeat(A, 2, 0), 2, 1), 2, 2); T = T.copy(); T[: n[0], : n[1], : n[2]] &= ~vecja(proc); T[: n[0], : n[1], : n[2]] |= vecja(j)
    ix = okno(o, h, T.shape, (-22, -50, -62), (22, -8, -14)); B = T[ix]; G = gf(B.astype(np.float32), 4.0) > 0.5; D = np.repeat(np.repeat(np.repeat(M[tuple(slice(s.start // 2, s.stop // 2 + 1) for s in ix)] == 8, 2, 0), 2, 1), 2, 2); d = [s.start % 2 for s in ix]; D = D[d[0] : d[0] + B.shape[0], d[1] : d[1] + B.shape[1], d[2] : d[2] + B.shape[2]]
    D = edt(~D, sampling=h) < 1.5; m = edt(M[tuple(slice(s.start // 2, s.stop // 2 + 1) for s in ix)] != 7, sampling=2 * h) > 0; m = np.repeat(np.repeat(np.repeat(m, 2, 0), 2, 1), 2, 2)[d[0] : d[0] + B.shape[0], d[1] : d[1] + B.shape[1], d[2] : d[2] + B.shape[2]]; Q = tocke(o, h, ix); pr = (Q[:, 1].reshape(B.shape) > -36) & (np.abs(Q[:, 0]).reshape(B.shape) > 0); T[ix] = np.where(D & ~m & pr, G, B); return T


def zgladi_dno(T, o, h, M):
    """Spodnja stran senčnih in čelnih režnjev je bila stisnjena ob posodo in ovojnice (plitve jamice): plitve hrapavosti se
    zgladijo (σ 0,8 mm), brazde, globlje od 2,6 mm, ostanejo take, kot so na posnetku."""
    for s in (-1, 1):
        ix = okno(o, h, T.shape, (-66, -50, -62) if s < 0 else (9, -50, -62), (-9, 62, -12) if s < 0 else (66, 62, -12)); B = T[ix]; G = gf(B.astype(np.float32), 4.0) > 0.5; P = np.pad(B, 18, mode="edge"); H = edt(edt(~P, sampling=h).astype(np.float32) <= 3.0, sampling=h).astype(np.float32) - 3.0; H = H[18:-18, 18:-18, 18:-18]
        C = ~B & (H > 0.4); l, n = label(C); naj = np.zeros(n + 1); np.maximum.at(naj, l.ravel(), H.ravel()); naj[0] = 0; G &= ~(naj[l] > 2.6); Z = M[tuple(slice(a.start // 2, a.stop // 2 + 1) for a in ix)]; Z = (Z > 0) & (Z < 7); Z = edt(~Z, sampling=2 * h) < 1.0; Z = np.repeat(np.repeat(np.repeat(Z, 2, 0), 2, 1), 2, 2)[tuple(slice(a.start % 2, a.start % 2 + k) for a, k in zip(ix, B.shape))]
        z = (o[2] + h * np.arange(ix[0].start, ix[0].stop))[:, None, None]; y = (o[1] + h * np.arange(ix[1].start, ix[1].stop))[None, :, None]; Z &= z < np.where(y < 12, -26, -14); print("  dno", s, "spremenjenih", round((Z & (G != B)).sum() * h**3), "mm3"); T[ix] = np.where(Z, G, B)
    return T


def predznacena(B, h): return (edt(B, sampling=h) - edt(~B, sampling=h)).astype(np.float32)


def vohalni(T, o, h, P=None):
    """Vohalna betiča in progi: os teče po dnu čelnega režnja ob vohalni brazdi (višina iz telesa T). Vrne odseke cevi za obe strani."""
    izh = []
    for s in (-1, 1):
        L = []
        for y, x, r, d in ((9.5, 10.4, 1.1, 0.1), (13, 9.6, 1.1, 0.0), (18, 8.9, 1.1, 0.0), (24, 8.0, 1.1, 0.0), (30, 7.2, 1.15, 0.0), (35, 6.6, 1.25, 0.0), (38, 6.3, 1.9, 0.1), (42, 6.0, 2.2, 0.2), (46, 5.8, 2.0, 0.2), (48.5, 5.8, 1.2, 0.2)):
            j, i0, i1 = int((y - o[1]) / h), int((s * x - 2.2 - o[0]) / h), int((s * x + 2.2 - o[0]) / h); q = np.asarray(T[:, j - 2 : j + 3, i0:i1]).any(1); z = o[2] + h * np.where(q.any(0), q.argmax(0), 10**6); L.append((s * x, y, float(np.median(z[z < 0])), r, d))
        z = np.interp([l[1] for l in L], [l[1] for l in L], np.convolve(np.pad([l[2] for l in L], 1, mode="edge"), [0.25, 0.5, 0.25], "valid")); izh.append([((l[0], l[1], w + l[4]), l[3]) for l, w in zip(L, z)])
    return izh


def cev1(P, L, sp=0.8):
    """Kot cev(), brez zrcaljenja; sp splošči presek v navpični smeri."""
    d = np.full(len(P), 1e3); u = np.array([1, 1, 1 / sp])
    for (a, ra), (b, rb) in zip(L, L[1:]): a, b = np.array(a, float), np.array(b, float); w = b - a; t = np.clip(((P - a) @ w) / (w @ w), 0, 1); d = np.minimum(d, np.linalg.norm((P - a - t[:, None] * w) * u, axis=1) - ra - t * (rb - ra))
    return d


def most(T, o, h, M):
    """Most in dno medpeclje kotanje: grudasta spodnja ploskev (ostanki ovojnic) se zgladi po predznačeni razdalji (σ 1,8 mm), po
    sredini dobi plitev žleb bazilarne arterije (0,9 mm)."""
    ix = okno(o, h, T.shape, (-26, -42, -56), (26, -6, -10)); B = T[ix]; x, y, z = tocke(o, h, ix).T; x, y, z = (q.reshape(B.shape) for q in (x, y, z)); f = lambda k: np.repeat(np.repeat(np.repeat(edt(M[tuple(slice(s.start // 2, s.stop // 2 + 1) for s in ix)] != k, sampling=2 * h), 2, 0), 2, 1), 2, 2)[tuple(slice(s.start % 2, s.start % 2 + n) for s, n in zip(ix, B.shape))]
    d = predznacena(B, h); g = gf(d, 1.8 / h); w = gl(-52.0, -48.5, z) * gl(-17.0, -20.5, z) * gl(-36.5, -31.5, y + 0.25 * np.abs(x)) * gl(18.0, 14.0, np.abs(x)) * gl(0.6, 2.4, f(7)) * gl(2.5, 1.2, f(8)); n = d + w * (g - d + 0.10 - 0.9 * np.exp(-((x / 2.0) ** 2) / 2) * gl(-47, -43, z) * gl(-19, -23, z)); B2 = np.where(w > 0.02, n > 0, B)
    O = edt(~(edt(B2, sampling=h) > 1.2), sampling=h) <= 1.3; q = (np.abs(x) < 11) & (y > -21) & (y < -5.5) & (z < -8.5) & (z > -24); B2 &= O | ~q; print("  most in kotanja, spremenjenih", round((B2 != B).sum() * h**3), "mm3", flush=True); T[ix] = B2; return T


def zapri(T, o, h, lo, hi, r):
    """Zaprtje jamic, ožjih od 2r, v oknu lo–hi (mm)."""
    ix = okno(o, h, T.shape, np.array(lo) - r - 1, np.array(hi) + r + 1); B = T[ix]; Q = tocke(o, h, ix); q = np.all((Q > lo) & (Q < hi), 1).reshape(B.shape); T[ix] |= q & (edt(edt(~B, sampling=h) <= r, sampling=h) > r); return T


def razpoka(T, o, h, m):
    """Medpolobelna razpoka: kjer se polobli dotikata, dobi srednja ploskev 0,55 mm prostora na vsako stran, da rez ne pusti drobnih
    krp skorje (temne pike na medialni ploskvi). Komisure, deblo in črv ostanejo celi."""
    from mreza import Srednja
    from sredina import ravno
    n = T.shape; i0, i1 = int((-9 - o[0]) / h), int((9 - o[0]) / h); x = o[0] + h * np.arange(i0, i1); zz, yy = np.meshgrid(o[2] + h * np.arange(n[0]), o[1] + h * np.arange(n[1]), indexing="ij"); R = gf(ravno(yy, zz).astype(np.float32), 5) > 0.03; s = Srednja(m)(yy, zz); k = 0
    for j in range(n[0]): d = np.abs(x[None] - s[j][:, None]) < 0.55; d &= ~R[j][:, None]; B = T[j, :, i0:i1]; k += int((B & d).sum()); B &= ~d
    print("  razpoka", round(k * h**3), "mm3", flush=True); return T


def ostri(T, o, h, M):
    """Spodnji bočni del čelnih režnjev je bil pritisnjen ob posodo, zato so brazde na površini plitve in vijuge zlite: plitev
    relief se ojača (predznačena razdalja σ 0,7 mm proti σ 3 mm), premik ploskve največ ≈ 0,9 mm."""
    for s in (-1, 1):
        ix = okno(o, h, T.shape, (-64, 8, -34) if s < 0 else (12, 8, -34), (-12, 66, 12) if s < 0 else (64, 66, 12)); B = T[ix]; d = predznacena(B, h); a, b = gf(d, 0.7 / h), gf(d, 3.0 / h); x, y, z = tocke(o, h, ix).T; x, y, z = (np.abs(q).reshape(B.shape) if i == 0 else q.reshape(B.shape) for i, q in enumerate((x, y, z)))
        c = np.repeat(np.repeat(np.repeat(edt(M[tuple(slice(q.start // 2, q.stop // 2 + 1) for q in ix)] != 1, sampling=2 * h), 2, 0), 2, 1), 2, 2)[tuple(slice(q.start % 2, q.start % 2 + n) for q, n in zip(ix, B.shape))]; w = gl(1.6, 0.8, c) * gl(12, 4, z) * gl(8, 14, y) * gl(13, 18, x); n = d + w * np.clip(1.6 * (a - b) - 0.10, -1.0, 0.5); print("  ostrenje", s, round(((n > 0) != B).sum() * h**3), "mm3", flush=True); T[ix] = np.where(w > 0.02, n > 0, B)
    return T


def main(m):
    t = time.time(); p = np.load(f"{m}/polja-a.npz"); o = p["o"]; h = float(p["h"]); T = np.load(f"{m}/telo200.npy"); n = T.shape; M = np.load(f"{m}/deli04.npy", mmap_mode="r")
    # štrleči ostanki ovojnic na malih možganih: v teh oknih ostane le, kar prenese odpiranje s kroglo
    for lo, hi, r in (((-24, -98, -58), (-1, -78, -42), 5.0), ((-42, -54, -70), (-17, -28, -55), 3.5), ((17, -72, -72), (34, -50, -56), 2.5)):
        ix = okno(o, h, n, np.array(lo) - 8, np.array(hi) + 8); B = T[ix]; O = edt(~(edt(B, sampling=h) > r), sampling=h) <= r + 0.4; Q = tocke(o, h, ix); q = np.all((Q > lo) & (Q < hi), 1).reshape(B.shape); print("ostanki", (B & ~O & q).sum() * h**3, "mm3"); B &= O | ~q
    ix = okno(o, h, n, (-7, -40, -8), (7, -20, 10)); B = T[ix]; Q = tocke(o, h, ix); c = ceserika(Q).reshape(B.shape); O = edt(~(edt(B, sampling=h) > 1.3), sampling=h) <= 1.4; B &= O | (c > 3.2) | (Q[:, 1].reshape(B.shape) > -26.5); B |= c < 0
    # ostanki ven za streho srednjih možganov in ovojnic pred sprednjo steno tretjega prekata
    ix = okno(o, h, n, (-10, -50, -17), (10, -36, -2)); B = T[ix]; O = edt(~(edt(B, sampling=h) > 1.2), sampling=h) <= 1.3; Q = tocke(o, h, ix); q = (Q[:, 1] > -45.8) & (Q[:, 1] < -39.8) & (np.abs(Q[:, 0]) < 8) & (Q[:, 2] < -4); B &= O | ~q.reshape(B.shape)
    ix = okno(o, h, n, (-3, 5, -21), (3, 10, -2)); B = T[ix]; Q = tocke(o, h, ix); q = (np.abs(Q[:, 0]) < 1.6 + 0.8 * np.clip((Q[:, 1] - 6) / 2, 0, 1)) & (Q[:, 1] > np.interp(Q[:, 2], [-18, -4], [6.6, 5.6])) & (Q[:, 1] < 8.8) & (Q[:, 2] < -3.4) & (Q[:, 2] > -18.5); B &= ~q.reshape(B.shape); w = gl(4.2, 3.2, np.abs(Q[:, 0])) * gl(5.4, 6.2, Q[:, 1]); T[ix] = np.where(w.reshape(B.shape) > 0.5, gf(B.astype(np.float32), 2.5) > 0.5, B)
    # dno četrtega prekata: ependim in siva snov tik pod njim, ki ju je maska izpustila (špranja ob dnu)
    ix = okno(o, h, n, (-8, -43.5, -52), (8, -33, -18)); T[ix] |= gf(np.asarray(np.load(f"{m}/i200.npy", mmap_mode="r")[ix]).astype(np.float32), 0.6) > 102
    T = zapri(zapri(most(T, o, h, M), o, h, (-5, -24.5, -24), (5, -16.5, -15.5), 2.6), o, h, (-2.5, -32, 11), (2.5, -8, 24), 0.9)  # slepa jamica nad mostom; špranja med žuljevim telesom in forniksom
    ix = okno(o, h, n, (-13, -13, -37), (13, 19, -2)); d = dodano(tocke(o, h, ix)); s = np.minimum(gladko(gladko(d["krizisce"], d["stena"]), gladko(d["pecelj"], d["hipofiza"], 1.0)), d["mamilarno"]); T[ix] |= (s < 0).reshape(T[ix].shape); T = najvecja(T)
    T = ostri(zgladi_dno(ocisti(T, o, h, M), o, h, M), o, h, M)
    T = razpoka(T, o, h, m); V = vohalni(T, o, h); np.save(f"{m}/vohalni.npy", np.array([[(*c, r) for c, r in L] for L in V]))
    ix = okno(o, h, n, (-15, 6, -40), (15, 52, -14)); Q = tocke(o, h, ix); T[ix] |= (np.minimum(cev1(Q, V[0]), cev1(Q, V[1])) < 0).reshape(T[ix].shape)
    # tretji prekat, vodovod in četrti prekat: kjer je v ravnini votlina, je široka vsaj 1,8 mm, da je redkejša mreža (telefon) ne zapre
    from mreza import Srednja
    ix = okno(o, h, T.shape, (-4, -47, -45), (4, 11, 16)); B = T[ix]; z, y, x = (o[c] + h * np.arange(s.start, s.stop) for c, s in zip((2, 1, 0), ix)); yy, zz = np.meshgrid(y, z); d = x[None, None] - Srednja(m)(yy, zz)[..., None]; v = ~np.where(np.abs(d) < 0.15, B, False).any(2)
    from matplotlib.path import Path
    J = np.asarray(np.load(f"{m}/i200.npy", mmap_mode="r")[ix]).astype(np.float32); j = np.where(np.abs(d) < 0.15, J, 0).max(2); vod = Path(VODOVOD).contains_points(np.c_[yy.ravel(), zz.ravel()]).reshape(yy.shape); v |= vod & (gf(j, 0.8) < 88); v &= (yy < -22) | (zz > np.interp(yy, *np.array(POD).T))
    B &= ~(v[..., None] & (np.abs(d) < np.where(vod, 1.2, 0.95)[..., None])); T[ix] = B
    np.save(f"{m}/telo200p.npy", T); print("popravki", round(time.time() - t), "s")


if __name__ == "__main__": main(sys.argv[1])
