// Zravnaj rokopis (ideja 47): public/zvezek/zravnaj.js
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";

const { zravnajRokopis, naklonTock, vrsticeRokopisa, korakCrt } = await import("../public/zvezek/zravnaj.js");
const { okvir } = await import("../public/zvezek/poteza.js");

const RAD = Math.PI / 180;
// znak: cikcak od vrha do osnovnice (yTop, yBot), širok w; točke imajo pritisk 0,5
const g = (x, yTop, yBot, w = 10) => ({ o: "pero", b: "modra", d: 2, pts: Array.from({ length: 11 }, (_, k) => [x + (w * k) / 10, yBot - (yBot - yTop) * Math.abs(Math.cos((Math.PI * k) / 10)), 0.5]) });
const crta = (x0, x1, y, o = {}) => ({ o: "pero", b: "modra", d: 2, ...o, pts: [[x0, y, 0.5], [(x0 + x1) / 2, y + 0.3, 0.5], [x1, y, 0.5]] });
const pika = (x, y) => ({ o: "pero", b: "modra", d: 2, pts: [[x, y, 0.5], [x + 0.6, y + 0.4, 0.5]] });
// beseda n črk z osnovnico y, višina h
const beseda = (x, y, n, h = 16, w = 10, raz = 4) => Array.from({ length: n }, (_, i) => g(x + i * (w + raz), y - h, y, w));
const zasukaj = (arr, cx, cy, kot) => arr.map((s) => ({ ...s, pts: s.pts.map(([x, y, ...r]) => [cx + (x - cx) * Math.cos(kot * RAD) - (y - cy) * Math.sin(kot * RAD), cy + (x - cx) * Math.sin(kot * RAD) + (y - cy) * Math.cos(kot * RAD), ...r]) }));
const ok = (s) => okvir(s.pts);
const dno = (arr) => arr.map((s) => ok(s).y1);
const razpon = (a) => Math.max(...a) - Math.min(...a);
const nespremenjen = (r, od, do_) => r.nove.slice(od, do_).every((s, i) => s === r.vhod[od + i]);
const zravnaj = (vhod, opt) => ({ ...zravnajRokopis(vhod, opt), vhod });

test("poševna vrstica na papirju s črtami postane vodoravna, osnovnica tik nad črto; ponovno nič", () => {
  const v = zasukaj(beseda(100, 205, 12), 100, 205, 6);
  assert.ok(razpon(dno(v)) > 15, "pred: poševno");
  const r = zravnaj(v, { predloga: "crte" });
  assert.equal(r.spremenjenih, v.length);
  assert.ok(razpon(dno(r.nove)) < 1.5, `po: razpon dna ${razpon(dno(r.nove))}`);
  const y = dno(r.nove)[0];
  assert.ok(Math.abs((y + 2) / 30 - Math.round((y + 2) / 30)) < 0.05, `osnovnica ${y}`);
  assert.equal(r.nove[0].pts[0][2], 0.5, "pritisk ostane");
  assert.equal(zravnajRokopis(r.nove, { predloga: "crte" }).spremenjenih, 0, "ponovljen ukaz");
});

test("ravna vrstica z mešano višino črk (x in f, 3) se ne nagne", () => {
  const v = [...beseda(100, 208, 8, 10), ...beseda(212, 208, 6, 17)];
  for (const p of ["crte", "prazno"]) assert.equal(zravnajRokopis(v, { predloga: p }).spremenjenih, 0, p);
});

test("pike nad i, meje integrala in eksponent z razmikom ostanejo ob svoji črki", () => {
  // i-ji z višino 10 in pikami 15 nad osnovnico
  const vr = [];
  for (let i = 0; i < 10; i++) vr.push(g(100 + i * 14, 198, 208, 10));
  const pike = [1, 4, 7].map((i) => pika(104 + i * 14, 192));
  const v = zasukaj([...vr, ...pike], 100, 208, 4);
  for (const p of ["crte", "karo"]) {
    const r = zravnajRokopis(v, { predloga: p });
    for (const [k, i] of [[10, 1], [11, 4], [12, 7]]) {
      const raz = ok(r.nove[k]).y1 - ok(r.nove[i]).y0;
      assert.ok(raz < -3 && raz > -9, `${p}: pika nad i ${raz}`);
    }
  }
  // integral (visok 40) z mejama nad in pod njim, nato zapis
  const int = g(100, 180, 220, 8);
  const zg = g(110, 166, 176, 6), sp = g(96, 222, 232, 6);
  const vrsta = beseda(120, 208, 6);
  const v2 = [int, zg, sp, ...vrsta];
  const r2 = zravnajRokopis(zasukaj(v2, 100, 208, 3), { predloga: "crte" });
  const [a, b, c] = [0, 1, 2].map((i) => ok(r2.nove[i]));
  assert.ok(b.y1 < a.y0 + 2 && c.y0 > a.y1 - 2, "meji ostaneta nad in pod integralom");
  // e^(2x+1): eksponent (višina 10 od 16) z razmikom 12 ostane dvignjen
  const e = [g(100, 192, 208), ...beseda(122, 196, 4, 10, 7, 3), ...beseda(190, 208, 5)];
  const r3 = zravnajRokopis(e, { predloga: "prazno" });
  assert.ok(ok(r3.nove[1]).y1 < 199, `eksponent ostane zgoraj: ${ok(r3.nove[1]).y1}`);
});

