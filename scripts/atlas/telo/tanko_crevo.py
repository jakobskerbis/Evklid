"""Tanko črevo atlasa telesa. Vir (Z-Anatomy) ima za tešče in vito črevo eno samo oglato cev z režami (990 trikotnikov);
tu zrase nova: vrv med koncem dvanajstnika in slepim črevesom se daljša v prostem prostoru trebuha, zanke se odrivajo med
seboj, od sosednjih organov in od trebušne stene ter se upirajo ostrim zavojem. Cev se ob stiku zank splošči.
Globina vrvi se spreminja počasi, zato ležijo zanke druga ob drugi in ne tonejo strmo v globino (tam bi bile videti
odrezane). Od zank do korena ob hrbtenici gre oporek (Mesentery), list potrebušnice z maščevjem in žilami.
Prvih 42 % dolžine je tešče črevo (Jejunum), preostanek vito (Ileum). Dolžina je krajša kot v telesu (približno 2,9 m
namesto 5–7 m), ker je v trebuhu vira le 1,1 L prostora in bi bile tanjše zanke videti kot vrvi.

Zagon: node scripts/atlas/telo/tanko_crevo.mjs izvoz <mapa> [organi.glb z virom oblike]
       python scripts/atlas/telo/tanko_crevo.py <mapa>          (numpy, scipy, scikit-image, numba; približno 3 min)
       node scripts/atlas/telo/tanko_crevo.mjs vstavi <mapa>"""
import json, os, re, sys
import numba as nb
import numpy as np
from scipy import ndimage as nd
from scipy.interpolate import CubicSpline, LinearNDInterpolator
from scipy.sparse.csgraph import connected_components
from scipy.spatial import Delaunay
from skimage.measure import find_contours

LO, HI, H = np.array([-120.0, 850, -60]), np.array([125.0, 1150, 115]), 1.5  # mreža prostora trebuha (mm; x levo, y gor, z naprej)
S = np.ceil((HI - LO) / H).astype(int)
R, SEME, POLNOST, DS = 8.5, 5, 0.72, 3.4  # polmer pri rasti (mm), seme, delež zapolnjenega prostora, korak vrvi (mm)
R_CEVI = 9.6  # polmer cevi teščega črevesa (proti koncu vitega se zoži za 12 %)
ZACETEK = np.array([(17, 1091, 41), (25, 1091, 41), (34, 1086, 42)], float)  # v koncu dvanajstnika
ZAVOJ, DOSEG, ODBOJ, TOGOST = 1.6, (1, 2, 4), 0.3, 0.45  # najmanjši polmer zavoja srednje črte (v polmerih cevi), doseg togosti (v korakih vrvi), odboj v zavoju, togost
KONEC = np.array([(-60, 968, 36), (-69, 970, 32), (-77, 972, 27)], float)  # skozi notranjo steno slepega črevesa
LEGA, UMIRITEV = 0.15, (0.08, 1.5)  # teža lege v čelni ravnini med rastjo; na koncu šibkejša, stene prostora pa trše, da zanka ne ostane v sosedu
NE_OVIRA = re.compile("Jejunum|Ileum|Mesentery|Mesocol|taenia|Lesser omentum|Meso-app")
ZA_OPOREKOM = re.compile("Duodenum|Ureter|kidney|Abdominal aorta|vena cava|[Cc]ommon iliac")
OVIRA_ZILE = re.compile("Abdominal aorta|vena cava|[Ii]liac|[Rr]enal|Inferior epigastric|Superior mesenteric (artery|vein)$")


def vzorci(t, k=0.8):
    rob = np.linalg.norm(t - np.roll(t, 1, 1), axis=2).max(1)
    n, izhod = np.clip(np.ceil(rob / k).astype(int), 1, 200), []
    for m in np.unique(n):
        i, j = np.meshgrid(np.arange(m + 1), np.arange(m + 1))
        w = i + j <= m
        u, v, q = (i[w] / m)[None, :, None], (j[w] / m)[None, :, None], t[n == m]
        izhod.append((q[:, None, 0] * (1 - u - v) + q[:, None, 1] * u + q[:, None, 2] * v).reshape(-1, 3))
    return np.concatenate(izhod)


def v_mrezo(p):
    q = np.floor((p - LO) / H).astype(int)
    g = np.zeros(S, bool)
    g[tuple(q[((q >= 0) & (q < S)).all(1)].T)] = True
    return g


