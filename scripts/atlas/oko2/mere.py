"""Oko 2 (lastna gradnja), korak 1: anatomija levega očesa odraslega kot predznačene razdalje (milimetri).
Osi kot v glTF: X = bolnikova leva (za levo oko lateralno, temporalno), Y = gor, Z = naprej (vidna os); izhodišče = središče zrkla.
Vse mere so iz strokovne literature (vir v oko.json): zrklo Bekerman in sod. 2014 (J Ophthalmol 2014:503645), roženica in leča
Atchison & Smith (Optics of the Human Eye; Le Grand), debelina beločnice Vurgese in sod. 2012 (PLoS ONE 7:e29692), žilnica in
mrežnica OCT (Margolis & Spaide 2009; Chan in sod. 2006), narastišča mišic Tillauxova spirala (Apt 1980; Souza-Dias), mišice in
vidni živec standardni anatomski učbeniki (Gray's Anatomy, 42. izd.; Snell & Lemp, Clinical Anatomy of the Eye)."""
import numpy as np
from scipy.interpolate import CubicSpline, PchipInterpolator
from scipy.ndimage import gaussian_filter1d as g1
from scipy.spatial import cKDTree

e = lambda v: np.asarray(v, float) / (np.linalg.norm(v, axis=-1, keepdims=True) + 1e-12)
dot = lambda a, b: (a * b).sum(-1)

# ---------------------------------------------------------------- zrklo
EL = np.array([11.95, 11.7, 11.2])  # polosi zunanje beločnice: prečno 23,9, navpično 23,4 mm (Bekerman 2014), zadaj 11,2
SZ = 1.0545  # sprednja polovica je polnejša (polos 11,8 mm ≈ krogla polmera 12 mm), da se spredaj ne zoži v stožec
R_ROZ, R_LIM = 7.8, 5.85  # sprednja ukrivljenost roženice, polmer limbusa (premer 11,7 mm)
Z_LIM = EL[2] * SZ * np.sqrt(1 - (R_LIM / EL[:2].mean()) ** 2)
ZC = Z_LIM - np.sqrt(R_ROZ**2 - R_LIM**2)  # središče sfere roženice; vrh roženice ZC + 7,8 ≈ 12,9 (os 24,2 mm)
TH_LIM = np.degrees(np.arctan2(R_LIM, Z_LIM / SZ))  # ≈ 30,7° (kot v koordinatah plasti, gl. koti)
TH_LIM_P = np.degrees(np.arctan2(R_LIM, Z_LIM))  # pravi kot limbusa od osi
TH_ZAK = TH_LIM - 0.3  # notranji rob roženice (Schwalbejeva črta) leži pod zunanjim limbusom; za njim je zakotje s trabekli
meja_roz = lambda f: TH_LIM + 0.4 + (TH_ZAK - TH_LIM - 0.4) * np.clip(f, 0, 1)  # meja roženica–beločnica po deležu debeline stene (0 zunaj, 1 znotraj)
DZ = Z_LIM - 9.85  # leča, šarenica in sprednja meja steklovine so vezane na limbus

# debeline plasti po kotu od sprednjega pola (stopinje); beločnica Vurgese 2012, žilnica/mrežnica OCT
TH = np.array([0, 30.7, 32.5, 34.0, 35.5, 37.5, 40, 43, 47, 54, 62, 70, 80, 95, 125, 155, 180])
TS = np.array([0.55, 0.72, 0.74, 0.70, 0.66, 0.6, 0.55, 0.5, 0.48, 0.45, 0.43, 0.33, 0.38, 0.42, 0.62, 0.9, 0.98])  # beločnica (spredaj roženica)
TU = np.array([0, 0, 0.12, 0.5, 0.95, 1.0, 0.82, 0.55, 0.42, 0.36, 0.13, 0.15, 0.18, 0.22, 0.27, 0.3, 0.28])  # trabekel → ciliarnik → žilnica
TR = np.array([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.1, 0.12, 0.14, 0.18, 0.22, 0.25, 0.25])  # mrežnica od ora serrata
TH_ORA = 62.0
ora = lambda ph: 61.0 + 1.9 * np.abs(np.sin(15 * ph)) ** 0.7  # ora serrata: 30 zalivov z naprej štrlečimi zobci (stopinje)
R_PUP = 1.75  # zenica 3,5 mm

