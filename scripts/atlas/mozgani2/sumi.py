"""Možgani 2: šum in rastriranje (kopija postopkov iz oko2/sum.py)."""
import numpy as np, numba as nb

e = lambda v: v / (np.linalg.norm(v, axis=-1, keepdims=True) + 1e-9)
rng = np.random.default_rng(9); SUM = rng.random((96, 96, 96)).astype(np.float32)

@nb.njit(cache=True, fastmath=True, inline="always")
def _s(T, x, y, z):
    x0 = np.floor(x); y0 = np.floor(y); z0 = np.floor(z); a = x - x0; b = y - y0; c = z - z0; i = int(x0) % 96; j = int(y0) % 96; k = int(z0) % 96; i1 = (i + 1) % 96; j1 = (j + 1) % 96; k1 = (k + 1) % 96
    a = a * a * (3 - 2 * a); b = b * b * (3 - 2 * b); c = c * c * (3 - 2 * c)
    return ((T[i, j, k] * (1 - c) + T[i, j, k1] * c) * (1 - b) + (T[i, j1, k] * (1 - c) + T[i, j1, k1] * c) * b) * (1 - a) + ((T[i1, j, k] * (1 - c) + T[i1, j, k1] * c) * (1 - b) + (T[i1, j1, k] * (1 - c) + T[i1, j1, k1] * c) * b) * a


@nb.njit(cache=True, fastmath=True, parallel=True)
def sum3(T, P, m, okt):
    """Fraktalni šum 0–1 pri velikosti m (mm)."""
    o = np.empty(len(P), np.float32)
    for i in nb.prange(len(P)):
        s = 0.0; a = 1.0; w = 0.0; f = 1.0 / m
        for q in range(okt): s += a * _s(T, P[i, 0] * f + 17.3 * q, P[i, 1] * f + 5.1 * q, P[i, 2] * f + 9.7 * q); w += a; a *= 0.5; f *= 2.03
        o[i] = s / w
    return o


@nb.njit(cache=True, fastmath=True, parallel=True)
def proge(T, P, D, m, L, n):
    """Šum, povprečen vzdolž smeri D (snopi vlaken): m = debelina snopa, L = polovična dolžina."""
    o = np.empty(len(P), np.float32)
    for i in nb.prange(len(P)):
        s = 0.0; w = 0.0
        for q in range(-n, n + 1):
            t = q * L / n; a = 1 - abs(q) / (n + 1.0); s += a * _s(T, (P[i, 0] + t * D[i, 0]) / m, (P[i, 1] + t * D[i, 1]) / m, (P[i, 2] + t * D[i, 2]) / m); w += a
        o[i] = s / w
    return o


@nb.njit(cache=True, fastmath=True, parallel=True)
def celice(P, m):
    """Worley: razdalji do dveh najbližjih jeder in naključno število celice (maščobni režnjiči)."""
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


@nb.njit(cache=True, fastmath=True, parallel=True)
def zasencenost(U, G, lo, h, P, Nn, S, dol, prosto, nbl):
    """Delež prostega neba nad točko: žarki po polju telesa; prosto[i]: odrezana stran prereza ne zakriva (votline)."""
    n0, n1, n2 = U.shape; o = np.empty(len(P), np.float32)
    for i in nb.prange(len(P)):
        nx, ny, nz = Nn[i]; s = 0.0; w = 0.0
        for k in range(len(S)):
            dx, dy, dz = S[k]; c = dx * nx + dy * ny + dz * nz
            if c < 0.05: continue
            w += c; t = nbl; pr = 1.0
            while t < dol:
                x = P[i, 0] + dx * t; y = P[i, 1] + dy * t; z = P[i, 2] + dz * t
                a = int((x - lo[0]) / h + 0.5); b = int((y - lo[1]) / h + 0.5); g = int((z - lo[2]) / h + 0.5)
                if a < 0 or b < 0 or g < 0 or a >= n0 or b >= n1 or g >= n2: break
                if prosto[i] and G[a, b, g] < 0: break
                v = U[a, b, g]
                if v < 0.0: pr = min(1.0, t / dol) ** 1.5; break
                t += max(0.7, v * 0.85)
            s += c * pr
        o[i] = s / max(w, 1e-6)
    return o


@nb.njit(cache=True)
def rastr(uv, F, W, H, fid, bar):
    for t in range(len(F)):
        x0, y0 = uv[F[t, 0]]; x1, y1 = uv[F[t, 1]]; x2, y2 = uv[F[t, 2]]; ar = (x1 - x0) * (y2 - y0) - (x2 - x0) * (y1 - y0)
        if ar == 0: continue
        for y in range(max(0, int(min(y0, y1, y2) - 0.5)), min(H - 1, int(max(y0, y1, y2) + 0.5)) + 1):
            for x in range(max(0, int(min(x0, x1, x2) - 0.5)), min(W - 1, int(max(x0, x1, x2) + 0.5)) + 1):
                p = x + 0.5; q = y + 0.5; w1 = ((p - x0) * (y2 - y0) - (x2 - x0) * (q - y0)) / ar; w2 = ((x1 - x0) * (q - y0) - (p - x0) * (y1 - y0)) / ar
                if w1 > -1e-6 and w2 > -1e-6 and w1 + w2 < 1 + 1e-6: fid[y, x] = t; bar[y, x, 0] = w1; bar[y, x, 1] = w2
def red_ogl(F, k):
    """Trikotniki v prostorskem vrstnem redu (sosednji skupaj) zaradi predpomnilnika oglišč."""
    return F[np.argsort(F.min(1), kind="stable")]


