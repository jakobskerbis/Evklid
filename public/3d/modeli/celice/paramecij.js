// Paramecij (copatkar, Paramecium caudatum): migetalkar v obliki copata, prerezan po dolgem v ravnini z = 0 (leva
// polovica celice ostane). Oblika in plasti nastanejo iz enega polja razdalj (paramecij-oblika.js). Pogodba: docs/3d.md.
//
// Podatki (1 enota = 125 µm):
// - dolžina 170–330 µm, večinoma 200–300 µm; spredaj top, najširši za sredino, zadaj bolj koničast; P. caudatum ima en
//   mikronukleus, premer okoli 8 µm, prislonjen k velikemu, ledvičastemu makronukleusu;
// - 80–120 vzdolžnih vrst migetalk (kinet), skupaj 5000–14 000 migetalk, dolgih 10–12 µm, debelih 0,27 µm, zadaj daljši čop;
//   ena ali dve migetalki na polje pelikule; utrip okoli 30 Hz (zamah 9 ms, povratek 26 ms); metahrono valovanje 27 µm;
// - trihociste: vretenca dolga 3,7 µm med alveoli, ob izstrelitvi se podaljšajo 6- do 8-krat (22–30 µm);
// - krčljiva mehurčka: premer okoli 13 µm, 5–10 dovodnih kanalčkov z ampulami, stalno mesto ob hrbtni strani;
// - ustna votlina: peniculus (dva) in quadrulus, vsak s 4 vrstami migetalk, na levi in sprednji hrbtni steni; citostom v
//   zadnjem hrbtnem delu, za njim požiralnik (citofarinks), kjer nastane prebavni mehurček;
// - prebavni mehurček se v 5 minutah zakisa (pH 7 → 3) in skrči, po 8 minutah spet zraste, po 21–60 minutah se izprazni.
import { videzCelic, BARVE as B } from "../../celice-videz.js";
import { oblikaParamecija, UM, X0, X1, D_PEL, D_EKTO } from "./paramecij-oblika.js";

export const info = {
  id: "celica-paramecij",
  naslov: "Paramecij",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Enocelični migetalkar iz mlakuž, dolg okoli četrt milimetra, oblikovan kot copat. Prerezan je po dolgem: levo je sprednji konec, zgoraj trebušna stran z ustno kotanjo. Migetalke so narisane debelejše in redkeje kot v resnici: tu jih je petina (na telefonu desetina), prava celica jih ima 5000 do 14 000.",
  poskusi: "Sledi hrani od ustne kotanje do celične zadnjične odprtine.",
  merilo: { m: 250e-6, oznaka: "250 µm" },
};

