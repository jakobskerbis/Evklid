// Modeli 3D ikon sloga Čist (videz »Globina«, j 30. 12. 2026). Teče v brskalniku; slike naredi ikone-3d.cjs.
// Ime ikone = ime v public/icons.js (Lucide): public/globina.css zamenja črtno ikono s sliko istega imena.
// Pravila: ista paleta barv, en predmet na ikono, brez besedila, čitljivo pri 44 px.
import * as T from "three";
import { RoomEnvironment } from "three/addons/environments/RoomEnvironment.js";
import { RoundedBoxGeometry as RB } from "three/addons/geometries/RoundedBoxGeometry.js";

const VEL = 1152; // izris, nato pomanjšanje po polovicah do končne mere (gladki robovi)
const r = new T.WebGLRenderer({ antialias: true, alpha: true, preserveDrawingBuffer: true });
r.setSize(VEL, VEL);
r.toneMapping = T.NoToneMapping;
r.shadowMap.enabled = true;
r.shadowMap.type = T.PCFSoftShadowMap;
const okolje = new T.PMREMGenerator(r).fromScene(new RoomEnvironment(), 0.04).texture;

const M = (c, o = {}) => new T.MeshPhysicalMaterial({ color: c, roughness: 0.38, metalness: 0, clearcoat: 0.5, clearcoatRoughness: 0.3, ...o });
const mo = M("#2353d1"), be = M("#f4f7ff"), zl = M("#f5a524"), te = M("#16307d"), ze = M("#1fa36a"), rd = M("#ef5b4c"), sv = M("#7ea2ff"), si = M("#cfd9f3");
const steklo = M("#9dbaff", { transparent: true, opacity: 0.5, roughness: 0.08, clearcoat: 1 });

const me = (g, m, x = 0, y = 0, z = 0, rx = 0, ry = 0, rz = 0) => {
  const o = new T.Mesh(g, m);
  o.position.set(x, y, z);
  o.rotation.set(rx, ry, rz);
  o.castShadow = o.receiveShadow = true;
  return o;
};
const sk = (...deli) => new T.Group().add(...deli);
/** Izvlečena ploskev z zaobljenim robom; oblika je seznam točk ali funkcija, ki nariše Shape. */
const ex = (oblika, d, b = 0.06, luknje = []) => {
  const s = new T.Shape();
  if (typeof oblika === "function") oblika(s);
  else {
    s.moveTo(...oblika[0]);
    oblika.slice(1).forEach((p) => s.lineTo(...p));
    s.closePath();
  }
  for (const l of luknje) {
    const h = new T.Path();
    l(h);
    s.holes.push(h);
  }
  const g = new T.ExtrudeGeometry(s, { depth: d, bevelEnabled: true, bevelSize: b, bevelThickness: b, bevelSegments: 5, curveSegments: 40 });
  g.translate(0, 0, -d / 2);
  return g;
};
const rr = (w, h, q, cx = 0, cy = 0) => (s) => {
  const x = cx - w / 2, y = cy - h / 2;
  s.moveTo(x + q, y);
  s.lineTo(x + w - q, y);
  s.quadraticCurveTo(x + w, y, x + w, y + q);
  s.lineTo(x + w, y + h - q);
  s.quadraticCurveTo(x + w, y + h, x + w - q, y + h);
  s.lineTo(x + q, y + h);
  s.quadraticCurveTo(x, y + h, x, y + h - q);
  s.lineTo(x, y + q);
  s.quadraticCurveTo(x, y, x + q, y);
};
const krog = (R, cx = 0, cy = 0) => (s) => s.absarc(cx, cy, R, 0, Math.PI * 2, false);
/** Kolut proti gledalcu. */
const cyl = (R, h, s = 64, R2 = R) => new T.CylinderGeometry(R, R2, h, s).rotateX(Math.PI / 2);
const kg = (R) => new T.SphereGeometry(R, 40, 32);
const box = (w, h, d, q = 0.06) => new RB(w, h, d, 5, Math.min(q, w / 2.01, h / 2.01, d / 2.01));
const cev = (tocke, R, zaprta = false) => new T.TubeGeometry(new T.CatmullRomCurve3(tocke.map((p) => new T.Vector3(p[0], p[1], p[2] || 0)), zaprta), 80, R, 20, zaprta);
/** Vrteno telo iz obrisa [polmer, višina]; gladka krivulja skozi točke, od spodaj navzgor (normale navzven). */
const vrt = (obris, gladko = true) => {
  const t = (obris[0][1] > obris.at(-1)[1] ? [...obris].reverse() : obris).map((p) => new T.Vector2(...p));
  const k = gladko ? new T.SplineCurve(t).getPoints(72) : t;
  return new T.LatheGeometry(k.map((p) => new T.Vector2(Math.max(0, p.x), p.y)), 72);
};
const zvezda = (R, n = 5, q = 0.46, a0 = Math.PI / 2) => Array.from({ length: n * 2 }, (_, i) => {
  const a = a0 + (i * Math.PI) / n, p = i % 2 ? R * q : R;
  return [p * Math.cos(a), p * Math.sin(a)];
});
const papir = (w = 1.7, h = 2.2, m = be) => me(ex(rr(w, h, 0.18), 0.12, 0.05), m);
const vrstica = (w, x, y, z, m = sv) => me(box(w, 0.13, 0.08, 0.05), m, x, y, z);
const kljukica = (v, m, x, y, z) => me(ex([[-0.5, 0.02], [-0.32, 0.2], [-0.12, 0], [0.34, 0.46], [0.52, 0.28], [-0.12, -0.36]].map((p) => p.map((n) => n * v)), 0.12, 0.04), m, x, y, z);
const koledar = (g, dodatek) => {
  g.add(me(ex(rr(2.05, 1.95, 0.26), 0.22, 0.06), be, 0, -0.1), me(ex(rr(2.05, 0.6, 0.24), 0.28, 0.06), mo, 0, 0.62, 0.02));
  for (const x of [-0.55, 0.55]) g.add(me(new T.CapsuleGeometry(0.1, 0.34, 8, 20), te, x, 0.98, 0.14));
  dodatek(g);
};
const mapa = (g) => {
  [-0.74, 0, 0.74].forEach((x, i) => g.add(me(ex(rr(0.72, 1.75, 0.06), 0.06, 0.03), i % 2 ? sv : i ? mo : ze, x, 0, 0, 0, i % 2 ? -0.45 : 0.45, 0)));
  g.add(me(vrt([[0, -0.75], [0.1, -0.55], [0.4, 0], [0.44, 0.2], [0.36, 0.42], [0.18, 0.54], [0, 0.57]]), rd, 0.28, 0.42, 0.5), me(kg(0.15), be, 0.28, 0.6, 0.86));
};
const oseba = (x, z, v, m) => {
  const g = sk(me(kg(0.46), m, 0, 0.62, 0), me(vrt([[0, -1.05], [0.82, -1.05], [0.9, -0.95], [0.86, -0.62], [0.62, -0.22], [0.3, -0.05], [0, 0]]), m));
  g.position.set(x, 0, z);
  g.scale.setScalar(v);
  return g;
};

