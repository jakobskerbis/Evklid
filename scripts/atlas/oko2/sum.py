"""Oko 2: šum, rastriranje (iz srce56/tekstura.py, enaki postopki) in zapis GLB."""
import json, struct, numpy as np, numba as nb

e = lambda v: v / (np.linalg.norm(v, axis=-1, keepdims=True) + 1e-9)
rng = np.random.default_rng(9); SUM = rng.random((96, 96, 96)).astype(np.float32)

@nb.njit(cache=True, fastmath=True, inline="always")
def _s(T, x, y, z):
    x0 = np.floor(x); y0 = np.floor(y); z0 = np.floor(z); a = x - x0; b = y - y0; c = z - z0; i = int(x0) % 96; j = int(y0) % 96; k = int(z0) % 96; i1 = (i + 1) % 96; j1 = (j + 1) % 96; k1 = (k + 1) % 96
    a = a * a * (3 - 2 * a); b = b * b * (3 - 2 * b); c = c * c * (3 - 2 * c)
    return ((T[i, j, k] * (1 - c) + T[i, j, k1] * c) * (1 - b) + (T[i, j1, k] * (1 - c) + T[i, j1, k1] * c) * b) * (1 - a) + ((T[i1, j, k] * (1 - c) + T[i1, j, k1] * c) * (1 - b) + (T[i1, j1, k] * (1 - c) + T[i1, j1, k1] * c) * b) * a


@nb.njit(cache=True, fastmath=True, parallel=True)
def sum3(T, P, m, okt):
    """Fraktalni šum 0–1 pri velikosti m (mm)."""
    o = np.empty(len(P), np.float32)
    for i in nb.prange(len(P)):
        s = 0.0; a = 1.0; w = 0.0; f = 1.0 / m
        for q in range(okt): s += a * _s(T, P[i, 0] * f + 17.3 * q, P[i, 1] * f + 5.1 * q, P[i, 2] * f + 9.7 * q); w += a; a *= 0.5; f *= 2.03
        o[i] = s / w
    return o


@nb.njit(cache=True, fastmath=True, parallel=True)
def proge(T, P, D, m, L, n):
    """Šum, povprečen vzdolž smeri D (snopi vlaken): m = debelina snopa, L = polovična dolžina."""
    o = np.empty(len(P), np.float32)
    for i in nb.prange(len(P)):
        s = 0.0; w = 0.0
        for q in range(-n, n + 1):
            t = q * L / n; a = 1 - abs(q) / (n + 1.0); s += a * _s(T, (P[i, 0] + t * D[i, 0]) / m, (P[i, 1] + t * D[i, 1]) / m, (P[i, 2] + t * D[i, 2]) / m); w += a
        o[i] = s / w
    return o


@nb.njit(cache=True, fastmath=True, parallel=True)
def celice(P, m):
    """Worley: razdalji do dveh najbližjih jeder in naključno število celice (maščobni režnjiči)."""
    o = np.empty((len(P), 3), np.float32)
    for i in nb.prange(len(P)):
        x = P[i, 0] / m; y = P[i, 1] / m; z = P[i, 2] / m; X = int(np.floor(x)); Y = int(np.floor(y)); Z = int(np.floor(z)); d1 = 9.0; d2 = 9.0; r = 0.0
        for a in range(-1, 2):
            for b in range(-1, 2):
                for c in range(-1, 2):
                    h = (X + a) * 73856093 ^ (Y + b) * 19349663 ^ (Z + c) * 83492791; h = (h ^ (h >> 13)) * 1274126177 & 0x7FFFFFFF; h1 = h % 1009 / 1009.0; h2 = h // 1009 % 1013 / 1013.0; h3 = h // 1022117 % 997 / 997.0
                    d = (X + a + h1 - x) ** 2 + (Y + b + h2 - y) ** 2 + (Z + c + h3 - z) ** 2
                    if d < d1: d2 = d1; d1 = d; r = h1
                    elif d < d2: d2 = d
        o[i, 0] = np.sqrt(d1); o[i, 1] = np.sqrt(d2); o[i, 2] = r
    return o


