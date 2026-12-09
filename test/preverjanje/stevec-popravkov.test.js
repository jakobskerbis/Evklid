// Števec izidov popravka (server/racun.js noteFixOutcome; pilot od 10. 12. 2026): ko koda v odgovoru inštruktorja
// najde napako, strežnik poskusi popravek z modelom. Vsaka taka ugotovitev kode dobi natanko en izid (popravljeno,
// zavrnjeno_ok, brez_popravka_meja, napaka_klica, prekinjeno), ločeno po stopnji in vrsti ugotovitve. Štetje odgovora
// ne spremeni: tok dogodkov do učenca, shranjeno sporočilo, zapis porabe in rezervacije so enaki kot takrat, ko zapis
// števca ne uspe (pokvarjen JSON v kv). Skrbnik števca prebere na GET /api/admin/racun-statistika.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { modeParams } from "../../server/instruktor/claude.js";
import { Usage } from "../../server/poraba/usage.js";
import { SKIP_KV, noteReviewSkip, codeFindings, presolve } from "../../server/live-check.js";
import { stripMeta } from "../../server/instruktor/meta.js";
import { STATS_KV, FIX_KINDS, FIX_OUTCOMES, noteClaimStats, noteFixOutcome, countersReport } from "../../server/racun.js";
import { casAvailable } from "../../server/cas.js";

// Čas je zamrznjen (Date) ali podan funkciji: test ni odvisen od današnjega datuma ali polnoči UTC.
const T0 = Date.UTC(2026, 11, 10, 12, 0, 0);
const DAN = "2026-12-10";
const DAY = 86400000;
const PRAZEN = { odgovori: 0, z_blokom: 0, potrjene: 0, napake: 0, nepreverjene: 0 };
const kvOf = (db, key) => db.prepare("SELECT value FROM kv WHERE key = ?").get(key)?.value ?? null;
const kvSet = (db, key, value) => db.prepare("INSERT OR REPLACE INTO kv (key, value) VALUES (?, ?)").run(key, typeof value === "string" ? value : JSON.stringify(value));
const statsOf = (db) => JSON.parse(kvOf(db, STATS_KV) || "{}");

// ---------------------------------------------------------------------------
// Zapis (brez strežnika)

test("zapis: vsak izid poveča natanko svoj števec (stopnja × vrsta × izid), dan po UTC", () => {
  assert.deepEqual(FIX_OUTCOMES, ["popravljeno", "zavrnjeno_ok", "brez_popravka_meja", "napaka_klica", "prekinjeno"]);
  assert.deepEqual(FIX_KINDS, ["trdna", "trdna_brez_dejstva", "blaga"]);
  for (const ime of [...FIX_OUTCOMES, ...FIX_KINDS]) assert.match(ime, /^[a-z_]+$/, "imena polj brez šumnikov");
  for (const stopnja of ["OS", "SS", "FAKS"]) {
    for (const vrsta of FIX_KINDS) {
      for (const izid of FIX_OUTCOMES) {
        const { db } = openDb(":memory:");
        noteFixOutcome(db, { stopnja, vrsta, izid }, T0);
        assert.deepEqual(statsOf(db), { [DAN]: { ...PRAZEN, popravki: { [stopnja]: { [vrsta]: { [izid]: 1 } } } } });
      }
    }
  }
  // tik pred polnočjo UTC in tik po njej: dva dneva
  const { db } = openDb(":memory:");
  noteFixOutcome(db, { stopnja: "SS", vrsta: "trdna", izid: "zavrnjeno_ok" }, Date.UTC(2026, 11, 10, 23, 59, 59, 999));
  noteFixOutcome(db, { stopnja: "SS", vrsta: "trdna", izid: "zavrnjeno_ok" }, Date.UTC(2026, 11, 11, 0, 0, 0, 0));
  assert.deepEqual(Object.keys(statsOf(db)), ["2026-12-10", "2026-12-11"]);
});

test("zapis: se sešteva, ostala polja dneva ostanejo; z noteClaimStats v obeh vrstnih redih brez NaN", () => {
  const { db } = openDb(":memory:");
  noteClaimStats(db, { hadBlock: true, res: { checked: 3, failed: [{}], unsure: [{}, {}] } }, T0);
  noteFixOutcome(db, { stopnja: "SS", vrsta: "trdna", izid: "zavrnjeno_ok" }, T0);
  noteFixOutcome(db, { stopnja: "SS", vrsta: "trdna", izid: "zavrnjeno_ok" }, T0);
  noteFixOutcome(db, { stopnja: "SS", vrsta: "blaga", izid: "popravljeno" }, T0);
  noteFixOutcome(db, { stopnja: "OS", vrsta: "trdna", izid: "prekinjeno" }, T0);
  noteClaimStats(db, { hadBlock: false, res: null }, T0);
  assert.deepEqual(statsOf(db), {
    [DAN]: { odgovori: 2, z_blokom: 1, potrjene: 2, napake: 1, nepreverjene: 2, popravki: { SS: { trdna: { zavrnjeno_ok: 2 }, blaga: { popravljeno: 1 } }, OS: { trdna: { prekinjeno: 1 } } } },
  });
  // izid je prvi zapis dneva (polnoč med štetjem odgovora in popravkom): dan dobi vsa polja, naslednji odgovor šteje od 1
  const b = openDb(":memory:").db;
  noteFixOutcome(b, { stopnja: "FAKS", vrsta: "blaga", izid: "napaka_klica" }, T0 + DAY);
  noteClaimStats(b, { hadBlock: true, res: { checked: 1, failed: [], unsure: [] } }, T0 + DAY);
  assert.deepEqual(statsOf(b), { "2026-12-11": { odgovori: 1, z_blokom: 1, potrjene: 1, napake: 0, nepreverjene: 0, popravki: { FAKS: { blaga: { napaka_klica: 1 } } } } });
});

test("zapis: neznana stopnja, vrsta ali izid se ne zapiše; zadnjih 60 dni", () => {
  const { db } = openDb(":memory:");
  for (const bad of [{ stopnja: "XX", vrsta: "trdna", izid: "popravljeno" }, { stopnja: "SS", vrsta: "__proto__", izid: "popravljeno" }, { stopnja: "SS", vrsta: "trdna", izid: "constructor" }, { stopnja: undefined, vrsta: "trdna", izid: "popravljeno" }, { stopnja: "SS", vrsta: null, izid: "popravljeno" }, { stopnja: "SS", vrsta: "trdna" }]) {
    noteFixOutcome(db, bad, T0);
  }
  assert.equal(kvOf(db, STATS_KV), null, "nič zapisanega");
  for (let i = 0; i < 61; i++) noteFixOutcome(db, { stopnja: "SS", vrsta: "trdna", izid: "zavrnjeno_ok" }, T0 - (60 - i) * DAY);
  const dnevi = Object.keys(statsOf(db));
  assert.equal(dnevi.length, 60);
  assert.equal(dnevi[0], "2026-10-12", "najstarejši dan (11. 10.) je izpadel");
  assert.equal(dnevi.at(-1), DAN);
});