# papila 3 mm nazalno (−X) od zadnjega pola, rumena pega 1,5 mm temporalno in nekoliko niže
D_PAP = e([-np.tan(np.radians(15.3)), np.tan(np.radians(1.8)), -1.0])
D_FOV = e([np.tan(np.radians(7.6)), -np.tan(np.radians(1.8)), -1.0])
R_PAP = 0.88  # polmer papile (1,76 mm)


def smin(a, b, k):
    h = np.maximum(k - np.abs(a - b), 0) / k; return np.minimum(a, b) - h * h * k * 0.25


def smax(a, b, k): return -smin(-a, -b, k)


def elipsoid(P):
    P = np.asarray(P, float); L = np.where(P[..., 2:] > 0, EL * [1, 1, SZ], EL); k0 = np.linalg.norm(P / L, axis=-1); k1 = np.linalg.norm(P / L**2, axis=-1); return k0 * (k0 - 1) / (k1 + 1e-12)


def zunaj(P):
    """Zunanja ploskev zrkla: beločnica in bolj ukrivljena roženica, v limbusu plitev žleb (sulcus sclerae)."""
    q = (np.hypot(P[..., 0], P[..., 1]) - R_LIM) ** 2 + (P[..., 2] - Z_LIM) ** 2
    return smin(elipsoid(P), np.linalg.norm(P - [0, 0, ZC], axis=-1) - R_ROZ, 0.35) + 0.17 * np.exp(-q / 0.65**2)


def koti(P):
    """Kot od sprednjega pola in smer; spredaj v koordinatah plasti (z / SZ), da debeline plasti sledijo polnejši beločnici."""
    z = P[..., 2]; th = np.degrees(np.arctan2(np.hypot(P[..., 0], P[..., 1]), np.where(z > 0, z / SZ, z))); ph = np.arctan2(P[..., 1], P[..., 0]); return th, ph


def kot_do(P, d):
    return np.degrees(np.arccos(np.clip(dot(e(P), d), -1, 1)))


def odrastki(th, ph):
    """Ciliarni odrastki: 72 radialnih gub pars plicata (višina do 0,95 mm)."""
    H = np.interp(th, [36.6, 37.4, 39.0, 41, 43.5], [0, 0.55, 0.95, 0.5, 0])
    g = (0.5 + 0.5 * np.cos(72 * ph)) ** 2.4; g2 = 0.35 * (0.5 + 0.5 * np.cos(72 * ph + np.pi)) ** 6  # vmesne nižje gube
    return H * np.maximum(g, g2)


def plasti(P):
    """Debeline (beločnica/roženica, uvea, mrežnica) in skupna debelina stene T v točkah P; uvea vsebuje ciliarne odrastke."""
    th, ph = koti(P); ts = np.interp(th, TH, TS); tc = 0.55 + 0.17 * np.clip(th / TH_LIM, 0, 1) ** 2; ts = np.where(th < TH_LIM, tc, ts)
    tu = np.interp(th, TH, TU) + odrastki(th, ph); tr = np.interp(th, TH, TR)
    af = kot_do(P, D_FOV) * 0.1955  # mm po ploskvi (≈ 11,2 mm polmer)
    tr = tr * (1 - 0.42 * np.exp(-(af / 0.55) ** 2)) + 0.05 * np.exp(-((af - 1.25) / 0.6) ** 2) * (th > 140)  # jamica in debelejši rob makule
    ap = kot_do(P, D_PAP) * 0.1955
    cup = 0.09 * np.exp(-((ap - 0.66) / 0.2) ** 2) - 0.55 * np.exp(-(ap / 0.36) ** 4)  # rob papile rahlo dvignjen, osrednji izkop (C/D ≈ 0,4)
    return ts, tu, tr, ts + tu + tr + cup, th, ph, ap, af


def stena(P):
    """Stena zrkla (lupina med zunanjo in notranjo ploskvijo); vrne tudi globino."""
    O = zunaj(P); ts, tu, tr, T, *_ = plasti(P); return np.maximum(O, -(O + T)), O, T


# ---------------------------------------------------------------- šarenica, leča, steklovina
Z_LECA = 9.1 + DZ  # sprednji pol leče (globina sprednjega prekata 3,4 mm z roženico)
LECA_A = np.array([0, 0, Z_LECA - 10.0]); LECA_P = np.array([0, 0, Z_LECA - 4.0 + 6.0])  # R 10 in 6 mm, debelina 4 mm


