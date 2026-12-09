// Straža (scripts/straza.mjs): brez omrežja preveri le, da skript obstaja in ima smiselne preizkuse.
import test from "node:test";
import assert from "node:assert/strict";

process.env.STRAZA_URL = "http://127.0.0.1:9";
const { PREIZKUSI, OSNOVA } = await import("../../scripts/straza.mjs");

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
  const { presojaStanja } = await import("../../scripts/straza.mjs");
  const osnova = { id: "x", razlicica: "1" };
  assert.deepEqual(presojaStanja({ ...osnova, mock: false }).napake, []);
  assert.match(presojaStanja({ ...osnova, mock: true }).napake.join(), /preizkusnem načinu/);
});

test("straža: SymPy ne teče → napaka (skener P3-3); izklopljen ali še v zagonu ni napaka", async () => {
  const { presojaStanja } = await import("../../scripts/straza.mjs");
  const osnova = { id: "x", razlicica: "1" };
  assert.match(presojaStanja({ ...osnova, cas: { vklopljen: true, deluje: false } }).napake.join(), /SymPy/);
  assert.deepEqual(presojaStanja({ ...osnova, cas: { vklopljen: true, deluje: true } }).napake, []);
  assert.deepEqual(presojaStanja({ ...osnova, cas: { vklopljen: true, deluje: null } }).napake, []);
  assert.deepEqual(presojaStanja({ ...osnova, cas: { vklopljen: false, deluje: null } }).napake, []);
});

test("straža: konec pilota je napaka 7, 3, 1 in 0 dni prej, sicer od 14 dni prej opozorilo; brez članov in po koncu nič", async () => {
  const { presojaStanja, PILOT_NAPAKA_DNI, PILOT_OPOZORILO_DNI } = await import("../../scripts/straza.mjs");
  assert.deepEqual([PILOT_NAPAKA_DNI, PILOT_OPOZORILO_DNI], [[7, 3, 1, 0], 14]);
  const osnova = { id: "x", razlicica: "1" };
  // Dogodek je vedno podan (privzeto ga presojaStanja bere iz GITHUB_EVENT_NAME, ki je v CI nastavljen).
  const izid = (dniDoKonca, clani = true, dogodek = "schedule") => presojaStanja({ ...osnova, pilot: { do: "2027-01-31", dniDoKonca, clani } }, Date.now(), dogodek);
  const vrsta = (r) => (r.napake.length ? "napaka" : r.opozorila.length ? "opozorilo" : "nic");
  const pricakovano = { 15: "nic", 14: "opozorilo", 8: "opozorilo", 7: "napaka", 6: "opozorilo", 4: "opozorilo", 3: "napaka", 2: "opozorilo", 1: "napaka", 0: "napaka", "-1": "nic", "-30": "nic" };
  for (const [dni, kaj] of Object.entries(pricakovano)) {
    // Po urniku, ob ročnem zagonu in lokalno (brez dogodka) enako.
    for (const dogodek of ["schedule", "workflow_dispatch", undefined, ""]) {
      const r = izid(Number(dni), true, dogodek);
      assert.equal(vrsta(r), kaj, `${dni} dni do konca, dogodek ${dogodek}`);
      assert.equal(r.napake.length + r.opozorila.length, kaj === "nic" ? 0 : 1, `${dni}: eno sporočilo, ne v obeh seznamih`);
    }
    for (const dogodek of ["schedule", "workflow_run"]) assert.deepEqual(izid(Number(dni), false, dogodek), { napake: [], opozorila: [] }, `${dni} dni, v pilotu ni nikogar`);
  }
  // Besedilo pove zadnji dan, kaj se zgodi po koncu, da brez podaljšanja ni dela, kako pilot podaljšati, da velja
  // šele, ko strežnik pokaže novi datum, in kje je navodilo.
  for (const besedilo of [izid(7).napake[0], izid(10).opozorila[0], izid(1).napake[0], izid(0).napake[0], izid(0, true, "workflow_run").opozorila[0]]) {
    assert.match(besedilo, /zadnji dan pilota je 31\. 1\. 2027/);
    assert.match(besedilo, /običajni paket/);
    assert.match(besedilo, /kode vabil pa se nepovratno izbrišejo/);
    assert.match(besedilo, /če pilota ne podaljšaš, ni treba narediti nič/);
    assert.match(besedilo, /EVKLID_PILOT_DO v render\.yaml \(PR\)/);
    assert.match(besedilo, /velja pa šele, ko \/healthz\/stanje → pilot\.do pokaže novi datum, in to pred polnočjo na koncu zadnjega dne/);
    assert.match(besedilo, /preveri takoj po združitvi; docs\/objava\/spremljanje\.md → Konec pilota/);
  }
  assert.match(izid(7).napake[0], /čez 7 dni/);
  assert.match(izid(1).napake[0], /\(jutri\)/);
  assert.match(izid(0).napake[0], /\(danes\)/);
  // Zadnji dan in dan prej nočna objava kode pride prepozno (kode vabil se izbrišejo ob polnoči): besedilo pove hitro
  // pot. Prej tega stavka ni (navodilo je v dokumentu).
  const HITRO = /ne čakaj na nočno objavo: če pilot\.do nekaj minut po združitvi še kaže stari datum, vpiši novega v Render → evklid → Environment \(Save and deploy\)/;
  for (const dni of [0, 1]) assert.match(izid(dni).napake[0], HITRO, `${dni} dni`);
  for (const dni of [2, 3, 7, 14]) assert.doesNotMatch([...izid(dni).napake, ...izid(dni).opozorila][0], HITRO, `${dni} dni`);
  // Stanje brez polja (starejši strežnik, strežnik brez računov) ali z nepopolnim poljem ni napaka.
  for (const pilot of [undefined, null, {}, { do: "2027-01-31", clani: true }, { do: "2027-01-31", dniDoKonca: "7", clani: true }, { do: "2027-01-31", dniDoKonca: 7, clani: "da" }])
    assert.deepEqual(presojaStanja({ ...osnova, pilot }, Date.now(), "schedule"), { napake: [], opozorila: [] }, JSON.stringify(pilot));
});

