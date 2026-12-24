// Oblika amebe: ena sama sklenjena ploskev iz polja razdalj (znotraj < 0), mreža te ploskve in čist izrez četrtine.
// Uporablja jo celice/ameba.js. Enota modela je 250 µm; podlaga je ravnina xz, y gleda navzgor, ameba leze proti +x.
//
// Mreža je razdeljena na nepremični del in škatle (čaša s plenom, krčljivi mehurček), ki se med gibanjem računajo znova.
// Škatla leži na isti mreži vozlišč kot okolica, zato se robova ujemata brez reže.

export const ENOTA = 250; // µm

// ---------- polje: telo, zadek in panožice ----------
// Vsaka cev je lomljenka [x, y, z, polmer]; ky > 1 jo splošči. kap = debelina bistre kapice na konici.
const CEVI = {
  telo: { ky: 1.5, T: [[-0.79, -0.015, 0.015, 0.11], [-0.62, 0, 0.02, 0.165], [-0.36, 0.01, 0.02, 0.225], [-0.05, 0.015, 0.015, 0.27], [0.2, 0.01, 0.01, 0.215]] },
  // vodilna panožica v smeri gibanja in stranske različnih dolžin
  vodilna: { ky: 1.15, kap: 0.08, T: [[0.12, 0.005, 0.01, 0.19], [0.36, 0.005, 0.05, 0.158], [0.6, 0, 0.04, 0.147], [0.78, 0, -0.005, 0.138]] },
  zadnja: { ky: 1.08, kap: 0.045, T: [[0.05, 0.01, -0.1, 0.17], [0.26, 0.01, -0.3, 0.126], [0.42, 0, -0.45, 0.112], [0.58, 0.005, -0.53, 0.102]] },
  plenilka: { ky: 1.05, kap: 0.03, T: [[0.02, 0.005, 0.1, 0.18], [0.16, 0, 0.27, 0.138], [0.29, 0, 0.38, 0.122], [0.36, 0, 0.43, 0.117]] },
  prosta: { ky: 1, kap: 0.04, T: [[-0.28, 0.02, -0.08, 0.15], [-0.38, 0.07, -0.28, 0.108], [-0.42, 0.16, -0.43, 0.094], [-0.36, 0.27, -0.55, 0.086]] },
  kratka: { ky: 1.08, kap: 0.055, T: [[-0.26, 0.01, 0.08, 0.17], [-0.32, 0, 0.27, 0.126], [-0.27, 0, 0.42, 0.112]] },
};
export const YB = 0.122; // podlaga: spodnja stran amebe je na njej sploščena
export const EKTO = 0.022; // debelina bistre ektoplazme ob straneh (5,5 µm)

