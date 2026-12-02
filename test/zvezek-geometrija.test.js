// Zvezek: čista geometrija (public/zvezek/poteza.js, oblike.js): kodiranje potez za strežnik, obris, radirka,
// »zadrži za ravno« s pripenjanjem na karo, pravokotnik na karo, ravnilo. Brez brskalnika.
import test from "node:test";
import assert from "node:assert/strict";
import { kodiraj, dekodiraj, vZapis, izZapisa, obris, zadene, okvir, razdeli, MAX_TOCK } from "../public/zvezek/poteza.js";
import { KARO, pripniTocko, pripniKot, jeDaljica, jePravokotnik, ravnaOblika, daljica, obRavnilu, naRavnilu, robovaRavnila, pripniKotRavnila, douglasPeucker } from "../public/zvezek/oblike.js";
import { cistaVsebina } from "../server/zvezek.js";

// Ročna poteza od a do b s tresljaji (deterministično).
const roka = (a, b, n = 40, amp = 1.5) =>
  Array.from({ length: n + 1 }, (_, i) => {
    const k = i / n;
    return [a[0] + (b[0] - a[0]) * k + amp * Math.sin(i * 1.7), a[1] + (b[1] - a[1]) * k + amp * Math.cos(i * 2.3), 0.5];
  });
const blizu = (p, q, eps = 1e-6) => Math.abs(p[0] - q[0]) <= eps && Math.abs(p[1] - q[1]) <= eps;

test("kodiranje: razlike v četrtinah točke, pritisk 0–100; strežnik sprejme zapis", () => {
  const pts = [[10, 20.25, 0.5], [12.5, 20, 0.8], [13, 25, 0.3]];
  const t = kodiraj(pts);
  assert.deepEqual(t, [40, 81, 50, 10, -1, 30, 2, 20, -50]);
  assert.deepEqual(dekodiraj(t), pts);
  const s = { o: "pero", b: "modra", d: 1, pts };
  assert.deepEqual(izZapisa(vZapis(s)), s);
  assert.ok(cistaVsebina({ v: 1, poteze: [vZapis(s), vZapis({ ...s, r: 1 })], predmeti: [] }).json);
  // Točka daleč zunaj strani se omeji na rob (strežnik bi jo zavrnil).
  assert.ok(cistaVsebina({ v: 1, poteze: [vZapis({ ...s, pts: [[-500, 5000, 0.5], [3, 3, 0.5]] })], predmeti: [] }).json);
});

test("obris: zaprt mnogokotnik okoli poteze, debelejši ob močnejšem pritisku; radirka zadene celo potezo", () => {
  const s = { o: "pero", b: "modra", d: 0, pts: roka([100, 100], [200, 100], 20, 0) };
  const o = obris(s);
  assert.ok(o.length > 40);
  const b = okvir(o);
  assert.ok(b.x0 < 100 && b.x1 > 200 && b.h > 1.5 && b.h < 5, JSON.stringify(b));
  const mocno = okvir(obris({ ...s, pts: s.pts.map(([x, y]) => [x, y, 1]) }));
  assert.ok(mocno.h > b.h);
  assert.equal(obris({ ...s, pts: [[5, 5, 0.5]] }).length, 12, "pika je krog");
  assert.equal(zadene(s, 150, 103, 2), true);
  assert.equal(zadene(s, 150, 110, 2), false);
  assert.equal(zadene(s, 260, 100, 2), false);
});

test("pripenjanje: krajišče na presečišče do ¼ kara, kot na 0°/45°/90°", () => {
  assert.deepEqual(pripniTocko([41, 58]), [40, 60]);
  assert.deepEqual(pripniTocko([46, 58]), [46, 58], "dlje od ¼ kara ostane");
  assert.deepEqual(pripniKot([0, 0], [100, 6]), [Math.hypot(100, 6), 0]);
  assert.deepEqual(pripniKot([0, 0], [3, 80]), [0, Math.hypot(3, 80)]);
  const d = pripniKot([0, 0], [70, 75]);
  assert.ok(Math.abs(d[0] - d[1]) < 1e-9, "45°");
  assert.deepEqual(pripniKot([0, 0], [100, 30]), [100, 30], "30° ostane");
});

