// Zvezek, neskončna tabla (načrt neskoncna-tabla-nacrt.md, korak 1 »Zapis in strežnik«): obseg ob z negativnim
// izhodiščem, zapis potez in predmetov v njem, rast ob robu (čista funkcija), pf za kopijo na napravi, isto na strežniku.
import test from "node:test";
import assert from "node:assert/strict";
import { FORMATI, IMENA_FORMATOV, imenaFormatov, MAX_W, MAX_H, OB_MAX, OB_MIN, ZACETNI_OB, cistOb, obseg, obsegVsebine, mejeVsebine, kodiraj, dekodiraj, vZapis, izZapisa, rast, pokrijVsebino, potrebenPf, PF, okvirPredmeta, zunajTable } from "../public/zvezek/poteza.js";
import { omejiPremik, mestoLepljenja, faktor } from "../public/zvezek/laso.js";
import { predmetIzZapisa } from "../public/zvezek/evklid.js";
import { FORMATI as FORMATI_STREZNIK, KARO as KARO_STREZNIK, OB_MAX as OB_MAX_STREZNIK, OB_MIN as OB_MIN_STREZNIK, cistOb as cistObStreznik, cistPredmet, mejeVsebine as mejeStreznik } from "../server/zvezek.js";

test("format neskoncna: začetni obseg 3200 × 2400, v izbiri velikosti le s stikalom, navadne meje nespremenjene, isto na strežniku", () => {
  assert.deepEqual(FORMATI.neskoncna, [3200, 2400]);
  assert.deepEqual(FORMATI, FORMATI_STREZNIK);
  assert.ok(!IMENA_FORMATOV.includes("neskoncna"), "le s stikalom (imenaFormatov)");
  assert.equal(imenaFormatov(), IMENA_FORMATOV);
  assert.equal(imenaFormatov(false), IMENA_FORMATOV);
  assert.deepEqual(imenaFormatov(true), [...IMENA_FORMATOV, "neskoncna"]);
  assert.ok(IMENA_FORMATOV.includes("tabla"));
  assert.deepEqual([MAX_W, MAX_H], [1280, 1120]);
  assert.deepEqual(mejeVsebine("neskoncna"), [3200, 2400]);
  assert.deepEqual(mejeStreznik("neskoncna"), [3200, 2400]);
  assert.deepEqual([OB_MAX, OB_MIN], [OB_MAX_STREZNIK, OB_MIN_STREZNIK]);
  assert.deepEqual(ZACETNI_OB, [0, 0, 3200, 2400]);
});

test("cistOb: cela števila na mreži 20, v OB_MAX, vsaj 800 × 800; enako na strežniku", () => {
  const dobri = [[0, 0, 3200, 2400], [-1600, -800, 4000, 2400], [-16000, -16000, 16000, 16000], [0, 0, 800, 800], [-800, -800, 0, 0]];
  const slabi = [undefined, null, "0,0,800,800", [0, 0, 800], [0, 0, 800, 800, 0], [0, 0, 810, 800], [0, 0, 800, 800.5], ["0", 0, 800, 800], [-16020, 0, 800, 800], [0, 0, 16020, 800], [0, 0, 780, 800], [0, 0, 800, 780], [800, 0, 0, 800], [0, 0, NaN, 800]];
  for (const ob of dobri) {
    assert.deepEqual(cistOb(ob), ob, JSON.stringify(ob));
    assert.deepEqual(cistObStreznik(ob), ob, JSON.stringify(ob));
    assert.notEqual(cistOb(ob), ob, "kopija, ne isti seznam");
  }
  for (const ob of slabi) {
    assert.equal(cistOb(ob), null, JSON.stringify(ob));
    assert.equal(cistObStreznik(ob), null, JSON.stringify(ob));
  }
});