def ovire(mapa):
    """Zasedene celice sosednjih organov, oblika prejšnjega črevesa, organi, ki ležijo za opornjakom, in obris oporka slepiča."""
    blok, crevo, zadnji, mezo = np.zeros(S, bool), None, np.zeros(S, bool), np.zeros(S[:2], bool)
    for s in ("organi", "okostje", "misice", "zile", "sklepi", "zenski"):
        a, j = np.fromfile(f"{mapa}/{s}.bin", "f4").reshape(-1, 3, 3) * 1000, json.load(open(f"{mapa}/{s}.json"))
        for ime, (od, n) in j.items():
            t = a[od : od + n]
            if s == "organi" and ime == "Jejunum":
                crevo = v_mrezo(vzorci(t))
            if s == "organi" and "Meso-app" in ime:
                mezo |= v_mrezo(vzorci(t)).any(2)
            if (s == "organi" and NE_OVIRA.search(ime)) or (s == "zile" and not OVIRA_ZILE.search(ime)):
                continue
            if (t.reshape(-1, 3).max(0) >= LO).all() and (t.reshape(-1, 3).min(0) <= HI).all():
                g = v_mrezo(vzorci(t))
                blok |= g
                if ZA_OPOREKOM.search(ime):
                    zadnji |= g
                if ime == "Greater omentum":  # črevo ne gre okoli roba pečice pred njo: zaprto je vse pred njo, tudi 15 mm ob robu
                    spredaj = np.where(g.any(2), S[2] - 1 - g[:, :, ::-1].argmax(2), 0)
                    d, (a1, a2) = nd.distance_transform_edt(~g.any(2), return_indices=True)
                    blok |= (np.arange(S[2]) >= spredaj[a1, a2][:, :, None]) & (d * H < 15)[:, :, None]
    return blok, crevo, zadnji, mezo


def prostor(blok, crevo):
    """Prosti prostor okrog prejšnjega črevesa: njegova izbočena lupina + 10 mm, brez sosednjih organov."""
    p = LO + (np.argwhere(crevo) + 0.5) * H
    d = p - p.mean(0)
    lupina = Delaunay((p + d * 10 / np.linalg.norm(d, axis=1, keepdims=True))[::7])
    g = np.stack(np.meshgrid(*[LO[k] + (np.arange(S[k]) + 0.5) * H for k in range(3)], indexing="ij"), -1)
    v = lupina.find_simplex(g.reshape(-1, 3)).reshape(S) >= 0
    oznake, n = nd.label(v & (nd.distance_transform_edt(~blok) * H > 4.5))
    st = np.bincount(oznake[crevo], minlength=n + 1)
    st[0] = 0
    return (nd.distance_transform_edt(oznake != st.argmax()) * H < 4.5) & v & ~blok


@nb.njit(fastmath=True)
def vrednost(F, x, lo, h, s):
    i, f, r = np.empty(3, np.int64), np.empty(3), np.zeros(F.shape[3])
    for k in range(3):
        v = min(max((x[k] - lo[k]) / h - 0.5, 0), s[k] - 1.001)
        i[k] = int(v)
        f[k] = v - i[k]
    for a in range(2):
        for b in range(2):
            for c in range(2):
                w = (f[0] if a else 1 - f[0]) * (f[1] if b else 1 - f[1]) * (f[2] if c else 1 - f[2])
                for e in range(F.shape[3]):
                    r[e] += w * F[i[0] + a, i[1] + b, i[2] + c, e]
    return r


@nb.njit(fastmath=True)
def korak(X, R, F, lo, h, s, ds, togost, lega, stena, zavoj, doseg, odboj):
    n = len(X)
    D = np.zeros((n, 3))
    # zavoj: najmanjši polmer zavoja: bližnji točki vrvi ne smeta bliže, kot dovoli krog s tem polmerom
    for i in range(n):
        for j in range(i + 1, n):
            dolz = (j - i) * ds
            if dolz < 2.9 * ds:
                continue
            dalec = dolz >= 3.14159 * zavoj
            m = 2 * R + 0.6 if dalec else min(2 * R + 0.6, 2 * zavoj * np.sin(dolz / (2 * zavoj)))
            a = X[i] - X[j]
            q = a[0] * a[0] + a[1] * a[1] + a[2] * a[2]
            if q < m * m:
                q = np.sqrt(q) + 1e-6
                w = (0.42 if dalec else odboj) * (m - q) / q
                for c in range(3):
                    D[i, c] += w * a[c]
                    D[j, c] -= w * a[c]
        v = vrednost(F, X[i], lo, h, s)
        m = R + 0.4 - v[0]
        if m > 0:
            g = np.sqrt(v[1] ** 2 + v[2] ** 2 + v[3] ** 2) + 1e-3
            for c in range(3):
                D[i, c] += stena * min(m, 6.0) * v[1 + c] / g
    for i in range(1, n):  # dolžina odsekov
        a = X[i] - X[i - 1]
        q = np.sqrt(a[0] ** 2 + a[1] ** 2 + a[2] ** 2) + 1e-6
        w = 0.45 * (q - ds) / q
        for c in range(3):
            D[i, c] -= w * a[c]
            D[i - 1, c] += w * a[c]
    for k in doseg:  # togost proti upogibu; daljši doseg zavoj raztegne
        for i in range(k, n - k):
            for c in range(3):
                u = togost * (0.5 * (X[i - k, c] + X[i + k, c]) - X[i, c]) / k
                D[i, c] += u  # upogibna sila z odzivom na sosedah: ukrivljenost se porazdeli, namesto da se zbere v kolenu
                D[i - k, c] -= 0.5 * u
                D[i + k, c] -= 0.5 * u
    for k in (3, 6, 10):  # lega v čelni ravnini: globina se spreminja počasi
        for i in range(k, n - k):
            D[i, 2] += lega * (0.5 * (X[i - k, 2] + X[i + k, 2]) - X[i, 2])
    return D


def enakomerno(P, ds):
    s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))]
    u = np.linspace(0, s[-1], max(2, int(round(s[-1] / ds)) + 1))
    return np.stack([np.interp(u, s, P[:, k]) for k in range(3)], 1)


