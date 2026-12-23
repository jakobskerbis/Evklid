"""Primerjalno srce (Opus 5.6), korak 5: UV, slikanje tekstur po točkah površine (barva, normala, senca in hrapavost) in izvoz GLB.
Raba: python tekstura.py <mapa> <racunalnik|telefon> <izhod.glb>"""
import sys, pickle, json, struct, io, numpy as np, numba as nb, xatlas
from PIL import Image
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf
from scipy.spatial import cKDTree
from polja import LO, K, N
from orodja import *
from cevi import zdruzi
from odpri import OS
from mreza import CILJ, polja_telesa, ob_rezu, opis, IMENA_ZIL, ZILE_RED

NAST = {"racunalnik": dict(tex=2048, kv=(80, 84, 78), zarki=72), "telefon": dict(tex=1024, kv=(76, 76, 72), zarki=48)}
GOST = {"epikard": 1.0, "zila": 0.8, "endokard": 0.82, "svetlina": 0.36, "rez": 1.75, "list": 1.15}
rng = np.random.default_rng(9); SUM = rng.random((96, 96, 96)).astype(np.float32)
e = lambda v: v / (np.linalg.norm(v, axis=-1, keepdims=True) + 1e-9)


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


def vlakno(V, G):
    """Smer vlaken, trilinearno, s poravnanim predznakom osmih sosedov."""
    n = np.array(V.shape[:3]) - 2; G = np.clip(G, 0, n + 0.999); i = np.minimum(G.astype(int), n); t = G - i; r = V[tuple(np.round(G).astype(int).T)].astype(float); s = np.zeros_like(r)
    for a in (0, 1):
        for b in (0, 1):
            for c in (0, 1): v = V[i[:, 0] + a, i[:, 1] + b, i[:, 2] + c]; w = np.abs(1 - a - t[:, 0]) * np.abs(1 - b - t[:, 1]) * np.abs(1 - c - t[:, 2]); s += v * (w * np.where((v * r).sum(1) < 0, -1, 1))[:, None]
    return e(s)


def gladka_st(a, b, x): t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def mesaj(C, B, w): return C + (np.asarray(B) - C) * np.clip(w, 0, 1)[:, None]


def normale(V, F):
    n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); O = np.zeros_like(V)
    for k in range(3): np.add.at(O, F[:, k], n)
    return e(O)


def zberi(d):
    """Telesa za UV: (V, F, N, tkivo, del po trikotniku, ključ gostote)."""
    izh = []
    for k in d["kosi"]:
        if k["vrsta"] == "telo":
            for t in ("epikard", "zila", "endokard", "svetlina", "epikard-p", "zila-p", "svetlina-p"):
                F = k["F"][k["tk"] == t]; u, i = np.unique(F, return_inverse=True); izh.append(dict(V=k["V"][u], F=i.reshape(-1, 3), N=k["N"][u], tk=t, del_=k["del_"][k["tk"] == t], g=t.replace("-p", "")))
        elif k["vrsta"] == "rez": izh.append(dict(V=k["V"], F=k["F"], N=k["N"], tk="rez", del_=k["del_"], g="rez"))
        elif k["vrsta"] == "list": izh.append(dict(V=k["V"], F=k["F"], N=normale(k["V"], k["F"]), tk=k["tk"][0], del_=k["del_"].astype(str), g="list", M=k["M"]))
    return izh


def zlozi(T, W, trak):
    """UV: karte xatlas; vrne novo mrežo z razdvojenimi oglišči na šivih in piksle."""
    A = xatlas.Atlas()
    for t in T: s = GOST[t["g"]]; A.add_mesh((t["V"] * s).astype(np.float32), t["F"].astype(np.uint32), t["N"].astype(np.float32))
    c = xatlas.ChartOptions(); c.max_iterations = 2; c.max_cost = 9.0; c.normal_deviation_weight = 0.9; p = xatlas.PackOptions(); p.padding = 2; p.bilinear = True; p.create_image = False; p.resolution = 0; p.rotate_charts = True
    g = sum((GOST[t["g"]] ** 2 * np.linalg.norm(np.cross(t["V"][t["F"][:, 1]] - t["V"][t["F"][:, 0]], t["V"][t["F"][:, 2]] - t["V"][t["F"][:, 0]]), axis=1).sum() / 2) for t in T); tpu = np.sqrt(W * (W - trak) * 0.72 / g)
    p.texels_per_unit = float(tpu); A.generate(c, p); print("UV", A.width, A.height, "strani", A.atlas_count, "izkoristek", A.utilization)
    s = min(1.0, W / A.width, (W - trak) / A.height) if A.atlas_count == 1 else None; assert s, "preveč strani"
    for i, t in enumerate(T): m, F, uv = A[i]; t.update(V=t["V"][m], N=t["N"][m], F=F.astype(np.int64), px=uv * [A.width * s, A.height * s]);
    return tpu * s


def tangente(V, N_, F, px):
    a, b = V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]; u, v = px[F[:, 1]] - px[F[:, 0]], px[F[:, 2]] - px[F[:, 0]]; r = u[:, 0] * v[:, 1] - v[:, 0] * u[:, 1]; r = np.where(np.abs(r) < 1e-9, np.inf, r)
    du = (a * v[:, 1:] - b * u[:, 1:]) / r[:, None]; dv = (b * u[:, :1] - a * v[:, :1]) / r[:, None]; T1, T2 = np.zeros_like(V), np.zeros_like(V)
    for k in range(3): np.add.at(T1, F[:, k], du); np.add.at(T2, F[:, k], dv)
    t = e(T1 - N_ * (N_ * T1).sum(1, keepdims=True)); w = np.where((np.cross(N_, T1) * T2).sum(1) < 0, -1.0, 1.0); return t, w, du, dv


