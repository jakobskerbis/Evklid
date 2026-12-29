// Oblike za model palisadne celice (palisadna.js): stebričasta celica kot ploskev (s, φ), razporeditev organelov ob
// steni brez prekrivanja, prerezan kloroplast in celice povrhnjice. Vse mere so v mikrometrih; THREE poda graditelj.
//
// Ploskev celice: s ∈ [0, 1] teče po poldnevniku od vrha (0) do dna (1), φ okoli osi y; φ = 0 je +x, z = sin φ. Oblika je
// simetrična v z, zato rez z = 0 pade natančno na φ = π (leva stena) in φ = 2π (desna stena).

export const TAU = Math.PI * 2;
export const nakljucno = (seme) => () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
const mehkiMin = (a, b, k) => { const h = Math.max(k - Math.abs(a - b), 0) / k; return Math.min(a, b) - h * h * k * 0.25; };
export const gladko = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };

// Višina zaobljenega konca, delež poldnevnika na koncu (kapa) in stopnja oblike (3 = precej raven vrh).
const KAPA = 6.5, EKS = 2.7;
export const S_KAPA = 0.16;

// o = { x, z: os; y0, y1: dno in vrh; R: polmer; f: faza valov; dotiki: [[kot, razdalja do ravnine stika]] }
export function oblikaCelice(THREE, { x, z, y0, y1, R, f, dotiki }) {
  const D = dotiki.map(([a, h]) => [Math.cos(a), Math.sin(a), h]), ym = (y0 + y1) / 2;
  // Polmer na višini y v smeri φ: rahlo valovit steber, ki se ob sosedi splošči na ravnino stika.
  function polmer(c, s, y) {
    let r = R * (1 + 0.035 * Math.sin(y * 0.17 + f) + 0.02 * Math.sin(y * 0.33 + 2 * f + 2 * c) + 0.018 * (2 * c * c - 1) * Math.cos(y * 0.09 + f) + 0.03 * (y - ym) / (y1 - ym));
    for (let i = 0; i < D.length; i++) { const a = D[i][0], b = D[i][1], h = D[i][2], k = c * a + s * b; if (k > 0.3) r = mehkiMin(r, h / k, 0.4); }
    return r;
  }
  function tocka(s, fi, out) {
    const c = Math.cos(fi), sn = Math.sin(fi);
    let ro = 1, y;
    if (s < S_KAPA || s > 1 - S_KAPA) {
      const vrh = s < 0.5, a = (Math.max(0, vrh ? s : 1 - s) / S_KAPA) * Math.PI / 2, u = Math.sin(a), v = Math.cos(a), t = Math.pow(Math.pow(u, EKS) + Math.pow(v, EKS), -1 / EKS);
      ro = u * t; y = vrh ? y1 - KAPA + KAPA * v * t : y0 + KAPA - KAPA * v * t;
    } else y = y1 - KAPA + (y0 + 2 * KAPA - y1) * ((s - S_KAPA) / (1 - 2 * S_KAPA));
    const r = ro * polmer(c, sn, y);
    return out.set(x + r * c, y, z + r * sn);
  }
  const a = new THREE.Vector3(), b = new THREE.Vector3();
  // Lokalni okvir: t po poldnevniku navzdol, b okoli osi, n navzven; ds in df sta µm na enoto s in φ.
  function okvir(s, fi, o = { p: new THREE.Vector3(), t: new THREE.Vector3(), b: new THREE.Vector3(), n: new THREE.Vector3() }) {
    const e = 2e-3, ss = Math.min(1 - e, Math.max(e, s));
    tocka(s, fi, o.p);
    o.t.subVectors(tocka(ss + e, fi, a), tocka(ss - e, fi, b)); o.ds = o.t.length() / (2 * e); o.t.normalize();
    const c = Math.cos(fi), sn = Math.sin(fi);
    o.b.subVectors(tocka(ss, fi + e, a), tocka(ss, fi - e, b)); o.df = o.b.length() / (2 * e); o.b.normalize();
    if (s < 1e-3 || s > 1 - 1e-3) { o.n.set(0, s < 0.5 ? 1 : -1, 0); o.t.set(s < 0.5 ? c : -c, 0, s < 0.5 ? sn : -sn); o.b.set(-sn, 0, c); } else o.n.crossVectors(o.b, o.t).normalize();
    return o;
  }
  const O = { p: new THREE.Vector3(), t: new THREE.Vector3(), b: new THREE.Vector3(), n: new THREE.Vector3() };
  const naGlobini = (s, fi, d, out) => { okvir(s, fi, O); return out.copy(O.p).addScaledVector(O.n, -d); };
  // Ali je točka p v celici ali bližje kot m od njene stene (za molekule zraka).
  function znotraj(p, m = 0) {
    const dx = p.x - x, dz = p.z - z, r = Math.hypot(dx, dz) || 1e-6;
    if (p.y > y1 + m || p.y < y0 - m) return false;
    const h = Math.max(0, p.y - (y1 - KAPA), y0 + KAPA - p.y) / (KAPA + m), ro = Math.pow(Math.max(0, 1 - Math.pow(h, EKS)), 1 / EKS);
    return r < ro * (polmer(dx / r, dz / r, p.y) + m);
  }
  // Mreža točk in normal za plasti na izbrani globini. fi0 … fi1; zaprta = cel krog.
  function mreza(ns, nf, fi0 = 0, fi1 = TAU) {
    const P = [], N = [], sN = [];
    for (let i = 0; i <= ns; i++) {
      sN.push(i / ns);
      for (let j = 0; j <= nf; j++) { okvir(i / ns, fi0 + (fi1 - fi0) * j / nf, O); P.push(O.p.clone()); N.push(O.n.clone()); }
    }
    return { P, N, ns, nf, fi0, fi1, polna: Math.abs(fi1 - fi0 - TAU) < 1e-6 };
  }
  return { x, z, y0, y1, polmer, tocka, okvir, naGlobini, znotraj, mreza, dotiki };
}