test("ulomki v zaporednih vrsticah (razmik 30) ostanejo celi in vsak v svoji vrstici", () => {
  const v = [];
  for (let r = 0; r < 3; r++) {
    const y = 118 + r * 30;
    v.push(...beseda(40, y, 2), crta(75, 105, y - 7), ...beseda(78, y - 11, 2, 10, 8), ...beseda(78, y + 13, 2, 10, 8), ...beseda(115, y, 4));
  }
  const vrstice = vrsticeRokopisa(v.map((s) => ({ s, b: ok(s) })), 16);
  assert.equal(vrstice.length, 3);
  const r = zravnajRokopis(zasukaj(v, 40, 150, 2), { predloga: "crte" });
  for (let k = 0; k < 3; k++) {
    const i = k * 11;
    const bar = ok(r.nove[i + 2]), num = ok(r.nove[i + 3]), den = ok(r.nove[i + 5]);
    assert.ok(num.y1 < bar.y0 && den.y0 > bar.y1 && den.y0 - bar.y1 < 12, `ulomek ${k}`);
  }
});

test("skica ostane: lik z ravnilom, graf s koordinatnimi osmi, poševna puščica (in oznake ob njej)", () => {
  const seg = (a, b) => ({ o: "pero", b: "modra", d: 2, r: 1, pts: Array.from({ length: 6 }, (_, k) => [a[0] + ((b[0] - a[0]) * k) / 5, a[1] + ((b[1] - a[1]) * k) / 5, 0.5]) });
  const A = [100, 300], B = [300, 321], C = [170, 180];
  const lik = [seg(A, B), seg(B, C), seg(C, A), g(88, 305, 320), g(305, 325, 340), g(165, 160, 176), g(195, 320, 334, 8)];
  for (const p of ["prazno", "karo", "crte", "sirok"]) {
    const r = zravnaj(lik, { predloga: p });
    assert.equal(r.spremenjenih, 0, p);
    assert.ok(r.skic > 0);
  }
  const graf = [seg([40, 300], [400, 300]), seg([200, 100], [200, 460]), crta(60, 380, 0, { pts: [[60, 380, 0.5], [380, 300, 0.5]] }), g(404, 290, 302, 8), g(206, 96, 108, 8)];
  assert.equal(zravnajRokopis(graf, { predloga: "koord" }).spremenjenih, 0);
});

test("naslov nad prvo črto in vrstica pod trakom ostaneta; zasedena črta in dva stolpca", () => {
  const naslov = beseda(60, 50, 6), prva = beseda(60, 88, 8);
  const r = zravnaj([...naslov, ...prva], { predloga: "crte" });
  assert.ok(nespremenjen(r, 0, 6), "naslov ostane");
  assert.ok(Math.abs(Math.max(...dno(r.nove.slice(6))) - 88) < 0.5, "prva vrstica na črti 90");
  // trak čez vrstico: vrstica ostane (rešitev ne pride izpod traku)
  const v = zasukaj(beseda(100, 205, 10), 100, 205, 5);
  const trak = { o: "trak", b: "rumena", d: 20, pts: [[90, 205], [260, 215]] };
  assert.equal(zravnajRokopis(v, { predloga: "crte", ostale: [trak] }).spremenjenih, 0);
  // črta 210 je pod izborom zasedena z zapisom zunaj izbora: vrstica gre na naslednjo prosto (240), ne čez zapis
  const zunaj = beseda(150, 208, 3);
  const r2 = zravnajRokopis(beseda(100, 220, 8), { predloga: "crte", ostale: zunaj });
  assert.ok(Math.abs(Math.max(...dno(r2.nove)) - 238) < 0.5, `${Math.max(...dno(r2.nove))}`);
  // zapis drugje na isti črti (črka, ki je laso ni zajel, opomba desno) je ne zasede
  const r3 = zravnajRokopis(beseda(100, 213, 8), { predloga: "crte", ostale: [...beseda(212, 208, 1), ...beseda(400, 208, 3)] });
  assert.ok(Math.abs(Math.max(...dno(r3.nove)) - 208) < 0.5, `zgrešena črka: ${Math.max(...dno(r3.nove))}`);
  // stranski račun desno od delitve je svoja vrstica (ne poravna se na glavno)
  const levo = beseda(100, 208, 10), desno = beseda(580, 216, 4);
  const st = vrsticeRokopisa([...levo, ...desno].map((s) => ({ s, b: ok(s) })), 16, { delitev: 560 });
  assert.equal(st.length, 2);
});

