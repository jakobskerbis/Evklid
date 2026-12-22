// Pljučni mešički pod povečavo: grozd mešičkov (alveol) na koncu respiratornega bronhiola, okoli njih kapilarna mreža;
// spredaj je izrez: skupne stene s kapilarami, alveolarni hodnik, v odprtem mešičku celice tipa I in II ter makrofag. Mere: Ross & Pawlina, Histology
// (8. izd.), Junqueira's Basic Histology (16. izd.), pogl. Dihala; viri v viri.json. Gradi se v µm. Pogodba: docs/3d.md.

export const info = {
  id: "organ-mesicki",
  naslov: "Pljučni mešički",
  podrocje: "organi",
  predmet: "BIO",
  opis: "Grozd pljučnih mešičkov na koncu najtanjše dihalne cevke, v stenah prepreden s kapilarami; spredaj je izrezan, da vidiš notranjost. Kisik gre iz zraka v mešičku skozi tanko steno v kri, ogljikov dioksid pa v obratni smeri. Stena mešička in kapilare so narisane debelejše kot v resnici.",
  poskusi: "Sledi eni rdeči krvnički: kje je modrikasta in kje svetlo rdeča?",
  merilo: { m: 676e-6, oznaka: "0,68 mm" },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka";
  const gib = ctx.gibanje !== false;
  const S = 1 / 338, YC = 2;
  const group = new THREE.Group();
  const svet = new THREE.Group();
  svet.scale.setScalar(S);
  svet.position.y = -YC * S;
  group.add(svet);
  const U = (v) => [v.x * S, (v.y - YC) * S, v.z * S].map((x) => Math.round(x * 1000) / 1000);
  const odpad = [];
  const V = (x, y, z) => new THREE.Vector3(x, y, z);
  const o = new THREE.Object3D();
  let seme = 5;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;

  // ---------- orodja ----------
  function mat(barva, x = {}) {
    const c = new THREE.Color(barva);
    const m = new THREE.MeshPhysicalMaterial({
      color: c, roughness: 0.52, clearcoat: 0.35, clearcoatRoughness: 0.4,
      sheen: 0.5, sheenRoughness: 0.55, sheenColor: c.clone().lerp(new THREE.Color(0xffffff), 0.45), ...x,
    });
    odpad.push(m);
    return m;
  }
  // Ponovljiv gladek šum na [0, 1]² (vsota sinusov s celimi frekvencami).
  function valovi(s, k, fu, fv = fu) {
    seme = s;
    const w = [];
    for (let i = 0; i < k; i++) w.push([Math.round((rnd() - 0.5) * 2 * fu), Math.round((rnd() - 0.5) * 2 * fv) || 1, rnd() * 6.283, 0.4 + rnd()]);
    const vs = w.reduce((a, x) => a + x[3], 0);
    return (u, v) => w.reduce((a, [m, n, p, am]) => a + am * Math.sin(6.283 * (m * u + n * v) + p), 0) / vs;
  }
  function tekstura(n, f) {
    const d = new Uint8Array(n * n * 4);
    for (let j = 0; j < n; j++) for (let i = 0; i < n; i++) {
      const g = Math.max(0, Math.min(255, Math.round(f(i / n, j / n) * 255))), k = (j * n + i) * 4;
      d[k] = d[k + 1] = d[k + 2] = g; d[k + 3] = 255;
    }
    const t = new THREE.DataTexture(d, n, n, THREE.RGBAFormat);
    t.wrapS = t.wrapT = THREE.RepeatWrapping;
    t.magFilter = THREE.LinearFilter;
    t.minFilter = THREE.LinearMipmapLinearFilter;
    t.generateMipmaps = true;
    t.needsUpdate = true;
    odpad.push(t);
    return t;
  }
  function geo(pos, nor, uv, idx) {
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
    if (nor) g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3));
    g.setAttribute("uv", new THREE.Float32BufferAttribute(uv || new Array((pos.length / 3) * 2).fill(0), 2));
    g.setIndex(idx);
    if (!nor) g.computeVertexNormals();
    return g;
  }
  function zdruzi(geos) {
    const pos = [], nor = [], uv = [], idx = [];
    let off = 0;
    for (const g0 of geos) {
      const g = g0.index ? g0 : g0.toNonIndexed();
      const p = g.attributes.position, n = g.attributes.normal, t = g.attributes.uv;
      for (let k = 0; k < p.count; k++) {
        pos.push(p.getX(k), p.getY(k), p.getZ(k));
        nor.push(n.getX(k), n.getY(k), n.getZ(k));
        uv.push(t ? t.getX(k) : 0, t ? t.getY(k) : 0);
      }
      if (g.index) for (let k = 0; k < g.index.count; k++) idx.push(g.index.getX(k) + off);
      else for (let k = 0; k < p.count; k++) idx.push(k + off);
      off += p.count;
      g0.dispose();
    }
    return geo(pos, nor, uv, idx);
  }
  // Cev s spremenljivim polmerom r(t) po krivulji skozi točke; zaobljena konca.
  function cev(tocke, r, nSeg, nRad = hi ? 8 : 6) {
    const kr = new THREE.CatmullRomCurve3(tocke.map((p) => V(...p)));
    const fr = kr.computeFrenetFrames(nSeg, false), P = new THREE.Vector3();
    const pos = [], idx = [];
    for (let i = 0; i <= nSeg; i++) {
      kr.getPointAt(i / nSeg, P);
      const rr = typeof r === "function" ? r(i / nSeg) : r, N = fr.normals[i], B = fr.binormals[i];
      for (let j = 0; j < nRad; j++) {
        const a = (j / nRad) * 6.283, c = Math.cos(a) * rr, s = Math.sin(a) * rr;
        pos.push(P.x + c * N.x + s * B.x, P.y + c * N.y + s * B.y, P.z + c * N.z + s * B.z);
      }
    }
    for (let i = 0; i < nSeg; i++) for (let j = 0; j < nRad; j++) {
      const a = i * nRad + j, b = i * nRad + ((j + 1) % nRad);
      idx.push(a, b, a + nRad, b, b + nRad, a + nRad);
    }
    for (const [i, sg] of [[0, -1], [nSeg, 1]]) {
      kr.getPointAt(i / nSeg, P);
      const T = fr.tangents[i], rr = typeof r === "function" ? r(i / nSeg) : r, c = pos.length / 3;
      pos.push(P.x + T.x * rr * 0.7 * sg, P.y + T.y * rr * 0.7 * sg, P.z + T.z * rr * 0.7 * sg);
      for (let j = 0; j < nRad; j++) {
        const a = i * nRad + j, b = i * nRad + ((j + 1) % nRad);
        if (sg < 0) idx.push(c, b, a); else idx.push(c, a, b);
      }
    }
    return geo(pos, null, null, idx);
  }
  const kroglica = (x, y, z, rx, ry = rx, rz = rx, n = hi ? 14 : 9) => new THREE.SphereGeometry(1, n, Math.round(n * 0.7)).scale(rx, ry, rz).translate(x, y, z);

  // ---------- mešički ----------
  // Mešiček = presek krogle in prostora, ki mu je najbližji (sosednja mešička ločuje skupna stena, septum); vsi se odpirajo
  // v skupen alveolarni hodnik v sredini. Spredaj desno je četrtina izrezana, da se vidi notranjost.
  const W = 5, RH = 50; // debelina stene (povečana), polmer hodnika
  const MES = [];
  for (const [y, zac, r] of [[82, 0.3, 97], [-68, 0.93, 95]]) for (let k = 0; k < 5; k++) { const a = zac + (k * Math.PI * 2) / 5; MES.push({ c: V(Math.cos(a) * 136, y + 8 * Math.sin(k * 2.4), Math.sin(a) * 136), r: r + 4 * Math.sin(k * 3.1) }); }
  MES.push({ c: V(-6, 206, -8), r: 96 });
  const IZB = 0; // odprti mešiček, v katerem so narisane celice in izmenjava plinov
  const Hy0 = -160, Hy1 = 128;
  const dKr = (i, p) => p.distanceTo(MES[i].c) - MES[i].r;
  const _d = new Float64Array(MES.length);
  const izD = (i) => { const d = _d[i]; let m = d; for (let j = 0; j < _d.length; j++) if (j !== i) { const x = (d - _d[j] + W) / 2; if (x > m) m = x; } return m; };
  const zrak = (i, p) => { for (let j = 0; j < _d.length; j++) _d[j] = dKr(j, p); return izD(i); }; // < 0 v mešičku i
  const hodnik = (p, d = 0) => Math.max(Math.hypot(p.x, p.z) - RH - d, p.y - Hy1 - d, Hy0 - d - p.y); // < 0 v hodniku
  const vMes = (p) => { for (let j = 0; j < _d.length; j++) _d[j] = dKr(j, p); let m = 1e9; for (let i = 0; i < _d.length; i++) { const x = izD(i); if (x < m) m = x; } return m; };
  const zunaj = (p) => Math.min(hodnik(p, W), MES.reduce((m, _, i) => Math.min(m, dKr(i, p) - W), 1e9)); // > 0 zunaj tkiva
  const ZR = 30, XR = -24; // izrez: z > ZR in x > XR
  const izrez = (p) => Math.min(p.z - ZR, p.x - XR); // > 0 v izrezu
  const _pr = V(0, 0, 0);
  // polmer mešička i v smeri u (stena je ploskev, ki jo iz središča vidimo v celoti)
  function rho(i, u) {
    let t = MES[i].r;
    for (let j = 0; j < MES.length; j++) {
      if (j === i) continue;
      // skupna stena je hiperboloid |t·u + D| = t + K
      const D = _pr.subVectors(MES[i].c, MES[j].c), K = MES[j].r - MES[i].r + W, im = 2 * (K - u.dot(D));
      if (im > 0) t = Math.min(t, (D.lengthSq() - K * K) / im);
    }
    return t;
  }

  const M = {
    mes: mat(0xf2b8b5, { roughness: 0.45, clearcoat: 0.6, sheen: 0.7 }),
    not: null,
    rob: mat(0xffffff, { vertexColors: true, roughness: 0.6, clearcoat: 0.2 }),
    tip2: mat(0xc99ae0, { roughness: 0.4, clearcoat: 0.6 }),
    jedro1: mat(0x8a6cc8, { roughness: 0.45, clearcoat: 0.5 }),
    makro: mat(0xe7c48c, { roughness: 0.5, clearcoat: 0.4 }),
    kap: mat(0xffffff, { vertexColors: true, roughness: 0.2, clearcoat: 1, transparent: true, opacity: 0.55 }),
    art: mat(0x6274c8, { roughness: 0.35, clearcoat: 0.8 }),
    ven: mat(0xd23c48, { roughness: 0.35, clearcoat: 0.8 }),
    bron: mat(0xeeb6ae, { roughness: 0.45, clearcoat: 0.6 }),
    bronN: mat(0xf7dccf, { roughness: 0.6, side: THREE.BackSide }),
    misica: mat(0xe0968a, { roughness: 0.5, clearcoat: 0.4 }),
    rbc: mat(0xffffff, { roughness: 0.35, clearcoat: 0.7, sheen: 0.3 }),
    o2: mat(0x8fd8ff, { roughness: 0.2, clearcoat: 1, emissive: 0x1a5070 }),
    co2: mat(0xb9b2c4, { roughness: 0.3, clearcoat: 1, emissive: 0x2a2633 }),
  };
  // tip I: tanke ploščate celice (meje celic na notranji ploskvi)
  {
    const n = 22, tocke = [];
    seme = 21;
    for (let i = 0; i < n; i++) tocke.push([rnd(), rnd()]);
    const tex = tekstura(hi ? 256 : 128, (u, v) => {
      let d1 = 9, d2 = 9;
      for (const t of tocke) { // tekstura se ponavlja: razdalja po krajši poti čez rob
        let x = Math.abs(u - t[0]), y = Math.abs(v - t[1]);
        if (x > 0.5) x = 1 - x;
        if (y > 0.5) y = 1 - y;
        const d = x * x + y * y;
        if (d < d1) { d2 = d1; d1 = d; } else if (d < d2) d2 = d;
      }
      return 0.97 - 0.32 * Math.max(0, 1 - (Math.sqrt(d2) - Math.sqrt(d1)) * 38);
    });
    tex.repeat.set(2, 1);
    M.not = mat(0xffe2dc, { emissive: 0x3a2422, map: tex, bumpMap: tex, bumpScale: 1.2, roughness: 0.4, clearcoat: 0.7, side: THREE.BackSide });
  }

  // ---------- stene mešičkov: trikotniki [položaj, normala, uv], obrezani natančno po ploskvah f = 0 ----------
  const T3 = () => ({ p: V(0, 0, 0), n: V(0, 0, 0), u: 0, v: 0 });
  const med = (A, B, t) => { const c = T3(); c.p.lerpVectors(A.p, B.p, t); c.n.lerpVectors(A.n, B.n, t); c.u = A.u + (B.u - A.u) * t; c.v = A.v + (B.v - A.v) * t; return c; };
  // obdrži del, kjer je f(p) > 0
  function obrezi(tri, f) {
    const out = [], vr = new Map(), F = (A) => { let x = vr.get(A); if (x === undefined) vr.set(A, (x = f(A.p))); return x; };
    const seka = (A, B) => { let a = 0, b = 1, C = null; const sA = F(A) > 0; for (let k = 0; k < 7; k++) { const t = (a + b) / 2; C = med(A, B, t); if (f(C.p) > 0 === sA) a = t; else b = t; } vr.set(C, 1e-6); return C; };
    for (const t of tri) {
      const n = t.filter((A) => F(A) > 0).length;
      if (n === 3) { out.push(t); continue; }
      if (!n) continue;
      const q = [];
      for (let k = 0; k < 3; k++) { const A = t[k], B = t[(k + 1) % 3]; if (F(A) > 0) q.push(A); if (F(A) > 0 !== F(B) > 0) q.push(seka(A, B)); }
      for (let k = 1; k < q.length - 1; k++) out.push([q[0], q[k], q[k + 1]]);
    }
    return out;
  }
  const brezIzreza = (tri) => [...obrezi(tri, (p) => ZR - p.z), ...obrezi(obrezi(tri, (p) => p.z - ZR), (p) => XR - p.x)];
  // ploskev iz mreže (i, j) → točka; normala = gradient polja g (kaže stran od zraka ali navzven)
  function ploskev(nu, nv, tocka, g, obrni) {
    const m = [], h = 1.5, q = V(0, 0, 0);
    for (let i = 0; i <= nu; i++) for (let j = 0; j <= nv; j++) {
      const A = T3(); tocka(i / nu, j / nv, A.p); A.u = i / nu; A.v = j / nv;
      for (const k of ["x", "y", "z"]) { q.copy(A.p); q[k] += h; const a = g(q); q[k] -= 2 * h; A.n[k] = a - g(q); }
      A.n.normalize().multiplyScalar(obrni ? -1 : 1);
      m.push(A);
    }
    const out = [];
    for (let i = 0; i < nu; i++) for (let j = 0; j < nv; j++) {
      const a = m[i * (nv + 1) + j], b = m[(i + 1) * (nv + 1) + j], c = m[(i + 1) * (nv + 1) + j + 1], d = m[i * (nv + 1) + j + 1];
      for (const t of [[a, b, c], [a, c, d]]) if (t[0].p.distanceToSquared(t[1].p) > 1e-4 && t[1].p.distanceToSquared(t[2].p) > 1e-4 && t[2].p.distanceToSquared(t[0].p) > 1e-4) out.push(t);
    }
    return out;
  }
  const _u = V(0, 0, 0), _w = V(0, 0, 0), _e = V(0, 0, 0);
  function vGeo(tri, barva = null) {
    const pos = [], nor = [], uv = [], idx = [], col = [], ze = new Map();
    for (const t of tri) {
      const smer = _w.subVectors(t[1].p, t[0].p).cross(_e.subVectors(t[2].p, t[0].p)).dot(t[0].n) >= 0;
      for (const A of smer ? t : [t[0], t[2], t[1]]) {
        let k = ze.get(A);
        if (k === undefined) { ze.set(A, (k = pos.length / 3)); pos.push(A.p.x, A.p.y, A.p.z); nor.push(A.n.x, A.n.y, A.n.z); uv.push(A.u, A.v); if (barva) { const c = barva(A.p); col.push(c.r, c.g, c.b); } }
        idx.push(k);
      }
    }
    const g = geo(pos, nor, uv, idx);
    if (barva) g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
    return g;
  }
  const kSmer = (a, b, u) => u.set(Math.cos(a * Math.PI * 2) * Math.sin(b * Math.PI), Math.cos(b * Math.PI), Math.sin(a * Math.PI * 2) * Math.sin(b * Math.PI));
  const nU = hi ? 42 : 26, nVv = hi ? 25 : 16, notri = [], zunT = [];
  MES.forEach((m, i) => {
    const drugi = (p) => { let x = 1e9; for (let j = 0; j < MES.length; j++) if (j !== i) x = Math.min(x, dKr(j, p) - W); return Math.min(x, hodnik(p, W)); };
    const n0 = obrezi(ploskev(nU, nVv, (a, b, q) => { kSmer(a, b, _u); q.copy(_u).multiplyScalar(rho(i, _u)).add(m.c); }, (p) => zrak(i, p), true), (p) => hodnik(p));
    notri.push(...brezIzreza(n0));
    zunT.push(...brezIzreza(obrezi(ploskev(nU, nVv, (a, b, q) => { kSmer(a, b, _u); q.copy(_u).multiplyScalar(m.r + W).add(m.c); }, (p) => dKr(i, p), false), drugi)));
  });
  const valj = (r) => (a, b, q) => q.set(Math.cos(a * Math.PI * 2) * r, Hy0 + b * (Hy1 - Hy0), Math.sin(a * Math.PI * 2) * r);
  const vHod = brezIzreza(obrezi(ploskev(hi ? 72 : 36, hi ? 60 : 30, valj(RH), (p) => Math.hypot(p.x, p.z), true), vMes));
  zunT.push(...brezIzreza(obrezi(ploskev(hi ? 48 : 28, hi ? 40 : 20, valj(RH + W), (p) => Math.hypot(p.x, p.z), false), (p) => MES.reduce((x, _, j) => Math.min(x, dKr(j, p) - W), 1e9))));
  // ploskvi izreza: prerezane stene (tanek epitelij ob zraku, vmes vezivo s kapilarami)
  const tkivo = (p) => Math.min(vMes(p), hodnik(p), -zunaj(p));
  const rezT = [], dR = hi ? 3 : 5;
  const ravnina = (nu, nv, f, n) => {
    const out = [], vrsta = [];
    for (let i = 0; i <= nu; i++) for (let j = 0; j <= nv; j++) { const A = T3(); f(i * dR, j * dR, A.p); A.n.copy(n); A.t = tkivo(A.p); vrsta.push(A); }
    for (let i = 0; i < nu; i++) for (let j = 0; j < nv; j++) {
      const q = [vrsta[i * (nv + 1) + j], vrsta[(i + 1) * (nv + 1) + j], vrsta[(i + 1) * (nv + 1) + j + 1], vrsta[i * (nv + 1) + j + 1]];
      if (q.every((A) => A.t < -dR)) continue;
      out.push([q[0], q[1], q[2]], [q[0], q[2], q[3]]);
    }
    rezT.push(...obrezi(out, tkivo));
  };
  ravnina(Math.ceil((262 - XR) / dR), Math.ceil(490 / dR), (a, b, q) => q.set(XR + a, -178 + b, ZR), V(0, 0, 1));
  ravnina(Math.ceil(225 / dR), Math.ceil(490 / dR), (a, b, q) => q.set(XR, -178 + b, ZR + a), V(1, 0, 0));
  M.mes = mat(0xf3c4bd, { roughness: 0.42, clearcoat: 0.6, sheen: 0.6, side: THREE.DoubleSide });
  M.hod = mat(0xf0bdb2, { roughness: 0.45, clearcoat: 0.6, side: THREE.DoubleSide });
  const epB = new THREE.Color(0xffe9e2), vzB = new THREE.Color(0xd98c8c), bc = new THREE.Color();
  const mesicki = new THREE.Mesh(vGeo(zunT), M.mes), not = new THREE.Mesh(vGeo(notri), M.not), hod = new THREE.Mesh(vGeo(vHod), M.hod);
  const rob = new THREE.Mesh(vGeo(rezT, (p) => bc.copy(epB).lerp(vzB, Math.min(1, Math.max(0, tkivo(p)) / 1.8)).clone()), M.rob);
  for (const t of [notri, zunT, rezT, vHod]) t.length = 0; // trikotniki so zdaj v geometrijah; sicer jih zaprtja funkcij držijo v pomnilniku
  svet.add(mesicki, not, hod, rob);

  // ---------- celice v odprtem mešičku ----------
  const prerez = new THREE.Group();
  prerez.position.copy(MES[IZB].c);
  svet.add(prerez);
  const kot = (d) => { // koliko sosednjih sten se stika v tej smeri: celice tipa II ležijo v kotih
    const p = d.clone().multiplyScalar(rho(IZB, d)).add(MES[IZB].c), l = MES.map((_, j) => (j === IZB ? -9 : -Math.abs((dKr(IZB, p) - dKr(j, p) + W) / 2))).concat(-Math.abs(dKr(IZB, p))).sort((a, b) => b - a);
    return l[1];
  };
  const naSteni = (d, rob0 = 10) => { const p = d.clone().multiplyScalar(rho(IZB, d)).add(MES[IZB].c); return hodnik(p) > rob0 && izrez(p) < -rob0; };
  const smeri = [];
  seme = 33;
  for (let i = 0; i < 900; i++) { const z = 1 - 2 * rnd(), a = rnd() * 6.283, q = Math.sqrt(1 - z * z), d = V(q * Math.cos(a), z, q * Math.sin(a)); if (naSteni(d)) smeri.push(d); }
  const razmik = (sez, n, kotR, proc = []) => { const out = []; for (const d of sez) { if (out.length >= n) break; if ([...out, ...proc].every((x) => x.angleTo(d) > kotR)) out.push(d); } return out; };
  const t2pol = razmik([...smeri].sort((a, b) => kot(b) - kot(a)), 6, 0.55), dm = smeri.reduce((m, d) => (d.dot(V(-0.1, -0.75, -0.66)) > m.dot(V(-0.1, -0.75, -0.66)) ? d : m), smeri[0]);
  const t1pol = razmik(smeri, hi ? 9 : 7, 0.5, [...t2pol, dm]);
  const postavi = (d, od, sx, sy) => {
    o.position.copy(d).multiplyScalar(rho(IZB, d) - od);
    o.quaternion.setFromUnitVectors(V(0, 1, 0), d.clone().negate());
    o.scale.set(sx, sy, sx);
    o.updateMatrix();
    return o.matrix.clone();
  };
  const instanc = (g, m, mats, parent = svet) => {
    const im = new THREE.InstancedMesh(g, m, Math.max(1, mats.length));
    mats.forEach((x, i) => im.setMatrixAt(i, x));
    im.computeBoundingSphere();
    parent.add(im);
    return im;
  };
  const kG = new THREE.SphereGeometry(1, hi ? 16 : 10, hi ? 12 : 7);
  const j1 = instanc(kG, M.jedro1, t1pol.map((d) => postavi(d, 0.5, 7.5, 2.2)), prerez);
  const tip2 = instanc(kG, M.tip2, t2pol.map((d) => postavi(d, 1.5, 8, 7)), prerez);
  // lamelarna telesca (surfaktant) kot drobne kroglice na celicah tipa II
  const lam = [];
  for (const d of t2pol) for (let k = 0; k < 5; k++) lam.push(postavi(d.clone().add(V(rnd() - 0.5, rnd() - 0.5, rnd() - 0.5).multiplyScalar(0.09)).normalize(), 8, 1.6, 1.6));
  const lamM = instanc(new THREE.IcosahedronGeometry(1, 1), mat(0xfff1d6, { roughness: 0.3, clearcoat: 1 }), lam, prerez);
  // alveolarni makrofag na steni mešička
  const makG = [kroglica(0, 0, 0, 9, 6, 8)];
  for (let k = 0; k < 6; k++) { const a = k * 1.05; makG.push(cev([[0, 0, 0], [Math.cos(a) * 9, -1, Math.sin(a) * 8], [Math.cos(a + 0.3) * 15, -2.5, Math.sin(a + 0.3) * 14]], (t) => 2.6 - 1.6 * t, 8, 6)); }
  const makro = new THREE.Mesh(zdruzi(makG), M.makro);
  makro.position.copy(dm).multiplyScalar(rho(IZB, dm) - 6);
  makro.quaternion.setFromUnitVectors(V(0, 1, 0), dm.clone().negate());
  prerez.add(makro);

  // ---------- respiratorni bronhiol (prerezan spodaj) ----------
  const bronT = [V(24, -300, 42), V(16, -250, 30), V(5, -205, 12), V(0, Hy0 + 22, 0)];
  const bk = new THREE.CatmullRomCurve3(bronT);
  const RB = RH + 11, RBn = RH;
  const bronZ = new THREE.TubeGeometry(bk, hi ? 32 : 16, RB, hi ? 36 : 20, false);
  const bronN = new THREE.TubeGeometry(bk, hi ? 32 : 16, RBn, hi ? 36 : 20, false);
  const t0 = bk.getTangentAt(0), konec = bk.getPointAt(0);
  const bronRob = new THREE.RingGeometry(RBn, RB, hi ? 36 : 20, 2);
  {
    const p = bronRob.attributes.position, col = [], c = new THREE.Color();
    for (let k = 0; k < p.count; k++) {
      const t = (Math.hypot(p.getX(k), p.getY(k)) - RBn) / (RB - RBn);
      c.set(t < 0.3 ? 0xf7e0d4 : t < 0.65 ? 0xd9786a : 0xeec2ba); col.push(c.r, c.g, c.b);
    }
    bronRob.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
  }
  const bronR = new THREE.Mesh(bronRob, M.rob);
  bronR.position.copy(konec);
  bronR.quaternion.setFromUnitVectors(V(0, 0, 1), t0.clone().negate());
  const bron = new THREE.Mesh(bronZ, M.bron), bronNm = new THREE.Mesh(bronN, M.bronN);
  const misG = [];
  for (let k = 0; k < 3; k++) {
    const pts = [];
    for (let i = 0; i <= 30; i++) {
      const u = 0.06 + (i / 30) * 0.55, P = bk.getPointAt(u), Tg = bk.getTangentAt(u);
      const N = V(1, 0, 0).cross(Tg).normalize(), Bn = Tg.clone().cross(N);
      const a = k * 2.1 + i * 0.22;
      pts.push(P.clone().add(N.multiplyScalar(Math.cos(a) * (RB - 3))).add(Bn.multiplyScalar(Math.sin(a) * (RB - 3))).toArray());
    }
    misG.push(cev(pts, 5, hi ? 48 : 30, 6));
  }
  const misice = new THREE.Mesh(zdruzi(misG), M.misica);
  svet.add(bron, bronNm, bronR, misice);

  // ---------- žile: vejica pljučne arterije (levo) in vene (desno) ----------
  // arterija gre ob levem robu grozda, da je v začetnem pogledu vidna; vena ob desnem
  const ART = [V(-100, -300, 52), V(-116, -232, 34), V(-212, -165, -8), V(-260, -60, -34), V(-264, 60, -14), V(-196, 190, -30)];
  const VEN = [V(100, -300, 52), V(118, -232, 34), V(216, -168, -14), V(262, -60, -84), V(254, 60, -120), V(168, 190, -140)];
  const artK = new THREE.CatmullRomCurve3(ART), venK = new THREE.CatmullRomCurve3(VEN);
  const ziG = (k, r) => {
    const g = new THREE.TubeGeometry(k, hi ? 48 : 24, r, hi ? 16 : 10, false);
    const kp = new THREE.CircleGeometry(r, hi ? 16 : 10);
    kp.lookAt(k.getTangentAt(0).negate());
    kp.translate(...k.getPointAt(0).toArray());
    const k1 = new THREE.CircleGeometry(r, hi ? 16 : 10);
    k1.lookAt(k.getTangentAt(1));
    k1.translate(...k.getPointAt(1).toArray());
    return [g, zdruzi([kp, k1])];
  };
  const [aG, aK] = ziG(artK, 20), [vG, vK] = ziG(venK, 24);

  // ---------- kapilarna mreža na mešičkih in poti krvničk ----------
  // Kapilare tečejo sredi stene: vozlišča so središča trikotnikov razdeljenega ikozaedra (vsako ima tri sosede), projicirana na steno.
  const vozl = [], robovi = [], sosedi = [], RK = 5.9;
  const mrezaK = (() => {
    const g = new THREE.IcosahedronGeometry(1, hi ? 2 : 1), p = g.attributes.position, t = [], ro = new Map(), rb = [];
    const kl = (i) => [p.getX(i), p.getY(i), p.getZ(i)].map((x) => Math.round(x * 1e3)).join();
    for (let i = 0; i < p.count; i += 3) {
      t.push(V(p.getX(i) + p.getX(i + 1) + p.getX(i + 2), p.getY(i) + p.getY(i + 1) + p.getY(i + 2), p.getZ(i) + p.getZ(i + 1) + p.getZ(i + 2)).normalize());
      for (let k = 0; k < 3; k++) { const e = [kl(i + k), kl(i + ((k + 1) % 3))].sort().join("|"); if (ro.has(e)) rb.push([ro.get(e), i / 3]); else ro.set(e, i / 3); }
    }
    g.dispose();
    return { t, rb };
  })();
  const vSteni = (m, u) => u.clone().multiplyScalar(rho(m, u) + W / 2).add(MES[m].c);
  // v skupni steni nariše mrežo le mešiček z manjšo številko
  const tuja = (m, p) => { let j = -1, d = dKr(m, p) + W; MES.forEach((_, k) => { if (k !== m && dKr(k, p) < W * 0.9 && dKr(k, p) < d) { d = dKr(k, p); j = k; } }); return j >= 0 && j < m; };
  seme = 58;
  MES.forEach((m, mi) => {
    const prvi = vozl.length;
    for (const u0 of mrezaK.t) { const d = u0.clone().add(V(rnd() - 0.5, rnd() - 0.5, rnd() - 0.5).multiplyScalar(hi ? 0.16 : 0.2)).normalize(), p = vSteni(mi, d); vozl.push({ p, d, m: mi, ok: hodnik(p) > 5 }); sosedi.push([]); }
    for (const [a, b] of mrezaK.rb) { const A = a + prvi, B = b + prvi; if (!vozl[A].ok || !vozl[B].ok) continue; robovi.push([A, B]); if (izrez(vozl[A].p) < -4 && izrez(vozl[B].p) < -4) { sosedi[A].push(B); sosedi[B].push(A); } }
  });
  const lok = (a, b, n = 3) => { const out = []; for (let i = 0; i <= n; i++) out.push(vSteni(vozl[a].m, vozl[a].d.clone().lerp(vozl[b].d, i / n).normalize())); return out; };
  // barva krvi: od modre ob arteriji do rdeče ob veni
  const MODRA = new THREE.Color(0x6a55a8), RDECA = new THREE.Color(0xe8343c);
  const oksig = (p) => { const x = Math.min(1, Math.max(0, (p.x + 150) / 380)); return x * x * (3 - 2 * x); };
  const kPos = [], kNor = [], kCol = [], kIdx = [], prerezi = [];
  const kc = new THREE.Color();
  function kapilara(t) {
    const n = hi ? 5 : 4, z = kPos.length / 3, N0 = V(0, 0, 0), B0 = V(0, 0, 0), T = V(0, 0, 0);
    t.forEach((p, i) => {
      T.subVectors(t[Math.min(i + 1, t.length - 1)], t[Math.max(i - 1, 0)]).normalize();
      N0.set(0.31, 0.83, 0.46).cross(T).normalize(); B0.crossVectors(T, N0);
      kc.copy(MODRA).lerp(RDECA, oksig(p));
      for (let j = 0; j < n; j++) { const a = (j / n) * 6.2832, x = Math.cos(a), y = Math.sin(a), q = V(N0.x * x + B0.x * y, N0.y * x + B0.y * y, N0.z * x + B0.z * y); kPos.push(p.x + q.x * RK, p.y + q.y * RK, p.z + q.z * RK); kNor.push(q.x, q.y, q.z); kCol.push(kc.r, kc.g, kc.b); }
    });
    for (let i = 0; i < t.length - 1; i++) for (let j = 0; j < n; j++) { const a = z + i * n + j, b = z + i * n + ((j + 1) % n); kIdx.push(a, b, a + n, b, b + n, a + n); }
  }
  const narisani = new Set();
  const narisi = (a, b) => {
    const k = a < b ? `${a},${b}` : `${b},${a}`;
    if (narisani.has(k)) return;
    narisani.add(k);
    let t = lok(a, b, hi ? 3 : 2);
    if (izrez(t[0]) > 0) t.reverse();
    if (izrez(t[0]) > 0) return;
    const i = t.findIndex((p) => izrez(p) > 0);
    if (i > 0) { // kapilara seže do ploskve izreza: tam vidimo njeno svetlino
      let u = 0, v = 1; for (let q = 0; q < 8; q++) { const c = (u + v) / 2; if (izrez(_e.lerpVectors(t[i - 1], t[i], c)) > 0) v = c; else u = c; }
      const c = t[i - 1].clone().lerp(t[i], u); t = [...t.slice(0, i), c]; prerezi.push(c);
    }
    kapilara(t);
  };
  for (const [a, b] of robovi) if (!tuja(vozl[a].m, _e.addVectors(vozl[a].p, vozl[b].p).multiplyScalar(0.5).clone())) narisi(a, b);
  // Mreža se nadaljuje iz mešička v mešiček: vozlišči sosednjih mrež, ki sta si v steni blizu, povežemo.
  const prosto = (i) => vozl[i].ok && izrez(vozl[i].p) < -8 && sosedi[i].length > 0;
  for (let a = 0; a < vozl.length; a++) {
    if (!prosto(a)) continue;
    let nb = -1, nd = hi ? 17 : 24;
    for (let b = 0; b < vozl.length; b++) if (vozl[b].m > vozl[a].m && prosto(b)) { const d = vozl[a].p.distanceTo(vozl[b].p); if (d < nd) { nd = d; nb = b; } }
    if (nb >= 0) { sosedi[a].push(nb); sosedi[nb].push(a); }
  }
  const uporaba = new Map(), kljuc = (a, b) => (a < b ? `${a},${b}` : `${b},${a}`);
  // pot krvi po mreži (Dijkstra): že uporabljene kapilare so »dražje« (poti se razporedijo), sprednje cenejše (vidne)
  const pot = (s0, s1) => {
    const d = new Map([[s0, 0]]), pr = new Map([[s0, -1]]), odp = new Set([s0]);
    while (odp.size) {
      let x = -1; for (const k of odp) if (x < 0 || d.get(k) < d.get(x)) x = k;
      odp.delete(x); if (x === s1) break;
      for (const y of sosedi[x]) {
        const spredaj = Math.min(1, Math.max(0, (vozl[y].p.z + 120) / 150));
        const q = d.get(x) + vozl[x].p.distanceTo(vozl[y].p) * (1 + 4 * (uporaba.get(kljuc(x, y)) || 0)) * (1 - 0.45 * spredaj) * (vozl[y].m === IZB ? 0.3 : 1); // odprti mešiček: tam krvničke najbolje vidimo
        if (q < (d.get(y) ?? 1e9)) { d.set(y, q); pr.set(y, x); odp.add(y); }
      }
    }
    if (!pr.has(s1)) return null;
    const red = []; for (let x = s1; x !== -1; x = pr.get(x)) red.unshift(x);
    for (let i = 1; i < red.length; i++) uporaba.set(kljuc(red[i - 1], red[i]), (uporaba.get(kljuc(red[i - 1], red[i])) || 0) + 1);
    return red;
  };
  const blizu = (k, p) => { let bp = null, bd = 1e9; for (let i = 0; i <= 60; i++) { const q = k.getPointAt(i / 60), d = q.distanceTo(p); if (d < bd) { bd = d; bp = q; } } return bp; };
  // vtoki in iztoki: vozlišča na zunanji steni, ki so žili najbližje, a med seboj vsaj 45 µm narazen
  const prikljucki = (k) => {
    const kand = vozl.map((v, i) => i).filter((i) => prosto(i) && zunaj(vozl[i].p.clone().addScaledVector(vozl[i].d, W)) > 0)
      .map((i) => { const q = blizu(k, vozl[i].p); return { i, q, d: q.distanceTo(vozl[i].p) }; }).filter((x) => x.d < 95).sort((x, y) => x.d - y.d);
    const izb = [];
    for (const x of kand) if (izb.length < 6 && izb.every((y) => vozl[y.i].p.distanceTo(vozl[x.i].p) > 45)) izb.push(x);
    return izb;
  };
  const poti = [], vejeG = [], vtoki = prikljucki(artK), iztoki = prikljucki(venK);
  const vejica = (q, i, rq, r) => cev([q, q.clone().lerp(vozl[i].p, 0.55).addScaledVector(vozl[i].d, 12), vozl[i].p.clone().addScaledVector(vozl[i].d, 2)].map((p) => p.toArray()), (t) => rq + (r - rq) * t, 10, 7);
  for (const x of vtoki) vejeG.push([vejica(x.q, x.i, 9, 5.5), 0]);
  for (const x of iztoki) vejeG.push([vejica(x.q, x.i, 9.5, 5.5), 1]);
  for (const [n, x] of vtoki.entries()) for (const k of [0, 1]) {
    if (k && iztoki.length < 2) continue;
    const y = iztoki[(n + k) % iztoki.length], red = pot(x.i, y.i);
    if (!red) continue;
    const pts = [x.q.clone(), x.q.clone().lerp(vozl[x.i].p, 0.55).addScaledVector(vozl[x.i].d, 9)];
    for (let i = 0; i < red.length - 1; i++) {
      const a = red[i], b = red[i + 1];
      if (vozl[a].m !== vozl[b].m) { const l = [vozl[a].p, vozl[b].p]; const kl = `v${Math.min(a, b)},${Math.max(a, b)}`; if (!narisani.has(kl)) { narisani.add(kl); kapilara(l); } pts.push(vozl[a].p.clone(), vozl[b].p.clone()); continue; }
      pts.push(...lok(a, b)); narisi(a, b);
    }
    pts.push(y.q.clone().lerp(vozl[y.i].p, 0.45).addScaledVector(vozl[y.i].d, 9), y.q.clone());
    const cisti = pts.filter((p, i) => !i || p.distanceTo(pts[i - 1]) > 0.5), dol = [0];
    for (let i = 1; i < cisti.length; i++) dol.push(dol[i - 1] + cisti[i].distanceTo(cisti[i - 1]));
    const L = dol[dol.length - 1];
    poti.push({ pts: cisti, dol, L, art: dol[2] / L, ven: dol[dol.length - 3] / L });
  }
  const vejeA = vejeG.filter((x) => !x[1]).map((x) => x[0]), vejeV = vejeG.filter((x) => x[1]).map((x) => x[0]);
  const art = new THREE.Mesh(zdruzi([aG, aK, ...vejeA]), M.art);
  const ven = new THREE.Mesh(zdruzi([vG, vK, ...vejeV]), M.ven);
  const kapG = geo(kPos, kNor, null, kIdx);
  kapG.setAttribute("color", new THREE.Float32BufferAttribute(kCol, 3));
  const kap = new THREE.Mesh(kapG, M.kap);
  // svetline kapilar na ploskvah izreza
  const kapRez = new THREE.InstancedMesh(new THREE.CylinderGeometry(4.4, 5.2, 1.6, hi ? 14 : 8), mat(0xffffff, { roughness: 0.4, clearcoat: 0.6 }), Math.max(1, prerezi.length));
  prerezi.forEach((p, i) => {
    const naZ = Math.abs(p.z - ZR) < Math.abs(p.x - XR);
    o.position.copy(p); o.quaternion.setFromUnitVectors(V(0, 1, 0), naZ ? V(0, 0, 1) : V(1, 0, 0)); o.scale.setScalar(1); o.updateMatrix();
    kapRez.setMatrixAt(i, o.matrix); kapRez.setColorAt(i, kc.copy(MODRA).lerp(RDECA, oksig(p)));
  });
  kapRez.computeBoundingSphere();
  svet.add(kapRez);
  kap.renderOrder = 1;
  svet.add(art, ven, kap);

  // rdeče krvničke: dvojno vbočene ploščice (Evans–Fung), premer 7,5 µm (povečano na 8,5 µm)
  const prof = [];
  const nP = hi ? 4 : 4;
  for (let i = 0; i <= nP; i++) { const r = i / nP; prof.push([r * 4.25, -0.5 * Math.sqrt(Math.max(0, 1 - r * r)) * (0.207 + 2.003 * r * r - 1.123 * r ** 4) * 4.25]); }
  const rbcG = new THREE.LatheGeometry([...prof, ...prof.slice(0, -1).reverse().map(([r, y]) => [r, -y])].map(([r, y]) => new THREE.Vector2(Math.max(r, 0.01), y)), hi ? 9 : 7);
  rbcG.rotateX(Math.PI / 2); // os ploščice vzdolž z → vzdolž toka
  const nRbc = hi ? 160 : 80;
  const rbc = new THREE.InstancedMesh(rbcG, M.rbc, nRbc);
  rbc.instanceColor = new THREE.InstancedBufferAttribute(new Float32Array(nRbc * 3), 3);
  svet.add(rbc);
  const krv = [];
  seme = 77;
  // število krvničk je sorazmerno z dolžino poti; na poti so enakomerno razmaknjene in enako hitre (ena za drugo)
  const Lvse = poti.reduce((x, p) => x + p.L, 0);
  let dano = 0, doL = 0;
  for (const p of poti) {
    doL += p.L;
    const n = Math.round((doL / Lvse) * nRbc) - dano, z = rnd();
    for (let i = 0; i < n; i++) krv.push({ pot: p, u: ((i + z + (rnd() - 0.5) * 0.2) / n) % 1, hitro: 0.09 });
    dano += n;
  }
  const cc = new THREE.Color(), P1 = V(0, 0, 0), P2 = V(0, 0, 0);
  function postaviKrv() {
    krv.forEach((k, i) => {
      const { pts, dol, L } = k.pot, s = k.u * L;
      let j = 1;
      while (j < dol.length - 1 && dol[j] < s) j++;
      const t = (s - dol[j - 1]) / Math.max(1e-6, dol[j] - dol[j - 1]);
      P1.copy(pts[j - 1]).lerp(pts[j], t);
      P2.copy(pts[j]).sub(pts[j - 1]).normalize();
      o.position.copy(P1);
      o.quaternion.setFromUnitVectors(V(0, 0, 1), P2);
      o.scale.setScalar(1);
      o.updateMatrix();
      rbc.setMatrixAt(i, o.matrix);
      cc.copy(MODRA).lerp(RDECA, k.u > k.pot.ven ? 1 : k.u < k.pot.art ? 0 : oksig(P1));
      rbc.setColorAt(i, cc);
    });
    rbc.instanceMatrix.needsUpdate = true;
    rbc.instanceColor.needsUpdate = true;
    rbc.computeBoundingSphere();
  }
  postaviKrv();

  // izmenjava plinov v prerezanem mešičku: O₂ iz zraka v steno, CO₂ iz stene v zrak
  const nPl = hi ? 18 : 10;
  const plG = new THREE.IcosahedronGeometry(1, 1);
  const o2 = new THREE.InstancedMesh(plG, M.o2, nPl * 2), co2 = new THREE.InstancedMesh(plG, M.co2, nPl);
  prerez.add(o2, co2);
  const plini = [];
  seme = 91;
  for (let i = 0; i < nPl; i++) {
    const d = smeri[Math.floor(rnd() * smeri.length)];
    plini.push({ d, f: rnd(), a: V(-10 + (rnd() - 0.5) * 60, (rnd() - 0.5) * 60, -35 + rnd() * 30) });
  }
  function postaviPline(t) {
    plini.forEach((p, i) => {
      const f = (p.f + t * 0.22) % 1, stena = p.d.clone().multiplyScalar(rho(IZB, p.d) - 2);
      // O₂: molekula iz dveh atomov, od zraka do stene
      const a = p.a.clone().lerp(stena, f), sc = 2.6 * Math.min(1, (1 - f) * 6);
      for (const [k, dx] of [[0, -1.3], [1, 1.3]]) { o.position.copy(a).add(V(dx * sc * 0.8, 0, 0)); o.quaternion.identity(); o.scale.setScalar(sc); o.updateMatrix(); o2.setMatrixAt(i * 2 + k, o.matrix); }
      const g = (p.f + 0.5 + t * 0.18) % 1, b = stena.clone().lerp(p.a.clone().multiplyScalar(0.8), g), sb = 3.2 * Math.min(1, g * 6, (1 - g) * 4);
      o.position.copy(b); o.scale.setScalar(sb); o.updateMatrix(); co2.setMatrixAt(i, o.matrix);
    });
    o2.instanceMatrix.needsUpdate = co2.instanceMatrix.needsUpdate = true;
    o2.computeBoundingSphere(); co2.computeBoundingSphere();
  }
  postaviPline(0.3);

  // napisi O₂ in CO₂ (samo v brskalniku)
  if (typeof document !== "undefined") {
    for (const [txt, barva, p] of [["O₂ → kri", "#9adcff", V(-20, 44, 0)], ["CO₂ → zrak", "#d3cbe0", V(16, -46, 0)]]) {
      const cv = document.createElement("canvas");
      cv.width = 512; cv.height = 128;
      const c2 = cv.getContext("2d");
      if (!c2) continue;
      c2.font = "700 64px system-ui, sans-serif"; c2.textAlign = "center"; c2.textBaseline = "middle";
      c2.lineWidth = 12; c2.lineJoin = "round"; c2.strokeStyle = "rgba(20, 24, 36, 0.85)"; c2.strokeText(txt, 256, 64);
      c2.fillStyle = barva; c2.fillText(txt, 256, 64);
      const tex = new THREE.CanvasTexture(cv);
      tex.colorSpace = THREE.SRGBColorSpace;
      const sm = new THREE.SpriteMaterial({ map: tex, transparent: true, depthWrite: false, depthTest: false });
      odpad.push(sm, tex);
      const sp = new THREE.Sprite(sm);
      sp.scale.set(130, 32.5, 1); // berljivo tudi na telefonu
      sp.position.copy(p);
      sp.raycast = () => {};
      sp.renderOrder = 5;
      prerez.add(sp);
      plini.napisi = (plini.napisi || []).concat(sp);
    }
  }

  // ---------- deli ----------
  const deli = [];
  const del = (id, ime, la, opis, barva, meshes, p, x = {}) => deli.push({ id, ime, la, opis, barva, meshes, tocka: U(p), ...x });
  const naS = (d) => d.clone().multiplyScalar(rho(IZB, d) - 4).add(MES[IZB].c), PZ = MES[6].c.clone().add(V(-20, 20, MES[6].r));
  del("mesicki", "Pljučni mešički", "Alveoli pulmonis", "Drobni zračni prostori na koncu dihalnih poti; sosednji imajo skupno steno in se odpirajo v skupen hodnik. V pljučih jih je okoli 300 milijonov.", "#f2b8b5", [mesicki], PZ);
  del("hodnik", "Alveolarni hodnik", "Ductus alveolaris", "Zračni prostor v sredini, v katerega se odpirajo mešički; po njem pride zrak iz bronhiola.", "#f0bdb2", [hod], V(10, -20, -RH));
  del("stena", "Stena mešička", "Septum interalveolare", "Zelo tanka stena med mešičkoma; v njej so kapilare, zato je pot kisika do krvi krajša od tisočinke milimetra.", "#eab0b6", [rob, kapRez], prerezi.reduce((m, p) => (p.x + p.z > m.x + m.z ? p : m), prerezi[0]).clone());
  del("tip1", "Alveolarne celice tipa I", "Pneumocyti typi I", "Zelo tanke ploščate celice, ki pokrivajo skoraj vso notranjost mešička; skoznje kisik preide v kri.", "#8a6cc8", [not, j1], naS(t1pol[0]));
  del("tip2", "Alveolarne celice tipa II", "Pneumocyti typi II", "Okrogle celice v kotih mešička; izdelujejo surfaktant, ki preprečuje, da bi se mešički ob izdihu sesedli.", "#c99ae0", [tip2, lamM], naS(t2pol[0]));
  del("makrofag", "Alveolarni makrofag", "Macrophagus alveolaris", "Celica, ki se plazi po notranjosti mešička in požira prah in mikrobe.", "#e7c48c", [makro], naS(dm));
  del("kapilare", "Kapilare", "Rete capillare alveolare", "Najtanjše žile, ki kot gosta mreža objemajo vsak mešiček; tu kri odda ogljikov dioksid in sprejme kisik. Barva kaže kisik v krvi: ob arteriji modra, ob veni rdeča.", "#e0606a", [kap], vozl[Math.floor(vozl.length * 0.12)].p);
  del("eritrociti", "Rdeče krvničke", "Erythrocyti", "Krvničke gredo skozi kapilare ena za drugo; s hemoglobinom vežejo kisik in se pri tem obarvajo svetlo rdeče.", "#e8343c", [rbc], poti[0].pts[Math.floor(poti[0].pts.length / 2)], { povecava: "celica-eritrocit" });
  del("plini", "Kisik in ogljikov dioksid", "O₂ et CO₂", "Plina prehajata z difuzijo: kisik iz zraka v kri, ogljikov dioksid iz krvi v zrak, ki ga izdihnemo.", "#8fd8ff", [o2, co2], MES[IZB].c.clone().add(V(-10, 0, -30)));
  del("arterija", "Vejica pljučne arterije", "Arteriola pulmonalis", "Prinaša kri z malo kisika iz desnega prekata; na shemah jo rišemo modro.", "#6274c8", [art], artK.getPointAt(0.12));
  del("vena", "Vejica pljučne vene", "Venula pulmonalis", "Odnaša kri, bogato s kisikom, proti levemu preddvoru srca.", "#d23c48", [ven], venK.getPointAt(0.12));
  del("bronhiol", "Respiratorni bronhiol", "Bronchiolus respiratorius", "Najtanjša dihalna cevka; po njej pride zrak v mešičke. V prerezu so vidni sluznica in gladke mišice.", "#f3c6c0", [bron, bronNm, bronR, misice], bk.getPointAt(0.25).add(V(RB, 0, 20)));

  let prikazPlinov = true;
  const nadzor = [
    { tip: "stikalo", id: "plini", oznaka: "Pokaži izmenjavo plinov", vrednost: true, ob: (v) => { prikazPlinov = !!v; o2.visible = co2.visible = prikazPlinov; for (const s of plini.napisi || []) s.visible = prikazPlinov; } },
  ];
  if (ctx.zacetek && "plini" in ctx.zacetek) { const v = /^(1|true|da)$/i.test(String(ctx.zacetek.plini)); nadzor[0].vrednost = v; nadzor[0].ob(v); }

  let zadnji = 0;
  group.userData.preizkus = { poti, vMes, hodnik, zunaj, izrez, W, artK, venK, krv, rbc, kap }; // za test/3d/3d-natancnost-tkiva.test.js
  return {
    group,
    get deli() { return prikazPlinov ? deli : deli.filter((d) => d.id !== "plini"); },
    nadzor,
    korak(t) {
      if (!gib) return;
      const dt = Math.min(0.1, Math.max(0, t - zadnji));
      zadnji = t;
      for (const k of krv) k.u = (k.u + (dt * k.hitro * 300) / k.pot.L) % 1;
      postaviKrv();
      if (prikazPlinov) postaviPline(t);
      svet.scale.setScalar(S * (1 + 0.018 * Math.sin(t * 1.5))); // dihanje
    },
    pogled: [0.3, 0.3, 1],
    // celoten grozd z rezervo (0,9 je bil na računalniku čez rob in pod orodno vrstico, ocena 18. 11.)
    okvir: { sredisce: [0, 0.02, 0], polmer: 1.12 },
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); });
      for (const x of odpad) x.dispose();
    },
  };
}
