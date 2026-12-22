// Celica koreninskega laska: celica povrhnjice korenine z dolgim cevastim izrastkom med delci prsti.
// Pogodba graditelja: docs/3d.md. THREE pride od kompleta; skupni videz celic iz public/3d/celice-videz.js.
import { videzCelic, BARVE as BV } from "../../celice-videz.js";

export const info = {
  id: "celica-koreninski-lasek",
  naslov: "Celica koreninskega laska",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Celica povrhnjice korenine z dolgim cevastim izrastkom, ki poveča površino za vpijanje vode in mineralnih snovi iz prsti. Lasek je skrajšan: v resnici je lahko dolg do 1 mm, to je 20-krat več od telesa celice. Korenina in prst sta prerezani: pod povrhnjico je skorja, po kateri voda potuje naprej proti žilam, zgoraj so zrnca prsti z vodo in zrakom v porah.",
  poskusi: "Tapni vakuolo in vstop vode z osmozo: zakaj voda teče iz prsti v lasek?",
  merilo: { m: 135e-6, oznaka: "135 µm" },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka";
  const q = (n) => Math.max(3, Math.round(n * (hi ? 1 : 0.55)));
  const gib = ctx.gibanje !== false;
  const group = new THREE.Group();
  const deli = [];
  const odpad = [];
  const V = videzCelic(THREE, { hi, odpad });
  let seme = 31;
  // ---------- orodja (enaka kot v zivalska.js, z dodatki za ploskve in prereze) ----------
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
  const hash = (x, y, z) => { const s = Math.sin(x * 127.1 + y * 311.7 + z * 74.7) * 43758.5453; return s - Math.floor(s); };
  function sum(x, y, z) { // gladek 3D šum vrednosti, -1 … 1
    const xi = Math.floor(x), yi = Math.floor(y), zi = Math.floor(z);
    const xf = x - xi, yf = y - yi, zf = z - zi;
    const u = xf * xf * (3 - 2 * xf), v = yf * yf * (3 - 2 * yf), w = zf * zf * (3 - 2 * zf);
    const l = (a, b, t) => a + (b - a) * t;
    const h = (a, b, c) => hash(xi + a, yi + b, zi + c);
    return 2 * l(l(l(h(0, 0, 0), h(1, 0, 0), u), l(h(0, 1, 0), h(1, 1, 0), u), v),
      l(l(h(0, 0, 1), h(1, 0, 1), u), l(h(0, 1, 1), h(1, 1, 1), u), v), w) - 1;
  }
  const fbm = (x, y, z) => sum(x, y, z) * 0.6 + sum(x * 2.1, y * 2.1, z * 2.1) * 0.3 + sum(x * 4.3, y * 4.3, z * 4.3) * 0.1;
  const gladko = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
  // mat(barva, { …, zrnje: [vrsta, ponovitev u, ponovitev v, jakost] }): mokra, rahlo prosojna organska površina.
  function mat(barva, o = {}) {
    const { zrnje, ...ost } = o;
    const m = new THREE.MeshPhysicalMaterial(Object.assign({
      color: barva, roughness: 0.55, clearcoat: 0.35, clearcoatRoughness: 0.22,
      sheen: 0.35, sheenColor: new THREE.Color(barva).lerp(new THREE.Color(0xffffff), 0.45).multiplyScalar(0.8), sheenRoughness: 0.45,
    }, ost));
    void zrnje; // relief da V.poliraj (skupni videz), ne normalna mapa
    odpad.push(m);
    return m;
  }
  // ---------- debele membrane (debelina je povečana, da je vidna) ----------
  // Plasti na prerezu od notranje (s = 0) do zunanje strani (s = 1): [s0, s1, barva].
  const _bela = new THREE.Color(0xffffff);
  // dvosloj fosfolipidov: temni glavi ob obeh straneh, svetlejši rep v sredini
  const DVOSLOJ = (b) => { const c = new THREE.Color(b); return [[0, 0.2, c.clone().multiplyScalar(0.58)], [0.34, 0.66, c.clone().lerp(_bela, 0.42)], [0.8, 1, c.clone().multiplyScalar(0.58)]]; };
  // dvojna ovojnica (jedro, mitohondrij): dva dvosloja z ozkim presledkom med njima
  const DVOJNA = (b, vmes) => { const c = new THREE.Color(b), g = c.clone().multiplyScalar(0.55), r = c.clone().lerp(_bela, 0.35), v = new THREE.Color(vmes); return [[0, 0.07, g], [0.12, 0.24, r], [0.29, 0.31, g], [0.38, 0.62, v], [0.69, 0.71, g], [0.76, 0.88, r], [0.93, 1, g]]; };
  // celična stena: celulozna vlakna (rahle proge), na zunanji strani temnejša srednja lamela
  const STENA = (b) => { const c = new THREE.Color(b); return [[0, 0.1, c.clone().lerp(_bela, 0.18)], [0.2, 0.42, c.clone()], [0.5, 0.58, c.clone().multiplyScalar(0.9)], [0.66, 0.86, c.clone().lerp(_bela, 0.1)], [0.93, 1, c.clone().multiplyScalar(0.62)]]; };
  function barvaPlasti(plasti, s, out) {
    for (let i = 0; i < plasti.length; i++) {
      const [a, b, c] = plasti[i];
      if (s <= b + 1e-6) return s >= a - 1e-6 || i === 0 ? out.copy(c) : out.copy(plasti[i - 1][2]).lerp(c, (s - plasti[i - 1][1]) / (a - plasti[i - 1][1]));
    }
    return out.copy(plasti[plasti.length - 1][2]);
  }
  const vrsticePlasti = (plasti) => [...new Set(plasti.flatMap(([a, b]) => [a, b]).concat([0, 1]).map((x) => Math.round(x * 1000) / 1000))].sort((a, b) => a - b);
  // Trak prereza med dvema krivuljama: A[i] (notranja) in B[i] (zunanja), normala n; pora(t) → barva pore ali null.
  function trakPlasti(A, B, n, plasti, pora) {
    const S = vrsticePlasti(plasti), C = A.length, pos = [], nor = [], col = [], idx = [], c = new THREE.Color(), p = new THREE.Vector3();
    for (let j = 0; j < S.length; j++) for (let i = 0; i < C; i++) {
      p.copy(A[i]).lerp(B[i], S[j]); pos.push(p.x, p.y, p.z); nor.push(n.x, n.y, n.z);
      const pc = pora && pora(i / (C - 1));
      if (pc && S[j] > 0.01 && S[j] < 0.99) c.copy(pc); else barvaPlasti(plasti, S[j], c);
      col.push(c.r, c.g, c.b);
    }
    // zavoj trikotnikov naj se ujema z normalo
    const m = Math.floor(C / 2), e1 = new THREE.Vector3().subVectors(A[Math.min(C - 1, m + 1)], A[Math.max(0, m - 1)]), e2 = new THREE.Vector3().subVectors(B[m], A[m]);
    const obrni = e1.cross(e2).dot(n) < 0;
    for (let j = 0; j < S.length - 1; j++) for (let i = 0; i < C - 1; i++) {
      const a = j * C + i, b = a + 1, d = a + C, e = d + 1;
      if (obrni) idx.push(a, d, b, b, d, e); else idx.push(a, b, d, b, e, d);
    }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
    g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3));
    g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    g.setIndex(idx);
    return g;
  }
  // Prerez debele lupine na treh ravninah odrezanega osmega dela (x < 0, y > 0, z > 0).
  // rz(d), rn(d): zunanji in notranji polmer v smeri d (|d| = 1); c: središče; zamik: odmik od ravnine proti gledalcu.
  function prerezLupine(rz, rn, plasti, seg, { c = new THREE.Vector3(), pora = null, zamik = 0 } = {}) {
    const ravnine = [
      [(t) => new THREE.Vector3(0, Math.cos(t * Math.PI / 2), Math.sin(t * Math.PI / 2)), new THREE.Vector3(-1, 0, 0)],
      [(t) => new THREE.Vector3(-Math.sin(t * Math.PI / 2), Math.cos(t * Math.PI / 2), 0), new THREE.Vector3(0, 0, 1)],
      [(t) => new THREE.Vector3(-Math.cos(t * Math.PI / 2), 0, Math.sin(t * Math.PI / 2)), new THREE.Vector3(0, 1, 0)],
    ];
    const geos = ravnine.map(([L, n], k) => {
      const A = [], B = [];
      for (let i = 0; i <= seg; i++) { const d = L(i / seg).normalize(); A.push(d.clone().multiplyScalar(rn(d)).add(c).addScaledVector(n, zamik)); B.push(d.clone().multiplyScalar(rz(d)).add(c).addScaledVector(n, zamik)); }
      return trakPlasti(A, B, n, plasti, pora && ((t) => pora(t, k)));
    });
    return zdruziPlasti(geos);
  }
  function zdruziPlasti(geos) {
    const pos = [], nor = [], col = [], idx = []; let off = 0;
    for (const g of geos) {
      const p = g.attributes.position, n = g.attributes.normal, cc = g.attributes.color;
      for (let k = 0; k < p.count; k++) { pos.push(p.getX(k), p.getY(k), p.getZ(k)); nor.push(n.getX(k), n.getY(k), n.getZ(k)); col.push(cc.getX(k), cc.getY(k), cc.getZ(k)); }
      for (let k = 0; k < g.index.count; k++) idx.push(g.index.getX(k) + off);
      off += p.count; g.dispose();
    }
    const out = new THREE.BufferGeometry();
    out.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
    out.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3));
    out.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    out.setIndex(idx);
    return out;
  }
  // pore jedrne ovojnice: na prerezu presledki v obeh membranah na približno enakih razdaljah
  const porePrereza = (n, barva) => { const c = new THREE.Color(barva); return (t, k) => (Math.abs(((t * n + k * 0.37) % 1) - 0.5) < 0.045 && t > 0.04 && t < 0.96 ? c : null); };
  const matPlasti = (o = {}) => { const m = mat(0xffffff, Object.assign({ vertexColors: true, roughness: 0.5, clearcoat: 0.5, clearcoatRoughness: 0.3, sheen: 0.2, side: THREE.DoubleSide }, o)); m.userData.rez = true; return m; };
  // Združi geometrije (z index ali brez) v eno; po želji pobarva vsako z barvo oglišč.
  function zdruzi(geos, barve) {
    const pos = [], nor = [], col = [], idx = [], uv = [];
    let off = 0;
    geos.forEach((g, i) => {
      const tu = g.attributes.uv, p = g.attributes.position, n = g.attributes.normal, gc = g.attributes.color;
      const c = barve && barve[i] != null ? new THREE.Color(barve[i]) : null;
      for (let k = 0; k < p.count; k++) {
        pos.push(p.getX(k), p.getY(k), p.getZ(k));
        nor.push(n.getX(k), n.getY(k), n.getZ(k));
        if (tu) uv.push(tu.getX(k), tu.getY(k)); else { const x = p.getX(k), y = p.getY(k), zz = p.getZ(k); uv.push(0.5 + Math.atan2(zz, x) / (2 * Math.PI), 0.5 + Math.asin(Math.max(-1, Math.min(1, y / (Math.hypot(x, y, zz) || 1)))) / Math.PI); }
        if (c) col.push(c.r, c.g, c.b);
        else if (barve) { if (gc) col.push(gc.getX(k), gc.getY(k), gc.getZ(k)); else col.push(1, 1, 1); }
      }
      if (g.index) for (let k = 0; k < g.index.count; k++) idx.push(g.index.getX(k) + off);
      else for (let k = 0; k < p.count; k++) idx.push(k + off);
      off += p.count;
      g.dispose();
    });
    const out = new THREE.BufferGeometry();
    out.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
    out.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3));
    out.setAttribute("uv", new THREE.Float32BufferAttribute(uv, 2));
    if (barve) out.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    out.setIndex(idx);
    return out;
  }
  // Barve oglišč kot množilnik okoli 1 (material obdrži svojo barvo): rahle lise iz šuma, po želji toplejše/hladnejše.
  // Material mora imeti vertexColors: true in ga ne sme deliti z geometrijo brez barv.
  // mnozi: true pomnoži obstoječe barve oglišč (npr. iz pobarvaj) namesto da jih zamenja.
  function lise(g, { j = 0.14, fr = 3, odtenek = 0.04, temno = null, mnozi = false } = {}) {
    const p = g.attributes.position, a = new Float32Array(p.count * 3), st = mnozi && g.attributes.color;
    for (let i = 0; i < p.count; i++) {
      const x = p.getX(i), y = p.getY(i), z = p.getZ(i), n = fbm(x * fr + 3.1, y * fr - 0.7, z * fr + 1.9), h = sum(x * fr * 0.5 - 4, y * fr * 0.5 + 2, z * fr * 0.5);
      const k = (1 + n * j) * (temno ? temno(x, y, z) : 1);
      a[i * 3] = k * (1 + h * odtenek); a[i * 3 + 1] = k; a[i * 3 + 2] = k * (1 - h * odtenek);
      if (st) { a[i * 3] *= st.getX(i); a[i * 3 + 1] *= st.getY(i); a[i * 3 + 2] *= st.getZ(i); }
    }
    g.setAttribute("color", new THREE.BufferAttribute(a, 3));
    return g;
  }
  // Drobni delci (ribosomi, zrnca, mehurčki) v škatli od a do b, kjer pogoj(p) velja: ikozaedri z rahlo različno barvo in velikostjo.
  function drobci(n, a, b, velikost, material, pogoj, { razlika = 0.25, detajl = 0 } = {}) {
    const m = new THREE.InstancedMesh(new THREE.IcosahedronGeometry(1, detajl), material, n), ob = new THREE.Object3D(), p = new THREE.Vector3(), c = new THREE.Color();
    let k = 0;
    for (let t = 0; t < n * 80 && k < n; t++) {
      p.set(a.x + (b.x - a.x) * rnd(), a.y + (b.y - a.y) * rnd(), a.z + (b.z - a.z) * rnd());
      if (!pogoj(p)) continue;
      ob.position.copy(p); ob.rotation.set(rnd() * 6, rnd() * 6, rnd() * 6);
      ob.scale.set(1, 0.75 + rnd() * 0.4, 0.8 + rnd() * 0.3).multiplyScalar(velikost * (0.6 + rnd() * 0.8)); ob.updateMatrix();
      m.setMatrixAt(k, ob.matrix); const s = 1 + (rnd() * 2 - 1) * razlika; m.setColorAt(k, c.setRGB(s, s, s)); k++;
    }
    m.count = k; m.instanceMatrix.needsUpdate = true; if (m.instanceColor) m.instanceColor.needsUpdate = true;
    m.computeBoundingSphere(); m.computeBoundingBox();
    return m;
  }
  function del(id, ime, opis, barva, meshes, tocka) {
    meshes.forEach((m) => { m.userData.del = id; });
    deli.push({ id, ime, opis, barva, meshes, tocka: tocka.map((x) => Math.round(x * 1000) / 1000) });
  }
  // Ploskev iz parametrov: P(u, v, izhod) za več krp [u0, u1, nu, v0, v1, nv] v eni geometriji.
  // Normale računa numerično iz P, zato se krpe zlepijo brez šivov; geo.userData.osvezi(P) premakne oglišča.
  function ploskev(P, krpe, obrni = false) {
    const pos = [], idx = [], uv = [];
    let off = 0;
    for (const [u0, u1, nu, v0, v1, nv] of krpe) {
      for (let i = 0; i <= nu; i++) for (let j = 0; j <= nv; j++) uv.push(u0 + (u1 - u0) * i / nu, v0 + (v1 - v0) * j / nv);
      for (let i = 0; i < nu; i++) for (let j = 0; j < nv; j++) {
        const a = off + i * (nv + 1) + j, b = a + nv + 1, c = b + 1, d = a + 1;
        if (obrni) idx.push(a, d, b, b, d, c); else idx.push(a, b, d, b, c, d);
      }
      off += (nu + 1) * (nv + 1);
    }
    const n = uv.length / 2;
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(new Float32Array(n * 3), 3));
    g.setAttribute("normal", new THREE.Float32BufferAttribute(new Float32Array(n * 3), 3));
    g.setIndex(idx);
    const A = new THREE.Vector3(), B = new THREE.Vector3(), C = new THREE.Vector3(), D = new THREE.Vector3(), E = new THREE.Vector3(), N = new THREE.Vector3();
    g.userData.uv = uv;
    g.setAttribute("uv", new THREE.Float32BufferAttribute(uv, 2));
    g.userData.osvezi = (Pf) => {
      const p = g.attributes.position.array, no = g.attributes.normal.array, e = 1e-3;
      for (let k = 0; k < n; k++) {
        const u = uv[2 * k], v = uv[2 * k + 1];
        Pf(u, v, A);
        p[3 * k] = A.x; p[3 * k + 1] = A.y; p[3 * k + 2] = A.z;
        Pf(u + e, v, B); Pf(u - e, v, C); B.sub(C);
        Pf(u, v + e, C); Pf(u, v - e, D); C.sub(D);
        N.crossVectors(B, C);
        for (let t = 0, eu = e; t < 4 && N.lengthSq() < 1e-14; t++) {
          // izrojena točka (pol, konica): smer v vzemi na sosednjih krogih
          eu *= 6;
          Pf(u + eu, v, B); Pf(u - eu, v, C); B.sub(C);
          Pf(u + eu, v + e, C); Pf(u + eu, v - e, D); C.sub(D);
          Pf(u - eu, v + e, D); Pf(u - eu, v - e, E); D.sub(E); C.add(D);
          N.crossVectors(B, C);
        }
        if (N.lengthSq() < 1e-16) N.copy(A).normalize();
        N.normalize();
        if (obrni) N.negate();
        no[3 * k] = N.x; no[3 * k + 1] = N.y; no[3 * k + 2] = N.z;
      }
      g.attributes.position.needsUpdate = true;
      g.attributes.normal.needsUpdate = true;
      g.computeBoundingSphere();
    };
    g.userData.osvezi(P);
    return g;
  }
  // Odstrani trikotnike, katerih središče izpolni pogoj f(Vector3) (npr. odprtina, kjer se ploskvi stikata).
  function izrezi(g, f) {
    const p = g.attributes.position, ix = g.index.array, ost = [], c = new THREE.Vector3(), t = new THREE.Vector3();
    for (let i = 0; i < ix.length; i += 3) {
      c.set(0, 0, 0);
      for (let k = 0; k < 3; k++) c.add(t.fromBufferAttribute(p, ix[i + k]));
      if (!f(c.multiplyScalar(1 / 3))) ost.push(ix[i], ix[i + 1], ix[i + 2]);
    }
    g.setIndex(ost);
    return g;
  }
  // Barve oglišč iz funkcije položaja (x, y, z, u, v) -> THREE.Color.
  function pobarvaj(g, f) {
    const p = g.attributes.position, uv = g.userData.uv || [];
    const col = new Float32Array(p.count * 3), c = new THREE.Color();
    for (let k = 0; k < p.count; k++) {
      f(p.getX(k), p.getY(k), p.getZ(k), uv[2 * k], uv[2 * k + 1], c);
      col[3 * k] = c.r; col[3 * k + 1] = c.g; col[3 * k + 2] = c.b;
    }
    g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    return g;
  }
  // Trak med dvema nizoma točk (enako dolgima): ploskev prereza med dvema plastema.
  function pas(A, B) {
    const pos = [], idx = [];
    for (let i = 0; i < A.length; i++) pos.push(A[i].x, A[i].y, A[i].z, B[i].x, B[i].y, B[i].z);
    for (let i = 0; i < A.length - 1; i++) { const a = 2 * i; idx.push(a, a + 1, a + 2, a + 1, a + 3, a + 2); }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
    g.setIndex(idx);
    g.computeVertexNormals();
    return g;
  }
  // Cev vzdolž točk.
  const cev = (pts, r, seg, rad, zaprta = false) => new THREE.TubeGeometry(new THREE.CatmullRomCurve3(pts, zaprta), seg, r, rad, zaprta);
  // Premakni oglišča s funkcijo f(v: Vector3) (spremeni v na mestu) in preračunaj normale.
  function preoblikuj(g, f) {
    const p = g.attributes.position, v = new THREE.Vector3();
    for (let i = 0; i < p.count; i++) { v.fromBufferAttribute(p, i); f(v, i); p.setXYZ(i, v.x, v.y, v.z); }
    g.computeVertexNormals();
    return g;
  }
  const o = new THREE.Object3D();
  // InstancedMesh iz seznama {p, r (Euler ali Quaternion), s (število ali Vector3)}.
  function instance(geo, material, sez) {
    const m = new THREE.InstancedMesh(geo, material, Math.max(1, sez.length));
    m.count = sez.length;
    postaviInstance(m, sez);
    return m;
  }
  function postaviInstance(m, sez) {
    sez.forEach((x, i) => {
      o.position.copy(x.p);
      if (x.r && x.r.isQuaternion) o.quaternion.copy(x.r); else if (x.r) o.rotation.copy(x.r); else o.rotation.set(0, 0, 0);
      if (x.s == null) o.scale.setScalar(1); else if (typeof x.s === "number") o.scale.setScalar(x.s); else o.scale.copy(x.s);
      o.updateMatrix();
      m.setMatrixAt(i, o.matrix);
    });
    m.instanceMatrix.needsUpdate = true;
    m.computeBoundingSphere && m.computeBoundingSphere();
  }
  // Odrezan osmi del: x < 0, y > 0, z > 0 (proti gledalcu levo zgoraj).
  const vIzrezu = (v, c = { x: 0, y: 0, z: 0 }) => v.x < c.x && v.y > c.y && v.z > c.z;

  // Lupina z odrezanim osmim delom; f(smer) vrne polmer v tej smeri.
  function lupina(f, ws, hs) {
    const zg = new THREE.SphereGeometry(1, ws, hs / 2, Math.PI / 2, Math.PI * 1.5, 0, Math.PI / 2);
    const sp = new THREE.SphereGeometry(1, ws, hs / 2, 0, Math.PI * 2, Math.PI / 2, Math.PI / 2);
    const pokr = new THREE.SphereGeometry(1, Math.round(ws / 4), hs / 2, 0, Math.PI / 2, 0, Math.PI / 2);
    const v = new THREE.Vector3();
    // uv v skupnih kotnih enotah krogle (u = φ / 2π, v = θ / π), da se normalna mapa na šivih ujema
    [[zg, 0.25, 0.75, 0.5], [sp, 0, 1, 0], [pokr, 0, 0.25, 0.5]].forEach(([g, u0, su, v0]) => { const t = g.attributes.uv; for (let i = 0; i < t.count; i++) t.setXY(i, u0 + t.getX(i) * su, v0 + t.getY(i) * 0.5); });
    for (const g of [zg, sp, pokr]) {
      const p = g.attributes.position;
      for (let i = 0; i < p.count; i++) {
        v.fromBufferAttribute(p, i).normalize();
        v.multiplyScalar(f(v));
        p.setXYZ(i, v.x, v.y, v.z);
      }
      g.computeVertexNormals();
    }
    return { odprta: zdruzi([zg, sp]), pokrov: pokr };
  }
  // Rob prereza: tri loki na meji odrezanega osmega dela.
  function rob(f, debelina, seg) {
    const loki = [
      (t) => new THREE.Vector3(0, Math.cos(t * Math.PI / 2), Math.sin(t * Math.PI / 2)),
      (t) => new THREE.Vector3(-Math.sin(t * Math.PI / 2), Math.cos(t * Math.PI / 2), 0),
      (t) => new THREE.Vector3(-Math.cos(t * Math.PI / 2), 0, Math.sin(t * Math.PI / 2)),
    ];
    return zdruzi(loki.map((L) => {
      const pts = [];
      for (let i = 0; i <= seg; i++) { const d = L(i / seg).normalize(); pts.push(d.multiplyScalar(f(d) * 0.99)); }
      return new THREE.TubeGeometry(new THREE.CatmullRomCurve3(pts), seg, debelina, q(8), false);
    }));
  }


  // 1 enota = 60 µm. Telo celice: 50 µm × 20 µm; lasek: premer 10 µm.
  // Prerez: odrezana je sprednja polovica (z > 0), ravnina reza z = 0 gleda proti gledalcu.
  const TAU = Math.PI * 2;
  const B = new THREE.Vector3(-0.3, -0.5, 0), AX = 0.42, AY = 0.17, AZ = 0.18, EKS = 4;
  const sp = (x, p) => Math.sign(x) * Math.pow(Math.abs(x), p);
  // telo: u ∈ [0, π] vzdolž osi x, v okoli osi x (y = cos v, z = sin v); v ∈ [π, 2π] je zadnja polovica
  const telo = (d, sredisce = B, ax = AX) => (u, v, out) => {
    const s = Math.sin(u), r = sp(s, 2 / EKS);
    const w = 0.006 * fbm(Math.cos(u) * 3 + sredisce.x * 5, Math.cos(v) * 2, Math.sin(v) * 2);
    return out.set(sredisce.x + (ax - d + w) * sp(-Math.cos(u), 2 / EKS), sredisce.y + (AY - d + w) * r * sp(Math.cos(v), 2 / EKS), sredisce.z + (AZ - d + w) * r * sp(Math.sin(v), 2 / EKS));
  };
  // lasek: cev vzdolž krivulje, polmer se ob dnu razširi, konica je zaobljena
  const krivulja = new THREE.CubicBezierCurve3(new THREE.Vector3(-0.1, -0.37, 0), new THREE.Vector3(-0.08, 0.08, 0), new THREE.Vector3(0.3, 0.45, 0), new THREE.Vector3(0.7, 0.6, 0));
  const L = krivulja.getLength(), RL = 0.085;
  const rL = (s) => {
    const baza = 0.06 * (1 - gladko(0, 0.16, s));
    const k = s > L - RL ? Math.sqrt(Math.max(0, 1 - Math.pow((s - (L - RL)) / RL, 2))) : 1;
    return (RL + baza) * k;
  };
  const _t = new THREE.Vector3(), _nn = new THREE.Vector3(), Z = new THREE.Vector3(0, 0, 1);
  const lasek = (d, konec = L) => (u, psi, out) => {
    const s = Math.min(1, Math.max(0, u)) * konec, t = s / L;
    krivulja.getPointAt(Math.min(1, t), out); krivulja.getTangentAt(Math.min(1, t), _t);
    _nn.crossVectors(Z, _t).normalize();
    let r;
    if (konec < L) { const Rv = RL - d; r = (rL(s) - d) * (s > konec - Rv ? Math.sqrt(Math.max(0, 1 - Math.pow((s - (konec - Rv)) / Rv, 2))) : 1); }
    else r = Math.max(0, rL(s) - d);
    r *= 1 + 0.03 * sum(s * 9, Math.cos(psi) * 1.5, Math.sin(psi) * 1.5);
    return out.addScaledVector(_nn, r * Math.cos(psi)).addScaledVector(Z, r * Math.sin(psi));
  };
  const D_ST = 0.014, D_MEM = 0.019, D_CIT = 0.021, D_VAK = 0.04;
  const LV = L - 0.26; // vakuola sega daleč v lasek, konica je polna citoplazme

  // ---------- oblika celice kot polje razdalj: telo in lasek sta ena sama sklenjena ploskev (znotraj < 0) ----------
  const skatla = (x, y, z, c, ax, ay, az, R) => { const a = Math.abs(x - c.x) - ax + R, b = Math.abs(y - c.y) - ay + R, d = Math.abs(z - c.z) - az + R; return Math.hypot(Math.max(a, 0), Math.max(b, 0), Math.max(d, 0)) + Math.min(Math.max(a, b, d), 0) - R; };
  const osLaska = (konec) => { const out = []; for (let i = 0; i <= 36; i++) { const q0 = krivulja.getPointAt((i / 36) * (konec / L)); out.push([q0.x, q0.y]); } return out; };
  function razdaljaOsi(x, y, z, os) {
    let m = 1e9;
    for (let i = 0; i < os.length - 1; i++) {
      const [ax, ay] = os[i], [bx, by] = os[i + 1], ux = bx - ax, uy = by - ay, t = Math.min(1, Math.max(0, ((x - ax) * ux + (y - ay) * uy) / (ux * ux + uy * uy)));
      m = Math.min(m, (x - ax - ux * t) ** 2 + (y - ay - uy * t) ** 2);
    }
    return Math.sqrt(m + z * z);
  }
  const zlij = (a, b, k) => { const h = Math.max(k - Math.abs(a - b), 0) / k; return Math.min(a, b) - h * h * k * 0.25; };
  const val = (x, y) => 0.005 * fbm(x * 7, y * 7, 1);
  const OS_L = osLaska(L - RL), OS_V = osLaska(LV - (RL - D_VAK));
  const fCel = (x, y, z) => zlij(skatla(x, y, z, B, AX, AY, AZ, 0.11), razdaljaOsi(x, y, z, OS_L) - RL, 0.17) + val(x, y);
  const fVak = (x, y, z) => zlij(skatla(x, y, z, B, AX, AY, AZ, 0.11), razdaljaOsi(x, y, z, OS_V) - RL, 0.17) + val(x, y) + D_VAK;
  const grad = (f, x, y, z, n) => { const e = 1e-3; return n.set(f(x + e, y, z) - f(x - e, y, z), f(x, y + e, z) - f(x, y - e, z), f(x, y, z + e) - f(x, y, z - e)).multiplyScalar(0.5 / e); };
  const _g = new THREE.Vector3();
  // premakne točko na ploskev f = nivo (Newton); vRavnini: ostane pri istem z
  function naPloskev(f, p, nivo = 0, vRavnini = false, n = 3) {
    for (let i = 0; i < n; i++) { grad(f, p.x, p.y, p.z, _g); if (vRavnini) _g.z = 0; const l = _g.lengthSq(); if (l < 1e-6) break; p.addScaledVector(_g, -(f(p.x, p.y, p.z) - nivo) / l); }
    return p;
  }
  // točko organela potisne vsaj d pod površino celice
  const vtisni = (p, d) => (fCel(p.x, p.y, p.z) > -d ? naPloskev(fCel, p, -d) : p);
  // Mreža ploskve f = 0 (surface nets), razdeljena na zadnjo (z ≤ 0) in sprednjo polovico; noter: gleda v notranjost.
  function lupinaPolja(f, [x0, x1, y0, y1, zm], h, noter = false) {
    const nx = Math.ceil((x1 - x0) / h) + 1, ny = Math.ceil((y1 - y0) / h) + 1, nz = 2 * Math.ceil(zm / h) + 2, Z0 = -(nz / 2 - 0.5) * h;
    const F0 = new Float32Array(nx * ny * nz), id = (i, j, k) => i + nx * (j + ny * k), P0 = (i, j, k) => [x0 + i * h, y0 + j * h, Z0 + k * h];
    for (let k = 0; k < nz / 2; k++) for (let j = 0; j < ny; j++) for (let i = 0; i < nx; i++) { const v = f(...P0(i, j, k)); F0[id(i, j, k)] = v; F0[id(i, j, nz - 1 - k)] = v; } // polje je simetrično v z
    const ogl = new Int32Array(nx * ny * nz).fill(-1), T = [];
    const R12 = []; for (let a = 0; a < 8; a++) for (const b of [1, 2, 4]) if (!(a & b)) R12.push([a, a | b]);
    for (let k = 0; k < nz - 1; k++) for (let j = 0; j < ny - 1; j++) for (let i = 0; i < nx - 1; i++) {
      const v = []; for (let a = 0; a < 8; a++) v.push(F0[id(i + (a & 1), j + ((a >> 1) & 1), k + (a >> 2))]);
      const sx = [0, 0, 0]; let n = 0;
      for (const [a, b] of R12) if ((v[a] < 0) !== (v[b] < 0)) { const t = v[a] / (v[a] - v[b]); for (let m = 0; m < 3; m++) { const pa = (a >> m) & 1, pb = (b >> m) & 1; sx[m] += pa + (pb - pa) * t; } n++; }
      if (!n) continue;
      const p = new THREE.Vector3(x0 + (i + sx[0] / n) * h, y0 + (j + sx[1] / n) * h, Z0 + (k + sx[2] / n) * h), sred = k === nz / 2 - 1;
      if (sred) p.z = 0;
      naPloskev(f, p, 0, sred, 2);
      ogl[id(i, j, k)] = T.length; T.push(p);
    }
    const Q = [], c = (i, j, k) => ogl[id(i, j, k)];
    for (let k = 1; k < nz - 1; k++) for (let j = 1; j < ny - 1; j++) for (let i = 1; i < nx - 1; i++) {
      const a = F0[id(i, j, k)] < 0;
      if (a !== F0[id(i + 1, j, k)] < 0) Q.push(a ? [c(i, j - 1, k - 1), c(i, j, k - 1), c(i, j, k), c(i, j - 1, k)] : [c(i, j - 1, k), c(i, j, k), c(i, j, k - 1), c(i, j - 1, k - 1)]);
      if (a !== F0[id(i, j + 1, k)] < 0) Q.push(a ? [c(i - 1, j, k), c(i, j, k), c(i, j, k - 1), c(i - 1, j, k - 1)] : [c(i - 1, j, k - 1), c(i, j, k - 1), c(i, j, k), c(i - 1, j, k)]);
      if (a !== F0[id(i, j, k + 1)] < 0) Q.push(a ? [c(i - 1, j - 1, k), c(i, j - 1, k), c(i, j, k), c(i - 1, j, k)] : [c(i - 1, j, k), c(i, j, k), c(i, j - 1, k), c(i - 1, j - 1, k)]);
    }
    const N = T.map((p) => grad(f, p.x, p.y, p.z, new THREE.Vector3()).normalize().multiplyScalar(noter ? -1 : 1));
    const del1 = (sg) => {
      const nov = new Int32Array(T.length).fill(-1), pos = [], nor = [], uv = [], idx = [];
      const o1 = (a) => { if (nov[a] < 0) { nov[a] = pos.length / 3; pos.push(T[a].x, T[a].y, T[a].z); nor.push(N[a].x, N[a].y, N[a].z); uv.push(T[a].x, T[a].y); } return nov[a]; };
      for (const q4 of Q) { if (q4.some((a) => a < 0 || T[a].z * sg < -1e-6)) continue; const [a, b, d, e] = q4.map(o1); if (noter) idx.push(a, d, b, a, e, d); else idx.push(a, b, d, a, d, e); }
      const g = new THREE.BufferGeometry();
      g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3)); g.setAttribute("uv", new THREE.Float32BufferAttribute(uv, 2));
      g.setIndex(idx);
      return g;
    };
    return { zadaj: del1(-1), spredaj: del1(1) };
  }
  // Sklenjen obris f = 0 v ravnini reza z = 0 (urejene točke).
  function obris(f, [x0, x1, y0, y1], h) {
    const nx = Math.ceil((x1 - x0) / h) + 1, ny = Math.ceil((y1 - y0) / h) + 1, F0 = [], C = new Map(), kl = (i, j) => i * 10000 + j, v = (i, j) => F0[i * ny + j] < 0;
    for (let i = 0; i < nx; i++) for (let j = 0; j < ny; j++) F0.push(f(x0 + i * h, y0 + j * h, 0));
    const povezi = (a, b) => { for (const [m, n] of [[a, b], [b, a]]) { if (!C.has(m)) C.set(m, []); C.get(m).push(n); } };
    for (let i = 1; i < nx - 1; i++) for (let j = 1; j < ny - 1; j++) { if (v(i, j) !== v(i + 1, j)) povezi(kl(i, j - 1), kl(i, j)); if (v(i, j) !== v(i, j + 1)) povezi(kl(i - 1, j), kl(i, j)); }
    const prvi = C.keys().next().value, pot = [prvi]; let prej = null, zdaj = prvi;
    for (;;) { const n = C.get(zdaj).find((x) => x !== prej); if (n === undefined || n === prvi) break; pot.push(n); prej = zdaj; zdaj = n; if (pot.length > 5000) break; }
    let T = pot.map((k) => naPloskev(f, new THREE.Vector3(x0 + (Math.floor(k / 10000) + 0.5) * h, y0 + ((k % 10000) + 0.5) * h, 0), 0, true, 4));
    for (let t = 0; t < 2; t++) T = T.map((p, i) => naPloskev(f, p.clone().multiplyScalar(2).add(T[(i + 1) % T.length]).add(T[(i + T.length - 1) % T.length]).multiplyScalar(0.25), 0, true, 2));
    return T;
  }
  const Z1 = new THREE.Vector3(0, 0, 1);
  const naGlobino = (f, O, d) => { const T = O.map((p) => naPloskev(f, p.clone(), -d, true, 3)); T.push(T[0].clone()); return T; };
  const pasReza = (f, O, d1, d2, plasti, z = 0.0012) => { const g = (T) => T.map((p) => p.setZ(z)); return trakPlasti(g(naGlobino(f, O, d2)), g(naGlobino(f, O, d1)), Z1, plasti); };
  const MEJE = [-0.8, 0.86, -0.74, 0.76, 0.24], H3 = hi ? 0.021 : 0.036, H2 = hi ? 0.013 : 0.03;
  const O_CEL = obris(fCel, MEJE, H2), O_VAK = obris(fVak, MEJE, H2);

  // ---------- celična stena ----------
  const stenaMat = mat(BV.stena, { roughness: 0.5, clearcoat: 0.45, clearcoatRoughness: 0.2, sheen: 0.4 });
  const gStena = lupinaPolja(fCel, MEJE, H3);
  const stena = new THREE.Mesh(gStena.zadaj, stenaMat);
  const stenaPokrov = new THREE.Mesh(gStena.spredaj, stenaMat);
  stenaPokrov.visible = false;
  const stenaRez = new THREE.Mesh(pasReza(fCel, O_CEL, 0, D_ST, STENA(BV.stena)), matPlasti({ roughness: 0.6, clearcoat: 0.25 }));
  group.add(stena, stenaPokrov, stenaRez);

  // ---------- membrana, citoplazma, vakuola ----------
  const membrana = new THREE.Mesh(pasReza(fCel, O_CEL, D_ST, D_MEM, DVOSLOJ(BV.dvosloj)), matPlasti({ roughness: 0.55, clearcoat: 0.25 }));
  // notranje ploskve gledajo navznoter kot prednje (senčenje stikov GTAO vidi le prednje ploskve)
  const citoplazma = new THREE.Mesh(lupinaPolja((x, y, z) => fCel(x, y, z) + D_CIT, MEJE, H3, true).zadaj, mat(0x3d3180, { roughness: 0.6, clearcoat: 0.3 }));
  const oblikaCit = new THREE.Shape(naGlobino(fCel, O_CEL, D_MEM).map((p) => new THREE.Vector2(p.x, p.y)));
  oblikaCit.holes.push(new THREE.Path(O_VAK.map((p) => new THREE.Vector2(p.x, p.y))));
  const citRez = new THREE.Mesh(new THREE.BufferGeometry(), mat(0x5e4ab8, { roughness: 0.6, clearcoat: 0.3, side: THREE.DoubleSide }));
  const vakMat = mat(new THREE.Color(BV.vakuola).multiplyScalar(0.5), { roughness: 0.16, clearcoat: 1, clearcoatRoughness: 0.06, sheen: 0.2, emissive: new THREE.Color(BV.vakuola).multiplyScalar(0.16), transparent: true, opacity: 0.55, depthWrite: false });
  const vakuola = new THREE.Mesh(lupinaPolja(fVak, MEJE, H3, true).zadaj, vakMat);
  vakuola.renderOrder = 2;
  const vakRob = new THREE.Mesh(cev(O_VAK.filter((_, i) => i % 2 === 0), 0.0042, O_VAK.length, q(6), true), mat(0x3fd2e6, { roughness: 0.3, clearcoat: 0.8, clearcoatRoughness: 0.1, emissive: new THREE.Color(0x3fd2e6).multiplyScalar(0.12) }));
  group.add(membrana, citoplazma, citRez, vakuola, vakRob);

  // ---------- jedro blizu konice, mitohondriji, mešički ----------
  // Jedro leži v citoplazmi med vakuolo in konico, prerezano z isto ravnino kot celica.
  const tJ = (L - 0.148) / L;
  const J = krivulja.getPointAt(tJ);
  const ea = 0.062, eb = 0.044, ec = 0.046;
  const oblJ = (d) => (1 + 0.04 * sum(d.x * 2.5 + 3, d.y * 2.5, 1)) / Math.sqrt((d.x / ea) ** 2 + (d.y / eb) ** 2 + (d.z / ec) ** 2);
  const polJ = (k) => { const g = new THREE.SphereGeometry(1, q(40), q(28), Math.PI, Math.PI); return preoblikuj(g, (v) => { const d = v.clone().normalize(); v.copy(d).multiplyScalar(oblJ(d) * k); }); };
  const krogJ = (k, z = 0) => { const T = []; for (let i = 0; i <= q(64); i++) { const a = (i / q(64)) * TAU, d = new THREE.Vector3(Math.cos(a), Math.sin(a), 0); T.push(d.multiplyScalar(oblJ(d) * k).setZ(z)); } return T; };
  const jMat = mat(BV.jedro, { roughness: 0.3, clearcoat: 0.6 });
  const jOut = new THREE.Mesh(polJ(1), jMat);
  const jIn = new THREE.Mesh(polJ(0.87), mat(BV.nukleoplazma, { roughness: 0.6, clearcoat: 0.3, side: THREE.DoubleSide }));
  const jRob = new THREE.Mesh(trakPlasti(krogJ(0.87, 0.0016), krogJ(0.999, 0.0016), Z1, DVOJNA(BV.ovojnica, BV.nukleoplazma), porePrereza(14, 0xd9c4ff)), matPlasti({ roughness: 0.58, clearcoat: 0.2 }));
  const jedrce = new THREE.Mesh(new THREE.SphereGeometry(0.016, q(14), q(10)), mat(BV.jedrce, { roughness: 0.55, clearcoat: 0.4 }));
  jedrce.position.set(-0.012, 0.004, -0.012);
  // kromatin: zvite niti v nukleoplazmi (le zadnja polovica, ki ostane v prerezu)
  const kromK = [];
  for (let i = 0; i < (hi ? 14 : 7); i++) {
    const pts = [], c0 = new THREE.Vector3((rnd() - 0.5) * 0.08, (rnd() - 0.5) * 0.05, -rnd() * 0.035);
    for (let k = 0; k < 6; k++) { c0.add(new THREE.Vector3((rnd() - 0.5) * 0.03, (rnd() - 0.5) * 0.03, (rnd() - 0.5) * 0.02)); const d = c0.clone(); d.z = Math.min(-0.002, d.z); const f = oblJ(d.clone().normalize()) * 0.8; if (d.length() > f) d.setLength(f); pts.push(d); }
    kromK.push(new THREE.CatmullRomCurve3(pts));
  }
  const kromatin = V.vlakna(kromK, 0.0028, BV.kromatin, { sij: 0.25, seg: hi ? 24 : 10, rad: hi ? 5 : 3 });
  const jedro = new THREE.Group();
  jedro.add(jOut, jIn, jRob, jedrce, kromatin);
  jedro.position.copy(J);
  jedro.rotation.z = Math.atan2(krivulja.getTangentAt(tJ).y, krivulja.getTangentAt(tJ).x);
  group.add(jedro);
  {
    // citoplazma na ploskvi reza: med membrano, vakuolo in jedrom
    const c = Math.cos(jedro.rotation.z), sn = Math.sin(jedro.rotation.z);
    oblikaCit.holes.push(new THREE.Path(krogJ(0.99).slice(0, -1).map((p) => new THREE.Vector2(J.x + p.x * c - p.y * sn, J.y + p.x * sn + p.y * c))));
    citRez.geometry = new THREE.ShapeGeometry(oblikaCit).translate(0, 0, 0.0008);
  }
  group.updateMatrixWorld(true);

  // točka v jedru (z rezervo m)
  const _j = new THREE.Vector3(), vJ = (p, m) => { _j.copy(p).sub(J).applyAxisAngle(Z1, -jedro.rotation.z); return (_j.x / (ea + m)) ** 2 + (_j.y / (eb + m)) ** 2 + (_j.z / (ec + m)) ** 2 < 1; };
  const mitSez = [], vezSez = [];
  for (let i = 0; i < (hi ? 46 : 30); i++) {
    // v citoplazmi ob steni; več jih je v lasku in ob konici (aktivni prenos mineralnih snovi)
    let p;
    const psi = Math.PI * (1.08 + rnd() * 0.84);
    if (i < 16) p = telo(0.03)(0.15 + rnd() * 2.8, psi, new THREE.Vector3());
    else { const u = Math.pow(rnd(), 0.6) * 0.96; p = lasek(u * L > LV ? 0.045 : 0.03)(u, psi, new THREE.Vector3()); }
    vtisni(p, 0.032);
    if (vJ(p, 0.02)) { i--; continue; }
    mitSez.push({ p, r: new THREE.Euler(rnd() * 3, rnd() * 3, rnd() * 3), s: 0.8 + rnd() * 0.4 });
  }
  for (let i = 0; i < (hi ? 30 : 18); i++) {
    const u = 1 - rnd() * 0.04, psi = Math.PI * (1.05 + rnd() * 0.9);
    vezSez.push({ p: vtisni(lasek(0.02 + rnd() * 0.04)(u, psi, new THREE.Vector3()), 0.029), s: 0.7 + rnd() * 0.6 });
  }
  const mitohondriji = instance(preoblikuj(new THREE.CapsuleGeometry(0.011, 0.026, q(4), q(10)), (v) => { v.x += 8 * v.y * v.y + 0.0014 * Math.sin(v.y * 220); v.z *= 0.85; }), mat(BV.mitohondrij, { roughness: 0.38, clearcoat: 0.8 }), mitSez);
  const mesicki = instance(new THREE.SphereGeometry(0.008, q(10), q(8)), mat(BV.golgiSvetel, { roughness: 0.3, clearcoat: 0.8, emissive: new THREE.Color(BV.golgiSvetel).multiplyScalar(0.12) }), vezSez);
  group.add(mitohondriji, mesicki);

  // ---------- drobni deli citoplazme: ribosomi, ER, Golgijev aparat, citoskelet, beljakovine v membrani ----------
  // točka v citoplazmi zadnje polovice: d je globina pod zunanjo površino stene
  const vCit = (d) => {
    const psi = Math.PI * (1.06 + rnd() * 0.88);
    if (rnd() < 0.3) return telo(d)(0.2 + rnd() * 2.7, psi, new THREE.Vector3());
    const u = Math.pow(rnd(), 0.7) * 0.97;
    return lasek(u * L > LV ? D_MEM + rnd() * (RL - D_MEM) * 0.9 : d)(u, psi, new THREE.Vector3());
  };
  const nRib = hi ? 1100 : 160;
  const ribosomi = new THREE.InstancedMesh(hi ? new THREE.IcosahedronGeometry(0.0034, 0) : new THREE.OctahedronGeometry(0.0038),
    mat(BV.ribosomi, { roughness: 0.28, clearcoat: 0.9, emissive: new THREE.Color(BV.ribosomi).multiplyScalar(0.22) }), nRib);
  const ribP = [];
  for (let i = 0; i < nRib; i++) {
    const gl = D_MEM + 0.005 + rnd() * (D_VAK - D_MEM - 0.008), p = vtisni(vCit(gl), gl);
    if (vJ(p, 0.004)) { i--; continue; }
    ribP.push(p);
    o.position.copy(p); o.rotation.set(rnd() * 6, rnd() * 6, rnd() * 6); o.scale.setScalar(0.7 + rnd() * 0.6); o.updateMatrix();
    ribosomi.setMatrixAt(i, o.matrix);
  }
  ribosomi.instanceMatrix.needsUpdate = true; ribosomi.computeBoundingSphere();
  // ER: dolge cevke vzdolž laska v plasti citoplazme, ob konici gostejša mreža
  const erK = [];
  for (let i = 0; i < (hi ? 16 : 9); i++) {
    const psi0 = Math.PI * (1.12 + rnd() * 0.76), d = D_MEM + 0.006 + rnd() * 0.01, u0 = rnd() * 0.5, u1 = Math.min(0.99, u0 + 0.25 + rnd() * 0.3), pts = [];
    for (let k = 0; k <= 7; k++) { const u = u0 + (u1 - u0) * k / 7; pts.push(vtisni(lasek(u * L > LV ? d + 0.008 * rnd() : d)(u, psi0 + 0.25 * Math.sin(k * 1.3 + i), new THREE.Vector3()), d)); }
    erK.push(new THREE.CatmullRomCurve3(pts));
  }
  for (let i = 0; i < (hi ? 6 : 3); i++) {
    const v0 = Math.PI * (1.15 + rnd() * 0.7), d = D_MEM + 0.006 + rnd() * 0.01, u0 = 0.2 + rnd() * 1.4, pts = [];
    for (let k = 0; k <= 6; k++) pts.push(vtisni(telo(d)(u0 + k * 0.22, v0 + 0.2 * Math.sin(k + i), new THREE.Vector3()), d));
    erK.push(new THREE.CatmullRomCurve3(pts));
  }
  const er = V.vlakna(erK, 0.0032, BV.zer, { sij: 0.12, seg: hi ? 40 : 16, rad: hi ? 5 : 3 });
  // citoskelet: aktinski snopi vzdolž laska, po katerih se pretaka citoplazma
  const aktK = [];
  for (let i = 0; i < (hi ? 8 : 4); i++) {
    const psi0 = Math.PI * (1.1 + rnd() * 0.8), d = D_MEM + 0.004 + rnd() * 0.008, pts = [];
    for (let k = 0; k <= 10; k++) { const u = 0.03 + 0.92 * k / 10; pts.push(vtisni(lasek(d)(u, psi0 + 0.12 * Math.sin(k * 0.9 + i * 2), new THREE.Vector3()), d)); }
    aktK.push(new THREE.CatmullRomCurve3(pts));
  }
  const citoskelet = V.vlakna(aktK, 0.0014, BV.citoskelet, { sij: 0.45, seg: hi ? 60 : 24, rad: 3 });
  // Golgijev aparat: kupčki ukrivljenih ploščatih cistern v lasku
  const golG = preoblikuj(new THREE.CylinderGeometry(1, 1, 1, q(18), 1), (v) => { v.x *= 0.016; v.z *= 0.011; v.y = v.y * 0.0024 - 900 * (v.x * v.x + v.z * v.z) * 0.12; });
  const golSez = [];
  for (let i = 0; i < (hi ? 7 : 4); i++) {
    const u = 0.35 + rnd() * 0.5, psi = Math.PI * (1.25 + rnd() * 0.5);
    const c = vtisni(lasek(D_MEM + 0.014)(u, psi, new THREE.Vector3()), D_MEM + 0.012), n = lasek(0)(u, psi, new THREE.Vector3()).sub(c).normalize();
    const q0 = new THREE.Quaternion().setFromUnitVectors(new THREE.Vector3(0, 1, 0), n);
    for (let k = 0; k < 4; k++) golSez.push({ p: c.clone().addScaledVector(n, (k - 1.5) * 0.0042), r: q0, s: new THREE.Vector3(1 - Math.abs(k - 1.5) * 0.12, 1, 1 - Math.abs(k - 1.5) * 0.12) });
  }
  const golgi = instance(golG, mat(BV.golgi, { roughness: 0.32, clearcoat: 0.8 }), golSez);
  // beljakovine v membrani (kanalčki za vodo in črpalke za ione) na notranji strani membrane
  const kanT = V.posej(citoplazma, hi ? 420 : 110, (p) => p.z < -0.008);
  const kanalcki = V.beljakovine(kanT, BV.beljakovine, 0.0045, { visina: 1.5 });
  group.add(ribosomi, er, citoskelet, golgi, kanalcki);

  // ---------- sosednja celica povrhnjice in celice skorje (enako prerezane) ----------
  const B2 = new THREE.Vector3(0.43, -0.5, 0);
  function preprosteCelice(sez, barvaStene, jedraKot) {
    const zad = [], spr = [], notri = [], rez = [], jed = [];
    sez.forEach(([cx, cy, ax, ay, az], i) => {
      const c = new THREE.Vector3(cx, cy, 0), f = (x, y, z) => skatla(x, y, z, c, ax, ay, az, Math.min(ax, ay) * 0.72) + 0.006 * fbm(x * 6 + i * 9, y * 6, 2);
      const M = [cx - ax - 0.06, cx + ax + 0.06, cy - ay - 0.06, cy + ay + 0.06, az + 0.05], h = hi ? 0.028 : 0.05, O = obris(f, M, hi ? 0.016 : 0.032);
      const g = lupinaPolja(f, M, h); zad.push(g.zadaj); spr.push(g.spredaj);
      notri.push(lupinaPolja((x, y, z) => f(x, y, z) + 0.034, M, h, true).zadaj);
      rez.push(pasReza(f, O, 0, D_ST, STENA(barvaStene)), pasReza(f, O, D_ST, D_MEM, DVOSLOJ(BV.dvosloj)), pasReza(f, O, D_MEM, 0.034, [[0, 1, new THREE.Color(0x5e4ab8)]]));
      const a = jedraKot[i], p = naPloskev(f, new THREE.Vector3(cx + Math.cos(a) * ax, cy + Math.sin(a) * ay, -0.03), -0.034, false, 4), n = grad(f, p.x, p.y, p.z, new THREE.Vector3()).normalize();
      jed.push({ p, r: new THREE.Quaternion().setFromUnitVectors(new THREE.Vector3(0, 1, 0), n), s: new THREE.Vector3(0.05, 0.022, 0.05) });
    });
    const vakS = mat(new THREE.Color(BV.vakuola).multiplyScalar(0.42), { roughness: 0.25, clearcoat: 0.9, emissive: new THREE.Color(BV.vakuola).multiplyScalar(0.06) });
    const m = [new THREE.Mesh(zdruzi(zad), mat(barvaStene, { roughness: 0.5, clearcoat: 0.4 })), new THREE.Mesh(zdruzi(spr), null), new THREE.Mesh(zdruzi(notri), vakS), new THREE.Mesh(zdruziPlasti(rez), matPlasti({ roughness: 0.6, clearcoat: 0.25 })),
      instance(new THREE.SphereGeometry(1, q(18), q(12)), mat(BV.jedro, { roughness: 0.32, clearcoat: 0.6 }), jed)];
    m[1].material = m[0].material; m[1].visible = false;
    group.add(...m);
    return { m, pokrov: m[1], rez: m[3] };
  }
  const sosed = preprosteCelice([[B2.x, B2.y, 0.288, AY, AZ]], 0x9ccf5c, [1.1]);
  // skorja: okroglaste celice z drobnimi zračnimi prostorčki med njimi
  const SK = [[-0.56, -0.845, 0.183, 0.163, 0.17], [-0.185, -0.85, 0.184, 0.17, 0.18], [0.188, -0.846, 0.18, 0.165, 0.17], [0.557, -0.842, 0.18, 0.16, 0.17]];
  const skorja = preprosteCelice(SK, 0xb4cf7e, [-0.6, 2.4, -2.2, 0.5]);

  // ---------- prst v prerezu: zrnca tesno ob lasku, med njimi voda in zračne pore ----------
  const SR = new THREE.Vector2(0.02, -0.08), RZ = 1.18; // obris izrezanega kosa
  const fKorenina = (x, y) => Math.min(fCel(x, y, 0), skatla(x, y, 0, B2, 0.288, AY, AZ, 0.12));
  const zrna = [];
  {
    const kand = [];
    for (let x = -1.1; x <= 1.2; x += 0.022) for (let y = -0.32; y <= 1.1; y += 0.022) {
      const xx = x + (rnd() - 0.5) * 0.015, yy = y + (rnd() - 0.5) * 0.015, rob = RZ - Math.hypot(xx - SR.x, yy - SR.y);
      if (rob < 0.03) continue;
      const R = Math.min(rob, 0.07 + 0.1 * hash(Math.round(xx * 5), Math.round(yy * 5), 4), fKorenina(xx, yy) - 0.009);
      if (R > 0.026) kand.push([xx, yy, R]);
    }
    while (kand.length && zrna.length < (hi ? 90 : 46)) {
      let m = 0; for (let i = 1; i < kand.length; i++) if (kand[i][2] > kand[m][2]) m = i;
      const [x, y, r0] = kand[m], ravn = [], n = 9 + Math.floor(rnd() * 5);
      if (r0 < 0.026) break;
      for (let k = 0; k < n; k++) { const a = rnd() * TAU, b = (rnd() - 0.5) * 2.2; ravn.push([Math.cos(a) * Math.cos(b), Math.sin(a) * Math.cos(b), Math.sin(b), 0.8 + rnd() * 0.18]); }
      const humus = r0 < 0.05 && rnd() < 0.6;
      zrna.push({ x, y, r: r0, ravn, barva: humus ? 0x4a3524 : [0x9a7650, 0xb08a5a, 0x8f8a7e, 0xa39478, 0xc2a878][Math.floor(rnd() * 5)] });
      for (let i = kand.length - 1; i >= 0; i--) { const k = kand[i]; k[2] = Math.min(k[2], Math.hypot(k[0] - x, k[1] - y) - r0 - 0.004); if (k[2] < 0.026) { kand[i] = kand[kand.length - 1]; kand.pop(); } }
    }
  }
  // polmer oglatega zrna v smeri (dx, dy, dz): presek polprostorov z mehkimi robovi, nikoli večji od r
  const polmerZrna = (g, dx, dy, dz) => { let e = 1; for (const [a, b, c, h] of g.ravn) { const k = dx * a + dy * b + dz * c; if (k > 0.05) e += Math.pow(k / h, 12); } return g.r * Math.pow(e, -1 / 12); };
  const zrnaG = [], zrnaR = [];
  zrna.forEach((g, i) => {
    const nk = hi ? Math.max(14, Math.round(g.r * 220)) : 11, nb = hi ? 7 : 3, cc = new THREE.Color(), lo = new THREE.Vector3();
    const barvaj = (geo, rez) => {
      const p = geo.attributes.position, col = [], sv = new THREE.Color(0xe8dcc0), tm = new THREE.Color(0x2e2116);
      for (let k = 0; k < p.count; k++) {
        lo.fromBufferAttribute(p, k);
        const t = sum(lo.x * 26 + i, lo.y * 26, lo.z * 26), pik = sum(lo.x * 90 + 7, lo.y * 90, lo.z * 90 + i);
        cc.set(g.barva).multiplyScalar((rez ? 1.02 : 0.74) + (rez ? 0.05 : 0.16) * t);
        if (rez) { cc.multiplyScalar(1 - 0.28 * gladko(0.72, 1, Math.hypot(lo.x - g.x, lo.y - g.y) / g.r)); col.push(cc.r, cc.g, cc.b); continue; } // mreža reza je žarkasta: močnejši šum bi risal vrtince
        if (pik > 0.45) cc.lerp(sv, 0.4); else if (pik < -0.5) cc.lerp(tm, 0.35);
        col.push(cc.r, cc.g, cc.b);
      }
      geo.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
      return geo;
    };
    const kup = (u, v, out) => { const b = -v * Math.PI / 2, dx = Math.cos(u) * Math.cos(b), dy = Math.sin(u) * Math.cos(b), dz = Math.sin(b), R = polmerZrna(g, dx, dy, dz) * (1 + 0.03 * sum(dx * 5 + i * 3, dy * 5, dz * 5)); return out.set(g.x + dx * R, g.y + dy * R, dz * R); };
    zrnaG.push(barvaj(ploskev(kup, [[0, TAU, nk, 0, 1, nb]], true), false));
    zrnaR.push(barvaj(ploskev((u, v, out) => { kup(u, 0, out); return out.set(g.x + (out.x - g.x) * v, g.y + (out.y - g.y) * v, 0.0006 * v); }, [[0, TAU, nk, 0, 1, hi ? 5 : 2]], true), true));
  });
  for (const g of zrnaR) { const n = g.attributes.normal; for (let k = 0; k < n.count; k++) n.setXYZ(k, 0, 0, 1); }
  const prst = new THREE.Mesh(zdruzi(zrnaG, zrnaG.map(() => null)), mat(0xffffff, { vertexColors: true, roughness: 0.88, clearcoat: 0.05, sheen: 0.15, side: THREE.DoubleSide }));
  const prstRez = new THREE.Mesh(zdruzi(zrnaR, zrnaR.map(() => null)), mat(0xffffff, { vertexColors: true, roughness: 0.8, clearcoat: 0.1, sheen: 0.15, side: THREE.DoubleSide }));
  prstRez.material.userData.rez = true;
  // Vodni film okoli zrnc in laska: v ozkih porah se zlije (menisk), v širših ostane zrak.
  const razdZrna = (g, x, y) => { const dx = x - g.x, dy = y - g.y, l = Math.hypot(dx, dy) || 1e-6; return l > g.r + 0.09 ? l - g.r : l - polmerZrna(g, dx / l, dy / l, 0); };
  function voda2(x, y) { // [polje vode (< 0 = voda ali snov), razdalja do snovi]
    let a = fKorenina(x, y), m = a;
    for (const g of zrna) { const d = razdZrna(g, x, y); m = Math.min(m, d); a = zlij(a, d, 0.045); }
    return [Math.max(a - 0.0075, Math.hypot(x - SR.x, y - SR.y) - RZ, -0.345 - y), m];
  }
  const vodaTocke = [];
  const vodaG = (() => {
    const h = hi ? 0.0125 : 0.026, x0 = -1.18, y0 = -0.37, nx = Math.ceil(2.4 / h), ny = Math.ceil(1.5 / h), F0 = [], pos = [], nor = [], idx = [], ZV = -0.004; // tik za ploskvijo reza: zrnca in celice vodo prekrijejo, rob ob njih je zato gladek
    for (let i = 0; i <= nx; i++) for (let j = 0; j <= ny; j++) { const [w, m] = voda2(x0 + i * h, y0 + j * h); F0.push(Math.max(w, -m - 0.02)); if (w < -0.004 && m > 0.006 && m < 0.03) vodaTocke.push([x0 + i * h, y0 + j * h]); }
    const T = (x, y, z, nx1, ny1, nz1) => { pos.push(x, y, z); nor.push(nx1, ny1, nz1); return pos.length / 3 - 1; };
    for (let i = 0; i < nx; i++) for (let j = 0; j < ny; j++) {
      const ogl = [[i, j], [i + 1, j], [i + 1, j + 1], [i, j + 1]], v = ogl.map(([a, b]) => F0[a * (ny + 1) + b]);
      if (v.every((a) => a >= 0)) continue;
      const pol = [];
      for (let k = 0; k < 4; k++) {
        const [a, b] = ogl[k], [c, d] = ogl[(k + 1) % 4], va = v[k], vb = v[(k + 1) % 4];
        if (va < 0) pol.push([x0 + a * h, y0 + b * h]);
        if ((va < 0) !== (vb < 0)) { const t = va / (va - vb), p = [x0 + (a + (c - a) * t) * h, y0 + (b + (d - b) * t) * h]; pol.push(p); }
      }
      const c = pol.map(([x, y]) => T(x, y, ZV, 0, 0, 1));
      for (let k = 1; k < c.length - 1; k++) idx.push(c[0], c[k], c[k + 1]);
    }
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3)); g.setIndex(idx);
    return g;
  })();
  const voda = new THREE.Mesh(vodaG, mat(0x4a9cf5, { roughness: 0.12, clearcoat: 1, clearcoatRoughness: 0.05, transparent: true, opacity: 0.5, depthWrite: false, side: THREE.DoubleSide }));
  voda.renderOrder = 4;
  group.add(prst, prstRez, voda);

  // ---------- mineralni ioni: redki v vodi prsti, zgoščeni v vakuoli (zato jih mora celica črpati) ----------
  const ionSez = [], ionB = [0xb46cff, 0x54e08a, 0xffb347];
  for (let i = 0; i < (hi ? 70 : 26) && vodaTocke.length; i++) { const [x, y] = vodaTocke[Math.floor(rnd() * vodaTocke.length)]; ionSez.push({ p: new THREE.Vector3(x, y, 0.001), s: 1 }); }
  const nZunaj = ionSez.length;
  for (let t = 0; t < 4000 && ionSez.length < nZunaj + (hi ? 240 : 70); t++) {
    const x = -0.72 + rnd() * 1.5, y = -0.66 + rnd() * 1.35, z = -rnd() * 0.13;
    if (fVak(x, y, z) < -0.01) ionSez.push({ p: new THREE.Vector3(x, y, z), s: 1 });
  }
  const ioni = instance(new THREE.SphereGeometry(0.0062, hi ? 8 : 5, hi ? 6 : 4), mat(0xffffff, { roughness: 0.3, clearcoat: 0.8 }), ionSez);
  ionSez.forEach((_, i) => ioni.setColorAt(i, new THREE.Color(ionB[i % 3])));
  ioni.renderOrder = 5;
  group.add(ioni);

  // ---------- molekule vode: iz prsti skozi steno in membrano v vakuolo, nato skozi celico v skorjo ----------
  const poti = [], vT = (x, y, z = -0.02) => new THREE.Vector3(x, y, z);
  [[0.94, 0], [0.8, Math.PI], [0.66, 0], [0.52, Math.PI], [0.38, 0], [0.26, Math.PI]].forEach(([u, psi], i) => {
    const ob = (du, d) => naPloskev(fCel, lasek(0)(Math.min(1, u + du), psi, new THREE.Vector3()), -d, true, 4);
    const os = (t) => krivulja.getPointAt(Math.min(LV / L - 0.05, t)).setZ(-0.02), sk = SK[i % 2 ? 1 : 0], izh = sk[0] + (i % 3 - 1) * 0.06;
    const pot = [ob(0.05, -0.01), ob(0, -0.006), ob(-0.02, D_VAK + 0.012), os(u - 0.12)];
    for (let t = u - 0.3; t > 0.06; t -= 0.2) pot.push(os(t));
    pot.push(vT(-0.14, -0.42), vT((izh - 0.14) / 2, -0.52), vT(izh, -0.64), vT(izh, -0.74), vT(sk[0], -0.87), vT(sk[0] + 0.03, -0.97));
    const kr = new THREE.CatmullRomCurve3(pot);
    for (let k = 0; k < 7; k++) poti.push({ pot: kr, f: (k + rnd() * 0.5) / 7, z: -rnd() * 0.012 });
  });
  const molekule = new THREE.InstancedMesh(new THREE.SphereGeometry(0.0105, q(10), q(8)), mat(0x2f86ff, { roughness: 0.2, clearcoat: 1, emissive: 0x0e3a8c }), poti.length);
  molekule.renderOrder = 5;
  const _m = new THREE.Vector3();
  function postaviMolekule(t) {
    poti.forEach((p, i) => {
      const u = (((p.f + t * 0.045) % 1) + 1) % 1; // t je lahko ob prvi sličici rahlo negativen (scena.js dt)
      p.pot.getPointAt(u, _m); _m.z += p.z;
      o.position.copy(_m); o.rotation.set(0, 0, 0); o.scale.setScalar(Math.max(0.0001, gladko(0, 0.05, u) * (1 - gladko(0.93, 1, u)))); o.updateMatrix();
      molekule.setMatrixAt(i, o.matrix);
    });
    molekule.instanceMatrix.needsUpdate = true;
  }
  postaviMolekule(0.5);
  molekule.computeBoundingSphere();
  group.add(molekule);

  // ---------- deli ----------
  const tL = (u, psi, d) => lasek(d)(u, psi, new THREE.Vector3()).toArray();
  del("stena", "Celična stena", "Tanka in prožna stena iz celuloze; voda z raztopljenimi snovmi zlahka pronica skozi njo.", BV.stena,
    [stena, stenaPokrov, stenaRez], tL(0.55, 0, 0.004));
  del("membrana", "Celična membrana", "Polprepustna meja celice tik ob steni: vodo prepušča z osmozo, mineralne snovi pa celica črpa skoznjo z aktivnim prenosom. Debelina membrane je povečana.", BV.dvosloj,
    [membrana], tL(0.35, Math.PI, (D_ST + D_MEM) / 2));
  del("citoplazma", "Citoplazma", "Tanka plast žive snovi ob steni; na konici laska je je največ, ker lasek tam raste.", "#5e4ab8",
    [citoplazma, citRez], tL(0.97, Math.PI, 0.03));
  del("vakuola", "Vakuola", "Velika vakuola s celičnim sokom sega daleč v lasek; ker je sok bolj koncentriran od vode v prsti, voda vstopa v celico.", BV.vakuola,
    [vakuola], telo(D_VAK)(1.2, Math.PI * 1.5, new THREE.Vector3()).toArray());
  del("tonoplast", "Tonoplast", "Membrana, ki obdaja vakuolo; v njej so kanalčki, skozi katere voda iz citoplazme vstopa v vakuolo.", "#3fd2e6",
    [vakRob], O_VAK.reduce((a, b) => (b.y - b.x * 0.3 < a.y - a.x * 0.3 ? b : a)).toArray());
  del("jedro", "Jedro", "Jedro z DNK se pomakne blizu konice laska in usmerja njegovo rast.", BV.jedro, [jOut, jIn], [J.x + 0.02, J.y + 0.01, 0.002]);
  del("jedrna-ovojnica", "Jedrna ovojnica", "Dvojna membrana okoli jedra (v prerezu dve plasti s presledkom); skozi pore potujejo snovi med jedrom in citoplazmo.", BV.ovojnica,
    [jRob], jRob.localToWorld(new THREE.Vector3(-ea * 0.93, 0, 0.0016)).toArray());
  del("kromatin", "Kromatin", "Niti DNK, navite okoli beljakovin; v njih so zapisana navodila za vse beljakovine celice.", BV.kromatin,
    [kromatin], kromatin.localToWorld(kromK[0].getPoint(0.5)).toArray());
  del("jedrce", "Jedrce", "Gosto območje v jedru, kjer nastajajo deli ribosomov.", BV.jedrce, [jedrce], jedrce.getWorldPosition(new THREE.Vector3()).toArray());
  del("mitohondrij", "Mitohondrij", "Daje energijo (ATP) za aktivni prenos mineralnih snovi iz prsti v celico, zato jih je v lasku veliko.", BV.mitohondrij,
    [mitohondriji], mitSez[20].p.toArray());
  del("mesicki", "Mešički za rast laska", "Majhni mešički nosijo snovi za novo steno na konico, kjer se lasek podaljšuje.", BV.golgiSvetel,
    [mesicki], vezSez[0].p.toArray());
  del("golgijev-aparat", "Golgijev aparat", "Kupčki sploščenih cistern; predelajo snovi za novo steno in jih v mešičkih pošljejo proti konici laska.", BV.golgi,
    [golgi], golSez[1].p.toArray());
  del("er", "Endoplazemski retikulum", "Mreža membranskih cevk v citoplazmi; v njej nastajajo beljakovine in maščobe za membrano.", BV.zer, [er], erK[0].getPoint(0.5).toArray());
  del("ribosomi", "Ribosomi", "Drobna zrnca, ki po navodilih iz DNK sestavljajo beljakovine, tudi črpalke in kanalčke v membrani.", BV.ribosomi, [ribosomi], ribP[0].toArray());
  del("citoskelet", "Citoskelet", "Aktinska vlakna vzdolž laska; po njih se pretaka citoplazma in potujejo mešički proti konici.", BV.citoskelet,
    [citoskelet], aktK[0].getPoint(0.5).toArray());
  del("kanalcki", "Kanalčki in črpalke", "Beljakovine v membrani: skozi kanalčke za vodo (akvaporine) teče voda, črpalke pa z ATP prenašajo mineralne ione v celico.", BV.beljakovine,
    [kanalcki], (kanT.find((t) => t.p.y > 0.15 && t.p.z < -0.04) || kanT[0]).p.toArray());
  del("sosednja-celica", "Sosednja celica povrhnjice", "Celica povrhnjice korenine brez laska; laske tvorijo le nekatere celice povrhnjice v pasu nekoliko nad konico korenine.", "#7fc04a",
    sosed.m, [B2.x + 0.1, B2.y, -0.08]);
  del("skorja", "Skorja korenine", "Plast celic pod povrhnjico; voda in mineralne snovi potujejo skoznjo od celice do celice in po stenah proti žilam (ksilemu) v sredini korenine. Med celicami so zračni prostorčki.", "#b4cf7e", skorja.m, [SK[2][0], SK[2][1], -0.08]);
  del("prst", "Delci prsti", "Zrnca kamnin, gline in temnega humusa v prerezu; lasek raste v porah med njimi in se jih tesno dotika.", "#9a7650", [prst, prstRez], (() => { const g = zrna.reduce((a, b) => (Math.hypot(b.x + 0.35, b.y - 0.25) - b.r < Math.hypot(a.x + 0.35, a.y - 0.25) - a.r ? b : a)); return [g.x, g.y, 0.002]; })());
  del("voda", "Voda v prsti", "Voda se drži zrnc v tankem filmu in zapolni ozke pore, v širših porah ostane zrak, ki ga korenina potrebuje za dihanje.", "#5aa8ff",
    [voda], [...vodaTocke.reduce((a, b) => (Math.hypot(b[0] - 0.1, b[1] - 0.45) < Math.hypot(a[0] - 0.1, a[1] - 0.45) ? b : a)), 0.002]);
  del("ioni", "Mineralni ioni", "Kalijevi, nitratni in kalcijevi ioni, raztopljeni v vodi. V vakuoli jih je več kot v prsti, zato jih mora celica črpati vase z aktivnim prenosom, ki porablja ATP.", "#b46cff", [ioni], ionSez[ionSez.length - 1].p.toArray());
  del("osmoza", "Vstop vode z osmozo", "Molekule vode prehajajo iz prsti skozi steno in membrano v celico, ker je v celici manj vode kot zunaj.", "#2f86ff",
    [molekule], poti[3].pot.getPointAt(0.42).toArray());

  // Ves prizor pomanjšamo in poravnamo na sredino, da gresta v kader tudi skorja in prst.
  {
    const M = new THREE.Matrix4().makeScale(0.89, 0.89, 0.89).setPosition(-SR.x * 0.89, -SR.y * 0.89, 0.12);
    group.children.forEach((m) => m.applyMatrix4(M));
    deli.forEach((d) => { d.tocka = new THREE.Vector3(...d.tocka).applyMatrix4(M).toArray().map((x) => Math.round(x * 1000) / 1000); });
  }

  // ---------- nadzor ----------
  const nadzor = [
    {
      tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Cela celica"]], vrednost: "prerez",
      ob: (v) => { const cela = v === "cela"; for (const m of [stenaPokrov, sosed.pokrov, skorja.pokrov]) m.visible = cela; for (const m of [stenaRez, membrana, citRez, vakRob, jRob, sosed.rez, skorja.rez]) m.visible = !cela; },
    },
  ];
  if (ctx.zacetek && ctx.zacetek.prikaz) { nadzor[0].vrednost = ctx.zacetek.prikaz; nadzor[0].ob(ctx.zacetek.prikaz); }

  // ---------- skupni videz: vlažne kiparske površine, barve kot v učbeniku ----------
  V.poliraj(group, deli, {
    stena: { tex: "vlakna", rf: 60, k: 1.4, b: 0.28, lisa: 0.15, f: 6, temni: 0.85 },
    citoplazma: { tex: "fino", rf: 90, k: 1.0, b: 0.24, lisa: 0.2, f: 6 },
    vakuola: { tex: "zrna", rf: 18, k: 0.6, b: 0.08, rough: 0.2, cc: 0.85, ccr: 0.06, ton: 0.7 },
    tonoplast: { tex: null },
    jedro: { tex: "zrna", rf: 110, k: 1.2, b: 0.2, lisa: 0.12, f: 20 },
    jedrce: { tex: "zrna", rf: 220, k: 1.4, b: 0.25 },
    mitohondrij: { tex: "gube", rf: 220, k: 0.9, b: 0.22 },
    "golgijev-aparat": { tex: "fino", rf: 300, k: 0.8 },
    mesicki: { tex: null },
    ribosomi: { tex: null },
    "sosednja-celica": { tex: "zrna", rf: 60, k: 0.6 }, skorja: { tex: "zrna", rf: 60, k: 0.6 }, voda: { tex: null }, ioni: { tex: null },
    prst: { tex: "zrna", rf: 90, k: 1.6, b: 0.35, ton: 0.3, rough: 0.8, cc: 0.08, sheen: 0.15 },
    osmoza: { tex: null },
  });
  nadzor.push(V.barveUcbenika(deli, {
    "golgijev-aparat": "#f5d23c", er: "#4f95e8", kanalcki: "#c0569a", "sosednja-celica": "#9cc96a", skorja: "#c9d99a", prst: "#9a7650",
    voda: "#5aa8ff", osmoza: "#2f6fe0", vakuola: "#4aa6d8",
  }));

  return {
    group,
    oder: "celica",
    pogled: [-0.47, 0.34, 0.81], // smer kamere: yaw −30°, pitch 20° (odrezani del proti gledalcu)
    // seznam delov kaže le dele, ki so v trenutnem prikazu vidni
    get deli() { return deli.filter((d) => d.meshes.some((m) => { for (let o = m; o; o = o.parent) if (!o.visible) return false; return true; })); },
    nadzor,
    korak(t) {
      if (!gib || !Number.isFinite(t)) return;
      postaviMolekule(t);
    },
    dispose() {
      group.traverse((x) => x.geometry && x.geometry.dispose());
      odpad.forEach((m) => m.dispose());
    },
  };
}
