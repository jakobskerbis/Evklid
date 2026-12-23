// PDF in tisk (ideja 17): stran kot vektorska slika SVG (papir, označevalnik pod črnilom, barve kot na platnu), okence.
import { test } from "node:test";
import assert from "node:assert/strict";
import { svgStrani, potSvg, htmlIzvoza } from "../public/zvezek/tisk.js";
import { PERO_BARVE, OZN_BARVA } from "../public/zvezek/poteza.js";

const crta = (a, b, n = 8) => Array.from({ length: n + 1 }, (_, i) => [a[0] + ((b[0] - a[0]) * i) / n, a[1] + ((b[1] - a[1]) * i) / n, 0.6]);

test("svg strani: predloga, poteze v pravem vrstnem redu in barvah, pot za piko", () => {
  const poteze = [
    { o: "pero", b: "rdeca", d: 0, pts: crta([100, 100], [300, 140]) },
    { o: "oznacevalec", b: "rumena", d: 1, pts: crta([90, 120], [310, 120]) },
    { o: "pero", b: "modra", d: 1, r: 1, pts: [[100, 300], [500, 300]] },
    { o: "pero", b: "<script>", d: 0, pts: crta([100, 400], [200, 420]) },
  ];
  const svg = svgStrani({ predloga: "karo", poteze });
  assert.ok(svg.startsWith("<svg") && svg.includes('viewBox="0 0 800 1120"'));
  assert.ok(svg.includes("M560 0V1120"), "delitev strani");
  assert.ok(svg.indexOf(OZN_BARVA) < svg.indexOf(PERO_BARVE.rdeca), "označevalnik pod črnilom");
  assert.ok(svg.includes(`stroke="${PERO_BARVE.modra}"`) && svg.includes('stroke-linecap="round"'), "ravna črta je črta");
  assert.ok(svg.includes(`fill="${PERO_BARVE.rdeca}"`), "pero je zapolnjen obris");
  assert.ok(!svg.includes("<script") && (svg.match(new RegExp(`fill="${PERO_BARVE.modra}"`, "g")) || []).length === 1, "neznana barva je modra");
  assert.equal((svg.match(/<path /g) || []).length, 1 + 1 + 4, "mreža, delitev, štiri poteze");
  assert.ok(/^M[\d.]+ [\d.]+(Q[\d. ]+)+Z$/.test(potSvg(poteze[0])), "obris s krivuljami");
  assert.equal(potSvg({ o: "pero", r: 1, pts: [[5, 6]] }), "M5 6L5.01 6");
  assert.equal(potSvg({ o: "pero", r: 1, pts: [] }), "");
  // trak (funkcija 3) se ne natisne: rešitev pod njim je na papirju vidna, trak le na zaslonu
  const sTrakom = svgStrani({ predloga: "prazno", poteze: [poteze[2], { o: "trak", b: "trak", d: 1, r: 1, pts: [[90, 300], [510, 300]] }] });
  assert.equal((sTrakom.match(/<path /g) || []).length, 1, "le črta, brez traku");
  const prazno = svgStrani({ predloga: "prazno", poteze: [] });
  assert.ok(!prazno.includes("<path"), "prazen list brez črt");
  assert.equal((svgStrani({ predloga: "crte", poteze: [] }).match(/M0 \d+H800/g) || []).length, 35);
});

test("okence izvoza: izbira strani le pri več straneh", () => {
  const t = (k, v) => (v ? `${k}(${Object.values(v).join("/")})` : k);
  const esc = (s) => String(s);
  const vec = htmlIzvoza(2, 5, { esc, t });
  assert.ok(vec.includes('value="stran" checked') && vec.includes("zv.print.page(3)") && vec.includes("zv.print.all(5)"));
  const ena = htmlIzvoza(0, 1, { esc, t });
  assert.ok(!ena.includes("radio") && ena.includes("zv.print.hint"));
});