R_EKV = 0.8  # polmer zaobljenega ekvatorja leče
_da = LECA_P[2] - LECA_A[2]; _xe = (_da**2 + (10 - R_EKV) ** 2 - (6 - R_EKV) ** 2) / (2 * _da)
LECA_H = float(np.sqrt((10 - R_EKV) ** 2 - _xe**2)); LECA_ZE = float(LECA_A[2] + _xe)  # krog središč zaobljenega roba: polmer 3,75 mm → premer leče 9,1 mm


def leca(P):
    """Leča: krogelni kapici R 10 in 6 mm, ekvator zaobljen (polmer 0,8 mm) – natančna razdalja do zmanjšane leče minus polmer."""
    r = np.hypot(P[..., 0], P[..., 1]); z = P[..., 2]; za, zp = z - LECA_A[2], z - LECA_P[2]; da, dp = np.hypot(r, za), np.hypot(r, zp); d = np.maximum(da - 10, dp - 6)
    pa = (za > 0) & (r * (10 - R_EKV) <= LECA_H * da); pp = (zp < 0) & (r * (6 - R_EKV) <= LECA_H * dp); zun = d > -R_EKV
    return np.where(zun & ~((pa & (da - 10 >= dp - 6)) | (pp & (dp - 6 > da - 10))), np.hypot(r - LECA_H, z - LECA_ZE) - R_EKV, d)


def leca_spredaj(r): return LECA_A[2] + np.sqrt(np.maximum(100 - r * r, 0))


_IR = np.array([1.75, 2.5, 3.2, 4.0, 5.0, 5.9, 6.6])
_IZ = CubicSpline(_IR, [leca_spredaj(1.75) + 0.06, leca_spredaj(2.5) + 0.075, leca_spredaj(3.2) + 0.12, leca_spredaj(4.0) + 0.25, 8.32 + DZ, 8.12 + DZ, 8.0 + DZ], bc_type="natural")
_IH = PchipInterpolator([1.75, 2.0, 2.4, 3.2, 4.2, 5.2, 5.9, 6.6], [0.36, 0.42, 0.5, 0.6, 0.48, 0.4, 0.32, 0.32])


def sarenica(P):
    """Šarenica: zadnja ploskev tik nad lečo (0,06 mm), debelina 0,36 mm ob zenici, 0,6 mm na kolareti, 0,3 mm v korenu."""
    r = np.hypot(P[..., 0], P[..., 1]); rc = np.clip(r, 1.75, 6.6); zb = _IZ(rc); zf = zb + _IH(rc)
    return np.maximum(np.maximum(zb - P[..., 2], P[..., 2] - zf), np.maximum(R_PUP - r, r - 6.6))


def steklovina(P, O=None, T=None):
    if O is None: _, O, T = stena(P)
    r = np.hypot(P[..., 0], P[..., 1])
    return smax(smax(O + T, -(leca(P) - 0.08), 0.3), P[..., 2] - 6.95 - DZ + 0.25 * np.clip((r - 4.0) / 4, 0, 1) ** 2, 0.5)


# ---------------------------------------------------------------- ravnina prereza: skozi vrh roženice, papilo in foveo (vodoravni prerez)
def _ravnina():
    a = np.array([0, 0, ZC + R_ROZ]); b = D_PAP * 11.0; c = D_FOV * 11.0; n = e(np.cross(b - a, c - a))
    n = n if n[1] > 0 else -n; return n, float(n @ a)


N_REZ, D_REZ = _ravnina()
na_rez = lambda P: np.asarray(P, float) - np.outer(np.asarray(P, float).reshape(-1, 3) @ N_REZ - D_REZ, N_REZ).reshape(np.shape(P))

# ---------------------------------------------------------------- vrh očnice, vidni živec, kitni obroč
A_VRH = na_rez(np.array([-8.6, 0.0, -30.0]))  # središče kitnega obroča (anulus Zinni)
OS_ORB = e(-A_VRH)  # os očnice (od vrha proti zrklu)
EY = e(np.array([0, 1.0, 0]) - OS_ORB * OS_ORB[1]); EX = np.cross(EY, OS_ORB)  # EX: lateralno (+X) na ravnini obroča
if EX[0] < 0: EX = -EX
DOL_OBROC, D_KRN = 1.7, 2.4  # kitni obroč mm vzdolž osi; krn živca za obročem (v vidnem kanalu)


