// Konec pilota 31. 1. 2027 (j 1. 12. 2026): varovalo neskladja med render.yaml in kodo, robovi zadnjega dne in prehoda
// leta, brisanje kod vabil pred koncem in po njem ter polje »pilot« v /healthz/stanje (pravilo Straže je v
// test/skripte/straza.test.js). Čas je vbrizgan (parametra now in env, t.mock.timers kot v test/accounts/accounts.test.js): nič ni
// odvisno od današnjega datuma.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import { createZdravje } from "../../server/jedro/zdravje.js";
import { isPilotParent, pilotEndMs, pilotLastDay, pilotDaysLeft, PILOT_DO_DEFAULT } from "../../server/accounts/pilot-meja.js";
import { inviteHash } from "../../server/accounts/vabila-kode.js";
import { guaranteeUsd, subscriptionCeiling, detailedShare, explanationsFor } from "../../server/accounts/plans.js";

const DAY = 86400000;
const at = (iso) => Date.parse(iso);
const TIHO = { error() {}, info() {}, warn() {} };
// Odločitev j (1. 12. 2026): zadnji dan pilota je 31. 1. 2027. Podaljšanje je dovoljeno; zgodnejši datum bi člane
// prej vrnil na običajni paket in kode vabil nepovratno izbrisal.
const ODLOCENO = "2027-01-31";
const CODE = "gim-ana-7q2k";
const OTHER = "gim-miha-x9p4";

// ---------- varovalo: render.yaml ne sme zaostati za kodo ----------

