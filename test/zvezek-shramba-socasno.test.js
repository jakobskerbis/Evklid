// #539, issuecomment-7723272822: starejši PUT ne sme izbrisati ali prepisati novejšega osnutka.
// Dva zavihka istega konteksta, prava IndexedDB; odgovore API nadzorujemo brez pravega računa.
import test from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import { fileURLToPath } from "node:url";

const require = createRequire(import.meta.url);
const brskalniki = [];
for (const ime of ["chromium", "webkit"]) {
  let brskalnik = null;
  try {
    brskalnik = await require("playwright")[ime].launch();
  } catch (e) {
    if (process.env.CI) { // CI oba namesti; napaka zagona ne sme skriti regresij kot preskočenih.
      await Promise.all(brskalniki.map(({ brskalnik }) => brskalnik?.close()));
      throw e;
    }
  }
  brskalniki.push({ ime, brskalnik });
}
test.after(() => Promise.all(brskalniki.map(({ brskalnik }) => brskalnik?.close())));
function preizkus(ime, fn) {
  for (const { ime: pogon, brskalnik } of brskalniki) {
    test(ime + " (" + pogon + ")", { skip: brskalnik ? false : "Playwright " + pogon + " ni na voljo", timeout: 60000 }, () => sKontekstom(brskalnik, fn));
  }
}

async function sKontekstom(brskalnik, fn) {
  const ctx = await brskalnik.newContext({ serviceWorkers: "block" });
  try {
    await ctx.route("http://localhost/**", async (route) => {
      const p = new URL(route.request().url()).pathname;
      if (p === "/") return route.fulfill({ contentType: "text/html", body: "<!doctype html><title>Zvezek test</title>" });
      if (/^\/[a-zA-Z0-9_/-]+\.js$/.test(p)) return route.fulfill({ contentType: "text/javascript", path: fileURLToPath(new URL(`../public${p}`, import.meta.url)) });
      return route.abort();
    });
    await fn(ctx);
  } finally {
    await ctx.close();
  }
}

async function zavihek(ctx, n, profil = 7, id = 1) {
  const p = await ctx.newPage();
  await p.goto("http://localhost/");
  await p.evaluate(async ({ n, profil, id }) => {
    // Zamik nadomesti ročno proženje, da se dirka ne zanaša na hitrost CI.
    const praviTimeout = window.setTimeout.bind(window);
    window.setTimeout = (fn, ms, ...args) => praviTimeout(fn, ms === 1200 ? 600000 : ms, ...args);
    const praviInterval = window.setInterval.bind(window);
    window.setInterval = (fn, ms, ...args) => praviInterval(fn, ms === 15000 ? 600000 : ms, ...args);
    const m = await import("/zvezek/shramba.js");
    window.posljiPredOdjavo = m.posljiPredOdjavo;
    window.s = m.ustvariShrambo(profil, { obStanju: (x) => { window.stanje = x; }, obSporu: async () => true });
    window.poteza = (i) => ({ o: "pero", b: "modra", d: 0, pts: [[10 + i, 10, 0.5], [20 + i, 12, 0.5]] });
    window.st = { id, razlicica: 1, poteze: Array.from({ length: n }, (_, i) => poteza(i)) };
    window.odgovori = [];
    window.klici = [];
    window.fetch = async (url, o) => {
      klici.push({ url, body: JSON.parse(o.body) });
      let status = odgovori.shift() ?? 0;
      if (status === "zadrzi") status = await new Promise((ok) => { window.spusti = ok; });
      if (!status) throw new TypeError("Failed to fetch");
      return new Response(JSON.stringify(status === 409 ? { code: "zvezek_razlicica" } : { razlicica: 2 }), { status, headers: { "Content-Type": "application/json" } });
    };
  }, { n, profil, id });
  return p;
}
const osnutek = (p, id = 1) => p.evaluate(async (id) => (await s.naNapravi(1))[id], id);
async function shraniBrezPovezave(p) {
  await p.evaluate(() => s.shraniZdaj(1, st));
  assert.equal(await p.evaluate(() => stanje), "offline");
}
async function zadrzi(p, nacin = "put") {
  await p.evaluate((nacin) => {
    window.spusti = null;
    odgovori.push("zadrzi");
    if (nacin === "odjava") window.delo = posljiPredOdjavo(20000);
    else if (nacin === "retry") window.dispatchEvent(new Event("online"));
    else window.delo = s.shraniZdaj(1, st);
  }, nacin);
  await p.waitForFunction(() => typeof spusti === "function");
}
async function potrdi(p, status = 200) {
  return p.evaluate(async (status) => { spusti(status); return await window.delo; }, status);
}

