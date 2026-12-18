// Tabla iz kosov, odjemalec (public/zvezek/kosi.js, PR 3): razdelitev kot strežnik, razlika, trismerno združevanje,
// vidni kosi in razveljavi po združitvi (odstrani namesto splice(indexOf, 1)). Čiste funkcije, brez strežnika.
import test from "node:test";
import assert from "node:assert/strict";
import { razdeliNaKose as razdeliStreznik } from "../server/zvezek-kosi.js";
import { odstrani, razdeliNaKose } from "../public/zvezek/poteza.js";
import { razdeli, zapisPoteze, zapisKosa, razlika, zdruzi, dvojniki, vidniKosi, kljuc, izKljuca } from "../public/zvezek/kosi.js";

const poteza = (x, y, o = {}) => ({ o: "pero", b: "modra", d: 0, pts: [[x, y, 0.5], [x + 30, y + 5, 0.6], [x + 60, y - 4, 0.4]], ...o });
const racun = (id, x, y, vnos = "1+1") => ({ vrsta: "racun", id, x, y, v: 20, vnos, c: 0 });
const premakni = (s, dx, dy) => ({ ...s, pts: s.pts.map(([x, y, p]) => [x + dx, y + dy, p]) }); // laso: nov predmet
const shrani = (kosi) => new Map([...kosi].map(([k, kos]) => [k, zapisKosa(kos).niz]));
const vsebinaS = (kos) => ({ vsebina: zapisKosa(kos)?.vsebina ?? null }); // kos, kot ga vrne GET …/kosi

// robovi: 1199,96 (zapis 4800/4 = 1200: kos 1), 1199,8 (zapis 1199,75: kos 0), -0,1 (zapis -0: kos 0), -0,2 (zapis
// -0,25: kos -1), daleč negativno
const POTEZE = [poteza(10, 10), poteza(1199.96, 5), poteza(1199.8, 1199.8), poteza(-0.1, -0.1), poteza(-0.2, 3), poteza(-2500, -1300), poteza(40, 40), poteza(1300, 2500)];
const PREDMETI = [racun("a", 1199.96, -0.04), racun("b", 1199.94, -0.06), racun("c", -1200, 0), racun("d", 50, 60)];

test("razdeli: isti kosi kot strežnik (negativne lege, robovi 1199,96 in -0,1), vrstni red ostane", () => {
  const odj = razdeli(POTEZE, PREDMETI);
  const str = razdeliStreznik({ poteze: POTEZE.map((s) => zapisPoteze(s).z), predmeti: PREDMETI });
  assert.deepEqual([...odj.keys()].sort(), [...str.keys()].sort());
  for (const [k, kos] of odj) {
    const s = str.get(k);
    assert.deepEqual([kos.kx, kos.ky], [s.kx, s.ky]);
    assert.deepEqual(kos.poteze.map((p) => zapisPoteze(p).z), s.poteze, k);
    assert.deepEqual(kos.predmeti, s.predmeti, k);
  }
  assert.deepEqual(odj.get("1,0").poteze, [POTEZE[1]], "1199,96 → kos 1 (zapis v četrtinah, kot strežnik)");
  assert.deepEqual(odj.get("0,0").poteze, [POTEZE[0], POTEZE[2], POTEZE[3], POTEZE[6]], "1199,8 (zapis 1199,75) in -0,1 → kos 0; vrstni red ostane");
  assert.deepEqual(odj.get("-1,0").poteze, [POTEZE[4]], "-0,2 → kos -1");
  assert.deepEqual(odj.get("0,-1").predmeti.map((p) => p.id), ["b"], "1199,94 / -0,06 → kos 0,-1");
  assert.deepEqual(odj.get("1,0").predmeti.map((p) => p.id), ["a"]);
  assert.ok(odj.get("0,0").poteze[0] === POTEZE[0], "isti predmeti (istovetnost)");
  assert.ok([...odj.values()].every((k) => !Object.is(k.kx, -0) && !Object.is(k.ky, -0)), "brez -0");
  // skupna razdelitev v poteza.js je enaka strežnikovi tudi na kodirani vsebini
  const kod = { poteze: POTEZE.map((s) => zapisPoteze(s).z), predmeti: PREDMETI };
  assert.deepEqual([...razdeliNaKose(kod)], [...razdeliStreznik(kod)]);
  assert.deepEqual(izKljuca(kljuc(-3, 2)), [-3, 2]);
});