test("zapis: pokvarjen ali nepričakovan zapis v kv in baza brez tabele kv ne vržeta napake in se ne prepišeta", () => {
  for (const pokvarjeno of ["{", "", "null", "5", '"niz"', "[]", JSON.stringify({ [DAN]: 5 }), JSON.stringify({ [DAN]: { ...PRAZEN, popravki: 7 } }), JSON.stringify({ [DAN]: { ...PRAZEN, popravki: { SS: { trdna: 3 } } } })]) {
    const { db } = openDb(":memory:");
    kvSet(db, STATS_KV, pokvarjeno);
    assert.doesNotThrow(() => noteFixOutcome(db, { stopnja: "SS", vrsta: "trdna", izid: "zavrnjeno_ok" }, T0), pokvarjeno);
    // prazen niz je »ni zapisa« (kot pri noteClaimStats); vse drugo ostane, kot je bilo
    if (pokvarjeno === "") assert.deepEqual(statsOf(db)[DAN].popravki, { SS: { trdna: { zavrnjeno_ok: 1 } } });
    else assert.equal(kvOf(db, STATS_KV), pokvarjeno, pokvarjeno);
  }
  const { db } = openDb(":memory:");
  db.exec("ALTER TABLE kv RENAME TO kv_ni");
  assert.doesNotThrow(() => noteFixOutcome(db, { stopnja: "SS", vrsta: "trdna", izid: "zavrnjeno_ok" }, T0));
  assert.doesNotThrow(() => countersReport(db, [STATS_KV, SKIP_KV], { now: T0 }));
});

// ---------------------------------------------------------------------------
// Branje (brez strežnika)

test("branje: okno zadnjih N dni z današnjim (1–60, privzeto 30), vsote po poljih, tuji ključi in oblike izpadejo", () => {
  const { db } = openDb(":memory:");
  const dan = (k) => new Date(T0 - k * DAY).toISOString().slice(0, 10);
  const vsi = {};
  for (let k = 0; k < 60; k++) vsi[dan(k)] = { ...PRAZEN, odgovori: 1, popravki: { SS: { trdna: { zavrnjeno_ok: 1 } }, ...(k % 2 ? { OS: { blaga: { popravljeno: 2 } } } : {}) } };
  kvSet(db, STATS_KV, { ...vsi, "2026-12-11": { ...PRAZEN, odgovori: 100 }, opomba: { odgovori: 100 }, "2026-13-99x": { odgovori: 100 }, [dan(3)]: 9, [dan(4)]: [1, 2], [dan(5)]: null });
  const r = (days) => countersReport(db, [STATS_KV], { days, now: T0 });
  assert.deepEqual({ days: r().days, od: r().od, do: r().do, neberljivo: r().neberljivo }, { days: 30, od: "2026-11-11", do: DAN, neberljivo: [] });
  // 30 dni brez treh z napačno obliko (dnevi 3, 4, 5): 27 dni; lihih dni med njimi 13 (od 15 brez 3 in 5)
  assert.equal(Object.keys(r()[STATS_KV].dnevi).length, 27);
  assert.deepEqual(JSON.parse(JSON.stringify(r()[STATS_KV].vsota)), { ...PRAZEN, odgovori: 27, popravki: { SS: { trdna: { zavrnjeno_ok: 27 } }, OS: { blaga: { popravljeno: 26 } } } });
  assert.deepEqual(Object.keys(r(1)[STATS_KV].dnevi), [DAN]);
  assert.equal(r(7).od, "2026-12-04");
  assert.deepEqual(Object.keys(r(7)[STATS_KV].dnevi), ["2026-12-04", "2026-12-08", "2026-12-09", DAN]);
  assert.equal(r(60).od, "2026-10-12");
  assert.equal(Object.keys(r(60)[STATS_KV].dnevi).length, 57);
  for (const [days, n] of [[61, 60], [999, 60], [1e12, 60], [7.9, 7], [0, 30], [-3, 30], [NaN, 30], ["abc", 30], [null, 30], [undefined, 30]]) assert.equal(r(days).days, n, String(days));
  // tik pred polnočjo UTC je »danes« še isti dan, ob polnoči naslednji
  assert.equal(countersReport(db, [STATS_KV], { days: 1, now: Date.UTC(2026, 11, 10, 23, 59, 59, 999) }).do, DAN);
  assert.equal(countersReport(db, [STATS_KV], { days: 1, now: Date.UTC(2026, 11, 11) }).do, "2026-12-11");
});

test("branje: oba števca, neberljiv zapis je naveden in prazen, ime polja iz baze ne zadene prototipa", () => {
  const { db } = openDb(":memory:");
  noteFixOutcome(db, { stopnja: "SS", vrsta: "trdna", izid: "zavrnjeno_ok" }, T0);
  kvSet(db, SKIP_KV, { [DAN]: { SS: { "meja-popravek": 2, dan: 1 }, OS: { rok: 1 } }, "2026-12-09": { SS: { dan: 4 } } });
  const r = JSON.parse(JSON.stringify(countersReport(db, [STATS_KV, SKIP_KV], { days: 2, now: T0 })));
  assert.deepEqual(r, {
    days: 2,
    od: "2026-12-09",
    do: DAN,
    neberljivo: [],
    [STATS_KV]: { dnevi: { [DAN]: { ...PRAZEN, popravki: { SS: { trdna: { zavrnjeno_ok: 1 } } } } }, vsota: { ...PRAZEN, popravki: { SS: { trdna: { zavrnjeno_ok: 1 } } } } },
    [SKIP_KV]: { dnevi: { "2026-12-09": { SS: { dan: 4 } }, [DAN]: { SS: { "meja-popravek": 2, dan: 1 }, OS: { rok: 1 } } }, vsota: { SS: { dan: 5, "meja-popravek": 2 }, OS: { rok: 1 } } },
  });
  for (const pokvarjeno of ["{", "null", "7", "[1]", '"x"']) {
    kvSet(db, STATS_KV, pokvarjeno);
    const p = JSON.parse(JSON.stringify(countersReport(db, [STATS_KV, SKIP_KV], { days: 2, now: T0 })));
    assert.deepEqual(p.neberljivo, [STATS_KV], pokvarjeno);
    assert.deepEqual(p[STATS_KV], { dnevi: {}, vsota: {} });
    assert.deepEqual(p[SKIP_KV].vsota, { SS: { dan: 5, "meja-popravek": 2 }, OS: { rok: 1 } }, "drugi števec ostane berljiv");
  }
  // polja z imeni podedovanih lastnosti in neštevilske vrednosti: seštejejo se le lastna števila
  kvSet(db, STATS_KV, `{"${DAN}":{"__proto__":{"onesnazeno":1},"constructor":{"prototype":{"onesnazeno":1}},"toString":2,"odgovori":"3","napake":null,"potrjene":1e999,"z_blokom":1,"popravki":{"SS":5}},"2026-12-09":{"z_blokom":2,"popravki":{"SS":{"trdna":{"popravljeno":1}}},"toString":{"x":1}}}`);
  const v = countersReport(db, [STATS_KV], { days: 2, now: T0 })[STATS_KV].vsota;
  assert.equal({}.onesnazeno, undefined);
  assert.equal(Object.prototype.onesnazeno, undefined);
  assert.equal(typeof {}.toString, "function");
  assert.equal(v.z_blokom, 3);
  assert.equal(v.odgovori, undefined, "niz ni število");
  assert.equal(v.potrjene, undefined, "neskončno ni število");
  assert.deepEqual(JSON.parse(JSON.stringify(v.popravki)), { SS: { trdna: { popravljeno: 1 } } }, "druga oblika istega polja (število 5) se preskoči");
});

