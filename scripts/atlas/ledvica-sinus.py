# Ledvični sinus (krog r4): votli sistem (male čašice, velike čašice, meh) ter ledvična arterija in vena z vejami kot
# predznačene razdalje (SDF) na mreži vokslov, ploskev z marching cubes (skimage). Postavitev je v ravnini reza
# (GLB z = ravnina), iz naslikanih piramid ledvica.json (vrh = papila, os). Zažene ga scripts/atlas/ledvica-sinus.mjs.
# Zagon: python3 -I ledvica-sinus.py <vhod.json> <izhod.json>
#   vhod: { z0, piramide: [[x, y, z, ox, oy, oz, L, tan, r] …] (m), secevod: { c, os, r } (m), voksel (m) }
#   izhod: { meh: {P, F}, arterija: {P, F}, vena: {P, F} } v metrih GLB
import json, sys
import numpy as np
from skimage.measure import marching_cubes

vhod = json.load(open(sys.argv[1]))
MM = 1e-3
z0 = vhod["z0"] / MM
pir = [[x / MM for x in p[:3]] + p[3:6] + [p[6] / MM, p[7], p[8] / MM] for p in vhod["piramide"]]
sec = vhod["secevod"]
VOX = vhod.get("voksel", 0.00015) / MM


def smin(a, b, k):
    """Gladka unija (polinomska), k v mm."""
    if k <= 0:
        return np.minimum(a, b)
    h = np.clip(0.5 + 0.5 * (b - a) / k, 0.0, 1.0)
    return b * (1 - h) + a * h - k * h * (1 - h)


def okrogel_stozec(p, a, b, r1, r2):
    """SDF stožca z zaobljenima koncema (krogla r1 v a, krogla r2 v b; Quilez)."""
    a = np.asarray(a, float); b = np.asarray(b, float)
    ba = b - a; l2 = ba @ ba; rr = r1 - r2; a2 = l2 - rr * rr; il2 = 1.0 / l2
    pa = p - a; y = pa @ ba; z = y - l2
    x2 = np.sum((pa * l2 - y[..., None] * ba) ** 2, axis=-1)
    y2 = y * y * l2; z2 = z * z * l2
    k = np.sign(rr) * rr * rr * x2
    d1 = np.sqrt(x2 + z2) * il2 - r2
    d2 = np.sqrt(x2 + y2) * il2 - r1
    d3 = (np.sqrt(np.maximum(x2 * a2 * il2, 0)) + y * rr) * il2 - r1
    return np.where(np.sign(z) * a2 * z2 > k, d1, np.where(np.sign(y) * a2 * y2 < k, d2, d3))


def pot(p, tocke, r0, r1, k=0.4, polmeri=None):
    """Gladka veriga stožcev skozi točke, polmer linearno od r0 do r1 (ali polmeri po točkah)."""
    L = [0.0]
    for i in range(1, len(tocke)):
        L.append(L[-1] + np.linalg.norm(np.subtract(tocke[i], tocke[i - 1])))
    R = polmeri or [r0 + (r1 - r0) * l / L[-1] for l in L]
    d = None
    for i in range(len(tocke) - 1):
        e = okrogel_stozec(p, tocke[i], tocke[i + 1], R[i], R[i + 1])
        d = e if d is None else smin(d, e, k)
    return d


def papila(p, c):
    """Papila kot naslikana piramida (organ.js rezPiramide): stožec s tan polkota c[7] od vrha naprej, pred vrhom
    polkrogla s polmerom vrha c[8]."""
    v = np.array(c[:3]); u = np.array(c[3:6]); q = p - v; t = q @ u
    r = np.linalg.norm(q - t[..., None] * u, axis=-1)
    dS = r - (c[8] + np.maximum(t, 0) * c[7])
    return np.where(t < 0, np.linalg.norm(q, axis=-1) - c[8], dS) * 0.8


def tocka(x, y, z=0.0):
    return np.array([x, y, z0 + z])


def mreza(sdf, lo, hi, vox):
    """SDF na mreži → (P v metrih, F)."""
    xs = [np.arange(lo[i], hi[i] + vox, vox) for i in range(3)]
    D = np.empty([len(x) for x in xs], np.float32)
    Y, Z = np.meshgrid(xs[1], xs[2], indexing="ij")
    for i0 in range(0, len(xs[0]), 24):  # po rezinah x (pomnilnik)
        X = xs[0][i0:i0 + 24]
        p = np.stack(np.broadcast_arrays(X[:, None, None], Y[None], Z[None]), axis=-1)
        D[i0:i0 + 24] = sdf(p)
    v, f, _n, _ = marching_cubes(D, 0.0, spacing=(vox, vox, vox))
    v += np.array([xs[0][0], xs[1][0], xs[2][0]])
    return (v * MM), f  # skimage: pri tej postavitvi osi (ij) so ploskve že obrnjene navzven


