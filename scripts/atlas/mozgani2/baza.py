"""Možgani 2, korak 5c: baza možganov in srednje votline. Vidna živca s križiščem in vidnima traktoma (potek po posnetku, okrogel
presek 4,5 mm, spredaj raven rez), hipofiza na peclju (dodana, na posnetku je ni), vohalni progi z betičema (potek ob vohalni
brazdi po posnetku, debelina po anatomskih merah), tretji prekat z zveznim robom in medtalamični stik v velikosti, v kateri je
tkivo na posnetku zares zraščeno. Vse v mm MNI, |x| zrcalno. Raba: python baza.py <mapa>  (telo200f.npy → telo200b.npy)"""
import sys, time, numpy as np, numba as nb
from scipy.interpolate import CubicSpline
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf
from orodja import *

# (|x|, y, z, polmer): središčnici živca (od križišča do reza spredaj) in trakta (okoli možganskega kraka pod senčni reženj)
ZIVEC = [(0, 3.4, -20.3, 2.3), (2.7, 5.7, -21.2, 2.4), (5.0, 8.8, -24.1, 2.45), (7.0, 12.2, -27.7, 2.45), (9.0, 16.4, -31.4, 2.45)]
TRAKT = [(0, 4.6, -20.3, 2.3), (4.4, 2.9, -20.0, 2.3), (7.3, 0.8, -18.9, 2.2), (9.3, -1.7, -17.2, 2.1), (10.9, -4.4, -15.4, 2.05), (13.0, -7.2, -13.9, 2.0), (15.6, -10.2, -12.2, 1.9), (18.0, -13.5, -10.0, 1.7)]
KRIZ = (0, 4.0, -20.3), (5.4, 3.5, 1.9)
PECELJ = [(0, -1.7, -18.7, 1.9), (0, -1.9, -19.6, 1.45), (0, -2.1, -20.8, 1.15), (0, -2.2, -24.0, 1.05), (0, -2.0, -28.6, 1.15)]
HIPOFIZA = (0, -1.8, -30.6), (7.1, 4.9, 3.3)  # 13 × 9 × 6 mm po pomanjšanju na povprečno velikost
# vohalni progi: (y, x, polmer) po posnetku (brazda med ravno in orbitalnimi vijugami), leva in desna posebej; višina iz telesa
VOHALNI = {-1: [(12, -10.8, 1.5), (13.5, -10.7, 1.45), (15, -10.4, 1.4), (17, -10.0, 1.35), (20, -9.4, 1.3), (23, -8.9, 1.3), (26, -8.2, 1.3), (29, -7.6, 1.3), (32, -7.2, 1.3), (35, -6.8, 1.4), (37.5, -6.6, 1.8)],
           1: [(12, 9.6, 1.5), (13.5, 9.0, 1.45), (15, 8.4, 1.4), (17, 7.8, 1.35), (20, 7.0, 1.3), (23, 6.4, 1.3), (26, 6.1, 1.3), (29, 6.1, 1.3), (32, 6.5, 1.3), (35, 6.5, 1.4), (37.5, 6.3, 1.8)]}
BETIC = (5.8, 2.75)  # polovična dolžina in širina
# tretji prekat s prostorom pod forniksom (y, z): spodnji rob forniksa, sprednja komisura, lamina terminalis, dno nad križiščem, mamilarni telesci, tegmentum, češerika
PREKAT = [(-26, 16.7), (-22, 17.5), (-19, 17.6), (-15.6, 16.8), (-12, 15.6), (-8.8, 14.2), (-6.0, 12.4), (-3.8, 10.0), (-2.0, 7.2), (-0.8, 4.6), (0.4, 1.9), (1.2, -0.8), (2.1, -3.6), (3.3, -5.7), (4.4, -7.8), (4.95, -12), (5.2, -15.6), (4.9, -17.9),
          (2.6, -18.3), (0.4, -18.1), (-1.8, -17.0), (-4, -15.8), (-6.0, -14.4), (-7.6, -12.6), (-9.6, -10.4), (-12.4, -8.1), (-16, -6.0), (-19.5, -5.0), (-23, -4.9), (-25.6, -4.7), (-25.0, -2.6), (-24.0, -0.8), (-24.2, 1.6), (-25.4, 3.6), (-27.4, 5.6), (-29.0, 9.0), (-28.6, 13.6)]
# medtalamični stik: steni prekata se v posodi dotikata na ≈ 17 × 12 mm, brez temne črte med njima (zares zraščen) je le ta del
STIK = (-9.4, 4.7), (5.4, 2.8), np.radians(-22)