@nb.njit(cache=True, fastmath=True, parallel=True)
def zasencenost(U, G, lo, h, P, Nn, S, dol, prosto, nbl):
    """Delež prostega neba nad točko: žarki po polju telesa; prosto[i]: odrezana stran prereza ne zakriva (votline)."""
    n0, n1, n2 = U.shape; o = np.empty(len(P), np.float32)
    for i in nb.prange(len(P)):
        nx, ny, nz = Nn[i]; s = 0.0; w = 0.0
        for k in range(len(S)):
            dx, dy, dz = S[k]; c = dx * nx + dy * ny + dz * nz
            if c < 0.05: continue
            w += c; t = nbl; pr = 1.0
            while t < dol:
                x = P[i, 0] + dx * t; y = P[i, 1] + dy * t; z = P[i, 2] + dz * t
                a = int((x - lo[0]) / h + 0.5); b = int((y - lo[1]) / h + 0.5); g = int((z - lo[2]) / h + 0.5)
                if a < 0 or b < 0 or g < 0 or a >= n0 or b >= n1 or g >= n2: break
                if prosto[i] and G[a, b, g] < 0: break
                v = U[a, b, g]
                if v < 0.0: pr = min(1.0, t / dol) ** 1.5; break
                t += max(0.7, v * 0.85)
            s += c * pr
        o[i] = s / max(w, 1e-6)
    return o


@nb.njit(cache=True)
def rastr(uv, F, W, H, fid, bar):
    for t in range(len(F)):
        x0, y0 = uv[F[t, 0]]; x1, y1 = uv[F[t, 1]]; x2, y2 = uv[F[t, 2]]; ar = (x1 - x0) * (y2 - y0) - (x2 - x0) * (y1 - y0)
        if ar == 0: continue
        for y in range(max(0, int(min(y0, y1, y2) - 0.5)), min(H - 1, int(max(y0, y1, y2) + 0.5)) + 1):
            for x in range(max(0, int(min(x0, x1, x2) - 0.5)), min(W - 1, int(max(x0, x1, x2) + 0.5)) + 1):
                p = x + 0.5; q = y + 0.5; w1 = ((p - x0) * (y2 - y0) - (x2 - x0) * (q - y0)) / ar; w2 = ((x1 - x0) * (q - y0) - (p - x0) * (y1 - y0)) / ar
                if w1 > -1e-6 and w2 > -1e-6 and w1 + w2 < 1 + 1e-6: fid[y, x] = t; bar[y, x, 0] = w1; bar[y, x, 1] = w2
