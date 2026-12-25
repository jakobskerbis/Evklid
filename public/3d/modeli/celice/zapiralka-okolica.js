// Okolica listne reže v mikrometrih: povrhnjica s sestavljankastimi celicami (ploskev z odprtinama za zapiralki, ki se ob
// odpiranju premakne z njima) in celice gobastega tkiva pod njo. Uporablja jo zapiralka.js.
import { gladko, omeji, KOT_STIKA } from "./zapiralka-oblika.js";

export const KOS = { x0: -37, x1: 37, z0: -76, z1: 0, dno: -10, vrh: 7 }; // košček povrhnjice, µm
// Središči rež v koščku; prvo reže prednja ravnina z = 0 po sredini, drugo je celo in zasukano (lega rež v listu ni urejena).
export const REZE = [{ x: 0, z: 0, kot: 0 }, { x: 7, z: -48, kot: 1.0 }];
const SEMENA = [[-30, -8], [30, -10], [-16, -32], [15, -27], [-36, -34], [36, -34], [-18, -56], [36, -58], [1, -74], [-37, -62], [26, -78], [-21, -80]];

export function vRezo(R, x, z, out) { const c = Math.cos(R.kot), s = Math.sin(R.kot), a = x - R.x, b = z - R.z; out.x = a * c - b * s; out.z = a * s + b * c; return out; }
export function izReze(R, p) { const c = Math.cos(R.kot), s = Math.sin(R.kot), a = p.x, b = p.z; p.x = R.x + a * c + b * s; p.z = R.z - a * s + b * c; return p; }

// Kateri povrhnjični celici pripada točka in koliko je oddaljena od stene med celicama.
export function celicaV(x, z) {
  const u = x + 2.5 * Math.sin(z * 0.43 + 1.3) + 1.3 * Math.sin(z * 0.21 + x * 0.17), v = z + 2.5 * Math.sin(x * 0.41 + 0.7) + 1.3 * Math.sin(x * 0.23 - z * 0.19);
  let b = 1e9, id = 0;
  for (let i = 0; i < SEMENA.length; i++) { const d = (SEMENA[i][0] - u) ** 2 + (SEMENA[i][1] - v) ** 2; if (d < b) { b = d; id = i; } }
  let e = 1e9;
  for (let i = 0; i < SEMENA.length; i++) if (i !== id) { const S = SEMENA[i], T = SEMENA[id]; e = Math.min(e, ((S[0] - u) ** 2 + (S[1] - v) ** 2 - b) / (2 * Math.hypot(S[0] - T[0], S[1] - T[1]))); }
  return { id, e };
}

