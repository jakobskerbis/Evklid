"""Pljuča 56, korak 4: UV (xatlas in ravni karti rezne ploskve) in seznam vozlišč GLB."""
import numpy as np, numba as nb, manifold3d as mf, xatlas
from scipy.spatial import cKDTree
from orodja import *
from mreza import tri
from drevo import SEG

GOST = {"reženj": 1.0, "prerez": .42, "sapnik": 1.35, "bronhiji": 1.15, "arterija": .8, "vena": .8, "sapnikP": 1.7, "bronhijiP": 1.7, "arterijaP": 1.1, "venaP": 1.1}
RAVNE = {"desni": (-125.0, -145.0, -8.0, 116.0, 2.0), "levi": (24.0, -148.0, 128.0, 114.0, 2.0)}  # x0, y0, x1, y1, gostota
TRAK = [("b", (.86, .77, .66), .45), ("a", (.245, .325, .605), .4), ("v", (.665, .14, .125), .4), ("stena", (.74, .47, .43), .6), ("ak", (.50, .56, .78), .5), ("vk", (.86, .52, .45), .5)]


@nb.njit(cache=True)
def ogli(V, F, fn, kos, fl):
    """Gladke skupine: okoli oglišča so ploskve skupaj, če si delijo rob s kotom pod mejo; vsaka skupina ima eno normalo. Vrne normale (F×3×3) in številko skupine."""
    n = len(V); st_ = np.zeros(n + 1, np.int64)
    for f in range(len(F)):
        for k in range(3): st_[F[f, k] + 1] += 1
    st_ = np.cumsum(st_); w = st_[:-1].copy(); sez = np.empty(st_[-1], np.int64)
    for f in range(len(F)):
        for k in range(3): v = F[f, k]; sez[w[v]] = f; w[v] += 1
    O = np.empty((len(F), 3, 3)); Sk = np.zeros((len(F), 3), np.int64); L = np.sqrt((fn**2).sum(1)) + 1e-20
    for v in range(n):
        a, m = st_[v], st_[v + 1] - st_[v]; g = np.arange(m)
        for _ in range(m):
            sprem = False
            for i in range(m):
                for j in range(i):
                    if g[i] == g[j]: continue
                    p, q = sez[a + i], sez[a + j]; skupni = 0
                    for x in F[p]:
                        for y in F[q]: skupni += x == y
                    if skupni >= 2 and fl[p] == fl[q] and (fn[p] * fn[q]).sum() > kos * L[p] * L[q]: g[i] = g[j] = min(g[i], g[j]); sprem = True
            if not sprem: break
        for i in range(m):
            c = np.zeros(3)
            for j in range(m):
                if g[j] == g[i]: c += fn[sez[a + j]]
            f = sez[a + i]
            for k in range(3):
                if F[f, k] == v: O[f, k] = c / (np.sqrt((c * c).sum()) + 1e-20); Sk[f, k] = g[i]
    return O, Sk


def razcepi(V, F, kos=0.4, ravnine=()):
    """Oglišča, razcepljena ob ostrih robovih: V, N, F, izvor."""
    fn = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); z = V[F][:, :, 2]; fl = np.zeros(len(F), bool)
    for r in ravnine: fl |= (np.abs(z - r) < .02).all(1) & (fn[:, 2] > .97 * np.linalg.norm(fn, axis=1))  # rezna ploskev je vedno svoja skupina
    O, Sk = ogli(V, F, fn, kos, fl); k = F.reshape(-1) * 64 + Sk.reshape(-1); u, i, j = np.unique(k, return_index=True, return_inverse=True)
    return V[u // 64], O.reshape(-1, 3)[i], j.reshape(-1, 3), u // 64


def razmik(V, F, pol=.03, za=.05):
    """Oglišča na istem mestu, ki topološko niso isto, se odmaknejo vsako v svojo notranjost (sicer je po zvaru rob nemnogoteren)."""
    n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); N = np.zeros_like(V)
    for k in range(3): np.add.at(N, F[:, k], n)
    V = V.copy(); V[np.abs(V[:, 2]) < 4e-3, 2] = 0
    for _ in range(3):
        d = cKDTree(V).query_pairs(pol, output_type="ndarray")
        if not len(d): break
        b = np.unique(d); M = N[b].copy(); M[V[b, 2] == 0, 2] = 0; V[b] -= za * e(M)
    return V


