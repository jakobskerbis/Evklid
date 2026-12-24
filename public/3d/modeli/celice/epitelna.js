// Epitelna celica z mikrovili (enterocit tankega črevesa) v tkivu: prerezana celica med dvema prerezanima in dvema celima
// sosedama, pod njimi bazalna lamina in vezivo s kapilaro. Pogodba graditelja: docs/3d.md.
// Mere (µm; viri): višina 20–30, širina 5,5 (pes) do 10 (človek, izračun iz polmera), zato je tu 8;
// prostornina 1450 µm³ (hrček); mikrovili 1–2 × 0,1, 2000–3600 na celico, 40–80 na µm²; v vsakem 20–30 aktinskih niti; terminalna mreža sega 0,5–1 µm globoko; stični kompleks po
// vrsti od vrha: tesni stik, pasasti stik (reža 20 nm, 0,2–0,5 µm), dezmosom (reža 24 nm; Farquhar in Palade 1963); mitohondriji
// okoli 13 % citoplazme; hemidezmosomi v črevesu so tipa II (α6β4 in plektin); kapilara ima okenca na strani epitelija.
import { videzCelic, BARVE as BC } from "../../celice-videz.js";

export const info = {
  id: "celica-epitelna",
  naslov: "Epitelna celica z mikrovili",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Visoka šestkotna celica črevesnega epitelija (enterocit, približno 21 µm × 8 µm) med sosedami, s katerimi je tesno spojena. Na vrhu ima krtačasti obrobek iz mikrovilov, ki močno poveča površino za vsrkavanje hranil, pod njo je kapilara, ki hranila odnese. Organelov je manj kot v resnici, membrane, ribosomi in stiki pa so povečani, da jih vidiš.",
  poskusi: "Vklopi »Pot glukoze« in poišči beljakovine, skozi katere glukoza vstopi v celico in jo zapusti. Zakaj niso na isti strani celice?",
  merilo: { m: 38.5e-6, oznaka: "38,5 µm" },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka", gib = ctx.gibanje !== false;
  const group = new THREE.Group(), deli = [], odpad = [];
  const kit = videzCelic(THREE, { hi, odpad }), { fbm } = kit;
  const TAU = Math.PI * 2, V = (x = 0, y = 0, z = 0) => new THREE.Vector3(x, y, z), C = (b) => new THREE.Color(b);
  let seme = 7;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
  const gladko = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
  const GOR = V(0, 1, 0), NAPREJ = V(0, 0, 1);

  // ---------- orodja za mreže ----------
  function mat(barva, o = {}) {
    const m = new THREE.MeshPhysicalMaterial(Object.assign({
      color: barva, roughness: 0.45, clearcoat: 0.6, clearcoatRoughness: 0.2,
      sheen: 0.35, sheenColor: C(barva).lerp(C(0xffffff), 0.45).multiplyScalar(0.8), sheenRoughness: 0.45,
    }, o));
    odpad.push(m);
    return m;
  }
  const barvna = (o = {}) => mat(0xffffff, Object.assign({ vertexColors: true }, o));
  const ploskaBarvna = () => { const m = barvna({ roughness: 0.5, clearcoat: 0.4, clearcoatRoughness: 0.3, sheen: 0.2, side: THREE.DoubleSide }); m.userData.rez = true; return m; };
  // Ravni prerez citoplazme brez reliefa: ta računa odvode po zaslonskih točkah in ravno ploskev razbije v kvadratke. Oznaka cv
  // pove poliraj, naj material pusti pri miru, preklop na učbeniške barve pa ga (drugače kot rez) še vedno prebarva.
  const ravnaBarvna = () => { const m = barvna({ roughness: 0.5, clearcoat: 0.35, clearcoatRoughness: 0.4, sheen: 0.12, side: THREE.DoubleSide }); m.userData.cv = {}; return m; };
  function nasiti(g) { // globlje barve, kot jih drugim delom da poliraj
    const k = g.attributes.color, h = {}, c = C(0);
    for (let i = 0; i < k.count; i++) { c.fromBufferAttribute(k, i).getHSL(h); c.setHSL(h.h, Math.min(1, h.s * 1.25 + 0.03), h.l > 0.42 ? h.l - (h.l - 0.42) * 0.5 : h.l * 0.9); k.setXYZ(i, c.r, c.g, c.b); }
    return g;
  }
  function geo(pos, idx, barva = null) {
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
    g.setIndex(idx);
    g.computeVertexNormals();
    return barva == null ? g : pobarvaj(g, barva);
  }
  // barva: ena za vso geometrijo ali funkcija (x, y, z) → Color
  function pobarvaj(g, barva) {
    const p = g.attributes.position, a = new Float32Array(p.count * 3), c0 = typeof barva === "function" ? null : C(barva);
    for (let i = 0; i < p.count; i++) { const c = c0 || barva(p.getX(i), p.getY(i), p.getZ(i)); a[3 * i] = c.r; a[3 * i + 1] = c.g; a[3 * i + 2] = c.b; }
    g.setAttribute("color", new THREE.BufferAttribute(a, 3));
    return g;
  }
  function zdruzi(geos) { // z barvami oglišč, če jih ima prva
    const pos = [], nor = [], col = [], idx = [], b = !!geos[0].attributes.color; let off = 0;
    for (const g of geos) {
      const p = g.attributes.position, n = g.attributes.normal, c = g.attributes.color;
      for (let k = 0; k < p.count; k++) { pos.push(p.getX(k), p.getY(k), p.getZ(k)); nor.push(n.getX(k), n.getY(k), n.getZ(k)); if (b) col.push(c.getX(k), c.getY(k), c.getZ(k)); }
      if (g.index) for (let k = 0; k < g.index.count; k++) idx.push(g.index.getX(k) + off); else for (let k = 0; k < p.count; k++) idx.push(k + off);
      off += p.count; g.dispose();
    }
    const out = new THREE.BufferGeometry();
    out.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); out.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3));
    if (b) out.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    out.setIndex(idx);
    return out;
  }
  // mreža točk f(u, v, p), u, v ∈ [0, 1]; obrni zamenja stran, zapri zlepi rob u = 1 z u = 0
  function mreza(nu, nv, f, { obrni = false, zapri = false, barva = null } = {}) {
    const pos = [], idx = [], p = V(), M = zapri ? nu : nu + 1;
    for (let j = 0; j <= nv; j++) for (let i = 0; i < M; i++) { f(i / nu, j / nv, p); pos.push(p.x, p.y, p.z); }
    for (let j = 0; j < nv; j++) for (let i = 0; i < nu; i++) {
      const a = j * M + i, b = j * M + ((i + 1) % M), c = b + M, d = a + M;
      if (obrni) idx.push(a, d, b, b, d, c); else idx.push(a, b, d, b, c, d);
    }
    return geo(pos, idx, barva);
  }
  // trak med krivuljama A (notranja) in B (zunanja) z barvnimi plastmi [[s, barva], …]; gleda v smer +z
  function trak(A, B, plasti) {
    const pos = [], nor = [], col = [], idx = [], n = A.length, p = V();
    for (const [s, b] of plasti) { const c = C(b); for (let i = 0; i < n; i++) { p.copy(A[i]).lerp(B[i], s); pos.push(p.x, p.y, p.z); nor.push(0, 0, 1); col.push(c.r, c.g, c.b); } }
    let pl = 0; for (let i = 0; i < n - 1; i++) pl += (A[i + 1].x - A[i].x) * (B[i].y - A[i].y) - (A[i + 1].y - A[i].y) * (B[i].x - A[i].x);
    for (let j = 0; j < plasti.length - 1; j++) for (let i = 0; i < n - 1; i++) { const a = j * n + i, b = a + 1, d = a + n, e = d + 1; if (pl > 0) idx.push(a, b, d, b, e, d); else idx.push(a, d, b, b, d, e); }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3)); g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    g.setIndex(idx);
    return g;
  }
  const temnej = (b, k) => C(b).multiplyScalar(k), svetlej = (b, k) => C(b).lerp(C(0xffffff), k);
  const DVOSLOJ = [[0, temnej(BC.dvosloj, 0.5)], [0.22, temnej(BC.dvosloj, 0.6)], [0.34, svetlej(BC.dvosloj, 0.45)], [0.66, svetlej(BC.dvosloj, 0.45)], [0.78, temnej(BC.dvosloj, 0.6)], [1, temnej(BC.dvosloj, 0.5)]];
  const OVOJNICA = [[0, C(0x34107a)], [0.14, C(0xc39af5)], [0.3, C(0x34107a)], [0.36, C(0xe8d6ff)], [0.64, C(0xe8d6ff)], [0.7, C(0x34107a)], [0.86, C(0xc39af5)], [1, C(0x34107a)]];
  const o = new THREE.Object3D(), cc = C(0);
  // primerki: [{ p, q (kvaternion), s (število ali Vector3) }]
  function primerki(g, m, sez, razpon = 0.16) {
    const im = new THREE.InstancedMesh(g, m, Math.max(1, sez.length));
    im.count = sez.length;
    sez.forEach((x, i) => {
      o.position.copy(x.p);
      if (x.q) o.quaternion.copy(x.q); else o.quaternion.identity();
      if (x.s == null) o.scale.setScalar(1); else if (typeof x.s === "number") o.scale.setScalar(x.s); else o.scale.copy(x.s);
      o.updateMatrix(); im.setMatrixAt(i, o.matrix);
      const k = 1 + (kit.hash(i * 1.37, sez.length * 0.11, 7) - 0.5) * razpon; im.setColorAt(i, cc.setRGB(k, k, k));
    });
    im.computeBoundingSphere();
    return im;
  }
  const kvat = (iz, v) => new THREE.Quaternion().setFromUnitVectors(iz, v);
  const krivulja = (t) => { const k = new THREE.CatmullRomCurve3(t); k.arcLengthDivisions = Math.max(16, t.length * 5); return k; }; // privzetih 200 korakov bi podvojilo čas gradnje

  // ---------- oblika celic: šestkotni stebri, ki se jim stične ploskve skupaj valovijo ----------
  // Idealni steber (ravne stene) premakne skupno polje W, zato se sosednji steni ujemata in je reža povsod enaka.
  const H = 21, S = 8, D = 0.12, RT = 0.2, RB = 0.3, RO = 0.45, T30 = Math.tan(Math.PI / 6);
  const CEN = V(0, 0, 0), LEVA = V(-S, 0, 0), DESNA = V(S, 0, 0), ZL = V(-S / 2, 0, -S * Math.cos(Math.PI / 6)), ZD = V(S / 2, 0, -S * Math.cos(Math.PI / 6));
  const VRSTA = [CEN, LEVA, DESNA], CELICE = [CEN, LEVA, DESNA, ZL, ZD];
  const NORM = Array.from({ length: 6 }, (_, k) => [Math.cos(k * Math.PI / 3), Math.sin(k * Math.PI / 3)]);
  // reža med celicama (povečana): pri tesnem stiku skoraj izgine, proti dnu se razširi
  const reza = (y) => 0.1 - 0.07 * gladko(H - 0.85, H - 0.7, y) + 0.24 * (1 - gladko(1.5, 7, y));
  const apotema = (y) => (S - reza(y)) / 2;
  const sest = (x, z) => { let m = -1e9; for (const [a, b] of NORM) m = Math.max(m, x * a + z * b); return m; }; // oddaljenost od osi v merilu apoteme
  // z = 0 (ravnina reza) ostane ravna
  function W(p, out) {
    const { x, y, z } = p, s = gladko(0.4, 3, y) * (1 - gladko(17.2, 19, y)), g = 0.6 + 0.4 * Math.sin(y * 0.55 + 0.6), mz = (z * z) / (z * z + 0.5);
    return out.set(s * (0.26 * Math.sin(y * 0.41 + z * 0.35 + 1) + 0.15 * g * Math.sin(y * 2.7 + z * 1.3 + 0.5 * Math.sin(x * 0.8 + 2))), 0,
      s * mz * (0.24 * Math.sin(y * 0.36 + x * 0.33 + 2.2) + 0.14 * g * Math.sin(y * 2.5 + x * 1.1 + 0.7)));
  }
  const _w = V(), _r = V();
  const zvij = (p) => p.add(W(p, _w));
  const odvij = (p, out) => { out.copy(p); for (let i = 0; i < 5; i++) { W(out, _w); out.copy(p).sub(_w); } return out; };
  const KUPOLA = 0.25, vrhY = (d) => H + KUPOLA * Math.max(0, 1 - (d / (S / 2 - RT)) ** 2);
  // znotraj < 0: približna razdalja do membrane celice c
  function fCel(p, c = CEN) {
    odvij(p, _r); const d = sest(_r.x - c.x, _r.z - c.z);
    return Math.max(d - apotema(_r.y), -_r.y, _r.y - vrhY(d));
  }
  // postaje po obodu: od sredine stranice 0 (x = +, z = 0) naokoli; druga polovica ima z < 0
  const NS = hi ? 8 : 4, NA = hi ? 3 : 1, POST = [];
  for (let k = 0; k <= 6; k++) {
    for (let i = k === 0 ? NS / 2 : 0; i <= (k === 6 ? NS / 2 - 1 : NS); i++) POST.push({ k: k % 6, s: (2 * i) / NS - 1 });
    if (k < 6) for (let i = 1; i <= NA; i++) POST.push({ k, a: i / (NA + 1) });
  }
  const MP = POST.length, POL = MP / 2; // POST[POL] = sredina stranice 3 (x = −, z = 0)
  function naObodu(q, ap, out) { // q = postaja, ap = apotema
    const ro = Math.min(RO, ap * 0.35), L = (ap - ro) * T30, [nx, nz] = NORM[q.k];
    if (q.a == null) return out.set(nx * ap - nz * q.s * L, 0, nz * ap + nx * q.s * L);
    const f = (q.k + q.a) * Math.PI / 3;
    return out.set(nx * (ap - ro) - nz * L + ro * Math.cos(f), 0, nz * (ap - ro) + nx * L + ro * Math.sin(f));
  }
  // vrstice stebra od sredine dna do sredine vrha: { ap, y }; delta = odmik navznoter
  const NY = hi ? 50 : 13;
  function vrstice(delta) {
    const R = [], y1 = (y) => delta + (y / H) * (H - 2 * delta);
    const dodaj = (ins, y) => { const yy = y1(y); R.push({ ap: Math.max(0, apotema(yy) - delta - ins), y: yy }); };
    const A0 = apotema(0), kup = hi ? [0, 0.25, 0.5, 0.75, 0.92] : [0, 0.5, 0.88];
    for (const k of kup) R.push({ ap: k * (A0 - delta - RB), y: delta });
    for (const a of hi ? [0, 0.35, 0.7] : [0, 0.5]) { const f = a * Math.PI / 2; dodaj(RB * (1 - Math.sin(f)), RB * (1 - Math.cos(f))); }
    for (let i = 0; i <= NY; i++) dodaj(0, RB + (H - RB - RT) * (i / NY));
    for (const a of hi ? [0.3, 0.65, 1] : [0.5, 1]) { const f = a * Math.PI / 2; dodaj(RT * (1 - Math.cos(f)), H - RT + RT * Math.sin(f)); }
    const A1 = S / 2 - RT - delta;
    for (const k of [...kup].reverse()) R.push({ ap: k * A1, y: H - delta + KUPOLA * (1 - k * k) });
    return R;
  }
  function steber(c, delta, noter = false) { // sklenjena površina; indeks je ločen na zadnjo in sprednjo polovico
    const R = vrstice(delta), pos = [], p = V(), zad = [], spr = [];
    for (const r of R) for (const q of POST) { naObodu(q, r.ap, p); p.y = r.y; p.x += c.x; p.z += c.z; zvij(p); pos.push(p.x, p.y, p.z); }
    for (let j = 0; j < R.length - 1; j++) for (let i = 0; i < MP; i++) {
      const a = j * MP + i, b = j * MP + ((i + 1) % MP), t = b + MP, d = a + MP, I = i >= POL ? zad : spr;
      if (noter) I.push(a, b, d, b, t, d); else I.push(a, d, b, b, d, t);
    }
    const g = geo(pos, zad.concat(spr));
    const del = (idx) => { const h = new THREE.BufferGeometry(); h.setAttribute("position", g.attributes.position); h.setAttribute("normal", g.attributes.normal); h.setIndex(idx); return h; };
    return { cel: g, zadaj: del(zad), spredaj: del(spr) };
  }
  // obris prereza z = 0: od sredine dna po desni navzgor in po levi nazaj
  function obris(c, delta, z = 0) {
    const R = vrstice(delta), t = (r, sx) => zvij(V(c.x + sx * r.ap, r.y, 0)).setZ(z);
    return [...R.map((r) => t(r, 1)), ...R.slice(0, -1).reverse().map((r) => t(r, -1))];
  }
  // točka na notranji strani stene osrednje celice: u ∈ [0, 1] po zadnji polovici oboda, y, globina pod površino
  function stena(u, y, delta) {
    const x = u * (MP - POL), i = Math.min(MP - POL - 1, Math.floor(x)), t = x - i, ap = apotema(y) - delta;
    const a = naObodu(POST[POL + i], ap, V()), b = naObodu(POST[(POL + i + 1) % MP], ap, V());
    const p = a.lerp(b, t); p.y = y; return zvij(p);
  }
  function normalaNoter(p) { const e = 0.02, f = (a, b, d) => fCel(V(p.x + a, p.y + b, p.z + d)); return V(f(-e, 0, 0) - f(e, 0, 0), f(0, -e, 0) - f(0, e, 0), f(0, 0, -e) - f(0, 0, e)).normalize(); }

  const svet = new THREE.Group(), prerezi = new THREE.Group(), cele = new THREE.Group(), tkivo = new THREE.Group();
  svet.add(tkivo, prerezi, cele); group.add(svet);
  const dodaj = (g, ...m) => { g.add(...m); return m.length > 1 ? m : m[0]; };

  // ---------- stene celic ----------
  const matM = mat(BC.dvosloj, { roughness: 0.5 });
  const stolpci = VRSTA.map((c) => steber(c, 0));
  const mem = dodaj(tkivo, new THREE.Mesh(stolpci[0].zadaj, matM));
  const memSpredaj = dodaj(cele, new THREE.Mesh(stolpci[0].spredaj, matM));
  const matS = mat("#d98aa0", { roughness: 0.5 });
  const zadnji = [ZL, ZD].map((c) => steber(c, 0).cel);
  const sosZadaj = dodaj(tkivo, new THREE.Mesh(zdruzi([stolpci[1].zadaj, stolpci[2].zadaj, ...zadnji]), matS));
  const sosSpredaj = dodaj(cele, new THREE.Mesh(zdruzi([stolpci[1].spredaj, stolpci[2].spredaj]), matS));
  const rob = (c) => trak(obris(c, D), obris(c, 0), DVOSLOJ);
  const memRob = dodaj(prerezi, new THREE.Mesh(rob(CEN), ploskaBarvna()));
  const notranja = steber(CEN, D, true);
  const cit = dodaj(prerezi, new THREE.Mesh(pobarvaj(notranja.zadaj, (x, y, z) => { const k = (0.6 + 0.4 * gladko(-4.4, -0.4, z)) * (0.78 + 0.22 * gladko(0, 2.5, y) * (1 - gladko(H - 1.2, H, y))); return cc.setRGB(k, k, k); }), mat(0x43358c, { vertexColors: true, roughness: 0.62, clearcoat: 0.25, sheen: 0.3 })));

  // ---------- jedro: prerezano z isto ravnino ----------
  const J = V(0.05, 6.9, 0), JA = 2.4, JB = 3.9;
  const oblJ = (d, f) => (1 + 0.045 * kit.sum(d.x * 1.9 + f, d.y * 1.9, d.z * 1.9 + f)) / Math.hypot(d.x / JA, d.y / JB, d.z / JA);
  const obrisJ = (c, k, f, z = 0) => { const T = [], n = hi ? 96 : 30; for (let i = 0; i <= n; i++) { const a = (i / n) * TAU, d = V(Math.cos(a), Math.sin(a), 0); T.push(d.multiplyScalar(oblJ(d, f) * k).add(c).setZ(z)); } return T; };
  const NUK = C(0xb27af8), KRO = C(BC.kromatin), OV = 0.93;
  // ploskev prereza: kromatin je rahlo izbočen in temnejši, ob ovojnici in okoli jedrca gostejši
  function jedroPloskev(c, f, jx, jy) {
    const g = mreza(hi ? 72 : 24, hi ? 20 : 6, (u, v, p) => {
      const a = u * TAU; p.set(Math.cos(a), Math.sin(a), 0); p.multiplyScalar(oblJ(p, f) * OV * v);
      p.set(p.x + c.x, p.y + c.y, 0.1 * grudice(p.x, p.y, v, f, jx, jy) * (1 - v ** 6));
    }, { zapri: true, obrni: true });
    return pobarvaj(g, (x, y) => { x -= c.x; y -= c.y; const r = Math.hypot(x, y), v = r ? r / (oblJ(V(x / r, y / r, 0), f) * OV) : 0; return cc.copy(NUK).lerp(KRO, 0.9 * grudice(x, y, v, f, jx, jy)); });
  }
  const grudice = (x, y, v, f, jx, jy) => Math.min(1, gladko(0.02, 0.4, fbm(x * 1.5 + f, y * 1.5, 3)) + 0.9 * gladko(0.86, 0.98, v) + 0.7 * (1 - gladko(0.75, 1, Math.hypot(x - jx, y - jy))));
  const jedroRob = (c, f) => { // dvojna ovojnica s porami
    const A = obrisJ(c, OV, f, 0.004), B = obrisJ(c, 1, f, 0.004), g = trak(A, B, OVOJNICA), k = g.attributes.color, n = A.length, por = C(0xe8d6ff);
    for (let j = 1; j < OVOJNICA.length - 1; j++) for (let i = 0; i < n; i++) if (i % (hi ? 8 : 5) === 3) k.setXYZ(j * n + i, por.r, por.g, por.b);
    return g;
  };
  const kepa = (r, c, z = 0.55) => { const g = new THREE.SphereGeometry(r, hi ? 24 : 9, hi ? 16 : 6), p = g.attributes.position; for (let i = 0; i < p.count; i++) { const x = p.getX(i), y = p.getY(i), w = p.getZ(i), k = 1 + 0.12 * fbm(x * 5 / r, y * 5 / r, w * 5 / r); p.setXYZ(i, x * k + c.x, y * k + c.y, w * k * z + c.z); } g.computeVertexNormals(); return g; };
  const jcL = V(0.45, 0.9, 0);
  const jedro = dodaj(prerezi, new THREE.Mesh(mreza(hi ? 40 : 18, hi ? 30 : 14, (u, v, p) => { const a = Math.PI * (1 + u), t = Math.PI * v; p.set(Math.sin(t) * Math.cos(a), -Math.cos(t), Math.sin(t) * Math.sin(a)); p.multiplyScalar(oblJ(p, 2) * 0.999).add(J); }, { obrni: true }), mat(BC.jedro, { roughness: 0.4 })));
  const jPlo = dodaj(prerezi, new THREE.Mesh(nasiti(jedroPloskev(J, 2, jcL.x, jcL.y)), ravnaBarvna()));
  const jOvoj = dodaj(prerezi, new THREE.Mesh(jedroRob(J, 2), ploskaBarvna()));
  const jedrce = dodaj(prerezi, new THREE.Mesh(kepa(0.62, V(J.x + jcL.x, J.y + jcL.y, 0.03)), mat(BC.jedrce, { roughness: 0.5 })));
  const vJedru = (p, m) => ((p.x - J.x) / (JA * 1.045 + m)) ** 2 + ((p.y - J.y) / (JB * 1.045 + m)) ** 2 + ((p.z - J.z) / (JA * 1.045 + m)) ** 2 < 1;

  // ---------- zasedenost: organeli se ne prekrivajo in ostanejo v citoplazmi ----------
  const zas = [];
  const zasedi = (T, r) => { for (const p of T) zas.push([p.x, p.y, p.z, r]); };
  function prosto(T, r, { rob = 0.42, presledek = 0.08, spredaj = 0.05 } = {}) {
    for (const p of T) {
      if (p.z > -(r + spredaj) || fCel(p) > -(r + rob) || p.y > H - 1.45 - r || vJedru(p, r + presledek)) return false;
      for (const q of zas) { const m = q[3] + r + presledek; if ((p.x - q[0]) ** 2 + (p.y - q[1]) ** 2 + (p.z - q[2]) ** 2 < m * m) return false; }
    }
    return true;
  }

  // ---------- Golgijev aparat: ukrivljene cisterne nad jedrom, prednja (cis) stran proti jedru ----------
  const GC = V(-0.95, 12.3, -1.62), golG = [], golV = [], NG = 5;
  for (let i = 0; i < NG; i++) {
    const R = 1.42 - 0.07 * i, y0 = i * 0.23, b = C(BC.golgi).lerp(C(BC.golgiSvetel), i / (NG - 1)), skl = (r) => 0.55 * (r / 1.42) ** 2;
    golG.push(mreza(hi ? 32 : 14, hi ? 14 : 6, (u, v, p) => { // v: od sredine zgornje ploskve čez rob do sredine spodnje
      const t = v * Math.PI, a = u * TAU, r = R * Math.sin(t) ** 0.6 * (1 + 0.05 * Math.sin(a * 3 + i)), deb = 0.055 * (1 + 0.8 * Math.sin(t) ** 8);
      p.set(GC.x + r * Math.cos(a), GC.y + y0 + skl(r) + deb * Math.sign(Math.cos(t)) * Math.abs(Math.cos(t)) ** 0.5, GC.z + 0.82 * r * Math.sin(a));
    }, { zapri: true, obrni: true, barva: b }));
    for (let k = 0; k < 24; k++) for (const f of [0.35, 0.7, 1]) { const a = (k / 24) * TAU; zas.push([GC.x + f * R * Math.cos(a), GC.y + y0 + skl(f * R), GC.z + f * 0.82 * R * Math.sin(a), 0.16]); }
  }
  for (let t = 0; golV.length < (hi ? 20 : 11) && t < 3000; t++) {
    const a = rnd() * TAU, r = 1.35 + rnd() * 0.5, p = V(GC.x + r * Math.cos(a), GC.y - 0.2 + rnd() * 2, GC.z + 0.85 * r * Math.sin(a)), vr = 0.07 + rnd() * 0.05;
    if (!prosto([p], vr, { presledek: 0.03 })) continue;
    zasedi([p], vr); golV.push(p); golG.push(pobarvaj(new THREE.SphereGeometry(vr, hi ? 10 : 6, hi ? 8 : 5).translate(p.x, p.y, p.z), BC.golgiSvetel));
  }
  const golgi = dodaj(prerezi, new THREE.Mesh(zdruzi(golG), barvna({ roughness: 0.34, clearcoat: 0.85 })));

  // ---------- zrnati ER: sploščene cisterne okoli jedra in ob Golgijevem aparatu, z ribosomi ----------
  const erG = [], ribT = [], ER_D = 0.05;
  function cisterna(f0, nu, nv, nr) { // sklenjena vrečka debeline 2 · ER_D okoli ploskve f0(u, v), z zaobljenimi vogali
    const f = (u, v, p) => { const a = 2 * u - 1, b = 2 * v - 1; return f0(0.5 + 0.5 * a * Math.sqrt(1 - 0.36 * b * b), 0.5 + 0.5 * b * Math.sqrt(1 - 0.36 * a * a), p); };
    const n = V(), a = V(), b = V(), t1 = V(), t2 = V(), e = 1e-3;
    const nor = (u, v) => { f(Math.min(1, u + e), v, a); f(Math.max(0, u - e), v, b); t1.subVectors(a, b); f(u, Math.min(1, v + e), a); f(u, Math.max(0, v - e), b); t2.subVectors(a, b); return n.crossVectors(t1, t2).normalize(); };
    const deb = (u, v) => ER_D * Math.sqrt(Math.max(0, 1 - Math.max(Math.abs(2 * u - 1), Math.abs(2 * v - 1)) ** 10));
    const st = (s) => mreza(nu, nv, (u, v, p) => { nor(u, v); f(u, v, p).addScaledVector(n, s * deb(u, v)); }, { obrni: s < 0 });
    erG.push(st(1), st(-1));
    for (let i = 0; i <= 14; i++) for (let j = 0; j <= 9; j++) zasedi([f(i / 14, j / 9, V())], ER_D + 0.1);
    for (let i = 0; i < nr; i++) { const u = 0.04 + 0.92 * rnd(), v = 0.04 + 0.92 * rnd(), s = rnd() < 0.5 ? 1 : -1; nor(u, v); ribT.push(f(u, v, V()).addScaledVector(n, s * (ER_D + 0.035))); }
  }
  for (const sx of [-1, 1]) for (let k = 0; k < 2; k++) {
    const e = 0.42 + 0.36 * k, t0 = k ? 0.75 : 0.62, t1 = k ? 2.2 : 2.5, f1 = k ? 0.95 : 1.25;
    cisterna((u, v, p) => { const t = t0 + (t1 - t0) * u, f = 0.13 + (f1 - 0.13) * v, w = 0.05 * Math.sin(u * 13 + k * 2 + sx) + 0.03 * Math.sin(v * 9 + sx); return p.set(J.x + sx * (JA + e + w) * Math.sin(t) * Math.cos(f), J.y + (JB + e + w) * Math.cos(t), -(JA + e + w) * Math.sin(t) * Math.sin(f)); }, hi ? 26 : 12, hi ? 11 : 5, hi ? 150 : 40);
  }
  for (let k = 0; k < 4; k++) {
    const x0 = 1.35 + 0.42 * k, zz = Math.min(2.5, (3.05 - 0.5 * x0) / 0.866), y0 = 11.75 + 0.3 * (k % 2), y1 = 15.3 - 0.35 * k;
    cisterna((u, v, p) => p.set(x0 + 0.12 * Math.sin(u * 7 + k * 0.4) + 0.05 * Math.sin(v * 7), y0 + (y1 - y0) * u, -0.2 - (zz - 0.2) * v), hi ? 22 : 10, hi ? 9 : 5, hi ? 120 : 30);
  }
  const zer = dodaj(prerezi, new THREE.Mesh(zdruzi(erG), mat(BC.zer, { roughness: 0.38, clearcoat: 0.5 })));

  // ---------- mitohondriji: prerezani v ravnini reza in celi za njo ----------
  const MR = 0.3, ML = 2.2; // polmer in dolžina
  const kapsula = (t, r, p) => { // obris stadiona: t ∈ [0, 1] od spodnjega do zgornjega pola po desni
    const h = ML / 2 - MR, l = Math.PI * r / 2, L = 2 * l + 2 * h, s = t * L;
    if (s < l) { const a = s / r; return p.set(r * Math.sin(a), -h - r * Math.cos(a), 0); }
    if (s < l + 2 * h) return p.set(r, -h + s - l, 0);
    const a = (s - l - 2 * h) / r; return p.set(r * Math.cos(a), h + r * Math.sin(a), 0);
  };
  function mitoCel() {
    const g = mreza(hi ? 8 : 5, hi ? 14 : 6, (u, v, p) => {
      kapsula(v, MR, p); const r = p.x * (1 + 0.05 * Math.sin(p.y * 17)), a = u * TAU; p.set(r * Math.cos(a) + 0.09 * p.y * p.y, p.y, r * Math.sin(a));
    }, { zapri: true, obrni: true });
    return g;
  }
  const PLASTI_MITO = [[0, C(0xffe2a6)], [0.3, C(0xb4621a)], [0.42, C(0xffe6b0)], [0.6, C(0xffe6b0)], [0.7, C(0xc87820)], [1, C(0xf0a838)]];
  function mitoRez() { // zadnja polovica z ravno ploskvijo: dvojna membrana, matriks, kriste
    const n = hi ? 18 : 6, G = [], obr = (e) => { const T = []; for (let i = 0; i <= n; i++) T.push(kapsula(i / n, MR - e, V())); for (let i = 1; i <= n; i++) T.push(kapsula(1 - i / n, MR - e, V()).multiply(V(-1, 1, 1))); return T; };
    G.push(mreza(hi ? 8 : 3, hi ? 12 : 5, (u, v, p) => { kapsula(v, MR, p); const a = Math.PI * (1 + u); p.set(p.x * Math.cos(a), p.y, p.x * Math.sin(a)); }, { obrni: true, barva: BC.mitohondrij }));
    const Z = obr(0), N = obr(0.075), os = N.map((p) => V(0, p.y * 0.93, 0));
    G.push(trak(N, Z, PLASTI_MITO), trak(os, N, [[0, C(0x9c4f16)], [1, C(0x9c4f16)]]));
    const nk = hi ? 9 : 4;
    for (let i = 0; i < nk; i++) { // kriste izmenično z leve in desne, pripete na notranjo membrano
      const y = (i / (nk - 1) - 0.5) * (ML - 0.5), w = MR - 0.075 - Math.max(0, Math.abs(y) - (ML / 2 - MR)) * 0.5, sx = i % 2 ? 1 : -1, g = new THREE.CapsuleGeometry(0.03, w * 1.35, 1, hi ? 6 : 3);
      g.rotateZ(Math.PI / 2 + 0.12 * Math.sin(i * 2.1)); g.scale(1, 1, 0.7); g.translate(sx * w * 0.28, y, 0); G.push(pobarvaj(g, BC.krista));
    }
    return zdruzi(G);
  }
  const osMito = (p, q, s) => [-0.8, -0.4, 0, 0.4, 0.8].map((t) => V(0.09 * t * t, t, 0).multiplyScalar(s).applyQuaternion(q).add(p));
  const zavrti = (a) => new THREE.Quaternion().setFromAxisAngle(NAPREJ, a);
  const mitP = [[-2.35, 17.1, 0.06, 1], [-0.75, 17.75, -0.1, 0.95], [0.85, 17.4, 0.08, 1.05], [2.45, 17.75, -0.05, 0.95], [-2.5, 14.3, -0.12, 0.95], [-1.75, 1.65, 0.75, 0.9], [1.4, 1.5, -0.95, 0.95]].map(([x, y, a, s]) => ({ p: V(x, y, 0), q: zavrti(a), s }));
  for (const m of mitP) for (const t of [-0.8, -0.4, 0, 0.4, 0.8]) zasedi([V(0, t * m.s, 0).applyQuaternion(m.q).add(m.p)], MR * m.s);
  const mitC = [];
  for (const [y0, y1, n, nag] of [[15.6, 18.9, hi ? 26 : 14, 0.25], [0.9, 3.4, hi ? 14 : 7, 1.2], [10.8, 15.4, hi ? 9 : 5, 0.35]]) for (let k = 0, t = 0; k < n && t < 1500; t++) {
    const p = V((rnd() * 2 - 1) * 3.2, y0 + rnd() * (y1 - y0), -0.4 - rnd() * 3.3), s = 0.72 + rnd() * 0.32;
    const q = new THREE.Quaternion().setFromEuler(new THREE.Euler((rnd() - 0.5) * nag, rnd() * TAU, (rnd() - 0.5) * 2 * nag)), T = osMito(p, q, s);
    if (!prosto(T, MR * s * 1.06)) continue;
    zasedi(T, MR * s); mitC.push({ p, q, s, T }); k++;
  }
  const mitG = mitoRez();
  const mitRez = dodaj(prerezi, primerki(mitG, barvna({ roughness: 0.4 }), mitP, 0.06));
  const mitCel = dodaj(prerezi, primerki(mitoCel(), mat(BC.mitohondrij, { roughness: 0.38 }), mitC));

  // ---------- lizosomi ----------
  const lizP = [];
  for (let t = 0; lizP.length < 7 && t < 4000; t++) {
    const p = V((rnd() * 2 - 1) * 3, 10.8 + rnd() * 7.6, -0.3 - rnd() * 2.2), s = 0.8 + rnd() * 0.5;
    if (!prosto([p], 0.3 * s)) continue;
    zasedi([p], 0.3 * s); lizP.push({ p, s });
  }
  const lizosomi = dodaj(prerezi, primerki(new THREE.IcosahedronGeometry(0.27, hi ? 3 : 1), mat(BC.lizosom, { roughness: 0.2, clearcoat: 1 }), lizP));

  // ---------- gladki ER: mreža cevk pod terminalno mrežo ----------
  const voz = [], gerK = [], RG = 0.065;
  for (let t = 0; voz.length < (hi ? 44 : 20) && t < 6000; t++) {
    const p = V((rnd() * 2 - 1) * 3.2, 15.2 + rnd() * 4.2, -0.15 - rnd() * 3);
    if (voz.some((q) => q.distanceTo(p) < 0.55) || !prosto([p], RG + 0.02, { presledek: 0.02 })) continue;
    voz.push(p);
  }
  const vez = new Set();
  voz.forEach((a, i) => {
    voz.map((b, j) => [a.distanceTo(b), j]).filter((x) => x[1] !== i).sort((x, y) => x[0] - y[0]).slice(0, 5).forEach(([d, j]) => {
      const kl = Math.min(i, j) + "-" + Math.max(i, j);
      if (d > 1.9 || vez.has(kl)) return;
      for (let t = 0; t < 6; t++) {
        const k = krivulja([a, a.clone().lerp(voz[j], 0.5).add(V(rnd() - 0.5, rnd() - 0.5, rnd() - 0.5).multiplyScalar(0.25 + 0.12 * t)), voz[j]]);
        if (prosto(k.getPoints(12), RG, { presledek: 0.02 })) { vez.add(kl); gerK.push(k); break; }
      }
    });
  });
  const vGer = voz.filter((_, i) => [...vez].some((k) => k.split("-").includes(String(i))));
  const gladki = dodaj(prerezi, new THREE.Mesh(zdruzi([...gerK.map((k) => new THREE.TubeGeometry(k, hi ? 9 : 5, RG, hi ? 6 : 3)), ...vGer.map((c) => new THREE.SphereGeometry(RG * 1.35, hi ? 8 : 4, hi ? 5 : 3).translate(c.x, c.y, c.z))]), mat(BC.ger, { roughness: 0.3, clearcoat: 0.9 })));
  for (const k of gerK) zasedi(k.getPoints(6), RG);

  // ---------- ribosomi (na zrnatem ER in prosti) in zrnca citoplazme ----------
  const prah = [], prostiR = [];
  for (let t = 0; (prostiR.length < (hi ? 320 : 20) || prah.length < (hi ? 900 : 350)) && t < 9000; t++) {
    const p = V((rnd() * 2 - 1) * 3.8, 0.3 + rnd() * (H - 1.6), -0.1 - rnd() * 3.8);
    if (fCel(p) > -0.25 || vJedru(p, 0.1)) continue;
    if (prah.length < (hi ? 900 : 350) && rnd() < 0.6) prah.push(p);
    else if (prostiR.length < (hi ? 320 : 20) && prosto([p], 0.05, { rob: 0.15, presledek: 0.01 })) prostiR.push(p);
  }
  const RR = hi ? 0.05 : 0.06;
  const ribosomi = dodaj(prerezi, primerki(new THREE.OctahedronGeometry(RR, 0), mat(BC.ribosomi, { roughness: 0.28, clearcoat: 0.9, emissive: temnej(BC.ribosomi, 0.22) }), [...ribT, ...prostiR].map((p) => ({ p, q: new THREE.Quaternion().setFromEuler(new THREE.Euler(rnd() * 3, rnd() * 3, 0)) })), 0.3));
  const zrnca = dodaj(prerezi, kit.pike(prah, 0x2c2462, 0.07, 0.5));

  // ---------- krtačasti obrobek ----------
  const MVH = 1.3, MVR = hi ? 0.05 : 0.1, MVA = hi ? 0.17 : 0.5; // višina in polmer mikrovila, razmik mreže
  const mvGeo = (n, podrobno) => { // dno je pogreznjeno v vrh celice, konica zaobljena
    const pr = podrobno ? [[1, -0.1], [1, MVH - 0.045], [0.72, MVH - 0.012], [0, MVH]] : [[1, -0.1], [0.98, MVH - 0.03], [0, MVH]];
    const pos = [], idx = [];
    for (const [k, y] of pr.slice(0, -1)) for (let i = 0; i < n; i++) pos.push(k * MVR * Math.cos(i / n * TAU), y, k * MVR * Math.sin(i / n * TAU));
    pos.push(0, MVH, 0);
    const m = pr.length - 1;
    for (let j = 0; j < m - 1; j++) for (let i = 0; i < n; i++) { const a = j * n + i, b = j * n + (i + 1) % n; idx.push(a, a + n, b, b, a + n, b + n); }
    for (let i = 0; i < n; i++) idx.push((m - 1) * n + i, m * n, (m - 1) * n + (i + 1) % n);
    return geo(pos, idx);
  };
  const mvT = { bliz: [], zadaj: [], daljni: [], spredaj: [], rez: [] };
  CELICE.forEach((c, ci) => {
    const vr = MVA * Math.sqrt(3) / 2, n = Math.ceil(4.7 / vr);
    for (let j = -n; j <= n; j++) for (let i = -n; i <= n; i++) {
      const rez = j === 0 && ci < 3, x = i * MVA + (j % 2 ? MVA / 2 : 0) + (rez ? 0 : (rnd() - 0.5) * MVA * 0.2), z = j * vr + (rez ? 0 : (rnd() - 0.5) * MVA * 0.2), d = sest(x, z);
      if (d > S / 2 - 0.02 - 0.06 - MVR || Math.hypot(x, z) > 4.42 - MVR) continue;
      const nag = V((rnd() - 0.5) * 0.06, 1, rez ? 0 : (rnd() - 0.5) * 0.06).normalize();
      const y = vrhY(d) - (d > S / 2 - RT ? RT - Math.sqrt(Math.max(0, RT * RT - (d - S / 2 + RT) ** 2)) : 0);
      mvT[rez ? "rez" : ci > 2 ? "daljni" : z > 0 ? "spredaj" : z > -1 ? "bliz" : "zadaj"].push({ p: V(c.x + x, y, c.z + z), q: kvat(GOR, nag), s: V(1, 0.95 + rnd() * 0.1, 1), c: ci });
    }
  });
  const matMv = mat("#b4a8ff", { roughness: 0.4 });
  const mvBliz = dodaj(tkivo, primerki(mvGeo(hi ? 5 : 4, hi), matMv, mvT.bliz, 0.3)), mvZadaj = dodaj(tkivo, primerki(mvGeo(hi ? 4 : 3, false), matMv, mvT.zadaj, 0.3)), mvDaljni = dodaj(tkivo, primerki(mvGeo(3, false), matMv, mvT.daljni, 0.3));
  const mvSpredaj = dodaj(cele, primerki(mvGeo(4, false), matMv, mvT.spredaj, 0.3));
  // prerezani mikrovili v ravnini reza: membrana, v njej snop aktinskih niti s koreninico
  const mvRezG = (() => {
    const T = []; for (let i = 0; i <= 8; i++) { const a = (i / 8) * Math.PI; T.push(V(MVR * Math.cos(a), MVH - MVR + MVR * Math.sin(a), 0)); }
    const Z = [V(MVR, -0.1, 0), ...T, V(-MVR, -0.1, 0)], N = Z.map((p) => V(p.x * 0.68, p.y > 0 ? p.y - 0.32 * Math.max(0, p.y - MVH + MVR) : p.y, 0));
    return zdruzi([mreza(4, 1, (u, v, p) => { const a = Math.PI * (1 + u); p.set(MVR * Math.cos(a), v ? MVH - MVR * 0.6 : -0.1, MVR * Math.sin(a)); }, { obrni: true, barva: "#b4a8ff" }),
      trak(N, Z, [[0, C(0x6a58c8)], [1, C(0xd6ceff)]]), trak(N.map((p) => V(0, p.y, 0)), N, [[0, C(0x4a3a9c)], [1, C(0x4a3a9c)]])]);
  })();
  const mvRez = dodaj(prerezi, primerki(mvRezG, barvna({ roughness: 0.45, side: THREE.DoubleSide }), mvT.rez, 0.1));
  const KOR = 0.55; // koreninica sega 0,55 µm pod vrh
  const jedraMv = dodaj(prerezi, primerki(new THREE.CylinderGeometry(MVR * 0.42, MVR * 0.42, MVH + KOR - 0.1, hi ? 5 : 4, 1).translate(0, (MVH - 0.1 - KOR) / 2, 0), mat(BC.aktin, { roughness: 0.3, emissive: temnej(BC.aktin, 0.35) }), mvT.rez));
  const korT = [...mvT.bliz, ...mvT.zadaj].filter((m) => m.c === 0 && m.p.z < -0.05);
  const korenine = dodaj(prerezi, primerki(new THREE.CylinderGeometry(MVR * 0.38, MVR * 0.3, KOR, 3, 1, true).translate(0, -KOR / 2, 0), jedraMv.material, korT));
  // glikokaliks: šopi drobnih razvejanih nitk na konicah
  const sop = (() => { const pos = [], idx = []; for (let i = 0; i < 3; i++) { const a = i * 2.2, k = 0.05 + 0.025 * (i % 3), h = 0.16 + 0.07 * (i % 4), x = Math.cos(a), z = Math.sin(a), n = pos.length / 3; pos.push(-z * 0.009, -0.03, x * 0.009, z * 0.009, -0.03, -x * 0.009, x * k, h, z * k); idx.push(n, n + 1, n + 2); } return geo(pos, idx); })();
  const matG = mat(BC.glikokaliks, { side: THREE.DoubleSide, roughness: 0.6, emissive: temnej(BC.glikokaliks, 0.25) });
  const konica = (m) => ({ p: V(0, MVH * m.s.y, 0).applyQuaternion(m.q).add(m.p), q: new THREE.Quaternion().setFromAxisAngle(GOR, rnd() * TAU), s: (0.8 + rnd() * 0.5) * (hi ? 1 : 1.6) });
  const glik = dodaj(tkivo, primerki(sop, matG, [...mvT.bliz, ...mvT.zadaj, ...mvT.daljni.filter((_, i) => hi || i % 2), ...mvT.rez].map(konica), 0.3)), glikS = dodaj(cele, primerki(sop.clone(), matG, mvT.spredaj.map(konica), 0.3));

  // ---------- terminalna mreža: vlakna med koreninicami ----------
  const tmK = [];
  for (let t = 0; tmK.length < (hi ? 130 : 36) && t < 4000; t++) {
    const p = V((rnd() * 2 - 1) * 3.6, H - 0.35 - rnd() * 0.6, -0.08 - rnd() * 3.9), a = rnd() * TAU, L = 0.5 + rnd() * 0.6;
    const T = [-1.5, -0.5, 0.5, 1.5].map((j) => V(p.x + j * L * Math.cos(a) * 0.6, p.y + (rnd() - 0.5) * 0.1, p.z + j * L * Math.sin(a) * 0.6 + (rnd() - 0.5) * 0.1));
    if (T.some((x) => x.z > -0.04 || fCel(x) > -0.24)) continue;
    tmK.push(krivulja(T));
  }
  const termMreza = dodaj(prerezi, kit.vlakna(tmK, 0.017, "#ffd98a", { sij: 0.4, seg: hi ? 9 : 5, rad: 3 }));

  // ---------- stični kompleks na stični steni osrednje celice, od vrha navzdol ----------
  const Y_TES = [H - 0.22, H - 0.58], Y_PAS = [H - 0.78, H - 1.12], Y_DEZ = H - 1.48;
  const niT = (y, delta, f) => { const T = [], n = hi ? 60 : 26; for (let i = 0; i <= n; i++) T.push(stena(i / n, y(i / n), delta + (f ? f(i / n) : 0))); T.forEach((p) => { p.z = Math.min(-0.03, p.z); }); return krivulja(T); };
  const tesK = [];
  for (let s = 0; s < 5; s++) tesK.push(niT((u) => Y_TES[0] + (Y_TES[1] - Y_TES[0]) * (s / 4) + 0.045 * Math.sin(u * 70 + s * 2.3), D + 0.02));
  for (let i = 0; i < (hi ? 60 : 10); i++) { const u = 0.01 + 0.98 * rnd(), s = Math.floor(rnd() * 4), y = Y_TES[0] + (Y_TES[1] - Y_TES[0]) * (s / 4); tesK.push(krivulja([stena(u, y, D + 0.02), stena(Math.min(1, u + 0.006), y - 0.045, D + 0.02), stena(Math.min(1, u + 0.01), y - 0.09, D + 0.02)])); }
  const tesni = dodaj(prerezi, new THREE.Mesh(zdruzi(tesK.map((k, i) => new THREE.TubeGeometry(k, i < 5 ? (hi ? 120 : 45) : 2, 0.026, hi ? 5 : 3))), mat(0x1fd6a8, { roughness: 0.35, clearcoat: 0.7, emissive: C(0x0a4a3a) })));
  const pasK = [];
  for (let s = 0; s < (hi ? 9 : 4); s++) pasK.push(niT((u) => Y_PAS[0] + (Y_PAS[1] - Y_PAS[0]) * ((s % 5) / 4.4) + 0.02 * Math.sin(u * 40 + s), D + 0.05 + 0.055 * (s % 3)));
  const pasasti = dodaj(prerezi, new THREE.Mesh(zdruzi(pasK.map((k) => new THREE.TubeGeometry(k, hi ? 90 : 36, 0.028, hi ? 4 : 3))), mat(BC.aktin, { roughness: 0.3, emissive: temnej(BC.aktin, 0.4) })));
  // dezmosomi: vrsta pod pasastim stikom in posamezni nižje; plošča na notranji strani membrane
  const dezT = [];
  for (let i = 0; i < 9; i++) dezT.push([0.06 + i * 0.11, Y_DEZ + 0.05 * Math.sin(i * 2)]);
  for (const x of [[0.05, 15.6], [0.2, 13.3], [0.36, 16.6], [0.52, 14.6], [0.66, 12.4], [0.8, 16.2], [0.94, 13.6], [0.1, 9.4], [0.9, 8.3], [0.24, 4.4], [0.5, 2.9], [0.76, 4.2]]) dezT.push(x);
  for (const x of dezT) for (const k of [1 / 6, 0.5, 5 / 6]) if (Math.abs(x[0] - k) < 0.045) x[0] = k + (x[0] < k ? -0.045 : 0.045); // plošča leži na ravni stranici, ne v vogalu
  const dezP = dezT.map(([u, y]) => { const p = stena(u, y, D + 0.03); return { p, q: kvat(GOR, normalaNoter(p)), u, y }; });
  const plosca = (r, h, y, b) => pobarvaj(new THREE.CylinderGeometry(r, r * 1.06, h, hi ? 14 : 6).translate(0, y, 0), b);
  const dezG = zdruzi([plosca(0.2, 0.07, 0, "#e0408a"), plosca(0.15, 0.05, 0.055, "#ff8cc0")]);
  const dezmosomi = dodaj(prerezi, primerki(dezG, barvna({ roughness: 0.4 }), dezP));
  // keratinske niti: ob steni od dezmosoma do dezmosoma, pod terminalno mrežo tudi čez celico
  const kerK = [], KG = D + 0.17;
  for (let i = 0; i < dezT.length; i++) {
    const [u, y] = dezT[i], bl = dezT.map((x, j) => [Math.hypot((x[0] - u) * 13.5, x[1] - y), j]).filter((x) => x[1] !== i).sort((a, b) => a[0] - b[0]);
    for (const [, j] of [...bl.slice(0, hi ? 3 : 2), bl[6 + (i % 5)]]) { const T = [], [u2, y2] = dezT[j], uk = 0.03 * (rnd() - 0.5); for (let t = 0; t <= 10; t++) T.push(stena(Math.min(0.985, Math.max(0.015, u + (u2 - u) * t / 10 + uk * Math.sin(Math.PI * t / 10))), y + (y2 - y) * t / 10 + 0.15 * Math.sin(t * 1.3 + i) * Math.sin(Math.PI * t / 10), KG - 0.09 * Math.cos(Math.PI * t / 5) ** 8)); kerK.push(krivulja(T)); }
  }
  for (let i = 0; i < 9; i++) for (let k = 0; k < (hi ? 3 : 1); k++) { const a = dezP[i].p, b = dezP[(i + 3 + k) % 9].p, n = V(0, 0, 0).add(a).lerp(b, 0.5); kerK.push(krivulja([a.clone(), a.clone().lerp(n, 0.5).add(V(0, -0.1 * rnd(), 0)), n.add(V((rnd() - 0.5) * 0.6, (rnd() - 0.5) * 0.12, 0)), b.clone().lerp(n, 0.5), b.clone()].map((p) => { p.z = Math.min(-0.05, p.z); p.y = Math.min(p.y, H - 1.32); return p; }))); }
  const keratin = dodaj(prerezi, kit.vlakna(kerK, 0.018, "#ea9cff", { sij: 0.4, seg: hi ? 14 : 6, rad: 3 }));
  // presledkovni stiki: zaplate kanalčkov v stranski steni
  const preP = [], preT = [[0.14, 17.4], [0.44, 12.2], [0.62, 15.8], [0.84, 10.6], [0.32, 9.6], [0.57, 4.6]];
  for (const [u, y] of preT) for (let a = -2; a <= 2; a++) for (let b = -2; b <= 2; b++) { if (Math.abs(a + b) > 2) continue; const p = stena(u + (a + b / 2) * 0.0105, y + b * 0.12, D + 0.015); preP.push({ p, q: kvat(GOR, normalaNoter(p)) }); }
  const presledkovni = dodaj(prerezi, primerki(new THREE.ConeGeometry(0.055, 0.09, hi ? 7 : 4, 1, true), mat("#5fe0ff", { roughness: 0.3, emissive: C(0x0b3a48) }), preP));

  // stiki v ravnini reza med osrednjo celico in sosedama (obe strani reže) ter hemidezmosomi na dnu
  const plosk = (sx, sy, sz, b) => pobarvaj(new THREE.SphereGeometry(1, hi ? 10 : 5, hi ? 7 : 3).scale(sx, sy, sz), b);
  const naRezi = (y, sx) => zvij(V(sx * S / 2, y, 0));
  const dezRezY = [Y_DEZ, 15.1, 10.2, 5.4], dezR = [], tesR = [], pasR = [];
  for (const sx of [-1, 1]) {
    for (const y of dezRezY) dezR.push({ p: naRezi(y, sx), s: V(1 + (reza(y) - 0.1) * 2.4, 1, 1) });
    for (let i = 0; i < 5; i++) tesR.push({ p: naRezi(Y_TES[0] + (Y_TES[1] - Y_TES[0]) * i / 4, sx) });
    for (const st of [-1, 1]) for (let i = 0; i < (hi ? 9 : 5); i++) pasR.push({ p: naRezi(Y_PAS[0] - 0.02 - (i % 4) * 0.09, sx).add(V(st * (0.2 + 0.06 * Math.floor(i / 4)), 0, 0.005)) });
  }
  const dezRez = dodaj(prerezi, primerki(zdruzi([-1, 1].flatMap((s) => [plosk(0.045, 0.21, 0.05, "#e0408a").translate(s * 0.13, 0, 0), plosk(0.035, 0.16, 0.05, "#ff8cc0").translate(s * 0.2, 0, 0)]).concat(plosk(0.02, 0.19, 0.04, "#ffd0e6"))), barvna({ roughness: 0.4 }), dezR));
  const tesRez = dodaj(prerezi, primerki(new THREE.SphereGeometry(0.04, hi ? 8 : 6, hi ? 6 : 4).scale(1.5, 0.8, 1), tesni.material, tesR));
  const pasRez = dodaj(prerezi, primerki(new THREE.SphereGeometry(0.03, hi ? 6 : 4, hi ? 5 : 3), pasasti.material, pasR));
  const hemP = [];
  for (let t = 0; hemP.length < (hi ? 44 : 14) && t < 900; t++) { const p = V((rnd() * 2 - 1) * 3.6, D + 0.03, -0.25 - rnd() * 3.8); if (sest(p.x, p.z) > 3.4 || hemP.some((q) => q.p.distanceTo(p) < 0.4)) continue; hemP.push({ p }); }
  const hemR = []; for (const c of VRSTA) for (let i = -3; i <= 3; i++) hemR.push({ p: V(c.x + i * 1.05 + 0.1 * Math.sin(i * 5), D * 0.9, 0.01), s: V(1, 1, 0.3) });
  const hemi = dodaj(prerezi, primerki(zdruzi([[0.13, 0.06, 0, "#c9368c"], [0.1, 0.05, 0.05, "#ff9ccb"]].map(([a, b, y, f]) => pobarvaj(new THREE.CylinderGeometry(a, a, b, hi ? 9 : 6, 1, true).translate(0, y, 0), f)).concat(pobarvaj(new THREE.CircleGeometry(0.1, hi ? 9 : 6).rotateX(-Math.PI / 2).translate(0, 0.075, 0), "#ff9ccb"), pobarvaj(new THREE.RingGeometry(0.1, 0.13, hi ? 9 : 6, 1).rotateX(-Math.PI / 2).translate(0, 0.03, 0), "#c9368c"))), barvna({ roughness: 0.4 }), [...hemP, ...hemR]));
  // medcelični prostor: tekočina v reži med celicami (v ravnini reza)
  const prostorG = [-1, 1].map((sx) => { const A = [], B = []; for (let i = 0; i <= (hi ? 90 : 40); i++) { const y = (H - 0.1) * (1 - i / (hi ? 90 : 40)), g = reza(y) / 2 + 0.004; A.push(naRezi(y, sx).add(V(-g, 0, -0.012))); B.push(naRezi(y, sx).add(V(g, 0, -0.012))); } return trak(B, A, [[0, C(0x5aa9d6)], [0.5, C(0x9fdcf5)], [1, C(0x5aa9d6)]]); });
  const prostor = dodaj(prerezi, new THREE.Mesh(zdruzi(prostorG), barvna({ side: THREE.DoubleSide, roughness: 0.3, clearcoat: 0.8 })));

  // ---------- prerezani sosedi: citoplazma s prerezanim jedrom, mitohondriji in Golgijevim aparatom ----------
  const sosG = [], sosM = [], luk = (T) => new THREE.Path(T.map((p) => new THREE.Vector2(p.x, p.y)));
  for (const [c, f, y, m] of [[LEVA, 5, 7.4, [[-2.3, 16.9, 0.1], [-0.6, 17.6, -0.08], [1.1, 16.7, 0.05], [2.6, 17.5, -0.1], [2.4, 13.6, 0.1], [-2.6, 13.2, -0.15], [-1.5, 1.7, 0.9], [1.9, 1.8, -0.6]]],
    [DESNA, 9, 6.6, [[-2.5, 17.4, -0.06], [-0.9, 16.8, 0.1], [0.7, 17.7, 0.02], [2.4, 16.9, -0.1], [-2.5, 13.7, 0.12], [2.7, 13.4, 0.05], [-1.9, 1.4, -0.9], [1.3, 1.45, 1.1]]]]) {
    const j = V(c.x - 0.1, y, 0), ob = new THREE.Shape(obris(c, D).slice(0, -1).map((p) => new THREE.Vector2(p.x, p.y)));
    ob.holes.push(luk(obrisJ(j, 1, f).slice(0, -1)));
    for (const [x, yy, a] of m) {
      const q = zavrti(a), T = []; for (let i = 0; i < 24; i++) { const p = kapsula(i < 12 ? i / 12 : (24 - i) / 12, MR * 0.97, V()); if (i >= 12) p.x *= -1; T.push(p.applyQuaternion(q).add(V(c.x + x, yy, 0))); }
      ob.holes.push(luk(T)); sosM.push({ p: V(c.x + x, yy, 0), q });
    }
    sosG.push(pobarvaj(new THREE.ShapeGeometry(ob), "#6c58bd").toNonIndexed(), pobarvaj(kepa(0.55, V(j.x - 0.5, j.y + 0.7, 0.03)), BC.jedrce), jedroPloskev(j, f, -0.5, 0.7));
    // zrnca citoplazme (ribosomi) na prerezu, mimo jedra, mitohondrijev in Golgijevega aparata
    for (let i = 0, n = 0; n < (hi ? 420 : 50) && i < 3000; i++) {
      const x = (rnd() - 0.5) * (S - 1.1), yy = 0.5 + rnd() * (H - 2), p = V(c.x + x, yy, 0.012), dx = p.x - j.x, dy = yy - y;
      if ((dx / (JA + 0.35)) ** 2 + (dy / (JB + 0.35)) ** 2 < 1 || (Math.abs(x) < 1.5 && yy > 12.1 && yy < 13.9) || m.some(([a, b]) => Math.hypot(x - a, yy - b) < 1.25) || fbm(p.x * 0.6 + f, yy * 0.6, 2) < -0.25 * rnd()) continue;
      sosG.push(pobarvaj(new THREE.CircleGeometry(0.035 + 0.035 * rnd(), hi ? 6 : 4).translate(p.x, p.y, p.z), i % 3 ? "#4b3796" : "#9c8ae0")); n++;
    }
    for (let i = 0; i < 4; i++) sosG.push(pobarvaj(new THREE.TubeGeometry(krivulja([-1.2, -0.6, 0, 0.6, 1.2].map((x) => V(c.x + x * (1 - 0.06 * i), 12.4 + 0.24 * i + 0.3 * x * x, 0))), hi ? 16 : 8, 0.07, hi ? 6 : 4).scale(1, 1, 0.6), i % 2 ? BC.golgiSvetel : BC.golgi));
  }
  const sosRez = dodaj(prerezi, new THREE.Mesh(nasiti(zdruzi(sosG)), ravnaBarvna()));
  const sosRob = dodaj(prerezi, new THREE.Mesh(zdruzi([rob(LEVA), rob(DESNA), jedroRob(V(LEVA.x - 0.1, 7.4, 0), 5), jedroRob(V(DESNA.x - 0.1, 6.6, 0), 9)]), ploskaBarvna()));
  const sosMit = dodaj(prerezi, primerki(mitG.clone(), barvna({ roughness: 0.4 }), sosM, 0.06));

  // ---------- bazalna lamina, vezivo in kapilara z okenci ----------
  // tloris skupine celic (z ≤ 0): zadaj pod vsemi petimi, spredaj (pogled »cele celice«) le pod prvo vrsto
  const NF = hi ? 84 : 34, NR = hi ? 9 : 5, XF = S * 1.5 + 0.12;
  function narediTloris(celice) {
    const T = [], f = (x, z) => { let m = 9; for (const c of celice) { const d = sest(x - c.x, z - c.z) - S / 2 - 0.12, h = Math.max(1.4 - Math.abs(m - d), 0) / 1.4; m = Math.min(m, d) - h * h * 0.35; } return m; };
    const zOb = (x) => { let z = -14; while (z < 0 && f(x, z) > 0) z += 0.2; let b = z - 0.2; for (let k = 0; k < 12; k++) { const s = (z + b) / 2; if (f(x, s) > 0) b = s; else z = s; } return Math.min(0, z); };
    const zS = zOb(-XF + 0.02);
    for (let i = 0; i < NR; i++) T.push(V(-XF, 0, (zS * i) / NR));
    for (let i = 0; i <= NF - 2 * NR; i++) { const x = -(XF - 0.02) * Math.cos((i / (NF - 2 * NR)) * Math.PI); T.push(V(x, 0, zOb(x))); }
    for (let i = NR - 1; i >= 0; i--) T.push(V(XF, 0, (zS * i) / NR));
    return T;
  }
  const tloris = narediTloris(CELICE), tlorisS = narediTloris(VRSTA);
  const YL0 = -0.03, YL1 = -0.32, YV = -6.7, KC = -3.45, KR = 2.62, KD = 0.24; // lamina, dno veziva, os, zunanji polmer in debelina stene kapilare
  const sirina = (y) => { const t = Math.max(0, (YV + 1.1 - y) / 1.1); return 1 - 0.05 * (1 - Math.sqrt(Math.max(0, 1 - t * t))) * 1.6 - 0.012 * Math.sin(y * 1.3); };
  // plašč: vrstice [y, delež širine]; robovi, ki bi zaprli kapilaro, se umaknejo na njen obod
  function plasc(vr, tl, izrez = false) {
    const pos = [], idx = [], M = NF + 1, noter = [];
    for (const [y, k] of vr) for (const p of tl) {
      let z = p.z * k, yy = y; const r = Math.hypot(z, y - KC);
      const v = izrez && r < KR * 0.96 && Math.abs(p.x) > 7; noter.push(v);
      if (v) { const m = (KR * 0.96) / (r || 1); z = r ? z * m : -KR; yy = KC + (y - KC) * m; }
      pos.push(p.x * k, yy, z);
    }
    for (let j = 0; j < vr.length - 1; j++) for (let i = 0; i < NF; i++) { const a = j * M + i, b = a + 1, c = b + M, d = a + M; if (noter[a] && noter[b] && noter[c] && noter[d]) continue; idx.push(a, d, b, b, d, c); }
    return geo(pos, idx);
  }
  const lamVr = [[YL0, 0], [YL0, 0.5], [YL0, 0.99], [YL0 - 0.05, 1], [YL1 + 0.04, 1], [YL1, 0.99]].reverse();
  const xL = XF;
  const lamina = dodaj(tkivo, new THREE.Mesh(zdruzi([plasc(lamVr, tloris), mreza(hi ? 60 : 12, 1, (u, v, p) => p.set((u * 2 - 1) * xL, v ? YL0 : YL1, 0))]), mat(0x2f9a88, { roughness: 0.55, clearcoat: 0.35 })));
  const vezVr = [[YL1 + 0.03, 0.992]]; for (let i = 0; i <= (hi ? 24 : 9); i++) { const y = YL1 + (YV - YL1) * (i / (hi ? 24 : 9)); vezVr.push([y, sirina(y)]); }
  vezVr.push([YV, 0.5], [YV, 0]); vezVr.reverse();
  const licna = (y0, y1) => mreza(hi ? 50 : 20, 4, (u, v, p) => { const y = y0 + (y1 - y0) * v; p.set((u * 2 - 1) * xL * sirina(y), y, 0); });
  const vezivo = dodaj(tkivo, new THREE.Mesh(plasc(vezVr, tloris, true), mat("#c99a8c", { roughness: 0.6, clearcoat: 0.25 })));
  const vezLice = dodaj(prerezi, new THREE.Mesh(zdruzi([licna(KC + KR - 0.02, YL1), licna(YV, KC - KR + 0.02)]), mat("#c99a8c", { roughness: 0.6, clearcoat: 0.25, side: THREE.DoubleSide })));
  const kolK = [];
  for (let i = 0; i < (hi ? 46 : 18); i++) { const zg = i % 3 > 0, x = (rnd() * 2 - 1) * 10.6, y = zg ? YL1 - 0.08 - rnd() * 0.3 : YV + 0.12 + rnd() * 0.35, L = 0.7 + rnd() * 0.6; kolK.push(krivulja([-1, -0.3, 0.4, 1].map((t, j) => V(x + t * L, y + 0.05 * Math.sin(j * 2 + i), 0.012)))); }
  for (let i = 0; i < (hi ? 70 : 16); i++) { // vlakna na površini veziva ob straneh in zadaj
    const u0 = 0.03 + rnd() * 0.85, y0 = YL1 - 0.5 - rnd() * 5, T = []; let ok = true;
    for (let t = 0; t <= 5; t++) { const u = (u0 + t * 0.018) * NF, a = Math.floor(u), y = y0 + (rnd() - 0.5) * 0.18, p = tloris[a].clone().lerp(tloris[Math.min(NF, a + 1)], u - a).multiplyScalar(sirina(y)); if (Math.abs(p.x) > 7 && Math.hypot(p.z, y - KC) < KR + 0.12) ok = false; p.y = y; T.push(p); }
    if (ok) kolK.push(krivulja(T));
  }
  const kolagen = dodaj(tkivo, kit.vlakna(kolK, 0.035, "#f2ddc8", { sij: 0.1, seg: hi ? 10 : 6, rad: 3 }));
  // kapilara: polovica cevi vzdolž osi x, na obeh koncih sega malo čez vezivo
  const KX = xL + 0.35, KN = KR - KD, polCev = (r, noter) => mreza(hi ? 30 : 14, hi ? 22 : 10, (u, v, p) => { const a = Math.PI / 2 + Math.PI * v; p.set((u * 2 - 1) * KX, KC + r * Math.sin(a), r * Math.cos(a)); }, { obrni: noter });
  const endo = "#e08f8a", kapM = mat(endo, { roughness: 0.42 });
  const konec = (sx) => mreza(hi ? 24 : 12, 1, (u, v, p) => { const a = Math.PI / 2 + Math.PI * u, r = v ? KR : KN; p.set(sx * KX, KC + r * Math.sin(a), r * Math.cos(a)); }, { obrni: sx > 0 });
  const kapZid = dodaj(tkivo, new THREE.Mesh(zdruzi([polCev(KR, true), konec(1), konec(-1)]), kapM));
  const kapNot = dodaj(tkivo, new THREE.Mesh(polCev(KN, false), mat("#b8434a", { roughness: 0.5 })));
  // prerez stene: zgoraj (proti epiteliju) je prekinjena z okenci, spodaj je jedro endotelne celice
  const kapRobG = [], NO = 34, OKNO = 0.14; // okence je povečano (v resnici 0,06–0,07 µm)
  for (let i = 0; i < NO; i++) { const a = -KX + (2 * KX * i) / NO + OKNO / 2, b = -KX + (2 * KX * (i + 1)) / NO - OKNO / 2; kapRobG.push(mreza(1, 1, (u, v, p) => p.set(a + (b - a) * u, KC + KN + KD * v, 0.003), { barva: "#f3b3aa" })); }
  kapRobG.push(mreza(1, 1, (u, v, p) => p.set((u * 2 - 1) * KX, KC - KR + KD * v, 0.003), { barva: "#f3b3aa" }), mreza(1, 1, (u, v, p) => p.set((u * 2 - 1) * KX, KC + KN + 0.02 + 0.03 * v, 0.001), { barva: "#7a3a46" }));
  const kapRob = dodaj(prerezi, new THREE.Mesh(zdruzi(kapRobG), ploskaBarvna()));
  const okP = [];
  const NO1 = hi ? 48 : 28, NO2 = hi ? 7 : 4;
  for (let i = 0; i < NO1; i++) for (let j = 0; j < NO2; j++) { const x = -KX + 0.4 + (i + (j % 2) / 2) * (2 * KX - 0.8) / NO1, a = Math.PI / 2 + 0.12 + j * (0.91 / NO2); if (x > KX - 0.3) continue; const n = V(0, -Math.sin(a), -Math.cos(a)); okP.push({ p: V(x, KC + KN * Math.sin(a), KN * Math.cos(a)).addScaledVector(n, 0.012), q: kvat(NAPREJ, n) }); }
  const okG = zdruzi([pobarvaj(new THREE.RingGeometry(OKNO * 0.42, OKNO * 0.75, hi ? 8 : 5), "#ffc9bd"), pobarvaj(new THREE.CircleGeometry(OKNO * 0.44, hi ? 8 : 5), "#5a1c2a")]);
  const okenca = dodaj(tkivo, primerki(okG, barvna({ roughness: 0.5 }), okP));
  const endJ = dodaj(prerezi, new THREE.Mesh(kepa(1, V(), 1).scale(1.7, 0.42, 0.75).translate(4.1, KC - KN + 0.24, -0.35), mat(BC.jedro, { roughness: 0.4 })));
  // rdeče krvničke: v ozki kapilari se upognejo v skodelico; prerezane so z isto ravnino
  function krvnicka(cel) {
    // sredinska črta skodelice in debelina, ki je kot pri pravi krvnički najmanjša v sredini in največja ob robu
    const pr = [], nP = hi ? 9 : 5, os = (t, k) => { const f = t * 1.62, r = 1.55 * Math.sin(f), x = 1.85 * Math.cos(f) - 0.6, nr = Math.sin(f) * 1.85, nx = Math.cos(f) * 1.55, l = Math.hypot(nr, nx), w = 0.4 + 0.22 * t * t; return [Math.max(0, r + (k * w * nr) / l), x + (k * w * nx) / l]; };
    for (let i = 0; i <= nP; i++) pr.push(os(i / nP, 1));
    { const [r1, x1] = os(1, 1), [r2, x2] = os(1, -1), rm = (r1 + r2) / 2, xm = (x1 + x2) / 2, w = 0.62, nR = hi ? 6 : 3; for (let i = 1; i < nR; i++) { const f = (i / nR) * Math.PI, f0 = Math.atan2(x1 - xm, r1 - rm); pr.push([rm + w * Math.cos(f0 - f), xm + w * Math.sin(f0 - f)]); } }
    for (let i = nP; i >= 0; i--) pr.push(os(i / nP, -1));
    const n = pr.length - 1, G = [mreza(hi ? 18 : 10, n, (u, v, p) => { const [r, x] = pr[Math.round(v * n)], a = Math.PI * (1 + u) - Math.PI / 2 + Math.PI / 2; p.set(x, r * Math.cos(a), r * Math.sin(a)); }, { barva: BC.hemoglobin })];
    if (!cel) G.push(pobarvaj(new THREE.ShapeGeometry(new THREE.Shape([...pr.map(([r, x]) => new THREE.Vector2(x, r)), ...pr.slice(1, -1).reverse().map(([r, x]) => new THREE.Vector2(x, -r))])), "#a8141f"));
    return zdruzi(G);
  }
  const krvP = [-8.6, -2.4, 8.3].map((x) => ({ p: V(x, KC, 0) }));
  const krvnicke = dodaj(prerezi, primerki(krvnicka(false), barvna({ roughness: 0.35, side: THREE.DoubleSide }), krvP, 0.1));
  // v pogledu »cele celice« je tudi podlaga cela: zrcalna sprednja polovica
  const zrcalo = [new THREE.Mesh(plasc(lamVr, tlorisS), lamina.material), new THREE.Mesh(plasc(vezVr, tlorisS, true), vezivo.material), kapZid, kapNot, okenca].map((m) => { const z = m.isInstancedMesh ? primerki(m.geometry, m.material, okP) : new THREE.Mesh(m.geometry, m.material); z.scale.z = -1; cele.add(z); return z; });

  // ---------- pot glukoze: prenašalci na pravih straneh celice ----------
  const pot = new THREE.Group(); svet.add(pot);
  const GLU = "#f4f7ff", NAT = "#ff9a3d", KAL = "#c06bff";
  const naMv = [7, 19].map((i) => { const T = mvT.rez.filter((m) => m.c === 0), m = T[Math.min(T.length - 1, Math.round((i / 26) * T.length))]; return m.p.clone().add(V(0, MVH * 0.6, 0)); });
  const beljG = (b1, b2, l) => zdruzi([pobarvaj(new THREE.SphereGeometry(0.14, hi ? 14 : 7, hi ? 10 : 5).scale(l, 1, 0.8).translate(0, 0.09, 0), b1), pobarvaj(new THREE.SphereGeometry(0.14, hi ? 14 : 7, hi ? 10 : 5).scale(l, 1, 0.8).translate(0, -0.09, 0), b2)]);
  const NA_D = [3.4, 10.6, 14.2], GL_B = [-2.5, 2.6]; // črpalke na bočni membrani, GLUT2 na dnu
  const bok = (y, sx) => zvij(V(sx * (apotema(y) - D / 2), y, 0)).setZ(0.06);
  const crp = [...NA_D.map((y) => ({ p: bok(y, 1) })), ...NA_D.map((y) => ({ p: bok(y + 0.5, -1) }))], glt = GL_B.map((x) => ({ p: V(x, D / 2, 0.08), q: zavrti(Math.PI / 2) }));
  const sglt = dodaj(pot, primerki(beljG("#2ee6c8", "#12a893", 0.8), barvna({ roughness: 0.3 }), naMv.map((p) => ({ p: p.clone().add(V(MVR, 0, 0.1)), q: zavrti(Math.PI / 2), s: 1.5 }))));
  const glut = dodaj(pot, primerki(beljG("#ffe066", "#d9a800", 0.9), barvna({ roughness: 0.3 }), glt.map((x) => ({ ...x, s: 1.9 }))));
  const crpalke = dodaj(pot, primerki(beljG("#ff5d73", "#b81f3f", 1.1), barvna({ roughness: 0.3 }), crp.map((x) => ({ ...x, s: 1.9 }))));
  const Z = 0.42; // snovi potujejo tik pred ravnino reza
  const potG = naMv.map((a, i) => krivulja([V(a.x + 1.4 * i - 0.5, H + 2.6, Z), V(a.x + 0.1, H + 1.5, Z), V(a.x + MVR, a.y, 0.3), V(a.x, H - 0.4, Z), V(a.x * 1.08 + 0.2, 15.6, Z), V([-2.95, 2.95][i], 9.5, Z + 0.05), V([-2.85, 2.9][i], 3.2, Z), V(GL_B[i], 0.5, 0.3), V(GL_B[i], -0.5, 0.35), V(GL_B[i] - 0.5, KC + KN + 0.1, 0.35), V(GL_B[i] - 1.4, KC + 1.6, 0.4)]));
  const potN = naMv.map((a, i) => { const sx = i ? 1 : -1, y = i ? NA_D[2] : NA_D[2] + 0.5, k = bok(y, sx), r = naRezi(y, sx); return krivulja([V(a.x - 0.5, H + 2.4, Z), V(a.x - 0.2, H + 1.4, Z), V(a.x + MVR, a.y - 0.06, 0.32), V(a.x - 0.15 * sx, H - 0.5, Z), V(a.x + 0.5 * sx, 16.4, Z), V(k.x - 0.6 * sx, y + 0.35, Z), V(k.x, y, 0.34), V(r.x, y - 0.1, 0.3), V(r.x, y - 1.2, 0.2), zvij(V(sx * S / 2, y - 2.6, 0)).setZ(0.2)]); });
  const potK = NA_D.slice(0, 2).map((y) => { const k = bok(y, 1), r = naRezi(y, 1); return krivulja([zvij(V(S / 2, y - 1.5, 0)).setZ(0.2), V(r.x, y - 0.3, 0.26), V(k.x, y, 0.34), V(k.x - 0.7, y + 0.2, Z), V(k.x - 1.1, y + 0.9, Z)]); });
  const sled = (K, b) => { const m = kit.vlakna(K, 0.04, b, { sij: 0.5, seg: hi ? 70 : 24, rad: hi ? 4 : 3 }); m.raycast = () => {}; return m; };
  const poti = dodaj(pot, sled(potG, "#a9c4ff"), sled(potN, NAT), sled(potK, KAL));
  // po 2 iona Na⁺ na molekulo glukoze (SGLT1); črpalka: 3 Na⁺ ven, 2 K⁺ noter
  const N_G = 9, kroglice = (r, b, n) => dodaj(pot, primerki(new THREE.IcosahedronGeometry(r, hi ? 1 : 0), mat(b, { roughness: 0.25, clearcoat: 1, emissive: temnej(b, 0.3) }), Array.from({ length: n }, () => ({ p: V() })), 0));
  const gluM = dodaj(pot, primerki(new THREE.CylinderGeometry(0.2, 0.2, 0.13, 6).rotateX(Math.PI / 2), mat(GLU, { roughness: 0.25, clearcoat: 1, emissive: C(0x3a4a7a) }), Array.from({ length: N_G * 2 }, () => ({ p: V() })), 0));
  const natM = kroglice(0.13, NAT, 2 * N_G * 2), kalM = kroglice(0.15, KAL, 12);
  const _p = V(), _m = new THREE.Matrix4();
  function premakni(t) {
    let i = 0; for (const k of potG) for (let j = 0; j < N_G; j++) gluM.setMatrixAt(i++, _m.makeTranslation(k.getPointAt((j / N_G + t * 0.03) % 1, _p)));
    i = 0; for (const k of potN) for (let j = 0; j < N_G; j++) for (const d of [-0.004, 0.006]) { k.getPointAt((j / N_G + t * 0.03 + d + 1) % 1, _p); natM.setMatrixAt(i++, _m.makeTranslation(_p.x + d * 22, _p.y, _p.z)); }
    i = 0; for (const k of potK) for (let j = 0; j < 6; j++) kalM.setMatrixAt(i++, _m.makeTranslation(k.getPointAt((Math.floor(j / 2) / 3 + (j % 2) * 0.09 + t * 0.06) % 1, _p)));
    for (const m of [gluM, natM, kalM]) { m.instanceMatrix.needsUpdate = true; m.boundingSphere = null; m.boundingBox = null; }
  }
  premakni(0.4);

  // ---------- vrh celice od blizu: meja med celicama v pravih razmerjih (enota µm, y = 0 je vrh celice) ----------
  const vrh = zgradiVrh();
  function zgradiVrh() {
    const g = new THREE.Group(); group.add(g);
    const R = 1.42, GL = 0.95, MB = 0.011, h = 1.25, r = 0.05, N = 9, xM = (i) => 0.128 + 0.148 * i; // polmer izreza, globina, debelina membrane, mikrovil
    const val = (y) => 0.05 * gladko(-0.85, -1.2, y) * Math.sin((y + 0.85) * 14), cl = (a, b, y) => gladko(a - 0.03, a, y) * (1 - gladko(b, b + 0.03, y));
    // prava širina reže: tesni stik 0 (membrani se stikata), pasasti stik 20 nm, dezmosom 24–30 nm
    const TS = [-0.34, -0.07], PS = [-0.76, -0.42], DS = [-1.2, -0.92];
    const stikov = 5, kY = (i) => TS[1] - 0.02 - ((TS[1] - TS[0] - 0.04) * i) / (stikov - 1);
    const rz = (y) => { const w = cl(TS[0], TS[1], y); const f = Math.abs(Math.sin(Math.PI * (y - kY(0)) / (kY(0) - kY(1)))); return 0.02 * (1 - w) + w * 0.012 * f + 0.008 * cl(DS[0], DS[1], y); };
    const n1 = hi ? 120 : 50, mejna = (sx, d) => { const T = []; for (let i = 0; i <= n1; i++) { const y = -R + 0.012 + (R - 0.052) * (i / n1); T.push(V(val(y) + sx * (rz(y) / 2 + d), y, 0)); } return T; };
    // obris celice na desni (sx = 1) ali levi: ob meji navzgor, čez mikrovile do roba izreza; d = odmik navznoter
    const nk = hi ? 6 : 3;
    function obr(sx, d) {
      const T = mejna(sx, d), x0 = rz(-0.04) / 2; // ob vrhu se membrana zaobli v zgornjo ploskev
      for (let i = 1; i <= nk; i++) { const a = (i / nk) * Math.PI / 2; T.push(V(sx * (x0 + 0.04 - (0.04 - d) * Math.cos(a)), -0.04 + (0.04 - d) * Math.sin(a), 0)); }
      for (let i = 0; i < N; i++) {
        const c = xM(i), q = r - d, fl = 0.02 + d;
        for (let k = 0; k <= nk; k++) { const a = (k / nk) * Math.PI / 2; T.push(V(sx * (c - r - 0.02 + fl * Math.sin(a) - 0 * d), 0.02 - fl * Math.cos(a), 0)); }
        for (let k = 0; k <= 2 * nk; k++) { const a = Math.PI - (k / (2 * nk)) * Math.PI; T.push(V(sx * (c + q * Math.cos(a)), h - r + q * Math.sin(a), 0)); }
        for (let k = nk; k >= 0; k--) { const a = (k / nk) * Math.PI / 2; T.push(V(sx * (c + r + 0.02 - fl * Math.sin(a)), 0.02 - fl * Math.cos(a), 0)); }
      }
      T.push(V(sx * R, -d, 0));
      return T;
    }
    const lok = (sx) => { const T = [], n = hi ? 30 : 14; for (let i = 1; i < n; i++) { const a = (i / n) * Math.PI / 2; T.push(V(sx * R * Math.cos(a), -R * Math.sin(a), 0)); } return T; };
    const cito = [], membr = [], CB = ["#6552b8", "#54459f"];
    [1, -1].forEach((sx, k) => {
      const A = obr(sx, MB), B = obr(sx, 0), rb = lok(sx), sh = [...A, ...rb].map((p) => new THREE.Vector2(p.x, p.y));
      cito.push(pobarvaj(new THREE.ShapeGeometry(new THREE.Shape(sh)), CB[k]));
      for (const m of [sx > 0 ? trak(A, B, DVOSLOJ) : trak(B, A, DVOSLOJ)]) { m.translate(0, 0, 0.003); membr.push(m); }
      // telo izreza za ravnino reza: lok, zadnja ploskev in vrh
      const L = [V(sx * R, 0, 0), ...rb, V(0, -R, 0)];
      cito.push(mreza(L.length - 1, 1, (u, v, p) => p.copy(L[Math.round(u * (L.length - 1))]).setZ(-GL * v), { obrni: sx > 0, barva: CB[k] }));
      const zs = new THREE.Shape([V(0, 0, 0), ...L].map((p) => new THREE.Vector2(p.x, p.y)));
      const zg = new THREE.ShapeGeometry(zs).translate(0, 0, -GL); { const ix = zg.index.array; for (let i = 0; i < ix.length; i += 3) { const t = ix[i]; ix[i] = ix[i + 1]; ix[i + 1] = t; } zg.computeVertexNormals(); }
      cito.push(pobarvaj(zg, CB[k]));
      const gr = [...B.slice(n1 - 4, n1 + nk + 1).map((p) => V(p.x, p.y - 0.002, 0)), V(sx * R, -0.002, 0)];
      membr.push(mreza(gr.length - 1, 1, (u, v, p) => p.copy(gr[Math.round(u * (gr.length - 1))]).setZ(-GL * v), { obrni: sx < 0, barva: BC.dvosloj }));
    });
    const citM = new THREE.Mesh(nasiti(zdruzi(cito)), ravnaBarvna());
    const memM = new THREE.Mesh(zdruzi(membr), ploskaBarvna());
    const MZ = [], T2 = [];
    const rezI = [-1, 1].flatMap((s) => Array.from({ length: N }, (_, i) => s * xM(i)));
    for (let j = 1; j <= 6; j++) for (let i = -10; i <= 10; i++) { const x = (i + (j % 2 ? 0.5 : 0)) * 0.15 + (rnd() - 0.5) * 0.02, z = -0.135 * j + (rnd() - 0.5) * 0.02; if (Math.abs(x) > R - 0.07 || Math.abs(x) < 0.075) continue; T2.push(V(x, 0, z)); MZ.push({ p: V(x, 0, z), q: kvat(GOR, V((rnd() - 0.5) * 0.05, 1, (rnd() - 0.5) * 0.05).normalize()), s: V(1, 0.96 + 0.08 * rnd(), 1) }); }
    const pr = [[r + 0.022, -0.004], [r + 0.007, 0.012], [r, 0.04], [r, h - r]]; for (let i = 1; i <= (hi ? 5 : 3); i++) { const a = (i / (hi ? 5 : 3)) * Math.PI / 2; pr.push([r * Math.cos(a), h - r + r * Math.sin(a)]); }
    const cev = (n, a0, a1) => mreza(n, pr.length - 1, (u, v, p) => { const [q, y] = pr[Math.round(v * (pr.length - 1))], a = a0 + (a1 - a0) * u; p.set(q * Math.cos(a), y, q * Math.sin(a)); }, { obrni: true });
    const mvM = mat("#b4a8ff", { roughness: 0.4 });
    const mv1 = primerki(cev(hi ? 14 : 8, 0, TAU), mvM, MZ, 0.2), mv2 = primerki(cev(hi ? 10 : 6, Math.PI, TAU), mvM, rezI.map((x) => ({ p: V(x, 0, 0) })), 0.05);
    // jedro mikrovila: 19 vzporednih aktinskih niti (v resnici 20–30); narisane so tiste do ravnine reza
    const nit = [], AK = 0.0125, KO = 0.42;
    for (const x of rezI) for (let a = -2; a <= 2; a++) for (let b = -2; b <= 0; b++) if (Math.abs(a + b) <= 2) nit.push({ p: V(x + (a + b / 2) * AK, 0, 0.004 + b * AK * 0.866), s: V(1, 1 - 0.03 * Math.abs(a), 1) });
    const akM = mat(BC.aktin, { roughness: 0.35, emissive: temnej(BC.aktin, 0.3) });
    const niti = primerki(new THREE.CylinderGeometry(0.0058, 0.0058, h - 0.07 + KO, hi ? 6 : 4, 1).translate(0, (h - 0.07 - KO) / 2, 0), akM, nit, 0.12);
    // terminalna mreža: spektrin in miozin povezujeta koreninice, spodaj keratin
    const prec = []; for (let i = 0; i < rezI.length; i++) for (let k = 0; k < (hi ? 9 : 5); k++) { const x = rezI[i], s = Math.sign(x), y = -0.06 - 0.034 * k * (hi ? 1 : 1.8) - 0.02 * rnd(), i2 = Math.abs(x) + 0.15; if (i2 > R - 0.1 || y < -KO) continue; const x2 = s * i2; prec.push(krivulja([V(x, y, 0.006), V((x + x2) / 2, y + (rnd() - 0.5) * 0.05, 0.009), V(x2, y + (rnd() - 0.5) * 0.04, 0.006)])); }
    const tm = kit.vlakna(prec, 0.0036, "#ffe3a0", { sij: 0.35, seg: hi ? 8 : 4, rad: 4 });
    // tesni stik: beljakovinski kroglici obeh membran na vsakem dotiku
    const tes = []; for (let i = 0; i < stikov; i++) for (const s of [-1, 1]) tes.push({ p: V(val(kY(i)) + s * 0.0065, kY(i), 0.004) });
    const te = primerki(new THREE.SphereGeometry(0.0125, 12, 8), mat(0x1fd6a8, { roughness: 0.3, emissive: C(0x0a4a3a) }), tes);
    // pasasti stik: kadherini čez režo, plošča in prečno prerezane aktinske niti pasu
    const pas = [], pasT = [], ny = hi ? 13 : 7;
    for (let i = 0; i < ny; i++) { const y = PS[1] - 0.012 - ((PS[1] - PS[0] - 0.024) * i) / (ny - 1); pas.push(pobarvaj(new THREE.CapsuleGeometry(0.0035, 0.026, 2, 6).rotateZ(Math.PI / 2).translate(val(y), y, 0.005), "#ffe9b8")); for (const s of [-1, 1]) for (let k = 0; k < (hi ? 6 : 3); k++) pasT.push({ p: V(val(y) + s * (0.045 + 0.017 * k + 0.008 * (i % 2)), y + (rnd() - 0.5) * 0.008, 0.003), s: 0.9 + 0.3 * rnd() }); }
    for (const s of [-1, 1]) pas.push(pobarvaj(new THREE.CapsuleGeometry(0.009, PS[1] - PS[0] - 0.05, 3, 8).scale(1, 1, 0.8).translate(s * 0.03, (PS[0] + PS[1]) / 2, 0), "#d98a2c"));
    const paA = new THREE.Mesh(zdruzi(pas), barvna({ roughness: 0.4 })), paB = primerki(new THREE.SphereGeometry(0.0068, hi ? 8 : 6, 6), akM, pasT, 0.3);
    // dezmosom: gosti plošči, kadherini in temna sredinska črta; vanj se zankajo keratinske niti
    const dz = [], sr = (DS[0] + DS[1]) / 2, dd = DS[1] - DS[0], ker = [];
    for (const s of [-1, 1]) for (const [w, x, b, l] of [[0.009, 0.034, "#e0408a", 1], [0.007, 0.056, "#ff8cc0", 0.86]]) { const n = 8, T = []; for (let i = 0; i <= n; i++) { const y = sr + dd * l * (i / n - 0.5); T.push(V(val(y) + s * x, y, 0)); } dz.push(pobarvaj(new THREE.TubeGeometry(krivulja(T), hi ? 24 : 10, w, 8).scale(1, 1, 0.9), b)); }
    { const T = []; for (let i = 0; i <= 8; i++) { const y = sr + dd * 0.92 * (i / 8 - 0.5); T.push(V(val(y), y, 0.003)); } dz.push(pobarvaj(new THREE.TubeGeometry(krivulja(T), hi ? 24 : 10, 0.0035, 6), "#7a1f52")); }
    for (let i = 0; i < (hi ? 12 : 6); i++) { const y = sr + dd * 0.9 * (i / (hi ? 11 : 5) - 0.5); dz.push(pobarvaj(new THREE.CapsuleGeometry(0.003, 0.034, 2, 5).rotateZ(Math.PI / 2).translate(val(y), y, 0.002), "#ffd0e6")); }
    const de = new THREE.Mesh(zdruzi(dz), barvna({ roughness: 0.4 }));
    const vKrog = (p) => { const l = Math.hypot(p.x, p.y); if (l > R - 0.04) p.multiplyScalar((R - 0.04) / l); p.z = 0.004; return p; };
    for (const s of [-1, 1]) {
      for (let i = 0; i < (hi ? 8 : 5); i++) { // zanke v plošči
        const y = sr + dd * 0.8 * (i / (hi ? 7 : 4) - 0.5), L = 0.32 + 0.4 * rnd(), a = (y - sr) * 2.2;
        ker.push(krivulja([V(s * (0.12 + L), y + a * 0.5 + L * 0.35 * (i % 2 ? 1 : -0.6), 0), V(s * 0.2, y + 0.03 + a * 0.12, 0), V(s * 0.066 + val(y), y + 0.013, 0), V(s * 0.066 + val(y), y - 0.013, 0), V(s * 0.2, y - 0.03 + a * 0.12, 0), V(s * (0.12 + L * 0.9), y - 0.05 + a * 0.7 - L * 0.3 * (i % 2 ? 0.4 : 1), 0)].map(vKrog)));
      }
      for (let i = 0; i < (hi ? 9 : 5); i++) { const y = -0.52 - 0.028 * i * (hi ? 1 : 1.8), x1 = Math.sqrt((R - 0.05) ** 2 - y * y); ker.push(krivulja([V(s * 0.064, sr + dd * (0.42 - 0.03 * i), 0), V(s * 0.2, -0.85 - 0.012 * i, 0), ...[0.36, 0.55, 0.8, 1].map((t) => V(s * t * x1, y - 0.05 * Math.sin(t * 6 + i) - 0.06 * t * (i % 3), 0))].map(vKrog))); }
    }
    const kr = kit.vlakna(ker, 0.0058, "#ea9cff", { sij: 0.3, seg: hi ? 26 : 12, rad: hi ? 6 : 4 });
    // tekočina v reži
    const prT = new THREE.Mesh(trak(mejna(1, 0), mejna(-1, 0), [[0, C(0x5aa9d6)], [0.5, C(0x9fdcf5)], [1, C(0x5aa9d6)]]).translate(0, 0, -0.002), barvna({ side: THREE.DoubleSide, roughness: 0.3 }));
    // glikokaliks: razvejane nitke sladkornih verig na konicah
    const gk = [];
    for (const p of [...rezI.map((x) => V(x, 0, -0.012)), ...T2.filter((_, i) => hi || i % 2)]) for (let k = 0; k < 5; k++) {
      const a = rnd() * TAU, f = rnd() * 0.75, n = V(Math.sin(f) * Math.cos(a), Math.cos(f), Math.sin(f) * Math.sin(a)), z0 = p.clone().add(V(0, h * 0.985 - r, 0)).addScaledVector(n, r * 0.9), L = 0.1 + rnd() * 0.12;
      if (p.z > -0.05 && z0.z > -0.005) n.z = -Math.abs(n.z);
      gk.push(krivulja([z0, z0.clone().addScaledVector(n, L * 0.5).add(V((rnd() - 0.5) * 0.03, 0.02, (rnd() - 0.5) * 0.03)), z0.clone().addScaledVector(n, L).add(V((rnd() - 0.5) * 0.06, 0.05, (rnd() - 0.5) * 0.04))]));
    }
    const gl = kit.vlakna(gk, 0.0036, BC.glikokaliks, { sij: 0.3, seg: 5, rad: 3 });
    g.add(citM, memM, mv1, mv2, niti, tm, te, paA, paB, de, kr, prT, gl);
    const s = 0.48, sred = V(0, -0.02, -GL / 2); g.scale.setScalar(s); g.position.copy(sred).multiplyScalar(-s);
    return { g, s, citM, memM, mv: [mv1, mv2], niti, tm, te, pas: [paA, paB], de, kr, prT, gl, L: (x, y, z) => V(x, y, z).sub(sred).multiplyScalar(s).toArray(), xM, kY, val, rz, TS, PS, DS, h, r, R, N, sr, KO, MB, nit, ker, prec, gk };
  }

  // ---------- umeritev v enotsko kroglo ----------
  const MER = 2 / (info.merilo.m * 1e6), SRED = V(0, (H + MVH + 0.6 + YV) / 2, -3.5);
  svet.scale.setScalar(MER); svet.position.copy(SRED).multiplyScalar(-MER);
  zrnca.material.size *= MER;
  const L = (x, y, z) => V(x, y, z).sub(SRED).multiplyScalar(MER).toArray(), Lp = (p) => L(p.x, p.y, p.z), Q = vrh.L;

  // ---------- deli: točka za vsak pogled (prerez, cela, vrh), v katerem je del viden ----------
  const nMv = mvT.bliz.concat(mvT.zadaj, mvT.spredaj, mvT.rez).filter((m) => m.c === 0).length;
  function del(id, ime, opis, barva, meshes, tocke, dodatno = {}) {
    meshes.forEach((m) => { m.userData.del = id; });
    deli.push({ id, ime, opis, barva, meshes, tocke, tocka: tocke.prerez || tocke.pot || tocke.vrh, ...dodatno });
  }
  const sr = mvT.rez.filter((m) => m.c === 0), mSr = sr[Math.floor(sr.length * 0.48)], mSp = mvT.spredaj.filter((m) => m.c === 0).reduce((a, b) => (b.p.z > a.p.z ? b : a));
  const celaSpr = V(0, 0, 0); { const p = naObodu(POST[Math.round(POL / 2)], apotema(13), V()); p.y = 13; celaSpr.copy(zvij(p)); }
  const sosSpr = V(); { const p = naObodu(POST[Math.round(POL / 2)], apotema(13), V()); p.y = 13; p.x -= S; sosSpr.copy(zvij(p)); }
  const najblizji = (T) => T.reduce((a, b) => (b.z > a.z ? b : a));
  del("mikrovili", "Mikrovili (krtačasti obrobek)", `Prstasti izrastki, dolgi okoli 1 µm in debeli 0,1 µm; površino celice povečajo več kot 20-krat, zato hitreje vsrka hranila. V resnici jih je na celici 2000 do 3600, tu je narisanih ${Math.round(nMv / 10) * 10}${hi ? "" : " in so debelejši"}.`, "#b4a8ff", [mvRez, mvBliz, mvZadaj, mvDaljni, mvSpredaj, ...vrh.mv], { prerez: L(mSr.p.x + MVR * 0.8, mSr.p.y + 0.8, 0), cela: L(mSp.p.x, mSp.p.y + 0.8, mSp.p.z + MVR), vrh: Q(vrh.xM(3), vrh.h - 0.002, -0.005) });
  del("glikokaliks", "Glikokaliks", "Sladkorne verige na konicah mikrovilov. V tej plasti sedijo encimi, ki hrano razgradijo do konca, na primer laktaza in saharaza.", BC.glikokaliks, [glik, glikS, vrh.gl], { prerez: L(mSr.p.x, mSr.p.y + MVH + 0.1, 0), cela: L(mSp.p.x, mSp.p.y + MVH + 0.1, mSp.p.z), vrh: Q(...vrh.gk[15].getPoint(0.6).toArray()) });
  del("aktin-mikrovilov", "Aktinska vlakna mikrovilov", "V vsakem mikrovilu je snop 20 do 30 aktinskih vlaken, ki ga drži pokonci; njegova koreninica sega v terminalno mrežo.", BC.aktin, [jedraMv, korenine, vrh.niti], { prerez: L(mSr.p.x, mSr.p.y - 0.3, 0.02), vrh: Q(vrh.xM(3), -vrh.KO + 0.02, 0.006) });
  del("terminalna-mreza", "Terminalna mreža", "Gosta mreža vlaken (aktin, miozin, spektrin, keratin) v zgornjem mikrometru celice; vanjo so zasidrane koreninice mikrovilov, organelov pa v njej ni.", "#ffd98a", [termMreza, vrh.tm], { prerez: Lp(najblizji(tmK.map((k) => k.getPoint(0.5)))), vrh: Q(...vrh.prec[hi ? 10 : 6].getPoint(0.5).toArray()) });
  del("membrana", "Celična membrana", "Dvosloj maščob z beljakovinami. Na vrhu je nagubana v mikrovile, ob straneh pa se valovito prepleta z membranama sosed, da se celice ne razmaknejo. Debelina je na prerezu cele celice povečana.", BC.dvosloj, [mem, memRob, memSpredaj, vrh.memM], { prerez: Lp(zvij(V(-(apotema(13) - D / 2), 13, 0))), cela: Lp(celaSpr), vrh: Q(vrh.val(-0.85) + 0.016, -0.85, 0.003) }, { ovoj: false });
  del("citoplazma", "Citoplazma", "Želatinasta notranjost celice z organeli. Snovi, ki jih celica vsrka, potujejo skoznjo od vrha proti dnu.", "#4a3d9a", [cit, zrnca, vrh.citM], { prerez: Lp(stena(0.5, 12.6, D)), vrh: Q(-0.99, -0.99, 0) }, { ovoj: false });
  del("jedro", "Jedro", "Ovalno jedro z dvojno ovojnico in porami leži v spodnji polovici celice; v njem je DNK (temnejše grudice so zgoščen kromatin).", BC.jedro, [jPlo, jedro, jOvoj], { prerez: L(J.x - 1.2, J.y - 0.6, 0.03) });
  del("jedrce", "Jedrce", "Gosto območje v jedru, kjer nastajajo deli ribosomov.", BC.jedrce, [jedrce], { prerez: L(J.x + jcL.x, J.y + jcL.y, 0.37) });
  del("mitohondrij", "Mitohondriji", "Imajo dvojno membrano; notranja je nagubana v kriste. Pridobivajo ATP za črpanje hranil skozi membrano. Zavzemajo okoli 13 % citoplazme, zato jih je v resnici več, kot jih je narisanih.", BC.mitohondrij, [mitRez, mitCel], { prerez: L(mitP[2].p.x, mitP[2].p.y, 0.02) });
  del("zrnati-er", "Zrnati endoplazemski retikulum", "Sploščeni membranski mešički z ribosomi; v njem nastajajo beljakovine, na primer encimi in prenašalci na mikrovilih.", BC.zer, [zer], { prerez: L(1.35 + 0.12 * Math.sin(3.5), 13.4, -0.24) });
  del("ribosomi", "Ribosomi", "Drobna zrnca, ki sestavljajo beljakovine; mnogo jih sedi na zrnatem ER, druga so prosta. Tu so nekajkrat povečana.", BC.ribosomi, [ribosomi], { prerez: Lp(najblizji(ribT)) });
  del("gladki-er", "Gladki endoplazemski retikulum", "Mreža cevk brez ribosomov pod vrhom celice; v enterocitu iz vsrkanih maščobnih kislin znova sestavi maščobe, ki jih celica pošlje v limfo.", BC.ger, [gladki], { prerez: Lp(najblizji(vGer)) });
  del("golgi", "Golgijev aparat", "Sklad ukrivljenih cistern nad jedrom; beljakovine in maščobe dodela, zapakira v mešičke in jih pošlje proti pravi strani celice.", BC.golgi, [golgi], { prerez: L(GC.x, GC.y + 0.23 * 4 + 0.51, GC.z + 0.82 * 1.12) });
  del("lizosomi", "Lizosomi", "Mešički z encimi, ki razgradijo odslužene dele celice.", BC.lizosom, [lizosomi], { prerez: Lp(najblizji(lizP.map((x) => x.p)).clone().add(V(0, 0, 0.25))) });
  del("tesni-stiki", "Tesni stiki", "Prvi stik od vrha: beljakovinske niti zlepijo sosednji membrani, da snovi iz črevesa ne zdrsnejo med celicama. Hranila morajo zato skozi celico.", "#1fd6a8", [tesni, tesRez, vrh.te], { prerez: Lp(tesR[7].p.clone().add(V(0.03, 0, 0.03))), vrh: Q(0.012, vrh.kY(2), 0.01) }, { ovoj: false });
  del("pasasti-stik", "Pasasti stik", "Drugi stik od vrha: kadherini povežejo celici okoli in okoli, na notranji strani jih obkroža pas aktinskih vlaken.", BC.aktin, [pasasti, pasRez, ...vrh.pas], { prerez: Lp(pasR[0].p.clone().add(V(0, 0, 0.03))), vrh: Q(0.032, (vrh.PS[0] + vrh.PS[1]) / 2, 0.006) }, { ovoj: false });
  del("dezmosomi", "Dezmosomi", "Tretji stik od vrha, posamezni so tudi nižje: kot zakovice s keratinskimi nitmi povežejo sosednji celici, da se tkivo ne raztrga.", "#e0408a", [dezmosomi, dezRez, vrh.de], { prerez: Lp(dezP[13].p), vrh: Q(vrh.val(vrh.sr) + 0.034, vrh.sr, 0.008) }, { ovoj: false });
  del("keratin", "Keratinske niti", "Vmesni filamenti, ki tečejo od dezmosoma do dezmosoma in celici dajejo trdnost.", "#ea9cff", [keratin, vrh.kr], { prerez: Lp(kerK[52].getPoint(0.5)), vrh: Q(...vrh.ker[3].getPoint(0.1).toArray()) }, { ovoj: false });
  del("presledkovni-stiki", "Presledkovni stiki", "Zaplate kanalčkov, skozi katere ioni in majhne molekule prehajajo naravnost v sosednjo celico. Kanalčki so močno povečani.", "#5fe0ff", [presledkovni], { prerez: Lp(preP[Math.floor(preP.length * 0.58)].p) });
  del("medcelicni-prostor", "Medcelični prostor", "Ozka reža med stranskima membranama, v resnici široka le okoli 0,02 µm. Proti dnu se razširi; vanjo črpalke potiskajo natrijeve ione, za njimi pride voda.", "#9fdcf5", [prostor, vrh.prT], { prerez: Lp(naRezi(8, 1)), vrh: Q(vrh.val(-0.86), -0.86, 0) });
  del("hemidezmosomi", "Hemidezmosomi", "Sidrišča na dnu celice, ki jo pripnejo na bazalno lamino. V črevesu so preprostejši kot v koži (tip II).", "#c9368c", [hemi], { prerez: Lp(hemR[2].p.clone().add(V(0, 0.03, 0.02))) });
  del("bazalna-membrana", "Bazalna membrana", "Tanka plast prepletenih beljakovin (kolagen IV, laminin) pod epitelijem, na kateri celice stojijo. Debelina je nekajkrat povečana.", "#2f9a88", [lamina, zrcalo[0]], { prerez: L(-1, (YL0 + YL1) / 2, 0), cela: Lp(tlorisS[Math.round(NF / 2)].clone().multiply(V(1, 1, -1)).setY(YL1 + 0.05)) });
  del("vezivo", "Vezivo sluznice", "Rahlo vezivo pod epitelijem s kolagenskimi vlakni, žilami in celicami imunskega sistema (te niso narisane).", "#c99a8c", [vezivo, vezLice, kolagen, zrcalo[1]], { prerez: L(-5, YV + 0.35, 0), cela: Lp(tlorisS[Math.round(NF / 2)].clone().multiply(V(1, 1, -1)).multiplyScalar(sirina(-4)).setY(-4)) });
  del("kapilara", "Kapilara z okenci", "Tanka žila tik pod epitelijem. Njena stena ima na strani proti epiteliju drobna okenca, skozi katera hranila hitro pridejo v kri, ta pa jih odnese v jetra. Okenca so povečana.", endo, [kapZid, kapNot, kapRob, okenca, endJ, zrcalo[2], zrcalo[3], zrcalo[4]], { prerez: L(1.5, KC - 1, -Math.sqrt(KN * KN - 1)), cela: L(-KX, KC + (KR + KN) / 2, 0) }, { ovoj: false });
  del("krvnicke", "Rdeče krvničke", "V kapilari se upognejo, ker je ta ožja od njih. Prinašajo kisik, ki ga mitohondriji potrebujejo za nastanek ATP.", BC.hemoglobin, [krvnicke], { prerez: L(krvP[1].p.x + 0.9, KC, 0) });
  del("sosednje-celice", "Sosednje celice", "Enake šestkotne celice, dve sta prerezani (jedro, mitohondriji, Golgijev aparat), dve celi. Skupaj tvorijo enoslojni visokoprizmatski (valjasti) epitelij.", "#d98aa0", [sosZadaj, sosSpredaj, sosRez, sosRob, sosMit], { prerez: L(-S - 1.2, 10.6, 0), cela: Lp(sosSpr) }, { ovoj: false });
  del("sglt1", "Prenašalec SGLT1", "Leži v membrani mikrovilov. Glukozo potegne v celico skupaj z dvema natrijevima ionoma, ki tečeta tja, kjer jih je manj.", "#2ee6c8", [sglt], { pot: Lp(naMv[1].clone().add(V(MVR, 0, 0.18))) });
  del("glut2", "Prenašalec GLUT2", "Leži v membrani na dnu in ob straneh celice. Skozenj glukoza brez porabe energije izstopi proti krvi, kjer je je manj.", "#ffe066", [glut], { pot: Lp(glt[1].p.clone().add(V(0.28, 0, 0.17))) });
  del("na-k-crpalka", "Natrij-kalijeva črpalka", "Na stranski in spodnji membrani. Z energijo iz ATP potisne 3 natrijeve ione ven in 2 kalijeva noter; tako v celici ostane malo natrija in SGLT1 lahko deluje.", "#ff5d73", [crpalke], { pot: Lp(crp[1].p.clone().add(V(0, 0, 0.13))) });
  del("glukoza", "Glukoza", "Iz črevesa skozi SGLT1 v celico, čez citoplazmo in skozi GLUT2 v vezivo in kapilaro.", "#dfe8ff", [gluM, poti[0]], { pot: Lp(potG[1].getPointAt(4 / N_G + 0.012)) });
  del("natrij", "Natrijevi ioni (Na⁺)", "Po dva vstopita z vsako glukozo; črpalka jih sproti potisne v medcelični prostor.", NAT, [natM, poti[1]], { pot: Lp(potN[1].getPointAt(4 / N_G + 0.018)) });
  del("kalij", "Kalijevi ioni (K⁺)", "Črpalka jih prinaša v celico; skozi kanalčke spet uhajajo ven.", KAL, [kalM, poti[2]], { pot: Lp(potK[1].getPointAt(2 / 3 + 0.024)) });

  // ---------- nadzor ----------
  let prikaz = "prerez", potVid = false;
  function osvezi() {
    svet.visible = prikaz !== "vrh"; vrh.g.visible = prikaz === "vrh"; prerezi.visible = prikaz === "prerez"; cele.visible = prikaz === "cela"; pot.visible = potVid && prikaz === "prerez";
    for (const d of deli) d.tocka = (d.tocke[prikaz === "prerez" ? (d.tocke.prerez ? "prerez" : "pot") : prikaz] || d.tocke.prerez || d.tocke.pot || d.tocke.vrh).map((x) => Math.round(x * 1000) / 1000);
  }
  const viden = (m) => { for (let x = m; x && x !== group; x = x.parent) if (!x.visible) return false; return true; };
  const nadzor = [
    { tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Cele celice"], ["vrh", "Vrh od blizu"]], vrednost: "prerez", ob: (v) => { prikaz = v; osvezi(); } },
    { tip: "stikalo", id: "pot", oznaka: "Pot glukoze", vrednost: false, vidno: () => prikaz === "prerez", ob: (v) => { potVid = !!v; osvezi(); } },
  ];
  osvezi();
  const zac = ctx.zacetek || {};
  for (const n of nadzor) if (zac[n.id] !== undefined) { n.vrednost = zac[n.id]; n.ob(zac[n.id]); }

  kit.poliraj(group, deli, {
    membrana: { tex: "fino", rf: 5, k: 0.35, cc: 0.35, ccr: 0.4 }, "sosednje-celice": { tex: "fino", rf: 5, k: 0.3, b: 0.12, cc: 0.35, ccr: 0.4 },
    citoplazma: { tex: "fino", rf: 5, k: 0.3, b: 0.18 },
    jedro: { tex: "zrna", rf: 5, k: 0.3, b: 0.14 }, jedrce: { tex: "zrna", rf: 8, k: 1, b: 0.25 },
    mitohondrij: { tex: "gube", rf: 6, k: 0.4, b: 0.14 }, ribosomi: { tex: null }, "zrnati-er": { tex: "fino", rf: 7, k: 0.6 },
    mikrovili: { tex: null }, glikokaliks: { tex: null }, "aktin-mikrovilov": { tex: null }, "gladki-er": { tex: "fino", rf: 7, k: 0.6 }, golgi: { tex: "fino", rf: 7, k: 0.7 },
    lizosomi: { tex: "zrna", rf: 7, k: 0.9, b: 0.22 }, "tesni-stiki": { tex: null }, "pasasti-stik": { tex: null }, dezmosomi: { tex: null }, "presledkovni-stiki": { tex: null }, hemidezmosomi: { tex: null }, "medcelicni-prostor": { tex: null },
    "bazalna-membrana": { tex: "vlakna", rf: 3, k: 0.5, b: 0.2, cc: 0.2, ccr: 0.5 }, vezivo: { tex: "fino", rf: 2.5, k: 0.5, b: 0.14 }, kapilara: { tex: "fino", rf: 5, k: 0.5 }, krvnicke: { tex: null },
    sglt1: { tex: null }, glut2: { tex: null }, "na-k-crpalka": { tex: null }, glukoza: { tex: null }, natrij: { tex: null }, kalij: { tex: null },
  });
  nadzor.push(kit.barveUcbenika(deli, { mikrovili: "#e8809a", "aktin-mikrovilov": "#c0504a", "terminalna-mreza": "#c08a4a", "tesni-stiki": "#2fb89a", "pasasti-stik": "#e0a040", dezmosomi: "#b5507f",
    keratin: "#c49ad8", "bazalna-membrana": "#8fb0a8", "sosednje-celice": "#f0c8b0", hemidezmosomi: "#a03a6c", "presledkovni-stiki": "#35c4dc", "medcelicni-prostor": "#bfe6f5", vezivo: "#f0e0c8", kapilara: "#f0b0b0", krvnicke: "#d03a3a" }));

  group.userData.preizkus = { MER, SRED, H, S, D, MVH, MVA, reza, fCel, stena, vJedru, J, JA, JB, GC, NG, mvT, mitP, mitC, MR, ML, lizP, vGer, gerK, voz, ribT, dezP, preP, hemP, hemR, Y_TES, Y_PAS, Y_DEZ, KOR, KC, KR, KN, okP, krvP, crp, glt, naMv, potG, potN, potK, N_G, vrh, VRSTA, CELICE, steber,
    mreze: { gluM, natM, kalM, zer, gladki, golgi, mitCel, mitRez, lizosomi, ribosomi, jedro, keratin, tesni, pasasti, dezmosomi, presledkovni, termMreza, korenine, cit, mem, sosZadaj, sglt, glut, crpalke }, prosto };

  let cas = 0;
  return {
    group,
    get deli() { return deli.filter((d) => d.meshes.some(viden)); },
    nadzor,
    oder: "celica",
    // tesnejši kader kot enotska krogla; v ozkem (pokončnem) odru odloča širina treh celic
    okvir: ({ pokoncno } = {}) => ({ sredisce: [0, pokoncno ? 0.12 : 0, 0], polmer: prikaz === "prerez" ? (pokoncno ? 0.82 : 0.85) : pokoncno ? 0.92 : 1 }),
    pogled: () => (prikaz === "cela" ? [-0.3, 0.5, 0.81] : prikaz === "vrh" ? [-0.2, 0.22, 0.95] : [-0.3, 0.27, 0.91]),
    get merilo() { return prikaz === "vrh" ? { m: 2e-6 / vrh.s, oznaka: "4,2 µm" } : info.merilo; },
    povzetek: () => "", // pregledovalnik ob njem po vsaki spremembi osveži merilo
    korak(t, dt) {
      if (!gib) return false;
      group.rotation.y = Math.sin(t * 0.15) * 0.04;
      if (pot.visible) { cas += dt || 0; premakni(0.4 + cas); }
    },
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); });
      odpad.forEach((m) => m.dispose());
    },
  };
}
