// Celice kot polje razdalj f(x, y, z) (znotraj < 0): iz enega polja nastanejo sklenjena površina, gladek obris prereza
// v ravnini z = 0 in plasti pod površino (stena, membrana …). Polje mora biti simetrično v z.
// Uporabljata ga koreninski lasek in srčna mišična celica.
export function poljeCelic(THREE) {
  const skatla = (x, y, z, c, ax, ay, az, R) => { const a = Math.abs(x - c.x) - ax + R, b = Math.abs(y - c.y) - ay + R, d = Math.abs(z - c.z) - az + R; return Math.hypot(Math.max(a, 0), Math.max(b, 0), Math.max(d, 0)) + Math.min(Math.max(a, b, d), 0) - R; };
  const zlij = (a, b, k) => { const h = Math.max(k - Math.abs(a - b), 0) / k; return Math.min(a, b) - h * h * k * 0.25; };
  const grad = (f, x, y, z, n) => { const e = 1e-3; return n.set(f(x + e, y, z) - f(x - e, y, z), f(x, y + e, z) - f(x, y - e, z), f(x, y, z + e) - f(x, y, z - e)).multiplyScalar(0.5 / e); };
  const _g = new THREE.Vector3();
  // premakne točko na ploskev f = nivo (Newton); vRavnini: ostane pri istem z
  function naPloskev(f, p, nivo = 0, vRavnini = false, n = 3) {
    for (let i = 0; i < n; i++) { grad(f, p.x, p.y, p.z, _g); if (vRavnini) _g.z = 0; const l = _g.lengthSq(); if (l < 1e-6) break; p.addScaledVector(_g, -(f(p.x, p.y, p.z) - nivo) / l); }
    return p;
  }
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
  const naGlobino = (f, O, d) => { const T = O.map((p) => naPloskev(f, p.clone(), -d, true, 3)); T.push(T[0].clone()); return T; };
  return { skatla, zlij, grad, naPloskev, lupinaPolja, obris, naGlobino };
}
