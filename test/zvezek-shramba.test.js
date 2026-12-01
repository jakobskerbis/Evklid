// Zvezek, shramba na napravi (public/zvezek/shramba.js) z lažnim strežnikom: stran, ki je strežnik ne sprejme, nikoli
// ne izgine z naprave; stanje ni »Shranjeno«, dokler ni res shranjena (pregled PR #1280, točki 1 in 2).
// Brez IndexedDB (Node) shramba uporabi vrsto v pomnilniku, zato je vedenje vrste enako.
import test from "node:test";
import assert from "node:assert/strict";

const poslusalci = {};
globalThis.addEventListener ||= (t, f) => ((poslusalci[t] ||= []).push(f));
globalThis.removeEventListener ||= (t, f) => (poslusalci[t] = (poslusalci[t] || []).filter((x) => x !== f));
const { ustvariShrambo } = await import("../public/zvezek/shramba.js");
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
function shramba(dodatno = {}) {
  const stanja = [];
  const napake = [];
  const s = ustvariShrambo(7, { obStanju: (x, k) => stanja.push([x, k]), obNapaki: (e) => napake.push(e.code || e.status), ...dodatno });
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
  assert.deepEqual(neuspeh.napake, ["zvezek_strani"]);
  assert.ok((await neuspeh.s.naNapravi(1))[11], "kopija ostane");
  neuspeh.s.zapri();
  const uspeh = shramba({ obSporu: async (zid, st) => (await uspeh.s.pozabiNaNapravi(zid, st.id), true) });
  await uspeh.s.shraniZdaj(1, stran(12));
  assert.equal(uspeh.zadnje(), "saved");
  assert.equal((await uspeh.s.naNapravi(1))[12], undefined);
  uspeh.s.zapri();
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