def slikaj(q):
    """Barva (sRGB 0–1), višina (mm), hrapavost po točkah površine. q: P, N, tk (številka), polja, vlakna …"""
    P, tk = q["P"], q["tk"]; n = len(P); C = np.zeros((n, 3), np.float32); h = np.zeros(n, np.float32); R = np.full(n, 0.45, np.float32); f = q["f"]
    s8, s2 = sum3(SUM, P, 9.0, 3), sum3(SUM, P, 2.2, 3); s30 = sum3(SUM, P, 28.0, 2); fib = q["fib"]; Ft = fib - q["N"] * (fib * q["N"]).sum(1, keepdims=True); vz_ = np.linalg.norm(Ft, axis=1); Ft = e(Ft)
    Pv = P + np.stack([sum3(SUM, P + z, 5.0, 2) - 0.5 for z in (3, 41, 77)], 1) * 0.8 * (tk == 4)[:, None]  # na rezu rahlo valoviti snopi
    sn1 = proge(SUM, Pv.astype(np.float64), Ft.astype(np.float64), 0.42, 5.0, 9); sn2 = proge(SUM, Pv.astype(np.float64), Ft.astype(np.float64), 1.1, 9.0, 9); sn1 = np.clip((sn1 - 0.5) * 3.2, -1, 1); sn2 = np.clip((sn2 - 0.5) * 3.2, -1, 1)
    cel = celice(P + (sum3(SUM, P + 55, 2.6, 2)[:, None] - 0.5) * [1.6, -1.6, 1.6], 2.5); c2 = celice(P + 3.7, 0.95); lob = np.clip(1 - cel[:, 0] * 0.95, 0, 1); sten = gladka_st(0.0, 0.16, cel[:, 1] - cel[:, 0]); mas = np.array([0.91, 0.765, 0.50]) * (0.90 + 0.12 * cel[:, 2:3]) * (0.88 + 0.13 * sten[:, None]) + (s8 - 0.5)[:, None] * [0.05, 0.08, 0.12]; mas = mesaj(mas, (0.86, 0.50, 0.30), 0.40 * gladka_st(0.52, 0.8, s8)); hm = 0.24 * lob + 0.08 * np.clip(1 - c2[:, 0], 0, 1) + 0.05 * sten
    # --- osrčnik: mišica pod tanko ovojnico, maščoba po debelini
    m = tk == 0; at = f["atrij"]; mi = np.where(at[:, None], [0.585, 0.235, 0.195], [0.485, 0.140, 0.112]); mi = mi * (1 + 0.30 * (s30 - 0.5) + 0.26 * (s8 - 0.5))[:, None]; mi = mesaj(mi, (0.80, 0.40, 0.33), 0.36 * np.clip(sn1, 0, 1) + 0.30 * np.clip(sn2, 0, 1)); mi = mi * (1 + 0.17 * np.minimum(sn1, 0) + 0.15 * np.minimum(sn2, 0))[:, None]
    nit = gladka_st(0.60, 0.78, sum3(SUM, P + 40, 5.0, 4)) * (0.35 + 0.65 * gladka_st(0.4, 0.6, s30)); db = f["S0"] + (s2 - 0.5) * 1.6 + (s8 - 0.5) * 2.6 + f["brazda"] * (0.2 + 3.4 * (s30 - 0.42) + 2.0 * (s8 - 0.5)); wm = gladka_st(0.15, 1.7, db) * np.where(f["S0"] > 0.05, 1, 0); wm = np.maximum(wm, 0.34 * nit * (1 - 0.5 * at))
    ep = mesaj(mi, mas, wm); he = (0.05 * sn1 + 0.10 * sn2) * (1 - wm) + wm * hm; Re = 0.36 + 0.10 * (s2 - 0.5) + 0.10 * wm
    dr = f["drobne"]; db_ = f["debele"]; wa = gladka_st(1.0, 0.45, dr[0]) * (0.62 + 0.26 * db_[0]); wv = gladka_st(1.0, 0.45, dr[1]) * (0.45 + 0.35 * db_[1]); ep = mesaj(ep, np.where(db_[0][:, None] > 0, (0.74, 0.09, 0.08), (0.55, 0.05, 0.05)), wa); ep = mesaj(ep, np.where(db_[1][:, None] > 0, (0.20, 0.19, 0.42), (0.23, 0.11, 0.24)), wv); he = he + 0.07 * np.maximum(wa, wv); dt = f["dcev"]; ep = ep * (1 - 0.34 * gladka_st(1.1, 0.0, dt))[:, None]; C[m], h[m], R[m] = ep[m], he[m], Re[m]
    # --- velike žile zunaj
    m = tk == 1; bv = q["bz"]; pr = proge(SUM, P.astype(np.float64), f["os"].astype(np.float64), 0.55, 6.0, 7); pr = np.clip((pr - 0.5) * 3, -1, 1); pk = proge(SUM, P.astype(np.float64), e(np.cross(f["os"], q["N"])).astype(np.float64), 0.5, 4.0, 7); pk = np.clip((pk - 0.5) * 3, -1, 1)
    zi = bv * (1 + 0.07 * pr + 0.05 * pk + 0.14 * (s8 - 0.5) + 0.16 * (s30 - 0.5))[:, None]; zi = mesaj(zi, bv * [0.93, 0.70, 0.66], 0.5 * gladka_st(0.50, 0.72, s8)); vv = np.abs(sum3(SUM, P + 90, 6.5, 3) - 0.5); vm = gladka_st(0.016, 0.004, vv) * gladka_st(0.45, 0.62, sum3(SUM, P + 11, 13, 2)); zi = mesaj(zi, (0.66, 0.20, 0.17), 0.14 * vm); rm_ = (s2 - 0.5) * 5 + (s8 - 0.5) * 4; wmz = np.maximum(gladka_st(5.5, 1.0, f["S0b"] + rm_) * 0.85, gladka_st(3.5, 0.5, f["S0"] + rm_) * 0.40 * (tk != 4))  # ob srčnih ušesih samo rahla maščoba; zi = mesaj(zi, mas, wmz); zi = mesaj(zi, bv * 1.04, gladka_st(0.55, 0.15, f["konec"])); zi *= (1 - 0.35 * gladka_st(1.4, 0.0, dt))[:, None]
    uz = gladka_st(0.0, 1.5, f["S0"] - f["Oz"]) * gladka_st(1.3, 0.5, f["Oz"]); hz = (0.035 * pr + 0.03 * pk + 0.05 * vm) * (1 - wmz) + wmz * hm; m = tk <= 1; C[m] = mesaj(ep, zi, uz)[m]; h[m] = (he * (1 - uz) + hz * uz)[m]; R[m] = (Re * (1 - uz) + (0.42 + 0.08 * (s2 - 0.5)) * uz)[m]  # mehak prehod žila–srce
    # + 0.03 * pk + 0.05 * vm)[m] * (1 - wmz[m]) + (wmz * hm)[m]; R[m] = (0.42 + 0.08 * (s2 - 0.5))[m]
    # --- notranjost srca
    m = tk == 2; en = np.where(at[:, None], [0.775, 0.535, 0.525], [0.730, 0.450, 0.450]); en = en * (1 + 0.16 * (s8 - 0.5) + 0.16 * (s30 - 0.5))[:, None]; dv = np.clip(f["dvig"] / 2.2, 0, 1); en = mesaj(en, (0.83, 0.55, 0.54), 0.55 * dv); sna = f["snop"]; en = en * (1 + (0.09 + 0.15 * sna) * np.clip(sn1, -1, 1) + 0.07 * sn2)[:, None]; en = mesaj(en, (0.66, 0.31, 0.30), 0.50 * sna * np.clip(-sn1, 0, 1)); en = mesaj(en, (0.93, 0.80, 0.72), 0.80 * f["obroc"] + 0.65 * f["glava"] + 0.35 * gladka_st(0.62, 0.8, s8) * at); en = mesaj(en, (0.62, 0.22, 0.20), 0.30 * gladka_st(0.56, 0.78, s2) * (1 - at))
    hn = ((0.05 + 0.07 * f["snop"]) * sn1 + 0.06 * sn2) * np.where(at, 0.6, 1); sv = q["bs"] * (1 + 0.05 * pr + 0.06 * pk + 0.14 * (s8 - 0.5))[:, None]; us = gladka_st(0.1, 3.0, f["kri"]) * f["nad"]; m = (tk == 2) | (tk == 3); C[m] = mesaj(en, sv, us)[m]; h[m] = (hn * (1 - us) + 0.03 * pk * us)[m]; R[m] = (0.29 + 0.08 * (s2 - 0.5))[m]
    # + 0.06 * sn2)[m] * np.where(at, 0.6, 1)[m], (0.33 + 0.08 * (s2 - 0.5))[m]
    # * (1 + 0.05 * pr + 0.06 * pk + 0.14 * (s8 - 0.5))[:, None]; C[m], h[m], R[m] = sv[m], (0.03 * pk)[m], 0.36
    # --- rezna ploskev
    m = tk == 4; pov = np.clip(vz_, 0, 1); rz = np.array([0.570, 0.250, 0.258]) * (1 + 0.20 * (s8 - 0.5) + 0.16 * (s30 - 0.5))[:, None]; sv1 = sn1 * pov + (c2[:, 0] - 0.45) * 1.6 * (1 - pov); rz = mesaj(rz, (0.80, 0.49, 0.47), 0.50 * np.clip(sv1, 0, 1) + 0.24 * np.clip(sn2, 0, 1) * pov); rz *= (1 + 0.30 * np.minimum(sv1, 0) + 0.10 * np.minimum(sn2, 0))[:, None]
    per = gladka_st(0.70, 0.82, proge(SUM, P.astype(np.float64) + 7, Ft.astype(np.float64), 1.5, 7.0, 7) + 0.14); rz = mesaj(rz, (0.86, 0.60, 0.54), 0.22 * per * pov); rz = mesaj(rz, (0.72, 0.36, 0.33), 0.5 * at)
    rb = f["B"]; rz = mesaj(rz, (0.92, 0.70, 0.63), 0.78 * gladka_st(0.55 + 0.2 * at, 0.2, rb)); wf = gladka_st(0.05, 0.45, f["S0"] + (s2 - 0.5) * 0.9) ; rz = mesaj(rz, mas, wf); wz = gladka_st(0.12, -0.12, f["Oz"]) * gladka_st(-0.3, 0.3, np.minimum(f["S0"], f["kri"])) ; lam = 0.5 + 0.5 * np.sin(rb * 13 + (s2 - 0.5) * 2); st = q["bz"] * 0.5 + np.array([0.96, 0.88, 0.80]) * 0.5; st = st * (0.93 + 0.08 * lam)[:, None]; rz = mesaj(rz, st, wz); ovoj = gladka_st(-0.75, -0.45, f["Oz"]) * gladka_st(1.0, 0.7, f["Oz"]); rz = mesaj(rz, zi, ovoj); rz = mesaj(rz, (0.95, 0.87, 0.76), 0.55 * f["obroc"] * (1 - wz)); hr = np.where(wf > 0.5, hm * 0.8, (0.13 * sv1 + 0.20 * sn2 * pov + 0.07 * per * pov) * (1 - wz)); sm = gladka_st(0.15, 0.6, (q["N"] * OS).sum(1)); hr = hr * sm * (1 - ovoj) + hz * ovoj  # strma stena reza: brez vlaken v odsevu
    dk = dt; vk = q["vk"]; ko = np.where(vk[:, None], [0.30, 0.34, 0.60], [0.86, 0.45, 0.38]); notr = gladka_st(-0.32, -0.55, dk / np.maximum(q["rk"], 0.3)); rz = mesaj(rz, ko, gladka_st(0.05, -0.05, dk)); rz = mesaj(rz, np.where(vk[:, None], [0.12, 0.10, 0.26], [0.34, 0.03, 0.04]), notr * (dk < 0)); C[m], h[m], R[m] = rz[m], hr[m], (0.46 + 0.12 * (s2 - 0.5) + 0.02 * wf + 0.4 * (1 - sm))[m]
    # --- zaklopke
    m = tk == 5; r_ = q["sl"]; zk = np.array([0.900, 0.800, 0.715]) * (1 + 0.16 * (s8 - 0.5) + 0.14 * (s30 - 0.5))[:, None]; pz = np.clip((sum3(SUM, np.c_[r_[:, 0] * 46, r_[:, 1] * 3.5, r_[:, 0] * 0].astype(np.float64), 1.0, 2) - 0.5) * 3, -1, 1); pz = pz * (1 - 0.60 * f["zep"]); zk = mesaj(zk, (0.965, 0.905, 0.835), 0.6 * np.clip(pz, 0, 1)); zk = mesaj(zk, (0.985, 0.94, 0.88), 0.7 * f["zep"] * gladka_st(0.90, 0.97, r_[:, 1])); zk = mesaj(zk, (0.80, 0.60, 0.57), 0.55 * f["zep"] * gladka_st(0.85, 0.20, r_[:, 1])); zk = zk * (1 + 0.13 * np.minimum(pz, 0))[:, None]; zk = mesaj(zk, (0.82, 0.55, 0.51), 0.75 * gladka_st(0.50, 0.0, r_[:, 1])); C[m], h[m], R[m] = zk[m], (0.05 * pz)[m], 0.34
    return np.clip(C, 0, 1), h, np.clip(R, 0.1, 1)


