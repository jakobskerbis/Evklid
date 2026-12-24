"""Možgani 2: barva, drobni relief in hrapavost po točkah površine (mm MNI). Skorja: roza-bež krone, temnejše brazde in
drobne žilice; rez: barva iz posnetka 7T 0,1 mm (siva snov roza-siva, bela snov kremasta) z drobnim reliefom."""
import os, numpy as np
from scipy.ndimage import gaussian_filter as gf, grey_closing
from orodja import *
from sumi import sum3, SUM
from telo import vir_kabla, kabel_koord, DOLZINA, CORD
from popravki import mamilarno, VODOVOD
from baza import dodano, vohalni, nalozi_vohalne, konec_zivca, obris, prekat, stik, elipsoid, HIPOFIZA, ZIVEC
from deli import PRETIN_G as PRETIN, VDOLB, pretin, _razdalja

KONEC = ZIVEC[-1]
# obris tretjega prekata v ravnini (y, z); četrti prekat in vodovod: popravki.VODOVOD
TRETJI = np.array([(-23, -5), (-17, -4.5), (-10, -9.5), (-6.5, -14.5), (-2, -16.5), (1.5, -18.2), (5.4, -18.5), (5.6, -12), (4.9, -6), (2.2, -4.5), (0.2, 0), (-2, 6), (-6, 11), (-11, 14), (-17, 12.5), (-22, 9), (-25, 4), (-25, -1)], float)

mix = lambda C, B, w: C + (np.asarray(B, float) - C) * np.broadcast_to(np.clip(w, 0, 1), (len(C),))[:, None]
# (del): raven bele in sive snovi na posnetku (uint8, ×5)
RAVNI = dict(mali=(104, 182), deblo=(62, 172), zuljevo=(125, 178), forniks=(125, 178), talamus=(105, 205), hipotalamus=(85, 190), hipofiza=(85, 190), cesarika=(85, 190), krizisce=(80, 200))
KOMISURE = ["zuljevo", "forniks"]
REZNJI = ["celni", "temenski", "senceni", "zatilni", "limbicni", "otok"]
BELA, SIVA = np.array([0.93, 0.875, 0.795]), np.array([0.70, 0.485, 0.425])


def od_roba(m, P, d=0.7):
    """Točke ob robu reza premakni proti notranjosti (delni volumen ob tekočini bi dal svetel rob)."""
    p = np.load(f"{m}/polja-a.npz"); T = np.load(f"{m}/telo200b.npy", mmap_mode="r"); lo = np.maximum(((P.min(0) - p["o"]) / 0.2).astype(int) - 9, 0); hi = np.minimum(((P.max(0) - p["o"]) / 0.2).astype(int) + 10, T.shape[::-1]); U = Raster(gf(T[lo[2] : hi[2], lo[1] : hi[1], lo[0] : hi[0]].astype(np.float32), 2.0), p["o"] + 0.2 * lo, 0.2)
    u = U(P); g = U.grad(P, 0.2); g[:, 0] = 0; return P + e(g) * (d * gl(0.97, 0.55, u))[:, None]


def od_prekata(P):
    """Spodnji rob forniksa: barva iz notranjosti snopa (ob robu je na posnetku temna reža in žilni pletež)."""
    f = lambda yz: -prekat(yz); q = np.flatnonzero((P[:, 1] > -26) & (P[:, 1] < 6) & (P[:, 2] > -5) & (P[:, 2] < 21) & (np.abs(P[:, 0]) < 2)); q = q[-stik(P[q, 1:]) < -1]; d = f(P[q, 1:]); q, d = q[d < 1.7], d[d < 1.7]; P = P.copy()
    if len(q): yz = P[q, 1:]; g = np.stack([f(yz + v) - f(yz - v) for v in ([0.3, 0], [0, 0.3])], 1); P[q, 1:] += e(g) * (1.7 - d)[:, None]
    return P