// Geometrija ploskve iz mreže celice: globina(k) = globina oglišča k pod steno; noter: prednja stran gleda v celico.
export function ploskevMreze(THREE, M, globina, noter = false) {
  const { P, N, ns, nf } = M, w = nf + 1, pos = new Float32Array(P.length * 3), idx = [];
  for (let i = 0; i < ns; i++) for (let j = 0; j < nf; j++) {
    const a = i * w + j, b = a + w, c = b + 1, d = a + 1;
    if (i > 0) idx.push(...(noter ? [a, b, d] : [a, d, b]));
    if (i < ns - 1) idx.push(...(noter ? [d, b, c] : [d, c, b]));
  }
  const g = new THREE.BufferGeometry();
  g.setAttribute("position", new THREE.BufferAttribute(pos, 3));
  g.setIndex(idx);
  g.userData.osvezi = (gl) => {
    for (let k = 0; k < P.length; k++) { const d = gl(k), p = P[k], n = N[k]; pos[3 * k] = p.x - n.x * d; pos[3 * k + 1] = p.y - n.y * d; pos[3 * k + 2] = p.z - n.z * d; }
    g.attributes.position.needsUpdate = true;
    g.computeVertexNormals();
    const no = g.attributes.normal, zn = noter ? -1 : 1;
    for (let j = 0; j <= nf; j++) { no.setXYZ(j, 0, zn, 0); no.setXYZ(ns * w + j, 0, -zn, 0); } // pola
    for (let i = 1; i < ns; i++) { // rob: šiv celega kroga ali ravnina reza
      const a = i * w, b = a + nf;
      if (M.polna) { const x = no.getX(a) + no.getX(b), y = no.getY(a) + no.getY(b), z = no.getZ(a) + no.getZ(b), l = Math.hypot(x, y, z) || 1; for (const k of [a, b]) no.setXYZ(k, x / l, y / l, z / l); }
      else for (const k of [a, b]) { const x = no.getX(k), y = no.getY(k), l = Math.hypot(x, y) || 1; no.setXYZ(k, x / l, y / l, 0); }
    }
    no.needsUpdate = true;
    g.boundingSphere = null; g.boundingBox = null;
  };
  g.userData.osvezi(globina);
  return g;
}