test("podčrtan rezultat in kratka vrstica pod njim nista ulomek; na karu se vrstici ne prekrivata", () => {
  const v = [...beseda(40, 200, 4), crta(40, 140, 206), ...beseda(60, 226, 2)];
  const st = vrsticeRokopisa(v.map((s) => ({ s, b: ok(s) })), 16);
  assert.equal(st.length, 2);
  // pisava 20 na karu 20: vrstici z razmikom 32 po zravnavi ne prideta druga na drugo
  const a = zasukaj(beseda(60, 208, 8, 20, 12), 60, 208, 3), b = zasukaj(beseda(60, 240, 6, 20, 12), 60, 240, -2);
  const r = zravnajRokopis([...a, ...b], { predloga: "karo" });
  const dnoA = Math.max(...dno(r.nove.slice(0, 8))), vrhB = Math.min(...r.nove.slice(8).map((s) => ok(s).y0));
  assert.ok(vrhB > dnoA, `${dnoA} ${vrhB}`);
});

test("resnične poteze iz brskalnika (iPad): funkcija, ulomek, izpeljava, skica", () => {
  const s = JSON.parse(fs.readFileSync(new URL("./fixtures/zvezek-zravnaj-ipad.json", import.meta.url), "utf8"));
  for (const p of ["crte", "karo", "sirok", "prazno", "cornell"]) {
    const r = zravnaj(s, { predloga: p, delitev: p === "prazno" || p === "cornell" ? null : 560 });
    // funkcija f(x) = x² + 3x − 4 (poteze 0–17) je po zravnavi vodoravna
    const t = (arr) => arr.slice(0, 18).filter((q) => ok(q).h >= 10).map((q) => q.pts.reduce((a, b) => (b[1] > a[1] ? b : a)));
    assert.ok(Math.abs(naklonTock(t(s), 10)) > 2, "pred: poševno");
    assert.ok(Math.abs(naklonTock(t(r.nove), 10)) < 0.8, `${p}: ${naklonTock(t(r.nove), 10)}`);
    // ulomek (18–34) ostane enak, le premaknjen
    const o0 = okvir(s.slice(18, 35).flatMap((q) => q.pts)), o1 = okvir(r.nove.slice(18, 35).flatMap((q) => q.pts));
    // (zasuk vrstice spremeni okvir ulomka za največ točko ali dve)
    assert.ok(Math.abs(o0.w - o1.w) < 2 && Math.abs(o0.h - o1.h) < 2, `${p}: ulomek`);
    // skica (56–59: lik, črta z ravnilom in oznaka ob njej) ostane nespremenjena; 51–55 je vrstica »x = 4«
    assert.ok(nespremenjen(r, 56, 60), `${p}: skica`);
    assert.equal(zravnajRokopis(r.nove, { predloga: p, delitev: p === "prazno" || p === "cornell" ? null : 560 }).spremenjenih, 0, `${p}: ponovno`);
  }
  assert.equal(korakCrt("crte"), 30);
  assert.equal(korakCrt("karo"), 20);
  assert.equal(korakCrt("sirok"), 40);
  assert.equal(korakCrt("cornell"), 0, "predloge imajo svoje vrstice");
  assert.equal(korakCrt("prazno"), 0);
});

