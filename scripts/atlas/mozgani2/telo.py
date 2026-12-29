"""Možgani 2, korak 5: končno telo na rastru 0,2 mm. Odstrani zavihan konec hrbtenjače (v posodi je bila upognjena nazaj pod
mala možgana) in ga nadomesti z ravnim nadaljevanjem: prerez podaljšane hrbtenjače pri obeksu zvezno preide v elipso C1–C2.
Zapolni nevidne votline (stranska prekata, globoka dna brazd), razdeli tkivo na dele po geodetski razdalji od zanesljivih
jeder. Izhod: telo200.npy, deli04.npy. Raba: python telo.py <mapa>"""
import sys, time, numpy as np, numba as nb
from scipy.ndimage import gaussian_filter as gf, distance_transform_edt as edt
from orodja import *
from polja import najvecja, vzporedno, vzporedno2, odpri

# Os podaljšane hrbtenjače in hrbtenjače (y, z; mm MNI) od preseka S0 navzdol
S0 = np.array([-39.6, -55.0]); SMER0 = np.array([-0.30, -0.954]); SMER1 = np.array([-0.10, -0.995]); DOLZINA = 21.0; PREHOD = 15.0
CORD = (6.3, 4.7)  # polosi vratne hrbtenjače (x, spredaj–zadaj; MNI je ≈ 8 % večji od povprečja)
VRH_ZAV = np.array([[-110, -52.0], [-78, -52.5], [-75, -53.5], [-70, -55.0], [-65, -58.0], [-60, -60.4], [-55, -61.0], [-50, -60.3], [-48, -57.5], [-46, -53.0]])


def os_kabla(ds=0.05):
    s = np.arange(-8, DOLZINA + 6, ds); w = gl(0, 22, s)[:, None]; T = SMER0 * (1 - w) + SMER1 * w; T /= np.linalg.norm(T, axis=1)[:, None]; C = np.cumsum(T, 0) * ds; C += S0 - C[np.argmin(np.abs(s))]; return s, C, T


def kabel_koord(P):
    """(s vzdolž osi, x, n spredaj +) za točke MNI."""
    from scipy.spatial import cKDTree
    s, C, T = os_kabla(); _, i = cKDTree(C).query(P[:, 1:]); q = P[:, 1:] - C[i]; return s[i] + (q * T[i]).sum(1), P[:, 0], q[:, 0] * -T[i, 1] + q[:, 1] * T[i, 0]


def vir_kabla(P):
    """Točke umetnega dela preslikaj v pravi presek pri S0 (za vzorčenje slike): ista relativna lega v prerezu."""
    s, x, n = kabel_koord(P); w = gl(0, PREHOD, s); _, C, T = os_kabla(); ex = 1 + w * (8.0 / CORD[0] - 1); en = 1 + w * (6.2 / CORD[1] - 1); so = -0.3 + 1.2 * np.sin(s * 0.35)
    i = np.argmin(np.abs(os_kabla()[0])); t = T[i]; N = np.array([-t[1], t[0]]); Q = np.where((s > 0)[:, None], np.c_[x * ex, C[i] + (n * en)[:, None] * N + np.where(s > 0, so - 0.6, 0)[:, None] * t], P); return Q, s