test("neskončna tabla, korak 8: listi A4 ležeče čez okvir črnila (prazni izpuščeni), en pomanjšan list, SVG lista", async () => {
  const { listiTable, LIST } = await import("../public/zvezek/poteza.js");
  const { listiZaTisk } = await import("../public/zvezek/tisk.js");
  const ob = [-3200, -1600, 6400, 4800];
  const crta = (x, y) => ({ o: "pero", b: "modra", d: 0, pts: [[x, y, 0.5], [x + 100, y + 10, 0.5]] });
  // dva zapisa daleč narazen (levo zgoraj in desno spodaj): mreža 2 × 2 listov, prazna lista se izpustita
  const st = { format: "neskoncna", ob, predloga: "karo", poteze: [crta(-3000, -1400), crta(-3000 + 1200, -1400 + 900)], predmeti: [] };
  const l = listiTable(st);
  assert.deepEqual(LIST, [1120, 800]);
  assert.equal(l.length, 2, JSON.stringify(l));
  const [gx, gy] = l[0];
  assert.ok(gx <= -3020 && gx > -3060 && gy <= -1420 && gy > -1460, JSON.stringify(l[0]));
  assert.deepEqual(l[1], [gx + 1120, gy + 800, gx + 2240, gy + 1600], "desno spodaj (diagonala), levo spodaj in desno zgoraj izpuščena");
  // predmet na praznem listu ga doda; poteza čez rob dveh listov je na obeh
  assert.equal(listiTable({ ...st, predmeti: [{ vrsta: "graf", x: gx + 1200, y: gy + 100, w: 300, h: 200 }] }).length, 3);
  const cez = listiTable({ ...st, poteze: [...st.poteze, { ...crta(0, 0), pts: [[gx + 1060, gy + 100, 0.5], [gx + 1180, gy + 100, 0.5]] }] });
  assert.deepEqual(cez, [l[0], [gx + 1120, gy, gx + 2240, gy + 800], l[1]]);
  // prazna tabla: en list levo zgoraj
  assert.deepEqual(listiTable({ ...st, poteze: [] }), [[ob[0], ob[1], ob[0] + 1120, ob[1] + 800]]);
  // privzeto »listi«; »en«: en list v razmerju A4 ležeče čez ves okvir črnila
  assert.deepEqual(listiZaTisk(st).map((x) => x.ob), l);
  const [en] = listiZaTisk(st, "en");
  assert.equal(listiZaTisk(st, "en").length, 1);
  assert.ok(Math.abs((en.ob[2] - en.ob[0]) / (en.ob[3] - en.ob[1]) - 1120 / 800) < 1e-9);
  assert.ok(en.ob[0] <= -3040 && en.ob[2] >= -1700 && en.f < 1 && Math.abs(en.f * (en.ob[2] - en.ob[0]) - 1120) < 1e-6, JSON.stringify(en));
  // SVG lista: viewBox na list, poteze le na tem listu, mreža od roba lista
  const svg = svgStrani(st, l[1], LIST);
  assert.match(svg, new RegExp(`viewBox="${l[1][0]} ${l[1][1]} 1120 800" width="1120" height="800"`));
  assert.equal((svg.match(/fill="#23408E"/g) || []).length, 1, "ena poteza na listu");
  assert.equal((svgStrani(st, l[0], LIST).match(/fill="#23408E"/g) || []).length, 1);
  // črte na tabli brez zgornjega roba: prva črta na vrhu lista
  assert.match(svgStrani({ ...st, predloga: "crte" }, [0, -600, 1120, 200], LIST), /M0 -600H1120/);
  // navadna stran kot prej
  assert.match(svgStrani({ predloga: "karo", poteze: [] }), /viewBox="0 0 800 1120" width="800" height="1120" aria-hidden="true"><rect width="800" height="1120" fill="#fff"\/>/);
});