// Izboklina tonoplasta nad organelom: x = { d: delec, k: okvir na steni, P: središče }; vrne globino v točki p z normalo n.
export function izboklina(x, px, py, pz, nx, ny, nz, g, TON, REZERVA) {
  const d = x.d, k = x.k, P = x.P, kx = px - k.p.x, ky = py - k.p.y, kz = pz - k.p.z, m = d.A * 1.5 + 2.4;
  if (kx * kx + ky * ky + kz * kz > m * m || nx * k.n.x + ny * k.n.y + nz * k.n.z < 0.2) return g;
  // točka na normali v globini središča organela
  const qx = px - nx * d.d - P.x, qy = py - ny * d.d - P.y, qz = pz - nz * d.d - P.z;
  const rob = REZERVA * 1.3 + (d.C < 0.6 ? 0.2 : 0); // drobni organeli so ožji od korakov mreže
  const u = (qx * k.t.x + qy * k.t.y + qz * k.t.z) / (d.A + rob), w = (qx * k.b.x + qy * k.b.y + qz * k.b.z) / (d.B + rob), q = Math.sqrt(u * u + w * w);
  if (q > 1.25) return g;
  return Math.max(g, q < 1 ? d.d + (d.C + REZERVA + (d.vrsta === "j" ? 0.25 : 0)) * Math.sqrt(1 - q * q) : TON + (d.d - TON) * (1 - gladko(1, 1.25, q)));
}

// Tonoplast, ki sledi premikajočim se organelom: mirujoče izbokline so izračunane enkrat, ob vsakem koraku se na novo
// izračunajo le vrste mreže ob organelih, ki se premikajo (v istih poljih, brez novih predmetov). M = mreža celice.
export function gibljivTonoplast(M, g, { TON, REZERVA, UM, ZC }) {
  const { P, N, ns, nf } = M, w = nf + 1, n = P.length, p0 = new Float64Array(n * 3), n0 = new Float64Array(n * 3), mirno = new Float64Array(n), globine = new Float64Array(n);
  const poz = g.attributes.position.array, nor = g.attributes.normal.array, prej = new Uint8Array(ns + 1).fill(1), zdaj = new Uint8Array(ns + 1), nova = new Uint8Array(ns + 1), nn = new Float64Array(n * 3);
  P.forEach((p, k) => { p0.set([p.x, p.y, p.z], 3 * k); n0.set([N[k].x, N[k].y, N[k].z], 3 * k); });
  let ds = Infinity; for (let i = 0; i < ns; i++) ds = Math.min(ds, P[i * w + (nf >> 1)].distanceTo(P[(i + 1) * w + (nf >> 1)]) * ns);
  const stevec = { vrst: 0 }; // izračunane vrste, seštete po organelih (za preizkus)
  const vrste = (x, G, oznaci) => { // izboklina x v vrstah, ki jih lahko doseže
    const m = 1.25 * (x.d.A + REZERVA * 1.3 + 0.2) * 1.8 / ds, i0 = Math.max(0, Math.floor((x.d.s - m) * ns)), i1 = Math.min(ns, Math.ceil((x.d.s + m) * ns));
    for (let i = i0; i <= i1; i++) { if (oznaci) { zdaj[i] = 1; stevec.vrst++; } for (let k = i * w, e = k + w; k < e; k++) G[k] = izboklina(x, p0[3 * k], p0[3 * k + 1], p0[3 * k + 2], n0[3 * k], n0[3 * k + 1], n0[3 * k + 2], G[k], TON, REZERVA); }
  };
  const vsota = (k, x, y, z) => { nn[3 * k] += x; nn[3 * k + 1] += y; nn[3 * k + 2] += z; };
  const ploskev = (a, b, c) => { // (c − b) × (a − b), kot computeVertexNormals
    const bx = poz[3 * b], by = poz[3 * b + 1], bz = poz[3 * b + 2], ux = poz[3 * c] - bx, uy = poz[3 * c + 1] - by, uz = poz[3 * c + 2] - bz, vx = poz[3 * a] - bx, vy = poz[3 * a + 1] - by, vz = poz[3 * a + 2] - bz;
    const x = uy * vz - uz * vy, y = uz * vx - ux * vz, z = ux * vy - uy * vx; vsota(a, x, y, z); vsota(b, x, y, z); vsota(c, x, y, z);
  };
  function osnova(I) { mirno.fill(TON); for (const x of I) vrste(x, mirno, false); prej.fill(1); }
  function osvezi(I, kolikoI) {
    zdaj.fill(0); globine.set(mirno); for (let i = 0; i < kolikoI; i++) vrste(I[i], globine, true);
    for (let i = 0; i <= ns; i++) {
      if (!zdaj[i] && !prej[i]) continue;
      for (let k = i * w, e = k + w; k < e; k++) { const d = globine[k], q = 3 * k; poz[q] = (p0[q] - n0[q] * d) * UM; poz[q + 1] = (p0[q + 1] - n0[q + 1] * d) * UM; poz[q + 2] = (p0[q + 2] - n0[q + 2] * d + ZC) * UM; }
    }
    for (let i = 0; i <= ns; i++) nova[i] = zdaj[i] | prej[i] | (i ? zdaj[i - 1] | prej[i - 1] : 0) | (i < ns ? zdaj[i + 1] | prej[i + 1] : 0);
    nn.fill(0);
    for (let i = 0; i < ns; i++) {
      if (!nova[i] && !nova[i + 1]) continue;
      for (let j = 0; j < nf; j++) { const a = i * w + j, b = a + w; if (i > 0) ploskev(a, b, a + 1); if (i < ns - 1) ploskev(a + 1, b, b + 1); }
    }
    for (let i = 0; i <= ns; i++) {
      if (!nova[i]) continue;
      for (let j = 0; j <= nf; j++) {
        const q = 3 * (i * w + j);
        if (i === 0 || i === ns) { nor[q] = 0; nor[q + 1] = i ? 1 : -1; nor[q + 2] = 0; continue; } // pola
        const x = nn[q], y = nn[q + 1], z = j === 0 || j === nf ? 0 : nn[q + 2], l = Math.sqrt(x * x + y * y + z * z) || 1; // rob leži v ravnini reza
        nor[q] = x / l; nor[q + 1] = y / l; nor[q + 2] = z / l;
      }
    }
    prej.set(zdaj);
    g.attributes.position.needsUpdate = g.attributes.normal.needsUpdate = true; g.boundingSphere = g.boundingBox = null;
  }
  return { globine, osnova, osvezi, stevec };
}

