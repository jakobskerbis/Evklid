// Kazalo in jezički (ideja 16): jeziček strani (ime, barva) enako na strežniku in odjemalcu, kazalo, okence.
import { test } from "node:test";
import assert from "node:assert/strict";
import { cistaVsebina, cistJezicek as jezS, MAX_JEZICEK as MAX_S } from "../server/zvezek.js";
import { cistJezicek, kazalo, htmlKazala, MAX_JEZICEK, BARVE_JEZICKOV } from "../public/zvezek/kazalo.js";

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
});