def krivulja(P, ds):
    t = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))]
    return enakomerno(CubicSpline(t, P)(np.linspace(0, t[-1], int(t[-1] * 20))), ds)


def zrasti(obm):
    g = np.random.default_rng(SEME)
    F = nd.gaussian_filter((nd.distance_transform_edt(obm) - nd.distance_transform_edt(~obm)) * H, 1.0)
    F = np.concatenate([F[..., None], np.stack(np.gradient(F, H), -1)], -1)
    z, k = krivulja(ZACETEK, DS)[:2], krivulja(KONEC, DS)[-2:]
    X = krivulja(np.vstack([ZACETEK, [(35, 1050, 50), (5, 1000, 50), (-25, 960, 45)], KONEC]), DS)
    cilj, it, konec = int(POLNOST * obm.sum() * H**3 / (np.pi * R * R) / DS), 0, 0
    while konec < 3000:
        zrasla = len(X) >= cilj
        D = korak(X, R, F, LO, H, S, DS, TOGOST * (1 if not zrasla else 0.9 if konec < 1500 else 0.67), *((LEGA, 0.9) if konec < 1500 else UMIRITEV), ZAVOJ * R, DOSEG, ODBOJ)
        if not zrasla:
            D += g.normal(size=X.shape) * 0.12
        X = X + D * np.minimum(1, 1.5 / (np.linalg.norm(D, axis=1, keepdims=True) + 1e-9))
        X[:2], X[-2:] = z, k
        it += 1
        if zrasla:
            konec += 1
        elif it % 4 == 0:
            i = int(g.integers(4, len(X) - 5))
            X = np.insert(X, i, (X[i - 1] + X[i]) / 2 + g.normal(size=3) * 0.3, axis=0)
    return X


def cev(C, blok, ds, m):
    """Obroči cevi okrog srednje črte C (korak 1 mm); ob sosednji zanki, zavoju in steni se polmer zmanjša."""
    g, L = np.random.default_rng(7), len(C) - 1
    T = np.gradient(C, axis=0)
    T /= np.linalg.norm(T, axis=1, keepdims=True)
    K = np.gradient(nd.gaussian_filter1d(T, 3, axis=0), axis=0)
    gost = np.r_[0, np.cumsum(0.55 + 14 * nd.gaussian_filter1d(np.linalg.norm(K, axis=1), 4))[:-1]]  # v ovinkih so obroči gostejši
    i = np.interp(np.linspace(0, gost[-1], int(round(L / ds)) + 1), gost, np.arange(L + 1))
    q = i.round().astype(int)
    P, t, kk = C[q], T[q], K[q]
    U = np.zeros_like(P)
    a = np.cross(t[0], [0, 0, 1.0])
    U[0] = a / np.linalg.norm(a)
    for j in range(1, len(P)):  # okvir brez zasuka
        v = U[j - 1] - t[j] * (U[j - 1] @ t[j])
        U[j] = v / np.linalg.norm(v)
    fi = np.arange(m) / m * 2 * np.pi
    smer = U[:, None] * np.cos(fi)[None, :, None] + np.cross(t, U)[:, None] * np.sin(fi)[None, :, None]
    valovi = nd.gaussian_filter1d(g.normal(size=L + 400), 14)[200 : 201 + L]
    valovi /= valovi.std()
    polmer = lambda x: R_CEVI * (1.07 - 0.12 * np.clip((x / L - 0.25) / 0.4, 0, 1)) * (1 + 0.045 * valovi[np.clip(np.round(x).astype(int), 0, L)])
    r = polmer(i) * np.where(i < 24, 0.55 + 0.45 * i / 24, 1) * np.where(i > L - 26, 0.62 + 0.38 * (L - i) / 26, 1)
    t0 = np.repeat(r[:, None], m, 1)
    ku = np.einsum("nmk,nk->nm", smer, kk)
    meja = np.where(ku > 1e-4, 0.74 / np.maximum(ku, 1e-4), 99.0)  # znotraj zavoja se cev ne prekriva
    J = np.arange(0, L + 1, 3)
    CJ, RJ = C[J], polmer(J.astype(float))
    for n in range(len(P)):  # stik z drugo zanko: ploskev med njima
        ok = np.abs(J - i[n]) > 3.3 * R_CEVI
        d = CJ[ok] - P[n]
        dd = np.linalg.norm(d, axis=1)
        s = dd < 3.2 * R_CEVI
        if s.any():
            c = smer[n] @ (d[s] / dd[s][:, None]).T
            x = (dd[s] ** 2 + r[n] ** 2 - RJ[ok][s] ** 2 - 0.8 * dd[s]) / (2 * dd[s])
            meja[n] = np.minimum(meja[n], np.where(c > 0.05, x / np.maximum(c, 0.05), 99).min(1))
    w = np.linspace(0.25, 1.05, 18)
    D = nd.gaussian_filter(nd.distance_transform_edt(~blok) * H, 0.5)  # šibko glajenje: tanka stena (velika pečica) mora ostati zaznavna
    tik = vzorec(D, P[:, None, None] + smer[:, :, None] * (t0[:, :, None, None] * w[None, None, :, None])) < 0.9
    prej = np.where(tik.any(2), w[tik.argmax(2)] - 0.045, 99)
    meja = np.minimum(meja, np.where(((i > 10) & (i < L - 14))[:, None], np.maximum(prej * t0, 0.35 * t0), 99))
    b = 1.7
    tt = np.maximum(-b * np.log(np.exp(-t0 / b) + np.exp(-np.minimum(meja, 60) / b)), 0.35 * t0)
    Q = P[:, None] + smer * nd.gaussian_filter(tt, (2.6 / ds, m / 26), mode=("nearest", "wrap"))[:, :, None]
    # na notranji strani zavoja se obroči zgostijo in stena zaščipne: tam se mreža zgladi v zaobljeno sedlo
    for _ in range(int(290 / ds**2)):  # doseg glajenja raste s korenom števila korakov, zato je v obeh naborih enak
        korak_o = np.linalg.norm(np.roll(Q, -1, 0) - np.roll(Q, 1, 0), axis=2) / 2
        g_ = np.clip((0.75 - korak_o / np.median(korak_o)) / 0.4, 0, 1)
        g_ = nd.gaussian_filter(g_, (1.5, m / 20), mode=("nearest", "wrap"))[:, :, None]
        g_[:3] = g_[-3:] = 0
        sosedi = (np.roll(Q, 1, 0) + np.roll(Q, -1, 0) + np.roll(Q, 1, 1) + np.roll(Q, -1, 1)) / 4
        Q = Q + 0.6 * np.minimum(1, 1.6 * g_) * (sosedi - Q)
    return Q


