// Tabla iz kosov (korak 9, PR 1: strežnik; server/zvezek-kosi.js): ključ kosa, pretvorba brez izgube z različico,
// zapis kosov v eni transakciji (409 samo z zastarelimi kosi), prva točka v kosu, 413 za kos in kvoto, obseg kot unija,
// zapis cele strani 400, kopija in izbris, šifrirano v bazi, izvoz, neberljiv kos (423),
// tuja stran (404), indeks za CASCADE, meja KOS_MAX. PR 2 (server/zvezek-kosi-razlicice.js): različice s kazalci na kose,
// arhiv namesto prepisa, predogled, vrnitev (tudi različice pred kosi), redčenje, 30 dni, ⅓ prostora, 413 ob vrnitvi.
import test from "node:test";
import assert from "node:assert/strict";
import crypto from "node:crypto";
import { openDb } from "../server/db.js";
import { createApp } from "../server/app.js";
import { encryptionStats } from "../server/varnost/crypto-polje.js";
import { razdeliNaKose, okvirKosa, KOS_MAX } from "../server/zvezek-kosi.js";
import { OB_MAX as OB_MAX_STREZNIK } from "../server/zvezek.js";
import { KOS, OB_MAX, PF, PF_KOSI, kljucKosa } from "../public/zvezek/poteza.js";
import SL from "../public/zvezek/sl.js";

const YEAR = new Date().getFullYear();
const quiet = { error() {}, warn() {}, info() {}, log() {} };
const A = "jaz@primer.si";