def rez_barva(m, P, dl):
    P0 = P; P = od_roba(m, P); P[:, 0] += VDOLB * pretin(P0[:, 1:]); P = od_prekata(P)
    M = np.load(f"{m}/pas100.npy", mmap_mode="r"); q = np.load(f"{m}/pas100-meta.npz"); o = q["A"][:, 3] + [0.1 * int(q["i0"]), 0, 0]; Q, s = vir_kabla(P); lo = np.maximum(((Q.min(0) - o) / 0.1).astype(int) - 12, 0); hi = np.minimum(((Q.max(0) - o) / 0.1).astype(int) + 13, M.shape[::-1])
    D = np.asarray(M[lo[2] : hi[2], lo[1] : hi[1], lo[0] : hi[0]]); f = Raster(D, o + 0.1 * lo, 0.1); I = f(Q) * 0.6 + 0.2 * (f(Q + [0.12, 0, 0]) + f(Q - [0.12, 0, 0]))  # drobna debelina rezine: manj šuma
    g = Raster(gf(D.astype(np.float32), [5, 5, 2]).astype(np.float32), f.o, 0.1)(Q); g2 = Raster(gf(D.astype(np.float32), [22, 22, 4]).astype(np.float32), f.o, 0.1)(Q); a = np.array([RAVNI.get(x, (105, 200))[0] for x in dl], float); b = np.array([RAVNI.get(x, (105, 200))[1] for x in dl], float)
    # mali možgani: občutljivost tuljave pada proti robu posode, zato je raven sive snovi krajevna (glajena, polmer ≈ 4 mm)
    k = dl == "mali"
    if k.any(): Dg = D[:, :, D.shape[2] // 2 - 6 : D.shape[2] // 2 + 7].mean(2).astype(np.float32); s_ = lambda A: gf(A, 45, mode="nearest"); m0 = Dg > 88; G1 = s_(Dg * m0) / (s_(m0.astype(np.float32)) + 1e-3); m1 = m0 & (Dg > G1); Sg = s_(Dg * m1) / (s_(m1.astype(np.float32)) + 1e-3); q2 = Raster(np.repeat(Sg[:, :, None], D.shape[2], 2), f.o, 0.1)(Q); b[k] = np.clip(q2, 110, 215)[k]; a[k] = 0.60 * b[k]; b[k] *= 1.16
    t = np.clip((I - a) / (b - a), -0.15, 1.15); t = np.where(np.isin(dl, ["talamus"]), np.maximum(t, 0.35), t); votel = gl(0.47, 0.36, I / np.maximum(b, 1)) * (dl == "mali"); prtn = gl(-0.35, 0.35, _razdalja(PRETIN, P0[:, 1:])) * np.isin(dl, KOMISURE); r = np.clip((I - g) / (b - a), -0.4, 0.4); t = t * (1 - prtn) + np.clip(0.30 + 0.34 * t, 0, 0.6) * prtn; fx = (dl == "forniks") & (prtn < 0.5) & (P0[:, 2] > -4); t = np.where(fx, 0.45 * t - 0.02, t); C = BELA + (SIVA - BELA) * np.clip(t + 0.45 * r, -0.1, 1.15)[:, None]  # forniks je snop bele snovi
    s8 = sum3(SUM, P, 1.6, 3); C *= (1 + 0.05 * (s8 - 0.5))[:, None]; pot = gl(62, 42, I) * gl(0.5, 0.0, s) * ~np.isin(dl, KOMISURE); C = mix(C, (0.72, 0.625, 0.615), 0.72 * prtn); C = mix(C, (0.52, 0.31, 0.27), 0.65 * pot); C = mix(C, (0.60, 0.40, 0.35), votel); zleb = np.exp(-((_razdalja(PRETIN, P0[:, 1:]) / 0.3) ** 2)) * np.isin(dl, KOMISURE); C = mix(C, (0.60, 0.42, 0.36), 0.55 * zleb); tanek = np.isin(dl, KOMISURE) & (I < 90); C[tanek] = mix(C[tanek], (0.86, 0.76, 0.68), 1.0)
    # dodana telesa (popravki.py): na posnetku je tam tekočina ali kalcinirana češerika, zato enakomerna barva tkiva
    d = dodano(P0); k = I < 95; sum_ = (1 + 0.07 * (sum3(SUM, P, 0.8, 3) - 0.5))[:, None]
    for ime, b, vse in (("stena", (0.80, 0.64, 0.57), 0), ("krizisce", (0.91, 0.85, 0.77), 0), ("pecelj", (0.80, 0.61, 0.54), 1), ("hipofiza", (0.75, 0.52, 0.455), 1), ("ceserika", (0.74, 0.54, 0.47), 1)):
        w = (d[ime] < 0.25) & (k | bool(vse)); B = np.tile(np.array(b), (len(P), 1))
        if ime in ("hipofiza", "ceserika"): z1, z2, z3 = sum3(SUM, P0, 0.45, 3) - 0.5, sum3(SUM, P0, 1.3, 3) - 0.5, sum3(SUM, P0, 3.5, 3) - 0.5; B *= (1 + 0.16 * z1 + 0.22 * z2 + 0.14 * z3)[:, None]
        if ime == "hipofiza":  # prednji reženj rdečkast in zrnat, zadnji svetlejši z vlakni, med njima ozka špranja; na robu ovojnica
            q = P0[:, 1] - HIPOFIZA[0][1] + 1.7 - 0.10 * (P0[:, 2] - HIPOFIZA[0][2]) ** 2 + 0.9 * z3; B = mix(B, np.array([0.86, 0.73, 0.65]) * (1 + 0.08 * z1[:, None]), gl(0.35, -0.35, q)); B = mix(B, (0.56, 0.35, 0.31), 0.55 * np.exp(-((q / 0.16) ** 2))); B = mix(B, (0.83, 0.70, 0.63), 0.8 * gl(-0.45, -0.10, elipsoid(P0, *HIPOFIZA)))
        if ime == "ceserika": B = mix(B, (0.90, 0.85, 0.77), 0.8 * gl(0.17, 0.27, z2 + 0.4 * z1)); B = mix(B, (0.55, 0.37, 0.33), 0.5 * gl(0.14, 0.26, -z2)); B = mix(B, (0.82, 0.67, 0.60), 0.8 * gl(-0.5, -0.1, d[ime]))  # drobna apnena zrna, režnjiči, ovojnica
        C[w] = (B * sum_)[w]; pot = np.where(w, 0, pot); r = np.where(w, 0, r); t = np.where(w, 0.5, t)
    # zapolnjena slepa jamica med mostom in srednjimi možgani (popravki.zapri): na posnetku so tam žile in ovojnice, zato enakomerna barva
    w = (dl == "deblo") & (P0[:, 1] > -25.5) & (P0[:, 1] < -15.5) & (P0[:, 2] > -25) & (P0[:, 2] < -14.5)
    if w.any():
        T0 = np.load(f"{m}/telo200.npy", mmap_mode="r"); q = np.load(f"{m}/polja-a.npz"); lo = [int((v - c) / 0.2) for v, c in zip((-3, -30, -30), q["o"])]; T0 = Raster(gf(np.asarray(T0[lo[2] : lo[2] + 100, lo[1] : lo[1] + 100, lo[0] : lo[0] + 30]).astype(np.float32), 2.5), q["o"] + 0.2 * np.array(lo), 0.2); u = np.zeros(len(P)); u[w] = gl(0.93, 0.80, T0(P0[w])); C = C + (np.array([0.845, 0.715, 0.62]) * (1 + 0.08 * (s8[:, None] - 0.5)) - C) * u[:, None]; pot = pot * (1 - u); r = r * (1 - u)
    return C, 0.05 * (1 - np.clip(t, 0, 1)) - 0.10 * pot + 0.05 * -r - 0.12 * zleb, I


def konec(c, P):
    """Prečni rez hrbtenjače na koncu: siva snov v obliki metulja, bela snov okoli nje (c se spremeni na mestu)."""
    s, x, n = kabel_koord(P); q = s > DOLZINA - 0.25
    if not q.any(): return
    x, n = np.abs(x[q]) / CORD[0], n[q] / CORD[1]; se = lambda a, b, r: np.hypot(x - np.clip(((x - a[0]) * (b[0] - a[0]) + (n - a[1]) * (b[1] - a[1])) / ((b[0] - a[0]) ** 2 + (b[1] - a[1]) ** 2), 0, 1) * (b[0] - a[0]) - a[0], n - np.clip(((x - a[0]) * (b[0] - a[0]) + (n - a[1]) * (b[1] - a[1])) / ((b[0] - a[0]) ** 2 + (b[1] - a[1]) ** 2), 0, 1) * (b[1] - a[1]) - a[1]) - r
    d = np.minimum(np.minimum(se((0, 0.02), (0.28, 0.05), 0.10), se((0.28, 0.05), (0.36, 0.42), 0.15)), se((0.28, 0.05), (0.42, -0.62), 0.09)); c[q] = mix(np.tile(BELA, (q.sum(), 1)), SIVA, gl(0.04, -0.04, d))


def baza(m, P, tk, dl, C, h, R, ao, r, s1):
    """Dodana telesa na spodnji strani: raven rez živca s svetlejšimi snopi in ovojnico, hipofiza z rdečkastim prednjim in
    svetlejšim zadnjim režnjem, vohalni progi z betičema (barva in senca ob njih). Žilice čez nje ne tečejo."""
    q = np.flatnonzero((np.abs(P[:, 0]) < 16) & (P[:, 1] > 6) & (P[:, 1] < 52) & (P[:, 2] < -14) & np.isin(tk, ["skorja", "deblo", "medmozgani"])); d = vohalni(P[q], nalozi_vohalne(m)); w = gl(0.42, 0.18, d) * gl(12.5, 15.5, P[q, 1]); C[q] *= (1 - 0.45 * gl(1.6, 0.3, d) * gl(14, 17, P[q, 1]) * (1 - w))[:, None]; b = np.array([0.90, 0.815, 0.715]) - np.array([0.02, 0.05, 0.05]) * gl(36, 40, P[q, 1])[:, None]; C[q] += (b * r[q, None] - C[q]) * (0.96 * w)[:, None]; h[q] *= 1 - w; R[q] += (0.45 - R[q]) * w; ao[q] *= 1 - 0.25 * gl(1.4, 0.3, d) * (1 - w)
    q = np.flatnonzero((dl == "krizisce") & (tk != "rez")); k = gl(-0.45, -0.20, konec_zivca(P[q])) * (P[q, 1] > 12); rob = np.hypot(*(lambda K: (np.abs(P[q, 0]) - K[0], (P[q, 1] - K[1]) * 0.45 - (P[q, 2] - K[2]) * 0.89))(KONEC)); c = np.array([0.955, 0.905, 0.80]) * (0.94 + 0.12 * s1[q])[:, None]; c = mix(c, (0.70, 0.52, 0.45), 0.85 * gl(1.75, 2.05, rob)); C[q] += (c - C[q]) * k[:, None]
    q = np.flatnonzero((dl == "hipofiza") & (tk != "rez")); z = P[q, 2]; y = P[q, 1] - HIPOFIZA[0][1] + 0.022 * P[q, 0] ** 2; zl = gl(-26.6, -28.2, z); c = mix(np.tile([0.83, 0.62, 0.54], (len(q), 1)), (0.765, 0.515, 0.445), zl); c = mix(c, (0.85, 0.68, 0.59), 0.7 * zl * gl(1.15, 0.75, np.hypot(P[q, 0] / 4.6, (y + 4.6) / 3.0))); C[q] = c * (r[q] * (0.95 + 0.10 * s1[q]))[:, None]


def slikaj(m, P, N, tk, dl, leva, B, naprava):
    n = len(P); C = np.zeros((n, 3)); h = np.zeros(n); R = np.full(n, 0.5); ao = np.ones(n); s1 = sum3(SUM, P, 0.5, 3); s3 = sum3(SUM, P, 2.2, 3); s12 = sum3(SUM, P, 12.0, 3); vz_ = np.load(f"{m}/polja-a.npz"); I = Raster(np.load(f"{m}/i200.npy", mmap_mode="r"), vz_["o"], float(vz_["h"]))
    kr, br = gl(0.52, 0.36, B[:, 1]), gl(0.58, 0.86, B[:, 1]); g0 = gl(0.55, 0.80, B[:, 0])  # krona vijuge, brazda, ozka špranja
    q = (tk == "skorja") | (tk == "rez") & np.isin(dl, REZNJI); kr = np.where(tk == "rez", 0.5, kr); br = np.where(tk == "rez", 0, br)  # rez po razpoki, kjer se polobli dotikata: pialna ploskev
    if q.any():
        c = np.tile([0.80, 0.585, 0.525], (q.sum(), 1)); c = mix(c, (0.87, 0.695, 0.63), 0.75 * kr[q]); c = mix(c, (0.61, 0.385, 0.34), 0.75 * br[q]); c = mix(c, (0.40, 0.205, 0.18), 0.6 * br[q] * g0[q]); c *= (1 + 0.10 * (s3[q] - 0.5) + 0.12 * (s12[q] - 0.5) + 0.05 * (s1[q] - 0.5))[:, None]; C[q] = c; h[q] = 0.03 * (s1[q] - 0.5); R[q] = 0.46 + 0.10 * (s3[q] - 0.5)
    q = tk == "mali"
    if q.any():
        # žlebovi med lističi (foliji.py): ozka temna črta in relief, ki ga redka mreža ne nosi
        z = np.load(f"{m}/foliji.npz"); f = np.clip(Raster(z["f"], z["o"], float(z["h"]))(P[q]) / 255.0, 0, 1)
        c = np.tile([0.76, 0.525, 0.46], (q.sum(), 1)); c = mix(c, (0.83, 0.63, 0.56), 0.6 * kr[q]); c = mix(c, (0.44, 0.21, 0.185), np.maximum(0.62 * f, 0.8 * np.maximum(br[q], g0[q]))); c *= (1 + 0.10 * (s3[q] - 0.5) + 0.10 * (s12[q] - 0.5))[:, None]; C[q] = c; h[q] = -0.28 * f; R[q] = 0.5; ao[q] = 1 - 0.40 * f
    q = tk == "deblo"
    if q.any():
        Q, s = vir_kabla(P[q]); a = I(Q - 0.8 * N[q]); mst = gl(-49, -45, P[q][:, 2]) * gl(-17, -21, P[q][:, 2]) * gl(-34, -28, P[q][:, 1]); vl = sum3(SUM, P[q] * [1, 1, 0.12], 0.5, 3) * (1 - mst) + sum3(SUM, P[q] * [0.10, 1, 1] + [0, 0, 0.012] * P[q][:, :1] ** 2, 0.8, 3) * mst  # vlakna: na mostu prečno, drugod po dolžini
        c = np.tile([0.83, 0.66, 0.585], (q.sum(), 1)); c = mix(c, (0.88, 0.755, 0.68), 0.6 * gl(100, 70, a)); c = mix(c, (0.74, 0.55, 0.48), 0.5 * gl(100, 150, a) * gl(1, 0, s)); c = mix(c, (0.52, 0.31, 0.27), 0.75 * br[q]); c *= (1 + (0.08 + 0.10 * mst) * (vl - 0.5) + 0.10 * (s3[q] - 0.5))[:, None]; konec(c, P[q]); C[q] = c; h[q] = (0.05 + 0.10 * mst) * (vl - 0.5); R[q] = 0.48
    q = tk == "bela"; br = np.where(q & np.isin(dl, REZNJI), 0, br)  # jedro bele snovi (mreza.py): v notranjosti ni brazd
    if q.any(): c = np.tile([0.90, 0.825, 0.74], (q.sum(), 1)); c = mix(c, (0.58, 0.36, 0.31), 0.75 * br[q]); c *= (1 + 0.08 * (s3[q] - 0.5))[:, None]; C[q] = c; R[q] = 0.45
    q = tk == "medmozgani"
    if q.any():
        a = I(P[q] - 0.6 * N[q]); c = np.tile([0.80, 0.625, 0.56], (q.sum(), 1)); c = mix(c, (0.89, 0.79, 0.70), 0.6 * gl(150, 100, a)); c = mix(c, (0.55, 0.33, 0.29), 0.7 * br[q]); c *= (1 + 0.10 * (s3[q] - 0.5) + 0.05 * (s1[q] - 0.5))[:, None]; C[q] = c; R[q] = 0.45
    q = (tk == "rez") & ~np.isin(dl, REZNJI)
    if q.any(): C[q], h[q], _ = rez_barva(m, P[q], dl[q]); R[q] = 0.55
    bela = np.array([0.915, 0.85, 0.77]); r = (1 + 0.07 * (s3 - 0.5))[:, None]
    q = (tk == "medmozgani") & (P[:, 2] < -12)
    if q.any(): w = np.zeros(n); w[q] = gl(0.6, 0.0, mamilarno(P[q])); C = C + (bela * r - C) * 0.85 * w[:, None]
    # stene prekatov (ependim): hladnejši, temnejši odtenek, da se votlina loči od rezne ploskve (barva je risba, ne posnetek)
    q = (tk != "rez") & (np.abs(P[:, 0]) < 13) & (P[:, 1] > -54) & (P[:, 1] < 8) & (P[:, 2] > -50) & (P[:, 2] < 16)
    if q.any(): w = np.zeros(n); a3, a4 = _razdalja(obris(TRETJI), P[q][:, 1:]), _razdalja(np.array(VODOVOD, float), P[q][:, 1:]); x = np.abs(P[q][:, 0]); w[q] = np.maximum(gl(-0.6, 0.5, a3) * gl(7, 4.5, x), gl(-0.8, 0.4, a4) * gl(12.5, 9, x)); C = C + (np.array([0.45, 0.46, 0.55]) * r - C) * 0.54 * w[:, None]; R = R - 0.10 * w
    if os.path.exists(f"{m}/zile.npz") and not os.environ.get("BREZ_ZIL"): import zile; zile.narisi(m, P, tk, leva, C, h, R, naprava)
    baza(m, P, tk, dl, C, h, R, ao, r[:, 0], s1); return np.clip(C, 0, 1), h, np.clip(R, 0.08, 1), ao