# ---------------------------------------------------------------- votli sistem (svetlina; steno nariše obroba reza)
CASA_R, CASA_C = 3.1, 0.3  # polmer svetline male čašice, središče 0,3 mm pred vrhom papile
k_pir = {i: p for i, p in enumerate(pir)}
uc, uos = np.array(sec["c"]) / MM, np.array(sec["os"])  # vrh sečevoda (pieloureteralni stik), os navzgor v meh
r_sec = sec["r"] / MM  # polmer sredine stene sečevoda: obris meha se v rezu nadaljuje v steno sečevoda
PC = tocka(1.8, -5.6, 0)  # jedro meha (lijak med velikimi čašicami)
VELIKE = {  # velike čašice: stičišče (x, y) in male čašice (indeksi piramid v ledvica.json, a … g)
    "zgornja": ((6.2, 10.0), (0, 1, 2)),
    "srednja": ((9.0, -1.2), (3,)),
    "spodnja": ((6.4, -13.6), (4, 5, 6)),
}


def meh(p):
    pf = p.copy(); pf[..., 2] = z0 + (p[..., 2] - z0) / 0.62  # meh in čašice so spredaj–zadaj sploščeni
    d = okrogel_stozec(pf, uc - uos * 2.5, uc + uos * 4.0, r_sec, r_sec * 1.25)
    d = smin(d, okrogel_stozec(pf, uc + uos * 4.0, PC, r_sec * 1.25, 4.6), 2.0)
    for ime, ((jx, jy), mal) in VELIKE.items():
        J = tocka(jx, jy)
        d = smin(d, okrogel_stozec(pf, PC, J, 3.4 if ime != "srednja" else 2.6, 2.3 if ime != "srednja" else 1.9), 2.2)
        for i in mal:
            c = pir[i]; v = np.array(c[:3]); u = np.array(c[3:6])
            S = v - u * CASA_C  # središče čaše
            dno = S - u * (CASA_R - 0.9)
            vrat = pot(pf, [dno, dno + (J - dno) * 0.45, J], 1.25, 1.7, 0.3)
            d = smin(d, vrat, 1.0)
            d = smin(d, np.linalg.norm(pf - S, axis=-1) - CASA_R, 1.1)
    for c in pir:  # papile vtisnejo čaše (papila štrli v svetlino male čašice)
        d = -smin(-d, papila(p, c), 0.35)  # gladek forniks (oster greben je dal rob s tremi ploskvami)
    return d


