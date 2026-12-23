"""Pljuča 56 (po ledvica56): zapis GLB (KHR_mesh_quantization, EXT_texture_webp) s skupno kvantizacijo vseh vozlišč; po kvantizaciji odstrani izrojene trikotnike."""
import json, struct, numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from orodja import e



def ocisti(Q, F):
    """Trikotniki brez dolžine ali ploščine na kvantizirani mreži; ploski (tri točke na premici) dobi menjavo roba s sosedom."""
    F = F.copy()
    for _ in range(6):
        u, i = np.unique(Q, axis=0, return_inverse=True); i = i.ravel(); T = i[F]; ok = (T[:, 0] != T[:, 1]) & (T[:, 1] != T[:, 2]) & (T[:, 2] != T[:, 0]); F, T = F[ok], T[ok]; q = Q.astype(np.int64); n = np.cross(q[F[:, 1]] - q[F[:, 0]], q[F[:, 2]] - q[F[:, 0]]); sl = np.flatnonzero((n == 0).all(1))
        if not len(sl): return F
        rob = {}
        for f in range(len(T)):
            for k in range(3): rob[(T[f, k], T[f, (k + 1) % 3])] = (f, k)
        dot = set()
        for f in sl:
            if f in dot: continue
            p = q[F[f]]; L = [((p[(k + 1) % 3] - p[k]) ** 2).sum() for k in range(3)]; k = int(np.argmax(L)); g = rob.get((T[f, (k + 1) % 3], T[f, k]))
            if g is None or g[0] in dot or g[0] == f: continue
            g, j = g; a, b, c = F[f, k], F[f, (k + 1) % 3], F[f, (k + 2) % 3]; d = F[g, (j + 2) % 3]
            if (i[c], i[d]) in rob or (i[d], i[c]) in rob: o = np.argmin(np.abs(q[b] - q[a])); Q[i == i[c], o] += 2; dot |= {f, g}; continue  # rob c–d že obstaja: namesto menjave premik točke za 2 koraka mreže (≈ 0,01 mm)
            F[f] = (c, a, d); F[g] = (c, d, b); dot |= {f, g}
            # menjava roba a–b za c–d (oglišča na šivu UV imajo isti položaj; razlika karte je na izrojenem trikotniku nevidna)
    return F


def brez_dvojnih(Q, F):
    """Odstrani pare trikotnikov na istih treh točkah z nasprotno usmeritvijo (žepek, ki ga zaokrožitev splošči na nič)."""
    _, i = np.unique(Q, axis=0, return_inverse=True); T = np.sort(i.ravel()[F], 1); _, j, n = np.unique(T, axis=0, return_inverse=True, return_counts=True); return F[n[j.ravel()] != 2]


def brez_drobcev(Q, F, r, najm=0.05):
    """Odstrani zaprte kose pod `najm` mm³: drobci, ki jih pustijo zaokrožitve ob ravnini reza."""
    u, i = np.unique(Q, axis=0, return_inverse=True); T = i.ravel()[F]; E = np.sort(np.vstack([T[:, [0, 1]], T[:, [1, 2]], T[:, [2, 0]]]), 1); f = np.tile(np.arange(len(T)), 3); _, j = np.unique(E[:, 0] * len(u) + E[:, 1], return_inverse=True); o = np.argsort(j, kind="stable"); m = j[o][1:] == j[o][:-1]
    _, l = connected_components(coo_matrix((np.ones(m.sum()), (f[o][1:][m], f[o][:-1][m])), (len(T),) * 2), directed=False); p = Q[F] * (r / 32767); v = np.bincount(l, np.einsum("ij,ij->i", p[:, 0], np.cross(p[:, 1], p[:, 2])) / 6); return F[np.abs(v[l]) > najm]


