// Dnevnik v zvezku (server/zvezek-dnevnik.js, j 5. 12. 2026): prepis z roko napisanega vprašanja (POST …/zvezek/vprasanje)
// in skrita opomba o obliki odgovora v klepetu (zvezek: true). Oboje samo s stikalom EVKLID_ZVEZEK_DNEVNIK=1 in samo za
// račune z odprtim zvezkom; opomba ne pri »Razloži podrobneje«, ne v prikazanem besedilu in ne v predpomnilniku odgovorov.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../server/db.js";
import { createApp } from "../server/app.js";
import { dnevnikOn, opombaZvezka, ZVEZEK_TAG } from "../server/zvezek-dnevnik.js";
import { HIDDEN_TAGS, isHiddenNote } from "../server/skrite-opombe.js";

const YEAR = new Date().getFullYear();
const quiet = { error() {}, warn() {}, info() {}, log() {} };
const A = "jaz@primer.si";
const B = "drugi@primer.si";
const SLIKA = "data:image/png;base64,iVBORw0KGgo=";

async function withServer(env, fn, opts = {}) {
  const prej = Object.fromEntries(Object.keys(env).map((k) => [k, process.env[k]]));
  const nastavi = (e) => {
    for (const [k, v] of Object.entries(e)) if (v === undefined) delete process.env[k];
    else process.env[k] = v;
  };
  nastavi(env);
  const store = openDb(":memory:");
  const seen = [];
  const streamFn = async ({ messages, onText, mode, deep }) => {
    seen.push({ messages, mode, deep });
    const text = '✓ Prav.\n<<META subject=MAT topic="-" error=0 mode=A flag=none>>';
    onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn" };
  };
  const app = createApp(store, { accounts: true, scheduler: false, log: quiet, streamFn, ...opts });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const client = () => {
    const jar = {};
    return async (path, o = {}) => {
      const res = await fetch(base + path, { method: o.method || "GET", redirect: "manual", headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") }, body: o.body ? JSON.stringify(o.body) : undefined });
      for (const c of res.headers.getSetCookie()) {
        const [kv] = c.split(";");
        jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
      }
      const type = res.headers.get("content-type") || "";
      return { status: res.status, body: type.includes("json") ? await res.json() : await res.text() };
    };
  };
  const signup = async (email) => {
    const c = client();
    const r = await c("/api/auth/register", { method: "POST", body: { email, password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12" } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    const u = new URL(r.body.dev_verify_url);
    await c(u.pathname + u.search);
    const s = await c("/api/students", { method: "POST", body: { name: "Ana", birth_year: YEAR - 17, consent: true } });
    assert.equal(s.status, 201, JSON.stringify(s.body));
    return { c, sid: s.body.id };
  };
  try {
    await fn({ signup, store, seen });
  } finally {
    server.close();
    store.db.close();
    nastavi(prej);
  }
}

const zadnjiUcenec = (msgs) => msgs.filter((m) => m.role === "user").at(-1).content.map((b) => b.text || "");

test("stikalo in opomba: privzeto izklopljeno, oznaka je med skritimi opombami", () => {
  assert.equal(dnevnikOn({}), false);
  assert.equal(dnevnikOn({ EVKLID_ZVEZEK_DNEVNIK: "0" }), false);
  assert.equal(dnevnikOn({ EVKLID_ZVEZEK_DNEVNIK: "1" }), true);
  const o = opombaZvezka();
  assert.ok(HIDDEN_TAGS.includes(ZVEZEK_TAG));
  assert.ok(isHiddenNote(o), "učenec opombe ne vidi");
  assert.ok(o.endsWith(`</${ZVEZEK_TAG}>`));
  // oblika za papir: opomba za rob, nato razlaga pod vrstico, brez tabel; vsebinska pravila ostanejo
  assert.match(o, /prva vrstica je kratka opomba za rob/);
  assert.match(o, /brez tabel/);
  assert.match(o, /Vsebinska pravila ostanejo enaka/);
});

test("prepis vprašanja: samo s stikalom in odprtim zvezkom, skozi mejo porabe, neberljivo brez prepisa", async () => {
  const klici = [];
  const zvezekVprasanjeFn = async ({ imageBase64, mediaType }) => {
    klici.push({ imageBase64, mediaType });
    return klici.length === 3 ? { text: null, usage: null, model: "ponaredek" } : { text: "Kako rešim x^2 - 5x + 6 = 0?", usage: { input_tokens: 1200, output_tokens: 20 }, model: "claude-haiku-5-5" };
  };
  // brez stikala pot ne obstaja, tudi za račun z zvezkom
  await withServer(
    { EVKLID_ZVEZEK_EMAILS: A, EVKLID_ZVEZEK_DNEVNIK: undefined },
    async ({ signup }) => {
      const a = await signup(A);
      assert.equal((await a.c(`/api/students/${a.sid}/zvezek/vprasanje`, { method: "POST", body: { image: SLIKA } })).status, 404);
      assert.equal(klici.length, 0);
      const st = (await a.c("/api/account/status")).body;
      assert.equal(st.zvezek, true);
      assert.equal(st.zvezek_dnevnik, false, "brez stikala gumba ni");
    },
    { zvezekVprasanjeFn },
  );
  await withServer(
    { EVKLID_ZVEZEK_EMAILS: A, EVKLID_ZVEZEK_DNEVNIK: "1" },
    async ({ signup, store }) => {
      const a = await signup(A);
      assert.equal((await a.c("/api/account/status")).body.zvezek_dnevnik, true, "gumb »Vprašaj Evklida« za račun z zvezkom");
      const pot = `/api/students/${a.sid}/zvezek/vprasanje`;
      assert.equal((await a.c(pot, { method: "POST", body: { image: "ni slika" } })).status, 400);
      let r = await a.c(pot, { method: "POST", body: { image: SLIKA } });
      assert.equal(r.status, 200, JSON.stringify(r.body));
      assert.deepEqual(r.body, { prepis: "Kako rešim x^2 - 5x + 6 = 0?" });
      assert.equal(klici[0].mediaType, "image/png");
      assert.equal(store.db.prepare("SELECT COUNT(*) n FROM usage WHERE kind = 'zvezek-vprasanje'").get().n, 1, "strošek zapisan");
      // slika večja od privzete meje telesa (100 kb): pot ima večjo mejo kot namig (sicer 413)
      r = await a.c(pot, { method: "POST", body: { image: "data:image/png;base64," + "A".repeat(300_000) } });
      assert.equal(r.status, 200, JSON.stringify(r.body));
      r = await a.c(pot, { method: "POST", body: { image: SLIKA } });
      assert.deepEqual(r.body, { prepis: null, code: "neberljivo" });
      // račun brez zvezka: pot ne obstaja
      const b = await signup(B);
      assert.equal((await b.c("/api/account/status")).body.zvezek_dnevnik, false, "račun brez zvezka");
      assert.equal((await b.c(`/api/students/${b.sid}/zvezek/vprasanje`, { method: "POST", body: { image: SLIKA } })).status, 404);
    },
    { zvezekVprasanjeFn },
  );
});

async function poslji(u, besedilo, telo = {}) {
  const conv = await u.c(`/api/students/${u.sid}/conversations`, { method: "POST", body: {} });
  assert.equal(conv.status, 201, JSON.stringify(conv.body));
  const r = await u.c(`/api/conversations/${conv.body.id}/messages`, { method: "POST", body: { text: besedilo, ...telo } });
  assert.equal(r.status, 200, typeof r.body === "string" ? r.body.slice(0, 300) : JSON.stringify(r.body));
  return conv.body.id;
}

test("klepet: opomba zadnja pred besedilom, ni v prikazanem besedilu, model in način enaka; ne brez stikala, ne tujemu računu", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A, EVKLID_ZVEZEK_DNEVNIK: "1" }, async ({ signup, seen, store }) => {
    const a = await signup(A);
    const vpr = "Kako rešim x^2 - 5x + 6 = 0?";
    const cid = await poslji(a, vpr, { zvezek: true });
    const bloki = zadnjiUcenec(seen[0].messages);
    assert.equal(bloki.at(-1), vpr, "učenčevo besedilo ostane zadnje");
    assert.ok(bloki.at(-2).startsWith(`<${ZVEZEK_TAG}>`), "opomba tik pred njim");
    assert.ok(store.listMessages(cid).some((m) => JSON.stringify(m.api_content).includes(ZVEZEK_TAG)), "shranjena za API");
    const pogovor = await a.c(`/api/conversations/${cid}`);
    assert.ok(pogovor.body.messages.every((m) => !String(m.text).includes(ZVEZEK_TAG) && !String(m.text).includes("karo papir")), "učenec opombe ne vidi");
    // isto vprašanje brez zvezka: brez opombe, isti način in model (opomba ne spremeni izbire modela)
    await poslji(a, "Kako rešim x^2 - 7x + 12 = 0?");
    assert.ok(!zadnjiUcenec(seen[1].messages).some((b) => b.startsWith(`<${ZVEZEK_TAG}>`)));
    assert.equal(seen[1].mode, seen[0].mode);
    assert.equal(seen[1].deep, seen[0].deep);
    // drug račun brez zvezka: zastavica ne velja
    const b = await signup(B);
    await poslji(b, "Kako rešim x^2 - 9x + 20 = 0?", { zvezek: true });
    assert.ok(!zadnjiUcenec(seen[2].messages).some((x) => x.startsWith(`<${ZVEZEK_TAG}>`)));
    // samo prava vrednost true
    await poslji(a, "Kako rešim x^2 - 3x + 2 = 0?", { zvezek: "true" });
    assert.ok(!zadnjiUcenec(seen[3].messages).some((x) => x.startsWith(`<${ZVEZEK_TAG}>`)));
  });
  await withServer({ EVKLID_ZVEZEK_EMAILS: A, EVKLID_ZVEZEK_DNEVNIK: undefined }, async ({ signup, seen }) => {
    const a = await signup(A);
    await poslji(a, "Kaj je diskriminanta?", { zvezek: true });
    assert.ok(!zadnjiUcenec(seen[0].messages).some((x) => x.startsWith(`<${ZVEZEK_TAG}>`)), "brez stikala ni opombe");
  });
});

test("klepet: »Razloži podrobneje« (deep) ostane brez opombe zvezka", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A, EVKLID_ZVEZEK_DNEVNIK: "1" }, async ({ signup, seen }) => {
    const a = await signup(A);
    const cid = await poslji(a, "Kako rešim x^2 - 4 = 0?", { zvezek: true });
    const r = await a.c(`/api/conversations/${cid}/messages`, { method: "POST", body: { text: "Razloži podrobneje", deep: true, zvezek: true } });
    assert.equal(r.status, 200);
    const zadnji = seen.at(-1);
    assert.ok(!zadnjiUcenec(zadnji.messages).some((x) => x.startsWith(`<${ZVEZEK_TAG}>`)));
  });
});

