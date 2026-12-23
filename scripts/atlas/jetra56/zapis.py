"""Jetra 56 (po ledvica56): zapis GLB (KHR_mesh_quantization, EXT_texture_webp) s skupno kvantizacijo vseh vozlišč; po kvantizaciji odstrani izrojene trikotnike."""
import json, struct, numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from orodja import e



def ocisti(Q, F, *A):
    """Trikotniki brez dolžine ali ploščine na kvantizirani mreži; ploski (tri točke na premici) dobi menjavo roba s sosedom.
    A: podatki oglišč (normala, UV, senca); nova točka na robu soseda dobi njegovo karto (oglišče z druge karte bi narisalo belo piko). Vrne Q, F, *A."""
    F = F.copy(); Q = Q.copy(); A = [a.copy() for a in A]
    for _ in range(6):
        u, i = np.unique(Q, axis=0, return_inverse=True); i = i.ravel(); T = i[F]; ok = (T[:, 0] != T[:, 1]) & (T[:, 1] != T[:, 2]) & (T[:, 2] != T[:, 0]); F, T = F[ok], T[ok]; q = Q.astype(np.int64); n = np.cross(q[F[:, 1]] - q[F[:, 0]], q[F[:, 2]] - q[F[:, 0]]); sl = np.flatnonzero((n == 0).all(1))
        if not len(sl): return Q, F, *A
        rob = {}
        for f in range(len(T)):
            for k in range(3): rob[(T[f, k], T[f, (k + 1) % 3])] = (f, k)
        dot = set(); nq = []; na = [[] for _ in A]; m = len(Q)
        for f in sl:
            if f in dot: continue
            p = q[F[f]]; L = [((p[(k + 1) % 3] - p[k]) ** 2).sum() for k in range(3)]; k = int(np.argmax(L)); g = rob.get((T[f, (k + 1) % 3], T[f, k]))
            if g is None or g[0] in dot or g[0] == f: continue
            g, j = g; b, a, d = F[g, j], F[g, (j + 1) % 3], F[g, (j + 2) % 3]; c = F[f, (k + 2) % 3]; t = np.sqrt(((q[c] - q[a]) ** 2).sum() / max(((q[b] - q[a]) ** 2).sum(), 1)); n_ = m + len(nq); nq.append(Q[c])
            for x, y in zip(na, A): x.append(y[a] * (1 - t) + y[b] * t)
            F[f] = (n_, a, d); F[g] = (n_, d, b); dot |= {f, g}
        if nq: Q = np.vstack([Q, np.array(nq)]); A = [np.concatenate([y, np.array(x, y.dtype)]) for x, y in zip(na, A)]
    return Q, F, *A