const jeDan = (d) => /^\d{4}-\d{2}-\d{2}$/.test(d) && Number.isFinite(Date.parse(`${d}T00:00:00Z`)) && new Date(`${d}T00:00:00Z`).toISOString().slice(0, 10) === d;
const VRSTICI = /^[ \t]*- key: EVKLID_PILOT_DO[ \t]*\r?\n[ \t]*value:[ \t]*(.*)$/gm;
// Vrednost EVKLID_PILOT_DO iz besedila render.yaml (vrstica »value:« takoj za ključem, z narekovaji ali brez); null,
// če ključa ni natanko enkrat ali nima vrednosti (npr. sync: false).
function pilotDoIzRenderYaml(yaml) {
  const m = [...yaml.matchAll(VRSTICI)];
  return m.length === 1 ? m[0][1].replace(/\s+#.*$/, "").trim().replace(/^(["'])(.*)\1$/, "$2") : null;
}
// Napake nastavitve (prazno = v redu). Datum, ki ga pilotLastDay ne sprejme, bi strežnik tiho zamenjal s privzetim;
// datum pred privzetim pomeni, da je nekdo podaljšal pilot v kodi, v render.yaml pa ne (velja render.yaml).
function napakeNastavitve(yaml, now) {
  const raw = pilotDoIzRenderYaml(yaml);
  if (raw === null) return ["render.yaml nima natanko enega ključa EVKLID_PILOT_DO z vrednostjo (value)"];
  if (pilotLastDay({ EVKLID_PILOT_DO: raw }, now) !== raw) return [`EVKLID_PILOT_DO="${raw}" v render.yaml ni veljaven datum (LLLL-MM-DD, obstoječ dan, največ eno leto naprej): strežnik bi uporabil ${PILOT_DO_DEFAULT}`];
  if (raw < PILOT_DO_DEFAULT) return [`EVKLID_PILOT_DO="${raw}" v render.yaml je pred PILOT_DO_DEFAULT (${PILOT_DO_DEFAULT}): pilot bi se na strežniku končal prej, kot pravi koda`];
  return [];
}

test("varovalo: EVKLID_PILOT_DO v render.yaml je veljaven datum in ni pred privzetim (PILOT_DO_DEFAULT)", (t) => {
  t.mock.method(console, "warn", () => {}); // pilotLastDay ob neveljavnem datumu zapiše opozorilo v dnevnik
  const yaml = fs.readFileSync(new URL("../../render.yaml", import.meta.url), "utf8");
  assert.ok(jeDan(PILOT_DO_DEFAULT), `PILOT_DO_DEFAULT="${PILOT_DO_DEFAULT}" ni obstoječ dan`);
  assert.ok(PILOT_DO_DEFAULT >= ODLOCENO, `PILOT_DO_DEFAULT (${PILOT_DO_DEFAULT}) je pred ${ODLOCENO}, ki ga je določil j (1. 12. 2026)`);
  // Tu namenoma današnji čas: pilotLastDay zavrne datum, ki je ob zagonu strežnika več kot eno leto naprej. Pogoj se
  // s časom samo sprošča, zato test, ki je danes zelen, zaradi datuma ne postane rdeč.
  assert.deepEqual(napakeNastavitve(yaml, Date.now()), []);

  // Varovalo samo (na spremenjenem besedilu iste datoteke, čas vbrizgan): pade ob starem datumu, neobstoječem dnevu,
  // napačnem zapisu, tipkarski napaki v letu in ko ključa ali vrednosti ni.
  const now = at(`${PILOT_DO_DEFAULT}T00:00:00Z`) - 30 * DAY;
  const z = (vrednost) => yaml.replace(VRSTICI, (vse, stara) => vse.slice(0, vse.length - stara.length) + vrednost);
  const dan = (d) => new Date(at(`${PILOT_DO_DEFAULT}T00:00:00Z`) + d * DAY).toISOString().slice(0, 10);
  assert.equal(pilotDoIzRenderYaml(z(`'${dan(1)}'   # opomba`)), dan(1));
  for (const dobro of [`"${PILOT_DO_DEFAULT}"`, `"${dan(1)}"`, dan(90)]) assert.deepEqual(napakeNastavitve(z(dobro), now), [], dobro);
  for (const prej of ['"2026-12-15"', `"${dan(-1)}"`]) assert.match(napakeNastavitve(z(prej), now).join(), /je pred PILOT_DO_DEFAULT/, prej);
  for (const slabo of ['"2027-02-30"', '"31. 1. 2027"', '""', `"${Number(PILOT_DO_DEFAULT.slice(0, 4)) + 45}-01-31"`]) assert.match(napakeNastavitve(z(slabo), now).join(), /ni veljaven datum/, slabo);
  assert.match(napakeNastavitve(yaml.replace("- key: EVKLID_PILOT_DO", "- key: EVKLID_PILOT_D0"), now).join(), /nima natanko enega/);
  assert.match(napakeNastavitve(yaml.replace(VRSTICI, (vse) => vse.replace(/value:.*$/, "sync: false")), now).join(), /nima natanko enega/);
});

// ---------- robovi: zadnji dan in prehod leta (čisti funkciji, čas vbrizgan) ----------

const ENV = { EVKLID_PILOT_DO: "2027-01-31", EVKLID_PILOT_EMAILS: "seznam@primer.si", EVKLID_VABILA: CODE };
const POTRJEN = "2026-12-10 10:00:00";
// Član po e-naslovu s seznama in član po porabljeni kodi vabila (zgoščena koda s trenutno skrivnostjo procesa).
const clani = () => [
  { email: "Seznam@primer.si", email_verified_at: POTRJEN },
  { email: "koda@primer.si", email_verified_at: POTRJEN, pilot_invite_at: POTRJEN, pilot_at: POTRJEN, pilot_invite_hash: inviteHash(CODE) },
];

test("zadnji dan 31. 1. 2027: ob 23:59:59 po slovenskem času še član, 1. 2. ob 00:00 ne več", () => {
  assert.equal(new Date(pilotEndMs(ENV, at("2026-12-10T12:00:00Z"))).toISOString(), "2027-01-31T23:00:00.000Z", "1. 2. 2027 ob 00:00 po slovenskem času (CET)");
  for (const p of clani()) {
    assert.equal(isPilotParent(p, at("2027-01-31T22:59:59Z"), ENV), true, `${p.email} 31. 1. ob 23:59:59`);
    assert.equal(isPilotParent(p, at("2027-01-31T22:59:59.999Z"), ENV), true, `${p.email} zadnja milisekunda`);
    assert.equal(isPilotParent(p, at("2027-01-31T23:00:00Z"), ENV), false, `${p.email} 1. 2. ob 00:00`);
    assert.equal(isPilotParent(p, at("2027-02-01T12:00:00Z"), ENV), false, `${p.email} 1. 2. opoldne`);
  }
  assert.equal(pilotDaysLeft(ENV, at("2027-01-30T22:59:59Z")), 1, "30. 1. ob 23:59:59: še en dan");
  assert.equal(pilotDaysLeft(ENV, at("2027-01-30T23:00:00Z")), 0, "zadnji dan od polnoči");
  assert.equal(pilotDaysLeft(ENV, at("2027-01-31T22:59:59Z")), 0, "zadnji dan do polnoči");
  assert.equal(pilotDaysLeft(ENV, at("2027-01-31T23:00:00Z")), -1, "po koncu negativno");
  assert.equal(pilotDaysLeft(ENV, at("2027-02-10T12:00:00Z")), -10);
});

test("prehod leta 31. 12. 2026 → 1. 1. 2027: član ostane član, zadnji dan in štetje dni se ne spremenita", () => {
  for (const [iso, dni] of [["2026-12-31T22:59:59Z", 31], ["2026-12-31T23:00:00Z", 30], ["2027-01-01T00:00:00Z", 30], ["2027-01-01T12:00:00Z", 30]]) {
    for (const p of clani()) assert.equal(isPilotParent(p, at(iso), ENV), true, `${p.email} ${iso}`);
    assert.equal(pilotLastDay(ENV, at(iso)), "2027-01-31", iso);
    assert.equal(pilotDaysLeft(ENV, at(iso)), dni, iso);
  }
});

test("dnevi do konca so koledarski po slovenskem času: prehod na zimski ali poletni čas jih ne zamakne", () => {
  // 25. 10. 2026 ima 25 ur (ob 3:00 nazaj na 2:00): (konec − zdaj) / 24 h bi bil ta dan za 1 prevelik.
  const zima = { EVKLID_PILOT_DO: "2026-10-31" };
  for (const [iso, dni] of [["2026-10-24T21:59:59Z", 7], ["2026-10-24T22:00:00Z", 6], ["2026-10-25T00:30:00Z", 6], ["2026-10-25T01:30:00Z", 6], ["2026-10-25T22:59:59Z", 6], ["2026-10-25T23:00:00Z", 5], ["2026-10-31T22:59:59Z", 0], ["2026-10-31T23:00:00Z", -1]])
    assert.equal(pilotDaysLeft(zima, at(iso)), dni, iso);
  // 28. 3. 2027 ima 23 ur (ob 2:00 naprej na 3:00).
  const poletje = { EVKLID_PILOT_DO: "2027-04-03" };
  for (const [iso, dni] of [["2027-03-27T22:59:59Z", 7], ["2027-03-27T23:00:00Z", 6], ["2027-03-28T21:59:59Z", 6], ["2027-03-28T22:00:00Z", 5], ["2027-04-03T21:59:59Z", 0], ["2027-04-03T22:00:00Z", -1]])
    assert.equal(pilotDaysLeft(poletje, at(iso)), dni, iso);
});

// ---------- strežnik pod vbrizganim časom ----------

const expl = (l) => explanationsFor(detailedShare(subscriptionCeiling(guaranteeUsd(l))));
async function ask(call, kidId) {
  const conv = (await call(`/api/students/${kidId}/conversations`, { method: "POST" })).body;
  return (await call(`/api/conversations/${conv.id}/messages`, { method: "POST", body: { text: "v" } })).status;
}
const zaklepi = (store) => store.db.prepare("SELECT key, value FROM kv WHERE key LIKE 'pilot\\_stopnja\\_%' ESCAPE '\\' ORDER BY key").all().map((r) => [r.key, JSON.parse(r.value).level]);
// Ponoven zagon strežnika na isti bazi: ob zagonu teče purgePilotKv (kot potem vsakih 30 min).
const zagon = (store) => createApp(store, { accounts: true, scheduler: false, resendKey: "re_x", log: TIHO });
// Pomočnik za strežnik z računi se naloži šele pod vbrizganim časom: letnico rojstva profila izračuna ob nalaganju
// (new Date().getFullYear()), zato bi bila sicer odvisna od leta, v katerem test teče.
const pomoc = () => import("../pomocniki/racuni-pomoc.js");

test("prehod leta na strežniku: član ostane član, mesečna meja in zaklep stopnje se zamenjata kot ob vsakem prehodu meseca", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: at("2026-12-31T12:00:00Z") });
  const { withAccounts } = await pomoc();
  await withAccounts({ EVKLID_PILOT_EMAILS: "meja@x.si", EVKLID_VABILA: "", EVKLID_PILOT_DO: "2027-01-31" }, async ({ call, store, kid }) => {
    const pid = store.db.prepare("SELECT parent_id FROM students WHERE id = ?").get(kid.id).parent_id;
    const pilot = async () => (await call("/api/account")).body.pilot;
    const poraba = async () => (await call(`/api/students/${kid.id}/usage`)).body;
    // 31. 12. 2026: prva poraba AI zaklene OŠ za december; menjava na FAKS meje ne dvigne; poraba nad mejo ustavi.
    assert.equal((await pilot())?.last_day, "2027-01-31");
    assert.equal(await ask(call, kid.id), 200);
    assert.deepEqual(zaklepi(store), [[`pilot_stopnja_p${pid}_2026-12`, "OS"]]);
    assert.equal((await call(`/api/students/${kid.id}`, { method: "PUT", body: { settings: { educational_track: "UNIVERZA" } } })).status, 200);
    assert.equal((await poraba()).explanations_month, expl("OS"), "decembra ostane zaklenjena OŠ");
    store.db.prepare("INSERT INTO usage (student_id, model, kind, cost_usd, parent_id) VALUES (?, 'claude-haiku-5-5', 'chat', 500, ?)").run(kid.id, pid);
    assert.equal(await ask(call, kid.id), 429, "decembrska meja je porabljena");

    // 1. 1. 2027. Porabo meseca strežnik šteje po uri baze (SQLite date('now','start of month'), server/poraba/usage.js),
    // ki je test ne more vbrizgati; prehod meseca na tej strani zato ponazori premik decembrske porabe pred začetek
    // meseca po uri baze. Ključ zaklepa, članstvo in zadnji dan gredo po vbrizganem času.
    t.mock.timers.setTime(at("2027-01-01T12:00:00Z"));
    store.db.prepare("UPDATE usage SET created_at = datetime('now','start of month','-1 second')").run();
    const p = await pilot();
    assert.deepEqual([p?.kind, p?.last_day], ["pilot", "2027-01-31"], "član ostane član");
    const m = await poraba();
    assert.equal(m.guaranteed, true, JSON.stringify(m));
    assert.equal(m.explanations_month, expl("FAKS"), "januarja decembrski zaklep ne velja več: nova stopnja");
    assert.equal(await ask(call, kid.id), 200, "nova mesečna meja");
    assert.deepEqual(zaklepi(store), [[`pilot_stopnja_p${pid}_2026-12`, "OS"], [`pilot_stopnja_p${pid}_2027-01`, "FAKS"]], "prva poraba v januarju zaklene za januar");
    // Ob zagonu (in na 30 min) decembrski zapis odpade, januarski ostane.
    zagon(store);
    assert.deepEqual(zaklepi(store), [[`pilot_stopnja_p${pid}_2027-01`, "FAKS"]]);
    assert.equal((await pilot())?.kind, "pilot");
  });
});