test("drugi pregled: izbor brez skice (iPad), ravne vrstice različnih dolžin, male črke, kratki ulomki, stolpca, sistem", () => {
  // resnične poteze brez skice: f(x) vodoravna, drugi pritisk ne spremeni ničesar (prej skupni naklon vseh vrstic)
  const ipad = JSON.parse(fs.readFileSync(new URL("./fixtures/zvezek-zravnaj-ipad.json", import.meta.url), "utf8")).slice(0, 55);
  for (const p of ["crte", "karo", "prazno"]) {
    const r = zravnajRokopis(ipad, { predloga: p });
    const t = r.nove.slice(0, 18).filter((q) => ok(q).h >= 10).map((q) => q.pts.reduce((a, b) => (b[1] > a[1] ? b : a)));
    assert.ok(Math.abs(naklonTock(t, 10)) < 0.8, `${p}: f(x) ${naklonTock(t, 10)}`);
    assert.equal(zravnajRokopis(r.nove, { predloga: p }).spremenjenih, 0, `${p}: drugič`);
  }
  // ravne vrstice vse krajše (12, 6, 3 črke) ostanejo
  const padajo = [...beseda(60, 208, 12), ...beseda(60, 238, 6), ...beseda(60, 268, 3)];
  for (const p of ["crte", "prazno"]) assert.equal(zravnajRokopis(padajo, { predloga: p }).spremenjenih, 0, p);
  // male črke (višina x) med velikimi: ravna vrstica se ne nagne; vrstica le iz malih črk je svoja vrstica
  const mesano = Array.from({ length: 12 }, (_, i) => g(60 + i * 14, i % 3 ? 200 : 192, 208));
  assert.equal(zravnajRokopis(mesano, { predloga: "crte" }).spremenjenih, 0, "mešane višine");
  const male = Array.from({ length: 6 }, (_, i) => g(60 + i * 14, 230, 238));
  assert.equal(vrsticeRokopisa([...mesano, ...male].map((s) => ({ s, b: ok(s) })), 16).length, 2, "»x = a + c« ostane svoja vrstica");
  // kratek ulomek ½ (črta čez eno števko) je celota: števec in imenovalec ostaneta ob črti
  const pol = [...beseda(60, 220, 2), g(100, 201, 211, 8), crta(98, 111, 214), g(100, 217, 227, 8), ...beseda(122, 220, 2)];
  const st = vrsticeRokopisa(pol.map((s) => ({ s, b: ok(s) })), 16);
  assert.equal(st.length, 1);
  assert.equal(st[0].deli.filter((d) => d.u).length, 3, "števec, črta, imenovalec");
  const rp = zravnajRokopis(zasukaj(pol, 60, 220, 4), { predloga: "crte" });
  const sredina = (s) => (ok(s).x0 + ok(s).x1) / 2;
  assert.ok(Math.abs(sredina(rp.nove[2]) - sredina(rp.nove[3])) < 1.5 && Math.abs(sredina(rp.nove[4]) - sredina(rp.nove[3])) < 1.5, "ulomek cel");
  assert.ok(ok(rp.nove[2]).y1 < ok(rp.nove[3]).y0 && ok(rp.nove[4]).y0 > ok(rp.nove[3]).y1, "števec nad, imenovalec pod črto");
  // dva stolpca v isti višini (delitev 560): vsak na svoje črte, levi ne zasede črt desnemu
  const stolpca = [0, 1, 2].flatMap((i) => [...zasukaj(beseda(60, 209 + 40 * i, 8), 60, 209 + 40 * i, 2), ...zasukaj(beseda(600, 211 + 40 * i, 6), 600, 211 + 40 * i, -2)]);
  const rs = zravnajRokopis(stolpca, { predloga: "crte", delitev: 560 });
  for (let i = 0; i < 3; i++) {
    const L = Math.max(...dno(rs.nove.slice(14 * i, 14 * i + 8))), D = Math.max(...dno(rs.nove.slice(14 * i + 8, 14 * i + 14)));
    assert.ok(Math.abs(L - D) < 0.5, `vrstica ${i}: levo ${L}, desno ${D}`);
  }
  assert.equal(zravnajRokopis(rs.nove, { predloga: "crte", delitev: 560 }).spremenjenih, 0, "stolpca drugič");
  // sistem enačb z zavitim oklepajem ostane cel
  const oklepaj = { o: "pero", b: "modra", d: 2, pts: [[60, 190, 0.5], [54, 196, 0.5], [55, 210, 0.5], [49, 215, 0.5], [55, 220, 0.5], [54, 234, 0.5], [60, 240, 0.5]] };
  const sistem = [oklepaj, ...zasukaj(beseda(66, 208, 5), 66, 208, 3), ...zasukaj(beseda(66, 236, 5), 66, 236, -3)];
  assert.equal(zravnajRokopis(sistem, { predloga: "crte" }).spremenjenih, 0, "sistem");
});