def zapisi(voz, webp, pot):
    """GLB (KHR_mesh_quantization, EXT_texture_webp); skupna kvantizacija vseh vozlišč, zato na mejah delov ni razpok."""
    vsi = np.vstack([v[0] for s in voz.values() for v in s]); sr = (vsi.max(0) + vsi.min(0)) / 2; r = float(np.abs(vsi - sr).max()) * 1.0001; buf = bytearray(); bv, acc, mes, noz = [], [], [], []; tri = 0
    def daj(b, cilj=None, korak=None):
        while len(buf) % 4: buf.append(0)
        x = dict(buffer=0, byteOffset=len(buf), byteLength=len(b)); x.update({"target": cilj} if cilj else {}); x.update({"byteStride": korak} if korak else {}); buf.extend(b); bv.append(x); return len(bv) - 1
    sl = [daj(w) for w in webp]
    for (del_, tk), s in sorted(voz.items()):
        k = 0; F = []
        for v in s: F.append(v[5] + k); k += len(v[0])
        V, N_, uv, ao, od = [np.concatenate([v[i] for v in s]) for i in range(5)]; F = np.vstack(F); F = red_ogl(ocisti(np.round((V - sr) / r * 32767).astype(np.int64), F), k); tri += len(F); u, F2 = np.unique(F, return_index=False, return_inverse=True); prvi = np.full(k, -1); zap = {}; rr = F.ravel(); _, i0 = np.unique(rr, return_index=True); vrst = rr[np.sort(i0)]; prvi[vrst] = np.arange(len(vrst)); F = prvi[F]; V, N_, uv, ao, od = [x[vrst] for x in (V, N_, uv, ao, od)]; k = len(V)
        D = np.zeros(k, dtype=[("p", "<i2", 3), ("_", "<i2"), ("n", "i1", 3), ("_2", "i1"), ("uv", "<u2", 2), ("c", "u1", 4)]); D["p"] = np.round((V - sr) / r * 32767); D["n"] = np.round(e(N_) * 127); D["uv"] = np.round(np.clip(uv, 0, 1) * 65535); D["c"][:, 0] = np.round(ao * 255); D["c"][:, 1] = np.round(od * 255); D["c"][:, 3] = 255; b = daj(D.tobytes(), 34962, 20); u32 = k >= 65536; i = daj(F.astype("<u4" if u32 else "<u2").tobytes(), 34963); z = len(acc)
        acc.extend([dict(bufferView=b, byteOffset=0, componentType=5122, normalized=True, count=k, type="VEC3", min=[int(x) for x in D["p"].min(0)], max=[int(x) for x in D["p"].max(0)]), dict(bufferView=b, byteOffset=8, componentType=5120, normalized=True, count=k, type="VEC3"), dict(bufferView=b, byteOffset=12, componentType=5123, normalized=True, count=k, type="VEC2"), dict(bufferView=b, byteOffset=16, componentType=5121, normalized=True, count=k, type="VEC4"), dict(bufferView=i, componentType=5125 if u32 else 5123, count=F.size, type="SCALAR")])
        mes.append(dict(primitives=[dict(attributes=dict(POSITION=z, NORMAL=z + 1, TEXCOORD_0=z + 2, COLOR_0=z + 3), indices=z + 4, material=0)])); ime = f"{del_} ({tk})"; noz.append(dict(name=ime, mesh=len(mes) - 1, scale=[r / 1000] * 3, translation=[float(x) / 1000 for x in sr], extras=dict(name=ime, tkivo=tk, del_=del_))); noz[-1]["extras"]["del"] = noz[-1]["extras"].pop("del_")
    g = dict(asset=dict(version="2.0", generator="oko2/tekstura.py"), extensionsUsed=["KHR_mesh_quantization", "EXT_texture_webp"], extensionsRequired=["KHR_mesh_quantization"], scene=0, scenes=[dict(nodes=list(range(len(noz))))], nodes=noz, meshes=mes, accessors=acc, bufferViews=bv, buffers=[dict(byteLength=len(buf))], samplers=[dict(magFilter=9729, minFilter=9987, wrapS=33071, wrapT=33071)], images=[dict(mimeType="image/webp", bufferView=i) for i in sl], textures=[dict(sampler=0, extensions={"EXT_texture_webp": {"source": i}}) for i in range(3)],
             materials=[dict(name="oko", pbrMetallicRoughness=dict(baseColorTexture=dict(index=0), metallicRoughnessTexture=dict(index=2), metallicFactor=0), normalTexture=dict(index=1), occlusionTexture=dict(index=2))])
    while len(buf) % 4: buf.append(0)
    g["buffers"][0]["byteLength"] = len(buf); j = json.dumps(g, separators=(",", ":")).encode(); j += b" " * (-len(j) % 4)
    with open(pot, "wb") as f: f.write(struct.pack("<III", 0x46546C67, 2, 28 + len(j) + len(buf)) + struct.pack("<II", len(j), 0x4E4F534A) + j + struct.pack("<II", len(buf), 0x004E4942) + bytes(buf))
    print(pot, round((28 + len(j) + len(buf)) / 1048576, 2), "MB", tri, "trikotnikov", len(noz), "vozlišč")


def red_ogl(F, k):
    """Trikotniki v prostorskem vrstnem redu (sosednji skupaj) zaradi predpomnilnika oglišč."""
    return F[np.argsort(F.min(1), kind="stable")]


UTEZI = np.array([0.3, 0.3, 0.2, 0.2])  # bliže robu kot težišče: štirikotnika z istimi oglišči dobita različni točki


