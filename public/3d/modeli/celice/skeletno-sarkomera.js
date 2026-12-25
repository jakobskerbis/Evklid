// Prikaz »Sarkomera«: ena sarkomera med dvema Z-diskoma, filamenti drsijo drug ob drugem. Vzdolž osi v merilu (KS enot na µm),
// prečno so filamenti razmaknjeni in odebeljeni približno petkrat (v resnici 40–45 nm med debelimi), da se vidijo posamič.
import { DEBELI, TANKI, BARVE_M as C } from "./skeletno-orodja.js";

export const KS = 0.62;

export function prikazSarkomera(THREE, V, T, { hi, B, krc }) {
  const { v3, q, mat, ploskev, cev, krivulja, zdruzi, primerki } = T, G = new THREE.Group(), krci = [], PI = Math.PI, W1 = v3(0, 0, 0);
  const D = 0.14, xD = (DEBELI / 2) * KS, xT = TANKI * KS, GOL = 0.08 * KS; // razmik debelih; polovica debelega; dolžina tankega; polovica gole cone
  const debeli = [], tanki = [];
  for (let i = -2; i <= 2; i++) for (let j = -2; j <= 2; j++) { const y = D * (i + j / 2), z = D * j * 0.866; if (Math.hypot(y, z) < D * 2.01) debeli.push(v3(0, y, z)); }
  // tanki filament leži v središču trikotnika treh debelih, zato ima vsak notranji debeli šest tankih sosed
  for (let a = 0; a < debeli.length; a++) for (let b = a + 1; b < debeli.length; b++) for (let c = b + 1; c < debeli.length; c++) {
    const [P, R, S] = [debeli[a], debeli[b], debeli[c]], s = D * 1.01;
    if (P.distanceTo(R) < s && R.distanceTo(S) < s && P.distanceTo(S) < s) tanki.push(P.clone().add(R).add(S).multiplyScalar(1 / 3));
  }
  const vzdolz = (p) => W1.set(0, p.y, p.z);

  // debeli filament: steblo s priostrenima koncema
  const debG = ploskev(hi ? 24 : 12, q(12), (u, v, p) => { const x = -xD + 2 * xD * u, k = Math.min(1, Math.sqrt(Math.max(0, (xD - Math.abs(x)) / 0.05)) + 0.02), r = 0.0185 * k; p.set(x, r * Math.cos(v * PI * 2), r * Math.sin(v * PI * 2)); }, { zanka: true, ven: vzdolz });
  const deb = primerki(debG, mat(C.MIO, { roughness: 0.3, emissive: new THREE.Color(C.MIO).multiplyScalar(0.14) }), debeli.map((p) => ({ p })));
  // glavice v vijačnici; vrat raste iz stebla stran od M-linije, zato sta polovici zrcalni; v goli coni glavic ni
  const glavG = zdruzi([-1, 1].map((s) => new THREE.SphereGeometry(1, hi ? 6 : 4, hi ? 4 : 3).scale(0.0085, 0.0125, 0.0085).rotateX(s * 0.55).translate(0, 0.0235, s * 0.0085)).concat([new THREE.CylinderGeometry(0.0032, 0.0042, 0.02, hi ? 4 : 3, 1, true).translate(0, 0.01, 0)]));
  const nK = hi ? 15 : 8, gl = [], GOR = v3(0, 1, 0);
  debeli.forEach((p, f) => { for (const s of [-1, 1]) for (let k = 0; k < nK; k++) { const x = GOL + 0.012 + ((k + 0.5) / nK) * (xD - GOL - 0.045); for (let h = 0; h < (hi ? 3 : 2); h++) {
    const a = k * 0.7 + (h * PI * 2) / (hi ? 3 : 2) + f * 0.6, smer = v3(s * 0.62, Math.cos(a), Math.sin(a)).normalize();
    gl.push({ p: v3(s * x, p.y + Math.cos(a) * 0.0165, p.z + Math.sin(a) * 0.0165), q: new THREE.Quaternion().setFromUnitVectors(GOR, smer), s });
  } } });
  const glave = primerki(glavG, mat(C.GLAV, { roughness: 0.3 }), gl.map((g) => ({ p: g.p, q: g.q })));
  // M-linija: prečne povezave med sosednjimi debelimi filamenti
  const mG = [];
  for (let a = 0; a < debeli.length; a++) for (let b = a + 1; b < debeli.length; b++) if (debeli[a].distanceTo(debeli[b]) < D * 1.01) for (const x of [-0.013, 0.013]) mG.push(cev(krivulja([debeli[a].clone().setX(x), debeli[a].clone().lerp(debeli[b], 0.5).setX(x), debeli[b].clone().setX(x)]), 2, 0.0055, q(6), { kape: false }));
  debeli.forEach((p) => mG.push(new THREE.CylinderGeometry(0.0245, 0.0245, 0.04, q(12)).rotateZ(PI / 2).translate(0, p.y, p.z)));
  const mLin = new THREE.Mesh(zdruzi(mG), mat(C.MLIN, { roughness: 0.3 }));
  G.add(deb, glave, mLin);

  // tanki filament: dve zviti verigi aktina, v žlebu tropomiozin s troponinom
  const vijak = (f, r, rc, n, m) => { const T0 = []; for (let i = 0; i <= n; i++) { const x = (i / n) * xT, a = (x / 0.13) * PI * 2 + f; T0.push(v3(x, Math.cos(a) * r, Math.sin(a) * r)); } return cev(new THREE.CatmullRomCurve3(T0), n, rc, m, { kape: hi }); };
  const nV = hi ? 40 : 16, aktG = zdruzi([0, PI].map((f) => vijak(f, 0.0062, 0.0064, nV, hi ? 5 : 3)));
  const lege = tanki.flatMap((p, i) => [-1, 1].map((s) => ({ p, s, a: i * 0.7 })));
  const akt = primerki(aktG, mat(C.AKT, { roughness: 0.3, emissive: new THREE.Color(C.AKT).multiplyScalar(0.2) }), lege.map((l) => ({ p: l.p })));
  const tropG = [PI / 2, -PI / 2].map((f) => vijak(f, 0.0098, 0.0026, nV, 3)), nT = hi ? 7 : 3;
  for (let i = 0; i < nT; i++) for (const f of [PI / 2, -PI / 2]) { const x = ((i + 0.7) / nT) * xT * 0.97, a = (x / 0.13) * PI * 2 + f; tropG.push(new THREE.SphereGeometry(0.0062, hi ? 6 : 4, hi ? 4 : 2).scale(1.7, 1, 1).translate(x, Math.cos(a) * 0.0115, Math.sin(a) * 0.0115)); }
  const TROP = "#b58cff", trop = primerki(zdruzi(tropG), mat(TROP, { roughness: 0.3, emissive: new THREE.Color(TROP).multiplyScalar(0.2) }), lege.map((l) => ({ p: l.p })));
  G.add(akt, trop);

  // Z-disk: plošča iz α-aktinina s cikcak reliefom; na zunanji strani se začnejo tanki filamenti sosednje sarkomere
  const RZ = 0.335, DZ = 0.02, cik = (y, z) => 0.009 * (2 * Math.abs(((((y + z * 0.5) / (D * 0.5)) % 1) + 1) % 1 - 0.5) * 2 - 1);
  function zDisk() {
    const nR = hi ? 26 : 10, nA = hi ? 96 : 40, naR = (k, a, sg, p) => { const r = RZ * k * (1 + 0.025 * Math.cos(a * 6)), y = r * Math.cos(a), z = r * Math.sin(a); return p.set(cik(y, z) + sg * DZ, y, z); };
    const st = [-1, 1].map((sg) => ploskev(nR, nA, (u, v, p) => naR(Math.max(0.001, u), v * PI * 2, sg, p), { zanka: true, ven: () => W1.set(sg, 0, 0) }));
    const rob = ploskev(q(8), nA, (u, v, p) => { const a = v * PI * 2, f = u * PI - PI / 2; naR(1, a, 0, p); p.x += DZ * Math.sin(f); p.y += Math.cos(f) * DZ * Math.cos(a); p.z += Math.cos(f) * DZ * Math.sin(a); }, { zanka: true, ven: vzdolz });
    return zdruzi([...st, rob]);
  }
  const zMat = mat(C.ZLIN, { roughness: 0.32 }), zGeo = zDisk(), zL = new THREE.Mesh(zGeo, zMat), zD = new THREE.Mesh(zGeo.clone(), zMat);
  const strG = zdruzi(tanki.map((p) => cev(krivulja([[0.01, p.y + D * 0.2, p.z], [0.05, p.y + D * 0.2, p.z], [0.1, p.y + D * 0.2, p.z]]), 2, 0.0115, hi ? 8 : 4)));
  const strL = new THREE.Mesh(strG.clone().rotateY(PI), akt.material), strD = new THREE.Mesh(strG, akt.material);
  G.add(zL, zD, strL, strD);

  // titin: prožni del v pasu I od Z-diska do konca debelega filamenta (naprej do M-linije je pripet na miozin)
  const titin = new THREE.Mesh(new THREE.BufferGeometry(), mat(B.citoskelet, { roughness: 0.3, emissive: new THREE.Color(B.citoskelet).multiplyScalar(0.2) }));
  const nTi = hi ? 48 : 18, mTi = hi ? 5 : 3;
  const titinGeo = (xz) => zdruzi(debeli.flatMap((p) => [-1, 1].map((s) => ploskev(nTi, mTi, (u, v, o) => { const x = s * (xz + (xD - 0.012 - xz) * u), a = u * 12 * PI * 1.0, r = 0.0085 * Math.min(1, u * 6, (1 - u) * 6), b = v * PI * 2; o.set(x + 0.0033 * Math.cos(b), p.y + Math.cos(a) * (r + 0.0033 * Math.sin(b)), p.z + Math.sin(a) * (r + 0.0033 * Math.sin(b))); }, { zanka: true }))));
  G.add(titin);

  // trakovi pod sarkomero: pas I – pas A – pas I, nad njim cona H
  const YT = -0.46, YH = YT + 0.055, valj = (b) => new THREE.Mesh(new THREE.CapsuleGeometry(0.017, 1, 3, q(14)).rotateZ(PI / 2), mat(b, { roughness: 0.4 }));
  const pasA = valj(C.MIO), pasI1 = valj(C.AKT), pasI2 = new THREE.Mesh(pasI1.geometry.clone(), pasI1.material), conaH = valj(C.GLAV);
  G.add(pasA, pasI1, pasI2, conaH);
  const naTrak = (m, a, b) => { const l = b - a - 0.006; m.position.set((a + b) / 2, m === conaH ? YH : YT, 0); m.scale.set(Math.max(0.001, l) / 1.034, 1, 1); };
  // črke pasov (kot v učbeniku)
  const crke = {};
  if (typeof document !== "undefined") for (const [k, t] of [["A", "A"], ["I1", "I"], ["I2", "I"], ["H", "H"]]) {
    const pl = document.createElement("canvas"); pl.width = pl.height = 64; const c = pl.getContext("2d"); if (!c) break;
    c.font = "600 46px system-ui, sans-serif"; c.textAlign = "center"; c.textBaseline = "middle"; c.fillStyle = "#f2efff"; c.fillText(t, 32, 34);
    const tx = new THREE.CanvasTexture(pl); tx.colorSpace = THREE.SRGBColorSpace; const m = new THREE.SpriteMaterial({ map: tx, transparent: true, depthWrite: false }), s = new THREE.Sprite(m);
    s.scale.set(0.085, 0.085, 1); s.raycast = () => {}; s.userData.sprosti = () => { tx.dispose(); m.dispose(); }; crke[k] = s; G.add(s);
  }

  const M4 = new THREE.Matrix4(), K4 = new THREE.Quaternion(), EU = new THREE.Euler(), E1 = v3(1, 1, 1), stanje = {};
  function postavi() {
    const xz = (krc.L / 2) * KS, h = Math.max(0, xz - xT);
    Object.assign(stanje, { xz, h, prekrivanje: Math.max(0, xT - xz) });
    zL.position.x = strL.position.x = -xz; zD.position.x = strD.position.x = xz;
    lege.forEach((l, i) => { K4.setFromEuler(EU.set(l.a, l.s > 0 ? PI : 0, 0)); M4.compose(W1.set(l.s * xz, l.p.y, l.p.z), K4, E1); akt.setMatrixAt(i, M4); trop.setMatrixAt(i, M4); });
    for (const m of [akt, trop]) { m.instanceMatrix.needsUpdate = true; m.boundingSphere = m.boundingBox = null; }
    titin.geometry.dispose(); titin.geometry = titinGeo(xz - DZ * 0.6);
    naTrak(pasA, -xD, xD); naTrak(pasI1, -xz, -xD); naTrak(pasI2, xD, xz); naTrak(conaH, -h, h);
    conaH.visible = h > 0.01;
    crke.A?.position.set(0.3, YT - 0.075, 0); crke.I1?.position.set(-(xz + xD) / 2, YT - 0.075, 0); crke.I2?.position.set((xz + xD) / 2, YT - 0.075, 0); if (crke.H) { crke.H.position.set(0, YH + 0.065, 0.05); crke.H.visible = conaH.visible; }
  }
  krci.push(postavi); postavi();

  const zg = debeli.reduce((a, b) => (b.y + b.z > a.y + a.z ? b : a)), tz = lege.findIndex((l) => l.s < 0 && l.p === tanki.reduce((a, b) => (b.y + b.z > a.y + a.z ? b : a))), g0 = gl.filter((g) => g.p.x < -0.2 && g.p.z > zg.z).reduce((a, b) => (b.p.z > a.p.z ? b : a));
  return {
    G, krci,
    deli: {
      "z-linija": [[zL, zD], () => v3(-stanje.xz + DZ, RZ * 0.7, RZ * 0.5)],
      aktin: [[akt, strL, strD], () => v3(-stanje.xz + xT * 0.3, lege[tz].p.y, lege[tz].p.z + 0.006)],
      "tropomiozin-troponin": [[trop], () => v3(-stanje.xz + xT * 0.16, lege[tz].p.y, lege[tz].p.z + 0.01)],
      miozin: [[deb], v3(0.04, zg.y, zg.z + 0.018)],
      "miozinske-glavice": [[glave], g0.p.clone().addScaledVector(v3(0, 1, 0).applyQuaternion(g0.q), 0.02)],
      "m-linija": [[mLin], v3(0.01, zg.y + 0.017, zg.z + 0.017)],
      titin: [[titin], () => v3(-(stanje.xz + xD) / 2, zg.y, zg.z)],
      "pas-a": [[pasA], v3(0.2, YT, 0.017)],
      "pas-i": [[pasI1, pasI2], () => v3(-(stanje.xz + xD) / 2, YT, 0.017)],
      "cona-h": [[conaH], v3(0, YH, 0.017)],
    },
    preizkus: { debeli, tanki, stanje, xD, xT, GOL, gl, akt, deb, zL, zD, pasA, pasI1, conaH },
  };
}