async function withServer(env, fn) {
  const prej = Object.fromEntries(Object.keys(env).map((k) => [k, process.env[k]]));
  const nastavi = (e) => {
    for (const [k, v] of Object.entries(e)) if (v === undefined) delete process.env[k];
    else process.env[k] = v;
  };
  nastavi(env);
  const store = openDb(":memory:");
  const app = createApp(store, { accounts: true, scheduler: false, log: quiet });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const klient = () => {
    const jar = {};
    return async (path, o = {}) => {
      const res = await fetch(base + path, { method: o.method || "GET", redirect: "manual", headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") }, body: o.body ? JSON.stringify(o.body) : undefined });
      for (const x of res.headers.getSetCookie()) {
        const [kv] = x.split(";");
        jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
      }
      const type = res.headers.get("content-type") || "";
      return { status: res.status, body: type.includes("json") ? await res.json() : await res.text() };
    };
  };
  // nov račun s profilom: { c, sid }
  const prijava = async (email) => {
    const c = klient();
    const r = await c("/api/auth/register", { method: "POST", body: { email, password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12" } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    const u = new URL(r.body.dev_verify_url);
    await c(u.pathname + u.search);
    const s = await c("/api/students", { method: "POST", body: { name: "Ana", birth_year: YEAR - 17, consent: true } });
    assert.equal(s.status, 201, JSON.stringify(s.body));
    return { c, sid: s.body.id };
  };
  try {
    const { c, sid } = await prijava(A);
    const pot = `/api/students/${sid}/zvezek`;
    // nova neskončna tabla (v enem zapisu, kot doslej)
    const tabla = async (naslov = "Tabla") => {
      const z = (await c(pot, { method: "POST", body: { naslov, format: "neskoncna" } })).body.zvezek;
      const st = (await c(`${pot}/${z.id}`)).body.strani[0];
      return { z, st, sp: `${pot}/${z.id}/strani/${st.id}` };
    };
    await fn({ c, db: store.db, sid, pot, tabla, prijava });
  } finally {
    server.close();
    store.db.close();
    nastavi(prej);
  }
}

const poteza = (x = 40, y = 40, o = {}) => ({ o: "pero", b: "modra", d: 0, t: [x * 4, y * 4, 50, 8, 0, 0, 8, 4, 2], ...o });
const kos = (kx, ky, razlicica, poteze, predmeti = []) => ({ kx, ky, razlicica, vsebina: poteze === null ? null : { v: 1, poteze, predmeti } });
const zapisi = (c, sp, telo) => c(`${sp}/kosi`, { method: "PUT", body: { pf: PF_KOSI, ...telo } });
const OB = [-1600, -800, 4000, 2400];

test("ključ kosa, razdelitev in okvir črnila", () => {
  assert.equal(KOS, 1200);
  assert.equal(PF, 3, "zapis cele strani ostane pf 3");
  assert.equal(PF_KOSI, 4);
  assert.deepEqual(kljucKosa(0, 0), [0, 0]);
  assert.deepEqual(kljucKosa(1199.9, 1200), [0, 1]);
  assert.deepEqual(kljucKosa(-0.1, -1200), [-1, -1]);
  assert.ok(Object.is(kljucKosa(-0, 0)[0], 0), "brez -0");
  const poteze = [poteza(10, 10), poteza(1300, 10), poteza(20, 20), poteza(-5, 2399)];
  const predmeti = [{ vrsta: "racun", id: "r1", x: 1250, y: 5, v: 20, vnos: "1+1", c: 0 }];
  const k = razdeliNaKose({ poteze, predmeti });
  assert.deepEqual([...k.keys()].sort(), ["-1,1", "0,0", "1,0"]);
  assert.deepEqual(k.get("0,0").poteze, [poteze[0], poteze[2]], "vrstni red v kosu ostane");
  assert.deepEqual(k.get("1,0").predmeti, predmeti);
  assert.deepEqual(okvirKosa({ poteze: [poteza(10, 10)] }), [10, 10, 14, 11]);
  assert.deepEqual(okvirKosa({ predmeti: [{ x: 5.5, y: 6, w: 100, h: 50 }] }), [5, 6, 106, 56]);
  assert.equal(okvirKosa({}), null);
  // lega predmeta se zaokroži na desetinko kot na strežniku (z1): 1199,96 → 1200 je že kos 1, -0,04 → 0 kos 0
  assert.deepEqual(kljucKosa(1199.96, -0.04), [1, 0]);
  assert.deepEqual(kljucKosa(1199.94, -0.06), [0, -1]);
  assert.deepEqual(kljucKosa(1199.75, 0), [0, 0], "prva točka poteze (četrtine) ostane v kosu");
});

test("KOS_MAX pokrije največji obseg (±OB_MAX) z robom 100 točk", () => {
  assert.equal(OB_MAX, OB_MAX_STREZNIK);
  for (const v of [-(OB_MAX + 100), OB_MAX + 100])
    for (const k of kljucKosa(v, v)) assert.ok(Math.abs(k) <= KOS_MAX, `${v} → kos ${k}, KOS_MAX ${KOS_MAX}`);
  // in ni večji, kot je treba (meja branja in zapisa)
  assert.equal(KOS_MAX, Math.max(Math.abs(Math.floor(-(OB_MAX + 100) / KOS)), Math.floor((OB_MAX + 100) / KOS)));
});

test("pretvorba: brez izgube, prej različica, glava in kazalo; zapis cele strani zavrnjen", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A }, async ({ c, pot, tabla, db }) => {
    const { z, st, sp } = await tabla();
    const poteze = [poteza(10, 10), poteza(1300, 10), poteza(-1500, -700), poteza(20, 20, { o: "oznacevalec", b: "rumena", d: 1 }), poteza(3900, 2300, { w: 3 })];
    const predmeti = [{ vrsta: "racun", id: "r1", x: 1250, y: 5, v: 20, vnos: "1+1", c: 0 }];
    const jz = { ime: "Skica", b: 2 };
    const cela = { v: 1, ob: OB, poteze, predmeti, jz, pr: 1, pj: 1, pf: 3, pt: 1 };
    assert.equal((await c(sp, { method: "PUT", body: { vsebina: cela, razlicica: 1 } })).status, 200);
    const prejVsebina = (await c(`${pot}/${z.id}`)).body.strani[0].vsebina;
    // brez pretvorbe, stari pf, napačna različica: nič se ne spremeni
    assert.equal((await zapisi(c, sp, { kosi: [] })).body.code, "zvezek_ni_kosi");
    assert.equal((await zapisi(c, sp, { pf: 3, kosi: [], pretvori: 2 })).body.code, "zvezek_posodobi");
    const r409 = await zapisi(c, sp, { kosi: [], pretvori: 1 });
    assert.deepEqual([r409.status, r409.body.code, r409.body.razlicica, r409.body.kosi], [409, "zvezek_razlicica", 2, []]);
    assert.equal((await zapisi(c, sp, { kosi: [kos(0, 0, 3, [poteza()])], pretvori: 2 })).status, 409, "kos z različico na tabli brez kosov");
    assert.equal(db.prepare("SELECT kosi FROM zvezek_strani WHERE id = ?").get(st.id).kosi, 0);

    const r = await zapisi(c, sp, { kosi: [], pretvori: 2 });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    assert.equal(r.body.razlicica, 3);
    assert.deepEqual(r.body.kosi.map((k) => [k.kx, k.ky, k.razlicica]).sort(), [[-2, -1, 3], [0, 0, 3], [1, 0, 3], [3, 1, 3]].sort());
    // stara vsebina je različica 2
    const l = (await c(`${sp}/razlicice`)).body.razlicice;
    assert.deepEqual(l.map((x) => x.razlicica), [2]);
    assert.deepEqual((await c(`${sp}/razlicice/${l[0].id}`)).body.vsebina, prejVsebina);
    // odprtje zvezka: glava (ob, jz, prazni seznami) in kazalo kosov
    const s = (await c(`${pot}/${z.id}`)).body.strani[0];
    assert.equal(s.razlicica, 3);
    assert.deepEqual(s.vsebina, { v: 1, ob: OB, poteze: [], predmeti: [], jz, kosi: 1 });
    assert.equal(s.kosi.length, 4);
    const k00 = s.kosi.find((k) => k[0] === 0 && k[1] === 0);
    assert.deepEqual([k00[2], k00[4], k00[5], k00[6], k00[7], k00[8]], [3, 10, 10, 24, 21, 2]);
    // vsebina kosov skupaj = vsebina table (brez izgube)
    const g = await c(`${sp}/kosi?k=${s.kosi.map((k) => `${k[0]},${k[1]}`).join(";")};5,5`);
    assert.equal(g.status, 200, JSON.stringify(g.body));
    assert.deepEqual(g.body.kosi.at(-1), { kx: 5, ky: 5, razlicica: 0, vsebina: null });
    const vse = g.body.kosi.filter((k) => k.vsebina);
    const ključ = (x) => JSON.stringify(x);
    assert.deepEqual(vse.flatMap((k) => k.vsebina.poteze).map(ključ).sort(), prejVsebina.poteze.map(ključ).sort());
    assert.deepEqual(vse.flatMap((k) => k.vsebina.predmeti), prejVsebina.predmeti);
    // velikost strani = glava + kosi (kvota)
    const vel = db.prepare("SELECT velikost FROM zvezek_strani WHERE id = ?").get(st.id).velikost;
    const vsota = db.prepare("SELECT SUM(velikost) AS b FROM zvezek_kosi WHERE stran_id = ?").get(st.id).b;
    assert.equal(vel, JSON.stringify(s.vsebina).length + vsota);
    assert.equal((await c(`${pot}/${z.id}`)).body.meje.bajti.used, vel);
    // zapis cele strani na tabli iz kosov: vedno 400 zvezek_posodobi (tudi pf 4 in zastarela različica)
    for (const [pf, razlicica] of [[3, 3], [4, 3], [2, 1], [undefined, 3]]) {
      const w = await c(sp, { method: "PUT", body: { vsebina: { ...cela, poteze: [], pf }, razlicica } });
      assert.deepEqual([w.status, w.body.code], [400, "zvezek_posodobi"], `pf ${pf}`);
    }
    // druga pretvorba: 409, nič se ne spremeni
    assert.equal((await zapisi(c, sp, { kosi: [], pretvori: 3 })).status, 409);
    assert.deepEqual((await c(`${pot}/${z.id}`)).body.strani[0], s);
    assert.equal(db.prepare("SELECT COUNT(*) AS n FROM zvezek_razlicice WHERE stran_id = ?").get(st.id).n, 1, "brez različice glave");
    // pretvorba prazne table in pretvorba z zapisanimi kosi v istem zapisu
    const t2 = await tabla("Druga");
    const p2 = await zapisi(c, t2.sp, { kosi: [kos(0, 0, 0, [poteza(5, 5)]), kos(1, 1, 0, [poteza(1300, 1300)])], pretvori: 1 });
    assert.equal(p2.status, 200, JSON.stringify(p2.body));
    assert.deepEqual((await c(`${t2.sp}/kosi?k=0,0;1,1`)).body.kosi.map((k) => k.vsebina.poteze.length), [1, 1]);
  });
});

test("zapis kosov: ena transakcija, 409 le z zastarelimi kosi, prva točka v kosu, brisanje, obseg kot unija, jeziček", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A }, async ({ c, pot, tabla, db }) => {
    const { z, st, sp } = await tabla();
    assert.equal((await zapisi(c, sp, { kosi: [], pretvori: 1 })).status, 200);
    const stanje = async () => (await c(`${pot}/${z.id}`)).body.strani[0];
    let r = await zapisi(c, sp, { kosi: [kos(0, 0, 0, [poteza(10, 10)]), kos(1, 0, 0, [poteza(1300, 10)])] });
    assert.deepEqual(r.body, { razlicica: 3, kosi: [{ kx: 0, ky: 0, razlicica: 3 }, { kx: 1, ky: 0, razlicica: 3 }] });
    // druga naprava spremeni kos 1,0; prva nato kosa 0,0 (veljaven) in 1,0 (zastarel) in nov kos 0,1: 409 le za 1,0
    assert.equal((await zapisi(c, sp, { kosi: [kos(1, 0, 3, [poteza(1300, 10), poteza(1400, 20)])] })).body.razlicica, 4);
    const prej = await stanje();
    r = await zapisi(c, sp, { kosi: [kos(0, 0, 3, [poteza(10, 10), poteza(30, 30)]), kos(1, 0, 3, [poteza(1350, 10)]), kos(0, 1, 0, [poteza(10, 1300)])] });
    assert.deepEqual([r.status, r.body.code, r.body.razlicica, r.body.kosi], [409, "zvezek_razlicica", 4, [{ kx: 1, ky: 0, razlicica: 4 }]]);
    assert.deepEqual(await stanje(), prej, "nič zapisano");
    // »nov« kos (pričakovana 0), ki ga je medtem naredila druga naprava: 409
    r = await zapisi(c, sp, { kosi: [kos(1, 0, 0, [poteza(1300, 10)])] });
    assert.deepEqual([r.status, r.body.kosi], [409, [{ kx: 1, ky: 0, razlicica: 4 }]]);
    // prva točka poteze ali lega predmeta zunaj kosa: 400, nič zapisano (tudi veljaven kos v istem zapisu ne)
    for (const slab of [kos(0, 0, 3, [poteza(1200, 10)]), kos(0, 0, 3, [], [{ vrsta: "racun", id: "r1", x: 5, y: 1250, v: 20, vnos: "1", c: 0 }])]) {
      r = await zapisi(c, sp, { kosi: [kos(0, 1, 0, [poteza(10, 1300)]), slab] });
      assert.deepEqual([r.status, r.body.code], [400, "zvezek_kos_kljuc"]);
    }
    // poteza sme segati čez rob kosa (le prva točka šteje); neveljavna poteza 400
    assert.equal((await zapisi(c, sp, { kosi: [kos(0, 0, 3, [poteza(1195, 10)])] })).status, 200);
    for (const slabo of [[kos(0, 0, 5, [{ ...poteza(), b: "zelena" }])], [kos(0, 0, 5, [poteza()]), kos(0, 0, 5, [poteza()])], [kos(15, 0, 0, [poteza()])], [{ ...kos(0, 0, 5, [poteza()]), vsebina: { v: 1, poteze: [poteza()], ob: OB } }]])
      assert.equal((await zapisi(c, sp, { kosi: slabo })).status, 400, JSON.stringify(slabo).slice(0, 80));
    assert.equal((await stanje()).razlicica, 5);
    // brisanje kosa (null) in prazen kos: ni ga več, velikost se zmanjša
    const vel = db.prepare("SELECT velikost FROM zvezek_strani WHERE id = ?").get(st.id).velikost;
    r = await zapisi(c, sp, { kosi: [kos(1, 0, 4, null), kos(0, 0, 5, [])] });
    assert.deepEqual(r.body.kosi, [{ kx: 1, ky: 0, razlicica: 0 }, { kx: 0, ky: 0, razlicica: 0 }]);
    assert.deepEqual((await stanje()).kosi, []);
    assert.ok(db.prepare("SELECT velikost FROM zvezek_strani WHERE id = ?").get(st.id).velikost < vel);
    // obseg: zapis zunaj obsega 400; z glavo se obseg razširi (unija), manjši obseg ga ne skrči
    assert.equal((await zapisi(c, sp, { kosi: [kos(-2, 0, 0, [poteza(-1500, 10)])] })).status, 400);
    r = await zapisi(c, sp, { glava: { ob: [-1600, 0, 1600, 1600] }, kosi: [kos(-2, 0, 0, [poteza(-1500, 10)])] });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    assert.deepEqual((await stanje()).vsebina.ob, [-1600, 0, 3200, 2400]);
    assert.equal((await zapisi(c, sp, { glava: { ob: [0, 0, 800, 800] }, kosi: [] })).status, 200);
    assert.deepEqual((await stanje()).vsebina.ob, [-1600, 0, 3200, 2400]);
    assert.equal((await zapisi(c, sp, { glava: { ob: [0, 0, 810, 800] }, kosi: [] })).status, 400);
    // jeziček v glavi: nastavi, pusti (brez jz), odstrani (null)
    await zapisi(c, sp, { glava: { jz: { ime: "Ena", b: 1 } }, kosi: [] });
    await zapisi(c, sp, { glava: {}, kosi: [] });
    assert.deepEqual((await stanje()).vsebina.jz, { ime: "Ena", b: 1 });
    await zapisi(c, sp, { glava: { jz: null }, kosi: [] });
    assert.equal((await stanje()).vsebina.jz, undefined);
    // branje: do 32 kosov, veljavni ključi; ne na tabli brez kosov
    assert.equal((await c(`${sp}/kosi?k=${Array.from({ length: 33 }, (_, i) => `${i % 10},0`).join(";")}`)).status, 400);
    assert.equal((await c(`${sp}/kosi?k=a,b`)).status, 400);
    assert.equal((await c(`${sp}/kosi`)).status, 400);
    const a4 = (await c(`${pot}/${z.id}/strani`, { method: "POST", body: { format: "a4" } })).body.stran;
    assert.equal((await c(`${pot}/${z.id}/strani/${a4.id}/kosi?k=0,0`)).body.code, "zvezek_ni_kosi");
    assert.equal((await zapisi(c, `${pot}/${z.id}/strani/${a4.id}`, { kosi: [], pretvori: 1 })).status, 400, "le neskončna tabla");
  });
});