export const IKONE = {
  compass(g) {
    g.add(me(new T.TorusGeometry(1.12, 0.2, 24, 80), mo), me(cyl(1.1, 0.18), be, 0, 0, -0.05));
    const n = sk(me(ex([[0, 0.86], [0.26, 0], [-0.26, 0]], 0.1, 0.03), rd, 0, 0, 0.2), me(ex([[0, -0.86], [0.26, 0], [-0.26, 0]], 0.1, 0.03), te, 0, 0, 0.2), me(kg(0.13), zl, 0, 0, 0.32));
    n.rotation.z = -0.6;
    g.add(n);
  },
  repeat(g) {
    const a = Math.PI * 0.78;
    for (const k of [0, 1]) {
      const m = k ? sv : mo;
      const h = sk(me(new T.TorusGeometry(0.95, 0.21, 24, 60, a), m), me(new T.ConeGeometry(0.46, 0.62, 40), m, 0.95 * Math.cos(a) - 0.12, 0.95 * Math.sin(a) - 0.2, 0, 0, 0, a), me(kg(0.21), m, 0.95, 0, 0));
      h.rotation.z = k * Math.PI + 0.15;
      g.add(h);
    }
  },
  "clipboard-check"(g) {
    g.add(me(ex(rr(1.75, 2.25, 0.22), 0.2, 0.05), mo), me(ex(rr(1.4, 1.8, 0.1), 0.06, 0.02), be, 0, -0.08, 0.2), me(box(0.8, 0.34, 0.3, 0.12), zl, 0, 1.12, 0.2));
    [0.42, -0.1, -0.62].forEach((y, i) => g.add(vrstica(0.62, 0.2, y, 0.29, i < 2 ? sv : si), me(cyl(0.14, 0.08, 32), i < 2 ? ze : si, -0.42, y, 0.29)));
  },
  "list-checks"(g) {
    g.add(papir(1.9, 2.1));
    [0.55, -0.05, -0.65].forEach((y, i) => g.add(vrstica(0.75, 0.32, y, 0.16), kljukica(0.5, i < 2 ? ze : si, -0.5, y, 0.16)));
  },
  layers(g) {
    [[te, -0.42, -0.32], [sv, 0, -0.08], [be, 0.4, 0.2]].forEach(([m, x, z], i) => g.add(me(ex(rr(1.35, 1.85, 0.2), 0.1, 0.05), m, x, (1 - i) * 0.08, z, 0, 0, 0.28 - 0.28 * i)));
    g.add(me(ex(zvezda(0.42), 0.06, 0.03), zl, 0.4, -0.05, 0.36, 0, 0, -0.28));
  },
  "gamepad-2"(g) {
    const ohisje = (s) => {
      s.moveTo(-0.7, 0.55);
      s.lineTo(0.7, 0.55);
      s.bezierCurveTo(1.35, 0.55, 1.45, -0.95, 1.05, -0.95);
      s.bezierCurveTo(0.75, -0.95, 0.65, -0.4, 0.4, -0.4);
      s.lineTo(-0.4, -0.4);
      s.bezierCurveTo(-0.65, -0.4, -0.75, -0.95, -1.05, -0.95);
      s.bezierCurveTo(-1.45, -0.95, -1.35, 0.55, -0.7, 0.55);
    };
    g.add(me(ex(ohisje, 0.42, 0.14), mo, 0, 0.15, 0), me(box(0.5, 0.16, 0.14, 0.05), be, -0.62, 0.28, 0.4), me(box(0.16, 0.5, 0.14, 0.05), be, -0.62, 0.28, 0.4), me(cyl(0.13, 0.16, 32), zl, 0.52, 0.2, 0.4), me(cyl(0.13, 0.16, 32), rd, 0.8, 0.42, 0.4));
  },
  "message-circle"(g) {
    oblacek(g);
    [-0.5, 0, 0.5].forEach((x, i) => g.add(me(kg(0.17), i === 2 ? zl : be, x, 0.08, 0.36)));
  },
  "message-square-heart"(g) {
    oblacek(g);
    g.add(me(ex(srce(1), 0.12, 0.08), rd, 0, 0.06, 0.4));
  },
  "book-open"(g) {
    for (const k of [-1, 1]) g.add(me(box(1.4, 2.0, 0.2, 0.09), mo, k * 0.66, 0, -0.1, 0, -k * 0.32, 0), me(box(1.12, 1.58, 0.2, 0.05), be, k * 0.56, 0.02, 0.08, 0, -k * 0.32, 0));
    for (const y of [0.42, 0.12, -0.18]) g.add(me(box(0.72, 0.09, 0.05, 0.02), sv, -0.56, y, 0.21, 0, 0.32, 0));
    g.add(me(box(0.2, 0.9, 0.05, 0.02), rd, 0.45, 0.4, 0.26, 0, -0.32, 0));
  },
  "notebook-pen"(g) {
    g.add(me(box(1.7, 2.1, 0.3, 0.12), mo, -0.12), me(box(1.5, 1.95, 0.1, 0.05), be, 0, 0, 0.18));
    for (const y of [0.7, 0.23, -0.24, -0.71]) g.add(me(new T.TorusGeometry(0.15, 0.05, 12, 28), te, -0.9, y, 0.08, 0, 1.2, 0));
    g.add(vrstica(0.8, 0.05, 0.5, 0.26), vrstica(0.55, -0.08, 0.2, 0.26));
    svincnik(g, 0.45, -0.3, 0.45, -0.55, 0.85);
  },
  zap(g) {
    g.add(me(ex([[0.25, 1.35], [-0.85, -0.12], [-0.1, -0.12], [-0.3, -1.35], [0.85, 0.25], [0.1, 0.25]], 0.34, 0.14), zl));
  },
  target(g) {
    [[1.2, mo], [0.88, be], [0.56, rd], [0.24, be]].forEach(([R, m], i) => g.add(me(cyl(R, 0.24), m, 0, 0, i * 0.09)));
    const p = sk(me(new T.CylinderGeometry(0.06, 0.06, 1.25, 20), zl, 0, 0.62), me(new T.ConeGeometry(0.1, 0.22, 20), te, 0, -0.06, 0, Math.PI));
    for (const k of [0, 1, 2]) p.add(me(box(0.36, 0.42, 0.04, 0.02), zl, 0, 1.2, 0, 0, (k * Math.PI) / 3, 0));
    p.position.set(0, 0, 0.42);
    p.rotation.set(0.75, 0, -0.7);
    g.add(p);
  },
  "graduation-cap"(g) {
    g.add(me(new T.CylinderGeometry(0.72, 0.78, 0.7, 48), te, 0, -0.38, 0), me(box(1.75, 0.16, 1.75, 0.06), mo, 0, 0.1, 0, 0, Math.PI / 4, 0), me(new T.CylinderGeometry(0.12, 0.12, 0.1, 24), zl, 0, 0.23, 0));
    g.add(me(cev([[0, 0.24, 0], [0.5, 0.24, 0.35], [0.82, 0.12, 0.6], [0.86, -0.5, 0.62]], 0.045), zl), me(vrt([[0, 0.1], [0.08, 0.08], [0.17, -0.38], [0, -0.38]]), zl, 0.86, -0.5, 0.62));
    g.rotation.x += 0.62;
    g.scale.setScalar(1.12);
  },
  "calendar-days"(g) {
    koledar(g, (h) => {
      for (const [i, y] of [0.02, -0.38, -0.78].entries()) for (const [j, x] of [-0.66, -0.22, 0.22, 0.66].entries()) h.add(me(box(0.26, 0.24, 0.08, 0.05), i === 1 && j === 2 ? rd : sv, x, y, 0.18));
    });
  },
  calendar(g) {
    koledar(g, (h) => h.add(kljukica(1.1, ze, 0, -0.38, 0.2)));
  },
  medal(g) {
    for (const k of [-1, 1]) g.add(me(box(0.52, 1.5, 0.1, 0.03), k < 0 ? mo : sv, k * 0.36, 0.72, -0.12 + k * 0.04, 0, 0, k * -0.38));
    g.add(me(cyl(0.82, 0.24), zl, 0, -0.45, 0.06), me(new T.TorusGeometry(0.78, 0.08, 16, 64), M("#ffc04d"), 0, -0.45, 0.18), me(ex(zvezda(0.42), 0.06, 0.03), be, 0, -0.47, 0.24));
  },
  trophy(g) {
    g.add(me(vrt([[0, -0.35], [0.3, -0.3], [0.62, 0.05], [0.76, 0.6], [0.8, 1.08], [0.72, 1.08], [0.66, 0.6], [0, 0.4]]), M("#f5a524", { side: T.DoubleSide })), me(vrt([[0, -0.72], [0.26, -0.7], [0.12, -0.5], [0.12, -0.3], [0, -0.3]]), zl));
    for (const k of [-1, 1]) g.add(me(cev([[k * 0.7, 0.85], [k * 1.12, 0.8], [k * 1.1, 0.35], [k * 0.55, 0.1]], 0.085), zl));
    g.add(me(box(1.05, 0.4, 0.8, 0.08), mo, 0, -0.92, 0), me(ex(zvezda(0.28), 0.06, 0.03), be, 0, 0.55, 0.76));
  },
  calculator(g) {
    g.add(me(box(1.7, 2.3, 0.42, 0.2), mo), me(box(1.32, 0.5, 0.12, 0.08), be, 0, 0.72, 0.22), me(box(0.5, 0.12, 0.06, 0.03), te, 0.32, 0.66, 0.3));
    for (const [i, y] of [0.14, -0.3, -0.74].entries()) for (const [j, x] of [-0.46, 0, 0.46].entries()) g.add(me(box(0.34, 0.31, 0.18, 0.08), j === 2 ? (i === 2 ? rd : zl) : be, x, y, 0.26));
  },
  "chart-column"(g) {
    g.add(me(box(2.3, 0.2, 0.75, 0.08), te, 0, -1, 0));
    [[-0.72, 0.8, sv], [0, 1.35, zl], [0.72, 1.9, mo]].forEach(([x, h, m]) => g.add(me(box(0.52, h, 0.52, 0.1), m, x, -0.9 + h / 2, 0)));
  },
  settings(g) {
    const n = 8, t = [];
    for (let i = 0; i < n; i++) for (const [d, R] of [[-0.3, 0.86], [-0.19, 1.2], [0.19, 1.2], [0.3, 0.86]]) {
      const a = ((i + d) / n) * Math.PI * 2;
      t.push([R * Math.cos(a), R * Math.sin(a)]);
    }
    g.add(me(ex(t, 0.36, 0.07, [krog(0.42)]), mo), me(new T.TorusGeometry(0.5, 0.1, 20, 60), sv, 0, 0, 0.22), me(cyl(0.3, 0.3), zl, 0, 0, 0));
  },
  newspaper(g) {
    g.add(me(box(1.6, 1.9, 0.12, 0.06), sv, 0.22, -0.12, -0.12, 0, 0, -0.1), papir(1.75, 2.1), me(box(1.3, 0.26, 0.08, 0.05), te, 0, 0.7, 0.14), me(box(0.6, 0.62, 0.08, 0.06), mo, -0.35, 0.12, 0.14), me(kg(0.13), zl, -0.24, 0.22, 0.2));
    for (const y of [0.34, 0.1, -0.12]) g.add(vrstica(0.52, 0.38, y, 0.14));
    for (const y of [-0.45, -0.7]) g.add(vrstica(1.28, 0, y, 0.14, si));
  },
  "scan-line"(g) {
    g.add(papir(1.35, 1.7));
    for (const y of [0.45, 0.16, -0.42]) g.add(vrstica(0.8, 0, y, 0.13));
    for (const kx of [-1, 1]) for (const ky of [-1, 1]) g.add(me(cev([[kx * 1.1, ky * 0.62], [kx * 1.1, ky * 1.02], [kx * 1.04, ky * 1.12], [kx * 0.94, ky * 1.18], [kx * 0.55, ky * 1.18]], 0.12), mo, 0, 0, 0.1), me(kg(0.12), mo, kx * 1.1, ky * 0.62, 0.1), me(kg(0.12), mo, kx * 0.55, ky * 1.18, 0.1));
    g.add(me(box(2.1, 0.14, 0.16, 0.06), rd, 0, -0.13, 0.32));
  },
  camera(g) {
    g.add(me(box(2.2, 1.5, 0.62, 0.22), mo, 0, -0.08), me(box(0.8, 0.36, 0.5, 0.12), mo, 0, 0.74, 0), me(cyl(0.58, 0.36), be, 0, -0.1, 0.36), me(cyl(0.44, 0.4), te, 0, -0.1, 0.4), me(kg(0.24), sv, 0, -0.1, 0.52), me(box(0.26, 0.18, 0.08, 0.05), zl, 0.78, 0.4, 0.32));
  },
  star(g) {
    g.add(me(ex(zvezda(1.18, 5, 0.52), 0.34, 0.14), zl));
  },
  smartphone(g) {
    g.add(me(box(1.35, 2.35, 0.26, 0.13), te), me(ex(rr(1.12, 2.02, 0.14), 0.04, 0.01), sv, 0, 0, 0.13), me(box(0.34, 0.07, 0.04, 0.02), te, 0, 0.88, 0.17));
    [[-0.28, 0.4, be], [0.28, 0.4, zl], [-0.28, -0.14, ze], [0.28, -0.14, rd]].forEach(([x, y, m]) => g.add(me(box(0.4, 0.4, 0.1, 0.09), m, x, y, 0.19)));
    g.add(me(box(0.96, 0.24, 0.1, 0.09), be, 0, -0.68, 0.19));
  },
  download(g) {
    g.add(me(ex([[-0.24, 1.15], [0.24, 1.15], [0.24, 0.3], [0.66, 0.3], [0, -0.45], [-0.66, 0.3], [-0.24, 0.3]], 0.26, 0.1), mo), me(ex([[-1.05, -0.35], [-0.72, -0.35], [-0.72, -0.8], [0.72, -0.8], [0.72, -0.35], [1.05, -0.35], [1.05, -1.12], [-1.05, -1.12]], 0.3, 0.08), zl));
  },
  user(g) {
    g.add(oseba(0, 0, 1.12, mo));
  },
  users(g) {
    g.add(oseba(0.55, -0.55, 0.92, sv), oseba(-0.32, 0.15, 1.02, mo));
  },
  palette(g) {
    const paleta = (s) => {
      s.moveTo(0.1, 1.05);
      s.bezierCurveTo(0.85, 1.05, 1.28, 0.55, 1.22, 0);
      s.bezierCurveTo(1.18, -0.42, 0.72, -0.3, 0.45, -0.32);
      s.bezierCurveTo(0.05, -0.35, 0.2, -0.65, 0.12, -0.86);
      s.bezierCurveTo(0, -1.12, -1.22, -0.95, -1.22, 0.02);
      s.bezierCurveTo(-1.22, 0.62, -0.62, 1.05, 0.1, 1.05);
    };
    g.add(me(ex(paleta, 0.16, 0.07), be));
    [[-0.78, 0.02, rd], [-0.55, 0.52, zl], [0, 0.68, ze], [0.56, 0.42, mo], [-0.6, -0.48, sv]].forEach(([x, y, m]) => g.add(me(kg(0.2), m, x, y, 0.13)));
    copic(g);
  },
  keyboard(g) {
    g.add(me(box(2.45, 1.4, 0.34, 0.16), mo));
    for (const [i, y] of [0.36, 0].entries()) for (let j = 0; j < 5; j++) g.add(me(box(0.34, 0.28, 0.16, 0.07), i === 1 && j === 4 ? zl : be, (j - 2) * 0.43, y, 0.2));
    g.add(me(box(1.2, 0.26, 0.16, 0.07), be, 0, -0.38, 0.2));
  },
  "circle-help"(g) {
    g.add(me(cyl(1.15, 0.3), mo), me(new T.TorusGeometry(1.12, 0.12, 20, 72), sv, 0, 0, 0.1), me(cev([[-0.36, 0.36], [-0.26, 0.62], [0.02, 0.72], [0.32, 0.58], [0.36, 0.3], [0.12, 0.04], [0, -0.2]], 0.125), be, 0, 0, 0.26), me(kg(0.125), be, -0.36, 0.36, 0.26), me(kg(0.125), be, 0, -0.2, 0.26), me(kg(0.15), zl, 0, -0.6, 0.26));
  },
  bell(g) {
    g.add(me(vrt([[0, 1.0], [0.3, 0.95], [0.58, 0.68], [0.68, 0.2], [0.76, -0.3], [1.02, -0.62], [1.02, -0.74], [0.6, -0.76], [0, -0.76]]), zl), me(kg(0.15), zl, 0, 1.05, 0), me(kg(0.26), te, 0, -0.86, 0));
    g.rotation.z += 0.12;
  },
  image(g) {
    g.add(me(ex(rr(2.2, 1.75, 0.2), 0.16, 0.06), be), me(ex(rr(1.9, 1.45, 0.1), 0.04, 0.01), sv, 0, 0, 0.14), me(kg(0.2), zl, 0.5, 0.36, 0.2), me(ex([[-0.9, -0.66], [-0.3, 0.2], [0.3, -0.66]], 0.05, 0.03), mo, 0, 0, 0.2), me(ex([[-0.1, -0.66], [0.4, -0.1], [0.88, -0.66]], 0.05, 0.03), te, 0, 0, 0.26));
  },
  sparkles(g) {
    g.add(me(ex(zvezda(1.12, 4, 0.36), 0.24, 0.1), zl, -0.15, -0.1), me(ex(zvezda(0.42, 4, 0.36), 0.14, 0.05), sv, 0.9, 0.85, 0.1), me(ex(zvezda(0.32, 4, 0.36), 0.12, 0.05), mo, 0.88, -0.88, 0.1));
  },
  "flask-conical"(g) {
    g.add(me(vrt([[0, -1.02], [0.86, -1.02], [0.96, -0.9], [0.62, -0.22], [0, -0.22]]), mo), me(vrt([[0.0, -1.1], [0.94, -1.1], [1.06, -0.92], [0.3, 0.42], [0.3, 1.0]]), steklo), me(new T.TorusGeometry(0.33, 0.1, 16, 48), sv, 0, 1.02, 0, Math.PI / 2), me(kg(0.13), zl, -0.12, 0.05, 0.1), me(kg(0.09), rd, 0.12, 0.36, 0.1), me(kg(0.13), sv, 0.3, -0.62, 0.62));
  },
  "file-text"(g) {
    g.add(me(ex([[-0.85, 1.1], [0.35, 1.1], [0.85, 0.6], [0.85, -1.1], [-0.85, -1.1]], 0.14, 0.07), be), me(ex([[0.35, 1.08], [0.35, 0.6], [0.83, 0.6]], 0.08, 0.04), mo, 0, 0, 0.12));
    [0.2, -0.14, -0.48, -0.82].forEach((y, i) => g.add(vrstica(i === 3 ? 0.7 : 1.15, i === 3 ? -0.22 : 0, y, 0.15)));
  },
  "monitor-play"(g) {
    g.add(me(box(2.4, 1.6, 0.24, 0.12), te, 0, 0.22), me(ex(rr(2.1, 1.3, 0.08), 0.04, 0.01), sv, 0, 0.22, 0.12), me(ex([[-0.24, 0.38], [0.42, 0], [-0.24, -0.38]], 0.14, 0.07), be, 0, 0.22, 0.24), me(box(0.34, 0.42, 0.2, 0.05), mo, 0, -0.76, 0), me(box(1.1, 0.16, 0.5, 0.07), mo, 0, -1, 0));
  },
  timer(g) {
    g.add(me(cyl(1.0, 0.36), be, 0, -0.15), me(new T.TorusGeometry(1.0, 0.18, 24, 72), mo, 0, -0.15, 0), me(box(0.3, 0.26, 0.26, 0.08), te, 0, 1.06, 0), me(box(0.62, 0.2, 0.32, 0.08), mo, 0, 1.24, 0), me(box(0.13, 0.62, 0.1, 0.05), rd, 0.17, 0.08, 0.26, 0, 0, -0.62), me(kg(0.13), te, 0, -0.15, 0.26));
    for (const [x, y] of [[0, 0.52], [0.67, -0.15], [0, -0.82], [-0.67, -0.15]]) g.add(me(kg(0.07), sv, x, y, 0.2));
  },
  flame(g) {
    const plamen = (v) => (s) => {
      const p = (...a) => a.map((n) => n * v);
      s.moveTo(...p(0.08, 1.25));
      s.bezierCurveTo(...p(0.2, 0.7, 0.95, 0.35, 0.9, -0.35));
      s.bezierCurveTo(...p(0.86, -0.95, 0.4, -1.2, 0, -1.2));
      s.bezierCurveTo(...p(-0.5, -1.2, -0.9, -0.9, -0.9, -0.35));
      s.bezierCurveTo(...p(-0.9, 0.05, -0.62, 0.28, -0.52, 0.55));
      s.bezierCurveTo(...p(-0.3, 0.38, -0.26, 0.2, -0.24, 0.05));
      s.bezierCurveTo(...p(-0.02, 0.35, 0.12, 0.7, 0.08, 1.25));
    };
    g.add(me(ex(plamen(1), 0.3, 0.12), rd), me(ex(plamen(0.55), 0.2, 0.08), zl, 0.02, -0.46, 0.24));
  },
  lightbulb(g) {
    g.add(me(vrt([[0, 1.1], [0.42, 1.02], [0.74, 0.74], [0.86, 0.36], [0.74, -0.04], [0.44, -0.4], [0.36, -0.62], [0, -0.62]]), zl), me(vrt([[0, -0.62], [0.4, -0.62], [0.42, -0.72], [0.36, -0.8], [0.4, -0.9], [0.34, -1.02], [0.18, -1.16], [0, -1.18]]), te));
    g.add(me(cev([[-0.55, 0.62], [-0.36, 0.86], [-0.1, 0.95]], 0.05), be, 0, 0, 0.42));
  },
  map(g) {
    mapa(g);
  },
  "badge-check"(g) {
    g.add(me(ex(zvezda(1.18, 10, 0.86), 0.28, 0.1), mo), me(cyl(0.78, 0.1), sv, 0, 0, 0.24), kljukica(1.05, be, 0, -0.03, 0.36));
  },
  box(g) {
    g.add(me(box(1.5, 1.5, 1.5, 0.12), mo), me(box(0.42, 1.54, 1.54, 0.08), zl), me(box(1.54, 0.42, 1.54, 0.08), sv));
  },
  "chart-spline"(g) {
    g.add(me(box(0.2, 2.2, 0.24, 0.08), te, -1.05, 0), me(box(2.3, 0.2, 0.24, 0.08), te, 0, -1.05), me(cev([[-0.85, -0.7], [-0.45, -0.35], [-0.12, 0.45], [0.3, -0.05], [0.62, 0.1], [1.02, 0.95]], 0.13), mo, 0, 0, 0.1));
    for (const [x, y, m] of [[-0.85, -0.7, rd], [-0.12, 0.45, zl], [1.02, 0.95, rd]]) g.add(me(kg(0.22), m, x, y, 0.16));
  },
  heart(g) {
    g.add(me(ex(srce(2.1), 0.36, 0.2), rd));
  },
  infinity(g) {
    const t = Array.from({ length: 48 }, (_, i) => {
      const a = (i / 48) * Math.PI * 2, d = 1 + Math.sin(a) ** 2;
      return [(1.35 * Math.cos(a)) / d, (1.7 * Math.sin(a) * Math.cos(a)) / d, 0.16 * Math.sin(a)];
    });
    g.add(me(cev(t, 0.2, true), mo), me(kg(0.24), zl, 1.33, 0, 0.12));
  },
  lock(g) {
    g.add(me(cev([[-0.5, 0], [-0.5, 0.62], [-0.36, 1.0], [0, 1.16], [0.36, 1.0], [0.5, 0.62], [0.5, 0]], 0.15), sv), me(box(1.7, 1.4, 0.6, 0.2), mo, 0, -0.42), me(kg(0.2), zl, 0, -0.32, 0.28), me(box(0.16, 0.5, 0.16, 0.06), zl, 0, -0.56, 0.3));
  },
  puzzle(g) {
    const kos = (s) => {
      s.moveTo(-0.95, -0.95);
      s.lineTo(0.6, -0.95);
      s.lineTo(0.6, -0.42);
      s.absarc(0.86, -0.17, 0.33, -2.45, 2.45, false);
      s.lineTo(0.6, 0.6);
      s.lineTo(0.08, 0.6);
      s.absarc(-0.17, 0.86, 0.33, -0.88, 4.02, false);
      s.lineTo(-0.95, 0.6);
      s.lineTo(-0.95, 0.1);
      s.absarc(-0.8, -0.17, 0.28, 1.9, -1.9, true);
      s.closePath();
    };
    g.add(me(ex(kos, 0.34, 0.1), mo, 0, 0));
  },
  "calendar-clock"(g) {
    koledar(g, (h) => {
      for (const [i, y] of [0.02, -0.38, -0.78].entries()) for (const x of [-0.66, -0.22, 0.22].slice(0, 3 - i)) h.add(me(box(0.26, 0.24, 0.08, 0.05), sv, x, y, 0.18));
      h.add(me(cyl(0.52, 0.16), be, 0.6, -0.62, 0.34), me(new T.TorusGeometry(0.52, 0.1, 20, 56), zl, 0.6, -0.62, 0.36), me(box(0.09, 0.36, 0.06, 0.03), te, 0.6, -0.48, 0.46), me(box(0.3, 0.09, 0.06, 0.03), rd, 0.71, -0.62, 0.46));
    });
  },
  pencil(g) {
    svincnik(g, 0, 0, 0, -0.75, 1.7);
  },
};

