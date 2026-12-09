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
        if np.linalg.norm(np.subtract(tocke[i + 1], tocke[i])) < 1e-4 and d is not None:
            continue  # odsek ničelne dolžine (stožec ni določen)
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


def mreza(sdf, lo, hi, vox, pas=0.0):
    """SDF na mreži → (P v metrih, F). pas > 0 (mm): SDF se natančno računa le v pasu ob ploskvi (groba mreža s
    korakom 4 voksle, trilinearna interpolacija); drugod ostane interpolirana vrednost (predznak je pravilen)."""
    xs = [np.arange(lo[i], hi[i] + vox, vox) for i in range(3)]
    D = np.empty([len(x) for x in xs], np.float32)
    Y, Z = np.meshgrid(xs[1], xs[2], indexing="ij")
    if pas:
        from scipy.ndimage import map_coordinates
        g = [np.arange(lo[i], hi[i] + 4 * vox + 1e-9, 4 * vox) for i in range(3)]
        G = np.empty([len(x) for x in g], np.float32)
        Yg, Zg = np.meshgrid(g[1], g[2], indexing="ij")
        for i0 in range(len(g[0])):
            G[i0] = sdf(np.stack(np.broadcast_arrays(np.full_like(Yg, g[0][i0]), Yg, Zg), axis=-1))
        Yi, Zi = np.meshgrid(np.arange(len(xs[1])) / 4.0, np.arange(len(xs[2])) / 4.0, indexing="ij")
    for i0 in range(0, len(xs[0]), 24):  # po rezinah x (pomnilnik)
        X = xs[0][i0:i0 + 24]
        if pas:
            for q, x in enumerate(X):
                gi = np.full_like(Yi, (i0 + q) / 4.0)
                d = map_coordinates(G, [gi, Yi, Zi], order=1, mode="nearest")
                m = np.abs(d) < pas
                if m.any():
                    d[m] = sdf(np.stack([np.full(m.sum(), x), Y[m], Z[m]], axis=-1))
                D[i0 + q] = d
            continue
        p = np.stack(np.broadcast_arrays(X[:, None, None], Y[None], Z[None]), axis=-1)
        D[i0:i0 + 24] = sdf(p)
    v, f, _n, _ = marching_cubes(D, 0.0, spacing=(vox, vox, vox))
    v += np.array([xs[0][0], xs[1][0], xs[2][0]])
    return (v * MM), f  # skimage: pri tej postavitvi osi (ij) so ploskve že obrnjene navzven


# ---------------------------------------------------------------- votli sistem (svetlina; steno nariše obroba reza)
CASA_R, CASA_C = 2.75, 0.3  # polmer svetline male čašice (krog r5: tesneje ob papili), središče 0,3 mm pred vrhom papile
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


# ---------------------------------------------------------------- ledvična arterija in vena (krog r5)
# Poti (x, y v mm v ravnini reza, z = odmik od ravnine; negativno = za ravnino). Vidno (z = 0, rez gre po sredini cevi):
# deblo do roba meha v hilusu, zgornja polarna arterija ob piramidi a in v VSAKEM ledvičnem stebru par medlobarne
# arterije in vene (vzporedno, 0,25 mm narazen), ki se ob osnovi piramid nadaljujeta v ločno žilo. Steber je v ravnini
# zaprt s čašicama (votli sistem je v rezu povezan), zato žila prečka čašico ali meh ZA njim (z < 0, pod svetlino):
# spusti se tik ob steni meha in se dvigne tik ob steni na drugi strani (v stebru), konca v rezu se dotikata stene čašice.
STEBRI = [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6)]  # sosednji piramidi (a|b … f|g)


def meh2(x, y):
    return float(meh(np.array([[x, y, z0]]))[0])