def ravnaj_kabel(T, I, o, h):
    X = [o[c] + h * np.arange(T.shape[2 - c]) for c in range(3)]; kz = X[2] < -45; ky = (X[1] > -108) & (X[1] < -20); kx = np.abs(X[0]) < 16; ix = np.ix_(*(np.flatnonzero(k) for k in (kz, ky, kx))); B = T[ix].copy(); J = gf(I[ix].astype(np.float32), 2.0)
    z, y, x = np.meshgrid(X[2][kz], X[1][ky], X[0][kx], indexing="ij"); P = np.c_[x.ravel(), y.ravel(), z.ravel()]; s, xx, n = kabel_koord(P); s, n = s.reshape(B.shape), n.reshape(B.shape)
    zt = np.interp(y, VRH_ZAV[:, 0], VRH_ZAV[:, 1]); temno = J < 138
    B &= ~((y < -45.5) & ((x / 9.5) ** 2 + ((z - zt + 3.2) / np.where(z > zt - 3.2, 4.6, 7.5)) ** 2 < 1) & (temno | (z < zt - 6)))  # zavihana hrbtenjača pod tonzilama (elipsast presek)
    B &= ~((s > 0) & ((np.hypot(x / 9.8, n / 8.8) < 1) | ((np.abs(x) < 13) & (n > -7) & temno)))
    # presek pri S0 → predznačena razdalja v (x, n)
    g = np.arange(-14, 14.01, 0.1); gx, gn = np.meshgrid(g, g, indexing="ij"); _, C, T_ = os_kabla(); i = np.argmin(np.abs(os_kabla()[0])); t = T_[i]; N = np.array([-t[1], t[0]]); R = Raster(T.astype(np.uint8), o, h); Ir = Raster(I, o, h)
    YZ = C[i] - 0.6 * t + gn.ravel()[:, None] * N; Pp = np.c_[gx.ravel(), YZ]; q = (R(Pp) > 0.5).reshape(gx.shape) & (gf(Ir(Pp).reshape(gx.shape), 8) < 138) & (np.hypot(gx / 8.6, gn / 7.6) < 1)
    from scipy.ndimage import label, binary_opening, binary_fill_holes; q = binary_opening(binary_fill_holes(q), iterations=12); l, _ = label(q); q = l == l[tuple(np.array(q.shape) // 2)]; q = q | q[::-1]; print("  presek S0: polosi", np.ptp(gx[q]) / 2, np.ptp(gn[q]) / 2)
    d0 = gf(edt(~q) * 0.1 - edt(q) * 0.1, 3); k = np.hypot(gx / CORD[0], gn / CORD[1]); d1 = (k - 1) * min(CORD); th = np.abs(gx)
    d1 = np.maximum(d1, 0.55 - np.hypot(gx, 0.0) - 0.0 * gx) if 0 else d1; d1 += 1.5 * np.exp(-((gx / 0.45) ** 2)) * gl(2.2, 5.0, gn) + 0.6 * np.exp(-((gx / 0.4) ** 2)) * gl(-3.0, -5.0, gn)  # sprednja razpoka, zadajšnji žleb
    w = gl(0, PREHOD, s); a = Raster(d0.T, [g[0], g[0], 0], 0.1); vz2 = lambda D: _bil(D, (x.ravel() - g[0]) / 0.1, (n.ravel() - g[0]) / 0.1).reshape(B.shape); D = vz2(d0) * (1 - w) + vz2(d1) * w; D = np.maximum(D, s - DOLZINA)
    B = odpri(B, 0.6, h)
    B |= (s > -0.4) & (D < 0) & (np.abs(x) < 13); T[ix] = B; return T


def _bil(D, u, v):
    from scipy.ndimage import map_coordinates
    return map_coordinates(D, [u, v], order=1, mode="nearest").astype(np.float32)


@nb.njit(cache=True)
def geodeti(T, S):
    """Oznaka najbližjega semena po tkivu T (S: 0 brez, >0 seme); 26-sosedska poplava po plasteh."""
    L = S.copy(); nz, ny, nx = T.shape; q = [(np.int32(0), np.int32(0), np.int32(0)) for _ in range(0)]
    fr = np.empty((int((S > 0).sum()) + 1, 3), np.int32); n = 0
    for k in range(nz):
        for j in range(ny):
            for i in range(nx):
                if S[k, j, i] > 0: fr[n] = (k, j, i); n += 1
    fr = fr[:n]
    while n:
        nov = np.empty((n * 6 + 1, 3), np.int32); m = 0
        for a in range(n):
            k, j, i = fr[a]
            for dk, dj, di in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)):
                x, y, z = k + dk, j + dj, i + di
                if 0 <= x < nz and 0 <= y < ny and 0 <= z < nx and T[x, y, z] and L[x, y, z] == 0: L[x, y, z] = L[k, j, i]; nov[m] = (x, y, z); m += 1
        fr = nov[:m].copy(); n = m
    return L