test("obseg in obsegVsebine: ob za neskončno tablo (brez veljavnega začetni), sicer [0, 0, W, H]", () => {
  assert.deepEqual(obseg({ format: "neskoncna", ob: [-800, -400, 4000, 2400] }), [-800, -400, 4000, 2400]);
  assert.deepEqual(obseg({ format: "neskoncna" }), [0, 0, 3200, 2400]);
  assert.deepEqual(obseg({ format: "neskoncna", ob: [0, 0, 10, 10] }), [0, 0, 3200, 2400]);
  assert.deepEqual(obseg({ format: "a5l" }), [0, 0, 800, 560]);
  assert.deepEqual(obseg({ format: "tabla", ob: [-800, -400, 4000, 2400] }), [0, 0, 3200, 2400], "ob le na neskončni tabli");
  assert.deepEqual(obseg({}), [0, 0, 800, 1120]);
  assert.deepEqual(obseg(null), [0, 0, 800, 1120]);
  // lega vsebine: navadne strani kot doslej do največje strani, tabla svoja, neskončna tabla ob
  assert.deepEqual(obsegVsebine({ format: "a4" }), [0, 0, 1280, 1120]);
  assert.deepEqual(obsegVsebine({ format: "tabla" }), [0, 0, 3200, 2400]);
  assert.deepEqual(obsegVsebine({ format: "neskoncna", ob: [-800, -400, 4000, 2400] }), [-800, -400, 4000, 2400]);
});

test("kodiraj in dekodiraj z negativnim obsegom: točke v obsegu ostanejo, čez rob se vpnejo na rob + 90", () => {
  const ob = [-1600, -800, 4000, 2400];
  const pts = [[-1500, -700, 0.5], [-1500.25, -699.75, 0.6], [3900, 2300, 0.4]];
  assert.deepEqual(dekodiraj(kodiraj(pts, ob)), pts);
  // čez rob: vpeto na [x0 - 90, x1 + 90] (strežnik sprejme do 100 čez)
  assert.deepEqual(dekodiraj(kodiraj([[-5000, -5000, 0.5], [9000, 9000, 0.5]], ob)).map(([x, y]) => [x, y]), [[-1690, -890], [4090, 2490]]);
  // [W, H] kot doslej (izhodišče 0)
  assert.deepEqual(dekodiraj(kodiraj([[-500, -500, 0.5]], [800, 1120])).map(([x, y]) => [x, y]), [[-90, -90]]);
  assert.deepEqual(kodiraj(pts.slice(0, 1), [0, 0, 800, 1120]), kodiraj(pts.slice(0, 1), [800, 1120]));
  // vZapis in izZapisa s stranjo neskončne table
  const s = { o: "pero", b: "modra", d: 0, pts };
  assert.deepEqual(izZapisa(vZapis(s, obsegVsebine({ format: "neskoncna", ob }))).pts, pts);
});

test("predmet pri negativnih koordinatah: v obsegu ostane (odjemalec in strežnik), sicer ne", () => {
  const ob = [-1600, -800, 4000, 2400];
  const racun = { vrsta: "racun", id: "r1", x: -1500, y: -700, v: 20, vnos: "1+1", c: 0 };
  const oznaka = { vrsta: "oznaka", id: "o1", x: -1500, y: -700, v: 20, vnos: "ponovi", c: 0, ob: [-1550, -750, -1450, -650] };
  for (const p of [racun, oznaka]) {
    assert.deepEqual(predmetIzZapisa(p, mejeVsebine("neskoncna"), ob), p);
    assert.deepEqual(cistPredmet(p, mejeStreznik("neskoncna"), ob), p);
    // brez obsega (navadna stran) ne
    assert.equal(predmetIzZapisa(p, mejeVsebine("a4")), null);
    assert.equal(cistPredmet(p, mejeStreznik("a4")), null);
  }
  assert.equal(predmetIzZapisa({ ...racun, x: -1710 }, mejeVsebine("neskoncna"), ob), null);
  assert.equal(cistPredmet({ ...racun, x: -1710 }, mejeStreznik("neskoncna"), ob), null);
  // velikost predmeta kot na tabli (ne čez ves obseg)
  const graf = { vrsta: "graf", id: "g1", x: 0, y: 0, vnos: "x^2", c: 0, w: 3300, h: 400 };
  assert.equal(predmetIzZapisa(graf, mejeVsebine("neskoncna"), [-16000, -16000, 16000, 16000]), null);
  assert.equal(cistPredmet(graf, mejeStreznik("neskoncna"), [-16000, -16000, 16000, 16000]), null);
});

