// Čašasta celica v epiteliju tankega črevesa: teka, polna zrnc sluzi, Golgijev aparat v obliki skodelice, jedro v ozkem
// dnu, okoli nje enterociti, pod njo bazalna membrana in vezivo, nad njo sluz. Pogodba graditelja: docs/3d.md.
//
// Mere in viri (vse v µm; y = 0 je dno celic, z = 0 ravnina prereza, os celice je y):
// - zrnca sluzi ≈ 1 µm, Golgijev aparat je skodelica iz 7 cistern okoli dna teke, na vrhu celice kratki mikrovili
//   (Mironov idr. 2025, Cells 14:1185); jedro in zrnati ER pod teko, teko obdaja mreža vmesnih filamentov;
// - enterocit: višina 20–25, mikrovili dolgi 0,5–2 in debeli 0,1 (histologija; Helander in Fändriks 2014);
// - bazalna lamina 0,05–0,075 (J Clin Invest 1990), reža med celicami ≈ 0,02 (Farquhar in Palade 1963): obe sta povečani;
// - sluz tankega črevesa 100–500, ni prilepljena; mucin ob izločanju nabrekne 100- do 1000-krat po prostornini.
import { videzCelic, BARVE as BC } from "../../celice-videz.js";
import { orodjaCasaste } from "./casasta-orodja.js";
import { zrncaSluzi } from "./casasta-zrnca.js";
import { izlocanje } from "./casasta-izlocanje.js";