const TAU = Math.PI * 2;
const V_KINET = 96; // vrst polj pelikule okoli celice (vir: 80–120)
const ENOTA = 2.1 * UM; // dolžina polja pelikule vzdolž celice (okoli 2 µm)
const R_KM = 6.5 * UM; // polmer polnega krčljivega mehurčka
const VAL = 27 * UM; // valovna dolžina metahronega valovanja

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka";
  const q = (n) => Math.max(3, Math.round(n * (hi ? 1 : 0.55)));
  const gib = ctx.gibanje !== false;
  const group = new THREE.Group();
  const deli = [];
  const odpad = [];
  const V = videzCelic(THREE, { hi, odpad });
  const O = oblikaParamecija(THREE);
  const { R, osY, f, fEndo, fKot, fVot, votlina, lok, xLoka, LOK_VSE, kot, naPovrsini, naPloskev, grad } = O;
  let seme = 61;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
  const { sum } = V;
  const V3 = (x, y, z) => new THREE.Vector3(x, y, z);
  const gladko = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
  function mat(barva, o = {}) {
    const m = new THREE.MeshPhysicalMaterial(Object.assign({ color: barva, roughness: 0.45, clearcoat: 0.5, clearcoatRoughness: 0.25, sheen: 0.35, sheenColor: new THREE.Color(0xffffff), sheenRoughness: 0.45 }, o));
    odpad.push(m);
    return m;
  }
  const dodaj = (g, m, vidno = true) => { const x = new THREE.Mesh(g, m); x.visible = vidno; group.add(x); return x; };
  const o3 = new THREE.Object3D(), GOR = V3(0, 1, 0);
  // InstancedMesh iz seznama {p, r (Quaternion ali Euler), s (število ali Vector3)}
  function primerki(geo, material, sez) {
    const m = new THREE.InstancedMesh(geo, material, Math.max(1, sez.length));
    m.count = sez.length;
    postavi(m, sez);
    group.add(m);
    return m;
  }
  function postavi(m, sez) {
    sez.forEach((x, i) => {
      o3.position.copy(x.p);
      if (x.r?.isQuaternion) o3.quaternion.copy(x.r); else if (x.r) o3.rotation.copy(x.r); else o3.rotation.set(0, 0, 0);
      if (x.s?.isVector3) o3.scale.copy(x.s); else o3.scale.setScalar(x.s ?? 1);
      o3.updateMatrix(); m.setMatrixAt(i, o3.matrix);
    });
    m.instanceMatrix.needsUpdate = true; m.computeBoundingSphere();
  }
  function pobarvaj(g, fn) {
    const p = g.attributes.position, col = new Float32Array(p.count * 3), c = new THREE.Color();
    for (let i = 0; i < p.count; i++) { fn(p.getX(i), p.getY(i), p.getZ(i), c, i); c.toArray(col, i * 3); }
    g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    return g;
  }
  function geo(pos, nor, idx, col) {
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
    g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3));
    if (col) g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    g.setIndex(idx);
    return g;
  }
  function del(id, ime, opis, barva, meshes, tocka, vec = {}) {
    meshes.forEach((m) => { m.userData.del = id; });
    deli.push({ id, ime, opis, barva, meshes, tocka: tocka.map((x) => Math.round(x * 1e4) / 1e4), ...vec });
  }

  // ---------- pelikula: površina celice, razdeljena na trup, ustno kotanjo in ustno votlino ----------
  const KVADER = [X0 - 0.04, X1 + 0.04, -0.29, 0.27, -0.28, 0.28];
  const h = hi ? 0.0155 : 0.027;
  const naRez = (p) => { if (Math.abs(p.z) < 1e-9) naPloskev(f, p, 0, true, 2); };
  // rob votline je pri največji ožini ustja, rob kotanje pa tam, kjer se žleb prelije v trup
  const [celaVot, preostalo] = O.razrezi(O.mreza(f, KVADER, h), (x, y, z) => fVot(x, y, z) - 0.006);
  // Celična usta (citostom): na dnu votline ni pelikule, zato je tam površina odprta v požiralnik. vUstih < 0 = to mesto.
  const C0 = votlina.at(-1), CT = V3().subVectors(C0, votlina.at(-2)).normalize();
  const vUstih = (x, y, z) => Math.max(C0.r * 0.35 - ((x - C0.x) * CT.x + (y - C0.y) * CT.y + (z - C0.z) * CT.z), Math.hypot(x - C0.x, y - C0.y, z - C0.z) - 0.05);
  const brezUst = (M) => O.razrezi(M, vUstih)[1];
  const [celaKot, celTrup] = O.razrezi(preostalo, (x, y, z) => fKot(x, y, z) - 0.012);
  const polovici = (M) => { const [l, d] = O.razrezi(M, (x, y, z) => z, naRez); return [l, d]; };
  // Polja pelikule: u šteje polja vzdolž celice, v vrste okoli nje; ničla v je na sredini hrbta, zato sta polovici brez šiva.
  const uv = (stran) => (x, y, z) => { const a = kot(x, y, z), b = Math.abs(a) > 3.1 ? stran * Math.abs(a) : a; return [lok(x) / ENOTA, (b / TAU) * V_KINET]; };
  // Ploščica enega polja pelikule: grebeni na mejah med alveoli in jamica z bazalnim telescem migetalke na sredini.
  const ploscica = (() => {
    const S = 64, H = new Float32Array(S * S), n = new Uint8Array(S * S * 4), c = new Uint8Array(S * S * 4);
    for (let j = 0; j < S; j++) for (let i = 0; i < S; i++) {
      const x = (i + 0.5) / S - 0.5, y = (j + 0.5) / S - 0.5;
      const rob = Math.max(Math.abs(x) * 0.98 + Math.abs(y) * 0.32, Math.abs(y) * 1.06), d = Math.hypot(x, y); // skoraj šesterokotno polje
      H[j * S + i] = gladko(0.33, 0.5, rob) - 0.5 * gladko(0.2, 0.06, d);
    }
    for (let j = 0; j < S; j++) for (let i = 0; i < S; i++) {
      const g = (a, b) => H[((b + S) % S) * S + ((a + S) % S)], dx = (g(i + 1, j) - g(i - 1, j)) * 3.4, dy = (g(i, j + 1) - g(i, j - 1)) * 3.4, l = Math.hypot(dx, dy, 1), k = (j * S + i) * 4;
      n[k] = 127.5 - (127.5 * dx) / l; n[k + 1] = 127.5 - (127.5 * dy) / l; n[k + 2] = 127.5 + 127.5 / l; n[k + 3] = 255;
      const s = 255 * (0.74 + 0.26 * gladko(-0.45, 0.8, H[j * S + i]));
      c[k] = s * 0.96; c[k + 1] = s * 0.95; c[k + 2] = s; c[k + 3] = 255;
    }
    return [n, c].map((d) => {
      const t = new THREE.DataTexture(d, S, S, THREE.RGBAFormat);
      t.wrapS = t.wrapT = THREE.RepeatWrapping; t.magFilter = THREE.LinearFilter; t.minFilter = THREE.LinearMipmapLinearFilter; t.generateMipmaps = true; t.anisotropy = 4; t.needsUpdate = true;
      odpad.push(t);
      return t;
    });
  })();
  const relief = { normalMap: ploscica[0], normalScale: new THREE.Vector2(0.9, 0.9), map: ploscica[1] };
  const mTrup = mat(0x8f9bf0, { ...relief, roughness: 0.42, clearcoat: 0.45, sheen: 0.7, sheenColor: new THREE.Color(0xc9d2ff) });
  const mKot = mat(0xb27be8, { ...relief, roughness: 0.42, clearcoat: 0.5, sheen: 0.6, sheenColor: new THREE.Color(0xe6ccff) });
  const mVot = mat(0x7a45c4, { roughness: 0.4, clearcoat: 0.6, side: THREE.DoubleSide });
  const steklo = (barva, a) => V.steklo(mat(barva), { a, rf: 38, k: 0.8, tex: "gube", rob: "#8c9cff", rk: 1.1 });
  const sTrup = steklo(0xb8c3ff, 0.1), sKot = steklo(0xc79af0, 0.3);
  const povrsina = [[celTrup, mTrup, sTrup], [celaKot, mKot, sKot], [brezUst(celaVot), mVot, null]].map(([M, m, s]) => polovici(M).map((K, i) => {
    const g = O.geometrija(K, { uv: uv(i ? 1 : -1) });
    return { polna: dodaj(g, m, i === 0), steklena: s && dodaj(g, s, false) };
  }));

  // ---------- ploskev reza: pelikula z alveoli in bistra ektoplazma ----------
  const KROG = [X0 - 0.05, X1 + 0.05, -0.3, 0.28];
  // Enakomerno razporejene točke sklenjenega obrisa polja g.
  function enakomerno(g, korakMreze, N) {
    const T = O.obris(g, KROG, korakMreze); T.push(T[0].clone());
    const L = [0]; for (let i = 1; i < T.length; i++) L.push(L[i - 1] + T[i].distanceTo(T[i - 1]));
    const out = []; let k = 1;
    for (let i = 0; i < N; i++) { const s = (L.at(-1) * i) / N; while (L[k] < s) k++; out.push(naPloskev(g, T[k - 1].clone().lerp(T[k], (s - L[k - 1]) / (L[k] - L[k - 1])), 0, true, 2)); }
    let S = 0; for (let i = 0; i < N; i++) { const a = out[i], b = out[(i + 1) % N]; S += a.x * b.y - b.x * a.y; }
    return { T: S > 0 ? out : out.reverse(), L: L.at(-1) };
  }
  const N_POLJ = hi ? 252 : 126, NA_POLJE = hi ? 6 : 4; // polj pelikule na obrisu (pri visoki kakovosti prava gostota)
  const { T: OBR, L: DOL_OBR } = enakomerno(f, 0.012, N_POLJ * NA_POLJE);
  const NOT = OBR.map((p) => naPloskev(f, p.clone(), -D_PEL, true, 3));
  const rezPel = (() => {
    // čez pelikulo od znotraj: epiplazma, notranja membrana alveola, svetlina alveola, zunanja membrana, celična membrana
    const P = [[0, 0x35208a], [0.16, 0x35208a], [0.24, 0xb79cff], [0.36, 0xc8f4ff], [0.6, 0xc8f4ff], [0.72, 0xb79cff], [0.82, 0x35208a], [1, 0xe3d4ff]].map(([s, b]) => [s, new THREE.Color(b)]);
    const pos = [], nor = [], col = [], idx = [], N = OBR.length, C = P.length, c = new THREE.Color(), pre = new THREE.Color(0x4a2fa8);
    for (let i = 0; i <= N; i++) for (const [s, b] of P) {
      const a = NOT[i % N], d = OBR[i % N];
      pos.push(a.x + (d.x - a.x) * s, a.y + (d.y - a.y) * s, 0); nor.push(0, 0, 1);
      c.copy(b); if (i % NA_POLJE === 0 && s > 0.2 && s < 0.8) c.copy(pre);
      col.push(c.r, c.g, c.b);
    }
    for (let i = 0; i < N; i++) { if (vUstih(NOT[i].x, NOT[i].y, 0) < 0) continue; for (let j = 0; j < C - 1; j++) { const a = i * C + j, b = a + C; idx.push(a, a + 1, b, a + 1, b + 1, b); } }
    return dodaj(geo(pos, nor, idx, col), mat(0xffffff, { vertexColors: true, clearcoat: 0.4 }));
  })();
  const { T: ENDO } = enakomerno(fEndo, 0.014, hi ? 700 : 260);
  const rezEkto = (() => {
    const zun = NOT.filter((_, i) => i % 2 === 0), D2 = (T) => T.map((p) => new THREE.Vector2(p.x, p.y)), T = [...zun, ...ENDO], pos = [], nor = [], idx = [];
    for (const p of T) { pos.push(p.x, p.y, 0); nor.push(0, 0, 1); }
    for (const [a, b, c] of THREE.ShapeUtils.triangulateShape(D2(zun), [D2(ENDO)])) {
      if (vUstih((T[a].x + T[b].x + T[c].x) / 3, (T[a].y + T[b].y + T[c].y) / 3, 0) < 0) continue;
      const s = (T[b].x - T[a].x) * (T[c].y - T[a].y) - (T[c].x - T[a].x) * (T[b].y - T[a].y);
      if (s > 0) idx.push(a, b, c); else idx.push(a, c, b);
    }
    return dodaj(geo(pos, nor, idx), mat(0x7fb2e6, { roughness: 0.32, clearcoat: 0.7 }));
  })();
  // ---------- endoplazma: notranja meja ektoplazme leve polovice, gleda v celico ----------
  const [endoL] = O.razrezi(O.mreza(fEndo, [KVADER[0], KVADER[1], KVADER[2], KVADER[3], KVADER[4], 0.05], h * 1.5), (x, y, z) => z, (p) => { if (Math.abs(p.z) < 1e-9) naPloskev(fEndo, p, 0, true, 2); });
  const endGeo = pobarvaj(O.geometrija(brezUst(endoL), { noter: true }), (x, y, z, c) => { c.setScalar(1 - 0.42 * gladko(0.35, 0.8, 0.5 + 0.5 * sum(x * 45, y * 45, z * 45))); });
  const endoplazma = dodaj(endGeo, mat(0x4b3d9a, { vertexColors: true, roughness: 0.65, clearcoat: 0.15, sheenColor: new THREE.Color(0x8d7ee0) }));

  // ---------- jedri ----------
  const MK = V3(-0.11, -0.071, 0), JU = 0.092, JA = 22 * UM, JB = 10.2 * UM; // makronukleus 44 × 20 µm, ledvičast, vdrtina proti ustom
  // u ∈ [0, 1] vzdolž, v okoli (0 = trebušna stran, π/2 = proti gledalcu); d = odmik navznoter
  function makroT(u, v, d, out = V3()) {
    const a = Math.PI * u, x = -Math.cos(a), s = Math.sin(a) ** 0.72 * (1 + 0.025 * sum(u * 7, Math.cos(v) * 1.6, Math.sin(v) * 1.6)), k = 1 - d / JB;
    return out.set(MK.x + JA * k * x, MK.y + JU * x * x + JB * k * s * Math.cos(v), JB * k * s * Math.sin(v));
  }
  function makroLupina(v0, v1, nu, nv) {
    const pos = [], nor = [], idx = [], a = V3(), b = V3(), c = V3(), n = V3();
    for (let i = 0; i <= nu; i++) for (let j = 0; j <= nv; j++) {
      const u = i / nu, v = v0 + ((v1 - v0) * j) / nv, w = Math.min(0.996, Math.max(0.004, u));
      makroT(u, v, 0, a); pos.push(a.x, a.y, a.z);
      makroT(w + 1e-3, v, 0, b).sub(makroT(w - 1e-3, v, 0, c)); makroT(w, v + 1e-3, 0, n).sub(makroT(w, v - 1e-3, 0, c));
      n.cross(b).normalize(); nor.push(n.x, n.y, n.z);
    }
    for (let i = 0; i < nu; i++) for (let j = 0; j < nv; j++) { const k = i * (nv + 1) + j, m = k + nv + 1; idx.push(k, k + 1, m, m, k + 1, m + 1); }
    return geo(pos, nor, idx);
  }
  const mMakro = mat(B.jedro, { roughness: 0.32, clearcoat: 0.8 });
  const makro = dodaj(makroLupina(Math.PI, TAU, q(56), q(26)), mMakro), makroPokrov = dodaj(makroLupina(0, Math.PI, q(56), q(26)), mMakro, false);
  // Prerez makronukleusa: ovojnica (dve membrani s porami) in nukleoplazma s kromatinskimi telesci in številnimi jedrci.
  const D_OV = 0.8 * UM;
  const makroRob = (() => {
    const N = hi ? 220 : 110, P = [[0, 0x4a22a0], [0.3, 0x9d6bf5], [0.42, 0xeadcff], [0.6, 0xeadcff], [0.72, 0x9d6bf5], [1, 0x4a22a0]].map(([s, b]) => [s, new THREE.Color(b)]), pos = [], nor = [], col = [], idx = [], por = new THREE.Color(0xc48bff), a = V3(), b = V3();
    for (let i = 0; i <= N; i++) {
      const t = (i % N) / N, u = t < 0.5 ? 2 * t : 2 - 2 * t, v = t < 0.5 ? 0 : Math.PI;
      makroT(u, v, D_OV, a); makroT(u, v, 0, b);
      for (const [s, c] of P) { pos.push(a.x + (b.x - a.x) * s, a.y + (b.y - a.y) * s, 0.0004); nor.push(0, 0, 1); const k = i % 5 === 0 ? por : c; col.push(k.r, k.g, k.b); }
    }
    const C = P.length;
    for (let i = 0; i < N; i++) for (let j = 0; j < C - 1; j++) { const x = i * C + j, y = x + C; idx.push(x, y, x + 1, x + 1, y, y + 1); }
    return dodaj(geo(pos, nor, idx, col), mat(0xffffff, { vertexColors: true, clearcoat: 0.3 }));
  })();
  const makroNot = (() => {
    const nu = hi ? 150 : 70, nw = hi ? 60 : 28, pos = [], idx = [], a = V3(), b = V3();
    for (let i = 0; i <= nu; i++) for (let j = 0; j <= nw; j++) {
      const u = i / nu; makroT(u, Math.PI, D_OV, a); makroT(u, 0, D_OV, b); a.lerp(b, j / nw);
      const rob = Math.min(j, nw - j, i, nu - i) === 0 ? 0 : 1;
      a.z = rob * 0.0045 * gladko(0.5, 0.72, 0.5 + 0.5 * sum(a.x * 85, a.y * 85, 3)); pos.push(a.x, a.y, a.z);
    }
    for (let i = 0; i < nu; i++) for (let j = 0; j < nw; j++) { const k = i * (nw + 1) + j, m = k + nw + 1; idx.push(k, m, k + 1, m, m + 1, k + 1); }
    const g = geo(pos, new Array(pos.length).fill(0), idx); g.computeVertexNormals();
    const np = new THREE.Color(B.nukleoplazma), kr = new THREE.Color(B.kromatin);
    pobarvaj(g, (x, y, z, c) => { c.copy(np).lerp(kr, gladko(0.46, 0.66, 0.5 + 0.5 * sum(x * 85, y * 85, 3))); });
    return dodaj(g, mat(0xffffff, { vertexColors: true, roughness: 0.5, clearcoat: 0.35 }));
  })();
  const jedrcaSez = [];
  for (let t = 0; jedrcaSez.length < (hi ? 46 : 26) && t < 4000; t++) {
    const u = 0.06 + rnd() * 0.88, a = makroT(u, Math.PI, D_OV + 0.006), b = makroT(u, 0, D_OV + 0.006), p = a.lerp(b, rnd()); p.z = 0.002;
    if (jedrcaSez.every((x) => x.p.distanceTo(p) > 0.018)) jedrcaSez.push({ p, s: V3(1, 1, 0.6).multiplyScalar(0.0055 + rnd() * 0.0025) });
  }
  const jedrca = primerki(new THREE.SphereGeometry(1, q(12), q(8)), mat(B.jedrce, { roughness: 0.35 }), jedrcaSez);
  const R_MI = 4 * UM; // mikronukleus: premer 8 µm, v vdrtini makronukleusa
  const MI = V3(MK.x + 0.012, MK.y + JB + R_MI * 0.72, -0.041);
  const mikro = dodaj(new THREE.SphereGeometry(R_MI, q(28), q(18)), mat(0xff7ac0, { roughness: 0.32, clearcoat: 0.8 }));
  mikro.geometry.scale(1.12, 0.94, 0.94); mikro.position.copy(MI);
  mikro.userData.R = R_MI;

  // ---------- celična usta (citostom), požiralnik (citofarinks) in vlakna, ob katerih potuje nov mehurček ----------
  const POT = new THREE.CatmullRomCurve3([[0.35, -0.02, -0.066], [0.428, 0.041, -0.064], [0.586, 0.07, -0.044], [0.663, -0.01, -0.046], [0.555, -0.024, -0.101], [0.352, 0.002, -0.147], [0.017, -0.06, -0.122],
    [-0.165, -0.095, -0.11], [-0.451, -0.023, -0.113], [-0.519, 0.024, -0.087], [-0.586, 0.03, -0.049], [-0.504, 0.046, -0.045], [-0.408, 0.037, -0.048], [-0.125, -0.019, -0.148], [0.187, 0.081, -0.138], [0.28, 0.041, -0.067], [0.4, 0.15, -0.052]].map((p) => V3(...p)), false, "centripetal");
  POT.arcLengthDivisions = 400;
  const ZAC = POT.getPointAt(0);
  const poz = new THREE.CatmullRomCurve3([V3().copy(C0).addScaledVector(CT, C0.r * 0.3), V3(0.268, 0.027, -0.014), V3(0.292, 0.012, -0.043), ZAC.clone().lerp(V3(0.292, 0.012, -0.043), 0.45)]);
  const pozLupina = (() => {
    const g = new THREE.TubeGeometry(poz, q(30), 1, q(18), true), nu = q(30), nv = q(18), pos = [], nor = [], idx = [], c = V3(), n = V3(), P = g.attributes.position;
    // cev s spremenljivim polmerom: ozka pri ustih, lijakasto razširjena ob nastajajočem mehurčku; prečna rebra
    for (let i = 0; i <= nu; i++) for (let j = 0; j <= nv; j++) {
      const k = i * (nv + 1) + j, t = i / nu; g.parameters.path.getPointAt(t, c); n.fromBufferAttribute(P, k).sub(c).normalize();
      const r = 0.0205 + 0.012 * t * t + 0.0008 * gladko(0.3, 0.5, t) * Math.sin(t * 60); pos.push(c.x + n.x * r, c.y + n.y * r, c.z + n.z * r); nor.push(n.x, n.y, n.z);
    }
    idx.push(...g.index.array); g.dispose();
    return { pos, nor, idx };
  })();
  const mUsta = mat(0xf0a4d8, { roughness: 0.4, clearcoat: 0.6, side: THREE.DoubleSide });
  const [pozL, pozD] = O.razrezi(pozLupina, (x, y, z) => z).map((M, i) => dodaj(O.geometrija(M), mUsta, i === 0));
  const obroc = (() => { // rob celičnih ust
    const g = new THREE.TorusGeometry(C0.r * 0.98, 0.0032, q(8), q(30)); g.applyQuaternion(new THREE.Quaternion().setFromUnitVectors(V3(0, 0, 1), CT)); g.translate(C0.x + CT.x * C0.r * 0.35, C0.y + CT.y * C0.r * 0.35, 0);
    const M = { pos: Array.from(g.attributes.position.array), nor: Array.from(g.attributes.normal.array), idx: Array.from(g.index.array) }; g.dispose();
    return O.razrezi(M, (x, y, z) => z).map((K, i) => dodaj(O.geometrija(K), mUsta, i === 0));
  })();
  const vodila = V.vlakna([0, 1, 2, 3, 4].map((i) => {
    const a = (i / 5) * TAU + 0.5, T = [poz.getPointAt(0.45).add(V3(0, Math.cos(a), Math.sin(a)).multiplyScalar(0.031))]; T[0].z = Math.min(-0.004, T[0].z);
    for (let k = 0; k <= 8; k++) { const s = k / 8, p = POT.getPointAt(0.008 + s * 0.11), r = 0.052 - 0.012 * s; p.y += Math.cos(a) * r; p.z = Math.min(-0.006, p.z + Math.sin(a) * r); T.push(p); }
    return new THREE.CatmullRomCurve3(T);
  }), 0.0013, B.citoskelet, { seg: hi ? 24 : 12, rad: 4, sij: 0.25 });
  group.add(vodila);

  // ---------- krčljiva mehurčka z dovodnimi kanalčki in izvodilno poro ----------
  // Stalni mesti spredaj in zadaj ob hrbtni strani (tu na njeni levi, da ju rez pokaže cela).
  const KM = [[-0.545, 0.8], [0.49, 0.7]].map(([x, a]) => { const d = R(x) - D_EKTO - R_KM - 0.006; return V3(x, osY(x) - d * Math.cos(a), -d * Math.sin(a)); });
  const kanali = [], N_KAN = 8, KN = hi ? 22 : 12, KR = hi ? 10 : 6;
  KM.forEach((K, j) => {
    const n = grad(f, K.x, K.y, K.z, V3()).normalize(), t1 = V3(1, 0, 0).addScaledVector(n, -n.x).normalize(), t2 = V3().crossVectors(n, t1);
    for (let i = 0; i < N_KAN; i++) {
      const a = ((i + 0.5) / N_KAN) * TAU + 0.12 * Math.sin(i * 2.4 + j), dl = 0.12 + 0.045 * Math.sin(i * 1.7 + j * 2) ** 2, T = [];
      for (let k = 0; k <= KN; k++) { // vzdolž notranje strani skorje, od ampule navzven
        const s = 0.034 + dl * (k / KN) ** 1.35, w = a + 0.12 * Math.sin(k * 0.5 + i), p = K.clone().addScaledVector(t1, Math.cos(w) * s).addScaledVector(t2, Math.sin(w) * s);
        naPloskev(fEndo, p, -0.012 - 0.03 * (1 - (s - 0.034) / dl) ** 3, false, 3);
        if (p.z > -0.008) break; // kanalček, ki bi segel čez rez, je krajši
        T.push(p);
      }
      if (T.length > 5) kanali.push({ j, T });
    }
  });
  const kanGeo = (() => {
    const pos = [], nor = [], idx = [], a = V3(), b = V3(), t = V3();
    for (const k of kanali) {
      k.zac = pos.length / 3;
      k.T.forEach((p, i) => {
        t.subVectors(k.T[Math.min(k.T.length - 1, i + 1)], k.T[Math.max(0, i - 1)]).normalize(); a.crossVectors(t, V3(0, 0, 1)).normalize(); b.crossVectors(t, a);
        for (let m = 0; m < KR; m++) { const w = (m / KR) * TAU, n = V3().addScaledVector(a, Math.cos(w)).addScaledVector(b, Math.sin(w)); pos.push(p.x, p.y, p.z); nor.push(n.x, n.y, n.z); }
        if (i) for (let m = 0; m < KR; m++) { const x = k.zac + (i - 1) * KR, y = x + KR, u = (m + 1) % KR; idx.push(x + m, x + u, y + m, x + u, y + u, y + m); }
      });
    }
    return geo(pos, nor, idx);
  })();
  const kanalcki = dodaj(kanGeo, mat(0x57d3e2, { side: THREE.DoubleSide, roughness: 0.2, clearcoat: 0.9 }));
  const kmSez = KM.map((p) => ({ p, s: R_KM }));
  const krcljivi = primerki(new THREE.SphereGeometry(1, q(32), q(20)), V.steklo(mat(B.vakuola), { a: 0.5, rf: 3, k: 0.25, rob: "#b4f6ff", rk: 1.2, difuzno: 0.75, iri: 0.25 }), kmSez);
  krcljivi.renderOrder = 4;
  // Utrip (prikazan s periodo 10 s; v resnici je odvisna od slanosti vode): polnjenje iz ampul, nato hitro iztiskanje skozi poro. Medtem ko je
  // mehurček prazen, se kanalčki in ampule napolnijo. Mehurčka utripata izmenično (zamik pol periode).
  const T_KM = 10;
  function stanjeKM(faza) { // → [polmer mehurčka, napolnjenost kanalčkov 0 … 1]
    const g = ((faza % 1) + 1) % 1, pol = g < 0.84 ? gladko(0.06, 0.84, g) : 1 - gladko(0.84, 0.94, g);
    return [R_KM * (0.24 + 0.76 * pol), g < 0.84 ? 1 - gladko(0.1, 0.8, g) : gladko(0.82, 0.96, g)];
  }
  function utrip(t) {
    const st = KM.map((_, j) => stanjeKM(t / T_KM + j * 0.5)), P = kanGeo.attributes.position, N = kanGeo.attributes.normal;
    st.forEach(([r], j) => { kmSez[j].s = r; });
    postavi(krcljivi, kmSez);
    for (const k of kanali) {
      const [, w] = st[k.j], n = k.T.length - 1;
      k.T.forEach((p, i) => {
        const s = i / (n || 1), l = p.distanceTo(k.T[0]) / k.T[0].distanceTo(k.T[n]), amp = Math.exp(-(((l - 0.13) / 0.11) ** 2)); // ampula ob mehurčku
        const r = i === 0 || i === n ? 0.0004 : 0.0036 + 0.0024 * w * (1 - l) + amp * (0.003 + 0.0105 * w) - 0.0016 * l;
        for (let m = 0; m < KR; m++) { const o = k.zac + i * KR + m; P.setXYZ(o, p.x + N.getX(o) * r, p.y + N.getY(o) * r, p.z + N.getZ(o) * r); }
      });
    }
    P.needsUpdate = true;
  }
  utrip(T_KM * 0.8); // začetna slika: prvi mehurček poln, drugi skoraj prazen s polnimi kanalčki
  kanGeo.computeBoundingSphere();
  const PORE = KM.map((K) => { const p = K.clone(); for (let i = 0; i < 6; i++) naPloskev(f, p, 0, false, 1); return { p, n: grad(f, p.x, p.y, p.z, V3()).normalize() }; });
  const pore = primerki(new THREE.TorusGeometry(1.1 * UM, 0.45 * UM, q(8), q(22)), mat(0x35c9dc, { roughness: 0.3, clearcoat: 0.8 }), PORE.map(({ p, n }) => ({ p: p.clone().addScaledVector(n, 0.001), r: new THREE.Quaternion().setFromUnitVectors(V3(0, 0, 1), n) })));

  // ---------- prebavni mehurčki: od požiralnika po stalni poti (cikloza) do celične zadnjične odprtine ----------
  // Polmer po deležu poti: nastane velik (premer 11 µm), se ob zakisanju skrči, z encimi iz lizosomov spet zraste.
  const polmerDV = (s) => 0.046 - 0.018 * gladko(0.02, 0.2, s) + 0.012 * gladko(0.4, 0.6, s) - 0.006 * gladko(0.75, 1, s);
  const velikostDV = (s) => polmerDV(s) * gladko(-0.012, 0.02, s) * (1 - gladko(0.985, 1, s));
  const N_DV = 10, dvBarve = [[0, 0x9ad36a], [0.16, 0xd9c84a], [0.3, 0xe2913c], [0.55, 0xb8743c], [1, 0x7d5636]].map(([s, b]) => [s, new THREE.Color(b)]);
  const barvaDV = (s, c) => { let i = 1; while (i < dvBarve.length - 1 && dvBarve[i][0] < s) i++; const [a, x] = dvBarve[i - 1], [b, y] = dvBarve[i]; return c.copy(x).lerp(y, Math.min(1, Math.max(0, (s - a) / (b - a)))); };
  const palcka = (r, l, n) => new THREE.CapsuleGeometry(r, l, hi ? 2 : 1, n, 1);
  const kepa = (() => { // bakterije v svežem mehurčku: paličice 2 × 0,7 µm, tesno skupaj v krogli
    const g = [], P = [];
    for (let t = 0; g.length < (hi ? 26 : 12) && t < 900; t++) {
      const p = V3(rnd() - 0.5, rnd() - 0.5, rnd() - 0.5).multiplyScalar(1.5);
      if (p.length() > 0.62 || P.some((x) => x.distanceTo(p) < 0.24)) continue;
      P.push(p); const k = palcka(0.075, 0.2, hi ? 6 : 4); k.rotateX(rnd() * 3); k.rotateZ(rnd() * 6); k.translate(p.x, p.y, p.z); g.push(k);
    }
    return V.zdruzi(g);
  })();
  const kasa = (() => { // prebavljena vsebina: grudičasta kepa brez prepoznavnih bakterij
    const g = new THREE.SphereGeometry(0.72, q(26), q(18)), p = g.attributes.position, v = V3();
    for (let i = 0; i < p.count; i++) { v.fromBufferAttribute(p, i); v.multiplyScalar(1 + 0.16 * sum(v.x * 4, v.y * 4, v.z * 4)); p.setXYZ(i, v.x, v.y, v.z); }
    g.computeVertexNormals(); return g;
  })();
  const barvni = () => mat(0xffffff, { roughness: 0.4, clearcoat: 0.6 });
  const dv = [0, 1, 2].map((i) => { const m = new THREE.InstancedMesh([new THREE.SphereGeometry(1, q(24), q(16)), kepa, kasa][i], i ? barvni() : V.steklo(mat(0xffe2a8), { a: 0.2, brez: true, rob: "#ffd9a0", rk: 0.9, difuzno: 0.4, iri: 0.2 }), N_DV); if (!i) m.renderOrder = 3; group.add(m); return m; });
  const vsebina = (s) => gladko(0.16, 0.3, s); // 0 = cele bakterije, 1 = prebavljena kaša
  const legaDV = (i, t) => ((((i + 0.12) / N_DV + t / 150) % 1) + 1) % 1; // krog traja v resnici 21–60 min, tu 150 s
  function postaviDV(t) {
    const c = new THREE.Color();
    for (let i = 0; i < N_DV; i++) {
      const s = legaDV(i, t), r = Math.max(1e-4, velikostDV(s)), k = vsebina(s);
      POT.getPointAt(s, o3.position); o3.rotation.set(i * 1.3 + s * 9, i * 2.1, s * 7);
      [1, 1 - k, k].forEach((u, j) => { o3.scale.setScalar(r * Math.max(1e-3, u)); o3.updateMatrix(); dv[j].setMatrixAt(i, o3.matrix); dv[j].setColorAt(i, j ? barvaDV(s, c) : c.setRGB(1, 1, 1)); });
    }
    for (const m of dv) { m.instanceMatrix.needsUpdate = true; m.instanceColor.needsUpdate = true; m.computeBoundingSphere(); }
  }
  postaviDV(0);

  // ---------- celična zadnjična odprtina (citoprokt): ozka reža na trebušni strani za usti ----------
  const CP = { x: 0.415, a: -(Math.PI - 0.24) };
  const citoprokt = (() => {
    const nu = q(30), nv = q(16), pos = [], idx = [], col = [], p = V3(), n = V3(), t = new THREE.Color(0x241046), s = new THREE.Color(0xe39ad0), c = new THREE.Color();
    for (let i = 0; i <= nu; i++) for (let j = 0; j <= nv; j++) { // vretenasta krpica na površini: dve ustnici in temna reža med njima
      const u = (2 * i) / nu - 1, w = (2 * j) / nv - 1, sir = 0.0165 * Math.sqrt(Math.max(0, 1 - u * u)), r = Math.abs(w);
      naPovrsini(CP.x + u * 0.058, CP.a + (w * sir) / R(CP.x), f, 0, p); grad(f, p.x, p.y, p.z, n).normalize();
      const v = 0.0012 + 0.0052 * Math.sin(Math.PI * Math.min(1, r * 1.05)) * Math.sqrt(Math.max(0, 1 - u * u)) - (r === 1 || Math.abs(u) === 1 ? 0.0022 : 0);
      p.addScaledVector(n, v); pos.push(p.x, p.y, p.z); c.copy(t).lerp(s, gladko(0.12, 0.45, r + 0.35 * u * u * u * u)); col.push(c.r, c.g, c.b);
    }
    for (let i = 0; i < nu; i++) for (let j = 0; j < nv; j++) { const a = i * (nv + 1) + j, b = a + nv + 1; idx.push(a, a + 1, b, a + 1, b + 1, b); }
    const g = geo(pos, new Array(pos.length).fill(0), idx, col); g.computeVertexNormals();
    return dodaj(g, mat(0xffffff, { vertexColors: true, roughness: 0.35, side: THREE.DoubleSide }));
  })();

  // ---------- migetalke ----------
  // Migetalka je parabola p(s) = a·s + b·s²: matrika primerka ima stolpca a (smer ob korenini) in b (upogib), zato se
  // vsaka res upogiba, ne le nagiba.
  const cilGeo = (S, r) => {
    const pos = [], nor = [], idx = [], K = 3;
    for (let i = 0; i <= S; i++) for (let j = 0; j < K; j++) { const s = i / S, w = (j / K) * TAU, d = r * (1 - 0.55 * s); pos.push(Math.cos(w) * d, s, s * s + Math.sin(w) * d); nor.push(Math.cos(w), 0, Math.sin(w)); }
    for (let i = 0; i < S; i++) for (let j = 0; j < K; j++) { const a = i * K + j, b = i * K + ((j + 1) % K); idx.push(a, a + K, b, b, a + K, b + K); }
    return geo(pos, nor, idx);
  };
  const DU = hi ? 2 : 3, VR = hi ? 48 : 32; // vsako drugo polje v obeh smereh (nizka: vsako tretje)
  const cil = [];
  function dodajCil(sez, S, a, i, j) {
    const x = xLoka(S), p = naPovrsini(x, a);
    if (fVot(p.x, p.y, p.z) < 0.014 || Math.hypot((p.x - CP.x) / 0.066, ((a - CP.a) * R(x)) / 0.026) < 1) return; // ne v ustni votlini in ne na citoproktu
    const n = grad(f, p.x, p.y, p.z, V3()).normalize(), naz = V3(1, 0, 0).addScaledVector(n, -n.x);
    if (naz.lengthSq() < 0.02) naz.set(0, -Math.cos(a), Math.sin(a)).multiplyScalar(x < 0 ? 1 : -1).addScaledVector(n, -n.dot(naz)); naz.normalize();
    const des = V3().crossVectors(naz, n).multiplyScalar(-1); // desna stran kinete: na trebuhu proti +z
    const e = naz.multiplyScalar(0.94).addScaledVector(des, 0.34).normalize(), s = V3().crossVectors(n, e);
    sez.push({ p, n, e, s, x, a, i, j, L: (10.2 + 0.8 * rnd()) * UM, f: S / (VAL * 1.41) + (3 * (a < 0 ? a + TAU : a)) / TAU });
  }
  for (let i = 0; i < VR; i++) for (let j = 0; ; j++) {
    const S = (j * DU + 0.5) * ENOTA; if (S > LOK_VSE - 0.012) break;
    const sirina = (TAU * R(xLoka(S))) / VR;
    if ((sirina < 0.0165 && i % 2) || (sirina < 0.0085 && i % 4)) continue; // proti koncema se vrste stikajo v šivih
    const a = ((i + 0.5) / VR) * TAU; dodajCil(cil, S, a > Math.PI ? a - TAU : a, i, j);
  }
  // Kineta tik ob rezu (samo v prerezu): migetalka na vsakem polju, kot je v vrsti res.
  const obRezu = [];
  for (const a of [-0.012, -(Math.PI - 0.012)]) for (let S = 0.5 * ENOTA; S < LOK_VSE - 0.012; S += ENOTA * (hi ? 1 : 1.5)) dodajCil(obRezu, S, a, -1, 0);
  const KREM = B.bicek;
  // dvostranski material: senčenje stikov (GTAO) bi tanke migetalke ob površini sicer počrnilo
  const mCil = mat(KREM, { side: THREE.DoubleSide, roughness: 0.4, clearcoat: 0.4, emissive: new THREE.Color(KREM).multiplyScalar(0.45) });
  const G_CIL = cilGeo(hi ? 4 : 2, hi ? 0.03 : 0.036);
  const seznami = { prerez: [...cil.filter((c) => c.p.z < 0), ...obRezu], cela: cil, prosojna: cil.filter((c) => c.i % 2 === 0 && (c.j + (c.i >> 1)) % 2 === 0) };
  const migetalke = new THREE.InstancedMesh(G_CIL, mCil, cil.length); group.add(migetalke);
  const M4 = new THREE.Matrix4(), va = V3(), vb = V3(), vc = V3();
  // Utrip migetalke v fazi g: hiter, skoraj iztegnjen zamah nazaj (9 od 35 ms), nato upognjen povratek ob površini.
  function parabola(c, g) {
    const u = ((g % 1) + 1) % 1, Z = 0.26, w = u < Z ? u / Z : 1 - (u - Z) / (1 - Z), al = -0.7 + 1.7 * (w * w * (3 - 2 * w)), k = u < Z ? 0 : Math.sin((Math.PI * (u - Z)) / (1 - Z));
    va.copy(c.n).multiplyScalar(Math.cos(al)).addScaledVector(c.e, Math.sin(al));
    vb.copy(c.e).multiplyScalar(-0.28 + 0.8 * k).addScaledVector(c.n, -0.28 * k).addScaledVector(c.s, 0.16 * k);
    const L = (va.length() + 4 * vc.copy(va).add(vb).length() + vc.addVectors(va, vb).add(vb).length()) / 6, m = c.L / L;
    va.multiplyScalar(m); vb.multiplyScalar(m); vc.crossVectors(va, vb).normalize().multiplyScalar(c.L);
    return M4.makeBasis(vc, va, vb).setPosition(c.p);
  }
  let prikaz = "prerez";
  const F_CIL = 0.7; // utripov na sekundo; v resnici okoli 30
  function postaviCil(m, sez, t) { m.count = sez.length; sez.forEach((c, i) => m.setMatrixAt(i, parabola(c, t * F_CIL + c.f))); m.instanceMatrix.needsUpdate = true; }

  // Čop daljših, mirnejših migetalk na zadnjem koncu.
  const repSez = [];
  for (let i = 0; i < 15; i++) {
    const a = i * 2.4, r = 0.042 * Math.sqrt((i + 0.5) / 15), p = naPovrsini(X1 - 0.004 - 0.02 * (r / 0.042) ** 2, a);
    const n = grad(f, p.x, p.y, p.z, V3()).normalize(), e = V3(0, -Math.cos(a), Math.sin(a)), s = V3().crossVectors(n, e).normalize();
    repSez.push({ p, n: n.lerp(V3(1, 0, 0), 0.55).normalize(), e, s, L: (17 + 3 * rnd()) * UM, f: i * 0.17 });
  }
  const rep = new THREE.InstancedMesh(G_CIL, mCil, repSez.length); group.add(rep);
  function postaviRep(t) {
    repSez.forEach((c, i) => {
      const k = 0.12 * Math.sin(t * 1.3 + c.f * TAU);
      va.copy(c.n).addScaledVector(c.s, k); vb.copy(c.e).multiplyScalar(0.22).addScaledVector(c.s, -1.6 * k); vc.crossVectors(va, vb).normalize().multiplyScalar(c.L);
      const m = c.L / va.clone().addScaledVector(vb, 0.6).length(); rep.setMatrixAt(i, M4.makeBasis(vc, va.multiplyScalar(m), vb.multiplyScalar(m)).setPosition(c.p));
    });
    rep.instanceMatrix.needsUpdate = true;
  }
  // Ustne migetalke: ventralni in dorzalni peniculus ter quadrulus, vsak po 4 vrste, na levi in hrbtni steni votline.
  const ustne = [], NV = votlina.length - 1;
  [[-0.62, 0.075], [-0.12, 0.075], [0.62, 0.13]].forEach(([sr, raz], tr) => { for (let v = 0; v < 4; v++) for (let k = 0, K = hi ? 34 : 14; k < K; k++) {
    if (!hi && v % 2) continue;
    const s = (0.1 + (0.84 * k) / (K - 1)) * NV, i = Math.min(NV - 1, Math.floor(s)), A = votlina[i], Bt = votlina[i + 1], c = V3().lerpVectors(A, Bt, s - i), r = A.r + (Bt.r - A.r) * (s - i);
    const T = V3().subVectors(Bt, A).normalize(), H = V3(T.y, -T.x, 0), be = sr + (v - 1.5) * raz * (0.06 / Math.max(0.03, r)) * 0.5; // H: proti hrbtu, −z: proti levi
    const smer = V3(0, 0, -Math.cos(be)).addScaledVector(H, Math.sin(be)), p = c.clone().addScaledVector(smer, r); naPloskev(f, p, 0, false, 3);
    if (Math.abs(f(p.x, p.y, p.z)) > 1e-3 || p.z > -0.006 || Math.abs(fVot(p.x, p.y, p.z)) > 0.006) continue;
    const n = grad(f, p.x, p.y, p.z, V3()).normalize(), e = T.clone().addScaledVector(n, -n.dot(T)).normalize();
    ustne.push({ p, n, e, s: V3().crossVectors(n, e), L: Math.min(6 * UM, r * 0.95), f: k * (hi ? 0.055 : 0.13) + v * 0.05, tr });
  } });
  const membranele = new THREE.InstancedMesh(G_CIL, mat(0xffc36b, { side: THREE.DoubleSide, roughness: 0.4, clearcoat: 0.4, emissive: new THREE.Color(0x5a3a10) }), ustne.length); group.add(membranele);
  const T0 = 0.4;
  let cas = T0;
  function postaviMigetalke() { postaviCil(migetalke, seznami[prikaz], cas); postaviCil(membranele, ustne, cas * 1.6); postaviRep(cas); }
  postaviMigetalke();
  for (const m of [migetalke, membranele, rep]) m.computeBoundingSphere();

  // ---------- trihociste: vretenca med polji pelikule, pravokotno na površino ----------
  const vreteno = (rad) => new THREE.LatheGeometry([[0.0001, -1.85], [0.3, -1.72], [0.46, -1.1], [0.47, -0.2], [0.36, 0.55], [0.17, 1.0], [0.11, 1.4], [0.0001, 1.85]].map(([r, y]) => new THREE.Vector2(r * UM, y * UM)), rad);
  const triSez = [];
  for (let i = NA_POLJE / 2; i < OBR.length; i += NA_POLJE) {
    const p = OBR[i], n = grad(f, p.x, p.y, 0, V3()).setZ(0).normalize(), c = p.clone().addScaledVector(n, -(D_PEL + 2.05 * UM)), d = c.clone().addScaledVector(n, -1.85 * UM);
    if (fVot(p.x, p.y, 0) < 0.03 || f(d.x, d.y, 0) > -0.026 || fEndo(d.x, d.y, 0) < 0.0005) continue; // v ustni votlini trihocist ni
    if (triSez.length && triSez.at(-1).p.distanceTo(c) < 0.0088) continue;
    triSez.push({ p: c, n, r: new THREE.Quaternion().setFromUnitVectors(GOR, n) });
  }
  const mTri = mat(0xffe08a, { emissive: new THREE.Color(0x4a3a14), roughness: 0.3, clearcoat: 0.7 });
  const trihociste = primerki(vreteno(hi ? 8 : 4), mTri, triSez);
  // Izstreljene trihociste: skupina ob draženem mestu na hrbtni strani, igle dolge 22–30 µm z nespremenjeno konico.
  const izSez = [];
  for (let t = 0; izSez.length < 13 && t < 300; t++) {
    const x = 0.05 + (rnd() - 0.5) * 0.24, a = -0.42 + (rnd() - 0.5) * 0.7, p = naPovrsini(x, a), n = grad(f, p.x, p.y, p.z, V3()).normalize();
    if (izSez.some((s) => s.k.distanceTo(p) < 0.03)) continue;
    n.x += (rnd() - 0.5) * 0.3; n.z += (rnd() - 0.5) * 0.3; n.normalize();
    izSez.push({ k: p, p: p.clone().addScaledVector(n, 0.004), r: new THREE.Quaternion().setFromUnitVectors(GOR, n), s: V3(1, (22 + 8 * rnd()) * UM, 1) });
  }
  const izstreljene = primerki(new THREE.LatheGeometry([[0.0001, 0], [0.0021, 0.01], [0.0021, 0.9], [0.0034, 0.915], [0.0016, 0.96], [0.0001, 1]].map(([r, y]) => new THREE.Vector2(r, y)), hi ? 7 : 5), mTri, izSez);

  // ---------- mitohondriji (največ tik pod skorjo) in zrnca endoplazme ----------
  const jedroD = (p) => { const u = Math.min(1, Math.abs(p.x - MK.x) / JA), g = JB * (1 - u * u) ** 0.36, d = Math.hypot(p.y - MK.y - JU * u * u, p.z) - g; return Math.max(d * 0.8, Math.abs(p.x - MK.x) - JA); };
  const pozT = poz.getSpacedPoints(12);
  const prosto = (p, r) => jedroD(p) > r && p.distanceTo(MI) > R_MI * 1.12 + r && KM.every((K) => p.distanceTo(K) > R_KM + r) && pozT.every((c) => c.distanceTo(p) > 0.034 + r) && kanali.every((k) => k.T.every((c) => c.distanceTo(p) > 0.02 + r));
  const potT = POT.getSpacedPoints(110).map((p, i) => ({ p, r: polmerDV(i / 110) })), pot = (p, r) => potT.every((c) => c.p.distanceTo(p) > c.r + r); // pot prebavnih mehurčkov ostane prosta
  const mitSez = [];
  for (let t = 0; mitSez.length < (hi ? 560 : 170) && t < 9000; t++) {
    const x = X0 + 0.05 + rnd() * (X1 - X0 - 0.1), a = -rnd() * Math.PI, skorja = rnd() < 0.72;
    const p = naPovrsini(x, a, fEndo, skorja ? -0.0065 - rnd() * 0.004 : -0.02 - rnd() * 0.12);
    if (p.z > -0.013 || fEndo(p.x, p.y, p.z) > -0.0062 || !pot(p, 0.009) || !prosto(p, 0.01)) continue;
    const n = grad(fEndo, p.x, p.y, p.z, V3()).normalize(), w = rnd() * TAU, e = V3(Math.cos(w), 0, 0).addScaledVector(V3(0, Math.cos(a), -Math.sin(a)), Math.sin(w)); e.addScaledVector(n, -n.dot(e)).normalize();
    mitSez.push({ p, r: new THREE.Quaternion().setFromUnitVectors(GOR, e), s: 0.85 + rnd() * 0.4 });
  }
  const mitohondriji = primerki(new THREE.CapsuleGeometry(0.35 * UM, 1.2 * UM, hi ? 2 : 1, hi ? 7 : 5, 1), mat(B.mitohondrij, { roughness: 0.32, clearcoat: 0.8 }), mitSez);
  const zrnca = [];
  for (let t = 0; zrnca.length < (hi ? 2600 : 1000) && t < 20000; t++) {
    const x = X0 + 0.06 + rnd() * (X1 - X0 - 0.12), r = R(x) * Math.sqrt(rnd()), a = -rnd() * Math.PI, p = V3(x, osY(x) - r * Math.cos(a), -r * Math.sin(-a)); p.z = -Math.abs(p.z);
    if (fEndo(p.x, p.y, p.z) < -0.006 && p.z < -0.004 && jedroD(p) > 0.004 && p.distanceTo(MI) > 0.04 && pot(p, 0.003)) zrnca.push(p);
  }
  const prah = V.pike(zrnca, 0x8a78e0, 0.0046, 0.5); group.add(prah);

  // ---------- bakterije: hrana, ki jo tok vode ob ustni kotanji nese v usta ----------
  const TOK = (() => { const T = [V3(-0.82, 0.42, -0.24), V3(-0.8, 0.28, -0.2)]; for (const p of O.kotanja.filter((_, i) => i > 1 && i % 3 === 0)) T.push(V3(p.x, p.y + 0.012, p.z)); T.push(V3(-0.05, 0.2, -0.012), V3(0.05, 0.135, -0.022), V3(0.14, 0.08, -0.016)); return new THREE.CatmullRomCurve3(T, false, "centripetal"); })();
  const N_BAK = hi ? 96 : 54, bak = [];
  for (let i = 0; i < N_BAK; i++) bak.push({ s: (i + rnd() * 0.8) / N_BAK, a: rnd() * TAU, r: Math.sqrt(rnd()), v: V3(rnd() - 0.5, rnd() - 0.5, rnd() - 0.5) });
  const bakterije = new THREE.InstancedMesh(palcka(0.4 * UM, 1.4 * UM, hi ? 7 : 5), mat(0x9ee06a, { roughness: 0.4, clearcoat: 0.6, emissive: new THREE.Color(0x142808) }), N_BAK); group.add(bakterije);
  const bakP = bak.map(() => V3());
  function postaviBak(t) {
    bak.forEach((b, i) => {
      const s = (b.s + t * 0.02) % 1, p = bakP[i], w = 0.17 * (1 - gladko(0.05, 0.75, s)) + 0.011; TOK.getPointAt(s, p); TOK.getTangentAt(s, va);
      p.x += b.v.x * 0.3 * (1 - gladko(0.1, 0.8, s)); p.y += Math.cos(b.a) * b.r * w; p.z = Math.min(-0.006, p.z + Math.sin(b.a) * b.r * w);
      for (let k = 0; k < 4; k++) { const d = f(p.x, p.y, p.z); if (d > 0.0088) break; grad(f, p.x, p.y, p.z, vb).normalize(); p.addScaledVector(vb, 0.009 - d); p.z = Math.min(-0.005, p.z); } // ne v celico
      o3.position.copy(p); o3.quaternion.setFromUnitVectors(GOR, va.addScaledVector(b.v, 1.1 * (1 - 0.5 * s)).normalize()); o3.scale.setScalar(gladko(0, 0.03, s) * (1 - gladko(0.975, 1, s)) + 1e-4); o3.updateMatrix(); bakterije.setMatrixAt(i, o3.matrix);
    });
    bakterije.instanceMatrix.needsUpdate = true;
  }
  postaviBak(0); bakterije.computeBoundingSphere();

  // ---------- deli ----------
  const [[trL, trD], [koL, koD], [voL, voD]] = povrsina, naj = (sez, fn) => sez.reduce((a, b) => (fn(b) < fn(a) ? b : a));
  const naTrupu = naPovrsini(-0.28, -0.75), vKotanji = naPovrsini(-0.4, -(Math.PI - 0.42));
  del("pelikula", "Pelikula", "Čvrsta, a prožna ovojnica: celična membrana in pod njo ploščati mešički (alveoli) v pravilnem vzorcu. Iz sredine vsakega polja izrašča ena migetalka ali dve. Pelikula daje parameciju stalno obliko copata.", "#8f9bf0",
    [trL.polna, trD.polna, trL.steklena, trD.steklena, rezPel], naTrupu.toArray(), { ovoj: false });
  del("migetalke", "Migetalke", "Kratke dlačice (10 µm) v vzdolžnih vrstah. Vsaka hitro zamahne nazaj in se upognjena vrne; sosednje so malo zamaknjene, zato po celici tečejo valovi. V resnici utripnejo približno 30-krat na sekundo, tu so upočasnjene.", KREM,
    [migetalke], naj(seznami.prosojna.filter((c) => c.p.z < 0), (c) => Math.abs(c.x + 0.1) + Math.abs(c.a + 0.5)).p.toArray(), { ovoj: false });
  del("repne-migetalke", "Daljše migetalke na zadnjem koncu", "Čop daljših migetalk, po katerem je vrsta Paramecium caudatum dobila ime (latinsko cauda pomeni rep).", KREM, [rep], repSez[0].p.toArray());
  del("ektoplazma", "Ektoplazma", "Bistra in čvrstejša zunanja plast citoplazme pod pelikulo, v kateri so trihociste in korenine migetalk. Debela je približno 5 µm.", "#7fb2e6",
    [rezEkto], naPovrsini(-0.05, 0, f, -(D_PEL + D_EKTO) / 2).toArray(), { ovoj: false });
  del("endoplazma", "Endoplazma", "Zrnata, bolj tekoča notranjost celice. Počasi kroži in s seboj nosi prebavne mehurčke.", "#5b4bb0",
    [endoplazma], naPovrsini(0.28, -1.1, fEndo).toArray(), { ovoj: false });
  del("trihociste", "Trihociste", "Vretenca, dolga približno 4 µm, ki stojijo pravokotno pod površjem. Ob draženju izstrelijo ostro iglo.", "#ffe08a",
    [trihociste], naj(triSez, (s) => s.p.distanceTo(V3(-0.3, -0.2, 0))).p.toArray());
  del("izstreljene-trihociste", "Izstreljene trihociste", "Ob napadu ali draženju se trihocista v trenutku podaljša v iglo, dolgo do 30 µm. Tako paramecij odvrača plenilce.", "#ffe08a",
    [izstreljene], izSez[0].p.clone().addScaledVector(V3(0, 0.915, 0).applyQuaternion(izSez[0].r), izSez[0].s.y).toArray());
  del("ustna-kotanja", "Ustna kotanja", "Plitev žleb, ki teče od leve strani sprednjega konca poševno do sredine trebušne strani. Migetalke v njem ženejo vodo z bakterijami proti ustom.", "#b27be8",
    [koL.polna, koD.polna, koL.steklena, koD.steklena], vKotanji.toArray(), { ovoj: false });
  const votlinaT = naj(ustne, (c) => c.p.x).p; // blizu ustja, da se vidi tudi pri celi celici
  del("ustna-votlina", "Ustna votlina", "Lijak na koncu ustne kotanje, ki se zoži do celičnih ust. V njej se hrana zbere in zgosti.", "#7a45c4",
    [voL.polna, voD.polna], votlinaT.toArray(), { ovoj: false });
  del("ustne-migetalke", "Ustne migetalke", "Trije pasovi po štiri goste vrste migetalk (dva penikulusa in kvadrulus) na levi steni ustne votline potiskajo bakterije k celičnim ustom.", "#ffc36b",
    [membranele], naj(ustne, (c) => Math.abs(c.p.x - 0.07)).p.toArray());
  del("celicna-usta", "Celična usta in požiralnik", "Odprtina na dnu ustne votline (citostom), kjer ni pelikule, in kratek požiralnik (citofarinks). Na njegovem koncu nastane prebavni mehurček, ki ob vlaknih odpotuje proti zadnjemu koncu celice.", "#f0a4d8",
    [pozL, pozD, ...obroc, vodila], poz.getPointAt(0.5).add(V3(0, -0.0205, -0.004)).toArray());
  del("bakterije", "Bakterije (hrana)", "Paramecij se hrani predvsem z bakterijami. Tok vode, ki ga delajo migetalke, jih nese po ustni kotanji v usta.", "#9ee06a", [bakterije], naj(bakP, (p) => Math.abs(p.x + 0.15) + (p.y > 0.3 ? 1 : 0)).toArray());
  del("makronukleus", "Makronukleus", "Veliko ledvičasto jedro z zelo veliko kopijami genov. Upravlja vsakodnevno delovanje celice; brez njega celica ne preživi.", B.jedro,
    [makro, makroPokrov, makroRob], makroT(0.35, Math.PI * 1.12, 0).toArray());
  del("makronukleus-notranjost", "Notranjost makronukleusa", "Zgoščena telesca kromatina (DNK z beljakovinami) in številna temna jedrca, v katerih nastajajo ribosomi.", B.nukleoplazma,
    [makroNot, jedrca], jedrcaSez[0].p.toArray());
  del("mikronukleus", "Mikronukleus", "Majhno jedro s celotnim dednim zapisom v dveh kopijah. Pomembno je pri spolnem procesu (konjugaciji), ko si dve celici izmenjata del dedne snovi. Ta vrsta ima en sam mikronukleus.", "#ff7ac0",
    [mikro], [MI.x, MI.y + R_MI * 0.94, MI.z]);
  del("krcljivi-mehurcek", "Krčljiva mehurčka", "Vsak ima stalno mesto ob hrbtni strani in venec kanalčkov, zato je videti kot zvezda. Kanalčki zbirajo vodo, ki stalno vdira v celico, mehurček se napolni in jo iztisne skozi poro. Mehurčka utripata izmenično.", B.vakuola,
    [krcljivi, kanalcki], [KM[0].x, KM[0].y, KM[0].z + R_KM * 0.95]);
  del("izvodilni-pori", "Izvodilni pori", "Stalni odprtini na hrbtni strani pelikule, skozi kateri krčljiva mehurčka iztisneta vodo.", "#35c9dc", [pore], PORE[0].p.toArray());
  del("prebavni-mehurcki", "Prebavni mehurčki", "Nastanejo na koncu požiralnika in krožijo po stalni poti. Najprej se zakisajo in skrčijo, nato encimi razgradijo bakterije, ostanki pa gredo iz celice. V resnici to traja 21 do 60 minut.", "#9ad36a",
    dv, POT.getPointAt(legaDV(3, 0)).toArray());
  del("mitohondriji", "Mitohondriji", "Drobne paličice, dolge približno 2 µm, največ tik pod skorjo. S celičnim dihanjem dajejo energijo za utripanje migetalk. Narisan je le manjši del.", B.mitohondrij,
    [mitohondriji], naj(mitSez, (m) => m.p.distanceTo(V3(0.25, -0.14, -0.08))).p.toArray());
  del("citoprokt", "Celična zadnjična odprtina", "Reža na trebušni strani za usti (citoprokt). Tu se prebavni mehurček zlije s površino in izloči neprebavljene ostanke.", "#e39ad0",
    [citoprokt], naPovrsini(CP.x, CP.a).toArray());

  // ---------- nadzor ----------
  const samoPrerez = [rezPel, rezEkto, endoplazma, makroRob, makroNot, jedrca, trihociste];
  const notranji = [makro, mikro, pozL, obroc[0], vodila, krcljivi, kanalcki, ...dv, mitohondriji, prah]; // vidni v prerezu in skozi prosojno pelikulo
  function pokazi(v) {
    prikaz = seznami[v] ? v : "prerez";
    const rez = prikaz === "prerez", cela = prikaz === "cela", steklena = prikaz === "prosojna";
    for (const m of samoPrerez) m.visible = rez;
    for (const m of notranji) m.visible = !cela;
    for (const m of [makroPokrov, pozD, obroc[1]]) m.visible = steklena;
    for (const [l, d] of povrsina.slice(0, 2)) { l.polna.visible = !steklena; d.polna.visible = cela; l.steklena.visible = d.steklena.visible = steklena; }
    voD.polna.visible = !rez;
    postaviCil(migetalke, seznami[prikaz], cas);
  }
  const nadzor = [{
    tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Cela celica"], ["prosojna", "Prosojna"]], vrednost: "prerez", ob: pokazi, ponastaviPogled: true,
  }];
  if (ctx.zacetek && seznami[ctx.zacetek.prikaz]) nadzor[0].vrednost = ctx.zacetek.prikaz;
  pokazi(nadzor[0].vrednost);

  V.poliraj(group, deli, {
    pelikula: { tex: null, rough: 0.5, cc: 0.25, ccr: 0.35 }, migetalke: { tex: null }, "repne-migetalke": { tex: null }, "ustna-kotanja": { tex: null, rough: 0.5, cc: 0.3, ccr: 0.35 }, "ustne-migetalke": { tex: null },
    ektoplazma: { tex: "fino", rf: 160, k: 0.5, b: 0.12 },
    endoplazma: { tex: "fino", rf: 60, k: 1.1, b: 0.24, rough: 0.8, cc: 0 },
    trihociste: { tex: null }, "izstreljene-trihociste": { tex: null }, bakterije: { tex: null },
    "ustna-votlina": { tex: "vlakna", rf: 120, k: 0.8, b: 0.2 },
    "celicna-usta": { tex: null }, citoprokt: { tex: null }, "izvodilni-pori": { tex: null },
    makronukleus: { tex: "gube", rf: 40, k: 1.1, b: 0.2 }, "makronukleus-notranjost": { tex: "fino", rf: 200, k: 0.6, b: 0.12 },
    mikronukleus: { tex: "zrna", rf: 140, k: 0.8 },
    "krcljivi-mehurcek": { tex: null }, "prebavni-mehurcki": { tex: null }, mitohondriji: { tex: null },
  });
  // stikalo »Barve kot v učbeniku« (po poliranju, da shrani končne barve)
  nadzor.push(V.barveUcbenika(deli, {
    pelikula: "#e8a0b0", migetalke: "#c9a46a", "repne-migetalke": "#c9a46a", ektoplazma: "#f3ead8", endoplazma: "#e3c29a", trihociste: "#4f95e8", "izstreljene-trihociste": "#4f95e8", "ustna-kotanja": "#c98ab0",
    "ustna-votlina": "#a8628f", "ustne-migetalke": "#d99a3a", "celicna-usta": "#8a4a8a", bakterije: "#68a03a", makronukleus: "#9a6fe0", "makronukleus-notranjost": "#cdb8f5", mikronukleus: "#4a2fa3",
    "krcljivi-mehurcek": "#7ccdf0", "izvodilni-pori": "#2f9fd0", "prebavni-mehurcki": "#e2b36c", citoprokt: "#8a4a8a",
  }));

  group.userData.preizkus = { O, UM, cil, seznami, ustne, repSez, triSez, izSez, mitSez, KM, R_KM, stanjeKM, kanali, PORE, POT, polmerDV, velikostDV, legaDV, N_DV, jedroD, makroT, MI, R_MI, JA, JB, CP, bakP, zrnca, OBR, NOT, DOL_OBR, N_POLJ, V_KINET, ENOTA, parabola, korak: (t) => { cas = t; postaviMigetalke(); utrip(t); postaviDV(t); postaviBak(t); } };
  return {
    group,
    oder: "celica",
    // prerez: na ploskev reza in malo s trebušne strani; cela celica: bolj od zgoraj na trebušno stran z ustno kotanjo
    pogled: () => (prikaz === "prerez" ? [0.02, 0.55, 1] : [-0.1, 1, 0.45]),
    okvir: ({ pokoncno } = {}) => ({ sredisce: [0.02, pokoncno ? 0 : 0.03, 0], polmer: pokoncno ? 1.0 : 0.84 }),
    // seznam delov kaže le dele, ki so v trenutnem prikazu vidni
    get deli() { return deli.filter((d) => d.meshes.some((m) => { for (let o = m; o; o = o.parent) if (!o.visible) return false; return true; })); },
    nadzor,
    korak(t) {
      if (!gib || !Number.isFinite(t)) return;
      cas = T0 + t; postaviMigetalke(); postaviBak(t);
      if (prikaz !== "cela") { utrip(T_KM * 0.8 + t); postaviDV(t); }
    },
    dispose() {
      group.traverse((x) => { if (x.geometry) x.geometry.dispose(); if (x.isInstancedMesh) x.dispose(); });
      odpad.forEach((m) => m.dispose());
    },
  };
}
