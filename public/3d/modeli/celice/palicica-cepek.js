// Paličica in čepek: čutnici za svetlobo, prerezani po dolgem, v pravem okolju mrežnice. Zgoraj pigmentni epitelij,
// ob njima sosednje čutnice, pod zunanjo mejno membrano Müllerjeve celice, spodaj prvi izrastki bipolarnih in
// horizontalnih celic. Svetloba pride od spodaj (kot v modelu mrežnice, public/3d/modeli/organi/mreznica.js).
// Pogodba graditelja: docs/3d.md. THREE pride od kompleta; skupni videz celic iz public/3d/celice-videz.js.
//
// Vse mere v kodi so v µm (y = 0 je zunanja mejna membrana), v enote prizora jih pretvori pogled (PA, PB).
// Viri: širina notranjega členka 2 µm (paličica) in 6 µm (čepek), jedra čepkov v eni vrsti tik pod zunanjo mejno
// membrano (Webvision, Kolb); zunanji členek človeške paličice 20–40 µm dolg, 1–2 µm širok, 500–1000 diskov
// (PMC4712787); razmik diskov približno 32 nm (Nickell 2007, PMC2064290); zunanji členek čepka na obrobju pol krajši
// (PMC4122835); povezovalni cilij približno 1,1 µm (PMC11109262); čepkov končič 6–10 µm, 20–45 vdrtin (PMC6762391);
// v vdrtini paličice horizontalni izrastki globoko ob straneh, bipolarni v sredini in plitveje (Linberg in Fisher 1988);
// mitohondriji zavzamejo 74–85 % elipsoida čepka in 54–66 % elipsoida paličice (Hoang 2002).
import { videzCelic, BARVE as B } from "../../celice-videz.js";

export const info = {
  id: "celica-palicica-cepek",
  naslov: "Paličica in čepek",
  podrocje: "celice",
  predmet: "BIO",
  opis: "Čutnici v mrežnici očesa, prerezani po dolgem: paličica zazna šibko svetlobo, čepek barve. Svetloba pride od spodaj, skozi celo mrežnico, do zunanjih členkov zgoraj. Širine celic in jedra so v merilu, členki in vlakna pa so približno trikrat krajši kot v resnici. Paličica ima v resnici od 500 do 1000 diskov, tu jih je 26 in so okoli desetkrat debelejši. Povečani so tudi membrana, mešički in ioni, sosednjih čutnic pa je manj.",
  poskusi: "Izberi »Zunanja členka od blizu« in poišči razliko: v paličici so diski prosti, v čepku so gube celične membrane. Nato preklopi med temo in svetlobo.",
  merilo: { m: 44e-6, oznaka: "44 µm" },
};

