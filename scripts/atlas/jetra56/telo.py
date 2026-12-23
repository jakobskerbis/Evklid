"""Jetra 56, korak 1: telo jeter kot polje razdalj (mm). Telesne osi: x = bolnikova leva (na sliki desno), y = navzgor, z = naprej.
Delovni okvir je nagnjen za NAGIB okoli osi x, tako da je ravnina prereza z = 0: spodaj gre skozi žolčnik, na sredi skozi jetrna vrata,
zgoraj skozi sotočje jetrnih ven. Vse je lastna gradnja po učbeniških merah. Raba: python telo.py <mapa> → telo.npz, telo.png"""
import sys, numpy as np, numba as nb
from scipy.interpolate import RBFInterpolator
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf, gaussian_filter1d as g1, label
from orodja import *

NAGIB = np.radians(25.0); SA, CA = np.sin(NAGIB), np.cos(NAGIB)


def noter(P): P = np.asarray(P, float); return np.stack([P[..., 0], P[..., 1] * CA - P[..., 2] * SA, P[..., 1] * SA + P[..., 2] * CA], -1)  # telo → delovni okvir


def ven(P): P = np.asarray(P, float); return np.stack([P[..., 0], P[..., 1] * CA + P[..., 2] * SA, -P[..., 1] * SA + P[..., 2] * CA], -1)


GB = Mreza((-118, -100, -88), (124, 100, 78), 0.85)
# spodnja (visceralna) ploskev kot višina y nad (x, z): spredaj spodnji rob, nazaj proti vratom in repastemu režnju
SPODAJ = {(-110, 14): -36, (-102, 28): -53, (-90, 38): -67, (-74, 45): -75, (-56, 48): -72, (-40, 49): -65, (-22, 49): -54, (0, 48): -43, (16, 46): -36, (34, 42): -24, (52, 36): -11, (70, 27): 4, (86, 15): 18, (98, 0): 29, (106, -12): 39,
          (-74, 28): -71, (-92, 24): -61, (-56, 30): -63,
          (-84, 6): -56, (-62, 8): -48, (-46, 10): -38, (-34, 24): -42, (-26, 10): -20, (-20, -2): -7, (-6, 20): -29, (4, 8): -13, (0, -6): -2, (14, 4): -4, (32, 20): -7, (34, 4): 4, (27, -2): 1, (60, 14): 17, (60, 0): 26, (84, 0): 30, (98, -18): 42,
          (-96, -20): -46, (-74, -34): -42, (-88, -52): -44, (-56, -52): -32, (-40, -30): -20, (-26, -24): -6, (0, -24): 3, (4, -44): 13, (22, -22): 18, (34, -28): 32, (60, -18): 36, (84, -22): 38, (40, -46): 50}
# grobe oblike zgornje (preponske) ploskve: (središče, polosi, eksponent, zasuk okoli z v stopinjah)
KUPOLE = [((-41, -9, 0), (70, 85, 62), 2.28, -5), ((2, 27, 2), (58, 42, 53), 2.2, -5)]
# levi reženj: ploščat klin; po x: središče prereza (y, z), polosi vzdolž lista in čezenj
KLIN = np.array([(-10, 18, 3, 64, 44), (17, 21, 4, 61, 39), (40, 28, 3, 48, 31), (62, 35, -2, 36, 24), (80, 39.5, -7.5, 26.5, 17), (92, 42, -12, 19, 11.5), (100, 43.4, -14.5, 13, 8), (105, 44.2, -15.8, 8, 5), (107.4, 44.5, -16.4, 4.2, 2.7), (108.6, 44.5, -16.6, .6, .5)], float)
_KX = np.arange(-10, 108.1, 1.0); _KY = [PchipInterpolator(KLIN[:, 0], KLIN[:, k])(_KX) for k in (1, 2, 3, 4)]
VCI = [(-17.5, -84, -50), (-19.6, -50, -55), (-20.8, -18, -58), (-20.9, 4, -58.6), (-20.4, 20, -57.8), (-19.4, 36, -53.6), (-17.9, 52, -46.6), (-16.2, 68, -39.4), (-14.7, 84, -33.4), (-13.2, 101, -28)]  # skoraj navpična, do polovice v svojem žlebu; v prerezu se pod jetri nadaljuje za vrati, v celoti je prerezana pod repastim odrastkom
VCI_DNO = -17.0  # višina (telo) spodnjega konca votle vene v pogledu celote: vrata ostanejo vidna
RVCI = [10.4, 10.6, 10.8, 11.0, 11.5, 12.2, 12.8, 12.8, 12.6, 12.4]
ZOLCNIK = [(-19.6, -10.6, -.2), (-22.4, -16.0, -.2), (-26.0, -25.5, 0), (-30.6, -38, .2), (-34.9, -50, .6), (-38.7, -60, 1.2), (-41.4, -67.5, 2.0)]  # delovni okvir
RZOL = [2.5, 4.4, 7.8, 10.9, 12.9, 13.5, 12.6]
PODLAGA = e(np.array([-.75, .26, .60]))  # smer od osi žolčnika proti jetrom (delovni okvir): tretjina žolčnika leži v svoji kotanji
FALC = 17.5  # x srpaste vezi