test("413: kos čez mejo strani (zvezek_kos_velik) in polni zvezki (zvezek_poln); nič zapisano", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A, EVKLID_ZVEZEK_STRAN_B: "400", EVKLID_ZVEZEK_SKUPAJ_B: "750" }, async ({ c, tabla, db }) => {
    const { st, sp } = await tabla();
    assert.equal((await zapisi(c, sp, { kosi: [], pretvori: 1 })).status, 200);
    const n = (k) => Array.from({ length: k }, (_, i) => poteza(10 + i, 10));
    let r = await zapisi(c, sp, { kosi: [kos(0, 0, 0, n(2)), kos(1, 0, 0, n(10).map((p) => ({ ...p, t: [p.t[0] + 4800, ...p.t.slice(1)] })))] });
    assert.deepEqual([r.status, r.body.code, r.body.kx, r.body.ky], [413, "zvezek_kos_velik", 1, 0]);
    assert.equal(r.body.error, SL["zv.err.zvezek_kos_velik"], "besedilo strežnika kot besedilo odjemalca");
    assert.equal(db.prepare("SELECT COUNT(*) AS n FROM zvezek_kosi").get().n, 0);
    // vsak kos pod mejo, skupaj čez kvoto
    const kosi = [0, 1, 2].map((kx) => kos(kx, 0, 0, n(4).map((p) => ({ ...p, t: [p.t[0] + kx * 4800, ...p.t.slice(1)] }))));
    r = await zapisi(c, sp, { kosi });
    assert.deepEqual([r.status, r.body.code], [413, "zvezek_poln"]);
    assert.equal(db.prepare("SELECT COUNT(*) AS n FROM zvezek_kosi").get().n, 0);
    assert.equal((await zapisi(c, sp, { kosi: kosi.slice(0, 2) })).status, 200);
    const vel = db.prepare("SELECT velikost FROM zvezek_strani WHERE id = ?").get(st.id).velikost;
    assert.ok(vel > 500 && vel <= 750, String(vel));
  });
});

