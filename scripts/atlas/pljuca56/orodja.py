"""Pljuča 56 (po ledvica56): polja razdalj (milimetri) na pravokotnih mrežah: kapsule, krivulje, gladke unije, vzorčenje, šum."""
import numpy as np, numba as nb
from scipy.interpolate import CubicSpline, PchipInterpolator, splprep, splev

Z0 = 0.0  # ravnina prereza v delovnem okviru: v prerezu ostane zadnja polovica, z < 0
SA, CA, P0 = 0.12, (1 - 0.12**2) ** 0.5, np.array([0.0, 0.0, -21.0])  # delovni okvir je nagnjen okoli osi x (kot sapnik), izhodišče v hilusih


def noter(P): P = np.asarray(P, float) - P0; return np.stack([P[..., 0], P[..., 1] * CA + P[..., 2] * SA, -P[..., 1] * SA + P[..., 2] * CA], -1)  # telo (mm) → delovni okvir


def ven(P, tocka=True): P = np.asarray(P, float); Q = np.stack([P[..., 0], P[..., 1] * CA - P[..., 2] * SA, P[..., 1] * SA + P[..., 2] * CA], -1); return Q + P0 if tocka else Q


class Mreza:
    """Pravokotna mreža polja: spodnji kot lo, korak k, število točk n."""

    def __init__(s, lo, hi, k):
        s.lo = np.asarray(lo, float); s.k = float(k); s.n = tuple(int(np.ceil((b - a) / k)) + 1 for a, b in zip(lo, hi))

    def osi(s): return [s.lo[c] + s.k * np.arange(s.n[c]) for c in range(3)]

    def xyz(s):
        x, y, z = s.osi(); return x[:, None, None].astype(np.float32), y[None, :, None].astype(np.float32), z[None, None, :].astype(np.float32)

    def prazno(s, v=60.0): return np.full(s.n, v, np.float32)

    def tocke(s, i0=0, i1=None):
        x, y, z = s.osi(); x = x[i0:i1]; X = np.empty((len(x), len(y), len(z), 3), np.float32); X[..., 0] = x[:, None, None]; X[..., 1] = y[None, :, None]; X[..., 2] = z[None, None, :]; return X.reshape(-1, 3)

    def po_kosih(s, f, kos=24):
        """f(P) → vrednosti, računano po rezinah x (manj pomnilnika)."""
        F = s.prazno()
        for i in range(0, s.n[0], kos): F[i : i + kos] = f(s.tocke(i, i + kos)).reshape(-1, *s.n[1:])
        return F

    def vz(s, F, P):
        P = np.asarray(P, float).reshape(-1, 3); o = np.empty(len(P)); _vz(F, P, s.lo, s.k, o); return o

    def grad(s, F, P, e=0.5):
        P = np.asarray(P, float).reshape(-1, 3); g = np.empty_like(P)
        for c in range(3): d = np.zeros(3); d[c] = e; g[:, c] = (s.vz(F, P + d) - s.vz(F, P - d)) / (2 * e)
        return g / (np.linalg.norm(g, axis=1)[:, None] + 1e-9)

    def cev(s, F, pot, r, k=0.0):
        pot = np.asarray(pot, float); r = np.broadcast_to(np.asarray(r, float), (len(pot),)).copy(); k = np.broadcast_to(np.asarray(k, float), (len(pot),)).copy(); vtisni(F, pot[:-1].copy(), pot[1:].copy(), r[:-1], r[1:], k, s.lo, s.k)


