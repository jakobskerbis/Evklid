"""Oko 2, korak 4: UV (xatlas), slikanje tekstur po točkah površine (barva, višina → normala, senca in hrapavost) in GLB.
Raba: python tekstura.py <mapa> <racunalnik|telefon> <izhod.glb>"""
import sys, io, pickle, numpy as np, xatlas
from PIL import Image
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf
from scipy.spatial import cKDTree
from mere import *
from telo import deli_telesa
from mreza import vz, normale, baza, _karta_zrkla as _karta
from sum import sum3, celice, rastr, zapisi, SUM

NAST = {"racunalnik": dict(tex=2560, zila=0.036, kv=(84, 86, 80)), "telefon": dict(tex=1280, zila=0.066, kv=(80, 80, 76))}
GOST = {"podloga": 0.7, "stik": 0.4, "beločnica": 1.0, "zakotje": 1.0, "mišica": 0.85, "živec": 1.0, "konec": 2.2, "šarenica": 2.6, "ciliarnik": 1.0, "mrežnica": 1.6, "papila": 2.5, "rez": 1.9, "rez-prozorno": 1.9, "rez-steklovina": 0.5}
BREZ = {"roženica", "roženica-n", "steklovina", "leča", "vlakna"}  # prozorna tkiva brez tekstur
osnova = lambda t: t[:-2] if t.endswith("-p") else t
gl = lambda a, b, x: (lambda t: t * t * (3 - 2 * t))(np.clip((x - a) / (b - a), 0, 1))
mix = lambda C, B, w: C + (np.asarray(B, float) - C) * np.broadcast_to(np.clip(w, 0, 1), (len(C),))[:, None]


def zberi(d):
    izh = []
    for k in d["kosi"]:
        for t in np.unique(k["tk"]):
            m = k["tk"] == t; F = k["F"][m]; u, i = np.unique(F, return_inverse=True); V, N = k["V"][u], k["N"][u]
            if osnova(t) == "beločnica": g = np.abs(zunaj(V)) < 0.09; g &= koti(V)[0] > TH_LIM + 6; N = N.copy(); N[g] = grad(zunaj, V[g])  # ob mišicah in živcu normale gladkega zrkla (brez odtisa, ko so mišice skrite)
            q = dict(V=V, F=i.reshape(-1, 3), N=N, tk=t, del_=k["del_"][m]); izh.append(q)
            if osnova(t) == "podloga" and q["del_"][0] == "belocnica": q["karta"] = np.c_[_karta(V), np.zeros(len(V))]  # ena sama raščlenjena ploskev brez šivov
    return izh


def zlozi(T, W):
    A = xatlas.Atlas(); tx = [t for t in T if osnova(t["tk"]) not in BREZ]
    for t in tx: s = GOST[osnova(t["tk"])] * (3.5 if t["V"][0, 2] < 0 and osnova(t["tk"]) == "stik" else 1); A.add_mesh((t.get("karta", t["V"]) * s).astype(np.float32), t["F"].astype(np.uint32)) if "karta" in t else A.add_mesh((t["V"] * s).astype(np.float32), t["F"].astype(np.uint32), t["N"].astype(np.float32))
    c = xatlas.ChartOptions(); c.max_iterations = 2; c.max_cost = 9.0; c.normal_deviation_weight = 0.9; p = xatlas.PackOptions(); p.padding = 3; p.bilinear = True; p.resolution = 0; p.rotate_charts = True
    g = sum(GOST[osnova(t["tk"])] ** 2 * np.linalg.norm(np.cross(t["V"][t["F"][:, 1]] - t["V"][t["F"][:, 0]], t["V"][t["F"][:, 2]] - t["V"][t["F"][:, 0]]), axis=1).sum() / 2 for t in tx)
    p.texels_per_unit = float(np.sqrt(W * W * 0.7 / g)); A.generate(c, p); print("UV", A.width, A.height, "strani", A.atlas_count, "izkoristek", round(A.utilization, 2))
    s = min(1.0, W / A.width, W / A.height)
    for i, t in enumerate(tx): m, F, uv = A[i]; t.update(V=t["V"][m], N=t["N"][m], F=F.astype(np.int64), px=uv * [A.width * s, A.height * s], del_=t["del_"])
    for t in T:
        if "px" not in t: t["px"] = np.zeros((len(t["V"]), 2))


# ------------------------------------------------------------- žile (mrežnica, beločnica): rast v ravnini polarne karte, barvanje po pravi razdalji na krogli
R_ZIL = 11.2
NAJOZJA = 0.035  # najmanjši narisan polmer žile (mm), da ni ožja od piksla teksture (telefon: main)


def karta(P, naprej=False):
    """Polarna karta (mm): razdalja po krogli od zadnjega (naprej: sprednjega) pola in smer."""
    d = e(P); r = R_ZIL * np.arctan2(np.hypot(d[:, 0], d[:, 1]), d[:, 2] if naprej else -d[:, 2]); return e(d[:, :2]) * r[:, None]


def na_kroglo(Q, naprej=False):
    r = np.linalg.norm(Q, axis=1); u = Q / (r[:, None] + 1e-9); t = r / R_ZIL; return R_ZIL * np.c_[u * np.sin(t)[:, None], np.cos(t) * (1 if naprej else -1)]


