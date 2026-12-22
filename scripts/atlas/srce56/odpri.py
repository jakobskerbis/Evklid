"""Srce 56: ukrivljena rezna ploskev (kot pri razstavnem preparatu). Sprednja stena je odstranjena po sredini votlin
(desni preddvor, desni prekat z iztokom, pljučno deblo, levi prekat), velike žile ostanejo cele. G < 0 = odstranjeno."""
import numpy as np
from scipy.ndimage import gaussian_filter as gf, map_coordinates
from polja import LO, K, N
from orodja import *

e = lambda v: np.asarray(v, float) / np.linalg.norm(v)
OS = e([0.16, 0.16, 0.97])  # smer, iz katere se srce odpre (proti gledalcu)
CELE = ["aorta", "brahiocefalicno-deblo", "leva-skupna-karotida", "leva-podkljucnicna-arterija", "zgornja-votla-vena", "desna-brahiocefalicna-vena", "leva-brahiocefalicna-vena", "spodnja-votla-vena", "v-azygos", "pljucne-arterije", "pv-lz", "pv-ls", "pv-dz", "pv-ds"]


def okvir(): x = e(np.cross((0, 1, 0), OS)); return x, np.cross(OS, x), OS


def ploskev(f, a, zp, delez=dict(RV=0.52, RA=0.55, PA=0.5, LV=0.54, LA=0.45), s=4.5):
    """Globina reza h(a, b) vzdolž smeri OS, mm."""
    x, y, z = okvir(); h = 1.0; A = np.arange(-90, 90, h); B = np.arange(-90, 130, h); D = np.arange(-80, 80, h); H = np.zeros((len(A), len(B))); W = np.full_like(H, 1e-4)
    osP = a["osi"]["pljucno-deblo"]; osP = osP[osP[:, 1] < 66]; C, nP = a["sin"]["pljucno-deblo"][:2]
    from scipy.spatial import cKDTree
    T = cKDTree(osP[:, :3]); globine = {}
    for i in range(len(A)):
        P = A[i] * x + B[:, None, None] * y + D[None, :, None] * z; Q = P.reshape(-1, 3); sh = P.shape[:2]
        for ime in ("RV", "RA", "PA", "LV", "LA"):
            if ime == "PA": d, j = T.query(Q); v = d - osP[j, 3]; v[np.isin(j, (0, len(osP) - 1))] = 9
            else: v = np.minimum(vz(zp["cRA"], Q), vz(f["uhd"], Q)) if ime == "RA" else np.minimum(vz(zp["cLA"], Q), vz(f["uhl"], Q)) + 9 * (Q[:, 0] < 16) if ime == "LA" else vz(f["cRV" if ime == "RV" else "cLV"], Q)
            m = v.reshape(sh) < -0.5; n = m.sum(1); k = n > 5
            if k.any(): lo = np.where(m, D, 1e9).min(1); hi = np.where(m, D, -1e9).max(1); globine.setdefault(ime, np.full((2, len(A), len(B)), np.nan))[:, i, k] = np.stack([lo, hi])[:, k]
    zasedeno = np.zeros_like(H, bool)
    for ime in ("PA", "RV", "RA", "LV", "LA"):
        lo, hi = globine[ime]; m = np.isfinite(lo) & ~zasedeno; q = np.nan_to_num(lo + (hi - lo) * delez[ime]); w = np.clip(np.nan_to_num(hi - lo) / 14, 0, 1) ** 2 * m; H += q * w; W += w; zasedeno |= m & (np.nan_to_num(hi - lo) > 8)
    Hs, Ws = gf(H, s / h), gf(W, s / h); daljse, Wd = gf(H, 14 / h), gf(W, 14 / h); r = np.clip(Ws * 6, 0, 1); G = r * Hs / Ws + (1 - r) * daljse / np.maximum(Wd, 1e-12)
    return A, B, G


def polje(f, a, zp):
    """G na mreži polj: oddaljenost za (+) oziroma pred (−) rezno ploskvijo; celim žilam se rez izogne."""
    A, B, H = ploskev(f, a, zp); x, y, z = okvir(); g = [LO[c] + K * np.arange(N[c]) for c in range(3)]; G = np.empty(N, np.float32); Y, Z = np.meshgrid(g[1], g[2], indexing="ij")
    gx, gy = np.gradient(H); st = np.sqrt(1 + gx**2 + gy**2)
    for i, X in enumerate(g[0]):
        u = [X * v[0] + Y * v[1] + Z * v[2] for v in (x, y, z)]; q = [u[0] - A[0], u[1] - B[0]]; G[i] = (map_coordinates(H, q, order=1, mode="nearest") - u[2]) / map_coordinates(st, q, order=1, mode="nearest")
    M = prazno()
    for k in CELE: O = a["osi"][k]; cev(M, O[:, :3], O[:, 3] + (3.2 if k == "aorta" else 2.2), 0.0)
    return smax(G, 0.4 - M, 3.0).astype(np.float32)
