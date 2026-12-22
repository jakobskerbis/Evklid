// Zvezek: čista geometrija (public/zvezek/poteza.js, oblike.js): kodiranje potez za strežnik, obris, radirka,
// »zadrži za ravno« s pripenjanjem na karo, pravokotnik na karo, ravnilo. Brez brskalnika.
import test from "node:test";
import assert from "node:assert/strict";
import { kodiraj, dekodiraj, vZapis, izZapisa, obris, zadene, okvir, razdeli, MAX_TOCK, podobnaZeleni, barvaHex, cistaSirina, polmer, PALETA, PERO_BARVE, zapolnljiva, razrezi } from "../public/zvezek/poteza.js";
import { svgStrani } from "../public/zvezek/tisk.js";
import { delitevX, sredinaX, izhodisce, DELITEV_X, SREDINA_X, IZHODISCE } from "../public/zvezek/oblike.js";
import { FORMATI, mereStrani, MAX_W, MAX_H } from "../public/zvezek/poteza.js";
import { FORMATI as FORMATI_STREZNIK } from "../server/zvezek.js";
import { crniloNaTemnem } from "../public/zvezek/stran.js";
import { MM, SESTILO, KOTOMER, pripniRazpon, obSestilu, rocajSestila, kotKotomera, naKotomeru, obKotomeru, KARO, pripniTocko, pripniKot, jeDaljica, jePravokotnik, jeTrikotnik, jeKrog, jeMnogokotnik, jeElipsa, jePuscica, tockePuscice, ravnaOblika, daljica, obRavnilu, naRavnilu, robovaRavnila, pripniKotRavnila, douglasPeucker } from "../public/zvezek/oblike.js";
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

// Prostoročen sklenjen lik po ogliščih (tresoča roka), začetek lahko sredi stranice.
const lik = (ogl) => ogl.slice(1).flatMap((b, i) => roka(ogl[i], b, 15, 1.2).slice(i ? 1 : 0));
const krogRoka = (cx, cy, r, { od = 0.3, do_ = 2 * Math.PI + 0.45, sx = 1, sy = 1, n = 80 } = {}) =>
  Array.from({ length: n + 1 }, (_, i) => {
    const t = od + ((do_ - od) * i) / n;
    const q = r * (1 + 0.04 * Math.sin(5 * t));
    return [cx + sx * q * Math.cos(t), cy + sy * q * Math.sin(t), 0.5];
  });

test("zravnaj like (ideja 10): trikotnik postane trikotnik z oglišči na presečiščih kara", () => {
  const p = lik([[80, 161], [61, 99], [181, 121], [99, 219], [80, 161]]); // začne sredi stranice CA (4 »oglišča«)
  const t = jeTrikotnik(lik([[60, 101], [181, 117], [99, 219], [60, 101]]));
  assert.equal(t.length, 3);
  const o = ravnaOblika(lik([[60, 101], [181, 117], [99, 219], [60, 101]]), { karo: true });
  assert.equal(o.vrsta, "trikotnik");
  assert.deepEqual(o.pts, [[60, 100], [180, 120], [100, 220], [60, 100]]);
  assert.equal(jeTrikotnik(p)?.length, 3, "začetek sredi stranice");
  // pravokotnik ostane pravokotnik, odprt »V« ni trikotnik, krog ni trikotnik
  assert.equal(ravnaOblika(lik([[43, 38], [178, 42], [181, 123], [39, 118], [43, 38]]), { karo: true }).vrsta, "pravokotnik");
  assert.equal(jeTrikotnik(lik([[60, 100], [120, 220], [180, 100]])), null);
  assert.equal(jeTrikotnik(krogRoka(200, 200, 60)), null);
  // majhen trikotnik (24 × 20) je trikotnik, ne pravokotnik; na karu se ne sesede v daljico
  assert.equal(ravnaOblika(lik([[100, 100], [124, 104], [108, 120], [100, 100]]))?.vrsta, "trikotnik");
  const majhen = ravnaOblika(lik([[242, 215], [223, 210], [240, 221], [242, 215]]), { karo: true });
  if (majhen?.vrsta === "trikotnik") assert.ok(new Set(majhen.pts.slice(0, 3).map(String)).size === 3, "tri različna oglišča");
  // presploščen trikotnik (skoraj daljica) ni trikotnik
  assert.equal(jeTrikotnik(lik([[60, 100], [260, 104], [160, 108], [60, 100]])), null);
});

test("zravnaj like (ideja 10): krog postane krog, na karu središče na presečišču in polmer na kvadratke; elipsa in lok ne", () => {
  const k = jeKrog(krogRoka(201, 198, 61));
  assert.ok(k && Math.abs(k.x - 201) < 3 && Math.abs(k.y - 198) < 3 && Math.abs(k.r - 61) < 3, JSON.stringify(k));
  const o = ravnaOblika(krogRoka(201, 198, 61), { karo: true });
  assert.equal(o.vrsta, "krog");
  assert.equal(o.pts.length, 73);
  assert.ok(o.pts.every(([x, y]) => Math.abs(Math.hypot(x - 200, y - 200) - 60) < 1e-9), "središče (200, 200), polmer 3 kvadratke");
  assert.ok(blizu(o.pts[0], o.pts[72]), "sklenjen");
  // brez kara ostane, kot je narisan
  const b = ravnaOblika(krogRoka(201, 198, 61));
  assert.ok(Math.abs(Math.hypot(b.pts[0][0] - 201, b.pts[0][1] - 198) - 61) < 3);
  assert.equal(jeKrog(krogRoka(200, 200, 60, { sx: 1.6 })), null, "elipsa");
  assert.equal(jeKrog(krogRoka(200, 200, 60, { od: 0, do_: 4.5 })), null, "lok");
  assert.equal(jeKrog(lik([[43, 38], [178, 42], [181, 123], [39, 118], [43, 38]])), null, "pravokotnik");
  assert.equal(jeKrog(lik([[60, 101], [181, 117], [99, 219], [60, 101]])), null, "trikotnik");
  // mnogokotniki in kvadrati niso krog (pregled): kvadrat ostane pravokotnik, šest- in osemkotnik ostaneta prostoročna
  const ngon = (n, R) => lik(Array.from({ length: n + 1 }, (_, i) => [300 + R * Math.cos(0.3 + (i * 2 * Math.PI) / n), 300 + R * Math.sin(0.3 + (i * 2 * Math.PI) / n)]));
  assert.equal(ravnaOblika(lik([[101, 99], [131, 101], [130, 129], [100, 131], [101, 99]]))?.vrsta, "pravokotnik", "kvadrat 30");
  assert.equal(jeKrog(ngon(6, 60)), null, "šestkotnik");
  assert.equal(jeKrog(ngon(8, 60)), null, "osemkotnik");
  assert.equal(jeKrog(ngon(5, 60)), null, "peterokotnik");
  // majhen krog (obkrožen odgovor, 1 kvadratek) se tudi zravna
  assert.equal(ravnaOblika(krogRoka(100, 100, 12, { n: 40 }))?.vrsta, "krog");
});