test("zadrži za ravno: tresoča daljica na karu postane daljica med presečišči", () => {
  const p = roka([41, 62], [238, 57]);
  assert.equal(jeDaljica(p), true);
  const o = ravnaOblika(p, { karo: true });
  assert.equal(o.vrsta, "daljica");
  assert.deepEqual(o.pts, [[40, 60], [240, 60]]);
  // Brez kara samo kot.
  const brez = ravnaOblika(p, { karo: false });
  assert.deepEqual(brez.pts[0], p[0].slice(0, 2));
  assert.equal(brez.pts[1][1], p[0][1], "vodoravno");
  // Krivulja ni daljica; pripenjanje ostane, ko učenec po prepoznavi premika konec.
  const lok = Array.from({ length: 30 }, (_, i) => [100 + 80 * Math.cos(i / 10), 100 + 80 * Math.sin(i / 10), 0.5]);
  assert.equal(ravnaOblika(lok), null);
  assert.deepEqual(daljica([60, 60], [161, 158], { karo: true }), [[60, 60], [160, 160]]);
});

test("zadrži za ravno: pravokotnik postane čist pravokotnik na črtah kara; elipsa ne", () => {
  const ogl = [[43, 38], [178, 42], [181, 123], [39, 118], [43, 38]];
  const p = ogl.slice(1).flatMap((b, i) => roka(ogl[i], b, 15, 1).slice(i ? 1 : 0));
  assert.ok(jePravokotnik(p));
  const o = ravnaOblika(p, { karo: true });
  assert.equal(o.vrsta, "pravokotnik");
  assert.deepEqual(o.pts, [[40, 40], [180, 40], [180, 120], [40, 120], [40, 40]]);
  const elipsa = Array.from({ length: 64 }, (_, i) => [110 + 70 * Math.cos((i / 63) * 2 * Math.PI), 80 + 40 * Math.sin((i / 63) * 2 * Math.PI), 0.5]);
  assert.equal(jePravokotnik(elipsa), null);
  assert.ok(douglasPeucker(p, 4).length >= 5);
  assert.equal(KARO, 20);
});

test("ravnilo: poteza ob robu postane daljica vzdolž roba; vrtenje pripne na 15°", () => {
  const rv = { x: 400, y: 300, kot: 0 };
  const [zg] = robovaRavnila(rv);
  assert.deepEqual(zg, [[80, 268], [720, 268]]);
  const p = roka([150, 262], [400, 266], 30, 2);
  const d = obRavnilu(p, rv);
  assert.ok(blizu(d[0], [150 + 2 * Math.sin(0), 268], 2.5) && Math.abs(d[0][1] - 268) < 1e-9 && Math.abs(d[1][1] - 268) < 1e-9);
  assert.ok(d[1][0] > 395);
  assert.equal(obRavnilu(roka([150, 200], [300, 200]), rv), null, "daleč od roba");
  const nagnjeno = obRavnilu(roka([400, 340], [500, 340], 10, 0), { x: 400, y: 300, kot: Math.PI / 6 });
  assert.ok(nagnjeno, "spodnji rob nagnjenega ravnila");
  const kot = (Math.atan2(nagnjeno[1][1] - nagnjeno[0][1], nagnjeno[1][0] - nagnjeno[0][0]) * 180) / Math.PI;
  assert.ok(Math.abs(kot - 30) < 1e-6, String(kot));
  assert.equal(naRavnilu([400, 300], rv), true);
  assert.equal(naRavnilu([400, 340], rv), false);
  assert.ok(Math.abs(pripniKotRavnila((44 * Math.PI) / 180) - Math.PI / 4) < 1e-12);
  assert.equal(pripniKotRavnila(0.4), 0.4);
});

test("razdeli: poteza z več kot 4000 točkami postane zaporedne poteze, ki jih strežnik sprejme (pregled PR #1280)", () => {
  const s = { o: "pero", b: "modra", d: 0, pts: Array.from({ length: 9000 }, (_, i) => [100 + (i % 600) / 2, 100 + i / 20, 0.5]) };
  const deli = razdeli(s);
  assert.equal(deli.length, 3);
  assert.ok(deli.every((d) => d.pts.length <= MAX_TOCK));
  for (let k = 1; k < deli.length; k++) assert.deepEqual(deli[k].pts[0], deli[k - 1].pts.at(-1), "deli se stikajo");
  assert.equal(deli.reduce((n, d) => n + d.pts.length, 0) - (deli.length - 1), 9000, "nobena točka ne manjka");
  assert.ok(cistaVsebina({ v: 1, poteze: deli.map(vZapis), predmeti: [] }).json);
  assert.ok(cistaVsebina({ v: 1, poteze: [vZapis(s)], predmeti: [] }).napaka, "cela poteza bi bila zavrnjena");
  assert.deepEqual(razdeli({ ...s, pts: s.pts.slice(0, 50) }).length, 1);
});