def iglasti(Q, F, N, uv, ao, r, najv=0.18):
    """Ozki trikotniki, nižji od `najv` mm: glajenje robov (MSAA) na njih ekstrapolira normalo in UV daleč čez oglišča (bela ali temna pika). Vrh takega
    trikotnika dobi zato podatke s svojega dolgega roba (vrednost na nožišču višine), da se barva po igli zvezno nadaljuje in se prečno ne spreminja; če dolgi
    rob sam ni zvezen (oster rob, šiv kart), je igla enobarvna. Igla ima svoja oglišča: njena nenatančna tangenta bi sosedom izničila tangento (NaN, bela pika). (Prej so bile vse igle enobarvne: na dolgih iglah rezne ploskve in cevi je to dalo pikčaste črte.)"""
    P = Q[F] * (r / 32767.0); L = np.stack([np.linalg.norm(P[:, k] - P[:, k - 1], axis=1) for k in range(3)]); v = np.linalg.norm(np.cross(P[:, 1] - P[:, 0], P[:, 2] - P[:, 0]), axis=1) / (L.max(0) + 1e-9); s = np.flatnonzero(v < najv)
    if not len(s): return Q, F, N, uv, ao
    F = F.copy(); k = L[:, s].argmax(0); a, b, c = F[s, k - 1], F[s, k], F[s, (k + 1) % 3]; X = Q * (r / 32767.0); d = X[b] - X[a]; t = np.clip(((X[c] - X[a]) * d).sum(1) / ((d * d).sum(1) + 1e-9), 0, 1)[:, None]; M = lambda A: A[a] * (1 - t) + A[b] * t
    n1 = e(M(N.astype(float))); u1 = M(uv.astype(float)); w = uv[b] - uv[a]; l = np.linalg.norm(w, axis=1); isto = ((n1 * N[c]).sum(1) > .999) & (np.linalg.norm(u1 - uv[c], axis=1) < .0004); zv = ((N[a] * N[b]).sum(1) > .35) & (l * 65535 > 12); wc = uv[c] - uv[a]; zn = np.where(w[:, 0] * wc[:, 1] - w[:, 1] * wc[:, 0] < 0, -1.0, 1.0); u1 = u1 + np.stack([-w[:, 1], w[:, 0]], 1) / (l[:, None] + 1e-12) * (zn * 9 / 65535)[:, None]
    g = np.flatnonzero(zv & ~isto); m = len(g); F[s[g], k[g] - 1] = len(Q) + np.arange(m); F[s[g], k[g]] = len(Q) + m + np.arange(m); F[s[g], (k[g] + 1) % 3] = len(Q) + 2 * m + np.arange(m); o = np.flatnonzero(~zv); f = F[s[o]].reshape(-1); D = (N[F[s[o]]][:, :, None] * N[F[s[o]]][:, None]).sum(3).sum(2); i = np.repeat(F[s[o], D.argmax(1)] if len(o) else np.zeros(0, int), 3); F[s[o]] = len(Q) + 3 * m + np.arange(len(f)).reshape(-1, 3)
    return np.vstack([Q, Q[a[g]], Q[b[g]], Q[c[g]], Q[f]]), F, np.vstack([N, N[a[g]], N[b[g]], n1[g], N[i]]), np.vstack([uv, uv[a[g]], uv[b[g]], u1[g], uv[i] + np.tile([[0, 0], [9, 0], [0, 9]], (len(o), 1)) / 65535]), np.concatenate([ao, ao[a[g]], ao[b[g]], (ao[a] * (1 - t[:, 0]) + ao[b] * t[:, 0])[g], ao[i]])


def s_tangento(Q, F, N, uv, ao):
    """Oglišče samih trikotnikov z izrojenimi UV dobi v three tangento 0 (NaN, bela pika): tak trikotnik dobi svoja oglišča in majhen pravi trikotnik na karti."""
    q = np.round(np.clip(uv, 0, 1) * 65535)[F]; ok = (q[:, 1, 0] - q[:, 0, 0]) * (q[:, 2, 1] - q[:, 0, 1]) != (q[:, 2, 0] - q[:, 0, 0]) * (q[:, 1, 1] - q[:, 0, 1]); brez = np.ones(len(Q), bool); brez[F[ok]] = False; s = np.flatnonzero(brez[F].any(1) & ~ok); f = F[s].reshape(-1); i = np.repeat(F[s, 0], 3); F = F.copy(); F[s] = len(Q) + np.arange(len(f)).reshape(-1, 3)
    return np.vstack([Q, Q[f]]), F, np.vstack([N, N[f]]), np.vstack([uv, uv[i] + np.tile([[0, 0], [9, 0], [0, 9]], (len(s), 1)) / 65535]), np.concatenate([ao, ao[f]])


def tangente_three(X, F, uv, N):
    """Tangente po ogliščih natanko tako, kot jih izračuna three.js (BufferGeometry.computeTangents)."""
    a, b = X[F[:, 1]] - X[F[:, 0]], X[F[:, 2]] - X[F[:, 0]]; u, v = uv[F[:, 1]] - uv[F[:, 0]], uv[F[:, 2]] - uv[F[:, 0]]; d = u[:, 0] * v[:, 1] - v[:, 0] * u[:, 1]; ok = d != 0; s = np.zeros_like(a); s[ok] = (a[ok] * v[ok, 1:] - b[ok] * u[ok, 1:]) / d[ok][:, None]; T = np.zeros((len(X), 3))
    for k in range(3): np.add.at(T, F[:, k], s)
    T -= N * (N * T).sum(1, keepdims=True); return T / (np.linalg.norm(T, axis=1, keepdims=True) + 1e-30)