KOREN = np.array([(24, 1080), (4, 1040), (-26, 1000), (-52, 976)], float)  # od dvanajstnika do slepega črevesa (x, y)
DEBLO = np.array([(-8.5, 1072), (-8, 1048), (-15, 1022), (-34, 1003), (-52, 990)], float)  # zgornja oporkova arterija, kot v plasti žil


def oporek(C, cevka, blok, zadnji, mezo, obm, ds):
    """List za zankami: pahljača od črevesa do korena na zadnji steni. Je višinsko polje nad čelno ravnino, zato zank ne reže in se
    ne prepogiba sam vase. Vrne (V, N, I, debelina maščobe 0 … 1), površina je sklenjena."""
    q = np.floor((cevka - LO) / H).astype(int)
    zadaj = np.full(obm.shape[:2], np.inf)  # zadnja površina zank (cev je ob organih sploščena, zato šteje njena mreža)
    np.minimum.at(zadaj, (q[:, 0], q[:, 1]), cevka[:, 2])
    zadaj = np.where(np.isfinite(zadaj), zadaj, nd.grey_erosion(zadaj, size=(3, 3)))
    krog = lambda mm: np.hypot(*np.mgrid[-mm:mm + 1:H, -mm:mm + 1:H]) <= mm
    obris = nd.binary_fill_holes(nd.binary_closing(np.isfinite(zadaj), krog(14)))
    obris = nd.gaussian_filter(nd.binary_erosion(obris, krog(5)).astype("f4"), 3 / H) > 0.5
    ravnina = LO[:2] + (np.stack(np.indices(obris.shape), -1) + 0.5) * H
    for konec in (np.vstack([ZACETEK, C[:22]]), KONEC):  # prehod iz dvanajstnika in vstop v slepo črevo ostaneta odkrita
        for t in konec:
            obris &= np.hypot(*(ravnina - t[:2]).transpose(2, 0, 1)) > 13
    ozn, _ = nd.label(obris)
    obris = ozn == np.bincount(ozn[obris]).argmax()
    # koren: poševna črta na zadnji steni
    u = np.linspace(0, 1, 60)
    xy = CubicSpline(np.linspace(0, 1, len(KOREN)), KOREN)(u)
    k = np.floor((xy - LO[:2]) / H).astype(int)
    stolp = nd.binary_dilation(obm, iterations=2)[k[:, 0], k[:, 1]]
    zk = np.where(stolp.any(1), LO[2] + (stolp.argmax(1) + 2.5) * H, np.nan)
    zk = nd.gaussian_filter1d(np.interp(u, u[~np.isnan(zk)], zk[~np.isnan(zk)]), 5, mode="nearest")
    # gladka ploskev za najbolj zadnjimi zankami
    f = nd.grey_erosion(zadaj, size=(int(12 / H),) * 2)
    f = nd.gaussian_filter(f[tuple(nd.distance_transform_edt(~np.isfinite(f), return_distances=False, return_indices=True))], 6 / H)
    # organi ob zadnji steni (dvanajstnik, arterije, sečevoda, mišice): list ostane pred njimi, v ozkem prostoru je tanjši
    zc = LO[2] + (np.arange(S[2]) + 0.2) * H
    st = np.where(zadnji | blok & (zc < f[:, :, None] + 4), zc, LO[2]).max(2)
    ob_dvanajstniku = np.hypot(*(ravnina - (6, 1063)).transpose(2, 0, 1)) < 16  # tu koren prečka vodoravni del dvanajstnika
    organ = nd.gaussian_filter(np.where(zadnji, zc, LO[2]).max(2), 0.7 / H)  # sprednja površina organov, ki je žile v listu ne prebodejo
    # nad vodoravnim delom dvanajstnika, kjer leži zanka za njegovo sprednjo steno, list ne more pred njim: tam je njegov zgornji rob; ob slepiču se konča pri oporku slepiča
    ovit = nd.binary_dilation((organ > nd.grey_erosion(zadaj, size=(3, 3)) + 2) & (ravnina[:, :, 1] > 1066), krog(4))
    obris = nd.gaussian_filter(nd.binary_opening(obris & ~ovit & ~nd.binary_closing(mezo, krog(4)), krog(5)).astype("f4"), 2 / H) > 0.5
    ozn, _ = nd.label(obris)
    obris = ozn == np.bincount(ozn[obris]).argmax()
    st = np.minimum(nd.grey_dilation(st, size=(9, 9)), nd.grey_erosion(zadaj, size=(3, 3)) - np.where(ob_dvanajstniku, 0.5, 0.7))  # kjer se zanka organa dotika, je pomembnejša zanka
    st = nd.gaussian_filter(st, 1 / H)
    globina = nd.distance_transform_edt(obris) * H
    # točke: rob obrisa in šestkotna mreža v njem
    rob = max(find_contours(obris.astype(float), 0.5), key=len)[:-1]
    n = int(len(rob) * H / ds)
    rob = nd.gaussian_filter1d(rob, 3 / H, axis=0, mode="wrap")[np.linspace(0, len(rob), n, False).astype(int)]
    m = np.stack(np.meshgrid(np.arange(0, obris.shape[0], ds / H), np.arange(0, obris.shape[1], ds * 0.866 / H), indexing="ij"), -1)
    m[:, 1::2, 0] += ds / H / 2
    m = m.reshape(-1, 2)
    p = np.vstack([rob, m[nd.map_coordinates(globina, m.T, order=1) > 0.6 * ds]])
    T = Delaunay(p).simplices
    T = T[nd.map_coordinates(obris.astype(float), p[T].mean(1).T, order=1) > 0.5]
    X = LO[:2] + (p + 0.5) * H
    raz = np.linalg.norm(X[:, None] - xy[None], axis=2)
    dk, ik = raz.min(1), raz.argmin(1)
    po = lambda F: nd.map_coordinates(F, p.T, order=1, mode="nearest")
    e = np.clip(po(globina) / 10, 0, 1)
    w = np.exp(-(dk / 16) ** 1.4)
    kot = np.arctan2(X[:, 1] - xy[30, 1], X[:, 0] - xy[30, 0])
    guba = np.sin(17 * kot + 1.5 * np.sin(3 * kot)) * np.clip(dk / 30, 0, 1) * e  # plitve gube, ki se od korena razpirajo proti zankam
    mast = nd.gaussian_filter(np.random.default_rng(3).normal(size=obris.shape), 3.2 / H)
    mast = po(mast / mast.std())
    z = (po(f) + 3 - 6.5 * e) * (1 - w) + zk[ik] * w - 2.0 * (1 + guba) - 0.3 * mast * e
    deb = 0.6 + 1.2 * e
    deb = np.clip((z - po(st)) / 2, 0.4, deb)
    z = np.maximum(z, po(st) + 2 * deb)
    # med točkami mreže bi zadnja stena zanke še lahko pogledala skozi list: tam se trikotnik pomakne nazaj
    tri = Delaunay(X)
    t = tri.find_simplex(cevka[:, :2])
    q, t = cevka[t >= 0], t[t >= 0]
    smejo = None
    for _ in range(3):
        b = np.einsum("nij,nj->ni", tri.transform[t, :2], q[:, :2] - tri.transform[t, 2])
        manjka = (np.c_[b, 1 - b.sum(1)] * (z - 2 * deb)[tri.simplices[t]]).sum(1) - (q[:, 2] - 0.9)
        smejo = manjka < 9 if smejo is None else smejo  # globlje je zanka za listom namenoma (prehod iz dvanajstnika, slepo črevo)
        ok, premik = (manjka > 0) & smejo, np.zeros(len(z))
        for k in range(3):
            np.maximum.at(premik, tri.simplices[t[ok], k], manjka[ok])
        for _ in range(2):  # sosednje točke gredo do polovice zraven, da ne nastane jamica, a ne v organ za listom
            sosed = np.zeros(len(z))
            for a_, b_ in ((0, 1), (1, 2), (2, 0), (1, 0), (2, 1), (0, 2)):
                np.maximum.at(sosed, T[:, a_], premik[T[:, b_]])
            premik = np.maximum(premik, np.minimum(0.5 * sosed, np.maximum(0, z - 2 * deb - po(organ))))
        z = z - premik
    V = np.vstack([np.c_[X, z], np.c_[X, z - 2 * deb]])
    v = p[T[:, 1]] - p[T[:, 0]], p[T[:, 2]] - p[T[:, 0]]
    T = np.where((v[0][:, 0] * v[1][:, 1] - v[0][:, 1] * v[1][:, 0] > 0)[:, None], T, T[:, ::-1])  # gleda naprej (+z)
    while True:
        usm = np.vstack([T[:, [0, 1]], T[:, [1, 2]], T[:, [2, 0]]]).tolist()
        kljuc = set(map(tuple, usm))
        r = np.array([x for x in usm if (x[1], x[0]) not in kljuc])
        oglisca, n = np.unique(r[:, 0], return_counts=True)
        if n.max() == 1:
            break
        # točka, v kateri se rob dotika samega sebe: ostane samo večji od obeh pahljač trikotnikov
        o = oglisca[n > 1][0]
        ob = np.flatnonzero((T == o).any(1))
        stik = [[len(set(T[a]) & set(T[b])) > 1 for b in ob] for a in ob]
        _, sk = connected_components(np.array(stik))
        T = np.delete(T, ob[sk != np.bincount(sk).argmax()], axis=0)
    h = len(p)
    I = np.vstack([T, T[:, ::-1] + h, np.c_[r[:, 1], r[:, 0], r[:, 0] + h], np.c_[r[:, 1], r[:, 0] + h, r[:, 1] + h]])
    N = np.zeros_like(V)
    fn = np.cross(V[I[:, 1]] - V[I[:, 0]], V[I[:, 2]] - V[I[:, 0]])
    for k in range(3):
        np.add.at(N, I[:, k], fn)
    N /= np.linalg.norm(N, axis=1, keepdims=True)
    # žile na hrbtni strani lista: ploskev zadaj kot funkcija lege
    zadnja, sprednja = LinearNDInterpolator(X, z - 2 * deb), LinearNDInterpolator(X, z)
    ovira = lambda q: nd.map_coordinates(organ, ((q - LO[:2]) / H - 0.5).T, order=1, mode="nearest")
    deblo = CubicSpline(np.linspace(0, 1, len(DEBLO)), DEBLO)(u)
    return V, N, I, np.tile(0.5 + 0.18 * mast - 0.12 * guba, 2), zile_oporka(rob * H + LO[:2] + 0.5 * H, deblo, (zadnja, sprednja, ovira), 7.0 if ds > 5 else 4.0, 4 if ds > 5 else 6)