export function oblikaAmebe(THREE) {
  const zlij = (a, b, k) => { const h = Math.max(k - Math.abs(a - b), 0) / k; return Math.min(a, b) - h * h * k * 0.25; };
  const gladko = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
  // lomljenka z gladkim potekom; krajsaj skrajša konec za dano dolžino (endoplazma se konča pred kapico)
  function cev({ T, ky }, n, krajsaj = 0) {
    const K = new THREE.CatmullRomCurve3(T.map(([x, y, z]) => new THREE.Vector3(x, y, z))), L = K.getLength(), m = T.length - 1, P = [];
    for (let i = 0; i <= n; i++) {
      const u = (i / n) * (1 - krajsaj / L), t = K.getUtoTmapping(u), p = K.getPoint(t), a = Math.min(m - 1, Math.floor(t * m)), w = t * m - a;
      P.push([p.x, p.y, p.z, T[a][3] + (T[a + 1][3] - T[a][3]) * (w * w * (3 - 2 * w))]);
    }
    const S = [];
    for (let i = 0; i < n; i++) { const [ax, ay, az, ar] = P[i], [bx, by, bz, br] = P[i + 1], ux = bx - ax, uy = (by - ay) * ky, uz = bz - az; S.push([ax, ay, az, ar, ux, uy, uz, br - ar, 1 / (ux * ux + uy * uy + uz * uz)]); }
    const r = Math.max(...P.map((p) => p[3])), o = [0, 1, 2].flatMap((k) => [Math.min(...P.map((p) => p[k])), Math.max(...P.map((p) => p[k]))]);
    return { S, P, r, o, ky, L };
  }
  const zun = {}, not = {};
  for (const [id, c] of Object.entries(CEVI)) { const n = id === "telo" ? 9 : 8; zun[id] = cev(c, n); not[id] = cev(c, n, c.kap || 0); }
  let lat = 0; // odmik od osi zadnje izračunane cevi (za vzdolžne grebene)
  function razdalja(c, x, y, z) {
    let m = 1e9, l = 0;
    for (const s of c.S) {
      const px = x - s[0], py = (y - s[1]) * c.ky, pz = z - s[2], t = Math.min(1, Math.max(0, (px * s[4] + py * s[5] + pz * s[6]) * s[8]));
      const dx = px - s[4] * t, dy = py - s[5] * t, dz = pz - s[6] * t, d = Math.sqrt(dx * dx + dy * dy + dz * dz) - s[3] - s[7] * t;
      if (d < m) { m = d; l = (px * s[6] - pz * s[4]) * Math.sqrt(s[8]); }
    }
    lat = l;
    return m;
  }
  const ZLIV = 0.13;
  // f(x, y, z, e): e = 0 celična membrana, e > 0 endoplazma e pod njo (na konicah globlje)
  function polje(x, y, z, e) {
    const C = e ? not : zun;
    let f = razdalja(C.telo, x, y, z), greben = lat, naj = f;
    for (const id in C) {
      if (id === "telo") continue;
      const c = C[id], o = c.o, dx = Math.max(o[0] - x, x - o[1], 0), dy = Math.max(o[2] - y, y - o[3], 0), dz = Math.max(o[4] - z, z - o[5], 0);
      if (Math.sqrt(dx * dx + dy * dy + dz * dz) - c.r > f + ZLIV) continue;
      const d = razdalja(c, x, y, z);
      if (d < naj) { naj = d; greben = lat; }
      f = zlij(f, d, ZLIV);
    }
    f += e;
    // neravna površina: rahlo valovanje, vzdolžni grebeni na hrbtu in nagubani zadek (uroid)
    f += 0.007 * Math.sin(8 * x + 3 * z) * Math.sin(9 * z - 4 * x + 1);
    if (y > 0.02) f -= 0.0065 * Math.cos(greben * 62) * gladko(0.02, 0.09, y) * gladko(-0.75, -0.5, x);
    if (x < -0.52) f -= (e ? 0.45 : 1) * gladko(-0.52, -0.72, x) * (0.013 * Math.sin(41 * x + 9 * z) * Math.sin(38 * z + 17 * y + 2) + 0.011 * Math.sin(33 * y - 21 * z + 24 * x));
    // ravna spodnja stran na podlagi (gladek maksimum)
    return -zlij(-f, y + YB - e, 0.05);
  }
  // čaša okoli plena: krogelna skleda (središče c, os d proti plenu, kot roba th), polmer sredine stene R, pol debeline w
  function skleda(x, y, z, k) {
    const px = x - k.c.x, py = y - k.c.y, pz = z - k.c.z, r = Math.sqrt(px * px + py * py + pz * pz), a = -(px * k.d.x + py * k.d.y + pz * k.d.z), b = Math.sqrt(Math.max(0, r * r - a * a));
    if (k.th >= Math.PI || Math.atan2(b, a) <= k.th) return Math.abs(r - k.R) - k.w;
    return Math.hypot(a - k.R * Math.cos(k.th), b - k.R * Math.sin(k.th)) - k.w;
  }
  return { zun, not, polje, skleda, zlij, gladko };
}

