"""Možgani 2, korak 5a: drobni popravki telesa. Odstrani ostanke mehkih ovojnic na malih možganih in ob češeriki ter z gladkimi
telesi dopolni, kar je na posnetku tanjše od mreže ali pri odvzemu odtrgano: dno in sprednja stena tretjega prekata, vidna
živca s križiščem (os po posnetku), hipofizni pecelj in hipofiza (dodana, na posnetku je ni). Raba: python popravki.py <mapa>"""
import sys, time, numpy as np
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf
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


def main(m):
    t = time.time(); p = np.load(f"{m}/polja-a.npz"); o = p["o"]; h = float(p["h"]); T = np.load(f"{m}/telo200.npy"); n = T.shape; M = np.load(f"{m}/deli04.npy", mmap_mode="r")
    # štrleči ostanki ovojnic na malih možganih: v teh oknih ostane le, kar prenese odpiranje s kroglo
    for lo, hi, r in (((-24, -98, -58), (-1, -78, -42), 5.0), ((-42, -54, -70), (-17, -28, -55), 3.5), ((17, -72, -72), (34, -50, -56), 2.5)):
        ix = okno(o, h, n, np.array(lo) - 8, np.array(hi) + 8); B = T[ix]; O = edt(~(edt(B, sampling=h) > r), sampling=h) <= r + 0.4; Q = tocke(o, h, ix); q = np.all((Q > lo) & (Q < hi), 1).reshape(B.shape); print("ostanki", (B & ~O & q).sum() * h**3, "mm3"); B &= O | ~q
    ix = okno(o, h, n, (-7, -40, -8), (7, -20, 10)); B = T[ix]; Q = tocke(o, h, ix); c = ceserika(Q).reshape(B.shape); O = edt(~(edt(B, sampling=h) > 1.3), sampling=h) <= 1.4; B &= O | (c > 3.2) | (Q[:, 1].reshape(B.shape) > -26.5); B |= c < 0
    ix = okno(o, h, n, (-13, -10, -37), (13, 19, -2)); d = dodano(tocke(o, h, ix)); s = gladko(gladko(d["krizisce"], d["stena"]), gladko(d["pecelj"], d["hipofiza"], 1.0)); T[ix] |= (s < 0).reshape(T[ix].shape); T = najvecja(T)
    np.save(f"{m}/telo200p.npy", T); print("popravki", round(time.time() - t), "s")


if __name__ == "__main__": main(sys.argv[1])
