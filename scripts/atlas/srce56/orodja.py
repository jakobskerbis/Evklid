"""Pomožne funkcije za polja razdalj: kapsule, krivulje, gladka unija, vzorčenje (milimetri, mreža polja.py)."""
import numpy as np, numba as nb
from polja import LO, K, N


@nb.njit(cache=True, fastmath=True)
def vtisni(F, A, B, ra, rb, k, lo, h):
    """Gladka unija (polinomska, polmer k) polja F s stožčastimi kapsulami A–B."""
    nx, ny, nz = F.shape
    for i in range(len(A)):
        rm = max(ra[i], rb[i]) + k + 2.5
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
                    e = np.sqrt((p0 - t * d0) ** 2 + (p1 - t * d1) ** 2 + (p2 - t * d2) ** 2) - (ra[i] + t * (rb[i] - ra[i]))
                    f = F[x, y, z]
                    if k > 0:
                        q = max(k - abs(f - e), 0.0) / k; F[x, y, z] = min(f, e) - q * q * k * 0.25
                    elif e < f: F[x, y, z] = e


def krivulja(P, r, korak=1.5):
    """Catmull-Rom skozi točke P (centripetalno po dolžini), polmeri r linearno po dolžini; vrne gosto pot in polmere."""
    P = np.asarray(P, float); r = np.broadcast_to(np.asarray(r, float), (len(P),))
    if len(P) == 2: m = max(2, int(np.linalg.norm(P[1] - P[0]) / korak) + 1); t = np.linspace(0, 1, m)[:, None]; return P[0] + t * (P[1] - P[0]), r[0] + t[:, 0] * (r[1] - r[0])
    from scipy.interpolate import CubicSpline, PchipInterpolator
    s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1) ** 0.7)]; m = max(3, int(np.linalg.norm(np.diff(P, axis=0), axis=1).sum() / korak) + 1)
    t = np.linspace(0, s[-1], m); return CubicSpline(s, P, bc_type="natural")(t), PchipInterpolator(s, r)(t)


def cev(F, pot, r, k=0.0):
    pot = np.asarray(pot, float); r = np.broadcast_to(np.asarray(r, float), (len(pot),)).copy()
    vtisni(F, pot[:-1].copy(), pot[1:].copy(), r[:-1], r[1:], float(k), LO, K)


def prazno(): return np.full(N, 50.0, np.float32)


@nb.njit(cache=True, fastmath=True, parallel=True)
def _vz(F, P, lo, h, out):
    n0, n1, n2 = F.shape
    for i in nb.prange(len(P)):
        a = (P[i, 0] - lo[0]) / h; b = (P[i, 1] - lo[1]) / h; c = (P[i, 2] - lo[2]) / h
        a = min(max(a, 0.0), n0 - 1.001); b = min(max(b, 0.0), n1 - 1.001); c = min(max(c, 0.0), n2 - 1.001)
        x = int(a); y = int(b); z = int(c); a -= x; b -= y; c -= z
        out[i] = ((F[x, y, z] * (1 - c) + F[x, y, z + 1] * c) * (1 - b) + (F[x, y + 1, z] * (1 - c) + F[x, y + 1, z + 1] * c) * b) * (1 - a) + (
            (F[x + 1, y, z] * (1 - c) + F[x + 1, y, z + 1] * c) * (1 - b) + (F[x + 1, y + 1, z] * (1 - c) + F[x + 1, y + 1, z + 1] * c) * b) * a


def vz(F, P):
    P = np.asarray(P, float).reshape(-1, 3); o = np.empty(len(P)); _vz(F, P, LO, K, o); return o


def grad(F, P, e=0.6):
    P = np.asarray(P, float).reshape(-1, 3); g = np.empty_like(P)
    for c in range(3):
        d = np.zeros(3); d[c] = e; g[:, c] = (vz(F, P + d) - vz(F, P - d)) / (2 * e)
    return g / (np.linalg.norm(g, axis=1)[:, None] + 1e-9)


def na_nivo(F, P, nivo=0.0, n=8):
    P = np.array(P, float).reshape(-1, 3)
    for _ in range(n): P -= grad(F, P) * np.clip(vz(F, P) - np.broadcast_to(nivo, (len(P),)), -3, 3)[:, None] * 0.9
    return P


def smin(a, b, k):
    q = np.maximum(k - np.abs(a - b), 0) / k; return np.minimum(a, b) - q * q * k * 0.25


def smax(a, b, k): return -smin(-a, -b, k)


def polravnina(p, n):
    """Polje n·(x − p) na mreži (pozitivno na strani n)."""
    n = np.asarray(n, float) / np.linalg.norm(n); g = [((LO[c] + K * np.arange(N[c])) - p[c]) * n[c] for c in range(3)]
    return (g[0][:, None, None] + g[1][None, :, None] + g[2][None, None, :]).astype(np.float32)


def razdalja_do(F_shape, tocke, meja=14.0):
    """Razdalja mreže do oblaka točk (gosta pot)."""
    F = prazno(); T = np.asarray(tocke, float); vtisni(F, T, T.copy(), np.zeros(len(T)), np.zeros(len(T)), 0.0, LO - 0.0, K); return F