test("pregled tiska table: diagonala čez veliko tablo le listi, ki jih seka; nad MAX_LISTOV en pomanjšan list; predmet čez rob na obeh listih", async () => {
  const { listiTable, OB_MAX, LIST } = await import("../public/zvezek/poteza.js");
  const { listiZaTisk, MAX_LISTOV, prevecListov, predmetNaListu } = await import("../public/zvezek/tisk.js");
  const M = OB_MAX;
  // diagonala čez tablo 32000 × 32000 (pero z vmesnimi točkami in ravna črta z dvema): okvir bi bil 29 × 40 listov
  const pts = Array.from({ length: 101 }, (_, i) => [-M + (2 * M * i) / 100, -M + (2 * M * i) / 100, 0.5]);
  const velika = { format: "neskoncna", ob: [-M, -M, M, M], predloga: "tocke", poteze: [{ o: "pero", b: "modra", d: 0, pts }], predmeti: [] };
  const l = listiTable(velika);
  assert.ok(l.length >= (2 * M) / LIST[1] && l.length < 100, `diagonala: ${l.length} listov`);
  assert.equal(listiTable({ ...velika, poteze: [{ o: "pero", b: "modra", d: 0, r: 1, pts: [pts[0], pts[100]] }] }).length, l.length, "ravna črta enako");
  // vsak označen list res seka diagonalo (x = y) z debelino poteze
  for (const [x0, y0, x1, y1] of l) assert.ok(Math.max(x0, y0) <= Math.min(x1, y1) + 10, JSON.stringify([x0, y0, x1, y1]));
  // več kot MAX_LISTOV: v naravni velikosti ni mogoče, natisne se pomanjšana na en list
  assert.equal(MAX_LISTOV, 40);
  assert.ok(l.length > MAX_LISTOV && prevecListov(velika));
  const [en] = listiZaTisk(velika);
  assert.equal(listiZaTisk(velika).length, 1);
  assert.deepEqual(listiZaTisk(velika), listiZaTisk(velika, "en"));
  assert.ok(en.f < 0.05, JSON.stringify(en));
  // pod mejo kot doslej
  const mala = { format: "neskoncna", ob: [-3200, -1600, 6400, 4800], predloga: "karo", poteze: [{ o: "pero", b: "modra", d: 0, pts: [[-3000, -1400, 0.5], [3000, 3000, 0.5]] }], predmeti: [] };
  assert.ok(!prevecListov(mala) && listiZaTisk(mala).length === listiTable(mala).length && listiZaTisk(mala).every((x) => x.f === 1));
  assert.ok(!prevecListov({ predloga: "karo", poteze: pts.map((p) => ({ o: "pero", b: "modra", d: 0, pts: [p] })) }), "navadna stran nikoli");
  // predmet: na vsakem listu, ki ga seka njegov okvir (ne le na listu levega zgornjega kota)
  const levi = [0, 0, 1120, 800], desni = [1120, 0, 2240, 800], spodnji = [0, 800, 1120, 1600];
  const graf = { vrsta: "graf", x: 1000, y: 700, w: 300, h: 200 };
  assert.deepEqual([levi, desni, spodnji, [1120, 800, 2240, 1600]].map((ob) => predmetNaListu(graf, ob)), [true, true, true, true]);
  const racun = { vrsta: "racun", x: 1120, y: 100, v: 30 }; // brez širine: le točka, na robu pripada desnemu listu
  assert.deepEqual([predmetNaListu(racun, levi), predmetNaListu(racun, desni)], [false, true]);
  assert.equal(predmetNaListu({ vrsta: "graf", x: NaN, y: 0 }, levi), false);
});

