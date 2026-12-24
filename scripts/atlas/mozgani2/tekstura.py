"""Možgani 2, korak 7: UV (xatlas), slikanje tekstur po točkah površine in GLB. Normale so iz telesa 0,2 mm (relief, ki ga
redka mreža ne nosi), barva reza iz posnetka 0,1 mm, žilice iz zile.py. Raba: python tekstura.py <mapa> <racunalnik|telefon> <izhod.glb>"""
import sys, io, os, json, struct, time, pickle, numpy as np, xatlas
from PIL import Image
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf
from orodja import *
from mreza import Srednja, polje, telo_s_polom, OK
from deli import zgladi, sosednost
from sumi import rastr, red_ogl
from telo import vir_kabla
import slikanje

NAST = {"racunalnik": dict(tex=4096, orm=2048, kv=(70, 58, 62), pad=3), "telefon": dict(tex=2048, orm=1024, kv=(60, 48, 60), pad=2)}
GOST = {"skorja": 1.0, "mali": 1.25, "deblo": 1.25, "bela": 1.3, "medmozgani": 1.5, "rez": 2.3}
MERILO = 0.918  # MNI → povprečna velikost (≈ 1300 cm3, dolžina ≈ 17 cm)
OKN = OK.normale
osnova = lambda t: t[:-2] if t.endswith("-p") else t
v_glb = lambda P: np.c_[-P[:, 0], P[:, 2], P[:, 1]]


def odprtost(m, sr):
    """Glajena zasedenost pri treh merilih: celo telo in samo leva stran (za medialno ploskev v prerezu)."""
    U = polje(m); X = U.os(); zz, yy = np.meshgrid(X[2], X[1], indexing="ij"); L = X[0][None, None] < sr(yy, zz)[..., None]; O = []
    for s in (1.0, 2.8, 7.0): O.append((Raster(gf(U.D, s / U.h).astype(np.float32), U.o, U.h), Raster(gf(U.D * L, s / U.h).astype(np.float32), U.o, U.h)))
    return O


def zgosti(O, P, leva, N=None):
    """Zasedenost celega telesa ali (medialna ploskev ohranjene poloble) samo leve strani; spodnja stran medmožganov in debla, ki
    gleda navzdol (normale N), računa s celim telesom, da ob srednji črti ni svetlega šiva."""
    w = np.asarray(leva, float); w = w if N is None else w * (1 - gl(-9, -12, P[:, 2]) * gl(16, 10, np.abs(P[:, 0])) * gl(0.75, 0.45, np.abs(N[:, 0]))); return np.stack([b(P) * w + a(P) * (1 - w) for a, b in O], 1)


def senca(B): return np.clip(1 - 0.38 * gl(0.52, 0.95, B[:, 0]) - 0.42 * gl(0.52, 0.92, B[:, 1]) - 0.30 * gl(0.50, 0.90, B[:, 2]), 0.06, 1)


def zberi(d, O, sr):
    izh = []; a, b, r = d["kosi"]; Fv = np.vstack([a["F"], b["F"]]); D = sosednost(a["V"], Fv); G = a["V"].copy(); fiks = np.abs(G[:, 0] - sr(G[:, 1], G[:, 2])) < 1e-3
    for _ in range(12): G = 0.4 * G + 0.6 * (D @ G)
    a["G"] = b["G"] = G; a["NG"] = b["NG"] = OKN(G, Fv); r["G"] = r["V"]; r["NG"] = r["N"]
    for k in d["kosi"]:
        c = k["V"][k["F"]].mean(1); lv = c[:, 0] - sr(c[:, 1], c[:, 2]) < 0.05; b = zgosti(O, c, lv)[:, 1] if k["tk"][0] != "rez" else np.zeros(len(c)); skr = np.char.endswith(k["tk"].astype(str), "-p") & (np.abs(c[:, 0]) < 9) & (np.abs(c[:, 0] - sr(c[:, 1], c[:, 2])) < 6) & (b > 0.55)
        jed = np.char.startswith(k["tk"].astype(str), "bela") & np.isin(k["del_"].astype(str), slikanje.REZNJI)  # jedro bele snovi: vidno le ob skupini Režnji, zato redek raster
        skr = (zgladi(skr, k["V"], k["F"], 4) == "True") | jed
        for t in np.unique(k["tk"]):
            for s in (False, True):
                q = (k["tk"] == t) & (skr == s)
                if q.any(): F = k["F"][q]; u, i = np.unique(F, return_inverse=True); izh.append(dict(V=k["V"][u], G=k["G"][u], NG=k["NG"][u], F=i.reshape(-1, 3), N=k["N"][u], tk=t, skrit=s, del_=k["del_"][q]))
    return izh


