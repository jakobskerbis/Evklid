"""Možgani 2, korak 5a: drobni popravki telesa. Odstrani ostanke mehkih ovojnic na malih možganih in ob češeriki ter z gladkimi
telesi dopolni, kar je na posnetku tanjše od mreže ali pri odvzemu odtrgano: dno in sprednja stena tretjega prekata, vidna
živca s križiščem (os po posnetku), hipofizni pecelj in hipofiza (dodana, na posnetku je ni). Raba: python popravki.py <mapa>"""
import sys, time, numpy as np
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf, label
from orodja import *
from polja import najvecja

ZIVEC = [((0, 5.0, -19.6), 1.7), ((2, 5.2, -20.3), 1.9), ((4, 7.6, -22.8), 1.75), ((6, 10, -25.0), 1.65), ((8, 12.4, -27.0), 1.65), ((9.6, 15.2, -28.8), 1.65)]
TRAKT = [((0, 4.8, -19.6), 1.7), ((3.5, 3.0, -19.2), 1.5), ((6.5, 0.4, -18.2), 1.3), ((9.0, -2.6, -16.8), 1.1)]
DNO = [((0, -7.0, -16.0), 0.7), ((0, -4.0, -16.5), 0.7), ((0, -1.6, -18.0), 0.75), ((0, 1.5, -19.9), 0.75), ((0, 3.6, -20.2), 0.8)]
STENA = [((0, 5.6, -18.4), 0.6), ((0, 6.6, -12.0), 0.6), ((0, 8.0, -4.6), 0.6)]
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
    return dict(krizisce=gladko(cev(P, ZIVEC), cev(P, TRAKT)), stena=np.minimum(cev(P, DNO, 2.2), cev(P, STENA, 1.2)), pecelj=cev(P, PECELJ), hipofiza=elipsoid(P, *HIPOFIZA), ceserika=ceserika(P))


def okno(o, h, n, lo, hi): i = [slice(max(int((a - o[c]) / h), 0), min(int((b - o[c]) / h) + 1, n[2 - c])) for c, (a, b) in enumerate(zip(lo, hi))]; return tuple(i[::-1])


def tocke(o, h, ix): z, y, x = np.meshgrid(*(o[c] + h * np.arange(s.start, s.stop) for c, s in zip((2, 1, 0), ix)), indexing="ij"); return np.c_[x.ravel(), y.ravel(), z.ravel()]