def ocisti(Q, F, dodaj=None):
    """Drobci po kvantizaciji (Q: celi položaji): trikotnik z dvema enakima ogliščema in zloženi trikotniki (ista tri
    oglišča, nasprotni smeri) odpadejo; igli (tri kolinearna oglišča) se zamenja najdaljši rob s sosedom. Rob dela se ne spremeni.
    dodaj (seznam): kjer zamenjava roba ni mogoča, dobi štirikotnik novo oglišče (UTEZI); vanj se zapišejo njegova štiri oglišča."""
    _, w = np.unique(Q, axis=0, return_inverse=True); w = w.ravel()
    for _ in range(6):
        G = w[F]; F = F[(G[:, 0] != G[:, 1]) & (G[:, 1] != G[:, 2]) & (G[:, 2] != G[:, 0])]; G = w[F]
        sodo = np.where((G[:, 0] < G[:, 1]).astype(int) + (G[:, 1] < G[:, 2]) + (G[:, 2] < G[:, 0]) == 2, 1, -1); _, i = np.unique(np.sort(G, 1), axis=0, return_inverse=True); i = i.ravel(); neto = np.bincount(i, sodo)
        kl = np.flatnonzero(sodo == np.sign(neto[i])); kl = kl[np.argsort(i[kl], kind="stable")]; zap = np.arange(len(kl)) - np.searchsorted(i[kl], i[kl]); F = F[np.sort(kl[zap < np.abs(neto[i[kl]])])]; G = w[F]  # od zloženih ostane presežek ene smeri (robovi dela se ne spremenijo)
        ploski = np.flatnonzero((np.cross(Q[F[:, 1]] - Q[F[:, 0]], Q[F[:, 2]] - Q[F[:, 0]]) == 0).all(1))
        if not len(ploski): break
        rob = {(G[f, j], G[f, (j + 1) % 3]): (f, j) for f in range(len(F)) for j in range(3)}; F = F.copy(); dotaknjeni = set()
        for f in ploski:
            j = int(np.argmax([((Q[F[f, (q + 1) % 3]] - Q[F[f, q]]) ** 2).sum() for q in range(3)])); a, b, c = F[f, j], F[f, (j + 1) % 3], F[f, (j + 2) % 3]; o = rob.get((w[b], w[a]))
            if o is None or f in dotaknjeni or o[0] in dotaknjeni: continue
            g, q = o; b2, a2, d = F[g, q], F[g, (q + 1) % 3], F[g, (q + 2) % 3]
            if a2 != a or b2 != b: continue  # šiv UV
            if (w[c], w[d]) in rob or (w[d], w[c]) in rob:  # rob že obstaja: novo oglišče v štirikotniku (samo pred UV)
                if dodaj is not None: m = len(Q); dodaj.append([a, b, c, d]); Q = np.vstack([Q, np.round(UTEZI @ Q[[a, b, c, d]]).astype(np.int64)]); w = np.r_[w, w.max() + 1]; F[f] = [c, a, m]; F[g] = [d, b, m]; F = np.vstack([F, [[b, c, m], [a, d, m]]]); dotaknjeni |= {f, g}
                continue
            F[f] = [c, a, d]; F[g] = [d, b, c]; dotaknjeni |= {f, g}
        if not dotaknjeni: break
    norm = lambda t: np.cross(Q[t[1]] - Q[t[0]], Q[t[2]] - Q[t[0]]).astype(float); F = F.tolist()
    for _ in range(24):  # rob s tremi ali več ploskvami (dve gubi se dotikata): v paru nasprotnih ploskev se rob zamenja, izbran je najbolj raven par
        ob = {}
        for f, t in enumerate(F):
            for j in range(3): ob.setdefault(tuple(sorted((w[t[j]], w[t[(j + 1) % 3]]))), []).append((f, j))
        slabi = [l for l in ob.values() if len(l) > 2]; n = 0
        for l in slabi:
            naj = None
            for f, j in l:
                for g, q in l:
                    a, b, c = F[f][j], F[f][(j + 1) % 3], F[f][(j + 2) % 3]
                    if f >= g or F[g][q] != b or F[g][(q + 1) % 3] != a: continue
                    d = F[g][(q + 2) % 3]
                    if w[c] == w[d] or tuple(sorted((w[c], w[d]))) in ob: continue
                    N = [norm(t) for t in ([a, b, c], [b, a, d], [c, a, d], [d, b, c])]; L = [np.linalg.norm(x) for x in N]
                    if min(L) == 0: continue
                    m = N[0] + N[1]; oc = min(x @ m / y for x, y in zip(N[2:], L[2:])) / (np.linalg.norm(m) + 1e-9)
                    if naj is None or oc > naj[0]: naj = (oc, f, g, [c, a, d], [d, b, c])
            if naj is None and dodaj is not None:
                par = [(f, j, g, q) for f, j in l for g, q in l if f < g and F[g][q] == F[f][(j + 1) % 3] and F[g][(q + 1) % 3] == F[f][j]]
                if not par: continue
                f, j, g, q = max(par, key=lambda x: norm(F[x[0]]) @ norm(F[x[2]]) / (np.linalg.norm(norm(F[x[0]])) * np.linalg.norm(norm(F[x[2]])) + 1e-9)); a, b, c, d = F[f][j], F[f][(j + 1) % 3], F[f][(j + 2) % 3], F[g][(q + 2) % 3]
                m = len(Q); dodaj.append([a, b, c, d]); Q = np.vstack([Q, np.round(UTEZI @ Q[[a, b, c, d]]).astype(np.int64)]); w = np.r_[w, w.max() + 1]; F[f], F[g] = [c, a, m], [d, b, m]; F += [[b, c, m], [a, d, m]]; n += 1; break
            if naj: F[naj[1]], F[naj[2]] = naj[3], naj[4]; n += 1; break  # po eni zamenjavi se robovi preštejejo znova
        if not n: break
    return np.array(F, np.int64)
