"""Primerjalno srce (Opus 5.6), korak 2: stene, velike žile, uhlja, trabekule, papilarne mišice, maščoba kot eno polje."""
import sys, numpy as np
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf
from polja import LO, K, N
from orodja import *

e = lambda v: np.asarray(v, float) / np.linalg.norm(v)
rng = np.random.default_rng(56)

# ---- velike žile: (ime, točke osi, notranji polmeri, debelina stene, prosti konec)
ZILE = {
    "aorta": ([(-6, 22, -2), (-13, 33, 4), (-19.5, 44, 8), (-24, 58, 9), (-25, 73, 7), (-20, 87, 1), (-8, 95, -10), (5, 93, -26), (12, 83, -42), (13, 69, -53)], [11, 12.8, 13.2, 13, 12.6, 12.2, 11.2, 10.0, 9.2, 9.0], 1.9),
    "brahiocefalicno-deblo": ([(-20, 87, 1), (-25, 104, 3), (-29, 116, 4), (-33, 124, 4)], [6.5, 5.6, 5.4, 5.4], 1.2),
    "leva-skupna-karotida": ([(-9, 94, -9), (-10, 110, -8), (-12, 125, -6)], [4.4, 3.6, 3.5], 1.25),
    "leva-podkljucnicna-arterija": ([(3, 94, -19), (7, 109, -21), (13, 122, -21)], [5.2, 4.4, 4.2], 1.2),
    "pljucno-deblo": ([(2, 38, 27), (3.5, 48, 24), (7, 60, 16), (9, 70, 4), (12, 75, -8), (22, 77.5, -15), (33, 76.5, -21), (43, 73, -25)], [12.6, 12.8, 12.0, 11.0, 9.8, 8.4, 7.6, 7.0], 1.5),
    "pljucne-arterije": ([(9, 70, 1), (2, 73, -14), (-14, 73.5, -23), (-32, 72.5, -27), (-52, 69, -29), (-65, 65, -30)], [9.0, 8.8, 8.4, 8.2, 7.6, 7.0], 1.4),
    "zgornja-votla-vena": ([(-43.5, 38, -7), (-45, 52, -5), (-45, 70, -2), (-42, 88, 3), (-39, 100, 8)], [8.6, 8.4, 8.2, 8.0, 7.4], 1.25),
    "desna-brahiocefalicna-vena": ([(-40, 97, 7), (-46, 108, 9), (-55, 118, 9)], [6.2, 6.0, 5.8], 1.2),
    "leva-brahiocefalicna-vena": ([(-40, 96, 6), (-29, 102, 15), (-12, 110, 19), (6, 118, 15), (21, 126, 6)], [5.6, 5.0, 4.8, 4.7, 4.6], 1.1),
    "spodnja-votla-vena": ([(-46, -2, -20), (-50, -9, -26), (-50, -22, -31), (-49, -36, -33)], [9.0, 9.6, 9.8, 9.8], 1.1),
    "v-azygos": ([(-44, 82, -2), (-42, 91, -14), (-38, 89, -32), (-35, 76, -47), (-34, 60, -54)], [4.0, 3.6, 3.4, 3.2, 3.0], 1.1),
    "pv-lz": ([(-4, 52, -30), (4, 58, -31), (14, 63, -33), (25, 66, -37)], [7.0, 6.4, 6.0, 6.0], 1.25),
    "pv-ls": ([(0, 43, -39), (8, 45, -45), (17, 46, -50), (28, 47, -54)], [6.8, 6.2, 6.0, 6.0], 1.25),
    "pv-dz": ([(-34, 45, -24), (-43, 50, -23), (-53, 53, -22), (-65, 55, -20)], [7.4, 6.8, 6.2, 6.0], 1.25),
    "pv-ds": ([(-36, 33, -36), (-45, 34, -40), (-54, 34, -43), (-66, 33, -46)], [6.8, 6.4, 6.0, 6.0], 1.25),
}
KOT = {"aorta": 0.5, "pljucno-deblo": -0.1}  # zasuk sinusov in žepkov; v prerezu je zadnji pljučni žepek cel, levi pa prerezan
DOVOD = {"zgornja-votla-vena", "spodnja-votla-vena"}