# ---------------------------------------------------------------- ledvična arterija in vena
# Poti (x, y v mm v ravnini reza, z = odmik od ravnine; negativno = za ravnino, pod pokrovom reza): deblo skozi hilus,
# segmentne veje v maščobi sinusa, kjer veja prečka čašico ali meh, se umakne za ravnino (žila poteka za njim) in se
# vrne v ravnino v ledvičnem stebru (medlobarna žila ob piramidi) do osnove piramid, kjer se razcepi v ločni žili.
ART = {  # ime: (točke (x, y, z), polmeri (mm)); »steber«: (piramidi i, j) – medlobarna in ločni žili se dodajo same
    "deblo": ([(-37, 1.4, 0), (-30, 2.1, 0), (-23, 1.5, 0), (-16, 2.1, 0), (-10, 1.7, 0), (-6, 1.9, 0), (-3.4, 2.8, 0)], [2.1, 2.1, 2.05, 2.0, 1.95, 1.9, 1.75]),
    "zgornja": ([(-3.4, 2.8, 0), (-2.4, 7.4, 0), (-2.0, 12.0, 0), (-3.0, 15.8, 0), (-5.8, 18.6, 0), (-8.9, 21.0, 0), (-11.3, 23.4, 0), (-11.7, 25.8, 0), (-9.6, 28.4, 0), (-7.0, 30.5, 0)], [1.3, 1.15, 1.05, 0.95, 0.85, 0.78, 0.7, 0.6, 0.5, 0.38]),
    "zg_lok": ([(-11.3, 23.4, 0), (-13.4, 23.4, 0), (-15.2, 22.4, 0)], [0.6, 0.5, 0.38]),
    "ab": ([(-2.4, 7.4, 0), (0.6, 9.4, 0), (2.6, 11.2, -1.4), (4.4, 13.0, -2.8), (5.9, 15.2, -1.4), (6.2, 17.4, 0)], [1.05, 0.95, 0.9, 0.85, 0.82, 0.78], (0, 1)),
    "bc": ([(4.4, 13.0, -2.8), (8.0, 14.8, -3.8), (12.0, 17.4, -3.8), (14.2, 19.6, -2.0)], [0.85, 0.8, 0.75, 0.7], (1, 2)),
    "cd": ([(-3.4, 2.8, 0), (-1.0, 2.9, -0.6), (1.4, 3.2, -2.8), (4.4, 3.6, -3.8), (7.4, 4.2, -2.4), (9.6, 5.0, 0), (12.6, 6.0, 0)], [1.2, 1.1, 1.0, 0.95, 0.9, 0.85, 0.8], (2, 3)),
}
VEN = {
    "deblo": ([(-33, -4.4, 0), (-26, -3.6, 0), (-19, -4.2, 0), (-12, -3.6, 0), (-8.5, -3.9, 0), (-6.2, -3.7, 0)], [2.8, 2.75, 2.7, 2.65, 2.55, 2.45]),
    "de": ([(-6.2, -3.7, 0), (-3.6, -3.5, -3.4), (1.0, -3.8, -5.4), (5.0, -4.8, -4.6), (8.6, -6.4, -2.8), (10.8, -6.5, 0), (13.4, -6.3, 0)], [2.0, 1.8, 1.6, 1.4, 1.25, 1.15, 1.05], (3, 4)),
    "ef": ([(1.0, -3.8, -5.4), (5.5, -9.0, -5.6), (9.5, -14.0, -5.0), (12.6, -15.6, -4.2), (15.2, -17.2, -2.6)], [1.3, 1.15, 1.05, 1.0, 0.95], (4, 5)),
    "fg": ([(5.5, -9.0, -5.6), (7.4, -16.0, -5.4), (8.4, -21.5, -4.6), (9.0, -24.6, -3.6), (9.0, -25.8, -1.8)], [1.2, 1.1, 1.0, 0.96, 0.92], (5, 6)),
}


def steber(i, j, r0, r1):
    """Medlobarna žila v ledvičnem stebru med piramidama i in j (od vstopa za čašicama do osnove obeh piramid, rahlo
    vijugasta) in ločni žili ob osnovah obeh piramid."""
    A, B = np.array(pir[i][:2]), np.array(pir[j][:2])
    w = np.array(pir[i][3:5]) + np.array(pir[j][3:5]); w /= np.linalg.norm(w); n = np.array([-w[1], w[0]])
    M = (A + B) / 2
    s0 = CASA_R + 2.6
    s = s0
    while min(np.linalg.norm(M + w * s - A) - pir[i][6], np.linalg.norm(M + w * s - B) - pir[j][6]) < 0.9:
        s += 0.2
    T = [M + w * (s0 + (s - s0) * f) + n * 0.35 * np.sin(f * 2.6 * np.pi) * (f < 0.95) for f in np.linspace(0, 1, 7)]
    tocke = [(x, y, 0) for x, y in T]; R = list(np.linspace(r0, r1, 7))
    loki = []
    J = T[-1]
    for k, K in ((i, A), (j, B)):
        u = np.array(pir[k][3:5]); d = J - K; rJ = np.linalg.norm(d); Rk = max(rJ, pir[k][6] + 0.9)
        t0 = np.arctan2(d[1], d[0]); t1 = np.arctan2(u[1], u[0]); dt = (t1 - t0 + np.pi) % (2 * np.pi) - np.pi
        lok = []
        for f in np.linspace(0, 1, 5):
            t = t0 + dt * 0.42 * f; r = rJ + (Rk - rJ) * min(1, 2 * f)
            lok.append((K[0] + r * np.cos(t), K[1] + r * np.sin(t), 0))
        loki.append((lok, list(np.linspace(r1, r1 * 0.6, 5))))
    return (tocke, R), loki


def razvij(poti):
    izh = {}
    for ime, v in poti.items():
        T, R = list(v[0]), list(v[1])
        if len(v) > 2:
            (Ts, Rs), loki = steber(*v[2], R[-1] * 0.95, R[-1] * 0.7)
            T += Ts; R += Rs
            for n_, l in enumerate(loki):
                izh[f"{ime}_lok{n_}"] = l
        izh[ime] = (T, R)
    return izh