// ---------- mreža ploskve (surface nets) na skupni mreži vozlišč ----------
// Vozlišče (i, j, k) leži v (i, j, k) · h. od/do = obseg vozlišč, brez = škatle, ki jih izpusti (računajo se posebej).
// vred(i, j, k) po želji vrne shranjeno vrednost v vozlišču; hitro: preskoči kose, ki so daleč od ploskve.
const vSkatli = (b, i, j, k) => i >= b.od[0] && i < b.do[0] && j >= b.od[1] && j < b.do[1] && k >= b.od[2] && k < b.do[2];
export function mrezaPloskve(f, h, { od, do: konec, brez = [], vred = null, hitro = false }) {
  const [i0, j0, k0] = od, ni = konec[0] - i0 + 3, nj = konec[1] - j0 + 3, nk = konec[2] - k0 + 3;
  const F = new Float32Array(ni * nj * nk).fill(NaN), C = new Int32Array(ni * nj * nk).fill(-1), pos = [], nor = [], tri = [];
  const v = (i, j, k) => { const o = (i - i0 + 1) * nj * nk + (j - j0 + 1) * nk + (k - k0 + 1); let a = F[o]; if (a !== a) { a = vred ? vred(i, j, k) : f(i * h, j * h, k * h); F[o] = a; } return a; };
  const V8 = new Float64Array(8), E = 0.0015;
  function celica(i, j, k) {
    const o = (i - i0 + 1) * nj * nk + (j - j0 + 1) * nk + (k - k0 + 1);
    if (C[o] >= 0) return C[o];
    for (let a = 0; a < 8; a++) V8[a] = v(i + (a & 1), j + ((a >> 1) & 1), k + (a >> 2));
    let sx = 0, sy = 0, sz = 0, n = 0;
    for (let a = 0; a < 8; a++) for (let b = 1; b < 8; b <<= 1) {
      if (a & b) continue;
      const p = V8[a], q = V8[a | b];
      if (p < 0 === q < 0) continue;
      const t = p / (p - q);
      sx += (a & 1) + (b === 1 ? t : 0); sy += ((a >> 1) & 1) + (b === 2 ? t : 0); sz += (a >> 2) + (b === 4 ? t : 0); n++;
    }
    let x = (i + sx / n) * h, y = (j + sy / n) * h, z = (k + sz / n) * h;
    // en Newtonov korak na ploskev; isti gradient da normalo
    const f0 = f(x, y, z), gx = (f(x + E, y, z) - f0) / E, gy = (f(x, y + E, z) - f0) / E, gz = (f(x, y, z + E) - f0) / E, g2 = Math.max(0.2, gx * gx + gy * gy + gz * gz), s = Math.max(-h, Math.min(h, f0 / g2)), l = Math.hypot(gx, gy, gz) || 1;
    x -= gx * s; y -= gy * s; z -= gz * s;
    pos.push(x, y, z); nor.push(gx / l, gy / l, gz / l);
    return (C[o] = pos.length / 3 - 1);
  }
  const stiri = (a, b, c, d) => {
    const q = (m, n) => (pos[3 * m] - pos[3 * n]) ** 2 + (pos[3 * m + 1] - pos[3 * n + 1]) ** 2 + (pos[3 * m + 2] - pos[3 * n + 2]) ** 2;
    if (q(a, c) <= q(b, d)) tri.push(a, b, c, a, c, d); else tri.push(a, b, d, b, c, d);
  };
  function vozlisce(i, j, k) {
    for (const b of brez) if (vSkatli(b, i, j, k)) return;
    const a = v(i, j, k) < 0;
    if (a !== v(i + 1, j, k) < 0) { const q = [celica(i, j - 1, k - 1), celica(i, j, k - 1), celica(i, j, k), celica(i, j - 1, k)]; if (a) stiri(...q); else stiri(q[3], q[2], q[1], q[0]); }
    if (a !== v(i, j + 1, k) < 0) { const q = [celica(i - 1, j, k), celica(i, j, k), celica(i, j, k - 1), celica(i - 1, j, k - 1)]; if (a) stiri(...q); else stiri(q[3], q[2], q[1], q[0]); }
    if (a !== v(i, j, k + 1) < 0) { const q = [celica(i - 1, j - 1, k), celica(i, j - 1, k), celica(i, j, k), celica(i - 1, j, k)]; if (a) stiri(...q); else stiri(q[3], q[2], q[1], q[0]); }
  }
  const K = hitro ? 4 : 1e9, R = K * h * 0.87 * 1.5;
  for (let i = i0; i < konec[0]; i += K) for (let j = j0; j < konec[1]; j += K) for (let k = k0; k < konec[2]; k += K) {
    if (hitro && Math.abs(f((i + 2) * h, (j + 2) * h, (k + 2) * h)) > R) continue;
    for (let a = i; a < Math.min(i + K, konec[0]); a++) for (let b = j; b < Math.min(j + K, konec[1]); b++) for (let c = k; c < Math.min(k + K, konec[2]); c++) vozlisce(a, b, c);
  }
  return { pos, nor, tri };
}