BZ = {"aorta": (0.905, 0.735, 0.655), "brahiocefalicno-deblo": (0.905, 0.735, 0.655), "leva-skupna-karotida": (0.905, 0.735, 0.655), "leva-podkljucnicna-arterija": (0.905, 0.735, 0.655), "pljucno-deblo": (0.80, 0.69, 0.72), "pljucne-arterije": (0.80, 0.69, 0.72), "votli-veni": (0.605, 0.55, 0.635), "v-azygos": (0.585, 0.53, 0.62), "brahiocefalicni-veni": (0.605, 0.55, 0.635), "pljucne-vene": (0.86, 0.60, 0.565), "arterijska-vez": (0.93, 0.87, 0.78)}


def main(m, naprava, izhod):
    nst = NAST[naprava]; W = nst["tex"]; d = pickle.load(open(f"{m}/mreza-{naprava}.pkl", "rb")); f, a, zz = polja_telesa(m); G_ = np.load(f"{m}/G.npy"); [ob_rezu(x, G_, f["S"]) for x in zz["zile"]]; zp = np.load(f"{m}/polja.npz"); zp = {k: zp[k] for k in ("cLA", "cRA", "fLV", "fRV", "fLA", "fRA")}; fv = np.load(f"{m}/vlakna.npz")
    T = zberi(d); trak = W // 64; gost = zlozi(T, W, trak); kraj = {t: i for i, t in enumerate(("epikard", "zila", "endokard", "svetlina", "rez", "zaklopka"))}
    # združeno za rastriranje
    o = np.cumsum([0] + [len(t["V"]) for t in T]); V = np.vstack([t["V"] for t in T]); Nn = np.vstack([t["N"] for t in T]); px = np.vstack([t["px"] for t in T]); F = np.vstack([t["F"] + o[i] for i, t in enumerate(T)]); tkF = np.concatenate([np.full(len(t["F"]), kraj[t["tk"].replace("-p", "")]) for t in T]); delF = np.concatenate([t["del_"].astype(str) for t in T])
    slV = np.zeros((len(V), 2))
    Tt, w, du, dv = tangente(V, Nn, F, px); fid = np.full((W, W), -1, np.int64); bar = np.zeros((W, W, 2)); rastr(px, F, W, W, fid, bar); y, x = np.nonzero(fid >= 0); t = fid[y, x]; b1, b2 = bar[y, x].T; b0 = 1 - b1 - b2; ip = lambda A: A[F[t, 0]] * b0[:, None] + A[F[t, 1]] * b1[:, None] + A[F[t, 2]] * b2[:, None]
    P = ip(V); n_ = e(ip(Nn)); tan = e(ip(Tt)); ww = w[F[t, 0]]; bit = np.cross(n_, tan) * ww[:, None]; tk = tkF[t]; dl = delF[t]; print("pik", len(P), "gostota", round(gost, 2), "pik/mm")
    telo = tk < 4; Pp = P.copy(); g0 = grad(f["U"], P, 0.7); vv = np.clip(vz(f["U"], P), -1, 1); Pp[telo] -= (g0 * vv[:, None])[telo]; gi = grad(f["U"], Pp, 0.45); dob = telo & ((gi * n_).sum(1) > 0.35); nd = np.where(dob[:, None], e(gi * 0.85 + n_ * 0.15), n_)
    # polja po točkah
    q = opis(Pp, f, a, zp, m); fi = {}; ch = np.stack([q["cLV"], q["cRV"], np.minimum(q["cLA"], q["uhl"]), np.minimum(q["cRA"], q["uhd"])]); zu = np.stack([q["fLV"], q["fRV"], np.minimum(q["fLA"], q["uhl"] - 1.5), np.minimum(q["fRA"], q["uhd"] - 1.7)]); no = np.where(tk == 2, ch.argmin(0), zu.argmin(0)); fi.update(S0=q["S0"], S0b=np.minimum(np.minimum(q["fLV"], q["fRV"]), np.minimum(q["fLA"], q["fRA"])), B=q["B"], Oz=q["Oz"], kri=ch.min(0), atrij=no >= 2, dvig=np.clip(-ch.min(0), 0, 4), brazda=np.maximum(gladka_st(15.0, 2.0, np.abs(zu[:2].min(0) - zu[2:].min(0))), 0.75 * gladka_st(9.0, 1.0, np.abs(zu[0] - zu[1]))))
    ob = np.vstack([a["ringi"][l] for l in (7, 8)]); ro = []
    for l, C0 in ((7, a["MV"]), (8, a["TV"]), (9, a["AV"]), (10, a["PV"])): R_ = a["ringi"][l]; r = np.linalg.norm(R_ - C0, axis=1); ro.append(R_[r > np.percentile(r, 90)])
    fi["obroc"] = gladka_st(2.6, 0.6, cKDTree(np.vstack(ro)).query(Pp, distance_upper_bound=6)[0]); fi["glava"] = gladka_st(7.0, 1.0, cKDTree(np.vstack([k["glave"] for k in a["pap"].values()])).query(Pp, distance_upper_bound=9)[0])
    fi["nad"] = np.ones(len(P))
    for C, v in ((a["PV"], a["sin"]["pljucno-deblo"][1]), (a["AV"], a["sin"]["aorta"][1])): fi["nad"] = np.where(np.linalg.norm(Pp - C, axis=1) < (26 if C is a["PV"] else 20), gladka_st(-1.0, 1.0, (Pp - C) @ v), fi["nad"])  # žilna stena se začne pri zaklopki
    fi["nad"] = np.where(np.isin(dl, ("desno-srcno-uho", "levo-srcno-uho")), 0.0, fi["nad"])  # notranja stena ušesa ob aorti je osrčje, ne žila
    os_ = np.vstack([np.c_[a["osi"][k][:, :3], np.gradient(a["osi"][k][:, :3], axis=0)] for k in ZILE_RED]); im = np.concatenate([[k] * len(a["osi"][k]) for k in ZILE_RED]); rad = np.concatenate([a["osi"][k][:, 3] for k in ZILE_RED]); fi["os"] = np.zeros((len(P), 3)); kz = np.isin(tk, (1, 3, 4)); fi["os"][:] = (0, 1, 0); dz, jz = cKDTree(os_[:, :3]).query(Pp[kz], workers=4); fi["os"][kz] = e(os_[jz, 3:]); fi["konec"] = np.full(len(P), 9.0)
    for k in ZILE_RED: A = a["osi"][k]; u = e(A[-1, :3] - A[-3, :3]); s = (A[-1, :3] - Pp) @ u + 4; bl = np.linalg.norm(Pp - A[-1, :3], axis=1) < A[-1, 3] + 7; fi["konec"] = np.where(bl & (k != "zgornja-votla-vena"), np.minimum(fi["konec"], np.abs(s - 4)), fi["konec"])
    dr = {"art": [], "ven": []}; drr = {"art": [], "ven": []}  # drr: polmeri vej, ki so pretanke za mrežo
    for vr, A, B in zz["lm"]["drobne"]: L = np.linalg.norm(B - A); dr[vr].append(A + (B - A) * np.linspace(0, 1, max(2, int(L / 0.35)))[:, None]); drr[vr].append(np.full(len(dr[vr][-1]), 0.13 if vr == "art" else 0.16))
    for z in zz["zile"]:
        k = z["r"] < CILJ[naprava]["rmin"] * (0.85 if z["r"].max() >= CILJ[naprava]["rmin"] else 9)
        for s_ in np.split(np.arange(len(k)), np.flatnonzero(np.diff(k.astype(int))) + 1):  # gosto vzorčeno, da naslikana veja ni pikčasta
            if k[s_[0]] and len(s_) > 1: t_ = np.arange(0, len(s_) - 1 + 1e-9, 0.2); dr[z["vrsta"]].append(np.stack([np.interp(t_, np.arange(len(s_)), z["P"][s_, c]) for c in range(3)], 1)); drr[z["vrsta"]].append(np.clip(np.interp(t_, np.arange(len(s_)), z["r"][s_]), 0.34 if naprava == "telefon" else 0.0, 0.60))
    fi["drobne"] = []; fi["debele"] = []; ko = tk == 0; vij = np.stack([sum3(SUM, Pp + s, 3.0, 2) - 0.5 for s in (0, 31, 67)], 1) * 2.2
    for vr in ("art", "ven"): r = np.concatenate(drr[vr]); D = np.full(len(P), 9.0); A = np.vstack(dr[vr]); A = na_nivo(f["S"], A, 0.0, 6); dd, j = cKDTree(A).query((Pp + vij)[ko], distance_upper_bound=1.6, workers=4); D[ko] = np.where(np.isfinite(dd), dd / (r[np.minimum(j, len(r) - 1)] * (0.75 + 0.5 * sum3(SUM, Pp[ko], 12.0, 1))), 9); fi["drobne"].append(D); w_ = np.zeros(len(P)); w_[ko] = r[np.minimum(j, len(r) - 1)] > 0.25; fi["debele"].append(w_)
    rm = CILJ[naprava]["rmin"]; ces = [z for z in zz["zile"] if z["r"].max() >= rm]; gost_ = lambda A: np.stack([np.interp(np.arange(0, len(A) - 1, 0.2), np.arange(len(A)), A[:, c]) for c in range(A.shape[1])], 1); vsi = np.vstack([np.c_[gost_(np.c_[z["P"], z["r"]]), np.full(len(np.arange(0, len(z["r"]) - 1, 0.2)), z["vrsta"] == "ven")] for z in ces]); vsi = vsi[vsi[:, 3] >= rm * 0.8]; cP, cR, cV = vsi[:, :3], vsi[:, 3], vsi[:, 4] > 0; dd, j = cKDTree(cP).query(P, distance_upper_bound=7, workers=4); j = np.minimum(j, len(cR) - 1); fi["dcev"] = np.where(np.isfinite(dd), dd - cR[j], 9)
    bz = np.array([BZ[IMENA_ZIL[k]] for k in ZILE_RED]); bzp = bz[q["zila"]]; no = (tk == 2) | (tk == 3); bzp[no & (np.linalg.norm(Pp - a["AV"], axis=1) < 26)] = BZ["aorta"]; bzp[no & (np.linalg.norm(Pp - a["PV"], axis=1) < 24) & (np.linalg.norm(Pp - a["PV"], axis=1) < np.linalg.norm(Pp - a["AV"], axis=1))] = BZ["pljucno-deblo"]; bzp[dl == "arterijska-vez"] = BZ["arterijska-vez"]; bs = bzp * [0.98, 0.86, 0.84]
    g = np.clip(((Pp - LO) / fv["h"] + 0.5).astype(int), 0, np.array(fv["V"].shape[:3]) - 1); fib = vlakno(fv["V"], (Pp - LO) / fv["h"])
    ver = [v for k in a["pap"].values() for v in k["verige"]] + a["tL"] + a["tR"] + a["trak"] + a["glav"]; vp = np.vstack([v[0] for v in ver]); vt = np.vstack([np.gradient(v[0], axis=0) for v in ver]); vr = np.concatenate([v[1] for v in ver]); ks = np.flatnonzero(tk == 2); dd, jv = cKDTree(vp).query(Pp[ks], distance_upper_bound=6, workers=4); jv = np.minimum(jv, len(vp) - 1)  # na trabekulah in papilarnih mišicah tečejo vlakna vzdolž snopa
    ws = np.where(np.isfinite(dd), gladka_st(1.6, 0.5, np.where(np.isfinite(dd), dd, 9) - vr[jv]), 0); fi["snop"] = np.zeros(len(P)); fi["snop"][ks] = ws; tv = e(vt[jv]); tv *= np.where((tv * fib[ks]).sum(1) < 0, -1, 1)[:, None]; fib[ks] = e(fib[ks] * (1 - ws)[:, None] + tv * ws[:, None]); fi["zep"] = np.isin(dl, ("pljucna-zaklopka", "aortna-zaklopka")).astype(float)
    sl = np.zeros((len(P), 2)); L5 = np.flatnonzero(tkF == 5)
    for i, T_ in enumerate(T):  # koordinati lističa (po obodu, od pritrdišča do roba)
        if T_["g"] == "list": M = T_["M"]; nT, nS = M.shape[:2]; jj = cKDTree(M.reshape(-1, 3)).query(T_["V"])[1]; slV[o[i] : o[i + 1]] = np.c_[jj // nS / (nT - 1), jj % nS / (nS - 1)]
    sl = ip(slV); C, h, R = slikaj(dict(P=Pp.astype(np.float64), N=n_, tk=tk, f=fi, fib=fib, bz=bzp, bs=bs, vk=cV[j], rk=cR[j], sl=sl))
    # normale iz višin (odvod po pikslih iste karte)
    H = np.full((W, W), np.nan); H[y, x] = h; rob = 0.5 * (np.roll(H, -1, 1) - np.roll(H, 1, 1)), 0.5 * (np.roll(H, -1, 0) - np.roll(H, 1, 0)); hx, hy = [np.clip(np.nan_to_num(r[y, x]), -0.25, 0.25) * 1.5 for r in rob]
    kart = np.full((W, W), -1); Px, Py = du[t], dv[t]; J = (np.cross(Px, Py) * n_).sum(1); J = np.where(np.abs(J) < 1e-9, 1e9, J); G = (np.cross(Py, n_) * hx[:, None] + np.cross(n_, Px) * hy[:, None]) / J[:, None]; gl = np.linalg.norm(G, axis=1, keepdims=True); G *= np.minimum(1, 0.9 / (gl + 1e-9)); nd = e(nd - G)
    nm = np.stack([(nd * tan).sum(1), -(nd * bit).sum(1), np.clip((nd * n_).sum(1), 0.15, 1)], 1); nm = e(nm)
    # senca okolice: žarki po ogliščih + drobna senca v pikslih
    z1 = rng.normal(size=(nst["zarki"] * 2, 3)); z1 = e(z1); pros = np.zeros(len(V), bool)
    for i, T_ in enumerate(T): pros[o[i] : o[i + 1]] = T_["tk"] in ("endokard", "svetlina", "zaklopka", "rez")
    ao = zasencenost(f["U"], G_, LO.astype(float), K, V + Nn * 0.9, Nn, z1, 42.0, pros, 0.4); ao = np.clip(ao * 1.12, 0, 1); aop = (ip(ao[:, None]))[:, 0]
    fin = np.ones(len(P))
    for r_, mo in ((0.8, 0.5), (1.8, 0.4), (3.5, 0.3)): fin -= telo * mo * np.clip(1 - vz(f["U"], Pp + n_ * r_) / r_, 0, 1) ** 1.3 * 0.55
    hs = gf(np.nan_to_num(H), 3)[y, x]; fin = np.clip(fin - np.clip(hs - h, 0, 0.3) * 0.8, 0.25, 1); orm = np.stack([np.clip(aop * fin, 0.05, 1), R, np.zeros(len(P))], 1)
    def slika(X, oz): I = np.zeros((W, W, 3), np.float32); I[:] = oz; I[y, x] = X; return I
    I = [slika(C, 0), slika(nm * 0.5 + 0.5, (0.5, 0.5, 1)), slika(orm, (1, 0.5, 0))]; ij = edt(fid < 0, return_distances=False, return_indices=True); I = [k[ij[0], ij[1]] for k in I]
    # trak barv za cevi
    pas = [("tetiva", (0.96, 0.915, 0.84), 0.34), ("arterija", (0.70, 0.085, 0.075), 0.30), ("vena", (0.215, 0.235, 0.50), 0.32), ("prevodni", (0.96, 0.76, 0.16), 0.45)]; y0 = W - trak; sir = W // len(pas); uvT = {}
    for i, (ime, b_, r_) in enumerate(pas): xx = np.arange(sir); s_ = 1 + 0.10 * np.sin(xx / sir * 40) * np.sin(xx / sir * 97 + 1) + 0.05 * rng.normal(size=sir); s_ = gf(s_, 2); I[0][y0:, i * sir : (i + 1) * sir] = np.clip(np.array(b_)[None, None] * s_[None, :, None], 0, 1); I[1][y0:, i * sir : (i + 1) * sir] = (0.5, 0.5, 1); I[2][y0:, i * sir : (i + 1) * sir] = (1, r_, 0); uvT[ime] = (i * sir + 6, sir - 12)
    img = [Image.fromarray((np.clip(k, 0, 1) * 255 + 0.5).astype(np.uint8)) for k in I]
    if len(sys.argv) > 4: [k.save(f"{m}/{naprava}-{i}.png") for k, i in zip(img, ("barva", "normala", "orm"))]
    webp = [];
    for k, kv in zip(img, nst["kv"]): b = io.BytesIO(); k.save(b, "WEBP", quality=kv, method=4); webp.append(b.getvalue())
    print("slike", [len(k) // 1024 for k in webp], "kB")
    # ---- cevi
    voz = {}
    def dodaj(del_, tk_, V_, N_, uv, ao_, odp, F_): voz.setdefault((del_, tk_), []).append((V_, N_, uv, ao_, odp, F_))
    cevi = next(k for k in d["kosi"] if k["vrsta"] == "cevi")["sez"]
    for v, F_, del_, tk_, pot in cevi:
        n2 = normale(v, F_); s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(pot, axis=0), axis=1))]; jj = cKDTree(pot).query(v)[1]; x0, dx = uvT[tk_.replace("-p", "")]; Tn = e(np.gradient(pot, axis=0))[jj]; o1 = np.cross(Tn, (0.3, 0.9, 0.2)); o2 = np.cross(Tn, o1); od = v - pot[jj]; vr_ = np.abs(np.arctan2((od * o2).sum(1), (od * o1).sum(1))) / np.pi; uv = np.c_[(x0 + np.abs((s[jj] + (od * Tn).sum(1)) * 6 % (2 * dx) - dx)) / W, (y0 + 3 + vr_ * (trak - 6)) / W]; voda = np.full(len(v), tk_ in ("tetiva", "tetiva-p", "prevodni")); ao_ = zasencenost(f["U"], G_, LO.astype(float), K, v + n2 * 0.6, n2, z1[:60], 30.0, voda, 0.3); dodaj(del_, tk_, v, n2, uv, np.clip(ao_ * 1.15, 0.25, 1), np.where(voda, 0.0, 1.0), F_)
    for i, T_ in enumerate(T):
        dls = T_["del_"].astype(str)
        for D_ in np.unique(dls): Fd = T_["F"][dls == D_]; u, k = np.unique(Fd, return_inverse=True); dodaj(D_, T_["tk"], T_["V"][u], T_["N"][u], T_["px"][u] / W, ao[o[i] : o[i + 1]][u], np.full(len(u), 1.0 if T_["tk"].replace("-p", "") in ("epikard", "zila") else 0.0), k.reshape(-1, 3))
    zapisi(voz, webp, izhod)


