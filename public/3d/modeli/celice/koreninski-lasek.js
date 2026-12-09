// Celica koreninskega laska: celica povrhnjice korenine z dolgim cevastim izrastkom med delci prsti.
// Pogodba graditelja: docs/vsebina/3d.md. THREE pride od kompleta; skupni videz celic iz public/3d/celice-videz.js.
import { videzCelic, BARVE as BV } from "../../celice-videz.js";

export const info = {
  id: "celica-koreninski-lasek",
  naslov: "Celica koreninskega laska",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Celica povrhnjice korenine z dolgim cevastim izrastkom, ki poveča površino za vpijanje vode in mineralnih snovi iz prsti. Lasek je skrajšan: v resnici je lahko dolg do 1 mm, to je 20-krat več od telesa celice.",
  poskusi: "Tapni vakuolo in vstop vode z osmozo: zakaj voda teče iz prsti v lasek?",
  merilo: { m: 120e-6, oznaka: "120 µm" },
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
  // odprtina v vrhu telesa, kjer se začne lasek
  const xL = -0.1;
  const vOdprtini = (c) => c.y > B.y + 0.05 && Math.abs(c.x - xL) < 0.12 && c.z * c.z + (c.x - xL) * (c.x - xL) < 0.12 * 0.12;
  const NU = q(80), NV = q(64), NS = q(110), NP = q(36);
  const D_ST = 0.014, D_MEM = 0.019, D_CIT = 0.02, D_VAK = 0.04;
  const LV = L - 0.26; // vakuola sega daleč v lasek, konica je polna citoplazme
  const kTelo = (spr) => [[0, Math.PI, NU, spr ? 0 : Math.PI, spr ? Math.PI : TAU, NV / 2]];
  const kLas = (spr) => [[0, 1, NS, spr ? 0 : Math.PI, spr ? Math.PI : TAU, NP / 2]];
  const plast = (d, spr, konec = L, nu = 1) => {
    const a = izrezi(ploskev(telo(d), kTelo(spr).map((k) => [k[0], k[1], Math.round(k[2] * nu), k[3], k[4], Math.round(k[5] * nu)]), true), vOdprtini);
    const b = ploskev(lasek(d, konec), kLas(spr).map((k) => [k[0], k[1], Math.round(k[2] * nu), k[3], k[4], Math.round(k[5] * nu)]), true);
    return zdruzi([a, b]);
  };
  // robovi reza (z = 0): pri telesu v = 0 (zgoraj) in v = π (spodaj), pri lasku ψ = 0 in ψ = π
  const vLuknji = (u) => Math.abs(telo(0)(u, 0, new THREE.Vector3()).x - xL) < 0.13;
  function robovi(d) {
    const T = [];
    const zg = [], sp_ = [];
    for (let i = 0; i <= 80; i++) {
      const u = (i / 80) * Math.PI;
      const a = telo(d)(u, 0, new THREE.Vector3());
      if (!vLuknji(u)) zg.push(a); else if (zg.length) { T.push(zg.splice(0)); }
      sp_.push(telo(d)(u, Math.PI, new THREE.Vector3()));
    }
    // zgornji rob telesa je razdeljen na dva kosa (odprtina za lasek)
    const kosi = [...T, zg, sp_].filter((k) => k.length > 1);
    const l1 = [], l2 = [];
    for (let i = 0; i <= 90; i++) { l1.push(lasek(d)(i / 90, 0, new THREE.Vector3())); l2.push(lasek(d)(i / 90, Math.PI, new THREE.Vector3())); }
    return [...kosi, l1, l2];
  }
  // plasti na ploskvi reza z = 0: d1 zunanja, d2 notranja meja (debelina membrane je povečana)
  const pasoviPlasti = (d1, d2, plasti) => { const A = robovi(d1), Bq = robovi(d2); return zdruziPlasti(A.filter((a, i) => Bq[i].length === a.length).map((a) => { const i = A.indexOf(a); return trakPlasti(Bq[i].map((p) => p.clone().setZ(0.0012)), a.map((p) => p.clone().setZ(0.0012)), new THREE.Vector3(0, 0, 1), plasti); })); };
  const pasovi = (d1, d2) => { const A = robovi(d1), Bq = robovi(d2); return zdruzi(A.map((a, i) => pas(a, Bq[i].length === a.length ? Bq[i] : a))); };
  // vakuola ima svoje robove (krajši lasek)
  function robVak() {
    const T = [], zg = [], sp_ = [];
    for (let i = 0; i <= 80; i++) {
      const u = (i / 80) * Math.PI;
      const a = telo(D_VAK)(u, 0, new THREE.Vector3());
      if (!(Math.abs(a.x - xL) < 0.12)) zg.push(a); else if (zg.length) T.push(zg.splice(0));
      sp_.push(telo(D_VAK)(u, Math.PI, new THREE.Vector3()));
    }
    const l = [];
    for (let i = 0; i <= 120; i++) { const u = i / 120; l.push(lasek(D_VAK, LV)(u < 0.5 ? u * 2 : 1, u < 0.5 ? 0 : Math.PI, new THREE.Vector3())); }
    const l1 = [], l2 = [];
    for (let i = 0; i <= 60; i++) { l1.push(lasek(D_VAK, LV)(i / 60, 0, new THREE.Vector3())); l2.push(lasek(D_VAK, LV)(1 - i / 60, Math.PI, new THREE.Vector3())); }
    return [...T, zg, sp_, l1.concat(l2)].filter((k) => k.length > 1);
  }

  // ---------- celična stena ----------
  const stenaMat = mat(BV.stena, { roughness: 0.5, clearcoat: 0.45, clearcoatRoughness: 0.2, sheen: 0.4 });
  const stena = new THREE.Mesh(plast(0, false), stenaMat);
  const stenaPokrov = new THREE.Mesh(plast(0, true), stenaMat);
  stenaPokrov.visible = false;
  const stenaRez = new THREE.Mesh(pasoviPlasti(0, D_ST, STENA(BV.stena)), matPlasti({ roughness: 0.6, clearcoat: 0.25 }));
  group.add(stena, stenaPokrov, stenaRez);

  // ---------- membrana, citoplazma, vakuola ----------
  const membrana = new THREE.Mesh(pasoviPlasti(D_ST, D_MEM, DVOSLOJ(BV.dvosloj)), matPlasti({ roughness: 0.55, clearcoat: 0.25 }));
  const citMat = mat(0x3d3180, { roughness: 0.6, clearcoat: 0.3, side: THREE.BackSide });
  const citoplazma = new THREE.Mesh(plast(D_CIT, false), citMat);
  const citRez = new THREE.Mesh(pasovi(D_MEM, D_VAK), mat(0x5e4ab8, { roughness: 0.6, clearcoat: 0.3, side: THREE.DoubleSide }));
  // konica laska je polna citoplazme: zapolnimo ploskev reza od vakuole do konice
  {
    const A = [], Bq = [];
    for (let i = 0; i <= 30; i++) {
      const u = LV / L + (1 - LV / L) * (i / 30);
      A.push(lasek(D_MEM)(u, 0, new THREE.Vector3())); Bq.push(lasek(D_MEM)(u, Math.PI, new THREE.Vector3()));
    }
    void A; void Bq;
  }
  const vakMat = mat(new THREE.Color(BV.vakuola).multiplyScalar(0.5), { roughness: 0.16, clearcoat: 1, clearcoatRoughness: 0.06, sheen: 0.2, emissive: new THREE.Color(BV.vakuola).multiplyScalar(0.16), transparent: true, opacity: 0.55, depthWrite: false, side: THREE.BackSide });
  const vakuola = new THREE.Mesh(zdruzi([izrezi(ploskev(telo(D_VAK), kTelo(false), true), vOdprtini), ploskev(lasek(D_VAK, LV), kLas(false), true)]), vakMat);
  vakuola.renderOrder = 2;
  const vakRob = new THREE.Mesh(zdruzi(robVak().map((k) => cev(k, 0.0042, q(Math.min(120, k.length)), q(6)))), mat(0x3fd2e6, { roughness: 0.3, clearcoat: 0.8, clearcoatRoughness: 0.1, emissive: new THREE.Color(0x3fd2e6).multiplyScalar(0.12) }));
  group.add(membrana, citoplazma, citRez, vakuola, vakRob);

  // ---------- jedro blizu konice, mitohondriji, mešički ----------
  const tJ = (L - 0.2) / L;
  const J = krivulja.getPointAt(tJ).add(new THREE.Vector3(0, 0, -0.02));
  const ea = 0.07, eb = 0.044, ec = 0.046;
  const oblJ = (d) => (1 + 0.04 * sum(d.x * 2.5 + 3, d.y * 2.5, d.z * 2.5)) / Math.sqrt((d.x / ea) ** 2 + (d.y / eb) ** 2 + (d.z / ec) ** 2);
  const jl = lupina(oblJ, q(56), q(36));
  const jMat = mat(BV.jedro, { roughness: 0.3, clearcoat: 0.6 });
  const jOut = new THREE.Mesh(jl.odprta, jMat);
  const jIn = new THREE.Mesh(jl.odprta.clone().scale(0.87, 0.87, 0.87), mat(BV.nukleoplazma, { roughness: 0.6, clearcoat: 0.3, side: THREE.BackSide }));
  const jRob = new THREE.Mesh(prerezLupine((d) => oblJ(d) * 0.999, (d) => oblJ(d) * 0.87, DVOJNA(BV.ovojnica, BV.nukleoplazma), q(50), { pora: porePrereza(4, 0xd9c4ff), zamik: 0.0004 }), matPlasti({ roughness: 0.58, clearcoat: 0.2 }));
  const jPokrov = new THREE.Mesh(jl.pokrov, jMat);
  jPokrov.visible = false;
  const jedrce = new THREE.Mesh(new THREE.SphereGeometry(0.016, q(14), q(10)), mat(BV.jedrce, { roughness: 0.55, clearcoat: 0.4 }));
  jedrce.position.set(-0.012, 0.008, 0.01);
  // kromatin: zvite niti v nukleoplazmi (le zadnja polovica, ki ostane v prerezu)
  const kromK = [];
  for (let i = 0; i < (hi ? 14 : 7); i++) {
    const pts = [], c0 = new THREE.Vector3((rnd() - 0.5) * 0.08, (rnd() - 0.5) * 0.05, -rnd() * 0.035);
    for (let k = 0; k < 6; k++) { c0.add(new THREE.Vector3((rnd() - 0.5) * 0.03, (rnd() - 0.5) * 0.03, (rnd() - 0.5) * 0.02)); const d = c0.clone(); d.z = Math.min(-0.002, d.z); const f = oblJ(d.clone().normalize()) * 0.8; if (d.length() > f) d.setLength(f); pts.push(d); }
    kromK.push(new THREE.CatmullRomCurve3(pts));
  }
  const kromatin = V.vlakna(kromK, 0.0028, BV.kromatin, { sij: 0.25, seg: hi ? 24 : 10, rad: hi ? 5 : 3 });
  const jedro = new THREE.Group();
  jedro.add(jOut, jIn, jRob, jPokrov, jedrce, kromatin);
  jedro.position.copy(J);
  jedro.rotation.z = Math.atan2(krivulja.getTangentAt(tJ).y, krivulja.getTangentAt(tJ).x);
  group.add(jedro);
  group.updateMatrixWorld(true);

  const mitSez = [], vezSez = [];
  for (let i = 0; i < (hi ? 46 : 30); i++) {
    // v citoplazmi ob steni; več jih je v lasku in ob konici (aktivni prenos mineralnih snovi)
    let p;
    const psi = Math.PI * (1.08 + rnd() * 0.84);
    if (i < 16) p = telo(0.03)(0.15 + rnd() * 2.8, psi, new THREE.Vector3());
    else { const u = Math.pow(rnd(), 0.6) * 0.96; p = lasek(u * L > LV ? 0.045 : 0.03)(u, psi, new THREE.Vector3()); }
    mitSez.push({ p, r: new THREE.Euler(rnd() * 3, rnd() * 3, rnd() * 3), s: 0.8 + rnd() * 0.4 });
  }
  for (let i = 0; i < (hi ? 30 : 18); i++) {
    const u = 1 - rnd() * 0.07, psi = Math.PI * (1.05 + rnd() * 0.9);
    vezSez.push({ p: lasek(0.02 + rnd() * 0.04)(u, psi, new THREE.Vector3()), s: 0.7 + rnd() * 0.6 });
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
    const p = vCit(D_MEM + 0.003 + rnd() * (D_VAK - D_MEM - 0.006));
    ribP.push(p);
    o.position.copy(p); o.rotation.set(rnd() * 6, rnd() * 6, rnd() * 6); o.scale.setScalar(0.7 + rnd() * 0.6); o.updateMatrix();
    ribosomi.setMatrixAt(i, o.matrix);
  }
  ribosomi.instanceMatrix.needsUpdate = true; ribosomi.computeBoundingSphere();
  // ER: dolge cevke vzdolž laska v plasti citoplazme, ob konici gostejša mreža
  const erK = [];
  for (let i = 0; i < (hi ? 16 : 9); i++) {
    const psi0 = Math.PI * (1.12 + rnd() * 0.76), d = D_MEM + 0.006 + rnd() * 0.01, u0 = rnd() * 0.5, u1 = Math.min(0.99, u0 + 0.25 + rnd() * 0.3), pts = [];
    for (let k = 0; k <= 7; k++) { const u = u0 + (u1 - u0) * k / 7; pts.push(lasek(u * L > LV ? d + 0.02 * rnd() : d)(u, psi0 + 0.25 * Math.sin(k * 1.3 + i), new THREE.Vector3())); }
    erK.push(new THREE.CatmullRomCurve3(pts));
  }
  for (let i = 0; i < (hi ? 6 : 3); i++) {
    const v0 = Math.PI * (1.15 + rnd() * 0.7), d = D_MEM + 0.006 + rnd() * 0.01, u0 = 0.2 + rnd() * 1.4, pts = [];
    for (let k = 0; k <= 6; k++) pts.push(telo(d)(u0 + k * 0.22, v0 + 0.2 * Math.sin(k + i), new THREE.Vector3()));
    erK.push(new THREE.CatmullRomCurve3(pts));
  }
  const er = V.vlakna(erK, 0.0032, BV.zer, { sij: 0.12, seg: hi ? 40 : 16, rad: hi ? 5 : 3 });
  // citoskelet: aktinski snopi vzdolž laska, po katerih se pretaka citoplazma
  const aktK = [];
  for (let i = 0; i < (hi ? 8 : 4); i++) {
    const psi0 = Math.PI * (1.1 + rnd() * 0.8), d = D_MEM + 0.004 + rnd() * 0.008, pts = [];
    for (let k = 0; k <= 10; k++) { const u = 0.03 + 0.92 * k / 10; pts.push(lasek(d)(u, psi0 + 0.12 * Math.sin(k * 0.9 + i * 2), new THREE.Vector3())); }
    aktK.push(new THREE.CatmullRomCurve3(pts));
  }
  const citoskelet = V.vlakna(aktK, 0.0014, BV.citoskelet, { sij: 0.45, seg: hi ? 60 : 24, rad: 3 });
  // Golgijev aparat: kupčki ukrivljenih ploščatih cistern v lasku
  const golG = preoblikuj(new THREE.CylinderGeometry(1, 1, 1, q(18), 1), (v) => { v.x *= 0.016; v.z *= 0.011; v.y = v.y * 0.0024 - 900 * (v.x * v.x + v.z * v.z) * 0.12; });
  const golSez = [];
  for (let i = 0; i < (hi ? 7 : 4); i++) {
    const u = 0.35 + rnd() * 0.5, psi = Math.PI * (1.25 + rnd() * 0.5);
    const c = lasek(D_MEM + 0.014)(u, psi, new THREE.Vector3()), n = lasek(0)(u, psi, new THREE.Vector3()).sub(c).normalize();
    const q0 = new THREE.Quaternion().setFromUnitVectors(new THREE.Vector3(0, 1, 0), n);
    for (let k = 0; k < 4; k++) golSez.push({ p: c.clone().addScaledVector(n, (k - 1.5) * 0.0042), r: q0, s: new THREE.Vector3(1 - Math.abs(k - 1.5) * 0.12, 1, 1 - Math.abs(k - 1.5) * 0.12) });
  }
  const golgi = instance(golG, mat(BV.golgi, { roughness: 0.32, clearcoat: 0.8 }), golSez);
  // beljakovine v membrani (kanalčki za vodo in črpalke za ione) na notranji strani membrane
  const kanT = V.posej(citoplazma, hi ? 420 : 110, (p) => !vOdprtini(p));
  const kanalcki = V.beljakovine(kanT, BV.beljakovine, 0.0045, { visina: 1.5 });
  group.add(ribosomi, er, citoskelet, golgi, kanalcki);

  // ---------- sosednja celica povrhnjice (brez laska) ----------
  const B2 = new THREE.Vector3(0.43, -0.5, 0);
  const sosed = new THREE.Mesh(ploskev(telo(0, B2, 0.29), [[0, Math.PI, q(48), 0, TAU, q(40)]], true),
    V.steklo(mat(0x7fc04a), { a: 0.22, rob: "#b6f07a", rk: 1.4, rf: 14 }));
  sosed.renderOrder = 1;
  // skozi steklasto steno se vidita vakuola in citoplazma sosednje celice
  const sosedVak = new THREE.Mesh(ploskev(telo(0.035, B2, 0.29), [[0, Math.PI, q(40), 0, TAU, q(32)]], true),
    mat(new THREE.Color(BV.vakuola).multiplyScalar(0.3), { roughness: 0.2, clearcoat: 1, emissive: new THREE.Color(BV.vakuola).multiplyScalar(0.05) }));
  group.add(sosed, sosedVak);

  // ---------- delci prsti z vodnim filmom ----------
  // delci ob lasku: [u na lasku, kot okoli laska (zadnja polovica ali bok), polmer, barva]
  const ob = (u, beta, r) => {
    const t = Math.min(1, u), c = krivulja.getPointAt(t), tg = krivulja.getTangentAt(t);
    const nn = new THREE.Vector3().crossVectors(Z, tg).normalize(), d = RL + r * 1.05 + 0.03;
    return c.addScaledVector(nn, d * Math.cos(beta)).addScaledVector(Z, d * Math.sin(beta));
  };
  const opisDelcev = [[0.3, -0.25, 0.15, 0x9a7650], [0.52, Math.PI + 0.35, 0.17, 0xb08a5a], [0.8, -0.55, 0.12, 0x8f8a7e], [0.14, Math.PI + 0.6, 0.11, 0x7d6648], [0.93, Math.PI + 0.2, 0.1, 0xa39478]];
  const delci = opisDelcev.map(([u, beta, r, b]) => [ob(u, beta, r), r, b, u]);
  const kamni = [], filmi = [];
  // Zrno kamnine: presek naključnih polprostorov (oglato kot pesek), robovi mehko zaobljeni, površina rahlo hrapava.
  const drobtine = [];
  delci.forEach(([c, r, b], i) => {
    const sc = new THREE.Vector3(1.2, 0.8, 1).applyAxisAngle(new THREE.Vector3(0, 0, 1), i);
    const ravn = [];
    for (let k = 0; k < 13; k++) { const n = new THREE.Vector3(rnd() * 2 - 1, rnd() * 2 - 1, rnd() * 2 - 1).normalize(); ravn.push([n, 0.78 + rnd() * 0.22]); }
    const polmer = (d) => { let e = 0; for (const [n, h] of ravn) { const c2 = d.dot(n); if (c2 > 0.05) e += Math.pow(c2 / h, 14); } return e > 0 ? Math.min(1.25, Math.pow(e, -1 / 14)) : 1.25; };
    const obl = (v) => { const d = v.clone().normalize(); return v.copy(d).multiplyScalar(polmer(d) * (1 + 0.06 * fbm(d.x * 2.5 + i * 5, d.y * 2.5, d.z * 2.5) + 0.018 * sum(d.x * 14, d.y * 14, d.z * 14))).multiply(sc).multiplyScalar(r); };
    const g = preoblikuj(new THREE.SphereGeometry(1, q(56), q(40)), (v) => obl(v).add(c));
    const p = g.attributes.position, nr = g.attributes.normal, col = [], cc = new THREE.Color(), sv = new THREE.Color(0xe8dcc0), tm = new THREE.Color(0x3b2a1a), lo = new THREE.Vector3();
    for (let k = 0; k < p.count; k++) {
      lo.set(p.getX(k), p.getY(k), p.getZ(k)).sub(c);
      const t = 0.5 + 0.5 * sum(lo.x * 40, lo.y * 40, lo.z * 40), pik = sum(lo.x * 170 + 7, lo.y * 170, lo.z * 170);
      cc.set(b).multiplyScalar(0.8 + 0.35 * t);
      if (pik > 0.68) cc.lerp(sv, 0.35); else if (pik < -0.62) cc.lerp(tm, 0.4); // svetla in temna mineralna zrnca
      const vb = 1 - lo.normalize().dot(new THREE.Vector3(nr.getX(k), nr.getY(k), nr.getZ(k))); // na robovih in v vdolbinah temneje
      cc.multiplyScalar(1 - Math.min(0.35, Math.max(0, vb) * 0.9));
      col.push(cc.r, cc.g, cc.b);
    }
    g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    kamni.push(g);
    filmi.push(preoblikuj(new THREE.SphereGeometry(1, q(36), q(24)), (v) => { const n = v.clone().normalize(); obl(v); v.addScaledVector(n, 0.018).add(c); }));
    // drobni delci gline in humusa, prilepljeni na zrno
    for (let k = 0; k < (hi ? 9 : 5); k++) {
      const d = new THREE.Vector3(rnd() * 2 - 1, rnd() * 2 - 1, rnd() * 2 - 1).normalize(), v = d.clone();
      obl(v);
      drobtine.push({ p: v.add(c), s: r * (0.07 + rnd() * 0.07), b: rnd() < 0.5 ? 0x4a3524 : 0x7a5a3a, r: new THREE.Euler(rnd() * 3, rnd() * 3, rnd() * 3) });
    }
  });
  // vodni mostički med delci in laskom
  const mostovi = delci.map((d, i) => [i, d[3]]);
  // kot ψ na lasku, ki gleda proti delcu (le zadnja polovica, ki ostane v prerezu)
  const proti = (u, c) => {
    const t = Math.min(1, u); const s = krivulja.getPointAt(t), tg = krivulja.getTangentAt(t);
    const nn = new THREE.Vector3().crossVectors(Z, tg).normalize(), d = c.clone().sub(s);
    let psi = Math.atan2(d.dot(Z), d.dot(nn));
    if (psi < 0) psi += TAU;
    return psi < Math.PI ? (psi < Math.PI / 2 ? TAU - 0.15 : Math.PI + 0.15) : psi;
  };
  // vodni mostiček: podolgovata kapljica med delcem in laskom
  mostovi.forEach(([i, u]) => {
    const [c, r] = delci[i];
    const h = lasek(0)(u, proti(u, c), new THREE.Vector3());
    const sr = c.clone().lerp(h, 0.55), dl = c.distanceTo(h);
    const g = new THREE.SphereGeometry(1, q(24), q(16)).scale(0.075 + r * 0.25, dl * 0.42, 0.07 + r * 0.2);
    g.applyQuaternion(new THREE.Quaternion().setFromUnitVectors(new THREE.Vector3(0, 1, 0), h.clone().sub(c).normalize()));
    filmi.push(g.translate(sr.x, sr.y, sr.z));
  });
  const prst = new THREE.Mesh(zdruzi(kamni, kamni.map(() => null)), mat(0xffffff, { vertexColors: true, roughness: 0.88, clearcoat: 0.05, sheen: 0.15, zrnje: ["zrnje", 6, 3, 0.6] }));
  const drobG = preoblikuj(new THREE.IcosahedronGeometry(1, 1), (v) => v.multiplyScalar(1 + 0.25 * sum(v.x * 3 + 1, v.y * 3, v.z * 3)));
  const drob = new THREE.InstancedMesh(drobG, mat(0xffffff, { roughness: 0.95, clearcoat: 0, sheen: 0.2 }), drobtine.length);
  drobtine.forEach((x, k) => { o.position.copy(x.p); o.rotation.copy(x.r); o.scale.setScalar(x.s); o.updateMatrix(); drob.setMatrixAt(k, o.matrix); drob.setColorAt(k, new THREE.Color(x.b)); });
  drob.computeBoundingSphere(); group.add(drob);
  const vodaMat = V.steklo(mat(0x5aa8ff), { a: 0.2, rob: "#9fd8ff", rk: 1.15, rf: 10, k: 0.5, iri: 0.3 });
  const voda = new THREE.Mesh(zdruzi(filmi), vodaMat);
  voda.renderOrder = 4;
  group.add(prst, voda);

  // ---------- molekule vode, ki z osmozo vstopajo v lasek ----------
  const poti = [];
  mostovi.forEach(([i, u]) => {
    const [c] = delci[i];
    const h = lasek(0)(u, proti(u, c), new THREE.Vector3());
    const a = c.clone().lerp(h, 0.45);
    const notri = lasek(0.06)(u, Math.PI * 1.25, new THREE.Vector3());
    const dol = lasek(0.06)(Math.max(0.04, u - 0.25), Math.PI * 1.15, new THREE.Vector3());
    for (let k = 0; k < 7; k++) poti.push({ pot: new THREE.CatmullRomCurve3([a, h, notri, dol]), f: (k + rnd() * 0.5) / 7, z: (rnd() - 0.5) * 0.03 });
  });
  const molekule = new THREE.InstancedMesh(new THREE.SphereGeometry(0.011, q(10), q(8)), mat(0x2f86ff, { roughness: 0.2, clearcoat: 1, emissive: 0x0e3a8c }), poti.length);
  const _m = new THREE.Vector3();
  function postaviMolekule(t) {
    poti.forEach((p, i) => {
      const u = (((p.f + t * 0.07) % 1) + 1) % 1; // t je lahko ob prvi sličici rahlo negativen (scena.js dt)
      p.pot.getPointAt(u, _m); _m.z += p.z;
      o.position.copy(_m); o.rotation.set(0, 0, 0); o.scale.setScalar(Math.max(0.0001, gladko(0, 0.08, u) * (1 - gladko(0.85, 1, u)))); o.updateMatrix();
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
    [citoplazma, citRez], tL(0.92, Math.PI, 0.03));
  del("vakuola", "Vakuola", "Velika vakuola s celičnim sokom sega daleč v lasek; ker je sok bolj koncentriran od vode v prsti, voda vstopa v celico.", BV.vakuola,
    [vakuola], telo(D_VAK)(1.2, Math.PI * 1.5, new THREE.Vector3()).toArray());
  del("tonoplast", "Tonoplast", "Membrana, ki obdaja vakuolo; v njej so kanalčki, skozi katere voda iz citoplazme vstopa v vakuolo.", "#3fd2e6",
    [vakRob], robVak()[0][Math.floor(robVak()[0].length / 2)].toArray());
  del("jedro", "Jedro", "Jedro z DNK se pomakne blizu konice laska in usmerja njegovo rast.", BV.jedro, [jOut, jIn, jPokrov], [J.x + 0.03, J.y + 0.02, J.z + 0.035]);
  del("jedrna-ovojnica", "Jedrna ovojnica", "Dvojna membrana okoli jedra (v prerezu dve plasti s presledkom); skozi pore potujejo snovi med jedrom in citoplazmo.", BV.ovojnica,
    [jRob], jRob.localToWorld(new THREE.Vector3(-0.07 * 0.93, 0, 0.0004)).toArray());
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
    [sosed, sosedVak], [B2.x + 0.1, B2.y + 0.1, AZ]);
  del("prst", "Delci prsti", "Drobni delci kamnin in gline; lasek se vrine mednje in se jih tesno dotika.", "#9a7650", [prst, drob], delci[0][0].clone().add(new THREE.Vector3(0.05, 0.12, 0.08)).toArray());
  del("voda", "Voda v prsti", "Tanek vodni film ovija delce prsti; v njem so raztopljene mineralne snovi, ki jih rastlina potrebuje.", "#5aa8ff",
    [voda], delci[1][0].clone().add(new THREE.Vector3(0.04, 0.14, 0.06)).toArray());
  del("osmoza", "Vstop vode z osmozo", "Molekule vode prehajajo iz prsti skozi steno in membrano v celico, ker je v celici manj vode kot zunaj.", "#2f86ff",
    [molekule], poti[3].pot.getPointAt(0.42).toArray());

  // ---------- nadzor ----------
  const nadzor = [
    {
      tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Cela celica"]], vrednost: "prerez",
      ob: (v) => { const cela = v === "cela"; stenaPokrov.visible = cela; jPokrov.visible = cela; for (const m of [stenaRez, membrana, citRez, vakRob, jRob]) m.visible = !cela; },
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
    "sosednja-celica": { tex: "zrna", rf: 60, k: 0.6 },
    prst: { tex: "zrna", rf: 90, k: 1.6, b: 0.35, ton: 0.3, rough: 0.8, cc: 0.08, sheen: 0.15 },
    osmoza: { tex: null },
  });
  nadzor.push(V.barveUcbenika(deli, {
    "golgijev-aparat": "#f5d23c", er: "#4f95e8", kanalcki: "#c0569a", "sosednja-celica": "#9cc96a", prst: "#9a7650",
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
