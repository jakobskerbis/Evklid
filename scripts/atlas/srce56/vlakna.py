"""Primerjalno srce (Opus 5.6): smer mišičnih vlaken (Rodero 2021, polje »fibres«) kot zglajen tenzor na mreži 1,5 mm."""
import sys, numpy as np, pyvista as pv
from scipy.spatial import cKDTree
from scipy.ndimage import gaussian_filter as gf
from polja import LO, K, N

if __name__ == "__main__":
    vtk, avg, izhod = sys.argv[1:4]; m = pv.read(vtk); d = np.load(avg); P, T, L = d["P"].astype(float), d["T"], d["L"]; P = np.c_[P[:, 0], P[:, 2], -P[:, 1]]; f = np.asarray(m.cell_data["fibres"], float); f = np.c_[f[:, 0], f[:, 2], -f[:, 1]]
    k = (L <= 4) & (np.linalg.norm(f, axis=1) > 0.5); C = P[T[k]].mean(1)[::3]; f = f[k][::3]; f /= np.linalg.norm(f, axis=1, keepdims=True); h = 1.5; n = (np.array(N) * K / h).astype(int) + 1
    G = np.stack(np.meshgrid(*[LO[i] + h * np.arange(n[i]) for i in range(3)], indexing="ij"), -1).reshape(-1, 3); r, j = cKDTree(C).query(G, workers=4, distance_upper_bound=16); j[~np.isfinite(r)] = 0; v = f[j]
    S = np.stack([gf((v[:, a] * v[:, b]).reshape(n), 0.9) for a, b in ((0, 0), (1, 1), (2, 2), (0, 1), (0, 2), (1, 2))]); M = np.empty((len(v), 3, 3)); s = S.reshape(6, -1)
    for i, (a, b) in enumerate(((0, 0), (1, 1), (2, 2), (0, 1), (0, 2), (1, 2))): M[:, a, b] = M[:, b, a] = s[i]
    w, e = np.linalg.eigh(M); np.savez(izhod, V=e[:, :, 2].reshape(*n, 3).astype(np.float32), h=h)