// Geometrija iz zaporednih sklenjenih obročev točk (celice povrhnjice in gobastega tkiva).
// celo: toliko obročev ob vsakem stisnjenem koncu je ravno čelo z eno normalo.
export function obroci(THREE, O, noter = false, celo = 1) {
  const n = O[0].length, pos = [], idx = [];
  for (const o of O) for (const p of o) pos.push(p.x, p.y, p.z);
  for (let i = 0; i < O.length - 1; i++) for (let j = 0; j < n; j++) {
    const a = i * n + j, b = a + n, d = i * n + ((j + 1) % n), c = d + n;
    if (noter) idx.push(a, d, b, d, c, b); else idx.push(a, b, d, d, b, c);
  }
  const g = new THREE.BufferGeometry();
  g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3)); g.setIndex(idx); g.computeVertexNormals();
  const no = g.attributes.normal, v = new THREE.Vector3(), w = new THREE.Vector3();
  for (const i of [0, O.length - 1]) { // obroč, stisnjen v točko: skupna normala
    if (O[i][0].distanceTo(O[i][n >> 1]) > 1e-6) continue;
    v.set(0, 0, 0); for (let j = 0; j < n; j++) v.add(w.fromBufferAttribute(no, i * n + j)); v.normalize();
    for (let k = 0; k < celo; k++) for (let j = 0; j < n; j++) no.setXYZ((i ? i - k : k) * n + j, v.x, v.y, v.z);
  }
  return g;
}