class Drevesa:
    """Žilna drevesa: poti s stranskimi vejami pod ostrim kotom; veja se konča pred žilo iste vrste (0 arterija, 1 vena) in pred prepovedanim krogom."""

    def __init__(self, seme, naprej=False, krog=None, sum_=0.0096): self.sum = sum_; self.rng = np.random.default_rng(seme); self.vse = {0: [], 1: []}; self.krog = krog; self.naprej = naprej

    def dodaj(self, P, R, v):
        if self.vse[v]: dd, _ = cKDTree(np.vstack(self.vse[v])[:, :2]).query(P); trk = (np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))] > 0.45) & (dd < 0.28)
        else: trk = np.zeros(len(P), bool)
        if self.krog is not None: trk |= np.hypot(*(P - self.krog[0]).T) < self.krog[1] + 12 * R
        k = int(np.argmax(trk)) if trk.any() else len(P)
        if k > 5: q = np.arange(0, k - 0.99, 0.3); self.vse[v].append(np.stack([np.interp(q, np.arange(k), c) for c in (*P[:k].T, R[:k])], 1))  # gosto (0,02 mm), da tanka žila ni pikčasta
        return k

    def veja(self, p, kot, od, r, L, v, raven):
        n = int(L / 0.06); q = np.arange(n) * 0.06; g = self.rng; k = kot + od * (0.4 + 0.6 * np.exp(-q / 1.3)) + 0.16 * np.sin(q * g.uniform(0.7, 1.3) + g.uniform(0, 6.3)) * np.clip(q, 0, 1) + np.cumsum(g.normal(size=n) * 0.006)  # veja odstopi pod ostrim kotom in se mehko usloči v smer debla
        P = p + 0.06 * np.cumsum(np.c_[np.cos(k), np.sin(k)], 0); R = np.linspace(r, max(0.4 * r, 0.032), n); m = self.dodaj(P, R, v)
        if raven and m > 12: self.stranske(P[:m], k[:m], R[:m], v, raven - 1, 2.2 if raven > 1 else 1.5)

    def stranske(self, P, k, R, v, raven, korak):
        g = self.rng; s = g.choice([-1, 1]); i = int(korak * g.uniform(0.5, 1) / 0.06)
        while i < len(P) - 4: self.veja(P[i], k[i], s * g.uniform(0.6, 0.95), R[i] * g.uniform(0.5, 0.68), g.uniform(1.4, 2.4) * (1 + 1.7 * raven), v, raven); s = -s; i += int(korak * g.uniform(0.7, 1.4) / 0.06)

    def deblo(self, K, r0, v, odmik=0.0, vij=0.14, konec=0.38):
        """Vijugasto deblo skozi točke K (mm v karti); vrne podatke za stranske veje."""
        K = np.asarray(K, float); s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(K, axis=0), axis=1))]; t = np.arange(0.1, s[-1], 0.06); Q = CubicSpline(s, K)(t); T = np.gradient(Q, axis=0); T /= np.linalg.norm(T, axis=1)[:, None]
        od = odmik * np.clip(t / 1.5, 0.2, 1) + self.sum * np.cumsum(self.rng.normal(size=len(t))) + vij * np.sin(t * 1.3 + v * 2 + K[1, 0]) * np.clip(t / 3, 0, 1); P = Q + np.c_[-T[:, 1], T[:, 0]] * od[:, None]; R = r0 * (1 - (1 - konec) * t / t[-1]); m = self.dodaj(P, R, v); g = np.gradient(P, axis=0)
        return P[:m], np.arctan2(g[:m, 1], g[:m, 0]), R[:m], v

    def tocke(self):
        """(x, y, z na krogli R_ZIL, polmer, vrsta)"""
        O = []
        for v in (0, 1):
            if self.vse[v]: Z = np.vstack(self.vse[v]); O.append(np.c_[na_kroglo(Z[:, :2], self.naprej), Z[:, 2], np.full(len(Z), v)])
        return np.vstack(O)


LOKI = [[(0.30, 1.0), (1.3, 2.35), (3.0, 3.1), (4.9, 3.15), (7.4, 2.75), (10.5, 3.0), (15, 4.6)], [(0.30, -1.0), (1.2, -2.6), (2.9, -4.0), (4.9, -4.45), (7.4, -4.2), (10.5, -4.5), (15, -6.2)],  # zgornji in spodnji temporalni lok okoli makule
        [(-1.0, 1.6), (-3.2, 4.2), (-6.6, 7.2), (-11, 10)], [(-1.0, -1.7), (-3.0, -4.4), (-6.2, -7.8), (-10.5, -11)]]  # nazalni (mm od papile)


def zile_mreznice():
    """Osrednja arterija in vena mrežnice: štirje gladki loki z vzporednima žilama; temporalna obkrožata makulo, fovea je brez žil."""
    pd = karta(D_PAP[None])[0]; D = Drevesa(11, krog=(karta(D_FOV[None])[0], 1.0), sum_=0.0025); deb = [D.deblo(pd + np.r_[[(0.0, 0.0)], l], r0, v, 0.18 if v else -0.18, vij=0.05, konec=0.30) for l in LOKI for v, r0 in ((0, 0.085), (1, 0.12))]
    for x in deb: D.stranske(*x, 2, 3.6)
    return D.tocke()


def zile_belocnice():
    """Sprednje ciliarne arterije (po dve z vsake preme mišice, z zunanje ena) od narastišč proti limbusu; zadaj kratke zadnje
    ciliarne arterije okoli živca in štiri vrtinčaste vene."""
    mm = lambda th, ph: R_ZIL * np.radians(th) * np.array([np.cos(np.radians(ph)), np.sin(np.radians(ph))]); S = Drevesa(5, True, sum_=0.005); rng = S.rng; deb = []
    for ph in (79, 102, 169, 191, 258, 281, 1): f = rng.uniform(-7, 7, 3); deb.append(S.deblo([mm(88, ph), mm(74, ph), mm(60, ph + f[0]), mm(47, ph + f[1]), mm(35, ph + f[2])], 0.055, 0, vij=0.16)); deb.append(S.deblo([mm(86, ph + 9), mm(68, ph + 9), mm(52, ph + 9 + f[1]), mm(37, ph + 9 + f[2])], 0.06, 1, vij=0.15))
    for x in deb: S.stranske(*x, 1, 3.0)
    Z = Drevesa(6, sum_=0.006); pd = karta(D_PAP[None])[0]; deb = []
    for i in range(9): k = np.radians(i * 40 + Z.rng.uniform(-10, 10)); u = np.array([np.cos(k), np.sin(k)]); w = np.array([-u[1], u[0]]) * Z.rng.uniform(-0.8, 0.8); deb.append(Z.deblo([pd + u * 2.6, pd + u * 4.5 + w, pd + u * Z.rng.uniform(6.5, 9)], 0.065, 0, vij=0.22))
    for ph in (48, 130, 228, 310):
        c = R_ZIL * np.radians(64) * np.array([np.cos(np.radians(ph)), np.sin(np.radians(ph))])
        for j in range(5): k = np.radians(ph + j * 72 + 15); u = np.array([np.cos(k), np.sin(k)]); w = np.array([-u[1], u[0]]); deb.append(Z.deblo([c, c + u * 1.6 + w * 0.7, c + u * 3.4 + w * 2.4], 0.13, 1, vij=0.05, konec=0.3))
    for x in deb: Z.stranske(*x, 1, 2.6)
    return np.vstack([S.tocke(), Z.tocke()])