test("kopiraj (isti in drug zvezek) kopira žive kose, izbris strani in zvezka pobriše kose (CASCADE), izvoz in šifrirano", async () => {
  const kljuc = crypto.randomBytes(32).toString("base64");
  await withServer({ EVKLID_ZVEZEK_EMAILS: A, EVKLID_DATA_KEY: kljuc }, async ({ c, pot, tabla, db, sid }) => {
    const { z, st, sp } = await tabla();
    await c(sp, { method: "PUT", body: { vsebina: { v: 1, ob: OB, poteze: [poteza(10, 10), poteza(1300, 10)], predmeti: [], jz: { ime: "J", b: 0 }, pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: 1 } });
    assert.equal((await zapisi(c, sp, { kosi: [kos(-1, 0, 0, [poteza(-100, 10)])], pretvori: 2 })).status, 200);
    // šifrirano v bazi (glava in kosi), statistika šifriranja
    for (const v of db.prepare("SELECT vsebina FROM zvezek_kosi").all()) assert.match(v.vsebina, /^enc1:/);
    assert.match(db.prepare("SELECT vsebina FROM zvezek_strani WHERE id = ?").get(st.id).vsebina, /^enc1:/);
    const stat = encryptionStats(db).find((x) => x.table === "zvezek_kosi");
    assert.deepEqual([stat.col, stat.encrypted, stat.plain, stat.unreadable], ["vsebina", 3, 0, 0]);
    const izvirnik = (await c(`${pot}/${z.id}`)).body.strani[0];
    const vsebinaKosov = async (pot2) => (await c(`${pot2}/kosi?k=-1,0;0,0;1,0`)).body.kosi.map((k) => k.vsebina);
    const prej = await vsebinaKosov(sp);
    // podvoji v istem zvezku (brez jezička) in kopiraj v drug zvezek
    const d = await c(`${sp}/kopiraj`, { method: "POST", body: {} });
    assert.equal(d.status, 201, JSON.stringify(d.body));
    const z2 = (await c(pot, { method: "POST", body: { naslov: "Drugi" } })).body.zvezek;
    const k = (await c(`${sp}/kopiraj`, { method: "POST", body: { v: z2.id } })).body.stran;
    for (const [kopija, zid, jz] of [[d.body.stran, z.id, undefined], [k, z2.id, { ime: "J", b: 0 }]]) {
      assert.deepEqual(kopija.vsebina, { v: 1, ob: OB, poteze: [], predmeti: [], ...(jz ? { jz } : {}), kosi: 1 });
      assert.deepEqual(kopija.kosi.map((x) => [x[0], x[1], x[2], x[3]]), izvirnik.kosi.map((x) => [x[0], x[1], 1, x[3]]));
      const p2 = `${pot}/${zid}/strani/${kopija.id}`;
      assert.deepEqual(await vsebinaKosov(p2), prej);
      const vel = db.prepare("SELECT velikost FROM zvezek_strani WHERE id = ?").get(kopija.id).velikost;
      assert.equal(vel, JSON.stringify(kopija.vsebina).length + db.prepare("SELECT SUM(velikost) AS b FROM zvezek_kosi WHERE stran_id = ?").get(kopija.id).b);
      // kopija je samostojna tabla: zapis kosov z različico 1
      assert.equal((await zapisi(c, p2, { kosi: [kos(0, 0, 1, [poteza(20, 20)])] })).body.razlicica, 2);
    }
    assert.deepEqual(await vsebinaKosov(sp), prej, "izvirnik nespremenjen");
    // izvoz računa: kosi odšifrirani
    const exp = await c("/api/account/export", { method: "POST", body: { password: "geslo1234" } });
    assert.equal(exp.status, 200);
    // 3 kosi izvirnika, 3 + 3 kopij in 2 arhivirana (zapis v kopijo je prej shranil različico, na katero kaže kos 0,0)
    assert.equal(exp.body.other.zvezek_kosi.length, 11);
    assert.equal(exp.body.other.zvezek_kosi.filter((x) => x.zive === 0).length, 2);
    assert.equal(exp.body.other.zvezek_razlicice_kosi.length, 6, "kazalci različic v izvozu");
    assert.ok(exp.body.other.zvezek_kosi.every((x) => JSON.parse(x.vsebina).v === 1));
    // stran v koš: kosi ostanejo (vrnitev); za vedno: kosi gredo (CASCADE)
    const n = (stranId) => db.prepare("SELECT COUNT(*) AS n FROM zvezek_kosi WHERE stran_id = ?").get(stranId).n;
    assert.equal((await c(sp, { method: "DELETE" })).status, 200);
    assert.equal(n(st.id), 3);
    assert.equal((await c(`${pot}/kos/strani/${st.id}`, { method: "DELETE" })).status, 200);
    assert.equal(n(st.id), 0);
    // zvezek za vedno: kosi njegovih strani gredo
    assert.equal((await c(`${pot}/${z2.id}`, { method: "DELETE" })).status, 200);
    assert.equal((await c(`${pot}/kos/zvezki/${z2.id}`, { method: "DELETE" })).status, 200);
    assert.equal(n(k.id), 0);
    // izbris profila: nič ne ostane
    assert.equal((await c(`/api/students/${sid}`, { method: "DELETE", body: { password: "geslo1234" } })).status, 200);
    assert.equal(db.prepare("SELECT COUNT(*) AS n FROM zvezek_kosi").get().n, 0);
  });
});

test("indeks za CASCADE, predmet na robu kosa (1199,96), telo do 2 MB, čez 2 MB: 413 brez code", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A }, async ({ c, tabla, db }) => {
    // izbris strani poišče vse njene kose (CASCADE): z indeksom, ne s pregledom cele tabele
    const plan = db.prepare("EXPLAIN QUERY PLAN SELECT rowid FROM zvezek_kosi WHERE stran_id = ?").all(1).map((x) => x.detail).join("; ");
    assert.match(plan, /USING (COVERING )?INDEX/, plan);
    const { sp } = await tabla();
    assert.equal((await zapisi(c, sp, { kosi: [], pretvori: 1 })).status, 200);
    // odjemalec da predmet pri 1199,96 v kos 1 (kljucKosa), strežnik ga zaokroži na 1200: isti kos, brez zvezek_kos_kljuc
    const predmet = (id, x) => ({ vrsta: "racun", id, x, y: 5, v: 20, vnos: "1", c: 0 });
    const [kx, ky] = kljucKosa(1199.96, 5);
    let r = await zapisi(c, sp, { kosi: [kos(kx, ky, 0, [], [predmet("r1", 1199.96)]), kos(0, 0, 0, [], [predmet("r2", 1199.94)])] });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    const g = (await c(`${sp}/kosi?k=1,0;0,0`)).body.kosi;
    assert.deepEqual(g.map((k) => k.vsebina.predmeti.map((p) => p.x)), [[1200], [1199.9]]);
    // pretvorba table s predmetom na robu: isti kos
    const t2 = await tabla("Druga");
    assert.equal((await c(t2.sp, { method: "PUT", body: { vsebina: { v: 1, ob: [0, 0, 3200, 2400], poteze: [], predmeti: [predmet("r3", 1199.96)], pr: 1, pj: 1, pf: 3, pt: 1 }, razlicica: 1 } })).status, 200);
    r = await zapisi(c, t2.sp, { kosi: [], pretvori: 2 });
    assert.deepEqual(r.body.kosi, [{ kx: 1, ky: 0, razlicica: 3 }]);
    // telo do 2 MB gre skozi (premik med dvema polnima kosoma v enem paketu); čez 2 MB: 413 brez code
    r = await zapisi(c, sp, { kosi: [], polnilo: "a".repeat(1100000) });
    assert.notEqual(r.status, 413, "1,1 MB je pod mejo 2 MB");
    r = await zapisi(c, sp, { kosi: [], polnilo: "a".repeat(2_100_000) });
    assert.deepEqual([r.status, r.body.code], [413, undefined]);
  });
});