export function povrhnjica(THREE, Z, TAU_MIR = 0.5) {
  // obris stika z zapiralkama v mirovni legi: pol obrisa (x ≥ 0), parameter s ∈ [−1, 1]
  const NS = 72, P = new THREE.Vector3(), L = { x: 0, z: 0 };
  Z.nastavi(TAU_MIR);
  const obris = []; for (let i = 0; i <= NS; i++) { const s = -1 + 2 * i / NS; Z.tocka(s, KOT_STIKA, 0, 1, P); obris.push([Math.max(0, P.x), P.z, s]); }
  // najbližja točka obrisa: { d (znotraj < 0), s, stran, x, z }
  function najblizja(k, x, z) {
    vRezo(REZE[k], x, z, L);
    const X = Math.abs(L.x), Y = L.z; let m = 1e9, s = 0, bx = 0, bz = 0, zn = 1;
    for (let i = 0; i < NS; i++) {
      const a = obris[i], b = obris[i + 1], ux = b[0] - a[0], uz = b[1] - a[1], t = omeji(((X - a[0]) * ux + (Y - a[1]) * uz) / (ux * ux + uz * uz), 0, 1);
      const px = a[0] + ux * t, pz = a[1] + uz * t, d = (X - px) ** 2 + (Y - pz) ** 2;
      if (d < m) { m = d; s = a[2] + (b[2] - a[2]) * t; bx = px; bz = pz; zn = ux * (Y - a[1]) - uz * (X - a[0]) > 0 ? -1 : 1; }
    }
    return { d: Math.sqrt(m) * zn, s, stran: L.x < 0 ? -1 : 1, x: bx, z: bz };
  }
  const naRob = (k, n) => izReze(REZE[k], new THREE.Vector3(n.stran * n.x, 0, n.z));
  // Mreža ploskve (smer = 1 zunanja, −1 notranja stran): oglišča ležijo na stenah med celicami in na obrisu zapiralk.
  function plosca(h, smer) {
    const { x0, x1, z0, z1 } = KOS, nx = Math.round((x1 - x0) / h), nz = Math.round((z1 - z0) / h), T = [], tri = [];
    const dodaj = (x, z, n) => {
      const { id, e } = celicaV(x, z), q = 0.1, gr = Math.hypot(celicaV(x + q, z).e - e, celicaV(x, z + q).e - e) / q, v = { x, z, id, e: Math.max(0, e), eb: Math.max(0, e) / Math.min(1, Math.max(0.15, gr)), v: [] }; // eb: prava razdalja do stene
      for (let k = 0; k < 2; k++) { if (Math.hypot(x - REZE[k].x, z - REZE[k].z) > 40) continue; const m = n && n.k === k ? { ...n, d: 0 } : najblizja(k, x, z); if (m.d < 14) v.v.push({ k, s: m.s, stran: m.stran, d: Math.max(0, m.d) }); }
      T.push(v); return T.length - 1;
    };
    const H = [];
    for (let i = 0; i <= nx; i++) for (let j = 0; j <= nz; j++) {
      let x = x0 + (x1 - x0) * i / nx, z = z0 + (z1 - z0) * j / nz;
      const naX = i === 0 || i === nx, naZ = j === 0 || j === nz;
      let c = celicaV(x, z);
      for (let t = 0; t < 2 && c.e < 0.5 * h && !(naX && naZ); t++) { // na steno med celicama
        const q = 0.05, gx = naX ? 0 : (celicaV(x + q, z).e - celicaV(x - q, z).e) / (2 * q), gz = naZ ? 0 : (celicaV(x, z + q).e - celicaV(x, z - q).e) / (2 * q), g = gx * gx + gz * gz;
        if (g < 0.1) break;
        x -= gx * omeji(c.e / g, 0, 0.5 * h); z -= gz * omeji(c.e / g, 0, 0.5 * h); c = celicaV(x, z);
      }
      let hh = 99, rob = null;
      for (let k = 0; k < 2; k++) if (Math.hypot(x - REZE[k].x, z - REZE[k].z) < 40) {
        const n = najblizja(k, x, z); let d = n.d;
        if (Math.abs(d) < 0.4 * h) { const p = naRob(k, n); if (naZ && j === nz) p.z = z1; x = p.x; z = p.z; rob = { k, s: n.s, stran: n.stran }; d = 0; }
        hh = Math.min(hh, d);
      }
      H.push(hh); dodaj(x, z, rob);
    }
    const cepi = new Map();
    const vmes = (a, b) => {
      const kl = a < b ? a * 1e6 + b : b * 1e6 + a; if (cepi.has(kl)) return cepi.get(kl);
      const t = H[a] / (H[a] - H[b]), x = T[a].x + (T[b].x - T[a].x) * t, z = T[a].z + (T[b].z - T[a].z) * t, k = Math.hypot(x - REZE[0].x, z - REZE[0].z) < Math.hypot(x - REZE[1].x, z - REZE[1].z) ? 0 : 1;
      const n = najblizja(k, x, z), p = naRob(k, n), i = dodaj(p.x, T[a].z === z1 && T[b].z === z1 ? z1 : Math.min(z1, p.z), { k, s: n.s, stran: n.stran }); H.push(0); cepi.set(kl, i); return i;
    };
    const trik = (a, b, c) => { // obdrži le del zunaj obrisa
      const I = [a, b, c], O = [];
      for (let i = 0; i < 3; i++) { const p = I[i], n = I[(i + 1) % 3]; if (H[p] >= 0) O.push(p); if (H[p] > 0 !== H[n] > 0 && H[p] !== 0 && H[n] !== 0) O.push(vmes(p, n)); }
      if (I.every((i) => H[i] <= 0)) return;
      for (let i = 1; i + 1 < O.length; i++) tri.push(O[0], O[i], O[i + 1]);
    };
    for (let i = 0; i < nx; i++) for (let j = 0; j < nz; j++) {
      const a = i * (nz + 1) + j, b = a + 1, c = a + nz + 1, d = c + 1;
      // zgoraj gleda normala v +y; diagonala izmenično, da ni vidne smeri mreže
      const S = (i + j) % 2 ? [[a, b, d], [a, d, c]] : [[a, b, c], [b, d, c]];
      for (const [p, q, r] of S) if (smer > 0) trik(p, q, r); else trik(p, r, q);
    }
    // odstrani neuporabljena oglišča
    const nova = new Map(), V = [], idx = [];
    for (const i of tri) { if (!nova.has(i)) { nova.set(i, V.length); V.push(T[i]); } idx.push(nova.get(i)); }
    const g = new THREE.BufferGeometry(), pos = new Float32Array(V.length * 3);
    g.setAttribute("position", new THREE.BufferAttribute(pos, 3)); g.setIndex(idx);
    // zunanja stena je nad vsako celico rahlo izbočena, ob stenah med celicami je žlebič
    const mir = V.map((t) => (smer > 0 ? KOS.vrh - 2.9 * Math.pow(1 - Math.min(1, t.e / 7), 2) : KOS.dno + 1.1 * (1 - gladko(0, 2.4, t.e))));
    const stikMir = new Map(), a1 = new THREE.Vector3();
    const stik = (v) => Z.tocka(v.s, smer * KOT_STIKA, 0, v.stran, a1);
    Z.nastavi(TAU_MIR);
    V.forEach((t, i) => t.v.forEach((v, j) => { const p = stik(v); stikMir.set(i * 2 + j, [p.x, p.z]); }));
    // premakne ploskev na trenutno obliko zapiralk (Z.nastavi že klican)
    function osvezi() {
      V.forEach((t, i) => {
        let x = t.x, y = mir[i], z = t.z;
        t.v.forEach((v, j) => {
          const p = stik(v), m = stikMir.get(i * 2 + j), w = 1 - gladko(0, 13, v.d), wy = 1 - gladko(0, 5, v.d);
          const R = REZE[v.k], c = Math.cos(R.kot), s = Math.sin(R.kot), dx = (p.x - m[0]) * w, dz = (p.z - m[1]) * w;
          x += dx * c + dz * s; if (t.z !== KOS.z1) z += dz * c - dx * s;
          y += (p.y - y) * wy;
        });
        pos[3 * i] = x; pos[3 * i + 1] = y; pos[3 * i + 2] = Math.min(KOS.z1, z);
      });
      g.attributes.position.needsUpdate = true; g.computeVertexNormals(); g.computeBoundingSphere(); g.boundingBox = null;
    }
    const rob = (os, vr) => { const O = []; V.forEach((t, i) => { if (t[os] === vr) O.push(i); }); const k = os === "x" ? "z" : "x"; return O.sort((a, b) => V[a][k] - V[b][k]); };
    return { g, V, osvezi, robovi: { z1: rob("z", KOS.z1), z0: rob("z", KOS.z0), x0: rob("x", KOS.x0), x1: rob("x", KOS.x1) } };
  }
  return { plosca, najblizja };
}

