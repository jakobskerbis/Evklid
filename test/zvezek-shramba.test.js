// Zvezek, shramba na napravi (public/zvezek/shramba.js) z lažnim strežnikom: stran, ki je strežnik ne sprejme, nikoli
// ne izgine z naprave; stanje ni »Shranjeno«, dokler ni res shranjena (pregled PR #1280, točki 1 in 2).
// Brez IndexedDB (Node) shramba uporabi vrsto v pomnilniku, zato je vedenje vrste enako.
import test from "node:test";
import assert from "node:assert/strict";

const poslusalci = {};
globalThis.addEventListener ||= (t, f) => ((poslusalci[t] ||= []).push(f));
globalThis.removeEventListener ||= (t, f) => (poslusalci[t] = (poslusalci[t] || []).filter((x) => x !== f));
const { ustvariShrambo, posljiPredOdjavo } = await import("../public/zvezek/shramba.js");
const { MAX_POTEZ } = await import("../public/zvezek/poteza.js");

// Lažen strežnik: odgovori po vrsti iz seznama (status, telo); zadnji velja za vse naslednje.
function streznik(odgovori) {
  const klici = [];
  globalThis.fetch = async (url, o = {}) => {
    klici.push({ url, method: o.method || "GET", body: o.body ? JSON.parse(o.body) : null });
    const [status, body] = odgovori.length > 1 ? odgovori.shift() : odgovori[0];
    if (status === 0) throw new TypeError("Failed to fetch");
    return { ok: status < 300, status, headers: { get: () => null }, json: async () => body };
  };
  return klici;
}
const stran = (id, n = 1) => ({ id, razlicica: 1, poteze: Array.from({ length: n }, (_, i) => ({ o: "pero", b: "modra", d: 0, pts: [[10 + i, 10, 0.5], [20 + i, 12, 0.5]] })) });
// Vse shrambe se zaprejo tudi ob padlem testu (sicer bi časovnik ponovnega poskusa držal proces pri življenju).
const odprte = [];
test.after(() => odprte.forEach((s) => s.zapri()));
function shramba(dodatno = {}) {
  const stanja = [];
  const napake = [];
  const s = ustvariShrambo(7, { obStanju: (x, k) => stanja.push([x, k]), obNapaki: (e) => napake.push(e.code || e.status), ...dodatno });
  odprte.push(s);
  return { s, stanja, napake, zadnje: () => stanja.at(-1)?.[0] };
}

test("zavrnjena stran (400, 413, 500) ostane na napravi; stanje ni »Shranjeno«; naslednja sprememba jo shrani", async () => {
  for (const [status, koda, pricakovano] of [[400, undefined, "error"], [413, "zvezek_poln", "error"], [500, undefined, "offline"], [0, undefined, "offline"]]) {
    const klici = streznik([[status, { error: "x", code: koda }], [200, { razlicica: 2 }]]);
    const { s, zadnje } = shramba();
    const st = stran(100 + status);
    await s.shraniZdaj(1, st);
    assert.equal(zadnje(), pricakovano, `${status}`);
    const n = await s.naNapravi(1);
    assert.equal(n[st.id]?.vsebina.poteze.length, 1, `${status}: kopija ostane na napravi`);
    // Nova poteza: zapis gre znova in uspe; kopija izgine šele zdaj.
    st.poteze.push(stran(0).poteze[0]);
    s.shraniKasneje(1, st);
    await s.izprazni();
    assert.equal(zadnje(), "saved", `${status}: po uspehu`);
    assert.equal(klici.at(-1).body.vsebina.poteze.length, 2);
    assert.deepEqual(await s.naNapravi(1), {});
    s.zapri();
  }
});

test("brez povezave in 5xx: nov poskus ob »online« pošlje trenutno vsebino odprte strani", async () => {
  const klici = streznik([[502, null], [200, { razlicica: 2 }]]);
  const { s, zadnje } = shramba();
  const st = stran(5);
  await s.shraniZdaj(1, st);
  assert.equal(zadnje(), "offline");
  for (const f of poslusalci.online || []) await f();
  await s.izprazni();
  assert.equal(zadnje(), "saved");
  assert.equal(klici.filter((k) => k.method === "PUT").length, 2);
  assert.deepEqual(await s.naNapravi(1), {});
  s.zapri();
});