test("id predmeta je edinstven na tabli: zapis, po katerem bi bil v dveh kosih, dobi 409 z drugimi kosi; nič zapisano", async () => {
  // dve napravi premakneta isti predmet v različna kosa (zunanji pregled): brez preverjanja bi bil na tabli dvakrat
  const kljuc = crypto.randomBytes(32).toString("base64");
  await withServer({ EVKLID_ZVEZEK_EMAILS: A, EVKLID_DATA_KEY: kljuc }, async ({ c, tabla, db }) => {
    const { st, sp } = await tabla();
    const racun = (x, y = 100, id = "racunpremik1") => ({ vrsta: "racun", id, x, y, v: 20, vnos: "1+1", c: 0 });
    const zivi = () => db.prepare("SELECT kx, ky, razlicica, vsebina, pid FROM zvezek_kosi WHERE stran_id = ? AND zive = 1 ORDER BY ky, kx").all(st.id);
    assert.equal((await zapisi(c, sp, { kosi: [], pretvori: 1 })).status, 200);
    assert.equal((await zapisi(c, sp, { kosi: [kos(0, 0, 0, [], [racun(1100)])] })).status, 200);
    // naprava A: premik v kos 1,0, stari kos v istem zapisu: dovoljeno
    let r = await zapisi(c, sp, { kosi: [kos(1, 0, 0, [], [racun(1300)]), kos(0, 0, 3, null)] });
    assert.deepEqual([r.status, r.body.razlicica], [200, 4], JSON.stringify(r.body));
    const prej = zivi();
    // naprava B (kos 0,0 je že združila): isti predmet v kos 2,0 → 409 s kosom 1,0, nič zapisano
    r = await zapisi(c, sp, { kosi: [kos(2, 0, 0, [], [racun(2500)])] });
    assert.deepEqual([r.status, r.body.code, r.body.razlicica, r.body.kosi], [409, "zvezek_razlicica", 4, [{ kx: 1, ky: 0, razlicica: 4 }]]);
    // kos 1,0 je v zapisu, a predmet ostane v njem: 409 z obema kosoma
    r = await zapisi(c, sp, { kosi: [kos(2, 0, 0, [], [racun(2500)]), kos(1, 0, 4, [poteza(1250, 10)], [racun(1300)])] });
    assert.deepEqual([r.status, r.body.kosi], [409, [{ kx: 1, ky: 0, razlicica: 4 }, { kx: 2, ky: 0, razlicica: 0 }]]);
    assert.deepEqual(zivi(), prej, "nič zapisano");
    // pid: oznaka ključa in zgoščen id (id je le v šifrirani vsebini)
    assert.equal(prej.length, 1);
    assert.match(prej[0].vsebina, /^enc1:/);
    assert.match(prej[0].pid, /^[^:]+:[\w-]{16}$/);
    assert.ok(!prej[0].pid.includes("racunpremik1"));
    // kos brez pid (zapisan pred tem stolpcem) ali z oznako drugega ključa: odpre se in pid se zapiše znova
    for (const star of [null, "drug:xxxxxxxxxxxxxxxx"]) {
      db.prepare("UPDATE zvezek_kosi SET pid = ? WHERE stran_id = ?").run(star, st.id);
      r = await zapisi(c, sp, { kosi: [kos(2, 0, 0, [], [racun(2500)])] });
      assert.deepEqual([r.status, r.body.kosi], [409, [{ kx: 1, ky: 0, razlicica: 4 }]]);
      assert.equal(zivi()[0].pid, prej[0].pid);
    }
    // podvojena stran ima iste oznake (kopiraj kopira pid)
    const d = (await c(`${sp}/kopiraj`, { method: "POST", body: {} })).body.stran;
    assert.equal(db.prepare("SELECT pid FROM zvezek_kosi WHERE stran_id = ? AND zive = 1").get(d.id).pid, prej[0].pid);
    // drug predmet z drugim id-jem in premik z izbrisom kopije v istem zapisu: dovoljeno, na tabli en predmet z id-jem
    assert.equal((await zapisi(c, sp, { kosi: [kos(0, 1, 0, [], [racun(100, 1300, "drugracun2")])] })).status, 200);
    r = await zapisi(c, sp, { kosi: [kos(2, 0, 0, [], [racun(2500)]), kos(1, 0, 4, null)] });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    const vsi = (await c(`${sp}/kosi?k=0,0;1,0;2,0;0,1`)).body.kosi.flatMap((k) => k.vsebina?.predmeti || []);
    assert.deepEqual(vsi.map((p) => [p.id, p.x]), [["racunpremik1", 2500], ["drugracun2", 100]]);
  });
});

test("neberljiva tabla v enem zapisu: pretvori se kot prazna (kot prej zapis cele strani), šifrirani zapis ostane kot različica", async () => {
  const kljuc = crypto.randomBytes(32).toString("base64");
  await withServer({ EVKLID_ZVEZEK_EMAILS: A, EVKLID_DATA_KEY: kljuc }, async ({ c, pot, tabla, db }) => {
    const { z, st, sp } = await tabla();
    const cela = { v: 1, ob: OB, poteze: [poteza(10, 10), poteza(1300, 10)], predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 };
    assert.equal((await c(sp, { method: "PUT", body: { vsebina: cela, razlicica: 1 } })).status, 200);
    // pokvarjen šifrirani zapis strani (kot neberljiva stran v test/zvezek-streznik.test.js)
    const v = db.prepare("SELECT vsebina FROM zvezek_strani WHERE id = ?").get(st.id).vsebina;
    const pokvarjen = v.slice(0, -4) + (v.endsWith("AAAA") ? "BBBB" : "AAAA");
    db.prepare("UPDATE zvezek_strani SET vsebina = ? WHERE id = ?").run(pokvarjen, st.id);
    const s = (await c(`${pot}/${z.id}`)).body.strani[0];
    assert.deepEqual(s.vsebina.poteze, [], "odjemalec dobi prazno tablo");
    const r = await zapisi(c, sp, { glava: { ob: [0, 0, 3200, 2400] }, kosi: [kos(0, 0, 0, [poteza(40, 40)])], pretvori: s.razlicica });
    assert.equal(r.status, 200, JSON.stringify(r.body));
    assert.deepEqual(r.body.kosi.map((k) => [k.kx, k.ky, k.razlicica]), [[0, 0, 3]]);
    assert.equal(db.prepare("SELECT kosi FROM zvezek_strani WHERE id = ?").get(st.id).kosi, 1);
    // stari zapis je različica, šifriran natanko tak, kot je bil (vrne se s ključem)
    const rz = db.prepare("SELECT razlicica, vsebina FROM zvezek_razlicice WHERE stran_id = ?").all(st.id).map((x) => ({ ...x }));
    assert.deepEqual(rz, [{ razlicica: 2, vsebina: pokvarjen }]);
    // naprej običajni zapisi kosov
    assert.equal((await zapisi(c, sp, { kosi: [kos(1, 0, 0, [poteza(1300, 40)])] })).status, 200);
    // tabla iz kosov z neberljivo glavo pa ostane nespremenjena (400 zvezek_neberljiva)
    db.prepare("UPDATE zvezek_strani SET vsebina = ? WHERE id = ?").run(pokvarjen, st.id);
    const n = await zapisi(c, sp, { kosi: [kos(2, 0, 0, [poteza(2500, 40)])] });
    assert.deepEqual([n.status, n.body.code], [400, "zvezek_neberljiva"]);
  });
});

test("neberljiv kos: GET ga označi (neberljiv: 1), PUT ga ne prepiše in ne izbriše (423 zvezek_kos_neberljiv)", async () => {
  const kljuc = crypto.randomBytes(32).toString("base64");
  await withServer({ EVKLID_ZVEZEK_EMAILS: A, EVKLID_DATA_KEY: kljuc }, async ({ c, tabla, db }) => {
    const { st, sp } = await tabla();
    assert.equal((await zapisi(c, sp, { kosi: [], pretvori: 1 })).status, 200);
    assert.equal((await zapisi(c, sp, { kosi: [kos(0, 0, 0, [poteza(10, 10)]), kos(1, 0, 0, [poteza(1300, 10)])] })).status, 200);
    // pokvarjen šifrirani zapis kosa 0,0 (kot neberljiva stran v test/zvezek-streznik.test.js)
    const v = db.prepare("SELECT id, vsebina FROM zvezek_kosi WHERE stran_id = ? AND kx = 0 AND ky = 0").get(st.id);
    assert.match(v.vsebina, /^enc1:/);
    const pokvarjen = v.vsebina.slice(0, -4) + (v.vsebina.endsWith("AAAA") ? "BBBB" : "AAAA");
    db.prepare("UPDATE zvezek_kosi SET vsebina = ? WHERE id = ?").run(pokvarjen, v.id);
    const g = (await c(`${sp}/kosi?k=0,0;1,0`)).body.kosi;
    assert.deepEqual(g[0], { kx: 0, ky: 0, razlicica: 3, vsebina: { v: 1, poteze: [], predmeti: [] }, neberljiv: 1 });
    assert.equal(g[1].neberljiv, undefined);
    assert.equal(g[1].vsebina.poteze.length, 1);
    // prepis, izbris (null) ali skupaj z berljivim kosom: 423, nič zapisano
    const razlicica = db.prepare("SELECT razlicica FROM zvezek_strani WHERE id = ?").get(st.id).razlicica;
    for (const kosi of [[kos(0, 0, 3, [poteza(20, 20)])], [kos(0, 0, 3, null)], [kos(1, 0, 3, [poteza(1300, 10), poteza(1310, 10)]), kos(0, 0, 3, [])]]) {
      const r = await zapisi(c, sp, { kosi });
      assert.deepEqual([r.status, r.body.code, r.body.kosi], [423, "zvezek_kos_neberljiv", [{ kx: 0, ky: 0 }]]);
    }
    assert.equal(db.prepare("SELECT vsebina FROM zvezek_kosi WHERE id = ?").get(v.id).vsebina, pokvarjen, "neberljiv kos ostane, kot je");
    assert.equal(db.prepare("SELECT razlicica FROM zvezek_strani WHERE id = ?").get(st.id).razlicica, razlicica);
    assert.equal((await c(`${sp}/kosi?k=1,0`)).body.kosi[0].vsebina.poteze.length, 1);
    // zastarela različica neberljivega kosa: 409 (najprej spor), drugi kosi se zapišejo
    assert.equal((await zapisi(c, sp, { kosi: [kos(0, 0, 1, [])] })).status, 409);
    assert.equal((await zapisi(c, sp, { kosi: [kos(1, 0, 3, [poteza(1300, 10), poteza(1310, 10)])] })).status, 200);
  });
});