def srp(y): return FALC + 5.0 * st(-30, 70, np.asarray(y))  # x pripoja srpaste vezi po višini


def klin(P):
    x = P[:, 0]; c = [np.interp(x, _KX, k) for k in _KY]; y, z = P[:, 1] - c[0], P[:, 2] - c[1]
    v = -.80 * y + .60 * z; u = .60 * y + .80 * z; a, b = c[2], c[3]; p = 2.2; n = (np.abs(v / a) ** p + np.abs(u / b) ** p) ** (1 / p); g = np.sqrt((np.abs(v / a) ** (p - 1) / a) ** 2 + (np.abs(u / b) ** (p - 1) / b) ** 2) * n ** (1 - p) + 1e-4; return np.maximum((n - 1) / g, np.maximum(x - 108, -6 - x))


def elipsoid(P, c, r, p, kot):
    a = np.radians(kot); d = P - np.array(c); x = d[:, 0] * np.cos(a) + d[:, 1] * np.sin(a); y = -d[:, 0] * np.sin(a) + d[:, 1] * np.cos(a); q = np.stack([x, y, d[:, 2]], 1) / np.array(r); n = (np.abs(q) ** p).sum(1) ** (1 / p); g = np.sqrt(((np.sign(q) * np.abs(q) ** (p - 1) / np.array(r)) ** 2).sum(1)) * n ** (1 - p) + 1e-4; return (n - 1) / g


def razd(S, h, meja=2.0):
    """Implicitna funkcija → predznačena razdalja (mm)."""
    m = S < 0; g = np.sqrt(sum(a * a for a in np.gradient(S, h))) + 1e-3; fn = np.clip(S / g, -3, 3); ed = gf(((edt(~m) - edt(m)) * h).astype(np.float32), 0.8); w = st(1.0, meja, np.abs(ed)); return (fn * (1 - w) + ed * w).astype(np.float32)


@nb.njit(cache=True, fastmath=True, parallel=True)
def _do_poti(P, A, r):
    o = np.empty(len(P))
    for i in nb.prange(len(P)):
        m = 1e9
        for k in range(len(A) - 1):
            d0 = A[k + 1, 0] - A[k, 0]; d1 = A[k + 1, 1] - A[k, 1]; d2 = A[k + 1, 2] - A[k, 2]; p0 = P[i, 0] - A[k, 0]; p1 = P[i, 1] - A[k, 1]; p2 = P[i, 2] - A[k, 2]; t = min(max((p0 * d0 + p1 * d1 + p2 * d2) / (d0 * d0 + d1 * d1 + d2 * d2 + 1e-9), 0.0), 1.0)
            m = min(m, np.sqrt((p0 - t * d0) ** 2 + (p1 - t * d1) ** 2 + (p2 - t * d2) ** 2) - r[k] - t * (r[k + 1] - r[k]))
        o[i] = m
    return o


def do_poti(P, pot, r, sploscenost=None):
    """Razdalja do poti (kapsule) s polmeri; sploscenost = (smer, faktor) stisne prečni prerez."""
    P = np.asarray(P, float); pot = np.asarray(pot, float); r = np.broadcast_to(np.asarray(r, float), (len(pot),)).copy()
    if sploscenost: s, f = np.asarray(e(sploscenost[0])), sploscenost[1]; pr = lambda Q: Q + np.outer(Q @ s, s) * (f - 1); P, pot = pr(P), pr(pot)
    return _do_poti(P, pot, r)