def nasprotne(Q, F, N, uv, ao, r, meja=-.2):
    """Trikotnik, ki imajo njegova oglišča nasprotne tangente, bi imel nekje vmes tangento 0 (NaN, posamezna bela pika) → svoja oglišča."""
    for _ in range(4):
        n = e(N.astype(float)); T = tangente_three(Q * (r / 32767.0), F, np.round(np.clip(uv, 0, 1) * 65535), n)[F]; s = np.flatnonzero(np.minimum.reduce([(T[:, k] * T[:, k - 1]).sum(1) for k in range(3)]) < meja); f = F[s]; s = s[np.bincount(F.ravel(), minlength=len(Q))[f].max(1) > 1]
        if not len(s): break
        f = F[s].reshape(-1); F = F.copy(); F[s] = len(Q) + np.arange(len(f)).reshape(-1, 3); Q, N, uv, ao = np.vstack([Q, Q[f]]), np.vstack([N, N[f]]), np.vstack([uv, uv[f]]), np.concatenate([ao, ao[f]])
    return Q, F, N, uv, ao


def brez_drobcev(Q, F, r, najm=0.05):
    """Odstrani zaprte kose pod `najm` mm³: drobci, ki jih pustijo zaokrožitve ob ravnini reza."""
    u, i = np.unique(Q, axis=0, return_inverse=True); T = i.ravel()[F]; E = np.sort(np.vstack([T[:, [0, 1]], T[:, [1, 2]], T[:, [2, 0]]]), 1); f = np.tile(np.arange(len(T)), 3); _, j = np.unique(E[:, 0] * len(u) + E[:, 1], return_inverse=True); o = np.argsort(j, kind="stable"); m = j[o][1:] == j[o][:-1]
    _, l = connected_components(coo_matrix((np.ones(m.sum()), (f[o][1:][m], f[o][:-1][m])), (len(T),) * 2), directed=False); p = Q[F] * (r / 32767); v = np.bincount(l, np.einsum("ij,ij->i", p[:, 0], np.cross(p[:, 1], p[:, 2])) / 6); return F[np.abs(v[l]) > najm]


def loci(Q, V, F):
    """Oglišči, ki ju zaokroževanje na 16 bitov zlije, čeprav sta različni, ob nemnogoternem robu razmakne za en korak mreže."""
    Q = Q.copy()
    for _ in range(8):
        u, w = np.unique(Q, axis=0, return_inverse=True); w = w.reshape(-1); G = w[F]; G = G[(G[:, 0] != G[:, 1]) & (G[:, 1] != G[:, 2]) & (G[:, 0] != G[:, 2])]
        r, n = np.unique(np.sort(np.vstack([G[:, [0, 1]], G[:, [1, 2]], G[:, [2, 0]]]), axis=1), axis=0, return_counts=True); sl = np.unique(r[n > 2])
        if not len(sl): break
        for k in sl:
            i = np.flatnonzero(w == k); a, g = np.unique(np.round(V[i], 6), axis=0, return_inverse=True)
            if len(a) < 2: continue
            d = a[-1] - a[:-1].mean(0); c = np.abs(d).argmax(); Q[i[g.reshape(-1) == len(a) - 1], c] += 1 if d[c] > 0 else -1
        print("  zaokroževanje: nemnogoternih robov", int((n > 2).sum()), "razmaknjena oglišča", len(sl))
    return Q