def uv(T, F, W, trak, OSI, celo):
    """Sloji {ime: V, N, F, px}; kapa rezne ploskve dobi ravno karto, cevi segmentov in stene kanalov pa eno barvo iz traku."""
    A = xatlas.Atlas(); red = []; pov = 0; S = {}; R = {}; sir = W // len(TRAK); barva = {k: ((i + .5) * sir, W - trak / 2) for i, (k, _, _) in enumerate(TRAK)}
    for ime, (m, G, polje) in T.items():
        vr = ime.split("|")[0]
        if vr.startswith("izrez"): continue
        V, Q = tri(m.simplify(.012))
        if vr == "prerez": V[np.abs(V[:, 2]) < .03, 2] = 0  # poenostavitev premakne oglišča do 0,012 mm: rezna ploskev ostane ravna
        V = razmik(V, Q)
        if vr == "prerez": V[np.abs(V[:, 2]) < 4e-3, 2] = 0
        V2, N, F2, izv = razcepi(V, Q, {"seg": .1 if W > 2000 else -.1, "reženj": .30, "prerez": .30, "arterijaP": .25, "venaP": .25, "bronhijiP": .25}.get(vr, .4), (.24, -.22) if vr[-1] == "P" else ())  # režnji so gladki tudi čez rob (normala iz polja)
        if isinstance(polje, list):  # režnji: normala ploskve, ki ji oglišče pripada (poprsnica ali špranja)
            g = np.stack([G.grad(q, V2, G.k) for q in polje], 1); d = (g * N[:, None]).sum(2); i = d.argmax(1); k = np.arange(len(V2)); w = st(.55, .80, d[k, i])[:, None]; N = e(N * (1 - w) + g[k, i] * w)
        elif G is not None: g = G.grad(polje, V2, G.k * (1.0 if vr == "reženj" else 1.3)); w = st(.75, .95, (g * N).sum(1))[:, None] * .75; N = e(N * (1 - w) + g * w)
        n = len(F2); vrsta = np.zeros(n, int)  # 0 atlas, 1 kapa, 2 trak
        if vr == "seg": vrsta[:] = 2
        if vr == "prerez": fn = e(np.cross(V2[F2[:, 1]] - V2[F2[:, 0]], V2[F2[:, 2]] - V2[F2[:, 0]])); vrsta[(np.abs(V2[F2][:, :, 2]) < 2e-3).all(1) & (fn[:, 2] > .98)] = 1; tz = V2[F2].mean(1); b = np.abs(T["izrez"][1].vz(F["bOp"], tz)) < .45; vrsta[b & (vrsta == 0) & (np.abs(tz[:, 1] - 1) < 146) & (tz[:, 2] > -14)] = 2
        if vr == "bronhijiP": tz = V2[F2].mean(1); vrsta[G.vz(polje, tz) > .30] = 2;  # bronhioli: ena barva
        if vr in ("arterijaP", "venaP"): tz = V2[F2].mean(1); d, j = OSI[vr[0]][0].query(tz); vrsta[(OSI[vr[0]][1][j] < .80) & (d < OSI[vr[0]][1][j] + (.4 if W > 2000 else 1.8))] = 2  # tanke veje: ena barva
        if vr[:4] in ("arte", "vena"): fn = e(np.cross(V2[F2[:, 1]] - V2[F2[:, 0]], V2[F2[:, 2]] - V2[F2[:, 0]])); vrsta[celo(V2[F2].mean(1), fn, vr[0], vr[-1] == "P")] = 3  # odrezano čelo žile: ena barva
        S[ime] = dict(V=[], N=[], F=[], px=[], o=0, kapa=[])
        for v in (1, 2, 3, 0):
            q = F2[vrsta == v]
            if not len(q): continue
            u, i = np.unique(q, return_inverse=True); i = i.reshape(-1, 3)
            if v == 0: s = GOST[vr]; A.add_mesh((V2[u] * s).astype(np.float32), i.astype(np.uint32), N[u].astype(np.float32)); red.append((ime, V2[u], N[u])); pov += s * s * np.linalg.norm(np.cross(V2[q[:, 1]] - V2[q[:, 0]], V2[q[:, 2]] - V2[q[:, 0]]), axis=1).sum() / 2
            else: dodaj_sloj(S[ime], V2[u], np.tile([0, 0, 1.0], (len(u), 1)) if v == 1 else N[u], i, None if v == 1 else np.array(barva[vr[0] + "k" if v == 3 else "stena" if vr == "prerez" else vr[0] if "|" not in ime else ime.split("|")[1]]) + V2[u][:, :2] * [W / 2000, W / 51200], v == 1)
    for ime, (x0, y0, x1, y1, s) in RAVNE.items(): V = np.array([(x0, y0, 0), (x1, y0, 0), (x1, y1, 0), (x0, y1, 0)], float); A.add_mesh((V * s).astype(np.float32), np.array([[0, 1, 2], [0, 2, 3]], np.uint32), np.tile([0, 0, 1.0], (4, 1)).astype(np.float32)); red.append((ime, V, None)); pov += s * s * (x1 - x0) * (y1 - y0)
    c = xatlas.ChartOptions(); c.max_iterations = 2; c.max_cost = 5.0; c.normal_deviation_weight = .8; p = xatlas.PackOptions(); p.padding = 3; p.bilinear = True; p.create_image = False; p.rotate_charts = True; p.resolution = W - trak; tpu = float(np.sqrt((W - trak) ** 2 * .70 / pov))
    while True:
        p.texels_per_unit = tpu; A.generate(c, p)
        if A.atlas_count == 1 and max(A.width, A.height) <= W - trak: break
        tpu *= .97
    print("UV", A.width, A.height, "pik/mm (gostota 1):", round(tpu, 2), flush=True)
    for i, (ime, V, N) in enumerate(red):
        m, Q, q = A[i]; q = q * [A.width, A.height]
        if N is None: R[ime] = np.linalg.lstsq(np.c_[V[m][:, :2], np.ones(len(m))], q, rcond=None)[0]
        else: dodaj_sloj(S[ime], V[m], N[m], Q.astype(np.int64), q, False, True)
    for ime, s in S.items():
        for j, x in enumerate(s["px"]):
            if x is None: s["px"][j] = np.c_[s["V"][j][:, :2], np.ones(len(s["V"][j]))] @ R[ime.split("|")[1].split("-")[0]]
        s["at"] = s.get("at"); o = np.cumsum([0] + [len(v) for v in s["V"]]); s["F"] = np.vstack([f + a for f, a in zip(s["F"], o)]); s["kapaV"] = np.concatenate([np.full(len(v), k) for v, k in zip(s["V"], s["kapa"])]); s["trakV"] = np.concatenate([np.full(len(v), not a) for v, a in zip(s["V"], s["at_"])]); s["V"], s["N"], s["px"] = np.vstack(s["V"]), np.vstack(s["N"]), np.vstack(s["px"])
    return S, R