test("pregled tiska table: zapolnjen lik označi tudi notranje liste; obris peresa (krivulje) je ves na označenih listih", async () => {
  const { listiTable, obris } = await import("../public/zvezek/poteza.js");
  const st = (poteze) => ({ format: "neskoncna", ob: [-16000, -16000, 16000, 16000], predloga: "karo", poteze, predmeti: [] });
  // pravokotnik čez 4 × 4 liste: rob seka 12 listov, polnilo še notranje 4
  const lik = [[0, 0], [3360, 0], [3360, 2400], [0, 2400], [0, 0]].map(([x, y]) => [x, y, 0.5]);
  assert.equal(listiTable(st([{ o: "pero", b: "modra", d: 0, r: 1, pts: lik }])).length, 12);
  const poln = listiTable(st([{ o: "pero", b: "modra", d: 0, r: 1, f: 1, pts: lik }]));
  assert.equal(poln.length, 16);
  assert.ok(poln.some(([x0, y0, x1, y1]) => x0 < 1680 && x1 > 1680 && y0 < 1200 && y1 > 1200), "sredina lika");
  // pero brez r z dolgimi odseki: vsaka točka narisanega obrisa (krivulje skozi razpolovišča) je na nekem listu
  let seme = 7;
  const nakljucno = () => ((seme = (seme * 1103515245 + 12345) % 2147483648) / 2147483648);
  for (let n = 0; n < 60; n++) {
    const pts = Array.from({ length: 2 + Math.floor(nakljucno() * 6) }, () => [Math.round(-6000 + nakljucno() * 12000), Math.round(-6000 + nakljucno() * 12000), nakljucno()]);
    const s = { o: "pero", b: "modra", d: Math.floor(nakljucno() * 3), pts };
    const l = listiTable(st([s]));
    const o = obris(s), k = o.length, sr = (a, b) => [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2];
    for (let i = 0; i < k; i++) {
      const [A, C, B] = [sr(o[(i - 1 + k) % k], o[i]), o[i], sr(o[i], o[(i + 1) % k])];
      for (let t = 0; t <= 1; t += 0.05) {
        const x = (1 - t) ** 2 * A[0] + 2 * t * (1 - t) * C[0] + t * t * B[0], y = (1 - t) ** 2 * A[1] + 2 * t * (1 - t) * C[1] + t * t * B[1];
        assert.ok(l.some(([x0, y0, x1, y1]) => x >= x0 - 1e-6 && x <= x1 + 1e-6 && y >= y0 - 1e-6 && y <= y1 + 1e-6), `poteza ${n}: točka ${x}, ${y} na nobenem listu`);
      }
    }
  }
});

test("pregled tiska table: pomanjšan list brez pregostega papirja (razmik pod 3 točke), list v naravni velikosti kot doslej", async () => {
  const { OB_MAX, LIST } = await import("../public/zvezek/poteza.js");
  const { listiZaTisk, NAJMANJ_RAZMIK } = await import("../public/zvezek/tisk.js");
  const M = OB_MAX;
  assert.equal(NAJMANJ_RAZMIK, 3);
  const st = (predloga) => ({ format: "neskoncna", ob: [-M, -M, M, M], predloga, poteze: [{ o: "pero", b: "modra", d: 0, r: 1, pts: [[-M + 100, -M + 100, 0.5], [M - 100, M - 100, 0.5]] }], predmeti: [] });
  // pike na tabli 32000 × 32000 pomanjšani na en list: brez vzorca (sicer 640 000 pik), črta je
  for (const p of ["tocke", "karo", "sirok", "mm", "crte", "koord"]) {
    const [en] = listiZaTisk(st(p), "en");
    const svg = svgStrani(st(p), en.ob, LIST);
    assert.ok(svg.length < 3000, `${p}: ${svg.length} znakov`);
    assert.ok(svg.includes('stroke="#23408E"'), `${p}: poteza`);
  }
  // en list z redkejšim vzorcem: mreža ostane (KARO × merilo ≥ 3)
  const majhna = { format: "neskoncna", ob: [-1600, -800, 3200, 2400], predloga: "karo", poteze: [{ o: "pero", b: "modra", d: 0, r: 1, pts: [[-1500, -700, 0.5], [3000, 2300, 0.5]] }], predmeti: [] };
  const [m] = listiZaTisk(majhna, "en");
  assert.ok(svgStrani(majhna, m.ob, LIST).includes("rgba(70, 110, 170, 0.28)"), "karo na pomanjšanem listu z dovolj razmika");
  // milimetrski papir: najgostejša mreža (8 točk) izpade, 40 in 80 ostaneta
  const mm = svgStrani({ ...majhna, predloga: "mm" }, m.ob, LIST);
  assert.ok(!mm.includes("rgba(70, 110, 170, 0.2)\"") && mm.includes("rgba(70, 110, 170, 0.26)") && mm.includes("rgba(70, 110, 170, 0.42)"), "mm");
  // list v naravni velikosti: vzorec kot doslej
  const listi = listiZaTisk({ ...majhna, predloga: "tocke" });
  assert.ok(svgStrani({ ...majhna, predloga: "tocke" }, listi[0].ob, LIST).match(/h0/g).length > 500);
});