def krivulja(L, n=60):
    """Gladka krivulja skozi točke (x, y, z, r)."""
    A = np.array(L, float); s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(A[:, :3], axis=0), axis=1))]; return CubicSpline(s, A)(np.linspace(0, s[-1], n))


def cev(P, K, sp=1.0):
    """Predznačena razdalja (znotraj −) do cevi po gostih točkah K (x, y, z, r); sp splošči presek navpično."""
    return _cev(np.asarray(P, float), np.asarray(K, float), sp).astype(float)


@nb.njit(parallel=True, fastmath=True, cache=True)
def _cev(P, K, sp):
    izh = np.empty(len(P), np.float32)
    for i in nb.prange(len(P)):
        d = 1e3
        for j in range(len(K) - 1):
            a, b = K[j], K[j + 1]; wx, wy, wz = b[0] - a[0], b[1] - a[1], b[2] - a[2]; x, y, z = P[i, 0] - a[0], P[i, 1] - a[1], P[i, 2] - a[2]; t = min(max((x * wx + y * wy + z * wz) / (wx * wx + wy * wy + wz * wz), 0.0), 1.0)
            d = min(d, np.sqrt((x - t * wx) ** 2 + (y - t * wy) ** 2 + ((z - t * wz) / sp) ** 2) - a[3] - t * (b[3] - a[3]))
        izh[i] = d
    return izh


def gladko(a, b, k): h = np.clip(0.5 + 0.5 * (b - a) / k, 0, 1); return b * (1 - h) + a * h - k * h * (1 - h)


def elipsoid(P, c, r, n=2.0): q = np.abs((P - np.array(c, float)) / r); return ((q**n).sum(1) ** (1 / n) - 1) * min(r)


def konec_zivca(P):
    """Razdalja pred rezom živca (+ zunaj)."""
    K = krivulja(ZIVEC); t = e(K[-1, :3] - K[-4, :3]); return (np.c_[np.abs(P[:, 0]), P[:, 1:]] - K[-1, :3]) @ t


def krizisce(P):
    """Vidna živca, križišče in trakta kot en gladek križ."""
    Q = np.c_[np.abs(P[:, 0]), P[:, 1:]]; d = np.full(len(P), 1e3); q = (Q[:, 0] < 24) & (P[:, 1] > -20) & (P[:, 1] < 24) & (P[:, 2] > -40) & (P[:, 2] < -3)
    if q.any():
        Q, P = Q[q], P[q]; R = Q * [-1, 1, 1]; Z, T = krivulja(ZIVEC, 40), krivulja(TRAKT, 60); z = gladko(cev(Q, Z, 0.85), cev(R, Z, 0.85), 1.6); t = gladko(cev(Q, T, 0.78), cev(R, T, 0.78), 1.6)
        s = gladko(gladko(z, t, 1.8), elipsoid(P, *KRIZ), 1.2); k = konec_zivca(P); d[q] = np.where((P[:, 1] > 10) & (k > -3), -gladko(-s, -k, 0.25), s)
    return d


def hipofiza(P):
    """Pecelj in žleza: ovalna, na straneh rahlo zavita nazaj."""
    Q = P.copy(); Q[:, 1] += 0.022 * np.minimum(np.abs(P[:, 0]), 8) ** 2; return gladko(cev(P, krivulja(PECELJ, 24)), elipsoid(Q, *HIPOFIZA, 2.1), 0.9)


def vohalni_os(T, o, h):
    """Osi vohalnih prog: višina po spodnji ploskvi čelnega režnja. Vrne seznam za levo in desno: (točke proge, središče betiča, smer betiča)."""
    izh = []
    for s in (-1, 1):
        A = np.array(VOHALNI[s]); y = np.arange(12, 49.1, 0.5); x = np.interp(y, A[:, 0], A[:, 1]); z = []
        for a, b in zip(y, x): j, i0, i1 = int((a - o[1]) / h), int((b - 2.6 - o[0]) / h), int((b + 2.6 - o[0]) / h); q = np.asarray(T[: int(-8 / h - o[2] / h), j - 2 : j + 3, i0:i1]).any(1); w = o[2] + h * np.where(q.any(0), q.argmax(0), 10**6); z.append(np.percentile(w[w < 0], 35))
        z = np.array(z); z[y < 18.5] = z[y >= 18.5][0]; z = gf(z, 5, mode="nearest"); f = lambda v: np.interp(v, y, z)
        K = krivulja([(x_, y_, f(y_) - 0.25 + 3.0 * gl(17.5, 12.5, y_), r) for y_, x_, r in A], 80); yb = 43.0; xb = float(A[-1, 1]) - 0.25 * s; t = e(np.array([-0.35 * s, 11.6, f(yb + 5) - f(yb - 5)])); izh.append((K, np.array([xb, yb, f(yb) - 0.55]), t))
    return izh