def razd_zile(Z, P):
    """(pokritost 0–1, vrsta, polmer) najbližje žile v smeri točk P."""
    d, j = cKDTree(Z[:, :3]).query(e(P) * R_ZIL, distance_upper_bound=0.4, workers=-1); ok = np.isfinite(d); j = np.minimum(j, len(Z) - 1); r = Z[j, 3]
    return np.where(ok, np.clip(1 - d / np.maximum(r, NAJOZJA), 0, 1), 0), Z[j, 4], r


# ------------------------------------------------------------- slikanje
def osnova_bel(th, s8, s30):
    """Barva beločnice (ista na beločnici in na konceh kit, da se kita vanjo izgubi); tanka za narastišči mišic: sivomodra."""
    return mix(np.array([0.935, 0.905, 0.865]) * (1 + 0.04 * (s8 - 0.5) + 0.05 * (s30 - 0.5))[:, None], (0.86, 0.87, 0.90), 0.35 * gl(55, 72, th) * gl(95, 78, th))


def slikaj(P, Nn, tk, dl, M, U, lo, k, foto):
    n = len(P); C = np.zeros((n, 3)); h = np.zeros(n); R = np.full(n, 0.45); s2 = sum3(SUM, P, 0.35, 3); s8 = sum3(SUM, P, 1.6, 3); s30 = sum3(SUM, P, 6.0, 2)
    bt = np.isin(tk, ["beločnica", "zakotje", "mišica", "živec", "konec", "šarenica", "ciliarnik", "mrežnica", "papila", "rez", "rez-prozorno"]); d = {}
    if bt.any():
        dd = deli_telesa(P[bt], M); kl = ["stena", "sarenica", "zivec", "obroc"] + list(M) + ["troh"]; A = np.stack([dd[x] for x in kl]); arg = A.argmin(0)
        d["ime"] = np.full(n, "", object); d["ime"][bt] = np.array(kl, object)[arg]
    ime = d.get("ime", np.full(n, "", object))
    # mišice: lega vzdolž poti (kita), smer vlaken
    mis = np.isin(ime, list(M)); ft = np.zeros(n); vl = P / [1, 1, 12.0]; kon = np.full(n, 9.0); rob_ = np.ones(n)  # vl: koordinate vlaken (prečno mm, vzdolž / 16)
    for x in M:
        m = ime == x
        if not m.any(): continue
        D, s, u, v, i = M[x].sdf(P[m], vse=True); ft[m] = gl(M[x].s_kita - 1.3, M[x].s_kita + 1.5, s + 1.6 * (sum3(SUM, np.c_[u / 0.5, v, s / 9], 1.0, 2) - 0.5)); kon[m] = M[x].L - s; rob_[m] = 1 - np.abs(u) / M[x].a[i]; vl[m] = np.c_[u * (0.45 * M[x].a.max() / M[x].a[i] + 0.55), v, s / 16 + 7 * list(M).index(x)]  # vlakna se s kito pahljačasto razširijo
        ft[m] = np.maximum(ft[m], 0.9 * gl(3.4, 1.0, s + 0.6 * (s2[m] - 0.5)))  # kitni izvor ob obroču oziroma na kosti
    kon[(ime == "stena") & (tk == "mišica")] = 0.0; ft[(ime == "stena") & (tk == "mišica")] = 1.0  # obrobni trikotniki kite, kjer je beločnica že bližja
    ft[ime == "obroc"] = 1.0; ft[ime == "troh"] = 1.0
    zs, zrho, zT, zi_ = zivec_koord(P); zun, jed, sub = r_zivca(zs); qz_ = P - ZIVEC[np.clip(zi_, 0, len(ZIVEC) - 1)]
    vz_z = np.c_[qz_ @ N_REZ, dot(qz_, np.cross(zT, N_REZ)), zs / 14]  # vlakna živca
    ob = ime == "obroc"; qo = P[ob] - A_VRH; po = np.arctan2(qo @ EY, qo @ EX); vl[ob] = np.c_[np.hypot(qo @ EX, qo @ EY), qo @ OS_ORB, np.cos(po) * 0.25] + np.c_[np.zeros((ob.sum(), 2)), np.sin(po) * 3]
    vlak = lambda X, mm, okt=2: np.clip((sum3(SUM, X / [mm, mm, 1.0], 1.0, okt) - 0.5) * 3.2, -1, 1)
    # ---- beločnica (zunanja ploskev zrkla)
    m = (tk == "beločnica") | (tk == "zakotje")
    if m.any():
        th, ph = koti(P[m]); b = osnova_bel(th, s8[m], s30[m])
        b = mix(b, (0.80, 0.81, 0.83), 0.45 * gl(TH_LIM + 1.8, TH_LIM, th)); zak = (zunaj(P[m]) < -0.3) & (P[m][:, 2] > 0); b = mix(b, mix(mix(np.tile([0.82, 0.81, 0.78], (m.sum(), 1)), (0.60, 0.47, 0.37), gl(TH_ZAK, 31.6, th)), (0.27, 0.17, 0.11), gl(32.0, 33.6, th)), zak * 1.0)  # zakotje: trabekli, proti korenu šarenice temneje
        st = (dl[m] == "stik") & (P[m][:, 2] > 0); b[st] = np.array([0.40, 0.385, 0.375])  # rob roženice v beločnici: siv kot limbus, skozi roženico ne sveti
        b = mix(b, (0.95, 0.88, 0.80), 0.25 * gl(120, 170, th))  # limbus, zadaj rahlo rumenkasta
        iz = np.linalg.norm(P[m] - D_IZSTOP, axis=1); lc = (dl[m] == "stik") & (P[m][:, 2] < 0)  # zapora za izstopom živca: sitasta plošča z drobnimi luknjicami
        por = celice(P[m], 0.17); cr = mix(np.tile([0.90, 0.84, 0.76], (m.sum(), 1)), (0.66, 0.53, 0.46), 0.8 * gl(0.17, 0.07, por[:, 0])); b = mix(b, cr, lc * gl(1.15, 0.95, iz))
        w, vr, r = razd_zile(zile_belocnice(), P[m]); w = gl(0.0, 0.5, w) * np.interp(r, [0.02, 0.06, 0.13], [0.22, 0.6, 0.8]) * (~zak) * (~st)
        b = mix(b, np.where(vr[:, None] > 0, [0.50, 0.30, 0.42], [0.76, 0.30, 0.27]), 0.8 * w * (~lc))
        C[m] = b; h[m] = 0.003 * (s2[m] - 0.5) + 0.004 * (s8[m] - 0.5) + 0.002 * w; R[m] = 0.45
    # ---- mišice, obroč, škripec
    m = tk == "mišica"
    if m.any():
        pr = vlak(vl[m], 0.17); pk = vlak(vl[m] * [1, 1, 0.55] + 5, 0.62)
        tr_ = np.array([0.60, 0.255, 0.215]) * (1 + 0.08 * pr + 0.05 * pk + 0.05 * (s30[m] - 0.5))[:, None]; tr_ = mix(tr_, (0.80, 0.55, 0.49), 0.20 * gl(0.16, 0.0, np.abs(pk - 0.15)) + 0.16 * np.clip(pr, 0, 1))  # bled perimizij med snopi
        ki = np.array([0.84, 0.845, 0.855]) * (1 + 0.09 * pr + 0.03 * (s8[m] - 0.5))[:, None]; ki = mix(ki, (0.74, 0.77, 0.82), 0.35 * np.clip(-pr, 0, 1)); ki = mix(ki, (0.88, 0.70, 0.66), 0.5 * gl(1.0, 0.0, ft[m]))
        sp = ime[m] == "obliquus-superior"; ki[sp] = mix(ki[sp] * [0.90, 0.92, 0.95], (0.60, 0.66, 0.74), 0.55 * gl(0.0, -0.45, pr[sp]))  # kita poševne: sedenasta, z razločnimi snopi, da se od zgoraj loči od beločnice
        hr = ime[m] == "troh"; ki[hr] = mix(ki[hr], (0.84, 0.88, 0.92), 0.6)  # hrustanec škripca: modrikast
        ob = ime[m] == "obroc"; ki[ob] = mix(ki[ob], (0.86, 0.84, 0.80), 0.4)
        f = ft[m]; b = mix(tr_, ki, f); pp = np.clip(kon[m] - 1.2 + 1.1 * pr + 1.6 * (s2[m] - 0.5), 0, 9)  # pramena segajo različno daleč
        pros = np.maximum(gl(3.0, 0.2, pp), gl(0.30, 0.0, rob_[m] + 0.05 * pr) * gl(9.0, 5.0, kon[m])) * f * np.where(ime[m] == "obliquus-superior", gl(0.0, 1.0, 1.0 - 0.75 * gl(0.4, 1.6, kon[m])), 1.0); b = mix(b, osnova_bel(koti(P[m])[0], s8[m], s30[m]), pros)  # kita se proti narastišču in robovoma prosojno izgubi v beločnici
        if (kon[m] < 9).any():  # sprednje ciliarne žile tečejo čez kito naprej na beločnico
            w, vr, r = razd_zile(zile_belocnice(), P[m]); w = gl(0.0, 0.5, w) * np.interp(r, [0.02, 0.06, 0.13], [0.22, 0.6, 0.8]) * gl(7.5, 3.5, kon[m]) * f * (P[m][:, 2] > 0); b = mix(b, np.where(vr[:, None] > 0, [0.50, 0.30, 0.42], [0.76, 0.30, 0.27]), 0.75 * w)
        C[m] = b; h[m] = (0.005 * pr + 0.004 * pk) * (1 - f) + 0.005 * pr * f * gl(0.8, 3.0, pp) * (ime[m] != "troh"); R[m] = 0.50 - 0.06 * f
    # ---- vidni živec (dura)
    m = tk == "živec"
    if m.any():
        pr = vlak(vz_z[m], 0.2)
        b = np.array([0.89, 0.86, 0.81]) * (1 + 0.05 * pr + 0.05 * (s8[m] - 0.5))[:, None]; th_ = koti(P[m])[0]; b = mix(b, mix(osnova_bel(th_, s8[m], s30[m]), (0.95, 0.88, 0.80), 0.25 * gl(120, 170, th_)), gl(1.0, 0.1, zunaj(P[m]))); vv = np.abs(sum3(SUM, P[m] * np.array([1, 1, 0.35]) + 7, 1.0, 3) - 0.5); w = gl(0.02, 0.005, vv) * gl(0.45, 0.6, s30[m])
        b = mix(b, (0.76, 0.30, 0.28), 0.6 * w); C[m] = b; h[m] = 0.008 * pr; R[m] = 0.48
    # ---- šarenica: sprednja ploskev iz fotografije, zadnja pigmentni epitelij
    m = tk == "šarenica"
    if m.any():
        r = np.hypot(P[m, 0], P[m, 1]); ph = np.arctan2(P[m, 1], P[m, 0]); spr = Nn[m, 2] > 0.25
        rf = foto["rp"] + (foto["ri"] - foto["rp"]) * np.clip((r - R_PUP) / (R_LIM - 0.2 - R_PUP), 0, 1.05); uvx = foto["c"][0] + rf * np.cos(ph); uvy = foto["c"][1] - rf * np.sin(ph)
        I = foto["img"]; H_, W_ = I.shape[:2]; c = I[np.clip((uvy * H_).astype(int), 0, H_ - 1), np.clip((uvx * W_).astype(int), 0, W_ - 1)] / 255.0
        c = mix(c, (0.16, 0.10, 0.07), 0.8 * gl(R_PUP + 0.12, R_PUP, r)); b = np.where(spr[:, None], c, [0.075, 0.046, 0.036]); b = mix(b, (0.30, 0.18, 0.12), gl(5.2, 5.8, r) * spr)
        C[m] = b; h[m] = np.where(spr, 0.06 * (c.mean(1) - 0.4), 0.02 * (s2[m] - 0.5)); R[m] = 0.5
    # ---- notranjost: ciliarnik, mrežnica, papila
    m = tk == "ciliarnik"
    if m.any():
        th, ph = koti(P[m]); od = odrastki(th, ph); b = np.array([0.37, 0.212, 0.135]) * (1 + 0.14 * (s8[m] - 0.5))[:, None]
        zar = sum3(SUM, np.c_[np.cos(ph) * 9, np.sin(ph) * 9, th * 0.03], 0.42, 3) - 0.5; zar2 = sum3(SUM, np.c_[np.cos(ph) * 9 + 4, np.sin(ph) * 9, th * 0.02], 0.13, 2) - 0.5  # žarki pars plana (proti ori serrati)
        rav = gl(42.5, 45.5, th); b *= (1 + rav * (1.5 * zar + 0.9 * zar2 + 0.10 * np.cos(72 * ph)))[:, None]; b = mix(b, (0.150, 0.080, 0.056), 1 - rav)  # pars plana temno rjava, žlebovi pars plicata skoraj črni
        b = mix(b, (0.50, 0.33, 0.25), 0.85 * np.clip(od / 0.8, 0, 1)); b = mix(b, (0.155, 0.082, 0.055), 0.75 * gl(1.5, 0.0, ora(ph) - th))  # grebeni odrastkov svetlejši, temen rob ob nazobčani ori serrati
        b = mix(b, (0.50, 0.42, 0.36), gl(34.6, 33.0, th))
        C[m] = b; h[m] = 0.02 * (s2[m] - 0.5); R[m] = 0.36
    m = (tk == "mrežnica") | (tk == "papila")
    if m.any():
        th, ph = koti(P[m]); af = kot_do(P[m], D_FOV) * 0.1955; ap = kot_do(P[m], D_PAP) * 0.1955
        b = np.array([0.745, 0.285, 0.17]) * (1 + 0.10 * (s8[m] - 0.5) + 0.10 * (s30[m] - 0.5))[:, None]; tig = np.abs(sum3(SUM, P[m] * 0.8 + 3, 1.1, 2) - 0.5); b = mix(b, (0.66, 0.25, 0.15), 0.10 * gl(0.07, 0.0, tig))  # žilnica skozi mrežnico
        b = mix(b, (0.76, 0.36, 0.22), 0.45 * gl(100, 64, th)); b = mix(b, (0.84, 0.52, 0.36), 0.35 * gl(1.4, 0.0, th - ora(ph)))
        b = mix(b, (0.60, 0.215, 0.10), 0.75 * gl(2.7, 0.7, af)); b = mix(b, (0.80, 0.47, 0.13), 0.55 * gl(1.35, 0.7, af) * gl(0.25, 0.6, af)); b = mix(b, (0.36, 0.12, 0.055), 0.9 * gl(0.62, 0.20, af)); b = mix(b, (0.95, 0.74, 0.46), 0.5 * gl(0.09, 0.0, af))  # rumena pega, temnejša fovea, odsev
        pap = gl(R_PAP + 0.03, R_PAP - 0.06, ap); pc = mix(np.tile([0.95, 0.70, 0.50], (m.sum(), 1)), (0.99, 0.95, 0.86), gl(0.46, 0.36, ap)); pc = mix(pc, (0.80, 0.56, 0.42), 0.35 * gl(0.08, 0.0, np.abs(ap - 0.44)))  # rožnat živčni rob, bled izkop z ostrim robom
        b = mix(b, (0.97, 0.84, 0.66), 0.8 * gl(R_PAP + 0.16, R_PAP + 0.08, ap)); b = mix(b, (0.42, 0.20, 0.13), 0.65 * gl(0.09, 0.0, np.abs(ap - R_PAP - 0.17))); b = mix(b, pc, pap)  # bel obroček beločnice, pigmentni rob papile
        w, vr, r = razd_zile(zile_mreznice(), P[m]); zb = np.where(vr[:, None] > 0, [0.33, 0.045, 0.06], [0.62, 0.075, 0.05]); zb = mix(zb, (0.93, 0.50, 0.36), 0.45 * (w > 0.6) * (vr == 0) * gl(0.6, 0.9, w))
        b = mix(b, zb, gl(0.0, 0.5, w) * np.interp(r, [0.025, 0.07], [0.5, 0.95])); C[m] = b; h[m] = 0.010 * gl(0.0, 0.5, w) - 0.012 * pap * gl(0.46, 0.3, ap) - 0.03 * np.exp(-(af / 0.45) ** 2); R[m] = 0.6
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
        C[m] = b; h[m] = np.where(zi, 0.02 * fas, np.where(x == "troh", 0.002, 0.01) * (cm[:, 1] - cm[:, 0])); R[m] = 0.6
    # ---- rezna ploskev
    m = (tk == "rez") | (tk == "rez-prozorno")
    if m.any():
        Pm = P[m]; x = ime[m]; b = np.zeros((m.sum(), 3)); hh = np.zeros(m.sum()); lens = dl[m] == "leca"
        st = (x == "stena") & ~lens; O = zunaj(Pm); ts, tu, trr, T, th, ph, ap, af = plasti(Pm); g = -O; zr = zrho[m]; zsm = zs[m]; zz = zun[m]; jj = jed[m]; ss = sub[m]
        lam = np.sin(g * 2 * np.pi / 0.055 + (s2[m] - 0.5) * 6)
        rozc = np.array([0.36, 0.48, 0.57]) * (0.98 + 0.02 * lam)[:, None]; rozc = mix(rozc, (0.62, 0.76, 0.85), np.maximum(gl(0.24, 0.05, g), gl(T - 0.20, T - 0.04, g))); rozc = mix(rozc, (0.95, 0.98, 1.0), np.maximum(gl(0.07, 0.035, g), 0.8 * gl(T - 0.05, T - 0.02, g))); rozc = mix(rozc, (0.80, 0.84, 0.86), 0.7 * gl(TH_LIM - 3.0, TH_LIM, th))  # prozorna stroma (prosojno tkivo rez-prozorno), svetla epitelij in endotelij, proti limbusu mlečna
        bel = np.array([0.95, 0.93, 0.885]) * (0.96 + 0.04 * lam + 0.03 * (s8[m] - 0.5))[:, None]
        zil = np.array([0.30, 0.12, 0.10]) * (1 + 0.3 * (s8[m] - 0.5))[:, None]; lum = celice(Pm, 0.07); zil = mix(zil, (0.62, 0.16, 0.14), 0.7 * gl(0.45, 0.2, lum[:, 0])); zil = mix(zil, (0.68, 0.22, 0.18), gl(ts + tu - 0.03, ts + tu, g) * (th > ora(ph)))
        cs = sum3(SUM, np.c_[(g - ts) * 1.0, np.sin(ph) * 3, th * 0.035], 0.16, 2) - 0.5; cm_ = np.array([0.66, 0.36, 0.30]) * (1 + 0.9 * cs + 0.10 * (s8[m] - 0.5))[:, None]; cm_ = mix(cm_, (0.86, 0.66, 0.58), 0.55 * gl(0.10, 0.22, cs)); cm_ = mix(cm_, (0.42, 0.24, 0.19), gl(ts + tu * 0.55, ts + tu * 0.8, g)); cm_ = mix(cm_, (0.16, 0.08, 0.06), gl(ts + tu - 0.12 - odrastki(th, ph), ts + tu - 0.06 - odrastki(th, ph) * 0.5, g))
        # ciliarnik: gladka mišica z vzdolžnimi snopi, znotraj žilna stroma in temen pigmentni epitelij
        uv = np.where(((th > 34.3) & (th < ora(ph)))[:, None], cm_, zil); uv = np.where((th <= 34.3)[:, None], [0.62, 0.52, 0.44], uv)
        fr = np.clip((g - ts - tu) / np.maximum(trr, 1e-3), 0, 1); mr = np.array([0.88, 0.64, 0.60]) * (1 + 0.03 * (s2[m] - 0.5))[:, None]
        for c0, c1, col in ((0.0, 0.08, (0.14, 0.06, 0.04)), (0.18, 0.36, (0.72, 0.46, 0.55)), (0.48, 0.62, (0.76, 0.52, 0.60)), (0.70, 0.80, (0.80, 0.58, 0.64))): mr = mix(mr, col, 0.8 * gl(c0, c0 + 0.02, fr) * gl(c1, c1 - 0.02, fr))
        noter = th < ora(ph)  # pred oro serrato mrežnice ni: rob rezane ploskve je pigmentni epitelij ciliarnika
        lay = np.where(th < meja_roz(g / T), 0, np.where(g < ts, 1, np.where((g < ts + tu + 0.01) | noter, 2, 3))); bw = np.select([(lay == 0)[:, None], (lay == 1)[:, None], (lay == 2)[:, None]], [rozc, bel, uv], mr)
        kan = (np.abs(zsm + 1.3) < 1.5) & (zr < jj + np.where(g > ts * 0.35, 0, 0.25)); lam_cr = (zsm > -0.5) & (zsm < -0.05)
        jedro = np.array([0.92, 0.86, 0.72]) * (1 + 0.03 * (s8[m] - 0.5))[:, None]; pz = vlak(vz_z[m], 0.24, 1); jedro = mix(jedro, (0.80, 0.72, 0.64), 0.45 * np.clip(-pz, 0, 1))
        jedro = mix(jedro, (0.82, 0.76, 0.72), gl(-0.3, -0.8, zsm)); por = celice(Pm, 0.09); jedro = mix(jedro, np.where((por[:, 1] - por[:, 0] < 0.03)[:, None], [0.96, 0.95, 0.92], [0.80, 0.74, 0.66]), 0.8 * lam_cr)
        sgn = np.sign((np.cross(zT[m], N_REZ) * (Pm - ZIVEC[np.clip(zivec_koord(Pm)[3], 0, len(ZIVEC) - 1)])).sum(1))
        ot = gl(10.5, 9.0, zsm) * gl(-2.4, -2.0, zsm); art = (np.abs(zr - 0.13) < 0.075) & (sgn < 0); ven = (np.abs(zr - 0.15) < 0.09) & (sgn > 0)  # arterija nazalno, vena temporalno (Retina Reference; Gray)
        jedro = mix(jedro, (0.72, 0.12, 0.10), ot * art); jedro = mix(jedro, (0.26, 0.20, 0.46), ot * ven)
        nz = np.where(zr < jj, 0, np.where(zr < jj + 0.04, 1, np.where(zr < jj + ss, 2, np.where(zr < jj + ss + 0.04, 1, 3))))
        zc = np.select([(nz == 0)[:, None], (nz == 1)[:, None], (nz == 2)[:, None]], [jedro, np.tile([0.80, 0.56, 0.54], (len(zr), 1)), np.tile([0.80, 0.85, 0.89], (len(zr), 1))], np.tile([0.92, 0.90, 0.86], (len(zr), 1)) * (0.96 + 0.04 * lam)[:, None])
        b = np.where(st[:, None], np.where(kan[:, None], jedro, bw), b)
        zv = (x == "zivec") & ~lens; b[zv] = zc[zv]
        # šarenica
        ir = (x == "sarenica") & ~lens; r = np.hypot(Pm[:, 0], Pm[:, 1]); zb = _iz(r); hz = Pm[:, 2] - zb; ih = _ih(np.clip(r, 1.75, 6.6))
        ic = np.array([0.47, 0.31, 0.205]) * (1 + 0.30 * (s2[m] - 0.5) + 0.2 * (s8[m] - 0.5))[:, None]; zl = celice(Pm, 0.17); ic = mix(ic, (0.33, 0.16, 0.12), 0.7 * gl(0.24, 0.12, zl[:, 0]) * gl(2.6, 3.0, r))  # vezivna stroma z žilicami
        ic = mix(ic, (0.26, 0.155, 0.095), gl(ih - 0.10, ih - 0.03, hz)); ic = mix(ic, (0.70, 0.40, 0.34), 0.85 * gl(2.65, 2.4, r) * gl(0.09, 0.13, hz) * gl(0.27, 0.21, hz)); ic = mix(ic, (0.60, 0.33, 0.27), 0.6 * gl(2.6, 3.0, r) * gl(0.085, 0.10, hz) * gl(0.15, 0.125, hz)); ic = mix(ic, (0.045, 0.028, 0.024), np.maximum(gl(0.095, 0.075, hz), gl(R_PUP + 0.10, R_PUP + 0.05, r)))  # sprednja mejna plast, mišica zapiralka ob zenici in razpiralka zadaj, črn zadnji epitelij, ki ovije rob zenice
        b[ir] = ic[ir]
        # mišice v rezu
        ms = np.isin(x, list(M) + ["obroc", "troh"]) & ~lens; pm_ = vlak(vl[m], 0.2, 1); pk_ = vlak(vl[m] * [1, 1, 0.4] + 5, 0.5, 1)
        mc = np.array([0.63, 0.265, 0.225]) * (1 + 0.12 * pm_ + 0.1 * (s8[m] - 0.5))[:, None]; mc = mix(mc, (0.82, 0.58, 0.52), 0.22 * gl(0.16, 0.0, np.abs(pk_ - 0.1)) + 0.14 * np.clip(pm_, 0, 1)); kc = np.array([0.83, 0.82, 0.80]) * (0.97 + 0.07 * pm_)[:, None]
        mc = mix(mc, kc, ft[m]); b[ms] = mc[ms]; dst = stena(Pm)[0]; meja = np.where(ms & (kon[m] < 9), gl(0.05, 0.0, np.abs(dst - 0.02)), 0); b = mix(b, (0.74, 0.66, 0.62), 0.45 * meja * gl(0.05, 0.4, kon[m]))  # tanka episklera med kito in beločnico
        # leča
        rl = np.hypot(Pm[:, 0], Pm[:, 1]); Lf = leca(Pm); jl = ((rl / 4.55) ** 2 + ((Pm[:, 2] - LECA_ZE + 0.4) / 2.0) ** 2); lc = np.array([0.80, 0.815, 0.74]) * (1 + 0.045 * np.sin(np.sqrt(jl) * 80) * gl(1.0, 0.7, jl))[:, None]
        lc = mix(lc, (0.86, 0.81, 0.60), gl(0.95, 0.25, jl)); lc = mix(lc, (0.85, 0.74, 0.44), 0.75 * gl(0.62, 0.0, jl)); lc = mix(lc, (0.96, 0.96, 0.92), 0.8 * gl(-0.05, -0.02, Lf)); b[lens] = lc[lens]  # bistra skorja, zvezen prehod v rumenkasto jedro, tanka svetla kapsula
        C[m] = b; hh = 0.004 * pm_ * ms + 0.001 * lam * st; h[m] = hh; R[m] = 0.62
    m = tk == "rez-steklovina"
    if m.any():
        pr = sum3(SUM, P[m] * [1, 1, 0.12], 0.5, 2); b = np.array([0.72, 0.86, 0.95]) * (1 + 0.04 * (pr - 0.5) + 0.03 * (s30[m] - 0.5))[:, None]
        cl = np.hypot(*(P[m][:, :2] - D_PAP[:2] * 11 * np.clip((7.0 - P[m][:, 2]) / 18, 0, 1)[:, None]).T); b = mix(b, (0.90, 0.94, 0.95), 0.6 * gl(1.0, 0.6, cl)); C[m] = b; h[m] = 0; R[m] = 0.2
    return np.clip(C, 0, 1), h, np.clip(R, 0.08, 1)


