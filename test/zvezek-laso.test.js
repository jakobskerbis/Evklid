// Zvezek 2 (bere in računa): laso, mesto rezultata in grafa, živi predmeti na strežniku in v odjemalcu, izračun prepisa
// z javnimi funkcijami kalkulatorja (public/zvezek/laso.js, public/zvezek/evklid.js, server/zvezek.js cistPredmet).
import test from "node:test";
import assert from "node:assert/strict";
import { vLasu, izbrane, okvirIzbora, dveVrstici, merilo, mestoRezultata, mestoGrafa, rezultatNaCrto, grafNaKaro, oknoNaKaro, stolpec, visinaVrstice, jeZanka, zankaPri, zEksponenti, vrsticeIzbora } from "../public/zvezek/laso.js";
import { izracunaj, presodiKorak, spremenljivkeNa, podpisPrirejanj, predmetIzZapisa, zmoreIzbor, visinaPisave, MAX_PREDMETOV, oznakeOsi, celiceIzTex, sirinaCelic, mereCelic, vrsticeCelic, najdaljsiDel, cistiParametri, kljuciTock, zapisTocke, cistiOznake, tabelaVrednosti, izbiraXs, mereTabele, zapisVrednosti } from "../public/zvezek/evklid.js";
import { cistaVsebina, cistPredmet, MAX_PREDMETOV as MAX_S } from "../server/zvezek.js";

const kvadrat = [[0, 0], [100, 0], [100, 100], [0, 100]];
const poteza = (pts, o = "pero") => ({ o, b: o === "pero" ? "modra" : "rumena", d: 0, pts: pts.map(([x, y]) => [x, y, 0.5]) });

test("laso: točka v mnogokotniku, izbor potez peresa (delež točk), označevalnik ne", () => {
  assert.equal(vLasu([50, 50], kvadrat), true);
  assert.equal(vLasu([150, 50], kvadrat), false);
  assert.equal(vLasu([50, 50], [...kvadrat, [0, 0]]), true, "zaprt laso");
  const notri = poteza([[10, 10], [20, 20], [30, 30]]);
  const pol = poteza([[80, 50], [95, 50], [120, 50], [140, 50]]); // 2 od 4 točk notri: < 60 %
  const vecina = poteza([[60, 60], [70, 60], [80, 60], [120, 60]]); // 3 od 4
  const zunaj = poteza([[200, 200], [210, 210]]);
  const ozn = poteza([[10, 10], [50, 50]], "oznacevalec");
  assert.deepEqual(izbrane([notri, pol, vecina, zunaj, ozn], kvadrat), [0, 2]);
  assert.deepEqual(izbrane([notri], [[0, 0], [1, 1]]), [], "laso brez površine");
  const b = okvirIzbora([notri]);
  assert.ok(b.x0 < 10 && b.x1 > 30 && b.w > 20);
});

test("obkrožen zapis: sklenjena poteza peresa je zanka; dotik nanjo izbere poteze v njej", () => {
  const krog = poteza(Array.from({ length: 41 }, (_, i) => [100 + 60 * Math.cos((2 * Math.PI * i) / 40), 100 + 40 * Math.sin((2 * Math.PI * i) / 40)]));
  const notri = poteza([[80, 100], [120, 100]]);
  const zunaj = poteza([[300, 300], [340, 300]]);
  assert.equal(jeZanka(krog), true);
  assert.equal(jeZanka(poteza([[0, 0], [50, 0], [100, 0], [150, 0], [200, 0], [250, 0], [300, 0], [350, 0]])), false, "odprta črta");
  assert.equal(jeZanka({ ...krog, o: "oznacevalec" }), false, "označevalnik");
  assert.equal(jeZanka({ ...krog, r: 1 }), false, "ravna oblika (pravokotnik)");
  const majhen = poteza(Array.from({ length: 21 }, (_, i) => [5 * Math.cos((2 * Math.PI * i) / 20), 5 * Math.sin((2 * Math.PI * i) / 20)]));
  assert.equal(jeZanka(majhen), false, "0 ali o ni zanka");
  const poteze = [notri, zunaj, krog];
  assert.deepEqual(zankaPri(poteze, 160, 100, 6), { k: 2, kateri: [0] }, "dotik na črto kroga");
  assert.equal(zankaPri(poteze, 100, 100, 6), null, "dotik v sredini kroga ni dotik kroga");
  assert.equal(zankaPri([zunaj, krog], 160, 100, 6), null, "prazen krog ostane krog");
  assert.equal(zankaPri([notri, krog, zunaj], 160, 100, 6), null, "starejši krog (pika na njem ostane pika)");
  assert.deepEqual(zankaPri([notri, krog, poteza([[0, 0], [9, 9]], "oznacevalec")], 160, 100, 6), { k: 1, kateri: [0] }, "označevalnik za krogom ne šteje");
});

test("laso: velikost slike za branje kot okno »Piši« (daljša ≤ 1000, krajša ≥ 220)", () => {
  assert.deepEqual(merilo(100, 50), { k: 4.4, W: 440, H: 220 });
  const m = merilo(2000, 100);
  assert.ok(m.W <= 1000 && m.k === 0.5);
  assert.ok(merilo(400, 300).k >= 1.5);
});

test("mesto rezultata desno od zapisa ali pod njim; graf pod zapisom ali nad njim, vedno na strani", () => {
  const ok = { x0: 100, x1: 200, y0: 300, y1: 340, w: 100, h: 40 };
  assert.deepEqual(mestoRezultata(ok, 80), { x: 212, y: 320 });
  const ob = mestoRezultata({ ...ok, x0: 600, x1: 760 }, 120);
  assert.ok(ob.y > 340 && ob.x + 120 <= 788, JSON.stringify(ob));
  assert.deepEqual(mestoGrafa(ok), { x: 100, y: 352, w: 360, h: 260 });
  const spodaj = mestoGrafa({ ...ok, y0: 1000, y1: 1040 });
  assert.ok(spodaj.y + 260 <= 1000 && spodaj.y >= 12, "nad zapisom, ko pod njim ni prostora");
  assert.ok(mestoGrafa({ ...ok, x0: 700, x1: 780 }).x + 360 <= 788);
  assert.ok(visinaPisave(5) >= 20 && visinaPisave(500) <= 64);
});