def piramida2(x, y, kat=None):
    """Razdalja (mm, približno) do naslikanih piramid v ravnini (stožec, odrezan z osnovno kroglo); kat = le te."""
    q0 = np.array([x, y, z0]); d = 1e9
    for k in (kat if kat is not None else range(len(pir))):
        c = pir[k]
        v = np.array(c[:3]); u = np.array(c[3:6]); q = q0 - v; t = q @ u
        r = np.linalg.norm(q - t * u); R = np.linalg.norm(q)
        dS = (r - (c[8] + max(t, 0) * c[7])) / np.sqrt(1 + c[7] ** 2)
        d = min(d, max(R - c[8] if t < 0 else dS, R - c[6]))
    return d


def sredina_stebra(i, j, M, w, n, s):
    """Točka na sredini stebra i|j na globini s (prečno iskanje: največja najmanjša razdalja do obeh piramid) in
    polovična širina stebra."""
    best = (-1e9, 0.0)
    for t in np.arange(-4.0, 4.01, 0.05):
        x, y = M + w * s + n * t
        best = max(best, (min(piramida2(x, y, [i]), piramida2(x, y, [j])), t))
    return M + w * s + n * best[1], best[0]


def stebrna(i, j, o, r0, r1, rl):
    """Medlobarna žila v stebru i|j, odmaknjena za o (mm) od sredine stebra (o > 0 proti piramidi j; v ozkem stebru
    manj, da ostane 0,05 mm od piramide): od stene čašic do osnove piramid, tam ločna žila ob osnovi piramide na svoji
    strani in kratka skorjna (interlobularna) veja naprej. Vrne (vidne točke, polmeri), ločne poti in točki spusta za
    čašico (H2, H1)."""
    A, B = np.array(pir[i][:2]), np.array(pir[j][:2])
    w = np.array(pir[i][3:5]) + np.array(pir[j][3:5]); w /= np.linalg.norm(w)
    n = np.array([-w[1], w[0]]); n *= np.sign(n @ (B - A))
    M = (A + B) / 2

    def P(s, r):
        """Točka žile na globini s in njen polmer: vsaka žila para ima svojo polovico stebra (0,07 mm od sredine,
        ≥ 0,04 mm od piramide); v ozkem stebru se stanjša (najmanj 0,3 mm)."""
        c, h = sredina_stebra(i, j, M, w, n, s)
        re = max(min(r, (h - 0.11) / 2), 0.3)
        return c + n * np.sign(o) * (0.07 + re), re

    ok = lambda s: meh2(*P(s, r0)[0]) > P(s, r0)[1] + 0.42 and piramida2(*P(s, r0)[0]) > P(s, r0)[1] + 0.03
    s = 0.0
    if ok(s):
        while ok(s - 0.2) and s > -6:
            s -= 0.2
    else:
        while not ok(s) and s < 20:
            s += 0.2
    s0 = s
    k, K = (j, B) if o > 0 else (i, A)
    while np.linalg.norm(P(s, r1)[0] - A) < pir[i][6] + 0.7 or np.linalg.norm(P(s, r1)[0] - B) < pir[j][6] + 0.7:
        s += 0.3
    s1 = s
    F = np.linspace(0, 1, 9)
    TR = [P(s0 + (s1 - s0) * f, r0 + (r1 - r0) * f) for f in F]
    T = [t for t, _ in TR]; R = [r for _, r in TR]
    r0, r1 = R[0], R[-1]
    cl = min(piramida2(*t) - r for t, r in zip(T, R))
    print(f"[sinus] steber {'abcdefg'[i]}|{'abcdefg'[j]} o={o:+.2f}: s {s0:.1f}–{s1:.1f} mm, polmer {min(R):.2f}–{max(R):.2f}, najmanjši odmik od piramid {cl:.2f} mm, odmik od meha {meh2(*T[0]) - r0:.2f}")
    J = T[-1]; u = np.array(pir[k][3:5]); d = J - K; rJ = np.linalg.norm(d); Rk = max(rJ, pir[k][6] + 0.7)
    t0 = np.arctan2(d[1], d[0]); t1 = np.arctan2(u[1], u[0]); dt = (t1 - t0 + np.pi) % (2 * np.pi) - np.pi
    lok = [(K[0] + (rJ + (Rk - rJ) * min(1, 2 * f)) * np.cos(t0 + dt * 0.5 * f), K[1] + (rJ + (Rk - rJ) * min(1, 2 * f)) * np.sin(t0 + dt * 0.5 * f), 0) for f in np.linspace(0, 1, 6)]
    radij = ([tuple(J) + (0,), tuple(J + w * 1.6 - n * np.sign(o) * 0.3) + (0,)], [r1 * 0.9, r1 * 0.55])
    S = T[0]
    H1 = tuple(S - w * 1.3) + (-(r0 + 2.1),); H2 = tuple(S - w * 3.0) + (-(r0 + 3.0),)
    return [tuple(t) + (0,) for t in T], R, [(lok, list(np.linspace(r1 * 0.95, r1 * 0.55, 6))), radij], (H2, H1)