def _pot_zivca():
    """Os vidnega živca od notranjosti stene skozi beločnico do vrha očnice: rahla esasta krivina v ravnini prereza."""
    n = D_PAP; R0 = np.linalg.norm(D_PAP * 11.3)
    # zunanja točka izstopa
    t = np.linspace(9, 14, 4001); O = zunaj(np.outer(t, n)); Rz = t[np.argmin(np.abs(O))]; Dz = n * Rz
    a, b = Dz + n * 3.0, A_VRH + OS_ORB * 3.0; k = [Dz - n * 1.6, Dz, a, (a + b) / 2 + EX * 0.9, b, A_VRH, A_VRH - OS_ORB * 4.0]  # en sam položen lok lateralno (zaloga dolžine)
    k = np.array([na_rez(p) for p in k]); s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(k, axis=0), axis=1))]
    t = np.arange(0, s[-1], 0.05); P = CubicSpline(s, k, bc_type="natural")(t); return P, Dz, R0


ZIVEC, D_IZSTOP, _ = _pot_zivca()
S_ZIVEC = np.r_[0, np.cumsum(np.linalg.norm(np.diff(ZIVEC, axis=0), axis=1))]
S_IZSTOP = S_ZIVEC[np.argmin(np.linalg.norm(ZIVEC - D_IZSTOP, axis=1))]  # dolžina poti do zunanje ploskve beločnice
_KD_Z = cKDTree(ZIVEC)


def zivec_koord(P):
    """(s od zunanje ploskve beločnice [mm, < 0 v steni], oddaljenost od osi, smer osi)."""
    d, i = _KD_Z.query(np.asarray(P).reshape(-1, 3), workers=-1); i = np.clip(i, 1, len(ZIVEC) - 2); T = e(ZIVEC[i + 1] - ZIVEC[i - 1]); q = P.reshape(-1, 3) - ZIVEC[i]
    s = S_ZIVEC[i] + dot(q, T) - S_IZSTOP; rho = np.linalg.norm(q - T * dot(q, T)[:, None], axis=1); return s, rho, T, i


def r_zivca(s):
    """Polmeri živca: zunanja dura, mehka ovojnica (pia) okoli vlaken, subarahnoidni prostor (Hayreh; Karim 2004)."""
    zun = np.interp(s, [-3, 0, 1.0, 3.5, 10, 18, 40], [2.5, 2.5, 2.45, 2.3, 2.2, 2.15, 2.15])
    jedro = np.interp(s, [-3, -1.4, -0.45, 0.0, 0.6, 2.0, 40], [0.86, 0.86, 0.92, 1.0, 1.25, 1.45, 1.42])
    sub = np.interp(s, [0, 0.4, 2.5, 12, 40], [0.0, 0.4, 0.5, 0.36, 0.3])
    return zun, jedro, sub


def zivec(P):
    s, rho, _, i = zivec_koord(P); zun, _, _ = r_zivca(s); d = rho - zun
    d = np.maximum(d, -(s + 0.35))  # začne se v steni zrkla (pokrito z njo)
    return d.reshape(np.shape(P)[:-1])


def obroc(P):
    """Kitni obroč: tanek zaobljen vlaknat obroč okoli živca (1,1 × 1,7 mm), lateralno malo širši (okulomotorna odprtina)."""
    q = np.asarray(P) - A_VRH; a = dot(q, OS_ORB); x = dot(q, EX); y = dot(q, EY); rho = np.hypot(x, y); ps = np.arctan2(y, x)
    sr = 2.75 + 0.2 * np.clip(np.cos(ps), 0, 1) ** 2; qx, qz = np.abs(rho - sr) - 0.35, np.abs(a - DOL_OBROC / 2) - DOL_OBROC / 2 + 0.2
    return np.hypot(np.maximum(qx, 0), np.maximum(qz, 0)) + np.minimum(np.maximum(qx, qz), 0) - 0.2


def vrh_odrez(P): return -dot(np.asarray(P) - A_VRH, OS_ORB) - D_KRN  # > 0 za krnom živca (odrezano)