// ---------------------------------------------------------------------------
// Celotna pot v klepetu (createApp, lažni streamFn)

const META = '\n<<META subject=MAT topic="x" error=0 mode=B flag=none done=0>>';
const R = String.raw;
const FIX = "Popravek: $7 \\cdot 8 = 56$.";
const LONG = "Pri tekmovalnih nalogah iz geometrije najprej narišemo skico in označimo vse dane količine. Pitagorov izrek velja v vsakem trikotniku, zato ga uporabimo kar takoj, brez dodatnega preverjanja kotov.";
const NAPAKA = "NAPAKA: Pitagorov izrek velja samo v pravokotnem trikotniku.";
const HARD = /Preveri še sam\./;
const SOFT = /Če je naveden kot primer napake, je odgovor v redu\./;
const CHECK = 'event: phase\ndata: {"phase":"check"}\n\n';

// Rezervacije učenca: zapis vseh klicev (take, settle, release); obMeji() = učenec je tik pod mejo (nova rezervacija
// ne uspe).
class RecUsage extends Usage {
  constructor(db, obMeji, rec) {
    super(db);
    this.obMeji = obMeji;
    this.rec = rec;
  }
  hold(id, capsFn) {
    const h = super.hold(id, capsFn);
    const kdo = id == null ? "bazen" : "ucenec";
    const { take, settle, release } = h;
    h.take = (usd) => {
      const ok = id != null && this.obMeji() ? false : take(usd);
      this.rec.push(`${kdo}.take ${usd} → ${ok}`);
      return ok;
    };
    h.settle = (usd) => (this.rec.push(`${kdo}.settle ${usd}`), settle(usd));
    h.release = () => (this.rec.push(`${kdo}.release (${h.held})`), release());
    return h;
  }
}
const odlozeno = () => {
  let resolve;
  const promise = new Promise((r) => (resolve = r));
  return { promise, resolve };
};
// Čaka z uro procesa (performance), ker je Date zamrznjen.
const pocakaj = async (pogoj, kaj, ms = 10000) => {
  const t0 = performance.now();
  while (!pogoj()) {
    if (performance.now() - t0 > ms) throw new Error(`čakanje poteklo: ${kaj}`);
    await new Promise((r) => setTimeout(r, 5));
  }
};
const abortErr = (extra = {}) => Object.assign(new Error("aborted"), { name: "AbortError" }, extra);
const onAbort = (signal) => new Promise((r) => (signal.aborted ? r() : signal.addEventListener("abort", () => r(), { once: true })));

/**
 * En pogovor do zadnjega odgovora.
 * fix: besedilo modela popravka | { throw: true } (klic pade) | { refusal: true } |
 *      { abort: "throw" | "block" | "ok" } (učenec prekine med klicem; klic nato pade ali vseeno vrne blok oziroma »OK«)
 * review: besedilo modela za pregled | { abort: true } (učenec prekine med pregledom)
 * meja: "odgovor" | "pregled" = učenec je tik pod mejo: od konca zadnjega odgovora oziroma od začetka pregleda z modelom
 *       nobena rezervacija ne uspe
 * kv: začetna vrednost števca v kv (pokvarjen JSON onemogoči zapis)
 * Vrne posnetek (vse, kar vidi učenec ali ostane zapisano razen števca izidov) in števca.
 */