preizkus("#539: starejši PUT iz A uspe po zaprtju B; dve potezi v B ostaneta", async (ctx) => {
  const a = await zavihek(ctx, 1);
  const b = await zavihek(ctx, 2);
  await zadrzi(a);
  await shraniBrezPovezave(b);
  const prej = await osnutek(b);
  assert.equal(prej.vsebina.poteze.length, 2);
  await b.close();
  await potrdi(a);
  assert.deepEqual(await osnutek(a), prej);
});

preizkus("#539: uspeh izbriše samo svojo kopijo; drug profil in druga stran ostaneta", async (ctx) => {
  const a = await zavihek(ctx, 1);
  const b = await zavihek(ctx, 2, 8);
  const c = await zavihek(ctx, 3, 7, 2);
  await zadrzi(a);
  await shraniBrezPovezave(b);
  await shraniBrezPovezave(c);
  await potrdi(a);
  assert.equal(await osnutek(a), undefined);
  assert.equal((await osnutek(b)).vsebina.poteze.length, 2);
  assert.equal((await osnutek(c, 2)).vsebina.poteze.length, 3);
});

preizkus("#539: rebase nove kopije istega zavihka spremeni samo njeno različico", async (ctx) => {
  const a = await zavihek(ctx, 1);
  await zadrzi(a);
  await a.evaluate(() => { st.poteze.push(poteza(1)); s.shraniKasneje(1, st); });
  await a.waitForFunction(async () => (await s.naNapravi(1))[1]?.vsebina.poteze.length === 2);
  const prej = await osnutek(a);
  await potrdi(a);
  const po = await osnutek(a);
  assert.equal(po.razlicica, 2);
  assert.deepEqual(po.vsebina, prej.vsebina);
  assert.notEqual(po.idZapisa, prej.idZapisa);
  // Pri drugem PUT se uporabi nova različica, nato lokalna kopija izgine.
  await a.evaluate(async () => { odgovori.push(200); await s.izprazni(); });
  assert.equal(await a.evaluate(() => klici.at(-1).body.razlicica), 2);
  assert.equal(await osnutek(a), undefined);
});

preizkus("#539: rebase A ne prepiše vmesne nove kopije B", async (ctx) => {
  const a = await zavihek(ctx, 1);
  const b = await zavihek(ctx, 3);
  await zadrzi(a);
  await a.evaluate(() => { st.poteze.push(poteza(1)); s.shraniKasneje(1, st); });
  await a.waitForFunction(async () => (await s.naNapravi(1))[1]?.vsebina.poteze.length === 2);
  await shraniBrezPovezave(b);
  const prej = await osnutek(b);
  await potrdi(a);
  assert.deepEqual(await osnutek(a), prej);
});

preizkus("#539: odprti retry A ne prepiše novejše kopije B niti pred odgovorom", async (ctx) => {
  const a = await zavihek(ctx, 1);
  const b = await zavihek(ctx, 2);
  await shraniBrezPovezave(a);
  await shraniBrezPovezave(b);
  const prej = await osnutek(b);
  await zadrzi(a, "retry");
  assert.deepEqual(await osnutek(a), prej);
  await potrdi(a);
  await a.waitForFunction(() => stanje === "saved");
  assert.deepEqual(await osnutek(a), prej);
});

