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
  opis: "Vretenasta celica brez prečnih prog z enim jedrom v sredini; aktinski in miozinski filamenti med gostimi telesci tvorijo poševno mrežo. Celice ležijo zamaknjeno, zato je debela sredina ene ob tankih konicah sosed. Celica je tu dolga 60 µm (v organih od 30 do 200 µm), filamenti so narisani debelejši in redkejši kot v resnici.",
  poskusi: "Premikaj drsnik »Krčenje« in opazuj, kako se celica skrajša in odebeli, jedro pa nagrbanči.",
  merilo: { m: 64e-6, oznaka: "64 µm" },
};

const SKRAJSAJ = 0.42; // delež skrajšanja pri krčenju = 1 (osamljene celice se lahko skrajšajo še precej bolj)
const DOLZINA = 60, SIRINA = 8.5; // µm, sproščena celica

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
  const mesano = (a, b, t) => a + (b - a) * t;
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
      for (const x of P.deli) x.tocka = x.kje(k).toArray().map((a) => Math.round(a * 1000) / 1000);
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
  // Pogled 1: cela celica med sosedami; 1 enota = 32 µm
  // ====================================================================================================================
  function celaCelica() {
    const um = 1 / 32, P = novPogled(), L2 = (DOLZINA / 2) * um, RM = 4.5 * um, RAZ = 1.4 * RM, GAP = 0.36 * um; // reža med celicami (v resnici 0,05–0,1 µm) je povečana
    // Stolpci celic v šestkotni razporeditvi; v stolpcu si celice sledijo s konico ob konici, sosednji stolpci so zamaknjeni za
    // tretjino dolžine. Ploščina prereza tkiva je zato povsod zapolnjena: ob debeli sredini so tanke konice sosed.
    const stolpci = [], faza = (m, n) => (((m - n) % 3) + 3) % 3;
    for (let n = -3; n <= 2; n++) for (let m = -5; m <= 5; m++) {
      const y0 = (m + n / 2) * RAZ, z0 = n * RAZ * 0.866, sred = !m && !n;
      if (Math.hypot(y0, z0) > 4.2 * RAZ) continue;
      stolpci.push({ m, n, sred, y: y0 + (sred ? 0 : 0.12 * RAZ * (hash(m, n, 1) - 0.5)), z: z0 + (sred ? 0 : 0.1 * RAZ * (hash(m, n, 2) - 0.5)), f: (faza(m, n) * 1.94 * L2) / 3 });
    }
    // Celice stolpca se na konicah prekrivajo (vsaka konica zavije na svojo stran), zato je korak malo manjši od dolžine celice.
    const KOR = 1.94 * L2, vreteno = (d) => { const t = d / L2; return RM * Math.pow(Math.max(0, 1 - t * t), 0.95); };
    const vret = (st, x) => { const a = x - st.f; return vreteno(a - Math.round(a / KOR) * KOR); }; // polmer najdebelejše celice stolpca pri x
    for (const c of stolpci) {
      c.sos = stolpci.filter((b) => b !== c && Math.hypot(b.y - c.y, b.z - c.z) < 1.35 * RAZ).map((b) => { const dy = b.y - c.y, dz = b.z - c.z, d = Math.hypot(dy, dz); return { b, ny: dy / d, nz: dz / d, d }; });
    }
    // Polmer celice stolpca c pri x v smeri kota a (0 = +y, π/2 = +z): vreteno, ki ga sosede sploščijo (meja leži tam, kjer se
    // vreteni enako močno odrivata), minus pol medceličnega prostora.
    function polmer(c, x, a, xc = c.sred ? 0 : undefined) { // xc = središče izbrane celice stolpca (brez: najdebelejša pri x)
      const R = xc === undefined ? vret(c, x) : vreteno(x - xc); if (R <= 0) return 0;
      const ca = Math.cos(a), sa = Math.sin(a), k8 = (r) => { const i = 1 / r, i2 = i * i, i4 = i2 * i2; return i4 * i4; };
      let v = k8(R * 1.06);
      for (const s of c.sos) { const e = ca * s.ny + sa * s.nz; if (e > 0.15) { const w = vret(s.b, x), h = (s.d * s.d + R * R - w * w) / (2 * s.d); v += k8(h / e); } }
      const r = Math.sqrt(Math.sqrt(Math.sqrt(1 / v)));
      return (r * r) / (r + GAP / 2);
    }
    const zavoj = (x, xc) => { if (xc === undefined) return 0; const t = (x - xc) / L2; return Math.sign(t) * 0.75 * um * gladko(0.72, 0.97, Math.abs(t)); }; // leva konica navzdol, desna navzgor
    const SRED = stolpci.find((c) => !c.m && !c.n), POL = Math.PI;
    // rez: ravnina z = 0 v sredini, proti konicama se dvigne iz celice, zato konici ostaneta celi
    const REZ0 = 0.5, rez = (x) => { const a = (Math.abs(x) - REZ0) / 0.2; return a > 0 ? 0.075 * a * a : 0; };
    // kot, pri katerem gre rob reza skozi površino (zgoraj 0 … π/2, spodaj π/2 … π); null = celica je pri x cela
    function kotRoba(x, zgoraj) {
      const c = rez(x), z = (a) => polmer(SRED, x, a) * Math.sin(a);
      if (z(POL / 2) <= c) return null;
      let a = zgoraj ? 0 : POL, b = POL / 2;
      for (let i = 0; i < 22; i++) { const m = (a + b) / 2; if (z(m) < c) a = m; else b = m; }
      return (a + b) / 2;
    }
    const konecReza = (sg) => { let a = 0.5, b = L2; for (let i = 0; i < 30; i++) { const m = (a + b) / 2; if (kotRoba(m * sg, true) === null) b = m; else a = m; } return a * sg; };
    const XL = konecReza(-1), XD = konecReza(1);
    const rob = (x, zgoraj) => { const a = kotRoba(Math.min(XD, Math.max(XL, x)), zgoraj) ?? POL / 2; return polmer(SRED, x, a) * Math.cos(a); }; // y roba reza

    // ---------- izbokline membrane ob krčenju ----------
    const PLO = 4.2 * um; // razmik gostih ploščic vzdolž roba (zgoraj pri k · PLO, spodaj zamaknjene za polovico)
    const val = (x, a) => { const c = Math.cos((2 * POL * x) / PLO), zg = Math.cos(a); return Math.max(0, 0.5 - 0.5 * c * zg + 0.3 * Math.sin(a) * Math.cos((2 * POL * x) / PLO + 3 * a)); };
    const izboci = (c, x, a) => (c === SRED ? (0.15 + 0.2 * Math.max(0, Math.sin(a))) * val(x, a) : (0.12 + 0.3 * Math.max(0, Math.sin(a))) * Math.max(0, 0.45 + 0.55 * Math.sin((2 * POL * x) / (7 * um) + c.f * 9 + 2 * Math.sin(a * 2)))) * um * Math.min(1, (c.sred ? vreteno(x) : vret(c, x)) / (0.4 * RM));
    // jedro se ob krčenju nagrbanči v vijak: v ravnini reza je to val, ki ob robu celice zamre
    const HJ = 8.5 * um, RJ = 1.75 * um, VAL = 1.05 * um, KV = (2 * POL) / (5.6 * um);
    const guba = (x, y) => { const e = 1 - gladko(0.8 * HJ, 1.45 * HJ, Math.abs(x)); return e <= 0 ? 0 : VAL * e * Math.sin(KV * x) * (1 - gladko(0.35, 1, Math.abs(y) / (3.9 * um))); };
    const dodSred = (p, out) => { // vse v srednji celici: guba jedra in izboklina, ki proti sredini zamre
      const r = Math.hypot(p.y, p.z), a = Math.atan2(p.z, p.y), R = polmer(SRED, p.x, a);
      out.y += guba(p.x, p.y);
      if (R > 1e-5 && r > 0.4 * R) { const t = izboci(SRED, p.x, a) * Math.pow(r / R, 6); out.y += Math.cos(a) * t; out.z += Math.sin(a) * t; }
    };
    const dodSos = (c) => (p, out) => { const a = Math.atan2(p.z - c.z, p.y - c.y), r = Math.hypot(p.z - c.z, p.y - c.y) < 1e-6 ? 0 : izboci(c, p.x, a); out.y += Math.cos(a) * r; out.z += Math.sin(a) * r; };

    // ---------- membrana srednje celice: zadaj in ob konicah cela, spredaj pokrov ----------
    const nX = hi ? 200 : 96, nA = hi ? 44 : 20, xs = (i) => mesano(-L2, L2, i / nX);
    const naPov = (c, x, a, out, xc) => { const r = polmer(c, x, a, xc); return out.set(x, c.y + zavoj(x, xc) + r * Math.cos(a), c.z + r * Math.sin(a)); };
    const uvM = (x, a) => [(a / (2 * POL)) * 4, x / (2.4 * um)];
    // obroč pri x: kota roba reza (cela: oba π/2, šiv je spredaj)
    const obr = []; for (let i = 0; i <= nX; i++) { const x = xs(i), z = kotRoba(x, true); obr.push(z === null ? [x, POL / 2, POL / 2] : [x, z, kotRoba(x, false)]); }
    const kotZ = (i, j) => mesano(obr[i][2], obr[i][1] + 2 * POL, j / nA), nP = Math.ceil(nA / 2), kotP = (i, j) => mesano(obr[i][1], obr[i][2], j / nP);
    const memMat = mat(MEM, { map: kavTex, roughness: 0.48 });
    const memZad = P.mreza(zaplate([{ nU: nX, nV: nA, sg: -1, P: (i, j, o) => naPov(SRED, obr[i][0], kotZ(i, j), o), uv: (i, j) => uvM(obr[i][0], kotZ(i, j)) }]), memMat, dodSred);
    const memPok = P.mreza(zaplate([{ nU: nX, nV: nP, sg: -1, P: (i, j, o) => naPov(SRED, obr[i][0], kotP(i, j), o), uv: (i, j) => uvM(obr[i][0], kotP(i, j)) }]), memMat, dodSred);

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
    const nCx = hi ? 170 : 80, nCy = hi ? 8 : 4, cx = (i) => gosto(i, nCx);
    const plosca = (sg) => ({ nU: nCx, nV: nCy, sg, P: (i, j, o) => { const x = cx(i), a = sg * jh(x), b = rob(x, sg > 0); o.set(x, mesano(a, sg > 0 ? Math.max(a, b) : Math.min(a, b), j / nCy), rez(x)); }, uv: (i, j) => { const x = cx(i), a = sg * jh(x), b = rob(x, sg > 0); return [x / (7.2 * um), mesano(a, b, j / nCy) / (2.2 * um)]; } });
    const cito = P.mreza(zaplate([plosca(1), plosca(-1)]), mat(0x5b46ac, { map: nitTex, roughness: 0.85, clearcoat: 0.04, sheen: 0.35, sheenColor: new THREE.Color(0x8d7ee0) }), dodSred);

    // ---------- jedro: polovica za rezom, ovojnica v prerezu, kromatin, jedrce ----------
    const nJ = hi ? 90 : 44, nJa = q(20), jx = (i) => -HJ * Math.cos((POL * i) / nJ);
    const jLup = (f, sg) => ({ nU: nJ, nV: nJa, sg, P: (i, j, o) => { const x = jx(i) * f, r = jh(jx(i)) * f, a = POL + (POL * j) / nJa; o.set(x, r * Math.cos(a), r * Math.sin(a)); } });
    const jMat = mat(B.jedro, { roughness: 0.3 });
    const jZun = P.mreza(zaplate([jLup(1.0, -1)]), jMat, dodSred), nukl = P.mreza(zaplate([jLup(0.975, 1)]), mat(0xa565f0, { roughness: 0.7, clearcoat: 0 }), dodSred);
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
    const NQ = 13, XM = 0.675, VST = 0.42 * um;
    const pasJ = (x) => { const a = Math.abs(x); return Math.max(a < HJ ? jh(x) + 0.3 * um : 0, a < 15.5 * um ? 1.75 * um * (1 - (a / (15.5 * um)) ** 2) : 0); }; // jedro in organeli ob njegovih polih
    const vozli = new Map(), telesca = [], ploscice = [], zveze = [];
    const kl = (m, j) => m * 100 + j;
    for (let m = Math.ceil(-XM / (PLO / 2)); m * PLO / 2 <= XM; m++) {
      const x = (m * PLO) / 2, yz = rob(x, true) - VST, ys = rob(x, false) + VST;
      for (let j = (m % 2 === 0 ? 0 : 1); j <= NQ; j += 2) {
        const y = mesano(yz, ys, j / NQ), rb = j === 0 || j === NQ;
        if (!rb && Math.abs(y) < pasJ(x) + 0.14 * um) continue;
        const u = rb ? 0 : 0.22 * um, w = { m, j, rb, p: v3(x + u * (hash(m, j, 5) - 0.5) * 2, y + u * (hash(m, j, 6) - 0.5), rez(x) + 0.05 * um) };
        w.k = v3(0, 0, 0); vozli.set(kl(m, j), w); (rb ? ploscice : telesca).push(w);
      }
    }
    for (const w of vozli.values()) for (const dj of [-1, 1]) { const b = vozli.get(kl(w.m + 1, w.j + dj)); if (b && !(Math.abs(w.p.x + b.p.x) / 2 < 15.5 * um && Math.abs(w.p.y + b.p.y) / 2 < pasJ((w.p.x + b.p.x) / 2) + 0.05 * um)) zveze.push([w, b]); }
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
      const T = []; for (let j = 0; j <= 6; j++) T.push(na(x0 + PLO * (0.27 + 0.077 * j), (0.52 + 0.1 * Math.sin(j * 2.1 + i)) * um).setZ(rez(x0 + PLO / 2) + 0.05 * um));
      srG.push(cev(T, 0.085 * um, hi ? 20 : 8, q(7))); srT.push(T[3]);
    }
    const kavM = P.primerki(new THREE.SphereGeometry(0.065 * um, q(9), q(6)), mat(KAV, { roughness: 0.3, clearcoat: 0.9 }), kavT.length, (i, k, o) => P.lega(kavT[i], dodSred, k, o.position));
    const srM = P.mreza(V.zdruzi(srG), mat(B.ger, { roughness: 0.35, ...sij(B.ger, 0.1) }), dodSred);

    // ---------- organeli ob polih jedra: mitohondriji, Golgijev aparat, zrnati ER z ribosomi ----------
    const mitK = [], zasedeno = [[-10.6, 0.15, 1.15], [10.7, -0.05, 1.35]]; // [x, y, polmer] v µm: Golgi in zrnati ER
    for (let n = 0; n < 4000 && mitK.length < 15; n++) {
      const x = (rnd() < 0.5 ? -1 : 1) * (9.2 + 5.6 * rnd()), hz = pasJ(x * um) / um - 0.16, y = (rnd() * 2 - 1) * Math.max(0, hz - 0.22), l = 0.4 + 0.3 * rnd();
      if (hz < 0.24 || pasJ((Math.abs(x) + l) * um) / um - 0.16 < Math.abs(y) + 0.2 || Math.abs(x) - l - 0.25 < 8.75 && Math.abs(y) < 1) continue;
      if (zasedeno.some(([a, b, r]) => Math.hypot(x - a, (y - b) * 1.3) < r + l * 0.6 + 0.2) || mitK.some((m) => Math.abs(m.y - y) < 0.56 && Math.abs(m.x - x) < m.l + l + 0.5)) continue;
      mitK.push({ x, y, l, p: v3(x * um, y * um, 0.09 * um), a: (rnd() - 0.5) * 0.25 });
    }
    const mitM = P.primerki(new THREE.CapsuleGeometry(1, 1, hi ? 5 : 2, q(12)), mat(B.mitohondrij, { roughness: 0.36 }), mitK.length, (i, k, o) => { const m = mitK[i]; P.lega(m.p, dodSred, k, o.position); o.rotation.z = POL / 2 + m.a; o.scale.set(0.2 * um, m.l * um * 1.02, 0.2 * um); });
    const lok = (x0, y0, r, a0, a1, n) => { const T = []; for (let i = 0; i <= n; i++) { const a = mesano(a0, a1, i / n); T.push(v3((x0 + r * Math.cos(a)) * um, (y0 + r * Math.sin(a)) * um, 0.06 * um)); } return T; };
    const golG = [0, 1, 2, 3].map((i) => cev(lok(-12.1, 0.15, 1.15 + 0.23 * i, -0.62 + 0.05 * i, 0.62 - 0.05 * i, 6), 0.075 * um, q(16), q(8)));
    for (const [x, y] of [[-10.05, 0.95], [-9.95, 0.35], [-10.05, -0.6], [-11.35, 0.35], [-11.3, -0.25]]) golG.push(new THREE.SphereGeometry(0.1 * um, q(10), q(7)).translate(x * um, y * um, 0.07 * um));
    const golM = P.mreza(V.zdruzi(golG), mat(B.golgi, { roughness: 0.32 }), dodSred);
    const erK = [0, 1, 2, 3, 4].map((i) => { const T = [], d = [1.15, 1.45, 1.5, 1.4, 1.0][i]; for (let j = 0; j <= 6; j++) T.push(v3((10.55 + d * (j / 3 - 1) * 0.85) * um, (-0.05 + (i - 2) * 0.36 + 0.07 * Math.sin(j * 1.7 + 0.5)) * um, 0.05 * um)); return T; });
    const erM = P.mreza(V.zdruzi(erK.map((T) => cev(T, 0.075 * um, q(18), q(7)))), mat(B.zer, { roughness: 0.35 }), dodSred);
    const ribT = []; erK.forEach((T, i) => { const c = new THREE.CatmullRomCurve3(T), n = hi ? 24 : 12; for (let j = 0; j <= n; j++) for (const s of [-1, 1]) { const p = c.getPoint(j / n); ribT.push(v3(p.x, p.y + s * 0.095 * um, p.z + 0.03 * um + 0.01 * um * (i % 2))); } });
    for (let n = 0; n < 6000 && ribT.length < (hi ? 900 : 300); n++) { // prosti ribosomi in glikogen v citoplazmi ob jedru
      const x = (rnd() < 0.5 ? -1 : 1) * (8.8 + 6 * rnd()), y = (rnd() * 2 - 1) * (pasJ(x * um) / um);
      ribT.push(v3(x * um, y * um, 0.015 * um));
    }
    const ribM = P.mreza(V.pike(ribT, B.ribosomi, 0.0042, 0.35, { lovi: true, prag: 0.004 }), null, dodSred);

    // ---------- presledkovni stiki: na mestih, kjer se soseda v ravnini reza dotika celice ----------
    const psK = [];
    for (const [x, zg] of [[-13.6, true], [6.3, true], [16.7, true], [-8.4, false], [4.2, false], [14.7, false]]) { const sg = zg ? 1 : -1, y = rob(x * um, zg); psK.push({ p: v3(x * um, y + sg * (GAP / 2), 0.05 * um), y: v3(x * um, y, 0), sg }); }
    const NK = 9, psM = P.primerki(new THREE.CylinderGeometry(1, 1, 1, q(10), 1, false), mat(PS, { roughness: 0.3, clearcoat: 0.9, ...sij(PS, 0.15) }), psK.length * NK, (i, k, o) => {
      const s = psK[Math.floor(i / NK)], g = krci(k)[1]; P.lega(s.y, dodSred, k, o.position); o.position.y += s.sg * GAP * g * 0.45; o.position.z += 0.05 * um; o.position.x += ((i % NK) - (NK - 1) / 2) * 0.13 * um; o.scale.set(0.047 * um, GAP * g + 0.2 * um, 0.047 * um);
    });

    // ---------- sosednje celice ----------
    const celice = []; // [stolpec, x od, x do, prerezan na začetku, na koncu]
    const MEJA = { 0: 0.965, 1: 0.94, 2: 0.86 };
    for (const c of stolpci) {
      if (c === SRED || c.n > 0 || c.n < -2 || Math.abs(c.y) > 2.35 * RAZ - (c.n ? 0.3 * RAZ : 0)) continue;
      const xb = MEJA[Math.min(2, Math.round(Math.abs(c.y) / RAZ))] - (c.n < -1 ? 0.06 : 0) - 0.02 * (((c.m % 2) + 2) % 2);
      for (let i = -2; i <= 2; i++) { const s = c.f + i * KOR, a = Math.max(-xb, s - L2), b = Math.min(xb, s + L2); if (b - a > 0.05) celice.push({ c, s, a, b, ra: a > s - L2 + 1e-6, rb: b < s + L2 - 1e-6 }); }
    }
    const sosMat = mat(SOS, { map: kavTex, vertexColors: true, roughness: 0.48 }), nSa = hi ? 30 : 14, sosMr = [], sosZap = new Map(), kapZap = [];
    for (const e of celice) {
      const n = Math.max(4, Math.round((e.b - e.a) * (hi ? 58 : 26))), z = { nU: n, nV: nSa, sg: -1, ovoj: true, P: (i, j, o) => naPov(e.c, mesano(e.a, e.b, i / n), POL / 2 + (2 * POL * j) / nSa, o, e.s), uv: (i, j) => uvM(mesano(e.a, e.b, i / n), POL / 2 + (2 * POL * j) / nSa), barva: new THREE.Color().setHSL(0.985 + 0.03 * hash(e.s * 3, e.c.y * 9, e.c.z * 7), 0.35, 0.86 + 0.12 * hash(e.c.y * 5, e.s, e.c.z * 3)) };
      if (!sosZap.has(e.c)) sosZap.set(e.c, []);
      sosZap.get(e.c).push(z);
      for (const [r, x, sg] of [[e.ra, e.a, -1], [e.rb, e.b, 1]]) if (r) for (const [f0, f1] of [[0, 0.93], [0.93, 1]]) kapZap.push({ c: e.c, rob: f0 > 0, z: { nU: 1, nV: nSa, sg: -sg, P: (i, j, o) => { const a = (2 * POL * j) / nSa, rr = polmer(e.c, x, a, e.s) * (i ? f1 : f0); o.set(x, e.c.y + zavoj(x, e.s) + rr * Math.cos(a), e.c.z + rr * Math.sin(a)); }, uv: (i, j) => { const a = (2 * POL * j) / nSa, rr = polmer(e.c, x, a, e.s) * (i ? f1 : f0); return [(rr * Math.cos(a)) / (3.4 * um), (rr * Math.sin(a)) / (3.4 * um)]; } } });
    }
    // vsaka soseda se izboči okoli svoje osi: dodatek poišče stolpec, ki mu točka pripada
    const vStolpcu = (p) => { let m = null, d = 1e9; for (const e of sosZap.keys()) { const h = (p.y - e.y) ** 2 + (p.z - e.z) ** 2 - vret(e, p.x) ** 2; if (h < d) { d = h; m = e; } } return m; };
    const dodVse = (p, out) => { const c = vStolpcu(p); if (c) dodSos(c)(p, out); };
    sosMr.push(P.mreza(zaplate([...sosZap.values()].flat()), sosMat, dodVse));
    sosMr.push(P.mreza(zaplate(kapZap.filter((x) => !x.rob).map((x) => x.z)), mat(0xffffff, { map: pikeTex, roughness: 0.7, clearcoat: 0.15 })));
    sosMr.push(P.mreza(zaplate(kapZap.filter((x) => x.rob).map((x) => ({ ...x.z, barva: 0xb9a4f0 }))), rezMat));

    // ---------- medceličnina spredaj: kolagenska vlakna in živčno vlakno z odebelitvami v žlebu med celicama ----------
    const PREDNJE = [SRED, ...[...sosZap.keys()].filter((c) => c.n === 0)];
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
    for (let i = 0; i < (hi ? 46 : 18); i++) {
      const zleb = [-1.5, 1.5, -1.45, 1.55, -0.95, 1.05][i % 6] * RAZ, x0 = -0.84 + rnd() * 1.3, l = 0.22 + 0.3 * rnd(), y0 = zleb + (rnd() - 0.5) * 0.8 * RAZ, n = (rnd() - 0.5) * 0.3, f = rnd() * 6;
      const m0 = 0.62 * RAZ, y = (x) => { const yy = y0 + n * (x - x0) + 0.006 * Math.sin(x * 38 + f), a = Math.abs(yy); return Math.sign(zleb) * (a < m0 * 1.5 ? m0 * (1 + 0.5 * (a / (1.5 * m0)) ** 3) : a); }; // odprte celice ne prekriva
      if (x0 + l > 0.86) continue;
      kolG.push(cev(gladkaPot(x0, x0 + l, 9, y, 0.05 * um), (0.045 + 0.035 * rnd()) * um, hi ? 22 : 10, hi ? 5 : 3));
    }
    const dodZun = (p, out) => { out.z += 0.3 * um; };
    const kolM = P.mreza(V.zdruzi(kolG), mat(KOL, { roughness: 0.6, clearcoat: 0.3 }), dodZun);
    const zivY = (x) => -1.5 * RAZ + 0.02 * Math.sin(x * 5 + 1), ODE = 7 * um, RV = 0.75 * um; // odebelitve premera 1,5 µm na 7 µm
    const zivPot = new THREE.CatmullRomCurve3(gladkaPot(-0.87, 0.84, 24, zivY, RV * 0.75));
    const zivL = zivPot.getLength(), nZ = hi ? 260 : 130, nZa = hi ? 12 : 7;
    const zivR = (d) => { const e = d - Math.round(d / ODE) * ODE, t = Math.min(1, Math.abs(e) / (1.25 * um)); return Math.max(0.17 * um + 0.12 * um * Math.exp(-((e / (1.6 * um)) ** 2)), RV * Math.sqrt(1 - t * t)); };
    const zivO = []; for (let i = 0; i <= nZ; i++) zivO.push([zivPot.getPointAt(i / nZ), zivPot.getTangentAt(i / nZ), zivR(((i / nZ) - 0.5) * zivL)]);
    const zivTocka = (i, j, o) => { const [p, t, r0] = zivO[i], r = r0, a = (2 * POL * j) / nZa; _a.set(-t.y, t.x, 0).normalize(); _b.crossVectors(t, _a); return o.copy(p).addScaledVector(_a, r * Math.cos(a)).addScaledVector(_b, r * Math.sin(a)); };
    const zivM = P.mreza(zaplate([{ nU: nZ, nV: nZa, sg: -1, ovoj: true, P: zivTocka }, ...[0, nZ].map((k) => ({ nU: 1, nV: nZa, sg: k ? -1 : 1, P: (i, j, o) => (i ? zivTocka(k, j, o) : o.copy(zivO[k][0])) }))]), mat(ZIV, { roughness: 0.4 }), dodZun);

    // ---------- deli ----------
    const kjeS = (p) => (k, o) => P.lega(p, dodSred, k, o), iz = (sez, x, y) => sez.reduce((a, b) => (Math.hypot(b.p.x - x, b.p.y - y) < Math.hypot(a.p.x - x, a.p.y - y) ? b : a));
    const sredZv = zveze.reduce((a, b) => (Math.abs(b[0].p.x + 0.3) + Math.abs(b[0].p.y - 0.05) < Math.abs(a[0].p.x + 0.3) + Math.abs(a[0].p.y - 0.05) ? b : a));
    P.del("membrana", "Celična membrana", "Meja celice iz dvosloja fosfolipidov (debelina povečana). Drobne pike v vzdolžnih vrstah so odprtine kaveol; ob krčenju se membrana med gostimi ploščicami izboči.", MEM, [memZad, memPok, memRob], kjeS(naPov(SRED, 0.8, POL / 2, v3(0, 0, 0))));
    P.del("bazalna-lamina", "Bazalna lamina", "Tanka plast beljakovin, ki obdaja vsako celico in jo povezuje z vezivom; prekinjena je le tam, kjer se celici dotikata s presledkovnim stikom.", LAM, [lamRob], kjeS(v3(OBR[40].x - NO[40].x * 0.1 * um, OBR[40].y - NO[40].y * 0.1 * um, OBR[40].z)), false);
    P.del("citoplazma", "Citoplazma", "Skoraj vso zapolnjujejo filamenti, ki niso zloženi v sarkomere, zato je celica v mikroskopu enakomerna, brez prečnih prog.", "#5b4bb0", [cito], kjeS(v3(-14.9 * um, 0, 0)));
    P.del("jedro", "Jedro", "Eno samo, podolgovato kot cigara, leži v sredini celice; ko se celica skrči, se nagrbanči in je videti kot vijak.", B.jedro, [jZun, jRob], kjeS(v3(0, jh(0), 0)));
    P.del("nukleoplazma", "Nukleoplazma", "Notranjost jedra, v kateri so kromatin in jedrci.", "#a565f0", [nukl], kjeS(v3(0, 0, -0.93 * jh(0))));
    P.del("kromatin", "Kromatin", "Niti DNK, navite na beljakovine; vsebujejo navodila za izdelavo beljakovin, tudi aktina in miozina.", B.kromatin, [krom], (k, o) => o.fromBufferAttribute(krom.geometry.attributes.position, 40));
    P.del("jedrce", "Jedrce", "Telesce v jedru, kjer nastajajo deli ribosomov.", B.jedrce, [jedrce], kjeS(JC[0].clone().add(v3(0, 0, 0.6 * um))));
    P.del("gosta-telesca", "Gosta telesca", "Sidrišča v citoplazmi, na katera so pripeti aktinski filamenti; imajo enako vlogo kot Z-linije v progasti mišici. V vrstah so narazen okoli 2 µm.", GT, [gtM], (k, o) => o.copy(iz(telesca, -0.36, 0.05).k));
    P.del("goste-ploscice", "Goste ploščice", "Pritrdišča na notranji strani membrane; prek njih se sila aktinskih filamentov prenese na membrano, bazalno lamino in vezivo.", GPL, [plM], (k, o) => o.copy(iz(ploscice, 0.13, 0.13).k));
    P.del("aktin", "Aktinski filamenti (tanki)", "Potekajo poševno od gostega telesca proti sosednjemu; v gladki mišici jih je na en miozinski filament veliko več kot v progasti.", AKT, [aktM], (k, o) => { smerVezi(sredZv[0].k, sredZv[1].k); return o.copy(sredZv[0].k).addScaledVector(_d, 0.55 * um).add(v3(0, 0, 0.12 * um)); });
    P.del("miozin", "Miozinski filamenti (debeli)", "Z glavicami vlečejo aktinske filamente z obeh strani; telesci se zato približata, filamenti pa ostanejo enako dolgi.", MIO, [mioM], (k, o) => o.copy(sredZv[0].k).add(sredZv[1].k).multiplyScalar(0.5).add(v3(0, 0, 0.13 * um)));
    P.del("vmesni-filamenti", "Vmesni filamenti", "Čvrste niti iz dezmina, ki povezujejo gosta telesca med seboj in z membrano, da se celica krči kot celota.", IF, [ifM], kjeS(new THREE.CatmullRomCurve3(ifK[10]).getPoint(0.5)));
    P.del("mitohondriji", "Mitohondriji", "Zbrani so predvsem ob polih jedra in dajejo ATP za počasno, a vztrajno krčenje.", B.mitohondrij, [mitM], kjeS(mitK[0].p.clone().add(v3(0, 0, 0.15 * um))));
    P.del("golgi", "Golgijev aparat", "Kup sploščenih vrečk ob polu jedra; dodela beljakovine, ki jih celica izloči, na primer kolagen in elastin za vezivo.", B.golgi, [golM], kjeS(v3((-12.1 + 1.38) * um, 0.15 * um, 0.1 * um)));
    P.del("zrnati-er", "Zrnati endoplazemski retikulum", "Membranske vrečke ob polu jedra, posute z ribosomi; v njih nastajajo beljakovine za izločanje in za membrano.", B.zer, [erM], kjeS(erK[2][3].clone().add(v3(0, 0, 0.07 * um))));
    P.del("ribosomi", "Ribosomi", "Drobna zrnca, ki po navodilih iz DNK sestavljajo beljakovine; sedijo na zrnatem ER ali prosto v citoplazmi.", B.ribosomi, [ribM], kjeS(ribT[20]));
    P.del("sarkoplazemski-retikulum", "Sarkoplazemski retikulum", "Redke gladke cevke tik pod membrano, ob kaveolah; hranijo kalcijeve ione in jih ob signalu sprostijo. T-cevk gladka mišična celica nima.", B.ger, [srM], kjeS(srT[Math.floor(srT.length * 0.3)].clone().add(v3(0, 0, 0.07 * um))));
    P.del("kaveole", "Kaveole", "Drobne vrečaste vdolbine membrane v vrstah med gostimi ploščicami (tu narisane skoraj dvakrat večje); od blizu jih vidiš v povečanem izseku.", KAV, [kavM], kjeS(kavT[Math.floor(kavT.length * 0.12)]));
    P.del("presledkovni-stiki", "Presledkovni stiki", "Gruče kanalčkov med sosednjima celicama; skoznje prehajajo ioni, zato se električni signal širi in se celice krčijo skupaj.", PS, [psM], (k, o) => P.lega(psK[1].y, dodSred, k, o).add(v3(0, GAP / 2, 0.1 * um)));
    P.del("sosednje-celice", "Sosednje gladke mišične celice", "Ležijo tesno skupaj in zamaknjeno: debela sredina ene celice je ob tankih konicah sosed. Na koncih kosa so prerezane počez.", SOS, sosMr, (k, o) => { const c = stolpci.find((s) => s.m === -1 && s.n === 0); return P.lega(naPov(c, 0.25, POL / 2, v3(0, 0, 0)), dodSos(c), k, o); }, false);
    P.del("kolagen", "Kolagenska vlakna", "Vezivo med celicami; nanj se prek membrane prenese sila krčenja, zato se stegne ali stisne cela stena organa.", KOL, [kolM], (k, o) => o.fromBufferAttribute(kolM.geometry.attributes.position, 30), false);
    P.del("zivcno-vlakno", "Vlakno avtonomnega živca", "Končni del živca ima kot biserna ogrlica nanizane odebelitve z mešički prenašalca; ta se razlije po okolici, zato en živec vzdraži več celic. Krčenja ne moremo hoteno nadzorovati.", ZIV, [zivM], (k, o) => P.lega(zivPot.getPointAt(0.5).add(v3(0, 0, RV)), dodZun, k, o), false);

    P.G.position.y = 0.0;
    P.prikaz = (cela) => { memPok.visible = cela; for (const m of [memRob, lamRob, cito, jZun, nukl, jRob, krom, jedrce, gtM, plM, aktM, mioM, ifM, kavM, srM, mitM, golM, erM, ribM, psM]) m.visible = !cela; };
    P.preizkus = { um, polmer, stolpci, SRED, vret, rob, rez, XL, XD, L2, telesca, ploscice, zveze, LA, LM, jh, HJ, RJ, pasJ, mitK, psK, GAP, celice, lega: (p, k) => P.lega(p, dodSred, k, v3(0, 0, 0)), zivR, zivPot, spredaj };
    return P;
  }

  const pogled = { celica: null }; let pogledId = "celica", krc = 0, cela = false;
  const dobi = () => pogled.celica ??= celaCelica();
  const P0 = dobi(); P0.nastavi(0); P0.prikaz(false); deli.push(...P0.deli);
  const nadzor = [
    { tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Cela celica"]], vrednost: "prerez", ob: (v) => { cela = v === "cela"; P0.prikaz(cela); } },
    { tip: "drsnik", id: "krcenje", oznaka: "Krčenje", min: 0, max: 1, korak: 0.01, vrednost: 0, ob: (v) => { krc = Math.min(1, Math.max(0, +v || 0)); P0.nastavi(krc); } },
  ];
  const z = ctx.zacetek || {};
  for (const n of nadzor) if (n.ob && z[n.id] !== undefined) { n.vrednost = z[n.id]; n.ob(z[n.id]); }
  V.poliraj(group, deli, {});
  nadzor.push(V.barveUcbenika(deli, {}));
  group.userData.preizkus = P0.preizkus;
  return { group, get deli() { return deli.filter((d) => d.meshes.some((m) => m.visible)); }, nadzor, oder: "celica", pogled: [-0.1, 0.12, 0.98], dispose() { group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); }); odpad.forEach((m) => m.dispose()); } };
}