ZLEB_OBLE = [(17, -44, 60), (17, -31, 43), (17, -16, 24), (16.5, -5, 8), (15, 2, -4)]  # fissura lig. teretis (telo)
ZLEB_VENOZNE = [(15, 1, -4), (17.5, 9, -15), (19.5, 19, -27), (19.5, 31, -38), (15, 43, -46), (4, 53, -47)]  # fissura lig. venosi
ZLEB_VODA = [(-10.5, -19.6, -5.3), (-10, -13.6, 0.8), (-9, -7.3, 6.1), (-8, -.8, 6.3)]  # skupni jetrni vod v vratih
OB_VRATU = [(-26, -1, .5), (-30, -10, 1), (-35, -20, 1.5)]  # delovni okvir: tkivo ob vratu žolčnika je sklenjeno
VRATA = [(-20, -8, 2), (-10, -4, -4), (4, -1, -5), (15, 1, -3)]


GOLA = [[(-22, 70, -33), (-44, 68, -40), (-68, 58, -42), (-90, 37, -36), (-99, 19, -28)], [(-99, 19, -28), (-90, 11, -42), (-75, 5, -53), (-58, 1, -58), (-44, 1, -60), (-32, 5, -60)]]  # venčna vez: zgornji in spodnji list okoli gole ploskve
TRIKOTNA = [(0, 66, -34), (24, 64, -33), (48, 57, -31), (70, 51, -28)]  # leva trikotna vez
RAZCEP = [[(22, 73, 4), (17, 73, -8), (9, 71, -23), (0, 66, -34)], [(22, 73, 4), (14, 77, -5), (-6, 78, -16), (-22, 72, -28), (-24, 68, -36)]]  # lista srpaste vezi se zgoraj razmakneta proti levi trikotni in venčni vezi


def spodnja():
    """Višina spodnje ploskve y(x, z) in faktor naklona."""
    rbf = RBFInterpolator(np.array(list(SPODAJ), float), np.array(list(SPODAJ.values()), float), kernel="thin_plate_spline", smoothing=6.0)
    x = np.arange(-125, 131, 2.0); z = np.arange(-110, 111, 2.0); X, Z = np.meshgrid(x, z, indexing="ij"); Y = rbf(np.stack([X, Z], -1).reshape(-1, 2)).reshape(X.shape)
    Y = gf(Y, 3.0); gy = np.stack(np.gradient(Y, 2.0), -1); from scipy.interpolate import RegularGridInterpolator as RI; fy = RI((x, z), Y, bounds_error=False, fill_value=None); fg = RI((x, z), np.sqrt(1 + (gy**2).sum(-1)), bounds_error=False, fill_value=None)
    return fy, fg


def na_povrsino(S, T, korak=2.0, n=8):
    v = noter(krivulja(T, 1.0, korak)[0])
    for _ in range(n): v = v - GB.grad(S, v, 2.0) * GB.vz(S, v)[:, None]
    return np.stack([g1(v[:, c], 1.5, mode="nearest") for c in range(3)], 1)


