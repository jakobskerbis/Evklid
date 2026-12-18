// Tabla iz kosov (korak 9, PR 1: strežnik; server/zvezek-kosi.js): ključ kosa, pretvorba brez izgube z različico,
// zapis kosov v eni transakciji (409 samo z zastarelimi kosi), prva točka v kosu, 413 za kos in kvoto, obseg kot unija,
// zapis cele strani 400, vrnitev različice zavrnjena, kopija in izbris, šifrirano v bazi, izvoz.
import test from "node:test";
import assert from "node:assert/strict";
import crypto from "node:crypto";
import { openDb } from "../server/db.js";
import { createApp } from "../server/app.js";
import { encryptionStats } from "../server/varnost/crypto-polje.js";
import { razdeliNaKose, okvirKosa } from "../server/zvezek-kosi.js";
import { KOS, PF, PF_KOSI, kljucKosa } from "../public/zvezek/poteza.js";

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
  const jar = {};
  const c = async (path, o = {}) => {
    const res = await fetch(base + path, { method: o.method || "GET", redirect: "manual", headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") }, body: o.body ? JSON.stringify(o.body) : undefined });
    for (const x of res.headers.getSetCookie()) {
      const [kv] = x.split(";");
      jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
    }
    const type = res.headers.get("content-type") || "";
    return { status: res.status, body: type.includes("json") ? await res.json() : await res.text() };
  };
  try {
    const r = await c("/api/auth/register", { method: "POST", body: { email: A, password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12" } });
    assert.equal(r.status, 201, JSON.stringify(r.body));
    const u = new URL(r.body.dev_verify_url);
    await c(u.pathname + u.search);
    const s = await c("/api/students", { method: "POST", body: { name: "Ana", birth_year: YEAR - 17, consent: true } });
    assert.equal(s.status, 201, JSON.stringify(s.body));
    const pot = `/api/students/${s.body.id}/zvezek`;
    // nova neskončna tabla (v enem zapisu, kot doslej)
    const tabla = async (naslov = "Tabla") => {
      const z = (await c(pot, { method: "POST", body: { naslov, format: "neskoncna" } })).body.zvezek;
      const st = (await c(`${pot}/${z.id}`)).body.strani[0];
      return { z, st, sp: `${pot}/${z.id}/strani/${st.id}` };
    };
    await fn({ c, db: store.db, sid: s.body.id, pot, tabla });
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
});

test("pretvorba: brez izgube, prej različica, glava in kazalo; zapis cele strani in vrnitev različice zavrnjena", async () => {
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
    // vrnitev stare različice bi pokvarila tablo: zavrnjena
    const vr = await c(`${sp}/razlicice/${l[0].id}/obnovi`, { method: "POST", body: { razlicica: 3 } });
    assert.deepEqual([vr.status, vr.body.code], [400, "zvezek_kosi_obnova"]);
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
    assert.equal(exp.body.other.zvezek_kosi.length, 9);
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