def main(m):
    t = time.time(); p = np.load(f"{m}/polja-a.npz"); o = p["o"]; h = float(p["h"]); T = np.load(f"{m}/tkivo200.npy"); I = np.load(f"{m}/i200.npy", mmap_mode="r"); T = ravnaj_kabel(T, I, o, h); T = najvecja(T); print("kabel", round(time.time() - t), "s", flush=True)
    # češerika: v posnetku kalcinirana in zdrobljena, zato gladko telesce 8 × 6 × 5 mm nad zgornjima gričkoma
    X2 = [o[c] + h * np.arange(T.shape[2 - c]) for c in range(3)]; z, y, x = np.ix_(*X2[::-1]); u = (y + 28.6) * 0.94 + (z - 0.6) * 0.34; v = -(y + 28.6) * 0.34 + (z - 0.6) * 0.94; T |= (u / 4.2) ** 2 + (v / 2.5) ** 2 + (x / 3.0) ** 2 < 1
    # medpolobelna razpoka: kjer se vijugi leve in desne strani dotikajo, je med njima prava (pialna) špranja
    s = np.load(f"{m}/sredina.npz"); X2 = [o[c] + h * np.arange(T.shape[2 - c]) for c in range(3)]; ii = np.flatnonzero(np.abs(X2[0]) < 9)
    from scipy.ndimage import map_coordinates as mc
    for a, zv in enumerate(X2[2]):
        q = [np.full(len(X2[1]), (zv - s["o"][1]) / float(s["h"])), (X2[1] - s["o"][0]) / float(s["h"])]; mm = mc(s["M"], q, order=1, mode="nearest"); w = mc(gf(s["W"].astype(np.float32), 1.0), q, order=1, mode="nearest") < 0.5
        T[a][:, ii] &= ~((np.abs(X2[0][ii][None] - mm[:, None]) < 0.45) & w[:, None])
    # prosojni pretin je ponekod tanjši od 0,6 mm (odpiranje ga preluknja): list debeline 0,9 mm med žuljevim telesom in obokom
    yy, zz = np.meshgrid(X2[1], X2[2]); pr = ((yy - 14) / 11.5) ** 2 + ((zz - 10.5) / 9.5) ** 2 < 1; j, k = np.nonzero(pr)
    for i in np.flatnonzero(np.abs(X2[0]) < 1.1): T[j, k, i] = True
    # razdelitev po geodetski razdalji na 0,4 mm (pred polnjenjem brazd)
    t4 = T[::2, ::2, ::2]; r = np.load(f"{m}/reznji.npz"); X = [o[c] + 2 * h * np.arange(t4.shape[2 - c]) for c in range(3)]; S = np.zeros(t4.shape, np.uint8); z, y, x = np.ix_(*X[::-1])
    from scipy.ndimage import zoom, map_coordinates
    for k in range(8):
        P = r["P"][k].astype(np.float32); q = np.empty(t4.shape, np.float32); yy, xx = np.meshgrid((X[1] - r["o"][1]) / r["h"], (X[0] - r["o"][0]) / r["h"], indexing="ij")
        for i, zz in enumerate(X[2]): q[i] = map_coordinates(P, [np.full(yy.shape, (zz - r["o"][2]) / r["h"]), yy, xx], order=1, mode="nearest")
        S[(q > (0.80 if k != 5 else 0.7) * 255) & t4] = k + 1
    S[(z < -50) & (np.abs(x) < 9) & (y > -46) & t4 & (y < -25)] = 8
    L = geodeti(t4, S); np.save(f"{m}/deli04.npy", L); print("deli", np.bincount(L.ravel()), round(time.time() - t), "s", flush=True); del S
    # srednja ploskev, polnjenje nevidnih votlin: tekočina ostane do 10 mm od odprtine (ob otoku do 26 mm)
    zz, yy = np.meshgrid(X[2], X[1], indexing="ij"); Mp = mc(s["M"], [(zz - s["o"][1]) / float(s["h"]), (yy - s["o"][0]) / float(s["h"])], order=1, mode="nearest"); fi = x - Mp[:, :, None]
    tek = ~t4; ostane = np.zeros_like(tek); insula = np.zeros(t4.shape, bool); P5 = r["P"][5].astype(np.float32); q = np.empty(t4.shape, np.float32); yy, xx = np.meshgrid((X[1] - r["o"][1]) / r["h"], (X[0] - r["o"][0]) / r["h"], indexing="ij")
    for i, zv in enumerate(X[2]): insula[i] = map_coordinates(gf(P5, 2.0), [np.full(yy.shape, (zv - r["o"][2]) / r["h"]), yy, xx], order=1, mode="nearest") > 20
    for stran in (-1, 1):
        pol = (fi * stran > -0.01) if stran < 0 else (fi > 0); pol = (fi < 0) if stran < 0 else (fi >= 0); tp = t4 & pol
        d = 6.0; k = edt(~tp, sampling=2 * h).astype(np.float32) > d; zun = edt(~k, sampling=2 * h).astype(np.float32) > d if 0 else (edt(k == 0, sampling=2 * h).astype(np.float32) <= d)  # zunaj zaprtja s kroglo 6 mm
        zun &= ~tp
        if stran < 0: zun |= ~pol
        F = poplava((tek & pol) | (zun & ~tp), zun & (tek | ~pol), 26); g = F < 255; F = poplava(tek & pol & insula, g & insula & tek, 60); g |= F < 255; ostane |= g & pol & tek
    ostane |= tek & (fi > -0.5) & (fi < 3.0)  # desna medialna ploskev ob razpoki
    zap = tek & ~ostane; zap = np.repeat(np.repeat(np.repeat(zap, 2, 0), 2, 1), 2, 2); T |= zap; T = najvecja(T); np.save(f"{m}/telo200.npy", T); print("telo", round(time.time() - t), "s; zapolnjeno", round(zap.sum() * h**3 / 1000, 1), "cm3")


if __name__ == "__main__": main(sys.argv[1])