test("zapis poteze: WeakMap (isti zapis), ob novih točkah znova; zapis kosa kot JSON.stringify", () => {
  const s = poteza(5, 5);
  assert.ok(zapisPoteze(s) === zapisPoteze(s));
  const prej = zapisPoteze(s).niz;
  s.pts.push([100, 100, 0.5]);
  assert.notEqual(zapisPoteze(s).niz, prej, "nova točka na mestu: zapis znova");
  const z = zapisKosa({ poteze: [s, poteza(9, 9)], predmeti: [racun("x", 3, 4), { vrsta: "neznan", id: "q", x: 1, y: 1 }] });
  assert.equal(z.niz, JSON.stringify(z.vsebina));
  assert.equal(z.vsebina.predmeti.length, 1, "neveljaven predmet izpade (kot shramba.js zapis)");
  assert.equal(zapisKosa({ poteze: [], predmeti: [] }), null);
  // točka čez mejo z robom 90 se vpne kot shramba.js zapis; vpet zapis ne gre v predpomnilnik
  const dalec = poteza(500, 500);
  assert.equal(zapisPoteze(dalec, [0, 0, 400, 400]).z.t[0], 490 * 4);
  assert.equal(zapisPoteze(dalec).z.t[0], 500 * 4);
});

test("razlika: le spremenjeni kosi; izpraznjen kos je null; premik z lasom čez rob umaže oba kosa", () => {
  const poteze = POTEZE.slice(), predmeti = PREDMETI.slice();
  const shranjeni = shrani(razdeli(poteze, predmeti));
  assert.equal(razlika(razdeli(poteze, predmeti), shranjeni).size, 0, "brez sprememb nič");

  poteze.push(poteza(100, 100));
  let r = razlika(razdeli(poteze, predmeti), shranjeni);
  assert.deepEqual([...r.keys()], ["0,0"]);
  assert.equal(r.get("0,0").vsebina.poteze.length, 5);

  // premik predmeta (nov predmet) le v svojem kosu
  const p2 = predmeti.slice();
  p2[3] = { ...p2[3], x: 70 };
  assert.deepEqual([...razlika(razdeli(POTEZE, p2), shranjeni).keys()], ["0,0"]);

  // laso: poteza iz kosa 0,0 čez rob v kos 1,0 (nov predmet na istem mestu v vrstnem redu)
  const laso = POTEZE.slice();
  laso[6] = premakni(laso[6], 1180, 0);
  r = razlika(razdeli(laso, PREDMETI), shranjeni);
  assert.deepEqual([...r.keys()].sort(), ["0,0", "1,0"]);
  assert.equal(r.get("1,0").vsebina.poteze.length, 2);

  // radirka zbriše edino potezo kosa -3,-2 → null (PUT vsebina null)
  const brez = POTEZE.filter((s) => s !== POTEZE[5]);
  r = razlika(razdeli(brez, PREDMETI), shranjeni);
  assert.deepEqual([...r], [["-3,-2", null]]);
});