// Celice gobastega tkiva: zaobljene, z ravnimi stiki tam, kjer se dotikajo, vmes je zrak; pod režama je zračni prostor.
// Celice z z = 0 reže prednja ravnina po sredini. Vrne [{ c: Vector3, R, ravnine: [[normala, razdalja]], r(smer) }].
export const VOTLINA = 14.5; // najmanjša vodoravna razdalja središča celice zgornje vrste od sredine reže, µm
export function gobastoTkivo(THREE, rnd, sum) {
  const C = [];
  for (let v = 0; v < 2; v++) for (let j = 0; j < 4; j++) for (let i = 0; i < 4; i++) {
    const x = -28 + 18.67 * i + (j ? (rnd() - 0.5) * 5 : 0) + (v ? (j % 2 ? 4 : -3) * (Math.abs(i - 1.5) < 1 ? 1 : 0) : 0), z = -20 * j + (j ? (rnd() - 0.5) * 4 : 0), y = v ? -34.5 + (rnd() - 0.5) * 2.5 : -18.9;
    const R = 9.3 + rnd() * 1.4;
    if (!v && REZE.some((r) => Math.hypot(x - r.x, z - r.z) < VOTLINA)) continue;
    C.push({ c: new THREE.Vector3(x, y, z), R, v, ravnine: [], faza: rnd() * 50 });
  }
  const n = new THREE.Vector3();
  for (const a of C) {
    if (!a.v) a.ravnine.push([new THREE.Vector3(0, 1, 0), KOS.dno - a.c.y]);
    for (const b of C) if (a !== b) { const D = n.copy(b.c).sub(a.c).length(); if (D < a.R + b.R + 8) a.ravnine.push([n.clone().divideScalar(D), (D * D + a.R * a.R - b.R * b.R) / (2 * D), b]); }
    // polmer v smeri d: krogla z izrastki proti bližnjim sosedam, odrezana na ravnih stikih
    a.r = (d) => {
      let r = a.R * (1 + 0.05 * sum(d.x * 1.6 + a.faza, d.y * 1.6, d.z * 1.6));
      for (const [m, dd] of a.ravnine) { const k = d.dot(m); if (k > 0.5 && dd < 12.5) r += Math.max(0, dd + 0.6 - a.R) * gladko(0.72, 0.97, k); }
      for (const [m, dd] of a.ravnine) { const k = d.dot(m); if (k > 0.05) r = Math.min(r, dd / k); }
      return r;
    };
  }
  return C;
}
