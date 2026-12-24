// Gladka mišična celica: vretenasta celica z osrednjim jedrom in poševno mrežo aktina in miozina med gostimi telesci.
// Dva pogleda: cela celica med sosedami (srednja je odprta z rezom z = c(x), konici sta celi) in povečan izsek ob membrani.
// Drsnik »Krčenje« oba pogleda skrajša in odebeli; filamenti ostanejo enako dolgi in drsijo. Pogodba graditelja: docs/3d.md.
//
// Podatki (viri): dolžina 30–200 µm, širina nekaj µm, jedro cigarasto, v preseku 3–4 µm; gosta telesca v vrstah na 2,2 µm,
// razmerje osi 4,8 (Fay 1983); telesca in niti poševno na os (Small 1974, Bond in Somlyo 1982); miozinski filamenti
// povprečno 1,6 µm (Small 1990); do 16 tankih filamentov okoli debelega; kaveole v 4–6 vzdolžnih vrstah med gostimi ploščicami;
// ob krčenju izbokline membrane med pritrdišči (Fay in Delise 1973), jedro kot vijak; živčna odebelitev > 100 nm od celice.
import { videzCelic, BARVE as B } from "../../celice-videz.js";

export const info = {
  id: "celica-gladka-misicna",
  naslov: "Gladka mišična celica",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Vretenasta celica brez prečnih prog z enim jedrom v sredini; aktinski in miozinski filamenti med gostimi telesci tvorijo poševno mrežo. Celice ležijo zamaknjeno, zato je debela sredina ene ob tankih konicah sosed. Celica je tu dolga 50 µm (v organih od 30 do 200 µm), filamenti so narisani debelejši in redkejši kot v resnici.",
  poskusi: "Premikaj drsnik »Krčenje« in opazuj, kako se celica skrajša in odebeli, jedro pa nagrbanči.",
  merilo: { m: 74e-6, oznaka: "74 µm" },
};

