// Prikaz »Vlakno« skeletnega mišičnega vlakna: odsek vlakna v tkivu, slojevito odprt od leve proti desni (endomizij in bazalna
// lamina → sarkolema → gole miofibrile s SR in T-cevkami → prečna ploskev reza → izvlečene miofibrile). Mere v µm, os vlakna = x;
// krc = stanje krčenja (L = dolžina sarkomere, s = L / L0, B = barve pasov), ki ga berejo teksture.
// Lega na vlaknu: (x, a, r), a = 0 zgoraj, a = π/2 proti gledalcu. Z-linije vseh miofibril ležijo pri x = k · L0.
import { L0, POLA, BARVE_M as C } from "./orodja.js";

export const VLAKNO = {
  R: 18, // polmer vlakna: 36 µm v premeru (človeška vlakna 10–100 µm)
  R_MF: 17, // do sem segajo miofibrile; plast do sarkoleme zavzemajo jedra in mitohondriji
  D: 0.35, // narisana debelina sarkoleme (v resnici 8 nm)
  XL: -42, XB: -21.5, XS: 3.6, XF: 5 * L0 + L0 / 2 + 0.55, // levi konec, konec lamine, konec sarkoleme, ploskev reza (v pasu A)
};

export function prikazVlakno(THREE, V, T, { hi, B, krc }) {
  const { v3, q, nakljucje, hash, sum, mesano, gladko, mat, rezMat, ploskev, cev, krivulja, zdruzi, barvno, plosca, primerki, mnogokotniki, tekstura, pasPri, hex } = T;
  const { R, R_MF, D, XL, XB, XS, XF } = VLAKNO, G = new THREE.Group(), rnd = nakljucje(41), W1 = v3(0, 0, 0), krci = [], PI = Math.PI;
  const kot = (d) => Math.atan2(Math.sin(d), Math.cos(d));
  const na = (x, a, r, out = v3(0, 0, 0)) => out.set(x, r * Math.cos(a), r * Math.sin(a));

  // smeri, v katere gledajo ploskve: od osi (y, z), vzdolž osi x
  const odOsi = (y = 0, z = 0, k = 1) => { const w = v3(0, 0, 0); return (p) => w.set(0, (p.y - y) * k, (p.z - z) * k); }, vzdolz = (sg) => { const w = v3(sg, 0, 0); return () => w; };

  // ---------- jedra, živčno-mišični stik in satelitska celica: kje se površina dvigne in kje se miofibrile odmaknejo ----------
  // Človeško vlakno ima nad 100 jeder na mm dolžine; na 46 µm s sarkolemo jih je zato osem, od tega tri pod živčno-mišičnim stikom.
  const NMJ = { x: -7.5, a: 0.72, lx: 12, w: 8.5 };
  const J = [[-8.8, 0.95, 0.05], [-10.6, 0.58, -0.12], [-1.6, 0.66, 0.1], [-7.4, 1.95, -0.06], [-1.4, 1.42, 0.12], [-30, 1.2, 0], [-13, 3.6, 0.1], [-24, 5.2, -0.1]].map(([x, a, nag]) => ({ x, a, nag, lx: 5.6 + 0.8 * hash(x, a, 1), w: 2.1 + 0.4 * hash(a, x, 2), t: 1.0, r: 16.45 }));
  J.slice(0, 3).forEach((j) => { j.r = 16.95; j.lx = 4.7; });
  const SAT = { x: -20.5, a: 1.66, nag: 0.03, lx: 7.8, w: 2.3, t: 0.85, r: R + 0.42 };
  const odd = (b, x, a) => { const dx = x - b.x, dt = R * kot(a - b.a), c = Math.cos(b.nag || 0), s = Math.sin(b.nag || 0); return Math.hypot((dx * c + dt * s) / b.lx, (dt * c - dx * s) / b.w); };
  const vdor = (x, a) => { let d = 0; for (const j of J) if (Math.abs(x - j.x) < 11) d = Math.max(d, 1.95 * gladko(1.55, 0.8, odd(j, x, a))); return d; };
  // miofibrile (in vse med njimi) se ob jedru umaknejo proti osi; preslikava polmera je naraščajoča, zato se nič ne seka
  const stisni = (p) => { const r = Math.hypot(p.y, p.z); if (r > 9 && p.x < XS + 6) { const d = vdor(p.x, Math.atan2(p.z, p.y)); if (d) { const k = 1 - (d * Math.pow(r / R_MF, 5)) / r; p.y *= k; p.z *= k; } } return p; };

  // končiči: vejice z gumbi po površini, znotraj dvignjene ploščice (človeški stik je majhen, gumbi merijo 3–4 µm)
  const VEJE = [[0.2, [3.1, 6.6, 10]], [1.15, [3.6, 6.4]], [2.25, [3.8, 7.2]], [3.3, [3.4, 7.0, 10.2]], [4.45, [3.7, 6.3]], [5.4, [4.1, 7.6]]];
  const GUMBI = VEJE.flatMap(([f, r], i) => r.map((d, k) => { const g = f + 0.16 * (hash(i, k, 3) - 0.5); return { i, x: NMJ.x + Math.cos(g) * d, a: NMJ.a + (Math.sin(g) * d * 0.86) / R, lx: 1.75 + 0.35 * hash(i, k, 5), w: 1.5 + 0.25 * hash(k, i, 6), t: 0.85, nag: g }; }));
  const rS = (x, a) => { // zunanja ploskev sarkoleme
    let r = R + 0.1 * sum(x * 0.12, Math.cos(a) * 1.5, Math.sin(a) * 1.5) - 0.62 * gladko(1.25, 0.7, odd(SAT, x, a));
    for (const j of J) if (Math.abs(x - j.x) < 11) r += 0.32 * gladko(1.5, 0.3, odd(j, x, a));
    const n = odd(NMJ, x, a);
    if (n < 1.6) { r += 0.95 * gladko(1.55, 0.85, n); for (const g of GUMBI) r -= 0.6 * gladko(1.45, 0.75, odd({ ...g, lx: g.lx + 0.25, w: g.w + 0.25 }, x, a)); }
    return r;
  };

  // ---------- miofibrile ----------
  // dva obročna sloja ob robu, v sredini rahlo neurejena šestkotna mreža, ki jo odboj enakomerno razporedi
  const RAZ = 1.72, S = [];
  for (const [r, zam] of [[R_MF - 0.86, 0], [R_MF - 2.42, 0.5]]) { const n = Math.round((2 * PI * r) / RAZ); for (let i = 0; i < n; i++) { const a = ((i + zam) / n) * PI * 2, d = zam ? 0.16 * (hash(i, 3, 8) - 0.5) : 0; S.push([(r + d) * Math.cos(a), (r + d) * Math.sin(a)]); } }
  const N0 = S.length;
  for (let i = -13; i <= 13; i++) for (let j = -13; j <= 13; j++) {
    const y = RAZ * (i + j / 2) + (hash(i, j, 1) - 0.5) * 0.6, z = RAZ * j * 0.866 + (hash(i, j, 2) - 0.5) * 0.6;
    if (Math.hypot(y, z) < R_MF - 3.75) S.push([y, z]);
  }
  for (let k = 0; k < 14; k++) for (let i = N0; i < S.length; i++) {
    let dy = 0, dz = 0;
    for (let j = 0; j < S.length; j++) { const y = S[i][0] - S[j][0], z = S[i][1] - S[j][1]; if (j === i || Math.abs(y) > RAZ || Math.abs(z) > RAZ) continue; const d = Math.hypot(y, z); if (d < RAZ * 1.02) { const f = (0.3 * (RAZ * 1.02 - d)) / d; dy += y * f; dz += z * f; } }
    S[i][0] += dy; S[i][1] += dz;
  }
  const CEL = mnogokotniki(S, { razmak: RAZ, reza: 0.14, rob: R_MF });
  // izvlečene so miofibrile v sredini: čim bližje osi snopa, tem daljše; konec je vedno v pasu A
  const SNOP = [2.4, 3.2], R_SNOP = 9.4;
  let glavna = CEL[0];
  for (const c of CEL) { c.d = Math.hypot(c.y - SNOP[0], c.z - SNOP[1]); if (c.d < glavna.d) glavna = c; }
  for (const c of CEL) c.xE = c.d < R_SNOP ? XF + L0 * Math.max(1, Math.round((1 - c.d / R_SNOP) * 7.2 + (hash(c.y, c.z, 9) - 0.5) * 2.6)) : XF;
  glavna.xE = XF + 9 * L0;
  const M = hi ? 14 : 8, tint = new THREE.Color();
  const pTex = tekstura(8, 128, (u, v) => { const p = pasPri(v * krc.L, krc.L), b = krc.B[p], k = 0.95 + 0.1 * hash(Math.floor(u * 8), Math.floor(v * 40), 4); return [b[0] * k, b[1] * k, b[2] * k]; });
  const mfG = [], koG = [];
  const uvP = (p, c) => [((p.y - c.y) * 0.9) / RAZ + 0.5, ((p.z - c.z) * 0.9) / RAZ + 0.5];
  function konec(c, x, sg) { // prečna ploskev konca miofibrile
    const pos = [x, c.y, c.z], nor = [sg, 0, 0], uv = [0.5, 0.5], col = [], idx = [], p = v3(0, 0, 0), k = 0.86 + 0.24 * hash(c.y, c.z, 5);
    if (x < XS) { stisni(p.fromArray(pos)); p.toArray(pos); }
    for (let j = 0; j < M; j++) {
      const a = (j / M) * PI * 2, r = c.r(a); p.set(x, c.y + Math.cos(a) * r, c.z + Math.sin(a) * r); uv.push(...uvP(p, c)); if (x < XS) stisni(p);
      pos.push(p.x, p.y, p.z); nor.push(sg, 0, 0); if (sg > 0) idx.push(0, j + 1, ((j + 1) % M) + 1); else idx.push(0, ((j + 1) % M) + 1, j + 1);
    }
    for (let j = 0; j <= M; j++) col.push(k, k, k);
    const g = new THREE.BufferGeometry();
    for (const [n, A, d] of [["position", pos, 3], ["normal", nor, 3], ["uv", uv, 2], ["color", col, 3]]) g.setAttribute(n, new THREE.Float32BufferAttribute(A, d));
    g.setIndex(idx);
    return g;
  }
  // Telo miofibrile je zgrajeno, kjer se vidi: obodni plasti v celoti, izvlečene od ploskve reza naprej; drugih se vidi le konec.
  for (const c of CEL) {
    const obod = c.i < N0, xs = [obod ? XL : XF - 0.6], sv = 0.86 + 0.24 * hash(c.y, c.z, 5);
    if (obod) for (const j of J) if (Math.hypot(c.y - j.r * Math.cos(j.a), c.z - j.r * Math.sin(j.a)) < 7) for (let x = j.x - 9.5; x <= j.x + 9.6; x += hi ? 1.6 : 3.2) if (x > XL + 0.5 && x < c.xE - 0.5) xs.push(x);
    xs.push(c.xE); xs.sort((a, b) => a - b);
    if (obod || c.xE > XF) mfG.push(ploskev(xs.length - 1, M, (u, v, p) => { const a = v * PI * 2, r = c.r(a); p.set(xs[Math.round(u * (xs.length - 1))], c.y + Math.cos(a) * r, c.z + Math.sin(a) * r); if (xs.length > 2) stisni(p); }, { zanka: true, ven: odOsi(c.y, c.z), uv: (_u, v, p) => [v * 2, p.x / L0], barva: () => tint.setScalar(sv) }));
    koG.push(konec(c, c.xE, 1), konec(c, XL, -1));
  }
  // prečni prerez: debeli filamenti v šestkotni mreži, okoli njih tanki (redkeje kot v resnici)
  const prerezTex = tekstura(128, 128, (u, v) => {
    const x = u * 8, y = (v * 7) / 0.875, j = Math.round(y), i = Math.round(x - (j % 2) * 0.5), dx = x - i - (j % 2) * 0.5, dy = (y - j) * 0.866, d = Math.hypot(dx, dy);
    if (d < 0.23) return hex(0xff7fb4);
    if (d > 0.44 && Math.abs(Math.sin(Math.atan2(dy, dx) * 3)) > 0.8) return hex(0x9fe8cc);
    return hex(0x8c2450);
  });
  const mfMat = mat(0xffffff, { map: pTex, vertexColors: true, roughness: 0.45, clearcoat: 0.5, sheen: 0.3 }), koMat = mat(0xffffff, { map: prerezTex, vertexColors: true, roughness: 0.6, clearcoat: 0.3 });
  koMat.userData.rez = true;
  const mfM = new THREE.Mesh(zdruzi(mfG), mfMat), koM = new THREE.Mesh(zdruzi(koG), koMat);
  G.add(mfM, koM);

  // filamenti, ki štrlijo iz konca najdaljše miofibrile (povečani in redkejši; natančno v prikazu »Sarkomera«)
  const deb = [], tan = [], h0 = glavna;
  for (let i = -2; i <= 2; i++) for (let j = -2; j <= 2; j++) {
    const y = 0.3 * (i + j / 2), z = 0.3 * j * 0.866;
    if (Math.hypot(y, z) < 0.62) deb.push(cev(krivulja([[h0.xE - 0.2, h0.y + y, h0.z + z], [h0.xE + 0.5, h0.y + y * 1.05, h0.z + z * 1.05], [h0.xE + 0.9 + 0.5 * hash(i, j, 3), h0.y + y * 1.25, h0.z + z * 1.25]]), 4, 0.06, hi ? 6 : 4));
    const y2 = y + 0.15, z2 = z + 0.0866;
    if (Math.hypot(y2, z2) < 0.64) tan.push(cev(krivulja([[h0.xE - 0.2, h0.y + y2, h0.z + z2], [h0.xE + 0.8, h0.y + y2 * 1.1, h0.z + z2 * 1.1], [h0.xE + 1.5 + 0.8 * hash(j, i, 8), h0.y + y2 * 1.5, h0.z + z2 * 1.5]]), 4, 0.03, hi ? 5 : 3));
  }
  const debM = new THREE.Mesh(zdruzi(deb), mat(C.MIO, { emissive: new THREE.Color(C.MIO).multiplyScalar(0.15) })), tanM = new THREE.Mesh(zdruzi(tan), mat(C.AKT, { emissive: new THREE.Color(C.AKT).multiplyScalar(0.2) }));
  G.add(debM, tanM);

  // ---------- sarkoplazma: zaprto telo med miofibrilami in plast pod sarkolemo ----------
  const kolobar = (x, r0, r1, sg, n = q(64)) => ploskev(1, n, (u, v, p) => { const a = v * PI * 2; na(x, a, typeof (u ? r1 : r0) === "function" ? (u ? r1 : r0)(a) : (u ? r1 : r0), p); }, { zanka: true, ven: vzdolz(sg) });
  const RSP = 16.3;
  const spG = [
    ploskev(1, q(64), (u, v, p) => na(mesano(XS - 1.5, XF - 0.12, u), v * PI * 2, RSP, p), { zanka: true, ven: odOsi() }),
    kolobar(XF - 0.12, 0, RSP, 1), kolobar(XL + 0.12, 0, (a) => rS(XL, a) - D, -1),
    kolobar(XS - 0.05, 14.5, (a) => rS(XS, a) - D, 1),
  ];
  const spM = new THREE.Mesh(zdruzi(spG), mat(0x6b4fb0, { roughness: 0.75, clearcoat: 0.2 }));
  G.add(spM);

  // ---------- sarkolema: steklena, na robu reza vidna debelina ----------
  const nx = hi ? 96 : 40, nk = hi ? 112 : 44;
  const slMat = mat(C.SARKOLEMA);
  V.steklo(slMat, { a: 0.1, rob: "#ff9aa6", rk: 0.55, rf: 1.2, k: 0.5, tex: "fino", iri: 0.2, difuzno: 0.16 });
  const slM = new THREE.Mesh(ploskev(nx, nk, (u, v, p) => { const x = mesano(XL, XS, u); na(x, v * PI * 2, rS(x, v * PI * 2), p); }, { zanka: true, ven: odOsi() }), slMat);
  slM.renderOrder = 2;
  const pas = (x, r0, r1, sg, b) => barvno(kolobar(x, r0, r1, sg, q(96)), b), rr = (k) => (a) => rS(XS, a) - D * k, rl = (k) => (a) => rS(XL, a) - D * k;
  const slRob = new THREE.Mesh(zdruzi([pas(XS, rr(0.34), rr(0), 1, 0x8a3fc0), pas(XS, rr(0.66), rr(0.34), 1, 0xffe6ea), pas(XS, rr(1), rr(0.66), 1, 0x8a3fc0), pas(XL, rl(1), rl(0), -1, 0x8a3fc0)]), rezMat());
  G.add(slM, slRob);
  // beljakovine sarkoleme, redke
  const beljT = [];
  for (let n = 0; beljT.length < (hi ? 120 : 40) && n < 3000; n++) {
    const x = mesano(XB + 1, XS - 0.4, rnd()), a = rnd() * PI * 2;
    if (odd(NMJ, x, a) < 1.35 || odd(SAT, x, a) < 1.2) continue;
    beljT.push({ p: na(x, a, rS(x, a) + 0.02), n: na(0, a, 1) });
  }
  const beljM = V.beljakovine(beljT, B.beljakovine, 0.17, { visina: 1.2 });
  G.add(beljM);

  // ---------- jedra: podolgovata in sploščena, tik pod sarkolemo ----------
  const leca = (b, r0, kf = 0.5, n = q(26), m = q(20)) => ploskev(n, m, (u, v, p) => { // telo, ukrivljeno po površini vlakna
    const f = u * PI, s = -Math.cos(f), k = Math.pow(Math.sin(f), kf * 2), t = b.w * k * Math.cos(v * PI * 2), c = Math.cos(b.nag || 0), z = Math.sin(b.nag || 0), dx = s * b.lx * c - t * z, dt = s * b.lx * z + t * c;
    const x = b.x + dx, a = b.a + dt / r0;
    na(x, a, (typeof b.r === "function" ? b.r(x, a) : b.r) + b.t * k * Math.sin(v * PI * 2), p);
  }, { zanka: true, ven: (p) => { const a = Math.atan2(p.z, p.y), r = Math.hypot(p.y, p.z) - (typeof b.r === "function" ? b.r(p.x, a) : b.r); return W1.set(0, r * Math.cos(a), r * Math.sin(a)); } });
  const jG = J.map((j) => leca(j, j.r));
  const jM = new THREE.Mesh(zdruzi(jG), mat(B.jedro, { roughness: 0.3 }));
  G.add(jM);

  // ---------- bazalna lamina in endomizij na levem delu ----------
  const rL = (x, a) => rS(x, a) + 0.42 + 1.75 * gladko(1.35, 0.75, odd(SAT, x, a)), xB = (a) => XB + 0.5 * sum(Math.cos(a) * 2.2, Math.sin(a) * 2.2, 5);
  const naL = (u, a, out, dr = 0) => { const x = mesano(XL, xB(a), u); return na(x, a, rL(x, a) + dr, out); };
  const lamMat = mat(C.LAMINA, { roughness: 0.6 });
  const lamM = new THREE.Mesh(zdruzi([
    ploskev(hi ? 46 : 20, nk, (u, v, p) => naL(u, v * PI * 2, p), { zanka: true, ven: odOsi() }),
    ploskev(1, nk, (u, v, p) => { const a = v * PI * 2, x = xB(a); na(x, a, mesano(rS(x, a) + 0.05, rL(x, a), u), p); if (u === 0 && odd(SAT, x, a) < 1.2) na(x, a, rL(x, a) - 0.3, p); }, { zanka: true, ven: vzdolz(1) }),
    ploskev(1, nk, (u, v, p) => { const a = v * PI * 2; na(XL, a, mesano(rS(XL, a), rL(XL, a), u), p); }, { zanka: true, ven: vzdolz(-1) }),
  ]), lamMat);
  G.add(lamM);

  // ---------- satelitska celica med sarkolemo in bazalno lamino ----------
  const satB = { ...SAT, r: (x, a) => rS(x, a) + 0.88 };
  const satMat = mat(C.SAT);
  V.steklo(satMat, { a: 0.42, rob: "#7ff5d6", rk: 0.7, rf: 3, k: 0.5, difuzno: 0.55, iri: 0.1 });
  const satM = new THREE.Mesh(leca(satB, R, 0.62), satMat); satM.renderOrder = 3;
  const satJ = new THREE.Mesh(leca({ ...satB, x: SAT.x + 1.6, lx: 4, w: 1.35, t: 0.55 }, R), mat(0x6a2fd0, { roughness: 0.35 }));
  G.add(satM, satJ);

  // ---------- sosednje vlakno ----------
  const SOS = { y: -27.2, z: -21.8, R: 15.6, XL: -32, XD: 8.5 };
  const JS = [[-22, 0.7, 1], [-9, 1.9, 2], [2, 0.75, 3], [-16, 3.4, 4], [-3, 5.1, 5]].map(([x, a, s]) => ({ x, a, lx: 5.8, w: 2.3, nag: 0.1 * (s % 3 - 1) }));
  const naS = (x, a, r, p) => p.set(x, SOS.y + r * Math.cos(a), SOS.z + r * Math.sin(a));
  const rSos = (x, a) => SOS.R + 0.14 * sum(x * 0.1 + 7, Math.cos(a) * 1.4, Math.sin(a) * 1.4) + JS.reduce((s, j) => s + 0.45 * gladko(1.25, 0.4, odd(j, x, a)), 0);
  const cJ = new THREE.Color(B.jedro), cS = new THREE.Color(0xf0a5a8), cM = new THREE.Color();
  const sosTex = tekstura(16, 128, (u, v) => { const p = pasPri(v * krc.L, krc.L), k = { z: 0.62, a: 0.78, m: 0.72, h: 0.84, i: 1 }[p] * (0.93 + 0.07 * hash(Math.floor(u * 16), 1, 2)) * 255; return [k, k, k]; });
  const sosPl = new THREE.Mesh(ploskev(hi ? 70 : 26, hi ? 72 : 30, (u, v, p) => { const x = mesano(SOS.XL, SOS.XD, u); naS(x, v * PI * 2, rSos(x, v * PI * 2), p); }, {
    zanka: true, ven: odOsi(SOS.y, SOS.z), uv: (_u, v, p) => [v * 8, p.x / L0],
    barva: (u, v) => cM.copy(cS).lerp(cJ, JS.reduce((s, j) => Math.max(s, 0.6 * gladko(1.05, 0.8, odd(j, mesano(SOS.XL, SOS.XD, u), v * PI * 2))), 0)),
  }), mat(0xffffff, { map: sosTex, vertexColors: true, roughness: 0.5 }));
  const sosK = [];
  for (const c of CEL) if (c.rc < SOS.R - 1.35) for (const sg of [-1, 1]) { const g = konec({ ...c }, sg > 0 ? SOS.XD + 0.06 : SOS.XL - 0.06, sg), p = g.attributes.position; for (let i = 0; i < p.count; i++) { const y = c.y + (p.getY(i) - c.y), z = p.getZ(i); p.setXYZ(i, p.getX(i), y + SOS.y, z + SOS.z); } sosK.push(g); }
  const sosKo = new THREE.Mesh(zdruzi(sosK), koMat);
  const obrSos = (x, sg) => [[0, 0.975, 0x6b4fb0], [0.975, 1, 0x8a3fc0]].map(([k0, k1, b]) => barvno(ploskev(1, q(72), (u, v, p) => { const a = v * PI * 2; naS(x, a, rSos(x, a) * (u ? k1 : k0), p); }, { zanka: true, ven: vzdolz(sg) }), b));
  const sosR = new THREE.Mesh(zdruzi([...obrSos(SOS.XD, 1), ...obrSos(SOS.XL, -1)]), rezMat());
  G.add(sosPl, sosKo, sosR);

  // ---------- mitohondriji: med miofibrilami v pasu I ob Z-liniji in v skupinah pod sarkolemo ----------
  const mit = [], trojke = [];
  const pSos = (c, d) => Math.hypot(c.y - d.y, c.z - d.z);
  CEL.forEach((a) => { a.sos = CEL.filter((b) => b !== a && pSos(a, b) < RAZ * 1.45); });
  for (const a of CEL) for (const b of a.sos) if (b.i > a.i) for (const c of b.sos) if (c.i > b.i && a.sos.includes(c)) { // središče očrtanega kroga = stičišče treh miofibril
    const d = 2 * (a.y * (b.z - c.z) + b.y * (c.z - a.z) + c.y * (a.z - b.z)); if (Math.abs(d) < 1.2) continue;
    const A = a.y ** 2 + a.z ** 2, E = b.y ** 2 + b.z ** 2, F = c.y ** 2 + c.z ** 2, y = (A * (b.z - c.z) + E * (c.z - a.z) + F * (a.z - b.z)) / d, z = (A * (c.y - b.y) + E * (a.y - c.y) + F * (b.y - a.y)) / d;
    const pr = Math.min(...[a, b, c].map((k) => Math.hypot(y - k.y, z - k.z) - k.r(Math.atan2(z - k.z, y - k.y)))) - 0.02;
    if (pr > 0.16) trojke.push({ y, z, pr, c: [a, b, c] });
  }
  const POL = 0.5, naZ = [-0.62, 0.62]; // polovica dolžine in odmik od Z-linije: na obeh straneh, v pasu I
  for (const t of trojke) {
    const [e0, , e2] = t.c.map((c) => c.xE).sort((a, b) => a - b);
    if (hash(t.y, t.z, 3) < 0.75) mit.push({ x: XF - 0.35, y: t.y, z: t.z, r: t.pr, l: 0.55, tip: "med" }); // v ploskvi reza
    for (let k = Math.ceil((e0 + 0.6) / L0); k * L0 < e2 - 1; k++) for (const s of naZ) if ((s > 0 || hi) && hash(k, t.y, s) < 0.72) mit.push({ x: k * L0 + s, y: t.y, z: t.z, r: t.pr, l: POL, tip: "med" });
  }
  const obodne = CEL.filter((c) => c.rc > R_MF - 1.2).sort((a, b) => Math.atan2(a.z, a.y) - Math.atan2(b.z, b.y));
  obodne.forEach((c, i) => { // v žlebu med obodnima miofibrilama
    const d = obodne[(i + 1) % obodne.length], y = (c.y + d.y) / 2, z = (c.z + d.z) / 2, k = Math.hypot(y, z), a = Math.atan2(z, y);
    if (pSos(c, d) > RAZ * 1.5) return;
    let r = k; const pr = 0.27; for (let n = 0; n < 60; n++, r += 0.03) { const Y = r * Math.cos(a), Z = r * Math.sin(a); if ([c, d].every((e) => Math.hypot(Y - e.y, Z - e.z) - e.r(Math.atan2(Z - e.z, Y - e.y)) > pr)) break; }
    for (let n = 1; n <= 5; n++) for (const s of naZ) if (n * L0 + s > XS + 0.8 && n * L0 + s < XF - 0.5 && hash(n, a, s) < (hi ? 0.62 : 0.4)) mit.push({ x: n * L0 + s, y: r * Math.cos(a), z: r * Math.sin(a), r: pr, l: POL, tip: "zleb" });
  });
  for (let n = 0, k = 0; k < (hi ? 340 : 110) && n < 6000; n++) { // pod sarkolemo, najgosteje ob polih jeder in ob kapilari
    const ob = rnd() < 0.72, j = J[Math.floor(rnd() * J.length)], x = ob ? j.x + (rnd() < 0.5 ? -1 : 1) * (j.lx + 0.8 + 3 * rnd()) : mesano(XB, XS - 1, rnd()), a = ob ? j.a + (rnd() - 0.5) * 0.42 : PI * (1.25 + 0.5 * (rnd() - 0.5));
    if (x < XB - 3 || x > XS - 1 || J.some((e) => odd(e, x, a) < 1.28 || odd(e, x + 0.7, a) < 1.28 || odd(e, x - 0.7, a) < 1.28)) continue;
    if (mit.some((m) => m.tip === "rob" && Math.hypot(m.x - x, R * kot(m.a - a)) < 1.05)) continue;
    mit.push({ x, a, y: 17.31 * Math.cos(a), z: 17.31 * Math.sin(a), r: 0.27, l: 0.62 + 0.25 * rnd(), tip: "rob" }); k++;
  }
  const mitM = primerki(new THREE.CapsuleGeometry(1, 1.6, hi ? 2 : 1, hi ? 7 : 5).rotateZ(PI / 2), mat(B.mitohondrij, { roughness: 0.36 }), mit.map((m) => ({ p: [m.x, m.y, m.z], s: [m.l / 1.8, m.r, m.r] })));
  G.add(mitM);

  // ---------- SR in T-cevke na delu odkritih miofibril ----------
  const srTex = tekstura(64, 128, (u, v) => {
    const f = krc.L, d = Math.abs(Math.abs(v - 0.5) * f - POLA); // oddaljenost od meje pasov A in I
    if (d < 0.07) return [0, 0, 0, 0];
    if (d < 0.27) return [255, 255, 255, 255];
    const val = 0.13 * Math.sin(v * 31) + 0.08 * Math.sin(v * 53 + 2), c = Math.abs((((u * 10 + val) % 1) + 1) % 1 - 0.5) * 2, okno = Math.abs(v - 0.5) * f < 0.12 ? hash(Math.floor(u * 40), 3, 1) > 0.35 : false;
    return c > 0.58 || okno ? [255, 255, 255, 255] : [0, 0, 0, 0];
  }, { barvna: false, mip: false });
  const sSR = CEL.filter((c) => { const a = Math.atan2(c.z, c.y); return c.rc > R_MF - 1.2 && a > 0.42 && a < 1.72; }).map((c) => ({ c, od: 1, doK: 5 }));
  const jSR = CEL.filter((c) => c.d < R_SNOP && c !== glavna && c.xE > XF + 1.9 * L0 && c.sos.some((e) => e.xE < c.xE - L0 && (e.z > c.z + 0.3 || e.y > c.y + 0.3)) && hash(c.z, c.y, 6) < 0.6).map((c) => { const n = Math.round((c.xE - XF) / L0); return { c, od: 5 + Math.max(1, n - 3), doK: 5 + n }; });
  const PLASC = [...sSR, ...jSR], srG = [], tG = [], TC = [];
  for (const { c, od, doK } of PLASC) {
    srG.push(ploskev(1, M, (u, v, p) => { const a = v * PI * 2, r = c.r(a, 0.075); p.set(L0 * (u ? doK : od), c.y + Math.cos(a) * r, c.z + Math.sin(a) * r); }, { zanka: true, ven: odOsi(c.y, c.z), uv: (_u, v, p) => [v, p.x / L0] }));
    for (let k = od; k < doK; k++) for (const s of [-1, 1]) {
      const xm = (k + 0.5) * L0, x0 = xm + s * POLA;
      TC.push({ x: x0, m: xm });
      const g = ploskev(M, hi ? 5 : 3, (u, v, p) => { const a = u * PI * 2, b = v * PI * 2, r = c.r(a, 0.08 + 0.05 * Math.cos(b)); p.set(x0 + 0.055 * Math.sin(b), c.y + Math.cos(a) * r, c.z + Math.sin(a) * r); }, { zanka: true, ven: (p) => { const a = Math.atan2(p.z - c.z, p.y - c.y), r = Math.hypot(p.y - c.y, p.z - c.z) - c.r(a, 0.08); return W1.set(p.x - x0, r * Math.cos(a), r * Math.sin(a)); } });
      const n = g.attributes.position.count; g.setAttribute("m", new THREE.BufferAttribute(new Float32Array(n).fill(xm), 1));
      tG.push(g);
      if (c.rc > R_MF - 1.2) { // cevka se nadaljuje do sarkoleme
        const a = Math.atan2(c.z, c.y) + 0.045, h = cev(krivulja([na(x0, a, 16.5), na(x0, a, 17.2), na(x0, a, R + 0.02)]), 2, 0.055, hi ? 5 : 3, { kape: false });
        h.setAttribute("m", new THREE.BufferAttribute(new Float32Array(h.attributes.position.count).fill(xm), 1)); tG.push(h);
      }
    }
  }
  const srM = new THREE.Mesh(zdruzi(srG), mat(B.ger, { alphaMap: srTex, alphaTest: 0.5, roughness: 0.4, clearcoat: 0.6, side: THREE.DoubleSide }));
  const tM = new THREE.Mesh(zdruzi(tG), mat(C.TC, { roughness: 0.3, emissive: new THREE.Color(0x30343f) }));
  // odprtine T-cevk na sarkolemi: vrsti ob vsaki sarkomeri, na meji pasov A in I
  const po = [], poM = [];
  for (let k = Math.ceil(XB / L0); k < Math.floor(XS / L0); k++) for (const s of [-1, 1]) for (let i = 0; i < (hi ? 58 : 34); i++) {
    const a = ((i + 0.5 * (k & 1)) / (hi ? 58 : 34)) * PI * 2, xm = (k + 0.5) * L0, x = xm + s * POLA;
    if (x < xB(a) + 0.4 || odd(NMJ, x, a) < 1.2 || odd(SAT, x, a) < 1.15) continue;
    po.push(na(x, a, rS(x, a) + 0.03)); poM.push(xm);
  }
  const porM = V.pike(po, 0x5a1f78, 0.0062, 0.1);
  porM.geometry.setAttribute("m", new THREE.BufferAttribute(new Float32Array(poM), 1));
  G.add(srM, tM, porM);
  krci.push(() => { for (const t of [pTex, sosTex, srTex]) t.userData.osvezi(); });
  // ob krčenju ostane meja pasov A in I enako daleč od sredine sarkomere: x' = m + (x − m) / s (skupina se skrči za s)
  for (const x of [tM, porM]) { const g = x.geometry, p0 = g.attributes.position.array.slice(), m = g.attributes.m.array; g.deleteAttribute("m"); krci.push((s) => { const p = g.attributes.position; for (let i = 0; i < p.count; i++) p.setX(i, m[i] + (p0[i * 3] - m[i]) / s); p.needsUpdate = true; }); }

  // ---------- glikogen: zrnca med miofibrilami ----------
  const glT = [];
  for (let n = 0; glT.length < (hi ? 900 : 320) && n < 20000; n++) {
    const c = CEL[Math.floor(rnd() * CEL.length)], a = rnd() * PI * 2, r = c.r(a, 0.09), y = c.y + Math.cos(a) * r, z = c.z + Math.sin(a) * r;
    if (c.sos.some((e) => Math.hypot(y - e.y, z - e.z) < e.r(Math.atan2(z - e.z, y - e.y)) + 0.05)) continue;
    const obod = Math.hypot(y, z) > 16.2, x = obod ? mesano(XS + 0.3, XF - 0.2, rnd()) : c.d < R_SNOP && rnd() < 0.6 ? mesano(XF, c.xE - 0.2, rnd()) : XF - 0.05;
    glT.push(v3(x, y, z));
  }
  const glM = V.pike(glT, B.glikogen, 0.0052, 0.35, { lovi: true, prag: 0.004 });
  G.add(glM);

  // ---------- živčno-mišični stik ----------
  const visG = (g) => rS(g.x, g.a) + g.t + 0.04;
  const gumbG = GUMBI.map((g) => leca({ ...g, r: visG(g) }, R, 0.5, q(16), q(14)));
  const vrh = na(NMJ.x - 0.4, NMJ.a - 0.03, 22.4);
  const vejG = VEJE.map(([, r], i) => {
    const gs = GUMBI.filter((g) => g.i === i), T0 = [vrh.clone(), na(mesano(NMJ.x, gs[0].x, 0.45), mesano(NMJ.a, gs[0].a, 0.45), 21.7)];
    for (const g of gs) T0.push(na(g.x, g.a, visG(g) + 0.3));
    return cev(krivulja(T0), q(8 * r.length + 8), (t) => 0.62 - 0.26 * t, q(9));
  });
  const POT = krivulja([vrh, na(NMJ.x - 3.4, NMJ.a - 0.1, 23.6), v3(-17, 23.4, 11), v3(-25, 27, 5.5), v3(-35, 30.5, -2)]);
  const akG = cev(POT, q(50), 0.78, q(12), { sredina: true }), kMi = krivulja(Array.from({ length: 14 }, (_, i) => POT.getPointAt(0.2 + (i / 13) * 0.765)));
  const miG = cev(kMi, q(46), (t) => 1.5 - 0.62 * gladko(0.05, 0, t), q(16), { sredina: true, kape: false });
  { // prerezana mielinska ovojnica na obeh koncih: obroč od aksona do zunanjega roba
    const F = [0, 1].map((t) => [kMi.getPointAt(t), kMi.getTangentAt(t), t ? 1.5 : 0.88, t ? 1 : -1]);
    const obr = F.map(([p, t, r, sg]) => { const e = v3(0, 1, 0).cross(t).normalize(), f = t.clone().cross(e), g = ploskev(1, q(16), (u, v, w) => { const a = v * PI * 2, k = u ? r : 0.7; w.copy(p).addScaledVector(e, Math.cos(a) * k).addScaledVector(f, Math.sin(a) * k); }, { zanka: true, ven: () => t.clone().multiplyScalar(sg) }); g.setAttribute("sredina", new THREE.Float32BufferAttribute(Array.from({ length: g.attributes.position.count }, () => p.toArray()).flat(), 3)); return g; });
    miG.userData.obr = obr;
  }
  const nmMat = mat(C.PLO, { roughness: 0.32, clearcoat: 0.9 });
  const nmM = new THREE.Mesh(zdruzi([...gumbG, ...vejG]), nmMat), akM = new THREE.Mesh(akG, nmMat), miM = new THREE.Mesh(zdruzi([miG, ...miG.userData.obr]), mat(B.mielin, { roughness: 0.45 }));
  G.add(nmM, akM, miM);

  // ---------- kapilara med vlaknoma: levo cela, desno odprta, z rdečimi krvničkami ----------
  const KAP = { R: 2.75, r: 2.35, XL: -34, XD: 15 }; // premer 5,5 µm
  const kapK = krivulja([[KAP.XL, -21.2, -3.4], [-24, -21.4, -2.6], [-12, -21.3, -2.9], [0, -21.5, -2.4], [8, -21.4, -2.9], [KAP.XD, -21.3, -3.2]]);
  const POGLED = v3(0.25, 0.1, 0.96), okvirK = (u) => { const p = kapK.getPointAt(u), t = kapK.getTangentAt(u), e = POGLED.clone().addScaledVector(t, -POGLED.dot(t)).normalize(), f = v3(0, 0, 0).crossVectors(t, e); return { p, t, e, f }; };
  const nU = hi ? 84 : 34, nA = hi ? 22 : 12, OK = Array.from({ length: nU + 1 }, (_, i) => okvirK(i / nU)), odpri = (u) => 1.25 * gladko(0.4, 0.52, u);
  const stena = (r, smer) => { const sr = [], g = ploskev(nU, nA, (u, v, p) => { const O = OK[Math.round(u * nU)], al = odpri(u), a = mesano(al, 2 * PI - al, v); sr.push(O.p.x, O.p.y, O.p.z); p.copy(O.p).addScaledVector(O.e, Math.cos(a) * r).addScaledVector(O.f, Math.sin(a) * r); }, { ven: (p) => { const O = OK[Math.min(nU, Math.max(0, Math.round(((p.x - KAP.XL) / (KAP.XD - KAP.XL)) * nU)))]; return p.clone().sub(O.p).multiplyScalar(smer); } }); g.setAttribute("sredina", new THREE.Float32BufferAttribute(sr, 3)); return g; };
  const robK = [];
  for (const sg of [1, -1]) { const sr = []; const g = ploskev(nU, 1, (u, v, p) => { const O = OK[Math.round(u * nU)], a = sg * odpri(u), r = v ? KAP.R : KAP.r; sr.push(O.p.x, O.p.y, O.p.z); p.copy(O.p).addScaledVector(O.e, Math.cos(a) * r).addScaledVector(O.f, Math.sin(a) * r); }, { ven: () => POGLED }); g.setAttribute("sredina", new THREE.Float32BufferAttribute(sr, 3)); robK.push(g); }
  for (const u of [0, 1]) { const sr = [], O = OK[u * nU], al = odpri(u), g = ploskev(1, nA, (w, v, p) => { const a = mesano(al, 2 * PI - al, v), r = w ? KAP.R : KAP.r; sr.push(O.p.x, O.p.y, O.p.z); p.copy(O.p).addScaledVector(O.e, Math.cos(a) * r).addScaledVector(O.f, Math.sin(a) * r); }, { ven: vzdolz(u ? 1 : -1) }); g.setAttribute("sredina", new THREE.Float32BufferAttribute(sr, 3)); robK.push(g); }
  const kapMat = mat(C.KAP, { roughness: 0.45 }), kapZ = new THREE.Mesh(stena(KAP.R, 1), kapMat), kapN = new THREE.Mesh(stena(KAP.r, -1), mat(0xb8505c, { roughness: 0.5 })), kapR = new THREE.Mesh(zdruzi(robK), mat(0xffd3d6, { roughness: 0.5 }));
  // krvnička se v kapilari zloži v obliko padala (v prostoru meri 7,5 µm, v kapilari je ožja in daljša)
  const eG = new THREE.LatheGeometry([[0, -1.1], [0.75, -1.35], [1.45, -2.05], [1.85, -2.3], [2.12, -2.0], [2.16, -1.0], [2.08, 0.3], [1.75, 1.5], [1.1, 2.35], [0.5, 2.65], [0, 2.72]].map(([r, y]) => new THREE.Vector2(Math.max(1e-3, r), y)), q(24)).rotateZ(-PI / 2);
  const eri = [0.02, 0.5, 0.63, 0.77, 0.9].map((u) => { const O = okvirK(u); return { p: O.p, q: new THREE.Quaternion().setFromUnitVectors(v3(1, 0, 0), O.t) }; });
  const eriM = primerki(eG, mat(C.ERI, { roughness: 0.3 }), eri);
  const endJ = [[0.14, 0.5], [0.33, -0.7], [0.7, 2.7]].map(([u, a]) => { const O = okvirK(u); return { p: O.p.clone().addScaledVector(O.e, Math.cos(a) * 2.55).addScaledVector(O.f, Math.sin(a) * 2.55), q: new THREE.Quaternion().setFromRotationMatrix(new THREE.Matrix4().makeBasis(O.t, O.e.clone().multiplyScalar(Math.cos(a)).addScaledVector(O.f, Math.sin(a)), O.t.clone().cross(O.e.clone().multiplyScalar(Math.cos(a)).addScaledVector(O.f, Math.sin(a))))), s: [4.4, 0.62, 1.5] }; });
  const endM = primerki(new THREE.SphereGeometry(1, q(20), q(12)), mat(B.jedro, { roughness: 0.35 }), endJ);
  G.add(kapZ, kapN, kapR, eriM, endM);

  // Kapilara, akson in krvničke ob krčenju ne spremenijo debeline: raztezek skupine izničimo okoli lastne osi.
  const mir = [kapZ, kapN, kapR, akM, miM].map((x) => { const g = x.geometry, sr = g.attributes.sredina.array; g.deleteAttribute("sredina"); return { g, sr, p0: g.attributes.position.array.slice(), n0: g.attributes.normal.array.slice() }; });
  krci.push((s) => {
    const k = [s, 1 / Math.sqrt(s), 1 / Math.sqrt(s)];
    for (const { g, sr, p0, n0 } of mir) { const p = g.attributes.position.array, n = g.attributes.normal.array; for (let i = 0; i < p.length; i++) { p[i] = sr[i] + (p0[i] - sr[i]) / k[i % 3]; n[i] = n0[i] * k[i % 3]; } g.attributes.position.needsUpdate = g.attributes.normal.needsUpdate = true; g.boundingSphere = g.boundingBox = null; }
    const Sk = new THREE.Matrix4().makeScale(1 / k[0], 1 / k[1], 1 / k[2]), A = new THREE.Matrix4(), I = v3(1, 1, 1);
    for (const [im, sez] of [[eriM, eri], [endM, endJ]]) { sez.forEach((e, i) => { A.compose(v3(0, 0, 0), e.q, e.s ? v3(...e.s) : I).premultiply(Sk).setPosition(e.p); im.setMatrixAt(i, A); }); im.instanceMatrix.needsUpdate = true; im.boundingSphere = im.boundingBox = null; }
  });

  // ---------- endomizij: kolagenska vlakna okoli vlakna, do sosednjega vlakna in kapilare ----------
  const vez = [];
  for (let i = 0; i < (hi ? 130 : 44); i++) {
    const a0 = rnd() * PI * 2, da = (rnd() - 0.5) * 2.2, u0 = rnd() * 0.9, du = (rnd() - 0.5) * 0.7, P = [];
    for (let j = 0; j <= 5; j++) P.push(naL(Math.min(0.985, Math.max(0.01, u0 + (du * j) / 5)), a0 + (da * j) / 5 + 0.05 * Math.sin(j * 2 + i), v3(0, 0, 0), 0.12 + 0.1 * hash(i, j, 1)));
    vez.push(krivulja(P));
  }
  for (let i = 0; i < (hi ? 34 : 14); i++) { // mostovi do sosednjega vlakna
    const x = mesano(SOS.XL + 1, XB - 1, rnd()), a = PI + 0.66 + (rnd() - 0.5) * 0.7, p = na(x, a, rL(x, a) - 0.05), b = Math.atan2(p.z - SOS.z, p.y - SOS.y), x2 = x + (rnd() - 0.5) * 6, xk = Math.max(SOS.XL + 0.5, x2), e = naS(xk, b, rSos(xk, b) - 0.05, v3(0, 0, 0));
    vez.push(krivulja([p, p.clone().lerp(e, 0.5).add(v3((rnd() - 0.5) * 2, 0.3 * rnd(), 0.5 * rnd())), e]));
  }
  const vezM = V.vlakna(vez, () => 0.07 + rnd() * 0.09, C.VEZ, { seg: hi ? 14 : 7, rad: hi ? 4 : 3, sij: 0.1 });
  G.add(vezM);

  const obCel = CEL.filter((c) => c.rc > R_MF - 1.2).reduce((a, b) => (Math.abs(Math.atan2(b.z, b.y) - 2) < Math.abs(Math.atan2(a.z, a.y) - 2) ? b : a));
  const naRobu = (c, x, zam = 0) => { const a = Math.atan2(c.z, c.y); return v3(x, c.y + Math.cos(a) * c.r(a, zam), c.z + Math.sin(a) * c.r(a, zam)); };
  const srC = sSR[Math.floor(sSR.length / 2)].c, mR = mit.filter((m) => m.tip === "zleb").reduce((a, b) => (b.z > a.z ? b : a));
  const tc = na(4.5 * L0 - POLA, Math.atan2(srC.z, srC.y) + 0.045, R - 0.3);
  return {
    G, krci,
    deli: {
      sarkolema: [[slM, slRob, beljM], v3(XS, 0, 0).add(na(0, 1.9, rS(XS, 1.9)))],
      sarkoplazma: [[spM], na(XS - 0.05, 2.1, 17.4)],
      jedra: [[jM], na(J[3].x, J[3].a, J[3].r + J[3].t)],
      miofibrile: [[mfM, koM], naRobu(obCel, XF - 1.1)],
      "sarkoplazemski-retikulum": [[srM], () => naRobu(srC, 3.5 * L0 + (POLA - 0.2) / krc.s, 0.075)],
      "t-cevke": [[tM, porM], () => v3(4.5 * L0 - POLA / krc.s, tc.y, tc.z)],
      mitohondriji: [[mitM], v3(mR.x, mR.y, mR.z + mR.r)],
      glikogen: [[glM], glT.filter((p) => Math.hypot(p.y, p.z) > 16.2).reduce((a, b) => (b.z > a.z ? b : a))],
      filamenti: [[debM, tanM], v3(h0.xE + 0.5, h0.y, h0.z + 0.3)],
      "motoricna-ploscica": [[nmM], na(GUMBI[0].x, GUMBI[0].a, visG(GUMBI[0]) + GUMBI[0].t)],
      "motoricni-nevron": [[akM, miM], POT.getPointAt(0.6).add(v3(0, 0.4, 1.4))],
      "bazalna-lamina": [[lamM], naL(0.75, 1.1, v3(0, 0, 0))],
      endomizij: [[vezM], vez[3].getPoint(0.5)],
      "satelitska-celica": [[satM, satJ], na(SAT.x + 3, SAT.a, rS(SAT.x + 3, SAT.a) + 0.88 + 0.8)],
      "sosednje-vlakno": [[sosPl, sosKo, sosR], naS(-14, 1.3, rSos(-14, 1.3), v3(0, 0, 0))],
      kapilara: [[kapZ, kapN, kapR, endM], (() => { const O = okvirK(0.3); return O.p.addScaledVector(O.e, KAP.R); })()],
      eritrociti: [[eriM], (() => { const O = okvirK(0.77); return O.p.addScaledVector(O.e, 2.1); })()],
    },
    preizkus: { ...VLAKNO, J, GUMBI, CEL, mit, TC, rS, vdor, SAT, KAP, eri, kapK, SOS, glavna, PLASC, NMJ, sSR, rL },
  };
}
