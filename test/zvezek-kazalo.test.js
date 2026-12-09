// Kazalo in jezički (ideja 16): jeziček strani (ime, barva) enako na strežniku in odjemalcu, kazalo, okence.
import { test } from "node:test";
import assert from "node:assert/strict";
import { cistaVsebina, cistJezicek as jezS, MAX_JEZICEK as MAX_S } from "../server/zvezek.js";
import { cistJezicek, kazalo, htmlKazala, MAX_JEZICEK, BARVE_JEZICKOV } from "../public/zvezek/kazalo.js";
import { isci, kazaloIskanja, normaliziraj, besedilaStrani, htmlZadetkov } from "../public/zvezek/iskanje.js";

test("jeziček: strežnik in odjemalec sprejmeta isto obliko, drugo zavrneta", () => {
  assert.equal(MAX_JEZICEK, MAX_S);
  assert.equal(BARVE_JEZICKOV.length, 6);
  const dobri = [{ ime: "Odvodi", b: 0 }, { ime: "  Integrali   in  vrste ", b: 5 }, { ime: "x".repeat(40), b: 3 }];
  for (const j of dobri) {
    assert.deepEqual(cistJezicek(j), jezS(j));
    assert.ok(cistJezicek(j));
  }
  assert.deepEqual(cistJezicek(dobri[1]), { ime: "Integrali in vrste", b: 5 }, "presledki stisnjeni");
  // prilepljen tabulator ali nova vrstica postane presledek (prej je jeziček tiho izginil)
  for (const j of [{ ime: "a\tb", b: 1 }, { ime: "a\nb", b: 1 }]) assert.deepEqual([cistJezicek(j), jezS(j)], [{ ime: "a b", b: 1 }, { ime: "a b", b: 1 }]);
  const slabi = [null, "Odvodi", [], {}, { ime: "", b: 1 }, { ime: "   ", b: 1 }, { ime: "x".repeat(41), b: 1 }, { ime: "a\u0000b", b: 1 }, { ime: "a\u007fb", b: 1 }, { ime: "a", b: 6 }, { ime: "a", b: -1 }, { ime: "a", b: 1.5 }, { ime: "a", b: "1" }, { ime: 5, b: 1 }];
  for (const j of slabi) {
    assert.equal(cistJezicek(j), null, JSON.stringify(j));
    assert.equal(jezS(j), null, JSON.stringify(j));
  }
});

test("jeziček v vsebini strani: shrani se le veljaven, pj: 1 pove, da odjemalec pozna jezičke", () => {
  const c = cistaVsebina({ v: 1, poteze: [], predmeti: [], pr: 1, pj: 1, jz: { ime: "Odvodi", b: 2 } });
  assert.deepEqual(JSON.parse(c.json).jz, { ime: "Odvodi", b: 2 });
  assert.equal(c.poznaJezicek, true);
  assert.equal(JSON.parse(c.json).pj, undefined, "oznaka se ne shrani");
  const brez = cistaVsebina({ v: 1, poteze: [], predmeti: [], pr: 1 });
  assert.equal(brez.poznaJezicek, false);
  assert.equal(JSON.parse(brez.json).jz, undefined);
  assert.ok(cistaVsebina({ v: 1, poteze: [], predmeti: [], jz: { ime: "", b: 0 } }).napaka);
  assert.ok(cistaVsebina({ v: 1, poteze: [], predmeti: [], jz: "Odvodi" }).napaka);
});

test("kazalo: strani z jezički po vrsti, okence z ubežanim imenom, brez urejanja samo za branje", () => {
  const strani = [{ jz: { ime: "Uvod", b: 4 } }, {}, { jz: { ime: "<b>Odvodi</b>", b: 0 } }, { jz: { ime: "", b: 1 } }];
  assert.deepEqual(kazalo(strani), [{ i: 0, ime: "Uvod", b: 4 }, { i: 2, ime: "<b>Odvodi</b>", b: 0 }]);
  const t = (k, v) => (v ? `${k}(${Object.values(v).join("/")})` : k);
  const esc = (s) => String(s).replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);
  const h = htmlKazala(strani, 2, { esc, t });
  assert.equal((h.match(/data-zv-na-stran=/g) || []).length, 2);
  assert.ok(h.includes("&#60;b&#62;Odvodi") && !h.includes("<b>Odvodi"), "ime je ubežano");
  assert.ok(h.includes('data-zv-na-stran="2" aria-current="page"'));
  assert.ok(h.includes("zv.tab.page(3)") && h.includes("zv.tab.this(3)"));
  assert.ok(h.includes('name="ime"') && h.includes('value="0" checked'), "barva tekočega jezička izbrana");
  assert.equal((h.match(/type="radio"/g) || []).length, 6);
  const nova = htmlKazala(strani, 1, { esc, t });
  assert.ok(nova.includes('value="4" checked') && nova.includes('value=""'), "nova stran: modra, prazno ime");
  const branje = htmlKazala(strani, 1, { esc, t, samoBranje: true });
  assert.ok(!branje.includes("<fieldset") && branje.includes("data-zv-na-stran"));
  assert.ok(htmlKazala([{}], 0, { esc, t }).includes("zv.toc.empty"));
  // iskanje po rokopisu izklopljeno (pod 15 let brez vklopa starša, j 9. 12. 2026): kratko pojasnilo nad zadetki
  assert.ok(!h.includes("data-zv-brez-rokopisa"));
  assert.ok(htmlKazala(strani, 1, { esc, t, brezRokopisa: true }).includes('data-zv-brez-rokopisa>zv.search.parentOff<'));
});