test("več oblik (funkcija 21): nagnjen štirikotnik, peterokotnik in šestkotnik postanejo mnogokotnik", () => {
  const vrt = (ogl, kot, c = [300, 300]) => ogl.map(([x, y]) => [c[0] + (x - c[0]) * Math.cos(kot) - (y - c[1]) * Math.sin(kot), c[1] + (x - c[0]) * Math.sin(kot) + (y - c[1]) * Math.cos(kot)]);
  const kv = vrt([[240, 240], [360, 240], [360, 360], [240, 360], [240, 240]], Math.PI / 6);
  const o = ravnaOblika(lik(kv));
  assert.equal(o?.vrsta, "mnogokotnik");
  assert.equal(o.pts.length, 5);
  assert.ok(o.pts.slice(0, 4).every((p) => kv.some((q) => Math.hypot(p[0] - q[0], p[1] - q[1]) < 6)), JSON.stringify(o.pts));
  const ngon = (n, R) => lik(Array.from({ length: n + 1 }, (_, i) => [300 + R * Math.cos(0.3 + (i * 2 * Math.PI) / n), 300 + R * Math.sin(0.3 + (i * 2 * Math.PI) / n)]));
  for (const n of [5, 6]) {
    const m = ravnaOblika(ngon(n, 80));
    assert.equal(m?.vrsta, "mnogokotnik", `${n}-kotnik`);
    assert.equal(m.pts.length, n + 1);
  }
  // na karu oglišča na presečišča
  const k = ravnaOblika(lik([[101, 59], [219, 81], [242, 181], [119, 199], [61, 121], [101, 59]]), { karo: true });
  assert.equal(k.vrsta, "mnogokotnik");
  assert.deepEqual(k.pts, [[100, 60], [220, 80], [240, 180], [120, 200], [60, 120], [100, 60]]);
  // pravokotnik, trikotnik in krog ostanejo, kar so bili; krog ni mnogokotnik
  assert.equal(ravnaOblika(lik([[43, 38], [178, 42], [181, 123], [39, 118], [43, 38]]))?.vrsta, "pravokotnik");
  assert.equal(ravnaOblika(lik([[60, 101], [181, 117], [99, 219], [60, 101]]))?.vrsta, "trikotnik");
  assert.equal(jeMnogokotnik(krogRoka(200, 200, 60)), null);
  assert.equal(ravnaOblika(krogRoka(200, 200, 60))?.vrsta, "krog");
});

test("več oblik (funkcija 21): trapez, paralelogram in hiša niso pravokotnik; »4« in »A« nista lik; stranice ravne", () => {
  // tresoča roka s točko na 1,5 enote (kot pisalo), deterministično
  let seme = 7;
  const sum = () => ((seme = (seme * 1103515245 + 12345) & 0x7fffffff) / 0x7fffffff - 0.5) * 1.5;
  const crte = (o) => o.slice(1).flatMap((q, i) => {
    const n = Math.ceil(Math.hypot(q[0] - o[i][0], q[1] - o[i][1]) / 1.5);
    return Array.from({ length: n + 1 }, (_, k) => [o[i][0] + ((q[0] - o[i][0]) * k) / n + sum(), o[i][1] + ((q[1] - o[i][1]) * k) / n + sum(), 0.5]).slice(i ? 1 : 0);
  });
  const liki = {
    trapez: [[100, 100], [200, 100], [230, 200], [100, 200], [100, 100]],
    paralelogram: [[120, 100], [240, 100], [220, 200], [100, 200], [120, 100]],
    hisa: [[100, 150], [150, 100], [200, 150], [200, 220], [100, 220], [100, 150]],
  };
  for (const [ime, o] of Object.entries(liki)) {
    const r = ravnaOblika(crte(o), { karo: true });
    assert.equal(r?.vrsta, "mnogokotnik", ime);
    assert.equal(r.pts.length, o.length, ime);
    assert.ok(r.pts.every((q, i) => Math.hypot(q[0] - o[i][0], q[1] - o[i][1]) < 1.5), `${ime} ${JSON.stringify(r.pts)}`);
  }
  // vodoravni stranici trapeza sta točno vodoravni (poravnana smer), čeprav oglišča niso vsa na karu
  const t = ravnaOblika(crte(liki.trapez), { karo: true }).pts;
  assert.ok(Math.abs(t[0][1] - t[1][1]) < 1e-9 && Math.abs(t[2][1] - t[3][1]) < 1e-9);
  assert.equal(ravnaOblika(crte([[60, 100], [60, 0], [0, 70], [80, 70]])), null, "4");
  assert.equal(ravnaOblika(crte([[0, 100], [40, 0], [80, 100], [60, 50], [20, 50]])), null, "A");
  assert.equal(ravnaOblika(crte([[100, 100], [260, 100], [260, 180], [100, 180], [100, 100]]))?.vrsta, "pravokotnik");
  // nagnjen podolgovat pravokotnik (200 × 50, 17° in 29°)
  const vrt = (o, k) => o.map(([x, y]) => [300 + (x - 300) * Math.cos(k) - (y - 300) * Math.sin(k), 300 + (x - 300) * Math.sin(k) + (y - 300) * Math.cos(k)]);
  for (const st of [17, 29]) assert.equal(ravnaOblika(crte(vrt([[200, 275], [400, 275], [400, 325], [200, 325], [200, 275]], (st * Math.PI) / 180)))?.vrsta, "mnogokotnik", `${st}°`);
  // srednje velike elipse z gladkim tresljajem ostanejo elipse (ne 7- ali 8-kotnik)
  for (const [a, b] of [[25, 15], [40, 20], [30, 22], [60, 30]]) {
    let nx = 0, ny = 0;
    const N = Math.ceil((Math.PI * (a + b) * 1.1) / 1.5);
    const e = Array.from({ length: N + 1 }, (_, i) => {
      const u = 0.3 + (i / N) * (2 * Math.PI + 0.1);
      nx = 0.8 * nx + 0.27 * sum();
      ny = 0.8 * ny + 0.27 * sum();
      return [200 + a * Math.cos(u) + nx, 200 + b * Math.sin(u) + ny, 0.5];
    });
    assert.equal(ravnaOblika(e)?.vrsta, "elipsa", `${a} × ${b}`);
  }
});