test("409 profil odprt drugje (taken) ni spor različic: kopija ostane, brez nove strani", async () => {
  streznik([[409, { error: "Profil je odprt na drugi napravi.", taken: true }]]);
  let spori = 0;
  const { s, zadnje, napake } = shramba({ obSporu: async () => (spori++, true) });
  const st = stran(9);
  await s.shraniZdaj(1, st);
  assert.equal(spori, 0);
  assert.equal(zadnje(), "error");
  assert.deepEqual(napake, [], "okno pokaže account.js");
  assert.equal((await s.naNapravi(1))[9].vsebina.poteze.length, 1);
  s.zapri();
});

test("spor različic: kopija ostane, če nove strani ni bilo mogoče narediti; obSporu jo pozabi šele po uspehu", async () => {
  streznik([[409, { error: "x", code: "zvezek_razlicica", razlicica: 3 }]]);
  const neuspeh = shramba({
    obSporu: async () => {
      throw Object.assign(new Error("meja"), { status: 400, code: "zvezek_strani" });
    },
  });
  await neuspeh.s.shraniZdaj(1, stran(11));
  assert.equal(neuspeh.zadnje(), "error");
  assert.equal(neuspeh.stanja.at(-1)[1], "zvezek_strani", "razlog je v stanju (ne obvestilo brez gumba)");
  assert.ok((await neuspeh.s.naNapravi(1))[11], "kopija ostane");
  neuspeh.s.zapri();
  const uspeh = shramba({ obSporu: async (zid, st) => (await uspeh.s.pozabiNaNapravi(zid, st.id), true) });
  await uspeh.s.shraniZdaj(1, stran(12));
  assert.equal(uspeh.zadnje(), "saved");
  assert.equal((await uspeh.s.naNapravi(1))[12], undefined);
  uspeh.s.zapri();
});

test("zapis med shranjevanjem: kopija na napravi dobi novo različico (zaprt zavihek ne podvoji strani)", async () => {
  let spusti;
  const klici = [];
  globalThis.fetch = async (url, o = {}) => {
    klici.push(JSON.parse(o.body));
    if (klici.length === 1) await new Promise((ok) => (spusti = ok));
    return { ok: true, status: 200, headers: { get: () => null }, json: async () => ({ razlicica: 1 + klici.length }) };
  };
  const { s } = shramba();
  const st = stran(41);
  const prvi = s.shraniZdaj(1, st);
  while (!spusti) await new Promise((ok) => setTimeout(ok, 5));
  // Med zapisom nova poteza (čaka na zamik); nato strežnik sprejme prvi zapis in zavihek se zapre.
  st.poteze.push(stran(0).poteze[0]);
  s.shraniKasneje(1, st);
  spusti();
  await prvi;
  const n = (await s.naNapravi(1))[41];
  assert.equal(n.razlicica, 2, "kopija z različico, ki jo ima strežnik");
  assert.equal(n.vsebina.poteze.length, 2, "z novo potezo");
  s.zapri();
});

test("poskusiZnova: zavrnjena odprta stran gre takoj znova", async () => {
  const klici = streznik([[400, { error: "x" }], [200, { razlicica: 2 }]]);
  const { s, zadnje } = shramba();
  await s.shraniZdaj(1, stran(51));
  assert.equal(zadnje(), "error");
  s.poskusiZnova();
  await s.izprazni();
  assert.equal(zadnje(), "saved");
  assert.equal(klici.length, 2);
  s.zapri();
});

test("ponovni poskus zaprtega zvezka: 409 ali 400 kopije ne izbriše", async () => {
  streznik([[0, null], [409, { code: "zvezek_razlicica" }]]);
  const { s } = shramba();
  await s.shraniZdaj(1, stran(21));
  s.pozabiOdprte(); // zvezek zaprt
  for (const f of poslusalci.online || []) await f();
  assert.ok((await s.naNapravi(1))[21], "kopija ostane za naslednje odprtje");
  s.zapri();
});