async function run({ settings = {}, answers, msgs, fix = FIX, meja = null, review = "OK", kv = undefined }) {
  const store = openDb(":memory:");
  let obMeji = false;
  if (kv !== undefined) kvSet(store.db, STATS_KV, kv);
  answers = [...answers];
  const calls = [];
  const rezervacije = [];
  const opozorila = [];
  const fixStart = odlozeno();
  const reviewStart = odlozeno();
  const streamFn = async ({ system, mode, onText, signal }) => {
    const isFix = String(system).startsWith("You fix the mistakes");
    calls.push(isFix ? "fix" : "chat");
    const model = modeParams(mode).model;
    const usage = { input_tokens: 100, output_tokens: 20 };
    const reply = (text, stopReason = "end_turn") => ({ content: [{ type: "text", text }], text, stopReason, model, usage });
    if (!isFix) {
      const text = (answers.shift() ?? "Odgovor.") + META;
      onText(text);
      if (meja === "odgovor" && !answers.length) obMeji = true;
      return reply(text);
    }
    if (signal?.aborted) throw abortErr(); // kot pravi klic: že prekinjena zahteva modela ne pokliče
    if (fix?.throw) throw new Error("klic popravka ni uspel");
    if (fix?.refusal) return reply("", "refusal");
    if (fix?.abort) {
      fixStart.resolve();
      await onAbort(signal);
      if (fix.abort === "throw") throw abortErr({ usage: { input_tokens: 50, output_tokens: 5 }, model }); // delna poraba, kot server/instruktor/claude.js
      return reply(fix.abort === "block" ? FIX : "OK");
    }
    return reply(fix);
  };
  const reviewCreateFn = async (p, o) => {
    calls.push("review");
    if (meja === "pregled") obMeji = true;
    if (review?.abort) {
      reviewStart.resolve();
      await onAbort(o.signal);
      throw abortErr();
    }
    return { content: [{ type: "text", text: review }], stop_reason: "end_turn", model: p.model, usage: { input_tokens: 10, output_tokens: 1 } };
  };
  const warn = console.warn;
  console.warn = (...a) => opozorila.push(a.join(" "));
  const server = createApp(store, { streamFn, reviewCreateFn, usage: new RecUsage(store.db, () => obMeji, rezervacije) }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const post = (p, b, signal) => fetch(base + p, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(b || {}), signal });
  try {
    const s = await (await post("/api/students", { name: "Ana", settings })).json();
    const c = await (await post(`/api/students/${s.id}/conversations`, {})).json();
    let sse = "";
    const prekine = fix?.abort || review?.abort;
    for (const [i, t] of msgs.entries()) {
      if (!(prekine && i === msgs.length - 1)) {
        sse = await (await post(`/api/conversations/${c.id}/messages`, { text: t })).text();
        continue;
      }
      // Učenec prekine med klicem: tok preberemo do zadnjega dogodka pred klicem (»Preverjam odgovor …«), nato prekinemo
      // in počakamo, da strežnik sporočilo shrani.
      const ac = new AbortController();
      const res = await post(`/api/conversations/${c.id}/messages`, { text: t }, ac.signal);
      const reader = res.body.getReader();
      const dec = new TextDecoder();
      sse = "";
      const bere = (async () => {
        try {
          for (;;) {
            const { done, value } = await reader.read();
            if (done) return;
            sse += dec.decode(value, { stream: true });
          }
        } catch {
          // branje je prekinil test
        }
      })();
      let prekinil = false;
      const konec = bere.then(() => {
        if (!prekinil) throw new Error(`tok se je končal brez klica, ki ga učenec prekine:\n${sse}`);
      });
      await Promise.race([(review?.abort ? reviewStart : fixStart).promise, konec]);
      await pocakaj(() => sse.endsWith(CHECK), "dogodek »check« pred klicem");
      prekinil = true;
      ac.abort();
      await konec;
      await pocakaj(() => store.listMessages(c.id).at(-1)?.role === "assistant", "shranjeno sporočilo po prekinitvi");
      await new Promise((r) => setTimeout(r, 30)); // konec obdelave zahteve (sprostitev rezervacije) po shranjenem sporočilu
    }
    const m = store.listMessages(c.id).at(-1);
    return {
      posnetek: {
        calls,
        sse,
        display: m.display_text,
        content: JSON.stringify(m.api_content),
        sporocil: store.listMessages(c.id).length,
        poraba: store.db.prepare("SELECT kind, model, input_tokens, output_tokens, cost_usd FROM usage ORDER BY id").all().map((r) => ({ ...r })),
        rezervacije,
        opozorila,
        preskoceni: kvOf(store.db, SKIP_KV),
      },
      racun: kvOf(store.db, STATS_KV),
    };
  } finally {
    console.warn = warn;
    server.close();
    server.closeAllConnections?.();
  }
}
const popravkiOf = (r) => JSON.parse(r.racun)[DAN]?.popravki ?? null;

// Tri vrste ugotovitve kode (odgovori iz test/preverjanje/popravek-ob-meji.test.js in test/preverjanje/live-check.test.js).
const UGOTOVITVE = {
  trdna: { answers: [R`Najprej pomnožimo. Torej $7 \cdot 8 = 54$.`], msgs: ["Koliko je 7 krat 8?"] },
  trdna_brez_dejstva: { answers: [R`Izračunajmo: $7 \cdot 8 = 54$. Zdaj prištej še $2$.`], msgs: ["Koliko je 7 krat 8 plus 2?"] },
  blaga: { answers: [R`Če najprej množimo: $7 \cdot 8 = 54$. Potem prištejemo $2$.`], msgs: ["Koliko je 7 krat 8 plus 2?"] },
};
// Pet poti na mestu popravka (server/app.js).
const POTI = {
  popravljeno: {},
  zavrnjeno_ok: { fix: "OK" },
  brez_popravka_meja: { meja: "odgovor" }, // učenec tik pod mejo: rezervacija popravka ne uspe
  napaka_klica: { fix: { throw: true } },
  prekinjeno: { fix: { abort: "throw" } },
};
// Kaj učenec vidi na posamezni poti (kot na main; števec tega ne spremeni).
const opombaZa = (vrsta, izid) => (izid === "popravljeno" || izid === "prekinjeno" ? null : vrsta === "blaga" ? SOFT : vrsta === "trdna" && izid !== "zavrnjeno_ok" ? HARD : null);

for (const [vrsta, u] of Object.entries(UGOTOVITVE)) {
  test(`klepet, ${vrsta}: vsaka od petih poti poveča natanko svoj števec; odgovor je enak kot brez zapisa števca`, async (t) => {
    t.mock.timers.enable({ apis: ["Date"], now: T0 });
    for (const [izid, pot] of Object.entries(POTI)) {
      const kaj = `${vrsta} / ${izid}`;
      const r = await run({ ...u, ...pot });
      const p = r.posnetek;
      // natanko en izid, nič drugega (cel zapis dneva)
      assert.deepEqual(JSON.parse(r.racun), { [DAN]: { ...PRAZEN, odgovori: 1, popravki: { OS: { [vrsta]: { [izid]: 1 } } } } }, kaj);
      // pot je res ta: klic popravka, popravek, opomba, vzrok v števcu preskočenih, opozorilo v dnevniku
      assert.deepEqual(p.calls, izid === "brez_popravka_meja" ? ["chat"] : ["chat", "fix"], kaj);
      assert.equal(/Popravek/.test(p.display), izid === "popravljeno", `${kaj}: popravek v prikazu\n${p.display}`);
      const opomba = opombaZa(vrsta, izid);
      if (opomba) assert.match(p.display, opomba, kaj);
      else assert.doesNotMatch(p.display, /Opomba:/, kaj);
      assert.equal(/Opomba:/.test(p.sse), !!opomba, `${kaj}: opomba v toku`);
      assert.equal(HARD.test(p.display), opomba === HARD, kaj);
      const mejaPopravek = vrsta === "trdna" && (izid === "brez_popravka_meja" || izid === "napaka_klica");
      assert.equal(p.preskoceni, mejaPopravek ? JSON.stringify({ [DAN]: { OS: { "meja-popravek": 1 } } }) : null, `${kaj}: števec preskočenih`);
      assert.deepEqual(p.opozorila.filter((w) => /popravek/.test(w)), izid === "napaka_klica" ? ["[evklid] popravek ni uspel: klic popravka ni uspel"] : [], kaj);
      assert.equal(p.poraba.filter((x) => x.kind === "popravek").length, izid === "popravljeno" || izid === "zavrnjeno_ok" ? 1 : 0, `${kaj}: zapis porabe popravka`);
      assert.equal(p.poraba.filter((x) => x.kind === "prekinjeno").length, izid === "prekinjeno" ? 1 : 0, `${kaj}: delna poraba prekinjenega klica`);
      if (izid === "prekinjeno") assert.ok(p.sse.endsWith(CHECK) && !p.sse.includes("event: done"), `${kaj}: tok se konča ob prekinitvi`);
      else assert.match(p.sse, /event: done\n/, kaj);
      // enako brez zapisa števca: pokvarjen JSON v kv ne podre odgovora, zapis ostane nedotaknjen
      const brez = await run({ ...u, ...pot, kv: "{" });
      assert.equal(brez.racun, "{", `${kaj}: pokvarjen zapis ostane`);
      assert.deepEqual(brez.posnetek, p, `${kaj}: tok dogodkov, sporočilo, poraba in rezervacije enaki kot brez štetja`);
    }
  });
}