test("več oblik (funkcija 21): elipsa (tudi nagnjena) postane elipsa; skoraj vodoravna se poravna, na karu na kvadratke", () => {
  const e = jeElipsa(krogRoka(300, 300, 50, { sx: 1.6 }));
  assert.ok(e && Math.abs(e.x - 300) < 4 && Math.abs(e.y - 300) < 4 && Math.abs(Math.max(e.a, e.b) - 80) < 6 && Math.abs(Math.min(e.a, e.b) - 50) < 5, JSON.stringify(e));
  const o = ravnaOblika(krogRoka(301, 299, 50, { sx: 1.6 }), { karo: true });
  assert.equal(o.vrsta, "elipsa");
  assert.equal(o.pts.length, 73);
  // osi vzporedni robovom, središče (300, 300), polosi 80 in 50 → 80 in 40/60? na kvadratke le, ko sta blizu
  const xs = o.pts.map((p) => p[0]), ys = o.pts.map((p) => p[1]);
  assert.ok(Math.abs(Math.max(...xs) - 380) < 1e-6 && Math.abs(Math.min(...xs) - 220) < 1e-6, `${Math.min(...xs)}–${Math.max(...xs)}`);
  assert.ok(Math.abs((Math.max(...ys) + Math.min(...ys)) / 2 - 300) < 1e-6);
  // nagnjena za 35°: ostane nagnjena
  const nag = krogRoka(300, 300, 50, { sx: 1.7 }).map(([x, y]) => [300 + (x - 300) * Math.cos(0.61) - (y - 300) * Math.sin(0.61), 300 + (x - 300) * Math.sin(0.61) + (y - 300) * Math.cos(0.61), 0.5]);
  const n = jeElipsa(nag);
  assert.ok(n && Math.abs(((n.kot * 180) / Math.PI + 180) % 180 - 35) < 4, JSON.stringify(n));
  assert.equal(ravnaOblika(nag)?.vrsta, "elipsa");
  // krog ostane krog, pravokotnik in lok nista elipsa
  assert.equal(ravnaOblika(krogRoka(200, 200, 60))?.vrsta, "krog");
  assert.equal(jeElipsa(lik([[43, 38], [178, 42], [181, 123], [39, 118], [43, 38]])), null);
  assert.equal(jeElipsa(krogRoka(200, 200, 60, { od: 0, do_: 4.5, sx: 1.5 })), null);
});

test("več oblik (funkcija 21): puščica v eni potezi postane puščica (vektor); na karu krajišča na presečišča", () => {
  // daljica A → B, krak do C, nazaj v B, krak do D
  const pot = [[61, 302], [279, 298], [252, 281], [280, 300], [251, 318]];
  const p = pot.slice(1).flatMap((b, i) => roka(pot[i], b, i ? 8 : 30, 0.8).slice(i ? 1 : 0));
  const u = jePuscica(p);
  assert.ok(u, "prepoznana");
  const o = ravnaOblika(p, { karo: true });
  assert.equal(o.vrsta, "puscica");
  assert.equal(o.pts.length, 5);
  assert.deepEqual(o.pts[0], [60, 300]);
  assert.deepEqual(o.pts[1], [280, 300]);
  assert.deepEqual(o.pts[3], [280, 300]);
  // kraka simetrična, 28° od daljice, nazaj proti A
  const [, B, C, , D] = o.pts;
  assert.ok(Math.abs(C[1] - 300 + (D[1] - 300)) < 1e-9 && C[0] < 280 && D[0] < 280);
  assert.ok(Math.abs((Math.atan2(Math.abs(C[1] - B[1]), B[0] - C[0]) * 180) / Math.PI - 28) < 1e-6);
  // kraka na isti strani, sklenjena poteza, črka Z in lok niso puščica
  const ista = [[61, 302], [279, 298], [252, 281], [280, 300], [252, 284]];
  assert.equal(jePuscica(ista.slice(1).flatMap((b, i) => roka(ista[i], b, 10, 0.5).slice(i ? 1 : 0))), null);
  assert.equal(jePuscica(lik([[100, 100], [200, 100], [100, 200], [200, 200]])), null);
  assert.equal(ravnaOblika(Array.from({ length: 30 }, (_, i) => [100 + 80 * Math.cos(i / 10), 100 + 80 * Math.sin(i / 10), 0.5])), null);
  assert.ok(Math.abs(tockePuscice([0, 0], [100, 0], 500)[2][0] - (100 - 40 * Math.cos((28 * Math.PI) / 180))) < 1e-9, "krak največ 40 % daljice");
});