// Navadne strani (vse velikosti, papirji in predloge, s potezami in brez) se natisnejo natanko kot pred neskončno tablo
// (odtis SVG-ja iz različice pred koraki 5–8; ob namerni spremembi tiska strani se odtis posodobi).
test("pregled tiska table: navadne strani natisnjene natanko kot prej (odtis SVG)", async () => {
  const { createHash } = await import("node:crypto");
  const { PREDLOGE_STRANI } = await import("../public/zvezek/oblike.js");
  const crta = (a, b, n = 8) => Array.from({ length: n + 1 }, (_, i) => [a[0] + ((b[0] - a[0]) * i) / n, a[1] + ((b[1] - a[1]) * i) / n, 0.6]);
  const poteze = [
    { o: "pero", b: "rdeca", d: 0, pts: crta([100, 100], [300, 140]) },
    { o: "oznacevalec", b: "rumena", d: 1, pts: crta([90, 120], [310, 120]) },
    { o: "pero", b: "modra", d: 1, r: 1, pts: [[100, 300], [500, 300]] },
    { o: "pero", b: "crna", d: 2, k: 2, pts: crta([100, 400], [700, 1000], 30) },
    { o: "pero", b: "zelena", d: 1, r: 1, f: 1, pts: [[100, 600], [300, 600], [200, 800], [100, 600]] },
    { o: "trak", b: "trak", d: 1, r: 1, pts: [[90, 300], [510, 300]] },
  ];
  const predloge = ["prazno", "karo", "sirok", "mm", "tocke", "crte", "koord", "stolpca", ...PREDLOGE_STRANI];
  const h = createHash("sha256");
  let n = 0;
  for (const format of ["a4", "a4l", "a5", "a5l", "siroka", "tabla"]) for (const predloga of predloge) for (const pt of [[], poteze]) (h.update(svgStrani({ format, predloga, poteze: pt })), n++);
  assert.equal(n, 132);
  assert.equal(h.digest("hex"), "56b89b693161b81de529baa131832d9fe444fbb0b89bc9b6170858304266f0b3");
});

test("okence izvoza: opomba o pomanjšani tabli le, ko bi tabla potrebovala več kot MAX_LISTOV listov", () => {
  const t = (k, v) => (v ? `${k}(${Object.values(v).join("/")})` : k);
  const esc = (s) => String(s);
  assert.ok(htmlIzvoza(0, 1, { esc, t, tabla: true, prevec: true }).includes("zv.print.tooMany(40)"));
  assert.ok(!htmlIzvoza(0, 1, { esc, t, tabla: true }).includes("zv.print.tooMany"));
  assert.ok(!htmlIzvoza(0, 1, { esc, t }).includes("zv.print.tooMany"));
});