test("klepet: šteje se po stopnji profila (OŠ, SŠ, fakulteta); dva odgovora istega dne se seštejeta", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  for (const [stopnja, settings] of [["OS", {}], ["SS", { educational_track: "SREDNJA_SOLA" }], ["FAKS", { educational_track: "UNIVERZA", curriculum_level: "1" }]]) {
    const r = await run({ ...UGOTOVITVE.trdna, settings, fix: "OK" });
    assert.deepEqual(popravkiOf(r), { [stopnja]: { trdna: { zavrnjeno_ok: 1 } } }, stopnja);
  }
  const dva = await run({ answers: [UGOTOVITVE.trdna.answers[0], UGOTOVITVE.blaga.answers[0], UGOTOVITVE.trdna.answers[0]], msgs: ["Koliko je 7 krat 8?", "Koliko je 7 krat 8 plus 2?", "Koliko je 7 krat 8?"], fix: "OK" });
  assert.equal(JSON.parse(dva.racun)[DAN].odgovori, 3);
  assert.deepEqual(popravkiOf(dva), { OS: { trdna: { zavrnjeno_ok: 2 }, blaga: { zavrnjeno_ok: 1 } } });
});

test("klepet: »OK« pomeni odgovor modela brez bloka popravka (tudi zavrnitev modela in odgovor brez naslova »Popravek:«)", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  for (const fix of [{ refusal: true }, "Tu je napaka, prav je 56.", "OK – odgovor kaže učenčevo napako.", ""]) {
    const r = await run({ ...UGOTOVITVE.trdna, fix });
    assert.deepEqual(popravkiOf(r), { OS: { trdna: { zavrnjeno_ok: 1 } } }, JSON.stringify(fix));
    assert.doesNotMatch(r.posnetek.display, /Popravek|Opomba:/, "učenec ne dobi ne popravka ne opombe (kot main)");
  }
});

test("klepet: prekinitev šteje le, ko model popravka ni odgovoril; odgovor modela ostane izid tudi po prekinitvi", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  // klic se kljub prekinitvi konča z blokom: popravek je v shranjenem sporočilu (učenec ga vidi ob ponovnem odprtju)
  const blok = await run({ ...UGOTOVITVE.trdna, fix: { abort: "block" } });
  assert.deepEqual(popravkiOf(blok), { OS: { trdna: { popravljeno: 1 } } });
  assert.match(blok.posnetek.display, /Popravek/);
  const ok = await run({ ...UGOTOVITVE.trdna, fix: { abort: "ok" } });
  assert.deepEqual(popravkiOf(ok), { OS: { trdna: { zavrnjeno_ok: 1 } } });
  assert.doesNotMatch(ok.posnetek.display, /Popravek|Opomba:/);
  for (const [r, kaj] of [[blok, "blok"], [ok, "OK"]]) {
    const brez = await run({ ...UGOTOVITVE.trdna, fix: { abort: kaj === "blok" ? "block" : "ok" }, kv: "{" });
    assert.deepEqual(brez.posnetek, r.posnetek, `prekinitev, klic vrne ${kaj}: enako brez štetja`);
  }
  // Prekinitev že med pregledom z modelom, nato blaga ugotovitev kode: klic popravka z že prekinjeno zahtevo pade;
  // tik pod mejo (rezervacija popravka ne uspe) klica sploh ni. Obakrat en izid »prekinjeno«, opombe ni (kot main).
  const dolg = { settings: { track: "COMPETITION" }, answers: [LONG + "\n" + UGOTOVITVE.blaga.answers[0]], msgs: ["Kako začnem geometrijsko nalogo?"], review: { abort: true } };
  const klic = await run(dolg);
  assert.deepEqual(klic.posnetek.calls, ["chat", "review", "fix"]);
  assert.deepEqual(popravkiOf(klic), { OS: { blaga: { prekinjeno: 1 } } });
  const meja = await run({ ...dolg, meja: "pregled" });
  assert.deepEqual(meja.posnetek.calls, ["chat", "review"]);
  assert.deepEqual(popravkiOf(meja), { OS: { blaga: { prekinjeno: 1 } } });
  for (const [r, opt] of [[klic, dolg], [meja, { ...dolg, meja: "pregled" }]]) {
    assert.doesNotMatch(r.posnetek.display, /Popravek|Opomba:/);
    assert.equal(r.posnetek.preskoceni, null);
    assert.deepEqual((await run({ ...opt, kv: "{" })).posnetek, r.posnetek);
  }
});

test("klepet: ugotovitev modela za pregled ni ugotovitev kode (brez izida); blaga ugotovitev ob njej ne dobi svojega popravka", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  const tek = { settings: { track: "COMPETITION" }, msgs: ["Kako začnem geometrijsko nalogo?"] };
  for (const pot of [{}, { fix: "OK" }, { meja: "pregled" }, { fix: { throw: true } }, { fix: { abort: "throw" } }]) {
    const r = await run({ ...tek, answers: [LONG], review: NAPAKA, ...pot });
    assert.deepEqual(r.posnetek.calls, pot.meja ? ["chat", "review"] : ["chat", "review", "fix"], JSON.stringify(pot));
    assert.deepEqual(JSON.parse(r.racun), { [DAN]: { ...PRAZEN, odgovori: 1 } }, `ugotovitev modela za pregled: brez izida (${JSON.stringify(pot)})`);
    assert.deepEqual((await run({ ...tek, answers: [LONG], review: NAPAKA, ...pot, kv: "{" })).posnetek, r.posnetek);
  }
  const blagaInModel = LONG + "\n" + UGOTOVITVE.blaga.answers[0];
  // model za pregled javi napako: popravek dobi njegova ugotovitev, blaga ugotovitev kode popravka ne poskusi → brez izida
  for (const fix of [FIX, "OK"]) {
    const r = await run({ ...tek, answers: [blagaInModel], review: NAPAKA, fix });
    assert.deepEqual(r.posnetek.calls, ["chat", "review", "fix"]);
    assert.equal(popravkiOf(r), null, `blaga ob ugotovitvi modela (${fix})`);
  }
  // model za pregled ne najde ničesar: popravek dobi blaga ugotovitev kode → izid
  const r = await run({ ...tek, answers: [blagaInModel], fix: "OK" });
  assert.deepEqual(r.posnetek.calls, ["chat", "review", "fix"]);
  assert.deepEqual(popravkiOf(r), { OS: { blaga: { zavrnjeno_ok: 1 } } });
});