def zapisi(D, webp, pot, meja=-.2):
    vsi = np.vstack([d[3] for d in D]); sr = (vsi.max(0) + vsi.min(0)) / 2; r = float(np.abs(vsi - sr).max()) * 1.0001; buf = bytearray(); bv, acc, mes, noz = [], [], [], []; tri = 0
    def daj(b, cilj=None, korak=None):
        while len(buf) % 4: buf.append(0)
        x = dict(buffer=0, byteOffset=len(buf), byteLength=len(b)); x.update({"target": cilj} if cilj else {}); x.update({"byteStride": korak} if korak else {}); buf.extend(b); bv.append(x); return len(bv) - 1
    sl = [daj(w) for w in webp]; stevec = {}
    for ime, tk, de, V, N, uv, ao, F in D:
        Q = loci(np.round((V - sr) / r * 32767).astype(np.int64), V, F); Q, F, N, uv, ao = ocisti(Q, F, N, uv, ao); F = brez_drobcev(Q, F, r); Q, F, N, uv, ao = iglasti(Q, F, N, uv, ao, r); Q, F, N, uv, ao = s_tangento(Q, F, N, uv, ao); m0 = len(Q); Q, F, N, uv, ao = nasprotne(Q, F, N, uv, ao, r, meja); print('  nasprotne tangente', ime, (len(Q) - m0) // 3); vrst = F.ravel(); _, i0 = np.unique(vrst, return_index=True); vrst = vrst[np.sort(i0)]; prvi = np.full(len(Q), -1); prvi[vrst] = np.arange(len(vrst)); F = prvi[F]; Q, N, uv, ao = Q[vrst], N[vrst], uv[vrst], ao[vrst]; k = len(Q); assert k < 65536, (ime, k); tri += len(F); stevec[ime] = len(F)
        A = np.zeros(k, dtype=[("p", "<i2", 3), ("_", "<i2"), ("n", "i1", 3), ("_2", "i1"), ("uv", "<u2", 2), ("c", "u1", 4)]); A["p"] = Q; A["n"] = np.round(e(N) * 127); A["uv"] = np.round(np.clip(uv, 0, 1) * 65535); A["c"][:, 0] = np.round(ao * 255); A["c"][:, 1] = 255; A["c"][:, 3] = 255; b = daj(A.tobytes(), 34962, 20); i = daj(F.astype("<u2").tobytes(), 34963); z = len(acc)
        acc.extend([dict(bufferView=b, byteOffset=0, componentType=5122, normalized=True, count=k, type="VEC3", min=[int(x) for x in Q.min(0)], max=[int(x) for x in Q.max(0)]), dict(bufferView=b, byteOffset=8, componentType=5120, normalized=True, count=k, type="VEC3"), dict(bufferView=b, byteOffset=12, componentType=5123, normalized=True, count=k, type="VEC2"), dict(bufferView=b, byteOffset=16, componentType=5121, normalized=True, count=k, type="VEC4"), dict(bufferView=i, componentType=5123, count=int(F.size), type="SCALAR")])
        ex = {"name": ime, "tkivo": tk, "del": de}
        mes.append(dict(primitives=[dict(attributes=dict(POSITION=z, NORMAL=z + 1, TEXCOORD_0=z + 2, COLOR_0=z + 3), indices=z + 4, material=0)])); noz.append(dict(name=ime, mesh=len(mes) - 1, scale=[r / 1000] * 3, translation=[float(x) / 1000 for x in sr], extras=ex))
    g = dict(asset=dict(version="2.0", generator="jetra56/tekstura.py"), extensionsUsed=["KHR_mesh_quantization", "EXT_texture_webp"], extensionsRequired=["KHR_mesh_quantization"], scene=0, scenes=[dict(nodes=list(range(len(noz))))], nodes=noz, meshes=mes, accessors=acc, bufferViews=bv, buffers=[dict(byteLength=len(buf))], samplers=[dict(magFilter=9729, minFilter=9987, wrapS=33071, wrapT=33071)], images=[dict(mimeType="image/webp", bufferView=i) for i in sl], textures=[dict(sampler=0, extensions={"EXT_texture_webp": {"source": i}}) for i in range(3)],
             materials=[dict(name="jetra", pbrMetallicRoughness=dict(baseColorTexture=dict(index=0), metallicRoughnessTexture=dict(index=2), metallicFactor=0), normalTexture=dict(index=1), occlusionTexture=dict(index=2))])
    while len(buf) % 4: buf.append(0)
    g["buffers"][0]["byteLength"] = len(buf); j = json.dumps(g, separators=(",", ":")).encode(); j += b" " * (-len(j) % 4)
    with open(pot, "wb") as f: f.write(struct.pack("<III", 0x46546C67, 2, 28 + len(j) + len(buf))); f.write(struct.pack("<II", len(j), 0x4E4F534A) + j); f.write(struct.pack("<II", len(buf), 0x004E4942) + buf)
    print(pot, round((28 + len(j) + len(buf)) / 1e6, 2), "MB", tri, "trikotnikov", stevec)