test("tuja stran: drug račun in stran pod napačnim zvezkom dobita 404 kot pri strani", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: `${A},drugi@primer.si` }, async ({ c, pot, tabla, prijava }) => {
    const { z, st, sp } = await tabla();
    assert.equal((await zapisi(c, sp, { kosi: [kos(0, 0, 0, [poteza(10, 10)])], pretvori: 1 })).status, 200);
    const b = await prijava("drugi@primer.si");
    const potB = `/api/students/${b.sid}/zvezek/${z.id}/strani/${st.id}`;
    // po svoji poti s tujim zvezkom in stranjo: 404 (kot PUT strani); po tuji poti: isto kot PUT strani (ne 200)
    for (const p of [potB, sp]) {
      const stran = await b.c(p, { method: "PUT", body: { vsebina: { v: 1, poteze: [], predmeti: [] }, razlicica: 2 } });
      assert.notEqual(stran.status, 200);
      const branje = await b.c(`${p}/kosi?k=0,0`);
      const zapis = await zapisi(b.c, p, { kosi: [kos(0, 0, 2, [])] });
      assert.deepEqual([branje.status, zapis.status], [stran.status, stran.status], p);
    }
    assert.equal((await b.c(`${potB}/kosi?k=0,0`)).status, 404);
    // stran zvezka X pod zvezkom Y istega profila: 404
    const z2 = (await c(pot, { method: "POST", body: { naslov: "Drugi" } })).body.zvezek;
    const napacna = `${pot}/${z2.id}/strani/${st.id}`;
    assert.equal((await c(`${napacna}/kosi?k=0,0`)).status, 404);
    assert.equal((await zapisi(c, napacna, { kosi: [kos(0, 0, 2, [])] })).status, 404);
    // nič se ni spremenilo
    assert.equal((await c(`${sp}/kosi?k=0,0`)).body.kosi[0].vsebina.poteze.length, 1);
  });
});

// --- Različice table iz kosov (PR 2; server/zvezek-kosi-razlicice.js) ---
const postaraj = (db, min) => db.prepare(`UPDATE zvezek_razlicice SET created_at = datetime(created_at, '-${min} minutes')`).run();
const kazalci = (db, rid) => db.prepare("SELECT kos_id FROM zvezek_razlicice_kosi WHERE razlicica_id = ? ORDER BY kos_id").all(rid).map((x) => x.kos_id);
// arhivirane vrstice, na katere ne kaže nobena različica (morajo biti izbrisane)
const sirote = (db) => db.prepare("SELECT COUNT(*) AS n FROM zvezek_kosi WHERE zive = 0 AND id NOT IN (SELECT kos_id FROM zvezek_razlicice_kosi)").get().n;
const stevilo = (db, tabela, stranId) => db.prepare(`SELECT COUNT(*) AS n FROM ${tabela}${stranId ? " WHERE stran_id = ?" : ""}`).get(...(stranId ? [stranId] : [])).n;