// ---------- organeli ob steni ----------
// Delec: { s, fi, A, B, C: polosi (po poldnevniku, okoli osi, po normali), d: globina središča, ravnina: leži v ravnini reza,
// miruje, s0, s1: dovoljen pas }. Razporedi jih zadnja polovica celice (φ od π do 2π); sprednja je njena zrcalna slika.
const dosegV = (k, o, u) => { const a = u.dot(o.t) / k.A, b = u.dot(o.b) / k.B, c = u.dot(o.n) / Math.max(k.C, 0.6 * k.B); return 1 / Math.sqrt(a * a + b * b + c * c || 1e-9); };
export function odmakni(THREE, celica, D, { krogov = 90, rezerva = 0.16 } = {}) {
  const O = D.map(() => ({ p: new THREE.Vector3(), t: new THREE.Vector3(), b: new THREE.Vector3(), n: new THREE.Vector3() })), c = D.map(() => new THREE.Vector3()), F = D.map(() => [0, 0]), u = new THREE.Vector3();
  const osvezi = (i) => { celica.okvir(D[i].s, D[i].fi, O[i]); c[i].copy(O[i].p).addScaledVector(O[i].n, -D[i].d); };
  const omeji = (i) => {
    const k = D[i]; k.s = Math.min(k.s1, Math.max(k.s0, k.s));
    osvezi(i);
    if (k.ravnina || c[i].z < -3.6) return;
    for (let t = 0; t < 4; t++) { // delec ne sme segati čez ravnino reza
      const o = O[i], z = Math.hypot(k.A * o.t.z, k.B * o.b.z, k.C * o.n.z) + 0.14, m = c[i].z + z;
      if (m <= 0) break;
      const l = Math.cos(k.fi) < 0; k.fi += (l ? 1 : -1) * Math.min(0.2, (m + 0.02) / Math.max(1.5, o.df * Math.abs(Math.cos(k.fi)) + 0.5));
      osvezi(i);
    }
  };
  D.forEach((_, i) => { omeji(i); });
  let najvec = 0;
  for (let r = 0; r < krogov; r++) {
    najvec = 0; F.forEach((x) => { x[0] = x[1] = 0; });
    for (let i = 0; i < D.length; i++) for (let j = i + 1; j < D.length; j++) {
      if (D[i].miruje && D[j].miruje) continue;
      u.subVectors(c[j], c[i]); const l = u.length(); if (l > D[i].A + D[j].A + 0.6) continue;
      if (l < 1e-6) u.set(0, 1, 0); else u.divideScalar(l);
      const m = dosegV(D[i], O[i], u) + dosegV(D[j], O[j], u) + rezerva - l;
      if (m <= 0) continue;
      if (m > najvec) najvec = m;
      const vi = D[i].miruje ? 0 : D[j].miruje ? 1 : D[j].A / (D[i].A + D[j].A), vj = D[j].miruje ? 0 : 1 - vi; // manjši se umakne bolj
      F[i][0] -= u.dot(O[i].t) * m * vi; F[i][1] -= u.dot(O[i].b) * m * vi;
      F[j][0] += u.dot(O[j].t) * m * vj; F[j][1] += u.dot(O[j].b) * m * vj;
    }
    if (najvec < 0.02) break;
    for (let i = 0; i < D.length; i++) {
      const k = D[i]; if (k.miruje || (!F[i][0] && !F[i][1])) continue;
      const o = O[i], g = (x) => Math.max(-0.9, Math.min(0.9, x * 0.7));
      k.s += g(F[i][0]) / o.ds; if (!k.ravnina) k.fi += g(F[i][1]) / Math.max(1.2, o.df);
      omeji(i);
    }
  }
  return { najvec, O, c };
}
// Seznam delcev, ki se še prekrivajo (za izločitev): vrne indekse manjših oziroma poznejših.
export function prekrivanja(THREE, celica, D, rezerva = 0.02) {
  const { O, c } = odmakni(THREE, celica, D, { krogov: 0 }), u = new THREE.Vector3(), out = new Set();
  for (let i = 0; i < D.length; i++) for (let j = i + 1; j < D.length; j++) {
    if (out.has(i) || out.has(j)) continue;
    u.subVectors(c[j], c[i]); const l = u.length(); if (l > D[i].A + D[j].A + 0.6) continue; u.divideScalar(l || 1);
    if (dosegV(D[i], O[i], u) + dosegV(D[j], O[j], u) + rezerva > l) out.add(D[j].miruje ? i : D[j].A > D[i].A ? i : j);
  }
  return out;
}