def blago(P, strmina):
    """Globina žile z omejeno strmino: kotanje lista premosti, na grebenih ostane na površini."""
    d = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P[:, :2], axis=0), axis=1))]
    return (P[:, 2] + strmina * np.abs(d[:, None] - d[None])).min(1)


def zile_oporka(rob, koren, ploskve, ds, m):
    """Veje zgornjih oporkovih žil v opornjaku: debla od zgornje oporkove arterije, dve vrsti lokov (arkade) in ravne vejice do črevesa; vena ob vsakem deblu.
    Vrne (V, N, I, vrsta: 1 arterija, 2 vena); cevke so zaprte in napol potopljene v hrbtno stran lista,
    ob organih pa tanjše in v listu, da organa ne prebodejo."""
    ploskev, sprednja, ovira = ploskve
    g = np.random.default_rng(11)
    lom = np.r_[0, np.cumsum(np.linalg.norm(np.diff(np.vstack([rob, rob[:1]]), axis=0), axis=1))]
    na_robu = lambda s: np.stack([np.interp(s % lom[-1], lom, np.r_[rob[:, k], rob[0, k]]) for k in (0, 1)], -1)
    n = int(round(lom[-1] / 34))
    cilji = na_robu((np.arange(n) + 0.25 * g.uniform(-1, 1, n)) * lom[-1] / n)
    debla, pot = [], np.linspace(0, 1, 40)[:, None]
    for c in cilji:
        d = np.linalg.norm(koren - c, axis=1)
        if d.min() < 26 or c[1] > koren[0, 1]:  # nad deblom je prehod iz dvanajstnika; vstop v slepo črevo oskrbuje vitokolična arterija (plast žil)
            continue
        k = np.clip(d.argmin() - 10, 2, len(koren) - 16)              # veja izstopi iz debla više in teče poševno navzdol
        a, smer = koren[k], koren[min(k + 6, len(koren) - 1)] - koren[max(k - 6, 0)]
        b = a + smer / np.linalg.norm(smer) * 0.25 * np.linalg.norm(c - a) + 0.12 * (c - a)
        p = (1 - pot) ** 2 * a + 2 * pot * (1 - pot) * b + pot**2 * c
        if np.linalg.norm(p - KONEC[0, :2], axis=1).min() > 20:
            debla.append(p)
    cevke = [(koren[3:-3], 2.1, 1.2, 1), (koren[3:-3] - [4.6, 0], 2.5, 1.4, 2)]  # deblo arterije, vena na njeni desni
    for p in debla:
        p = p[: int(0.86 * len(p))]
        nor = np.gradient(p, axis=0)[:, ::-1] * [1, -1]
        nor /= np.linalg.norm(nor, axis=1, keepdims=True)
        cevke += [(p, 1.05, 0.7, 1), (p[1:] + nor[1:] * 2.1, 1.2, 0.8, 2)]
    for delez, r in ((0.62, 0.8), (0.84, 0.65)):                    # loka med sosednjima vejama, izbočena proti črevesu
        for p, q in zip(debla, debla[1:] + debla[:1]):
            a, b = p[int(delez * 39)], q[int(delez * 39)]
            if np.linalg.norm(a - b) > 60:
                continue
            ven = (p[-1] + q[-1]) / 2 - (a + b) / 2
            cevke.append((a + (b - a) * pot + 4 * pot * (1 - pot) * ven * 0.3, r, r, 1))
    for s in np.arange(0, lom[-1], 11.0) + g.uniform(-2, 2, int(np.ceil(lom[-1] / 11.0))):
        c = na_robu(s)
        loki = np.vstack([x[0] for x in cevke if x[1] == 0.65])
        a = loki[np.linalg.norm(loki - c, axis=1).argmin()]
        if 4 < np.linalg.norm(a - c) < 26 and c[1] < koren[0, 1]:
            cevke.append((a + (c - a) * pot * 0.93, 0.45, 0.35, 1))
    V, I, vrsta = [], [], []
    for p, r0, r1, v in cevke:
        z = ploskev(p)
        kos, _ = nd.label(~np.isnan(z))                              # najdaljši del, ki leži na listu
        if not kos.any():
            continue
        del_ = kos == np.bincount(kos[kos > 0]).argmax()
        p, z = p[del_], nd.minimum_filter1d(z[del_], 5)
        L = np.linalg.norm(np.diff(p, axis=0), axis=1).sum() if len(p) > 3 else 0
        if L < 4:
            continue
        k = np.linspace(0, len(p) - 1, max(2, int(round(L / (0.75 * ds if r0 > 0.9 else ds if m < 6 else 0.6 * ds))) + 1))
        P = np.stack([np.interp(k, np.arange(len(p)), x) for x in (p[:, 0], p[:, 1], nd.gaussian_filter1d(z, 1.5))], 1)
        r = np.linspace(r0, r1, len(P))[:, None]
        if r0 > 0.9:                                                 # debla in veje se proti koncu stanjšajo
            r *= 0.4 + 0.6 * np.clip(np.arange(len(P))[::-1] * L / (len(P) - 1) / (40 if r0 > 2 else 14), 0, 1)[:, None]
        zp = ploskev(P[:, :2])
        zp = np.where(np.isnan(zp), P[:, 2], zp)
        P[:, 2] = np.clip(P[:, 2], zp - 0.5 * r[:, 0] - 1.6, zp + 0.2 * r[:, 0])  # čez grebene ostane vidna, čez kotanje ne visi v zraku
        A, B, ras = P[:-1], P[1:], np.zeros(len(P) - 1)
        for w in (0.25, 0.5, 0.75):                                  # list med točkama cevke ne sme viseti čeznjo
            q = A * (1 - w) + B * w
            ras = np.fmax(ras, q[:, 2] - ploskev(q[:, :2]) - 0.2 * r[1:, 0])
        P[:, 2] -= np.maximum(np.r_[0, ras], np.r_[ras, 0])
        rob_ = np.minimum(np.arange(len(P)), np.arange(len(P))[::-1]) * L / (len(P) - 1) / (9 if r0 > 2 else 4)
        P[:, 2] += (1.9 * (1 - np.clip(rob_, 0, 1)) * (r0 > 0.9) - 0.35) * r[:, 0]  # konca debel in vej potoneta v maščevje
        P[:, 2] = np.maximum(blago(P, 0.7), P[:, 2] - 1.1)  # kotanjo med gubama lista žila premosti v blagem loku, ne v stopnici
        meja, spredaj = ovira(P[:, :2]) - 1.4, sprednja(P[:, :2])
        spredaj = np.where(np.isnan(spredaj), P[:, 2], spredaj)
        blizu = P[:, 2] - r[:, 0] < meja
        r[blizu, 0] = np.clip((spredaj - meja)[blizu] / 2, 0.35 * r[blizu, 0], r[blizu, 0])
        P[:, 2] = np.where(blizu, np.maximum(P[:, 2], np.minimum(meja + r[:, 0], spredaj)), P[:, 2])
        P[:, 2] = np.minimum(P[:, 2], np.maximum(spredaj - np.where(blizu, 0.8, 1.15) * r[:, 0], zp - r[:, 0]))  # spredaj, med zankami, ne pogleda ven
        if r0 < 0.9 and (P[:, 2] - r[:, 0] < zp - 0.15).mean() < 0.8:  # lok ali vejica, ki je večinoma v maščevju, bi bila videti kot rdeče pike (varovalo za drugačno rast)
            continue
        t = np.gradient(P, axis=0)
        t /= np.linalg.norm(t, axis=1, keepdims=True)
        u = np.cross(t, [0, 0, 1.0])
        u /= np.linalg.norm(u, axis=1, keepdims=True)
        fi = np.arange(m) / m * 2 * np.pi
        Q = P[:, None] + r[:, None] * (u[:, None] * np.cos(fi)[None, :, None] + np.cross(u, t)[:, None] * np.sin(fi)[None, :, None])
        v0, _, i0, _ = mreza(Q)
        I.append(i0 + sum(map(len, V)))
        V.append(v0)
        vrsta.append(np.full(len(v0), v))
    V, I = np.vstack(V), np.vstack(I)
    N, f = np.zeros_like(V), np.cross(V[I[:, 1]] - V[I[:, 0]], V[I[:, 2]] - V[I[:, 0]])
    for k in range(3):
        np.add.at(N, I[:, k], f)
    return V, N / np.linalg.norm(N, axis=1, keepdims=True), I, np.concatenate(vrsta)