test("različice table iz kosov: posnetek kaže na kose, zapis ali brisanje kosa v različici ga arhivira, predogled, vrnitev in vrnitev različice pred kosi", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A }, async ({ c, pot, tabla, db }) => {
    const { z, st, sp } = await tabla();
    const cela = { v: 1, ob: OB, poteze: [poteza(10, 10), poteza(1300, 10)], predmeti: [], jz: { ime: "Prej", b: 1 }, pr: 1, pj: 1, pf: 3, pt: 1 };
    assert.equal((await c(sp, { method: "PUT", body: { vsebina: cela, razlicica: 1 } })).status, 200);
    assert.equal((await zapisi(c, sp, { kosi: [], pretvori: 2 })).status, 200); // različica 2 (v enem zapisu), tabla 3
    const seznam = async () => (await c(`${sp}/razlicice`)).body.razlicice;
    const vrstice = () => db.prepare("SELECT id, kx, ky, zive, razlicica FROM zvezek_kosi WHERE stran_id = ? ORDER BY id").all(st.id);
    const id = (kx, ky, zive = 1) => vrstice().find((x) => x.kx === kx && x.ky === ky && x.zive === zive)?.id;
    const vsebina = async () => (await c(`${sp}/kosi?k=0,0;1,0;0,1`)).body.kosi.map((k) => k.vsebina);
    const stanje = async () => (await c(`${pot}/${z.id}`)).body.strani[0];
    const velikost = () => db.prepare("SELECT velikost FROM zvezek_strani WHERE id = ?").get(st.id).velikost;

    // v 15 minutah po različici brez posnetka: živ kos brez različice se zamenja (brez arhiva)
    assert.equal((await zapisi(c, sp, { kosi: [kos(0, 0, 3, [poteza(10, 10), poteza(20, 20)])] })).body.razlicica, 4);
    assert.deepEqual((await seznam()).map((v) => v.razlicica), [2]);
    assert.deepEqual(vrstice().map((x) => x.zive), [1, 1]);
    const prej4 = await vsebina();
    const glava4 = (await stanje()).vsebina;
    const velikost4 = velikost();
    const [id00, id10] = [id(0, 0), id(1, 0)];

    // po 15 minutah: posnetek stanja 4 (glava + kazalca na oba živa kosa); zapisani kos 0,0 gre v arhiv, 1,0 ostane živ
    postaraj(db, 16);
    let r = await zapisi(c, sp, { glava: { jz: { ime: "Potem", b: 2 } }, kosi: [kos(0, 0, 4, [poteza(30, 30)]), kos(0, 1, 0, [poteza(10, 1300)])] });
    assert.equal(r.body.razlicica, 5);
    let l = await seznam();
    assert.deepEqual(l.map((v) => v.razlicica), [4, 2]);
    const v4 = db.prepare("SELECT * FROM zvezek_razlicice WHERE id = ?").get(l[0].id);
    assert.deepEqual(kazalci(db, v4.id), [id00, id10].sort((a, b) => a - b));
    assert.deepEqual([v4.velikost, v4.glava, l[0].velikost], [velikost4, JSON.stringify(glava4).length, velikost4]);
    assert.deepEqual({ ...vrstice().find((x) => x.id === id00) }, { id: id00, kx: 0, ky: 0, zive: 0, razlicica: 4 }, "vrstica v različici se ne prepiše");
    assert.equal(id(1, 0), id10, "nespremenjen kos: ista vrstica (različica stane le spremenjene kose)");
    assert.equal(velikost(), JSON.stringify((await stanje()).vsebina).length + db.prepare("SELECT SUM(velikost) AS b FROM zvezek_kosi WHERE stran_id = ? AND zive = 1").get(st.id).b, "arhiv ni v velikosti strani");
    const prej5 = await vsebina();

    // predogled: glava in vsi kosi različice; različica pred kosi brez kosov (cela tabla)
    const p = (await c(`${sp}/razlicice/${v4.id}`)).body;
    assert.deepEqual(p.vsebina, glava4);
    assert.deepEqual(p.kosi, [{ kx: 0, ky: 0, vsebina: prej4[0] }, { kx: 1, ky: 0, vsebina: prej4[1] }]);
    const p2 = (await c(`${sp}/razlicice/${l[1].id}`)).body;
    assert.equal(p2.kosi, undefined);
    assert.equal(p2.vsebina.poteze.length, 2);

    // vrnitev: zastarela različica 409 (nič se ne spremeni); nato stanje 4 nazaj, trenutno (5) gre med različice
    const vr409 = await c(`${sp}/razlicice/${v4.id}/obnovi`, { method: "POST", body: { razlicica: 4 } });
    assert.deepEqual([vr409.status, vr409.body.code, vr409.body.razlicica], [409, "zvezek_razlicica", 5]);
    assert.equal(stevilo(db, "zvezek_razlicice"), 2);
    // shranjeni kosi strani (žive in arhivirane vrstice): vrnitev arhiva ne kopira, prostor se ne podvoji
    const shranjeno = () => ({ ...db.prepare("SELECT COUNT(*) AS n, SUM(velikost) AS b FROM zvezek_kosi WHERE stran_id = ?").get(st.id) });
    const shranjenoPrej = shranjeno();
    const vr = await c(`${sp}/razlicice/${v4.id}/obnovi`, { method: "POST", body: { razlicica: 5 } });
    assert.equal(vr.status, 200, JSON.stringify(vr.body));
    assert.equal(vr.body.stran.razlicica, 6);
    assert.deepEqual(vr.body.stran.vsebina, glava4, "glava (ob, jz) iz različice");
    assert.deepEqual(vr.body.stran.kosi.map((k) => [k[0], k[1], k[2]]), [[0, 0, 6], [1, 0, 6]], "vsi živi kosi z novo različico table");
    assert.deepEqual(await vsebina(), prej4);
    assert.equal(velikost(), velikost4);
    l = await seznam();
    assert.deepEqual(l.map((v) => v.razlicica), [5, 4, 2], "različice ostanejo, stanje pred vrnitvijo je nova");
    assert.deepEqual(kazalci(db, v4.id), [id00, id10].sort((a, b) => a - b), "različica 4 nespremenjena");
    assert.equal(id(1, 0), id10, "kos, ki je že v različici, ostane ista vrstica");
    assert.equal(id(0, 0), id00, "arhiviran kos različice znova oživi (ista vrstica, brez kopije)");
    assert.deepEqual(shranjeno(), shranjenoPrej, "vrnitev ne podvoji shranjenih kosov");
    assert.equal(kazalci(db, l[0].id).length, 3, "različica 5 kaže na svoje kose (zdaj v arhivu)");
    assert.equal(sirote(db), 0);
    // vrnitev nazaj (krog): stanje 5 enako kot prej
    const v5 = l[0];
    assert.equal((await c(`${sp}/razlicice/${v5.id}/obnovi`, { method: "POST", body: { razlicica: 6 } })).status, 200);
    assert.deepEqual(await vsebina(), prej5);
    assert.deepEqual((await stanje()).vsebina.jz, { ime: "Potem", b: 2 });
    // druga naprava s kosom pred vrnitvijo: 409
    r = await zapisi(c, sp, { kosi: [kos(0, 0, 5, [poteza(40, 40)])] });
    assert.deepEqual([r.status, r.body.kosi], [409, [{ kx: 0, ky: 0, razlicica: 7 }]]);

    // brisanje kosa, na katerega kaže različica: v arhiv, ne izbris
    assert.equal((await zapisi(c, sp, { kosi: [kos(1, 0, 7, null)] })).status, 200);
    assert.equal(id(1, 0), undefined);
    assert.equal(vrstice().find((x) => x.id === id10).zive, 0);

    // vrnitev različice pred kosi: strežnik jo razdeli na kose kot ob pretvorbi
    const v2 = l.at(-1);
    const n = stevilo(db, "zvezek_razlicice");
    const vp = await c(`${sp}/razlicice/${v2.id}/obnovi`, { method: "POST", body: { razlicica: 8 } });
    assert.equal(vp.status, 200, JSON.stringify(vp.body));
    assert.deepEqual(vp.body.stran.vsebina, { v: 1, ob: OB, poteze: [], predmeti: [], jz: { ime: "Prej", b: 1 }, kosi: 1 });
    assert.deepEqual(vp.body.stran.kosi.map((k) => [k[0], k[1], k[2]]), [[0, 0, 9], [1, 0, 9]]);
    const g = await vsebina();
    assert.deepEqual([g[0].poteze, g[1].poteze, g[2]], [[cela.poteze[0]], [cela.poteze[1]], null]);
    assert.equal(stevilo(db, "zvezek_razlicice"), n + 1, "stanje pred vrnitvijo je različica");
    assert.equal(velikost(), JSON.stringify(vp.body.stran.vsebina).length + db.prepare("SELECT SUM(velikost) AS b FROM zvezek_kosi WHERE stran_id = ? AND zive = 1").get(st.id).b);
    assert.equal(sirote(db), 0);
  });
});

test("po vrnitvi: druga naprava zapiše kos na prazno mesto s pričakovano različico 0 (dovoljeno), jeziček zadnji zapis zmaga", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A }, async ({ c, pot, tabla, db }) => {
    const { z, sp } = await tabla();
    let r = (await zapisi(c, sp, { kosi: [kos(0, 0, 0, [poteza(10, 10)])], pretvori: 1 })).body.razlicica;
    postaraj(db, 16);
    r = (await zapisi(c, sp, { kosi: [kos(0, 0, r, [poteza(20, 20)])] })).body.razlicica;
    const v = (await c(`${sp}/razlicice`)).body.razlicice[0];
    const vr = await c(`${sp}/razlicice/${v.id}/obnovi`, { method: "POST", body: { razlicica: r } });
    assert.equal(vr.status, 200, JSON.stringify(vr.body));
    r = vr.body.stran.razlicica;
    // Trenutno vedenje: različice so po kosih, zato kos na mestu, ki ga ni ne pred vrnitvijo ne po njej (različica 0),
    // druga naprava zapiše brez 409, čeprav ne ve za vrnitev. Kos, ki ga je vrnitev spremenila, dobi 409 (zgornji test).
    const drugi = await zapisi(c, sp, { kosi: [kos(2, 0, 0, [poteza(2410, 10)])] });
    assert.equal(drugi.status, 200, JSON.stringify(drugi.body));
    assert.deepEqual(drugi.body, { razlicica: r + 1, kosi: [{ kx: 2, ky: 0, razlicica: r + 1 }] });
    // jeziček (glava) nima različice: zadnji zapis zmaga, brez 409
    assert.equal((await zapisi(c, sp, { glava: { jz: { ime: "Naprava A", b: 1 } }, kosi: [] })).status, 200);
    assert.equal((await zapisi(c, sp, { glava: { jz: { ime: "Naprava B", b: 2 } }, kosi: [] })).status, 200);
    assert.deepEqual((await c(`${pot}/${z.id}`)).body.strani[0].vsebina.jz, { ime: "Naprava B", b: 2 });
  });
});