def drevo_poti(debla, vozli, stebri, o, rs, rh):
    """debla: {ime: (točke, polmeri)}; vozli: {steber: [skrite točke od debla do stebra]}; o: odmik v stebru;
    rs: (r0, r1) medlobarne žile; rh: polmer skrite veje."""
    poti = dict(debla)
    for (i, j) in stebri:
        T, R, loki, (H2, H1) = stebrna(i, j, o, *rs, rs[1] * 0.8)
        pot0 = vozli[(i, j)]
        poti[f"{i}{j}"] = (pot0 + [H2, H1] + T, [rh] * len(pot0) + [rh * 0.9, rs[0]] + R)
        for n_, (lT, lR) in enumerate(loki):
            poti[f"{i}{j}_lok{n_}"] = (lT, lR)
    return poti


# arterija: deblo skozi hilus, vstop do roba meha (spust za meh v vozlišče hA), zgornja polarna veja ob piramidi a in
# veja od nje do roba zgornje čašice (spust v vozlišče hU)
hA, hU, hL = (3.6, 2.2, -4.4), (4.2, 13.0, -3.9), (7.0, -7.4, -4.9)
ART_DEBLA = {
    "deblo": ([(-37, 1.4, 0), (-30, 2.1, 0), (-23, 1.5, 0), (-16, 2.1, 0), (-10, 1.7, 0), (-6, 1.9, 0), (-3.4, 2.8, 0)], [2.1, 2.1, 2.05, 2.0, 1.95, 1.9, 1.75]),
    "vstop": ([(-3.4, 2.8, 0), (-1.0, 3.2, 0), (0.9, 3.3, -2.4), hA], [1.7, 1.55, 1.45, 1.3]),
    "zgornja": ([(-3.4, 2.8, 0), (-2.4, 7.4, 0), (-2.0, 12.0, 0), (-3.0, 15.8, 0), (-5.8, 18.6, 0), (-8.9, 21.0, 0), (-11.3, 23.4, 0), (-11.7, 25.8, 0), (-9.6, 28.4, 0), (-7.0, 30.5, 0)], [1.3, 1.15, 1.05, 0.95, 0.85, 0.78, 0.7, 0.6, 0.5, 0.38]),
    "zg_lok": ([(-11.3, 23.4, 0), (-13.4, 23.4, 0), (-15.2, 22.4, 0)], [0.6, 0.5, 0.38]),
    "zg_cas": ([(-2.1, 10.6, 0), (-0.9, 11.6, 0), (1.0, 12.3, -2.3), hU], [0.95, 0.9, 0.85, 0.8]),
    "spodnja": ([hA, (4.5, -2.5, -4.6), hL], [1.25, 1.1, 1.0]),
}
ART_VOZLI = {(0, 1): [hU], (1, 2): [hU], (2, 3): [hA], (3, 4): [hL], (4, 5): [hL], (5, 6): [hL]}
# vena: deblo do roba meha v hilusu, spust za meh v vozlišče vV, od tam pritoki iz vseh stebrov
vV, vU, vL = (1.6, -3.6, -5.6), (3.6, 12.0, -4.6), (7.6, -9.0, -5.6)
VEN_DEBLA = {
    "deblo": ([(-33, -4.4, 0), (-26, -3.6, 0), (-19, -4.2, 0), (-12, -3.6, 0), (-8.5, -3.9, 0), (-6.0, -3.5, 0), (-5.3, -3.3, 0)], [2.8, 2.75, 2.7, 2.65, 2.55, 2.4, 2.3]),
    "vstop": ([(-5.3, -3.3, 0), (-4.5, -3.0, -3.7), (-2.4, -3.2, -4.8), vV], [2.3, 2.05, 1.9, 1.8]),
    "zgornja": ([vV, (2.6, 4.0, -5.2), vU], [1.6, 1.3, 1.1]),
    "spodnja": ([vV, vL], [1.6, 1.3]),
}
VEN_VOZLI = {(0, 1): [vU], (1, 2): [vU], (2, 3): [vV, (6.0, 3.0, -4.6)], (3, 4): [vL], (4, 5): [vL], (5, 6): [vL]}