def vzorec(F, p):
    return nd.map_coordinates(F, ((p - LO) / H - 0.5).reshape(-1, 3).T, order=1, mode="nearest").reshape(p.shape[:-1])


def mreza(Q):
    n, m = Q.shape[:2]
    a = np.arange(n * m).reshape(n, m)
    b = np.roll(a, -1, 1)
    I = np.stack([a[:-1], b[:-1], b[1:], a[:-1], b[1:], a[1:]], -1).reshape(-1, 3)
    V = np.vstack([Q.reshape(-1, 3), Q[0].mean(0), Q[-1].mean(0)])
    c = np.full(m, n * m)
    I = np.vstack([I, np.stack([b[0], a[0], c], 1), np.stack([a[-1], b[-1], c + 1], 1)])
    obroc = np.r_[np.repeat(np.arange(n - 1), 2 * m), np.zeros(m, int), np.full(m, n - 2)]
    if np.einsum("ij,ij->i", np.cross(V[I[:, 1]], V[I[:, 2]]), V[I[:, 0]]).sum() < 0:
        I = I[:, ::-1]
    f, N = np.cross(V[I[:, 1]] - V[I[:, 0]], V[I[:, 2]] - V[I[:, 0]]), np.zeros_like(V)
    for k in range(3):
        np.add.at(N, I[:, k], f)
    return V, N / np.linalg.norm(N, axis=1, keepdims=True), I, obroc