function srce(v) {
  return (s) => {
    s.moveTo(0, -0.5 * v);
    s.bezierCurveTo(-0.75 * v, 0.02 * v, -0.55 * v, 0.5 * v, -0.27 * v, 0.5 * v);
    s.bezierCurveTo(-0.1 * v, 0.5 * v, 0, 0.36 * v, 0, 0.26 * v);
    s.bezierCurveTo(0, 0.36 * v, 0.1 * v, 0.5 * v, 0.27 * v, 0.5 * v);
    s.bezierCurveTo(0.55 * v, 0.5 * v, 0.75 * v, 0.02 * v, 0, -0.5 * v);
  };
}
function oblacek(g) {
  const obris = (s) => {
    s.moveTo(-0.75, -0.72);
    s.lineTo(-1.0, -1.2);
    s.lineTo(-0.25, -0.78);
    s.lineTo(0.6, -0.78);
    s.quadraticCurveTo(1.15, -0.78, 1.15, -0.2);
    s.lineTo(1.15, 0.35);
    s.quadraticCurveTo(1.15, 0.92, 0.6, 0.92);
    s.lineTo(-0.6, 0.92);
    s.quadraticCurveTo(-1.15, 0.92, -1.15, 0.35);
    s.lineTo(-1.15, -0.2);
    s.quadraticCurveTo(-1.15, -0.6, -0.75, -0.72);
  };
  g.add(me(ex(obris, 0.36, 0.14), mo));
}
function svincnik(g, x, y, z, rz, v = 1) {
  const p = sk(me(new T.CylinderGeometry(0.16, 0.16, 1.2, 6), zl, 0, 0.2), me(new T.ConeGeometry(0.16, 0.34, 6), be, 0, -0.57, 0, Math.PI), me(new T.ConeGeometry(0.06, 0.13, 6), te, 0, -0.69, 0, Math.PI), me(new T.CylinderGeometry(0.165, 0.165, 0.2, 24), rd, 0, 0.88));
  p.position.set(x, y, z);
  p.rotation.z = rz;
  p.scale.setScalar(v);
  g.add(p);
}
function copic(g) {
  const p = sk(me(new T.CylinderGeometry(0.09, 0.06, 1.25, 20), mo, 0, 0.55), me(new T.CylinderGeometry(0.12, 0.1, 0.22, 20), zl, 0, -0.16), me(vrt([[0, -0.62], [0.06, -0.52], [0.13, -0.3], [0.11, 0], [0, 0]]), te, 0, -0.2));
  p.position.set(0.62, -0.35, 0.42);
  p.rotation.z = -0.62;
  g.add(p);
}