# ---------------------------------------------------------------- mišice
def tocka_na_zrklu(smer):
    t = np.linspace(9, 14, 5001); O = zunaj(np.outer(t, smer)); return smer * t[np.argmin(np.abs(O))]


def meridian(m, th):
    """Točke zunanje ploskve vzdolž meridiana (m: enotski vektor v XY) pri kotih th (stopinje)."""
    th = np.radians(np.atleast_1d(th)); d = np.c_[np.sin(th)[:, None] * np.asarray(m)[None, :2], np.cos(th)]
    return np.array([tocka_na_zrklu(x) for x in d])


def narastisce(m, mm):
    """Točka na zunanji ploskvi mm za limbusom vzdolž meridiana m (po ločni dolžini)."""
    th = np.linspace(TH_LIM_P, 110, 1200); P = meridian(m, th); s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))]
    return P[np.searchsorted(s, mm)], th[np.searchsorted(s, mm)]


def grad(f, P, h=0.05):
    P = np.asarray(P, float).reshape(-1, 3); g = np.zeros_like(P)
    for c in range(3):
        d = np.zeros(3); d[c] = h; g[:, c] = (f(P + d) - f(P - d)) / (2 * h)
    return e(g)


# Mišice: (ime, meridian v XY, razdalja narastišča od limbusa, širina kite, dolžina kite, največja debelina trebuha, nagib narastišča)
RECTI = [("rectus-superior", (0, 1), 7.7, 10.6, 5.8, 2.9, 1.6), ("rectus-inferior", (0, -1), 6.5, 9.8, 5.5, 3.2, 1.2),
         ("rectus-medialis", (-1, 0), 5.5, 10.3, 3.7, 3.7, 0.0), ("rectus-lateralis", (1, 0), 6.9, 9.2, 8.8, 3.1, 0.0)]
IZVOR = {"rectus-superior": (0.35, 2.85), "rectus-inferior": (0.1, -2.85), "rectus-medialis": (-2.8, 0.1), "rectus-lateralis": (3.05, 0.0)}  # (x, y) na obroču