test("predpomnilnik odgovorov: sporočilo z opombo zvezka se ne shrani za druge", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A, EVKLID_ZVEZEK_DNEVNIK: "1" }, async ({ signup, store }) => {
    const a = await signup(A);
    const pred = store.db.prepare("SELECT COUNT(*) n FROM answer_cache").get().n;
    await poslji(a, "Koliko je 2 + 2?", { zvezek: true });
    assert.equal(store.db.prepare("SELECT COUNT(*) n FROM answer_cache").get().n, pred);
    // kontrola: isto brez zvezka se shrani (sicer test ničesar ne preverja)
    await poslji(a, "Koliko je 3 + 3?");
    assert.equal(store.db.prepare("SELECT COUNT(*) n FROM answer_cache").get().n, pred + 1);
  });
});

test("done: oznaka odgovora (zavrnitev, fotografija …) gre odjemalcu, navaden odgovor je nima", async () => {
  const z = (flag) => async ({ onText }) => {
    const text = `Besedilo.\n<<META subject=MAT topic="-" error=0 mode=A flag=${flag}>>`;
    onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn" };
  };
  for (const [flag, pricakovano] of [["none", undefined], ["unsafe", "unsafe"]])
    await withServer(
      { EVKLID_ZVEZEK_EMAILS: A, EVKLID_ZVEZEK_DNEVNIK: "1" },
      async ({ signup }) => {
        const a = await signup(A);
        const conv = await a.c(`/api/students/${a.sid}/conversations`, { method: "POST", body: {} });
        const r = await a.c(`/api/conversations/${conv.body.id}/messages`, { method: "POST", body: { text: `Vprašanje ${flag}`, zvezek: true } });
        const done = JSON.parse(/event: done\ndata: (.*)/.exec(r.body)[1]);
        assert.equal(done.flag, pricakovano, flag);
      },
      { streamFn: z(flag) },
    );
});