def zlozi(T, W, pad):
    """UV karte se računajo na zglajeni (rahlo napihnjeni) ploskvi: manj in večjih kart, stene brazd dobijo manj tekslov."""
    A = xatlas.Atlas(); g = 0
    for t in T:
        s = GOST[osnova(t["tk"])] * (0.4 if t["skrit"] else 1.0); G = t["G"]; F = t["F"]; A.add_mesh((G * s).astype(np.float32), F.astype(np.uint32), t["NG"].astype(np.float32)); g += s * s * np.linalg.norm(np.cross(G[F[:, 1]] - G[F[:, 0]], G[F[:, 2]] - G[F[:, 0]]), axis=1).sum() / 2
    c = xatlas.ChartOptions(); c.max_iterations = 1; c.max_cost = 30.0; c.normal_deviation_weight = 0.6; c.roundness_weight = 0.005; c.straightness_weight = 2.0; p = xatlas.PackOptions(); p.padding = pad; p.bilinear = True; p.resolution = 0; p.rotate_charts = True
    p.texels_per_unit = float(np.sqrt(W * W * 0.60 / g)); A.generate(c, p); print("UV", A.width, A.height, "kart", A.chart_count, "izkoristek", round(A.utilization, 2), "teksel/mm", round(p.texels_per_unit, 2), flush=True); s = min(1.0, W / A.width, W / A.height)
    for i, t in enumerate(T): m, F, uv = A[i]; t.update(V=t["V"][m], N=t["N"][m], F=F.astype(np.int64), px=uv * [A.width * s, A.height * s])


def tangente(V, N, uv, F):
    """Kot BufferGeometry.computeTangents v three (pregledovalnik jih računa enako): T po ogliščih in predznak."""
    a, b, c = F.T; x1, x2 = V[b] - V[a], V[c] - V[a]; s1, t1 = (uv[b] - uv[a]).T; s2, t2 = (uv[c] - uv[a]).T; r = s1 * t2 - s2 * t1; r = np.where(np.abs(r) < 1e-20, 1e-20, r); sd = (x1 * t2[:, None] - x2 * t1[:, None]) / r[:, None]; td = (x2 * s1[:, None] - x1 * s2[:, None]) / r[:, None]; S = np.zeros_like(V); D = np.zeros_like(V)
    for i in (a, b, c): np.add.at(S, i, sd); np.add.at(D, i, td)
    T = e(S - N * (N * S).sum(1, keepdims=True)); w = np.where((np.cross(N, S) * D).sum(1) < 0, -1.0, 1.0); return T, w


def visoke_normale(m):
    p = np.load(f"{m}/polja-a.npz"); T, o = telo_s_polom(m); from polja import vzporedno
    return Raster(vzporedno(lambda X: (gf(X.astype(np.float32), 1.8) * 255 + 0.5).astype(np.uint8), T, n=3), o, float(p["h"]))


def natancno(U, P, N):
    """Točka na pravi ploskvi (nič polja 0,2 mm) ob P in njena normala."""
    Q = P.copy(); g = None
    for _ in range(3):
        u = U(Q) / 255.0 - 0.5; g = U.grad(Q, 0.25) / 255.0; k = np.clip(u / np.maximum((g * g).sum(1), 0.05), -0.3, 0.3); Q = Q - k[:, None] * g; d = Q - P; l = np.linalg.norm(d, axis=1, keepdims=True); Q = P + d * np.minimum(1, 0.7 / np.maximum(l, 1e-6))
    n = -e(U.grad(Q, 0.25)); c = (n * N).sum(1); w = gl(0.05, 0.45, c)[:, None]; return Q, e(n * w + N * (1 - w))