test("rast: ob robu zraste za korak na mreži 20, nikoli se ne skrči, največ do OB_MAX", () => {
  const ob = [0, 0, 3200, 2400];
  // daleč od robov: isti ob
  assert.equal(rast(ob, { x0: 1000, y0: 1000, x1: 1200, y1: 1200 }), ob);
  // desno in spodaj
  assert.deepEqual(rast(ob, { x0: 2900, y0: 1000, x1: 3050, y1: 1100 }), [0, 0, 4000, 2400]);
  assert.deepEqual(rast(ob, { x0: 1000, y0: 2210, x1: 1100, y1: 2250 }), [0, 0, 3200, 3200]);
  // levo in zgoraj (negativno)
  assert.deepEqual(rast(ob, { x0: 150, y0: 199, x1: 300, y1: 300 }), [-800, -800, 3200, 2400]);
  // meja rob: točno 200 od roba ne raste
  assert.equal(rast(ob, { x0: 200, y0: 200, x1: 3000, y1: 2200 }), ob);
  // okvir daleč čez rob (prilepljeno): do okvirja z robom, na mreži 20
  assert.deepEqual(rast(ob, { x0: 1000, y0: 1000, x1: 5010, y1: 1200 }), [0, 0, 5220, 2400]);
  assert.deepEqual(rast(ob, { x0: -3005, y0: 1000, x1: 1000, y1: 1200 }), [-3220, 0, 3200, 2400]);
  // svoj korak in rob
  assert.deepEqual(rast(ob, { x0: 1000, y0: 1000, x1: 3150, y1: 1200 }, { rob: 100, korak: 400 }), [0, 0, 3600, 2400]);
  // vse na mreži 20 in v OB_MAX
  for (const r of [rast(ob, { x0: -7.5, y0: -13, x1: 3199.9, y1: 2391 }), rast([-15600, -15600, 15600, 15600], { x0: -15590, y0: -15590, x1: 15590, y1: 15590 })]) {
    assert.ok(r.every((v) => Number.isInteger(v) && v % 20 === 0 && Math.abs(v) <= OB_MAX), JSON.stringify(r));
    assert.deepEqual(cistOb(r), r);
  }
  assert.deepEqual(rast([-15600, -15600, 15600, 15600], { x0: -15590, y0: -15590, x1: 15590, y1: 15590 }), [-16000, -16000, 16000, 16000]);
  // na meji: ne raste več (isti ob), drug rob pa še
  const naMeji = [-16000, 0, 16000, 2400];
  assert.deepEqual(rast(naMeji, { x0: -15999, y0: 1000, x1: 15999, y1: 2300 }), [-16000, 0, 16000, 3200]);
  assert.equal(rast(naMeji, { x0: -15999, y0: 1000, x1: 15999, y1: 1100 }), naMeji);
  assert.deepEqual(rast(ob, { x0: 1000, y0: 1000, x1: 3150, y1: 1200 }, { max: 3600 }), [0, 0, 3600, 2400]);
  // nikoli manjši: okvir znotraj večjega obsega ga ne skrči
  const velik = [-4000, -4000, 8000, 8000];
  assert.equal(rast(velik, { x0: 0, y0: 0, x1: 100, y1: 100 }), velik);
  const r = rast(velik, { x0: 7900, y0: 0, x1: 7950, y1: 100 });
  assert.ok(r.every((v, i) => (i < 2 ? v <= velik[i] : v >= velik[i])), JSON.stringify(r));
});

test("pf kopije na napravi: neskončna tabla zahteva 3, tabla 2, druge velikosti 1, A4 nič", () => {
  assert.equal(PF, 3);
  assert.equal(potrebenPf("neskoncna"), 3);
  assert.equal(potrebenPf("tabla"), 2);
  assert.equal(potrebenPf("a5l"), 1);
  assert.equal(potrebenPf("a4"), 0);
  assert.equal(potrebenPf(undefined), 0);
  // kopija starejše aplikacije (pf 2) na neskončni tabli gre v spor, na tabli in drugih ne
  assert.ok(2 < potrebenPf("neskoncna"));
  assert.ok(2 >= potrebenPf("tabla") && 2 >= potrebenPf("siroka"));
});