export const info = {
  id: "celica-casasta",
  naslov: "Čašasta celica",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Celica v obliki čaše med valjastimi celicami črevesnega epitelija. Zgornji razširjeni del (teka) je poln zrnc sluzi, jedro je stisnjeno v ozkem dnu. Sluz prekrije in varuje površino črevesa. Plast sluzi je v resnici debela več sto mikrometrov, tu so narisani le spodnji 4 µm. Membrane, bazalna membrana, ribosomi in reže med celicami so zaradi vidnosti povečani, mikrovili pa redkejši.",
  poskusi: "Premakni drsnik »Izločanje zrnca« in opazuj, kaj se zgodi z membrano zrnca, ko se zlije s celično membrano.",
  merilo: { m: 38e-6, oznaka: "38 µm" },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka", gib = ctx.gibanje !== false, zacetek = ctx.zacetek || {};
  const group = new THREE.Group(), svet = new THREE.Group(), deli = [], odpad = [];
  group.add(svet);
  const kit = videzCelic(THREE, { hi, odpad }), { sum, fbm } = kit;
  const O = orodjaCasaste(THREE, hi), { V, mreza, zdruzi, trak, DVOSLOJ, DVOJNA } = O;
  let seme = 4711;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
  const gladko = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
  const lerp = (a, b, t) => a + (b - a) * t;
  const barva = (x) => new THREE.Color(x);
  function mat(b, o = {}) {
    const m = new THREE.MeshPhysicalMaterial(Object.assign({ color: b, roughness: 0.45, clearcoat: 0.6, clearcoatRoughness: 0.2, sheen: 0.35, sheenColor: barva(b).lerp(barva(0xffffff), 0.45).multiplyScalar(0.8), sheenRoughness: 0.45 }, o));
    odpad.push(m);
    return m;
  }
  const matBarv = (o = {}) => mat(0xffffff, Object.assign({ vertexColors: true }, o));
  const matRez = () => { const m = matBarv({ roughness: 0.5, clearcoat: 0.4, clearcoatRoughness: 0.3, sheen: 0.2 }); m.userData.rez = true; return m; };
  // Ravna ploskev prereza brez reliefa: ta računa odvode po zaslonskih točkah in ravno ploskev razbije v kvadratke. Zaradi oznake
  // cv jo poliraj izpusti, učbeniške barve pa jo še prebarvajo; barve zato poglobi »globlja« (ton 0 … 1; kot poliraj, a temneje, ker relief ploskev tudi zatemni).
  const ravna = (x) => { x.material.userData.cv = {}; return x; }, tonH = {};
  const globlja = (c, ton = 1) => { c.getHSL(tonH); return c.setHSL(tonH.h, Math.min(1, tonH.s * (1 + 0.2 * ton) + 0.03 * ton), tonH.l > 0.42 ? tonH.l - (tonH.l - 0.42) * 0.3 * ton : tonH.l).multiplyScalar(1 - 0.18 * ton); };
  const poglobi = (g, ton) => { const k = g.attributes.color, c = barva(0); for (let i = 0; i < k.count; i++) { globlja(c.fromBufferAttribute(k, i), ton); k.setXYZ(i, c.r, c.g, c.b); } return g; };
  const matRavna = () => matBarv({ roughness: 0.55, clearcoat: 0.22, clearcoatRoughness: 0.4, sheen: 0.08 });
  const dodaj = (g, m, kam = svet) => { const x = new THREE.Mesh(g, m); kam.add(x); return x; };
  const o3 = new THREE.Object3D();
  const primerki = (g, m, n, postavi) => { const x = new THREE.InstancedMesh(g, m, Math.max(1, n)); x.count = n; for (let i = 0; i < n; i++) { o3.position.set(0, 0, 0); o3.rotation.set(0, 0, 0); o3.scale.setScalar(1); postavi(o3, i); o3.updateMatrix(); x.setMatrixAt(i, o3.matrix); } x.computeBoundingSphere(); svet.add(x); return x; };
  const zrcali = (m, mm = m.material) => { const x = dodaj(m.geometry, mm); x.scale.z = -1; x.visible = false; return x; }; // sprednja polovica (cela celica)

  // ---------- oblika čaše: polmer po višini, skupna vsem plastem ----------
  const H = 21, TM = 0.13, GAP = 0.1, VRH = 0.25;
  const rG = (() => { const f = O.krivulja([[0, 1.62], [1.2, 1.6], [3, 1.76], [5, 2.1], [6.6, 2.5], [8.2, 3.12], [10, 3.78], [13, 4.25], [16, 4.18], [18.5, 3.7], [20.2, 3.08], [21, 2.8]]), T = Float64Array.from({ length: 1101 }, (_, i) => f(i / 50)); return (y) => { const k = Math.min(1099.999, Math.max(0, y * 50)), i = Math.floor(k); return T[i] + (T[i + 1] - T[i]) * (k - i); }; })();
  const naklon = (y) => 1 / Math.hypot(1, (rG(y + 0.05) - rG(y - 0.05)) / 0.1);
  const yVrh = (d) => H + VRH * (1 - (d / 2.8) ** 2);
  const valov = (() => { // rahla valovitost stene po kotu in višini (tabela, ker jo rabijo vse plasti in sosede)
    const NA = 120, NY = 88, D = H / (NY - 4), T = new Float64Array((NA + 1) * (NY + 1));
    for (let i = 0; i <= NA; i++) for (let j = 0; j <= NY; j++) { const f = (i % NA) / NA * Math.PI * 2; T[i * (NY + 1) + j] = 1 + 0.022 * sum(Math.cos(f) * 1.5 + 3, (j - 1) * D * 0.28, Math.sin(f) * 1.5); }
    return (f, y) => { let a = (f / (Math.PI * 2)) % 1; if (a < 0) a += 1; a *= NA; const b = Math.min(NY - 0.001, Math.max(0, y / D + 1)), i = Math.min(NA - 1, Math.floor(a)), j = Math.floor(b), u = a - i, w = b - j, k = i * (NY + 1) + j; return (T[k] * (1 - u) + T[k + NY + 1] * u) * (1 - w) + (T[k + 1] * (1 - u) + T[k + NY + 2] * u) * w; };
  })();
  // (polmer, višina, kot) → točka; stena je rahlo valovita, vrh vzbočijo zrnca pod membrano; φ = π in 2π ostaneta v z = 0
  function preslikaj(d, y, f) {
    const k = d * valov(f, y), x = k * Math.cos(f); let z = k * Math.sin(f);
    if (Math.abs(z) < 1e-6) z = 0;
    const w = y > H - 1.2 ? gladko(1.3, 1.9, d) * gladko(H - 1.2, H - 0.1, y) : 0;
    return V(x, w ? y + 0.1 * w * sum(x * 1.3 + 2, z * 1.3, 7) : y, z);
  }
  const DA = 1.75; // osrednji del vrha je gibljiv (izločanje)
  const profil = (() => { // od osi na dnu prek boka do gibljivega dela vrha: [polmer, y, nx, ny]
    const T = [[0, 0]], kb = 0.5, kt = 0.4, r0 = rG(0), r1 = rG(H - kt);
    for (let i = 1; i <= 8; i++) { const a = (i / 8) * Math.PI / 2; T.push([r0 - kb + kb * Math.sin(a), kb - kb * Math.cos(a)]); }
    for (let i = 1; i <= 90; i++) { const y = lerp(kb, H - kt, i / 90); T.push([rG(y), y]); }
    const ye = yVrh(r1 - kt);
    for (let i = 1; i <= 8; i++) { const a = (i / 8) * Math.PI / 2; T.push([r1 - kt + kt * Math.cos(a), H - kt + (ye - H + kt) * Math.sin(a)]); }
    for (let i = 1; i <= 6; i++) { const d = lerp(r1 - kt, DA, i / 6); T.push([d, yVrh(d)]); }
    const L = [0]; for (let i = 1; i < T.length; i++) L.push(L[i - 1] + Math.hypot(T[i][0] - T[i - 1][0], T[i][1] - T[i - 1][1]));
    const N = hi ? 130 : 42, P = []; let j = 1;
    for (let i = 0; i <= N; i++) { const s = (i / N) * L.at(-1); while (j < T.length - 1 && L[j] < s) j++; const t = (s - L[j - 1]) / (L[j] - L[j - 1]); P.push([lerp(T[j - 1][0], T[j][0], t), lerp(T[j - 1][1], T[j][1], t)]); }
    return P.map((p, i) => { const a = P[Math.max(0, i - 1)], b = P[Math.min(N, i + 1)], l = Math.hypot(b[0] - a[0], b[1] - a[1]); return [...p, (b[1] - a[1]) / l, -(b[0] - a[0]) / l]; });
  })();
  // debelina roba citoplazme pod membrano: okoli teke je plast z mrežo keratina
  const kCit = (y) => 0.15 + 0.17 * gladko(8, 11, y) * (1 - gladko(18.6, 20.2, y));
  const plast = (k) => (i, f) => { const [d, y, nx, ny] = profil[i], q = typeof k === "function" ? k(y) : k; return preslikaj(Math.max(0, d - nx * q), y - ny * q, f); };
  const NP = profil.length - 1, NF = hi ? 48 : 16, fi = (j, n = NF) => Math.PI * (1 + j / n);
  const osNazaj = (i, p) => V(p.x, p.y - 10, p.z);
  const Pz = plast(0), Pm = plast(TM), Pc = plast(kCit);
  const BM = 0xf0a0aa, PL_MEM = DVOSLOJ(0xe58aa0), CIT = 0x3d3182, CIT_REZ = barva(0x4a3a96);
  const memMat = mat(BM, { roughness: 0.5 });
  const mem = dodaj(mreza(NP, NF, (i, j) => Pz(i, fi(j)), { smer: osNazaj }), memMat);
  const cit = dodaj(mreza(NP, NF, (i, j) => Pc(i, fi(j)), { smer: (i, p) => osNazaj(i, p).negate(), barva: (p) => barva(0xffffff).multiplyScalar((0.7 + 0.3 * gladko(-3.5, -0.4, p.z)) * (1 + 0.14 * fbm(p.x, p.y, p.z))) }), mat(CIT, { vertexColors: true, roughness: 0.62, clearcoat: 0.25 }));
  const vRavnini = (P, f) => profil.map((_, i) => P(i, f));
  const memRez = dodaj(zdruzi([Math.PI, 2 * Math.PI].map((f) => trak(vRavnini(Pm, f), vRavnini(Pz, f), PL_MEM, { zam: 0.004 })), true), matRez());
  const citRez = ravna(dodaj(poglobi(zdruzi([Math.PI, 2 * Math.PI].map((f) => trak(vRavnini(Pc, f), vRavnini(Pm, f), [[0, 1, CIT_REZ]], { zam: 0.002 })), true)), matRavna()));

  // ---------- sosednji enterociti: levi in desni sta prerezana, dva cela sta zadaj; ovijejo se okoli teke ----------
  const kot = (s) => s * Math.PI / 180;
  const MEJE = [212, 271, 329].map(kot), meja = (k, y) => MEJE[k] + 0.03 * Math.sin(y * 0.45 + 2 * k);
  // zunanje ploskve: [smer, razdalja od osi]; meje: [indeks meje, na kateri strani je celica]
  const CELICE = [
    { sm: Math.PI, rez: true, meje: [[0, -1]], zun: [[180, 8.75], [226, 8.4]] },
    { sm: kot(241), rez: false, meje: [[0, 1], [1, -1]], zun: [[219, 8.7], [262, 8.65]] },
    { sm: kot(300), rez: false, meje: [[1, 1], [2, -1]], zun: [[280, 8.6], [321, 8.75]] },
    { sm: 2 * Math.PI, rez: true, meje: [[2, 1]], zun: [[360, 8.7], [314, 8.45]] },
  ].map((c) => ({ ...c, zun: c.zun.map(([a, d]) => [Math.cos(kot(a)), Math.sin(kot(a)), d]) }));
  const notranja = (f, y) => rG(y) * valov(f, y) + GAP;
  const sredisce = (c, y) => { const a = (notranja(c.sm, y) + 8.6) / 2, z = a * Math.sin(c.sm); return V(a * Math.cos(c.sm), y, c.rez ? 0 : z); };
  // razdalja od središča celice c do njenega roba v smeri (dx, dz): mehki minimum vseh mej (zaobljeni navpični robovi)
  function doRoba(c, C, y, dx, dz, brezZun = false) {
    const t = [];
    for (const [k, str] of c.meje) { const b = meja(k, y), nx = -Math.sin(b) * -str, nz = Math.cos(b) * -str, q = dx * nx + dz * nz; if (q > 1e-4) t.push((-(C.x * nx + C.z * nz) - GAP / 2) / q); }
    if (!brezZun) for (const [nx, nz, D] of c.zun) { const q = dx * nx + dz * nz; if (q > 1e-4) t.push((D - C.x * nx - C.z * nz) / q); }
    let f = c.sm; const b = C.x * dx + C.z * dz, cc = C.x * C.x + C.z * C.z;
    for (let n = 0; n < 3; n++) { const r = notranja(f, y), D = b * b - cc + r * r; if (b >= 0 || D <= 0) { f = null; break; } const s = -b - Math.sqrt(D); if (n === 2) t.push(s); f = Math.atan2(C.z + s * dz, C.x + s * dx); }
    const m = Math.min(...t); let s = 0;
    for (const x of t) s += Math.pow(m / x, 14);
    return m * Math.pow(s, -1 / 14);
  }
  // Vrstice stebra od sredine dna do sredine vrha: { y, k (delež polmera), s (umik zaobljenega roba) }.
  function vrsteStebra(y0, y1, kr, n, nk = hi ? 5 : 2) {
    const R = [{ y: y0, k: 0, s: kr }, { y: y0, k: 0.55, s: kr }];
    for (let i = 0; i <= nk; i++) { const a = (i / nk) * Math.PI / 2; R.push({ y: y0 + kr * (1 - Math.cos(a)), k: 1, s: kr * (1 - Math.sin(a)) }); }
    for (let i = 1; i < n; i++) R.push({ y: lerp(y0 + kr, y1 - kr, i / n), k: 1, s: 0 });
    for (let i = nk; i >= 0; i--) { const a = (i / nk) * Math.PI / 2; R.push({ y: y1 - kr * (1 - Math.cos(a)), k: 1, s: kr * (1 - Math.sin(a)) }); }
    R.push({ y: y1, k: 0.55, s: kr }, { y: y1, k: 0, s: kr });
    return R;
  }
  const KR = 0.32, VRS = vrsteStebra(0, H, KR, hi ? 40 : 16);
  const tockaCelice = (c, v, f, dodatek = 0) => { const C = sredisce(c, v.y), dx = Math.cos(f), dz = Math.abs(Math.sin(f)) < 1e-9 ? 0 : Math.sin(f), r = Math.max(0, doRoba(c, C, v.y, dx, dz) - v.s + dodatek) * v.k; return V(C.x + dx * r, v.y, C.z + dz * r); };
  const sosGeo = [], sosNot = [], sosRez = [], NS = hi ? 40 : 12;
  for (const c of CELICE) {
    const n = c.rez ? NS : hi ? 56 : 20, f = (i) => (c.rez ? Math.PI * (1 + i / n) : (i / n) * 2 * Math.PI);
    c.lupina = mreza(n, VRS.length - 1, (i, j) => tockaCelice(c, VRS[j], f(i)), { zaprt: !c.rez, smer: (i, p) => V().subVectors(p, sredisce(c, 10)).setY((p.y - 10.5) * 0.3) });
    sosGeo.push(c.lupina);
  }

  // ---------- notranjost prerezanih enterocitov: citoplazma je polna, organeli so prerezani v isti ravnini ----------
  const ZR = 0.55, CE = barva(0x54479c), AKT = barva(0xb98a5a);
  const jedroRez = [], sosRibosomi = [], zrnatost = [];
  // prerezano jedro: telo, kromatin (temnejši ob ovojnici), jedrce, dvojna ovojnica s porami
  function jedroV(c, R, { na, nb, nr, por, jedrce, gost }) {
    const t = O.prerezanoTelo(c, R, na, nb), svetel = barva(0xb58af8), temen = barva(BC.kromatin), jc = barva(BC.jedrce), q = barva();
    const krom = (p, s) => { q.copy(svetel).lerp(temen, Math.min(0.95, Math.max(0, gost + 0.9 * sum(p.x * 2.6, p.y * 2.6, 4 + c.x) + 0.65 * gladko(0.72, 0.95, s)))); if (jedrce) q.lerp(jc, 1 - gladko(jedrce[2] * 0.8, jedrce[2] * 1.15, Math.hypot(p.x - jedrce[0], p.y - jedrce[1]))); return q; };
    const pora = barva(0xf3e9ff);
    return { t, lupina: t.lupina(() => barva(BC.jedro)), krog: t.krog(nr, 1, krom, 0.002), ovoj: t.ovoj(0.13, DVOJNA(BC.ovojnica, 0xc9aefc), 0.007, (s) => { const k = (s * por) % 1; return k < 0.22 ? pora : null; }) };
  }
  // kratek membranski mešiček sosednje celice: krivulja v ravnini prereza, potegnjena v globino
  function trakVGlobino(T, deb, bz, pl) {
    const n = T.length, N = T.map((_, i) => { const a = T[Math.max(0, i - 1)], b = T[Math.min(n - 1, i + 1)]; return V(-(b.y - a.y), b.x - a.x, 0).normalize(); });
    const s = T.map((_, i) => deb * 0.5 * Math.sqrt(1 - Math.min(1, Math.abs((2 * i) / (n - 1) - 1)) ** 6)), A = T.map((p, i) => p.clone().addScaledVector(N[i], -s[i])), B = T.map((p, i) => p.clone().addScaledVector(N[i], s[i]));
    const L = [...A, ...B.slice().reverse()];
    return [mreza(L.length, 1, (i, j) => L[i].clone().setZ(j ? -ZR - 0.05 : 0), { zaprt: true, barva: () => barva(bz), smer: (i, p) => V().subVectors(p, T[(i % (2 * n)) < n ? i % (2 * n) : 2 * n - 1 - (i % (2 * n))]).setZ(0) }), trak(A, B, pl, { zam: 0.006 })];
  }
  const PL_ER = [[0, 0.26, barva(0x2438a8)], [0.36, 0.64, barva(0xaec0ff)], [0.74, 1, barva(0x2438a8)]], PL_GO = [[0, 0.26, barva(0xb06a08)], [0.36, 0.64, barva(0xffe9a8)], [0.74, 1, barva(0xb06a08)]];
  for (const c of CELICE) if (c.rez) {
    const sx = Math.sign(sredisce(c, 5).x), stran = [Math.PI, 2 * Math.PI].map((f) => VRS.map((v) => tockaCelice(c, v, f)));
    const zanka = [...stran[0], ...stran[1].slice(1, -1).reverse()]; // od sredine dna po levi do sredine vrha in po desni nazaj
    const nz = zanka.length, noter = zanka.map((p, i) => { const a = zanka[(i + nz - 1) % nz], b = zanka[(i + 1) % nz]; return p.clone().addScaledVector(V(b.y - a.y, -(b.x - a.x), 0).normalize(), TM); });
    sosRez.push(trak(noter, zanka, PL_MEM, { zaprt: true, zam: 0.004 }));
    const C0 = (y) => sredisce(c, y), odt = (p) => { const k = 1 + 0.16 * fbm(p.x * 0.8, p.y * 0.8, 3), w = gladko(H - 1.15, H - 0.75, p.y) * (0.75 + 0.35 * sum(p.x * 5, p.y * 3, 1)); return CE.clone().multiplyScalar(k).lerp(AKT, Math.max(0, w)); };
    sosNot.push(mreza(nz, 1, (i, j) => noter[i].clone().setZ(j ? -ZR : 0), { zaprt: true, barva: (p) => odt(p).multiplyScalar(0.8), smer: (i, p) => V().subVectors(C0(p.y), p).setZ(0).setY(p.y < 1 ? 1 : p.y > H - 1 ? -1 : 0) }));
    const nv = VRS.length - 1; // dno izreza: vrstice med levim in desnim robom
    sosNot.push(mreza(hi ? 24 : 7, nv, (i, j) => V().lerpVectors(noter[j], noter[j === 0 || j === nv ? j : nz - j], i / (hi ? 24 : 7)).setZ(-ZR), { barva: odt, smer: () => V(0, 0, 1) }));
    const xr = (y, u) => { const a = notranja(c.sm, y) + TM, b = 8.6 - TM; return sx * lerp(a, b, u); }; // u: 0 ob čaši, 1 zunaj
    const jy = sx < 0 ? 6.4 : 7.3, jc = V(xr(jy, 0.52), jy, 0), os = V(1.95, 3.1, 1.9);
    const j = jedroV(jc, (d) => (1 + 0.035 * sum(d.x * 2 + sx, d.y * 2, d.z * 2)) / Math.hypot(d.x / os.x, d.y / os.y, d.z / os.z), { na: hi ? 64 : 32, nb: hi ? 8 : 4, nr: hi ? 18 : 6, por: 21, jedrce: [jc.x + 0.5 * sx, jy + 0.8, 0.62], gost: 0.12 });
    sosNot.push(j.lupina, j.krog); jedroRez.push(j.ovoj);
    // mitohondriji: največ pod vrhom in ob dnu; [višina, prečna lega, nagib, polovica valja]
    const MI = [[1.0, 0.22, 0.1, 0.42], [1.35, 0.7, -0.25, 0.5], [2.35, 0.32, 0.5, 0.35], [2.6, 0.88, 1.2, 0.4], [12.0, 0.1, 1.45, 0.5], [13.6, 0.62, 1.5, 0.6], [13.4, 0.93, 1.7, 0.55], [15.2, 0.28, 1.4, 0.62], [15.8, 0.8, 1.6, 0.7], [17.4, 0.52, 1.5, 0.7], [17.6, 0.12, 1.75, 0.55], [18.4, 0.86, 1.5, 0.6], [19.1, 0.3, 1.35, 0.42], [10.4, 0.92, 1.4, 0.55]];
    for (const [y, u, k, h] of MI) sosNot.push(O.mitohondrij(V(xr(y, u), y + (sx > 0 ? 0.25 : 0), 0), sx * k + (rnd() - 0.5) * 0.3, h * 0.85, 0.25, hi));
    // Golgijev aparat nad jedrom in kratki mešički zrnatega ER z ribosomi
    const gy = jy + os.y + 0.55;
    for (let i = 0; i < 5; i++) { const T = [], w = 1.0 - 0.09 * Math.abs(i - 2); for (let k = 0; k <= 12; k++) { const t = k / 6 - 1; T.push(V(xr(gy + 0.6, 0.5) + w * t, gy + i * 0.2 + 0.3 * t * t, 0)); } const [a, b] = trakVGlobino(T, 0.1, BC.golgi, PL_GO); sosNot.push(a); sosRez.push(b); }
    for (const [y, u, dl, k] of [[3.2, 0.12, 1.5, 1.5], [4.4, 0.93, 1.7, 1.55], [9.9, 0.08, 1.4, 1.35], [14.6, 0.52, 0.9, 0.2], [14.95, 0.5, 1.0, 0.25], [11.9, 0.85, 0.8, 0.1], [12.25, 0.83, 0.9, 0.15], [7.6, 0.96, 1.6, 1.5]]) {
      const T = []; for (let q = 0; q <= 12; q++) { const t = (q / 6 - 1) * dl * 0.5; T.push(V(xr(y, u) + t * Math.cos(sx * k) - 0.06 * Math.sin(3 * t), y + t * Math.sin(sx * k) + 0.05 * Math.sin(4 * t), 0)); }
      const [a, b] = trakVGlobino(T, 0.09, BC.zer, PL_ER); sosNot.push(a); sosRez.push(b);
      for (let q = 1; q < 12; q++) { const n = V(-(T[q + 1].y - T[q - 1].y), T[q + 1].x - T[q - 1].x, 0).normalize(); for (const s of [-1, 1]) sosRibosomi.push(T[q].clone().addScaledVector(n, s * 0.085).setZ(-0.03 - 0.1 * (q % 3))); }
    }
    for (let q = 0; q < (hi ? 260 : 70); q++) { const y = 0.5 + rnd() * (H - 1.8), x = xr(y, 0.03 + 0.94 * rnd()); if (Math.hypot((x - jc.x) / 2.1, (y - jy) / 3.25) > 1) sosRibosomi.push(V(x, y, -ZR + 0.03)); }
    // drobna zrnatost citoplazme (prosti ribosomi v ozadju): enakomerno raztresena, brez reliefa
    for (let q = 1; q < (hi ? 1500 : 250); q++) { const y = 0.4 + ((q * 0.7548777) % 1) * (H - 1.7), x = xr(y, 0.02 + 0.96 * ((q * 0.5698403) % 1)); if (Math.hypot((x - jc.x) / 2.1, (y - jy) / 3.25) > 1) zrnatost.push(V(x, y, -ZR + 0.02)); }
  }
  const sosMat = mat(0xe6a2a6, { roughness: 0.5 });
  const sosedi = dodaj(zdruzi(sosGeo), sosMat);
  const sosNotranjost = ravna(dodaj(poglobi(zdruzi(sosNot, true)), matRavna()));
  const sosPlasti = dodaj(zdruzi([...sosRez, ...jedroRez], true), matRez());
  const sosPike = kit.pike(sosRibosomi, BC.ribosomi, 0.075, 0.4);
  const sosZrna = kit.pike(zrnatost, 0x3c2a9a, 0.075, 0.8);
  svet.add(sosPike, sosZrna);

  // ---------- mikrovili: gost krtačasti obrobek enterocitov, na čašasti celici le nekaj kratkih ob robu ----------
  const MVR = 0.062, MVL = 1.25, kM = hi ? 0.2 : 0.53, mvT = [], mvRez = [];
  const vCelici = (c, x, z, y, m) => { const C = sredisce(c, y), dx = x - C.x, dz = z - C.z, d = Math.hypot(dx, dz) || 1e-6; return d < doRoba(c, C, y, dx / d, dz / d) - m; };
  for (let i = 0; i * kM * 0.866 < 9.2; i++) for (let x = -9 + (i % 2) * kM * 0.5; x < 9; x += kM) {
    const z = i ? -i * kM * 0.866 + (rnd() - 0.5) * kM * 0.2 : 0, xx = x + (rnd() - 0.5) * kM * 0.2;
    if (!CELICE.some((c) => vCelici(c, xx, z, H - 0.05, KR * 0.75 + MVR))) continue;
    (i ? mvT : mvRez).push([xx, H - 0.03, z, MVL * (0.93 + 0.14 * rnd())]);
  }
  const nSosed = mvT.length, mvSpredaj = [];
  for (let i = 0, n = hi ? 30 : 13; i < n; i++) for (const sg of [-1, 1]) { // kratki mikrovili čašaste celice
    const f = Math.PI * (1.03 + 0.94 * ((i + rnd() * 0.6) / n)), d = 1.95 + 0.42 * rnd(), p = preslikaj(d, yVrh(d) - 0.04, f);
    (sg < 0 ? mvT : mvSpredaj).push([p.x, p.y, sg < 0 ? Math.min(p.z, -0.07) : Math.max(-p.z, 0.07), 0.42 + 0.2 * rnd()]);
  }
  const palcka = (rad, od, do_) => { // enotska palčka: valj z zaobljenim vrhom; kot od–do (polovica za ravnino prereza)
    const nr = hi ? 5 : 4, vr = [[1, 0], [0.92, 0.965], [0, 1]];
    return mreza(nr, vr.length - 1, (i, j) => { const a = lerp(od, do_, i / nr); return V(rad * vr[j][0] * Math.cos(a), vr[j][1], rad * vr[j][0] * Math.sin(a)); }, { zaprt: do_ - od > 6, smer: (i, p) => V(p.x, p.y > 0.96 ? 0.02 : 0, p.z) });
  };
  const mvMat = mat(0xd9a4c4, { roughness: 0.4, clearcoat: 0.7 }), Mr = hi ? 1 : 2;
  const postaviMv = (S) => (o, i) => { const [x, y, z, l] = S[i]; o.position.set(x, y, z); o.scale.set(1, l, 1); };
  const mv = primerki(palcka(MVR * Mr, 0, 2 * Math.PI), mvMat, mvT.length, postaviMv(mvT));
  const mvPol = primerki(palcka(MVR * Mr, Math.PI, 2 * Math.PI), mvMat, mvRez.length, postaviMv(mvRez));
  const mvCela = primerki(palcka(MVR, 0, 2 * Math.PI), mvMat, mvSpredaj.length, postaviMv(mvSpredaj)); mvCela.visible = false;
  // ploskev prereza mikrovila (membrana, citoplazma) in snop aktina s koreninico v terminalni mreži
  const mvPlo = primerki(trak([V(-MVR * Mr, 0), V(-MVR * Mr, 0.97)], [V(MVR * Mr, 0), V(MVR * Mr, 0.97)], [[0, 0.14, barva(0xa85a86)], [0.24, 0.76, barva(0x6a4aa0)], [0.86, 1, barva(0xa85a86)]]), matRez(), mvRez.length, postaviMv(mvRez));
  const aktinG = new THREE.CylinderGeometry(0.02 * Mr, 0.026 * Mr, 1, hi ? 5 : 4); aktinG.translate(0, 0.5, 0);
  const aktin = primerki(aktinG, mat(BC.aktin, { roughness: 0.3, emissive: barva(BC.aktin).multiplyScalar(0.4) }), mvRez.length, (o, i) => { const [x, y, , l] = mvRez[i]; o.position.set(x, y - 0.62, 0.012); o.scale.set(1, l + 0.5, 1); });

  // ---------- medcelični stiki: tesni stik tik pod vrhom, pod njim pasasti stik, nato dezmosomi ----------
  const TESNI = [H - 0.72, H - 0.34], PAS = [H - 1.2, H - 0.82], BT = 0x1fd6a8, BP = BC.aktin, BD = 0xe0408a;
  // pas okoli cele celice na njeni bočni površini (visok y0–y1), ki sega do sredine medceličnine
  function pas([y0, y1], rr) {
    const G = [], v = [[y0, -0.01], [y0 + 0.05, 0.047], [y1 - 0.05, 0.047], [y1, -0.01]];
    for (const c of CELICE) { const n = c.rez ? NS : hi ? 56 : 24, f = (i) => (c.rez ? Math.PI * (1 + i / n) : (i / n) * 2 * Math.PI); G.push(mreza(n, 3, (i, j) => tockaCelice(c, { y: v[j][0], k: 1, s: 0 }, f(i), v[j][1]), { zaprt: !c.rez, smer: (i, p) => V().subVectors(p, sredisce(c, p.y)).setY(0) })); }
    G.push(mreza(NF, 3, (i, j) => preslikaj(rG(v[j][0]) + v[j][1], v[j][0], fi(i)), { smer: (i, p) => V(p.x, 0, p.z) }));
    G.forEach((g) => { const n = g.attributes.position.count; g.setAttribute("color", new THREE.BufferAttribute(new Float32Array(3 * n).fill(1), 3)); });
    // na ploskvi prereza je med membranama izmenično vidna nit stika in medceličnina
    for (const f of [Math.PI, 2 * Math.PI]) {
      const s = Math.sign(Math.cos(f)), k = (y, u) => V(s * lerp(rG(y) * valov(f, y) - rr, notranja(f, y) + rr, u), y, 0.012), nv = 8, m0 = barva(0xffffff), m1 = barva(0xffffff).multiplyScalar(0.55);
      for (let j = 0; j < nv; j++) G.push(mreza(1, 1, (u, w) => k(lerp(y0, y1, (j + w) / nv), u), { barva: () => (j % 2 ? m1 : m0), smer: () => V(0, 0, 1) }));
    }
    return zdruzi(G, true);
  }
  const tesni = dodaj(pas(TESNI, 0.03), mat(BT, { vertexColors: true, roughness: 0.35, emissive: barva(0x0a4a3a) }));
  const pasasti = dodaj(pas(PAS, 0.1), mat(BP, { vertexColors: true, roughness: 0.4 }));
  const dezT = [];
  for (const [y, i] of [[19.0, 0], [17.1, 1], [14.6, 0], [12.2, 1], [9.3, 0], [6.6, 1], [3.6, 0]]) for (const f of [Math.PI, 2 * Math.PI]) { const yy = y + (f > 4 ? 0.5 * (i ? 1 : -1) : 0), s = Math.sign(Math.cos(f)); dezT.push({ p: V(s * (rG(yy) * valov(f, yy) + GAP / 2), yy, -0.17), n: V(s * naklon(yy), -s * naklon(yy) * (rG(yy + 0.05) - rG(yy - 0.05)) / 0.1, 0).normalize(), rez: true }); }
  for (const c of CELICE) for (let k = 0; k < (hi ? 24 : 6); k++) { // na zunanjih ploskvah, kjer so se držale sosede, ki jih tu ni
    const y = 2 + rnd() * (H - 4), f = c.sm + (rnd() - 0.5) * 2.2, C = sredisce(c, y), v = { y, k: 1, s: 0 }, p = tockaCelice(c, v, f), a = tockaCelice(c, v, f - 0.03), b = tockaCelice(c, v, f + 0.03);
    if (p.z > -0.35) continue;
    const n = V(b.z - a.z, 0, -(b.x - a.x)).normalize(); if (n.dot(V().subVectors(p, C)) < 0) n.negate();
    dezT.push({ p: p.addScaledVector(n, 0.02), n });
  }
  const dezG = (() => { const g = new THREE.CylinderGeometry(0.17, 0.17, 0.09, hi ? 12 : 6); return g; })();
  const dezmosomi = primerki(dezG, mat(BD, { roughness: 0.4 }), dezT.length, (o, i) => { o.position.copy(dezT[i].p); o.quaternion.setFromUnitVectors(V(0, 1, 0), dezT[i].n); });
  // plošče dezmosoma ob obeh membranah na ploskvi prereza
  const dezPl = dodaj(zdruzi(dezT.filter((t) => t.rez).map(({ p, n }) => { const t = V(-n.y, n.x, 0); return trak([-0.17, 0.17].map((k) => p.clone().addScaledVector(t, k).addScaledVector(n, -0.24)), [-0.17, 0.17].map((k) => p.clone().addScaledVector(t, k).addScaledVector(n, 0.24)), [[0, 0.2, barva(0x9c1f5c)], [0.24, 0.46, barva(0xf37ab0)], [0.48, 0.52, barva(0x7a1446)], [0.54, 0.76, barva(0xf37ab0)], [0.8, 1, barva(0x9c1f5c)]], { zam: 0.014 }); }), true), matBarv({ roughness: 0.45 }));

  // ---------- jedro: v ozkem dnu, pod teko sploščeno v trikotnik, gost kromatin ----------
  const J = V(0, 4.55, 0), oblJ = O.krivulja([[-52, 1.92], [-28, 1.4], [0, 1.16], [28, 1.4], [52, 1.92], [78, 1.5], [108, 1.14], [145, 1.3], [180, 1.72], [215, 1.3]]);
  const RJ = (d) => { const s = Math.hypot(d.x, d.z), a = Math.atan2(s, d.y) * 180 / Math.PI; return oblJ(a) * (1 + 0.03 * sum(d.x * 2 + 5, d.y * 2, d.z * 2)); };
  const jed = jedroV(J, RJ, { na: hi ? 90 : 44, nb: hi ? 16 : 7, nr: hi ? 22 : 8, por: 17, jedrce: null, gost: 0.42 });
  const jLup = dodaj(zdruzi([jed.lupina], [0xffffff]), mat(BC.jedro, { roughness: 0.4 }));
  const jKrog = ravna(dodaj(poglobi(jed.krog), matRavna()));
  const jOvoj = dodaj(jed.ovoj, matRez());
  const JC = V(0.35, 4.95, 0);
  const jcT = O.prerezanoTelo(JC, (d) => 0.34 * (1 + 0.1 * sum(d.x * 3, d.y * 3, d.z * 3)), hi ? 26 : 14, 3);
  const jedrce = ravna(dodaj(poglobi(zdruzi([jcT.krog(hi ? 5 : 2, 1, (p) => barva(0xffffff).multiplyScalar(0.8 + 0.5 * sum(p.x * 9, p.y * 9, 2)), 0.009)], true)), mat(BC.jedrce, { vertexColors: true, roughness: 0.55, clearcoat: 0.22, sheen: 0.08 })));

  // ---------- zrnati ER: pod jedrom, ob njem in med jedrom in Golgijevim aparatom ----------
  const dER = 0.1, erB = barva(BC.zer), erS = [], erRez = [], erG = [], nf = hi ? 18 : 5;
  const erMes = (C, ns, osno) => { const m = O.mesicek({ C, deb: () => dER, ns: hi ? ns : Math.ceil(ns / 2), nf, osno, barva: erB, plasti: PL_ER, preslikaj }); erG.push(m.g); erRez.push(...m.rez); erS.push({ C, m, osno }); };
  for (const [i, y] of [1.62, 1.92, 2.22].entries()) erMes((s, f) => { const R = rG(y) - 0.46 - 0.03 * i, d = s * R; return [d, y + 0.26 * (d / R) ** 4 - 0.1 * (1 - (d / R) ** 2) + 0.03 * Math.sin(3 * f + i * 2) * s]; }, 14, true);
  erMes((s, f) => { const y = lerp(2.75, 6.1, s); return [rG(y) - 0.37 - 0.02 * Math.sin(2 * f), y]; }, 16, false);
  erMes((s, f) => { const y = lerp(2.75, 4.35, s); return [rG(y) - 0.62 - 0.015 * Math.sin(2 * f + 1), y]; }, 10, false);
  for (const [i, y] of [6.45, 6.75, 7.05].entries()) erMes((s, f) => { const R = rG(y) - 0.42, d = s * R; return [d, y + 0.035 * d * d + 0.03 * Math.sin(3 * f + i) * s]; }, 16, true);
  erMes((s, f) => { const y = lerp(7.1, 8.35, s); return [rG(y) - 0.44 - 0.02 * Math.sin(3 * f), y]; }, 8, false);
  const zer = dodaj(zdruzi(erG), mat(0x3550d8, { roughness: 0.38, clearcoat: 0.35, sheen: 0 })), zerRez = dodaj(zdruzi(erRez, true), matRez());
  const ribT = [];
  for (let i = 0; ribT.length < (hi ? 900 : 160) && i < 9000; i++) { // na obeh ploskvah mešičkov, gosteje blizu prereza
    const e = erS[i % erS.length], q = rnd() ** 2.2 * 0.5, f = Math.PI * (1 + (i % 2 ? q : 1 - q)), s = e.osno ? 0.06 + 0.86 * Math.sqrt(rnd()) : 0.08 + 0.84 * rnd();
    const p = e.m.naPovrsini(s, f, rnd() < 0.5 ? 1 : -1, 0.022); p.z = Math.min(p.z, -0.03); if (p.z > -ZR) ribT.push(p); // globlje jih prekrije citoplazma
  }
  const rib = primerki(new THREE.OctahedronGeometry(0.048, 0), mat(BC.ribosomi, { roughness: 0.3, emissive: barva(BC.ribosomi).multiplyScalar(0.22) }), ribT.length, (o, i) => { o.position.copy(ribT[i]); o.rotation.set(rnd() * 3, rnd() * 3, 0); o.scale.setScalar(0.85 + rnd() * 0.3); });

  // ---------- Golgijev aparat: skodelica iz 7 cistern okoli dna teke; trans stran gleda proti zrncem ----------
  const YG = 10.35, NG = 7, golA = (k) => 2.5 + 0.14 * k, golBk = (k) => 1.9 + 0.14 * k, golG = [], golRez = [];
  for (let k = 0; k < NG; k++) {
    const m = O.mesicek({ C: (s, f) => { const a = lerp(-Math.PI / 2, 0.02 + 0.02 * k + 0.09 * sum(Math.cos(f) * 2 + k * 3, Math.sin(f) * 2, k), s); return [Math.max(0, golA(k) * Math.cos(a)), YG + golBk(k) * Math.sin(a)]; }, deb: (s) => 0.075 + 0.05 * gladko(0.8, 0.95, s), ns: hi ? 22 : 7, nf: hi ? 24 : 6, osno: true, barva: barva(k % 2 ? BC.golgiSvetel : BC.golgi), plasti: PL_GO, preslikaj });
    golG.push(m.g); golRez.push(...m.rez);
  }
  const mesT = []; // prenašalni mešički med ER in cis stranjo ter na robovih cistern
  for (let t = 0; t < 4000 && mesT.length < (hi ? 60 : 24); t++) {
    const f = Math.PI * (1 + rnd()), rob = mesT.length % 3 === 0, d = rob ? 2.6 + rnd() * 0.75 : Math.sqrt(rnd()) * 2.5, y = rob ? 10.92 + rnd() * 0.2 : 7.32 + rnd() * 1.1, p = preslikaj(d, y, f); p.z = -0.07 - 0.4 * rnd();
    const dz = Math.hypot(p.x, p.z), e = Math.hypot(dz / golA(NG - 1), (y - YG) / golBk(NG - 1));
    if ((rob ? false : e < 1.06 || y < 7.22 + 0.035 * dz * dz) || mesT.some((q) => q.distanceTo(p) < 0.15)) continue;
    mesT.push(p);
  }
  for (const p of mesT) { const g = new THREE.SphereGeometry(0.06, hi ? 9 : 6, hi ? 7 : 4); g.translate(p.x, p.y, p.z); const n = g.attributes.position.count, c = barva(BC.golgiSvetel); g.setAttribute("color", new THREE.BufferAttribute(Float32Array.from({ length: 3 * n }, (_, i) => [c.r, c.g, c.b][i % 3]), 3)); golG.push(g); }
  const golgi = dodaj(zdruzi(golG, true), matBarv({ roughness: 0.4 })), golgiRez = dodaj(zdruzi(golRez, true), matRez());

  // citoplazma v dnu celice je polna kot pri sosedah: dno izreza za prerezanimi organeli, do Golgijevega aparata in teke
  const YD = 10.95, zGolgi = (y) => { const k = NG - 1, q = (y - YG) / golBk(k); return q < -1 ? 0 : golA(k) * Math.sqrt(1 - Math.min(0, q) ** 2) - 0.03; };
  const citDno = ravna(dodaj(poglobi(zdruzi([-1, 1].map((sg) => mreza(hi ? 10 : 4, hi ? 44 : 18, (i, j) => {
    const y = lerp(0.12, YD, j / (hi ? 44 : 18)), f = sg < 0 ? Math.PI : 2 * Math.PI, zun = (rG(y) - (y < 0.5 ? 0.5 - Math.sqrt(0.25 - (0.5 - y) ** 2) : 0) - kCit(y) / naklon(y)) * valov(f, y) + 0.02, not = Math.min(zun, zGolgi(y) * valov(f, y));
    return V(sg * lerp(not, zun, i / (hi ? 10 : 4)), y, -ZR);
  }, { smer: () => V(0, 0, 1), barva: (p) => CE.clone().multiplyScalar(0.8 + 0.14 * fbm(p.x * 0.9, p.y * 0.9, 6)) })), true)), matRavna()));

  // ---------- mitohondriji: malo, ob dnu in ob Golgijevem aparatu ----------
  const MITO = [[-0.55, 0.78, 0.12, 0.42], [0.72, 1.05, -0.35, 0.3], [-2.02, 7.72, -0.85, 0.27], [2.05, 7.75, 0.85, 0.27]];
  const mitG = MITO.map(([x, y, k, h]) => O.mitohondrij(V(x, y, 0), k, h, 0.21, hi));
  const mit = dodaj(zdruzi(mitG, true), matBarv({ roughness: 0.38 }));

  // ---------- teka: zrnca sluzi, tesno zložena in ob stikih sploščena ----------
  const R0 = 0.5, zr = zrncaSluzi(THREE, O), KW = (y) => 0.44 - 0.14 * gladko(19.2, 20.4, y); // KW: od membrane do zrnc (membrana, rob citoplazme, keratin)
  const vCasi = (d, y) => { // razdalja do notranje ploskve Golgijeve skodelice (znotraj > 0)
    const a = golA(0) - 0.09, b = golBk(0) - 0.09;
    return y > YG ? a - d : (1 - Math.hypot(d / a, (y - YG) / b)) * b;
  };
  const rob = (p) => { const d = Math.hypot(p.x, p.z) / valov(Math.atan2(p.z, p.x), p.y), stena = (rG(p.y) - KW(p.y) - d) * naklon(p.y), vrh = yVrh(d) - TM - 0.13 - p.y; return Math.min(stena, vrh, Math.max(p.y - 11.12, vCasi(d, p.y))); };
  const izl = izlocanje(THREE, O, { R0, yVrh, DA, TM, preslikaj, plasti: PL_MEM, hi });
  const ovire = [{ p: V(0, yVrh(0) - 0.66, 0), r: 0.72 }, { p: V(0, yVrh(0) - 0.98, 0), r: 0.55 }];
  const Z = zr.zlozi({ rnd, rob, skatla: [4, 8.7, H, 3.6], n: 380, delezReza: 0.1, ovire });
  const kosi = zr.oblike(Z, { rob, ovire, hi, sum, rnd });
  const mlado = (a) => a.p.y < 10.6; // ob Golgijevem aparatu so nezrela zrnca, svetlejša in rahlejša
  const zmat = () => matBarv({ roughness: 0.24, clearcoat: 0.9, clearcoatRoughness: 0.08 });
  const [zrnca, nezrela] = [(a) => !mlado(a), mlado].map((f) => dodaj(zdruzi(kosi.filter((k) => f(k.a)).map((k) => k.g), true), zmat()));
  nezrela.material.color.set(0xffffff).multiplyScalar(1.35);
  const [zrncaRez, nezrelaRez] = [(a) => !mlado(a), mlado].map((f) => { const G = kosi.filter((k) => f(k.a) && k.rez).flatMap((k) => k.rez); return G.length ? ravna(dodaj(poglobi(zdruzi(G, true), 0.8), matRavna())) : null; });

  // ---------- košara iz keratina: poldnevniki in obroči v robu citoplazme okoli teke ----------
  const kerK = [], kerD = (y) => rG(y) - kCit(y) / naklon(y) - 0.045;
  for (let i = 0, n = hi ? 17 : 11; i < n; i++) { const f0 = Math.PI * (1.012 + 0.976 * (i / (n - 1))), pts = []; for (let j = 0; j <= 14; j++) { const y = lerp(10.9, 19.4, j / 14); pts.push(preslikaj(kerD(y), y, Math.min(1.988 * Math.PI, Math.max(1.012 * Math.PI, f0 + 0.05 * Math.sin(j * 1.1 + i * 2))))); } kerK.push(new THREE.CatmullRomCurve3(pts)); }
  for (let j = 0, n = hi ? 11 : 7; j < n; j++) { const y0 = lerp(11.2, 19.2, j / (n - 1)), pts = []; for (let i = 0; i <= 22; i++) { const f = Math.PI * (1.012 + 0.976 * (i / 22)), y = y0 + 0.16 * Math.sin(i * 0.9 + j * 2); pts.push(preslikaj(kerD(y) - 0.02, y, f)); } kerK.push(new THREE.CatmullRomCurve3(pts)); }
  const keratin = kit.vlakna(kerK, 0.035, "#ea9cff", { sij: 0.4, seg: hi ? 40 : 14, rad: 3 });
  svet.add(keratin);

  // prosti ribosomi in drobna zrnca citosola v dnu in ob robu teke
  const prosti = [];
  for (let t = 0; t < 9000 && prosti.length < (hi ? 420 : 150); t++) {
    const y = 0.4 + rnd() * 10.6, f = Math.PI * (1 + (rnd() < 0.5 ? rnd() * 0.25 : 1 - rnd() * 0.25)), d = (rG(y) - 0.3) * Math.sqrt(rnd()), p = preslikaj(d, y, f); p.z = -0.06 - (ZR - 0.1) * rnd(); const n = V().subVectors(p, J), l = n.length();
    if (p.z > -0.05 || l < RJ(n.divideScalar(l)) + 0.08 || (y > 7.5 && Math.hypot(Math.hypot(p.x, p.z) / golA(NG), (y - YG) / golBk(NG)) < 1.02) || (y > YG && Math.hypot(p.x, p.z) < golA(NG))) continue;
    prosti.push(p);
  }
  const ribP = kit.pike(prosti, BC.ribosomi, 0.07, 0.4);
  svet.add(ribP);

  // ---------- izločanje zrnca na vrhu ----------
  izl.postavi(0);
  const eg = izl.geometrije();
  const apZun = dodaj(eg.zunaj, memMat), apNot = dodaj(eg.znotraj, mat(CIT, { roughness: 0.62, clearcoat: 0.25 })), apRez = dodaj(eg.rez, memRez.material);
  const zrE = (() => { // zrnce, ki se izloči: prerezano, z membrano in strnjenim mucinom
    const t = O.prerezanoTelo(V(), () => R0, hi ? 34 : 18, hi ? 7 : 4), g = new THREE.Group();
    g.add(new THREE.Mesh(t.lupina(() => barva(0x6aaef0)), zmat()), new THREE.Mesh(zdruzi([t.krog(hi ? 6 : 3, 1, (p) => barva(0x4f97e0).lerp(barva(0xa9d2f8), 0.5 + 0.5 * sum(p.x * 4.5, p.y * 4.5, 8))), t.ovoj(TM * 0.8, DVOSLOJ(0x3f86dc), 0.005)], true), matBarv({ roughness: 0.5, clearcoat: 0.5 })));
    svet.add(g);
    return g;
  })();
  const oblakMat = mat(0x55a6ee, { roughness: 0.3, clearcoat: 0.6, transparent: true, opacity: 0.8, depthWrite: false, emissive: barva(0x2a6fc0).multiplyScalar(0.25) });
  const oblak = dodaj(eg.oblak, oblakMat), oblakRez = dodaj(eg.oblakRez, oblakMat);
  oblak.renderOrder = 3; oblakRez.renderOrder = 4;

  // ---------- sluz: rahla plast na mikrovilih, nad čašo sega do vrha celice; mreža mucina ----------
  const obrisKosa = (() => { // zunanji obris kosa tkiva po kotu (zglajen), da se podlaga in sluz ujemata s celicami
    const N = 72, T = []; for (let i = 0; i <= N; i++) { const f = Math.PI * (1 + i / N), y = 3; let r = 0; for (const c of CELICE) { const x = Math.cos(f), z = Math.sin(f); let m = Infinity; for (const [nx, nz, D] of c.zun) { const q = x * nx + z * nz; if (q > 0.05) m = Math.min(m, D / q); } const a = c.meje.every(([k, s]) => Math.sign(f - meja(k, y)) === s); if (a) r = m; } T.push(r || T.at(-1) || 8.75); }
    const G = T.map((_, i) => { let s = 0; for (let k = -4; k <= 4; k++) s += T[Math.min(N, Math.max(0, i + k))]; return s / 9; });
    return (f) => { const k = Math.min(N - 1e-6, Math.max(0, (f / Math.PI - 1) * N)), i = Math.floor(k); return lerp(G[i], G[i + 1], k - i); };
  })();
  const SY = 4.0, sluzDno = (d) => lerp(H + 0.62, H + MVL + 0.08, gladko(2.1, 3.7, d)), sluzVrh = (x, z) => H + MVL + SY + 0.35 * fbm(x * 0.35, z * 0.35, 5), RS = (f) => obrisKosa(f) - 0.15;
  const sluzT = (i, j, n, R) => { // vrstice: dno od osi navzven, rob, vrh nazaj do osi
    const f = fi(i, n), [k, vrh] = R[j], r = RS(f) * k, x = r * Math.cos(f), z = Math.abs(Math.sin(f)) < 1e-9 ? 0 : r * Math.sin(f); return V(x, vrh === 0 ? sluzDno(r) : lerp(sluzDno(r), sluzVrh(x, z), vrh), z);
  };
  const SR = [...[0, 0.12, 0.24, 0.32, 0.4, 0.46, 0.7, 0.95].map((k) => [k, 0]), [1, 0.08], [1.004, 0.35], [1, 0.65], [0.995, 0.92], ...[0.96, 0.8, 0.6, 0.4, 0.2, 0].map((k) => [k, 1])];
  const sluzMat = kit.steklo(mat(BC.sluz, { side: THREE.FrontSide }), { a: 0.2, rf: 4, k: 0.4, rob: "#cfeeff", rk: 0.8, difuzno: 0.5, iri: 0.2 });
  const NSl = hi ? 48 : 24, sluz = dodaj(mreza(NSl, SR.length - 1, (i, j) => sluzT(i, j, NSl, SR), { smer: (i, p) => V(p.x, (p.y - H - 3) * 3, p.z) }), sluzMat);
  const sluzRez = ravna(dodaj(mreza(hi ? 70 : 30, hi ? 6 : 2, (i, j) => { const n = hi ? 70 : 30, x = lerp(-RS(Math.PI), RS(2 * Math.PI), i / n); return V(x, lerp(sluzDno(Math.abs(x)), sluzVrh(x, 0), j / (hi ? 6 : 2)), 0); }, { smer: () => V(0, 0, 1) }), mat(0x3f97ea, { transparent: true, opacity: 0.42, emissive: barva(0x2a6fc0).multiplyScalar(0.3), depthWrite: false, roughness: 0.3, clearcoat: 0.6 })));
  sluz.renderOrder = 5; sluzRez.renderOrder = 6;
  const nitK = []; // niti mucina: nad čašo se dvigajo in razprostrejo, drugod mreža
  for (let i = 0; i < (hi ? 130 : 26); i++) {
    const tok = i % 4 === 0, pts = [], f = Math.PI * (1 + rnd()), c = tok ? V(1.3 * rnd() * Math.cos(f), 0, 1.3 * rnd() * Math.sin(f)) : V(RS(f) * Math.sqrt(rnd()) * 0.92 * Math.cos(f), 0, RS(f) * Math.sqrt(rnd()) * 0.92 * Math.sin(f) * (i % 2 ? 0.15 : 1));
    const sm = rnd() * Math.PI * 2, u0 = 0.1 + 0.8 * rnd(), sir = (rnd() - 0.5) * 9;
    for (let k = 0; k <= 7; k++) {
      const t = k / 7, x = tok ? c.x + sir * t ** 1.8 : c.x + (t - 0.5) * 3.2 * Math.cos(sm), z = tok ? c.z - 2.5 * Math.abs(c.z) * t : c.z + (t - 0.5) * 3.2 * Math.sin(sm), u = tok ? 0.03 + t * (0.55 + 0.4 * u0) : u0 + 0.05 * Math.sin(k * 0.8 + i), g = Math.atan2(Math.min(-0.03, z), x), rr = Math.hypot(x, z), m = RS(g < 0 ? g + 2 * Math.PI : g) * 0.96, q = rr > m ? m / rr : 1;
      pts.push(V(x * q, lerp(sluzDno(rr * q) + 0.05, sluzVrh(x * q, z * q) - 0.08, Math.min(0.97, Math.max(0.02, u))), Math.min(-0.04, z * q)));
    }
    nitK.push(new THREE.CatmullRomCurve3(pts));
  }
  const niti = kit.vlakna(nitK, 0.02, "#8fcaf5", { sij: 0.25, seg: hi ? 20 : 10, rad: 3, opacity: 0.6 });
  svet.add(niti);

  // ---------- bazalna membrana in vezivo s kapilaro ----------
  const steber = (y0, y1, kr, dod, n, NFs, valY = () => 0) => { const R = vrsteStebra(y0, y1, kr, n, 4); return { R, P: (i, j) => { const f = fi(i, NFs), v = R[j], r = (obrisKosa(f) + dod - v.s) * v.k, z = Math.abs(Math.sin(f)) < 1e-9 ? 0 : r * Math.sin(f), x = r * Math.cos(f); return V(x, v.y + valY(x, z, v), z); } }; };
  const ploskevReza = (s, n, luknja) => { // sklenjen obris pri φ = π in 2π z luknjo za kapilaro
    const L = s.R.map((_, j) => s.P(0, j)), D = s.R.map((_, j) => s.P(n, j)), ob = new THREE.Shape([...L, ...D.slice(1, -1).reverse()].map((p) => new THREE.Vector2(p.x, p.y)));
    ob.holes.push(new THREE.Path(luknja.map((p) => new THREE.Vector2(p.x, p.y))));
    const g = new THREE.ShapeGeometry(ob); g.deleteAttribute("uv"); // ShapeGeometry vedno gleda proti +z
    return g;
  };
  const NB = hi ? 48 : 18, bl = steber(-0.3, -0.03, 0.08, 0.28, 2, NB), usmeriBl = (y) => (i, p) => V(p.x * 0.2, (p.y - y) * 12, p.z * 0.2);
  const bazalna = dodaj(zdruzi([mreza(NB, bl.R.length - 1, bl.P, { smer: usmeriBl(-0.165) }), mreza(hi ? 40 : 14, bl.R.length - 1, (i, j) => V().lerpVectors(bl.P(0, j), bl.P(NB, j), i / (hi ? 40 : 14)).setZ(0.002), { smer: () => V(0, 0, 1) })]), mat(0x2f9a88, { roughness: 0.55, clearcoat: 0.35 }));
  const YV = -5.9, ve = steber(YV, -0.3, 0.7, 0.1, 8, NB, (x, z, v) => (v.y < YV + 0.7 ? 0.25 * fbm(x * 0.4, z * 0.4, 9) : 0));
  const KC = V(-3.7, -3.15, 0), KA = 3.0, KB = 1.75, KD = 0.24; // kapilara: svetlina 6,0 × 3,5 µm, tanek endotelij z okenci
  const RK = (k) => (d) => (1 + 0.05 * sum(d.x * 1.5, d.y * 1.5, 3)) / Math.hypot(d.x / (KA + k), d.y / (KB + k), d.z / 2.4);
  const kapZ = O.prerezanoTelo(KC, RK(KD), hi ? 64 : 32, 5), kapN = O.prerezanoTelo(KC, RK(0), hi ? 64 : 32, hi ? 10 : 5);
  const vezivo = dodaj(mreza(NB, ve.R.length - 1, ve.P, { smer: (i, p) => V(p.x, (p.y + 3) * 2, p.z) }), mat(0xa9657c, { roughness: 0.7, clearcoat: 0.2 }));
  const vezivoRez = ravna(dodaj(ploskevReza(ve, NB, kapZ.rob), mat(0x7d4766, { roughness: 0.6, clearcoat: 0.2 })));
  const vKapilari = (p, m) => Math.hypot((p.x - KC.x) / (KA + KD + m), (p.y - KC.y) / (KB + KD + m)) < 1;
  const kolK = [], FB = V(3.9, -1.75, 0); // kolagen med kapilaro in fibroblastom
  const vFibro = (p, m) => Math.hypot((p.x - FB.x) / (2.6 + m), (p.y - FB.y) / (0.62 + m)) < 1;
  for (let t = 0; t < 900 && kolK.length < (hi ? 110 : 26); t++) {
    const p0 = V(-8.4 + 16.8 * rnd(), -0.6 - 4.8 * rnd(), 0), a = (rnd() - 0.5) * 0.7, l = 1.6 + 2.6 * rnd(), pts = [];
    for (let k = 0; k <= 6; k++) { const q = (k / 6 - 0.5) * l; pts.push(V(p0.x + q * Math.cos(a), p0.y + q * Math.sin(a) + 0.1 * Math.sin(q * 2.4 + t), 0.004)); }
    if (pts.some((p) => vKapilari(p, 0.12) || vFibro(p, 0.1) || Math.abs(p.x) > 8.3 || p.y > -0.42 || p.y < -5.1)) continue;
    kolK.push(new THREE.CatmullRomCurve3(pts));
  }
  const kolagen = kit.vlakna(kolK, () => 0.03 + 0.035 * rnd(), "#f0cdb4", { sij: 0.12, seg: hi ? 14 : 8, rad: hi ? 4 : 3 });
  svet.add(kolagen);
  const fib = O.prerezanoTelo(FB, (d) => { const x = d.x / 2.6, y = d.y / 0.62; return Math.min(2.6, 1 / Math.sqrt(x * x + y * y + (d.z / 0.6) ** 2)) * (1 + 0.06 * sum(d.x * 3, d.y * 3, 1)); }, hi ? 48 : 24, 3), fj = O.prerezanoTelo(V(FB.x + 0.1, FB.y, 0), (d) => 1 / Math.hypot(d.x / 1.15, d.y / 0.36, d.z / 0.4), hi ? 32 : 18, 3);
  const fibro = ravna(dodaj(poglobi(zdruzi([fib.krog(3, 1, () => barva(0x5a78b8), 0.01), fib.ovoj(0.09, DVOSLOJ(0xe58aa0), 0.014), fj.krog(4, 1, (p) => barva(0xa874f6).lerp(barva(BC.kromatin), 0.45 + 0.5 * sum(p.x * 4, p.y * 4, 2)), 0.018), fj.ovoj(0.07, DVOJNA(BC.ovojnica, 0xc9aefc), 0.022)], true)), matRavna()));
  // kapilara: endotelij z okenci na prerezu, plazma in eritrocita
  const okence = barva(0xf6d0d4), kapila = dodaj(zdruzi([kapN.ovoj(-KD, [[0, 0.2, barva(0x8c2034)], [0.35, 0.65, barva(0xf07a86)], [0.8, 1, barva(0x8c2034)]], 0.006, (s) => ((s * 46) % 1 < 0.2 && !(s > 0.62 && s < 0.86) ? okence : null)),
    mreza(hi ? 64 : 32, hi ? 6 : 3, (i, j) => { const b = (j / (hi ? 6 : 3)) * 0.42, a = (i / (hi ? 64 : 32)) * 2 * Math.PI, d = V(Math.cos(a) * Math.cos(b), Math.sin(a) * Math.cos(b), j ? -Math.sin(b) : 0); return d.multiplyScalar(RK(0)(d)).add(KC); }, { zaprt: true, barva: () => barva(0xd8586a), smer: (i, p) => V().subVectors(KC, p) }),
    kapN.krog(hi ? 8 : 4, 0.93, (p) => barva(0xe6b6a0).multiplyScalar(0.62 + 0.1 * sum(p.x, p.y, 6)), -0.8)], true), matBarv({ roughness: 0.45 }));
  // eritrocit: premer 7,5 µm, zato je v kapilari rahlo stisnjen; v prerezu vbočen z obeh strani
  const NAG = 0.14, ERA = 2.72, eriR = (d) => { const c = Math.cos(NAG), n = Math.sin(NAG), x = d.x * c + d.y * n, y = Math.abs(d.y * c - d.x * n), r = Math.hypot(x / ERA, d.z / 3.6); let a = 0, b = 4; for (let i = 0; i < 16; i++) { const t = (a + b) / 2, q = Math.min(1, t * r) ** 2; if (t * r < 1 && t * y < 1.02 * Math.sqrt(1 - q) * (0.42 + 1.35 * q - 0.6 * q * q)) a = t; else b = t; } return a; };
  const eT = O.prerezanoTelo(V(KC.x, KC.y - 0.02, 0), eriR, hi ? 60 : 30, hi ? 7 : 4), eri = dodaj(zdruzi([eT.lupina(() => barva(0xffffff)), eT.krog(hi ? 5 : 3, 1, (p) => barva(0xffffff).multiplyScalar(0.72 + 0.12 * sum(p.x * 3, p.y * 3, 1)), 0.002), eT.ovoj(0.07, [[0, 1, barva(0xffc0b0)]], 0.006)], true), mat(BC.hemoglobin, { vertexColors: true, roughness: 0.35 }));

  // ---------- merilo in lega: 1 enota modela = 19 µm ----------
  const UM = info.merilo.m * 0.5e6, SRED = V(0, 10.2, -2.4);
  svet.scale.setScalar(1 / UM); svet.position.copy(SRED).multiplyScalar(-1 / UM);
  for (const p of [ribP, sosPike, sosZrna]) p.material.size /= UM; // velikost točk je v enotah sveta
  const L = (x, y, z) => (x.isVector3 ? x.clone() : V(x, y, z)).sub(SRED).divideScalar(UM).toArray().map((v) => Math.round(v * 1e4) / 1e4);

  // ---------- celica čez ravnino prereza (prikaz »Cela celica«) ----------
  const celaM = [zrcali(mem), zrcali(apZun)], celaOblak = zrcali(oblak);
  celaOblak.renderOrder = 3;
  // prikaz cele celice: zrnca pod membrano ni videti, izda ga izboklina na vrhu; pred zlitjem in ko pride naslednje zrnce
  const IZB = 0.16, izboklina = dodaj(mreza(hi ? 40 : 14, hi ? 10 : 4, (i, j) => {
    const f = (i / (hi ? 40 : 14)) * 2 * Math.PI, d = R0 * 1.25 * (1 - j / (hi ? 10 : 4));
    return V(d * Math.cos(f), yVrh(d) - 0.02 + (IZB + 0.02) * Math.cos(d / (R0 * 1.25) * Math.PI / 2) ** 2, d * Math.sin(f));
  }, { zaprt: true, smer: () => V(0, 1, 0), barva: (p) => barva(0xf0a0aa).lerp(barva(0x7fc0ff), 0.75 * gladko(yVrh(0), yVrh(0) + IZB, p.y)) }), matBarv({ roughness: 0.45 }));

  // ---------- deli ----------
  const del = (id, ime, opis, b, meshes, tocka, o = {}) => { meshes = meshes.filter(Boolean); meshes.forEach((m) => m.traverse((x) => { x.userData.del = id; })); deli.push({ id, ime, opis, barva: b, meshes, tocka, ...o }); };
  const naj = (f, S = kosi) => S.reduce((a, b) => (f(b) < f(a) ? b : a));
  const sred = naj((k) => Math.hypot(k.a.p.x - 0.4, k.a.p.y - 15.5, k.a.p.z) + (k.rez ? 0 : 9)).a.p, ml = naj((k) => (mlado(k.a) ? -k.a.p.z + Math.abs(k.a.p.x) : 99)).a;
  del("zrnca-sluzi", "Zrnca sluzi", "Mešički, polni strnjenega mucina (premer okoli 1 µm). V teki so tako tesno zloženi, da se med seboj sploščijo; pri prerezanih se vidi vsebina.", BC.sluz, [zrnca, zrncaRez], L(sred.x, sred.y, 0));
  del("nezrela-zrnca", "Nezrela zrnca sluzi", "Na notranji strani Golgijevega aparata nastajajo nova zrnca; mucin se v njih šele zgošča, nato se pomaknejo v teko.", "#cfe8ff", [nezrela, nezrelaRez], L(ml.p.x, ml.p.y, ml.rez ? 0 : ml.p.z + ml.r * 0.9));
  del("eksocitoza", "Izločanje zrnca (eksocitoza)", "Membrana zrnca se zlije s celično membrano, mucin pa steče iz celice. Nato pride na vrsto naslednje zrnce; ob močnem dražljaju se jih zlije veliko hkrati.", "#7fc0ff", [zrE, oblak, oblakRez, celaOblak, izboklina], L(0, yVrh(0) - 0.6, 0));
  del("sluz", "Izločena sluz", "Mucin vpije vodo in nabrekne 100- do 1000-krat v spolzko mrežo. V tankem črevesu ni prilepljena, pri podgani so izmerili od 100 do 500 µm debelo plast; tu so le spodnji 4 µm. Varuje celice in olajša drsenje hrane.", "#a9c9ef", [sluz, sluzRez, niti], L(-4.6, H + 3.4, 0));
  del("membrana", "Celična membrana", "Ovojnica čašaste celice iz dvosloja maščob z beljakovinami; na vrhu se skoznjo izloča sluz. Debelina membrane je povečana.", "#f0a0aa", [mem, memRez, apZun, apRez, ...celaM], L(Pz(profil.findIndex((p) => p[1] > 13), Math.PI)), { ovoj: false });
  del("citoplazma", "Citoplazma", "Notranjost celice. Okoli teke je le tanek rob, v ozkem dnu pa so jedro, zrnati ER, mitohondriji in Golgijev aparat.", "#6a4296", [cit, citRez, citDno, apNot], L(Pc(profil.findIndex((p) => p[1] > 15), Math.PI)), { ovoj: false });
  del("jedro", "Jedro", "Jedro z gostim kromatinom, dvojno ovojnico in porami leži v ozkem dnu; polna teka ga stisne v sploščeno, trikotno obliko.", BC.jedro, [jLup, jKrog, jOvoj], L(-0.6, 4.7, 0));
  del("jedrce", "Jedrce", "Gosto območje v jedru, kjer nastajajo deli ribosomov.", BC.jedrce, [jedrce], L(JC));
  del("zrnati-er", "Zrnati endoplazemski retikulum", "Sploščeni membranski mešički z ribosomi pod jedrom in ob njem; tu nastaja beljakovinski del mucina.", BC.zer, [zer, zerRez], L(preslikaj(0.6, 6.45 + 0.013, 0)));
  del("ribosomi", "Ribosomi", "Drobna zrnca na zrnatem ER in prosto v citoplazmi, ki sestavljajo beljakovine, tudi beljakovinski del mucina. Narisani so povečani.", BC.ribosomi, [rib, ribP], L(ribT.reduce((a, p) => (p.z - Math.abs(p.y - 7) * 0.1 > a.z - Math.abs(a.y - 7) * 0.1 ? p : a))));
  del("golgi", "Golgijev aparat", "Skodelica iz sedmih sploščenih cistern med jedrom in teko. Mucinu doda veliko sladkorjev in ga na strani, ki gleda v teko, zapakira v zrnca.", BC.golgi, [golgi, golgiRez], L(preslikaj(golA(3) * Math.SQRT1_2, YG - golBk(3) * Math.SQRT1_2, Math.PI)));
  del("mitohondrij", "Mitohondriji", "Nekaj mitohondrijev z dvojno membrano in kristami v spodnjem delu celice daje energijo za izdelovanje in izločanje sluzi.", BC.mitohondrij, [mit], L(MITO[3][0], MITO[3][1], 0));
  del("keratin", "Košara iz keratina", "Mreža vmesnih filamentov (keratina) objema teko in jo drži v obliki čaše, ko se napolni z zrnci sluzi. Dobro se vidi v prikazu »Teka brez zrnc«.", "#ea9cff", [keratin], L(kerK[0].getPoint(0.5)), { ovoj: false });
  del("mikrovili", "Mikrovili", "Enterociti imajo gost krtačasti obrobek mikrovilov, čašasta celica pa le nekaj kratkih ob robu. V resnici so še precej gostejši.", "#b4a8ff", [mv, mvPol, mvPlo, mvCela], L(mvRez[4][0], H + 0.7, 0));
  del("aktin-mikrovilov", "Aktinska vlakna mikrovilov", "V vsakem mikrovilu je snop aktinskih vlaken, ki ga drži pokonci; koreninice segajo v citoplazmo pod vrhom. Narisana so v prerezani vrsti.", BC.aktin, [aktin], L(mvRez[8][0], H + 0.3, 0.02));
  del("tesni-stiki", "Tesni stiki", "Pas beljakovinskih niti tik pod vrhom vsake celice, ki sosede tesno zlepi, da snovi ne zdrsnejo med celicami.", "#1fd6a8", [tesni], L(-(rG(H - 0.5) * valov(Math.PI, H - 0.5) + GAP / 2), H - 0.53, 0.012), { ovoj: false });
  del("pasasti-stik", "Pasasti stik", "Pas pod tesnim stikom, kjer se celici držita s kadherini; na notranji strani se nanj pripenja obroč aktinskih vlaken.", BC.aktin, [pasasti], L(-(rG(H - 1) * valov(Math.PI, H - 1) + GAP / 2), H - 1.01, 0.012), { ovoj: false });
  del("dezmosomi", "Dezmosomi", "Točkasti stiki, ki kot zakovice povežejo sosednji celici. Na zunanjih ploskvah kosa so vidna mesta, kjer so bile pripete sosede, ki tu niso narisane.", "#e0408a", [dezmosomi, dezPl], L(dezT[4].p.clone().setZ(0.01)), { ovoj: false });
  del("bazalna-membrana", "Bazalna membrana", "Tanka plast beljakovin (kolagena IV in laminina) pod epitelijem, na kateri celice stojijo. Debela je manj kot 0,1 µm, tu je povečana.", "#2f9a88", [bazalna], L(1.2, -0.16, 0));
  del("vezivo", "Vezivo sluznice", "Rahlo vezivo pod epitelijem: kolagenska vlakna in fibroblast, ki jih izdeluje. Skozenj pridejo hranila iz kapilar do celic.", "#e0b09c", [vezivo, vezivoRez, kolagen, fibro], L(FB.x + 0.1, FB.y, 0.018), { ovoj: false });
  del("kapilara", "Kapilara", "Najtanjša žila tik pod epitelijem. Stena iz ploščatih celic ima drobna okenca; kri prinaša kisik in sladkorje, iz katerih nastaja mucin.", "#d8586a", [kapila, eri], L(KC.x + KA + 0.1, KC.y, 0.006));
  del("sosednje-celice", "Sosednji enterociti", "Valjaste celice, ki vsrkavajo hranila. Tesno se ovijejo okoli čaše: ob teki so ožje, ob njenem ozkem dnu širše. Dve sta prerezani, dve celi.", "#e6a2a6", [sosedi, sosNotranjost, sosPlasti, sosPike, sosZrna], L(-6.9, 12.9, -ZR), { ovoj: false });

  kit.poliraj(svet, deli, {
    "zrnca-sluzi": { tex: "fino", rf: hi ? 7 : 5, k: 0.25, b: 0.1, ton: 0.4 }, "nezrela-zrnca": { tex: "fino", rf: hi ? 7 : 5, k: 0.25, b: 0.1, ton: 0.4 }, eksocitoza: { tex: null, ton: 0.4 },
    citoplazma: { tex: "fino", rf: hi ? 9 : 6, k: 0.45, b: 0.2 }, jedro: { tex: "zrna", rf: hi ? 9 : 6, k: 0.45, b: 0.18 }, jedrce: { tex: "zrna", rf: 9, k: 0.6 },
    mitohondrij: { tex: null }, ribosomi: { tex: null }, "aktin-mikrovilov": { tex: null }, mikrovili: { tex: null }, "zrnati-er": { tex: "fino", rf: 7, k: 0.4, b: 0.16 },
    golgi: { tex: "fino", rf: 7, k: 0.4 }, "tesni-stiki": { tex: "zrna", rf: 9, k: 0.4 }, "pasasti-stik": { tex: "zrna", rf: 9, k: 0.4 }, dezmosomi: { tex: null }, "bazalna-membrana": { tex: "vlakna", rf: 4, k: 0.6, b: 0.2 },
    vezivo: { tex: "vlakna", rf: 2.2, k: 0.7, b: 0.22 }, kapilara: { tex: null }, "sosednje-celice": { tex: "fino", rf: hi ? 3 : 2, k: 0.25, b: 0.08 }, membrana: { tex: "fino", rf: hi ? 6 : 4, k: 0.07, b: 0.14 },
  });

  // ---------- nadzor ----------
  let v = Math.min(100, Math.max(0, Number(zacetek.izlocanje ?? 46) || 0)), igra = gib, prikaz = "prerez", S = null;
  const notranjeM = [memRez, citRez, apRez, jLup, jKrog, jOvoj, jedrce, zer, zerRez, rib, ribP, golgi, golgiRez, mit, zrnca, zrncaRez, nezrela, nezrelaRez, keratin, cit, citDno, apNot].filter(Boolean);
  // Prosojnost na izvirnem materialu in na morebitni kopiji izbranega dela (pregledovalnik); zamenljiva = povsem viden del je neprosojen.
  const izvM = new Map([...zrE.children, oblak, oblakRez, celaOblak].map((x) => [x, x.material]));
  function prosojnost(mreze, k, zamenljiva = false) {
    for (const x of mreze) for (const m of new Set([izvM.get(x), x.material])) {
      m.opacity = k;
      if (zamenljiva && m.transparent !== k < 1) { m.transparent = k < 1; m.needsUpdate = true; }
    }
  }
  function osvezi() {
    S = izl.postavi(v);
    const cela = prikaz === "cela", brez = prikaz === "kosara";
    for (const m of notranjeM) m.visible = !cela;
    for (const m of [...celaM, mvCela]) m.visible = cela;
    zrnca.visible = zrncaRez.visible = !cela && !brez;
    const n = S.naslednje;
    zrE.visible = n > 0.02 && !cela && !brez;
    zrE.position.set(0, S.yz, 0);
    prosojnost(zrE.children, n, true);
    izboklina.visible = n > 0.02 && cela;
    izboklina.position.y = -IZB * (1 - n); // dviga se iz membrane
    oblak.visible = oblakRez.visible = !!S.mucin && S.mucin.prosojnost > 0.02 && !brez;
    celaOblak.visible = cela && oblak.visible; oblakRez.visible &&= !cela;
    if (S.mucin) prosojnost([oblak, oblakRez, celaOblak], S.mucin.prosojnost);
    const e = deli.find((d) => d.id === "eksocitoza"), m = deli.find((d) => d.id === "membrana");
    // oznaka je na mucinu, dokler se ta ne začne izgubljati v sluzi, nato na naslednjem zrncu
    const m0 = S.mucin?.T[S.mucin.T.length >> 1]; // sredina oblaka [polmer, y]
    e.tocka = n < 0.5 ? L(0, m0[1], cela ? m0[0] : 0) : cela ? L(0, yVrh(0) + IZB * n, 0) : L(0, S.yz, 0);
    m.tocka = cela ? L(0, 14, rG(14) * valov(1.5 * Math.PI, 14)) : L(Pz(profil.findIndex((p) => p[1] > 13), Math.PI));
  }
  const viden = (m) => { for (let x = m; x && x !== svet; x = x.parent) if (!x.visible) return false; return true; };
  const dIzl = { tip: "drsnik", id: "izlocanje", oznaka: "Izločanje zrnca (%)", min: 0, max: 100, korak: 1, vrednost: Math.round(v), ob: (x) => { v = Math.min(100, Math.max(0, +x || 0)); dIzl.vrednost = Math.round(v); igra = dIgra.vrednost = false; osvezi(); } };
  const dIgra = { tip: "stikalo", id: "predvajaj", oznaka: "Predvajaj izločanje", vrednost: igra, ob: (x) => { igra = dIgra.vrednost = !!x; } };
  const ucbenik = kit.barveUcbenika(deli, { "zrnca-sluzi": "#cfe6f7", "nezrela-zrnca": "#e2f0fa", eksocitoza: "#a9d2f2", sluz: "#bfe0f5", mikrovili: "#e8809a", "aktin-mikrovilov": "#c0504a", "tesni-stiki": "#2fb89a", "pasasti-stik": "#d08a3a", dezmosomi: "#b03a70", keratin: "#c49ad8", "bazalna-membrana": "#8fb0a8", vezivo: "#ecd2c0", kapilara: "#d8606a", "sosednje-celice": "#f0c8b0" });
  const nadzor = [
    { tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["kosara", "Teka brez zrnc"], ["cela", "Cela celica"]], vrednost: prikaz, ob: (x) => { prikaz = x; nadzor[0].vrednost = x; osvezi(); } },
    dIzl, dIgra,
    { tip: "izpis", id: "korak-izlocanja", oznaka: "Korak", vrednost: () => izl.korak(v) },
    ucbenik,
  ];
  osvezi();
  group.userData.preizkus = { H, TM, GAP, rG, valov, yVrh, rob, Z, kosi, ovire, J, RJ, golA, golBk, YG, NG, mvT, mvRez, nSosed, CELICE, vCelici, notranja, R0, profil, svet, KA, dezT, VRS, tockaCelice, polmerZrnca: (k, d) => zr.polmer(k.a, k.R, k.a.p, d)[0], stanje: () => S };

  return {
    group,
    okvir: (o) => (o?.pokoncno ? { sredisce: [0, 0.07, 0], polmer: 0.95 } : { sredisce: [0, 0, 0], polmer: 0.86 }), // na telefonu ostane vrh pod gumbi
    oder: "celica",
    pogled: [-0.36, 0.24, 0.9],
    get deli() { return deli.filter((d) => d.meshes.some(viden)); },
    nadzor,
    korak(t, dt) {
      if (!gib || !igra) return false;
      v = (v + Math.min(0.1, Math.max(0, dt || 0)) * 9) % 100;
      dIzl.vrednost = Math.round(v);
      osvezi();
    },
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); });
      odpad.forEach((m) => m.dispose());
    },
  };
}