test("vrnitev table iz kosov: napaka med vrnitvijo → 500 z JSON { error }, nič se ne spremeni (ena transakcija)", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A }, async ({ c, tabla, db }) => {
    const { st, sp } = await tabla();
    let r = (await zapisi(c, sp, { kosi: [kos(0, 0, 0, [poteza(10, 10)])], pretvori: 1 })).body.razlicica;
    postaraj(db, 16);
    r = (await zapisi(c, sp, { kosi: [kos(0, 0, r, [poteza(20, 20)])] })).body.razlicica;
    const v = (await c(`${sp}/razlicice`)).body.razlicice[0];
    const stanje = () => [stevilo(db, "zvezek_razlicice"), stevilo(db, "zvezek_razlicice_kosi"), ...db.prepare("SELECT id, zive, razlicica FROM zvezek_kosi ORDER BY id").all().map((x) => ({ ...x })), { ...db.prepare("SELECT razlicica, velikost FROM zvezek_strani WHERE id = ?").get(st.id) }];
    const prej = stanje();
    db.exec("CREATE TRIGGER test_napaka BEFORE UPDATE OF vsebina ON zvezek_strani BEGIN SELECT RAISE(ABORT, 'test'); END");
    const napake = [];
    const izpis = console.error;
    console.error = (...a) => napake.push(a.join(" "));
    let vr;
    try {
      vr = await c(`${sp}/razlicice/${v.id}/obnovi`, { method: "POST", body: { razlicica: r } });
    } finally {
      console.error = izpis;
      db.exec("DROP TRIGGER test_napaka");
    }
    assert.equal(vr.status, 500);
    assert.deepEqual(Object.keys(vr.body), ["error"]);
    assert.equal(typeof vr.body.error, "string");
    assert.ok(napake.some((x) => x.includes("test")), napake.join("\n"));
    assert.deepEqual(stanje(), prej);
    assert.equal((await c(`${sp}/razlicice/${v.id}/obnovi`, { method: "POST", body: { razlicica: r } })).status, 200);
  });
});

test("prostor arhiva učenca bere delni indeks arhiva (ne živih kosov)", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A }, async ({ db }) => {
    const nacrt = db.prepare("EXPLAIN QUERY PLAN SELECT COALESCE(SUM(velikost), 0) AS b FROM zvezek_kosi WHERE student_id = ? AND zive = 0").all(1).map((x) => x.detail).join("; ");
    assert.match(nacrt, /COVERING INDEX idx_zvezek_kosi_arhiv_student/, nacrt);
  });
});

test("različice table iz kosov: 20 na stran in 30 dni pobrišeta arhiv brez različice, izbris strani pobriše vse", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A }, async ({ c, pot, tabla, db }) => {
    const { z, st, sp } = await tabla();
    let r = (await zapisi(c, sp, { kosi: [kos(0, 0, 0, [poteza(10, 10)]), kos(1, 0, 0, [poteza(1300, 10)])], pretvori: 1 })).body.razlicica;
    for (let k = 0; k < 25; k++) {
      postaraj(db, 16);
      const o = await zapisi(c, sp, { kosi: [kos(0, 0, r, [poteza(10 + k, 10)])] });
      assert.equal(o.status, 200, JSON.stringify(o.body));
      r = o.body.razlicica;
    }
    assert.equal(stevilo(db, "zvezek_razlicice", st.id), 20);
    // vsaka različica kaže na svoj kos 0,0 in skupni živi kos 1,0; arhiv redčenih različic je izbrisan
    assert.equal(db.prepare("SELECT COUNT(*) AS n FROM zvezek_kosi WHERE stran_id = ? AND zive = 0").get(st.id).n, 20);
    assert.equal(stevilo(db, "zvezek_razlicice_kosi"), 40);
    assert.equal(sirote(db), 0);
    // po 30 dneh (čiščenje ob odprtju koša): različice, kazalci in arhiv gredo, živi kosi ostanejo
    postaraj(db, 31 * 24 * 60);
    await c(`${pot}/kos`);
    assert.deepEqual([stevilo(db, "zvezek_razlicice"), stevilo(db, "zvezek_razlicice_kosi"), stevilo(db, "zvezek_kosi")], [0, 0, 2]);
    assert.equal((await c(`${sp}/kosi?k=0,0`)).body.kosi[0].vsebina.poteze.length, 1);
    // nova različica in arhiv; izbris strani za vedno pobriše vse (CASCADE)
    r = (await zapisi(c, sp, { kosi: [kos(0, 0, r, [poteza(50, 50)])] })).body.razlicica;
    assert.deepEqual([stevilo(db, "zvezek_razlicice"), stevilo(db, "zvezek_razlicice_kosi"), stevilo(db, "zvezek_kosi")], [1, 2, 3]);
    await c(`${pot}/${z.id}/strani`, { method: "POST", body: {} }); // zadnje strani zvezka ni mogoče izbrisati
    assert.equal((await c(sp, { method: "DELETE" })).status, 200);
    assert.equal((await c(`${pot}/kos/strani/${st.id}`, { method: "DELETE" })).status, 200);
    assert.deepEqual([stevilo(db, "zvezek_razlicice"), stevilo(db, "zvezek_razlicice_kosi"), stevilo(db, "zvezek_kosi")], [0, 0, 0]);
  });
});

test("različice table iz kosov: ⅓ prostora šteje glave in arhiv; vrnitev čez kvoto 413, nič se ne spremeni", async () => {
  await withServer({ EVKLID_ZVEZEK_EMAILS: A, EVKLID_ZVEZEK_SKUPAJ_B: "3000" }, async ({ c, sid, tabla, db }) => {
    const { st, sp } = await tabla();
    const meja = 1000; // ⅓ od 3000
    const prostor = () =>
      db.prepare("SELECT COALESCE(SUM(COALESCE(glava, velikost)), 0) AS b FROM zvezek_razlicice WHERE student_id = ?").get(sid).b +
      db.prepare("SELECT COALESCE(SUM(velikost), 0) AS b FROM zvezek_kosi WHERE student_id = ? AND zive = 0").get(sid).b;
    const pet = (k) => Array.from({ length: 5 }, (_, i) => poteza(10 + i, 10 + k));
    let r = (await zapisi(c, sp, { kosi: [kos(0, 0, 0, pet(0))], pretvori: 1 })).body.razlicica;
    for (let k = 1; k <= 8; k++) {
      postaraj(db, 16);
      const o = await zapisi(c, sp, { kosi: [kos(0, 0, r, pet(k))] });
      assert.equal(o.status, 200, JSON.stringify(o.body));
      r = o.body.razlicica;
      assert.ok(prostor() <= meja, `prostor ${prostor()}`);
    }
    // glave osmih različic bi bile pod mejo, arhivirani kosi pa ne: najstarejše so šle (z arhivom)
    const v = db.prepare("SELECT id, glava FROM zvezek_razlicice WHERE stran_id = ? ORDER BY id").all(st.id);
    assert.ok(v.length > 0 && v.length < 8, String(v.length));
    assert.ok(v[0].glava * 8 < meja);
    assert.equal(sirote(db), 0);
    // vrnitev, ki bi presegla prostor zvezkov: 413 zvezek_poln, nič se ne spremeni
    assert.equal((await zapisi(c, sp, { kosi: [kos(0, 0, r, null)] })).status, 200);
    r += 1;
    const zadnja = db.prepare("SELECT id, velikost FROM zvezek_razlicice WHERE stran_id = ? ORDER BY id DESC LIMIT 1").get(st.id);
    const vel = db.prepare("SELECT velikost FROM zvezek_strani WHERE id = ?").get(st.id).velikost;
    process.env.EVKLID_ZVEZEK_SKUPAJ_B = String(zadnja.velikost - 1);
    const prej = [stevilo(db, "zvezek_razlicice"), stevilo(db, "zvezek_kosi")];
    const vr = await c(`${sp}/razlicice/${zadnja.id}/obnovi`, { method: "POST", body: { razlicica: r } });
    assert.deepEqual([vr.status, vr.body.code], [413, "zvezek_poln"]);
    assert.deepEqual([stevilo(db, "zvezek_razlicice"), stevilo(db, "zvezek_kosi"), db.prepare("SELECT velikost FROM zvezek_strani WHERE id = ?").get(st.id).velikost], [...prej, vel]);
    process.env.EVKLID_ZVEZEK_SKUPAJ_B = "3000";
    assert.equal((await c(`${sp}/razlicice/${zadnja.id}/obnovi`, { method: "POST", body: { razlicica: r } })).status, 200);
  });
});
