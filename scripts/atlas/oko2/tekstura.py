"""Oko 2, korak 4: UV (xatlas), slikanje tekstur po točkah površine (barva, višina → normala, senca in hrapavost) in GLB.
Raba: python tekstura.py <mapa> <racunalnik|telefon> <izhod.glb>"""
import sys, io, pickle, numpy as np, xatlas
from PIL import Image
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf
from scipy.spatial import cKDTree
from mere import *
from telo import deli_telesa
from mreza import vz, normale
from sum import sum3, celice, rastr, zapisi, SUM

NAST = {"racunalnik": dict(tex=2048, kv=(84, 86, 80)), "telefon": dict(tex=1024, kv=(80, 80, 76))}
GOST = {"beločnica": 1.0, "mišica": 0.85, "živec": 1.0, "konec": 2.2, "šarenica": 2.6, "ciliarnik": 1.0, "mrežnica": 1.15, "papila": 2.5, "rez": 1.9, "rez-steklovina": 0.5}
BREZ = {"roženica", "steklovina", "leča", "vlakna"}  # prozorna tkiva brez tekstur
osnova = lambda t: t[:-2] if t.endswith("-p") else t
gl = lambda a, b, x: (lambda t: t * t * (3 - 2 * t))(np.clip((x - a) / (b - a), 0, 1))
mix = lambda C, B, w: C + (np.asarray(B, float) - C) * np.broadcast_to(np.clip(w, 0, 1), (len(C),))[:, None]


def zberi(d):
    izh = []
    for k in d["kosi"]:
        for t in np.unique(k["tk"]):
            m = k["tk"] == t; F = k["F"][m]; u, i = np.unique(F, return_inverse=True); izh.append(dict(V=k["V"][u], F=i.reshape(-1, 3), N=k["N"][u], tk=t, del_=k["del_"][m]))
    return izh


def zlozi(T, W):
    A = xatlas.Atlas(); tx = [t for t in T if osnova(t["tk"]) not in BREZ]
    for t in tx: s = GOST[osnova(t["tk"])]; A.add_mesh((t["V"] * s).astype(np.float32), t["F"].astype(np.uint32), t["N"].astype(np.float32))
    c = xatlas.ChartOptions(); c.max_iterations = 2; c.max_cost = 9.0; c.normal_deviation_weight = 0.9; p = xatlas.PackOptions(); p.padding = 2; p.bilinear = True; p.resolution = 0; p.rotate_charts = True
    g = sum(GOST[osnova(t["tk"])] ** 2 * np.linalg.norm(np.cross(t["V"][t["F"][:, 1]] - t["V"][t["F"][:, 0]], t["V"][t["F"][:, 2]] - t["V"][t["F"][:, 0]]), axis=1).sum() / 2 for t in tx)
    p.texels_per_unit = float(np.sqrt(W * W * 0.7 / g)); A.generate(c, p); print("UV", A.width, A.height, "strani", A.atlas_count, "izkoristek", round(A.utilization, 2))
    s = min(1.0, W / A.width, W / A.height)
    for i, t in enumerate(tx): m, F, uv = A[i]; t.update(V=t["V"][m], N=t["N"][m], F=F.astype(np.int64), px=uv * [A.width * s, A.height * s], del_=t["del_"])
    for t in T:
        if "px" not in t: t["px"] = np.zeros((len(t["V"]), 2))


# ------------------------------------------------------------- žile (mrežnica, beločnica): drevesa v ravnini karte
def karta(P):
    d = e(P); return np.c_[11.2 * np.arctan2(d[:, 0], -d[:, 2]), 11.2 * np.arctan2(d[:, 1], np.hypot(d[:, 0], d[:, 2]))]


def drevo(rng, p, kot, r, L, kriv, globina, izh, vrsta):
    t = 0.0
    while t < L and r > 0.018:
        p = p + 0.08 * np.array([np.cos(kot), np.sin(kot)]); kot += kriv * 0.08 + rng.normal() * 0.035; t += 0.08; izh.append((p[0], p[1], r, vrsta))
        if globina > 0 and rng.random() < 0.08 * 0.08 / 0.5 * (3.2 if globina > 1 else 2):
            s = rng.choice([-1, 1]); drevo(rng, p, kot + s * rng.uniform(0.5, 1.0), r * rng.uniform(0.55, 0.72), (L - t) * rng.uniform(0.35, 0.65), rng.normal() * 0.25, globina - 1, izh, vrsta); r *= 0.92
        r *= 0.996
    return izh