// Ugotovitev iz skritega bloka RACUN (SymPy) pride po kodi vidnega besedila: vidna vrednost proti potrjenemu bloku ima
// dejstvo za opombo (trdna), napačna trditev v samem bloku ga nima (vidno besedilo je lahko pravilno).
test("klepet: ugotovitev iz bloka RACUN šteje kot ugotovitev kode (z dejstvom ali brez)", { skip: !(await casAvailable()) && "brez SymPy" }, async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  const vidna = await run({ answers: ["Rešitev je $x = 5$.\n<<RACUN\nresi: 2*x+3=11 | x | 4\n>>"], msgs: ["Pomagaj mi z enačbo."], fix: "OK" });
  assert.deepEqual(JSON.parse(vidna.racun), { [DAN]: { odgovori: 1, z_blokom: 1, potrjene: 1, napake: 0, nepreverjene: 0, popravki: { OS: { trdna: { zavrnjeno_ok: 1 } } } } });
  const blok = { answers: ["$2x = 8$, torej $x = 4$.\n<<RACUN\nresi: 2*x+3=11 | x | 5\n>>"], msgs: [R`Reši enačbo $2x + 3 = 11$.`] };
  for (const [pot, izid] of [[{ fix: "OK" }, "zavrnjeno_ok"], [{ meja: "odgovor" }, "brez_popravka_meja"]]) {
    const r = await run({ ...blok, ...pot });
    assert.deepEqual(JSON.parse(r.racun), { [DAN]: { odgovori: 1, z_blokom: 1, potrjene: 0, napake: 1, nepreverjene: 0, popravki: { OS: { trdna_brez_dejstva: { [izid]: 1 } } } } }, izid);
    assert.doesNotMatch(r.posnetek.display, /Opomba:/, "brez dejstva ni opombe (kot main)");
    assert.deepEqual((await run({ ...blok, ...pot, kv: "{" })).posnetek, r.posnetek, `${izid}: enako brez štetja`);
  }
  // Napačna trditev v bloku ob blagi vidni ugotovitvi: izid dobi ugotovitev iz bloka (trdna_brez_dejstva); ob »OK«
  // učenec dobi blago opombo vidne vrstice (kot main; docs/objava/spremljanje.md, »zavrnjeno_ok«).
  const zBlago = { answers: [UGOTOVITVE.blaga.answers[0] + "\n<<RACUN\nresi: 2*x+3=11 | x | 5\n>>"], msgs: ["Koliko je 7 krat 8 plus 2?"], fix: "OK" };
  const zb = await run(zBlago);
  assert.deepEqual(zb.posnetek.calls, ["chat", "fix"]);
  assert.deepEqual(popravkiOf(zb), { OS: { trdna_brez_dejstva: { zavrnjeno_ok: 1 } } });
  assert.match(zb.posnetek.display, SOFT);
  assert.doesNotMatch(zb.posnetek.display, HARD);
  assert.deepEqual((await run({ ...zBlago, kv: "{" })).posnetek, zb.posnetek, "blok ob blagi: enako brez štetja");
});

// Blaga ugotovitev, pri kateri je prava vrednost že v odgovoru (quiet): popravek se poskusi in izid šteje, ob »OK« pa
// učenec opombe ne dobi (kot main; docs/objava/spremljanje.md, »zavrnjeno_ok«).
test("klepet: blaga ugotovitev s pravo vrednostjo v odgovoru ob »OK« šteje kot blaga, opombe ni", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  const tiha = { answers: [R`Ali je $7 \cdot 8 = 54$? Ne, prav je $56$.`], msgs: ["Koliko je 7 krat 8 plus 2?"], fix: "OK" };
  const r = await run(tiha);
  assert.deepEqual(r.posnetek.calls, ["chat", "fix"]);
  assert.deepEqual(popravkiOf(r), { OS: { blaga: { zavrnjeno_ok: 1 } } });
  assert.doesNotMatch(r.posnetek.display, /Popravek|Opomba:/);
  assert.deepEqual((await run({ ...tiha, kv: "{" })).posnetek, r.posnetek, "enako brez štetja");
});

// Trdne ugotovitve, pri katerih koda sama dvomi, ali gre za napako (server/live-check.js calcNote: quiet, LABELLED_REPLY,
// noteLine): štejejo v trdna_brez_dejstva, ob »OK« učenec opombe ne dobi (kot main; docs/objava/spremljanje.md, vrsta
// »trdna_brez_dejstva« in izid »zavrnjeno_ok«). Zato vsota trdna + trdna_brez_dejstva → zavrnjeno_ok ni število
// povoženih dokazov.
test("klepet: ugotovitve, pri katerih koda sama dvomi, štejejo kot trdna_brez_dejstva; ob »OK« opombe ni", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  for (const [kaj, a, q] of [
    ["prava vrednost drugje v odgovoru", R`Prav je $56$. Najprej pomnožimo. Torej $7 \cdot 8 = 54$.`, "Koliko je 7 krat 8?"],
    ["zaokrožen rezultat besedilne naloge", R`Potrebujemo $25 : 6 = 5$ avtobusov.`, "Koliko avtobusov rabimo za 25 otrok, 6 na avtobus?"],
    ["pretvorba enot", R`Skupaj je $3 \cdot 500 = 1{,}5$ kg.`, "Koliko kg je 3 vreč po 500 g?"],
    ["zgled", R`Zgled: $7 \cdot 8 = 54$.`, "Koliko je 7 krat 8?"],
    ["»namesto«", R`Napiši $7 \cdot 8 = 54$ namesto pravega rezultata.`, "Koliko je 7 krat 8?"],
  ]) {
    const u = { answers: [a], msgs: [q], fix: "OK" };
    const r = await run(u);
    assert.deepEqual(r.posnetek.calls, ["chat", "fix"], kaj);
    assert.deepEqual(popravkiOf(r), { OS: { trdna_brez_dejstva: { zavrnjeno_ok: 1 } } }, kaj);
    assert.doesNotMatch(r.posnetek.display, /Popravek|Opomba:/, kaj);
    assert.deepEqual((await run({ ...u, kv: "{" })).posnetek, r.posnetek, `${kaj}: enako brez štetja`);
  }
  // za primerjavo: isti račun kot gol rezultat ima dejstvo za opombo (trdna)
  const gol = await run({ answers: [R`Odgovor: $7 \cdot 8 = 54$.`], msgs: ["Koliko je 7 krat 8?"], fix: "OK" });
  assert.deepEqual(popravkiOf(gol), { OS: { trdna: { zavrnjeno_ok: 1 } } });
});