class Misica:
    """Ploščat trak vzdolž poti: prerez je lok (ukrivljen po zrklu, kjer leži na njem) z zaobljenima robovoma."""

    def __init__(self, ime, P, a, b, n_prosto, s_kita, konec=None, ovire=None, rez_zacetek=True):
        self.ime = ime; P = np.asarray(P, float); self.konec = konec  # konec: (nagib, ukrivljenost) narastišča
        s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))]; L = s[-1]; t = np.arange(0, L + 1e-9, 0.08)
        P = np.stack([np.interp(t, s, P[:, c]) for c in range(3)], 1); self.a = g1(a(t / L), 6, mode="nearest"); self.b = g1(b(t / L), 14, mode="nearest"); self.kita_mm = s_kita
        fix = np.zeros(len(t), bool); fix[:3] = True; fix[-2:] = True
        for it in range(40):  # oblikuj okoli zrkla: trak leži na beločnici (in na drugih mišicah, kjer gre pod njimi)
            O = zunaj(P) if ovire is None else np.minimum(zunaj(P), ovire(P)); cilj = self.b + np.where(t > L - 1.5, 0.0, 0.05)
            pr = np.clip(cilj - O, 0, None); pr[fix] = 0; P = P + grad(zunaj if ovire is None else (lambda X: np.minimum(zunaj(X), ovire(X))), P) * pr[:, None] * 0.9
            if it % 4 == 3: Q = g1(P, 5.0, axis=0, mode="nearest"); P[~fix] = Q[~fix]
        # kita: iz lege na beločnici se pogrezne vanjo (sredina na ploskvi, konec 0,25 mm pod njo; kita izgine v beločnico ≈ 0,8 mm pred koncem poti) – brez stopnice in roba
        O = zunaj(P); dk = min(s_kita, 4.5); lk = L - dk; w1 = np.clip((t - lk) / (dk * 0.5), 0, 1) * np.clip((1.6 - O) / 1.2, 0, 1); w1 = w1 * w1 * (3 - 2 * w1)
        w2 = np.clip((t - (L - 2.6)) / 2.6, 0, 1) ** 2.5; cilj = self.b * (1 - w1) - w2 * (self.b + 0.25); P = P + np.where(t > lk, w1 * (cilj - O), 0)[:, None] * grad(zunaj, P)
        if ovire is not None:  # čez kito poševne: gladek dvig pravokotno na beločnico (ne po gradientu druge kite, ta bi trak prepognil)
            dv = np.where(t > lk, np.clip(self.b + 0.03 - ovire(P), 0, 0.6), 0); P = P + (g1(dv, 9, mode="nearest") * 1.25 * (1 - w2))[:, None] * grad(zunaj, P)
        self.P = P; s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))]; self.s = s; self.L = s[-1]; self.s_kita = self.L - s_kita
        T = e(np.gradient(P, axis=0)); O = zunaj(P); ng = grad(zunaj, P); w = np.clip((2.5 - (O - self.b)) / 2.0, 0, 1); w = w * w * (3 - 2 * w); w = g1(w, 6, mode="nearest")
        N = e(ng * w[:, None] + n_prosto(P) * (1 - w[:, None])); B = e(np.cross(T, N)); N = np.cross(B, T)
        self.T, self.N, self.B = T, N, B; self.k = w / np.linalg.norm(P, axis=1); self.kd = cKDTree(P); self.rez_zacetek = rez_zacetek
        self.lo = P.min(0) - self.a.max() - 1.5; self.hi = P.max(0) + self.a.max() + 1.5

    def sdf(self, X, vse=False):
        X = np.asarray(X, float).reshape(-1, 3); d, i = self.kd.query(X, workers=-1); q = X - self.P[i]
        s = self.s[i] + dot(q, self.T[i]); u = dot(q, self.B[i]); v = dot(q, self.N[i]); a = self.a[i]; b = np.minimum(self.b[i], a); k = np.maximum(self.k[i], 1e-3)
        kt = np.clip((s - self.s_kita) / 1.5, 0, 1); b = b * (1 - 0.8 * kt * np.clip(np.abs(u) / a, 0, 1) ** 2.5)  # kita se proti stranskima robovoma stanjša (brez dvignjenega roba)
        rho = 1 / k; al = np.clip((a - b) * k, 0, 3.0); px = np.abs(u); py = v + rho; sa, ca = np.sin(al), np.cos(al)
        D = np.where(ca * px > sa * py, np.hypot(px - sa * rho, py - ca * rho), np.abs(np.hypot(px, py) - rho)) - b
        if self.rez_zacetek: D = np.maximum(D, -s)
        se = self.L
        if self.konec is not None:  # ukrivljena in nagnjena črta narastišča (konveksna proti limbusu)
            nag, ukr = self.konec; un = u / max(self.a[-1], 1e-3); se = self.L - ukr * un**2 + nag * un
        D = np.maximum(D, s - se); D = np.where(d > a + 2.5, np.maximum(D, d - a - 1.0), D)
        return (D, s, u, v, i) if vse else D


def _profil(x, y): f = PchipInterpolator(x, y); return lambda t: f(np.clip(t, 0, 1))


def ovij(Z, I, rob=0.0, nad=0.0):
    """Pot traku od Z do narastišča I: ravno do tangentne točke na zrklu, nato po velikem krogu (ravnina skozi središče,
    Z in I) po površini do I. rob: odmik tangente (mm), nad: višina poti nad beločnico na loku."""
    a = e(I); n = e(np.cross(a, Z)); b = np.cross(n, a)  # b: v ravnini, od I proti Z
    al = np.radians(np.arange(0, 150, 0.5)); D = np.outer(np.cos(al), a) + np.outer(np.sin(al), b); S = np.array([tocka_na_zrklu(d) for d in D])
    G = grad(zunaj, S)
    if callable(nad): S = S + G * nad(np.r_[0, np.cumsum(np.linalg.norm(np.diff(S, axis=0), axis=1))])[:, None]; nad = 0  # višina poti po razdalji od narastišča
    S = S + G * nad; q = dot(e(Z - S), G); j = int(np.argmax(q > 0.02 + rob)); j = max(j, 2)
    return np.r_[[Z], S[j::-1]], S[j]


def spoji(k, lok):
    """Gladka pot skozi vozle k, nato ravno do začetka loka lok (ki se začne s k[-1]) in po njem (gostota 0,08 mm)."""
    k = np.asarray(k, float); s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(k, axis=0), axis=1))]
    P = CubicSpline(s, k, bc_type="natural")(np.linspace(0, s[-1], max(int(s[-1] / 0.08), 4))) if len(k) > 2 else np.linspace(k[0], k[-1], max(int(s[-1] / 0.08), 2))
    P = np.r_[P, np.linspace(lok[0], lok[1], max(int(np.linalg.norm(lok[1] - lok[0]) / 0.08), 2))[1:], lok[2:]]
    return P[np.r_[True, np.linalg.norm(np.diff(P, axis=0), axis=1) > 1e-4]]