test("združi: črnilo obeh naprav, lokalni izbris ostane, istovetnost lokalnih potez, nova osnova", () => {
  const [A, B, C, D] = [poteza(10, 10), poteza(200, 200), poteza(300, 300), poteza(400, 400)];
  const osnova = zapisKosa({ poteze: [A, B] }).niz;
  // ta naprava: zbrisala A, narisala C; druga naprava (strežnik): dodala D
  const streznik = vsebinaS({ poteze: [A, B, D].map((s) => ({ ...s })) });
  const r = zdruzi(streznik, osnova, { poteze: [B, C], predmeti: [] });
  assert.deepEqual(r.poteze.map((s) => zapisPoteze(s).niz), [B, D, C].map((s) => zapisPoteze(s).niz));
  assert.ok(r.poteze[0] === B && r.poteze[2] === C, "lokalni potezi obdržita istovetnost (razveljavi dela)");
  assert.ok(r.poteze[1] !== D, "poteza s strežnika je nov predmet");
  assert.equal(r.osnova, zapisKosa({ poteze: [A, B, D] }).niz, "osnova = strežnikov kos");
  assert.notEqual(zapisKosa(r).niz, r.osnova, "rezultat je treba shraniti (C)");

  // druga naprava je zbrisala B, ta je ni spremenila: B izgine
  const r2 = zdruzi(vsebinaS({ poteze: [A] }), osnova, { poteze: [A, B] });
  assert.deepEqual(r2.poteze, [A]);
  // izgubljen odgovor: strežnik že ima C, ki ga osnova nima: C le enkrat (unija)
  const r3 = zdruzi(vsebinaS({ poteze: [A, B, C] }), osnova, { poteze: [A, B, C] });
  assert.deepEqual(r3.poteze, [A, B, C]);
  // strežnikov kos je prazen (druga naprava je vse zbrisala), lokalno nova poteza ostane
  const r4 = zdruzi({ vsebina: null }, osnova, { poteze: [A, B, C] });
  assert.deepEqual(r4.poteze, [C]);
  assert.equal(r4.osnova, null);
  // kos, ki ga še ni bilo (osnova null): unija
  assert.deepEqual(zdruzi(vsebinaS({ poteze: [D] }), null, { poteze: [C] }).poteze.map((s) => zapisPoteze(s).niz), [D, C].map((s) => zapisPoteze(s).niz));
  // neberljiv kos ostane, kot je na napravi
  const r5 = zdruzi({ vsebina: { v: 1, poteze: [], predmeti: [] }, neberljiv: 1 }, osnova, { poteze: [A, B], predmeti: [] });
  assert.deepEqual(r5.poteze, [A, B]);
  assert.equal(r5.osnova, osnova);
});

test("združi poteze kot trismerno večkratno množico: lokalni dvojnik, izgubljen odgovor, izbris ene od dveh enakih", () => {
  const [a, c, d] = [poteza(10, 10), poteza(300, 300), poteza(500, 500)];
  const niz = (r) => r.poteze.map((s) => zapisPoteze(s).niz).sort();
  // osnova [a], lokalno [a, a′] (isti zapis), strežnik [a, c]: obe a in c (prej le 2 potezi, a′ izgubljena)
  const a2 = { ...a, pts: a.pts.map((t) => t.slice()) };
  const r = zdruzi(vsebinaS({ poteze: [a, c] }), zapisKosa({ poteze: [a] }).niz, { poteze: [a, a2] });
  assert.deepEqual(niz(r), [a, a, c].map((s) => zapisPoteze(s).niz).sort());
  assert.ok(r.poteze.includes(a) && r.poteze.includes(a2), "obe lokalni potezi obdržita istovetnost");
  // izgubljen odgovor z dvojnikom: prejšnji PUT [a, a′] je uspel, strežnik ima [a, a, d]: a le dvakrat, d zraven
  const r2 = zdruzi(vsebinaS({ poteze: [a, a2, d] }), zapisKosa({ poteze: [a] }).niz, { poteze: [a, a2] });
  assert.deepEqual(niz(r2), [a, a, d].map((s) => zapisPoteze(s).niz).sort());
  // izgubljen odgovor: strežnik že ima obe lokalno dodani (c, d) in nič drugega: brez podvajanja
  const r3 = zdruzi(vsebinaS({ poteze: [a, c, d] }), zapisKosa({ poteze: [a] }).niz, { poteze: [a, c, d] });
  assert.deepEqual(r3.poteze, [a, c, d]);
  // lokalno zbrisana ena od dveh enakih (osnova [a, a′], lokalno [a]), strežnik [a, a′, c]: ena a in c
  const r4 = zdruzi(vsebinaS({ poteze: [a, a2, c] }), zapisKosa({ poteze: [a, a2] }).niz, { poteze: [a] });
  assert.deepEqual(niz(r4), [a, c].map((s) => zapisPoteze(s).niz).sort());
  assert.ok(r4.poteze[0] === a);
  // druga naprava je dodala še eno a, ta eno zbrisala (osnova [a, a′], lokalno [a], strežnik [a, a′, a″]): dve a
  const r5 = zdruzi(vsebinaS({ poteze: [a, a2, a2] }), zapisKosa({ poteze: [a, a2] }).niz, { poteze: [a] });
  assert.equal(r5.poteze.length, 2);
});