test("iskanje po zvezku (ideja 15): vse besede, brez strešic in velikih črk, viri in odlomki", () => {
  const strani = [
    { jz: { ime: "Kvadratna enačba", b: 0 }, predmeti: [{ vrsta: "racun", vnos: "x^2-5x+6=0" }] },
    { predmeti: [{ vrsta: "foto", besedilo: "Reši $\\frac{x}{2}=3$ in nariši graf funkcije $f$. Kvadratna funkcija ima teme." }, { vrsta: "korak", pred: "2x+3=7", vnos: "2x=4" }] },
    { predmeti: [{ vrsta: "graf", vnos: "y=x^2" }, { vrsta: "naloga", vnos: "MATURA-MAT-OR-2025#1-A1" }] },
    {},
  ];
  assert.equal(normaliziraj("  Enačba ŠČŽ "), "enacba scz");
  assert.deepEqual(isci(strani, "ENACBA").map((z) => z.i), [0]);
  assert.deepEqual(isci(strani, "kvadratna").map((z) => z.i), [0, 1]);
  assert.deepEqual(isci(strani, "kvadratna teme").map((z) => z.i), [1], "vse besede");
  assert.deepEqual(isci(strani, "2x=4").map((z) => z.i), [1]);
  assert.deepEqual(isci(strani, "matura a1").map((z) => z.i), [2]);
  assert.deepEqual(isci(strani, "   "), []);
  const [z] = isci(strani, "teme");
  assert.equal(z.odlomki[0].vir, "foto");
  assert.ok(z.odlomki[0].besedilo.includes("teme") && !z.odlomki[0].besedilo.includes("$"), z.odlomki[0].besedilo);
  assert.deepEqual(besedilaStrani(strani[1]).map((b) => b.vir), ["foto", "korak"]);
  const t = (k, v) => (v ? `${k}(${Object.values(v).join("/")})` : k);
  const esc = (s) => String(s).replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`);
  const h = htmlZadetkov(isci([{ jz: { ime: "<i>x</i>", b: 1 } }], "x"), { esc, t });
  assert.ok(h.includes('data-zv-na-stran="0"') && h.includes("zv.search.src.jz") && !h.includes("<i>x"));
  assert.ok(htmlZadetkov([], { esc, t }).includes("zv.search.none"));
  assert.ok(htmlKazala([{}], 0, { esc, t }).includes('name="q"'));
  // naloga po besedilu, ko je pola naložena; kazalo se pripravi enkrat
  const naloge = new Map([["MATURA-MAT-OR-2025#1-A1", "1. pola · Naloga A1 Poenostavite izraz in izračunajte vrednost"]]);
  assert.deepEqual(isci(strani, "poenostavite", { naloge }).map((z) => z.i), [2]);
  assert.deepEqual(isci(kazaloIskanja(strani, naloge), "IZRACUNAJTE").map((z) => z.i), [2]);
  assert.deepEqual(isci(strani, "poenostavite"), [], "brez naložene pole le po oznaki");
  // odlomek na pravem mestu tudi pri razstavljenih strešicah (c + ˇ) in pri zelo dolgi besedi
  const dolgo = [{ predmeti: [{ vrsta: "racun", vnos: `${"uvod ".repeat(20)}kvadratna enac\u030Cba ${"konec ".repeat(20)}` }] }];
  const [o] = isci(dolgo, "enačba")[0].odlomki;
  assert.ok(o.besedilo.includes("kvadratna enačba"), o.besedilo);
  // rokopis (prepis strani, ideja 15): po id strani
  const rokopis = new Map([[7, { besedilo: "Pitagorov izrek a^2+b^2=c^2" }]]);
  const pero = [{ o: "pero" }, { o: "pero" }, { o: "pero" }];
  const zR = isci([{ id: 7, poteze: pero }, { id: 8, poteze: pero }], "pitagorov", { rokopis });
  assert.deepEqual(zR.map((z) => z.i), [0]);
  assert.equal(zR[0].odlomki[0].vir, "rokopis");
  assert.deepEqual(isci([{ id: 7, poteze: pero }], "pitagorov"), [], "brez prepisa ni zadetka");
  assert.deepEqual(isci([{ id: 7, poteze: [{ o: "oznacevalec" }] }], "pitagorov", { rokopis }), [], "rokopis zbrisan: stari prepis se ne išče");
  assert.deepEqual(isci([{ id: null, poteze: pero }], "pitagorov", { rokopis }), []);
  // zbrisano do dveh potez ali le ravne črte: ta različica se ne pošlje, zato se stari prepis ne išče
  const dve = [{ o: "pero" }, { o: "pero" }, { o: "pero", r: 1 }, { o: "pero", r: 1 }];
  assert.deepEqual(isci([{ id: 7, poteze: dve }], "pitagorov", { rokopis }), [], "manj kot 3 poteze peresa");
  const dolga = "a".repeat(100);
  assert.ok(isci([{ jz: { ime: `x ${dolga} y` } }], dolga)[0].odlomki[0].besedilo.includes(dolga));
});