def ocisti(T, o, h, M):
    """Celo telo na 0,4 mm: tanki štrleči ostanki ovojnic in žil proč (odpiranje 1,5 mm, zunaj sredine), jamice brez pare v okolici
    zapolnjene (na temenu zatilnega režnja je v posnetku mehurček), površina debla brez drobnih raztrganin."""
    n = [q // 2 * 2 for q in T.shape]; t4 = T[: n[0] : 2, : n[1] : 2, : n[2] : 2]; X = [o[c] + 2 * h * np.arange(t4.shape[2 - c]) for c in range(3)]; z, y, x = np.ix_(*X[::-1]); w = 2 * h
    sred = (np.abs(x) < 15) & (y > -46) & (y < 20) & (z > -40) & (z < 32); r = 1.5; O = edt(~(edt(t4, sampling=w).astype(np.float32) > r), sampling=w).astype(np.float32) <= r + 0.7; proc = t4 & ~O & ~sred; print("štrlečega", round(proc.sum() * w**3), "mm3", flush=True)
    j = np.zeros_like(t4); q = np.s_[:, : int((-84 - o[1]) / w), :]; B = np.pad(t4[q], 20); Z = edt(edt(~B, sampling=w).astype(np.float32) <= 4.5, sampling=w).astype(np.float32) > 4.5; J = Z & ~B; J = edt(~(edt(J, sampling=w).astype(np.float32) > 1.1), sampling=w) <= 1.5; J = (J & Z & ~B)[20:-20, 20:-20, 20:-20]; l, k = label(J); st = np.bincount(l.ravel()); st[0] = 0; J &= (st[l] > 12 / w**3) & (st[l] < 600 / w**3) & (np.abs(x) > 2.5); j[q] = J
    for i in np.flatnonzero((st > 12 / w**3) & (st < 600 / w**3)): c = np.argwhere(l == i).mean(0); print("  jamica", (c[::-1] * w + o).round(1), round(st[i] * w**3, 1), "mm3")
    q = tuple(slice(int((a - o[c]) / w), int((b - o[c]) / w)) for c, (a, b) in ((2, (-40, 6)), (1, (-107, -72)), (0, (-36, 4)))); B = t4[q]; Z = edt(edt(~B, sampling=w) <= 9, sampling=w) > 9; Q = ((np.hypot(x + 12.8, z + 17.6) < 9.5) | (np.hypot(x + 6.5, z + 8.0) < 7.5) & (x < -2.2))[q[0], :, q[2]]; J = Z & ~B & Q; print("  jama v levem zatilnem polu", round(J.sum() * w**3), "mm3"); j[q] |= J  # odtis mehurčka v posodi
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


def main(m):
    t = time.time(); p = np.load(f"{m}/polja-a.npz"); o = p["o"]; h = float(p["h"]); T = np.load(f"{m}/telo200.npy"); n = T.shape; M = np.load(f"{m}/deli04.npy", mmap_mode="r")
    # štrleči ostanki ovojnic na malih možganih: v teh oknih ostane le, kar prenese odpiranje s kroglo
    for lo, hi, r in (((-24, -98, -58), (-1, -78, -42), 5.0), ((-42, -54, -70), (-17, -28, -55), 3.5), ((17, -72, -72), (34, -50, -56), 2.5)):
        ix = okno(o, h, n, np.array(lo) - 8, np.array(hi) + 8); B = T[ix]; O = edt(~(edt(B, sampling=h) > r), sampling=h) <= r + 0.4; Q = tocke(o, h, ix); q = np.all((Q > lo) & (Q < hi), 1).reshape(B.shape); print("ostanki", (B & ~O & q).sum() * h**3, "mm3"); B &= O | ~q
    ix = okno(o, h, n, (-7, -40, -8), (7, -20, 10)); B = T[ix]; Q = tocke(o, h, ix); c = ceserika(Q).reshape(B.shape); O = edt(~(edt(B, sampling=h) > 1.3), sampling=h) <= 1.4; B &= O | (c > 3.2) | (Q[:, 1].reshape(B.shape) > -26.5); B |= c < 0
    ix = okno(o, h, n, (-13, -10, -37), (13, 19, -2)); d = dodano(tocke(o, h, ix)); s = gladko(gladko(d["krizisce"], d["stena"]), gladko(d["pecelj"], d["hipofiza"], 1.0)); T[ix] |= (s < 0).reshape(T[ix].shape); T = najvecja(T)
    T = zgladi_dno(ocisti(T, o, h, M), o, h, M)
    # tretji prekat, vodovod in četrti prekat: kjer je v ravnini votlina, je široka vsaj 1,8 mm, da je redkejša mreža (telefon) ne zapre
    from mreza import Srednja
    ix = okno(o, h, T.shape, (-4, -47, -45), (4, 11, 16)); B = T[ix]; z, y, x = (o[c] + h * np.arange(s.start, s.stop) for c, s in zip((2, 1, 0), ix)); yy, zz = np.meshgrid(y, z); d = x[None, None] - Srednja(m)(yy, zz)[..., None]; v = ~np.where(np.abs(d) < 0.15, B, False).any(2); B &= ~(v[..., None] & (np.abs(d) < 0.9)); T[ix] = B
    np.save(f"{m}/telo200p.npy", T); print("popravki", round(time.time() - t), "s")


if __name__ == "__main__": main(sys.argv[1])