def zgradi_misice(ovire=None, samo=None):
    M = {}; ovire = ovire or {}
    for ime, m, mm, W, Lk, h, nag in RECTI:
        if samo and ime not in samo: continue
        I, th = narastisce(m, mm - 0.8); x0, y0 = IZVOR[ime]; Z = A_VRH + EX * x0 + EY * y0 + OS_ORB * 0.8
        L0 = np.linalg.norm(Z - I) * 1.03; f0 = Lk / L0  # debelina po razdalji od narastišča: os poti teče že od dotikališča na polovici debeline (brez grbe)
        bd = PchipInterpolator([0, 0.04 * L0, 0.6 * Lk, Lk, Lk + 0.12 * L0, 0.55 * L0, 0.92 * L0, L0 * 1.6], [0.08, 0.13, 0.19, 0.27, h / 2 * 0.66, h / 2, 0.75, 0.4])
        pot, T0 = ovij(Z, I, 0.0, lambda d: g1(bd(d), 6, mode="nearest") * np.clip(d / 3, 0, 1) + 0.05)
        # od obroča najprej vzdolž osi očnice, nato ravno do tangentne točke, nato po zrklu
        k = [Z, Z + OS_ORB * 2.0 + (T0 - Z) * 0.05, Z + (T0 - Z) * 0.55 + e(T0) * 0.3, T0 - (T0 - Z) * 0.12]
        s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(k, axis=0), axis=1))]; t = np.linspace(0, s[-1], 200); P1 = CubicSpline(s, k, bc_type=((1, OS_ORB), (1, e(T0 - Z))))(t)  # parameter = dolžina loka: enotska odvoda
        P = np.r_[P1, pot[1:]]; P = P[np.r_[True, np.linalg.norm(np.diff(P, axis=0), axis=1) > 1e-4]]
        L = np.linalg.norm(np.diff(P, axis=0), axis=1).sum(); fk = Lk / L; fj = 1 - fk
        a = _profil([0, 0.06, 0.3, fj - 0.08, fj, 1 - fk * 0.4, 1], [1.7, 2.3, W * 0.42, W * 0.36, W * 0.32, W * 0.42, W * 0.5])
        b = lambda t, bd=bd, L0=L0: bd(np.clip(1 - t, 0, 1) * L0)
        npr = lambda X: e(np.asarray(X) - (A_VRH + np.outer(dot(np.asarray(X) - A_VRH, OS_ORB), OS_ORB)))
        M[ime] = Misica(ime, P, a, b, npr, Lk, konec=(nag, 1.1), ovire=ovire.get(ime))
        M[ime].meridian = m
    return M


TROH = np.array([-15.0, 12.25, 8.2])  # škripec (trochlea) ob zgornjem notranjem robu očnice; lega je izbrana tako, da odbita kita oklepa ≈ 54° z vidno osjo (učbeniška vrednost)
NAR_SO = np.array([5.2, 9.9, -5.0])  # smer sredine narastišča SO: zgoraj, zadaj lateralno, za ekvatorjem