test("polna stran (več kot MAX_POTEZ potez) se ne pošlje; ponudi novo stran, kopija ostane", async () => {
  const klici = streznik([[200, { razlicica: 2 }]]);
  const polne = [];
  const { s, zadnje } = shramba({ obPolno: (zid, st) => polne.push(st.id) });
  await s.shraniZdaj(1, stran(31, MAX_POTEZ + 1));
  assert.equal(klici.length, 0);
  assert.deepEqual(polne, [31]);
  assert.equal(zadnje(), "error");
  assert.ok((await s.naNapravi(1))[31]);
  s.zapri();
});

test("brisanje strani brez povezave: zapis ostane v vrsti in na napravi; po uspešnem brisanju se pozabi (koš, pregled)", async () => {
  // PUT brez povezave, DELETE brez povezave (svoj zvezek 9: vrsta v pomnilniku je skupna vsem testom)
  streznik([[0, null]]);
  const { s, zadnje } = shramba();
  const st = stran(61);
  s.shraniKasneje(9, st);
  await assert.rejects(s.izbrisiStran(9, st.id), (e) => e.mreza);
  assert.equal(zadnje(), "offline", "še čaka na shranjevanje");
  assert.equal((await s.naNapravi(9))[61]?.vsebina.poteze.length, 1, "kopija ostane");
  // povezava je spet tu: zapis in brisanje uspeta, kopija in vrsta se pozabita
  const klici = streznik([[200, { razlicica: 2 }]]);
  await s.izbrisiStran(9, st.id);
  assert.deepEqual(klici.map((k) => k.method), ["PUT", "DELETE"]);
  assert.deepEqual(await s.naNapravi(9), {});
  assert.equal(zadnje(), "saved");
  s.zapri();
});

test("zapis med počasnim brisanjem strani: ne gre za brisanjem (404), ob neuspelem brisanju se shrani (koš, pregled)", async () => {
  // DELETE traja: med njim nova poteza; po uspehu nič ne ostane in stanje ni »Ni shranjeno«
  const klici = [];
  let spusti;
  globalThis.fetch = async (url, o = {}) => {
    if (url.includes("/strani/71")) klici.push(o.method || "GET"); // druge shrambe iz prejšnjih testov lahko še kličejo
    if (o.method === "DELETE") await new Promise((ok) => (spusti = ok));
    return { ok: true, status: 200, headers: { get: () => null }, json: async () => ({ ok: true, razlicica: 2 }) };
  };
  const { s, zadnje } = shramba();
  const st = stran(71);
  const brisanje = s.izbrisiStran(8, st.id);
  while (!spusti) await new Promise((ok) => setTimeout(ok, 5));
  st.poteze.push(stran(0).poteze[0]);
  s.shraniKasneje(8, st);
  await new Promise((ok) => setTimeout(ok, 1500)); // dlje od zamika shranjevanja
  assert.deepEqual(klici, ["DELETE"], "med brisanjem ni zapisa");
  spusti();
  await brisanje;
  await s.izprazni();
  assert.deepEqual(klici, ["DELETE"]);
  assert.equal(zadnje(), "saved");
  assert.deepEqual(await s.naNapravi(8), {});
  // brisanje brez povezave: zapis med njim se shrani, ko je povezava spet tu
  const st2 = stran(72);
  const k2 = [];
  let spusti2;
  globalThis.fetch = async (url, o = {}) => {
    if (url.includes("/strani/72")) k2.push(o.method || "GET");
    if (o.method === "DELETE") {
      await new Promise((ok) => (spusti2 = ok));
      throw new TypeError("Failed to fetch");
    }
    return { ok: true, status: 200, headers: { get: () => null }, json: async () => ({ razlicica: 2 }) };
  };
  const b2 = s.izbrisiStran(8, st2.id);
  while (!spusti2) await new Promise((ok) => setTimeout(ok, 5));
  s.shraniKasneje(8, st2);
  spusti2();
  await assert.rejects(b2);
  await s.izprazni();
  assert.deepEqual(k2, ["DELETE", "PUT"]);
  assert.equal(zadnje(), "saved");
  s.zapri();
});