/** Izriše eno ikono in vrne WebP (data URL) velikosti mera × mera. Vsak predmet je pomanjšan v isti vidni okvir;
    mehka senca je v sliki, da je brskalniku ni treba računati (filter: drop-shadow je ob drsenju drag). */
export function slika(ime, mera) {
  const s = new T.Scene();
  s.environment = okolje;
  s.environmentIntensity = 0.55;
  const g = new T.Group();
  g.rotation.set(-0.32, -0.42, 0.06);
  if (ime === "graduation-cap" || ime === "chart-column" || ime === "trophy" || ime === "flask-conical" || ime === "bell" || ime === "lightbulb" || ime === "user" || ime === "users") g.rotation.set(0.22, -0.42, 0.04);
  IKONE[ime](g);
  s.add(g);
  const o = new T.Box3().setFromObject(g, true), c = o.getCenter(new T.Vector3()), v = o.getSize(new T.Vector3());
  const m = 2.6 / Math.max(v.x, v.y);
  g.scale.multiplyScalar(m);
  g.position.sub(c.multiplyScalar(m));
  g.position.y += 0.06; // prostor za senco
  const l = new T.DirectionalLight("#fff", 1.7);
  l.position.set(-2.5, 4, 5);
  l.castShadow = true;
  l.shadow.mapSize.set(1024, 1024);
  l.shadow.radius = 6;
  l.shadow.bias = -0.0008;
  l.shadow.normalBias = 0.03;
  s.add(l);
  const k = new T.PerspectiveCamera(26, 1, 0.1, 50);
  k.position.set(0, 0, 7);
  r.render(s, k);
  let slikaZdaj = r.domElement;
  for (let n = VEL / 2; n >= mera; n /= 2) {
    const p = Object.assign(document.createElement("canvas"), { width: n, height: n });
    const c2 = p.getContext("2d");
    c2.imageSmoothingQuality = "high";
    if (n / 2 < mera) Object.assign(c2, { shadowColor: "rgba(18, 34, 88, 0.36)", shadowBlur: n * 0.05, shadowOffsetY: n * 0.035 });
    c2.drawImage(slikaZdaj, 0, 0, n, n);
    slikaZdaj = p;
  }
  return slikaZdaj.toDataURL("image/webp", 0.86);
}