def vohalni(P, V):
    """Predznačena razdalja do prog z betičema."""
    d = np.full(len(P), 1e3)
    for K, c, t in V: w = P - c; a = w @ t; r = np.linalg.norm((w - a[:, None] * t) * [1, 1, 1 / 0.8], axis=1); b = (np.hypot(a / BETIC[0], r / BETIC[1]) - 1) * BETIC[1]; d = np.minimum(d, gladko(cev(P, K, 0.9), b, 1.2))
    return d


def nalozi_vohalne(m): z = np.load(f"{m}/vohalni.npz"); return [(z[f"K{i}"], z[f"c{i}"], z[f"t{i}"]) for i in (0, 1)]


def blizina(P, V): return np.minimum(np.minimum(krizisce(P), hipofiza(P)), vohalni(P, V))  # do dodanih teles (gostejša mreža)


def obris(P, krogov=3):
    """Sklenjen obris z zaobljenimi oglišči (Chaikin)."""
    P = np.array(P, float)
    for _ in range(krogov): N = np.roll(P, -1, 0); P = np.stack([0.75 * P + 0.25 * N, 0.25 * P + 0.75 * N], 1).reshape(-1, 2)
    return P


def stik(yz): c, r, a = STIK; q = yz - np.array(c); u, v = q[:, 0] * np.cos(a) + q[:, 1] * np.sin(a), -q[:, 0] * np.sin(a) + q[:, 1] * np.cos(a); return (np.hypot(u / r[0], v / r[1]) - 1) * min(r)


def prekat(yz):
    """Votlina tretjega prekata v ravnini (+ znotraj), brez medtalamičnega stika."""
    from deli import _razdalja
    return np.minimum(_razdalja(obris(PREKAT), yz), stik(yz))


def dodano(P):
    """Razdalje do teles, ki jih na posnetku ni ali so tam pretanka (mm, znotraj −): za enakomerno barvo reza."""
    from popravki import ceserika
    s = np.where((P[:, 2] < -5) & (P[:, 1] > -8), np.abs(prekat(P[:, 1:]) + 0.5) - 0.5, 9.0); H = hipofiza(P); return dict(krizisce=krizisce(P), stena=s, pecelj=np.where(P[:, 2] > -27.6, H, 9.0), hipofiza=np.where(P[:, 2] <= -27.6, H, 9.0), ceserika=ceserika(P))


def votline(T, o, h, m):
    """Tretji prekat, vodovod in četrti prekat: gladek rob, votlina široka vsaj 1,9 mm, da je redkejša mreža (telefon) ne zapre."""
    from matplotlib.path import Path
    from mreza import Srednja
    from popravki import VODOVOD, okno, ceserika, tocke
    ix = okno(o, h, T.shape, (-9, -52, -47), (9, 30, 20)); B = T[ix]; z, y, x = (o[c] + h * np.arange(s.start, s.stop) for c, s in zip((2, 1, 0), ix)); yy, zz = np.meshgrid(y, z); d = np.abs(x[None, None] - Srednja(m)(yy, zz)[..., None]); yz = np.c_[yy.ravel(), zz.ravel()]; F = prekat(yz).reshape(yy.shape); S = -stik(yz).reshape(yy.shape); ax = np.abs(x)[None, None]
    # stene: ostanki žilnega pleteža in ovojnic proč, ploskev zglajena
    G = gf(B.astype(np.float32), 3.0) > 0.5; O = edt(~(edt(B, sampling=h) > 1.1), sampling=h) <= 1.2; w = (gf((F > -0.2).astype(np.float32), 1.0) > 0.5)[..., None] & (ax < 7.5) & (ax > 0.5); B = np.where(w, G & O, B)
    pas = (F <= 0) & (F > np.where((zz > -4) & (yy > -20), -1.5, -0.9)) & (S < 0) & (yy > -25) & ~((zz > -4) & (yy < -23)); B |= pas[..., None] & (d < np.where(zz < -8, 2.6, 1.4)[..., None]); B |= (S >= 0)[..., None] & (d < 2.2)  # sklenjen rob forniksa, sprednja stena in dno; medtalamični stik
    from deli import pretin
    B |= (pretin(yz).reshape(yy.shape) > 0)[..., None] & (x > -2.0) & (x < 1.2)  # list prozornega pretina, ki je na rezu ugreznjen
    q = ((yy > 4.6) & (yy < 27) & (zz > -5) & (zz < 1.2) & (F < -1.0))[..., None] & (d < 1.2); B |= q & (edt(edt(~B, sampling=h) <= 1.0, sampling=h) > 1.0)  # špranja pod kljunom žuljevega telesa
    J = np.asarray(np.load(f"{m}/i200.npy", mmap_mode="r")[ix]).astype(np.float32); j = np.where(d < 0.15, J, 0).max(2); vod = Path(VODOVOD).contains_points(yz).reshape(yy.shape); v4 = gf((vod & (gf(j, 0.8) < 88) & (F < 0.3)).astype(np.float32), 2.0) > 0.5; v = (F > 0) | v4; v = gf(v.astype(np.float32), 1.2) > 0.5; v &= ~pas | v4
    B &= ~(v[..., None] & (d < np.where(v4 & (F < 0), 1.2, 0.95)[..., None])); T[ix] = B | (ceserika(tocke(o, h, ix)) < 0).reshape(B.shape); return T


