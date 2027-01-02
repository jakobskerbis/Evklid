# Smer mišičnih vlaken iz kit: na površini vsake mišice reši Laplaceovo enačbo φ (0 na kitah enega konca, 1 na kitah
# drugega), nato pa prečni koordinati u in v, ki sta vzdolž ∇φ nespremenjeni. Proge v senčilniku (public/3d/tkiva.js)
# tečejo po u in v = stalna, zato gredo snopi od kite do kite, se ob kiti zožijo in pri pahljačastih mišicah razprejo.
# Ploščate mišice trebuha in prsnega koša, krožne in obrazne mišice v viru nimajo kit na koncih; zanje je smer vlaken
# podana po anatomiji (SMERI). Vlakna leve strani; desna je zrcalna.
# Zagon: python vlakna.py <mapa iz izvleci_materiale.py>   → <mapa>/misice-uv.bin (na trikotnik 6 × float32: u, v oglišč)
import json, os, re, sys
from multiprocessing import Pool
os.environ.setdefault("OMP_NUM_THREADS", "1")
import numpy as np
import scipy.sparse as sp
from scipy.sparse.csgraph import connected_components, dijkstra
from scipy.sparse.linalg import splu

mapa = sys.argv[1]
opis = json.load(open(os.path.join(mapa, "misice.json"), encoding="utf-8"))
T = np.memmap(os.path.join(mapa, "misice.bin"), "<f4", "r").reshape(-1, 10)
KITA = re.compile(r"^Tendon")
MISICNO = re.compile(r"^(Tendon|Fascia|Ligament|Bursa|Cartilage|Articular capsule)")


# (vzorec, vrsta, kot): »trup« = okrog navpične osi telesa, kot navzgor od smeri naprej proti sredini; »obroč« = okrog
# osi, ki je na mišico pravokotna; »prsni koš« = kot »trup«, a okrog sredine mišice (rebra segajo do hrbtenice);
# »stalna« = smer v prostoru (vstran, gor, naprej); »pahljača« = iz točke v škatli mišice (od sredine telesa vstran, gor,
# naprej; 0–1); »kupola« = od rebrnega roba proti kitnemu središču.
SMERI = [
    (r"^External abdominal oblique", "trup", -50),
    (r"^Internal abdominal oblique", "trup", 45),
    (r"^Transversus abdominis|pharyngeal constrictor|^Buc+inator", "trup", 0),
    (r"^Serratus anterior", "trup", -20),
    (r"^External intercostal", "prsni koš", -50),
    (r"^(Internal|Innermost) intercostal", "prsni koš", 45),
    (r"^Supinator", "prsni koš", -45),
    (r"^Rectus abdominis|head of gastrocnemius", "stalna", (0, 1, 0)),
    (r"^Gluteus maximus", "stalna", (0.72, -0.69, 0.1)),
    (r"^Platysma", "stalna", (-0.35, 0.9, 0.25)),
    (r"^Mylohyoid", "stalna", (1, 0.2, 0), (0, 1, 0)),   # vodoravna plošča: zunanja stran je zgornja
    (r"^Hyoglossus", "stalna", (0, 1, 0.1)),
    (r"^Superficial part of masseter", "stalna", (0, -0.85, -0.5)),
    (r"^Adductor magnus", "pahljača", (0.0, 1.0, 0.5)),
    # spodnji del trapezaste mišice (v viru zmotno »descending«): od trnov prsnih vretenc navzgor in vstran h grebenu lopatice
    (r"^Descending part of trapezius", "pahljača", (0.55, 1.0, 0.5)),
    (r"^Transversus thoracis", "pahljača", (0.0, -0.1, 0.8)),   # od spodnje prsnice navzgor in vstran k rebrom 2–6
    (r"^Genioglossus", "pahljača", (0.5, 0.0, 1.0)),
    (r"^Diaphragm", "kupola", 0),
    (r"^Orbicularis oris|orbicularis oculi|anal sphincter", "obroč", 0),
    (r"^Quadratus femoris", "stalna", (1, -0.1, 0.1)),
    (r"^Occipitalis|^Frontalis", "stalna", (0, 1, 0)),
]