test("pokrijVsebino: obseg pokrije vse poteze in predmete (mreža 20, navzven), nikoli ne krči, vpet na ±OB_MAX; cez le čez mejo", () => {
  assert.equal(KARO_STREZNIK, 20);
  const ob = [0, 0, 3200, 2400];
  // brez vsebine ali vsebina znotraj: isti ob (ista tabela)
  assert.equal(pokrijVsebino(ob).ob, ob);
  assert.equal(pokrijVsebino(ob, [{ pts: [[10, 10, 0.5]] }], [{ x: 3000, y: 2000, w: 100, h: 100 }]).ob, ob);
  const p = pokrijVsebino(ob, [{ pts: [[-1.5, 5, 0.5], [3201, 2401, 0.5]] }], [{ x: -41, y: 10 }, { x: 3000, y: 100, w: 800, h: 60 }, { x: 0, y: 0, ob: [10, -399, 20, 30] }]);
  assert.deepEqual(p.ob, [-60, -400, 3800, 2420]);
  assert.equal(p.cez, false);
  assert.equal(p.meje, p.ob);
  assert.deepEqual(ob, [0, 0, 3200, 2400], "vhod ni spremenjen");
  assert.ok(cistOb(p.ob));
  // brez -0
  assert.ok(Object.is(pokrijVsebino([0, 0, 3200, 2400], [{ pts: [[-0.5, 1, 0.5]] }]).ob[0], -20));
  // do meje: vpeto, še ne cez (kodiraj ima rob 90)
  const m = pokrijVsebino(ob, [{ pts: [[16080, -16080, 0.5]] }], [{ x: 15000, y: 0, w: 3000 }]);
  assert.deepEqual([m.ob, m.cez], [[0, -16000, 16000, 2400], false]);
  // čez mejo: cez, meje obsegajo vsebino (kopija na napravi ostane cela), ob ostane veljaven
  const c = pokrijVsebino(ob, [{ pts: [[16200, 0, 0.5]] }]);
  assert.equal(c.cez, true);
  assert.deepEqual(c.ob, [0, 0, 16000, 2400]);
  assert.deepEqual(c.meje, [0, 0, 16200, 2400]);
  assert.deepEqual(dekodiraj(kodiraj([[16200, 0, 0.5]], c.meje))[0].slice(0, 2), [16200, 0]);
});

test("korak 4: okvirPredmeta (lega, ob, x + w, y + h) kot pokrijVsebino; zunajTable pri ±OB_MAX z robom 90", () => {
  assert.equal(okvirPredmeta(null), null);
  assert.equal(okvirPredmeta({ x: "1", y: 2 }), null);
  assert.deepEqual(okvirPredmeta({ vrsta: "racun", x: -500, y: 40, v: 20 }), { x0: -500, y0: 40, x1: -500, y1: 40 });
  assert.deepEqual(okvirPredmeta({ vrsta: "graf", x: 100, y: 200, w: 300, h: 240 }), { x0: 100, y0: 200, x1: 400, y1: 440 });
  assert.deepEqual(okvirPredmeta({ vrsta: "oznaka", x: 10, y: 10, w: 80, ob: [-40, -30, 20, 20] }), { x0: -40, y0: -30, x1: 90, y1: 20 });
  // isti okvir, kot ga obseg pokrije ob zapisu (shramba.js): rast do njega ne premakne ničesar
  const p = { vrsta: "graf", x: 3100, y: 2300, w: 300, h: 240 };
  const ob = rast([0, 0, 3200, 2400], okvirPredmeta(p));
  assert.equal(pokrijVsebino(ob, [], [p]).ob, ob, "predmet je že pokrit");
  assert.equal(zunajTable(null), false);
  assert.equal(zunajTable({ x0: -OB_MAX - 90, y0: -OB_MAX - 90, x1: OB_MAX + 90, y1: OB_MAX + 90 }), false);
  for (const b of [{ x0: -OB_MAX - 91, y0: 0, x1: 0, y1: 0 }, { x0: 0, y0: -OB_MAX - 91, x1: 0, y1: 0 }, { x0: 0, y0: 0, x1: OB_MAX + 91, y1: 0 }, { x0: 0, y0: 0, x1: 0, y1: OB_MAX + 91 }]) assert.equal(zunajTable(b), true, JSON.stringify(b));
  // kar zunajTable sprejme, pokrijVsebino pokrije brez »cez«
  assert.equal(pokrijVsebino([0, 0, 3200, 2400], [{ pts: [[OB_MAX + 90, -OB_MAX - 90, 0.5]] }]).cez, false);
  assert.equal(pokrijVsebino([0, 0, 3200, 2400], [{ pts: [[OB_MAX + 91, 0, 0.5]] }]).cez, true);
});