test("pred odjavo (AUDIT-179): sprememba v zamiku in stran brez povezave gresta na strežnik; kar ne gre, se prešteje", async () => {
  // Ostanki prejšnjih testov (vrsta v pomnilniku je skupna) gredo najprej na lažen strežnik.
  streznik([[200, { razlicica: 2 }]]);
  assert.equal((await posljiPredOdjavo(2000)).ostale, 0);
  // Strežnik ne dosegljiv: odprta stran (zamik) in čakajoča stran ostaneta na napravi, odjava dobi število 2.
  let klici = streznik([[0, null]]);
  const { s } = shramba();
  const a = stran(301);
  const b = stran(302);
  await s.shraniZdaj(1, a);
  s.shraniKasneje(1, b);
  assert.deepEqual(await posljiPredOdjavo(2000), { ostale: 2, mreza: true }, "brez povezave: odjava ne sme naprej");
  assert.equal(klici.filter((k) => k.method === "PUT").length >= 3, true, "vsaka stran poskušena");
  // Povezava je tu: obe gresta na strežnik (pot s profilom, zvezkom in stranjo), na napravi ne ostane nič.
  klici = streznik([[200, { razlicica: 2 }]]);
  assert.deepEqual(await posljiPredOdjavo(2000), { ostale: 0, mreza: false });
  assert.deepEqual(klici.map((k) => `${k.method} ${k.url}`).sort(), ["PUT /api/students/7/zvezek/1/strani/301", "PUT /api/students/7/zvezek/1/strani/302"]);
  assert.deepEqual(await s.naNapravi(1), {});
  // Odprta stran ima po pošiljanju novo različico: naslednja poteza ni spor (brez podvojene strani).
  klici = streznik([[200, { razlicica: 3 }]]);
  a.poteze.push(stran(0).poteze[0]);
  await s.shraniZdaj(1, a);
  assert.deepEqual(klici.map((k) => k.body.razlicica), [2]);
  s.zapri();
  // Zaprt zvezek drugega profila: strežnik stran zavrne (ne povezava) → štetje brez »mreza«, odjava vpraša.
  const drug = ustvariShrambo(8);
  streznik([[0, null]]);
  await drug.shraniZdaj(4, stran(401));
  drug.pozabiOdprte();
  drug.zapri();
  klici = streznik([[400, { error: "x" }]]);
  assert.deepEqual(await posljiPredOdjavo(2000), { ostale: 1, mreza: false });
  assert.deepEqual(klici.map((k) => k.url), ["/api/students/8/zvezek/4/strani/401"]);
  streznik([[200, { razlicica: 2 }]]);
  assert.equal((await posljiPredOdjavo(2000)).ostale, 0);
});

test("neskončna tabla (načrt, korak 1): zapis pošlje pf: 3 in obseg ob, negativne koordinate ostanejo; drugje pf: 2 brez ob", async () => {
  const klici = streznik([[200, { razlicica: 2 }]]);
  const { s, zadnje } = shramba();
  const ob = [-1600, -800, 4000, 2400];
  const st = { id: 300, format: "neskoncna", ob, razlicica: 1, poteze: [{ o: "pero", b: "modra", d: 0, pts: [[-1500, -700, 0.5], [-1490, -690, 0.5]] }], predmeti: [{ vrsta: "racun", id: "r1", x: -1500, y: -700, v: 20, vnos: "1+1", c: 0 }] };
  await s.shraniZdaj(1, st);
  assert.equal(zadnje(), "saved");
  const v = klici.at(-1).body.vsebina;
  assert.equal(v.pf, 3);
  assert.deepEqual(v.ob, ob);
  assert.deepEqual(v.poteze[0].t.slice(0, 2), [-6000, -2800]);
  assert.deepEqual([v.predmeti[0].x, v.predmeti[0].y], [-1500, -700]);
  // brez ob na strani: začetni obseg
  await s.shraniZdaj(1, { ...st, id: 301, ob: undefined, poteze: [], predmeti: [] });
  assert.deepEqual(klici.at(-1).body.vsebina.ob, [0, 0, 3200, 2400]);
  // druge strani: pf 2 (starejši strežnik pf preveri z ===), brez ob, meje kot doslej (vpeto na rob največje strani)
  await s.shraniZdaj(1, { ...st, id: 302, format: undefined });
  const a4 = klici.at(-1).body.vsebina;
  assert.equal(a4.pf, 2);
  assert.equal(a4.ob, undefined);
  assert.deepEqual(a4.poteze[0].t.slice(0, 2), [-360, -360]);
  assert.deepEqual(a4.predmeti, [], "predmet čez rob navadne strani se ne pošlje");
  s.zapri();
});