def main(mapa):
    blok, crevo, zadnji, mezo = ovire(mapa)
    obm = prostor(blok, crevo)
    vrv = f"{mapa}/vrv.npy"  # rast traja približno 3 min; za nov poskus oblike cevi se bere shranjena (za novo rast jo izbriši)
    if not os.path.exists(vrv):
        np.save(vrv, zrasti(obm))
    C = enakomerno(np.load(vrv), 1.0)
    a, b = C[0].copy(), C[-1].copy()
    C = nd.gaussian_filter1d(C, 6.0, axis=0, mode="nearest")
    C[0], C[-1] = a, b
    C = enakomerno(C, 1.0)
    # zasedenost (organi in cev) za okluzijo: v stiku zank je temneje
    Q, zas = cev(C, blok, 1.5, 24), blok.astype("f4")
    sred, obris_cevi = Q.mean(1, keepdims=True), Q.reshape(-1, 3)
    for w in np.linspace(0, 1, 9):
        zas[v_mrezo((sred + (Q - sred) * w).reshape(-1, 3))] = 1
    o1, o2, izhod = nd.gaussian_filter(zas, 2.2 / H), nd.gaussian_filter(zas, 6 / H), {}
    for ime, ds, m in (("telo", 4.9, 14), ("telo-hd", 2.65, 26)):
        V, N, I, obroc = mreza(cev(C, blok, ds, m))
        ao = np.clip(1.12 - 0.75 * vzorec(o1, V + N * 2.5) - 0.55 * vzorec(o2, V + N * 6), 0.25, 1)
        meja, izhod[ime] = int(0.42 * (obroc.max() + 1)), {}
        # stik teščega in vitega črevesa dobi pokrov na obeh straneh, da je vsak del zase zaprt
        rob = np.arange(meja * m, (meja + 1) * m)
        pokrov = np.stack([np.roll(rob, -1), rob, np.full(m, len(V))], 1)
        os_t = V[rob].mean(0)
        if np.cross(V[pokrov[0, 1]] - V[pokrov[0, 0]], os_t - V[pokrov[0, 0]]) @ (V[rob + m].mean(0) - os_t) < 0:
            pokrov = pokrov[:, ::-1]  # gleda proti vitemu črevesu
        V, N, ao = np.vstack([V, os_t]), np.vstack([N, N[-1]]), np.r_[ao, 0.5]
        for del_, tr in (("Jejunum", np.vstack([I[obroc < meja], pokrov])), ("Ileum", np.vstack([I[obroc >= meja], pokrov[:, ::-1]]))):
            u, inv = np.unique(tr, return_inverse=True)
            izhod[ime][del_] = dict(P=(V[u] / 1000).round(6).ravel().tolist(), N=N[u].round(4).ravel().tolist(), A=ao[u].round(3).tolist(), I=inv.ravel().tolist())
        # oporek je svoja struktura, senči se enako
        V, N, I, mast, (Vz, Nz, Iz, vrsta) = oporek(C, obris_cevi, blok, zadnji, mezo, obm, 6.0 if ime == "telo" else 4.0)
        ao = np.clip(0.85 + 0.5 * mast - 0.5 * vzorec(o1, V + N * 2.5) - 0.45 * vzorec(o2, V + N * 6), 0.35, 1)
        V, N, I, ao = np.vstack([V, Vz]), np.vstack([N, Nz]), np.vstack([I, Iz + len(V)]), np.r_[ao, np.clip(1.1 - 0.45 * vzorec(o2, Vz + Nz * 6), 0.6, 1)]
        vrsta = np.r_[np.zeros(len(V) - len(Vz), int), vrsta]
        izhod[ime]["Mesentery"] = dict(T=vrsta.tolist(), P=(V / 1000).round(6).ravel().tolist(), N=N.round(4).ravel().tolist(), A=ao.round(3).tolist(), I=I.ravel().tolist())
        print(ime, {k: len(v["I"]) // 3 for k, v in izhod[ime].items()}, f"dolžina {len(C) - 1} mm, prostor {obm.sum() * H**3 / 1e6:.2f} L")
    json.dump(izhod, open(f"{mapa}/crevo.json", "w"))


if __name__ == "__main__":
    main(sys.argv[1])