test("korak 4: premik in lepljenje izbora na neskončni tabli do ±OB_MAX (X0, Y0), stran kot prej", () => {
  const m = { X0: -OB_MAX, Y0: -OB_MAX, W: OB_MAX, H: OB_MAX };
  const b = { x0: 100, y0: 100, x1: 200, y1: 150, w: 100, h: 50 };
  // stran: kot prej (levo do 0)
  assert.deepEqual(omejiPremik(b, { ox: 100, oy: 100, f: 1, dx: -500, dy: 0 }), { ox: 100, oy: 100, f: 1, dx: -100, dy: 0 });
  // neskončna tabla: v negativne koordinate, ustavi se pri -OB_MAX in OB_MAX
  assert.equal(omejiPremik(b, { ox: 100, oy: 100, f: 1, dx: -500, dy: -800 }, m).dx, -500);
  assert.equal(omejiPremik(b, { ox: 100, oy: 100, f: 1, dx: -500, dy: -800 }, m).dy, -800);
  assert.equal(omejiPremik(b, { ox: 100, oy: 100, f: 1, dx: -99999, dy: 0 }, m).dx, -OB_MAX - 100);
  assert.equal(omejiPremik(b, { ox: 100, oy: 100, f: 1, dx: 99999, dy: 0 }, m).dx, OB_MAX - 200);
  // povečava ročaja: do OB_MAX, ne do roba začetne table
  assert.ok(faktor({ x0: 3000, y0: 100, x1: 3100, y1: 150, w: 100, h: 50 }, 5000, 1100, m) > 2);
  // lepljenje: ob izvirniku tudi pri negativnih koordinatah (prej bi šlo na stran pri 20, 20)
  const neg = { x0: -900, y0: -700, x1: -800, y1: -650, w: 100, h: 50 };
  assert.deepEqual([mestoLepljenja(neg, null, null, m).dx, mestoLepljenja(neg, null, null, m).dy], [20, 20]);
  assert.deepEqual([mestoLepljenja(neg, -1500, -1200, m).dx, mestoLepljenja(neg, -1500, -1200, m).dy], [-600, -500]);
  const naStran = mestoLepljenja(neg);
  assert.deepEqual([neg.x0 + naStran.dx, neg.y0 + naStran.dy], [20, 20], "stran: kot prej");
});

// Platno, ki le šteje črte (moveTo) in pravokotnike; drugo ne naredi nič.
const stetjePlatna = () => {
  const n = { crte: 0, polja: 0 };
  const c = new Proxy({}, { get: (_, k) => (k === "n" ? n : k === "moveTo" ? () => n.crte++ : k === "fillRect" ? () => n.polja++ : () => {}), set: () => true });
  return c;
};