def dana_smer(ime, P, F, g, A, kita):
    zadetek = next((x for x in SMERI if re.search(x[0], ime)), None)
    if not zadetek:
        return None
    c = P[F].mean(1); n = np.cross(P[F[:, 1]] - P[F[:, 0]], P[F[:, 2]] - P[F[:, 0]])
    n /= np.maximum(np.linalg.norm(n, axis=1), 1e-14)[:, None]
    y = np.array([0.0, 1.0, 0.0]); stran = np.where(c[:, 0] >= 0, 1.0, -1.0)[:, None]
    prerez = np.zeros(len(F), bool)
    if zadetek[1] in ("trup", "prsni koš"):
        lo, hi = c.min(0), c.max(0); okrog = zadetek[1] == "prsni koš"
        os_z = (lo[2] + hi[2]) / 2 if okrog else np.quantile(c[:, 2], 0.05) - 0.02   # trup: hrbtenica za mišico
        os_x = (lo[0] + hi[0]) / 2 if ime.startswith("Supinator") else 0.0
        r = np.stack([c[:, 0] - os_x, 0 * c[:, 0], c[:, 2] - os_z], 1); r /= np.linalg.norm(r, axis=1)[:, None]
        t = np.cross(y, r) * -stran; k = np.radians(zadetek[2]); s = np.cos(k) * t + np.sin(k) * y
    elif zadetek[1] == "obroč":
        s0 = P.mean(0) * ([0, 1, 1] if "oris" in ime else [1, 1, 1])
        o = np.linalg.svd(P - P.mean(0), full_matrices=False)[2][2]
        r = np.broadcast_to(o, c.shape); s = np.cross(o, c - s0)
    elif zadetek[1] == "pahljača":
        q = np.abs(P[:, 0]); d = np.array(zadetek[2])
        t0 = np.array([q.min(), P[:, 1].min(), P[:, 2].min()]) + d * np.array([np.ptp(q), np.ptp(P[:, 1]), np.ptp(P[:, 2])])
        s = c - t0 * np.array([1.0 if c[:, 0].mean() >= 0 else -1.0, 1, 1])
        r = np.stack([c[:, 0], 0 * c[:, 0], c[:, 2]], 1)
    elif zadetek[1] == "kupola":
        t0 = np.average(c[kita], axis=0, weights=A[kita]); t0[1] = P[:, 1].max() + 0.02
        s = c - t0; r = c - np.array([0, P[:, 1].mean() - 0.03, t0[2]])
        prerez = (P[F][:, :, 0].min(1) < 0) & (P[F][:, :, 0].max(1) >= 0) & (c[:, 2] < t0[2])   # razpon kota ima zadaj skok
    else:
        d = np.array(zadetek[2], float); r = np.stack([c[:, 0], 0 * c[:, 0], c[:, 2]], 1) if len(zadetek) < 4 else np.broadcast_to(np.array(zadetek[3], float), c.shape)
        s = np.concatenate([stran * d[0], np.full_like(stran, d[1]), np.full_like(stran, d[2])], 1)
    s = s - np.einsum("tk,tk->t", s, n)[:, None] * n; s /= np.maximum(np.linalg.norm(s, axis=1), 1e-9)[:, None]
    e = np.cross(n, s) * np.where(np.einsum("tk,tk->t", n, r) >= 0, 1.0, -1.0)[:, None]
    # najmanjši kvadrati: vzdolž vlaken se u ne spreminja, prečno narašča kot razdalja
    A = np.where(prerez, 1e-6 * A, A)
    ds, de = np.einsum("tk,tik->ti", s, g), np.einsum("tk,tik->ti", e, g); nv = len(P)
    M = matrika(F, 6 * np.einsum("ti,tj,t->tij", ds, ds, A) + np.einsum("ti,tj,t->tij", de, de, A), nv) + 1e-7 * sp.identity(nv)
    b = np.bincount(F.ravel(), (de * A[:, None]).ravel(), nv)
    return np.stack([splu(M.tocsc()).solve(b), np.zeros(nv)], 1)


def gradienti(P, F):
    a, b, c = P[F[:, 0]], P[F[:, 1]], P[F[:, 2]]
    n = np.cross(b - a, c - a); A2 = np.maximum(np.linalg.norm(n, axis=1), 1e-14); n /= A2[:, None]
    g = np.stack([np.cross(n, c - b), np.cross(n, a - c), np.cross(n, b - a)], 1) / A2[:, None, None]
    return g, A2 / 2