test("poteze se ne spreminjajo na mestu: ključ predpomnilnika je istovetnost pts (sprememba točke ostane neopažena)", () => {
  const s = poteza(5, 5);
  const prej = zapisPoteze(s).niz;
  s.pts[0][0] = 900; // prepovedano: zapis ostane star (zato premik naredi novo potezo z novo tabelo točk)
  assert.equal(zapisPoteze(s).niz, prej);
  const nova = { ...s, pts: s.pts.map((t) => t.slice()) };
  assert.notEqual(zapisPoteze(nova).niz, prej, "nova poteza (nova tabela točk): nov zapis");
});

test("združi predmete po id: lokalna sprememba in istovetnost, nov s strežnika, izbris proti spremembi", () => {
  const p1 = racun("p1", 10, 10), p2 = racun("p2", 20, 20), p3 = racun("p3", 30, 30);
  const osnova = zapisKosa({ predmeti: [p1, p2] }).niz;
  const p1L = { ...p1, vnos: "2+2" }; // ta naprava: urejen p1 (nov predmet)
  const r = zdruzi(vsebinaS({ predmeti: [p1, p2, p3] }), osnova, { poteze: [], predmeti: [p2, p1L] });
  assert.deepEqual(r.predmeti.map((p) => [p.id, p.vnos]), [["p2", "1+1"], ["p3", "1+1"], ["p1", "2+2"]]);
  assert.ok(r.predmeti[0] === p2 && r.predmeti[2] === p1L, "lokalni predmeti obdržijo istovetnost");
  // obe napravi spremenita p1: velja lokalna sprememba, brez podvojenega id
  const r2 = zdruzi(vsebinaS({ predmeti: [{ ...p1, vnos: "3+3" }, p2] }), osnova, { predmeti: [p2, p1L] });
  assert.deepEqual(r2.predmeti.map((p) => [p.id, p.vnos]), [["p2", "1+1"], ["p1", "2+2"]]);
  // ta naprava zbriše p1, druga ga spremeni: sprememba ostane; nespremenjen in zbrisan p2 izgine
  const r3 = zdruzi(vsebinaS({ predmeti: [{ ...p1, vnos: "3+3" }, p2] }), osnova, { predmeti: [] });
  assert.deepEqual(r3.predmeti.map((p) => [p.id, p.vnos]), [["p1", "3+3"]]);
});