from mere import _IZ as _iz, _IH as _ih


def senca(U, lo, k, P, Nn, lid):
    """Senca okolice iz polja telesa (kratki vzorci vzdolž normale); spodnja polovica brez pokrova."""
    o = np.ones(len(P)); fi = P @ N_REZ - D_REZ
    for r, w in ((0.25, 0.25), (0.6, 0.3), (1.3, 0.3), (2.6, 0.25)):
        X = P + Nn * r; u = vz(U, lo, k, X); u = np.where(lid, u, np.maximum(u, X @ N_REZ - D_REZ)); o -= w * np.clip(1 - u / r, 0, 1) ** 1.4
    return np.clip(o, 0.25, 1)


def ploscina(tx): return sum(np.linalg.norm(np.cross(q["V"][q["F"][:, 1]] - q["V"][q["F"][:, 0]], q["V"][q["F"][:, 2]] - q["V"][q["F"][:, 0]]), axis=1).sum() / 2 for q in tx)


def main(m, naprava, izhod):
    global NAJOZJA; NAJOZJA = NAST[naprava]["zila"]; nst = NAST[naprava]; W = nst["tex"]; d = pickle.load(open(f"{m}/mreza-{naprava}.pkl", "rb")); M = pickle.load(open(f"{m}/misice.pkl", "rb")); z = np.load(f"{m}/polja.npz"); U, lo, k = z["U"], z["lo"], float(z["K"])
    T = zberi(d); zlozi(T, W); tx = [t for t in T if osnova(t["tk"]) not in BREZ]
    o = np.cumsum([0] + [len(t["V"]) for t in tx]); V = np.vstack([t["V"] for t in tx]); Nn = np.vstack([t["N"] for t in tx]); px = np.vstack([t["px"] for t in tx]); F = np.vstack([t["F"] + o[i] for i, t in enumerate(tx)])
    tkF = np.concatenate([np.full(len(t["F"]), osnova(t["tk"]), object) for t in tx]); dlF = np.concatenate([t["del_"] for t in tx]); pod = np.isin(tkF, ["podloga", "stik"]); dlF = np.where(tkF == "stik", "stik", dlF); tkF[pod] = np.where(dlF[pod] == "vidni-zivec", "živec", "beločnica"); lidF = np.concatenate([np.full(len(t["F"]), t["tk"].endswith("-p")) for t in tx])
    fid = np.full((W, W), -1, np.int64); bar = np.zeros((W, W, 2)); rastr(px, F, W, W, fid, bar); y, x = np.nonzero(fid >= 0); t = fid[y, x]; b1, b2 = bar[y, x].T; b0 = 1 - b1 - b2
    ip = lambda A: A[F[t, 0]] * b0[:, None] + A[F[t, 1]] * b1[:, None] + A[F[t, 2]] * b2[:, None]; P = ip(V); n_ = e(ip(Nn)); print("pik", len(P))
    fimg = np.asarray(Image.open(FOTO).convert("RGB")).astype(np.float32); foto = dict(img=fimg, c=(0.4989, 0.5036), ri=0.192, rp=0.052)
    C, h, R = slikaj(P, n_, tkF[t], dlF[t], M, U, lo, k, foto)
    for skup in (["rez", "rez-prozorno"], ["ciliarnik"], ["mrežnica", "papila"], ["beločnica"]):  # meje plasti in tanke žile: 4 vzorci na piko (brez stopnic in pikčastih žil)
        mr = np.flatnonzero(np.isin(tkF[t], skup)); ra = e(np.cross(n_[mr], [0.31, 0.2, 0.93])); rb = np.cross(n_[mr], ra); pr_ = 0.5 / np.sqrt(len(mr) / ploscina([q for q in tx if osnova(q["tk"]) in skup]))
        C[mr] = 0.25 * sum(slikaj(P[mr] + (ra * i + rb * j) * pr_, n_[mr], tkF[t][mr], dlF[t][mr], M, U, lo, k, foto)[0] for i in (-0.55, 0.55) for j in (-0.55, 0.55))
    # normale iz višin (v ravnini karte)
    H = np.full((W, W), np.nan); H[y, x] = h; hx = np.nan_to_num(0.5 * (np.roll(H, -1, 1) - np.roll(H, 1, 1))[y, x]); hy = np.nan_to_num(0.5 * (np.roll(H, -1, 0) - np.roll(H, 1, 0))[y, x])
    gost = W * 0.0 + np.sqrt(len(P)) / max(np.sqrt(sum(np.linalg.norm(np.cross(tt["V"][tt["F"][:, 1]] - tt["V"][tt["F"][:, 0]], tt["V"][tt["F"][:, 2]] - tt["V"][tt["F"][:, 0]]), axis=1).sum() / 2 for tt in tx)), 1e-6)
    nm = e(np.c_[-np.clip(hx * gost * 6, -0.7, 0.7), np.clip(hy * gost * 6, -0.7, 0.7), np.ones(len(P))])
    ao = np.where(np.isin(tkF[t], ["rez", "rez-prozorno", "rez-steklovina", "konec"]) | pod[t], 1.0, senca(U, lo, k, P, n_, lidF[t])); bl = (tkF[t] == "beločnica") & ~pod[t]; ao[bl] = 1 - 0.1 * (1 - ao[bl])  # beločnica: šibka zapečena senca mišic, da ob skritih mišicah ne ostane odtis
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
        dls = tt["del_"].astype(str); bt = osnova(tt["tk"]); av = senca(U, lo, k, tt["V"], tt["N"], np.full(len(tt["V"]), tt["tk"].endswith("-p"))) if bt not in ("rez", "rez-prozorno", "rez-steklovina", "konec", "podloga", "stik") else np.ones(len(tt["V"])); av = 1 - 0.1 * (1 - av) if bt == "beločnica" else av
        for D_ in np.unique(dls):
            Fd = tt["F"][dls == D_]; u, kk = np.unique(Fd, return_inverse=True); zun_ = bt in ("beločnica", "mišica", "živec", "roženica", "konec", "podloga", "stik")
            voz.setdefault((D_, tt["tk"]), []).append((tt["V"][u], tt["N"][u], tt["px"][u] / W, av[u], np.full(len(u), 1.0 if zun_ else 0.0), kk.reshape(-1, 3)))
    zapisi(voz, webp, izhod)


FOTO = __import__("os").path.join(__import__("os").path.dirname(__file__), "..", "..", "..", "public", "3d", "modeli", "organi-3d", "oko-foto.webp")

if __name__ == "__main__": main(*sys.argv[1:4])