def zivci(T, o, h, m):
    """Ostanki živcev, trakta in ovojnic s posnetka proč, na njihovo mesto gladek križ; ob režnjih ostane 0,9 mm prostora."""
    from popravki import okno, tocke
    ix = okno(o, h, T.shape, (-23, -19, -40), (23, 23, -5)); B = T[ix]; Q = tocke(o, h, ix); d = krizisce(Q).reshape(B.shape); x, y, z = (q.reshape(B.shape) for q in Q.T); L = np.load(f"{m}/deli04.npy", mmap_mode="r")[tuple(slice(s.start // 2, s.stop // 2 + 1) for s in ix)]; L = np.repeat(np.repeat(np.repeat(L, 2, 0), 2, 1), 2, 2)[tuple(slice(s.start % 2, s.start % 2 + n) for s, n in zip(ix, B.shape))]; rez = (L > 0) & (L < 7)
    # pod dnom hipotalamusa in pred lamino terminalis je kotanja prazna: kar visi tam, je ostanek ovojnic ali žil
    dno = np.interp(y, [-6, -3, 0, 3, 5.5, 8, 12, 16, 23], [-15.8, -17.4, -19.4, -20.6, -21.4, -23.2, -25.4, -26.8, -28.0]); prosto = (np.abs(x) < 12.5) & (y > -6) & (z < dno - 0.2) & (d > 0); prosto &= ~rez | (y > 6.5) & (np.abs(x) < 9.5); B &= ~prosto
    O = edt(~(edt(B, sampling=h) > 1.2), sampling=h) <= 1.3; B &= O | ~((d < 4.5) & (np.abs(x) > 2.8) & (y < 22)); B &= ~((d > 0) & (d < 0.95) & (rez | (y > 5.5) | (z < -17.5) & (np.abs(x) > 3.2)))
    B |= d < 0; B |= (hipofiza(Q) < 0).reshape(B.shape); T[ix] = B; return T


def main(m):
    from polja import najvecja
    from popravki import okno, tocke
    t = time.time(); p = np.load(f"{m}/polja-a.npz"); o = p["o"]; h = float(p["h"]); T = np.load(f"{m}/telo200f.npy"); T = votline(T, o, h, m); print("votline", round(time.time() - t), "s", flush=True)
    T = zivci(T, o, h, m); print("živca", round(time.time() - t), "s", flush=True); V = vohalni_os(T, o, h); np.savez(f"{m}/vohalni.npz", **{k + str(i): q for i, L in enumerate(V) for k, q in zip("Kct", L)})
    ix = okno(o, h, T.shape, (-16, 6, -40), (16, 53, -14)); Q = tocke(o, h, ix); B = T[ix]; d = vohalni(Q, V).reshape(B.shape); os_ = np.min([np.interp(Q[:, 1], K[:, 1], K[:, 2]) for K, *_ in V], 0).reshape(B.shape); kr = krizisce(Q).reshape(B.shape); B &= ~((d > 0) & (d < 0.9) & (kr > 0.05) & (Q[:, 2].reshape(B.shape) < os_ + 0.5) & (Q[:, 1].reshape(B.shape) > 14)); B |= (d < 0) & (kr > 0.5); T[ix] = B
    np.save(f"{m}/telo200b.npy", najvecja(T)); print("baza", round(time.time() - t), "s")


if __name__ == "__main__": main(sys.argv[1])