def zile():
    L = {}; O = {}; osi = {}
    for ime, (P, r, st) in ZILE.items():
        p, q = krivulja(P, r); osi[ime] = np.c_[p, q]
        kon = e(p[-1] - p[-3]); l = prazno(); cev(l, p if ime == "zgornja-votla-vena" else np.r_[p, [p[-1] + kon * 6]], q if ime == "zgornja-votla-vena" else np.r_[q, q[-1]])
        o = prazno(); cev(o, p if ime == "zgornja-votla-vena" else np.r_[p, [p[-1] + kon * 4]], (q if ime == "zgornja-votla-vena" else np.r_[q, q[-1]]) + st)
        if ime != "zgornja-votla-vena":  # raven rez prostega konca
            a = [max(0, int((p[-1][c] - 24 - LO[c]) / K)) for c in range(3)]; b = [min(N[c], int((p[-1][c] + 24 - LO[c]) / K)) for c in range(3)]
            s = tuple(slice(i, j) for i, j in zip(a, b)); g = [((LO[c] + K * np.arange(N[c]))[s[c]] - p[-1][c]) * kon[c] for c in range(3)]
            o[s] = np.maximum(o[s], g[0][:, None, None] + g[1][None, :, None] + g[2][None, None, :])
        L[ime] = l; O[ime] = o
    return L, O, osi