test("pregled tiska table: le trak (na papirju neviden) je kot prazna tabla, v naravni velikosti in pomanjšano; trak ob zapisu ne spremeni listov", async () => {
  const { listiTable } = await import("../public/zvezek/poteza.js");
  const { listiZaTisk } = await import("../public/zvezek/tisk.js");
  const ob = [0, 0, 3200, 2400];
  const prazna = { format: "neskoncna", ob, predloga: "karo", poteze: [], predmeti: [] };
  const trak = { o: "trak", b: "trak", d: 1, r: 1, pts: [[100, 100, 0.5], [200, 100, 0.5]] };
  const pero = { o: "pero", b: "modra", d: 0, pts: [[1500, 1200, 0.5], [1700, 1210, 0.5]] };
  const sTrakom = { ...prazna, poteze: [trak] };
  for (const nacin of ["listi", "en"]) {
    assert.deepEqual(listiZaTisk(sTrakom, nacin), listiZaTisk(prazna, nacin), `le trak, ${nacin}`);
    assert.equal(listiZaTisk(sTrakom, nacin).length, 1, nacin);
    assert.deepEqual(listiZaTisk({ ...prazna, poteze: [pero, trak] }, nacin), listiZaTisk({ ...prazna, poteze: [pero] }, nacin), `zapis s trakom, ${nacin}`);
  }
  assert.deepEqual(listiTable(sTrakom), [[0, 0, 1120, 800]]);
});

test("tabla iz kosov (PR 6): tisk zajame črnilo vseh kosov, tudi nenaloženih (naloziVse po 32 kosov z napredkom); stran v urejevalniku ostane nespremenjena", async () => {
  const { listiTable, okvir } = await import("../public/zvezek/poteza.js");
  const { listiZaTisk } = await import("../public/zvezek/tisk.js");
  const { naloziVse } = await import("../public/zvezek/kosi-vse.js");
  const { tablaKosov, gostota, SIR, VIS, NALOZENI } = await import("./zvezek-kosi-pomoc.js");
  const f = tablaKosov();
  const prej = f.st.poteze.slice();
  const napredek = [];
  const { stran, kosov, vseh } = await naloziVse(f.st, { kazalo: f.kazalo, nalozen: f.nalozen, preberi: f.preberi, obNapredku: (n, v) => napredek.push([n, v]) });
  // 40 kosov, 4 naloženi: 36 prebranih v dveh zahtevah (32 + 4), naloženi se ne berejo znova
  assert.deepEqual([kosov, vseh], [SIR * VIS, SIR * VIS]);
  assert.deepEqual(f.zahteve.map((z) => z.length), [32, 4]);
  assert.ok(!f.zahteve.flat().some((k) => NALOZENI.includes(k)));
  assert.deepEqual(napredek, [[32, 36], [36, 36]]);
  // kopija: vse poteze strežnika + poteza samo na napravi (v nenaloženem kosu) natanko enkrat; naložene ohranijo istovetnost
  let vsota = 0;
  for (let ky = 0; ky < VIS; ky++) for (let kx = 0; kx < SIR; kx++) vsota += gostota(kx, ky);
  assert.equal(stran.poteze.length, vsota + 1);
  assert.equal(stran.poteze.filter((s) => s === f.lokalna).length, 1);
  assert.ok(prej.every((s) => stran.poteze.includes(s)));
  assert.equal(f.st.poteze.length, prej.length, "stran v urejevalniku: brez novih potez (meja pomnilnika)");
  assert.ok(f.st.poteze.every((s, i) => s === prej[i]));
  // listi tiska kopije pokrijejo vsako potezo (tudi v kosih, ki niso bili naloženi); stran v urejevalniku ne
  const pokrito = (listi, s) => {
    const o = okvir(s.pts);
    return listi.some((l) => o.x0 >= l[0] && o.x1 <= l[2] && o.y0 >= l[1] && o.y1 <= l[3]) || listi.filter((l) => o.x1 >= l[0] && o.x0 <= l[2] && o.y1 >= l[1] && o.y0 <= l[3]).length > 1;
  };
  const listi = listiTable(stran);
  assert.ok(stran.poteze.every((s) => pokrito(listi, s)));
  assert.ok(!stran.poteze.every((s) => pokrito(listiTable(f.st), s)), "brez naloziVse bi tisk izpustil nenaložene kose");
  const [en] = listiZaTisk(stran, "en");
  assert.ok(stran.poteze.every((s) => pokrito([en.ob], s)), "pomanjšan list: ves okvir črnila");
});