test("klepet: odgovor brez ugotovitve kode ne dobi izida", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  for (const [a, q] of [["Ulomke seštejemo tako, da jih razširimo na skupni imenovalec.", "Kako seštejem ulomke?"], [R`Izračunajmo: $7 \cdot 8 = 56$. Zdaj prištej še $2$.`, "Koliko je 7 krat 8 plus 2?"]]) {
    for (const meja of [null, "odgovor"]) {
      const r = await run({ answers: [a], msgs: [q], meja });
      assert.deepEqual(r.posnetek.calls, ["chat"]);
      assert.deepEqual(JSON.parse(r.racun), { [DAN]: { ...PRAZEN, odgovori: 1 } });
    }
  }
});

// Preizkusni način (EVKLID_MOCK=1, brez streamFn): popravek je izklopljen (liveFixOn), zato izida ni, čeprav koda
// v pripravljenem odgovoru najde napako (»tukaj $x = 2$« ob učenčevi enačbi $x + 3 = 6$).
test("klepet: preizkusni način brez ključa AI ne dobi izida, tudi ko koda v pripravljenem odgovoru najde napako", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  const old = { mock: process.env.EVKLID_MOCK, delay: process.env.EVKLID_MOCK_DELAY_MS };
  process.env.EVKLID_MOCK = "1";
  process.env.EVKLID_MOCK_DELAY_MS = "0";
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const post = async (p, b) => (await fetch(base + p, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(b || {}) })).text();
  const q = R`Kaj je rešitev enačbe $x + 3 = 6$?`;
  try {
    const s = JSON.parse(await post("/api/students", { name: "Ana", settings: {} }));
    const c = JSON.parse(await post(`/api/students/${s.id}/conversations`, {}));
    const sse = await post(`/api/conversations/${c.id}/messages`, { text: q });
    assert.match(sse, /Preizkusni način/);
    assert.match(sse, /event: done\n/);
    // pripravljen odgovor ima res ugotovitev kode (sicer test ne bi preveril pogoja liveFixOn pri štetju)
    const odgovor = store.listMessages(c.id).at(-1).api_content.map((b) => b.text || "").join("\n");
    assert.match(codeFindings(stripMeta(odgovor), presolve(q, { first: true }), q).issue || "", /gives x = 2 .* solution is x = 3/);
    assert.deepEqual(statsOf(store.db), { [DAN]: { ...PRAZEN, odgovori: 1 } }, "odgovor je preverjen, izida popravka ni");
  } finally {
    server.close();
    for (const [k, v] of [["EVKLID_MOCK", old.mock], ["EVKLID_MOCK_DELAY_MS", old.delay]]) v === undefined ? delete process.env[k] : (process.env[k] = v);
  }
});

// Pri trdni ugotovitvi z dejstvom velja: brez_popravka_meja + napaka_klica = »meja-popravek« v števcu preskočenih
// pregledov (ta ob napaki klica vzroka ne loči; docs/objava/spremljanje.md).
test("klepet: izida »brez_popravka_meja« in »napaka_klica« skupaj ustrezata vzroku »meja-popravek«", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  const store = openDb(":memory:");
  let fixThrows = false;
  const streamFn = async ({ system, mode, onText }) => {
    const isFix = String(system).startsWith("You fix the mistakes");
    if (isFix && fixThrows) throw new Error("klic popravka ni uspel");
    const text = isFix ? "OK" : UGOTOVITVE.trdna.answers[0] + META;
    if (!isFix) onText(text);
    odgovoril = !isFix;
    return { content: [{ type: "text", text }], text, stopReason: "end_turn", model: modeParams(mode).model, usage: { input_tokens: 100, output_tokens: 20 } };
  };
  let obMeji = false; // učenec tik pod mejo: rezervacija popravka ne uspe
  let odgovoril = false;
  class Meja extends Usage {
    hold(id, capsFn) {
      const h = super.hold(id, capsFn);
      if (id == null) return h;
      const take = h.take;
      h.take = (usd) => (obMeji && odgovoril ? false : take(usd));
      return h;
    }
  }
  const warn = console.warn;
  console.warn = () => {};
  const server = createApp(store, { streamFn, usage: new Meja(store.db) }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const post = async (p, b) => (await fetch(base + p, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(b || {}) })).text();
  try {
    const s = JSON.parse(await post("/api/students", { name: "Ana", settings: {} }));
    const ask = async () => {
      odgovoril = false;
      return post(`/api/conversations/${JSON.parse(await post(`/api/students/${s.id}/conversations`, {})).id}/messages`, { text: "Koliko je 7 krat 8?" });
    };
    await ask(); // »OK«
    fixThrows = true;
    await ask(); // napaka klica
    await ask();
    fixThrows = false;
    obMeji = true;
    await ask(); // meja
    const p = statsOf(store.db)[DAN].popravki.OS.trdna;
    assert.deepEqual(p, { zavrnjeno_ok: 1, napaka_klica: 2, brez_popravka_meja: 1 });
    assert.equal(JSON.parse(kvOf(store.db, SKIP_KV))[DAN].OS["meja-popravek"], p.napaka_klica + p.brez_popravka_meja);
  } finally {
    console.warn = warn;
    server.close();
  }
});

// ---------------------------------------------------------------------------
// Pot skrbnika