@nb.njit(cache=True, fastmath=True)
def vtisni(F, A, B, ra, rb, K, lo, h):
    """Gladka unija (polinomska, polmer K po odsekih) polja F s stožčastimi kapsulami A–B."""
    nx, ny, nz = F.shape
    for i in range(len(A)):
        k = K[i]; rm = max(ra[i], rb[i]) + k + 3.0
        l = [0, 0, 0]; u = [0, 0, 0]; n = (nx, ny, nz)
        for c in range(3):
            l[c] = max(0, int((min(A[i, c], B[i, c]) - rm - lo[c]) / h)); u[c] = min(n[c] - 1, int((max(A[i, c], B[i, c]) + rm - lo[c]) / h) + 1)
        d0 = B[i, 0] - A[i, 0]; d1 = B[i, 1] - A[i, 1]; d2 = B[i, 2] - A[i, 2]; dd = d0 * d0 + d1 * d1 + d2 * d2 + 1e-9
        for x in range(l[0], u[0] + 1):
            p0 = lo[0] + x * h - A[i, 0]
            for y in range(l[1], u[1] + 1):
                p1 = lo[1] + y * h - A[i, 1]
                for z in range(l[2], u[2] + 1):
                    p2 = lo[2] + z * h - A[i, 2]
                    t = (p0 * d0 + p1 * d1 + p2 * d2) / dd; t = 0.0 if t < 0 else 1.0 if t > 1 else t
                    e = np.sqrt((p0 - t * d0) ** 2 + (p1 - t * d1) ** 2 + (p2 - t * d2) ** 2) - (ra[i] + t * (rb[i] - ra[i])); f = F[x, y, z]
                    if k > 0: q = max(k - abs(f - e), 0.0) / k; F[x, y, z] = min(f, e) - q * q * k * 0.25
                    elif e < f: F[x, y, z] = e


@nb.njit(cache=True, fastmath=True, parallel=True)
def _vz(F, P, lo, h, out):
    n0, n1, n2 = F.shape
    for i in nb.prange(len(P)):
        a = (P[i, 0] - lo[0]) / h; b = (P[i, 1] - lo[1]) / h; c = (P[i, 2] - lo[2]) / h
        a = min(max(a, 0.0), n0 - 1.001); b = min(max(b, 0.0), n1 - 1.001); c = min(max(c, 0.0), n2 - 1.001)
        x = int(a); y = int(b); z = int(c); a -= x; b -= y; c -= z
        out[i] = ((F[x, y, z] * (1 - c) + F[x, y, z + 1] * c) * (1 - b) + (F[x, y + 1, z] * (1 - c) + F[x, y + 1, z + 1] * c) * b) * (1 - a) + (
            (F[x + 1, y, z] * (1 - c) + F[x + 1, y, z + 1] * c) * (1 - b) + (F[x + 1, y + 1, z] * (1 - c) + F[x + 1, y + 1, z + 1] * c) * b) * a


def krivulja(P, r, korak=0.8):
    """Gladka pot skozi točke P s polmeri r; vrne gosto pot in polmere."""
    P = np.asarray(P, float); r = np.broadcast_to(np.asarray(r, float), (len(P),)); d = np.linalg.norm(np.diff(P, axis=0), axis=1); m = max(3, int(d.sum() / korak) + 1)
    s = np.r_[0, np.cumsum(d**0.6)]; t = np.linspace(0, s[-1], m)
    if len(P) == 2: return P[0] + (t / s[-1])[:, None] * (P[1] - P[0]), np.interp(t, s, r)
    return CubicSpline(s, P, bc_type="natural")(t), PchipInterpolator(s, r)(t)


def obris(P, n=900):
    """Sklenjen gladek obris skozi točke P (2D)."""
    P = np.asarray(P, float); P = np.vstack([P, P[:1]]); t, _ = splprep(P.T, s=0, per=True); return np.stack(splev(np.linspace(0, 1, n, endpoint=False), t), 1)


@nb.njit(cache=True, fastmath=True, parallel=True)
def razdalja2(C, Q):
    """Predznačena razdalja točk Q do sklenjenega mnogokotnika C (< 0 znotraj)."""
    o = np.empty(len(Q), np.float32); n = len(C)
    for i in nb.prange(len(Q)):
        x, y = Q[i, 0], Q[i, 1]; m = 1e18; v = False
        for a in range(n):
            b = a + 1 if a + 1 < n else 0; ax, ay = C[a, 0], C[a, 1]; dx, dy = C[b, 0] - ax, C[b, 1] - ay
            t = ((x - ax) * dx + (y - ay) * dy) / (dx * dx + dy * dy + 1e-12); t = min(max(t, 0.0), 1.0); d = (x - ax - t * dx) ** 2 + (y - ay - t * dy) ** 2; m = min(m, d)
            if (C[a, 1] > y) != (C[b, 1] > y) and x < dx * (y - ay) / (dy if dy != 0 else 1e-12) + ax: v = not v
        o[i] = -np.sqrt(m) if v else np.sqrt(m)
    return o


def smin(a, b, k): q = np.maximum(k - np.abs(a - b), 0) / k; return np.minimum(a, b) - q * q * k * 0.25