// ---------- prerezan kloroplast ----------
// Lokalne osi: x dolžina, y debelina, z proti gledalcu; rez je pri z = 0. Rob (ovojnica), grana in škrob segajo do reza,
// stroma je 0,2 µm globlje, da se grana vidijo tudi od strani. Vrne geometrije { telo, grana, skrob } z barvami oglišč.
export function prerezanKloroplast(THREE, { A, B, C, seme, hi, barve }) {
  const rnd = nakljucno(seme), nt = hi ? 28 : 12, nb = hi ? 6 : 2, Z0 = -0.2, ROB = 0.13;
  const barva = (h) => new THREE.Color(h), zbir = () => ({ pos: [], nor: [], col: [], idx: [] });
  const dodaj = (Z, p, n, c) => { Z.pos.push(...p); Z.nor.push(...n); Z.col.push(c.r, c.g, c.b); return Z.pos.length / 3 - 1; };
  const vGeo = (Z) => { const g = new THREE.BufferGeometry(); g.setAttribute("position", new THREE.Float32BufferAttribute(Z.pos, 3)); g.setAttribute("normal", new THREE.Float32BufferAttribute(Z.nor, 3)); g.setAttribute("color", new THREE.Float32BufferAttribute(Z.col, 3)); g.setIndex(Z.idx); return g; };
  // škatlica brez zadnje ploskve: tilakoida ali lamela, prerezana z ravnino z = zv
  const skatla = (Z, x0, x1, y0, y1, zv, c, strani = true) => {
    const t = (P, n, k) => { const cc = c.clone().multiplyScalar(k), i = P.map((p) => dodaj(Z, p, n, cc)); Z.idx.push(i[0], i[1], i[2], i[0], i[2], i[3]); };
    t([[x0, y0, zv], [x1, y0, zv], [x1, y1, zv], [x0, y1, zv]], [0, 0, 1], 1);
    t([[x0, y1, zv], [x1, y1, zv], [x1, y1, Z0], [x0, y1, Z0]], [0, 1, 0], 0.7);
    t([[x0, y0, Z0], [x1, y0, Z0], [x1, y0, zv], [x0, y0, zv]], [0, -1, 0], 0.55);
    if (strani) { t([[x1, y0, zv], [x1, y0, Z0], [x1, y1, Z0], [x1, y1, zv]], [1, 0, 0], 0.65); t([[x0, y0, Z0], [x0, y0, zv], [x0, y1, zv], [x0, y1, Z0]], [-1, 0, 0], 0.65); }
  };
  const T = zbir(), G = zbir(), S = zbir(), zel = barva(barve.kloroplast), temna = barva(barve.ovoj), svetla = barva(barve.kloroplast).lerp(barva(0xffffff), 0.35), str = barva(barve.stroma);
  const rob = (th, d) => { const c = Math.cos(th), s = Math.sin(th), nx = c / A, ny = s / C, l = Math.hypot(nx, ny); return [A * c - d * nx / l, C * s - d * ny / l, nx / l, ny / l]; };
  // zunanja ovojnica zadnje polovice
  for (let i = 0; i <= nb; i++) for (let j = 0; j <= nt; j++) {
    const b = (i / nb) * Math.PI / 2, th = (j / nt) * TAU, x = Math.cos(th) * Math.cos(b), y = Math.sin(th) * Math.cos(b), z = -Math.sin(b), l = Math.hypot(x / A, y / C, z / B);
    dodaj(T, [A * x, C * y, B * z], [x / A / l, y / C / l, z / B / l], zel);
  }
  for (let i = 0; i < nb; i++) for (let j = 0; j < nt; j++) { const a = i * (nt + 1) + j, b = a + nt + 1; T.idx.push(a, b, a + 1); if (i < nb - 1) T.idx.push(a + 1, b, b + 1); }
  // rob: dvojna ovojnica, notranji korak do strome, stroma
  const pasovi = [[0, 0, temna], [ROB * 0.34, 0, temna], [ROB * 0.5, 0, svetla], [ROB * 0.66, 0, temna], [ROB, 0, temna]];
  const vrsta = (d, z, c, n) => { const o = T.pos.length / 3; for (let j = 0; j <= nt; j++) { const [x, y, nx, ny] = rob((j / nt) * TAU, d); dodaj(T, [x, y, z], n ? [-nx, -ny, 0] : [0, 0, 1], c); } return o; };
  const spoji = (a, b) => { for (let j = 0; j < nt; j++) T.idx.push(a + j, a + j + 1, b + j, b + j, a + j + 1, b + j + 1); };
  let prej = null; for (const [d, z, c] of pasovi) { const o = vrsta(d, z, c); if (prej !== null) spoji(prej, o); prej = o; }
  spoji(vrsta(ROB, 0, temna, true), vrsta(ROB, Z0, temna, true));
  const o1 = vrsta(ROB, Z0, str.clone().multiplyScalar(0.8)), o2 = vrsta(ROB + 0.3, Z0, str); spoji(o1, o2);
  const sr = dodaj(T, [0, 0, Z0], [0, 0, 1], str); for (let j = 0; j < nt; j++) T.idx.push(sr, o2 + j, o2 + j + 1);
  // škrobni zrni (sploščeni, bledi) in grana: kupčki tilakoid, vzporednih s ploskvijo kloroplasta
  const visina = (x) => (C - ROB) * Math.sqrt(Math.max(0, 1 - (x / (A - ROB)) ** 2)) - 0.1;
  const zrna = [[-0.75 + 0.5 * rnd(), (rnd() < 0.5 ? -1 : 1) * 0.3, 0.68, 0.24], [1.15 + 0.2 * rnd(), (rnd() - 0.5) * 0.3, 0.42, 0.19]];
  const nz = hi ? 14 : 8, nv = hi ? 4 : 2, bs = barva(barve.skrob);
  for (const [x, y, a, b] of zrna) {
    const o = S.pos.length / 3;
    for (let i = 0; i <= nv; i++) for (let j = 0; j <= nz; j++) { const be = (i / nv) * Math.PI / 2, th = (j / nz) * TAU, c = Math.cos(th) * Math.cos(be), s = Math.sin(th) * Math.cos(be); dodaj(S, [x + a * c, y + b * s, Z0 + 0.22 * Math.sin(be)], [c * 0.6, s * 0.7, 0.2 + Math.sin(be)], bs); }
    for (let i = 0; i < nv; i++) for (let j = 0; j < nz; j++) { const a0 = o + i * (nz + 1) + j, b0 = a0 + nz + 1; S.idx.push(a0, a0 + 1, b0); if (i < nv - 1) S.idx.push(b0, a0 + 1, b0 + 1); }
  }
  const tem = barva(barve.grana), lam = barva(barve.grana).lerp(barva(barve.kloroplast), 0.55), Rg = 0.23, H = hi ? 0.075 : 0.16, V = hi ? 0.05 : 0.1, kup = [];
  for (let x = -A + 0.55; x < A - 0.4; x += 0.56) {
    const xx = x + (rnd() - 0.5) * 0.08; let y0 = -visina(Math.abs(xx) + Rg), y1 = -y0;
    if (y1 < 0.12) continue;
    for (const [zx, zy, a, b] of zrna) if (Math.abs(xx - zx) < a + Rg + 0.04) { if (zy > 0) y1 = Math.min(y1, zy - b - 0.05); else y0 = Math.max(y0, zy + b + 0.05); }
    const n = Math.min(Math.floor((y1 - y0) / (H + V)), hi ? 4 + Math.floor(rnd() * 5) : 2 + Math.floor(rnd() * 2)); if (n < 2) continue;
    const v = n * (H + V) - V, y = y0 + rnd() * (y1 - y0 - v);
    for (let k = 0; k < n; k++) skatla(G, xx - Rg, xx + Rg, y + k * (H + V), y + k * (H + V) + H, 0, tem.clone().multiplyScalar(0.85 + 0.3 * rnd()), hi);
    kup.push({ x: xx, y0: y, y1: y + v, n });
  }
  for (let i = 0; i < kup.length - 1; i++) { // lamele strome povezujejo sosednja grana
    const a = kup[i], b = kup[i + 1], lo = Math.max(a.y0, b.y0), hi1 = Math.min(a.y1, b.y1); if (hi1 - lo < H) continue;
    const m = hi ? Math.min(3, Math.floor((hi1 - lo) / (H + V)) + 1) : 1;
    for (let k = 0; k < m; k++) { const y = a.y0 + Math.round((lo - a.y0) / (H + V) + k * Math.max(1, Math.floor((hi1 - lo) / (H + V) / m))) * (H + V); if (y + H * 0.6 <= hi1 + 0.02) skatla(G, a.x + Rg, b.x - Rg, y + H * 0.2, y + H * 0.75, -0.05, lam, false); }
  }
  return { telo: vGeo(T), grana: vGeo(G), skrob: vGeo(S), kup, zrna };
}