ART = drevo_poti(ART_DEBLA, ART_VOZLI, STEBRI, 0.85, (0.62, 0.48), 0.85)
VEN = drevo_poti(VEN_DEBLA, VEN_VOZLI, STEBRI, -0.85, (0.72, 0.58), 1.05)
ZILE_X0 = {"arterija": -37.0, "vena": -33.0}  # prerezan medialni konec debla
STENA = {"arterija": (0.2, 0.09), "vena": (0.17, 0.07)}  # stena (mm): max(najmanj, delež polmera); rob v rezu ≤ 3 px


def drevo(p, poti, stena, notranje):
    d = None
    p = p.astype(np.float32)
    for ime, (T, R) in poti.items():
        Rn = [max(r - max(stena[0], stena[1] * r), 0.12) if notranje else r for r in R]
        e = pot(p, [tocka(x, y, z) for x, y, z in T], 0, 0, 0.6, Rn)
        d = e if d is None else smin(d, e, 0.3 if notranje else 0.35)
    return d


def zila(poti, stena, x0):
    def f(p):
        zun = np.maximum(drevo(p, poti, stena, False), x0 - p[..., 0])
        sv = np.maximum(drevo(p, poti, stena, True), x0 + 0.45 - p[..., 0])  # svetlina je zaprta votlina (rez ima luknjo)
        return np.maximum(zun, -sv)
    def sv(p):
        return np.maximum(drevo(p, poti, stena, True), x0 + 0.45 - p[..., 0])
    return f, sv


arterija, arterija_svetlina = zila(ART, STENA["arterija"], ZILE_X0["arterija"])
vena, vena_svetlina = zila(VEN, STENA["vena"], ZILE_X0["vena"])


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
for ime, f, poti in (("arterija", arterija, ART), ("vena", vena, VEN)):
    T = np.array([t for v in poti.values() for t in v[0]], float); rm = max(r for v in poti.values() for r in v[1]) + 0.4
    lo = T.min(axis=0) - rm; hi = T.max(axis=0) + rm; lo[0] = ZILE_X0[ime] - 0.4; lo[2] += z0; hi[2] += z0
    P, F = mreza(f, lo, hi, 0.1, pas=1.0)  # tanka stena (0,17–0,2 mm): voksel 0,1 mm
    # žila ne sme v svetlino meha (v rezu bi se videla skozi odprtino čašice): število vokslov preseka
    Pm = P / MM; dm = meh(Pm[::3]); nv = int((dm < -0.05).sum()); print(f"[sinus] {ime}: oglišč v svetlini meha {nv} od {len(dm)}")
    if nv:
        print("[sinus]   npr. (mm):", Pm[::3][dm < -0.05][:5].round(2).tolist())
    izhod[ime] = {"P": P.ravel().round(7).tolist(), "F": F.ravel().tolist()}
    print(f"[sinus] {ime}: {len(P)} oglišč, {len(F)} trikotnikov")
json.dump(izhod, open(sys.argv[2], "w"))
