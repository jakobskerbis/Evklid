"""Možgani 2, korak 4: srednja ploskev x = m(y, z), po kateri se možgani razpolovijo: kjer sta polobli ločeni, teče po
medpolobelni razpoki in tretjem prekatu (medialna skorja ostane prava ploskev), v komisurah, deblu in črvu je ravna (x ≈ 0).
Najcenejša gladka ploskev: poltočno ujemanje (SGM, 8 smeri) čez ceno tkiva, nato glajenje. Raba: python sredina.py <mapa>"""
import sys, numpy as np, numba as nb
from scipy.ndimage import gaussian_filter as gf
from orodja import *

XM = 7.0
# (y, z) mm: območje prereza v ravnini – žuljevo telo, pretin, medmožgani, deblo in črv; zunaj njega sta polobli ločeni
RAVNO = np.array([[35.5, 6], [33, 14.5], [25, 21], [12.5, 26.6], [0, 29], [-12, 28.2], [-24, 25.8], [-37, 25], [-42.3, 18], [-43.5, 8], [-47, 3], [-62, 0], [-83, -26], [-84, -48], [-70, -110], [-10, -110],
                  [-5, -40], [2, -30], [9, -27], [8.2, -20], [7.6, -8], [9.5, -3.6], [15, -4.0], [24, -4.2], [31, -1.5]])


def ravno(Y, Z):
    from matplotlib.path import Path
    return Path(RAVNO).contains_points(np.c_[np.ravel(Y), np.ravel(Z)]).reshape(np.shape(Y))



@nb.njit(parallel=True, fastmath=True)
def zdruzi(C, P1, P2):
    nz, ny, nx = C.shape; S = np.zeros_like(C)
    for smer in range(8):
        dz, dy = [(0, 1), (0, -1), (1, 0), (-1, 0), (1, 1), (-1, -1), (1, -1), (-1, 1)][smer]; L = np.zeros_like(C)
        zz = range(nz) if dz >= 0 else range(nz - 1, -1, -1)
        for k in zz:
            if dz == 0:
                yy = range(ny) if dy > 0 else range(ny - 1, -1, -1)
                for j in yy: _vr(C, L, k, j, k, j - dy, ny, nz, nx, P1, P2)
            else:
                for j in nb.prange(ny): _vr(C, L, k, j, k - dz, j - dy, ny, nz, nx, P1, P2)
        S += L
    return S


@nb.njit(fastmath=True, inline="always")
def _vr(C, L, k, j, kp, jp, ny, nz, nx, P1, P2):
    if kp < 0 or jp < 0 or kp >= nz or jp >= ny:
        for i in range(nx): L[k, j, i] = C[k, j, i]
        return
    mn = 1e9
    for i in range(nx): mn = min(mn, L[kp, jp, i])
    for i in range(nx):
        v = min(L[kp, jp, i], mn + P2)
        if i > 0: v = min(v, L[kp, jp, i - 1] + P1)
        if i < nx - 1: v = min(v, L[kp, jp, i + 1] + P1)
        L[k, j, i] = C[k, j, i] + v - mn


def main(m):
    p = np.load(f"{m}/polja-a.npz"); o = p["o"]; h = float(p["h"]); T = np.load(f"{m}/tkivo200.npy", mmap_mode="r"); I = np.load(f"{m}/i200.npy", mmap_mode="r")
    i0 = int(round((-XM - o[0]) / h)); i1 = int(round((XM - o[0]) / h)); t = T[:, :, i0 : i1 + 1].astype(np.float32); s = I[:, :, i0 : i1 + 1].astype(np.float32); t = gf(t, [1, 1, 0.7])[::2, ::2]; s = gf(s, [1, 1, 0.5])[::2, ::2]; x = o[0] + h * np.arange(i0, i1 + 1); print(t.shape)
    z, y = np.meshgrid(o[2] + 2 * h * np.arange(t.shape[0]), o[1] + 2 * h * np.arange(t.shape[1]), indexing="ij"); W = ravno(y, z)
    from scipy.ndimage import maximum_filter; mx = gf(maximum_filter(s, [5, 5, 21]), [2, 2, 2]); C = 0.5 * t + 1.6 * np.clip(s / np.maximum(mx, 60), 0, 1) ** 1.5 + 0.015 * np.abs(x) + 0.004 * x * x + W[..., None] * 1.5 * np.abs(x) + gl(18, 26, y)[..., None] * gl(-10, -16, z)[..., None] * 0.12 * np.abs(x)  # ravni vijugi (gyrus rectus) se dotikata
    S = zdruzi(C.astype(np.float32), np.float32(0.09), np.float32(2.5)); i = S.argmin(2); a = np.clip(i, 1, len(x) - 2); g = np.ix_(*map(np.arange, i.shape)); s0, s1, s2 = (S[g[0], g[1], a + d] for d in (-1, 0, 1)); d = np.clip((s0 - s2) / (2 * (s0 - 2 * s1 + s2) + 1e-6), -0.5, 0.5); M = x[a] + d * h
    from scipy.ndimage import median_filter; M = gf(median_filter(M, 5), 1.5); g = gl(0.15, 0.85, gf(W.astype(float), 3)); M *= 1 - g; np.savez(f"{m}/sredina.npz", M=M.astype(np.float32), W=W, o=o[1:], h=2 * h); print("m", M.min(), M.max(), "nagib", np.abs(np.diff(M, axis=0)).max() / (2 * h))
    # tkivo na ploskvi (kar bo prerezano)
    from PIL import Image
    P = np.c_[M.ravel(), y.ravel(), z.ravel()]
    r = Raster(I, o, h)(P).reshape(M.shape); q = Raster(T.astype(np.uint8), o, h)(P).reshape(M.shape); b = np.clip(r * 1.1, 0, 255); R = np.stack([b, b * (0.5 + 0.5 * (q < 0.5)), np.clip((M + 7) * 18, 0, 255)], -1); Image.fromarray(np.flipud(R).astype(np.uint8)).resize((R.shape[1] * 2, R.shape[0] * 2)).save(f"{m}/sredina.png")


if __name__ == "__main__": main(sys.argv[1])