test("pregled: sličica neskončne table brez okna ne riše pregostih vrstic (črte manj kot 4 točke narazen), stran kot prej", async () => {
  const { risiPapir } = await import("../public/zvezek/stran.js");
  const { CRTE } = await import("../public/zvezek/oblike.js");
  // tabla 32000 × 32000 na sličici 72 točk (dpr 2): vrstice bi bile 0,14 točke narazen, nobena se ne nariše
  const ob = [-OB_MAX, -OB_MAX, OB_MAX, OB_MAX];
  let c = stetjePlatna();
  risiPapir(c, "crte", (ob[2] - ob[0]) / 72 / 2, null, [3200, 2400], ob);
  assert.equal(c.n.crte, 0);
  assert.equal(c.n.polja, 1, "papir");
  // dovolj velika sličica (vrstice vsaj 4 točke narazen): vse vrstice obsega
  c = stetjePlatna();
  risiPapir(c, "crte", CRTE / 4, null, [3200, 2400], [0, 0, 3200, 2400]);
  assert.equal(c.n.crte, 2400 / CRTE + 1);
  // navadna stran brez okna: kot doslej vse vrstice, tudi pregoste
  c = stetjePlatna();
  risiPapir(c, "crte", 20, null, [800, 1120]);
  assert.ok(c.n.crte >= Math.floor(1120 / CRTE) - 2, String(c.n.crte));
  // karo na tabli brez okna: mreža pod 3 točke se že doslej ne riše
  c = stetjePlatna();
  risiPapir(c, "karo", (ob[2] - ob[0]) / 72 / 2, null, [3200, 2400], ob);
  assert.equal(c.n.crte, 0);
});

test("pregled: značka oznake na neskončni tabli tudi pri negativnih koordinatah (v obsegu), stran kot prej", async () => {
  const { mestoOznake } = await import("../public/zvezek/oznake.js");
  const ok = { x0: -1500, y0: -700, x1: -1300, y1: -620 };
  const m = mestoOznake(ok, { w: 100, obseg: [-1600, -800, 3200, 2400] });
  assert.deepEqual([m.x, m.y], [-1500, -700 - 10 - 3]);
  assert.deepEqual(m.ob, [-1500, -700, -1300, -620]);
  // ob levem robu obsega: ne čez rob
  const ob2 = mestoOznake({ x0: -1640, y0: -700, x1: -1500, y1: -620 }, { w: 100, obseg: [-1600, -800, 3200, 2400] });
  assert.ok(ob2.x >= -1598, JSON.stringify(ob2));
  // navadna stran (sirina, visina): kot doslej od x = 2
  const s = mestoOznake({ x0: -20, y0: 300, x1: 200, y1: 360 }, { w: 100, sirina: 800, visina: 1120 });
  assert.deepEqual([s.x, s.y], [2, 300 - 13]);
  assert.deepEqual(mestoOznake({ x0: -20, y0: 300, x1: 200, y1: 360 }, { w: 100, obseg: [0, 0, 800, 1120] }), s);
});