// ---------- izrez: odreže četrtino y > 0, z > zc; trikotniki na robu se natančno razrežejo ----------
// Vrne { ostane, pokrov }: vsak je slovar razred → { pos, nor, idx }; razred(x, y, z) razdeli ploskev na dele.
export function izrezi({ pos, nor, tri }, zc, razred = () => "") {
  const P = pos.slice(), N = nor.slice(), rob = new Map(), kosi = { ostane: {}, pokrov: {} };
  const presek = (a, b, os, c) => {
    if (a > b) [a, b] = [b, a];
    const kl = a + "," + b + "," + os;
    if (rob.has(kl)) return rob.get(kl);
    const t = (c - P[3 * a + os]) / (P[3 * b + os] - P[3 * a + os]), i = P.length / 3, n = [0, 1, 2].map((m) => N[3 * a + m] + (N[3 * b + m] - N[3 * a + m]) * t), l = Math.hypot(...n) || 1;
    for (let m = 0; m < 3; m++) { P.push(m === os ? c : P[3 * a + m] + (P[3 * b + m] - P[3 * a + m]) * t); N.push(n[m] / l); }
    rob.set(kl, i);
    return i;
  };
  const razdeli = (poli, os, c) => { // [spodaj, zgoraj]
    const A = [], B = [];
    for (let i = 0; i < poli.length; i++) {
      const a = poli[i], b = poli[(i + 1) % poli.length], da = P[3 * a + os] - c, db = P[3 * b + os] - c;
      if (da <= 0) A.push(a);
      if (da >= 0) B.push(a);
      if ((da < 0 && db > 0) || (da > 0 && db < 0)) { const m = presek(a, b, os, c); A.push(m); B.push(m); }
    }
    return [A, B];
  };
  const dodaj = (kam, poli) => {
    for (let i = 1; i + 1 < poli.length; i++) {
      const t = [poli[0], poli[i], poli[i + 1]], s = [0, 1, 2].map((m) => (P[3 * t[0] + m] + P[3 * t[1] + m] + P[3 * t[2] + m]) / 3), r = razred(...s);
      (kosi[kam][r] ??= []).push(...t);
    }
  };
  for (let i = 0; i < tri.length; i += 3) {
    const t = [tri[i], tri[i + 1], tri[i + 2]], y = t.map((a) => P[3 * a + 1]), z = t.map((a) => P[3 * a + 2] - zc);
    if (Math.max(...y) <= 0 || Math.max(...z) <= 0) { dodaj("ostane", t); continue; }
    if (Math.min(...y) >= 0 && Math.min(...z) >= 0) { dodaj("pokrov", t); continue; }
    const [sp, zg] = razdeli(t, 1, 0);
    if (sp.length > 2) dodaj("ostane", sp);
    if (zg.length > 2) { const [a, b] = razdeli(zg, 2, zc); if (a.length > 2) dodaj("ostane", a); if (b.length > 2) dodaj("pokrov", b); }
  }
  const strni = (T) => { const m = new Map(), o = { pos: [], nor: [], idx: [] }; for (const a of T) { let b = m.get(a); if (b === undefined) { b = m.size; m.set(a, b); o.pos.push(P[3 * a], P[3 * a + 1], P[3 * a + 2]); o.nor.push(N[3 * a], N[3 * a + 1], N[3 * a + 2]); } o.idx.push(b); } return o; };
  for (const s of Object.values(kosi)) for (const r in s) s[r] = strni(s[r]);
  return kosi;
}

// ---------- ploskev prereza: pasovi med nivoji polj v ravnini y = 0 (os 1) ali z = zc (os 2) ----------
// vred(u, v) → vrednosti polj v točki; pasovi = { ime: [(vrednosti) → g, …] } (v pasu so vsi g < 0). Vrne ime → točke trikotnikov.
export function pasoviReza(vred, H, { od, do: konec, brez = [] }, pasovi) {
  const n1 = konec[1] - od[1] + 1, G = [], out = {}, imena = Object.keys(pasovi);
  for (const m of imena) out[m] = [];
  const val = (i, j) => { const o = (i - od[0]) * n1 + j - od[1]; return (G[o] ??= vred(i * H, j * H)); };
  for (let i = od[0]; i < konec[0]; i++) for (let j = od[1]; j < konec[1]; j++) {
    if (brez.some((b) => i >= b.od[0] && i < b.do[0] && j >= b.od[1] && j < b.do[1])) continue;
    const Q = [[i, j], [i + 1, j], [i, j + 1], [i + 1, j + 1]].map(([a, b]) => ({ u: a * H, v: b * H, w: val(a, b) }));
    if (Q.every((q) => q.w[0] > 0)) continue; // zunaj celice
    for (const T of [[Q[0], Q[1], Q[2]], [Q[1], Q[3], Q[2]]]) for (const m of imena) {
      let poli = T;
      for (const g of pasovi[m]) {
        const n = [];
        for (let a = 0; a < poli.length; a++) {
          const p = poli[a], q = poli[(a + 1) % poli.length], gp = g(p.w), gq = g(q.w);
          if (gp <= 0) n.push(p);
          if (gp < 0 !== gq < 0 && gp !== gq) { const t = gp / (gp - gq); if (t > 0 && t < 1) n.push({ u: p.u + (q.u - p.u) * t, v: p.v + (q.v - p.v) * t, w: p.w.map((x, k) => x + (q.w[k] - x) * t) }); }
        }
        poli = n;
        if (poli.length < 3) break;
      }
      for (let a = 1; a + 1 < poli.length; a++) out[m].push([poli[0].u, poli[0].v, poli[a].u, poli[a].v, poli[a + 1].u, poli[a + 1].v]);
    }
  }
  return out;
}