test("izračun prepisa z javnimi funkcijami kalkulatorja: zapis rezultata kot v kalkulatorju", async () => {
  const rez = async (v, o) => (await izracunaj(v, o)).rez;
  assert.equal(await rez("2+3*4"), "= 14");
  assert.equal((await izracunaj("2+3*4")).graf, null);
  // točna oblika enkrat, nato približek (pregled: prej dvakrat »½ ≈ ½ ≈ 0,5«)
  assert.equal(await rez("1/3+1/6"), "= \\frac{1}{2} \\approx 0{,}5");
  assert.equal(await rez("sqrt(2)"), "= \\sqrt{2} \\approx 1{,}414214");
  assert.equal(await rez("2,5*4"), "= 10", "decimalna vejica");
  assert.equal(await rez("2.5*4", { comma: false }), "= 10", "decimalna pika");
  // koti: privzeto stopinje (kot kalkulator), na izbiro radiani; plošča izbiro pokaže, ko vnos uporablja kote
  assert.equal(await rez("sin(30)"), "= \\frac{1}{2} \\approx 0{,}5");
  assert.equal(await rez("sin(pi/6)", { rad: true }), "= \\frac{1}{2} \\approx 0{,}5");
  assert.equal((await izracunaj("sin(30)")).koti, true);
  assert.equal((await izracunaj("2+3")).koti, false);
  // velika cela števila: točne števke, ne zaokroženo z »=«
  assert.equal(await rez("2^60"), "= 1\\,152\\,921\\,504\\,606\\,846\\,976");
  assert.match(await rez("60!"), /^\\approx /);
  const e = await izracunaj("x^2-5x+6=0");
  assert.equal(e.rez, "\\Rightarrow\\ x_{1} = 2,\\quad x_{2} = 3");
  assert.deepEqual(e.graf, ["y = x^2-5x+6"]);
  // pogoj veljavnosti in perioda sta del zapisa (sicer bi bil rezultat napačen)
  assert.equal(await rez("(x-1)/(x-1)=1"), "\\Rightarrow\\ x \\in \\mathbb{R},\\quad x \\ne 1");
  assert.match(await rez("sin(x)=1/2"), /x_\{1\} = 30\^\{\\circ\}.*x \\in \[0\^\{\\circ\};\\,360\^\{\\circ\}\)$/);
  assert.equal(await rez("cos(x)=2"), "\\Rightarrow\\ x \\in \\varnothing", "prazna množica brez periode");
  assert.equal((await izracunaj("integriraj(sin(x);x)")).koti, false, "integral je vedno v radianih");
  // dvojna rešitev v jeziku vmesnika
  assert.match(await rez("x^2-2x+1=0", { multText: () => "double root" }), /double root/);
  assert.match(await rez("2x+3>7"), /x \\in \(2/);
  assert.equal(await rez("x+y=3; x-y=1"), "\\Rightarrow\\ x = 2,\\quad y = 1");
  // opombe kalkulatorja
  assert.equal((await izracunaj("x+y=2; x+y=3")).opomba?.kljuc, "sc.sysNone");
  assert.equal((await izracunaj("x+y=2; 2x+2y=4")).opomba?.kljuc, "sc.sysMany");
  assert.equal((await izracunaj("x^2=-4")).opomba?.kljuc, "sc.noReal");
  assert.equal((await izracunaj("limita(1/x;x;0)")).opomba?.kljuc, "sc.cas.limitNone");
  const iz = await izracunaj("x^2-1");
  assert.equal(iz.rez, null);
  assert.deepEqual(iz.graf, ["y = x^2-1"]);
  assert.equal(iz.napaka, null);
  assert.equal((await izracunaj("1/0")).napaka?.kljuc, "zv.calc.undefined");
  assert.equal((await izracunaj("")).napaka?.kljuc, "zv.calc.empty");
  assert.ok((await izracunaj("2+*")).napaka);
});

test("preveri korak: sodba samo, ko je zanesljiva (pravilno ali nič)", async () => {
  const s = (a, b, o) => presodiKorak(a, b, o);
  // enačbe: iste rešitve, izgubljene (x² = 4 → x = 2), dodatne (kvadriranje), napačen korak
  assert.equal(await s("2x+3=7", "2x=4"), "prav");
  assert.equal(await s("2x=4", "x=3"), "narobe");
  assert.equal(await s("x^2=4", "x=2"), "izgubljene");
  assert.equal(await s("x^2=2x", "x=2"), "izgubljene", "deljenje z x");
  assert.equal(await s("x=2", "x^2=4"), "dodatne");
  assert.equal(await s("x^2-5x+6=0", "(x-2)(x-3)=0"), "prav");
  assert.equal(await s("sqrt(x)=3", "x=9"), "prav");
  // izrazi (iste vrednosti v več točkah) in števila
  assert.equal(await s("2(x+1)", "2x+2"), "prav");
  assert.equal(await s("(x+1)^2", "x^2+1"), "narobe");
  assert.equal(await s("(x+1)^2", "x^2+2x+1"), "prav");
  assert.equal(await s("3+4", "7"), "prav");
  assert.equal(await s("3+4", "8"), "narobe");
  assert.equal(await s("2,5*2", "5"), "prav", "decimalna vejica");
  // neenačbe: obrat znaka pri množenju z negativnim
  assert.equal(await s("-2x<4", "x>-2"), "prav");
  assert.equal(await s("-2x<4", "x<-2"), "narobe");
  // brez zanesljive sodbe: druga spremenljivka, periodične rešitve brez intervala, neberljivo, prazno
  assert.equal(await s("y=2", "x=2"), null);
  assert.equal(await s("sin(x)=1/2", "x=30"), null);
  assert.equal(await s("abc", "def"), null);
  assert.equal(await s("2x+1=", "x=1"), null);
  assert.equal(await s("", "x=1"), null);
  // pregled: enačba brez rešitev, identiteta iz enačbe, natančnost, široke točke, definicijsko območje
  assert.equal(await s("x+1=x", "x=5"), "narobe", "brez rešitev, končni odgovor");
  assert.equal(await s("x^2=-1", "x=1"), "narobe");
  assert.equal(await s("2x+3=7", "7=7"), "narobe", "iz enačbe do identitete");
  assert.equal(await s("2x=4", "x=x"), "narobe");
  assert.equal(await s("12345*6789", "83810206"), "narobe", "velika števila");
  assert.equal(await s("12345*6789", "83810205"), "prav");
  assert.equal(await s("10^8 x=1", "x=0"), "narobe", "majhna števila");
  assert.equal(await s("x>12345678", "x>12345679"), "narobe");
  assert.equal(await s("x^2=2", "x=1,41"), "izgubljene", "zaokrožena pozitivna rešitev");
  assert.equal(await s("x^2=2", "x=1,42"), "narobe", "slabo zaokroženo");
  assert.equal(await s("sqrt(2)", "1,41"), "prav");
  assert.equal(await s("|x+3|", "x+3"), "narobe", "razlika šele pri x < −3");
  assert.equal(await s("|x-8|", "8-x"), "narobe");
  assert.equal(await s("ln(x^2)", "2ln(x)"), null, "spremenjeno definicijsko območje");
  assert.equal(await s("sqrt(x)*sqrt(x)", "x"), null);
  assert.equal(await s("sin(x)>0", "0<x<180"), null, "periodična neenačba");
  assert.equal(await s("x/x=1", "x=x"), null, "pogoj x ≠ 0");
  assert.equal(await s("(x+1)^3-x^3", "3x^2+3x+1"), "prav");
  // zaokroževanje: le dolga decimalka zanesljivo, kratka (3,75 → 3,8) brez sodbe, napačna smer je napaka
  assert.equal(await s("1/3", "0,33"), "prav");
  assert.equal(await s("2,25+1,5", "3,8"), null);
  assert.equal(await s("2,25+1,5", "3,7"), "narobe");
  assert.equal(await s("2x=3,1", "x=1,5"), "narobe");
  assert.equal(await s("x^2=0,0001", "x=0,0"), "narobe", "dve rešitvi ne zaokrožimo v 0");
  // razvoj potenc: izguba natančnosti blizu ničle ni napaka
  assert.equal(await s("(x-31)^6", "x^6-186x^5+14415x^4-595820x^3+13852815x^2-171774906x+887503681"), "prav");
  assert.equal(await s("(x-2)^6", "x^6-12x^5+60x^4-160x^3+240x^2-192x+64"), "prav");
  assert.equal(await s("(x-2)^6", "x^6-12x^5+60x^4-160x^3+240x^2-192x+65"), "narobe");
});

test("preveri korak: izbor v vrstice, zadnji dve sta korak", () => {
  const v1 = [poteza([[0, 0], [40, 0]]), poteza([[50, 2], [60, 18]])];
  const v2 = [poteza([[0, 40], [30, 58]])];
  const v3 = [poteza([[0, 80], [30, 96]])];
  assert.deepEqual(dveVrstici([...v2, ...v1]), [v1, v2], "po višini, ne po vrstnem redu");
  assert.deepEqual(dveVrstici([...v1, ...v2, ...v3]), [v2, v3]);
  assert.equal(dveVrstici(v1), null, "ena vrstica");
  assert.equal(dveVrstici([]), null);
});

test("natisnjen zapis (funkcija 31): strežnik in odjemalec sprejmeta barvo učenca, Evklidove zelene ne", () => {
  const tisk = { vrsta: "tisk", id: "ptisk1", x: 120, y: 300, v: 27, vnos: "x^2+2x=0", c: 1, b: "modra" };
  assert.deepEqual(cistPredmet(tisk), tisk);
  for (const b of ["grafit", "rdeca", "rjava", "#3366cc"]) assert.deepEqual(cistPredmet({ ...tisk, b }), { ...tisk, b }, b);
  for (const p of [tisk, { ...tisk, b: "#3366cc", k: 1 }]) assert.deepEqual(predmetIzZapisa(p), cistPredmet(p));
  // brez barve, Evklidova zelena, zelenkasta lastna, neznana; velikost zunaj 8–120
  for (const slab of [{ b: undefined }, { b: "zelena" }, { b: "#1e7f4f" }, { b: "#22aa55" }, { b: "rumena" }, { b: 3 }, { v: 4 }, { v: 200 }, { v: undefined }]) {
    assert.equal(cistPredmet({ ...tisk, ...slab }), null, JSON.stringify(slab));
    assert.equal(predmetIzZapisa({ ...tisk, ...slab }), null, JSON.stringify(slab));
  }
  // neznana polja odpadejo; »tisk« je med vrstami, ki jih zna izbor peresa
  assert.deepEqual(cistPredmet({ ...tisk, tex: "\\alert{}" }), tisk);
  assert.ok(zmoreIzbor([{ o: "pero", pts: [[0, 0]] }]).includes("tisk"));
});

test("živi predmeti: strežnik in odjemalec sprejmeta isto obliko, drugo zavrneta", () => {
  assert.equal(MAX_PREDMETOV, MAX_S);
  const racun = { vrsta: "racun", id: "pabc1", x: 212.04, y: 320, v: 24, vnos: "2+3*4", c: 1 };
  const graf = { vrsta: "graf", id: "pabc2", x: 100, y: 352, w: 360, h: 260, vnos: "sin(x)", c: 0, k: 1 };
  assert.deepEqual(cistPredmet(racun), { ...racun, x: 212 });
  assert.deepEqual(cistPredmet({ ...graf, slika: "data:image/png;base64,AAAA" }), graf, "neznana polja odpadejo");
  // korak (»Preveri korak«): vnos je vrstica »potem«, pred vrstica »prej«
  const korak = { vrsta: "korak", id: "pabc3", x: 400, y: 200, v: 24, vnos: "x=2", pred: "2x=4", c: 1 };
  assert.deepEqual(cistPredmet(korak), korak);
  // namig (»Namig v robu«): besedilo namiga v vrsticah širine w
  const namig = { vrsta: "namig", id: "pabc4", x: 420, y: 180, v: 18, w: 300, vnos: "Na obeh straneh odštej 3.", c: 1 };
  assert.deepEqual(cistPredmet(namig), namig);
  // graf s parametrom (drsnik na grafu): par do 3 črke, ne x in y
  const grafPar = { ...graf, id: "pabc5", vnos: "y=a x^2", par: { a: 1.23456 } };
  assert.deepEqual(cistPredmet(grafPar), { ...grafPar, par: { a: 1.2346 } });
  for (const p of [racun, graf, korak, namig, grafPar]) assert.deepEqual(predmetIzZapisa(p), cistPredmet(p));
  for (const par of [{}, [], { x: 1 }, { a: NaN }, { a: 1e9 }, { ab: 1 }, { a: 1, b: 2, c: 3, d: 4 }, { r: 1 }, "a"]) {
    assert.equal(cistPredmet({ ...grafPar, par }), null, JSON.stringify(par));
    assert.equal(predmetIzZapisa({ ...grafPar, par }), null, JSON.stringify(par));
  }
  // označene točke grafa (točke na grafu, ideja 7)
  const grafOz = { ...graf, id: "poz1", oz: ["0ext0", "1int12"] };
  assert.deepEqual(cistPredmet(grafOz), grafOz);
  assert.deepEqual(cistPredmet({ ...grafPar, oz: ["0root1"] }), { ...grafPar, par: { a: 1.2346 }, oz: ["0root1"] });
  for (const p of [grafOz, { ...grafPar, oz: ["0root1"] }]) assert.deepEqual(predmetIzZapisa(p), cistPredmet(p));
  for (const oz of [[], {}, "0ext0", ["0ext0", "0ext0"], ["min0"], ["0tocka0"], ["0min0"], ["10ext0"], ["0ext123"], [1], Array.from({ length: 13 }, (_, k) => `0root${k}`)]) {
    assert.equal(cistPredmet({ ...graf, oz }), null, JSON.stringify(oz));
    assert.equal(predmetIzZapisa({ ...graf, oz }), null, JSON.stringify(oz));
  }
  // tabela vrednosti (ideja 8)
  const tabela = { vrsta: "tabela", id: "tab1", x: 40, y: 260, w: 320, h: 80, vnos: "y=x^2-4", c: 1, xs: [-3, -2, -1, 0, 1, 2, 3] };
  assert.deepEqual(cistPredmet(tabela), tabela);
  for (const p of [tabela, { ...tabela, par: { a: 2 } }, { ...tabela, xs: [0.123456, 1] }, { ...tabela, s0: 40 }]) assert.deepEqual(predmetIzZapisa(p), cistPredmet(p));
  for (const s0 of [0, 1000, "40", NaN]) {
    assert.equal(cistPredmet({ ...tabela, s0 }), null);
    assert.equal(predmetIzZapisa({ ...tabela, s0 }), null);
  }
  for (const xs of [undefined, [], [1], Array.from({ length: 10 }, (_, k) => k), [1, NaN], [1, 1e9], "1,2"]) {
    assert.equal(cistPredmet({ ...tabela, xs }), null, JSON.stringify(xs));
    assert.equal(predmetIzZapisa({ ...tabela, xs }), null, JSON.stringify(xs));
  }
  assert.equal(cistPredmet({ ...tabela, h: 500 }), null);
  const slabi = [
    null, [], { ...racun, vrsta: "slika" }, { ...racun, id: "a b" }, { ...racun, vnos: "" }, { ...racun, vnos: "x".repeat(201) },
    { ...racun, vnos: "2\n3" }, { ...racun, c: 2 }, { ...racun, x: 5000 }, { ...racun, y: NaN }, { ...racun, v: 2 }, { ...graf, w: 5 }, { ...graf, h: 9999 }, { ...graf, k: 2 },
    { ...korak, pred: "" }, { ...korak, pred: undefined }, { ...korak, pred: "x".repeat(201) }, { ...korak, pred: "a\nb" },
    { ...namig, w: undefined }, { ...namig, w: 10 }, { ...namig, v: 500 }, { ...namig, vnos: "a\u0007b" },
  ];
  for (const p of slabi) {
    assert.equal(cistPredmet(p), null, JSON.stringify(p));
    assert.equal(predmetIzZapisa(p), null, JSON.stringify(p));
  }
  const ok = cistaVsebina({ v: 1, poteze: [], predmeti: [racun, graf] });
  assert.deepEqual(JSON.parse(ok.json).predmeti.map((p) => p.vrsta), ["racun", "graf"]);
  assert.ok(cistaVsebina({ v: 1, poteze: [], predmeti: [{ ...racun, x: "1" }] }).napaka);
  assert.ok(cistaVsebina({ v: 1, poteze: [], predmeti: Array.from({ length: MAX_PREDMETOV + 1 }, (_, i) => ({ ...racun, id: `p${i}` })) }).napaka);
  assert.equal(cistaVsebina({ v: 1, poteze: [], predmeti: [], pr: 1 }).poznaPredmete, true);
  assert.equal(cistaVsebina({ v: 1, poteze: [], predmeti: [] }).poznaPredmete, false, "odjemalec 1. različice");
  assert.deepEqual(zmoreIzbor([poteza([[1, 1]])]), ["racun", "graf", "korak", "namig", "tabela", "tisk"]);
  assert.deepEqual(zmoreIzbor([poteza([[1, 1]], "oznacevalec")]), []);
});

// --- kot zapis v papirnatem zvezku (j 2. 12. 2026) ---

test("rezultat sedi v vrsticah kara in na črtah", () => {
  const blizu = (a, b) => assert.ok(Math.abs(a - b) < 1e-9, `${a} ≠ ${b}`);
  // zapis, visok en kvadratek: pisava 18, osnovnica tik nad črto pod zapisom, levi rob na črti kara
  let r = rezultatNaCrto({ x: 213, y: 327, v: 20 }, "karo");
  assert.deepEqual([r.x, r.v], [220, 18]);
  blizu(r.y, 340 - 2 - 0.32 * 18);
  // dva kvadratka
  r = rezultatNaCrto({ x: 200, y: 327, v: 32 }, "karo");
  assert.deepEqual([r.x, r.v], [200, 36]);
  blizu(r.y, 340 - 2 - 0.32 * 36);
  // največ trije kvadratki
  assert.equal(rezultatNaCrto({ x: 0, y: 500, v: 64 }, "karo").v, 54);
  // črte: osnovnica tik nad črto pod sredino zapisa
  r = rezultatNaCrto({ x: 213, y: 289, v: 40 }, "crte");
  assert.deepEqual([r.x, r.v], [213, 21]);
  blizu(r.y, 300 - 2 - 0.32 * 21);
  // prazna stran: nespremenjeno
  assert.deepEqual(rezultatNaCrto({ x: 213, y: 289, v: 40 }, "prazno"), { x: 213, y: 289, v: 40 });
  // ob desnem robu ostane cel na strani (tudi po poravnavi na karo)
  for (const pr of ["karo", "crte"]) {
    const d = rezultatNaCrto({ x: 660, y: 100, v: 24 }, pr, { sirina: 170 });
    assert.ok(d.x + 170 <= 800 - 12, `${pr}: ${d.x}`);
  }
});

test("graf leži na karu strani", () => {
  assert.deepEqual(grafNaKaro({ x: 107, y: 352, w: 360, h: 260 }, "karo"), { x: 100, y: 360, w: 360, h: 260 });
  const spodaj = grafNaKaro({ x: 500, y: 1100, w: 360, h: 260 }, "karo");
  assert.ok(spodaj.x + 360 <= 800 && spodaj.y + 260 <= 1120 && spodaj.x % 20 === 0 && spodaj.y % 20 === 0);
  assert.equal(grafNaKaro({ x: 107, y: 352, w: 360, h: 260 }, "crte").y % 30, 0);
  assert.deepEqual(grafNaKaro({ x: 107, y: 352, w: 360, h: 260 }, "prazno"), { x: 107, y: 352, w: 360, h: 260 });
});

test("okno grafa: kvadratek je lepa enota, cela števila na črtah kara", () => {
  // 18 × 13 kvadratkov; prileganje x ∈ [−2,1; 5], y ∈ [−1; 14]
  const v = oknoNaKaro({ xmin: -2.1, xmax: 5, ymin: -1, ymax: 14 }, { w: 360, h: 260, g: 20 });
  const ux = (v.xmax - v.xmin) / 18, uy = (v.ymax - v.ymin) / 13;
  assert.equal(ux, 0.5);
  assert.equal(uy, 2);
  assert.ok(Number.isInteger(v.xmin / ux) && Number.isInteger(v.ymin / uy));
  assert.ok(v.xmin <= -2.1 + 1 && v.xmax >= 5 - 1, "okno ostane okoli prileganja");
  // kvadratno: enaka enota na obeh oseh
  const k = oknoNaKaro({ xmin: -3, xmax: 3, ymin: -1, ymax: 1 }, { w: 360, h: 260, g: 20, kvadratno: true });
  assert.equal((k.xmax - k.xmin) / 18, (k.ymax - k.ymin) / 13);
  // brez napak plavajoče vejice: meje so točni večkratniki enote
  const d = oknoNaKaro({ xmin: 0.1, xmax: 1.7, ymin: 0, ymax: 1 }, { w: 360, h: 260, g: 20 });
  assert.ok(String(d.xmin).length <= 4 && String(d.xmax).length <= 4, `${d.xmin} ${d.xmax}`);
  // poravnava ne poveča enote po nepotrebnem: [0,3; 17,5] × [0,3; 12,5] ostane 1 na kvadratek
  assert.deepEqual(oknoNaKaro({ xmin: 0.3, xmax: 17.5, ymin: 0.3, ymax: 12.5 }, { w: 360, h: 260, g: 20 }), { xmin: 0, xmax: 18, ymin: 0, ymax: 13 });
  // okno vedno vsebuje celo prileganje (tudi ko je enota že lepa in poravnava zamakne okno)
  for (const f of [
    { xmin: -0.5, xmax: 17.5, ymin: -0.5, ymax: 12.5 },
    { xmin: -2.3, xmax: 6.7, ymin: -3, ymax: 9 },
    { xmin: 0.3, xmax: 0.9, ymin: -0.02, ymax: 0.05 },
    { xmin: -1000, xmax: 2000, ymin: -7, ymax: -2 },
    { xmin: 0.3, xmax: 17.5, ymin: 0.3, ymax: 12.5 },
  ])
    for (const kvadratno of [false, true]) {
      const o = oknoNaKaro(f, { w: 360, h: 260, g: 20, kvadratno });
      assert.ok(o.xmin <= f.xmin && o.xmax >= f.xmax && o.ymin <= f.ymin && o.ymax >= f.ymax, JSON.stringify([f, o]));
      const ux = (o.xmax - o.xmin) / 18, uy = (o.ymax - o.ymin) / 13;
      assert.ok(Math.abs(o.xmin / ux - Math.round(o.xmin / ux)) < 1e-6 && Math.abs(o.ymin / uy - Math.round(o.ymin / uy)) < 1e-6);
      if (kvadratno) assert.ok(Math.abs(ux - uy) < 1e-12);
    }
});

// --- oznake osi s pisavo roke (j 2. 12. 2026) ---

test("oznake osi: vsak drugi kvadratek, brez ničle in robov", () => {
  const o = oznakeOsi({ xmin: -3.5, xmax: 5.5, ymin: -8, ymax: 18 }, { w: 360, h: 260, mreza: 20 });
  assert.equal(o.ax, 140);
  assert.equal(o.ay, 180);
  assert.deepEqual(o.x.map((t) => t.v), [-3, -2, -1, 1, 2, 3, 4, 5]);
  assert.deepEqual(o.y.map((t) => t.v), [-4, 4, 8, 12, 16]);
  for (const t of o.x) assert.ok(Math.abs(((t.px / 20) % 1) - 0) < 1e-9 || Math.abs((t.px / 20) % 1 - 1) < 1e-9, "na črti kara");
  // os zunaj okna: null; decimalke iz koraka
  const d = oznakeOsi({ xmin: 1, xmax: 1.9, ymin: 0.2, ymax: 0.72 }, { w: 360, h: 260, mreza: 20 });
  assert.equal(d.ax, null);
  assert.equal(d.ay, null);
  assert.equal(d.dx, 1);
  assert.equal(d.dy, 2);
});

test("kotne funkcije v stopinjah: dve periodi, kvadratek deljiv s 15°, prava oblika", async () => {
  const { oknoPeriode } = await import("../public/zvezek/evklid.js");
  const { buildModel, emptyState, newId } = await import("../public/graph/model.js");
  const st = emptyState();
  st.settings.deg = true;
  st.items = ["y = sin(x)", "y = 1/2"].map((text) => ({ id: newId(), type: "expr", text, color: 2 }));
  const o = oknoPeriode(buildModel(st, { comma: true }), 360);
  assert.deepEqual([o.xmin, o.xmax], [-360, 360]);
  assert.ok(o.ymin < -1 && o.ymin > -1.6 && o.ymax > 1 && o.ymax < 1.6, JSON.stringify(o));
  const k = oknoNaKaro(o, { w: 360, h: 260, g: 20, stopinje: true });
  const ux = (k.xmax - k.xmin) / 18, uy = (k.ymax - k.ymin) / 13;
  assert.equal(ux % 15, 0);
  assert.ok(uy <= 0.25, `sin x ni stisnjen v črto (${uy} na kvadratek)`);
  assert.ok(k.xmin <= -360 && k.xmax >= 360 && k.ymin <= o.ymin && k.ymax >= o.ymax);
});

test("kotne funkcije: premaknjen val ostane val, velike periode deljive s 15°", async () => {
  const { oknoPeriode } = await import("../public/zvezek/evklid.js");
  const { buildModel, emptyState, newId } = await import("../public/graph/model.js");
  const st = emptyState();
  st.settings.deg = true;
  st.items = [{ id: newId(), type: "expr", text: "y = 100 + sin(x)", color: 2 }];
  const o = oknoPeriode(buildModel(st, { comma: true }), 360);
  assert.ok(o.ymin > 98 && o.ymax < 102, JSON.stringify(o));
  const k = oknoNaKaro({ xmin: -3600, xmax: 3600, ymin: -1, ymax: 1 }, { w: 360, h: 260, g: 20, stopinje: true });
  assert.equal(((k.xmax - k.xmin) / 18) % 15, 0);
  assert.ok(k.xmin <= -3600 && k.xmax >= 3600 && k.xmax - k.xmin < 9000, JSON.stringify(k));
});

test("zapis po kvadratkih kara: znak v kvadratek, vejica in stopinja na črti, ulomek, indeks, širina", () => {
  assert.deepEqual(celiceIzTex("= 14"), [{ z: "=" }, { z: "1" }, { z: "4" }]);
  // decimalna vejica ne vzame kvadratka
  const d = celiceIzTex("\\approx 0{,}75");
  assert.deepEqual(d, [{ z: "≈" }, { z: "0" }, { z: ",", tes: 1 }, { z: "7" }, { z: "5" }]);
  assert.equal(sirinaCelic(d), 4);
  assert.equal(sirinaCelic(d, true), 5, "≈ v ozkem kvadratku vzame dva");
  // stopinja v kotu za številom
  assert.deepEqual(celiceIzTex("30^{\\circ}"), [{ z: "3" }, { z: "0" }, { z: "°", tes: 1, gor: 1 }]);
  // ulomek: širina daljšega dela; indeks in eksponent v pol kvadratka, zaokroženo na cele
  const u = celiceIzTex("= -\\frac{7}{12}");
  assert.deepEqual(u[2], { ul: [[{ z: "7" }], [{ z: "1" }, { z: "2" }]] });
  assert.equal(sirinaCelic(u), 4);
  assert.equal(sirinaCelic(celiceIzTex("x_{1,2} = \\pm i")), 1 + 1 + 1 + 1 + 1);
  assert.equal(sirinaCelic(celiceIzTex("10^{30}")), 3);
  assert.equal(sirinaCelic(celiceIzTex("2\\sqrt{2}")), 3);
  assert.equal(sirinaCelic(celiceIzTex("x = \\sqrt{2}"), true), 4, "koren (kljukica) je en kvadratek tudi pri ozkih znakih");
  // en znak v indeksu ali eksponentu ob znaku brez svojega kvadratka; dva znaka vzameta kvadratek
  assert.equal(sirinaCelic(celiceIzTex("x_{1} = 2")), 3);
  assert.equal(sirinaCelic(celiceIzTex("3x^{2} + 1")), 4);
  assert.equal(sirinaCelic(celiceIzTex("3x^{2}")), 3, "na koncu v svojem kvadratku (ne čez rob zapisa)");
  assert.equal(celiceIzTex("y'^{2}")[2].ob, undefined, "eksponent za odvodom ni na istem mestu");
  assert.deepEqual(celiceIzTex("f^{\\prime\\prime}(x)")[1], { z: "′′", tes: 1, gor: 1, odv: 1 });
  assert.equal(celiceIzTex("\\sin x").map((c) => c.z || " ").join(""), "sin x");
  assert.equal(sirinaCelic(celiceIzTex("x_{1,2}")), 2);
  assert.equal(sirinaCelic(celiceIzTex("2e^{2x}")), 3);
  // imena funkcij so črke
  assert.equal(celiceIzTex("\\cos\\left(x\\right)").map((c) => c.z).join(""), "cos(x)");
  // odvod: črtica ob znaku brez svojega kvadratka, dve črtici skupaj (j 3. 12. 2026)
  assert.deepEqual(celiceIzTex("f'(x)").slice(0, 3), [{ z: "f" }, { z: "′", tes: 1, gor: 1, odv: 1 }, { z: "(" }]);
  assert.equal(sirinaCelic(celiceIzTex("f'(x) = 2x")), 7);
  assert.deepEqual(celiceIzTex("f''(x)")[1], { z: "′′", tes: 1, gor: 1, odv: 1 });
  assert.deepEqual(celiceIzTex("y^{\\prime}")[1], { z: "′", tes: 1, gor: 1, odv: 1 });
  assert.equal(sirinaCelic(celiceIzTex("\\Rightarrow\\ x \\in \\mathbb{R}")), 2 + 1 + 1 + 1, "»\\ « za ⇒ ne vzame kvadratka");
  // \\; je prazen kvadratek (dvojna rešitev se ne bere kot množenje); vejica za ulomkom na črti
  assert.deepEqual(celiceIzTex("-1\\;(a)").map((c) => c.z || (c.pr ? " " : "?")).join(""), "−1 (a)");
  assert.deepEqual(celiceIzTex("\\frac{9}{5},\\quad")[1], { z: ",", tes: 1 });
  // zunaj podmnožice ostane KaTeX
  assert.equal(celiceIzTex("\\begin{cases}x\\end{cases}"), null);
  assert.equal(celiceIzTex("\\sqrt[3]{2}"), null);
  assert.equal(celiceIzTex(""), null);
  // mere: do dveh kvadratkov visoko je znak širok en kvadratek, tri visoko dva
  assert.deepEqual(mereCelic(1, 20), { cw: 20, ch: 20, f: 30, ozko: false, pol: false });
  assert.deepEqual(mereCelic(2, 20), { cw: 20, ch: 40, f: 44, ozko: true, pol: true });
  assert.deepEqual(mereCelic(3, 20), { cw: 40, ch: 60, f: 72, ozko: true, pol: false });
  // prelom dolgega rezultata na \quad v vrstice stolpca
  const dolg = celiceIzTex("\\Rightarrow\\ x_{1} = 30^{\\circ},\\quad x_{2} = 150^{\\circ},\\quad x \\in [0^{\\circ};\\,360^{\\circ})");
  const vr = vrsticeCelic(dolg, 14);
  assert.equal(vr.length, 2);
  assert.ok(vr.every((v) => sirinaCelic(v) <= 14));
  assert.equal(najdaljsiDel(dolg), Math.max(...vrsticeCelic(dolg, 0).map((v) => sirinaCelic(v))));
  assert.equal(vrsticeCelic(dolg, 100).length, 1, "kar gre v vrstico, ostane v eni");
});

test("delitev strani: Evklid piše v stolpec zapisa, velikost po eni vrstici", () => {
  // levo dve tretjini (naloge), desno tretjina (stranski računi); prazna stran je en stolpec
  assert.deepEqual(stolpec({ x0: 100, x1: 300 }, "karo"), { x0: 20, x1: 560 });
  assert.deepEqual(stolpec({ x0: 600, x1: 700 }, "karo"), { x0: 560, x1: 800 });
  assert.deepEqual(stolpec({ x0: 600, x1: 700 }, "prazno"), { x0: 0, x1: 800 });
  // rezultat iz desnega stolpca ne gre čez rob strani in ne levo čez delitev
  const ok = { x0: 600, x1: 700, y0: 100, y1: 130, w: 100, h: 30 };
  const m = mestoRezultata(ok, 120, { W: 800, x0: 560 });
  assert.ok(m.x >= 572 && m.x + 120 <= 788, JSON.stringify(m));
  const r = rezultatNaCrto({ x: m.x, y: m.y, v: 24 }, "karo", { sirina: 120, W: 800, x0: 560 });
  assert.ok(r.x >= 560 && r.x + 120 <= 800 && r.x % 20 === 0, JSON.stringify(r));
  // levi stolpec: rezultat ne gre čez delitev
  const r2 = rezultatNaCrto({ x: 500, y: 300, v: 24 }, "karo", { sirina: 200, W: 560, x0: 60 });
  assert.ok(r2.x + 200 <= 560, JSON.stringify(r2));
  // graf v desnem stolpcu ostane desno od delitve
  const g = grafNaKaro(mestoGrafa(ok, { w: 200, h: 140, W: 800, x0: 560 }), "karo", { W: 800, x0: 560 });
  assert.ok(g.x >= 560 && g.x + 200 <= 800, JSON.stringify(g));
  // sistem v dveh vrsticah: višina ene vrstice, ne obeh
  const crta = (y, x = 100) => ({ o: "pero", pts: [[x, y], [x + 40, y + 24]] });
  assert.equal(visinaVrstice([crta(100), crta(102, 160), crta(140)]), 26);
  assert.equal(visinaVrstice([crta(100)]), 24);
});

test("laso zajame dvignjen eksponent nad vrstico (x² − 3x + 9 = 0), vrstice višje ne", () => {
  const p = (x0, y0, x1, y1) => ({ o: "pero", pts: [[x0, y0], [x1, y1], [x0, y1]] });
  // vrstica višje: 2x − 7y = 4 (y s spodnjim lokom)
  const zgoraj = [p(100, 100, 118, 130), p(122, 108, 140, 130), p(150, 112, 170, 150), p(180, 110, 200, 130)];
  // izbrana vrstica: x, −, 3, x, +, 9, =, 0; eksponent 2 nad x, laso ga ni zajel
  const x = p(100, 192, 118, 212);
  const dva = p(121, 172, 132, 189);
  const ostalo = [p(136, 200, 146, 202), p(150, 188, 164, 212), p(168, 194, 184, 212), p(190, 196, 202, 208), p(206, 188, 220, 214), p(226, 198, 238, 204), p(242, 188, 260, 214)];
  const poteze = [...zgoraj, x, dva, ...ostalo];
  const k = (s) => poteze.indexOf(s);
  const izbor = [x, ...ostalo].map(k);
  assert.deepEqual(zEksponenti(poteze, izbor), [...izbor, k(dva)].sort((a, b) => a - b));
  // ko je eksponent že izbran, se nič ne spremeni; prazen izbor ostane prazen
  assert.deepEqual(zEksponenti(poteze, [...izbor, k(dva)].sort((a, b) => a - b)), [...izbor, k(dva)].sort((a, b) => a - b));
  assert.deepEqual(zEksponenti(poteze, []), []);
  // velik znak nad vrstico (cela beseda ali ulomek) ni eksponent
  const velik = p(120, 150, 180, 190);
  assert.ok(!zEksponenti([...poteze, velik], izbor).includes(poteze.length));
  // eksponent ostane v isti vrstici (Preveri korak ga ne loči v svojo vrstico)
  assert.equal(vrsticeIzbora(zEksponenti(poteze, izbor).map((k) => poteze[k])).length, 1);
});

test("eksponent ob izboru: vrstica višje na črtah ostane zunaj; x¹⁰ cel; pod visoko črko f", () => {
  const p = (x0, y0, x1, y1) => ({ o: "pero", pts: [[x0, y0], [x1, y1], [x0, y1]] });
  // črte (30 točk): vrstica višje sega do 1 točke pod črto, med vrsticama ≈ 7 točk
  const zgoraj = [p(100, 136, 114, 151), p(118, 136, 132, 151), p(136, 146, 139, 156), p(142, 136, 156, 151)]; // »xx,x«
  const spodaj = [p(100, 158, 114, 180), p(118, 158, 132, 180), p(136, 158, 150, 180)];
  const poteze = [...zgoraj, ...spodaj];
  const izbor = spodaj.map((s) => poteze.indexOf(s));
  assert.deepEqual(zEksponenti(poteze, izbor), izbor, "vrstica višje in vejica nista eksponent");
  // 2^10 na koncu vrstice: obe števki eksponenta
  const dva = p(100, 200, 114, 224);
  const ena = p(116, 188, 120, 202), nic = p(123, 188, 131, 202);
  const q = [dva, ena, nic];
  assert.deepEqual(zEksponenti(q, [0]), [0, 1, 2]);
  // f(x) = x²: f je višja od eksponenta, kvadrat nad x se vseeno zajame
  const ff = p(100, 180, 112, 230), x = p(150, 205, 164, 225), kv = p(166, 192, 174, 204);
  assert.deepEqual(zEksponenti([ff, x, kv], [0, 1]), [0, 1, 2]);
});

test("spremenljivke na strani: prirejanja nad zapisom, po vrsti branja; x in y ostaneta neznanki", async () => {
  const r = (id, x, y, vnos, c = 1) => ({ vrsta: "racun", id, x, y, v: 24, vnos, c });
  const a5 = r("a1", 40, 100, "a=5");
  const b = r("b1", 40, 160, "b=a+1");
  const a7 = r("a2", 40, 400, "a=7");
  const xr = r("x1", 40, 60, "x=3");
  const ul = r("u1", 300, 100, "c=2,5");
  const vse = [b, a7, a5, xr, ul];
  assert.deepEqual(await spremenljivkeNa(vse, { x: 40, y: 300 }), { a: 5, b: 6, c: 2.5 });
  assert.deepEqual(await spremenljivkeNa(vse, { x: 40, y: 500 }), { a: 7, b: 6, c: 2.5 }, "kasnejše prirejanje velja nižje");
  assert.deepEqual(await spremenljivkeNa(vse, { x: 200, y: 100 }), { a: 5 }, "v isti vrstici le levo");
  assert.deepEqual(await spremenljivkeNa(vse, { x: 40, y: 80 }), {}, "nič nad zapisom (x = 3 ni spremenljivka)");
  // ista vrstica pri različni velikosti pisave (1 in 2 kvadratka): levo je prej
  const mali = { ...r("m1", 40, 192.24, "2a"), v: 18 };
  const velik = { ...r("m2", 300, 186.48, "a=5"), v: 36 };
  assert.deepEqual(await spremenljivkeNa([mali, velik, r("a0", 40, 100, "a=3")], mali), { a: 3 });
  // izračun z njimi; enačba v tej črki se še vedno reši
  assert.equal((await izracunaj("2a+1", { vars: { a: 5 } })).rez, "= 11");
  assert.equal((await izracunaj("2a+1", { vars: { a: 5 } })).spremenljivke, true);
  assert.match((await izracunaj("3a-1=8", { vars: { a: 5 } })).rez || "", /3/);
  assert.equal((await izracunaj("3a-1=8", { vars: { a: 5 } })).spremenljivke, undefined);
  assert.match((await izracunaj("t^2=9", { vars: { t: 2 } })).rez || "", /3/);
  assert.equal((await izracunaj("a x=10", { vars: { a: 5 } })).rez?.includes("2"), true);
  // podpis se spremeni le ob prirejanju
  const p0 = podpisPrirejanj(vse);
  assert.equal(podpisPrirejanj([...vse, r("z1", 40, 600, "2+2")]), p0);
  assert.notEqual(podpisPrirejanj([...vse, r("z2", 40, 600, "d=1")]), p0);
});

test("drsnik na grafu: parametri grafa (y = a·x²), le ko so dovoljeni; spremenljivka s strani ima prednost", async () => {
  assert.deepEqual((await izracunaj("y=a x^2", { par: {} })).parametri, { a: 1 });
  assert.deepEqual((await izracunaj("y=a x^2", { par: { a: 2.5 } })).parametri, { a: 2.5 });
  assert.equal((await izracunaj("y=a x^2")).graf, null, "brez dovoljenja ni grafa");
  const s = await izracunaj("y=a x^2+b", { par: {}, vars: { a: 5 } });
  assert.deepEqual(s.parametri, { b: 1 });
  assert.equal((await izracunaj("y=a x^2+b x+c+d", { par: {} })).parametri, undefined, "največ 3 parametri");
  assert.equal((await izracunaj("y=x^2", { par: {} })).parametri, undefined);
  // tudi kotne, potence in eksponentne funkcije (kalkulator jih brez a javi kot manjkajočo črko)
  for (const v of ["y=a sin(x)", "y=sin(a x)", "y=x^a", "y=e^x+a", "f(x)=a x^2"]) assert.deepEqual((await izracunaj(v, { par: {} })).parametri, { a: 1 }, v);
  // r je v kalkulatorju grafov polarna koordinata, ne parameter; enačba brez y ostane enačba
  assert.equal((await izracunaj("y=r x^2", { par: {} })).parametri, undefined);
  assert.equal(cistiParametri({ r: 1 }), null);
  const e = await izracunaj("a x+3=0", { par: {} });
  assert.equal(e.parametri, undefined);
  assert.equal(e.napaka?.kljuc, "zv.calc.none");
});

test("točke na grafu: ključ po krivulji, vrsti in zaporedju (teme ostane teme ob drsniku); zapis koordinat", () => {
  const t = (ci, x, y, ...types) => ({ ci, x, y, types });
  const k = kljuciTock([t(0, 2, 0, "root"), t(0, -2, 0, "root"), t(0, 0, -4, "yint", "min"), t(1, 1, 1, "int"), t(0, 5, 5, "neznano")]);
  assert.deepEqual(k.map((x) => [x.x, x.k]), [[-2, "0root0"], [0, "0ext0"], [2, "0root1"], [1, "1int0"]]);
  // obrnjena parabola (drsnik a < 0): teme je še vedno »0ext0«
  assert.deepEqual(kljuciTock([t(0, 0, 4, "max")]).map((x) => x.k), ["0ext0"]);
  assert.equal(zapisTocke(0, -4), "(0; −4)");
  assert.equal(zapisTocke(-1.23456, 0.004), "(−1,23; 0)");
  assert.equal(zapisTocke(30, 0.5, { c: 0, stopinje: true }), "(30°, 0.5)");
  assert.deepEqual(cistiOznake(["0ext0"]), ["0ext0"]);
  assert.equal(cistiOznake(["0ext0", "0ext0"]), null);
});

test("tabela vrednosti: x iz okna grafa (okoli ničel in temena), kotne v stopinjah v lepih korakih, »/« ni definirano", async () => {
  const t = await tabelaVrednosti("y=x^2-4");
  assert.deepEqual(t.xs, [-3, -2, -1, 0, 1, 2, 3]);
  assert.deepEqual(t.ys, [5, 0, -3, -4, -3, 0, 5]);
  assert.equal(t.ime, "y");
  const s = await tabelaVrednosti("y=sin(x)");
  assert.deepEqual(s.xs, [0, 45, 90, 135, 180, 225, 270, 315, 360]);
  assert.equal(s.stopinje, true);
  const tg = await tabelaVrednosti("y=tan(x)");
  assert.deepEqual(tg.xs, [0, 30, 60, 90, 120, 150, 180]);
  assert.equal(tg.ys[3], null, "tan 90° ni definiran");
  const f = await tabelaVrednosti("f(x)=1/x", { xs: [-1, 0, 1] });
  assert.deepEqual([f.ime, f.ys], ["f(x)", [-1, null, 1]]);
  // brez privzetih parametrov (a = 1 bi bil izmišljen); s spremenljivko s strani da
  assert.equal(await tabelaVrednosti("y=a x^2"), null);
  assert.deepEqual((await tabelaVrednosti("y=a x^2", { vars: { a: 2 }, xs: [1, 2] })).ys, [2, 8]);
  assert.equal((await izracunaj("y=a x^2", { par: {} })).tabela, undefined);
  for (const v of ["y^2=x", "y>x", "y=x^2-4=0"]) assert.equal((await izracunaj(v, { par: {} })).tabela, undefined, v);
  assert.equal((await izracunaj("y=x^2-4", { par: {} })).tabela, true);
  // kotna s periodo, ki je ne deli 15°: korak deli periodo
  const s5 = await tabelaVrednosti("y=sin(5x)");
  assert.equal(s5.xs[s5.xs.length - 1], 72);
  // zapis vrednosti: točno do 4 decimalk, majhne na 2 mestni števki
  assert.deepEqual([0.125, Math.SQRT2, Math.exp(-6), 1e-7, -0.5, 1 / 3].map((v) => zapisVrednosti(v, 1)), ["0,125", "1,41", "0,0025", "≈ 0", "−0,5", "0,33"]);
  assert.equal(await tabelaVrednosti("x^2+y^2=4"), null, "krožnica ni funkcija");
  assert.equal(await tabelaVrednosti("2+3"), null);
  assert.ok(izbiraXs({ xmin: -50, xmax: 50, ymin: -1, ymax: 1 }).length <= 9);
  // preširoka tabela izpusti vrednosti z robov; na karu stolpci na celih kvadratkih
  const m = mereTabele({ xs: [-4, -3, -2, -1, 0, 1, 2, 3, 4], ys: [1, 2, 3, 4, 5, 6, 7, 8, 9], ime: "y" }, { sirina: 200 });
  assert.ok(m.w <= 200 && m.xs.includes(0), JSON.stringify(m));
  assert.equal(m.w % 20, 0);
  // kotna preširoka: vsaka druga vrednost, perioda ostane cela (0° … 360°)
  const k = mereTabele({ xs: [0, 45, 90, 135, 180, 225, 270, 315, 360], ys: [0, 0.71, 1, 0.71, 0, -0.71, -1, -0.71, 0], ime: "y", stopinje: true }, { sirina: 496 });
  assert.deepEqual(k.xs, [0, 90, 180, 270, 360]);
  // tabela na črtah (prej ReferenceError CRTE: tabela se na črtanem papirju ni naredila): vrstica je razmik črt
  const crte = mereTabele({ xs: [0, 1, 2], ys: [0, 1, 4], ime: "y" }, { predloga: "crte", sirina: 400 });
  assert.equal(crte.h, 60, JSON.stringify(crte));
});

test("lastnosti grafa za preveri skico: robovi območja, asimptote, točke zunaj okna, stopinje in π, strežnik jih sprejme", async () => {
  const { lastnostiGrafa } = await import("../public/zvezek/evklid.js");
  const { VRSTICE_LASTNOSTI } = await import("../server/zvezek.js");
  const L = async (v, o) => {
    const s = await lastnostiGrafa(v, o);
    for (const vr of s.split("\n")) assert.match(vr, VRSTICE_LASTNOSTI, vr);
    return s;
  };
  let s = await L("y=sqrt(x)");
  assert.match(s, /definirana za x ≥ 0/);
  assert.match(s, /ničle: x = 0\n/);
  assert.match(s, /presečišče z osjo y: \(0, 0\)/);
  assert.match(await L("y=sqrt(25-x)"), /definirana za x ≤ 25\nničle: x = 25\n/);
  s = await L("y=sqrt(x-20)");
  assert.match(s, /ničle: x = 20/);
  assert.match(s, /os y: graf je ne seka/);
  s = await L("y=ln(x)");
  assert.match(s, /definirana za x > 0/);
  assert.match(s, /ničle: x = 1/);
  assert.match(s, /navpična asimptota: x = 0/);
  assert.match(await L("y=1/(x-2)"), /navpična asimptota: x = 2/);
  assert.match(await L("y=1/x^2"), /navpična asimptota: x = 0/);
  assert.match(await L("y=sqrt(x^2-4)"), /definirana za x ≤ -2 ali x ≥ 2/);
  // ničle in teme zunaj okna grafa
  assert.match(await L("y=x^2/1000-3"), /ničle: x = -54.77, x = 54.77/);
  s = await L("y=(x-300)^2");
  assert.match(s, /ničle: x = 300/);
  assert.match(s, /minimum: \(300, 0\)/);
  // e^x pri x < −745 da 0: to ni ničla
  assert.match(await L("y=e^x"), /ničel na x od -1000 do 1000 ni/);
  assert.match(await L("y=tan(x)"), /navpična asimptota: x = -90°, x = 90°/);
  s = await L("y=sin(x)", { rad: true });
  assert.match(s, /\(x v radianih\)/);
  assert.match(s, /maksimum: \(-3π\/2, 1\), \(π\/2, 1\)/);
  // tan v radianih: asimptoti pri ±π/2, brez lažnih ekstremov ob polih; pola sode stopnje med vzorci
  s = await L("y=tan(x)", { rad: true });
  assert.match(s, /navpična asimptota: x = -π\/2, x = π\/2/);
  assert.doesNotMatch(s, /minimum|maksimum|e\+|e-/);
  s = await L("y=1/cos(x)", { rad: true });
  assert.doesNotMatch(s, /e\+/);
  assert.match(s, /minimum: .*\(0, 1\)/);
  assert.match(await L("y=1/(x-2.1)^2"), /navpična asimptota: x = 2.1/);
  assert.match(await L("y=ln(abs(x-2.1))"), /navpična asimptota: x = 2.1/);
  assert.doesNotMatch(await L("y=1/(x^2+1)"), /asimptota/);
  assert.doesNotMatch(await L("y=-x^2+1000"), /asimptota/);
  // ploska ničla (x⁶) in teme
  s = await L("y=x^6");
  assert.match(s, /ničle: x = 0\n/);
  assert.match(s, /minimum: \(0, 0\)/);
  // e^(−x²): podkoračitev ni ničla, hitro (prej tisoče »ničel«)
  const t0 = Date.now();
  assert.match(await L("y=e^(-x^2/2)"), /ničel na x od -1000 do 1000 ni\n.*\nmaksimum: \(0, 1\)/);
  assert.ok(Date.now() - t0 < 300);
  // kotne brez periode v stopinjah z °; majhne vrednosti niso 0
  assert.match(await L("y=x*sin(x)"), /ničle: .*x = 180°/);
  assert.match(await L("y=1/(x+500.1)"), /presečišče z osjo y: \(0, 0.002\)/);
  assert.equal(await lastnostiGrafa("y=a*x^2"), null); // parameter: ni enega pravega grafa
});

test("urejanje izbora (funkcija 1): premik, povečava ob levem zgornjem kotu, meje strani, ročaj, lepljenje", async () => {
  const { premakni, okvirPo, omejiPremik, faktor, naRocaju, vOkvirju, mestoLepljenja, MIN_F, MAX_F, ROB_IZBORA } = await import("../public/zvezek/laso.js");
  const s = poteza([[100, 100], [200, 150]]);
  s.okvir = { x0: 100, y0: 100, x1: 200, y1: 150, w: 100, h: 50 };
  s._pot = {};
  const b = s.okvir;
  // premik in povečava: točka gre v ox + (x − ox)·f + dx; pritisk ostane, okvir je nov, shranjena pot ne
  const [n] = premakni([s], { ox: 100, oy: 100, f: 2, dx: 10, dy: -5 });
  assert.deepEqual(n.pts, [[110, 95, 0.5], [310, 195, 0.5]]);
  assert.deepEqual([n.okvir.x0, n.okvir.y1], [110, 195]);
  assert.equal(n._pot, undefined);
  assert.notEqual(n, s, "nova poteza (zgodovina hrani staro)");
  assert.deepEqual(s.pts[0], [100, 100, 0.5], "izvirnik ostane");
  assert.deepEqual(okvirPo(b, { f: 2, dx: 10, dy: 0 }), { x0: 110, y0: 100, x1: 310, y1: 200, w: 200, h: 100 });
  // ostane na strani 800 × 1120
  assert.deepEqual(omejiPremik(b, { ox: 100, oy: 100, f: 1, dx: -500, dy: 2000 }), { ox: 100, oy: 100, f: 1, dx: -100, dy: 970 });
  assert.equal(omejiPremik(b, { ox: 100, oy: 100, f: 1, dx: 650, dy: 0 }).dx, 600);
  // povečava po diagonali; vlek vstran je ne spremeni; meje in rob strani
  assert.equal(faktor(b, 300, 200), 2);
  assert.ok(Math.abs(faktor(b, 300 + 50, 200 - 100) - faktor(b, 300, 200)) < 1e-9);
  assert.equal(faktor(b, 100, 100), MIN_F);
  assert.equal(faktor({ x0: 600, y0: 100, x1: 700, y1: 150, w: 100, h: 50 }, 5000, 5000), 2, "do desnega roba strani");
  assert.equal(faktor({ x0: 0, y0: 0, x1: 10, y1: 10, w: 10, h: 10 }, 900, 900), MAX_F);
  // ročaj v spodnjem desnem kotu okvirja z robom; okvir z robom
  assert.ok(naRocaju(b, 200 + ROB_IZBORA + 3, 150 + ROB_IZBORA, 8));
  assert.ok(!naRocaju(b, 150, 125, 8));
  assert.ok(vOkvirju(b, 150, 125) && vOkvirju(b, 100 - ROB_IZBORA, 100) && !vOkvirju(b, 100 - ROB_IZBORA - 1, 100));
  // lepljenje: zamik 20 ob izvirniku, ali na dotik (levi zgornji kot), vedno na strani
  assert.deepEqual([mestoLepljenja(b).dx, mestoLepljenja(b).dy], [20, 20]);
  assert.deepEqual([mestoLepljenja(b, 400, 600).dx, mestoLepljenja(b, 400, 600).dy], [300, 500]);
  assert.deepEqual([mestoLepljenja(b, 790, 1110).dx, mestoLepljenja(b, 790, 1110).dy], [600, 970]);
});

test("AUDIT-305: skrita poteza svinčnika za krogom ne prepreči izbire obkroženega zapisa", () => {
  const poteza = (pts, o = "pero", k) => ({ o, b: "modra", d: 2, ...(k ? { k } : {}), pts: pts.map(([x, y]) => [x, y, 0.5]) });
  const krog = poteza(Array.from({ length: 21 }, (_, i) => [100 + 60 * Math.cos((2 * Math.PI * i) / 20), 100 + 60 * Math.sin((2 * Math.PI * i) / 20)]));
  const notri = poteza([[90, 100], [110, 100]]);
  const svincnik = poteza([[400, 400], [450, 420]], "pero", 2);
  const skrita = (s) => s.k === 2;
  assert.equal(zankaPri([notri, krog, svincnik], 160, 100, 6), null, "brez skritih: svinčnik je zadnja poteza");
  assert.deepEqual(zankaPri([notri, krog, svincnik], 160, 100, 6, skrita), { k: 1, kateri: [0] }, "skrit svinčnik se preskoči");
});

test("AUDIT-305: tabela vrednosti obdrži x brez zaokroževanja (pol tan(7x) pri 90/7° ostane »ni definirano«)", async () => {
  const t = await tabelaVrednosti("y=tan(7*x)");
  const i = t.xs.findIndex((x) => Math.abs(x - 90 / 7) < 1e-6);
  assert.ok(i > 0 && t.ys[i] === null, "pred shranjevanjem: ni definirano");
  const tabela = { vrsta: "tabela", id: "t7", x: 40, y: 260, w: 320, h: 80, vnos: "y=tan(7*x)", c: 1, xs: t.xs };
  for (const [ime, p] of [["odjemalec", predmetIzZapisa(tabela)], ["strežnik", cistPredmet(JSON.parse(JSON.stringify(tabela)))]]) {
    assert.deepEqual(p.xs, t.xs, ime);
    const po = await tabelaVrednosti("y=tan(7*x)", { xs: p.xs });
    assert.equal(po.ys[i], null, `${ime}: po shranjevanju še vedno ni definirano`);
  }
});