test("korak 7: živi predmeti, elementi in okvir črnila pri negativnih koordinatah; stran kot prej", async () => {
  const { mestoGrafa, rezultatNaCrto, grafNaKaro, mestoRezultata } = await import("../public/zvezek/laso.js");
  const { zapisElementa, potezeElementa } = await import("../public/zvezek/elementi.js");
  const { okvirCrnila, obmocjeCrnila } = await import("../public/zvezek/poteza.js");
  const ob = [-1600, -800, 3200, 2400], st = { x0: ob[0], x1: ob[2], H: ob[3], Y0: ob[1] };
  // graf nad izborom ob zgornjem robu obsega: do zgornjega roba obsega, ne do 0
  const ok = { x0: -1500, y0: -700, x1: -1300, y1: 2380, w: 200, h: 3080 };
  assert.equal(mestoGrafa(ok, { w: 360, h: 260, W: st.x1, H: st.H, x0: st.x0, Y0: st.Y0 }).y, -800 + 12);
  assert.equal(mestoGrafa(ok, { w: 360, h: 260 }).y, 12, "stran kot prej");
  // levo od 0: graf in rezultat ostaneta ob izboru
  const levo = { x0: -1500, y0: -600, x1: -1300, y1: -560, w: 200, h: 40 };
  const g = grafNaKaro(mestoGrafa(levo, { w: 360, h: 260, W: st.x1, H: st.H, x0: st.x0, Y0: st.Y0 }), "karo", { W: st.x1, H: st.H, x0: st.x0, Y0: st.Y0 });
  assert.deepEqual([g.x, g.y], [-1500, -540]);
  const m = mestoRezultata(levo, 80, { W: st.x1, H: st.H, x0: st.x0 });
  assert.deepEqual([m.x, m.y], [-1300 + 12, -580]);
  const r = rezultatNaCrto({ x: m.x, y: m.y, v: 30 }, "karo", { W: st.x1, H: st.H, x0: st.x0, Y0: st.Y0, sirina: 80 });
  assert.ok(r.x >= -1300 && r.x <= -1260 && r.y < -540 && r.y > -620, JSON.stringify(r));
  // na vrhu obsega: črta kara ne pod 0 (kot na strani), ampak pod zgornjim robom obsega
  const vrh = rezultatNaCrto({ x: -1000, y: -790, v: 20 }, "karo", { W: st.x1, H: st.H, x0: st.x0, Y0: st.Y0 });
  assert.ok(vrh.y < -740, JSON.stringify(vrh));
  assert.ok(rezultatNaCrto({ x: 100, y: 0, v: 20 }, "karo").y > 0, "stran kot prej");
  assert.ok(rezultatNaCrto({ x: -1000, y: -790, v: 20 }, "crte", { W: st.x1, H: st.H, x0: st.x0, Y0: st.Y0 }).y < -740);
  // element iz izbora pri negativnih koordinatah: v izhodišče (strežnik ga sprejme v mejah A4)
  const el = potezeElementa(zapisElementa([{ o: "pero", b: "modra", d: 0, pts: [[-1500, -700, 0.5], [-1400, -650, 0.5]] }]));
  assert.deepEqual(el[0].pts.map(([x, y]) => [x, y]), [[0, 0], [100, 50]]);
  // okvir črnila: poteze z debelino in predmeti, v obsegu; območje z robom in najmanjšo velikostjo, v obsegu
  const tabla = { format: "neskoncna", ob, poteze: [{ o: "pero", b: "modra", d: 0, pts: [[-1500, -700, 0.5], [-1400, -650, 0.5]] }], predmeti: [{ vrsta: "graf", x: 900, y: 1000, w: 360, h: 260 }] };
  const b = okvirCrnila(tabla);
  assert.ok(b[0] < -1500 && b[0] > -1505 && b[1] < -700 && b[2] === 1260 && b[3] === 1260, JSON.stringify(b));
  assert.equal(okvirCrnila({ ...tabla, poteze: [], predmeti: [] }), null);
  assert.deepEqual(obmocjeCrnila({ ...tabla, poteze: [], predmeti: [] }), ob, "brez črnila ves obseg");
  const o = obmocjeCrnila({ ...tabla, predmeti: [] }, { rob: 40, min: [800, 600] });
  assert.deepEqual(o, [-1600, -800, -800, -200], "najmanj 800 × 600, premaknjeno v obseg");
  assert.deepEqual(obmocjeCrnila({ format: "a4", poteze: tabla.poteze }), [0, 0, 800, 1120], "stran: vsa stran");
});

