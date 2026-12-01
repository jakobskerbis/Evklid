// Straža (scripts/straza.mjs): brez omrežja preveri le, da skript obstaja in ima smiselne preizkuse.
import test from "node:test";
import assert from "node:assert/strict";

process.env.STRAZA_URL = "http://127.0.0.1:9";
const { PREIZKUSI, OSNOVA } = await import("../scripts/straza.mjs");

test("straža: preizkusi so samo javni GET-i brez prijave in brez AI", () => {
  assert.ok(PREIZKUSI.length >= 5);
  assert.equal(OSNOVA, "http://127.0.0.1:9");
  for (const p of PREIZKUSI) {
    assert.match(p.pot, /^\/[\w./-]*$/, p.pot);
    assert.ok(!/chat|login|prijav|account|student|pay|stripe/i.test(p.pot), p.pot);
    assert.equal(typeof p.preveri, "function");
  }
});

test("straža: inštruktor v preizkusnem načinu (mock) podre Stražo", async () => {
  const { presojaStanja } = await import("../scripts/straza.mjs");
  const osnova = { id: "x", razlicica: "1" };
  assert.deepEqual(presojaStanja({ ...osnova, mock: false }).napake, []);
  assert.match(presojaStanja({ ...osnova, mock: true }).napake.join(), /preizkusnem načinu/);
});

test("straža: SymPy ne teče → napaka (skener P3-3); izklopljen ali še v zagonu ni napaka", async () => {
  const { presojaStanja } = await import("../scripts/straza.mjs");
  const osnova = { id: "x", razlicica: "1" };
  assert.match(presojaStanja({ ...osnova, cas: { vklopljen: true, deluje: false } }).napake.join(), /SymPy/);
  assert.deepEqual(presojaStanja({ ...osnova, cas: { vklopljen: true, deluje: true } }).napake, []);
  assert.deepEqual(presojaStanja({ ...osnova, cas: { vklopljen: true, deluje: null } }).napake, []);
  assert.deepEqual(presojaStanja({ ...osnova, cas: { vklopljen: false, deluje: null } }).napake, []);
});

test("straža: konec pilota je napaka 7, 3, 1 in 0 dni prej, sicer od 14 dni prej opozorilo; brez članov in po koncu nič", async () => {
  const { presojaStanja, PILOT_NAPAKA_DNI, PILOT_OPOZORILO_DNI } = await import("../scripts/straza.mjs");
  assert.deepEqual([PILOT_NAPAKA_DNI, PILOT_OPOZORILO_DNI], [[7, 3, 1, 0], 14]);
  const osnova = { id: "x", razlicica: "1" };
  const izid = (dniDoKonca, clani = true) => presojaStanja({ ...osnova, pilot: { do: "2027-01-31", dniDoKonca, clani } });
  const vrsta = (r) => (r.napake.length ? "napaka" : r.opozorila.length ? "opozorilo" : "nic");
  const pricakovano = { 15: "nic", 14: "opozorilo", 8: "opozorilo", 7: "napaka", 6: "opozorilo", 4: "opozorilo", 3: "napaka", 2: "opozorilo", 1: "napaka", 0: "napaka", "-1": "nic", "-30": "nic" };
  for (const [dni, kaj] of Object.entries(pricakovano)) {
    const r = izid(Number(dni));
    assert.equal(vrsta(r), kaj, `${dni} dni do konca`);
    assert.equal(r.napake.length + r.opozorila.length, kaj === "nic" ? 0 : 1, `${dni}: eno sporočilo, ne v obeh seznamih`);
    assert.deepEqual(izid(Number(dni), false), { napake: [], opozorila: [] }, `${dni} dni, v pilotu ni nikogar`);
  }
  // Besedilo pove zadnji dan, kaj se zgodi po koncu in kako pilot podaljšati.
  for (const besedilo of [izid(7).napake[0], izid(10).opozorila[0]]) {
    assert.match(besedilo, /zadnji dan pilota je 31\. 1\. 2027/);
    assert.match(besedilo, /običajni paket/);
    assert.match(besedilo, /kode vabil pa se nepovratno izbrišejo/);
    assert.match(besedilo, /EVKLID_PILOT_DO v render\.yaml \(PR\)/);
  }
  assert.match(izid(7).napake[0], /čez 7 dni/);
  assert.match(izid(1).napake[0], /\(jutri\)/);
  assert.match(izid(0).napake[0], /\(danes\)/);
  // Stanje brez polja (starejši strežnik, strežnik brez računov) ali z nepopolnim poljem ni napaka.
  for (const pilot of [undefined, null, {}, { do: "2027-01-31", clani: true }, { do: "2027-01-31", dniDoKonca: "7", clani: true }, { do: "2027-01-31", dniDoKonca: 7, clani: "da" }])
    assert.deepEqual(presojaStanja({ ...osnova, pilot }), { napake: [], opozorila: [] }, JSON.stringify(pilot));
});

test("/healthz/stanje: polje cas pove, ali SymPy teče", async () => {
  const { casStanje } = await import("../server/cas.js");
  const s = casStanje();
  assert.equal(typeof s.vklopljen, "boolean");
  assert.ok([true, false, null].includes(s.deluje));
});