def normale_teles(m, P, N):
    """Vidna živca, hipofiza in vohalni progi (baza.py) so dani z razdaljo: normala iz nje je brez stopnic rastra."""
    import baza
    V = baza.nalozi_vohalne(m); N = N.copy()
    for f in (baza.krizisce, baza.hipofiza, lambda p: baza.vohalni(p, V)):
        q = np.flatnonzero((np.abs(P[:, 0]) < 24) & (P[:, 1] > -20) & (P[:, 1] < 53) & (P[:, 2] < -5) & (P[:, 2] > -42)); q = q[np.abs(f(P[q])) < 0.4]; g = np.stack([f(P[q] + v) - f(P[q] - v) for v in np.eye(3) * 0.25], 1); g = e(g); w = gl(0.4, 0.2, np.abs(f(P[q]))) * gl(0.4, 0.8, (g * N[q]).sum(1)); N[q] = e(N[q] * (1 - w[:, None]) + g * w[:, None])
    return N


def main(m, naprava, izhod):
    t0 = time.time(); ns = NAST[naprava]; W = ns["tex"]; d = pickle.load(open(f"{m}/mreza-{naprava}.pkl", "rb")); sr = Srednja(m); O = odprtost(m, sr); T = zberi(d, O, sr); print("kosi", len(T), round(time.time() - t0), "s", flush=True); zlozi(T, W, ns["pad"]); print(round(time.time() - t0), "s", flush=True)
    # vozlišča GLB: (del, tkivo); tangente se v pregledovalniku računajo po vozlišču, zato tudi tukaj
    voz = {}
    for t in T:
        for D in np.unique(t["del_"].astype(str)): Fd = t["F"][t["del_"] == D]; u, k = np.unique(Fd, return_inverse=True); voz.setdefault((D, t["tk"]), []).append(dict(V=t["V"][u], N=t["N"][u], px=t["px"][u], F=k.reshape(-1, 3)))
    K = []
    for (D, tk), L in sorted(voz.items()):
        o = np.cumsum([0] + [len(x["V"]) for x in L]); V, N, px = (np.vstack([x[q] for x in L]) for q in ("V", "N", "px")); F = np.vstack([x["F"] + o[i] for i, x in enumerate(L)]); Tn, w = tangente(v_glb(V), v_glb(N), px / W, F); K.append(dict(del_=D, tk=tk, V=V, N=N, px=px, F=F, T=Tn, w=w))
    o = np.cumsum([0] + [len(k["V"]) for k in K]); V, N, px, Tn = (np.vstack([k[q] for k in K]) for q in ("V", "N", "px", "T")); w = np.concatenate([k["w"] for k in K]); F = np.vstack([k["F"] + o[i] for i, k in enumerate(K)]); tkF = np.concatenate([np.full(len(k["F"]), i) for i, k in enumerate(K)])
    fid = np.full((W, W), -1, np.int64); bar = np.zeros((W, W, 2)); rastr(px, F, W, W, fid, bar); y, x = np.nonzero(fid >= 0); t = fid[y, x]; b1, b2 = bar[y, x].T; b0 = 1 - b1 - b2; ip = lambda A: A[F[t, 0]] * b0[:, None] + A[F[t, 1]] * b1[:, None] + A[F[t, 2]] * b2[:, None]; P = ip(V); n = e(ip(N)); print("pik", len(P), round(time.time() - t0), "s", flush=True)
    kos = tkF[t]; tk = np.array([osnova(k["tk"]) for k in K], object)[kos]; dl = np.array([k["del_"] for k in K], object)[kos]; leva = np.array([not k["tk"].endswith("-p") for k in K])[kos]; rez = tk == "rez"
    B = zgosti(O, P, leva, n); Uh = visoke_normale(m); Q, nv = natancno(Uh, P, n); del Uh; jed = (tk == "bela") & np.isin(dl, slikanje.REZNJI); nv = normale_teles(m, Q, nv); ne = rez | jed; nv[ne] = n[ne]; Q[ne] = P[ne]; print("normale", round(time.time() - t0), "s", flush=True)
    C, h, R, ao = slikanje.slikaj(m, Q, nv, tk, dl, leva, B, naprava); ao = np.where(rez | jed, 1.0, senca(B) * ao); print("slikano", round(time.time() - t0), "s", flush=True)
    # tangentni prostor: relief telesa + višina slikanega (žile, špranje folijev, snopi vlaken na rezu)
    Tg = ip(Tn); Ng = v_glb(n); Tg = e(Tg - Ng * (Tg * Ng).sum(1, keepdims=True)); Bg = np.cross(Ng, Tg) * w[F[t, 0]][:, None]; g = v_glb(nv); H = np.full((W, W), np.nan, np.float32); H[y, x] = h; hx = np.nan_to_num(0.5 * (np.roll(H, -1, 1) - np.roll(H, 1, 1))[y, x]); hy = np.nan_to_num(0.5 * (np.roll(H, -1, 0) - np.roll(H, 1, 0))[y, x])
    A = V[F]; ar = np.linalg.norm(np.cross(A[:, 1] - A[:, 0], A[:, 2] - A[:, 0]), axis=1); q = px[F]; au = np.abs((q[:, 1, 0] - q[:, 0, 0]) * (q[:, 2, 1] - q[:, 0, 1]) - (q[:, 2, 0] - q[:, 0, 0]) * (q[:, 1, 1] - q[:, 0, 1])); tm = np.sqrt(au / np.maximum(ar, 1e-9))[t]  # teksel/mm
    nm = np.c_[(g * Tg).sum(1) - np.clip(hx * tm, -0.8, 0.8), -((g * Bg).sum(1) - np.clip(hy * tm, -0.8, 0.8)), np.maximum((g * Ng).sum(1), 0.15)]; nm = e(nm)
    print("normala, povprečni odklon", np.degrees(np.arccos(np.clip(nm[:, 2], -1, 1))).mean().round(1)); mk = fid < 0; ij = edt(mk, return_distances=False, return_indices=True)
    def slika(X, vel):
        I = np.zeros((W, W, X.shape[1]), np.float32); I[y, x] = X; I = I[ij[0], ij[1]]
        if vel != W: k = W // vel; I = I.reshape(vel, k, vel, k, -1).mean((1, 3))
        return Image.fromarray((np.clip(I, 0, 1) * 255 + 0.5).astype(np.uint8))
    img = [slika(C, W), slika(nm * 0.5 + 0.5, W), slika(np.c_[ao, R, 0 * R], ns["orm"])]; webp = []
    if os.environ.get("SHRANI"): [q.save(f"{m}/{naprava}-{i}.png") for q, i in zip(img, ("barva", "normala", "orm"))]
    for q, kv in zip(img, ns["kv"]): bb = io.BytesIO(); q.save(bb, "WEBP", quality=kv, method=5); webp.append(bb.getvalue())
    print("slike", [len(q) // 1024 for q in webp], "kB", round(time.time() - t0), "s", flush=True)
    for k in K: lv = np.full(len(k["V"]), not k["tk"].endswith("-p")); k["ao"] = np.ones(len(k["V"])) if k["tk"] == "rez" or k["tk"].startswith("bela") and k["del_"] in slikanje.REZNJI else senca(zgosti(O, k["V"], lv, k["N"]))
    zapisi(K, webp, izhod, W)


def zapisi(K, webp, pot, W):
    """GLB (KHR_mesh_quantization, EXT_texture_webp); skupna kvantizacija vseh vozlišč, zato na mejah delov ni razpok. Metri."""
    vsi = np.vstack([v_glb(k["V"]) * MERILO for k in K]); sr = (vsi.max(0) + vsi.min(0)) / 2; r = float(np.abs(vsi - sr).max()) * 1.0001; buf = bytearray(); bv, acc, mes, noz = [], [], [], []; tri = 0
    def daj(b, cilj=None, korak=None):
        while len(buf) % 4: buf.append(0)
        x = dict(buffer=0, byteOffset=len(buf), byteLength=len(b)); x.update({"target": cilj} if cilj else {}); x.update({"byteStride": korak} if korak else {}); buf.extend(b); bv.append(x); return len(bv) - 1
    sl = [daj(w) for w in webp]
    for k in K:
        F = red_ogl(k["F"], len(k["V"])); V = np.round((v_glb(k["V"]) * MERILO - sr) / r * 32767).astype(np.int64); A = V[F]; F = F[(np.cross(A[:, 1] - A[:, 0], A[:, 2] - A[:, 0]) != 0).any(1)] if k["tk"] == "" else F; tri += len(F); rr = F.ravel(); _, i0 = np.unique(rr, return_index=True); vrst = rr[np.sort(i0)]; prvi = np.full(len(V), -1); prvi[vrst] = np.arange(len(vrst)); F = prvi[F]; n = len(vrst)
        D = np.zeros(n, dtype=[("p", "<i2", 3), ("_", "<i2"), ("n", "i1", 3), ("_2", "i1"), ("uv", "<u2", 2), ("c", "u1", 4)]); D["p"] = V[vrst]; D["n"] = np.round(e(v_glb(k["N"][vrst])) * 127); D["uv"] = np.round(np.clip(k["px"][vrst] / W, 0, 1) * 65535); D["c"][:, 0] = np.round(k["ao"][vrst] * 255); D["c"][:, 1] = 255; D["c"][:, 3] = 255; b = daj(D.tobytes(), 34962, 20); u32 = n >= 65536; i = daj(F.astype("<u4" if u32 else "<u2").tobytes(), 34963); z = len(acc)
        acc.extend([dict(bufferView=b, byteOffset=0, componentType=5122, normalized=True, count=n, type="VEC3", min=[int(x) for x in D["p"].min(0)], max=[int(x) for x in D["p"].max(0)]), dict(bufferView=b, byteOffset=8, componentType=5120, normalized=True, count=n, type="VEC3"), dict(bufferView=b, byteOffset=12, componentType=5123, normalized=True, count=n, type="VEC2"), dict(bufferView=b, byteOffset=16, componentType=5121, normalized=True, count=n, type="VEC4"), dict(bufferView=i, componentType=5125 if u32 else 5123, count=F.size, type="SCALAR")])
        ime = f"{k['del_']} ({k['tk']})"; mes.append(dict(primitives=[dict(attributes=dict(POSITION=z, NORMAL=z + 1, TEXCOORD_0=z + 2, COLOR_0=z + 3), indices=z + 4, material=0)])); noz.append(dict(name=ime, mesh=len(mes) - 1, scale=[r / 1000] * 3, translation=[float(x) / 1000 for x in sr], extras={"name": ime, "tkivo": k["tk"], "del": k["del_"]}))
    g = dict(asset=dict(version="2.0", generator="mozgani2/tekstura.py"), extensionsUsed=["KHR_mesh_quantization", "EXT_texture_webp"], extensionsRequired=["KHR_mesh_quantization"], scene=0, scenes=[dict(nodes=list(range(len(noz))))], nodes=noz, meshes=mes, accessors=acc, bufferViews=bv, buffers=[dict(byteLength=len(buf))], samplers=[dict(magFilter=9729, minFilter=9987, wrapS=33071, wrapT=33071)], images=[dict(mimeType="image/webp", bufferView=i) for i in sl], textures=[dict(sampler=0, extensions={"EXT_texture_webp": {"source": i}}) for i in range(3)],
             materials=[dict(name="mozgani", pbrMetallicRoughness=dict(baseColorTexture=dict(index=0), metallicRoughnessTexture=dict(index=2), metallicFactor=0), normalTexture=dict(index=1), occlusionTexture=dict(index=2))])
    while len(buf) % 4: buf.append(0)
    g["buffers"][0]["byteLength"] = len(buf); j = json.dumps(g, separators=(",", ":")).encode(); j += b" " * (-len(j) % 4)
    with open(pot, "wb") as f: f.write(struct.pack("<III", 0x46546C67, 2, 28 + len(j) + len(buf)) + struct.pack("<II", len(j), 0x4E4F534A) + j + struct.pack("<II", len(buf), 0x004E4942) + bytes(buf))
    print(pot, 28 + len(j) + len(buf), "B", tri, "trikotnikov", len(noz), "vozlišč; teksture", sum(map(len, webp)), "B")


if __name__ == "__main__": main(*sys.argv[1:4])