export function zgradi(THREE, ctx = {}) {
  const hi = ctx.kakovost !== "nizka";
  const gib = ctx.gibanje !== false;
  const group = new THREE.Group();
  const odpad = [];
  const V = videzCelic(THREE, { hi, odpad });
  const { sum } = V;

  // ---------- pogleda: cela čutnica (PA) in zunanja členka od blizu (PB); µm → enote prizora ----------
  const pogledZ = (S, c) => ({ S, m: new THREE.Matrix4().makeScale(S, S, S).multiply(new THREE.Matrix4().makeTranslation(-c[0], -c[1], -c[2])), g: new THREE.Group() });
  const PA = pogledZ(1 / 22, [0, 0.9, -2.6]);
  const PB = pogledZ(1 / 3.5, [0, 1.38, -0.75]);
  group.add(PA.g, PB.g);
  for (const p of [PA, PB]) { p.rez = new THREE.Group(); p.cela = new THREE.Group(); p.g.add(p.rez, p.cela); }
  const vP = (p, x, y, z) => new THREE.Vector3(x, y, z).applyMatrix4(p.m);

  // ---------- orodja ----------
  let seme = 7;
  const rnd = () => ((seme = (seme * 16807) % 2147483647) - 1) / 2147483646;
  const v3 = (x, y, z) => new THREE.Vector3(x, y, z);
  const mesaj = (a, b, t) => a + (b - a) * t;
  const gladko = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
  function mat(barva, o = {}) {
    const m = new THREE.MeshPhysicalMaterial(Object.assign({
      color: barva, roughness: 0.4, clearcoat: 0.8, clearcoatRoughness: 0.3,
      sheen: 0.5, sheenColor: new THREE.Color(0xffffff), sheenRoughness: 0.5,
    }, o));
    odpad.push(m);
    return m;
  }
  function geo(pos, nor, idx, rez) {
    const g = new THREE.BufferGeometry();
    g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
    if (rez) g.setAttribute("aRez", new THREE.Float32BufferAttribute(rez, 2));
    g.setIndex(idx);
    if (nor) g.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3)); else g.computeVertexNormals();
    return g;
  }
  // Združi geometrije v eno; `barve` = barva vsake (barve oglišč), aRez ohrani, če ga imajo vse.
  function zdruzi(geos, barve) {
    const rez = geos.every((g) => g.attributes.aRez) ? [] : null;
    if (rez) for (const g of geos) for (const x of g.attributes.aRez.array) rez.push(x);
    const out = V.zdruzi(geos, barve);
    if (rez) out.setAttribute("aRez", new THREE.Float32BufferAttribute(rez, 2));
    return out;
  }
  // Mreža (nU + 1) × (nV + 1) točk f(u, v, P); prednja stran gleda v smer dP/du × dP/dv.
  function ploskev(nU, nV, f, rezF) {
    const pos = [], rez = [], idx = [], P = v3(0, 0, 0);
    for (let i = 0; i <= nU; i++) for (let j = 0; j <= nV; j++) {
      f(i / nU, j / nV, P);
      pos.push(P.x, P.y, P.z);
      if (rezF) rez.push(...rezF(i / nU, j / nV));
    }
    for (let i = 0; i < nU; i++) for (let j = 0; j < nV; j++) {
      const a = i * (nV + 1) + j, b = a + 1, c = a + nV + 1, d = c + 1;
      idx.push(a, c, b, b, c, d);
    }
    return geo(pos, null, idx, rezF ? rez : null);
  }
  // Zrcali čez ravnino prereza z = 0 (sprednja polovica celice je zrcalna slika zadnje).
  function zrcali(g0) {
    const g = g0.clone().scale(1, 1, -1), ix = g.index.array;
    for (let i = 0; i < ix.length; i += 3) { const t = ix[i]; ix[i] = ix[i + 1]; ix[i + 1] = t; }
    return g;
  }
  // Cev s spremenljivim polmerom rF(t) skozi točke [[x, y, z], …]; konca zaobljena.
  function cev(tocke, rF, nSeg, nRad) {
    const k = new THREE.CatmullRomCurve3(tocke.map((p) => v3(...p))), fr = k.computeFrenetFrames(nSeg, false), P = v3(0, 0, 0), pos = [], idx = [];
    const obroc = (t, i, r, d) => {
      k.getPointAt(t, P).addScaledVector(fr.tangents[i], d);
      for (let j = 0; j < nRad; j++) { const a = (j / nRad) * Math.PI * 2, c = Math.cos(a) * r, s = Math.sin(a) * r, N = fr.normals[i], M = fr.binormals[i]; pos.push(P.x + c * N.x + s * M.x, P.y + c * N.y + s * M.y, P.z + c * N.z + s * M.z); }
    };
    const r0 = rF(0), r1 = rF(1);
    obroc(0, 0, r0 * 0.05, -r0 * 0.9); obroc(0, 0, r0 * 0.7, -r0 * 0.6);
    for (let i = 0; i <= nSeg; i++) obroc(i / nSeg, i, rF(i / nSeg), 0);
    obroc(1, nSeg, r1 * 0.7, r1 * 0.6); obroc(1, nSeg, r1 * 0.05, r1 * 0.9);
    for (let i = 0; i < nSeg + 4; i++) for (let j = 0; j < nRad; j++) { const a = i * nRad + j, b = i * nRad + ((j + 1) % nRad), c = a + nRad, d = b + nRad; idx.push(a, b, c, b, d, c); }
    return geo(pos, null, idx);
  }
  // Ploskev prereza z lastnim senčilnikom: koda (GLSL) iz R (= aRez) in P (položaj v geometriji) nastavi bv (barva sRGB)
  // in zh (višina reliefa). Material ima userData.rez (poliraj in učbeniške barve ga pustijo pri miru).
  function rezMat(koda, kljuc) {
    const m = mat(0xffffff, { roughness: 0.55, clearcoat: 0.35, clearcoatRoughness: 0.3, sheen: 0.3, sheenColor: new THREE.Color(0xe6dcff), side: THREE.DoubleSide });
    m.userData.rez = true;
    const dodaj = (m) => {
      m.onBeforeCompile = (sh) => {
        sh.vertexShader = sh.vertexShader.replace("#include <common>", "#include <common>\nattribute vec2 aRez;\nvarying vec2 vRez;\nvarying vec3 vRp;")
          .replace("#include <begin_vertex>", "#include <begin_vertex>\nvRez = aRez;\nvRp = position;");
        sh.fragmentShader = sh.fragmentShader.replace("#include <common>", "#include <common>\nvarying vec2 vRez;\nvarying vec3 vRp;" + V.GLSL)
          .replace("#include <color_fragment>", `#include <color_fragment>
            vec2 R = vRez; vec3 P = vRp; vec3 bv = vec3(1.0); float zh = 0.0;
            ${koda}
            diffuseColor.rgb = pow(clamp(bv, 0.0, 1.0), vec3(2.2));`)
          .replace("#include <normal_fragment_maps>", "#include <normal_fragment_maps>\nnormal = zvRelief(normal, zh, faceDirection);");
      };
      m.customProgramCacheKey = () => "palcep-rez-" + kljuc;
      m.clone = function () { const c = new this.constructor().copy(this); dodaj(c); return c; };
    };
    dodaj(m);
    return m;
  }
  const vPogled = (p, m, kam = p.g) => { m.geometry.applyMatrix4(p.m); kam.add(m); return m; };
  const mreza = (p, g, m, kam) => vPogled(p, new THREE.Mesh(g, m), kam);
  const _o = new THREE.Object3D(), _c = new THREE.Color();
  // Primerki geometrije g (v µm): lege = [{ p, q?, s? }]; rahla razlika v svetlosti, da niso vsi enaki.
  function primerki(p, g, m, lege, kam = p.g) {
    const im = new THREE.InstancedMesh(g, m, lege.length);
    lege.forEach((l, i) => {
      _o.position.copy(l.p); _o.quaternion.identity(); if (l.q) _o.quaternion.copy(l.q);
      if (l.s == null) _o.scale.setScalar(1); else if (l.s.isVector3) _o.scale.copy(l.s); else _o.scale.setScalar(l.s);
      _o.updateMatrix();
      im.setMatrixAt(i, _o.matrix.premultiply(p.m));
      const k = 0.88 + 0.2 * V.hash(i * 1.37, lege.length * 0.11, 7);
      im.setColorAt(i, _c.setRGB(k, k, k));
    });
    kam.add(im);
    return im;
  }

  // ---------- celica kot niz vodoravnih obročev ----------
  // Obroč = { y, r, cx, d, k }: krog s polmerom r okoli (cx, 0) na višini y; d = debelina narisane membrane; k = del, ki mu
  // pripada pas pod obročem. Niz gre od spodaj navzgor in je ena sama neprekinjena membrana: tudi gube čepka so v njem.
  const nF = hi ? 26 : 9; // odsekov na pol oboda
  // 2D normala obrisa (r, y) v obroču i, obrnjena navzven
  function normala(T, i) {
    const a = T[Math.max(0, i - 1)], b = T[Math.min(T.length - 1, i + 1)], dr = b.r - a.r, dy = b.y - a.y, l = Math.hypot(dr, dy) || 1;
    return [dy / l, -dr / l];
  }
  const notranji = (T) => T.map((o, i) => { const [nr, ny] = normala(T, i); return { ...o, r: Math.max(1e-3, o.r - nr * o.d), y: o.y - ny * o.d }; });
  // Zadnja polovica (z ≤ 0) površine, ločeno po delih: { k: geometrija }; noter: prednja stran gleda v notranjost.
  function polovica(T, noter = false, n = nF) {
    const out = {};
    for (let i0 = 0; i0 < T.length - 1;) {
      let i1 = i0 + 1;
      while (i1 < T.length - 1 && T[i1 + 1].k === T[i0 + 1].k) i1++;
      const pos = [], nor = [], idx = [];
      for (let i = i0; i <= i1; i++) {
        const o = T[i], a = T[Math.max(0, i - 1)], b = T[Math.min(T.length - 1, i + 1)], ry = b.y - a.y, rr = b.r - a.r, rc = b.cx - a.cx, sg = noter ? -1 : 1;
        for (let j = 0; j <= n; j++) {
          const f = (j / n) * Math.PI, c = Math.cos(f), s = Math.sin(f);
          pos.push(o.cx + o.r * c, o.y, -o.r * s);
          const nx = ry * c, ny = -(rr + rc * c), nz = -ry * s, l = (Math.hypot(nx, ny, nz) || 1) * sg;
          nor.push(nx / l, ny / l, nz / l);
        }
        if (i < i1) for (let j = 0; j < n; j++) {
          const p = (i - i0) * (n + 1) + j, q = p + 1, u = p + n + 1, w = u + 1;
          if (noter) idx.push(p, u, q, q, u, w); else idx.push(p, q, u, q, w, u);
        }
      }
      (out[T[i1].k] ||= []).push(geo(pos, nor, idx));
      i0 = i1;
    }
    return out;
  }
  // Prerez membrane v ravnini z = 0: trak med zunanjim in notranjim obrisom na levi in desni; aRez = (dolžina, 0 zunaj … 1 znotraj).
  function pasMembrane(T, Tn, z = 0) {
    const out = {};
    for (let i0 = 0; i0 < T.length - 1;) {
      let i1 = i0 + 1;
      while (i1 < T.length - 1 && T[i1 + 1].k === T[i0 + 1].k) i1++;
      const pos = [], rez = [], idx = [];
      for (const s of [-1, 1]) {
        const off = pos.length / 3; let l = 0;
        for (let i = i0; i <= i1; i++) {
          const o = T[i], n = Tn[i], x = o.cx + s * o.r;
          if (i > i0) l += Math.hypot(x - (T[i - 1].cx + s * T[i - 1].r), o.y - T[i - 1].y);
          pos.push(x, o.y, z, n.cx + s * n.r, n.y, z); rez.push(l, 0, l, 1);
          if (i < i1) { const a = off + (i - i0) * 2; if (s < 0) idx.push(a, a + 1, a + 2, a + 1, a + 3, a + 2); else idx.push(a, a + 2, a + 1, a + 1, a + 2, a + 3); }
        }
      }
      const nor = []; for (let i = 0; i < pos.length; i += 3) nor.push(0, 0, 1);
      (out[T[i1].k] ||= []).push(geo(pos, nor, idx, rez));
      i0 = i1;
    }
    return out;
  }
  // Gladko telo iz kontrolnih točk [[r, y], …] (zlepek); cx(y) = os celice.
  function telo(ctrl, n, cx, d, deli) {
    const c = new THREE.SplineCurve(ctrl.map(([r, y]) => new THREE.Vector2(r, y)));
    return c.getSpacedPoints(n).map((p) => ({ y: p.y, r: Math.max(1e-3, p.x), cx: cx(p.y), d: Math.min(d, p.x * 0.3), k: deli.find(([do_]) => p.y <= do_)[1] }));
  }
  // Os celice: gladek prehod med [[y, x], …] (y narašča).
  const os = (L) => (y) => { for (let i = 1; i < L.length; i++) if (y < L[i][0]) return mesaj(L[i - 1][1], L[i][1], gladko(L[i - 1][0], L[i][0], y)); return L[L.length - 1][1]; };
  // Cilij (tanek, ob strani x = +e) od vrha notranjega členka do dna zunanjega.
  const RCIL = 0.15;
  function dodajCilij(T, X, e, y0, y1, k0) {
    const z = T[T.length - 1], n = 6;
    for (let i = 1; i <= n; i++) { const t = i / n; T.push({ y: z.y + (y0 - z.y) * gladko(0, 1, t) * 0.7 + (y0 - z.y) * 0.3 * t, r: mesaj(z.r, RCIL, t), cx: mesaj(z.cx, X + e, t), d: Math.min(z.d, 0.045), k: k0 }); }
    for (let i = 1; i <= 5; i++) T.push({ y: mesaj(y0, y1, i / 5), r: RCIL, cx: X + e, d: 0.045, k: "cilij" });
  }
  // Ena guba: ploščica citoplazme (r = R) med y = a in b, z membrano zgoraj in spodaj; pod njo in nad njo je reža, odprta na
  // strani −x. Na strani cilija (+x) ploščice drži skupaj ozek most (polmer rb), zato je stena tam gladka.
  function dodajGubo(T, X, R, rb, a, b, d, kRob, kGuba) {
    const ro = (b - a) * 0.42, e = 0.05 * R, most = (y) => ({ y, r: rb, cx: X + R - rb, d, k: kGuba });
    T.push(most(a), { y: a, r: rb + e, cx: X + R - rb - e, d, k: kGuba }, { y: a, r: R - ro, cx: X + ro, d, k: kGuba }, { y: a + ro * 0.3, r: R - ro * 0.3, cx: X + ro * 0.3, d, k: kRob },
      { y: (a + b) / 2, r: R, cx: X, d, k: kRob }, { y: b - ro * 0.3, r: R - ro * 0.3, cx: X + ro * 0.3, d, k: kRob }, { y: b, r: R - ro, cx: X + ro, d, k: kRob }, { y: b, r: rb + e, cx: X + R - rb - e, d, k: kGuba }, most(b));
  }
  const vY = (T, y) => { for (let i = 1; i < T.length; i++) if (T[i].y >= y) { const a = T[i - 1], b = T[i], t = Math.min(1, Math.max(0, (y - a.y) / (b.y - a.y || 1))); return { r: mesaj(a.r, b.r, t), cx: mesaj(a.cx, b.cx, t) }; } return T[T.length - 1]; };

  // ---------- obrisa čutnic ----------
  const DM = 0.11; // narisana debelina membrane (v resnici 0,007 µm)
  const XP = -2.7, XC = 2.9; // osi členkov
  const osP = os([[-16, -3.7], [-13.6, -3.7], [-9.6, -2.45], [-5, -2.45], [-1.5, XP], [30, XP]]), osC = () => XC;
  const DNO = { p: { y: -15.5, r: 1.0, x: -3.7 }, c: { y: -16.3, r: 3.75, x: XC } };
  const ZC = { p: { y0: 7.45, y1: 8.25, e: 0.6, R: 1.0, vrh: 17.35 }, c: { y0: 6.85, y1: 7.6, e: 1.0, R: 1.55, vrh: 12.6 } }; // cilij in zunanji členek
  const Tp = telo([[1.0, -15.5], [1.36, -15.2], [1.5, -14.3], [1.12, -13.35], [0.5, -12.95], [0.33, -12.6], [0.36, -12.15], [1.3, -11.75], [2.3, -10.85], [2.85, -9], [2.3, -7.1], [1.25, -6.25], [0.5, -5.7],
    [0.42, -3.2], [0.5, -1], [0.95, -0.1], [1.1, 0.9], [1.2, 3], [1.2, 5.8], [1.08, 6.8], [0.75, 7.3]], hi ? 120 : 42, osP, DM, [[-12.4, "koncic"], [0, "telo"], [99, "notranji"]]);
  const Tc = telo([[3.75, -16.3], [4.02, -16.0], [3.6, -15.4], [2.2, -14.75], [1.1, -14.2], [0.76, -13.4], [0.7, -9.7], [0.95, -8.25], [2.1, -7.45], [3.2, -5.85], [3.42, -4.4], [3.05, -2.2], [2.6, -0.3], [2.65, 0.5],
    [3.0, 2], [3.12, 3.6], [2.8, 5.3], [2.15, 6.25], [1.5, 6.65]], hi ? 120 : 42, osC, DM, [[-13.6, "koncic"], [0, "telo"], [99, "notranji"]]);
  // zunanji členek čepka se proti vrhu oži
  const rCep = (y) => mesaj(ZC.c.R, 0.8, (y - ZC.c.y1) / (ZC.c.vrh - ZC.c.y1));
  const KP = 0.33; // narisani korak diskov in gub v µm (v resnici približno 0,032)
  const NG = 14, NB = 3; // gub v čepku; odprtih (nastajajočih) diskov na dnu paličice
  function zunanjiPalicice(T, X, q, korak, y1, vrh, dm, odprtVrh) {
    for (let i = 0; i < NB; i++) dodajGubo(T, X, q.R, 0.31, y1 + i * korak, y1 + (i + 0.58) * korak, dm.guba, "zpal", "zpal");
    const a = y1 + NB * korak;
    T.push({ y: a, r: 0.31, cx: X + q.R - 0.31, d: dm.guba, k: "zpal" }, { y: a, r: q.R - 0.08, cx: X + 0.08, d: dm.guba, k: "zpal" }, { y: a + 0.06, r: q.R, cx: X, d: dm.stena, k: "zpal" });
    const vr = odprtVrh ? vrh : vrh - 0.45, n = 14;
    for (let i = 1; i <= n; i++) T.push({ y: mesaj(a + 0.06, vr, i / n), r: q.R, cx: X, d: dm.stena, k: "zpal" });
    if (!odprtVrh) for (let i = 1; i <= 7; i++) { const f = (i / 7) * Math.PI / 2; T.push({ y: vr + 0.45 * Math.sin(f), r: Math.max(1e-3, q.R * Math.cos(f)), cx: X, d: dm.stena, k: "zpal" }); }
    return a;
  }
  dodajCilij(Tp, XP, ZC.p.e, ZC.p.y0, ZC.p.y1, "notranji");
  const yDiski = zunanjiPalicice(Tp, XP, ZC.p, KP, ZC.p.y1, ZC.p.vrh, { guba: 0.045, stena: 0.07 }, false);
  dodajCilij(Tc, XC, ZC.c.e, ZC.c.y0, ZC.c.y1, "notranji");
  for (let i = 0; i < NG; i++) { const a = ZC.c.y1 + i * KP; dodajGubo(Tc, XC, rCep(a), 0.27 * rCep(a), a, a + 0.58 * KP, 0.045, "zcep", "gube"); }
  {
    const a = ZC.c.y1 + NG * KP, R = rCep(a);
    Tc.push({ y: a, r: 0.27 * R, cx: XC + 0.73 * R, d: 0.045, k: "gube" }, { y: a, r: R * 0.94, cx: XC + 0.06 * R, d: 0.045, k: "gube" });
    for (let i = 1; i <= 6; i++) { const f = (i / 6) * Math.PI / 2; Tc.push({ y: a + 0.06 + (ZC.c.vrh - a - 0.06) * Math.sin(f), r: Math.max(1e-3, R * Math.cos(f)), cx: XC, d: 0.045, k: "zcep" }); }
  }
  const TpN = notranji(Tp), TcN = notranji(Tc);
  const rP = (y) => vY(TpN, y), rC = (y) => vY(TcN, y); // notranji rob membrane (r, cx) na višini y; za telo, ne za gube

  // ---------- dno končiča z vdrtinami (triadami) ----------
  // vdrtina = { x, z, ru, rv, H, g }: jamica, v sredini greben, nad njim v končiču sinaptični trak (trak leži vzdolž z)
  const VDRT = { p: [{ x: DNO.p.x, z: 0, ru: 0.86, rv: 0.8, H: 1.4, g: 0.7, sg: 0.17, tv: 0.62, td: 0.95 }], c: [] };
  for (const [z, L] of [[0, [-2.9, -1.45, 0, 1.45, 2.9]], [-1.4, [-2.2, -0.73, 0.73, 2.2]], [-2.75, [-1.45, 0, 1.45]]]) for (const x of L) VDRT.c.push({ x: XC + x, z, ru: 0.62, rv: 0.6, H: 0.8, g: 0.42, sg: 0.12, tv: 0.36, td: 0.6 });
  const dno = (c, x, z) => {
    let y = DNO[c].y;
    for (const v of VDRT[c]) { const u = (x - v.x) / v.ru, w = (-Math.abs(z) - v.z) / v.rv, q = 1 - u * u - w * w; if (q > 0) y += q * q * (v.H - v.g * Math.exp(-(((x - v.x) / v.sg) ** 2))); }
    return y;
  };
  function dnoKoncica(c, dy, gor) {
    const D = DNO[c], nr = (c === "c" ? 44 : 22) >> (hi ? 0 : 1), nf = (c === "c" ? 52 : 26) >> (hi ? 0 : 1);
    return ploskev(nr, nf, (u, v, P) => { const f = (gor ? 1 - v : v) * Math.PI, x = D.x + u * D.r * Math.cos(f), z = -u * D.r * Math.sin(f); P.set(x, dno(c, x, z) + dy, z); });
  }
  function pasDna(c) {
    const D = DNO[c], n = hi ? 150 : 60, pos = [], nor = [], rez = [], idx = []; let l = 0;
    for (let i = 0; i <= n; i++) {
      const x = D.x - D.r + (2 * D.r * i) / n, y = dno(c, x, 0);
      if (i) l += Math.hypot((2 * D.r) / n, y - pos[pos.length - 5]);
      pos.push(x, y, 0, x, y + DM, 0); nor.push(0, 0, 1, 0, 0, 1); rez.push(l, 0, l, 1);
      if (i < n) idx.push(2 * i, 2 * i + 2, 2 * i + 1, 2 * i + 1, 2 * i + 2, 2 * i + 3);
    }
    return geo(pos, nor, idx, rez);
  }

  // ---------- membrana in notranjost obeh čutnic ----------
  const OVOJ = { koncic: "#f2a0c8", telo: "#ecc0b4", notranji: "#f0a98c", zpal: "#b07ae8", zcep: "#f2c55c", gube: "#f2b12e", cilij: "#8fe6ff" };
  const memMat = {}, mem = {}; // del → mreže
  for (const k of Object.keys(OVOJ)) { memMat[k] = mat(OVOJ[k], { roughness: 0.5 }); mem[k] = []; }
  const citMat = mat(0x3d3180, { roughness: 0.62, clearcoat: 0.25, sheen: 0.35, sheenColor: new THREE.Color(0x8d7ee0) });
  const dvoMat = V.dvoslojMat(DM * PA.S);
  // prerez membrane členkov: enobarvna črta z opsinom, da se vidi, kje je membrana sklenjena in kje se guba
  const crta = (a, b, kl) => rezMat(`float e = abs(R.y - 0.5) * 2.0; bv = mix(${a}, ${b}, smoothstep(0.35, 0.9, e));`, kl);
  const crtaMat = { zpal: crta("vec3(0.95, 0.86, 1.0)", "vec3(0.78, 0.58, 0.98)", "czp"), gube: crta("vec3(1.0, 0.95, 0.74)", "vec3(1.0, 0.74, 0.2)", "cgu"), cilij: crta("vec3(0.86, 0.98, 1.0)", "vec3(0.45, 0.85, 0.98)", "cci") };
  crtaMat.zcep = crtaMat.gube;
  const zlozi = (L) => { const o = {}; for (const x of L) for (const k in x) (o[k] ||= []).push(...x[k]); return o; };
  function membrana(p, nizi, dodatki = {}) {
    const N = nizi.map(notranji), zun = zlozi([...nizi.map((T) => polovica(T)), dodatki.zun || {}]), pas = zlozi([...nizi.map((T, i) => pasMembrane(T, N[i])), dodatki.pas || {}]);
    const not = [...N.flatMap((T) => Object.values(polovica(T, true, hi ? 18 : 6)).flat()), ...(dodatki.not || [])];
    for (const k in zun) {
      const g = zdruzi(zun[k]);
      if (p === PA) mem[k].push(mreza(p, zrcali(g), memMat[k], p.cela));
      mem[k].push(mreza(p, g, memMat[k]));
    }
    const dvo = {};
    for (const k in pas) { const m = mreza(p, zdruzi(pas[k]), crtaMat[k] || dvoMat, p.rez); mem[k].push(m); dvo[k] = m; }
    return mreza(p, zdruzi(not), citMat, p.rez);
  }
  const citA = membrana(PA, [Tp, Tc], {
    zun: { koncic: [dnoKoncica("p", 0, false), dnoKoncica("c", 0, false)] }, pas: { koncic: [pasDna("p"), pasDna("c")] }, not: [dnoKoncica("p", DM, true), dnoKoncica("c", DM, true)],
  });

  // ---------- ploščata vrečka (disk, cisterna): polovica z ≤ 0 z zaobljenim robom in ploskev prereza ----------
  // Rf(f) = polmer v smeri f (x = r cos f, z = −r sin f), h = pol debeline, uk(x, z) = ukrivljenost (dvig)
  const nRob = hi ? 4 : 2;
  function vrecka(Rf, h, nf, uk = () => 0, cela = false) {
    const O = [[0, h], [0.55, h], [1, h]];
    for (let i = 1; i < nRob * 2; i++) { const t = Math.PI / 2 - (Math.PI * i) / (nRob * 2); O.push([1, h * Math.sin(t), h * Math.cos(t)]); }
    O.push([1, -h], [0.55, -h], [0, -h]);
    return ploskev(O.length - 1, nf, (u, v, P) => {
      const f = v * Math.PI * (cela ? 2 : 1), [a, y, dod = 0] = O[Math.round(u * (O.length - 1))], r = a * Math.max(0, Rf(f) - h) + dod, x = r * Math.cos(f), z = -r * Math.sin(f);
      P.set(x, y + uk(x, z), z);
    });
  }
  function rezVrecke(Rf, h, uk = () => 0, n = hi ? 16 : 8) {
    const a = Rf(0), b = Rf(Math.PI);
    return ploskev(n, 2, (u, v, P) => {
      const w = 0.5 - 0.5 * Math.cos(u * Math.PI), x = -b + (a + b) * w, k = Math.min(x + b, a - x), hh = k >= h ? h : Math.sqrt(Math.max(0, h * h - (h - k) * (h - k)));
      P.set(x, hh * (2 * v - 1) + uk(x, 0), 0);
    }, (u, v) => [u, v]);
  }
  const VREZ = (m, l) => `float e = min(R.y, 1.0 - R.y); float lu = smoothstep(0.2, 0.32, e) * smoothstep(0.0, 0.03, min(R.x, 1.0 - R.x)); bv = mix(${m}, ${l}, lu);`;

  // ---------- diski paličice: prosti, od membrane ločeni; ob ciliju imajo zajedo (tam teče aksonema) ----------
  const diskMat = mat("#a64fe0", { roughness: 0.34 }), diskRezMat = rezMat(VREZ("vec3(0.42, 0.13, 0.66)", "vec3(0.93, 0.8, 1.0)"), "disk");
  const zajeda = (f, R, w = 0.3) => R * (1 - 0.46 * Math.exp(-((f / w) ** 2)) - 0.46 * Math.exp(-(((f - 2 * Math.PI) / w) ** 2)));
  const RD = ZC.p.R - 0.07 - 0.07, HD = 0.29 * KP, diskiY = [];
  for (let y = yDiski + 0.32; y < ZC.p.vrh - 0.3; y += KP) diskiY.push(y);
  const legeDiskov = diskiY.map((y) => ({ p: v3(XP, y, 0), s: v3(1, 1, 1).setScalar(1) }));
  for (const l of legeDiskov) { const vz = l.p.y + HD - (ZC.p.vrh - 0.45); if (vz > 0) { const k = Math.min(1, Math.sqrt(Math.max(0.1, 1 - (vz / 0.45) ** 2)) - 0.03); l.s.set(k, 1, k); } }
  const Rdisk = (f) => zajeda(f, RD);
  const diski = primerki(PA, vrecka(Rdisk, HD, hi ? 28 : 9), diskMat, legeDiskov, PA.rez), diskiR = primerki(PA, rezVrecke(Rdisk, HD), diskRezMat, legeDiskov, PA.rez);

  // ---------- cilij: 9 dvojčkov mikrotubulov brez osrednjega para (9 + 0), bazalno telesce iz 9 trojčkov, korenina ----------
  // Dvojčki tečejo še naprej v zunanji členek (aksonema) ob strani, kjer je cilij.
  const CIL = "#5fe3ff", RM = 0.085;
  function cilij(p, q, X, y0, y1, yVrh, xVrh, yKor, r, osK) {
    const G = [], x0 = X + q.e, n = hi ? 5 : 3;
    const palcka = (T, rr, seg = 1) => G.push(cev(T, () => rr, seg, n));
    for (let i = 0; i < 9; i++) {
      const f = (i / 9) * Math.PI * 2 + 0.17, c = Math.cos(f), s = Math.sin(f), k = (rr, t, y) => [x0 + rr * c - t * s, y, rr * s + t * c];
      for (const t of hi ? [-r, r] : [0]) {
        const a = k(RM, t, y0), b = k(RM, t, y1), g = xVrh - x0;
        palcka([a, [a[0], (y0 + y1) / 2, a[2]], b, [b[0] + g * 0.3, mesaj(y1, yVrh, 0.3), b[2] * 0.8], [b[0] + g, yVrh, b[2] * 0.6]], r, hi ? 10 : 4);
      }
      for (const t of hi ? [-2 * r, 0, 2 * r] : [0]) palcka([k(RM + 0.02, t, y0 - 0.42), k(RM + 0.02, t, y0 - 0.02)], r);
      if (hi) for (const t of [-1.6 * r, 1.6 * r]) palcka([[x0 - 0.3 + (RM + 0.02) * c - t * s, y0 - 0.32 + (RM + 0.02) * s + t * c, -0.36], [x0 - 0.3 + (RM + 0.02) * c - t * s, y0 - 0.32 + (RM + 0.02) * s + t * c, 0.02]], r);
    }
    const T = [];
    for (let i = 0; i <= 7; i++) { const t = i / 7, y = mesaj(y0 - 0.44, yKor, t); T.push([osK(y, t), y, -0.05 - 0.1 * t]); }
    G.push(cev(T, (t) => 3.3 * r * (1 - 0.4 * t), hi ? 18 : 8, hi ? 7 : 5));
    return zdruzi(G);
  }
  const cilMat = mat(CIL, { roughness: 0.3, emissive: new THREE.Color(CIL).multiplyScalar(0.3) });
  const cilA = mreza(PA, zdruzi([
    cilij(PA, ZC.p, XP, ZC.p.y0, ZC.p.y1, ZC.p.vrh - 2.4, XP + 0.7, 0.6, 0.013, (y, t) => XP + ZC.p.e * (1 - gladko(0, 0.35, t)) + 0.05 * Math.sin(t * 9)),
    cilij(PA, ZC.c, XC, ZC.c.y0, ZC.c.y1, ZC.c.vrh - 1.2, XC + 0.73 * rCep(ZC.c.vrh - 1.2), 0.2, 0.013, (y, t) => XC + ZC.c.e * (1 - gladko(0, 0.5, t)) + 0.08 * Math.sin(t * 9)),
  ]), cilMat, PA.rez);

  // ---------- mitohondriji v elipsoidu (zgornji del notranjega členka): v ravnini prereza prerezani (kriste) ----------
  // Podolgovati, približno 0,4 µm široki, zloženi vzdolž členka. Vsak = { x, y, z, r, L } (L = cela dolžina).
  const mito = [], LM = 5.2; // razmerje dolžina valja / polmer
  // V stolpcu x se vsak prost odsek citoplazme (znotraj membrane, zunaj korenine cilija in bazalnega telesca) razdeli na
  // enako dolge mitohondrije, dolge približno Lp.
  function zloziMito(T, c, y0, y1, r, Lp, zs) {
    const yB = (c === XP ? ZC.p.y0 : ZC.c.y0) - 0.62;
    const prosto = (x, y, z) => {
      const q = vY(T, y); if (Math.hypot(x - q.cx, z) + r * 1.06 > q.r - 0.04) return false;
      return Math.hypot(x - korenina(c, y), z + 0.1) > r + 0.07 && !(y > yB && Math.abs(x - korenina(c, 99) + 0.12) < 0.42 && z > -0.6);
    };
    for (const [iz, z] of zs.entries()) for (let x = -3 + (iz % 2) * r * 1.08; x < 3; x += r * 2.16) {
      let od = null; const zac = y0 + 0.35 * rnd();
      for (let y = zac; y <= y1 + 0.05; y += 0.05) {
        const da = y <= y1 && prosto(c + x, y, z);
        if (da && od === null) od = y;
        if (!da && od !== null) {
          const L0 = y - 0.05 - od, n = Math.max(1, Math.round(L0 / Lp)), L = L0 / n;
          if (L0 > 5 * r) for (let i = 0; i < n; i++) mito.push({ x: c + x, y: od + (i + 0.5) * L, z, r: r * (0.94 + 0.08 * rnd()), L: L - 0.05 });
          od = null;
        }
      }
    }
  }
  function korenina(c, y) { // x korenine na višini y (iste krivulje kot v cilij())
    const q = c === XP ? ZC.p : ZC.c, yK = c === XP ? 0.6 : 0.2, d = c === XP ? 0.35 : 0.5; if (y > 90) return c + q.e;
    return c + q.e * (1 - gladko(0, d, (q.y0 - 0.44 - y) / (q.y0 - 0.44 - yK)));
  }
  zloziMito(TpN, XP, 3.0, 7.2, 0.17, 1.9, [0, -0.4]);
  zloziMito(TcN, XC, 2.75, 6.6, 0.2, 1.8, hi ? [0, -0.45, -0.9, -1.35] : [0, -0.45, -0.9]);
  const kaps = new THREE.CapsuleGeometry(1, LM, hi ? 3 : 1, hi ? 10 : 6), polK = (() => { // zadnja polovica kapsule
    const n = hi ? 7 : 4, m = hi ? 4 : 2, O = []; for (let i = 0; i <= m; i++) { const f = (i / m) * Math.PI / 2; O.push([Math.sin(f), -LM / 2 - Math.cos(f)]); } for (let i = 0; i <= m; i++) { const f = (i / m) * Math.PI / 2; O.push([Math.cos(f), LM / 2 + Math.sin(f)]); }
    return geoVrtenine(O, n);
  })();
  function geoVrtenine(O, n) { return Object.values(polovica(O.map(([r, y]) => ({ y, r: Math.max(1e-3, r), cx: 0, d: 0, k: "x" })), false, n)).flat()[0]; }
  const kapaM = ploskev(hi ? 24 : 14, hi ? 6 : 1, (u, v, P) => { const y = (u - 0.5) * (LM + 2), ay = Math.max(0, Math.abs(y) - LM / 2), w = Math.sqrt(Math.max(0, 1 - ay * ay)); P.set((1 - v * 2) * w, y, 0); }, (u, v) => [u, v]);
  const MITO = `
    float ay = max(abs(P.y) - ${(LM / 2).toFixed(2)}, 0.0), d = 1.0 - length(vec2(P.x, ay));
    float g = zvS(P * 6.0), aa = max(fwidth(P.y), 1e-4);
    bv = vec3(0.78, 0.42, 0.08) * (0.85 + 0.25 * g);
    bv = mix(bv, vec3(0.5, 0.23, 0.04), 1.0 - smoothstep(0.07, 0.11, d));
    bv = mix(bv, vec3(1.0, 0.88, 0.6), smoothstep(0.11, 0.14, d) * (1.0 - smoothstep(0.2, 0.24, d)));
    float cw = 0.85, ci = floor(P.y / cw), xl = (fract(P.y / cw) - 0.5) * cw;
    float reach = mod(ci, 2.0) < 0.5 ? (P.x + 1.0) * 0.5 : (1.0 - P.x) * 0.5;
    float cr = smoothstep(0.13 + aa, 0.13 - aa, abs(xl)) * step(0.14, d) * (1.0 - smoothstep(0.66, 0.74, reach)) * step(abs(P.y), ${(LM / 2 + 0.4).toFixed(2)});
    bv = mix(bv, vec3(1.0, 0.86, 0.48), cr); zh = cr * 0.0004;`;
  const mitMat = mat(B.mitohondrij, { roughness: 0.36 }), mitRezMat = rezMat(MITO, "mito");
  const legaM = (m) => ({ p: v3(m.x, m.y, m.z), s: v3(m.r, m.L / (LM + 2), m.r) });
  const mitCeli = mito.filter((m) => m.z < 0), mitRezani = mito.filter((m) => m.z === 0);
  const mitM = [primerki(PA, kaps, mitMat, mitCeli.map(legaM), PA.rez), primerki(PA, polK, mitMat, mitRezani.map(legaM), PA.rez), primerki(PA, kapaM, mitRezMat, mitRezani.map(legaM), PA.rez)];

  // ---------- mioid (spodnji del notranjega členka): zrnati ER z ribosomi, Golgijev aparat, prosti ribosomi ----------
  const erG = [], goG = [], ribT = [];
  const ukriv = (k, x0 = 0) => (x) => k * (x - x0) * (x - x0);
  const erR = [], goR = [];
  function cisterna(L, LR, x, y, R, h, kot, uk) { // polovica cisterne in njena ploskev prereza
    for (const [l, g] of [[L, vrecka(() => R, h, hi ? 14 : 6, uk)], [LR, rezVrecke(() => R, h, uk, hi ? 14 : 7)]]) l.push(g.rotateZ(kot).translate(x, y, 0));
  }
  const ER = []; // [x, y, R, kot]
  for (const [x, y, R, k] of [[-1.35, 0.55, 0.8, 0.12], [-1.45, 0.98, 0.9, 0.12], [-1.5, 1.41, 0.95, 0.1], [-1.5, 1.84, 0.95, 0.1], [-1.5, 2.27, 0.95, 0.08], [1.95, 0.62, 0.42, -0.3], [2.0, 2.3, 0.6, -0.1]]) ER.push([XC + x, y, R, k]);
  for (const [x, y, R, k] of [[-0.45, 0.75, 0.34, 0.1], [-0.42, 1.1, 0.4, 0.1], [-0.42, 1.45, 0.42, 0.1], [0.5, 2.55, 0.4, 0]]) ER.push([XP + x, y, R, k]);
  const HER = 0.075;
  for (const [x, y, R, k] of ER) {
    cisterna(erG, erR, x, y, R, HER, k, ukriv(-0.06));
    const n = Math.round(R * (hi ? 60 : 22)); // ribosomi na cisterni
    for (let i = 0; i < n; i++) { const a = rnd() * Math.PI, r = R * (i % 3 ? Math.sqrt(rnd()) : 1), px = r * Math.cos(a), pz = i % 3 ? -r * Math.sin(a) * 0.5 : 0.01, py = (i % 2 ? 1 : -1) * (HER + 0.03) - 0.06 * px * px, c = Math.cos(k), s = Math.sin(k); ribT.push([x + px * c - py * s, y + px * s + py * c, pz]); }
  }
  const GOLGI = [[XC + 0.55, 1.5, 0.62, 0.17, 0.5], [XP + 0.42, 1.55, 0.36, 0.13, 0.7]]; // [x, y, R, razmik, ukrivljenost]
  for (const [x, y, R, raz, uk] of GOLGI) for (let i = 0; i < 5; i++) cisterna(goG, goR, x, y + (i - 2) * raz, R * (1 - 0.09 * Math.abs(i - 1.5)), raz * 0.3, 0, ukriv(uk));
  for (const [x, y, R, raz, uk] of GOLGI) for (let i = 0; i < (hi ? 14 : 7); i++) { // mešički ob robovih cistern
    const s = i % 2 ? 1 : -1, j = (i >> 1) % 5; goG.push(new THREE.IcosahedronGeometry(raz * (0.28 + 0.12 * rnd()), hi ? 1 : 0).translate(x + s * R * (1.12 + 0.1 * rnd()), y + (j - 2) * raz + uk * R * R + 0.04 * rnd(), -0.08 - 0.12 * rnd()));
  }
  for (const [T, X, y0, y1, n] of [[TpN, XP, 0.4, 3, hi ? 120 : 45], [TcN, XC, 0.3, 2.8, hi ? 420 : 150]]) for (let i = 0, p = 0; i < n && p < n * 20; p++) { // prosti ribosomi v prostoru med cisternami
    const y = mesaj(y0, y1, rnd()), q = vY(T, y), x = q.cx + (2 * rnd() - 1) * (q.r - 0.12), z = -rnd() * 0.5;
    if (Math.hypot(x - q.cx, z) > q.r - 0.1 || Math.abs(x - korenina(X, y)) < 0.12) continue;
    if (ER.some(([a, b, R]) => Math.abs(x - a) < R + 0.05 && Math.abs(y - b) < 0.2) || GOLGI.some(([a, b, R, raz]) => Math.abs(x - a) < R * 1.35 && Math.abs(y - b) < raz * 3.6)) continue;
    ribT.push([x, y, z]); i++;
  }
  const er = mreza(PA, zdruzi(erG), mat(B.ger, { roughness: 0.4 }), PA.rez), erPr = mreza(PA, zdruzi(erR), rezMat(VREZ("vec3(0.16, 0.42, 0.86)", "vec3(0.8, 0.92, 1.0)"), "er"), PA.rez), golgi = mreza(PA, zdruzi(goG.map((g) => { if (!g.index) g.setIndex([...Array(g.attributes.position.count).keys()]); return g; })), mat(B.golgi, { roughness: 0.36 }), PA.rez);
  const golgiR = mreza(PA, zdruzi(goR), rezMat(VREZ("vec3(0.86, 0.5, 0.08)", "vec3(1.0, 0.92, 0.66)"), "golgi"), PA.rez);
  const rib = V.pike(ribT.map((t) => vP(PA, ...t)), B.ribosomi, 0.0052, 0.35);
  PA.rez.add(rib);

  // ---------- jedri (prerezani): dvojna ovojnica s porami, kromatin, pri čepku jedrce ----------
  const JEDRI = [{ x: osP(-9), y: -9, h: 2.45, r: 2.5, n: hi ? 48 : 17, rk: 0.5, rob: 0.74 }, { x: XC, y: -4.35, h: 2.75, r: 3.02, n: hi ? 30 : 13, rk: 0.34, rob: 0.86 }];
  const DJ = 0.16, nizJ = JEDRI.map((j) => { const T = []; for (let i = 0; i <= (hi ? 30 : 18); i++) { const f = -Math.PI / 2 + (i / (hi ? 30 : 18)) * Math.PI; T.push({ y: j.y + j.h * Math.sin(f), r: Math.max(1e-3, j.r * Math.cos(f)), cx: j.x, d: DJ, k: "j" }); } return T; });
  const jedro = mreza(PA, zdruzi(nizJ.flatMap((T) => polovica(T).j)), mat(B.jedro, { roughness: 0.3 }), PA.rez);
  const jedroR = mreza(PA, zdruzi(nizJ.flatMap((T) => pasMembrane(T, notranji(T)).j)), rezMat("float e = abs(R.y - 0.5) * 2.0; bv = mix(vec3(0.89, 0.82, 1.0), vec3(0.3, 0.13, 0.68), smoothstep(0.3, 0.42, e));", "ovojnica"), PA.rez);
  const nuk = mreza(PA, zdruzi(nizJ.flatMap((T) => polovica(notranji(T), true).j)), mat(0xa565f0, { roughness: 0.6, clearcoat: 0.3 }), PA.rez);
  const pore = V.beljakovine(V.posej(jedro, hi ? 90 : 26), B.ovojnica, 0.003, { visina: 0.6, razp: 0.25 });
  PA.rez.add(pore);
  const kepa = (x, y, z, r, det) => { // nepravilna kepica
    const g = new THREE.IcosahedronGeometry(1, det), p = g.attributes.position, w = v3(0, 0, 0), n = [];
    for (let i = 0; i < p.count; i++) { w.fromBufferAttribute(p, i); n.push(w.x, w.y, w.z); w.multiplyScalar(r * (1 + 0.26 * sum(w.x * 1.8 + x, w.y * 1.8 + y, w.z * 1.8 + z))); p.setXYZ(i, w.x + x, w.y + y, w.z + z); }
    g.setAttribute("normal", new THREE.Float32BufferAttribute(n, 3));
    return g;
  };
  // paličica: veliko gostega kromatina v sredini; čepek: manj, večinoma ob ovojnici (svetlo jedro z vidnim jedrcem)
  const kromG = [], KROM = [], JCE = { x: XC + 0.6, y: -4.1, z: -0.62, r: 0.6 };
  for (const [i, j] of JEDRI.entries()) for (let k = 0, p = 0; k < j.n && p < 3000; p++) {
    const r = j.rk * (0.65 + 0.7 * rnd()), a = rnd() * Math.PI, t = 2 * rnd() - 1, s = i ? 0.8 + 0.2 * rnd() : Math.cbrt(rnd()), w = Math.sqrt(1 - t * t) * s;
    const c = [j.x + (j.r - DJ - 1.3 * r) * w * Math.cos(a), j.y + (j.h - DJ - 1.3 * r) * s * t, -(j.r - DJ - 1.3 * r) * w * Math.sin(a) * 0.9 - r * 0.35];
    const e = ((c[0] - j.x) / (j.r - DJ - 1.27 * r)) ** 2 + ((c[1] - j.y) / (j.h - DJ - 1.27 * r)) ** 2 + (c[2] / (j.r - DJ - 1.27 * r)) ** 2;
    if (e > 1 || c[2] > -r * 0.3 || KROM.some((q) => Math.hypot(q[0] - c[0], q[1] - c[1], q[2] - c[2]) < (q[3] + r) * (i ? 1.05 : 0.66))) continue;
    if (i && Math.hypot(c[0] - JCE.x, c[1] - JCE.y, c[2] - JCE.z) < JCE.r * 1.2 + r * 1.2) continue;
    KROM.push([...c, r]); kromG.push(kepa(...c, r, hi ? 2 : 1)); k++;
  }
  const krom = mreza(PA, zdruzi(kromG), mat(B.kromatin, { roughness: 0.5, clearcoat: 0.5 }), PA.rez);
  const jedrce = mreza(PA, zdruzi([kepa(JCE.x, JCE.y, JCE.z, JCE.r, hi ? 3 : 2)]), mat(B.jedrce, { roughness: 0.55, clearcoat: 0.4 }), PA.rez);

  // ---------- mikrotubuli v vlaknu (aksonu) ----------
  const mtG = [];
  for (const [f, y0, y1, r, n] of [[rP, -12.9, -11.9, 0.14, 4], [rP, -5.9, -0.9, 0.2, 5], [rC, -14.3, -7.9, 0.38, 7]]) for (let i = 0; i < n; i++) {
    const a = 0.25 + (i / (n - 1)) * (Math.PI - 0.5), T = [];
    for (let j = 0; j <= 8; j++) { const t = j / 8, y = mesaj(y0, y1, t), q = f(y), b = a + 0.12 * Math.sin(t * 6 + i); T.push(vP(PA, q.cx + r * Math.cos(b), y, -r * Math.sin(b) * 0.9)); }
    mtG.push(new THREE.CatmullRomCurve3(T));
  }
  const mikrotubuli = V.vlakna(mtG, 0.0016, B.citoskelet, { sij: 0.5, seg: hi ? 22 : 9, rad: hi ? 5 : 3 });
  PA.rez.add(mikrotubuli);

  // ---------- sinapse: trakovi z mešički v končiču, v vdrtinah izrastki horizontalnih in bipolarnih celic ----------
  const RV = 0.065; // polmer narisanega mešička (v resnici približno 0,02 µm)
  const HOR = "#6fdc6a", BIP = "#ffd34a", trG = [], dnG = [[], []], dnB = [[], []], mesT = [[], []], GLU = [];
  // mešiček polmera RV v točki t je ves v citoplazmi končiča: pod njegovo zgornjo steno in nad dnom z vdrtinami
  const vKoncicu = (c, [x, y, z]) => [-0.9, 0, 0.9, 1.4].every((k) => { const q = (c === "p" ? rP : rC)(y + k * RV); return Math.hypot(x - q.cx, z) + RV * Math.sqrt(Math.max(0, 1 - k * k)) < q.r - 0.02; }) &&
    [-1, 0, 1].every((k) => y - RV > dno(c, x + k * RV, z) + 0.6 * DM);
  // najvišja lega konca izrastka s polmerom r, da ostane v špranji pod membrano končiča
  const podDnom = (c, x, z, r) => { let y = Infinity; for (let i = 0; i < 12; i++) for (const s of [0, 0.5, 0.8, 1]) y = Math.min(y, dno(c, x + s * r * Math.cos(i * Math.PI / 6), z + s * r * Math.sin(i * Math.PI / 6)) - 0.05 - 0.9 * r * Math.sqrt(1 - s * s)); return y; };
  const TRAK = []; // { c, v, x, y0, h, z0, z1 }
  for (const c of ["p", "c"]) for (const v of VDRT[c]) for (const s of v.z === 0 ? [0] : [0, 1]) { // s = 1: zrcalna vdrtina v sprednji polovici
    const z = s ? -v.z : v.z, y0 = dno(c, v.x, v.z) + DM + 0.05, zad = z === 0 ? [-v.td / 2, 0.02] : [z - v.td / 2, z + v.td / 2];
    if (!s) {
      TRAK.push({ c, x: v.x, y0, h: v.tv, z0: zad[0], z1: zad[1] });
      trG.push(ploscica(v.x, y0, zad[0], zad[1], 0.05, v.tv, c === "p" ? 0.16 : 0.05), new THREE.BoxGeometry(0.2, 0.05, zad[1] - zad[0]).translate(v.x, y0 - 0.03, (zad[0] + zad[1]) / 2));
      for (const st of [-1, 1]) for (let i = 0; i < 4; i++) for (let j = 0; j < Math.floor(v.tv / (2.1 * RV)); j++) {
        const zz = mesaj(zad[0] + RV, zad[1] - RV, i / 3); const t = [v.x + st * (0.05 + RV + 0.01), y0 + RV + j * 2.1 * RV, zz]; if ((z === 0 || hi) && vKoncicu(c, t)) mesT[0].push(t);
      }
    }
    // triada: horizontalna izrastka ob straneh in globlje, bipolarni v sredini in plitveje
    const m = c === "p" ? 1.15 : 0.85, yb = DNO[c].y, zc = z === 0 ? -0.05 : z, u = c === "p" ? 0.36 : 0.2;
    for (const st of [-1, 1]) {
      const vrh = podDnom(c, v.x + st * u, zc, c === "p" ? 0.196 : 0.12);
      const pot = c === "p" ? [[DNO.p.x - 2.6, yb - 1.75, -1.3], [DNO.p.x - 1.2 + st * 0.2, yb - 1.35, -0.75 - st * 0.12], [v.x + st * u * 1.15, yb - 0.35, zc]] : [[v.x + st * 0.12, yb - 1.25, mesaj(zc, -0.4, 0.5)], [v.x + st * u * 1.1, yb - 0.4, zc]];
      dnG[s].push(cev([...pot, [v.x + st * u, vrh, zc]], (t) => (c === "p" ? 0.086 + 0.11 * gladko(0.72, 0.95, t) : 0.07 + 0.05 * gladko(0.72, 0.95, t)), hi ? 16 : 5, hi ? 8 : 4)); dnB[s].push(HOR);
    }
    const vb = Math.min(podDnom(c, v.x, zc, m * 0.11), DNO[c].y + (c === "p" ? 0.35 : 0.08));
    dnG[s].push(cev([c === "p" ? [DNO.p.x + 0.55, yb - 1.9, -0.5] : [XC + 0.05 * (v.x - XC) + 0.3, yb - 2.05, zc * 0.05 - 0.4], [mesaj(v.x, c === "p" ? DNO.p.x + 0.4 : XC, 0.12), yb - 0.75, zc * 0.95 - 0.02], [v.x, yb - 0.15, zc], [v.x, vb, zc]], (t) => m * (0.085 + 0.025 * gladko(0.8, 1, t)), hi ? 16 : 5, hi ? 7 : 4)); dnB[s].push(BIP);
    for (let i = 0; i < (c === "p" ? 26 : 9); i++) { // glutamat v sinaptični špranji med končičem in izrastki
      const f = rnd() * Math.PI * 2, rr = 0.2 + 0.72 * rnd(), x = v.x + rr * v.ru * Math.cos(f), zz = z === 0 ? 0.16 + 0.1 * rnd() : zc + rr * v.rv * Math.sin(f);
      GLU.push({ x, y: Math.min(dno(c, x, zc) - 0.08, yb + 0.5) - 0.28 * rnd(), z: zz, s, i });
    }
  }
  function ploscica(x, y, z0, z1, w, h, lok) { // sinaptični trak: ploščica vzdolž z, zgoraj zaobljena, rahlo upognjena
    const g = new THREE.BoxGeometry(w, h, z1 - z0, 1, hi ? 4 : 2, hi ? 6 : 3), p = g.attributes.position;
    for (let i = 0; i < p.count; i++) { const zz = p.getZ(i) / (z1 - z0); p.setXYZ(i, p.getX(i) + x, y + h / 2 + p.getY(i) * (1 - 0.5 * zz * zz) + lok * (0.25 - zz * zz) * 0.4, p.getZ(i) + (z0 + z1) / 2); }
    g.computeVertexNormals();
    return g;
  }
  // debla: dendrit bipolarne celice (spodaj odrezan) in vodoravni izrastek horizontalne celice; pri paličici svoja dva
  const yb = DNO.c.y;
  dnG[0].push(cev([[XC + 0.4, -19.3, -0.6], [XC + 0.3, -18.7, -0.5], [XC + 0.3, yb - 1.95, -0.4]], (t) => 0.36 - 0.1 * t, 8, hi ? 12 : 7), cev([[DNO.p.x + 0.6, -19.2, -0.5], [DNO.p.x + 0.6, -18.2, -0.5], [DNO.p.x + 0.55, DNO.p.y - 1.8, -0.5]], (t) => 0.26 - 0.1 * t, 8, hi ? 10 : 6)); dnB[0].push(BIP, BIP);
  dnG[0].push(cev([[10.6, yb - 1.9, -2.6], [7.6, yb - 1.5, -1.6], [XC + 2.6, yb - 1.25, -0.4], [XC, yb - 1.3, -0.35], [XC - 3.1, yb - 1.25, -0.4]], (t) => 0.3 - 0.17 * t, hi ? 26 : 12, hi ? 10 : 6), cev([[-10.8, -17.7, -2.2], [-8.4, -17.4, -1.7], [DNO.p.x - 2.4, DNO.p.y - 1.73, -1.25]], (t) => 0.27 - 0.13 * t, hi ? 14 : 7, hi ? 10 : 6)); dnB[0].push(HOR, HOR);
  for (const z of [-1.4, -2.75]) for (const s of [0, 1]) { const zz = s ? -z : z; dnG[s].push(cev([[XC + 2.4, yb - 1.26, -0.4], [XC + 2.3, yb - 1.25, zz * 0.6], [XC + 1.2, yb - 1.25, mesaj(zz, -0.4, 0.5)], [XC - 2.1, yb - 1.25, mesaj(zz, -0.4, 0.5)]], () => 0.12, hi ? 14 : 7, hi ? 7 : 5)); dnB[s].push(HOR); }
  const trMat = mat("#ff6b2e", { roughness: 0.4, clearcoat: 0.6, emissive: new THREE.Color("#ff6b2e").multiplyScalar(0.12) });
  const trak = mreza(PA, zdruzi(trG), trMat, PA.rez);
  const dnMat = mat(0xffffff, { vertexColors: true, roughness: 0.4, clearcoat: 0.6 });
  const dend = mreza(PA, zdruzi(dnG[0], dnB[0]), dnMat), dendS = mreza(PA, zdruzi(dnG[1], dnB[1]), dnMat, PA.cela);
  // prosti mešički: v citoplazmi končiča, zunaj trakov in vdrtin
  for (const [c, f, y1, n] of [["p", rP, -13.5, hi ? 90 : 26], ["c", rC, -14.9, hi ? 420 : 64]]) for (let i = 0, p = 0; i < n && p < n * 60; p++) {
    const y = mesaj(DNO[c].y + 0.2, y1, rnd()), q = f(y), a = rnd() * Math.PI, r = (q.r - RV * 1.4) * Math.sqrt(rnd()), x = q.cx + r * Math.cos(a), z = -Math.max(RV * 0.4, r * Math.sin(a) * (rnd() < 0.5 ? 0.25 : 1));
    if (!vKoncicu(c, [x, y, z]) || y < dno(c, x, z) + DM + RV * 1.4) continue;
    if (TRAK.some((t) => t.c === c && Math.abs(x - t.x) < 0.07 + 3.2 * RV && y < t.y0 + t.h + 0.16 && z > t.z0 - RV && z < t.z1 + RV)) continue;
    if (mesT[1].some((m) => Math.abs(m[0] - x) < 1.8 * RV && Math.abs(m[1] - y) < 1.8 * RV && Math.abs(m[2] - z) < 1.8 * RV)) continue;
    mesT[1].push([x, y, z]); i++;
  }
  const mes = primerki(PA, new THREE.IcosahedronGeometry(RV, hi ? 1 : 0), mat(B.mesicki, { roughness: 0.3, emissive: new THREE.Color(B.mesicki).multiplyScalar(0.12) }), [...mesT[0], ...mesT[1]].map((t) => ({ p: v3(...t) })), PA.rez);

  // ---------- sosednje čutnice (poenostavljene): paličice okoli čepka, vmes še en čepek ----------
  const W = 11.6, ZB = -8.8; // pol širine tkiva in hrbtna ploskev
  // sprednja vrsta je cela od členka do končiča: [x, z, jedro (x, y), končič (x, y, z)]
  const SPREDAJ = [
    [-6.2, -2.35, [-6.35, -3.6], [-6.95, -14.1, -2.3]], [-9.4, -1.0, [-8.75, -9.3], [-9.9, -14.6, -2.0]],
    [7.7, -1.1, [7.0, -9.3], [8.0, -14.2, -3.2]], [10.35, -2.45, [8.92, -3.7], [10.4, -14.4, -4.6]],
  ];
  const CEPEK2 = [-5.6, -6.1];
  const sosedi = SPREDAJ.map((s) => s.slice(0, 2));
  for (const z of [-3.9, -6.4, -8.1]) for (let i = 0; i < 9; i++) { // paličice zadaj: povsod, kjer je prostor
    const x = -10.6 + i * 2.62 + (z === -6.4 ? 1.3 : 0) + 0.3 * (rnd() - 0.5), zz = z + 0.3 * (rnd() - 0.5), dalec = (a, b, d) => Math.hypot(x - a, zz - b) > d;
    if (Math.abs(x) > 10.7 || !dalec(XC, 0, 4.6) || !dalec(XP, 0, 2.6) || !dalec(...CEPEK2, 4.0) || !sosedi.every((s) => dalec(s[0], s[1], 2.45))) continue;
    sosedi.push([x, zz]);
  }
  const RS = 2.62, zS = -3.0; // polmer telesa z jedrom in globina sprednjih teles
  const nS = hi ? 16 : 7, nT = hi ? 12 : 8, sosG = [], sosBarve = [];
  // zaporedje obročev po poti: L = [[y, r, x, z], …]
  function obrocCev(L, n) {
    const pos = [], idx = [];
    for (const [y, r, x, z] of L) for (let j = 0; j < n; j++) { const a = (j / n) * Math.PI * 2; pos.push(x + r * Math.cos(a), y, z - r * Math.sin(a)); }
    for (let i = 0; i < L.length - 1; i++) for (let j = 0; j < n; j++) { const a = i * n + j, b = i * n + ((j + 1) % n); idx.push(a, b, a + n, b, b + n, a + n); }
    return geo(pos, null, idx);
  }
  const kapa = (y, r, h, x, z, gor, n = 5) => Array.from({ length: n + 1 }, (_, i) => { const f = ((gor ? i : n - i) / n) * Math.PI / 2; return [y + (gor ? 1 : -1) * h * Math.sin(f), Math.max(1e-3, r * Math.cos(f)), x, z]; });
  const dodajS = (g, b) => { sosG.push(g); sosBarve.push(b); };
  const ZPAL = "#a878d8", ZCEP = "#e8b04e", NOT = "#dca58e", TEL = "#b98fc0", KON = "#d995b8";
  const nO = hi ? 6 : 2;
  sosedi.forEach(([x, z], i) => {
    const k = 0.25 * (V.hash(i, 3, 5) - 0.5), y0 = 7.35 + k, y1 = 8.15 + k, vrh = 17.3 + 0.2 * k;
    dodajS(obrocCev([...kapa(y1 + 0.2, 1, 0.2, x, z, false, 3), ...Array.from({ length: nO + 1 }, (_, j) => [mesaj(y1 + 0.2, vrh - 0.4, j / nO), 1, x, z]), ...kapa(vrh - 0.4, 1, 0.4, x, z, true).slice(1)], nS), ZPAL);
    dodajS(obrocCev([[-0.6, 0.55, x, z], [0, 0.98, x, z], [0.9, 1.1, x, z], [3, 1.2, x, z], [5.8, 1.2, x, z], [6.7, 1.06, x, z], ...kapa(6.95, 0.9, y0 - 6.95, x, z, true, 3)], nS), NOT);
    dodajS(obrocCev([[y0 - 0.2, 0.16, x + 0.5, z], [y1 + 0.2, 0.16, x + 0.5, z]], hi ? 8 : 5), "#8fd8ea");
  });
  { // drugi čepek
    const [x, z] = CEPEK2, L = Tc.filter((o) => o.k === "notranji" && o.y < 6.9), n = hi ? 22 : 12;
    dodajS(obrocCev([[-0.6, 2.4, x, z], ...L.filter((_, i) => i % 3 === 0 || i === L.length - 1).map((o) => [o.y, o.r * 0.94, x + (o.cx - XC) * 0.9, z])], n), NOT);
    dodajS(obrocCev([...kapa(7.75, 1.5, 0.2, x, z, false, 3), ...Array.from({ length: 7 }, (_, j) => [mesaj(7.75, 12, j / 6), mesaj(1.5, 0.85, j / 6), x, z]), ...kapa(12, 0.85, 0.45, x, z, true).slice(1)], n), ZCEP);
    dodajS(obrocCev([[6.6, 0.17, x + 0.9, z], [7.8, 0.17, x + 0.9, z]], hi ? 8 : 5), "#8fd8ea");
  }
  // vlakno, telo z jedrom in končič sprednje vrste
  for (const [x, z, [jx, jy], [kx, ky, kz]] of SPREDAJ) {
    const L = [[0.05, 0.95, x, z]], nn = 7, zV = jy < -8 ? -0.75 : zS; // globina vlakna nad telesom
    for (let i = 1; i <= nn; i++) { const t = i / nn, y = mesaj(-0.7, jy + RS + 0.25, t), g = gladko(0, 1, t); L.push([y, 0.38, mesaj(x, jx, g), mesaj(z, zV, gladko(0, 0.3, t))]); }
    for (let i = 1; i < 12; i++) { const f = Math.PI / 2 - (i / 12) * Math.PI; const r = Math.max(0.36, RS * Math.cos(f)); L.push([jy + RS * Math.sin(f), r, jx, zV > zS && f > 0 ? mesaj(zS, zS + RS - r, 0.85) : zS]); }
    for (let i = 0; i <= 5; i++) { const t = i / 5; L.push([mesaj(jy - RS - 0.2, ky + 1.5, t), 0.3, mesaj(jx, kx, gladko(0, 1, t)), mesaj(zS, kz, gladko(0, 1, t))]); }
    const spodaj = L.length; for (let i = 1; i <= 8; i++) { const f = Math.PI / 2 - (i / 8) * Math.PI * 0.94; L.push([ky + 1.3 * Math.sin(f), Math.max(0.05, 1.35 * Math.cos(f)), kx, kz]); }
    L.reverse(); // od spodaj navzgor
    const r = L.length - spodaj;
    dodajS(obrocCev(L.slice(0, r + 1), nS), KON); dodajS(obrocCev(L.slice(r, L.length), nS), TEL);
  }
  // končiči zadnjih celic pod slojem jeder; vlakno izstopi iz Müllerjevega tkiva
  const KONZ = [[-8.6, -13.9, -5.4], [-1.2, -13.7, -5.6], [1.9, -14.0, -6.9], [5.4, -13.8, -6.2], [8.6, -14.3, -7.0], [-2.0, -14.4, -8.0]];
  for (const [x, y, z] of KONZ) dodajS(obrocCev([[y - 1.25, 0.05, x, z], ...Array.from({ length: 7 }, (_, i) => { const f = -1.2 + (i / 6) * 2.35; return [y + 1.3 * Math.sin(f), 1.35 * Math.cos(f), x, z]; }), [y + 1.45, 0.3, x, z], [-11.8, 0.3, x, z]], nS), KON);
  dodajS(obrocCev([[-16.1, 0.02, CEPEK2[0], -6.2], [-16.1, 3.0, CEPEK2[0], -6.2], [-15.8, 3.2, CEPEK2[0], -6.2], [-15.2, 2.7, CEPEK2[0], -6.2], [-14.5, 1.4, CEPEK2[0], -6.2], [-13.8, 0.75, CEPEK2[0], -6.2], [-11.8, 0.7, CEPEK2[0], -6.2]], hi ? 22 : 12), KON);
  // telesa z jedri, ki gledajo iz hrbtne in stranskih ploskev Müllerjevega tkiva
  const TELZ = [[-8.9, -3.3], [-3.65, -3.3], [1.6, -3.3], [6.8, -3.3], [-6.75, -9], [-1.5, -9], [3.7, -9], [8.95, -9]].map(([x, y]) => [x, y, ZB + 1]);
  for (const [x, y, z] of TELZ) { const L = []; for (let i = 0; i <= nT; i++) { const f = -Math.PI / 2 + (i / nT) * Math.PI; L.push([y + RS * Math.sin(f), Math.max(1e-3, RS * Math.cos(f)), x, z]); } dodajS(obrocCev(L, nS), TEL); }
  const sosMat = mat(0xffffff, { vertexColors: true, roughness: 0.5 });
  const sosede = mreza(PA, zdruzi(sosG, sosBarve), sosMat);

  // ---------- Müllerjeve celice: zapolnijo prostor med telesi čutnic (−12 … 0 µm); zgoraj mikrovili med notranjimi členki ----------
  const GD = -12, zSpredaj = -1.25;
  // sprednja ploskev: tik ob obeh prerezanih celicah gre za njun hrbet, zato ne sega vanju
  function glia(x, y) {
    let z = zSpredaj + 0.16 * sum(x * 0.5, y * 0.35, 3) + 0.07 * sum(x * 2.2, y * 0.6, 8), hrbet = 0;
    for (const T of [Tp, Tc]) {
      const q = vY(T, y), d = Math.abs(x - q.cx), rob = Math.sqrt(Math.max(0, q.r * q.r - z * z));
      z += 0.5 * Math.exp(-(((d - rob) / 0.45) ** 2)) * (q.r > 0.8 ? 1 : 0.6);
      if (d < q.r) hrbet = Math.min(hrbet, -Math.sqrt(q.r * q.r - d * d) - 0.09);
    }
    for (const [, , [a, b]] of SPREDAJ) z += 0.4 * Math.exp(-(((Math.hypot(x - a, y - b) - Math.sqrt(Math.max(0, RS * RS - (z - zS) ** 2))) / 0.45) ** 2)); // tkivo se prilega telesom z jedri
    return Math.min(z, hrbet || z);
  }
  const gx = hi ? 150 : 42, gy = hi ? 64 : 17, zg = [];
  // rob mreže po x ima gostejše točke ob obeh celicah
  const XG = Array.from({ length: gx + 1 }, (_, i) => -W + (2 * W * i) / gx);
  for (const x of XG) zg.push(Array.from({ length: gy + 1 }, (_, j) => glia(x, mesaj(GD, 0, j / gy))));
  const vogal = (x) => 0.7 * gladko(W - 0.7, W, Math.abs(x)); // rahlo zaobljen navpični rob
  const glG = [
    ploskev(gx, gy, (u, v, P) => { const i = Math.round(u * gx), j = Math.round(v * gy); P.set(XG[i], mesaj(GD, 0, v), zg[i][j] - vogal(XG[i])); }),
    ploskev(gx, 6, (u, v, P) => { const i = Math.round(u * gx); P.set(XG[i], 0, mesaj(zg[i][gy] - vogal(XG[i]), ZB, v)); }),
    ploskev(gx, 6, (u, v, P) => { const i = Math.round((1 - u) * gx); P.set(XG[i], GD, mesaj(zg[i][0] - vogal(XG[i]), ZB, v)); }),
    ploskev(24, 12, (u, v, P) => P.set(mesaj(W, -W, u), mesaj(GD, 0, v), ZB)),
    ...[-1, 1].map((s) => ploskev(8, gy, (u, v, P) => { const i = s < 0 ? 0 : gx, j = Math.round(v * gy), z = zg[i][j] - vogal(W); P.set(s * W, mesaj(GD, 0, v), s < 0 ? mesaj(ZB, z, u) : mesaj(z, ZB, u)); })),
  ];
  const MUL = "#94567c", glMat = mat(MUL, { roughness: 0.55 });
  const glia3 = mreza(PA, zdruzi(glG), glMat);
  // vsak kratek izrastek je tanka, rahlo upognjena cevka
  const izr = (n, m) => { const g = obrocCev(Array.from({ length: n + 1 }, (_, i) => { const t = i / n; return [t, 1 - 0.55 * t * t, 0.9 * Math.sin(t * 2.2) - 0.0, 0.5 * Math.sin(t * 3)]; }), m); return g; };
  const stojiNa = (x, z, d) => sosedi.every((s) => Math.hypot(x - s[0], z - s[1]) > 1.12 + d) && Math.hypot(x - CEPEK2[0], z - CEPEK2[1]) > 2.75 + d;
  const mvL = [];
  for (let i = 0, p = 0; i < (hi ? 420 : 80) && p < 9000; p++) { // Müllerjevi mikrovili: tam, kjer med členki ostane prostor
    const x = (2 * rnd() - 1) * (W - 0.3), z = mesaj(ZB + 0.3, -0.1, rnd());
    if (z > glia(x, 0) - vogal(x) - 0.1 || !stojiNa(x, z, 0.12) || Math.hypot(x - XP, z) < 1.3 || Math.hypot(x - XC, z) < 3.35) continue;
    mvL.push({ p: v3(x, -0.05, z), s: v3(0.06, 1 + 1.3 * rnd(), 0.06), q: new THREE.Quaternion().setFromAxisAngle(v3(0, 1, 0), rnd() * 6.28) }); i++;
  }
  const mvM = primerki(PA, izr(hi ? 4 : 2, hi ? 5 : 3), glMat, mvL);

  // ---------- zunanja mejna membrana: pas stikov (zonulae adherentes) okoli vsake čutnice na višini 0 ----------
  const EL = "#ffe3ea", elG = [[], []];
  const obrocS = (x, z, r, kot, s = 0) => { const g = new THREE.TorusGeometry(r, 0.1, hi ? 7 : 4, Math.round((hi ? 26 : 10) * (kot / 6.28 < 0.9 ? 0.7 : 1)), kot).rotateX(-Math.PI / 2).scale(1, 1.5, 1).translate(x, 0.06, z); elG[s].push(s ? zrcali(g) : g); };
  for (const [x, z] of sosedi) obrocS(x, z, 1.03, Math.PI * 2);
  obrocS(...CEPEK2, 2.5, Math.PI * 2);
  for (const [T, x] of [[Tp, XP], [Tc, XC]]) { obrocS(x, 0, vY(T, 0.06).r + 0.05, Math.PI); obrocS(x, 0, vY(T, 0.06).r + 0.05, Math.PI, 1); }
  // med čutnicami so stiki med Müllerjevimi celicami: tanka črta po robu sprednje ploskve
  elG[0].push(...(() => { const L = [[]]; for (const [i, x] of XG.entries()) { const z = zg[i][gy] - vogal(x) + 0.02; const ob = [[XP, 1.12], [XC, 2.78]].some(([c, r]) => Math.abs(x - c) < r); if (ob) { if (L[L.length - 1].length) L.push([]); } else if (i % 2 === 0 || i === gx) L[L.length - 1].push([x, 0.05, z]); } return L.filter((l) => l.length > 3).map((l) => cev(l, () => 0.075, l.length * 2, hi ? 6 : 4)); })());
  const elMat = mat(EL, { roughness: 0.45 }), elm = mreza(PA, zdruzi(elG[0]), elMat), elmS = mreza(PA, zdruzi(elG[1]), elMat, PA.cela);

  // ---------- pigmentni epitelij: spodnji (vršni) del celic z melanosomi, fagosomom in mikrovili okoli zunanjih členkov ----------
  const PV = 20.6, PZ = 1.5, PY = 17.35; // odrezan vrh, sprednji rob, vršna ploskev
  const konice = [[XP, 0], ...sosedi];
  const meja = (z) => 2.2 + 0.35 * Math.sin(z * 0.8); // meja med sosednjima celicama
  const peY = (x, z) => { let y = PY + 0.12 * sum(x * 0.45, z * 0.45, 2) - 0.1 + 0.3 * Math.exp(-(((x - meja(z)) / 0.35) ** 2)); for (const [a, b] of konice) y = Math.max(y, PY + 0.32 * Math.exp(-(((x - a) ** 2 + (z - b) ** 2) / 1.1))); return y; };
  const peSp = (x, y) => PZ - 0.28 * Math.exp(-(((x - meja(PZ)) / 0.16) ** 2)) - 0.45 * gladko(17.9, 17.2, y) - vogal(x) + 0.05 * sum(x * 1.3, y * 1.3, 4);
  const npx = hi ? 84 : 26, npz = hi ? 36 : 13;
  const zR = (x, v) => mesaj(peSp(x, 17.2), ZB, v);
  const peG = [
    ploskev(npz, npx, (u, v, P) => { const x = mesaj(-W, W, v), z = zR(x, u); P.set(x, peY(x, z), z); }),
    ploskev(npx, 8, (u, v, P) => { const x = mesaj(-W, W, u), y0 = peY(x, zR(x, 0)), y = mesaj(y0, PV, v); P.set(x, y, v === 0 ? zR(x, 0) : peSp(x, y)); }),
    ploskev(npx, 4, (u, v, P) => { const x = mesaj(-W, W, u); P.set(x, PV, mesaj(peSp(x, PV), ZB, v)); }),
    ploskev(npx, 3, (u, v, P) => { const x = mesaj(W, -W, u); P.set(x, mesaj(peY(x, ZB), PV, v), ZB); }),
    ...[-1, 1].map((s) => ploskev(npz, 8, (u, v, P) => { const t = s < 0 ? 1 - u : u, z0 = zR(s * W, t), y = mesaj(peY(s * W, z0), PV, v); P.set(s * W, y, mesaj(v === 0 ? z0 : peSp(s * W, y), ZB, t)); })),
  ];
  const PE = "#8a5a44", peMat = mat(PE, { roughness: 0.6 }), pe = mreza(PA, zdruzi(peG), peMat);
  // melanosomi: podolgovata temna zrnca, 1–2 µm; prerezani na sprednji in zgornji ploskvi, da se vidijo
  const melL = [], FAG = { x: -5.2, y: 19.0, z: PZ - 0.35, r: 0.95 };
  for (let i = 0, p = 0; i < (hi ? 120 : 50) && p < 4000; p++) {
    const kje = rnd(), r = 0.22 + 0.1 * rnd(), l = r * (1.6 + 1.4 * rnd());
    let x = (2 * rnd() - 1) * (W - 0.9), y = mesaj(17.95, PV - 0.15, Math.sqrt(rnd())), z;
    if (kje < 0.55) z = peSp(x, y) - 0.02; else if (kje < 0.85) { y = PV - 0.03; z = mesaj(ZB + 0.6, PZ - 0.8, rnd()); } else { z = mesaj(ZB + 0.8, PZ - 0.9, rnd()); x = Math.sign(x) * (W - 0.02); }
    if (Math.hypot(x - FAG.x, y - FAG.y, z - FAG.z) < FAG.r + l || Math.abs(x - meja(z)) < 0.35 + r || (Math.abs(x) > W - 1 && kje < 0.55)) continue;
    if (melL.some((m) => m.p.distanceTo(v3(x, y, z)) < (m.l + l) * 0.8)) continue;
    melL.push({ p: v3(x, y, z), l, s: v3(r, l, r), q: new THREE.Quaternion().setFromEuler(new THREE.Euler(kje < 0.55 ? 0 : 1.2, 0, (rnd() - 0.5) * 2)) }); i++;
  }
  const mel = primerki(PA, new THREE.SphereGeometry(1, hi ? 10 : 6, hi ? 8 : 4), mat("#2a1712", { roughness: 0.35 }), melL);
  // fagosom: odvržena konica paličice (kupček diskov) v celici pigmentnega epitelija
  const fagG = [new THREE.SphereGeometry(FAG.r, hi ? 22 : 12, hi ? 14 : 8).scale(1, 0.8, 0.45)];
  for (let i = -3; i <= 3; i++) { const w = Math.sqrt(1 - (i / 4.3) ** 2) * 0.8; fagG.push(new THREE.CylinderGeometry(w, w, 0.11, hi ? 20 : 10).scale(1, 1, 0.45).translate(0, i * 0.19, 0.12)); }
  const fag = mreza(PA, zdruzi(fagG.map((g) => g.rotateZ(0.35).translate(FAG.x, FAG.y, FAG.z)), ["#5b3a4c", ...Array(7).fill("#b98be6")]), mat(0xffffff, { vertexColors: true, roughness: 0.4 }));
  // mikrovili: objamejo konice paličic; do krajšega čepka segajo daljši izrastki
  const vilL = [[], []];
  const vili = (x, z, r, n, dol, spredaj) => { for (let i = 0; i < n; i++) {
    const a = ((i + 0.3 * rnd()) / n) * Math.PI * 2, rr = r + 0.16 + 0.08 * rnd(), X = x + rr * Math.cos(a), Z = z - rr * Math.sin(a), L = dol * (0.75 + 0.35 * rnd());
    if (Math.abs(X) > W - 0.2 || Z < ZB + 0.1 || konice.some(([c, d]) => Math.hypot(X - c, Z - d) < 1.09)) continue;
    const s = spredaj && Z > -0.1 ? 1 : 0;
    if (s && Z > PZ - 0.6) continue;
    vilL[s].push({ p: v3(X, peY(X, Z) + 0.1, Z), s: v3(0.055, -L, 0.055), q: new THREE.Quaternion().setFromAxisAngle(v3(0, 1, 0), rnd() * 6.28) });
  } };
  for (const [x, z] of sosedi) vili(x, z, 1, hi ? 11 : 6, 2.9);
  vili(XP, 0, 1, hi ? 14 : 8, 2.9, true);
  vili(XC, 0, 0.75, hi ? 16 : 8, 5.6, true); vili(...CEPEK2, 0.8, hi ? 14 : 6, 5.6);
  // negativno raztezanje obrne trikotnike: geometrija je zato obrnjena vnaprej
  const vilGeo = () => { const g = izr(hi ? 7 : 4, hi ? 5 : 3), ix = g.index.array; for (let i = 0; i < ix.length; i += 3) { const t = ix[i]; ix[i] = ix[i + 1]; ix[i + 1] = t; } return g; };
  const vilMat = mat("#c08a68", { roughness: 0.5 }), vil = primerki(PA, vilGeo(), vilMat, vilL[0]), vilS = primerki(PA, vilGeo(), vilMat, vilL[1], PA.cela);

  // ---------- zunanja členka od blizu: isti obrisi, diski in gube na pravem mestu, korak 0,125 µm (v resnici 0,032) ----------
  const KB = 0.125, XPB = -1.8, XCB = 1.25, YB = { is: -0.55, c0: 0, c1: 0.9, vrh: 3.35 };
  const QP = { R: 1.0, e: 0.6 }, QC = { R: 1.5, e: 0.97 };
  const vrhIS = (X, r) => [[r, YB.is], [r * 0.98, YB.is + 0.2], [r * 0.8, YB.is + 0.42], [r * 0.6, -0.06]].map(([a, b]) => [a, b]);
  const TpB = telo(vrhIS(XPB, 1.15), 14, () => XPB, 0.06, [[99, "notranji"]]), TcB = telo(vrhIS(XCB, 1.62), 14, () => XCB, 0.06, [[99, "notranji"]]);
  dodajCilij(TpB, XPB, QP.e, YB.c0, YB.c1, "notranji");
  const yDiskiB = zunanjiPalicice(TpB, XPB, QP, KB, YB.c1, YB.vrh, { guba: 0.016, stena: 0.03 }, true);
  dodajCilij(TcB, XCB, QC.e, YB.c0, YB.c1, "notranji");
  const rCepB = (y) => QC.R * (1 - 0.055 * (y - YB.c1)), NGB = Math.floor((YB.vrh - YB.c1) / KB);
  for (let i = 0; i < NGB; i++) { const a = YB.c1 + i * KB, R = rCepB(a); dodajGubo(TcB, XCB, R, 0.27 * R, a, a + 0.55 * KB, 0.016, "zcep", "gube"); }
  const TpBN = notranji(TpB), pokrovi = []; // spodnja ploskev odrezanih notranjih členkov in zgornja odrezane stene
  for (const T of [TpB, TcB]) { const o = T[0]; pokrovi.push(ploskev(1, nF, (u, v, P) => P.set(o.cx + u * o.r * Math.cos(v * Math.PI), o.y, -u * o.r * Math.sin(v * Math.PI))), ploskev(1, nF, (u, v, P) => P.set(o.cx + u * o.r * Math.cos((1 - v) * Math.PI), o.y, -u * o.r * Math.sin((1 - v) * Math.PI)))); } // [zgornja, spodnja stran] obeh celic
  const citB = membrana(PB, [TpB, TcB], { not: [pokrovi[0], pokrovi[2]], zun: { notranji: [pokrovi[1], pokrovi[3]] } });
  { // rob odrezane plazemske membrane paličice na vrhu
    const z = TpB[TpB.length - 1], n = TpBN[TpBN.length - 1], g = ploskev(1, nF, (u, v, P) => { const r = mesaj(z.r, n.r, u); P.set(z.cx + r * Math.cos(v * Math.PI), z.y, -r * Math.sin(v * Math.PI)); }, (u, v) => [v, u]);
    const ix = g.index.array; for (let i = 0; i < ix.length; i += 3) { const t = ix[i]; ix[i] = ix[i + 1]; ix[i + 1] = t; }
    g.computeVertexNormals(); mem.zpal.push(mreza(PB, g, crtaMat.zpal));
  }
  // diski z ozkimi zarezami (incizurami) po robu
  const HB = 0.27 * KB, RDB = QP.R - 0.03 - 0.045, INC = 9;
  const RdB = (f) => { let r = zajeda(f, RDB, 0.27); for (let i = 1; i < INC; i++) r -= 0.13 * Math.exp(-(((f - (i * 2 * Math.PI) / INC - 0.35 / INC) / 0.035) ** 2)); return r; };
  const legeB = []; for (let y = yDiskiB + 0.1; y < YB.vrh - HB * 0.4; y += KB) legeB.push({ p: v3(XPB, y, 0) });
  const diskiB = primerki(PB, vrecka(RdB, HB, hi ? 90 : 44), diskMat, legeB), diskiBR = primerki(PB, rezVrecke(RdB, HB), diskRezMat, legeB);
  const cilB = mreza(PB, zdruzi([
    cilij(PB, QP, XPB, 0, YB.c1, YB.vrh + 0.02, XPB + 0.72, YB.is + 0.02, 0.012, (y, t) => XPB + QP.e - 0.12 * t),
    cilij(PB, QC, XCB, 0, YB.c1, YB.vrh - 0.05, XCB + 0.74 * rCepB(YB.vrh), YB.is + 0.02, 0.012, (y, t) => XCB + QC.e - 0.15 * t),
  ]), cilMat);
  // vidni pigment v membranah diskov in gub (rodopsin v paličici, jodopsin v čepku): povečane kroglice ob prerezu in na zgornji ploskvi
  const opP = [], opC = [], ROP = 0.02;
  for (const { p } of legeB) for (const s of [-1, 1]) for (let x = -RdB(Math.PI) + 0.06; x < RdB(0) - 0.05; x += hi ? 0.075 : 0.15) opP.push([XPB + x + 0.02 * (rnd() - 0.5), p.y + s * HB, -0.015 - 0.02 * rnd()]);
  for (let i = 0; i < NGB; i++) { const a = YB.c1 + i * KB, R = rCepB(a); for (const y of [a, a + 0.55 * KB]) for (let x = -R + 0.07; x < R * 0.42; x += hi ? 0.075 : 0.15) opC.push([XCB + x + 0.02 * (rnd() - 0.5), y, -0.015 - 0.02 * rnd()]); }
  const naVrhu = (L, X, y, f, n) => { for (let i = 0, p = 0; i < n && p < n * 8; p++) { const a = rnd() * Math.PI, r = Math.sqrt(rnd()) * 1.6; if (r > f(a) - 0.05) continue; const t = [X + r * Math.cos(a), y, -r * Math.sin(a) - 0.02]; if (L.slice(-n).some((q) => Math.hypot(q[0] - t[0], q[2] - t[2]) < 0.055 && q[1] === t[1])) continue; L.push(t); i++; } };
  const yGubB = YB.c1 + (NGB - 1 + 0.55) * KB;
  naVrhu(opP, XPB, legeB[legeB.length - 1].p.y + HB, RdB, hi ? 210 : 60); naVrhu(opC, XCB, yGubB, () => rCepB(YB.vrh) - 0.03, hi ? 420 : 110);
  const opGeo = new THREE.IcosahedronGeometry(ROP, hi ? 1 : 0).scale(1, 1.25, 1), opMat = { p: mat("#ff4fa8", { roughness: 0.3 }), c: mat("#ff7a1f", { roughness: 0.3 }) };
  const opsP = primerki(PB, opGeo, opMat.p, opP.map((t) => ({ p: v3(...t) }))), opsC = primerki(PB, opGeo.clone(), opMat.c, opC.map((t) => ({ p: v3(...t) })));

  // ---------- kationski kanalčki (odpira jih cGMP): pri paličici le v plazemski membrani, pri čepku tudi v gubah ----------
  const kanMat = mat("#43e08a", { roughness: 0.3 }), kanGeo = (r) => { const g = new THREE.CylinderGeometry(r, r * 0.8, r * 3, hi ? 8 : 5); return g; };
  const vod = new THREE.Quaternion().setFromAxisAngle(v3(0, 0, 1), Math.PI / 2);
  const KAN = { A: [], B: [] };
  for (let i = 0; i < 9; i++) for (const s of [-1, 1]) KAN.A.push([XP + s * 0.965, 9.6 + i * 0.8 + (s > 0 ? 0.4 : 0)]);
  for (let i = 0; i < 5; i++) KAN.A.push([XC + rCep(8 + i * 0.99) - 0.02, 8 + i * 0.99]);
  for (let i = 0; i < 7; i++) for (const s of [-1, 1]) KAN.B.push([XPB + s * 0.985, 1.55 + i * 0.26 + (s > 0 ? 0.1 : 0)]);
  for (let i = 0; i < 8; i++) KAN.B.push([XCB + rCepB(1.1 + i * 0.29) - 0.015, 1.1 + i * 0.29]);
  const kanA = primerki(PA, kanGeo(0.075), kanMat, KAN.A.map(([x, y]) => ({ p: v3(x, y, -0.02), q: vod }))), kanB = primerki(PB, kanGeo(0.03), kanMat, KAN.B.map(([x, y]) => ({ p: v3(x, y, -0.01), q: vod })));

  // ---------- tok v temi (natrijevi ioni), glutamat in svetloba ----------
  // V temi: Na⁺ (in nekaj Ca²⁺) vstopa skozi odprte kanalčke zunanjega členka, teče skozi cilij v notranji členek in ga tam
  // črpalke spet izčrpajo. Na svetlobi so kanalčki zaprti: ioni ostanejo zunaj.
  const zanka = (T) => new THREE.CatmullRomCurve3(T.map((t) => v3(t[0], t[1], t[2] ?? 0.12)), true);
  const zanke = { A: [], B: [] };
  for (const [x, s] of [[XP, -1], [XP, 1], [XC, 1]]) {
    const q = x === XP ? ZC.p : ZC.c, R = (y) => (x === XP ? 1 : rCep(y)), rN = x === XP ? 1.2 : 2.95;
    for (const y of x === XP ? [KAN.A[2][1], KAN.A[8][1], KAN.A[14][1]].map((a) => a + (s > 0 ? 0.4 : 0)) : [9, 11]) {
      const xo = x + s * (R(y) + 0.75), c = x + q.e;
      zanke.A.push(zanka([[xo, y + 0.05], [x + s * R(y), y], [x + s * (R(y) - 0.2), y - 0.5], [x + s * (R(q.y1 + 1) - 0.2), q.y1 + 0.8], [c, q.y1 + 0.1], [c, q.y0 - 0.1], [x + s * 0.55 * rN, q.y0 - 1.3], [x + s * (rN + 0.05), q.y0 - 2.3], [x + s * (rN + 0.6), q.y0 - 1.4], [x + s * (Math.max(1.3, R(y)) + 0.75), q.y1 + 0.6]]));
    }
  }
  for (const [x, q, s, L] of [[XPB, QP, -1, [KAN.B[2][1], KAN.B[8][1]]], [XPB, QP, 1, [KAN.B[5][1]]], [XCB, QC, 1, [KAN.B[15][1], KAN.B[19][1]]]]) for (const y of L) {
    const R = x === XPB ? 1 : rCepB(y), c = x + q.e, xo = x + s * (R + 0.3);
    zanke.B.push(zanka([[xo, y], [x + s * R, y, 0.05], [x + s * (R - 0.09), y - 0.12, 0.05], [x + s * (R - 0.09), YB.c1 + 0.3, 0.05], [c, YB.c1, 0.17], [c, 0, 0.17], [x + s * 0.5, -0.3, 0.05], [x + s * (q.R + 0.12), -0.35, 0.05], [xo + s * 0.12, 0.3], [xo + s * 0.05, YB.c1 + 0.2]]));
  }
  const NI = 9; // ionov na zanko
  const ionTocke = (Z, t, svetlo, S) => Z.flatMap((k, j) => Array.from({ length: NI }, (_, i) => {
    let u = (i / NI + t + j * 0.037) % 1;
    if (svetlo) u = (0.955 + (i / NI) * 0.05) % 1; // zaprti kanalčki: vsi čakajo zunaj, ob membrani
    const p = k.getPointAt(u); if (svetlo) { p.x += (V.hash(i, j, 1) - 0.5) * S; p.y += (V.hash(i, j, 2) - 0.5) * 4 * S; }
    return p;
  }));
  function pikeU(p, T, barva, r, kam = p.g) { const m = V.pike(T.map((t) => vP(p, t.x, t.y, t.z)), barva, r, 0.2, { lovi: true, prag: r * 0.5 }); m.frustumCulled = false; kam.add(m); return m; }
  const ioniA = pikeU(PA, ionTocke(zanke.A, 0, false, 0.4), "#b8ff5a", 0.02), ioniB = pikeU(PB, ionTocke(zanke.B, 0, false, 0.15), "#b8ff5a", 0.03);
  const gluZ = GLU.filter((g) => !g.s), gluT = pikeU(PA, gluZ, "#fff4fb", 0.011), gluS = pikeU(PA, GLU.filter((g) => !g.s && g.i % 9 === 0), "#fff4fb", 0.011);
  // fotoni: od spodaj navzgor do zunanjih členkov
  const FA = [[XP, -19.2, 13], [XP + 0.35, -19.2, 15.5], [XC, -19.2, 10], [XC + 0.5, -19.2, 11.5]], FB = [[XPB - 0.35, -1.4, 2.4], [XPB + 0.1, -1.4, 3.0], [XCB - 0.6, -1.4, 2.2], [XCB, -1.4, 2.9]], NFO = 6;
  const fotTocke = (F, t, z) => F.flatMap(([x, a, b], j) => Array.from({ length: NFO }, (_, i) => v3(x, mesaj(a, b, ((i + j * 0.4) / NFO + t) % 1), z)));
  const fotTex = (() => { const S = 32, d = new Uint8Array(S * S * 4); for (let j = 0; j < S; j++) for (let i = 0; i < S; i++) { const a = Math.max(0, 1 - Math.hypot(i - 15.5, j - 15.5) / 15.5) ** 1.3 * 400, k = (j * S + i) * 4; d[k] = d[k + 1] = d[k + 2] = 255; d[k + 3] = Math.min(255, a); } const t = new THREE.DataTexture(d, S, S, THREE.RGBAFormat); t.needsUpdate = true; odpad.push(t); return t; })();
  const fotMat = new THREE.PointsMaterial({ color: 0xfff1b0, size: 0.1, map: fotTex, transparent: true, depthWrite: false, sizeAttenuation: true });
  odpad.push(fotMat);
  const fotoni = (p, F, z) => { const g = new THREE.BufferGeometry().setFromPoints(fotTocke(F, 0, z).map((t) => t.applyMatrix4(p.m))), m = new THREE.Points(g, fotMat); m.raycast = () => {}; m.frustumCulled = false; m.renderOrder = 3; p.g.add(m); return m; };
  const fotA = fotoni(PA, FA, 0.5), fotB = fotoni(PB, FB, 0.25);
  // snop svetlobe (prosojen valj, ki proti vrhu ugaša) in napis pod njim
  const snopMat = new THREE.MeshBasicMaterial({ color: 0xffffff, vertexColors: true, transparent: true, depthWrite: false });
  odpad.push(snopMat);
  function snop(p, x, y0, y1, r, z) {
    const g = new THREE.CylinderGeometry(r, r, y1 - y0, hi ? 18 : 10, 12, true).translate(x, (y0 + y1) / 2, z), a = g.attributes.position, c = [];
    for (let i = 0; i < a.count; i++) { const t = (a.getY(i) - y0) / (y1 - y0), k = 0.34 * Math.min(1, t * 6) * (1 - 0.6 * t); c.push(1, 0.8, 0.38, k); }
    g.setAttribute("color", new THREE.Float32BufferAttribute(c, 4));
    const m = mreza(p, g, snopMat); m.raycast = () => {}; m.renderOrder = 2; return m;
  }
  const svetla = [fotA, fotB, snop(PA, XP + 0.1, -19.2, 15.5, 0.42, 0.5), snop(PA, XC + 0.2, -19.2, 11.5, 0.6, 0.5), snop(PB, XPB - 0.1, -1.3, 3, 0.28, 0.25), snop(PB, XCB - 0.3, -1.3, 2.9, 0.4, 0.25)];
  if (typeof document !== "undefined") { // napis (samo v brskalniku)
    const pl = document.createElement("canvas"); pl.width = 320; pl.height = 128;
    const k = pl.getContext("2d");
    if (k) {
      k.font = "600 46px system-ui, sans-serif"; k.textBaseline = "middle"; k.fillStyle = "#ffe9a8"; k.fillText("↑ svetloba", 6, 64);
      const t = new THREE.CanvasTexture(pl), sm = new THREE.SpriteMaterial({ map: t, transparent: true, depthWrite: false }); t.colorSpace = THREE.SRGBColorSpace; odpad.push(t, sm);
      for (const [p, x, y] of [[PA, XC + 1.1, -19.1], [PB, XCB + 0.35, -1.15]]) { const n = new THREE.Sprite(sm); n.scale.set(0.35, 0.14, 1); n.center.set(0, 0.5); n.position.copy(vP(p, x, y, 0.3)); n.raycast = () => {}; p.g.add(n); svetla.push(n); }
    }
  }
  const premakni = (m, p, T) => { const a = m.geometry.attributes.position, v = v3(0, 0, 0); T.forEach((t, i) => { v.copy(t).applyMatrix4(p.m); a.setXYZ(i, v.x, v.y, v.z); }); a.needsUpdate = true; };

  // ---------- deli ----------
  const vsi = [];
  // tocke: A = na celi čutnici, B = od blizu (µm); v seznamu so samo deli, ki se v trenutnem pogledu vidijo
  function del(id, ime, opis, barva, meshes, A, Bt, o = {}) {
    const zaokrozi = (p, t) => t && vP(p, ...t).toArray().map((x) => Math.round(x * 1000) / 1000);
    meshes.forEach((m) => { m.userData.del = id; });
    vsi.push({ id, ime, opis, barva, meshes, tocka: zaokrozi(PA, A) || zaokrozi(PB, Bt), tA: zaokrozi(PA, A), tB: zaokrozi(PB, Bt), ...o });
  }
  del("zunanji-clenek-palicice", "Zunanji členek paličice", "Dolg valjast vrh paličice, obdan s plazemsko membrano; v njem je kup diskov z vidnim pigmentom. Konica se dotika pigmentnega epitelija.", OVOJ.zpal, mem.zpal, [XP - 0.98, 13, 0], [XPB - 0.985, 2, 0]);
  del("diski-rodopsin", "Diski z rodopsinom", "Ploščati membranski mešički, ki prosto ležijo v paličici in niso povezani z njeno membrano. Rodopsin v njih zazna že zelo šibko svetlobo, barv pa ne loči.", "#a64fe0", [diski, diskiR, diskiB, diskiBR], [XP - 0.3, diskiY[10], 0], [XPB - 0.3, legeB[8].p.y, 0]);
  del("zunanji-clenek-cepka", "Zunanji členek čepka", "Stožčast vrh čepka; na obrobju mrežnice je precej krajši od zunanjega členka paličice.", OVOJ.zcep, mem.zcep, [XC - rCep(9.5), Tc.find((o) => o.k === "zcep" && o.y > 9.4 && o.cx === XC).y, 0], [XCB - rCepB(YB.c1 + 8 * KB), YB.c1 + 8.275 * KB, 0]);
  del("gube-jodopsin", "Membranske gube z jodopsinom", "V čepku so diski gube celične membrane, zato so njihove reže odprte navzven (pri sesalcih le ob ozkem delu roba). Pigment jodopsin je v treh različicah (za modro, zeleno in rdečo svetlobo), v vsakem čepku ena.", "#f2b12e", mem.gube, [XC - 0.2, ZC.c.y1 + 6 * KP, 0], [XCB - rCepB(YB.c1 + 6 * KB) + 0.058, YB.c1 + 6 * KB, 0]);
  del("vidni-pigment", "Vidni pigment v membrani", "Beljakovina opsin z vezanim retinalom (iz vitamina A): v paličici rodopsin, v čepku jodopsin. Ko retinal prestreže svetlobo, spremeni obliko in sproži odziv celice. Kroglice so močno povečane.", "#ff4fa8", [opsP, opsC], null, opP[Math.round(opP.length * 0.3)]);
  del("cilij", "Povezovalni cilij", "Tanek most med členkoma iz devetih dvojčkov mikrotubulov brez osrednjega para (9 + 0). Po njem potujejo beljakovine za nove diske. Izrašča iz bazalnega telesca, korenina ga sidra v celico.", CIL, [cilA, cilB, ...mem.cilij], [XP + ZC.p.e, (ZC.p.y0 + ZC.p.y1) / 2, -0.08], [XPB + QP.e, 0.45, -0.08]);
  del("kationski-kanalcki", "Ionski kanalčki", "Beljakovine v membrani zunanjega členka. V temi jih snov cGMP drži odprte, zato vanj tečejo natrijevi ioni; na svetlobi se zaprejo.", "#43e08a", [kanA, kanB], [KAN.A[4][0], KAN.A[4][1], 0], [KAN.B[4][0], KAN.B[4][1], 0]);
  del("natrijevi-ioni", "Natrijevi ioni", "V temi ves čas vstopajo skozi odprte kanalčke in tečejo skozi cilij v notranji členek, kjer jih črpalke spet izčrpajo. Ta tok imenujemo tok v temi. Na svetlobi ostanejo zunaj.", "#b8ff5a", [ioniA, ioniB], [XP - 1.75, 9.6, 0.12], [XPB - 1.3, 1.6, 0.1]);
  del("notranji-clenek", "Notranji členek", "Presnovni del čutnice: zgoraj (elipsoid) so mitohondriji, spodaj (mioid) nastajajo in zorijo beljakovine za zunanji členek.", OVOJ.notranji, mem.notranji, [vY(Tc, 2.4).cx + vY(Tc, 2.4).r, 2.4, 0], [XCB + 1.6, YB.is + 0.1, 0], { ovoj: false });
  del("mitohondriji", "Mitohondriji", "Dolgi in gosto zloženi v zgornjem delu notranjega členka (elipsoid); čutnica porabi veliko energije (ATP). V čepku jih je več. V prerezu se vidijo kriste.", B.mitohondrij, mitM, (() => { const m = mitRezani.find((q) => q.x > XC - 0.5 && q.y > 3.8); return [m.x, m.y, 0]; })(), null);
  del("zrnati-er", "Zrnati endoplazemski retikulum", "Ploščate cisterne z ribosomi v spodnjem delu notranjega členka (mioid); tu nastaja opsin za nove diske.", B.ger, [er, erPr, rib], [ER[2][0], ER[2][1], 0], null);
  del("golgi", "Golgijev aparat", "Skladovnica cistern, ki dodela beljakovine in jih v mešičkih pošlje proti ciliju in zunanjemu členku.", B.golgi, [golgi, golgiR], [GOLGI[0][0], GOLGI[0][1], 0], null);
  del("zunanja-mejna-membrana", "Zunanja mejna membrana", "Ni prava membrana, temveč vrsta tesnih stikov med čutnicami in Müllerjevimi celicami. Loči členka od celičnih teles z jedri.", EL, [elm, elmS], [XC - 2.64, 0.06, -0.72], null, { ovoj: false });
  del("mullerjeve-celice", "Müllerjeve celice", "Oporne celice (glija), ki zapolnijo ves prostor med telesi čutnic, jih hranijo in držijo skupaj. Med notranje členke štrlijo njihovi drobni mikrovili.", MUL, [glia3, mvM], [0, -3, glia(0, -3)], null, { ovoj: false });
  del("celicno-telo", "Celično telo in akson", "Del celice z jedrom; tanko vlakno (akson) ga povezuje s sinaptičnim končičem. V resnici je vlakno precej daljše.", OVOJ.telo, mem.telo, [XC - vY(Tc, -5).r, -5, 0], null, { ovoj: false });
  del("jedro", "Jedro", "Jedro čutnice z dvojno ovojnico in porami. Jedra čepkov ležijo tik pod zunanjo mejno membrano, manjša in temnejša jedra paličic v več vrstah pod njimi.", B.jedro, [jedro, jedroR, pore], [JEDRI[1].x - JEDRI[1].r + 0.08, JEDRI[1].y, 0], null);
  del("nukleoplazma", "Nukleoplazma", "Notranjost jedra, v kateri je DNK.", "#a565f0", [nuk], (() => { const j = JEDRI[1], a = 1.95, y = -5.5, k = Math.sqrt(1 - ((y - j.y) / (j.h - DJ)) ** 2 - (a / (j.r - DJ)) ** 2); return [j.x - a, y, -(j.r - DJ) * k]; })(), null);
  del("kromatin", "Kromatin", "DNK z beljakovinami. Paličica ima veliko gostega kromatina, čepek manj, zato je njegovo jedro svetlejše.", B.kromatin, [krom], (() => { const k = KROM.slice(0, JEDRI[0].n).reduce((a, b) => (b[2] + b[3] > a[2] + a[3] ? b : a)); return [k[0], k[1], k[2] + k[3] * 0.9]; })(), null);
  del("jedrce", "Jedrce", "Gosto telesce v jedru čepka, kjer nastajajo ribosomi.", B.jedrce, [jedrce], [JCE.x, JCE.y, JCE.z + JCE.r], null);
  del("citoskelet", "Mikrotubuli v vlaknu", "Tanke cevke citoskeleta; po njih motorne beljakovine prenašajo mešičke in beljakovine do končiča.", B.citoskelet, [mikrotubuli], [XC + 0.36, -11, -0.1], null);
  del("sinapticni-koncic", "Sinaptični končič", "Odda signal naslednjim živčnim celicam. Paličica ima majhen okrogel končič z eno vdrtino, čepek širok in ploščat končič z več deset vdrtinami.", OVOJ.koncic, mem.koncic, [XC + vY(Tc, -15.7).r, -15.7, 0], null);
  del("sinapticni-mesicki", "Sinaptični mešički", "Mešički z živčnim prenašalcem glutamatom. V temi jih čutnica sprošča največ, na svetlobi manj.", B.mesicki, [mes], mesT[0][0], null);
  del("sinapticni-trak", "Sinaptični trakovi", "Ploščice, ob katerih so privezani mešički; oskrbujejo membrano z njimi, zato lahko čutnica v temi sprošča glutamat hitro in ves čas.", "#ff6b2e", [trak], [TRAK[0].x, TRAK[0].y0 + TRAK[0].h * 0.8, 0], null);
  del("glutamat", "Glutamat", "Živčni prenašalec v špranji med končičem in izrastki sosednjih celic. V temi ga je veliko, na svetlobi malo; prav to zmanjšanje je sporočilo, da je celica zaznala svetlobo.", "#fff4fb", [gluT, gluS], [gluZ[0].x, gluZ[0].y, gluZ[0].z], null);
  del("dendriti", "Izrastki sosednjih celic", "V vdrtine končiča segajo izrastki horizontalnih celic (zeleni, ob straneh) in dendriti bipolarnih celic (rumeni, v sredini); zaznajo glutamat iz čutnice.", "#9ed85a", [dend, dendS], [XC + 0.32, -18.8, -0.15], null);
  del("citoplazma", "Citoplazma", "Notranjost celice, v kateri so organeli in v kateri se širi signal.", "#3d3180", [citA, citB], [XC, -14.6, -rC(-14.6).r], [XPB, YB.is + 0.2, -vY(TpBN, YB.is + 0.2).r]);
  del("pigmentni-epitelij", "Pigmentni epitelij", "Spodnji del celic, ki pokrivajo čutnice. Njihovi mikrovili objemajo zunanje členke, temna zrnca z melaninom vpijejo odvečno svetlobo.", PE, [pe, mel, vil, vilS], [0.3, 19.6, peSp(0.3, 19.6)], null, { ovoj: false });
  del("fagosom", "Fagosom z odvrženimi diski", "Paličica na dnu ves čas dodaja nove diske, stara konica pa se odlomi. Celica pigmentnega epitelija jo »poje« in razgradi; ves kup diskov se zamenja v približno desetih dneh.", "#b98be6", [fag], [FAG.x, FAG.y, FAG.z + 0.46], null);
  del("sosednje-cutnice", "Sosednje čutnice", "Zunaj rumene pege stoji okoli vsakega čepka več paličic. Tu so narisane poenostavljeno in jih je manj kot v resnici.", ZPAL, [sosede], [-6.2, 12, -0.7], null, { ovoj: false });

  // ---------- nadzor ----------
  let prikaz = "prerez", svetlo = false;
  const vidna = (m) => { for (let x = m; x; x = x.parent) if (!x.visible) return false; return true; };
  function osvezi() {
    const bl = prikaz === "povecava";
    PA.g.visible = !bl; PB.g.visible = bl;
    PA.rez.visible = prikaz === "prerez"; PA.cela.visible = prikaz === "cela";
    for (const m of svetla) m.visible = svetlo;
    gluT.visible = !svetlo; gluS.visible = svetlo;
    if (svetlo) { premakni(ioniA, PA, ionTocke(zanke.A, 0, true, 0.4)); premakni(ioniB, PB, ionTocke(zanke.B, 0, true, 0.15)); }
    gibi(cas);
    for (const d of vsi) d.tocka = d.id === "natrijevi-ioni" ? [...(bl ? ioniB : ioniA).geometry.attributes.position.array.slice(0, 3)] : (bl && d.tB) || d.tA || d.tB;
  }
  let cas = 0;
  function gibi(t) {
    if (svetlo) { premakni(fotA, PA, fotTocke(FA, t * 0.22, 0.5)); premakni(fotB, PB, fotTocke(FB, t * 0.22, 0.25)); return; }
    premakni(ioniA, PA, ionTocke(zanke.A, t * 0.05, false, 0)); premakni(ioniB, PB, ionTocke(zanke.B, t * 0.05, false, 0));
    premakni(gluT, PA, gluZ.map((g, i) => v3(g.x + 0.05 * Math.sin(t * 1.3 + i), g.y + 0.06 * Math.sin(t * 1.7 + i * 2.1), g.z)));
  }
  const nadzor = [
    { tip: "izbira", id: "prikaz", oznaka: "Prikaz", moznosti: [["prerez", "Prerez"], ["cela", "Celi celici"], ["povecava", "Zunanja členka od blizu"]], vrednost: "prerez", ob: (v) => { prikaz = v; osvezi(); } },
    { tip: "izbira", id: "osvetlitev", oznaka: "Osvetlitev", moznosti: [["tema", "Tema"], ["svetloba", "Svetloba"]], vrednost: "tema", ob: (v) => { svetlo = v === "svetloba"; osvezi(); } },
    { tip: "izpis", id: "napetost", oznaka: "Membranski potencial", vrednost: () => (svetlo ? "do približno −70 mV (hiperpolarizacija)" : "približno −40 mV") },
    { tip: "izpis", id: "glutamat-izpis", oznaka: "Sproščanje glutamata", vrednost: () => (svetlo ? "malo" : "veliko, ves čas") },
  ];
  for (const n of nadzor) if (n.tip === "izbira") { const z = ctx.zacetek?.[n.id]; if (n.moznosti.some(([v]) => v === z)) n.vrednost = z; }
  prikaz = nadzor[0].vrednost; svetlo = nadzor[1].vrednost === "svetloba";

  // ---------- videz ----------
  V.poliraj(group, vsi, {
    citoplazma: { tex: "fino", rf: 170, k: 1, b: 0.24, lisa: 0.2, f: 14 },
    "diski-rodopsin": { tex: "zrna", rf: 420, k: 0.5, b: 0.2 }, "gube-jodopsin": { tex: "zrna", rf: 420, k: 0.5, b: 0.2 },
    mitohondriji: { tex: "gube", rf: 420, k: 0.8 }, "zrnati-er": { tex: "fino", rf: 300, k: 0.6 }, golgi: { tex: "fino", rf: 300, k: 0.5 },
    jedro: { tex: "zrna", rf: 200, k: 1, lisa: 0.1, f: 22 }, nukleoplazma: { tex: "fino", rf: 240, k: 0.9, b: 0.2, lisa: 0.15, f: 24 },
    kromatin: { tex: "gube", rf: 300, k: 0.7 }, jedrce: { tex: "gube", rf: 320, k: 1.1 },
    "sinapticni-mesicki": { tex: null }, "sinapticni-trak": { tex: "fino", rf: 500, k: 0.5 }, dendriti: { tex: "fino", rf: 300, k: 0.8, b: 0.2 },
    "mullerjeve-celice": { tex: "fino", rf: 70, k: 1, b: 0.12, lisa: 0.3, f: 7, ton: 0.3, cc: 0.2, ccr: 0.4, rough: 0.6 }, "sosednje-cutnice": { tex: "fino", rf: 120, k: 0.7, b: 0.18, lisa: 0.12, f: 10 },
    "pigmentni-epitelij": { tex: "zrna", rf: 130, k: 1, b: 0.3, lisa: 0.25, f: 10, cc: 0.25, ccr: 0.4, rough: 0.6 }, "vidni-pigment": { tex: null }, "kationski-kanalcki": { tex: null }, fagosom: { tex: null },
  });
  // stikalo »Barve kot v učbeniku« (po poliranju, da shrani končne barve)
  nadzor.push(V.barveUcbenika(vsi, {
    "zunanji-clenek-palicice": "#c79be0", "diski-rodopsin": "#8e44ad", "zunanji-clenek-cepka": "#f3d27a", "gube-jodopsin": "#e0a020",
    cilij: "#28b8dc", "notranji-clenek": "#e8809a", "celicno-telo": "#f09cb0", "sinapticni-koncic": "#f6b0c0",
    "sinapticni-mesicki": "#f8de72", "sinapticni-trak": "#d0402f", dendriti: "#7cc464", "mullerjeve-celice": "#8a5272", "pigmentni-epitelij": "#7a4a34", "sosednje-cutnice": "#cdb4e0",
  }));
  osvezi();

  group.userData.preizkus = { PA, PB, Tp, Tc, TpN, TcN, TpBN, ZC, KP, NG, DNO, dno, VDRT, TRAK, JEDRI, KROM, JCE, mito, ER, GOLGI, mesT, RV, GLU, diskiY, RD, HD, Rdisk, legeB, HB, RdB, KB, NGB, sosedi, CEPEK2, SPREDAJ, TELZ, KONZ, RS, zS, konice, peY, glia, opP, opC, KAN, zanke, XP, XC, XPB, XCB, rCep, rCepB, ioniA, ioniB, gluT, gluS, FA, FB, mrezi: { diski, diskiB, er, golgi, rib, krom, jedrce, trak, mes, mitM, dend, cilA, cilB, sosede, glia3, pe, mtG } };
  return {
    group,
    get deli() { return vsi.filter((d) => d.meshes.some(vidna)); },
    nadzor,
    oder: "celica",
    pogled: () => (prikaz === "povecava" ? [-0.2, 0.42, 0.9] : [-0.3, 0.12, 0.95]),
    // pokončen oder (telefon): prostor na vrhu, da pigmentni epitelij ni pod gumbi
    okvir: ({ pokoncno } = {}) => (prikaz === "povecava" ? { sredisce: [0, 0, 0], polmer: 0.92 } : pokoncno ? { sredisce: [0, 0.12, 0], polmer: 1.02 } : { sredisce: [0, 0, 0], polmer: 0.97 }),
    get merilo() { return prikaz === "povecava" ? { m: 7e-6, oznaka: "7 µm" } : info.merilo; },
    korak(t) { if (!gib) return false; cas = t; gibi(t); },
    dispose() {
      group.traverse((x) => { x.geometry?.dispose(); if (x.isInstancedMesh) x.dispose(); });
      odpad.forEach((m) => m.dispose());
    },
  };
}