def telo(G=None):
    global GB; GB = G or GB; fy, fg = spodnja(); vci, rv = krivulja(VCI, RVCI, 4.0); zol, rz = krivulja(ven(ZOLCNIK), RZOL, 3.0); za, zb = np.array(ZOLCNIK[0], float), np.array(ZOLCNIK[-1], float); zd = e(zb - za); zu = e(PODLAGA - zd * (PODLAGA @ zd)); zl = np.linalg.norm(zb - za); zp = np.array([(np.array(k) - za) @ zd for k in ZOLCNIK])

    def f(C):
        P = ven(C); D = elipsoid(P, *KUPOLE[0]); D = smin(D, elipsoid(P, *KUPOLE[1]), 34.0); D = smin(D, klin(P), 14.0)
        D = D + 7.0 * np.exp(-(((P[:, 0] - 30) / 24) ** 2) - (((P[:, 1] - 66) / 16) ** 2) - (((P[:, 2] - 12) / 26) ** 2))  # srčni vtis
        D = D + 1.6 * np.exp(-(((P[:, 0] - srp(P[:, 1])) / 5) ** 2)) * st(-20, 10, P[:, 2])  # plitva črta pripoja srpaste vezi
        q = P[:, [0, 2]]; V = (fy(q) - P[:, 1]) / fg(q); imp = lambda c, r, h, p=2: h * np.exp(-((((q - np.array(c)) / np.array(r)) ** 2).sum(1)) ** (p / 2))
        V = V + imp((-72, -31), (24, 21), 12.0, 3.4) + imp((-80, 13), (17, 12), 7.0, 3.2) + imp((-46, -6), (9, 14), 5.5, 3) + imp((62, 4), (30, 16), 6.5, 3.2) - imp((-6, 20), (13, 13), 6.0) - imp((29, -4), (10, 10), 4.5) - imp((5, -29), (9, 10), 9.5, 2.6) + imp((-8, -30), (4.5, 11), 2.6)  # ledvica, kolon, dvanajstnik, želodec; izbokline: kvadratni, tuber omentale, papilarni odrastek
        S = smax(D, V, 1.2 + 16.0 * st(14, -22, P[:, 2]) * st(80, 40, P[:, 0]))
        dz = do_poti(P, zol, rz); Cz = np.asarray(C, float) - za; t = Cz @ zd; ax = np.array(ZOLCNIK, float); os_ = np.stack([np.interp(t, zp, ax[:, k]) for k in range(3)], 1); hz = (np.asarray(C, float) - os_) @ zu; rt = np.interp(t, zp, RZOL); S = smin(S, smax(smax(smax(dz - 3.2, .30 * rt - hz, 3.0), 12 - t, 6.0), t - zl + 17, 9.0), 6.0); S = smax(S, -(dz + .9), 1.0)  # kotanja z blagim robom objame tretjino žolčnika
        dv = do_poti(P, vci, rv); zc = np.interp(P[:, 1], vci[:, 1], vci[:, 2]); S = smin(S, smax(np.maximum(dv - 7.0, zc + 1.0 - P[:, 2]), np.maximum(9.0 - P[:, 1], P[:, 1] - 60), 12.0), 8.0); S = smax(S, -(dv + .2), 1.4)  # žleb votle vene z ustnicama jetrnega tkiva na obeh straneh
        S = smax(S, -do_poti(P, [(-41, -73.5, 40), (-41, -71, 60)], [8.0, 8.0]), 3.0)  # zareza spodnjega roba nad dnom žolčnika
        S = smax(S, -do_poti(P, ZLEB_OBLE, [9.0, 6.2, 5.2, 4.8, 4.6], ((1, 0, 0), 1.7)), 5.0)
        S = smax(S, -do_poti(P, VRATA, [7.5, 8.8, 8.8, 6.5]), 6.0); S = smax(S, -do_poti(P, ZLEB_VODA, [6.0, 6.0, 5.4, 4.0]), 5.0); S = smin(S, do_poti(C, OB_VRATU, [6.5, 7.8, 7.0]), 5.0); S = smax(S, -(dz + .9), 1.0); return S.astype(np.float32)
    S = GB.po_kosih(f, 16); S = razd(S, GB.k); v = na_povrsino(S, ZLEB_VENOZNE, 3.0); v = v - GB.grad(S, v, 3.0) * 2.0; dno = v - GB.grad(S, v, 3.0) * 5.0; S = smax(S, -GB.po_kosih(lambda C: do_poti(C, v, 6.0, ((1, .35, 0), 2.5))), 4.0).astype(np.float32)  # fissura lig. venosi, položena na površje
    S = razd(S, GB.k); l, _ = label(S < 0); S = np.where((S < 0) & (l != np.bincount(l.ravel())[1:].argmax() + 1), .5, S); n = GB.po_kosih(lambda C: (sum3(C, 60, 1, 5) - .5) * 5.0 + (sum3(C, 26, 2) - .5) * 2.0 + (sum3(C, 12, 2) - .5) * .5, 24); S = gf((S + n * st(-8, 0, S)).astype(np.float32), .9)
    for _ in range(8): dno = dno - GB.grad(S, dno, 1.5) * GB.vz(S, dno)[:, None]
    dno = krivulja(np.stack([g1(dno[:, c], 2.5, mode="nearest") for c in range(3)], 1)[::3], 1.0, 1.0)[0]; telo.dno = dno; GB.cev(S, dno, 1.7, 1.0)  # venozna vez na dnu svoje zareze
    for T in GOLA + [TRIKOTNA] + RAZCEP: q = na_povrsino(S, T); GB.cev(S, q, .45 if T in GOLA else .95, .9)  # odrezani robovi potrebušnice
    return S