// ---------- celica povrhnjice ----------
const CELA = [0.95, 0.6, 0.3, 0];
export const CELO = CELA.length + 1; // s prvim obročem zaobljenega roba, ki se čela dotika tangentno
// Prizma med valovitima mejama; z teče od z0 (prerezana ali zaobljena) do z1. xL, xR, zv: meje kot funkcije; d = odmik navznoter
// (dTop posebej, ker je zunanja stena debelejša). Obroč je zaobljen pravokotnik.
export function povrhnjicnaCelica(THREE, { xL, xR, y0, y1, z0, z1, zv, prerezana }, d, dVrh, { nk, nz }) {
  const obroc = (z, vlek, stisni = 1) => {
    const e = d + vlek, x0 = xL(z) + e, x1 = xR(z) - e, a = y0 + e, b = y1 - dVrh - vlek * 0.35, O = [];
    const kot = (cx, cy, r, od) => { for (let k = 0; k <= nk; k++) { const f = od + (k / nk) * Math.PI / 2; O.push([cx + r * Math.cos(f), cy + r * Math.sin(f)]); } };
    const rz = Math.max(0.25, 0.8 - d * 0.4), rs = Math.max(0.5, 2.4 - d);
    const vmes = (n) => { const [ax, ay] = O[O.length - 1]; return (bx, by) => { for (let k = 1; k < n; k++) O.push([ax + (bx - ax) * k / n, ay + (by - ay) * k / n]); }; };
    kot(x1 - rz, b - rz, rz, 0); vmes(8)(x0 + rz, b); kot(x0 + rz, b - rz, rz, Math.PI / 2); vmes(3)(x0, a + rs); kot(x0 + rs, a + rs, rs, Math.PI); vmes(8)(x1 - rs, a); kot(x1 - rs, a + rs, rs, 1.5 * Math.PI); vmes(3)(x1, b - rz);
    const cx = (x0 + x1) / 2, cy = (a + b) / 2;
    return O.map(([x, y]) => { const xs = cx + (x - cx) * stisni; return new THREE.Vector3(xs, cy + (y - cy) * stisni, z + zv(xs, z)); }); // val po stisnjenem x: sredina čela je ena točka
  };
  const R = 2.2, vrste = [], NK = 3, zs = prerezana ? z0 : z0 - d, zk = z1 + d; // zaobljena konca: četrt kroga polmera R
  const vogal = (k) => { const a = (k / NK) * Math.PI / 2; return [R * (1 - Math.cos(a)), R * (1 - Math.sin(a))]; };
  if (!prerezana) for (let k = 0; k <= NK; k++) { const [u, v] = vogal(k); vrste.push([zs - u, v]); } else vrste.push([zs, 0]);
  const od = vrste[vrste.length - 1][0], doZ = zk + R;
  for (let i = 1; i < nz; i++) vrste.push([od + (doZ - od) * i / nz, 0]);
  for (let k = NK; k >= 0; k--) { const [u, v] = vogal(k); vrste.push([zk + u, v]); }
  const O = vrste.map(([z, v]) => obroc(z, v));
  if (!prerezana) for (const k of CELA) O.unshift(obroc(vrste[0][0], vrste[0][1], k));
  for (const k of CELA) O.push(obroc(vrste[vrste.length - 1][0], vrste[vrste.length - 1][1], k)); // ravno čelo
  return O;
}
