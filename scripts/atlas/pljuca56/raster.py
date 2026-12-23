"""Pljuča 56 (po ledvica56): rastriranje kart, senca okolice, tangente."""
import numpy as np, numba as nb
from orodja import e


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