test("dva bloka drug ob drugem (račun levo, opomba desno) se ne porivata navzdol; drugi pritisk nič", () => {
  const v = [];
  for (let i = 0; i < 4; i++) v.push(...beseda(40, 118 + 30 * i + (i % 2 ? 3 : -1), 8), ...beseda(300, 123 + 30 * i, 8));
  const r = zravnajRokopis(v, { predloga: "crte" });
  for (let i = 0; i < 4; i++) {
    const levo = r.nove.slice(i * 16, i * 16 + 8), desno = r.nove.slice(i * 16 + 8, i * 16 + 16);
    assert.equal(Math.max(...dno(levo)), 118 + 30 * i, `levo ${i}`);
    assert.equal(Math.max(...dno(desno)), 118 + 30 * i, `desno ${i}`);
  }
  assert.equal(zravnajRokopis(r.nove, { predloga: "crte" }).spremenjenih, 0);
});

test("1800 potez v 30 vrsticah je hitro", () => {
  const v = [];
  for (let r = 0; r < 30; r++) v.push(...zasukaj(beseda(40, 120 + r * 30, 60, 16, 8, 3), 40, 120 + r * 30, (r % 5) - 2));
  // Najkrajši od največ petih zagonov: drugi testi na istem procesorju čas lahko le podaljšajo (CI 424–570 ms, sam 60–120 ms),
  // počasnejši algoritem pa podaljša vse. Meja ostane 400 ms.
  let ms = Infinity;
  for (let i = 0; i < 5 && ms >= 400; i++) {
    const t0 = performance.now();
    const { vrstic } = zravnajRokopis(v, { predloga: "crte", H: 1120 });
    ms = Math.min(ms, performance.now() - t0);
    assert.ok(vrstic >= 25, `vrstic ${vrstic}`);
  }
  assert.ok(ms < 400, `${ms} ms (manjše je boljše)`);
});

test("neskončna tabla: zravnava pripne na črte čez ves obseg (negativni y, brez glave, pod višino A4); stran kot doslej", async () => {
  const { prvaCrta } = await import("../public/zvezek/zravnaj.js");
  // prva črta: stran pod glavo (črte) ali prva črta mreže; tabla prva črta pod zgornjim robom obsega
  assert.deepEqual([prvaCrta("crte", 30), prvaCrta("karo", 20), prvaCrta("crte", 30, -800), prvaCrta("karo", 20, -800), prvaCrta("crte", 30, 0)], [90, 20, -780, -780, 30]);
  const tabla = { Y0: -800, H: 2400 };
  // osnovnica tik nad črto (nadCrto 2): črte na večkratnikih razmika čez ves obseg, kot jih nariše risiPapir
  const pricakovano = { crte: { [-605]: -602, 47: 58, 1997: 2008 }, karo: { [-605]: -602, 47: 58, 1997: 1998 } };
  for (const predloga of ["crte", "karo"])
    for (const y of [-605, 47, 1997]) {
      const v = zasukaj(beseda(100, y, 12), 100, y, 6);
      const r = zravnajRokopis(v, { predloga, ...tabla });
      assert.ok(razpon(dno(r.nove)) < 1.5, `${predloga} ${y}: vodoravno`);
      assert.equal(Math.round(dno(r.nove)[0]), pricakovano[predloga][y], `${predloga} ${y}: na črti`);
      assert.equal(zravnajRokopis(r.nove, { predloga, ...tabla }).spremenjenih, 0, `${predloga} ${y}: ponovljen ukaz`);
      // stran (brez Y0, H 1120): nad glavo, nad stranjo in pod dnom se ne pripne (le zravna), kot doslej
      const s = zravnajRokopis(v, { predloga, H: 1120 });
      if (predloga === "crte" || y !== 47) assert.notEqual(Math.round(dno(s.nove)[0]), pricakovano[predloga][y], `stran ${predloga} ${y}`);
    }
});

test("AUDIT-305: zravnava na zadnji črti strani ne potisne repka črke čez spodnji rob", () => {
  // črtana A4 (H 1120): osnovnica 1096, ena črka z repkom do 1116; brez varovala bi šla na črto 1108 (repek do 1128)
  for (const [osn, rep] of [[1096, 20], [1096, 10], [1100, 10], [976, 10]]) {
    const poteze = Array.from({ length: 8 }, (_, i) => {
      const e = i === 3 ? rep : 0;
      return { o: "pero", b: "crna", d: 1, w: 3, pts: Array.from({ length: 9 }, (_, k) => [40 + 28 * i + 2.5 * k, osn + e - (18 + e) * Math.abs(Math.cos((Math.PI * k) / 8)), 0.5]) };
    });
    const r = zravnajRokopis(poteze, { predloga: "crte", H: 1120 });
    const dno = Math.max(...r.nove.flatMap((s) => s.pts.map((p) => p[1])));
    assert.ok(dno <= 1120, `osnovnica ${osn}, repek ${rep}: dno ${dno} na strani`);
  }
});