ART, VEN = razvij(ART), razvij(VEN)
ZILE_X0 = {"arterija": -37.0, "vena": -33.0}  # prerezan medialni konec debla


def drevo(p, poti, stena, notranje):
    d = None
    p = p.astype(np.float32)
    for ime, (T, R) in poti.items():
        Rn = [max(r - max(stena[0], stena[1] * r), 0.12) if notranje else r for r in R]
        e = pot(p, [tocka(x, y, z) for x, y, z in T], 0, 0, 0.6, Rn)
        d = e if d is None else smin(d, e, 0.35 if notranje else 0.5)
    return d


def zila(poti, stena, x0):
    def f(p):
        zun = np.maximum(drevo(p, poti, stena, False), x0 - p[..., 0])
        sv = np.maximum(drevo(p, poti, stena, True), x0 + 0.45 - p[..., 0])  # svetlina je zaprta votlina (rez ima luknjo)
        return np.maximum(zun, -sv)
    def sv(p):
        return np.maximum(drevo(p, poti, stena, True), x0 + 0.45 - p[..., 0])
    return f, sv


arterija, arterija_svetlina = zila(ART, (0.26, 0.42), ZILE_X0["arterija"])
vena, vena_svetlina = zila(VEN, (0.24, 0.28), ZILE_X0["vena"])


def odrezi_konec(P, F, ravnina_c, ravnina_n):
    """Odstrani trikotnike z vsemi oglišči pod ravnino (konec meha v sečevodu je odprt)."""
    s = (P - ravnina_c) @ ravnina_n
    ost = ~(s[F] < 0).all(axis=1)
    F = F[ost]
    upor = np.unique(F); nov = -np.ones(len(P), int); nov[upor] = np.arange(len(upor))
    return P[upor], nov[F]


if len(sys.argv) > 3:  # predogled: rezina na ravnini reza kot slika (svetlina meha bela, papile sive)
    from PIL import Image
    xs = np.arange(-40, 40, 0.1); ys = np.arange(50, -60, -0.1)
    X, Y = np.meshgrid(xs, ys); p = np.stack([X, Y, np.full_like(X, z0)], axis=-1)
    img = np.full(X.shape + (3,), 255, np.uint8)
    pm = np.min([papila(p, c) for c in pir], axis=0) < 0
    img[pm] = (190, 120, 110)
    for ime in ("meh", "arterija", "vena"):
        f = globals().get(ime)
        if f:
            D = f(p); img[D < 0] = {"meh": (240, 200, 60), "arterija": (220, 40, 40), "vena": (40, 60, 220)}[ime]
            if ime != "meh":
                img[(D < 0) & (globals()[ime + "_svetlina"](p) < 0)] = (90, 20, 20) if ime == "arterija" else (20, 20, 90)
    Image.fromarray(img).save(sys.argv[3]); sys.exit(0)

izhod = {}
lo = np.array([-13.0, -27.5, z0 - 5.5]); hi = np.array([20.5, 26.5, z0 + 5.5])
P, F = mreza(meh, lo, hi, VOX)
# odprt konec v sečevodu odreže ledvica-sinus.mjs po poenostavitvi (manj odprtih robov)
izhod["meh"] = {"P": P.ravel().round(7).tolist(), "F": F.ravel().tolist()}
print(f"[sinus] meh: {len(P)} oglišč, {len(F)} trikotnikov")
for ime, f, lo, hi in (("arterija", arterija, (-37.5, -1.5, z0 - 6.0), (30.0, 36.0, z0 + 2.5)), ("vena", vena, (-33.5, -37.0, z0 - 7.5), (31.0, 0.5, z0 + 3.5))):
    P, F = mreza(f, np.array(lo), np.array(hi), VOX * 1.2)
    # žila ne sme v svetlino meha (v rezu bi se videla skozi odprtino čašice): število vokslov preseka
    Pm = P / MM; dm = meh(Pm[::7]); print(f"[sinus] {ime}: oglišč v svetlini meha {int((dm < -0.05).sum())} od {len(dm)}")
    izhod[ime] = {"P": P.ravel().round(7).tolist(), "F": F.ravel().tolist()}
    print(f"[sinus] {ime}: {len(P)} oglišč, {len(F)} trikotnikov")
json.dump(izhod, open(sys.argv[2], "w"))