def zapisi(voz, webp, pot):
    """GLB (KHR_mesh_quantization, EXT_texture_webp); skupna kvantizacija vseh vozlišč, zato na mejah delov ni razpok."""
    vsi = np.vstack([v[0] for s in voz.values() for v in s]); sr = (vsi.max(0) + vsi.min(0)) / 2; r = float(np.abs(vsi - sr).max()) * 1.0001; buf = bytearray(); bv, acc, mes, noz = [], [], [], []; tri = 0
    def daj(b, cilj=None, korak=None):
        while len(buf) % 4: buf.append(0)
        x = dict(buffer=0, byteOffset=len(buf), byteLength=len(b)); x.update({"target": cilj} if cilj else {}); x.update({"byteStride": korak} if korak else {}); buf.extend(b); bv.append(x); return len(bv) - 1
    sl = [daj(w) for w in webp]
    for (del_, tk), s in sorted(voz.items()):
        k = 0; F = []
        for v in s: F.append(v[5] + k); k += len(v[0])
        V, N_, uv, ao, od = [np.concatenate([v[i] for v in s]) for i in range(5)]; F = np.vstack(F); assert k < 65536, (del_, tk, k); F = red_ogl(F, k); tri += len(F); u, F2 = np.unique(F, return_index=False, return_inverse=True); prvi = np.full(k, -1); zap = {}; rr = F.ravel(); _, i0 = np.unique(rr, return_index=True); vrst = rr[np.sort(i0)]; prvi[vrst] = np.arange(len(vrst)); F = prvi[F]; V, N_, uv, ao, od = [x[vrst] for x in (V, N_, uv, ao, od)]; k = len(V)
        D = np.zeros(k, dtype=[("p", "<i2", 3), ("_", "<i2"), ("n", "i1", 3), ("_2", "i1"), ("uv", "<u2", 2), ("c", "u1", 4)]); D["p"] = np.round((V - sr) / r * 32767); D["n"] = np.round(e(N_) * 127); D["uv"] = np.round(np.clip(uv, 0, 1) * 65535); D["c"][:, 0] = np.round(ao * 255); D["c"][:, 1] = np.round(od * 255); D["c"][:, 3] = 255; b = daj(D.tobytes(), 34962, 20); i = daj(F.astype("<u2").tobytes(), 34963); z = len(acc)
        acc.extend([dict(bufferView=b, byteOffset=0, componentType=5122, normalized=True, count=k, type="VEC3", min=[int(x) for x in D["p"].min(0)], max=[int(x) for x in D["p"].max(0)]), dict(bufferView=b, byteOffset=8, componentType=5120, normalized=True, count=k, type="VEC3"), dict(bufferView=b, byteOffset=12, componentType=5123, normalized=True, count=k, type="VEC2"), dict(bufferView=b, byteOffset=16, componentType=5121, normalized=True, count=k, type="VEC4"), dict(bufferView=i, componentType=5123, count=F.size, type="SCALAR")])
        mes.append(dict(primitives=[dict(attributes=dict(POSITION=z, NORMAL=z + 1, TEXCOORD_0=z + 2, COLOR_0=z + 3), indices=z + 4, material=0)])); ime = f"{del_} ({tk})"; noz.append(dict(name=ime, mesh=len(mes) - 1, scale=[r / 1000] * 3, translation=[float(x) / 1000 for x in sr], extras=dict(name=ime, tkivo=tk, del_=del_))); noz[-1]["extras"]["del"] = noz[-1]["extras"].pop("del_")
    g = dict(asset=dict(version="2.0", generator="srce56/tekstura.py"), extensionsUsed=["KHR_mesh_quantization", "EXT_texture_webp"], extensionsRequired=["KHR_mesh_quantization"], scene=0, scenes=[dict(nodes=list(range(len(noz))))], nodes=noz, meshes=mes, accessors=acc, bufferViews=bv, buffers=[dict(byteLength=len(buf))], samplers=[dict(magFilter=9729, minFilter=9987, wrapS=33071, wrapT=33071)], images=[dict(mimeType="image/webp", bufferView=i) for i in sl], textures=[dict(sampler=0, extensions={"EXT_texture_webp": {"source": i}}) for i in range(3)],
             materials=[dict(name="srce", pbrMetallicRoughness=dict(baseColorTexture=dict(index=0), metallicRoughnessTexture=dict(index=2), metallicFactor=0), normalTexture=dict(index=1), occlusionTexture=dict(index=2))])
    while len(buf) % 4: buf.append(0)
    g["buffers"][0]["byteLength"] = len(buf); j = json.dumps(g, separators=(",", ":")).encode(); j += b" " * (-len(j) % 4)
    with open(pot, "wb") as f: f.write(struct.pack("<III", 0x46546C67, 2, 28 + len(j) + len(buf)) + struct.pack("<II", len(j), 0x4E4F534A) + j + struct.pack("<II", len(buf), 0x004E4942) + bytes(buf))
    print(pot, round((28 + len(j) + len(buf)) / 1048576, 2), "MB", tri, "trikotnikov", len(noz), "vozlišč")


def red_ogl(F, k):
    """Trikotniki v prostorskem vrstnem redu (sosednji skupaj) zaradi predpomnilnika oglišč."""
    return F[np.argsort(F.min(1), kind="stable")]


if __name__ == "__main__": main(*sys.argv[1:4])