test("polnilo (funkcija 21): le sklenjen raven lik peresa; zapis in strežnik, tisk s prosojno barvo", () => {
  const o = ravnaOblika(krogRoka(301, 299, 50, { sx: 1.6 }), { karo: true });
  const lik1 = { o: "pero", b: "rdeca", d: 0, r: 1, f: 1, pts: o.pts.map(([x, y]) => [x, y, 0.5]) };
  assert.ok(zapolnljiva(lik1));
  assert.ok(!zapolnljiva({ ...lik1, r: undefined }), "prostoročna");
  assert.ok(!zapolnljiva({ ...lik1, pts: [[0, 0, 0.5], [10, 0, 0.5], [10, 10, 0.5], [0, 10, 0.5]] }), "odprta");
  assert.ok(!zapolnljiva({ ...lik1, o: "oznacevalec" }));
  const z = vZapis(lik1);
  assert.equal(z.f, 1);
  assert.equal(izZapisa(z).f, 1);
  assert.ok(!("f" in vZapis({ ...lik1, r: undefined })));
  assert.equal(JSON.parse(cistaVsebina({ v: 1, poteze: [z], predmeti: [] }).json).poteze[0].f, 1);
  for (const slab of [{ f: 2 }, { f: true }, { r: undefined }, { o: "oznacevalec", b: "rumena" }]) {
    const q = { ...z, ...slab };
    if (q.r === undefined) delete q.r;
    assert.ok(cistaVsebina({ v: 1, poteze: [q], predmeti: [] }).napaka, JSON.stringify(slab));
  }
  // radirka razreže lik: kosi niso sklenjeni in nimajo polnila
  const kosi = razrezi(lik1, lik1.pts[10][0], lik1.pts[10][1], 6);
  assert.ok(kosi.length >= 1 && kosi.every((k) => k.f === undefined && k.r === 1), JSON.stringify(kosi.map((k) => [k.f, k.r])));
  // odprta poteza z f (star zapis) se v tisku ne zapolni
  assert.ok(!svgStrani({ predloga: "prazno", poteze: [{ ...lik1, pts: lik1.pts.slice(0, 30) }] }).includes("fill-opacity"));
  // svinčnik: prosojnost le na črti, polnilo kot na zaslonu
  assert.match(svgStrani({ predloga: "prazno", poteze: [{ ...lik1, k: 2 }] }), /fill-opacity="0\.22"[^>]*stroke-opacity="0\.65"/);
  const svg = svgStrani({ predloga: "prazno", poteze: [lik1] });
  assert.match(svg, /fill="#[0-9A-Fa-f]{6}" fill-opacity="0\.22" stroke="#/);
  assert.ok(!svgStrani({ predloga: "prazno", poteze: [{ ...lik1, f: undefined }] }).includes("fill-opacity"));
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

test("šestilo (ideja 11): poteza ob krogu postane lok na razponu v smeri pisala; razpon na cel milimeter", () => {
  const s = { x: 300, y: 300, r: 120 };
  assert.equal(SESTILO.r, 30 * MM, "privzeto 3 cm");
  assert.equal(MM, 4);
  assert.equal(pripniRazpon(121.7), 120);
  assert.equal(pripniRazpon(1), 8, "najmanj 2 mm");
  assert.deepEqual(rocajSestila(s), [420, 300]);
  // začne dlje od kroga: ni lok
  assert.equal(obSestilu([[300, 300], [350, 300]], s), null);
  // četrt kroga v smeri urinega kazalca na zaslonu (od 0 do 90°), pisalo malo niha
  const pot = Array.from({ length: 30 }, (_, i) => {
    const t = (i / 29) * (Math.PI / 2);
    const q = 120 + 6 * Math.sin(i);
    return [300 + q * Math.cos(t), 300 + q * Math.sin(t)];
  });
  const lok = obSestilu(pot, s);
  assert.ok(lok.every(([x, y]) => Math.abs(Math.hypot(x - 300, y - 300) - 120) < 1e-9), "vse točke na razponu");
  assert.ok(Math.abs(lok[0][0] - 420) < 1e-9 && Math.abs(lok[lok.length - 1][1] - 420) < 1e-6, "od 0° do 90°");
  // nazaj in čez cel krog: največ cel krog
  const vec = Array.from({ length: 200 }, (_, i) => [300 + 120 * Math.cos(-i / 20), 300 + 120 * Math.sin(-i / 20)]);
  const cel = obSestilu(vec, s);
  assert.ok(Math.hypot(cel[0][0] - cel[cel.length - 1][0], cel[0][1] - cel[cel.length - 1][1]) < 1e-6, "cel krog, sklenjen");
});

test("kotomer (ideja 11): stopinje od osnovnice, poteza iz središča je poltrak pod celo stopinjo; zasukan kotomer", () => {
  const k = { x: 400, y: 500, kot: 0 };
  assert.equal(KOTOMER.r, 160);
  assert.ok(Math.abs(kotKotomera([500, 500], k)) < 1e-9);
  assert.ok(Math.abs(kotKotomera([400, 400], k) - 90) < 1e-9, "navzgor je 90°");
  assert.ok(naKotomeru([400, 400], k) && !naKotomeru([400, 600], k) && !naKotomeru([400, 300], k));
  // poteza pod približno 37,4° postane poltrak pod 37°
  const a = (37.4 * Math.PI) / 180;
  const o = obKotomeru([[401, 499], [400 + 50 * Math.cos(a), 500 - 50 * Math.sin(a)], [400 + 100 * Math.cos(a), 500 - 100 * Math.sin(a)]], k);
  assert.equal(o.stopinje, 37);
  const [, B] = o.pts;
  assert.ok(Math.abs(Math.atan2(500 - B[1], B[0] - 400) - (37 * Math.PI) / 180) < 1e-9 && Math.abs(Math.hypot(B[0] - 400, B[1] - 500) - 100) < 1e-6);
  assert.equal(obKotomeru([[450, 450], [500, 400]], k), null, "ne začne pri središču");
  // kotomer, zasukan za 90° (osnovnica navzdol po zaslonu): 0° gleda navzdol
  const z = { x: 400, y: 500, kot: Math.PI / 2 };
  assert.ok(Math.abs(kotKotomera([400, 600], z)) < 1e-9);
  assert.ok(Math.abs(kotKotomera([500, 500], z) - 90) < 1e-9);
});

test("delna radirka (funkcija 2): poteza razpade na kose zunaj radirke, ravna črta se zgosti, pika izgine", async () => {
  const { razrezi, polmer, okvir } = await import("../public/zvezek/poteza.js");
  // ravna črta z dvema točkama: radirka na sredini (r 5 + pol debeline) jo razreže na dva kosa
  const ravna = { o: "pero", b: "modra", d: 0, r: 1, pts: [[100, 100, 0.5], [300, 100, 0.5]], _pot: {} };
  const kosi = razrezi(ravna, 200, 100, 5);
  assert.equal(kosi.length, 2);
  const rr = polmer(ravna, 1) + 5;
  assert.ok(kosi.every((k) => k.r === 1 && k.b === "modra" && k._pot === undefined && k.okvir));
  assert.ok(kosi[0].pts.every((p) => p[0] <= 200 - rr + 1e-9) && kosi[0].pts[0][0] === 100);
  assert.ok(kosi[1].pts.every((p) => p[0] >= 200 + rr - 1e-9) && kosi[1].pts.at(-1)[0] === 300);
  // odrezano le malo več od radirke (zgostitev ob krogu)
  assert.ok(kosi[0].pts.at(-1)[0] > 200 - rr - 3 && kosi[1].pts[0][0] < 200 + rr + 3, JSON.stringify([kosi[0].pts.at(-1), kosi[1].pts[0]]));
  assert.deepEqual(ravna.pts, [[100, 100, 0.5], [300, 100, 0.5]], "izvirnik ostane (razveljavi)");
  // pritisk se prelije
  const pr = razrezi({ o: "pero", b: "modra", d: 0, pts: [[0, 0, 0], [100, 0, 1]] }, 50, 0, 2);
  assert.ok(pr[0].pts.at(-1)[2] > 0.3 && pr[0].pts.at(-1)[2] < 0.5);
  // konec poteze: en kos; mimo: null; pika: prazen seznam
  assert.equal(razrezi(ravna, 100, 100, 5).length, 1);
  assert.equal(razrezi(ravna, 200, 150, 5), null);
  assert.deepEqual(razrezi({ o: "pero", b: "modra", d: 0, pts: [[10, 10, 0.5]] }, 11, 10, 3), []);
  // označevalnik se reže enako
  const ozn = { o: "oznacevalec", b: "rumena", d: 0, pts: Array.from({ length: 21 }, (_, i) => [i * 10, 50, 0.5]) };
  const ko = razrezi(ozn, 100, 50, 3);
  assert.equal(ko.length, 2);
  assert.ok(okvir(ko[0].pts).x1 < 100 && okvir(ko[1].pts).x0 > 100);
  // pregled: dolga ravna črta se zgosti le ob radirki (vsak kos ima le nekaj točk), ne po vsej dolžini
  const dolga = { o: "pero", b: "modra", d: 0, r: 1, pts: [[10, 100, 0.5], [790, 100, 0.5]] };
  const dk = razrezi(dolga, 400, 100, 0.8);
  assert.equal(dk.length, 2);
  assert.ok(dk.every((k) => k.pts.length <= 8), JSON.stringify(dk.map((k) => k.pts.length)));
  assert.ok(dk[0].pts.at(-1)[0] > 395 && dk[1].pts[0][0] < 405);
  // kos ne preseže meje strežnika (MAX_TOCK točk): dolg kos se razdeli na zaporedne poteze, ki se stikajo
  const { MAX_TOCK } = await import("../public/zvezek/poteza.js");
  const gosta = { o: "pero", b: "modra", d: 0, pts: [...Array.from({ length: 3900 }, (_, i) => [10 + i * 0.05, 300, 0.5]), [600, 300, 0.5]] };
  const gk = razrezi(gosta, 590, 300, 1);
  assert.ok(gk.length >= 2 && gk.every((k) => k.pts.length <= MAX_TOCK - 100 && k.okvir), JSON.stringify(gk.map((k) => k.pts.length)));
  assert.equal(gk.reduce((n, k) => n + k.pts.length, 0) <= 3901 + 30 + gk.length, true, "točke le ob radirki");
});

test("paleta (funkcija 7): lastna barva ni podobna Evklidovi zeleni, širina z drsnika se shrani in nariše", () => {
  assert.equal(PALETA.length, 10);
  assert.ok(!PALETA.includes("zelena"), "zelena je Evklidova");
  for (const b of PALETA) assert.equal(podobnaZeleni(PERO_BARVE[b].toLowerCase()), false, b);
  for (const z of ["#1e7f4f", "#00ff00", "#2e7d32", "#4caf50", "#00a86b"]) assert.equal(podobnaZeleni(z), true, z);
  for (const n of ["#ff0000", "#0000ff", "#000000", "#ffffff", "#808080", "#00838f", "#ffeb3b"]) assert.equal(podobnaZeleni(n), false, n);
  assert.equal(barvaHex("oranzna"), PERO_BARVE.oranzna);
  assert.equal(barvaHex("#123abc"), "#123abc");
  assert.equal(barvaHex("#XYZ"), PERO_BARVE.modra);
  assert.equal(cistaSirina("pero", 3.14), 3.1);
  assert.equal(cistaSirina("pero", 9), null);
  assert.equal(cistaSirina("trak", 30), null);
  const s = { o: "pero", b: "#123abc", d: 1, w: 5.55, pts: [[1, 2, 0.5], [3, 4, 0.5]] };
  const z = vZapis(s);
  assert.equal(z.w, 5.6);
  assert.deepEqual(izZapisa(z).w, 5.6);
  assert.equal(vZapis({ ...s, w: 99 }).w, undefined, "zunaj meja se ne zapiše");
  assert.ok(polmer({ o: "pero", d: 0, w: 6, r: 1 }) === 3);
  // strežnik: barve palete, lastna barva le pri peresu, širina v mejah
  const t = [160, 160, 50, 8, 0, 0];
  const ok = (p) => !cistaVsebina({ v: 1, poteze: [{ o: "pero", b: "modra", d: 0, t, ...p }], predmeti: [] }).napaka;
  assert.ok(ok({ b: "vijolicna" }));
  assert.ok(ok({ b: "#a1b2c3", w: 6.2 }));
  assert.ok(!ok({ b: "#A1B2C3" }), "le male črke");
  assert.ok(!ok({ b: "zelena" }));
  assert.ok(!ok({ b: "#1e7f4f" }), "Evklidova zelena tudi na strežniku ne");
  assert.ok(!ok({ b: "#2e7d32" }));
  assert.ok(ok({ b: "#0f9fb3" }), "turkizna ni zelena");
  assert.ok(!ok({ w: "6" }));
  assert.ok(!ok({ w: null }));
  assert.ok(ok({ w: 8 }) && !ok({ w: 8.01 }));
  assert.ok(!ok({ w: 0.2 }));
  assert.ok(!ok({ o: "oznacevalec", b: "#a1b2c3" }));
  assert.ok(ok({ o: "oznacevalec", b: "rumena", w: 20 }));
  assert.ok(!ok({ o: "trak", b: "trak", r: 1, w: 30 }));
  const shranjena = JSON.parse(cistaVsebina({ v: 1, poteze: [{ o: "pero", b: "#a1b2c3", d: 1, w: 6.27, t }], predmeti: [] }).json).poteze[0];
  assert.equal(shranjena.w, 6.3);
});

test("matematični papirji (funkcija 8): vsi mrežni papirji se obnašajo kot karo, dva stolpca delita na sredini, strežnik pozna iste", async () => {
  const { PAPIRJI, vrstaPapirja, imaDelitev, SREDINA_X, DELITEV_X } = await import("../public/zvezek/oblike.js");
  const { stolpec, rezultatNaCrto, grafNaKaro } = await import("../public/zvezek/laso.js");
  const { PREDLOGE } = await import("../server/zvezek.js");
  assert.deepEqual([...PREDLOGE].sort(), [...PAPIRJI].sort(), "strežnik in odjemalec imata iste papirje");
  for (const p of ["karo", "sirok", "mm", "tocke", "koord", "stolpca"]) {
    assert.equal(vrstaPapirja(p), "karo", p);
    assert.deepEqual(rezultatNaCrto({ x: 103, y: 207, v: 20 }, p), rezultatNaCrto({ x: 103, y: 207, v: 20 }, "karo"), p);
    assert.deepEqual(grafNaKaro({ x: 107, y: 211, w: 200, h: 100 }, p), grafNaKaro({ x: 107, y: 211, w: 200, h: 100 }, "karo"), p);
  }
  assert.equal(vrstaPapirja("crte"), "crte");
  assert.equal(vrstaPapirja("prazno"), "prazno");
  assert.equal(vrstaPapirja(undefined), "prazno");
  assert.equal(vrstaPapirja("novo"), "prazno");
  // stolpci: dva stolpca delita na sredini, milimetrski in koordinatni sta en sam stolpec
  assert.deepEqual(stolpec({ x0: 100, x1: 200 }, "stolpca"), { x0: 20, x1: SREDINA_X });
  assert.deepEqual(stolpec({ x0: 500, x1: 600 }, "stolpca"), { x0: SREDINA_X, x1: 800 });
  assert.deepEqual(stolpec({ x0: 600, x1: 700 }, "mm"), { x0: 0, x1: 800 });
  assert.deepEqual(stolpec({ x0: 600, x1: 700 }, "koord"), { x0: 0, x1: 800 });
  assert.deepEqual(stolpec({ x0: 600, x1: 700 }, "sirok"), { x0: DELITEV_X, x1: 800 });
  assert.ok(imaDelitev("tocke") && !imaDelitev("mm") && !imaDelitev("prazno"));
  // dolg rezultat se prelomi na robu svojega stolpca
  const { robRacuna } = await import("../public/zvezek/evklid.js");
  assert.equal(robRacuna(250, "karo"), DELITEV_X - 12);
  assert.equal(robRacuna(250, "stolpca"), SREDINA_X - 12);
  assert.equal(robRacuna(450, "stolpca"), 788);
  assert.equal(robRacuna(450, "mm"), 788);
  assert.equal(robRacuna(600, "karo"), 788);
});

test("predloge strani (funkcija 25): Cornell, tedenski plan, laboratorijsko poročilo; vrstice na črtah, stolpci, napisi", async () => {
  const { PAPIRJI, PREDLOGE_STRANI, vrstaPapirja, imaDelitev, delePredloge, naslednjiPapir, CORNELL_X, CORNELL_Y, PLAN_X, CRTE, KARO, nastaviNapisePredlog, napisPredloge } = await import("../public/zvezek/oblike.js");
  const SL = (await import("../public/zvezek/sl.js")).default;
  const { stolpec, rezultatNaCrto } = await import("../public/zvezek/laso.js");
  assert.deepEqual(PREDLOGE_STRANI, ["cornell", "plan", "lab"]);
  assert.ok(PREDLOGE_STRANI.every((p) => PAPIRJI.includes(p)));
  // Cornell in poročilo pišeta v vrstice kot črte, plan je prazen; nobena nima rdeče delitve
  assert.equal(vrstaPapirja("cornell"), "crte");
  assert.equal(vrstaPapirja("lab"), "crte");
  assert.equal(vrstaPapirja("plan"), "prazno");
  assert.ok(PREDLOGE_STRANI.every((p) => !imaDelitev(p)));
  assert.deepEqual(rezultatNaCrto({ x: 300, y: 207, v: 20 }, "cornell"), rezultatNaCrto({ x: 300, y: 207, v: 20 }, "crte"));
  for (const p of PREDLOGE_STRANI) {
    const d = delePredloge(p);
    assert.ok(d.vrstice.length && d.crte.length && d.napisi.length, p);
    // vrstice so na črtah papirja s črtami (Evklidov zapis sede nanje), vse na strani
    if (p !== "plan") assert.ok(d.vrstice.every(([, , y]) => y % CRTE === 0 || y < 3 * CRTE), p);
    assert.ok(d.vrstice.every(([a, b, y]) => a >= 0 && b <= 800 && a < b && y > 0 && y < 1120), p);
    assert.ok(d.crte.every(([a, g, b, h]) => (a === b || g === h) && Math.min(a, b) >= 0 && Math.max(a, b) <= 800 && Math.max(g, h) <= 1120), p);
    assert.ok(d.napisi.every((n) => n.k && n.v >= 10 && n.w > 0 && n.x + n.w <= 800), p);
    // vsak napis ima prevod (brez njega bi napis tiho izginil) in vsaka predloga ime v izbiri papirja
    for (const n of d.napisi) assert.ok(`zv.tplL.${n.k}` in SL, `zv.tplL.${n.k}`);
    assert.ok(`zv.tpl.${p}` in SL, p);
    // napis ne leži na vrstici (vrstica je za učenčevo pisanje)
    for (const n of d.napisi) assert.ok(!d.vrstice.some(([a, b, y]) => n.x < b && n.x + 20 > a && y > n.y - n.v && y < n.y + 2), `${p} ${n.k}`);
  }
  const c = delePredloge("cornell");
  assert.ok(c.crte.some(([a, , b]) => a === CORNELL_X && b === CORNELL_X), "stolpec vprašanj");
  assert.ok(c.crte.some(([, g, , h]) => g === CORNELL_Y && h === CORNELL_Y), "povzetek");
  const pl = delePredloge("plan");
  assert.equal(pl.napisi.filter((n) => /^plan\.d[1-7]$/.test(n.k)).length, 7, "sedem dni");
  const lab = delePredloge("lab");
  assert.equal(lab.mreze.length, 1);
  assert.ok(lab.mreze.every((m) => m.y0 % KARO === 0 && m.y1 % KARO === 0 && m.y1 > m.y0 + 100), "meritve na karu");
  assert.deepEqual(["naslov", "ime", "vaja", "namen", "pripomocki", "postopek", "meritve", "izracun", "ugotovitve"].map((k) => lab.napisi.some((n) => n.k === `lab.${k}`)), Array(9).fill(true));
  assert.deepEqual(delePredloge("karo"), { vrstice: [], mreze: [], crte: [], napisi: [] });
  // stolpci: Cornell levo vprašanja, desno zapiski; plan po stolpcih tabele; poročilo en stolpec
  assert.deepEqual(stolpec({ x0: 40, x1: 120, y0: 300, y1: 330 }, "cornell"), { x0: 20, x1: CORNELL_X });
  assert.deepEqual(stolpec({ x0: 300, x1: 500, y0: 300, y1: 330 }, "cornell"), { x0: CORNELL_X, x1: 800 });
  assert.deepEqual(stolpec({ x0: 200, x1: 300, y0: 300, y1: 320 }, "plan"), { x0: PLAN_X[1], x1: PLAN_X[2] });
  assert.deepEqual(stolpec({ x0: 600, x1: 640, y0: 300, y1: 320 }, "plan"), { x0: PLAN_X[2], x1: 800 }, "čas in opravljeno skupaj");
  assert.deepEqual(stolpec({ x0: 785, x1: 795, y0: 300, y1: 320 }, "plan"), { x0: PLAN_X[2], x1: 800 }, "desni rob k zadnjemu stolpcu");
  assert.deepEqual(stolpec({ x0: 2, x1: 10, y0: 300, y1: 320 }, "plan"), { x0: 0, x1: PLAN_X[1] });
  assert.deepEqual(stolpec({ x0: 300, x1: 500, y0: 1070, y1: 1100 }, "plan"), { x0: 0, x1: 800 }, "opombe čez vso širino");
  assert.deepEqual(stolpec({ x0: 40, x1: 120, y0: 960, y1: 990 }, "cornell"), { x0: 0, x1: 800 }, "povzetek čez vso širino");
  assert.deepEqual(stolpec({ x0: 40, x1: 120, y0: 30, y1: 60 }, "cornell"), { x0: 0, x1: 800 }, "glava čez vso širino");
  // nova stran: Cornell se nadaljuje, za planom in poročilom stran s črtami (ne nov obrazec)
  assert.deepEqual(["cornell", "plan", "lab", "karo", "mm"].map(naslednjiPapir), ["cornell", "crte", "crte", "karo", "mm"]);
  assert.deepEqual(stolpec({ x0: 600, x1: 700 }, "lab"), { x0: 0, x1: 800 });
  // napisi: brez prevoda prazni, s prevodom v jeziku vmesnika
  assert.equal(napisPredloge("cornell.povzetek"), "");
  nastaviNapisePredlog((k) => `[${k}]`);
  assert.equal(napisPredloge("cornell.povzetek"), "[cornell.povzetek]");
  nastaviNapisePredlog(null);
  assert.equal(napisPredloge("cornell.povzetek"), "");
});

test("barva papirja (funkcija 26): na temnem papirju črnilo obdrži odtenek, temno postane svetlo", () => {
  const hsl = (hex) => {
    const n = parseInt(hex.slice(1), 16);
    const [r, g, b] = [(n >> 16) & 255, (n >> 8) & 255, n & 255].map((v) => v / 255);
    const mx = Math.max(r, g, b), mn = Math.min(r, g, b), d = mx - mn;
    let h = 0;
    if (d) h = mx === r ? ((g - b) / d + 6) % 6 : mx === g ? (b - r) / d + 2 : (r - g) / d + 4;
    return { h: h * 60, l: (mx + mn) / 2, d };
  };
  for (const b of Object.values(PERO_BARVE)) {
    const [a, z] = [hsl(b), hsl(crniloNaTemnem(b))];
    assert.ok(z.l >= 0.55, `${b} svetlo na temnem (${z.l})`);
    // pri sivih (malo barve) je odtenek le zaokrožitev
    if (a.d > 0.2) assert.ok(Math.min(Math.abs(a.h - z.h), 360 - Math.abs(a.h - z.h)) < 3, `${b} isti odtenek (${a.h} → ${z.h})`);
  }
  // rdeča z več modre kot zelene (roza) ostane roza, ne postane zelena
  assert.ok(hsl(crniloNaTemnem("#D81B60")).h > 300);
  assert.equal(crniloNaTemnem("#000000"), "#ebebeb");
  assert.equal(crniloNaTemnem("ni barva"), "ni barva");
});

test("velikost strani (funkcija 30): mere, delitev in izhodišče na kvadratkih, tisk v razmerju strani, isto na strežniku", () => {
  assert.deepEqual(FORMATI, FORMATI_STREZNIK);
  assert.deepEqual(mereStrani({}), [800, 1120]);
  assert.deepEqual(mereStrani({ format: "a5l" }), [800, 560]);
  assert.deepEqual(mereStrani({ format: "a3" }), [800, 1120], "neznana velikost: A4 pokončno");
  assert.deepEqual([MAX_W, MAX_H], [1280, 1120]);
  // A4 pokončno kot prej
  assert.equal(delitevX(800), DELITEV_X);
  assert.equal(sredinaX(800), SREDINA_X);
  assert.deepEqual(izhodisce(800, 1120), IZHODISCE);
  for (const [W, H] of Object.values(FORMATI)) {
    assert.equal(W % 20, 0);
    assert.equal(H % 20, 0);
    assert.equal(delitevX(W) % 20, 0);
    assert.ok(delitevX(W) > W / 2 && delitevX(W) < W, String(W));
    assert.deepEqual(izhodisce(W, H).map((v) => v % 20), [0, 0]);
    const svg = svgStrani({ predloga: "koord", format: Object.keys(FORMATI).find((k) => FORMATI[k][0] === W && FORMATI[k][1] === H), poteze: [] });
    assert.ok(svg.includes(`viewBox="0 0 ${W} ${H}"`), svg.slice(0, 120));
  }
});

test("tabla (ideja 44): poteze daleč desno se ne odrežejo, tabla je brez delitve", async () => {
  const { kodiraj, dekodiraj, mejeVsebine, FORMATI } = await import("../public/zvezek/poteza.js");
  const { crtaDelitve, imaDelitev } = await import("../public/zvezek/oblike.js");
  const pts = [[3000, 2200, 0.5], [3100, 2300, 0.5]];
  assert.deepEqual(dekodiraj(kodiraj(pts, mejeVsebine("tabla"))).map(([x, y]) => [x, y]), [[3000, 2200], [3100, 2300]]);
  // navadna stran: kot doslej do roba največje strani (strežnik dlje ne sprejme)
  assert.deepEqual(dekodiraj(kodiraj(pts)).map(([x, y]) => [x, y]), [[1370, 1210], [1370, 1210]]);
  assert.deepEqual(FORMATI.tabla, [3200, 2400]);
  assert.equal(crtaDelitve("karo", 3200), null);
  assert.equal(crtaDelitve("stolpca", 3200), null);
  assert.equal(imaDelitev("karo", 3200), false);
  assert.equal(crtaDelitve("karo", 800), 560);
  assert.equal(crtaDelitve("stolpca", 800), 400);
});

test("tabla (ideja 44): izbor s table na A4, element s table in dva stolpca se ne obrežejo", async () => {
  const { mestoLepljenja, okvirPo, stolpec } = await import("../public/zvezek/laso.js");
  const { zapisElementa, potezeElementa } = await import("../public/zvezek/elementi.js");
  // izbor 500 × 300 daleč desno na tabli, prilepljen na A4: gre na stran (prej je ostal na 2000, 1500 in se ob
  // shranjevanju zdrobil ob rob 1370 × 1210)
  const b = { x0: 2000, y0: 1500, x1: 2500, y1: 1800, w: 500, h: 300 };
  const v = mestoLepljenja(b, null, null, { W: 800, H: 1120 });
  const p = okvirPo(b, v);
  assert.ok(p.x0 >= 0 && p.x1 <= 800 && p.y0 >= 0 && p.y1 <= 1120, JSON.stringify(p));
  assert.equal(v.f, 1, "manjši od strani: brez pomanjšave");
  // večji od strani: pomanjša se, da je ves na strani
  const velik = { x0: 100, y0: 100, x1: 3100, y1: 2300, w: 3000, h: 2200 };
  const v2 = mestoLepljenja(velik, null, null, { W: 800, H: 1120 });
  const p2 = okvirPo(velik, v2);
  assert.ok(v2.f < 0.3 && p2.x0 >= 0 && p2.x1 <= 800 && p2.y1 <= 1120, JSON.stringify(p2));
  // na isti strani kot doslej
  assert.deepEqual([mestoLepljenja({ x0: 100, y0: 100, x1: 200, y1: 150, w: 100, h: 50 }).dx, mestoLepljenja({ x0: 100, y0: 100, x1: 200, y1: 150, w: 100, h: 50 }).dy], [20, 20]);
  // element s table (2000 × 1500): pomanjšan v meje elementa, ne zdrobljen ob rob
  const z = zapisElementa([{ o: "pero", b: "modra", d: 2, pts: [[0, 0, 0.5], [2000, 1500, 0.5]] }]);
  const [[x0, y0], [x1, y1]] = potezeElementa(z)[0].pts;
  assert.deepEqual([x0, y0], [0, 0]);
  assert.ok(Math.abs(x1 / y1 - 2000 / 1500) < 0.01 && x1 <= 1280 && y1 <= 1120, `${x1}, ${y1}`);
  // dva stolpca na tabli: brez delitve, rezultat sme čez vso širino
  assert.deepEqual(stolpec({ x0: 2000, y0: 100, x1: 2100, y1: 150 }, "stolpca", { W: 3200 }), { x0: 0, x1: 3200 });
});
