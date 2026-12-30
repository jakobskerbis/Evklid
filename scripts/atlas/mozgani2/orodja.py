"""Možgani 2: skupna orodja – prostor MNI (mm), vzorčenje rastrov, hiter ogled ploskve."""
import numpy as np, numba as nb

e = lambda v: v / (np.linalg.norm(v, axis=-1, keepdims=True) + 1e-9)
gl = lambda a, b, x: (lambda t: t * t * (3 - 2 * t))(np.clip((x - a) / (b - a), 0, 1))


class Raster:
    """Raster D[z, y, x] z izhodiščem o (x, y, z, mm) in korakom h; vzorčenje v točkah MNI."""

    def __init__(self, D, o, h): self.D = D; self.o = np.asarray(o, float); self.h = float(h)

    def __call__(self, P): return _tri(self.D, (np.asarray(P, float).reshape(-1, 3) - self.o) / self.h)

    def grad(self, P, d=None):
        P = np.asarray(P, float).reshape(-1, 3); d = d or self.h; G = np.empty_like(P)
        for c in range(3): q = np.zeros(3); q[c] = d; G[:, c] = (self(P + q) - self(P - q)) / (2 * d)
        return G

    def os(self): return [self.o[c] + self.h * np.arange(self.D.shape[2 - c]) for c in range(3)]


@nb.njit(parallel=True, fastmath=True, cache=True)
def _tri(D, Q):
    n = len(Q); o = np.empty(n, np.float32); nz, ny, nx = D.shape
    for i in nb.prange(n):
        x = min(max(Q[i, 0], 0.0), nx - 1.001); y = min(max(Q[i, 1], 0.0), ny - 1.001); z = min(max(Q[i, 2], 0.0), nz - 1.001); a = int(x); b = int(y); c = int(z); u = x - a; v = y - b; w = z - c
        s = 0.0
        for k in (0, 1):
            for j in (0, 1): s += (D[c + k, b + j, a] * (1 - u) + D[c + k, b + j, a + 1] * u) * (v if j else 1 - v) * (w if k else 1 - w)
        o[i] = s
    return o


@nb.njit(parallel=True, cache=True)
def poplava(prosto, seme, korakov):
    """Razdalja (v korakih, 6 sosedov) od semena po prostih vokslih; 255 = nedosegljivo."""
    D = np.full(prosto.shape, 255, np.uint8); nz, ny, nx = prosto.shape
    for k in nb.prange(nz):
        for j in range(ny):
            for i in range(nx):
                if seme[k, j, i]: D[k, j, i] = 0
    for s in range(1, korakov + 1):
        sp = 0
        for k in nb.prange(nz):
            for j in range(ny):
                for i in range(nx):
                    if D[k, j, i] == 255 and prosto[k, j, i]:
                        if (k > 0 and D[k - 1, j, i] == s - 1) or (k < nz - 1 and D[k + 1, j, i] == s - 1) or (j > 0 and D[k, j - 1, i] == s - 1) or (j < ny - 1 and D[k, j + 1, i] == s - 1) or (i > 0 and D[k, j, i - 1] == s - 1) or (i < nx - 1 and D[k, j, i + 1] == s - 1): D[k, j, i] = s; sp += 1
        if sp == 0: break
    return D


def ogled(F, h, os_, predznak, nivo=0.5, barva=None):
    """Hitra slika ploskve {F > nivo} (F[z, y, x]) vzdolž osi (0 x, 1 y, 2 z), pogled od +predznak: senčenje iz globine + zasenčenost."""
    from scipy.ndimage import gaussian_filter as gf
    G = np.moveaxis(F, 2 - os_, 2) if os_ != 0 else F
    if predznak > 0: G = G[:, :, ::-1]
    m = G > nivo; je = m.any(2); z = np.where(je, m.argmax(2), G.shape[2]).astype(np.float32)
    i = np.clip(z.astype(int), 1, G.shape[2] - 1); a = np.take_along_axis(G, i[..., None], 2)[..., 0].astype(np.float32); b = np.take_along_axis(G, (i - 1)[..., None], 2)[..., 0].astype(np.float32); z = np.where(je, i - np.clip((a - nivo) / np.maximum(a - b, 1e-3), 0, 1), z)
    zz = np.where(je, z, z[je].max()); zs = gf(zz, 0.7); gy, gx = np.gradient(zs); n = np.stack([-gx, -gy, np.ones_like(gx)], -1); n /= np.linalg.norm(n, axis=-1, keepdims=True); l = np.array([-0.35, 0.55, 0.75]); l /= np.linalg.norm(l); s = np.clip(n @ l, 0, 1)
    ao = np.ones_like(zz)
    for r in (0.8, 2.0, 5.0): ao -= 0.3 * np.clip((zz - gf(zz, r / h)) * h / r, 0, 1)
    I = (0.25 + 0.75 * s) * np.clip(ao, 0.1, 1) * je
    if barva is not None: C = np.take_along_axis(np.moveaxis(barva, 2 - os_, 2)[:, :, :: (-1 if predznak > 0 else 1)], i[..., None], 2)[..., 0]; return np.flipud(I), np.flipud(np.where(je, C, 0))
    return np.flipud(I)