test("konec pilota na strežniku: pred koncem kode vabil ostanejo, po koncu se izbrišejo; /healthz/stanje → pilot brez osebnih podatkov", async (t) => {
  t.mock.timers.enable({ apis: ["Date"], now: at("2027-01-17T12:00:00Z") });
  const { withAccounts } = await pomoc();
  await withAccounts({ EVKLID_PILOT_EMAILS: "", EVKLID_VABILA: `${CODE} ${OTHER}`, EVKLID_PILOT_DO: "2027-01-31" }, async ({ call, store, calls, base }) => {
    const stanjePilota = async () => (await (await fetch(`${base}/healthz/stanje`)).json()).pilot;
    const registriraj = async (email, invite) => {
      const r = await call("/api/auth/register", { method: "POST", body: { email, password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12", invite } });
      assert.deepEqual([r.status, r.body.invite], [201, "pending"], JSON.stringify(r.body));
    };
    const potrdi = async (email) => assert.equal((await call(/\/api\/auth\/verify\?token=[\w-]+/.exec(calls.filter((c) => c.host === "api.resend.com" && c.body.to[0] === email).at(-1).body.text)[0])).status, 302);
    const stolpca = (email) => store.db.prepare("SELECT pilot_invite_hash AS koda, pilot_invite_at AS ob FROM parents WHERE email = ?").get(email);
    const porabljene = () => store.db.prepare("SELECT COUNT(*) AS n FROM pilot_vabila").get().n;
    const pilotniZapisi = () => store.db.prepare("SELECT key FROM kv WHERE key LIKE 'pilot\\_%' ESCAPE '\\' ORDER BY key").all().map((r) => r.key);

    // 17. 1. 2027 (14 dni prej): v pilotu še ni nikogar (račun meja@x.si ni na seznamu in nima kode).
    assert.deepEqual(await stanjePilota(), { do: "2027-01-31", dniDoKonca: 14, clani: false });
    await registriraj("caka@x.si", OTHER); // koda čaka na potrditev e-naslova, ki je ne bo
    await registriraj("koda@x.si", CODE);
    assert.equal((await stanjePilota()).clani, false, "nepotrjen račun s kodo ni član");
    await potrdi("koda@x.si");
    assert.deepEqual(await stanjePilota(), { do: "2027-01-31", dniDoKonca: 14, clani: true }, "samo da/ne: brez števila članov in naslovov");
    assert.equal((await call("/api/account")).body.pilot?.kind, "pilot");
    assert.equal(porabljene(), 1);
    for (const k of ["pilot_stopnja_p99_2026-12", "pilot_stopnja_p99_2027-01", "pilot_prej_x_2027-01"]) store.db.prepare("INSERT INTO kv (key, value) VALUES (?, '1')").run(k);

    // Član po e-naslovu (vbrizgana env in now): potrjen naslov s seznama da, nepotrjen ali brez računa ne; po koncu nihče.
    const zdravje = (env, iso) => createZdravje(store.db, { env: { EVKLID_PILOT_DO: "2027-01-31", ...env }, now: () => new Date(iso), log: TIHO, scheduler: false }).pilot();
    assert.deepEqual(zdravje({ EVKLID_PILOT_EMAILS: "tujec@x.si; MEJA@x.si" }, "2027-01-24T12:00:00Z"), { do: "2027-01-31", dniDoKonca: 7, clani: true });
    assert.deepEqual(zdravje({ EVKLID_PILOT_EMAILS: "tujec@x.si, caka@x.si" }, "2027-01-24T12:00:00Z"), { do: "2027-01-31", dniDoKonca: 7, clani: false });
    assert.deepEqual(zdravje({ EVKLID_VABILA: CODE }, "2027-01-31T22:59:59Z"), { do: "2027-01-31", dniDoKonca: 0, clani: true });
    assert.deepEqual(zdravje({ EVKLID_VABILA: OTHER }, "2027-01-31T22:59:59Z"), { do: "2027-01-31", dniDoKonca: 0, clani: false }, "umaknjena koda ni več članstvo");
    assert.deepEqual(zdravje({ EVKLID_VABILA: CODE, EVKLID_PILOT_EMAILS: "meja@x.si" }, "2027-01-31T23:00:00Z"), { do: "2027-01-31", dniDoKonca: -1, clani: false });

    // 31. 1. 2027 ob 23:59:59 po slovenskem času: zagon ne izbriše ničesar od kod; zapisi preteklega meseca gredo.
    t.mock.timers.setTime(at("2027-01-31T22:59:59Z"));
    zagon(store);
    assert.equal(porabljene(), 1, "porabljena koda ostane");
    assert.ok(stolpca("koda@x.si").koda && stolpca("koda@x.si").ob, "koda člana ostane na računu");
    assert.ok(stolpca("caka@x.si").koda, "čakajoča koda ostane");
    assert.deepEqual(pilotniZapisi(), ["pilot_prej_x_2027-01", "pilot_stopnja_p99_2027-01"]);
    assert.deepEqual(await stanjePilota(), { do: "2027-01-31", dniDoKonca: 0, clani: true });
    assert.equal((await call("/api/account")).body.pilot?.kind, "pilot", "zadnjo sekundo še član");

    // 1. 2. 2027 ob 00:00: članstva ni več (še pred brisanjem); zagon nato kode nepovratno izbriše.
    t.mock.timers.setTime(at("2027-01-31T23:00:00Z"));
    assert.deepEqual(await stanjePilota(), { do: "2027-01-31", dniDoKonca: -1, clani: false });
    assert.equal((await call("/api/account")).body.pilot, null, "po koncu običajni paket");
    assert.equal(porabljene(), 1, "do zagona ali opravila na 30 min je koda še v bazi");
    zagon(store);
    assert.equal(porabljene(), 0, "porabljene kode izbrisane");
    for (const e of ["koda@x.si", "caka@x.si"]) assert.deepEqual({ ...stolpca(e) }, { koda: null, ob: null }, e);
    assert.deepEqual(pilotniZapisi(), [], "po koncu pilota gredo vsi zapisi pilota");
    assert.equal((await stanjePilota()).clani, false);
  });
});

test("/healthz/stanje → pilot: brez računov članov ni; druga napaka branja gre v dnevnik in stanja ne podre", () => {
  const opozorila = [];
  const log = { ...TIHO, warn: (m) => opozorila.push(String(m)) };
  const nastavitve = { env: { EVKLID_PILOT_DO: "2027-01-31", EVKLID_PILOT_EMAILS: "ana@x.si" }, now: () => new Date("2027-01-24T12:00:00Z"), log, scheduler: false };
  // Strežnik brez računov (EVKLID_ACCOUNTS ni vklopljen): tabele parents ni, to ni napaka.
  assert.deepEqual(createZdravje(openDb(":memory:").db, nastavitve).pilot(), { do: "2027-01-31", dniDoKonca: 7, clani: false });
  assert.deepEqual(opozorila, []);
  const pokvarjena = { prepare() { throw new Error("database is locked"); } };
  assert.deepEqual(createZdravje(pokvarjena, nastavitve).pilot(), { do: "2027-01-31", dniDoKonca: 7, clani: false });
  assert.equal(opozorila.length, 1, JSON.stringify(opozorila));
  assert.match(opozorila[0], /članov pilota ni mogoče prebrati \(database is locked\)/);
});

test("/healthz/stanje → pilot.do je zadnji dan, ki ga strežnik res upošteva: neveljaven ali prazen EVKLID_PILOT_DO pokaže privzeti datum", (t) => {
  t.mock.method(console, "warn", () => {}); // pilotLastDay ob neveljavnem datumu zapiše opozorilo v dnevnik
  // Po podaljšanju se preverja prav to polje (docs/objava/spremljanje.md »Podaljšanje«): surova vrednost iz okolja bi ob
  // tipkarski napaki pokazala datum, ki ga strežnik ne upošteva.
  const privzeti = at(`${PILOT_DO_DEFAULT}T12:00:00Z`);
  const dan = (d) => new Date(privzeti + d * DAY).toISOString().slice(0, 10);
  const pilot = (EVKLID_PILOT_DO) => createZdravje(openDb(":memory:").db, { env: { EVKLID_PILOT_DO }, now: () => new Date(privzeti - 7 * DAY), log: TIHO, scheduler: false }).pilot();
  const cezLeto = `${Number(PILOT_DO_DEFAULT.slice(0, 4)) + 2}-01-31`;
  for (const slabo of ["2026-11-31", "2027-02-30", "31. 1. 2027", "2027-1-31", cezLeto, "", "   ", undefined])
    assert.deepEqual(pilot(slabo), { do: PILOT_DO_DEFAULT, dniDoKonca: 7, clani: false }, `EVKLID_PILOT_DO=${JSON.stringify(slabo)}`);
  // Veljaven datum (tudi drugačen od privzetega) se pokaže in dnevi se štejejo do njega.
  assert.deepEqual(pilot(dan(10)), { do: dan(10), dniDoKonca: 17, clani: false });
  assert.deepEqual(pilot(dan(-3)), { do: dan(-3), dniDoKonca: 4, clani: false });
  assert.deepEqual(pilot(` ${dan(10)} `), { do: dan(10), dniDoKonca: 17, clani: false }, "presledki okoli datuma");
});