test("neskončna tabla (pregled koraka 1): zapis razširi obseg na vso vsebino (brez vpenjanja), drugje pf: 2; čez OB_MAX se ne pošlje", async () => {
  const klici = streznik([[200, { razlicica: 2 }]]);
  const polne = [];
  const { s, zadnje } = shramba({ obPolno: (zid, st) => polne.push(st.id) });
  // poteza levo zgoraj in predmet desno spodaj zunaj obsega strani
  const ob = [0, 0, 3200, 2400];
  const st = { id: 310, format: "neskoncna", ob, razlicica: 1, poteze: [{ o: "pero", b: "modra", d: 0, pts: [[-1234.5, -567.25, 0.5], [-1200, -560, 0.5]] }], predmeti: [{ vrsta: "racun", id: "r1", x: 5011, y: 3333, v: 20, vnos: "1+1", c: 0 }, { vrsta: "oznaka", id: "o1", x: 100, y: 100, v: 20, vnos: "ponovi", c: 0, ob: [90, 90, 6010, 200] }] };
  await s.shraniZdaj(1, st);
  assert.equal(zadnje(), "saved");
  const v = klici.at(-1).body.vsebina;
  assert.equal(v.pf, 3);
  // okvir vsebine navzven na mrežo 20: x od -1240 do 6020, y od -580 do 3340; nikoli manjši od prejšnjega
  assert.deepEqual(v.ob, [-1240, -580, 6020, 3340]);
  assert.deepEqual(st.ob, v.ob, "tudi obseg strani v pomnilniku");
  assert.deepEqual(ob, [0, 0, 3200, 2400], "prejšnji obseg ni spremenjen na mestu");
  assert.deepEqual(v.poteze[0].t.slice(0, 2), [-4938, -2269], "točke niso premaknjene");
  assert.deepEqual(v.predmeti.map((p) => [p.id, p.x, p.y, p.ob]), [["r1", 5011, 3333, undefined], ["o1", 100, 100, [90, 90, 6010, 200]]], "noben predmet ne izpade");
  // ponovni zapis z isto vsebino: obseg ostane
  await s.shraniZdaj(1, st);
  assert.deepEqual(klici.at(-1).body.vsebina.ob, [-1240, -580, 6020, 3340]);
  // A4 (in druge strani): pf 2, brez ob, obseg strani ostane brez ob
  const a4 = { id: 311, razlicica: 1, poteze: [{ o: "pero", b: "modra", d: 0, pts: [[10, 10, 0.5], [20, 12, 0.5]] }] };
  await s.shraniZdaj(1, a4);
  assert.equal(klici.at(-1).body.vsebina.pf, 2);
  assert.equal(klici.at(-1).body.vsebina.ob, undefined);
  assert.equal(a4.ob, undefined);
  await s.shraniZdaj(1, { ...a4, id: 312, format: "tabla" });
  assert.equal(klici.at(-1).body.vsebina.pf, 2);
  // vsebina čez ±OB_MAX (ne bi se smela zgoditi): ne pošlje se (kot polna stran), kopija na napravi je nespremenjena
  const n = klici.length;
  const cez = { id: 313, format: "neskoncna", razlicica: 1, poteze: [{ o: "pero", b: "modra", d: 0, pts: [[16500, 10, 0.5], [16510, 12, 0.5]] }], predmeti: [] };
  await s.shraniZdaj(1, cez);
  assert.equal(klici.length, n, "zapis ni poslan");
  assert.deepEqual(polne, [313]);
  assert.equal(zadnje(), "error");
  const kopija = (await s.naNapravi(1))[313].vsebina;
  assert.deepEqual(kopija.ob, [0, 0, 16000, 2400]);
  assert.deepEqual(kopija.poteze[0].t.slice(0, 2), [66000, 40], "točka ni vpeta");
  s.zapri();
});