const SKRAJSAJ = 0.42; // delež skrajšanja pri krčenju = 1 (osamljene celice se lahko skrajšajo še precej bolj)
const DOLZINA = 50, SIRINA = 9; // µm, sproščena celica

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka";
  const q = (n) => Math.max(3, Math.round(n * (hi ? 1 : 0.55)));
  const group = new THREE.Group();
  const odpad = [], deli = [];
  const V = videzCelic(THREE, { hi, odpad });

  // ---------- orodja ----------
  let seme = 7;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
  const hash = (x, y, z) => { const s = Math.sin(x * 127.1 + y * 311.7 + z * 74.7) * 43758.5453; return s - Math.floor(s); };
  const v3 = (x, y, z) => new THREE.Vector3(x, y, z);
  const POL = Math.PI, mesano = (a, b, t) => a + (b - a) * t;
  const gladko = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
  function mat(barva, o = {}) {
    const m = new THREE.MeshPhysicalMaterial(Object.assign({
      color: barva, roughness: 0.4, clearcoat: 0.8, clearcoatRoughness: 0.3,
      sheen: 0.5, sheenColor: new THREE.Color(0xffffff), sheenRoughness: 0.5,
    }, o));
    odpad.push(m);
    return m;
  }
  const sij = (barva, k) => ({ emissive: new THREE.Color(barva).multiplyScalar(k) });
  // Tekstura iz funkcije f(u, v) → [r, g, b] (0 … 255), ponavlja se v obe smeri.
  function tekstura(w, h, f) {
    const d = new Uint8Array(w * h * 4);
    for (let j = 0; j < h; j++) for (let i = 0; i < w; i++) { const c = f((i + 0.5) / w, (j + 0.5) / h), k = (j * w + i) * 4; d[k] = c[0]; d[k + 1] = c[1]; d[k + 2] = c[2]; d[k + 3] = 255; }
    const t = new THREE.DataTexture(d, w, h, THREE.RGBAFormat);
    t.wrapS = t.wrapT = THREE.RepeatWrapping; t.magFilter = THREE.LinearFilter; t.minFilter = THREE.LinearMipmapLinearFilter;
    t.generateMipmaps = true; t.anisotropy = hi ? 8 : 2; t.colorSpace = THREE.SRGBColorSpace; t.needsUpdate = true;
    odpad.push(t);
    return t;
  }
  const hex = (a) => [(a >> 16) & 255, (a >> 8) & 255, a & 255];

  // Mreže iz pravokotnih zaplat {nU, nV, P(i, j, out), uv?(i, j), ovoj?, sg, barva?} v eno geometrijo; normale se po vsaki
  // spremembi oblike izračunajo iz sosednjih točk zaplate (ovoj: zadnji stolpec je isti kot prvi, brez vidnega šiva).
  function zaplate(sez) {
    let n = 0, t = 0;
    for (const s of sez) { s.off = n; n += (s.nU + 1) * (s.nV + 1); t += s.nU * s.nV * 6; }
    const pos = new Float32Array(n * 3), uv = new Float32Array(n * 2), idx = new Uint32Array(t), bar = sez.some((s) => s.barva !== undefined), col = bar ? new Float32Array(n * 3).fill(1) : null;
    const p = v3(0, 0, 0), c = new THREE.Color();
    let k = 0;
    for (const s of sez) {
      const w = s.nV + 1;
      if (s.barva !== undefined) c.set(s.barva);
      for (let i = 0; i <= s.nU; i++) for (let j = 0; j <= s.nV; j++) {
        const a = s.off + i * w + j; s.P(i, j, p); pos[a * 3] = p.x; pos[a * 3 + 1] = p.y; pos[a * 3 + 2] = p.z;
        if (s.uv) { const u = s.uv(i, j); uv[a * 2] = u[0]; uv[a * 2 + 1] = u[1]; }
        if (s.barva !== undefined) { col[a * 3] = c.r; col[a * 3 + 1] = c.g; col[a * 3 + 2] = c.b; }
      }
      for (let i = 0; i < s.nU; i++) for (let j = 0; j < s.nV; j++) {
        const a = s.off + i * w + j, b = a + w;
        for (const x of s.sg > 0 ? [a, b, a + 1, a + 1, b, b + 1] : [a, a + 1, b, a + 1, b + 1, b]) idx[k++] = x;
      }
    }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.BufferAttribute(pos, 3)); g.setAttribute("normal", new THREE.BufferAttribute(new Float32Array(n * 3), 3)); g.setAttribute("uv", new THREE.BufferAttribute(uv, 2));
    if (bar) g.setAttribute("color", new THREE.BufferAttribute(col, 3));
    g.setIndex(new THREE.BufferAttribute(idx, 1));
    g.userData.zaplate = sez.map(({ off, nU, nV, ovoj, sg }) => ({ off, nU, nV, ovoj, sg }));
    normale(g);
    return g;
  }
  function normale(g) {
    const P = g.attributes.position.array, N = g.attributes.normal.array;
    for (const { off, nU, nV, ovoj, sg } of g.userData.zaplate) {
      const w = nV + 1;
      for (let i = 0; i <= nU; i++) for (let j = 0; j <= nV; j++) {
        const o0 = off + i * w + j, a = (off + Math.max(0, i - 1) * w + j) * 3, b = (off + Math.min(nU, i + 1) * w + j) * 3;
        const c = (off + i * w + (j > 0 ? j - 1 : ovoj ? nV - 1 : 0)) * 3, d = (off + i * w + (j < nV ? j + 1 : ovoj ? 1 : nV)) * 3;
        let ux = P[b] - P[a], uy = P[b + 1] - P[a + 1], uz = P[b + 2] - P[a + 2], vx = P[d] - P[c], vy = P[d + 1] - P[c + 1], vz = P[d + 2] - P[c + 2];
        if (vx * vx + vy * vy + vz * vz < 1e-14) { // konica: smer obsega vzame iz sosednjega obroča
          for (const i2 of [i - 1, i + 1]) {
            if (i2 < 0 || i2 > nU || vx * vx + vy * vy + vz * vz > 1e-14) continue;
            const c2 = (off + i2 * w + (j > 0 ? j - 1 : ovoj ? nV - 1 : 0)) * 3, d2 = (off + i2 * w + (j < nV ? j + 1 : ovoj ? 1 : nV)) * 3;
            vx = P[d2] - P[c2]; vy = P[d2 + 1] - P[c2 + 1]; vz = P[d2 + 2] - P[c2 + 2];
          }
        }
        const x = uy * vz - uz * vy, y = uz * vx - ux * vz, z = ux * vy - uy * vx, l = sg / (Math.hypot(x, y, z) || 1);
        N[o0 * 3] = x * l; N[o0 * 3 + 1] = y * l; N[o0 * 3 + 2] = z * l;
      }
    }
  }
  // Trak vzdolž črte T [[x, y, z] …] med odmikoma d0 in d1 v smeri normal NN (v ravnini reza).
  const trak = (T, NN, d0, d1, dz, barva) => ({ nU: T.length - 1, nV: 1, sg: 1, barva, P: (i, j, out) => { const d = j ? d1 : d0; out.set(T[i].x + NN[i].x * d, T[i].y + NN[i].y * d, T[i].z + dz); } });
  // Normale ravninske črte (levo od smeri poteka).
  const normaleCrte = (T, sklenjena) => T.map((_, i) => { const n = T.length, a = T[i > 0 ? i - 1 : sklenjena ? n - 2 : 0], b = T[i < n - 1 ? i + 1 : sklenjena ? 1 : n - 1], x = b.x - a.x, y = b.y - a.y, l = Math.hypot(x, y) || 1; return { x: -y / l, y: x / l }; });
  // Črto razdeli na n enako dolgih delov.
  function enakomerno(T, n) {
    const L = [0]; for (let i = 1; i < T.length; i++) L.push(L[i - 1] + T[i].distanceTo(T[i - 1]));
    const out = []; let k = 0;
    for (let i = 0; i <= n; i++) { const d = (L.at(-1) * i) / n; while (k < T.length - 2 && L[k + 1] < d) k++; out.push(T[k].clone().lerp(T[k + 1], Math.min(1, (d - L[k]) / (L[k + 1] - L[k] || 1)))); }
    return out;
  }
  const cev = (T, r, seg, rad) => new THREE.TubeGeometry(new THREE.CatmullRomCurve3(T), seg, r, rad, false);
  const PASOVI = [[0, 0.3, 0x7a4fd6], [0.3, 0.7, 0xefeaff], [0.7, 1, 0x7a4fd6]]; // dvosloj v prerezu: glave, repi, glave
  const rezMat = mat(0xffffff, { vertexColors: true, roughness: 0.5, clearcoat: 0.4, side: THREE.DoubleSide }); rezMat.userData.rez = true;

  // barve, ki jih skupna paleta nima (aktin in miozin enako kot pri drugih mišičnih celicah)
  const AKT = "#4fe0b0", MIO = "#ff5fa2", GT = "#ece6ff", GPL = "#c9b4ff", KAV = "#8fb0ff", MEM = "#d77482", SOS = "#cf8794", IF = B.citoskelet, PS = "#ff9b4a", LAM = "#a9d8d2", KOL = "#e9d9c0", ZIV = "#b7e35a";
  // prečni prerez: debeli filamenti, okoli vsakega venec tankih, tu in tam gosto telesce
  const pikeTex = tekstura(128, 128, (u, v) => {
    const vr = Math.floor(v * 6), a = (u * 6 + (vr % 2) * 0.5) % 1 - 0.5, b = (v * 6) % 1 - 0.5, r = Math.hypot(a, b), f = Math.atan2(b, a);
    if (r < 0.13) return hex(0xff5fa2);
    if (Math.abs(r - 0.36) < 0.055 && Math.cos(f * 9) > 0.25) return hex(0x4fe0b0);
    return hex(0x4a3a9c);
  });
  // zunanja stran membrane: vzdolžne vrste drobnih odprtin kaveol (70 nm), med njimi gladki pasovi nad gostimi ploščicami
  // drobno ozadje citoplazme: gosti snopi filamentov poševno na os celice (tu en ton svetleje in temneje)
  const nitTex = tekstura(128, 128, (u, v) => { const k = 0.86 + 0.07 * Math.sin((u + v) * 8 * Math.PI) + 0.07 * Math.sin((u - v) * 8 * Math.PI) + 0.06 * (hash(Math.floor(u * 64), Math.floor(v * 64), 2) - 0.5), c = Math.min(255, 255 * k); return [c, c, c]; });
  const kavTex = tekstura(hi ? 512 : 256, hi ? 256 : 128, (u, v) => {
    const s = Math.floor(v * 8), pas = Math.floor(u * 20), a = (u * 20) % 1 - 0.5, b = (v * 8 + (pas % 2) * 0.5) % 1 - 0.5;
    if (pas < 5 && a * a + b * b < 0.075 + 0.03 * hash(s, pas, 1)) return [146, 112, 146];
    return pas < 5 ? [246, 238, 241] : [255, 248, 246];
  });

  // ---------- pogled: skupina, ki se zna skrčiti ----------
  // Preslikava krčenja (enaka prostornina): x · s, (y, z) · g, dodatek (izbokline, guba jedra) raste premo s krčenjem.
  const krci = (k) => { const s = 1 - SKRAJSAJ * k; return [s, 1 / Math.sqrt(s)]; };
  function novPogled() {
    const G = new THREE.Group(), mreze = [], primerki = [], P = { G, deli: [] };
    let zdaj = 0;
    group.add(G);
    // dodatek(p, out) → premik točke pri polnem krčenju (brez skupnega dela)
    P.mreza = (geo, m, dodatek) => { const x = geo.isObject3D ? geo : new THREE.Mesh(geo, m); mreze.push({ x, dodatek }); G.add(x); return x; };
    // postavi(i, k, o) nastavi lego primerka i pri krčenju k (primerki ohranijo obliko in velikost)
    P.primerki = (geo, m, n, postavi) => { const x = new THREE.InstancedMesh(geo, m, n); primerki.push({ x, postavi }); G.add(x); return x; };
    const o = new THREE.Object3D(), d = v3(0, 0, 0), t = v3(0, 0, 0);
    P.lega = (p, dodatek, k, out) => { const [s, g] = krci(k); d.set(0, 0, 0); if (dodatek && k > 0) dodatek(p, d); return out.set(p.x * s + d.x * k, p.y * g + d.y * k, p.z * g + d.z * k); };
    P.nastavi = (k) => {
      const [s, g] = krci(k);
      for (const e of mreze) {
        const A = e.x.geometry.attributes, pa = A.position.array, na = A.normal?.array;
        if (!e.P0) { if (k === 0) continue; e.P0 = pa.slice(); e.N0 = na?.slice(); if (e.dodatek) { e.D = new Float32Array(pa.length); for (let i = 0; i < pa.length; i += 3) { d.set(0, 0, 0); e.dodatek(t.set(pa[i], pa[i + 1], pa[i + 2]), d); e.D[i] = d.x; e.D[i + 1] = d.y; e.D[i + 2] = d.z; } } }
        const { P0, N0, D } = e;
        for (let i = 0; i < pa.length; i += 3) {
          pa[i] = P0[i] * s; pa[i + 1] = P0[i + 1] * g; pa[i + 2] = P0[i + 2] * g;
          if (D) { pa[i] += D[i] * k; pa[i + 1] += D[i + 1] * k; pa[i + 2] += D[i + 2] * k; }
        }
        A.position.needsUpdate = true;
        if (na) {
          if (k === 0) na.set(N0);
          else if (e.x.geometry.userData.zaplate) normale(e.x.geometry);
          else for (let i = 0; i < na.length; i += 3) { const x = N0[i] / s, y = N0[i + 1] / g, z = N0[i + 2] / g, l = Math.hypot(x, y, z) || 1; na[i] = x / l; na[i + 1] = y / l; na[i + 2] = z / l; }
          A.normal.needsUpdate = true;
        }
        e.x.geometry.boundingBox = null; e.x.geometry.computeBoundingSphere();
      }
      for (const e of primerki) {
        for (let i = 0; i < e.x.count; i++) { o.position.set(0, 0, 0); o.quaternion.identity(); o.scale.set(1, 1, 1); e.postavi(i, k, o); o.updateMatrix(); e.x.setMatrixAt(i, o.matrix); }
        e.x.instanceMatrix.needsUpdate = true; e.x.boundingBox = null; e.x.computeBoundingSphere();
      }
      for (const x of P.deli) x.tocka = x.kje(k).add(G.position).toArray().map((a) => Math.round(a * 1000) / 1000);
      zdaj = k;
    };
    P.krcenje = () => zdaj;
    // kje: točka (pri krčenju 0) ali funkcija k → točka; ovoj: false = del nikoli ne velja za ovoj izbranega dela
    P.del = (id, ime, opis, barva, meshes, kje, ovoj) => {
      meshes.forEach((m) => { m.userData.del = id; });
      const f = typeof kje === "function" ? (k) => kje(k, v3(0, 0, 0)) : (k) => P.lega(kje, null, k, v3(0, 0, 0)), D = { id, ime, opis, barva, meshes, kje: f, tocka: [0, 0, 0] };
      if (ovoj === false) D.ovoj = false;
      P.deli.push(D);
    };
    return P;
  }
  const _x = v3(1, 0, 0), _y = v3(0, 1, 0), _t = v3(0, 0, 0);
  // valj enotne dolžine (os y) med točkama a in b
  const med = (o, a, b, r) => { o.position.copy(a).add(b).multiplyScalar(0.5); _t.subVectors(b, a); const l = _t.length(); o.quaternion.setFromUnitVectors(_y, _t.divideScalar(l || 1)); o.scale.set(r, Math.max(1e-5, l), r); };

  // Ena vez mreže med vozloma a in b (pri krčenju k): od vsakega vozla tanki filamenti stalne dolžine, v sredini debeli filamenti.
  // Vozla se ob krčenju približata, dolžine ostanejo, zato se prekrivanje poveča (drsenje filamentov).
  const _d = v3(0, 0, 0), _p = v3(0, 0, 0), _a = v3(0, 0, 0), _b = v3(0, 0, 0);
  const smerVezi = (a, b) => { _d.subVectors(b, a).normalize(); _p.set(-_d.y, _d.x, 0).normalize(); };
  function postaviAktin(o, a, b, kot, odmik, dolz, r, dz) { // kot = 0 … 1 lega v snopu
    smerVezi(a, b);
    const f = kot * Math.PI * 2;
    _a.copy(a).addScaledVector(_p, Math.cos(f) * odmik); _a.z += dz + Math.sin(f) * odmik;
    _b.copy(_a).addScaledVector(_d, dolz);
    med(o, _a, _b, r);
  }
  function postaviMiozin(o, a, b, y, z, dolz, r) {
    smerVezi(a, b);
    _t.copy(a).add(b).multiplyScalar(0.5).addScaledVector(_p, y); _t.z += z;
    _a.copy(_t).addScaledVector(_d, -dolz / 2); _b.copy(_t).addScaledVector(_d, dolz / 2);
    med(o, _a, _b, r);
  }

  // ====================================================================================================================
  // Pogled 1: cela celica med sosedami; 1 enota = 37 µm
  // ====================================================================================================================
  function celaCelica() {
    const um = 1 / 37, P = novPogled(), L2 = (DOLZINA / 2) * um, RM = 5 * um, RAZ = 1.4 * RM, GAP = 0.36 * um; // reža med celicami (v resnici 0,05–0,1 µm) je povečana
    // Snop celih celic v šestkotni razporeditvi (m = lega po višini, n = vrsta v globino); sosede so zamaknjene vzdolž osi (ZAMIK
    // v µm), zato ob debeli sredini ene celice ležijo tanjši deli drugih. Vrsta n = 1 pred prerezano celico ni narisana.
    const ZAMIK = { "0,0": 0, "1,0": 12.5, "-1,0": -12.5, "2,0": -9, "-2,0": 9, "3,0": 4, "-3,0": -4, "1,-1": -12, "0,-1": 12, "2,-1": 8, "-1,-1": -8, "3,-1": -7, "-2,-1": 6, "1,-2": 2, "0,-2": -9, "2,-2": 9, "0,1": 11, "-1,1": -11, "1,1": -7, "-2,1": 7 };
    const stolpci = Object.entries(ZAMIK).map(([k, f]) => {
      const [m, n] = k.split(",").map(Number), sred = !m && !n, j = sred ? 0 : 0.1 * RAZ, M = n === -2 ? m - 1 : m; // vrste: vsaka zamaknjena za pol celice
      return { m, n, sred, y: (n === -2 ? M : m + n / 2) * RAZ + j * (hash(m, n, 1) - 0.5), z: n * RAZ * 0.866 + j * (hash(m, n, 2) - 0.5), f: f * um };
    });
    const vreteno = (d) => { const t = d / L2; return RM * Math.pow(Math.max(0, 1 - t * t), 0.95); }, vret = (c, x) => vreteno(x - c.f); // polmer celice pri x
    for (const c of stolpci) {
      c.sos = stolpci.filter((b) => b !== c && Math.hypot(b.y - c.y, b.z - c.z) < 1.35 * RAZ).map((b) => { const dy = b.y - c.y, dz = b.z - c.z, d = Math.hypot(dy, dz); return { b, ny: dy / d, nz: dz / d, d }; });
    }
    // Polmer celice stolpca c pri x v smeri kota a (0 = +y, π/2 = +z): vreteno, ki ga sosede sploščijo (meja leži tam, kjer se
    // vreteni enako močno odrivata), minus pol medceličnega prostora.
    function polmer(c, x, a) {
      const R = vret(c, x); if (R <= 0) return 0;
      const ca = Math.cos(a), sa = Math.sin(a), k8 = (r) => { const i = 1 / r, i2 = i * i, i4 = i2 * i2; return i4 * i4; };
      let v = k8(R * 1.06);
      for (const s of c.sos) { const e = ca * s.ny + sa * s.nz; if (e > 0.15) { const w = vret(s.b, x), h = (s.d * s.d + R * R - w * w) / (2 * s.d); v += k8(h / e); } }
      const r = Math.sqrt(Math.sqrt(Math.sqrt(1 / v)));
      return (r * r) / (r + GAP / 2);
    }
    const SRED = stolpci.find((c) => !c.m && !c.n);
    // rez: ravnina z = 0 v sredini, proti konicama se dvigne iz celice, zato konici ostaneta celi
    const REZ0 = 0.2, rez = (x) => { const a = Math.abs(x) - REZ0; return a > 0 ? 0.75 * a * a : 0; };
    // kot, pri katerem gre rob reza skozi površino (zgoraj 0 … π/2, spodaj π/2 … π); null = celica je pri x cela
    function kotRoba(x, zgoraj) {
      const c = rez(x), z = (a) => polmer(SRED, x, a) * Math.sin(a);
      if (z(POL / 2) <= c) return null;
      let a = zgoraj ? 0 : POL, b = POL / 2;
      for (let i = 0; i < 22; i++) { const m = (a + b) / 2; if (z(m) < c) a = m; else b = m; }
      return (a + b) / 2;
    }
    const konecReza = (sg) => { let a = REZ0, b = L2; for (let i = 0; i < 30; i++) { const m = (a + b) / 2; if (kotRoba(m * sg, true) === null) b = m; else a = m; } return a * sg; };
    const XL = konecReza(-1), XD = konecReza(1);
    const rob = (x, zgoraj) => { const a = kotRoba(Math.min(XD, Math.max(XL, x)), zgoraj) ?? POL / 2; return polmer(SRED, x, a) * Math.cos(a); }; // y roba reza

    // ---------- izbokline membrane ob krčenju ----------
    const PLO = 4.2 * um; // razmik gostih ploščic vzdolž roba (zgoraj pri k · PLO, spodaj zamaknjene za polovico)
    const val = (x, a) => { const c = Math.cos((2 * POL * x) / PLO), zg = Math.cos(a); return Math.max(0, 0.5 - 0.5 * c * zg + 0.3 * Math.sin(a) * Math.cos((2 * POL * x) / PLO + 3 * a)); };
    const izboci = (c, x, a) => (c === SRED ? (0.15 + 0.2 * Math.max(0, Math.sin(a))) * val(x, a) : (0.12 + (c.n ? 0 : 0.3 * Math.max(0, Math.sin(a)))) * Math.max(0, 0.45 + 0.55 * Math.sin((2 * POL * x) / (7 * um) + c.f * 9 + 2 * Math.sin(a * 2)))) * um * Math.min(1, vret(c, x) / (0.4 * RM));
    // jedro se ob krčenju nagrbanči v vijak: v ravnini reza je to val, ki ob robu celice zamre
    const HJ = 8.5 * um, RJ = 1.75 * um, VAL = 0.88 * um, KV = (2 * POL) / (5.9 * um);
    const guba = (x, y) => { const e = 1 - gladko(0.8 * HJ, 1.45 * HJ, Math.abs(x)); return e <= 0 ? 0 : VAL * e * Math.sin(KV * x) * (1 - gladko(0.35, 1, Math.abs(y) / (4.1 * um))); };
    const dodSred = (p, out) => { // vse v srednji celici: guba jedra in izboklina, ki proti sredini zamre
      const r = Math.hypot(p.y, p.z), a = Math.atan2(p.z, p.y), R = polmer(SRED, p.x, a);
      out.y += guba(p.x, p.y);
      if (R > 1e-5 && r > 0.4 * R) { const t = izboci(SRED, p.x, a) * Math.pow(r / R, 6); out.y += Math.cos(a) * t; out.z += Math.sin(a) * t; }
    };
    const dodSos = (c) => (p, out) => { const a = Math.atan2(p.z - c.z, p.y - c.y), r = Math.hypot(p.z - c.z, p.y - c.y) < 1e-6 ? 0 : izboci(c, p.x, a); out.y += Math.cos(a) * r; out.z += Math.sin(a) * r; };

    // ---------- membrana srednje celice: odprta (rez) in cela ----------
    const nX = hi ? 200 : 96, nA = hi ? 44 : 20, xs = (i) => mesano(-L2, L2, i / nX);
    const naPov = (c, x, a, out) => { const r = polmer(c, x, a); return out.set(x, c.y + r * Math.cos(a), c.z + r * Math.sin(a)); };
    const uvM = (x, a) => [(a / (2 * POL)) * 4, x / (2.4 * um)];
    // obroč pri x: kota roba reza (cela: oba π/2, šiv je spredaj)
    const obr = []; for (let i = 0; i <= nX; i++) { const x = xs(i), z = kotRoba(x, true); obr.push(z === null ? [x, POL / 2, POL / 2] : [x, z, kotRoba(x, false)]); }
    const kotZ = (i, j) => mesano(obr[i][2], obr[i][1] + 2 * POL, j / nA), kotC = (j) => POL / 2 + (2 * POL * j) / nA;
    const memMat = mat(MEM, { map: kavTex, roughness: 0.48 });
    const memZad = P.mreza(zaplate([{ nU: nX, nV: nA, sg: -1, P: (i, j, o) => naPov(SRED, obr[i][0], kotZ(i, j), o), uv: (i, j) => uvM(obr[i][0], kotZ(i, j)) }]), memMat, dodSred);
    const memPok = P.mreza(zaplate([{ nU: nX, nV: nA, sg: -1, ovoj: true, P: (i, j, o) => naPov(SRED, xs(i), kotC(j), o), uv: (i, j) => uvM(xs(i), kotC(j)) }]), memMat, dodSred); // cela celica (v prikazu »Cela celica« namesto odprte)

    // ---------- ploskev reza: obris, plasti membrane, bazalna lamina, citoplazma ----------
    const nR = hi ? 130 : 60, gosto = (i, n) => mesano(XL, XD, 0.5 - 0.5 * Math.cos((POL * i) / n));
    const OBR = (() => { const T = []; for (let i = 0; i <= nR; i++) { const x = gosto(i, nR); T.push(v3(x, rob(x, true), rez(x))); } for (let i = nR - 1; i >= 0; i--) { const x = gosto(i, nR); T.push(v3(x, i ? rob(x, false) : T[0].y, rez(x))); } return enakomerno(T, hi ? 420 : 200); })();
    const NO = normaleCrte(OBR, true).map((n) => ({ x: -n.x, y: -n.y })); // navzven? obris teče po vrhu v desno, nato nazaj: desno je notranjost
    const DM = 0.24 * um; // debelina dvosloja je povečana (v resnici 0,008 µm)
    const memRob = P.mreza(zaplate(PASOVI.map(([a, b, c]) => trak(OBR, NO, a * DM, b * DM, 0.0012, c))), rezMat, dodSred);
    const lamMat = mat(LAM, { roughness: 0.7, clearcoat: 0.1, side: THREE.DoubleSide });
    const lamRob = P.mreza(zaplate([trak(OBR, NO, -0.05 * um, -0.14 * um, 0.0004)]), lamMat, dodSred);
    // jedro v ravnini reza: vreteno z rahlo topima koncema
    const jh = (x) => { const t = Math.min(1, Math.abs(x) / HJ); return RJ * Math.pow(1 - Math.pow(t, 3.2), 0.55) * (1 + 0.03 * Math.sin(x * 90)); };
    const nCx = hi ? 170 : 80, nCy = hi ? 8 : 4, cx = (i) => { const x = gosto(i, nCx), e = Math.sign(x) * HJ; return Math.abs(x - e) <= Math.abs(gosto(i + 1, nCx) - gosto(i - 1, nCx)) / 4 ? e : x; }; // ena točka mreže je natanko na konici jedra
    const plosca = (sg) => ({ nU: nCx, nV: nCy, sg, P: (i, j, o) => { const x = cx(i), a = sg * jh(x), b = rob(x, sg > 0); o.set(x, mesano(a, sg > 0 ? Math.max(a, b) : Math.min(a, b), j / nCy), rez(x)); }, uv: (i, j) => { const x = cx(i), a = sg * jh(x), b = rob(x, sg > 0); return [x / (7.2 * um), mesano(a, b, j / nCy) / (2.2 * um)]; } });
    const cito = P.mreza(zaplate([plosca(1), plosca(-1)]), mat(0x5b46ac, { map: nitTex, roughness: 0.85, clearcoat: 0.04, sheen: 0.35, sheenColor: new THREE.Color(0x8d7ee0) }), dodSred);

    // ---------- jedro: polovica za rezom, ovojnica v prerezu, kromatin, jedrce ----------
    const nJ = hi ? 90 : 44, nJa = q(20), jx = (i) => -HJ * Math.cos((POL * i) / nJ);
    const jLup = (f, sg) => ({ nU: nJ, nV: nJa, sg, P: (i, j, o) => { const x = jx(i) * f, r = jh(jx(i)) * f, a = POL + (POL * j) / nJa; o.set(x, r * Math.cos(a), r * Math.sin(a)); } });
    const jMat = mat(B.jedro, { roughness: 0.3 });
    const jZun = P.mreza(zaplate([jLup(1.0, -1)]), jMat, dodSred), nukl = P.mreza(zaplate([jLup(0.985, 1)]), mat(0xa565f0, { roughness: 0.7, clearcoat: 0 }), dodSred);
    const OJ = (() => { const T = []; for (let i = 0; i <= nJ; i++) T.push(v3(jx(i), jh(jx(i)), 0)); for (let i = nJ - 1; i >= 0; i--) T.push(v3(jx(i), -jh(jx(i)), 0)); return enakomerno(T, hi ? 200 : 96); })();
    const jRob = P.mreza(zaplate([[-0.06, 0.05, 0x6b2fd0], [0.05, 0.14, 0xe2d4ff], [0.14, 0.24, 0x6b2fd0]].map(([a, b, c]) => trak(OJ, normaleCrte(OJ, true).map((n) => ({ x: -n.x, y: -n.y })), a * um, b * um, 0.0022, c))), rezMat, dodSred);
    const krG = [];
    for (let i = 0; i < (hi ? 26 : 12); i++) { // kromatin: zvite niti, gostejše ob ovojnici
      const T = []; let x = (rnd() * 2 - 1) * HJ * 0.8, a = POL * (1.15 + 0.7 * rnd()), f = 0.5 + 0.3 * rnd();
      for (let j = 0; j < 6; j++) { const r = jh(x) * f; T.push(v3(x, r * Math.cos(a), r * Math.sin(a))); x = Math.max(-0.85 * HJ, Math.min(0.85 * HJ, x + (rnd() - 0.5) * 1.6 * um)); a = Math.max(3.45, Math.min(5.97, a + (rnd() - 0.5) * 1.3)); f = Math.max(0.35, Math.min(0.82, f + (rnd() - 0.5) * 0.3)); }
      krG.push(cev(T, 0.1 * um, q(20), hi ? 5 : 3));
    }
    const krom = P.mreza(V.zdruzi(krG), mat(B.kromatin, { roughness: 0.5, clearcoat: 0.5 }), dodSred);
    const JC = [v3(2.4 * um, 0.15 * um, -0.35 * um), v3(-3.6 * um, -0.2 * um, -0.4 * um)];
    const jedrce = P.primerki(new THREE.SphereGeometry(0.62 * um, q(18), q(12)), mat(B.jedrce, { roughness: 0.55, clearcoat: 0.4 }), 2, (i, k, o) => { P.lega(JC[i], dodSred, k, o.position); o.scale.setScalar(i ? 0.8 : 1); });

    // ---------- mreža: vozli = gosta telesca, zveze = aktin in miozin; ob robu goste ploščice ----------
    // Vozel (m, j): x = m · PLO / 2, j = 0 zgornji rob … NQ spodnji rob; zveza vodi v sosednji stolpec in vrsto. Tako so
    // telesca vzdolž poševnih vrst narazen 2,2 µm, vrste pa se pri vsakem telescu križajo.
    const NQ = 17, XM = Math.min(-XL, XD) - 0.045, VST = 0.42 * um;
    const pasJ = (x) => { const a = Math.abs(x); return Math.max(a < HJ ? jh(x) + 0.3 * um : 0, a < 16.5 * um ? 2 * um * (1 - (a / (16.5 * um)) ** 2) : 0); }; // jedro in organeli ob njegovih polih
    const vozli = new Map(), telesca = [], ploscice = [], zveze = [];
    const kl = (m, j) => m * 100 + j;
    for (let m = Math.ceil(-XM / (PLO / 2)); m * PLO / 2 <= XM; m++) {
      const x = (m * PLO) / 2, yz = rob(x, true) - VST, ys = rob(x, false) + VST;
      for (let j = (m % 2 === 0 ? 0 : 1); j <= NQ; j += 2) {
        const y = mesano(yz, ys, j / NQ), rb = j === 0 || j === NQ;
        if (!rb && Math.abs(y) < pasJ(x) + 0.1 * um) continue;
        const u = rb ? 0 : 0.22 * um, w = { m, j, rb, p: v3(x + u * (hash(m, j, 5) - 0.5) * 2, y + u * (hash(m, j, 6) - 0.5), rez(x) + 0.05 * um) };
        w.k = v3(0, 0, 0); vozli.set(kl(m, j), w); (rb ? ploscice : telesca).push(w);
      }
    }
    for (const w of vozli.values()) for (const dj of [-1, 1]) { const b = vozli.get(kl(w.m + 1, w.j + dj)); if (b && !(Math.abs(w.p.x + b.p.x) / 2 < 16.5 * um && Math.abs(w.p.y + b.p.y) / 2 < pasJ((w.p.x + b.p.x) / 2) + 0.05 * um)) zveze.push([w, b]); }
    // smer roba celice pri ploščici
    const nagibRoba = (w) => { const e = 0.6 * um, zg = w.j === 0; return Math.atan2(rob(w.p.x + e, zg) - rob(w.p.x - e, zg), 2 * e); };
    ploscice.forEach((w) => { w.a = nagibRoba(w); });
    const premakni = (k) => { for (const w of vozli.values()) P.lega(w.p, dodSred, k, w.k); };
    const valjG = (n) => new THREE.CylinderGeometry(1, 1, 1, n, 1, false);
    const aktMat = mat(AKT, { roughness: 0.3, clearcoat: 0.6, ...sij(AKT, 0.3) }), mioMat = mat(MIO, { roughness: 0.3, clearcoat: 0.7, ...sij(MIO, 0.18) });
    const gtM = P.primerki(new THREE.SphereGeometry(1, q(12), q(8)), mat(GT, { roughness: 0.35 }), telesca.length, (i, k, o) => {
      if (i === 0) premakni(k);
      const w = telesca[i], f = 0.9 + 0.25 * hash(w.m, w.j, 3); o.position.copy(w.k); o.rotation.z = 0.12 * (hash(w.m, w.j, 4) - 0.5); o.scale.set(0.5 * um * f, 0.135 * um, 0.16 * um);
    });
    const plM = P.primerki(new THREE.SphereGeometry(1, q(14), q(8)), mat(GPL, { roughness: 0.4 }), ploscice.length, (i, k, o) => { const w = ploscice[i]; o.position.copy(w.k); o.position.y += (w.j ? -1 : 1) * 0.07 * um; o.rotation.z = w.a; o.scale.set(0.85 * um, 0.15 * um, 0.24 * um); });
    const NAK = hi ? 4 : 2, LA = 0.95 * um, LM = 1.25 * um;
    const aktM = P.primerki(valjG(hi ? 5 : 3), aktMat, zveze.length * NAK * 2, (i, k, o) => {
      const z = zveze[Math.floor(i / (NAK * 2))], n = i % (NAK * 2), ob = n >= NAK;
      postaviAktin(o, ob ? z[1].k : z[0].k, ob ? z[0].k : z[1].k, (n % NAK) / NAK + (ob ? 0.125 : 0), 0.13 * um, LA, 0.034 * um, 0.07 * um);
    });
    const mioM = P.primerki(valjG(hi ? 7 : 5), mioMat, zveze.length, (i, k, o) => { const [a, b] = zveze[i]; postaviMiozin(o, a.k, b.k, 0, 0.13 * um, LM, 0.075 * um); });

    // vmesni filamenti (dezmin): vzdolžno in prečno povezujejo gosta telesca in ploščice
    const ifK = [];
    for (const w of vozli.values()) for (const [dm, dj] of [[2, 0], [0, 2]]) {
      const b = vozli.get(kl(w.m + dm, w.j + dj)); if (!b || w.rb && b.rb || hash(w.m, w.j, dm) > (dm ? 0.62 : 0.5)) continue;
      const y = (w.p.y + b.p.y) / 2, x = (w.p.x + b.p.x) / 2; if (Math.abs(y) < pasJ(x) + 0.05 * um) continue;
      const s = (hash(w.m, w.j, 8) - 0.5) * 0.5 * um, z = rez(x) + 0.03 * um;
      ifK.push([w.p, v3(mesano(w.p.x, b.p.x, 0.33) + (dm ? 0 : s), mesano(w.p.y, b.p.y, 0.33) + (dm ? s : 0), z), v3(mesano(w.p.x, b.p.x, 0.67) - (dm ? 0 : s), mesano(w.p.y, b.p.y, 0.67) - (dm ? s : 0), z), b.p]);
    }
    const ifM = P.mreza(V.vlakna(ifK.map((T) => new THREE.CatmullRomCurve3(T)), 0.028 * um, IF, { sij: 0.4, seg: hi ? 9 : 5, rad: 3 }), null, dodSred);

    // ---------- ob robu med ploščicami: vrsta kaveol, pod njo cevke sarkoplazemskega retikuluma ----------
    const kavT = [], srG = [], srT = [];
    for (const zg of [true, false]) for (let i = Math.ceil(XL / PLO) - 1; i * PLO < XD; i++) {
      const x0 = (i + (zg ? 0 : 0.5)) * PLO, sg = zg ? 1 : -1, na = (x, d) => v3(x, rob(x, zg) - sg * d, rez(x));
      for (let j = 0; j <= 10; j++) { const x = x0 + PLO * (0.27 + 0.046 * j); if (Math.abs(x) < XM) kavT.push(na(x, DM + 0.05 * um)); }
      if (Math.abs(x0 + PLO / 2) > XM - 0.03) continue;
      const T = []; for (let j = 0; j <= 6; j++) T.push(na(x0 + PLO * (0.27 + 0.077 * j), (0.52 + 0.1 * Math.sin(j * 2.1 + i)) * um).setZ(rez(x0 + PLO * (0.27 + 0.077 * j)) + 0.05 * um));
      srG.push(cev(T, 0.085 * um, hi ? 20 : 8, q(7))); srT.push(T[3]);
    }
    const kavM = P.primerki(new THREE.SphereGeometry(0.065 * um, q(9), q(6)), mat(KAV, { roughness: 0.3, clearcoat: 0.9 }), kavT.length, (i, k, o) => P.lega(kavT[i], dodSred, k, o.position));
    const srM = P.mreza(V.zdruzi(srG), mat(B.ger, { roughness: 0.35, ...sij(B.ger, 0.1) }), dodSred);

    // ---------- organeli ob polih jedra: mitohondriji, Golgijev aparat, zrnati ER z ribosomi ----------
    // [x, y, polovica dolžine, nagib] v µm in rad: razmiki so tolikšni, da se ne prekrivajo niti v skrčeni celici
    const mitK = [[-12.55, 0.44, 0.56, 0.06], [-12.75, 0, 0.6, -0.04], [-12.5, -0.44, 0.55, -0.08], [-14.75, 0.03, 0.5, 0.05], [13, 0.25, 0.58, -0.08], [13.1, -0.22, 0.56, 0.05], [14.85, 0, 0.45, -0.04]]
      .map(([x, y, l, a]) => ({ x, y, l, p: v3(x * um, y * um, rez(x * um) + 0.09 * um), a }));
    const mitM = P.primerki(new THREE.CapsuleGeometry(1, 1, hi ? 5 : 2, q(12)), mat(B.mitohondrij, { roughness: 0.36 }), mitK.length, (i, k, o) => { const m = mitK[i]; P.lega(m.p, dodSred, k, o.position); o.rotation.z = POL / 2 + m.a; o.scale.set(0.2 * um, (m.l * um) / 1.5, 0.2 * um); });
    const lok = (x0, y0, r, a0, a1, n) => { const T = []; for (let i = 0; i <= n; i++) { const a = mesano(a0, a1, i / n); const x = (x0 + r * Math.cos(a)) * um; T.push(v3(x, (y0 + r * Math.sin(a)) * um, rez(x) + 0.06 * um)); } return T; };
    const golG = [0, 1, 2, 3].map((i) => cev(lok(-12.1, 0.15, 1.15 + 0.23 * i, -0.62 + 0.05 * i, 0.62 - 0.05 * i, 6), 0.075 * um, q(16), q(8)));
    for (const [x, y] of [[-10.05, 0.95], [-9.95, 0.35], [-10.05, -0.6], [-11.35, 0.35], [-11.3, -0.25]]) golG.push(new THREE.SphereGeometry(0.1 * um, q(10), q(7)).translate(x * um, y * um, rez(x * um) + 0.07 * um));
    const golM = P.mreza(V.zdruzi(golG), mat(B.golgi, { roughness: 0.32 }), dodSred);
    const erK = [0, 1, 2, 3, 4].map((i) => { const T = [], d = [1.15, 1.45, 1.5, 1.4, 1.0][i]; for (let j = 0; j <= 6; j++) { const x = (10.55 + d * (j / 3 - 1) * 0.85) * um; T.push(v3(x, (-0.05 + (i - 2) * 0.36 + 0.07 * Math.sin(j * 1.7 + 0.5)) * um, rez(x) + 0.05 * um)); } return T; });
    const erM = P.mreza(V.zdruzi(erK.map((T) => cev(T, 0.075 * um, q(18), q(7)))), mat(B.zer, { roughness: 0.35 }), dodSred);
    const ribT = []; erK.forEach((T, i) => { const c = new THREE.CatmullRomCurve3(T), n = hi ? 24 : 12; for (let j = 0; j <= n; j++) for (const s of [-1, 1]) { const p = c.getPoint(j / n); ribT.push(v3(p.x, p.y + s * 0.095 * um, p.z + 0.03 * um + 0.01 * um * (i % 2))); } });
    for (let n = 0; n < 6000 && ribT.length < (hi ? 900 : 300); n++) { // prosti ribosomi in glikogen v citoplazmi ob jedru
      const x = (rnd() < 0.5 ? -1 : 1) * (8.8 + 6 * rnd()), y = (rnd() * 2 - 1) * (pasJ(x * um) / um);
      ribT.push(v3(x * um, y * um, rez(x * um) + 0.015 * um));
    }
    const ribM = P.mreza(V.pike(ribT, B.ribosomi, 0.0042, 0.35, { lovi: true, prag: 0.004 }), null, dodSred);

    // ---------- presledkovni stiki: na mestih, kjer se soseda v ravnini reza dotika celice ----------
    const psK = [];
    for (const [x, zg] of [[6.3, true], [14.7, true], [-4.2, false], [-12.6, false]]) { const sg = zg ? 1 : -1, y = rob(x * um, zg); psK.push({ p: v3(x * um, y + sg * (GAP / 2), 0.05 * um), y: v3(x * um, y, 0), sg }); }
    const NK = 9, psM = P.primerki(new THREE.CylinderGeometry(1, 1, 1, q(10), 1, false), mat(PS, { roughness: 0.3, clearcoat: 0.9, ...sij(PS, 0.15) }), psK.length * NK, (i, k, o) => {
      const s = psK[Math.floor(i / NK)], g = krci(k)[1]; P.lega(s.y, dodSred, k, o.position); o.position.y += s.sg * GAP * g * 0.45; o.position.z += 0.05 * um; o.position.x += ((i % NK) - (NK - 1) / 2) * 0.13 * um; o.scale.set(0.047 * um, GAP * g + 0.2 * um, 0.047 * um);
    });

    // ---------- sosednje celice ----------
    const celice = stolpci.filter((c) => c !== SRED && c.n <= 0);
    const sosMat = mat(SOS, { map: kavTex, vertexColors: true, roughness: 0.48 }), nSx = hi ? 72 : 34, nSa = hi ? 30 : 14, kotS = (j) => POL / 2 + (2 * POL * j) / nSa;
    const sosZap = celice.map((c) => { const xi = (i) => c.f - L2 * Math.cos((POL * i) / nSx); return { nU: nSx, nV: nSa, sg: -1, ovoj: true, P: (i, j, o) => naPov(c, xi(i), kotS(j), o), uv: (i, j) => uvM(xi(i), kotS(j) + 2 * hash(c.y, c.z, c.f)), barva: new THREE.Color().setHSL(0.985 + 0.03 * hash(c.f * 3, c.y * 9, c.z * 7), 0.35, 0.86 + 0.12 * hash(c.y * 5, c.f, c.z * 3)) }; });
    // vsaka soseda se izboči okoli svoje osi: dodatek poišče stolpec, ki mu točka pripada
    const vStolpcu = (p) => { let m = null, d = 1e9; for (const e of celice) { const h = (p.y - e.y) ** 2 + (p.z - e.z) ** 2 - vret(e, p.x) ** 2; if (h < d) { d = h; m = e; } } return m; };
    const dodVse = (p, out) => { const c = vStolpcu(p); if (c) dodSos(c)(p, out); };
    const sosM = P.mreza(zaplate(sosZap), sosMat, dodVse);

    // ---------- medceličnina spredaj: kolagenska vlakna in živčno vlakno z odebelitvami v žlebu med celicama ----------
    const PREDNJE = stolpci.filter((c) => c.n === 0);
    function spredaj(x, y) { // najvišji z površine sprednjih celic pri (x, y)
      let z = -1;
      for (const c of PREDNJE) {
        const dy = y - c.y; let a = 0, b = POL; if (vret(c, x) < 0.01) continue;
        if (dy > polmer(c, x, 0) || dy < -polmer(c, x, POL)) continue;
        for (let i = 0; i < 14; i++) { const m = (a + b) / 2; if (polmer(c, x, m) * Math.cos(m) > dy) a = m; else b = m; }
        z = Math.max(z, c.z + polmer(c, x, a) * Math.sin(a));
      }
      return z;
    }
    const gladkaPot = (x0, x1, n, y, r) => { // pot po površini: z je najmanj r nad celicami tudi med točkami
      const T = []; for (let i = 0; i <= n; i++) { const x = mesano(x0, x1, i / n), yy = y(x); let z = 0; for (const e of [-0.02, 0, 0.02]) for (const f of [-r, 0, r]) z = Math.max(z, spredaj(x + e, yy + f)); T.push(v3(x, yy, z)); }
      for (let k = 0; k < 3; k++) { const Z = T.map((p) => p.z); for (let i = 1; i < n; i++) T[i].z = Math.max(T[i].z, (Z[i - 1] + 2 * Z[i] + Z[i + 1]) / 4); }
      T.forEach((p) => { p.z += r + 0.12 * um; }); return T;
    };
    const kolG = [];
    for (let i = 0; i < (hi ? 70 : 28); i++) {
      const zleb = [-1.5, 1.5, -2.4, 2.5, -0.95, 1.05, -1.9, 2][i % 8] * RAZ, x0 = -0.72 + rnd() * 1.1, l = 0.22 + 0.3 * rnd(), y0 = zleb + (rnd() - 0.5) * 0.8 * RAZ, n = (rnd() - 0.5) * 0.3, f = rnd() * 6;
      const m0 = 0.62 * RAZ, y = (x) => { const yy = y0 + n * (x - x0) + 0.006 * Math.sin(x * 38 + f), a = Math.abs(yy); return Math.sign(zleb) * (a < m0 * 1.5 ? m0 * (1 + 0.5 * (a / (1.5 * m0)) ** 3) : a); }; // odprte celice ne prekriva
      if (x0 + l > 0.75 || [0, 0.25, 0.5, 0.75, 1].some((t) => spredaj(x0 + l * t, y(x0 + l * t)) < 0.02)) continue;
      kolG.push(cev(gladkaPot(x0, x0 + l, 9, y, 0.05 * um), (0.045 + 0.035 * rnd()) * um, hi ? 22 : 10, hi ? 5 : 3));
    }
    const dodZun = (p, out) => { out.z += 0.3 * um; };
    const kolM = P.mreza(V.zdruzi(kolG), mat(KOL, { roughness: 0.6, clearcoat: 0.3 }), dodZun);
    const zivY = (x) => -1.5 * RAZ + 0.02 * Math.sin(x * 5 + 1), ODE = 7 * um, RV = 0.75 * um; // odebelitve premera 1,5 µm na 7 µm
    const zivPot = new THREE.CatmullRomCurve3(gladkaPot(-0.66, 0.7, 24, zivY, RV * 0.75));
    const zivL = zivPot.getLength(), nZ = hi ? 260 : 130, nZa = hi ? 12 : 7;
    const zivR = (d) => { const e = d - Math.round(d / ODE) * ODE, t = Math.min(1, Math.abs(e) / (1.25 * um)); return Math.max(0.17 * um + 0.12 * um * Math.exp(-((e / (1.6 * um)) ** 2)), RV * Math.sqrt(1 - t * t)); };
    const zivO = []; for (let i = 0; i <= nZ; i++) zivO.push([zivPot.getPointAt(i / nZ), zivPot.getTangentAt(i / nZ), zivR(((i / nZ) - 0.5) * zivL)]);
    const zivTocka = (i, j, o) => { const [p, t, r0] = zivO[i], r = r0, a = (2 * POL * j) / nZa; _a.set(-t.y, t.x, 0).normalize(); _b.crossVectors(t, _a); return o.copy(p).addScaledVector(_a, r * Math.cos(a)).addScaledVector(_b, r * Math.sin(a)); };
    const zivM = P.mreza(zaplate([{ nU: nZ, nV: nZa, sg: -1, ovoj: true, P: zivTocka }, ...[0, nZ].map((k) => ({ nU: 1, nV: nZa, sg: k ? -1 : 1, P: (i, j, o) => (i ? zivTocka(k, j, o) : o.copy(zivO[k][0])) }))]), mat(ZIV, { roughness: 0.4 }), dodZun);

    // ---------- deli ----------
    const kjeS = (p) => (k, o) => P.lega(p, dodSred, k, o), iz = (sez, x, y) => sez.reduce((a, b) => (Math.hypot(b.p.x - x, b.p.y - y) < Math.hypot(a.p.x - x, a.p.y - y) ? b : a));
    const sredZv = zveze.reduce((a, b) => (Math.abs(b[0].p.x + 0.26) + Math.abs(b[0].p.y - 0.07) < Math.abs(a[0].p.x + 0.26) + Math.abs(a[0].p.y - 0.07) ? b : a));
    P.del("membrana", "Celična membrana", "Meja celice iz dvosloja fosfolipidov (debelina povečana). Drobne pike v vzdolžnih vrstah so odprtine kaveol; ob krčenju se membrana med gostimi ploščicami izboči.", MEM, [memZad, memPok, memRob], kjeS(naPov(SRED, 0.58, POL / 2, v3(0, 0, 0))), false);
    P.del("bazalna-lamina", "Bazalna lamina", "Tanka plast beljakovin, ki obdaja vsako celico in jo povezuje z vezivom; prekinjena je le tam, kjer se celici dotikata s presledkovnim stikom.", LAM, [lamRob], kjeS(v3(OBR[40].x - NO[40].x * 0.1 * um, OBR[40].y - NO[40].y * 0.1 * um, OBR[40].z)), false);
    P.del("citoplazma", "Citoplazma", "Skoraj vso zapolnjujejo filamenti, ki niso zloženi v sarkomere, zato je celica v mikroskopu enakomerna, brez prečnih prog.", "#5b4bb0", [cito], kjeS(v3(-14.9 * um, 0, rez(14.9 * um))));
    P.del("jedro", "Jedro", "Eno samo, podolgovato kot cigara, leži v sredini celice; ko se celica skrči, se nagrbanči in je videti kot vijak.", B.jedro, [jZun, jRob], kjeS(v3(0, jh(0), 0)));
    P.del("nukleoplazma", "Nukleoplazma", "Notranjost jedra, v kateri so kromatin in jedrci.", "#a565f0", [nukl], kjeS(v3(0, 0, -0.93 * jh(0))));
    P.del("kromatin", "Kromatin", "Niti DNK, navite na beljakovine; vsebujejo navodila za izdelavo beljakovin, tudi aktina in miozina.", B.kromatin, [krom], (k, o) => o.fromBufferAttribute(krom.geometry.attributes.position, 40));
    P.del("jedrce", "Jedrce", "Telesce v jedru, kjer nastajajo deli ribosomov.", B.jedrce, [jedrce], kjeS(JC[0].clone().add(v3(0, 0, 0.6 * um))));
    P.del("gosta-telesca", "Gosta telesca", "Sidrišča v citoplazmi, na katera so pripeti aktinski filamenti; imajo enako vlogo kot Z-linije v progasti mišici. V vrstah so narazen okoli 2 µm.", GT, [gtM], (k, o) => o.copy(iz(telesca, -0.31, 0.06).k));
    P.del("goste-ploscice", "Goste ploščice", "Pritrdišča na notranji strani membrane; prek njih se sila aktinskih filamentov prenese na membrano, bazalno lamino in vezivo.", GPL, [plM], (k, o) => o.copy(iz(ploscice, 0.13, 0.13).k));
    P.del("aktin", "Aktinski filamenti (tanki)", "Potekajo poševno od gostega telesca proti sosednjemu; v gladki mišici jih je na en miozinski filament veliko več kot v progasti.", AKT, [aktM], (k, o) => { smerVezi(sredZv[0].k, sredZv[1].k); return o.copy(sredZv[0].k).addScaledVector(_d, 0.55 * um).add(v3(0, 0, 0.12 * um)); });
    P.del("miozin", "Miozinski filamenti (debeli)", "Z glavicami vlečejo aktinske filamente z obeh strani; telesci se zato približata, filamenti pa ostanejo enako dolgi.", MIO, [mioM], (k, o) => o.copy(sredZv[0].k).add(sredZv[1].k).multiplyScalar(0.5).add(v3(0, 0, 0.13 * um)));
    P.del("vmesni-filamenti", "Vmesni filamenti", "Čvrste niti iz dezmina, ki povezujejo gosta telesca med seboj in z membrano, da se celica krči kot celota.", IF, [ifM], kjeS(new THREE.CatmullRomCurve3(ifK[10]).getPoint(0.5)));
    P.del("mitohondriji", "Mitohondriji", "Zbrani so predvsem ob polih jedra in dajejo ATP za počasno, a vztrajno krčenje.", B.mitohondrij, [mitM], kjeS(mitK[0].p.clone().add(v3(0, 0, 0.15 * um))));
    P.del("golgi", "Golgijev aparat", "Kup sploščenih vrečk ob polu jedra; dodela beljakovine, ki jih celica izloči, na primer kolagen in elastin za vezivo.", B.golgi, [golM], kjeS(v3(-10.72 * um, 0.15 * um, rez(10.72 * um) + 0.12 * um)));
    P.del("zrnati-er", "Zrnati endoplazemski retikulum", "Membranske vrečke ob polu jedra, posute z ribosomi; v njih nastajajo beljakovine za izločanje in za membrano.", B.zer, [erM], kjeS(erK[2][3].clone().add(v3(0, 0, 0.07 * um))));
    P.del("ribosomi", "Ribosomi", "Drobna zrnca, ki po navodilih iz DNK sestavljajo beljakovine; sedijo na zrnatem ER ali prosto v citoplazmi.", B.ribosomi, [ribM], kjeS(ribT[20]));
    P.del("sarkoplazemski-retikulum", "Sarkoplazemski retikulum", "Redke gladke cevke tik pod membrano, ob kaveolah; hranijo kalcijeve ione in jih ob signalu sprostijo. T-cevk gladka mišična celica nima.", B.ger, [srM], kjeS(srT[Math.floor(srT.length * 0.3)].clone().add(v3(0, 0, 0.07 * um))));
    P.del("kaveole", "Kaveole", "Drobne vrečaste vdolbine membrane v vrstah med gostimi ploščicami (tu narisane skoraj dvakrat večje); od blizu jih vidiš v povečanem izseku.", KAV, [kavM], kjeS(kavT[Math.floor(kavT.length * 0.12)]));
    P.del("presledkovni-stiki", "Presledkovni stiki", "Gruče kanalčkov med sosednjima celicama; skoznje prehajajo ioni, zato se električni signal širi in se celice krčijo skupaj.", PS, [psM], (k, o) => P.lega(psK[0].y, dodSred, k, o).add(v3(0, GAP / 2, 0.1 * um)));
    P.del("sosednje-celice", "Sosednje gladke mišične celice", "Ležijo tesno skupaj in zamaknjeno: debela sredina ene celice je ob tankih konicah sosed.", SOS, [sosM], (k, o) => { const c = stolpci.find((s) => s.m === -1 && s.n === 0); return P.lega(naPov(c, c.f, POL / 2, v3(0, 0, 0)), dodSos(c), k, o); }, false);
    P.del("kolagen", "Kolagenska vlakna", "Vezivo med celicami; nanj se prek membrane prenese sila krčenja, zato se stegne ali stisne cela stena organa.", KOL, [kolM], (k, o) => o.fromBufferAttribute(kolM.geometry.attributes.position, 30), false);
    P.del("zivcno-vlakno", "Vlakno avtonomnega živca", "Končni del živca ima kot biserna ogrlica nanizane odebelitve z mešički prenašalca; ta se razlije po okolici, zato en živec vzdraži več celic. Krčenja ne moremo hoteno nadzorovati.", ZIV, [zivM], (k, o) => P.lega(zivPot.getPointAt(0.5).add(v3(0, 0, RV)), dodZun, k, o), false);

    P.prikaz = (cela) => { memPok.visible = cela; for (const m of [memZad, memRob, lamRob, cito, jZun, nukl, jRob, krom, jedrce, gtM, plM, aktM, mioM, ifM, kavM, srM, mitM, golM, erM, ribM, psM]) m.visible = !cela; };
    P.preizkus = { um, polmer, izboci, krom, golM, erM, srM, mitM, jZun, memPok, aktM, mioM, gtM, stolpci, SRED, vret, rob, rez, XL, XD, L2, telesca, ploscice, zveze, LA, LM, jh, HJ, RJ, pasJ, mitK, psK, GAP, celice, lega: (p, k) => P.lega(p, dodSred, k, v3(0, 0, 0)), zivR, zivPot, spredaj };
    return P;
  }

  // ====================================================================================================================
  // Pogled 2: povečan izsek ob membrani; 1 enota = 4 µm (spredaj rez po dolžini, zgoraj zunanja stran membrane)
  // ====================================================================================================================
  function izsek() {
    const um = 0.25, P = novPogled(), X = 0.84, YD = -0.57, ZB = -0.66, RC = 1.05; // RC = polmer celice (4,2 µm)
    P.G.position.set(0, 0.03, 0.32); // sredina kosa v izhodišču
    const vrh = (z) => 0.15 - RC + Math.sqrt(RC * RC - z * z); // zunanja stran membrane (vzdolž x ravna)
    const DX = 0.51, DY = 0.205, DM = 0.0075; // korak mreže (vozla sta narazen 2,2 µm), debelina membrane (povečana)
    const [S1, G1] = krci(1);
    const izb = (x, z) => 0.075 * (0.5 + 0.5 * Math.cos((POL * x) / DX)) * (0.75 + 0.25 * Math.cos(z * 9)); // izboklina med ploščicama pri x = ±DX
    const dod = (p, out) => { out.y += izb(p.x, p.z) * gladko(-0.16, 0.13, p.y); };

    // ---------- sosednja celica: konica, ki leži na naši celici ----------
    const XK = -0.04, th = (x) => Math.max(0, (x - XK) / (X - XK)), VS = (x) => 0.35 * Math.pow(th(x), 0.72), GS = (x) => 0.36 * Math.pow(th(x), 0.72);
    const REZA = 0.045, PS0 = 0.17, PS1 = 0.33; // reža 180 nm (v resnici 50–100), na presledkovnem stiku se skoraj zapre
    const reza = (x, z) => REZA - (REZA - 0.009) * gladko(PS0 - 0.05, PS0, x) * (1 - gladko(PS1, PS1 + 0.05, x)) * (1 - gladko(0.1, 0.2, -z));
    const sosP = (x, f, k, o) => { const z = -GS(x) * Math.sin(f) * k; return o.set(x, vrh(z) + mesano(reza(x, z), REZA + VS(x), (1 - Math.cos(f) * k) / 2), z); };
    const nSx = hi ? 60 : 28, nSf = hi ? 30 : 14, sx = (i) => XK + (X - XK) * Math.pow(i / nSx, 1.5);
    const uvK = (x, f) => [f / POL, x / 0.6];
    const sosM = P.mreza(zaplate([{ nU: nSx, nV: nSf, sg: -1, P: (i, j, o) => sosP(sx(i), (POL * j) / nSf, 1, o), uv: (i, j) => uvK(sx(i), (POL * j) / nSf) }]), mat(SOS, { roughness: 0.48 }), dod);
    const citMat = mat(0x5b46ac, { map: nitTex, roughness: 0.85, clearcoat: 0.04, sheen: 0.35, sheenColor: new THREE.Color(0x8d7ee0) });
    const sosRez = P.mreza(zaplate([{ nU: nSx, nV: 4, sg: 1, P: (i, j, o) => { sosP(sx(i), 0, 1, _a); sosP(sx(i), POL, 1, _b); o.set(sx(i), mesano(_a.y, _b.y, j / 4), 0); }, uv: (i, j) => [sx(i) / 0.5, j * 0.4] }]), citMat, dod);
    const boki = mat(0xffffff, { map: pikeTex, roughness: 0.75, clearcoat: 0.1 });
    const sosBok = P.mreza(zaplate([{ nU: 5, nV: nSf, sg: 1, P: (i, j, o) => { const f = (POL * j) / nSf, z = -GS(X) * Math.sin(f) * (i / 5); o.set(X, vrh(z) + REZA + (VS(X) * (1 - Math.cos(f) * (i / 5))) / 2, z); }, uv: (i, j) => { const f = (POL * j) / nSf; return [(GS(X) * Math.sin(f) * i) / 3.75, (VS(X) * Math.cos(f) * i) / 7.5]; } }]), boki, dod);
    const crta = (f, n) => { const T = []; for (let i = 0; i <= n; i++) { const u = f ? 1 - i / n : i / n; T.push(sosP(XK + (X - XK) * Math.pow(u, 1.7), f, 1, v3(0, 0, 0))); } return T; };
    const nC = hi ? 90 : 44, konS = [...crta(POL, nC), ...crta(0, nC).slice(1)], NK = normaleCrte(konS); // obris v rezu: zgoraj proti konici in spodaj nazaj

    // ---------- naša celica: ploskve reza, membrana, plasti ----------
    const nX = hi ? 110 : 50, nZ = hi ? 34 : 16, xi = (i) => mesano(-X, X, i / nX);
    const cito = P.mreza(zaplate([{ nU: nX, nV: 8, sg: 1, P: (i, j, o) => o.set(xi(i), mesano(YD, vrh(0), j / 8), 0), uv: (i, j) => [xi(i) / 0.5, mesano(YD, vrh(0), j / 8) / 0.2] }]), citMat, dod);
    const bok = (sg) => ({ nU: nZ, nV: 8, sg: -sg, P: (i, j, o) => { const z = mesano(ZB, 0, i / nZ); o.set(sg * X, mesano(YD, vrh(z), j / 8), z); }, uv: (i, j) => { const z = mesano(ZB, 0, i / nZ); return [z / 0.75, mesano(YD, vrh(z), j / 8) / 0.75]; } });
    const citBok = P.mreza(zaplate([bok(-1), bok(1)]), boki, dod);
    const citZad = P.mreza(zaplate([{ nU: 24, nV: 6, sg: -1, P: (i, j, o) => o.set(mesano(-X, X, i / 24), mesano(YD, vrh(ZB), j / 6), ZB) }, { nU: 24, nV: 4, sg: 1, P: (i, j, o) => o.set(mesano(-X, X, i / 24), YD, mesano(0, ZB, j / 4)) }]), mat(0x4a3a9c, { roughness: 0.85, clearcoat: 0.04 }), dod);
    const mem = P.mreza(zaplate([{ nU: nX, nV: nZ, sg: 1, P: (i, j, o) => { const z = mesano(0, ZB, j / nZ); o.set(xi(i), vrh(z), z); } }]), mat(MEM, { roughness: 0.46 }), dod);
    const crtaX = (y, z, a, b, n) => Array.from({ length: n + 1 }, (_, i) => v3(mesano(a, b, i / n), y, z)), crtaZ = (x) => Array.from({ length: nZ + 1 }, (_, i) => { const z = mesano(0, ZB, i / nZ); return v3(x, vrh(z), z); });
    const OB = crtaX(vrh(0), 0, -X, X, nX), dol = OB.map(() => ({ x: 0, y: -1 }));
    const bokTrak = (sg, a, b, barva) => { const T = crtaZ(sg * X); return { nU: nZ, nV: 1, sg: sg, barva, P: (i, j, o) => o.set(sg * (X + 0.0012), T[i].y - (j ? b : a), T[i].z) }; };
    const memRob = P.mreza(zaplate(PASOVI.flatMap(([a, b, c]) => [trak(OB, dol, a * DM, b * DM, 0.0016, c), bokTrak(-1, a * DM, b * DM, c), bokTrak(1, a * DM, b * DM, c)])), rezMat, dod);
    const sosRob = P.mreza(zaplate(PASOVI.map(([a, b, c]) => trak(konS, NK, a * DM, b * DM, 0.0016, c))), rezMat, dod);

    // ---------- bazalna lamina: zunaj obeh membran, na presledkovnem stiku je prekinjena; na desni je odmaknjena ----------
    const lamMat = mat(LAM, { roughness: 0.75, clearcoat: 0.1, side: THREE.DoubleSide }), LD = (z) => -0.3 + 0.05 * Math.sin(z * 17) + 0.025 * Math.sin(z * 41 + 1), LO = 0.008, LT = 0.0125; // odmik, debelina 50 nm
    const gorX = (T) => T.map(() => ({ x: 0, y: 1 })), lamT = (a, b) => { const T = crtaX(vrh(0), 0, a, b, hi ? 40 : 18); return trak(T, gorX(T), LO, LO + LT, 0.0012); };
    const kosS = (a, b) => { const kjeX = (x) => nC + Math.round(Math.pow(th(x), 1 / 1.7) * nC), i0 = kjeX(a), i1 = kjeX(b); return trak(konS.slice(i0, i1 + 1), NK.slice(i0, i1 + 1), -0.007, -0.0195, 0.0012); };
    const lamRob = P.mreza(zaplate([lamT(-X, LD(0)), lamT(PS1 + 0.06, X), trak(konS.slice(0, nC + 1), NK.slice(0, nC + 1), -0.007, -0.007 - LT, 0.0012), kosS(XK, PS0 - 0.06), kosS(PS1 + 0.06, X)].map((x) => ({ ...x, sg: 1 }))), lamMat, dod);
    const nLx = hi ? 30 : 14, lx = (i, z) => mesano(-X, LD(z), i / nLx);
    const lamPl = P.mreza(zaplate([{ nU: nLx, nV: nZ, sg: 1, P: (i, j, o) => { const z = mesano(0, ZB, j / nZ), x = lx(i, z); o.set(x, vrh(z) + LO + LT, z); } }, { nU: 1, nV: nZ, sg: -1, P: (i, j, o) => { const z = mesano(0, ZB, j / nZ); o.set(LD(z), vrh(z) + LO + (i ? 0 : LT), z); } }]), mat(LAM, { roughness: 0.75, clearcoat: 0.1, transparent: true, opacity: 0.62, side: THREE.DoubleSide }), dod);

    // ---------- goste ploščice in gosta telesca v poševni mreži ----------
    const vozel = (i, j) => { const y = 0.112 - j * DY, x = i * DX; return { i, j, p: v3(x, y, j ? 0.018 : 0.012), k: v3(0, 0, 0), viden: Math.abs(x) < X && y > YD }; };
    const vozli = [], zveze = [];
    for (let j = 0; j <= 4; j++) for (let i = -3; i <= 3; i++) if ((((i + j) % 2) + 2) % 2 === 1) vozli.push(vozel(i, j));
    const najdi = (i, j) => vozli.find((w) => w.i === i && w.j === j);
    for (const w of vozli) for (const di of [-1, 1]) { const b = najdi(w.i + di, w.j + 1); if (b && b.j < 4 && (w.viden || b.viden)) zveze.push([w, b]); }
    // soseda: gosto telesce in dve ploščici v ravnini reza
    const vS = (x, y, j) => ({ i: 9, j, p: v3(x, y, j ? 0.018 : 0.012), k: v3(0, 0, 0), viden: true }), rS = (x, f) => sosP(x, f, 1, v3(0, 0, 0)).y;
    const sN = [vS(0.4, rS(0.4, 0) + VS(0.4) * 0.52, 1), vS(0.72, rS(0.72, POL) - 0.036, 0), vS(0.7, rS(0.7, 0) + 0.034, 0), vS(0.15, rS(0.15, POL) - 0.03, 0)];
    vozli.push(...sN); zveze.push([sN[0], sN[1]], [sN[0], sN[2]], [sN[3], sN[0]]);
    const telesca = vozli.filter((w) => w.viden && w.j), ploscice = vozli.filter((w) => w.viden && !w.j);
    const premakni = (k) => { for (const w of vozli) P.lega(w.p, dod, k, w.k); };
    const nagib = (w) => { if (w.i !== 9) return 0; const f = w === sN[2] ? 0 : POL, e = 0.05; return Math.atan2(rS(w.p.x + e, f) - rS(w.p.x - e, f), 2 * e); };
    const telo = new THREE.SphereGeometry(1, q(26), q(16));
    const gtM = P.primerki(telo, mat(GT, { roughness: 0.4 }), telesca.length, (i, k, o) => { if (i === 0) premakni(k); const w = telesca[i], m = w.i === 9 ? 0.8 : 1; o.position.copy(w.k); o.scale.set(0.115 * m, 0.026 * m, 0.032); }); // 0,9 × 0,2 µm
    const plM = P.primerki(telo, mat(GPL, { roughness: 0.42 }), ploscice.length, (i, k, o) => { const w = ploscice[i], m = w === sN[3] ? 0.4 : w.i === 9 ? 0.7 : 1; o.position.copy(w.k); o.rotation.z = nagib(w); o.scale.set(0.17 * m, 0.024, 0.045); });

    // snop vezi: debeli filamenti med tankimi; ob krčenju se zveza skrajša, dolžine ostanejo
    const LM = 1.28 * um, LA = 0.92 * um, RMI = 0.0056, RAK = 0.0023;
    const TA = [[-0.04, 0.03], [-0.009, 0.016], [0.021, 0.039]], TB = [[0.04, 0.03], [0.009, 0.046], [-0.021, 0.022]], TM = [-0.026, 0, 0.026];
    const rezi = (a, b, k) => { // daljico a–b obreže na kos (stranici ± X in dno se s krčenjem premikata); false = zunaj
      const [s, g] = krci(k), xm = X * s - 0.012, ym = YD * g + 0.004; let t0 = 0, t1 = 1; const dx = b.x - a.x, dy = b.y - a.y;
      for (const [p0, d, m] of [[a.x, dx, xm], [-a.x, -dx, xm], [-a.y, -dy, -ym]]) { if (Math.abs(d) < 1e-9) { if (p0 > m) return false; continue; } const t = (m - p0) / d; if (d > 0) t1 = Math.min(t1, t); else t0 = Math.max(t0, t); }
      if (t1 - t0 < 0.02) return false;
      _t.copy(a); a.lerp(b, t0); b.copy(_t).addScaledVector(_x.set(dx, dy, 0), t1); return true;
    };
    const skrij = (o) => { o.scale.setScalar(1e-6); };
    const snop = (z) => (z[0].i === 9 ? 0.62 : 1); // v ozki konici sosede je snop ožji
    const aktM = P.primerki(new THREE.CylinderGeometry(1, 1, 1, hi ? 7 : 4, 1, false), mat(AKT, { roughness: 0.3, clearcoat: 0.6, ...sij(AKT, 0.3) }), zveze.length * 6, (i, k, o) => {
      const z = zveze[Math.floor(i / 6)], n = i % 6, ob = n > 2, w = z[ob ? 1 : 0], [y, dz] = ob ? TB[n - 3] : TA[n];
      smerVezi(z[0].k, z[1].k); _a.copy(w.k).addScaledVector(_p, y * snop(z)); _a.z += dz; if (ob) _d.negate();
      _b.copy(_a).addScaledVector(_d, LA); if (rezi(_a, _b, k)) med(o, _a, _b, RAK); else skrij(o);
    });
    const osMiozina = (z, y, k) => { smerVezi(z[0].k, z[1].k); _a.copy(z[0].k).add(z[1].k).multiplyScalar(0.5).addScaledVector(_p, y * snop(z)); _a.z += 0.031; _b.copy(_a).addScaledVector(_d, LM / 2); _a.addScaledVector(_d, -LM / 2); return rezi(_a, _b, k); };
    const mioMat = mat(MIO, { roughness: 0.3, clearcoat: 0.7, ...sij(MIO, 0.18) });
    const mioM = P.primerki(new THREE.CylinderGeometry(1, 1, 1, hi ? 9 : 5, 1, false), mioMat, zveze.length * 3, (i, k, o) => { if (osMiozina(zveze[Math.floor(i / 3)], TM[i % 3], k)) med(o, _a, _b, RMI); else skrij(o); });
    // glavice v dveh vrstah (stranska polarnost: na vsaki strani filamenta so nagnjene v svojo smer)
    const NG = hi ? 16 : 8, glM = P.primerki(new THREE.SphereGeometry(1, hi ? 7 : 5, hi ? 5 : 3), mioMat, zveze.length * 3 * NG, (i, k, o) => {
      const n = i % NG, t = (Math.floor(n / 2) + 0.5) / (NG / 2), st = n % 2 ? 1 : -1;
      if (!osMiozina(zveze[Math.floor(i / (3 * NG))], TM[Math.floor(i / NG) % 3], k)) return skrij(o);
      const l = _a.distanceTo(_b); if (l < 0.03) return skrij(o);
      o.position.copy(_a).addScaledVector(_d, l * t + st * 0.004).addScaledVector(_p, st * 0.0068); o.position.z += 0.0025; o.rotation.z = Math.atan2(_d.y, _d.x) + st * 0.9; o.scale.set(0.0058, 0.003, 0.003);
    });

    // vmesni filamenti
    const vez = (a, b, c, n) => new THREE.CatmullRomCurve3([a, ...c, b]), T0 = (x, y, z = 0.006) => v3(x, y, z);
    const vS1 = najdi(-1, 2).p, vS2 = najdi(1, 2).p, vG = najdi(0, 1).p, vD = najdi(0, 3).p, pL = najdi(-1, 0).p, pD = najdi(1, 0).p;
    const ifK = [vez(T0(pL.x - 0.03, pL.y), T0(vS1.x - 0.03, vS1.y), [T0(-0.565, -0.02), T0(-0.545, -0.17)]), vez(T0(pD.x + 0.05, pD.y), T0(vS2.x + 0.04, vS2.y), [T0(0.59, 0), T0(0.575, -0.18)]), vez(T0(vG.x + 0.05, vG.y), T0(vD.x + 0.05, vD.y), [T0(0.2, -0.24), T0(0.21, -0.36)]), vez(T0(vG.x - 0.05, vG.y), T0(vD.x - 0.05, vD.y), [T0(-0.21, -0.23), T0(-0.2, -0.37)]), vez(T0(vS1.x + 0.05, vS1.y), T0(vD.x - 0.09, vD.y), [T0(-0.4, -0.42), T0(-0.25, -0.47)]), vez(T0(vS2.x - 0.05, vS2.y), T0(vD.x + 0.09, vD.y), [T0(0.4, -0.42), T0(0.25, -0.47)])];
    const ifM = P.mreza(V.vlakna(ifK, 0.0032, IF, { sij: 0.45, seg: hi ? 26 : 12, rad: hi ? 5 : 3 }), null, dod);

    // ---------- kaveole: v rezu bučkaste vdolbine, na zunanji strani vrste odprtin med pasovi gostih ploščic ----------
    const bar = (g, c) => { const n = g.attributes.position.count, C = new THREE.Color(c), a = new Float32Array(n * 3); for (let i = 0; i < n; i++) { a[i * 3] = C.r; a[i * 3 + 1] = C.g; a[i * 3 + 2] = C.b; } g.setAttribute("color", new THREE.BufferAttribute(a, 3)); return g; };
    const zlepi = (sez) => V.zdruzi(sez.map(([g]) => g), sez.map(([, c]) => c));
    const RK = 0.0135, TEMNA = 0x241a4a; // zunanji premer 0,11 µm (v resnici 0,07)
    const omega = zlepi([[new THREE.TorusGeometry(RK, 0.0036, hi ? 7 : 4, hi ? 22 : 11, POL * 1.66).rotateZ(POL / 2 + POL * 0.17).translate(0, -DM - RK - 0.007, 0.003), KAV], [new THREE.CircleGeometry(RK, hi ? 20 : 10).translate(0, -DM - RK - 0.007, 0.0026), TEMNA], [new THREE.PlaneGeometry(0.0125, 0.0215).translate(0, -0.0085, 0.0027), TEMNA], ...[-1, 1].map((sg) => [new THREE.CylinderGeometry(0.0028, 0.0028, 0.013, hi ? 6 : 4).translate(sg * 0.0082, -0.0062, 0.003), KAV])]);
    const odprtina = zlepi([[new THREE.TorusGeometry(0.0102, 0.0036, hi ? 6 : 4, hi ? 12 : 7).rotateX(-POL / 2).translate(0, 0.0008, 0), KAV], [new THREE.CircleGeometry(0.0095, hi ? 12 : 7).rotateX(-POL / 2).translate(0, 0.0012, 0), TEMNA]]);
    const omT = []; for (const [a, b] of [[-0.82, -0.7], [-0.31, 0.1], [0.72, 0.82]]) for (let x = a; x <= b; x += 0.047) omT.push(v3(x + 0.006 * (hash(x, 1, 1) - 0.5), vrh(0), 0));
    const odT = [], podSosedo = (x, z) => x > XK - 0.02 && -z < GS(x) + 0.03;
    for (let v = 0; v < 13; v++) { // pas petih vrst kaveol, gladek pas nad gostimi ploščicami, spet pas kaveol
      const z = -0.05 - 0.042 * v; if (v > 5 && v < 9 || z < ZB + 0.03) continue;
      for (let x = -X + 0.03 + (v % 2) * 0.022; x < X - 0.02; x += 0.047) { const xx = x + 0.012 * (hash(x, v, 2) - 0.5), a = Math.abs(Math.abs(xx) - DX); if (podSosedo(xx, z) || v < 3 && a < 0.16 || hash(x, v, 3) < 0.07) continue; odT.push(v3(xx, vrh(z), z)); }
    }
    const kavMat = mat(0xffffff, { vertexColors: true, roughness: 0.35, clearcoat: 0.8 });
    const omM = P.primerki(omega, kavMat, omT.length, (i, k, o) => { P.lega(omT[i], dod, k, o.position); }), odM = P.primerki(odprtina, kavMat, odT.length, (i, k, o) => { P.lega(odT[i], dod, k, o.position); o.rotation.x = Math.asin(odT[i].z / RC); });

    // ---------- sarkoplazemski retikulum: cevke tik pod kaveolami, v rezu in v stiku z njimi ----------
    const srC = (a, b, y0, f) => { const n = Math.max(4, Math.round((b - a) / 0.05)), T = []; for (let i = 0; i <= n; i++) T.push(T0(mesano(a, b, i / n), y0 + 0.011 * Math.sin(i * 1.9 + f), 0.006)); return T; };
    const srP = [srC(-0.3, 0.09, 0.085, 0), srC(-0.82, -0.71, 0.082, 1), srC(0.72, 0.825, 0.084, 2), srC(-0.2, -0.03, 0.05, 1.4)];
    srP.push([T0(-0.2, 0.052), T0(-0.215, 0.07), T0(-0.205, 0.087)], [T0(-0.03, 0.052), T0(-0.012, 0.068), T0(-0.02, 0.087)]);
    const srM = P.mreza(V.zdruzi(srP.flatMap((T) => [cev(T, 0.0085, q(T.length * 5), q(9)), ...[T[0], T.at(-1)].map((p) => new THREE.SphereGeometry(0.0085, q(10), q(8)).translate(p.x, p.y, p.z))])), mat(B.ger, { roughness: 0.32, ...sij(B.ger, 0.1) }), dod);

    // ---------- mitohondrija, prerezana: zunanja in notranja membrana z gubami (kriste) ----------
    const MR = 0.05, ML = 0.115, obm = (r, l, n) => { const T = []; for (let i = 0; i <= n; i++) { const a = -POL / 2 + (POL * i) / n; T.push([l + r * Math.cos(a), r * Math.sin(a)]); } for (let i = 0; i <= n; i++) { const a = POL / 2 + (POL * i) / n; T.push([-l + r * Math.cos(a), r * Math.sin(a)]); } return T; };
    const lik = (r, l, z) => new THREE.ShapeGeometry(new THREE.Shape(obm(r, l, q(14)).map(([x, y]) => new THREE.Vector2(x, y)))).translate(0, 0, z);
    const krs = []; for (let i = 0; i < 9; i++) { const x = -0.13 + 0.0325 * i, sg = i % 2 ? 1 : -1, y = Math.sqrt(Math.max(0, 0.042 ** 2 - Math.max(0, Math.abs(x) - ML) ** 2)); krs.push([cev([v3(x, sg * y, 0.021), v3(x + 0.004, sg * y * 0.3, 0.021), v3(x - 0.002, -sg * y * 0.55, 0.021)], 0.0052, q(10), q(7)), B.krista]); }
    const mito = zlepi([[new THREE.CapsuleGeometry(MR, ML * 2, hi ? 6 : 3, q(20)).rotateZ(POL / 2).scale(1, 1, 0.36), B.mitohondrij], [lik(0.047, ML, 0.0185), 0xffe3a0], [lik(0.042, ML, 0.0192), 0xa85a12], ...krs]);
    const MIT = [[v3(0.0, -0.3, 0.004), 0.06, 0.92], [v3(0.5, -0.095, 0.004), -0.05, 0.78]];
    const mitM = P.primerki(mito, mat(0xffffff, { vertexColors: true, roughness: 0.36 }), MIT.length, (i, k, o) => { P.lega(MIT[i][0], dod, k, o.position); o.rotation.z = MIT[i][1]; o.scale.setScalar(MIT[i][2]); });

    // prosti ribosomi in zrnca glikogena
    const ribT = []; for (let n = 0; n < 4000 && ribT.length < (hi ? 260 : 110); n++) { const x = (rnd() * 2 - 1) * (X - 0.02), y = mesano(YD + 0.02, 0.05, rnd()); if (MIT.some(([p, , m]) => Math.abs(x - p.x) < 0.19 * m && Math.abs(y - p.y) < 0.07) || telesca.some((w) => Math.hypot((x - w.p.x) / 0.14, (y - w.p.y) / 0.045) < 1)) continue; ribT.push(v3(x, y, 0.004)); }
    const ribM = P.mreza(V.pike(ribT, B.ribosomi, 0.0085, 0.35, { lovi: true, prag: 0.006 }), null, dod);

    // ---------- presledkovni stik: koneksoni premostijo zoženo režo med membranama ----------
    const psT = []; for (let v = 0; v < 3; v++) for (let x = PS0 + 0.008; x < PS1 - 0.004; x += 0.0155) psT.push(v3(x + (v % 2) * 0.007, vrh(0), 0.004 - 0.017 * v));
    const kon = new THREE.CylinderGeometry(0.0056, 0.0056, 1, q(12));
    const psM = P.primerki(kon, mat(PS, { roughness: 0.3, clearcoat: 0.9, ...sij(PS, 0.15) }), psT.length, (i, k, o) => { P.lega(psT[i], dod, k, o.position); o.position.y += 0.0045 * krci(k)[1]; o.scale.y = 0.03; });

    // ---------- živčno vlakno z odebelitvijo: prerezana odebelitev z mešički in mitohondrijem ----------
    const ZX = -0.42, ZZ = -0.44, RV = 0.12, OD = 0.2, zr = (d) => { const t = Math.min(1, Math.abs(d) / OD); return Math.max(0.03 + 0.018 * Math.exp(-((d / 0.26) ** 2)), RV * Math.pow(1 - t * t, 0.5)); };
    const zivY = (d) => vrh(ZZ) + LO + LT + 0.03 + zr(d), REZ = 0.022, ZL = -X - ZX, ZD = X - ZX, nD = hi ? 120 : 60, nDa = hi ? 24 : 12;
    const zd = (i) => { const u = i / nD; return u < 0.7 ? mesano(ZL, -ZL, u / 0.7) : mesano(-ZL, ZD, (u - 0.7) / 0.3); };
    const zkot = (d) => (zr(d) > REZ + 0.03 && Math.abs(d) < OD ? Math.asin(REZ / zr(d)) : POL / 2);
    // odebelitev ob krčenju obdrži obliko, tanki del se skrajša s tkivom
    const dodZiv = (p, out) => { const d = p.x - ZX, sg = Math.sign(d), m = Math.min(Math.abs(d), OD), kon0 = sg < 0 ? -ZL : ZD, ost = (kon0 * S1 - OD) / (kon0 - OD), yc = zivY(0); out.x += ZX * S1 + sg * (m + (Math.abs(d) - m) * ost) - p.x * S1; out.y += (yc - RV) * G1 + (p.y - yc + RV) - p.y * G1 + izb(ZX, ZZ); out.z += ZZ * G1 + (p.z - ZZ) - p.z * G1; };
    const zP = (i, j, o) => { const d = zd(i), a0 = zkot(d), a = mesano(POL - a0, a0 + 2 * POL, j / nDa), r0 = zr(d); return o.set(ZX + d, zivY(d) + r0 * Math.cos(a), ZZ + r0 * Math.sin(a)); };
    const zivZun = P.mreza(zaplate([{ nU: nD, nV: nDa, sg: -1, P: zP }, ...[0, nD].map((i0) => ({ nU: 1, nV: nDa, sg: i0 ? -1 : 1, P: (i, j, o) => (i ? zP(i0, j, o) : o.set(ZX + zd(i0), zivY(zd(i0)), ZZ)) }))]), mat(ZIV, { roughness: 0.4, side: THREE.DoubleSide }), dodZiv);
    const zivSir = []; for (let i = 0; i <= 60; i++) { const d = -OD * Math.cos((POL * i) / 60) * 0.965, r0 = zr(d); zivSir.push([d, Math.sqrt(Math.max(0, r0 * r0 - REZ * REZ))]); }
    const zivPl = P.mreza(zaplate([{ nU: 60, nV: 4, sg: 1, P: (i, j, o) => { const [d, h] = zivSir[i]; o.set(ZX + d, zivY(d) + h * (j / 2 - 1), ZZ + REZ); } }]), mat(0x7d9a4a, { roughness: 0.8, clearcoat: 0.05 }), dodZiv);
    const mesT = []; for (let n = 0; n < 5000 && mesT.length < (hi ? 80 : 50); n++) { const d = (rnd() * 2 - 1) * 0.16, y = (rnd() * 2 - 1) * 0.1; if ((d / 0.168) ** 2 + (y / 0.1) ** 2 > 1 || Math.hypot(d * 0.55, y - 0.035) < 0.04 || mesT.some((t) => Math.hypot(t[0] - d, t[1] - y) < 0.0165)) continue; mesT.push([d, y]); }
    const toZ = (d, y, z) => v3(ZX + d, zivY(0) + y, ZZ + z), mesM = P.primerki(new THREE.SphereGeometry(0.0075, q(12), q(8)), mat(B.mesicki, { roughness: 0.3 }), mesT.length, (i, k, o) => { P.lega(toZ(mesT[i][0], mesT[i][1], REZ + 0.003), dodZiv, k, o.position); }); // 60 nm
    const zivMit = P.primerki(new THREE.CapsuleGeometry(0.021, 0.075, hi ? 5 : 2, q(14)).rotateZ(POL / 2).scale(1, 1, 0.6), mat(B.mitohondrij, { roughness: 0.36 }), 1, (i, k, o) => { P.lega(toZ(0, 0.036, REZ + 0.004), dodZiv, k, o.position); });

    // ---------- kolagenski fibrili (premer 50–60 nm, prečna progavost) nad bazalno lamino ----------
    const progaTex = tekstura(32, 8, (u) => { const c = u < 0.42 ? 214 : 255; return [c, c * 0.985, c * 0.96]; }), kolG = [];
    for (let i = 0; i < (hi ? 15 : 9); i++) {
      const sp = i % 3 ? -0.17 : -0.6, z0 = sp + 0.03 * (Math.floor(i / 3) - 2) + 0.012 * (rnd() - 0.5), T = [], f = rnd() * 6, x1 = sp < -0.5 ? X : -0.12 + 0.05 * rnd(), nag = (rnd() - 0.5) * 0.06;
      for (let j = 0; j <= 9; j++) { const x = mesano(-X, x1, j / 9), z = Math.max(ZB + 0.012, z0 + nag * x + 0.014 * Math.sin(x * 7 + f)); T.push(v3(x, vrh(z) + LO + LT + 0.01 + 0.014 * (i % 2) + 0.004 * Math.sin(x * 11 + f), z)); }
      const g = cev(T, 0.0066, hi ? 60 : 22, hi ? 8 : 4), L = new THREE.CatmullRomCurve3(T).getLength(), u = g.attributes.uv; for (let a = 0; a < u.count; a++) u.setXY(a, (u.getX(a) * L) / 0.0335, u.getY(a)); // perioda narisana dvakrat večja (134 nm)
      kolG.push(g);
    }
    const kolU = kolG.flatMap((g) => [...g.attributes.uv.array]), kolZ = V.zdruzi(kolG); kolZ.setAttribute("uv", new THREE.Float32BufferAttribute(kolU, 2));
    const kolM = P.mreza(kolZ, mat(KOL, { map: progaTex, roughness: 0.6, clearcoat: 0.3 }), dod);

    // ---------- deli ----------
    const kje = (p, d = dod) => (k, o) => P.lega(p, d, k, o), zv = zveze.find((z) => z[0].i === -1 && z[0].j === 0 && z[1].i === 0);
    P.del("membrana", "Celična membrana", "Dvosloj fosfolipidov (debelina povečana). Na njej se izmenjujejo pasovi kaveol in gladki pasovi, pod katerimi so goste ploščice; ob krčenju se izboči med njimi.", MEM, [mem, memRob], kje(v3(0.35, vrh(-0.36), -0.36)));
    P.del("bazalna-lamina", "Bazalna lamina", "Plast beljakovin, ki obdaja vsako celico in jo povezuje s kolagenom; na desni je odstranjena, da se vidijo kaveole.", LAM, [lamPl, lamRob], kje(v3(-0.6, vrh(-0.3) + LO + LT, -0.3)), false);
    P.del("citoplazma", "Citoplazma", "Skoraj vso zapolnjujejo filamenti, ki niso zloženi v sarkomere, zato je celica v mikroskopu brez prečnih prog. Na boku izseka so filamenti prerezani počez.", "#5b4bb0", [cito, citBok, citZad], kje(v3(-0.25, -0.49, 0)));
    P.del("goste-ploscice", "Goste ploščice", "Pritrdišča aktinskih filamentov na notranji strani membrane; prek njih se sila prenese na bazalno lamino in vezivo.", GPL, [plM], (k, o) => o.copy(najdi(-1, 0).k).add(v3(0, 0, 0.04)));
    P.del("gosta-telesca", "Gosta telesca", "Sidrišča v citoplazmi z enako vlogo, kot jo imajo Z-linije v progasti mišici; aktinske filamente vežejo z beljakovino alfa-aktinin.", GT, [gtM], (k, o) => o.copy(vozli.find((w) => w.i === 0 && w.j === 1).k).add(v3(0, 0, 0.03)));
    P.del("aktin", "Aktinski filamenti (tanki)", "Pritrjeni so na gosta telesca in ploščice. Med krčenjem se ne skrajšajo, ampak drsijo ob miozinskih filamentih; v resnici jih je okoli enega debelega filamenta do 16.", AKT, [aktM], (k, o) => { smerVezi(zv[0].k, zv[1].k); return o.copy(zv[0].k).addScaledVector(_d, 0.17).addScaledVector(_p, TA[0][0]).add(v3(0, 0, 0.03)); });
    P.del("miozin", "Miozinski filamenti (debeli)", "V resnici so dolgi okoli 1,6 µm, tu so narisani nekoliko krajši. Glavice so po vsej dolžini, na vsaki strani obrnjene v svojo smer; zato filament vleče dolgo pot in se celica močno skrajša.", MIO, [mioM, glM], (k, o) => o.copy(zv[0].k).add(zv[1].k).multiplyScalar(0.5).add(v3(0, 0, 0.034)));
    P.del("vmesni-filamenti", "Vmesni filamenti", "Čvrste niti iz dezmina, ki povezujejo gosta telesca med seboj in z membrano, da se celica krči kot celota.", IF, [ifM], kje(ifK[2].getPoint(0.5)));
    P.del("kaveole", "Kaveole", "Bučkaste vdolbine membrane, široke okoli 70\u00a0nm (tu narisane večje), v vzdolžnih vrstah. V njih so zbrani ionski kanalčki in receptorji, ki sprožijo krčenje.", KAV, [omM, odM], kje(v3(omT[7].x, vrh(0) - 0.036, 0.006)));
    P.del("sarkoplazemski-retikulum", "Sarkoplazemski retikulum", "Gladke cevke tik pod kaveolami; hranijo kalcijeve ione in jih ob signalu sprostijo. T-cevk gladka mišična celica nima.", B.ger, [srM], kje(srP[0][4].clone().add(v3(0, 0, 0.0085))));
    P.del("mitohondriji", "Mitohondriji", "V gubah notranje membrane nastaja ATP za krčenje; pogosto ležijo ob sarkoplazemskem retikulumu, od koder sprejemajo kalcijeve ione.", B.mitohondrij, [mitM], kje(MIT[0][0].clone().add(v3(0, 0, 0.022))));
    P.del("ribosomi", "Ribosomi", "Drobna zrnca, ki po navodilih iz DNK sestavljajo beljakovine, tudi aktin in miozin.", B.ribosomi, [ribM], kje(ribT[12]));
    P.del("presledkovni-stiki", "Presledkovni stiki", "Kanalčki (koneksoni) med sosednjima celicama; tu je reža med membranama široka le 2 do 3 nm. Skoznje prehajajo ioni, zato se vzburjenje širi s celice na celico.", PS, [psM], kje(v3(psT[4].x, vrh(0) + 0.005, 0.009)));
    P.del("sosednje-celice", "Sosednja gladka mišična celica", "Tanka konica sosede leži ob debelejšem delu naše celice; tudi v njej so filamenti pripeti na gosta telesca in ploščice.", SOS, [sosM, sosRez, sosBok, sosRob], kje(sosP(0.55, 2.4, 1, v3(0, 0, 0))), false);
    P.del("kolagen", "Kolagenska vlakna", "Progasti fibrili veziva med celicami (premer 50 do 60 nm); prek njih se sila krčenja prenese na steno organa.", KOL, [kolM], (k, o) => o.fromBufferAttribute(kolM.geometry.attributes.position, 200), false);
    P.del("zivcno-vlakno", "Vlakno avtonomnega živca", "Odebelitev živčnega vlakna nima prave sinapse: prenašalec se razlije čez režo, široko okoli 0,1 µm ali več, in doseže več celic.", ZIV, [zivZun, zivPl, zivMit], kje(v3(ZX + 0.5, zivY(0.5) + zr(0.5), ZZ), dodZiv), false);
    P.del("mesicki", "Mešički s prenašalcem", "Vsebujejo prenašalec, na primer acetilholin ali noradrenalin; ta mišico vzdraži ali sprosti, odvisno od receptorjev.", B.mesicki, [mesM], kje(toZ(mesT[0][0], mesT[0][1], REZ + 0.01), dodZiv));
    P.prikaz = () => {};
    P.preizkus = { um, vrh, reza, PS0, PS1, omM, zivZun, srM, mitM, X, YD, ZB, vozli, telesca, ploscice, zveze, LA, LM, omT, odT, psT, sosP, VS, MIT, mesT, srP, zivY, zr, ZX, ZZ, DX, lega: (p, k) => P.lega(p, dod, k, v3(0, 0, 0)), aktM, mioM };
    return P;
  }

  // ---------- pogleda (izsek nastane šele, ko ga odpremo), nadzor ----------
  const NAST = {
    membrana: { tex: "fino", rf: 90, k: 0.7 }, citoplazma: { tex: "fino", rf: 120, k: 0.9, b: 0.2, lisa: 0.16, f: 10 },
    jedro: { tex: "zrna", rf: 200, k: 1 }, nukleoplazma: { tex: "fino", rf: 200, k: 0.9, lisa: 0.15, f: 20, rough: 0.7, cc: 0 }, jedrce: { tex: "gube", rf: 300, k: 0.8 }, kromatin: { tex: null },
    "gosta-telesca": { tex: "zrna", rf: 220, k: 0.6 }, "goste-ploscice": { tex: "zrna", rf: 220, k: 0.6 }, aktin: { tex: null }, miozin: { tex: null }, mitohondriji: { tex: "gube", rf: 260, k: 0.5 },
    kaveole: { tex: null }, "sarkoplazemski-retikulum": { tex: "fino", rf: 260, k: 0.5 }, "presledkovni-stiki": { tex: null }, mesicki: { tex: null },
    "sosednje-celice": { tex: "fino", rf: 80, k: 0.7 }, kolagen: { tex: null }, "bazalna-lamina": { tex: "vlakna", rf: 150, k: 0.9 }, "zivcno-vlakno": { tex: "fino", rf: 140, k: 0.6 },
  };
  const pogledi = {};
  let pogledId = "celica", krc = 0, cela = false, ucb = null;
  const zdaj = () => pogledi[pogledId];
  function pokazi() {
    if (!pogledi[pogledId]) {
      const P = (pogledi[pogledId] = pogledId === "celica" ? celaCelica() : izsek());
      P.G.traverse((m) => { // rahle razlike v svetlosti med ponovljenimi deli
        if (!m.isInstancedMesh) return;
        const c = new THREE.Color(); for (let i = 0; i < m.count; i++) { const k = 0.9 + 0.18 * hash(i * 1.37, m.count * 0.11, 7); m.setColorAt(i, c.setRGB(k, k, k)); }
      });
      V.poliraj(P.G, P.deli, NAST);
      deli.push(...P.deli);
      if (ucb?.vrednost) ucb.ob(true);
    }
    for (const id in pogledi) pogledi[id].G.visible = id === pogledId;
    if (zdaj().krcenje() !== krc || !zdaj().zgrajen) { zdaj().nastavi(krc); zdaj().zgrajen = true; }
    zdaj().prikaz(cela);
  }
  const izpis = (n) => String(Math.round(n));
  const nadzor = [
    { tip: "izbira", id: "pogled", oznaka: "Pogled", moznosti: [["celica", "Cela celica v tkivu"], ["izsek", "Povečan izsek"]], vrednost: "celica", ponastaviPogled: true, ob: (v) => { pogledId = v === "izsek" ? "izsek" : "celica"; pokazi(); } },
    { tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Cela celica"]], vrednost: "prerez", vidno: () => pogledId === "celica", ob: (v) => { cela = v === "cela"; pokazi(); } },
    { tip: "drsnik", id: "krcenje", oznaka: "Krčenje", min: 0, max: 1, korak: 0.01, vrednost: 0, ob: (v) => { krc = Math.min(1, Math.max(0, +v || 0)); pokazi(); } },
    { tip: "izpis", id: "dolzina", oznaka: "Dolžina celice", vrednost: () => `${izpis(DOLZINA * krci(krc)[0])} µm (sproščena ${DOLZINA} µm)` },
    { tip: "izpis", id: "sirina", oznaka: "Širina celice", vrednost: () => `${izpis(SIRINA * krci(krc)[1])} µm (sproščena ${SIRINA} µm)` },
  ];
  pokazi();
  ucb = V.barveUcbenika(deli, {
    "gosta-telesca": "#3a3a52", "goste-ploscice": "#55557a", aktin: "#d94f4f", miozin: "#4a6fd8", "vmesni-filamenti": "#8fa3cc", "sarkoplazemski-retikulum": "#35c4b0", "presledkovni-stiki": "#f2a65a",
    kaveole: "#c9608a", "sosednje-celice": "#e8a0b4", "bazalna-lamina": "#b9d8c8", kolagen: "#efe3cc", "zivcno-vlakno": "#f5d23c", mesicki: "#e98fb8",
  });
  const z = ctx.zacetek || {};
  for (const n of nadzor) if (n.ob && z[n.id] !== undefined) { n.vrednost = z[n.id]; n.ob(z[n.id]); }
  nadzor.push(ucb);
  Object.defineProperty(group.userData, "preizkus", { enumerable: false, get: () => ({ ...zdaj().preizkus, SKRAJSAJ, DOLZINA, SIRINA, krci }) });

  return {
    group,
    // seznam delov kaže le dele, ki so v trenutnem pogledu in prikazu vidni
    get deli() { return zdaj().deli.filter((d) => d.meshes.some((m) => m.visible)); },
    nadzor,
    oder: "celica",
    pogled: ({ pokoncno } = {}) => (pogledId === "izsek" ? [-0.3, 0.52, 0.8] : pokoncno ? [-0.42, 0.24, 0.87] : [-0.1, 0.12, 0.98]),
    okvir: ({ pokoncno } = {}) => (pogledId === "izsek" ? { sredisce: [0, 0, 0.1], polmer: pokoncno ? 0.92 : 0.82 } : { sredisce: [pokoncno ? -0.05 : 0, 0, 0], polmer: pokoncno ? 1 : 0.87 }),
    get merilo() { return pogledId === "izsek" ? { m: 8e-6, oznaka: "8 µm" } : info.merilo; },
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); });
      odpad.forEach((m) => m.dispose());
    },
  };
}