preizkus("#539: retry zaprte strani ne izbriše kopije, nastale med PUT", async (ctx) => {
  const a = await zavihek(ctx, 1);
  const b = await zavihek(ctx, 2);
  await shraniBrezPovezave(a);
  await a.evaluate(() => s.pozabiOdprte());
  await zadrzi(a, "retry");
  await shraniBrezPovezave(b);
  const prej = await osnutek(b);
  await potrdi(a);
  await a.waitForFunction(() => stanje === "saved");
  assert.deepEqual(await osnutek(a), prej);
});

preizkus("#539: pred odjavo šteje novo kopijo B kot neshranjeno tudi po uspehu starega PUT", async (ctx) => {
  const a = await zavihek(ctx, 0);
  const b = await zavihek(ctx, 1);
  await shraniBrezPovezave(b);
  await zadrzi(a, "odjava");
  await b.evaluate(() => st.poteze.push(poteza(1)));
  await shraniBrezPovezave(b);
  const prej = await osnutek(b);
  assert.deepEqual(await potrdi(a), { ostale: 1, mreza: false });
  assert.deepEqual(await osnutek(a), prej);
  // Naslednja odjava lahko pošlje prav to novo kopijo.
  await a.evaluate(() => odgovori.push(200));
  assert.deepEqual(await a.evaluate(() => posljiPredOdjavo(2000)), { ostale: 0, mreza: false });
  assert.equal(await osnutek(a), undefined);
});

preizkus("#539: obnovitev prebrane stare kopije ali njeno pozabljanje ne prepiše/izbriše novejše", async (ctx) => {
  const a = await zavihek(ctx, 1);
  const b = await zavihek(ctx, 1);
  await shraniBrezPovezave(b);
  await a.evaluate(async () => { window.prebrani = (await s.naNapravi(1))[1]; });
  await b.evaluate(() => st.poteze.push(poteza(1)));
  await shraniBrezPovezave(b);
  const prej = await osnutek(b);
  await a.evaluate(() => { s.shraniKasneje(1, st, prebrani); });
  await zadrzi(a);
  assert.deepEqual(await osnutek(a), prej);
  await potrdi(a, 409);
  await a.evaluate(() => s.pozabiNaNapravi(1, 1, prebrani));
  assert.deepEqual(await osnutek(a), prej);
});

preizkus("#539: stari zapisi brez ID ostanejo združljivi", async (ctx) => {
  const a = await zavihek(ctx, 0);
  const b = await zavihek(ctx, 1);
  await shraniBrezPovezave(b);
  // Posnemamo osnutek, shranjen pred posodobitvijo aplikacije.
  await b.evaluate(async () => new Promise((ok, ne) => {
    const r = indexedDB.open("evklid-zvezek", 1);
    r.onsuccess = () => {
      const db = r.result;
      const tr = db.transaction("vrsta", "readwrite");
      const s = tr.objectStore("vrsta");
      const q = s.get("7:1:1");
      q.onsuccess = () => { const v = q.result; delete v.idZapisa; s.put(v, "7:1:1"); };
      tr.oncomplete = () => { db.close(); ok(); };
      tr.onabort = tr.onerror = () => { db.close(); ne(tr.error); };
    };
    r.onerror = () => ne(r.error);
  }));
  assert.equal((await osnutek(a)).idZapisa, undefined);
  await a.evaluate(() => odgovori.push(200));
  assert.deepEqual(await a.evaluate(() => posljiPredOdjavo(2000)), { ostale: 0, mreza: false });
  assert.equal(await osnutek(a), undefined);
});

async function zavrniNaslednjiZapis(p) {
  await p.evaluate(() => {
    const put = IDBObjectStore.prototype.put;
    IDBObjectStore.prototype.put = function (...args) {
      IDBObjectStore.prototype.put = put;
      const r = put.apply(this, args);
      this.transaction.abort();
      return r;
    };
  });
}
async function ponovi(p) {
  await p.evaluate(async () => { s.poskusiZnova(); await s.izprazni(); });
}