LOKI = [[(1.2, 2.5), (4.4, 4.5), (9, 4.5), (14, 5.6), (19, 8.5)], [(1.1, -2.9), (4.3, -5.4), (9, -5.6), (14, -6.8), (19, -9.5)],  # temporalna loka okoli makule
        [(-1.4, 2.4), (-4.4, 5.6), (-8, 9), (-12, 12)], [(-1.4, -2.6), (-4.2, -5.8), (-7.5, -9.6), (-11, -13)],  # nazalni
        [(0.3, 3), (0.9, 7.5), (2.2, 12.5), (4.5, 18)], [(0.25, -3.2), (0.7, -8), (1.8, -13), (3.6, -18.5)], [(-2, -0.2), (-5.5, -0.8), (-10, -0.6), (-14, -1.4)]]  # navzgor, navzdol, nazalno (mm od papile)


def zile_mreznice():
    """Osrednja arterija in vena mrežnice: štirje loki z vzporednima žilama, stranske veje pod ostrim kotom, brez križanj iste vrste
    in brez žil v rumeni pegi. Vrne (x, y, polmer, vrsta 0 arterija / 1 vena) v karti."""
    rng = np.random.default_rng(11); pd = karta(D_PAP[None] * 11)[0]; pf = karta(D_FOV[None] * 11)[0]; vse = {0: [], 1: []}
    def dodaj(P, R, v):
        """Doda pot do prvega trka z isto vrsto ali do makule; vrne število točk."""
        if vse[v]:
            Z = np.vstack(vse[v]); d, _ = cKDTree(Z[:, :2]).query(P); prost = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))] < 0.45; trk = ~prost & (d < 0.28)
        else: trk = np.zeros(len(P), bool)
        trk |= np.hypot(*(P - pf).T) < 1.1 + 12 * R; k = int(np.argmax(trk)) if trk.any() else len(P)
        if k > 5: vse[v].append(np.c_[P[:k], R[:k]])
        return k
    def veja(p, kot, r, L, v, raven):
        n = int(L / 0.06); k = np.cumsum(rng.normal(size=n) * 0.03 + rng.normal() * 0.004) + kot; P = p + 0.06 * np.cumsum(np.c_[np.cos(k), np.sin(k)], 0); R = np.linspace(r, max(0.3 * r, 0.02), n); m = dodaj(P, R, v)
        if raven and m > 12: stranske(P[:m], k[:m], R[:m], v, raven - 1, 1.6 if raven > 1 else 1.0)
    def stranske(P, k, R, v, raven, korak):
        s = rng.choice([-1, 1]); i = int(korak * rng.uniform(0.5, 1) / 0.06)
        while i < len(P) - 4: veja(P[i], k[i] + s * rng.uniform(0.55, 0.9), R[i] * rng.uniform(0.5, 0.7), rng.uniform(1.2, 2.2) * (1 + 1.8 * raven), v, raven); s = -s; i += int(korak * rng.uniform(0.7, 1.4) / 0.06)
    deb = []
    for l in LOKI:
        K = np.r_[[(0.0, 0.0)], l]; s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(K, axis=0), axis=1))]; t = np.arange(0.1, s[-1], 0.06); Q = CubicSpline(s, K)(t); T = np.gradient(Q, axis=0); T /= np.linalg.norm(T, axis=1)[:, None]; Nq = np.c_[-T[:, 1], T[:, 0]]
        for v, r0 in ((0, 0.085), (1, 0.115)):
            od = (0.24 if v else -0.24) * np.clip(t / 1.5, 0.2, 1) + 0.16 * np.cumsum(rng.normal(size=len(t))) * 0.06 + 0.14 * np.sin(t * 1.3 + v * 2 + K[1, 0]) * np.clip(t / 3, 0, 1)
            P = pd + Q + Nq * od[:, None]; R = r0 * (1 - 0.72 * t / t[-1]); m = dodaj(P, R, v); g = np.gradient(P, axis=0); deb.append((P[:m], np.arctan2(g[:m, 1], g[:m, 0]), R[:m], v))
    for d in deb: stranske(*d, 2, 2.8)
    return np.vstack([np.c_[np.vstack(vse[v]), np.full(sum(map(len, vse[v])), v)] for v in (0, 1)])


def zile_belocnice():
    rng = np.random.default_rng(5); izh = []
    for i in range(46):
        ph = rng.uniform(0, 2 * np.pi); th = TH_LIM + rng.uniform(4, 9); p = np.array([th, ph * 11.6]); a = np.radians(rng.uniform(-30, 30))
        drevo(rng, np.array([p[0] * 0.2, p[1]]), a, rng.uniform(0.03, 0.06), rng.uniform(4, 9), rng.normal() * 0.2, 2, izh, int(rng.random() < 0.5))
    return np.array(izh)


def razd_zile(Z, Q, kd=None):
    kd = kd or cKDTree(Z[:, :2]); d, j = kd.query(Q, distance_upper_bound=0.4, workers=-1); ok = np.isfinite(d); j = np.minimum(j, len(Z) - 1); r = Z[j, 2]; w = np.where(ok, np.clip(1 - d / np.maximum(r, 1e-3), 0, 1), 0)
    return w, Z[j, 3], r