test("straža: pregled po teku Render (workflow_run) konec pilota samo izpiše, druge napake pa še vedno podrejo Stražo", async (t) => {
  const { presojaStanja } = await import("../../scripts/straza.mjs");
  const osnova = { id: "x", razlicica: "1" };
  const pilot = (dniDoKonca) => ({ do: "2027-01-31", dniDoKonca, clani: true });
  // Po teku Render (3–195 zagonov na dan) dan napake ni napaka: isto besedilo gre med opozorila.
  for (const dni of [7, 3, 1, 0]) {
    const poUrniku = presojaStanja({ ...osnova, pilot: pilot(dni) }, Date.now(), "schedule");
    const poObjavi = presojaStanja({ ...osnova, pilot: pilot(dni) }, Date.now(), "workflow_run");
    assert.deepEqual(poObjavi, { napake: [], opozorila: poUrniku.napake }, `${dni} dni`);
    assert.equal(poUrniku.napake.length, 1, `${dni} dni po urniku`);
  }
  for (const dni of [14, 6, 2]) assert.deepEqual(presojaStanja({ ...osnova, pilot: pilot(dni) }, Date.now(), "workflow_run"), presojaStanja({ ...osnova, pilot: pilot(dni) }, Date.now(), "schedule"), `${dni} dni: opozorilo ne glede na dogodek`);
  // Prava okvara po objavi ostane napaka: rdeč pregled po objavi tudi na te štiri dni pomeni, da je nekaj narobe.
  const okvara = presojaStanja({ ...osnova, mock: true, pilot: pilot(0) }, Date.now(), "workflow_run");
  assert.equal(okvara.napake.length, 1);
  assert.match(okvara.napake[0], /preizkusnem načinu/);
  assert.match(okvara.opozorila.join(), /zadnji dan pilota/);
  // Brez tretjega parametra velja dogodek iz okolja (tako teče scripts/straza.mjs v GitHubu).
  const prej = process.env.GITHUB_EVENT_NAME;
  t.after(() => (prej === undefined ? delete process.env.GITHUB_EVENT_NAME : (process.env.GITHUB_EVENT_NAME = prej)));
  process.env.GITHUB_EVENT_NAME = "workflow_run";
  assert.deepEqual(presojaStanja({ ...osnova, pilot: pilot(7) }).napake, []);
  assert.equal(presojaStanja({ ...osnova, pilot: pilot(7) }).opozorila.length, 1);
  process.env.GITHUB_EVENT_NAME = "schedule";
  assert.equal(presojaStanja({ ...osnova, pilot: pilot(7) }).napake.length, 1);
  delete process.env.GITHUB_EVENT_NAME;
  assert.equal(presojaStanja({ ...osnova, pilot: pilot(7) }).napake.length, 1, "lokalno (brez dogodka) je napaka");
});

test("/healthz/stanje: polje cas pove, ali SymPy teče", async () => {
  const { casStanje } = await import("../../server/cas.js");
  const s = casStanje();
  assert.equal(typeof s.vklopljen, "boolean");
  assert.ok([true, false, null].includes(s.deluje));
});