preizkus("#539: enaka vsebina in strežniška različica drugega zavihka imata drugo identiteto", async (ctx) => {
  const a = await zavihek(ctx, 1);
  const b = await zavihek(ctx, 1);
  await zadrzi(a);
  const prvotni = await osnutek(a);
  await shraniBrezPovezave(b);
  const novejsi = await osnutek(b);
  assert.deepEqual(novejsi.vsebina, prvotni.vsebina);
  assert.equal(novejsi.razlicica, prvotni.razlicica);
  assert.notEqual(novejsi.idZapisa, prvotni.idZapisa);
  await potrdi(a);
  assert.deepEqual(await osnutek(a), novejsi);
});

preizkus("#539: po abortu lokalnega put retry iste vsebine znova poskusi na napravo", async (ctx) => {
  const a = await zavihek(ctx, 1);
  await zavrniNaslednjiZapis(a);
  await shraniBrezPovezave(a);
  assert.equal(await osnutek(a), undefined);
  await ponovi(a); // IDB deluje, mreža ostane nedosegljiva.
  assert.equal((await osnutek(a)).vsebina.poteze.length, 1);
  assert.equal(await a.evaluate(() => stanje), "offline");
  await a.close();
  const ponovno = await zavihek(ctx, 0);
  assert.equal((await osnutek(ponovno)).vsebina.poteze.length, 1);
});

preizkus("#539: retry po abortu A ne prepiše vmesne potrjene kopije B", async (ctx) => {
  const a = await zavihek(ctx, 1);
  const b = await zavihek(ctx, 2);
  await zavrniNaslednjiZapis(a);
  await shraniBrezPovezave(a);
  await shraniBrezPovezave(b);
  const prej = await osnutek(b);
  await ponovi(a);
  assert.deepEqual(await osnutek(a), prej);
});

preizkus("#539: dva zaporedna aborta ohranita zadnji potrjeni predhodnik za varni retry", async (ctx) => {
  const a = await zavihek(ctx, 1);
  await shraniBrezPovezave(a);
  for (const i of [1, 2]) {
    await a.evaluate((i) => st.poteze.push(poteza(i)), i);
    await zavrniNaslednjiZapis(a);
    await shraniBrezPovezave(a);
    assert.equal((await osnutek(a)).vsebina.poteze.length, 1);
  }
  await ponovi(a);
  assert.equal((await osnutek(a)).vsebina.poteze.length, 3);
});

preizkus("#539: rebase po abortu pozneje zapiše novo različico istega posnetka", async (ctx) => {
  const a = await zavihek(ctx, 1);
  await zadrzi(a);
  await a.evaluate(() => { st.poteze.push(poteza(1)); s.shraniKasneje(1, st); });
  await a.waitForFunction(async () => (await s.naNapravi(1))[1]?.vsebina.poteze.length === 2);
  await zavrniNaslednjiZapis(a); // abort samo pogojnega put pri rebase
  await potrdi(a);
  assert.equal((await osnutek(a)).razlicica, 1, "abort vrne prejšnji trajni zapis");
  await a.evaluate(() => s.izprazni()); // mreža offline, lokalni rebase poskusi znova
  const po = await osnutek(a);
  assert.equal(po.razlicica, 2);
  assert.equal(po.vsebina.poteze.length, 2);
  assert.equal(await a.evaluate(() => klici.at(-1).body.razlicica), 2);
});