test("pregled ravni podrobnosti: slika črnila čez okvir potez (ne ves obseg), le dovolj ostra, nova poteza zunaj okvirja jo izriše na novo, sprostitev", async () => {
  const { slikaCrnila, sprostiSlike, LOD } = await import("../public/zvezek/stran.js");
  const g = globalThis;
  const prej = { document: g.document, Path2D: g.Path2D };
  const ctx = () => new Proxy({}, { get: (o, k) => (k in o ? o[k] : () => ({ addColorStop() {} })), set: (o, k, v) => ((o[k] = v), true) });
  let platen = 0;
  g.document = { createElement: () => (platen++, { width: 0, height: 0, getContext: ctx }) };
  g.Path2D = class {
    constructor() {
      return new Proxy({}, { get: () => () => {} });
    }
  };
  try {
    assert.equal(LOD.ostrina, 1.5);
    const M = OB_MAX;
    const crta = (x, y) => ({ o: "pero", b: "modra", d: 1, pts: [[x, y, 0.5], [x + 60, y + 20, 0.5]], okvir: { x0: x, y0: y, x1: x + 60, y1: y + 20 } });
    // 250 potez v pasu 2000 × 1000 na tabli 32000 × 32000
    const st = { format: "neskoncna", ob: [-M, -M, M, M], predloga: "karo", poteze: Array.from({ length: 250 }, (_, k) => crta((k % 25) * 80, Math.floor(k / 25) * 100)), predmeti: [] };
    const slike = new Map();
    // prenizko merilo (povečava zaslona 0,3 · dpr 3 = 0,9 > 1,5 · 0,064 pri vsem obsegu): s sliko čez okvir potez gre
    const L = slikaCrnila(slike, st, 0.9);
    assert.ok(L, "slika čez okvir potez je dovolj ostra");
    const [X0, Y0, X1, Y1] = L.ob;
    assert.ok(X0 >= -LOD.rob - 10 && X1 <= 2000 + LOD.rob && Y0 >= -LOD.rob - 10 && Y1 <= 1000 + LOD.rob, JSON.stringify(L.ob));
    assert.ok(L.k > 0.8 && Math.max(L.cv.width, L.cv.height) <= LOD.px, `merilo ${L.k}`);
    // premalo ostra (povečava zaslona nad 1,5 × merilo slike): null, poteza za potezo
    assert.equal(slikaCrnila(slike, st, 1.5 * L.k + 0.01), null);
    const k0 = L.k;
    // nova poteza v okvirju: dopolni (isto območje); zunaj: na novo čez večji okvir (manjše merilo)
    st.poteze.push(crta(500, 500));
    assert.equal(slikaCrnila(slike, st, 0.5), L);
    assert.deepEqual(L.ob, [X0, Y0, X1, Y1]);
    st.poteze.push(crta(9000, 9000));
    assert.equal(slikaCrnila(slike, st, 0.1), L);
    assert.ok(L.ob[2] > 9000 && L.k < k0, JSON.stringify(L.ob));
    // brez slike, ko bi bila tudi nova premalo ostra: nobenega novega platna
    const n = platen;
    const druga = { ...st, poteze: [crta(-M + 100, -M + 100), ...st.poteze] };
    assert.equal(slikaCrnila(slike, druga, 0.5), null);
    assert.equal(platen, n);
    // sprostitev ene strani in vseh
    sprostiSlike(slike, druga);
    assert.equal(slike.size, 1);
    sprostiSlike(slike);
    assert.deepEqual([slike.size, L.cv.width, L.cv.height], [0, 0, 0]);
  } finally {
    for (const [k, v] of Object.entries(prej))
      if (v === undefined) delete g[k];
      else g[k] = v;
  }
});

test("pregled sličice: predpomnjena sličica velike strani se ob drugem jeziku napisov predloge izriše na novo", async () => {
  const { narisiSlicico, SLICICA_POTEZ } = await import("../public/zvezek/stran.js");
  const { nastaviNapisePredlog } = await import("../public/zvezek/oblike.js");
  const g = globalThis;
  const prej = { document: g.document, Path2D: g.Path2D, devicePixelRatio: g.devicePixelRatio };
  const ctx = () => new Proxy({}, { get: (o, k) => (k in o ? o[k] : () => ({ addColorStop() {} })), set: (o, k, v) => ((o[k] = v), true) });
  const platno = () => ({ width: 0, height: 0, clientWidth: 72, clientHeight: 100, dataset: {}, getContext: ctx });
  g.document = { createElement: platno };
  g.devicePixelRatio = 1;
  g.Path2D = class {
    constructor() {
      return new Proxy({}, { get: () => () => {} });
    }
  };
  try {
    const stran = { predloga: "cornell", poteze: Array.from({ length: SLICICA_POTEZ + 1 }, (_, k) => ({ o: "pero", b: "modra", d: 0, pts: [[k % 700, k % 1000, 0.5]] })), predmeti: [] };
    const cv = platno();
    nastaviNapisePredlog((k) => `sl:${k}`);
    narisiSlicico(cv, stran);
    narisiSlicico(cv, stran);
    assert.equal(cv.dataset.predpomnjena, "1", "isti jezik: iz predpomnilnika");
    nastaviNapisePredlog((k) => `en:${k}`);
    narisiSlicico(cv, stran);
    assert.equal(cv.dataset.predpomnjena, undefined, "drug jezik napisov: na novo");
    narisiSlicico(cv, stran);
    assert.equal(cv.dataset.predpomnjena, "1");
  } finally {
    nastaviNapisePredlog(null);
    for (const [k, v] of Object.entries(prej))
      if (v === undefined) delete g[k];
      else g[k] = v;
  }
});