# ------------------------------------------------------------- slikanje
def slikaj(P, Nn, tk, dl, M, U, lo, k, foto):
    n = len(P); C = np.zeros((n, 3)); h = np.zeros(n); R = np.full(n, 0.45); s2 = sum3(SUM, P, 0.35, 3); s8 = sum3(SUM, P, 1.6, 3); s30 = sum3(SUM, P, 6.0, 2)
    bt = np.isin(tk, ["beločnica", "mišica", "živec", "konec", "šarenica", "ciliarnik", "mrežnica", "papila", "rez"]); d = {}
    if bt.any():
        dd = deli_telesa(P[bt], M); kl = ["stena", "sarenica", "zivec", "obroc"] + list(M) + ["troh"]; A = np.stack([dd[x] for x in kl]); arg = A.argmin(0)
        d["ime"] = np.full(n, "", object); d["ime"][bt] = np.array(kl, object)[arg]
    ime = d.get("ime", np.full(n, "", object))
    # mišice: lega vzdolž poti (kita), smer vlaken
    mis = np.isin(ime, list(M)); ft = np.zeros(n); vl = P / [1, 1, 12.0]; kon = np.full(n, 9.0)  # vl: koordinate vlaken (prečno mm, vzdolž / 16)
    for x in M:
        m = ime == x
        if not m.any(): continue
        D, s, u, v, i = M[x].sdf(P[m], vse=True); ft[m] = gl(M[x].s_kita - 2.6, M[x].s_kita + 0.6, s); kon[m] = M[x].L - s; vl[m] = np.c_[u * (0.45 * M[x].a.max() / M[x].a[i] + 0.55), v, s / 16 + 7 * list(M).index(x)]  # vlakna se s kito pahljačasto razširijo
        ft[m] = np.maximum(ft[m], 0.9 * gl(3.4, 1.0, s + 0.6 * (s2[m] - 0.5)))  # kitni izvor ob obroču oziroma na kosti
    ft[ime == "obroc"] = 1.0; ft[ime == "troh"] = 1.0
    zs, zrho, zT, zi_ = zivec_koord(P); zun, jed, sub = r_zivca(zs); qz_ = P - ZIVEC[np.clip(zi_, 0, len(ZIVEC) - 1)]
    vz_z = np.c_[qz_ @ N_REZ, dot(qz_, np.cross(zT, N_REZ)), zs / 14]  # vlakna živca
    ob = ime == "obroc"; qo = P[ob] - A_VRH; po = np.arctan2(qo @ EY, qo @ EX); vl[ob] = np.c_[np.hypot(qo @ EX, qo @ EY), qo @ OS_ORB, np.cos(po) * 0.25] + np.c_[np.zeros((ob.sum(), 2)), np.sin(po) * 3]
    vlak = lambda X, mm, okt=2: np.clip((sum3(SUM, X / [mm, mm, 1.0], 1.0, okt) - 0.5) * 3.2, -1, 1)
    # ---- beločnica (zunanja ploskev zrkla)
    m = tk == "beločnica"
    if m.any():
        th, ph = koti(P[m]); b = np.array([0.935, 0.905, 0.865]) * (1 + 0.04 * (s8[m] - 0.5) + 0.05 * (s30[m] - 0.5))[:, None]; b = mix(b, (0.86, 0.87, 0.90), 0.35 * gl(55, 72, th) * gl(95, 78, th))  # tanka beločnica za narastišči: sivomodra
        b = mix(b, (0.80, 0.82, 0.86), 0.55 * gl(TH_LIM + 3.0, TH_LIM, th)); b = mix(b, (0.95, 0.88, 0.80), 0.25 * gl(120, 170, th))  # limbus, zadaj rahlo rumenkasta
        Zs = zile_belocnice(); w, vr, r = razd_zile(Zs, np.c_[th * 0.2, ph * 11.6]); w *= gl(TH_LIM + 14, TH_LIM + 2, th)
        b = mix(b, np.where(vr[:, None] > 0, [0.62, 0.22, 0.26], [0.78, 0.28, 0.25]), 0.75 * w)
        vz_ = np.abs(sum3(SUM, P[m] * 0.6 + 40, 1.2, 3) - 0.5); w2 = gl(0.02, 0.004, vz_) * gl(0.5, 0.62, sum3(SUM, P[m] + 9, 4.0, 2)) * gl(70, 110, th); b = mix(b, (0.74, 0.40, 0.40), 0.45 * w2)  # zadnje ciliarne žile
        C[m] = b; h[m] = 0.003 * (s2[m] - 0.5) + 0.004 * (s8[m] - 0.5) + 0.012 * w; R[m] = 0.45
    # ---- mišice, obroč, škripec
    m = tk == "mišica"
    if m.any():
        pr = vlak(vl[m], 0.17); pk = vlak(vl[m] + 5, 0.62)
        tr_ = np.array([0.60, 0.255, 0.215]) * (1 + 0.09 * pr + 0.08 * pk + 0.10 * (s30[m] - 0.5))[:, None]; tr_ = mix(tr_, (0.80, 0.55, 0.49), 0.55 * gl(0.10, 0.0, np.abs(pk - 0.15)) + 0.12 * np.clip(pr, 0, 1))  # bled perimizij med snopi
        ki = np.array([0.84, 0.845, 0.855]) * (1 + 0.09 * pr + 0.03 * (s8[m] - 0.5))[:, None]; ki = mix(ki, (0.74, 0.77, 0.82), 0.35 * np.clip(-pr, 0, 1)); ki = mix(ki, (0.88, 0.70, 0.66), 0.5 * gl(1.0, 0.0, ft[m]))
        hr = ime[m] == "troh"; ki[hr] = mix(ki[hr], (0.84, 0.88, 0.92), 0.6)  # hrustanec škripca: modrikast
        ob = ime[m] == "obroc"; ki[ob] = mix(ki[ob], (0.86, 0.84, 0.80), 0.4)
        f = ft[m]; b = mix(tr_, ki, f); b = mix(b, C[m] * 0 + [0.935, 0.905, 0.865], 0.85 * gl(1.6, 0.3, kon[m]) * f)  # konec kite prosojen v beločnico
        C[m] = b; h[m] = (0.006 * pr + 0.016 * pk) * (1 - f) + 0.007 * pr * f * gl(0.2, 1.4, kon[m]); R[m] = 0.50 - 0.06 * f
    # ---- vidni živec (dura)
    m = tk == "živec"
    if m.any():
        pr = vlak(vz_z[m], 0.2)
        b = np.array([0.89, 0.86, 0.81]) * (1 + 0.05 * pr + 0.05 * (s8[m] - 0.5))[:, None]; vv = np.abs(sum3(SUM, P[m] * np.array([1, 1, 0.35]) + 7, 1.0, 3) - 0.5); w = gl(0.02, 0.005, vv) * gl(0.45, 0.6, s30[m])
        b = mix(b, (0.76, 0.30, 0.28), 0.6 * w); C[m] = b; h[m] = 0.008 * pr; R[m] = 0.48
    # ---- šarenica: sprednja ploskev iz fotografije, zadnja pigmentni epitelij
    m = tk == "šarenica"
    if m.any():
        r = np.hypot(P[m, 0], P[m, 1]); ph = np.arctan2(P[m, 1], P[m, 0]); spr = Nn[m, 2] > 0.25
        rf = foto["rp"] + (foto["ri"] - foto["rp"]) * np.clip((r - R_PUP) / (R_LIM - 0.2 - R_PUP), 0, 1.05); uvx = foto["c"][0] + rf * np.cos(ph); uvy = foto["c"][1] - rf * np.sin(ph)
        I = foto["img"]; H_, W_ = I.shape[:2]; c = I[np.clip((uvy * H_).astype(int), 0, H_ - 1), np.clip((uvx * W_).astype(int), 0, W_ - 1)] / 255.0
        c = mix(c, (0.16, 0.10, 0.07), 0.8 * gl(R_PUP + 0.12, R_PUP, r)); b = np.where(spr[:, None], c, [0.11, 0.07, 0.055]); b = mix(b, (0.30, 0.18, 0.12), gl(5.2, 5.8, r) * spr)
        C[m] = b; h[m] = np.where(spr, 0.06 * (c.mean(1) - 0.4), 0.02 * (s2[m] - 0.5)); R[m] = 0.5
    # ---- notranjost: ciliarnik, mrežnica, papila
    m = tk == "ciliarnik"
    if m.any():
        th, ph = koti(P[m]); od = odrastki(th, ph); b = np.array([0.44, 0.27, 0.19]) * (1 + 0.16 * (s8[m] - 0.5) + 0.07 * np.cos(72 * ph))[:, None]; b = mix(b, (0.21, 0.11, 0.08), gl(45.5, 42.5, th))  # pars plana svetlo rjava, žlebovi pars plicata temni
        b = mix(b, (0.62, 0.42, 0.34), 0.85 * np.clip(od / 0.8, 0, 1)); b = mix(b, (0.30, 0.17, 0.12), 0.7 * gl(1.6, 0.0, ora(ph) - th))  # odrastki bledi, temen rob ob ori serrati
        b = mix(b, (0.50, 0.42, 0.36), gl(34.6, 33.0, th))
        C[m] = b; h[m] = 0.02 * (s2[m] - 0.5); R[m] = 0.36
    Zr = zile_mreznice(); kdr = cKDTree(Zr[:, :2])
    m = (tk == "mrežnica") | (tk == "papila")
    if m.any():
        q = karta(P[m]); th, ph = koti(P[m]); af = kot_do(P[m], D_FOV) * 0.1955; ap = kot_do(P[m], D_PAP) * 0.1955
        b = np.array([0.80, 0.42, 0.29]) * (1 + 0.10 * (s8[m] - 0.5) + 0.10 * (s30[m] - 0.5))[:, None]; tig = np.abs(sum3(SUM, P[m] * 0.8 + 3, 1.1, 2) - 0.5); b = mix(b, (0.68, 0.31, 0.22), 0.14 * gl(0.07, 0.0, tig))  # žilnica skozi mrežnico
        b = mix(b, (0.74, 0.46, 0.35), 0.45 * gl(100, 64, th)); b = mix(b, (0.86, 0.66, 0.54), 0.6 * gl(2.2, 0.0, th - ora(ph))); b = mix(b, (0.62, 0.30, 0.20), 0.55 * gl(2.8, 0.6, af)); b = mix(b, (0.40, 0.16, 0.10), 0.75 * gl(0.75, 0.1, af)); b = mix(b, (0.95, 0.80, 0.55), 0.25 * gl(0.12, 0.0, af))  # makula, fovea, odsev
        pap = gl(R_PAP + 0.05, R_PAP - 0.1, ap); pc = mix(np.tile([0.94, 0.76, 0.58], (m.sum(), 1)), (0.98, 0.93, 0.84), gl(0.42, 0.25, ap)); b = mix(b, pc, pap); b = mix(b, (0.55, 0.30, 0.20), 0.5 * gl(0.12, 0.0, np.abs(ap - R_PAP)))  # obroček papile
        w, vr, r = razd_zile(Zr, q, kdr); zb = np.where(vr[:, None] > 0, [0.48, 0.09, 0.10], [0.78, 0.17, 0.13]); zb = mix(zb, (0.92, 0.55, 0.45), 0.35 * (w > 0.6) * (vr == 0) * gl(0.6, 0.9, w))
        b = mix(b, zb, gl(0.0, 0.35, w) * np.interp(r, [0.02, 0.05], [0.45, 0.95])); C[m] = b; h[m] = 0.010 * gl(0.0, 0.5, w) - 0.012 * pap * gl(0.42, 0.2, ap); R[m] = 0.6
    # ---- konec (odrezi na vrhu očnice, škripec, izvor poševnih)
    m = tk == "konec"
    if m.any():
        b = np.zeros((m.sum(), 3)); x = ime[m]; cz = celice(P[m] * 1.0, 0.28); zr = zrho[m]; zz = zun[m]; jj = jed[m]; ss = sub[m]
        zi = x == "zivec"; fas = gl(0.03, 0.10, cz[:, 1] - cz[:, 0]); jedro = np.array([0.93, 0.87, 0.74]) * (0.92 + 0.12 * cz[:, 2:3]); jedro = mix(jedro, (0.82, 0.74, 0.66), 0.6 * (1 - fas))
        ov = np.where(zr < jj, 0, np.where(zr < jj + 0.05, 1, np.where(zr < jj + ss, 2, np.where(zr < jj + ss + 0.05, 1, 3))))
        zc = np.select([(ov == 0)[:, None], (ov == 1)[:, None], (ov == 2)[:, None]], [jedro, np.tile([0.78, 0.55, 0.52], (len(zr), 1)), np.tile([0.80, 0.84, 0.88], (len(zr), 1))], np.tile([0.90, 0.88, 0.84], (len(zr), 1)))
        zc = mix(zc, (0.74, 0.70, 0.66), gl(zz - 0.06, zz, zr) * (ov == 3))
        cm = celice(P[m], 0.22); mm_ = np.array([0.58, 0.17, 0.14]) * (0.9 + 0.2 * cm[:, 2:3]); mm_ = mix(mm_, (0.80, 0.62, 0.58), 0.7 * gl(0.05, 0.0, cm[:, 1] - cm[:, 0]))
        kt = np.array([0.91, 0.89, 0.85]) * (0.94 + 0.08 * cm[:, 2:3]); kt = mix(kt, (0.80, 0.78, 0.75), 0.5 * gl(0.04, 0.0, cm[:, 1] - cm[:, 0]))
        b = np.where(zi[:, None], zc, mix(mm_, kt, ft[m])); b[x == "troh"] = mix(kt[x == "troh"], (0.84, 0.88, 0.93), 0.6)
        C[m] = b; h[m] = np.where(zi, 0.02 * fas, 0.02 * (cm[:, 1] - cm[:, 0])); R[m] = 0.6
    # ---- rezna ploskev
    m = tk == "rez"
    if m.any():
        Pm = P[m]; x = ime[m]; b = np.zeros((m.sum(), 3)); hh = np.zeros(m.sum()); lens = dl[m] == "leca"
        st = (x == "stena") & ~lens; O = zunaj(Pm); ts, tu, trr, T, th, ph, ap, af = plasti(Pm); g = -O; zr = zrho[m]; zsm = zs[m]; zz = zun[m]; jj = jed[m]; ss = sub[m]
        lam = np.sin(g * 2 * np.pi / 0.055 + (s2[m] - 0.5) * 6)
        rozc = np.array([0.74, 0.82, 0.87]) * (0.96 + 0.04 * lam)[:, None]; rozc = mix(rozc, (0.90, 0.93, 0.95), gl(0.06, 0.03, g)); rozc = mix(rozc, (0.60, 0.66, 0.74), gl(T - 0.03, T, g))  # prozorna roženica: sivomodra, epitelij svetlejši, endotelij temnejši
        bel = np.array([0.95, 0.93, 0.885]) * (0.96 + 0.04 * lam + 0.03 * (s8[m] - 0.5))[:, None]
        zil = np.array([0.30, 0.12, 0.10]) * (1 + 0.3 * (s8[m] - 0.5))[:, None]; lum = celice(Pm, 0.07); zil = mix(zil, (0.62, 0.16, 0.14), 0.7 * gl(0.45, 0.2, lum[:, 0])); zil = mix(zil, (0.68, 0.22, 0.18), gl(ts + tu - 0.03, ts + tu, g) * (th > ora(ph)))
        cm_ = np.array([0.55, 0.27, 0.21]) * (1 + 0.15 * (s8[m] - 0.5))[:, None]; cm_ = mix(cm_, (0.16, 0.08, 0.06), gl(ts + tu - 0.12 - odrastki(th, ph), ts + tu - 0.06 - odrastki(th, ph) * 0.5, g))
        uv = np.where(((th > 34.3) & (th < ora(ph)))[:, None], cm_, zil); uv = np.where((th <= 34.3)[:, None], [0.62, 0.52, 0.44], uv)
        fr = np.clip((g - ts - tu) / np.maximum(trr, 1e-3), 0, 1); mr = np.array([0.88, 0.64, 0.60]) * (1 + 0.03 * (s2[m] - 0.5))[:, None]
        for c0, c1, col in ((0.0, 0.08, (0.14, 0.06, 0.04)), (0.18, 0.36, (0.72, 0.46, 0.55)), (0.48, 0.62, (0.76, 0.52, 0.60)), (0.70, 0.80, (0.80, 0.58, 0.64))): mr = mix(mr, col, 0.8 * gl(c0, c0 + 0.02, fr) * gl(c1, c1 - 0.02, fr))
        lay = np.where(th < TH_LIM + 0.2, 0, np.where(g < ts, 1, np.where(g < ts + tu + 0.01, 2, 3))); bw = np.select([(lay == 0)[:, None], (lay == 1)[:, None], (lay == 2)[:, None]], [rozc, bel, uv], mr)
        kan = (zsm < 0.2) & (zr < jj + np.where(g > ts * 0.35, 0, 0.25)); lam_cr = (zsm > -0.5) & (zsm < -0.05)
        jedro = np.array([0.92, 0.86, 0.72]) * (1 + 0.03 * (s8[m] - 0.5))[:, None]; pz = vlak(vz_z[m], 0.24, 1); jedro = mix(jedro, (0.80, 0.72, 0.64), 0.45 * np.clip(-pz, 0, 1))
        jedro = mix(jedro, (0.82, 0.76, 0.72), gl(-0.3, -0.8, zsm)); por = celice(Pm, 0.09); jedro = mix(jedro, np.where((por[:, 1] - por[:, 0] < 0.03)[:, None], [0.96, 0.95, 0.92], [0.80, 0.74, 0.66]), 0.8 * lam_cr)
        sgn = np.sign((np.cross(zT[m], N_REZ) * (Pm - ZIVEC[np.clip(zivec_koord(Pm)[3], 0, len(ZIVEC) - 1)])).sum(1))
        ot = gl(10.5, 9.0, zsm) * gl(-2.4, -2.0, zsm); art = (np.abs(zr - 0.13) < 0.075) & (sgn > 0); ven = (np.abs(zr - 0.15) < 0.09) & (sgn < 0)
        jedro = mix(jedro, (0.72, 0.12, 0.10), ot * art); jedro = mix(jedro, (0.26, 0.20, 0.46), ot * ven)
        nz = np.where(zr < jj, 0, np.where(zr < jj + 0.04, 1, np.where(zr < jj + ss, 2, np.where(zr < jj + ss + 0.04, 1, 3))))
        zc = np.select([(nz == 0)[:, None], (nz == 1)[:, None], (nz == 2)[:, None]], [jedro, np.tile([0.80, 0.56, 0.54], (len(zr), 1)), np.tile([0.80, 0.85, 0.89], (len(zr), 1))], np.tile([0.92, 0.90, 0.86], (len(zr), 1)) * (0.96 + 0.04 * lam)[:, None])
        b = np.where(st[:, None], np.where(kan[:, None], jedro, bw), b)
        zv = (x == "zivec") & ~lens; b[zv] = zc[zv]
        # šarenica
        ir = (x == "sarenica") & ~lens; r = np.hypot(Pm[:, 0], Pm[:, 1]); zb = _iz(r); hz = Pm[:, 2] - zb; ih = _ih(np.clip(r, 1.75, 6.6))
        ic = np.array([0.40, 0.25, 0.15]) * (1 + 0.2 * (s8[m] - 0.5))[:, None]; ic = mix(ic, (0.28, 0.17, 0.10), gl(ih - 0.08, ih, hz)); ic = mix(ic, (0.56, 0.28, 0.22), gl(2.5, 2.3, r) * gl(0.03, 0.08, hz) * gl(0.22, 0.15, hz)); ic = mix(ic, (0.10, 0.06, 0.05), gl(0.06, 0.03, hz))
        b[ir] = ic[ir]
        # mišice v rezu
        ms = np.isin(x, list(M) + ["obroc", "troh"]) & ~lens; pm_ = vlak(vl[m], 0.2, 1); pk_ = vlak(vl[m] + 5, 0.75, 1)
        mc = np.array([0.63, 0.265, 0.225]) * (1 + 0.12 * pm_ + 0.1 * (s8[m] - 0.5))[:, None]; mc = mix(mc, (0.82, 0.58, 0.52), 0.6 * gl(0.09, 0.0, np.abs(pk_ - 0.1))); kc = np.array([0.92, 0.90, 0.86]) * (0.97 + 0.04 * pm_)[:, None]
        mc = mix(mc, kc, ft[m]); b[ms] = mc[ms]
        # leča
        rl = np.hypot(Pm[:, 0], Pm[:, 1]); Lf = leca(Pm); jl = ((rl / 4.75) ** 2 + ((Pm[:, 2] - 7.3) / 2.05) ** 2); lc = np.array([0.95, 0.90, 0.72]) * (0.97 + 0.03 * np.sin(np.sqrt(jl) * 70))[:, None]
        lc = mix(lc, (0.90, 0.76, 0.46), gl(0.42, 0.30, jl)); lc = mix(lc, (0.99, 0.97, 0.92), gl(-0.05, -0.01, Lf)); b[lens] = lc[lens]
        C[m] = b; hh = 0.004 * pm_ * ms + 0.001 * lam * st; h[m] = hh; R[m] = 0.62
    m = tk == "rez-steklovina"
    if m.any():
        pr = sum3(SUM, P[m] * [1, 1, 0.12], 0.5, 2); b = np.array([0.74, 0.84, 0.90]) * (1 + 0.04 * (pr - 0.5) + 0.03 * (s30[m] - 0.5))[:, None]
        cl = np.hypot(*(P[m][:, :2] - D_PAP[:2] * 11 * np.clip((7.0 - P[m][:, 2]) / 18, 0, 1)[:, None]).T); b = mix(b, (0.90, 0.94, 0.95), 0.6 * gl(1.0, 0.6, cl)); C[m] = b; h[m] = 0; R[m] = 0.2
    return np.clip(C, 0, 1), h, np.clip(R, 0.08, 1)