def matrika(F, K, nv):
    i = np.repeat(F, 3, 1).ravel(); j = np.tile(F, (1, 3)).ravel()
    return sp.csr_matrix((K.ravel(), (i, j)), (nv, nv))


def resi(L, vezani, vred):
    nv = L.shape[0]; prost = np.ones(nv, bool); prost[vezani] = False
    x = np.zeros((nv,) + vred.shape[1:]); x[vezani] = vred
    if prost.any():
        A = (L[prost][:, prost] + 1e-10 * sp.identity(int(prost.sum()))).tocsc()
        x[prost] = splu(A).solve(-(L[prost][:, vezani] @ vred))
    return x


def misica(ime):
    o = opis[ime]
    K = np.array(T[o["od"]:o["od"] + o["n"]], np.float64)
    uv = np.zeros((len(K), 3, 2), np.float32)
    if all(MISICNO.match(m or "Tendon") for m in o["materiali"]):
        return ime, uv, None
    V = K[:, :9].reshape(-1, 3)
    _, prva, nazaj = np.unique(np.round(V * 2e5).astype(np.int64), axis=0, return_index=True, return_inverse=True)
    P = V[prva]; F = nazaj.reshape(-1, 3)
    kita = np.array([bool(KITA.match(m)) for m in o["materiali"]] + [False])[K[:, 9].astype(int)]
    dobri = (F[:, 0] != F[:, 1]) & (F[:, 1] != F[:, 2]) & (F[:, 0] != F[:, 2])
    F, kita = F[dobri], kita[dobri]; nv = len(P)
    g, A = gradienti(P, F); A = np.maximum(A, 1e-12)
    e = np.concatenate([F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]])
    d = np.linalg.norm(P[e[:, 0]] - P[e[:, 1]], axis=1) + 1e-9
    G = sp.csr_matrix((d, (e[:, 0], e[:, 1])), (nv, nv)); G = G.maximum(G.T)
    _, kos = connected_components(G, directed=False)
    sredisce = np.average(P[F].mean(1), axis=0, weights=A)
    izhod = np.zeros((nv, 2)); poli = "kiti"
    dana = dana_smer(ime, P, F, g, A, kita)
    if dana is not None:
        izhod, poli = dana, "dana"
    for k in range(kos.max() + 1 if dana is None else 0):   # ločene glave iste mišice vsaka zase
        vk = np.where(kos == k)[0]
        if len(vk) < 12:
            continue
        fk = kos[F[:, 0]] == k
        nov = np.full(nv, -1); nov[vk] = np.arange(len(vk))
        f, p, gk, Ak, kk = nov[F[fk]], P[vk], g[fk], A[fk], kita[fk]
        n = len(vk); Gk = G[vk][:, vk]
        vkita = np.zeros(n, bool); vkita[f[kk].ravel()] = True
        A0 = B0 = None
        if vkita.any() and not vkita.all():
            _, kosk = connected_components(Gk[vkita][:, vkita], directed=False)
            iv = np.where(vkita)[0]
            C = np.array([p[iv[kosk == c]].mean(0) for c in range(kosk.max() + 1)])
            w = np.bincount(kosk).astype(float)
            C, w, ozn = C[w >= max(3, 0.03 * w.sum())], w[w >= max(3, 0.03 * w.sum())], np.where(w >= max(3, 0.03 * w.sum()))[0]
            if len(C) >= 2:
                D = np.linalg.norm(C[:, None] - C[None], axis=2); i, j = np.unravel_index(D.argmax(), D.shape)
                blizuA = D[i] <= D[j]
                A0 = iv[np.isin(kosk, ozn[blizuA])]; B0 = iv[np.isin(kosk, ozn[~blizuA])]
            else:
                B0 = iv[kosk == ozn[0]] if len(ozn) else None
        if B0 is None:                       # brez kit: konca po glavni osi tega dela (snopa, glave)
            t = p @ np.linalg.svd(p - p.mean(0), full_matrices=False)[2][0]; q = np.quantile(t, [0.04, 0.96]); A0, B0 = np.where(t <= q[0])[0], np.where(t >= q[1])[0]; poli = "os"
        elif A0 is None:                     # ena kita: drugi konec je najbolj oddaljen po površini
            r = dijkstra(Gk, directed=False, indices=B0, min_only=True); r[~np.isfinite(r)] = 0
            A0 = np.where(r >= 0.9 * r.max())[0]; poli = "ena"
        A0 = np.setdiff1d(A0, B0)
        if not len(A0) or not len(B0):
            continue
        L = matrika(f, np.einsum("tik,tjk,t->tij", gk, gk, Ak), n)
        vez = np.concatenate([A0, B0]); fi = resi(L, vez, np.r_[np.zeros(len(A0)), np.ones(len(B0))][:, None])[:, 0]
        # smer na trikotnik: gradient φ; na kitah (φ stalen) zelo šibka utež, tam odloča gladkost
        s = np.einsum("tik,ti->tk", gk, fi[f]); m = np.linalg.norm(s, axis=1); s /= np.maximum(m, 1e-12)[:, None]
        ut = np.where(m > 1e-3 * np.median(m[m > 0]) if (m > 0).any() else False, 1.0, 0.0)
        ds = np.einsum("tk,tik->ti", s, gk)
        os_ = np.average(s, axis=0, weights=Ak * ut + 1e-15); os_ /= max(np.linalg.norm(os_), 1e-9)
        # prečni osi: širina (največja razsežnost pravokotno na vlakna) in debelina
        q = p - p.mean(0); q = q - np.outer(q @ os_, os_); _, _, E = np.linalg.svd(q, full_matrices=False)
        # Najmanjši kvadrati: vzdolž vlaken se u in v ne spreminjata, prečno pa naraščata kot razdalja v smeri E. Samo robni
        # pogoj na sredini mišice ne zadošča: pri mišici z več trebuhi bi bila u in v drugod stalna in vlaken ne bi bilo.
        M = matrika(f, np.einsum("ti,tj,t->tij", ds, ds, Ak * ut) + 0.03 * np.einsum("tik,tjk,t->tij", gk, gk, Ak), n) + 1e-9 * sp.identity(n)
        cilj = E[:2][None] - np.einsum("ek,tk->te", E[:2], s)[:, :, None] * s[:, None, :] * ut[:, None, None]
        b = 0.03 * np.einsum("tek,tik,t->tie", cilj, gk, Ak)
        b = np.stack([np.bincount(f.ravel(), b[:, :, e].ravel(), n) for e in (0, 1)], 1)
        x = splu(M.tocsc()).solve(b)
        izhod[vk] = x - x.mean(0) + ((p.mean(0) - sredisce) @ E[:2].T if n < nv else 0)
    r = izhod[nazaj].reshape(-1, 3, 2)
    lo, hi = np.quantile(izhod, [0.002, 0.998], axis=0); sirina = max(hi - lo)
    # ves razpon barve oglišča (±127) za vsako mišico; koliko snopov je to, pove »vl« v atlas-strukture.json: širše mišice
    # imajo več in debelejših snopov (20 mm: 11, 190 mm: 32)
    snopov = int(np.clip(8 + 0.16 * sirina * 1000, 8, 32).round())
    return ime, (((r - (lo + hi) / 2) / max(sirina, 1e-6)) * 254).astype(np.float32), [poli, round(float(sirina) * 1000, 1), snopov]


if __name__ == "__main__":
    ven = np.zeros((len(T), 6), "<f4"); izv = {}
    with Pool(4) as pool:
        for ime, uv, pod in pool.imap_unordered(misica, list(opis), chunksize=4):
            ven[opis[ime]["od"]:opis[ime]["od"] + opis[ime]["n"]] = uv.reshape(-1, 6)
            if pod:
                izv[ime] = pod
    assert np.isfinite(ven).all()
    ven.tofile(os.path.join(mapa, "misice-uv.bin"))
    json.dump(izv, open(os.path.join(mapa, "misice-vlakna.json"), "w"), ensure_ascii=False)
    st = [v[0] for v in izv.values()]
    print({s: st.count(s) for s in set(st)}, "širina mm:", np.quantile([v[1] for v in izv.values()], [0, 0.5, 0.95, 1]))