const VZOREC = {
  "2026-10-12": { ...PRAZEN, odgovori: 9, popravki: { SS: { trdna: { zavrnjeno_ok: 9 } } } }, // zunaj 30 dni, znotraj 60
  "2026-11-11": { ...PRAZEN, odgovori: 5, potrjene: 2, popravki: { SS: { trdna: { zavrnjeno_ok: 1, popravljeno: 2 } } } },
  "2026-12-09": { ...PRAZEN, odgovori: 7, z_blokom: 3, popravki: { OS: { blaga: { zavrnjeno_ok: 4 } }, SS: { trdna: { zavrnjeno_ok: 2 }, trdna_brez_dejstva: { napaka_klica: 1 } } } },
  [DAN]: { ...PRAZEN, odgovori: 1, napake: 1, nepreverjene: 2, popravki: { SS: { trdna: { brez_popravka_meja: 1, prekinjeno: 1 } }, FAKS: { blaga: { popravljeno: 1 } } } },
};
const VSOTA_30 = { odgovori: 13, z_blokom: 3, potrjene: 2, napake: 1, nepreverjene: 2, popravki: { SS: { trdna: { zavrnjeno_ok: 3, popravljeno: 2, brez_popravka_meja: 1, prekinjeno: 1 }, trdna_brez_dejstva: { napaka_klica: 1 } }, OS: { blaga: { zavrnjeno_ok: 4 } }, FAKS: { blaga: { popravljeno: 1 } } } };

test("pot skrbnika brez računov: računalnik s strežnikom dobi oba števca in vsote; od zunaj 403; neveljaven days → privzeto", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  const store = openDb(":memory:");
  kvSet(store.db, STATS_KV, VZOREC);
  noteReviewSkip(store.db, "SS", "meja-popravek");
  noteReviewSkip(store.db, "SS", "meja-popravek");
  noteReviewSkip(store.db, "OS", "rok");
  const server = createApp(store, { accounts: false, scheduler: false, log: { error() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const get = async (q = "", headers = {}) => {
    const res = await fetch(`${base}/api/admin/racun-statistika${q}`, { headers });
    return { status: res.status, type: res.headers.get("content-type") || "", body: await res.json() };
  };
  try {
    const r = await get();
    assert.equal(r.status, 200);
    assert.match(r.type, /application\/json/);
    assert.deepEqual(r.body, {
      days: 30,
      od: "2026-11-11",
      do: DAN,
      neberljivo: [],
      [STATS_KV]: { dnevi: { "2026-11-11": VZOREC["2026-11-11"], "2026-12-09": VZOREC["2026-12-09"], [DAN]: VZOREC[DAN] }, vsota: VSOTA_30 },
      [SKIP_KV]: { dnevi: { [DAN]: { SS: { "meja-popravek": 2 }, OS: { rok: 1 } } }, vsota: { SS: { "meja-popravek": 2 }, OS: { rok: 1 } } },
    });
    // okna
    assert.deepEqual(Object.keys((await get("?days=1")).body[STATS_KV].dnevi), [DAN]);
    assert.deepEqual((await get("?days=2")).body[STATS_KV].vsota.popravki, { OS: { blaga: { zavrnjeno_ok: 4 } }, SS: { trdna: { zavrnjeno_ok: 2, brez_popravka_meja: 1, prekinjeno: 1 }, trdna_brez_dejstva: { napaka_klica: 1 } }, FAKS: { blaga: { popravljeno: 1 } } });
    const d60 = (await get("?days=60")).body;
    assert.deepEqual([d60.days, d60.od, d60[STATS_KV].vsota.odgovori, d60[STATS_KV].vsota.popravki.SS.trdna.zavrnjeno_ok], [60, "2026-10-12", 22, 12]);
    // največ 60; neveljavna vrednost → privzetih 30, nikoli 500
    for (const [q, days] of [["?days=61", 60], ["?days=999", 60], ["?days=123456789", 60], ["?days=0", 30], ["?days=-5", 30], ["?days=abc", 30], ["?days=1.5", 30], ["?days=", 30], ["?days=7&days=9", 30], ["?days[]=7", 30], ["?days[a]=7", 30], ["?days=1e1", 30], ["?days=%207", 30], ["?days=12345678901234567890", 30]]) {
      const x = await get(q);
      assert.equal(x.status, 200, q);
      assert.equal(x.body.days, days, q);
    }
    // od zunaj (ne s strežnikovega računalnika): 403 brez podatkov
    const zunaj = await get("", { "X-Forwarded-For": "203.0.113.5" });
    assert.equal(zunaj.status, 403);
    assert.deepEqual(zunaj.body, { error: "Samo za skrbnika." });
    // pokvarjen JSON v kv: pot odgovori, zapis je naveden kot neberljiv, drugi števec ostane
    kvSet(store.db, STATS_KV, '{"2026-12-10": {');
    const p = await get("?days=7");
    assert.equal(p.status, 200);
    assert.deepEqual(p.body.neberljivo, [STATS_KV]);
    assert.deepEqual(p.body[STATS_KV], { dnevi: {}, vsota: {} });
    assert.deepEqual(p.body[SKIP_KV].vsota, { SS: { "meja-popravek": 2 }, OS: { rok: 1 } });
    kvSet(store.db, SKIP_KV, "[");
    assert.deepEqual((await get()).body.neberljivo, [STATS_KV, SKIP_KV]);
  } finally {
    server.close();
  }
});

test("pot skrbnika z računi: brez prijave 401, starš brez pravic 403, skrbnik dobi pravilne vsote", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: T0 });
  const store = openDb(":memory:");
  const fetchFn = async () => ({ ok: true, status: 200, json: async () => ({ id: "x" }) });
  const server = createApp(store, { accounts: true, scheduler: false, stripeKey: "", resendKey: "re_x", fetchFn, log: { error() {} } }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const pot = `${base}/api/admin/racun-statistika`;
  try {
    kvSet(store.db, STATS_KV, VZOREC);
    const reg = await fetch(`${base}/api/auth/register`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email: "stars@pilot.si", password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12" }) });
    assert.equal(reg.status, 201);
    const cookie = reg.headers.getSetCookie().map((c) => c.split(";")[0]).join("; ");
    assert.equal((await fetch(pot)).status, 401, "brez prijave");
    // Tudi na računalniku s strežnikom starš brez pravic skrbnika števcev ne vidi.
    const stars = await fetch(pot, { headers: { cookie } });
    assert.equal(stars.status, 403);
    assert.deepEqual(await stars.json(), { error: "Samo za skrbnika." });
    store.db.prepare("UPDATE parents SET is_admin = 1 WHERE email = ?").run("stars@pilot.si");
    const ok = await fetch(`${pot}?days=30`, { headers: { cookie } });
    assert.equal(ok.status, 200);
    const body = await ok.json();
    assert.deepEqual(body[STATS_KV].vsota, VSOTA_30);
    assert.deepEqual(body[SKIP_KV], { dnevi: {}, vsota: {} });
    // skrbnik od drugod (ne s strežnikovega računalnika) prav tako
    assert.equal((await fetch(pot, { headers: { cookie, "X-Forwarded-For": "203.0.113.5" } })).status, 200);
  } finally {
    server.close();
  }
});