def dodaj_sloj(s, V, N, F, px, kapa, atlas=False): s["V"].append(V); s["N"].append(N); s["F"].append(F); s["px"].append(px); s["kapa"].append(kapa); s.setdefault("at_", []).append(atlas)


REZ_IME = {"desni-zgornji": "Superior lobe of right lung", "desni-srednji": "Middle lobe of right lung", "desni-spodnji": "Inferior lobe of right lung", "levi-zgornji": "Superior lobe of left lung", "levi-spodnji": "Inferior lobe of left lung"}


def vozlisca(S):
    """[(ime, tkivo, del, pogled, sloj)]; pogled »c« celota, »p« prerez."""
    out = []
    for k, s in S.items():
        vr, *x = k.split("|")
        if vr == "reženj": out.append((REZ_IME[x[0]], "pljuca", x[0], "c", s))
        elif vr == "prerez": out.append((REZ_IME[x[0]] + " cut (lastno)", "pljuca-p", x[0], "p", s))
        elif vr == "seg": i = "bav".index(x[0]); out.append((SEG[x[1]][1 + i], ("dihalna-v", "pljucna-arterija-v", "pljucna-vena-v")[i], ("bronhiji", "pljucne-arterije", "pljucne-vene")[i], "c", s))
        else: ime, tk, de = {"sapnik": ("Trachea", "dihalna", "sapnik"), "bronhiji": ("Main and lobar bronchi (lastno)", "dihalna", "bronhiji"), "arterija": ("Pulmonary trunk (lastno)", "pljucna-arterija", "pljucne-arterije"), "vena": ("Pulmonary veins (lastno)", "pljucna-vena", "pljucne-vene")}[vr.rstrip("P")]; p = vr.endswith("P"); out.append((ime.replace(" (lastno)", "") + " cut (lastno)" if p else ime, tk + "-p" if p else tk, de, "p" if p else "c", s))
    return out