preizkus("#539: pisec med get in delete se izvede za celotno pogojno transakcijo", async (ctx) => {
  const a = await zavihek(ctx, 1);
  await shraniBrezPovezave(a);
  const prej = await osnutek(a);
  const novi = structuredClone(prej);
  delete novi.kljuc;
  novi.idZapisa = "regresija-vmesni-pisec";
  novi.vsebina.poteze.push(structuredClone(novi.vsebina.poteze[0]));
  const brisan = await a.evaluate(async ({ prej, novi }) => {
    const db = await new Promise((ok, ne) => {
      const r = indexedDB.open("evklid-zvezek", 1);
      r.onsuccess = () => ok(r.result);
      r.onerror = () => ne(r.error);
    });
    const get = IDBObjectStore.prototype.get;
    let vstavljen = false;
    let zapisano;
    IDBObjectStore.prototype.get = function (k) {
      const r = get.call(this, k);
      if (k === "7:1:1" && !vstavljen) {
        r.addEventListener("success", () => {
          if (vstavljen) return;
          vstavljen = true;
          // Listener je registriran pred produkcijskim onsuccess. Nova transakcija čaka.
          const tr = db.transaction("vrsta", "readwrite");
          tr.objectStore("vrsta").put(novi, k);
          zapisano = new Promise((ok, ne) => {
            tr.oncomplete = ok;
            tr.onabort = tr.onerror = () => ne(tr.error);
          });
        }, { once: true });
      }
      return r;
    };
    try {
      const rezultat = await s.pozabiNaNapravi(1, 1, prej);
      if (!vstavljen) throw new Error("Preizkus ni dosegel primerjave pred brisanjem");
      await zapisano;
      return rezultat;
    } finally {
      IDBObjectStore.prototype.get = get;
      db.close();
    }
  }, { prej, novi });
  assert.equal(brisan, true);
  assert.deepEqual(await osnutek(a), { kljuc: "7:1:1", ...novi });
});

preizkus("#539: abort po uspehu delete vrne false in ohrani osnutek", async (ctx) => {
  const a = await zavihek(ctx, 1);
  await shraniBrezPovezave(a);
  const prej = await osnutek(a);
  const rezultat = await a.evaluate(async (prej) => {
    const brisi = IDBObjectStore.prototype.delete;
    IDBObjectStore.prototype.delete = function (k) {
      const tr = this.transaction;
      const r = brisi.call(this, k);
      r.addEventListener("success", () => tr.abort(), { once: true });
      return r;
    };
    try {
      return await s.pozabiNaNapravi(1, 1, prej);
    } finally {
      IDBObjectStore.prototype.delete = brisi;
    }
  }, prej);
  assert.equal(rezultat, false);
  assert.deepEqual(await osnutek(a), prej);
});

for (const odstraniNoviId of [false, true]) {
  preizkus("#539: uspeh starega osnutka brez ID ohrani novejšega " + (odstraniNoviId ? "brez ID" : "z ID"), async (ctx) => {
    const a = await zavihek(ctx, 0);
    const b = await zavihek(ctx, 1);
    const odstraniId = () => b.evaluate(async () => new Promise((ok, ne) => {
      const r = indexedDB.open("evklid-zvezek", 1);
      r.onsuccess = () => {
        const db = r.result;
        const tr = db.transaction("vrsta", "readwrite");
        const s = tr.objectStore("vrsta");
        const q = s.get("7:1:1");
        q.onsuccess = () => { const v = q.result; delete v.idZapisa; s.put(v, "7:1:1"); };
        tr.oncomplete = () => { db.close(); ok(); };
        tr.onabort = tr.onerror = () => { db.close(); ne(tr.error); };
      };
      r.onerror = () => ne(r.error);
    }));
    await shraniBrezPovezave(b);
    await odstraniId();
    await zadrzi(a, "odjava");
    await b.evaluate(() => st.poteze.push(poteza(1)));
    await shraniBrezPovezave(b);
    if (odstraniNoviId) await odstraniId();
    const prej = await osnutek(b);
    assert.equal(prej.vsebina.poteze.length, 2);
    assert.deepEqual(await potrdi(a), { ostale: 1, mreza: false });
    assert.deepEqual(await osnutek(a), prej);
  });
}