test("vidni kosi: okvir črnila (dolga poteza iz sosednjega kosa), obroč, oddaljeni ne", () => {
  // [kx, ky, razlicica, velikost, bx0, by0, bx1, by1, n]
  const kazalo = [
    [-1, 0, 3, 100, -100, 200, 1500, 260, 1], // dolga poteza iz kosa -1 seže v okno
    [0, 0, 2, 100, 10, 10, 500, 500, 4], // celica ob oknu, črnilo zunaj okna: obroč
    [1, 0, 2, 100, 2300, 1000, 2390, 1100, 2], // celica okna, črnilo zunaj okna: obroč
    [2, 1, 1, 100, 2500, 1300, 2600, 1400, 1], // obroč (diagonalno)
    [3, 0, 1, 100, 3700, 100, 3800, 200, 1], // dve celici stran in črnilo dlje od KOS: ne
    [1, 2, 1, 100, 1400, 1950, 1500, 2500, 1], // dve celici stran, črnilo do KOS od okna: obroč
    [5, 5, 1, 100, 6100, 6100, 6200, 6200, 1], // daleč: ne
  ];
  const okno = [1300, 100, 2000, 800];
  assert.deepEqual(vidniKosi(kazalo, okno), ["-1,0", "0,0", "1,0", "2,1", "1,2"]);
  assert.equal(vidniKosi(kazalo, okno)[0], "-1,0", "vidni kosi pridejo prvi");
  assert.deepEqual(vidniKosi(kazalo, okno, 400).slice(0, 2), ["-1,0", "1,0"], "rob okoli okna");
  assert.deepEqual(vidniKosi([], okno), []);
});

test("razveljavi po združitvi: odstrani ne zbriše zadnje poteze, ko poteze ni več (splice(-1, 1) bi jo)", () => {
  const [a, b, c, x] = [poteza(1, 1), poteza(2, 2), poteza(3, 3), poteza(4, 4)];
  // zgodovina: ta naprava je narisala x; druga naprava ga je zbrisala in združitev ga je odstranila
  const v = { dodane: [x], odstranjene: [] };
  const naivno = [a, b, c];
  for (const s of v.dodane) naivno.splice(naivno.indexOf(s), 1);
  assert.deepEqual(naivno, [a, b], "napaka, ki jo varovalo prepreči");
  const p = [a, b, c];
  for (const s of v.dodane) assert.equal(odstrani(p, s), -1);
  assert.deepEqual(p, [a, b, c]);
  assert.equal(odstrani(p, b), 1);
  assert.deepEqual(p, [a, c]);
});

test("dvojniki: en predmet na id; lokalno spremenjen ali samo na napravi zmaga, sicer kopija iz kosa z najvišjo različico", () => {
  // naprava B je predmet premaknila v 2,0 (kos samo na napravi), A v 1,0 (naložen s strežnika, enak osnovi)
  const b = racun("p1", 2500, 100), a = racun("p1", 1300, 100), drug = racun("p2", 50, 60);
  const osnove = new Map([["1,0", { razlicica: 4, niz: zapisKosa({ poteze: [], predmeti: [a] }).niz }], ["0,0", { razlicica: 3, niz: zapisKosa({ poteze: [], predmeti: [drug] }).niz }]]);
  const osnova = (k) => osnove.get(k);
  assert.deepEqual([...dvojniki([a, drug, b], osnova)], [a]);
  // lokalno spremenjen v naloženem kosu (lega ni v osnovi) proti kopiji strežnika
  osnove.set("2,0", { razlicica: 5, niz: null });
  assert.deepEqual([...dvojniki([b, a], osnova)], [a]);
  // obe kopiji enaki osnovi svojega kosa (stanje strežnika z dvojnikom): ostane kopija iz kosa z višjo različico
  osnove.set("2,0", { razlicica: 5, niz: zapisKosa({ poteze: [], predmeti: [b] }).niz });
  assert.deepEqual([...dvojniki([b, a], osnova)], [a]);
  osnove.set("1,0", { razlicica: 6, niz: zapisKosa({ poteze: [], predmeti: [a] }).niz });
  assert.deepEqual([...dvojniki([b, a], osnova)], [b]);
  // brez dvojnikov nič
  assert.equal(dvojniki([a, drug], osnova).size, 0);
});