def smax(a, b, k): return -smin(-a, -b, k)


def st(a, b, x): t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def e(v): v = np.asarray(v, float); return v / (np.linalg.norm(v, axis=-1, keepdims=True) + 1e-12)


# ---- šum
_rng = np.random.default_rng(9); SUM = _rng.random((96, 96, 96)).astype(np.float32)


@nb.njit(cache=True, fastmath=True, inline="always")
def _s(T, x, y, z):
    x0 = np.floor(x); y0 = np.floor(y); z0 = np.floor(z); a = x - x0; b = y - y0; c = z - z0; i = int(x0) % 96; j = int(y0) % 96; k = int(z0) % 96; i1 = (i + 1) % 96; j1 = (j + 1) % 96; k1 = (k + 1) % 96
    a = a * a * (3 - 2 * a); b = b * b * (3 - 2 * b); c = c * c * (3 - 2 * c)
    return ((T[i, j, k] * (1 - c) + T[i, j, k1] * c) * (1 - b) + (T[i, j1, k] * (1 - c) + T[i, j1, k1] * c) * b) * (1 - a) + ((T[i1, j, k] * (1 - c) + T[i1, j, k1] * c) * (1 - b) + (T[i1, j1, k] * (1 - c) + T[i1, j1, k1] * c) * b) * a


@nb.njit(cache=True, fastmath=True, parallel=True)
def _sum3(T, P, m, okt):
    o = np.empty(len(P), np.float32)
    for i in nb.prange(len(P)):
        s = 0.0; a = 1.0; w = 0.0; f = 1.0 / m
        for q in range(okt): s += a * _s(T, P[i, 0] * f + 17.3 * q, P[i, 1] * f + 5.1 * q, P[i, 2] * f + 9.7 * q); w += a; a *= 0.5; f *= 2.03
        o[i] = s / w
    return o


def sum3(P, m, okt=2, zamik=0.0):
    """Fraktalni šum 0–1 pri velikosti m (mm)."""
    return _sum3(SUM, np.asarray(P, np.float64) + zamik, float(m), okt)


@nb.njit(cache=True, fastmath=True, parallel=True)
def _proge(T, P, D, m, L, n):
    o = np.empty(len(P), np.float32)
    for i in nb.prange(len(P)):
        s = 0.0; w = 0.0
        for q in range(-n, n + 1):
            t = q * L / n; a = 1 - abs(q) / (n + 1.0); s += a * _s(T, (P[i, 0] + t * D[i, 0]) / m, (P[i, 1] + t * D[i, 1]) / m, (P[i, 2] + t * D[i, 2]) / m); w += a
        o[i] = s / w
    return o


def proge(P, D, m, L, n=9):
    """Šum, povprečen vzdolž smeri D, −1…1: m = debelina proge, L = polovična dolžina."""
    return np.clip((_proge(SUM, np.asarray(P, np.float64), np.asarray(D, np.float64), float(m), float(L), n) - 0.5) * 3.2, -1, 1)


@nb.njit(cache=True, fastmath=True, parallel=True)
def celice(P, m):
    """Worley: razdalji do dveh najbližjih jeder (v enotah celice) in naključno število celice."""
    o = np.empty((len(P), 3), np.float32)
    for i in nb.prange(len(P)):
        x = P[i, 0] / m; y = P[i, 1] / m; z = P[i, 2] / m; X = int(np.floor(x)); Y = int(np.floor(y)); Z = int(np.floor(z)); d1 = 9.0; d2 = 9.0; r = 0.0
        for a in range(-1, 2):
            for b in range(-1, 2):
                for c in range(-1, 2):
                    h = (X + a) * 73856093 ^ (Y + b) * 19349663 ^ (Z + c) * 83492791; h = (h ^ (h >> 13)) * 1274126177 & 0x7FFFFFFF; h1 = h % 1009 / 1009.0; h2 = h // 1009 % 1013 / 1013.0; h3 = h // 1022117 % 997 / 997.0
                    d = (X + a + h1 - x) ** 2 + (Y + b + h2 - y) ** 2 + (Z + c + h3 - z) ** 2
                    if d < d1: d2 = d1; d1 = d; r = h1
                    elif d < d2: d2 = d
        o[i, 0] = np.sqrt(d1); o[i, 1] = np.sqrt(d2); o[i, 2] = r
    return o