from mere import _IZ as _iz, _IH as _ih


def senca(U, lo, k, P, Nn, lid):
    """Senca okolice iz polja telesa (kratki vzorci vzdolž normale); spodnja polovica brez pokrova."""
    o = np.ones(len(P)); fi = P @ N_REZ - D_REZ
    for r, w in ((0.25, 0.25), (0.6, 0.3), (1.3, 0.3), (2.6, 0.25)):
        X = P + Nn * r; u = vz(U, lo, k, X); u = np.where(lid, u, np.maximum(u, X @ N_REZ - D_REZ)); o -= w * np.clip(1 - u / r, 0, 1) ** 1.4
    return np.clip(o, 0.25, 1)


def main(m, naprava, izhod):
    nst = NAST[naprava]; W = nst["tex"]; d = pickle.load(open(f"{m}/mreza-{naprava}.pkl", "rb")); M = pickle.load(open(f"{m}/misice.pkl", "rb")); z = np.load(f"{m}/polja.npz"); U, lo, k = z["U"], z["lo"], float(z["K"])
    T = zberi(d); zlozi(T, W); tx = [t for t in T if osnova(t["tk"]) not in BREZ]
    o = np.cumsum([0] + [len(t["V"]) for t in tx]); V = np.vstack([t["V"] for t in tx]); Nn = np.vstack([t["N"] for t in tx]); px = np.vstack([t["px"] for t in tx]); F = np.vstack([t["F"] + o[i] for i, t in enumerate(tx)])
    tkF = np.concatenate([np.full(len(t["F"]), osnova(t["tk"]), object) for t in tx]); dlF = np.concatenate([t["del_"] for t in tx]); lidF = np.concatenate([np.full(len(t["F"]), t["tk"].endswith("-p")) for t in tx])
    fid = np.full((W, W), -1, np.int64); bar = np.zeros((W, W, 2)); rastr(px, F, W, W, fid, bar); y, x = np.nonzero(fid >= 0); t = fid[y, x]; b1, b2 = bar[y, x].T; b0 = 1 - b1 - b2
    ip = lambda A: A[F[t, 0]] * b0[:, None] + A[F[t, 1]] * b1[:, None] + A[F[t, 2]] * b2[:, None]; P = ip(V); n_ = e(ip(Nn)); print("pik", len(P))
    fimg = np.asarray(Image.open(FOTO).convert("RGB")).astype(np.float32); foto = dict(img=fimg, c=(0.4989, 0.5036), ri=0.192, rp=0.052)
    C, h, R = slikaj(P, n_, tkF[t], dlF[t], M, U, lo, k, foto)
    # normale iz višin (v ravnini karte)
    H = np.full((W, W), np.nan); H[y, x] = h; hx = np.nan_to_num(0.5 * (np.roll(H, -1, 1) - np.roll(H, 1, 1))[y, x]); hy = np.nan_to_num(0.5 * (np.roll(H, -1, 0) - np.roll(H, 1, 0))[y, x])
    gost = W * 0.0 + np.sqrt(len(P)) / max(np.sqrt(sum(np.linalg.norm(np.cross(tt["V"][tt["F"][:, 1]] - tt["V"][tt["F"][:, 0]], tt["V"][tt["F"][:, 2]] - tt["V"][tt["F"][:, 0]]), axis=1).sum() / 2 for tt in tx)), 1e-6)
    nm = e(np.c_[-np.clip(hx * gost * 6, -0.7, 0.7), np.clip(hy * gost * 6, -0.7, 0.7), np.ones(len(P))])
    ao = senca(U, lo, k, P, n_, lidF[t]) * np.where(np.isin(tkF[t], ["rez", "rez-steklovina", "konec"]), 0.0, 1.0) + np.where(np.isin(tkF[t], ["rez", "rez-steklovina", "konec"]), 1.0, 0.0)
    orm = np.c_[ao, R, np.zeros(len(P))]
    def slika(X, oz): I = np.zeros((W, W, 3), np.float32); I[:] = oz; I[y, x] = X; return I
    I = [slika(C, 0), slika(nm * 0.5 + 0.5, (0.5, 0.5, 1)), slika(orm, (1, 0.5, 0))]; ij = edt(fid < 0, return_distances=False, return_indices=True); I = [q[ij[0], ij[1]] for q in I]
    img = [Image.fromarray((np.clip(q, 0, 1) * 255 + 0.5).astype(np.uint8)) for q in I]
    if len(sys.argv) > 4: [q.save(f"{m}/{naprava}-{i}.png") for q, i in zip(img, ("barva", "normala", "orm"))]
    webp = []
    for q, kv in zip(img, nst["kv"]): bb = io.BytesIO(); q.save(bb, "WEBP", quality=kv, method=4); webp.append(bb.getvalue())
    print("slike", [len(q) // 1024 for q in webp], "kB")
    voz = {}
    for i, tt in enumerate(T):
        dls = tt["del_"].astype(str); bt = osnova(tt["tk"]); av = senca(U, lo, k, tt["V"], tt["N"], np.full(len(tt["V"]), tt["tk"].endswith("-p"))) if bt not in ("rez", "rez-steklovina", "konec") else np.ones(len(tt["V"]))
        for D_ in np.unique(dls):
            Fd = tt["F"][dls == D_]; u, kk = np.unique(Fd, return_inverse=True); zun_ = bt in ("beločnica", "mišica", "živec", "roženica", "konec")
            voz.setdefault((D_, tt["tk"]), []).append((tt["V"][u], tt["N"][u], tt["px"][u] / W, av[u], np.full(len(u), 1.0 if zun_ else 0.0), kk.reshape(-1, 3)))
    zapisi(voz, webp, izhod)


FOTO = __import__("os").path.join(__import__("os").path.dirname(__file__), "..", "..", "..", "public", "3d", "modeli", "organi-3d", "oko-foto.webp")

if __name__ == "__main__": main(*sys.argv[1:4])