def zapisi(D, webp, pot):
    vsi = np.vstack([d[3] for d in D]); sr = (vsi.max(0) + vsi.min(0)) / 2; r = float(np.abs(vsi - sr).max()) * 1.0001; buf = bytearray(); bv, acc, mes, noz = [], [], [], []; tri = 0
    def daj(b, cilj=None, korak=None):
        while len(buf) % 4: buf.append(0)
        x = dict(buffer=0, byteOffset=len(buf), byteLength=len(b)); x.update({"target": cilj} if cilj else {}); x.update({"byteStride": korak} if korak else {}); buf.extend(b); bv.append(x); return len(bv) - 1
    sl = [daj(w) for w in webp]; stevec = {}
    for ime, tk, de, V, N, uv, ao, F in D:
        Q = np.round((V - sr) / r * 32767).astype(np.int64); F = brez_drobcev(Q, brez_dvojnih(Q, ocisti(Q, F)), r); vrst = F.ravel(); _, i0 = np.unique(vrst, return_index=True); vrst = vrst[np.sort(i0)]; prvi = np.full(len(V), -1); prvi[vrst] = np.arange(len(vrst)); F = prvi[F]; Q, N, uv, ao = Q[vrst], N[vrst], uv[vrst], ao[vrst]; k = len(Q); assert k < 65536, (ime, k); tri += len(F); stevec[ime] = len(F)
        A = np.zeros(k, dtype=[("p", "<i2", 3), ("_", "<i2"), ("n", "i1", 3), ("_2", "i1"), ("uv", "<u2", 2), ("c", "u1", 4)]); A["p"] = Q; A["n"] = np.round(e(N) * 127); A["uv"] = np.round(np.clip(uv, 0, 1) * 65535); A["c"][:, 0] = np.round(ao * 255); A["c"][:, 1] = 255; A["c"][:, 3] = 255; b = daj(A.tobytes(), 34962, 20); i = daj(F.astype("<u2").tobytes(), 34963); z = len(acc)
        acc.extend([dict(bufferView=b, byteOffset=0, componentType=5122, normalized=True, count=k, type="VEC3", min=[int(x) for x in Q.min(0)], max=[int(x) for x in Q.max(0)]), dict(bufferView=b, byteOffset=8, componentType=5120, normalized=True, count=k, type="VEC3"), dict(bufferView=b, byteOffset=12, componentType=5123, normalized=True, count=k, type="VEC2"), dict(bufferView=b, byteOffset=16, componentType=5121, normalized=True, count=k, type="VEC4"), dict(bufferView=i, componentType=5123, count=int(F.size), type="SCALAR")])
        ex = {"name": ime, "tkivo": tk, "del": de}
        mes.append(dict(primitives=[dict(attributes=dict(POSITION=z, NORMAL=z + 1, TEXCOORD_0=z + 2, COLOR_0=z + 3), indices=z + 4, material=0)])); noz.append(dict(name=ime, mesh=len(mes) - 1, scale=[r / 1000] * 3, translation=[float(x) / 1000 for x in sr], extras=ex))
    g = dict(asset=dict(version="2.0", generator="pljuca56/tekstura.py"), extensionsUsed=["KHR_mesh_quantization", "EXT_texture_webp"], extensionsRequired=["KHR_mesh_quantization"], scene=0, scenes=[dict(nodes=list(range(len(noz))))], nodes=noz, meshes=mes, accessors=acc, bufferViews=bv, buffers=[dict(byteLength=len(buf))], samplers=[dict(magFilter=9729, minFilter=9987, wrapS=33071, wrapT=33071)], images=[dict(mimeType="image/webp", bufferView=i) for i in sl], textures=[dict(sampler=0, extensions={"EXT_texture_webp": {"source": i}}) for i in range(3)],
             materials=[dict(name="pljuca", pbrMetallicRoughness=dict(baseColorTexture=dict(index=0), metallicRoughnessTexture=dict(index=2), metallicFactor=0), normalTexture=dict(index=1), occlusionTexture=dict(index=2))])
    while len(buf) % 4: buf.append(0)
    g["buffers"][0]["byteLength"] = len(buf); j = json.dumps(g, separators=(",", ":")).encode(); j += b" " * (-len(j) % 4)
    with open(pot, "wb") as f: f.write(struct.pack("<III", 0x46546C67, 2, 28 + len(j) + len(buf))); f.write(struct.pack("<II", len(j), 0x4E4F534A) + j); f.write(struct.pack("<II", len(buf), 0x004E4942) + buf)
    print(pot, round((28 + len(j) + len(buf)) / 1e6, 2), "MB", tri, "trikotnikov", stevec)