@nb.njit(cache=True, fastmath=True, parallel=True)
def sledi(F, lo, h, O, d, n, naj, prag=0.02):
    t = np.zeros(len(O)); s = np.array(F.shape)
    for i in nb.prange(len(O)):
        a = 0.0; ok = False
        for _ in range(n):
            q0 = (O[i, 0] + a * d[0] - lo[0]) / h; q1 = (O[i, 1] + a * d[1] - lo[1]) / h; q2 = (O[i, 2] + a * d[2] - lo[2]) / h
            if q0 < 0 or q1 < 0 or q2 < 0 or q0 >= s[0] - 1.01 or q1 >= s[1] - 1.01 or q2 >= s[2] - 1.01:
                a += 3.0
                if a > naj: break
                continue
            x = int(q0); y = int(q1); z = int(q2); u = q0 - x; v = q1 - y; w = q2 - z
            f = ((F[x, y, z] * (1 - w) + F[x, y, z + 1] * w) * (1 - v) + (F[x, y + 1, z] * (1 - w) + F[x, y + 1, z + 1] * w) * v) * (1 - u) + ((F[x + 1, y, z] * (1 - w) + F[x + 1, y, z + 1] * w) * (1 - v) + (F[x + 1, y + 1, z] * (1 - w) + F[x + 1, y + 1, z + 1] * w) * v) * u
            if f < prag: ok = True; break
            a += max(0.25, 0.8 * f)
            if a > naj: break
        t[i] = a if ok else np.nan
    return t


def pogled(polja, smer, W=640, H=560, mm=0.45, sred=(2, -2, 0), rez=False):
    """Hiter prikaz polj [(G, F, barva)] iz telesne smeri `smer` (proti gledalcu)."""
    n = e(np.array(smer, float)); r = e(np.cross((0, 1, 0), n)); u = np.cross(n, r); X, Y = np.meshgrid((np.arange(W) - W / 2) * mm, (H / 2 - np.arange(H)) * mm); O = np.array(sred) + X.reshape(-1, 1) * r + Y.reshape(-1, 1) * u + n * 170; Oc, dc = noter(O), noter(-n); I = np.full((H * W, 3), .06); T = np.full(H * W, np.inf); T0 = np.zeros(len(O))
    if rez: T0 = np.where(dc[2] < 0, Oc[:, 2] / -dc[2], 0)
    for G, F, b in polja:
        t = sledi(F, G.lo, G.k, Oc + T0[:, None] * dc if rez else Oc, dc, 400, 420); ok = np.isfinite(t) & (t + T0 < T); q = (Oc + (T0 * rez)[:, None] * dc)[ok] + t[ok, None] * dc; N = G.grad(F, q, G.k); L = noter(e(n + .5 * u - .45 * r)); L2 = noter(e(n + .3 * r)); s = .14 + .62 * np.clip(N @ L, 0, 1) + .28 * np.clip(N @ L2, 0, 1); I[ok] = np.array(b) * s[:, None] + .20 * (np.clip(N @ e(L + noter(n)), 0, 1) ** 40)[:, None]
        if rez: r0 = t[ok] < .3; k = np.flatnonzero(ok)[r0]; I[k] = np.array(b) * .95
        T[ok] = (t + T0)[ok]
    return (np.clip(I, 0, 1).reshape(H, W, 3) * 255).astype(np.uint8)


if __name__ == "__main__":
    from PIL import Image
    m = sys.argv[1]; hitro = len(sys.argv) > 2; S = telo(Mreza(GB.lo, GB.lo + GB.k * (np.array(GB.n) - 1), 1.7) if hitro else None); np.savez(f"{m}/telo.npz", S=S, dno=telo.dno) if not hitro else None; zol, rz = krivulja(ZOLCNIK, RZOL, 2.0); vci, rv = krivulja(noter(VCI), RVCI, 2.0); Z = GB.po_kosih(lambda P: do_poti(P, zol, rz)); V = GB.po_kosih(lambda P: do_poti(P, vci, rv)); print("prostornina ml", round((S < 0).sum() * GB.k**3 / 1000), "obseg", [(round(float(a.min()), 1), round(float(a.max()), 1)) for a in ven(np.argwhere(S < 0) * GB.k + GB.lo).T])
    P = [(GB, S, (.55, .24, .18)), (GB, Z, (.35, .5, .2)), (GB, V, (.25, .33, .6))]
    I = [pogled(P, s) for s in ((0, .05, 1), (0, 0, -1), (.05, -1, .25), (0, -.45, -1))] + [pogled(P, (0, SA, CA), rez=True), pogled(P, (-1, 0, .2))]; Image.fromarray(np.vstack([np.hstack(I[:3]), np.hstack(I[3:])])).save(f"{m}/telo.png")
