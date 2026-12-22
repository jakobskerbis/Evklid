"""Srce 56: ukrivljena rezna ploskev (kot pri razstavnem preparatu). Sprednja stena je odstranjena po sredini votlin
(desni preddvor, desni prekat z iztokom, pljučno deblo, levi prekat), velike žile ostanejo cele. G < 0 = odstranjeno."""
import numpy as np
from scipy.ndimage import gaussian_filter as gf, map_coordinates
from scipy.spatial import cKDTree
from polja import LO, K, N
from orodja import *

e = lambda v: np.asarray(v, float) / np.linalg.norm(v)
OS = e([0.16, 0.16, 0.97])  # smer, iz katere se srce odpre (proti gledalcu)
CELE = ["aorta", "brahiocefalicno-deblo", "leva-skupna-karotida", "leva-podkljucnicna-arterija", "zgornja-votla-vena", "desna-brahiocefalicna-vena", "leva-brahiocefalicna-vena", "spodnja-votla-vena", "v-azygos", "pljucne-arterije", "pv-lz", "pv-ls", "pv-dz", "pv-ds"]


OS2 = e([0.80, 0.22, 0.56])  # druga smer: levi prekat in levi preddvor se odpreta z leve strani


def okvir(z=OS): x = e(np.cross((0, 1, 0), z)); return x, np.cross(z, x), z


def ploskev(smer, votline, delez, red, s=4.5):
    """Globina reza h(a, b) vzdolž dane smeri (mm): po delu globine votlin; red pove, katera votlina ima prednost."""
    x, y, z = okvir(smer); h = 1.0; A = np.arange(-90, 90, h); B = np.arange(-90, 130, h); D = np.arange(-80, 80, h); H = np.zeros((len(A), len(B))); W = np.full_like(H, 1e-4); globine = {k: np.full((2, len(A), len(B)), np.nan) for k in votline}
    for i in range(len(A)):
        P = A[i] * x + B[:, None, None] * y + D[None, :, None] * z; Q = P.reshape(-1, 3)
        for ime, polje_ in votline.items():
            m = polje_(Q).reshape(P.shape[:2]) < -0.5; k = m.sum(1) > 5
            if k.any(): globine[ime][:, i, k] = np.stack([np.where(m, D, 1e9).min(1), np.where(m, D, -1e9).max(1)])[:, k]
    zasedeno = np.zeros_like(H, bool)
    for ime in red:
        lo, hi = globine[ime]; m = np.isfinite(lo) & ~zasedeno; q = np.nan_to_num(lo + (hi - lo) * delez[ime]); w = np.clip(np.nan_to_num(hi - lo) / 14, 0, 1) ** 2 * m; H += q * w; W += w; zasedeno |= m & (np.nan_to_num(hi - lo) > 8)
    Hs, Ws = gf(H, s / h), gf(W, s / h); daljse, Wd = gf(H, 14 / h), gf(W, 14 / h); r = np.clip(Ws * 6, 0, 1); return A, B, r * Hs / Ws + (1 - r) * daljse / np.maximum(Wd, 1e-12)


def visinsko(smer, A, B, H):
    """Polje na mreži: oddaljenost za (+) oziroma pred (−) ploskvijo h(a, b)."""
    x, y, z = okvir(smer); g = [LO[c] + K * np.arange(N[c]) for c in range(3)]; G = np.empty(N, np.float32); Y, Z = np.meshgrid(g[1], g[2], indexing="ij"); gx, gy = np.gradient(H); st = np.sqrt(1 + gx**2 + gy**2)
    for i, X in enumerate(g[0]):
        u = [X * v[0] + Y * v[1] + Z * v[2] for v in (x, y, z)]; q = [u[0] - A[0], u[1] - B[0]]; G[i] = (map_coordinates(H, q, order=1, mode="nearest") - u[2]) / map_coordinates(st, q, order=1, mode="nearest")
    return G


def polje(f, a, zp):
    """G na mreži polj: < 0 odstranjeno. Prvi rez odpre desno stran in iztok, drugi z leve levi prekat, mitralno zaklopko in levi preddvor; velike žile ostanejo cele."""
    osP = a["osi"]["pljucno-deblo"]; osP = osP[osP[:, 1] < 66]; T = cKDTree(osP[:, :3])
    def pa(Q): d, j = T.query(Q); v = d - osP[j, 3]; v[np.isin(j, (0, len(osP) - 1))] = 9; return v
    la = lambda Q: np.minimum(vz(zp["cLA"], Q), vz(f["uhl"], Q)); V1 = dict(RV=lambda Q: vz(f["cRV"], Q), RA=lambda Q: np.minimum(vz(zp["cRA"], Q), vz(f["uhd"], Q)), PA=pa, LV=lambda Q: vz(f["cLV"], Q), LA=lambda Q: la(Q) + 9 * (Q[:, 0] < 16))
    G = visinsko(OS, *ploskev(OS, V1, dict(RV=0.52, RA=0.53, PA=0.6, LV=0.54, LA=0.6), ("PA", "RV", "RA", "LV", "LA")))
    G2 = visinsko(OS2, *ploskev(OS2, dict(LV=V1["LV"], LA=lambda Q: vz(zp["cLA"], Q)), dict(LV=0.55, LA=0.5), ("LA", "LV"), 6.0))
    def cevi_(imena, rob): M = prazno(); [cev(M, a["osi"][k][:, :3], a["osi"][k][:, 3] + rob(k), 0.0) for k in imena]; return M
    # ob korenu aorte se stena iztoka ukrivi proti gledalcu: tam seže rez globlje, da ne ostane izrastek; desno uho je pred aorto odstranjeno v celoti
    g = np.meshgrid(*[(LO[c] + K * np.arange(N[c]) - p)**2 for c, p in enumerate((-20.0, 25.0, 27.0))], indexing="ij", sparse=True); G = G - 9.0 * np.exp(-(g[0] + g[1] + g[2]) / 160.0)
    M2 = cevi_(["aorta", "pljucno-deblo"], lambda k: 2.4); yv = np.clip((LO[1] + K * np.arange(N[1]) - 14) / 18, 0, 1)[None, :, None]; G2 = smax(smax(G2, 11.0 - 6.5 * yv - f["cRV"], 3.0), 0.4 - M2, 3.0)  # pretin, aorta in pljučno deblo ostanejo
    G = smax(smin(G, G2, 2.0), 0.4 - cevi_(CELE, lambda k: 3.2 if k == "aorta" else 2.2), 3.0)
    x_ = LO[0] + K * np.arange(N[0]); uho = np.maximum(f["uhd"] - 2.6 + 12.0 * np.clip((-33 - x_) / 7, 0, 1)[:, None, None], -0.25 - f["Oz"]); return smin(G, uho, 1.0).astype(np.float32)