def zgradi_poseve(M):
    # zgornja poševna: izvor nad obročem, trebuh ob medialni steni, kita skozi škripec, odbita kita (≈ 54° z vidno osjo) pod SR na zadnji zgornji lateralni kvadrant
    O = A_VRH + EY * 2.75 - EX * 2.0 + OS_ORB * 0.6; I = tocka_na_zrklu(e(NAR_SO))
    d1 = e(TROH - O); d2 = e(I - TROH); tan = e(d1 + d2)
    k = [O, O + d1 * 3 + EY * 0.9 - EX * 0.7, O + d1 * 8 + EY * 0.9 - EX * 0.7, TROH - d1 * 9, TROH - d1 * 3.0, TROH - d1 * 1.2 + tan * 0.15, TROH + tan * 1.0, TROH + d2 * 2.4 + tan * 0.6]
    P = spoji(k, ovij(k[-1], I, 0.0, lambda d: np.interp(d, [0, 3, 8, 14], [0.05, 0.12, 0.16, 0.25]))[0]); L = np.linalg.norm(np.diff(P, axis=0), axis=1).sum(); sl = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))]
    sT = sl[np.argmin(np.linalg.norm(P - (TROH + tan * 1.0), axis=1))] / L; q = lambda d: 1 - d / L  # d: mm od narastišča
    a = _profil([0, 0.05, 0.25, sT - 0.2, sT - 0.14, sT + 0.03, q(14), q(9), q(4), 1], [0.7, 1.05, 1.9, 1.5, 0.75, 0.75, 1.35, 2.3, 3.6, 4.6])
    b = _profil([0, 0.05, 0.25, sT - 0.2, sT - 0.14, sT + 0.03, q(14), q(9), q(4), 1], [0.4, 0.8, 1.6, 1.3, 0.75, 0.75, 0.40, 0.24, 0.17, 0.09])
    M["obliquus-superior"] = Misica("obliquus-superior", P, a, b, lambda X: e(np.asarray(X)), L * (1 - (sT - 0.14)), konec=(0, 0.9))  # pod SR: SR se dvigne čezenj (vse_misice)
    M["obliquus-superior"].troh = (TROH + tan * 0.1, tan)
    # spodnja poševna: izvor na dnu očnice spredaj medialno, pod IR, okoli lateralne strani na zadnji spodnji lateralni kvadrant
    O = np.array([-9.6, -13.2, 5.6]); I_d = e([np.sin(np.radians(122)) * np.cos(np.radians(-12)), np.sin(np.radians(122)) * np.sin(np.radians(-12)), np.cos(np.radians(122))]); I = tocka_na_zrklu(I_d)
    k = [O, O + np.array([2.6, -0.8, -1.0])]
    P = spoji(k, ovij(k[-1], I, 0.0, 0.0)[0])
    a = _profil([0, 0.06, 0.3, 0.75, 0.93, 1], [1.5, 2.1, 3.3, 3.3, 3.9, 4.7])
    b = _profil([0, 0.06, 0.3, 0.75, 0.9, 0.96, 1], [0.35, 0.65, 1.25, 1.1, 0.4, 0.22, 0.12])
    ir = M["rectus-inferior"]
    M["obliquus-inferior"] = Misica("obliquus-inferior", P, a, b, lambda X: e(np.asarray(X)), 2.0, konec=(0, 0.6), ovire=lambda X: ir.sdf(X) + 0.25)
    return M


D_PEC = 2.3  # odrez vezi škripca na steni očnice (mm od osi kite)


def troh_sdf(P, os_tr):
    """Škripec: odprt obroč hrustanca (notranji polmer 1,15 mm, 2,8 mm dolg) z zraslo vezjo na steni očnice (odrezana)."""
    c, t = os_tr; q = np.asarray(P) - c; a = dot(q, t); rv = q - np.outer(a.ravel(), t).reshape(q.shape); rho = np.linalg.norm(rv, axis=-1)
    qr, qa = (rho - 1.5) / 0.36, a / 1.35; d = ((np.abs(qr) ** 2.5 + np.abs(qa) ** 2.5) ** 0.4 - 1) * 0.36  # zaobljen obroč (superelipsa)
    w = e(e(c) - t * (e(c) @ t)); w = e(w + np.array([-0.3, 0.2, 0])); x = dot(q, w); y = dot(q, e(np.cross(t, w)))
    pec = (np.sqrt(((x - 2.0) / 0.75) ** 2 + (a / 1.25) ** 2 + (y / 1.35) ** 2) - 1) * 0.75; pec = np.maximum(pec, 1.18 - rho)
    return np.maximum(smin(d, pec, 0.5), x - D_PEC), x - D_PEC


def vse_misice():
    """Preme, nato poševni (spodnja leži pod IR); nazadnje se SR in LR znova oblikujeta čez kiti poševnih (kita SO pod SR, SO in IO pod LR)."""
    M = zgradi_poseve(zgradi_misice()); so, io = M["obliquus-superior"], M["obliquus-inferior"]
    M.update(zgradi_misice({"rectus-superior": lambda X: so.sdf(X) + 0.15, "rectus-lateralis": lambda X: io.sdf(X) + 0.15}, ("rectus-superior", "rectus-lateralis"))); return M