def uhlja(cLA, cRA, ovire):
    """Srčni ušesi: veriga mešičkov z režnjastim obrisom, odmaknjena od velikih žil."""
    out = {}
    for ime, P, r, nn in [("levo", [(3, 44, -22), (12, 45, -18), (21, 44, -10), (29, 43, 0), (32, 41, 11), (30, 40, 21), (24, 39, 30)], [7, 7.8, 8.6, 8.8, 8.4, 7.4, 5.0], 60),
                          ("desno", [(-46, 34, 10), (-41, 43, 20), (-32, 49, 28), (-22, 50, 33), (-13, 48, 36)], [12, 12, 10, 8, 5.0], 50)]:
        p, q = krivulja(P, r, 1.0); f = prazno(); cev(f, p, q * 0.82, 2.0)
        for i in range(nn):  # režnjički po obodu
            j = rng.integers(len(p) // 5, len(p)); u = e(rng.normal(size=3)); c = p[j] + u * q[j] * 0.74; cev(f, [c, c + e(rng.normal(size=3)) * q[j] * 0.35], q[j] * rng.uniform(0.24, 0.42), 2.4)
        out[ime] = smax(f, 1.6 - ovire, 1.0).astype(np.float32)
    return out


def verige(c, n, smer, r0, r1, dvig, dolz, izloci=None, vij=0.5, zac=None):
    """Mesnate trabekule: poti po steni votline c (c<0 v votlini), konca v steni, sredina se lahko odmakne (most)."""
    m = np.argwhere(np.abs(c) < 0.35); m = m[rng.permutation(len(m))[: n * 12]]; P = LO + K * m
    if izloci is not None: P = P[~izloci(P)]
    # razredči (najdlje narazen)
    vz_ = [0]; d = np.linalg.norm(P - P[0], axis=1)
    for _ in range(min(n, len(P)) - 1): i = int(d.argmax()); vz_.append(i); d = np.minimum(d, np.linalg.norm(P - P[i], axis=1))
    izh = []
    for s in P[vz_]:
        L = rng.uniform(*dolz); k = max(4, int(L / 1.3)); g0 = smer(s); g0 = e(g0 + rng.normal(size=3) * vij * 0.5)
        pot = [s]; w = g0
        for _ in range(k):
            nrm = grad(c, pot[-1])[0]; w = e(w + rng.normal(size=3) * vij * 0.22 + 0.12 * smer(pot[-1])); w = e(w - nrm * (w @ nrm)); pot.append(na_nivo(c, pot[-1] + w * 1.3, 0.0, 2)[0])
        pot = np.array(pot); t = np.linspace(0, 1, len(pot)); nr = grad(c, pot, 1.0); r = rng.uniform(r0, r1)
        h = rng.uniform(*dvig) * r; lok = np.sin(np.pi * t) ** 0.6
        izh.append((pot - nr * ((h * lok - 0.35 * r))[:, None], r * (0.8 + 0.35 * np.abs(2 * t - 1) ** 1.5) * (1 + 0.12 * np.sin(t * 9 + r * 7))))
    return izh


def zlij(F, verige_, k):
    A, B, a, b = [], [], [], []
    for p, r in verige_: A.append(p[:-1]); B.append(p[1:]); a.append(r[:-1]); b.append(r[1:])
    vtisni(F, np.concatenate(A), np.concatenate(B), np.concatenate(a), np.concatenate(b), float(k), LO, K)


def zarek(c, p, u, dol=60):
    t = np.arange(0, dol, 0.4); v = vz(c, p + t[:, None] * u); i = int(np.argmax(v > 0)) if (v > 0).any() else len(t) - 1
    return p + t[i] * u


def polravnina_krogla(C, R=18.0):
    F = prazno(); cev(F, [C, np.asarray(C) + 0.01], R); return F


def zgradi(vhod, izhod):
    z = np.load(vhod); lab = z["lab"]; pok = {l: z["pokrovi"][l - 7] for l in range(7, 18)}
    c = {k: gf(z["c" + k], 2.0) for k in ("LV", "RV", "LA", "RA")}; f = {k: gf(z["f" + k], 2.4) for k in ("LV", "RV", "LA", "RA")}  # brez stopnic mreže
    MV, TV, AV, PV = (pok[l][:3] for l in (7, 8, 9, 10))
    m = np.argwhere(c["LV"] < -1); q = LO + K * m; konLV = q[np.linalg.norm(q - MV, axis=1).argmax()]; aLV = e(konLV - MV)
    m = np.argwhere(c["RV"] < -1); q = LO + K * m; konRV = q[np.linalg.norm(q - TV, axis=1).argmax()]; aRV = e(konRV - TV)
    print("konici", konLV.round(1), konRV.round(1), "dolžini", np.linalg.norm(konLV - MV).round(), np.linalg.norm(konRV - TV).round())
    L, O, osi = zile()
    # sinusi aorte (Valsalva) in pljučni sinusi
    nA = e(osi["aorta"][8, :3] - osi["aorta"][2, :3]); nP = e(np.array([0.05, 0.9, -0.42])); sin = {}
    for ime, C, n, R, d in (("aorta", AV + nA * 7.5, nA, 12.0, 6.2), ("pljucno-deblo", PV + nP * 6.5, nP, 11.5, 5.6)):
        u = np.cross(n, [0, 0, 1.0]); u = e(u); v = np.cross(n, u); sin[ime] = (C, n, u, v)
        for a in range(3):
            w = C + (u * np.cos(a * 2.094 + KOT[ime]) + v * np.sin(a * 2.094 + KOT[ime])) * d
            cev(L[ime], [w, w + n * 0.5], R - d + 3.4, 1.5); cev(O[ime], [w, w + n * 0.5], R - d + 5.2, 1.5)
    art = np.minimum(O["aorta"], O["pljucno-deblo"])
    uh = uhlja(c["LA"], c["RA"], np.minimum(np.minimum(art, O["zgornja-votla-vena"]), np.minimum(f["LV"], f["RV"])))  # ušesi ležita na prekatih, ne v njih
    # ---- kri: votline + ustja
    os_ = lambda p, C, a: (p - C) @ a
    w = np.clip((polravnina(MV, aLV) - 10) / 16, 0, 1); cLV = c["LV"] + 1.8 * w
    lum = {}
    lum["LV"] = cLV; lum["RV"] = c["RV"] - 1.3 * np.clip((c["LV"] - 15) / 6, 0, 1) + 0.3;  # prosta stena desnega prekata je tretjina leve
    lum["LA"] = smin(c["LA"], uh["levo"] + 0.0, 2.5); lum["RA"] = smin(c["RA"], uh["desno"], 3.0)
    # ovalna kotanja: s strani desnega preddvora poglobljen krog z robom
    LAc = LO + K * np.argwhere(c["LA"] < 0).mean(0); RAc = LO + K * np.argwhere(c["RA"] < 0).mean(0)
    st = zarek(c["RA"], RAc + np.array([0, 4, -6]), e(LAc - RAc + np.array([0, -8, 0]))); nF = -grad(c["RA"], st)[0]; stA = na_nivo(c["RA"], st)[0]
    u = e(np.cross(nF, [0, 1, 0])); v = np.cross(nF, u); fi = np.linspace(0, 2 * np.pi, 40)
    obr = na_nivo(c["RA"], stA + 7.8 * (np.cos(fi)[:, None] * u + 1.25 * np.sin(fi)[:, None] * v)); vb = prazno(); cev(vb, [stA + nF * 2.0, stA + nF * 2.01], 7.0)
    fossa = np.maximum(vb - 0.5, np.maximum(c["RA"] - 2.6, 1.5 - c["LA"]))
    lum["RA"] = np.minimum(lum["RA"], fossa)
    np.set_printoptions(precision=1, suppress=True); print("fossa", stA, nF)
    W = {}  # tkivo v votlinah: W < 0 v steni
    trab = {}
    # LV: papilarni mišici in trabekule
    e1 = AV - MV; e1 = e(e1 - aLV * (e1 @ aLV)); e2 = np.cross(aLV, e1); e2 = e2 if e2[0] > 0 else -e2
    pap = {}; Lv = np.linalg.norm(konLV - MV); Rv = np.linalg.norm(konRV - TV)
    def papil(ime, cc, C, a, Ld, smer, fb, ft, odm, r, kon=None, glave=2):
        b = zarek(cc, C + a * Ld * fb, e(smer)); t = C + a * Ld * ft + (zarek(cc, C + a * Ld * ft, e(smer)) - (C + a * Ld * ft)) * odm
        if kon is not None: t = np.asarray(kon, float)
        ven = e(b - (C + a * Ld * fb)); p, q = krivulja([b + ven * 2 + a * 5, b * 0.72 + t * 0.28 + ven * 0.5, b * 0.35 + t * 0.65, t], [r * 1.25, r * 1.1, r * 0.92, r * 0.42], 1.0)
        x = e(np.cross(t - b, ven)); gl = []; deb = [(p, q * 0.60)]; nz = e(np.cross(x, t - b)); s_ = np.linspace(0, 1, len(p))
        for i in range(5): fi = i * 1.257 + 0.35 * np.sin(3 * s_ + i) + 0.5 * s_; deb.append((p + ((np.cos(fi)[:, None] * x + np.sin(fi)[:, None] * nz) * (q * (0.70 - 0.22 * s_ ** 3))[:, None]), q * (0.42 + 0.07 * np.sin(5 * s_ + 2 * i))))  # vzdolžni snopi
        for g in np.linspace(-1, 1, glave):
            h = t + x * g * r * 0.62 - e(b - t) * rng.uniform(0.0, 2.0); s0 = b * 0.45 + t * 0.55; pp, qq = krivulja([s0 + x * g * r * 0.3, (s0 + h) / 2 + x * g * r * 0.55, h], [r * 0.62, r * 0.55, r * 0.34], 1.0); deb.append((pp, qq)); gl.append(h)
        for g in (-1, 1):  # podporne trabekule ob bazi
            z_ = zarek(cc, C + a * Ld * (fb + 0.12), e(np.asarray(smer) + x * g * 0.55)); pp, qq = krivulja([z_ + ven, (z_ + b) / 2 - ven * 2.5, b * 0.6 + t * 0.4 + x * g * r * 0.4], [r * 0.45, r * 0.36, r * 0.4], 1.0); deb.append((pp, qq))
        pap[ime] = dict(verige=deb, glave=np.array(gl), b=b, t=t); return deb
    papL = papil("LV-spredaj", cLV, MV, aLV, Lv, -0.03 * e2 - 1.0 * e1, 0.68, 0.36, 0.50, 3.3, glave=3) + papil("LV-zadaj", cLV, MV, aLV, Lv, -0.91 * e2 - 0.40 * e1, 0.66, 0.38, 0.48, 3.2, glave=3)
    sL = lambda p: aLV + 0.25 * np.cross(aLV, np.asarray(p) - MV) / 25
    gladL = lambda P: ((P - MV) @ aLV < 0.30 * Lv) | (np.linalg.norm(P - AV, axis=1) < 26)
    tL = verige(cLV, 380, sL, 0.7, 1.7, (0.2, 1.7), (12, 30), gladL)
    konL = lambda P: ((P - MV) @ aLV < 0.52 * Lv); tL += verige(cLV, 130, sL, 1.2, 2.3, (0.5, 2.0), (13, 27), konL, vij=0.8)  # proti konici so trabekule debelejše in dvignjene
    # RV
    cRV = lum["RV"]; spr = np.array([-0.75, -0.6, 0.32]); smS = e(MV - TV)
    papR = papil("RV-spredaj", cRV, TV, aRV, Rv, spr - aRV * (spr @ aRV), 0.64, 0.36, 0.52, 3.0, glave=3) + papil("RV-zadaj", cRV, TV, aRV, Rv, np.array([0.0, -1, -0.15]), 0.52, 0.34, 0.6, 2.3)
    ss = zarek(cRV, TV + aRV * 0.2 * Rv + np.array([8, 12, 6]), e([0.6, 0.35, -0.75])); nS = -grad(cRV, ss)[0]; tt = ss + (TV - ss) * 0.28
    pp, qq = krivulja([ss + nS * -1 * -1.0, ss * 0.5 + tt * 0.5, tt], [2.4, 1.9, 0.9], 0.8); pap["RV-septalna"] = dict(verige=[(pp, qq)], glave=np.array([tt]), b=ss, t=tt); papR.append((pp, qq))
    sr = pap["RV-spredaj"]["b"]; bs = zarek(cRV, TV + aRV * Rv * 0.5, e([0.75, 0.15, -0.65])); mb, mq = krivulja([bs + e(bs - TV - aRV * Rv * 0.5) * 2, bs * 0.7 + sr * 0.3 + aRV * 3, bs * 0.3 + sr * 0.7 + aRV * 3, sr * 0.85 + pap["RV-spredaj"]["t"] * 0.15], [3.2, 2.3, 2.2, 3.0], 1.0)
    trak = [(mb, mq)]
    sR = lambda p: aRV + 0.35 * np.cross(aRV, np.asarray(p) - TV) / 25
    gladR = lambda P: (np.linalg.norm(P - PV, axis=1) < 34) | ((P - TV) @ aRV < 0.18 * Rv)
    tR = verige(cRV, 250, sR, 0.9, 2.1, (0.2, 1.9), (13, 34), gladR, vij=0.8); tR = [v for v in tR if np.linalg.norm(v[0] - PV, axis=1).min() > 29]  # iztok je gladek
    # RA: mejni greben in glavničaste mišice; nadprekatni greben v RV
    svc = np.array([-43.5, 41, -7.0]); ivc = np.array([-47, -4, -21.0]); cR = c["RA"]
    ga = na_nivo(cR, np.array([svc + (9, 0, 2) * np.array([-1, 0, 1]), (-62, 28, 2), (-66, 14, -4), (-64, 2, -12), ivc + np.array([-9, 0, 3])])); gp, gq = krivulja(ga, [2.2, 2.3, 2.0, 1.7, 1.2], 1.0); gp = na_nivo(cR, gp, 0.2)
    greben = [(gp, gq)]; glav = []
    for i, s0 in enumerate(np.linspace(3, len(gp) - 5, 17)):
        p = gp[int(s0)].copy(); pot = [p]; w = np.array([0.3, 0.25 - 0.03 * i, 1.0])
        for _ in range(34):
            nr = grad(cR, pot[-1])[0]; w = e(w + rng.normal(size=3) * 0.09 + np.array([0.02, 0.0, 0.05])); w = e(w - nr * (w @ nr)); x = na_nivo(cR, pot[-1] + w * 1.2, 0.0, 2)[0]
            if np.linalg.norm(x - TV) < 21 or x[0] > -24: break
            pot.append(x)
        pot = np.array(pot); r = rng.uniform(0.8, 1.35)
        if len(pot) > 6: glav.append((pot - grad(cR, pot) * 0.3, r * np.linspace(1.15, 0.7, len(pot))))
    for ime, dodaj, k in (("LV", tL, 1.0), ("RV", tR, 1.2)):
        F = -lum[ime].copy(); zlij(F, dodaj, k); trab[ime] = F
    W["LV"] = trab["LV"]; zlij(W["LV"], papL, 0.5); W["RV"] = trab["RV"]; zlij(W["RV"], papR, 0.5); zlij(W["RV"], trak, 1.6)
    F = -lum["RA"]; zlij(F, greben, 2.0); zlij(F, glav, 0.9); hO = (obr[:, 1] - obr[:, 1].min()) / np.ptp(obr[:, 1]); cev(F, obr, 0.3 + 0.95 * hO, 2.6); W["RA"] = F; W["LA"] = -lum["LA"]
    # ustja: pokrovi zaklopk in pretoki v žile (kot odprta kri)
    kri = {k: -v for k, v in W.items()}
    def lid(l, k):
        s = (edt(lab != l) * K).astype(np.float32); return gf(s, 1.0) - k
    ust = {7: lid(7, 0.9), 8: lid(8, 0.9)}
    for l, C, n in ((9, AV, nA), (10, PV, nP)): ust[l] = prazno(); cev(ust[l], [C - n * 6, C + n * 5], 10.6)  # gladka cev skozi obroč (pokrov iz CT je v steni pustil režo)
    leve = [k for k in L if k.startswith("pv-") or k in ("aorta", "brahiocefalicno-deblo", "leva-skupna-karotida", "leva-podkljucnicna-arterija")]
    ob = lambda C: 0.8 + 5.0 * np.clip(-polravnina_krogla(C) / 6, 0, 1)  # ob zaklopki mehak prehod prekat–žila (brez previsa)
    kriL = smin(np.minimum.reduce([kri["LV"], kri["LA"], ust[7]]), np.minimum.reduce([L[k] for k in leve]), ob(AV))
    kriD = smin(np.minimum.reduce([kri["RV"], kri["RA"], ust[8]]), np.minimum.reduce([L[k] for k in L if k not in leve]), ob(PV))
    kriL, kriD = smin(kriL, ust[9], 5.0), smin(kriD, ust[10], 5.0)
    m = (kriL - kriD) / 2; B = np.minimum(smax(kriL, m + 0.8, 2.0), smax(kriD, 0.8 - m, 2.0))  # leva in desna kri se nikjer ne stikata: vmes ostane vsaj 1,6 mm stene
    prej = (kriL < 0) & (kriD < 0); print("stik leve in desne krvi prej (mm³):", round(float(prej.sum()) * K**3, 1))
    # ---- zunanja ploskev
    S0 = np.minimum.reduce([smin(f["LV"], f["RV"], 5.0 + 11.0 * np.clip((polravnina((MV + TV) / 2, konLV - (MV + TV) / 2) - 45) / 30, 0, 1)), f["LA"], f["RA"], uh["levo"] - 1.5, uh["desno"] - 1.7])
    Oz = gf(np.minimum.reduce(list(O.values())), 0.7)
    Sm = np.minimum(S0, Oz)
    R = 8.0; omeji = np.maximum(polravnina((0, 56, 0), (0, 1, 0)), 0)  # maščoba samo ob srcu, ne med žilami zgoraj
    kos = np.minimum(S0, np.minimum(O["aorta"], O["pljucno-deblo"]) + omeji * 1.5); kos = np.minimum(kos, Oz + 3.0 + omeji)
    rob = 24; zap = R - (edt(np.pad(kos < R, rob))[rob:-rob, rob:-rob, rob:-rob] * K).astype(np.float32); zap = gf(zap, 2.0) + 0.35; zap = zap + 3.2 * np.clip((polravnina((MV + TV) / 2, konLV - (MV + TV) / 2) - 62) / 22, 0, 1)  # proti konici se maščoba stanjša
    np.savez(izhod, B=B.astype(np.float32), S0=gf(S0, 0.8), Oz=Oz, zap=np.maximum(zap + omeji * 0.6, S0 - 0.6 * np.minimum(uh["levo"] - 1.5, uh["desno"] - 1.7)),  # maščoba se ob ušesih stanjša v nič, ne da bi jih prekrila
              uhl=uh["levo"], uhd=uh["desno"], cLV=cLV, cRV=cRV)
    np.savez(izhod.replace(".npz", "-zile.npz"), **{k: v for k, v in O.items()})
    import pickle
    pickle.dump(dict(osi=osi, pap=pap, sin=sin, MV=MV, TV=TV, AV=AV, PV=PV, konLV=konLV, konRV=konRV, aLV=aLV, aRV=aRV, e1=e1, e2=e2, fossa=(stA, nF, obr), greben=greben, glav=glav, trak=trak, tL=tL, tR=tR, pok=pok, ringi={l: z[f"P{l}"] for l in range(7, 18)}), open(izhod.replace(".npz", ".pkl"), "wb"))


if __name__ == "__main__": zgradi(sys.argv[1], sys.argv[2])
