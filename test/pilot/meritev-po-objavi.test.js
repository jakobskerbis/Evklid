// Samodejna meritev po objavi (server/pilot/meritev-po-objavi.js): varovalke stroška AI brez klicev API.
// Zagon skripte je vstavljen (zagon), zato nič ne kliče modela.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { tmpdir } from "node:os";
import path from "node:path";
import {
  zaženi, odlociZagon, izberiIdje, idjiKroga, isoTeden, vklopljeno, porabaTedna, preberiStanje,
  vpisiVKnjigo, porabaKnjige, pokritost, razlogNeocenjenih, povzetekBesedilo, opozoriloZagona,
  MAX_ZAGON_USD, MAX_TEDEN_USD, MAX_PRIMEROV, PONOVI,
} from "../../server/pilot/meritev-po-objavi.js";

const KROG_MD = `# Spremembe\n\n## 2026-11-12: preverjevalec kartic\n\n- \`--samo NAPACNO/ne-sme\`\n\n## 2026-11-12: natančnost, krog 8 – x\n\n- Ponovna meritev: \`node scripts/meritve/primerjava-modelov.js --s-preverjanjem --samo KEM-OS-8/formule-spojin,KEM-OS-8/nekovine --ponovi 4\`.\n\n## 2026-11-11: natančnost, krog 7\n\n- \`--samo STARO/x\`\n`;

// Majhen repozitorij: dve lekciji, prompt in docs/spremembe-prompta.md.
function repo() {
  const root = fs.mkdtempSync(path.join(tmpdir(), "evklid-mpo-"));
  const w = (f, t) => (fs.mkdirSync(path.dirname(path.join(root, f)), { recursive: true }), fs.writeFileSync(path.join(root, f), t));
  w("content/lessons/README.md", "format");
  w("content/lessons/MAT-OS-7/a.md", "a1");
  w("content/lessons/FIZ-OS-8/b.md", "b1");
  w("prompts/system_prompt.md", "p1");
  w("server/live-check.js", "l1");
  w("docs/spremembe-prompta.md", KROG_MD);
  return { root, w, file: path.join(root, "data", "meritev-po-objavi.json"), knjiga: path.join(root, "data", "meritve-strosek.jsonl") };
}

// Vstavljen zagon: zapiše izid s podanim stroškom (ali nič, kot ob sesutju) in si zapomni klice.
// Kot prava skripta vpiše strošek v knjigo ob izidu (path.dirname(izidFile)/../meritve-strosek.jsonl).
function lazniZagon(strosek, { code = 0, now = new Date("2026-11-12T10:00:00Z") } = {}) {
  const klici = [];
  const fn = async (o) => {
    klici.push(o);
    if (strosek) vpisiVKnjigo(path.join(path.dirname(o.izidFile), "..", "meritve-strosek.jsonl"), strosek, { now, vir: "po-objavi" });
    if (strosek != null) fs.writeFileSync(o.izidFile, JSON.stringify({ strosek_usd: strosek, ustavljeno_ob_meji: false, primeri: o.idji.map((id) => ({ id, pogoj: "s", od: 4, napaka: 0, manjsa_napaka: 1, pravilno: 3, razlogi: ["manjsa_napaka: x"] })) }));
    return { code };
  };
  fn.klici = klici;
  return fn;
}

const env = (commit) => ({ GITHUB_SHA: commit });
const ura = (iso) => () => new Date(iso);
const vse = () => true;

test("vklop: le v GitHub Actions z EVKLID_MERITEV_PO_OBJAVI=1 in ključem; nikoli na strežniku, lokalno, v testih ali v preizkusnem načinu", () => {
  const ok = { EVKLID_MERITEV_PO_OBJAVI: "1", GITHUB_ACTIONS: "true", ANTHROPIC_API_KEY: "sk" };
  assert.equal(vklopljeno(ok), true);
  assert.equal(vklopljeno({ ...ok, EVKLID_MERITEV_PO_OBJAVI: "0" }), false);
  assert.equal(vklopljeno({ ...ok, GITHUB_ACTIONS: "" }), false, "lokalno (ni GitHub Actions)");
  assert.equal(vklopljeno({ ...ok, RENDER: "true" }), false, "strežnik na Renderju: nikoli");
  assert.equal(vklopljeno({ EVKLID_MERITEV_PO_OBJAVI: "1", RENDER: "true", ANTHROPIC_API_KEY: "sk" }), false, "stari vklop na Renderju ne velja več");
  assert.equal(vklopljeno({ ...ok, NODE_ENV: "test" }), false);
  assert.equal(vklopljeno({ ...ok, EVKLID_MOCK: "1" }), false);
  assert.equal(vklopljeno({ ...ok, ANTHROPIC_API_KEY: "" }), false);
  assert.equal(vklopljeno(ok, { mock: true }), false);
});

test("strežnik meritve ne zažene (meja 512 MB na Renderju, 16. 11. 2026)", () => {
  const src = fs.readFileSync(new URL("../../server/index.js", import.meta.url), "utf8");
  assert.doesNotMatch(src, /from "\.\/meritev-po-objavi\.js"/);
  assert.doesNotMatch(src, /zaženi\(|primerjava-modelov/);
});

test("teden ISO (UTC): ponedeljek–nedelja, prelom leta", () => {
  assert.equal(isoTeden(new Date("2026-11-12T10:00:00Z")), "2026-W46");
  assert.equal(isoTeden(new Date("2026-11-15T23:59:00Z")), "2026-W46");
  assert.equal(isoTeden(new Date("2026-11-16T00:00:00Z")), "2026-W47");
  assert.equal(isoTeden(new Date("2027-01-01T12:00:00Z")), "2026-W53");
  assert.equal(isoTeden(new Date("2027-01-04T00:00:00Z")), "2027-W01");
});

test("izbor: spremenjene lekcije, ob spremembi prompta zadnji krog natančnosti; le merljive, največ MAX_PRIMEROV", () => {
  assert.deepEqual(idjiKroga(KROG_MD), ["KEM-OS-8/formule-spojin", "KEM-OS-8/nekovine"]);
  assert.deepEqual(idjiKroga("# nič"), []);
  const krog = idjiKroga(KROG_MD);
  assert.deepEqual(izberiIdje([], { krog }), [], "nič spremenjenega → nič");
  assert.deepEqual(izberiIdje(["server/app.js", "public/app.js", "content/lessons/README.md", "docs/x.md"], { krog }), [], "nerelevantne datoteke → nič");
  assert.deepEqual(izberiIdje(["content/lessons/MAT-OS-7/a.md"], { krog }), ["MAT-OS-7/a"], "brez spremembe prompta ni kroga");
  assert.deepEqual(izberiIdje(["server/live-check.js"], { krog }), krog);
  assert.deepEqual(izberiIdje(["prompts/system_prompt.md", "content/lessons/KEM-OS-8/nekovine.md", "content/lessons/MAT-OS-7/a.md"], { krog }), [...krog, "MAT-OS-7/a"], "brez podvojenih");
  assert.deepEqual(izberiIdje(["content/lessons/MAT-OS-7/a.md", "content/lessons/FIZ-OS-8/b.md"], { merljiv: (id) => id !== "MAT-OS-7/a" }), ["FIZ-OS-8/b"], "nemerljive izpusti");
  const veliko = Array.from({ length: 10 }, (_, i) => `content/lessons/MAT-OS-7/l${i}.md`);
  assert.equal(izberiIdje(veliko).length, MAX_PRIMEROV);
});

test("odločitev: tedenska meja, en zagon na objavo, nič spremenjenega", () => {
  const t = "2026-W46";
  const idji = ["MAT-OS-7/a"];
  assert.equal(odlociZagon({}, { objava: "c1", teden: t, idji }).ok, true);
  assert.equal(odlociZagon({}, { objava: "c1", teden: t, idji: [] }).ok, false);
  assert.match(odlociZagon({ objave: ["c1"] }, { objava: "c1", teden: t, idji }).razlog, /že obdelana/);
  assert.equal(odlociZagon({ teden: t, porabljeno_usd: MAX_TEDEN_USD - MAX_ZAGON_USD }, { objava: "c2", teden: t, idji }).ok, true, "točno do meje sme");
  const nad = odlociZagon({ teden: t, porabljeno_usd: MAX_TEDEN_USD - MAX_ZAGON_USD + 0.01 }, { objava: "c2", teden: t, idji });
  assert.equal(nad.ok, false);
  assert.match(nad.razlog, /tedenska meja/);
  assert.equal(odlociZagon({ teden: "2026-W45", porabljeno_usd: 15 }, { objava: "c2", teden: t, idji }).ok, true, "nov teden začne pri 0");
  assert.equal(porabaTedna({ teden: "2026-W45", porabljeno_usd: 15 }, t), 0);
});

test("zaženi: prvi zagon le izhodišče; nato meri samo spremenjeno, z mejo 1 $ na zagon in pravim ukazom", async () => {
  const { root, w, file, knjiga } = repo();
  const zagon = lazniZagon(0.42);
  const o = { root, file, knjiga, merljiv: vse, zagon, log() {}, now: ura("2026-11-12T10:00:00Z") };
  let r = await zaženi({ ...o, env: env("c0") });
  assert.equal(r.ok, false);
  assert.match(r.razlog, /prvi zagon/);
  assert.equal(zagon.klici.length, 0);

  r = await zaženi({ ...o, env: env("c1") });
  assert.equal(r.ok, false, "nič spremenjenega → preskok");
  assert.match(r.razlog, /ni spremenila/);
  assert.equal(zagon.klici.length, 0);

  w("content/lessons/MAT-OS-7/a.md", "a2");
  r = await zaženi({ ...o, env: env("c2") });
  assert.equal(r.ok, true);
  assert.equal(zagon.klici.length, 1);
  assert.deepEqual(zagon.klici[0].idji, ["MAT-OS-7/a"]);
  assert.equal(zagon.klici[0].maxUsd, MAX_ZAGON_USD, "skripta dobi --max-usd 1");
  assert.equal(PONOVI, 4);
  const s = preberiStanje(file);
  assert.equal(s.porabljeno_usd, 0, "rezervacija 1 $ odpade, dejanski strošek je v knjigi");
  assert.equal(porabaKnjige(knjiga, "2026-W46"), 0.42);
  assert.equal(s.zgodovina[0].stanje, "končano");
  assert.equal(s.zgodovina[0].primeri[0].id, "MAT-OS-7/a");

  // Sprememba prompta → zadnji krog iz docs/spremembe-prompta.md (vstavljeni merljiv sprejme vse).
  w("prompts/system_prompt.md", "p2");
  r = await zaženi({ ...o, env: env("c3") });
  assert.deepEqual(zagon.klici[1].idji, ["KEM-OS-8/formule-spojin", "KEM-OS-8/nekovine"]);
});

test("zaženi: največ en zagon na objavo, tudi po ponovnem zagonu strežnika in če se je prvi sesul", async () => {
  const { root, w, file, knjiga } = repo();
  const zagon = lazniZagon(null, { code: 1 }); // sesutje brez izida
  const o = { root, file, knjiga, merljiv: vse, zagon, log() {}, now: ura("2026-11-12T10:00:00Z") };
  await zaženi({ ...o, env: env("c0") });
  w("content/lessons/FIZ-OS-8/b.md", "b2");
  assert.equal((await zaženi({ ...o, env: env("c1") })).ok, true);
  assert.equal((await zaženi({ ...o, env: env("c1") })).ok, false);
  assert.equal((await zaženi({ ...o, env: env("c1") })).ok, false);
  assert.equal(zagon.klici.length, 1);
  const s = preberiStanje(file);
  assert.equal(s.porabljeno_usd, MAX_ZAGON_USD, "brez izida ostane rezerviran cel 1 $");
  assert.equal(s.zgodovina.find((z) => z.objava === "c1").stanje, "napaka");
});

test("zaženi: tedenska meja 15 $ zavrne zagon pred klicem; nov teden spet dovoli", async () => {
  const { root, w, file, knjiga } = repo();
  const zagon = lazniZagon(1); // vsak zagon porabi cel 1 $
  const o = { root, file, knjiga, merljiv: vse, zagon, log() {} };
  await zaženi({ ...o, env: env("c0"), now: ura("2026-11-10T10:00:00Z") });
  for (let i = 1; i <= MAX_TEDEN_USD + 2; i++) {
    w("content/lessons/MAT-OS-7/a.md", `a${i}`);
    await zaženi({ ...o, env: env(`c${i}`), now: ura("2026-11-12T10:00:00Z") });
  }
  assert.equal(zagon.klici.length, MAX_TEDEN_USD, "15 zagonov po 1 $, nato zavrnjeno");
  const s = preberiStanje(file);
  assert.equal(s.porabljeno_usd, 0, "rezervacije so odpadle");
  assert.equal(porabaKnjige(knjiga, "2026-W46"), MAX_TEDEN_USD);
  assert.match(s.zgodovina[0].razlog, /tedenska meja/);
  w("content/lessons/MAT-OS-7/a.md", "nov teden");
  assert.equal((await zaženi({ ...o, env: env("c-nov"), now: ura("2026-11-16T08:00:00Z") })).ok, true);
  assert.equal(preberiStanje(file).porabljeno_usd, 0);
});

test("zaženi: prekinjen zagon (objava ustavi proces) šteje cel 1 $ v tedensko porabo", async () => {
  const { root, w, file, knjiga } = repo();
  const o = { root, file, knjiga, merljiv: vse, log() {}, now: ura("2026-11-12T10:00:00Z") };
  await zaženi({ ...o, env: env("c0"), zagon: lazniZagon(0) });
  w("content/lessons/MAT-OS-7/a.md", "a2");
  // Zagon, ki se nikoli ne konča (proces ustavljen med meritvijo): rezervacija je že zapisana.
  zaženi({ ...o, env: env("c1"), zagon: () => new Promise(() => {}) });
  await new Promise((r) => setTimeout(r, 50));
  assert.equal(preberiStanje(file).porabljeno_usd, MAX_ZAGON_USD);
  w("content/lessons/MAT-OS-7/a.md", "a3");
  await zaženi({ ...o, env: env("c2"), zagon: lazniZagon(0.3) });
  const s = preberiStanje(file);
  assert.equal(s.zgodovina.find((z) => z.objava === "c1").stanje, "prekinjeno");
  assert.equal(s.porabljeno_usd, 1, "prekinjeni zagon: cel 1 $ ostane rezerviran");
  assert.equal(porabaKnjige(knjiga, "2026-W46"), 0.3);
});

test("zaženi: ročne meritve iz iste knjige štejejo v tedensko mejo 15 $", async () => {
  const { root, w, file, knjiga } = repo();
  const zagon = lazniZagon(0.5);
  const o = { root, file, knjiga, merljiv: vse, zagon, log() {}, now: ura("2026-11-12T10:00:00Z") };
  await zaženi({ ...o, env: env("c0") });
  // Ročni zagoni ta teden: 14,2 $ (zapisano po odgovorih) + en lanski teden, ki ne šteje.
  for (let i = 0; i < 142; i++) vpisiVKnjigo(knjiga, 0.1, { now: new Date("2026-11-11T09:00:00Z"), vir: "ročno" });
  vpisiVKnjigo(knjiga, 50, { now: new Date("2026-11-05T09:00:00Z"), vir: "ročno" });
  fs.appendFileSync(knjiga, '{"pretrgana vrst'); // pretrgana zadnja vrstica se izpusti
  assert.equal(Number(porabaKnjige(knjiga, "2026-W46").toFixed(4)), 14.2);
  w("content/lessons/MAT-OS-7/a.md", "a2");
  const r = await zaženi({ ...o, env: env("c1") });
  assert.equal(r.ok, false);
  assert.match(r.razlog, /tedenska meja: porabljeno 14,20/);
  assert.equal(zagon.klici.length, 0);
  // Neberljiva knjiga (npr. mapa namesto datoteke) zavrne zagon.
  assert.equal(porabaKnjige(path.dirname(knjiga), "2026-W46"), Infinity);
  assert.equal(odlociZagon({}, { objava: "x", teden: "2026-W46", idji: ["a/b"], knjiga: Infinity }).ok, false);
});

test("zaženi: pokvarjeno stanje → ni zagona, datoteka ostane nespremenjena (ne izgubi tedenske porabe)", async () => {
  const { root, w, file, knjiga } = repo();
  const zagon = lazniZagon(0.5);
  const o = { root, file, knjiga, merljiv: vse, zagon, log() {}, now: ura("2026-11-12T10:00:00Z") };
  await zaženi({ ...o, env: env("c0") });
  w("content/lessons/MAT-OS-7/a.md", "a2");
  fs.writeFileSync(file, '{"teden":"2026-W46","porabljeno_usd":3,');
  const r = await zaženi({ ...o, env: env("c1") });
  assert.equal(r.ok, false);
  assert.match(r.razlog, /pokvarjeno/);
  assert.equal(zagon.klici.length, 0);
  assert.equal(fs.readFileSync(file, "utf8"), '{"teden":"2026-W46","porabljeno_usd":3,');
  assert.equal(preberiStanje(file), null);
  fs.writeFileSync(file, "[]");
  assert.equal(preberiStanje(file), null);
  assert.deepEqual(preberiStanje(path.join(root, "ni.json")), {}, "manjkajoča datoteka = prvi zagon (le izhodišče, brez stroška)");
});

test("GET /api/admin/meritev-po-objavi: skrbnik vidi povzetek (besedilo in JSON brez odtisov), drugi 403", async () => {
  const { root, w, file, knjiga } = repo();
  process.env.EVKLID_DB = path.join(path.dirname(file), "evklid.db");
  // Končna točka računa »ta teden« po pravi uri, zato tudi zagon v testu teče zdaj (sicer test pade v naslednjem tednu).
  const zdaj = new Date();
  const o = { root, file, knjiga, merljiv: vse, log() {}, now: () => zdaj };
  await zaženi({ ...o, env: env("c0"), zagon: lazniZagon(0, { now: zdaj }) });
  w("content/lessons/MAT-OS-7/a.md", "a2");
  await zaženi({ ...o, env: env("abc1234567890"), zagon: lazniZagon(0.5, { now: zdaj }) });
  const { openDb } = await import("../../server/db.js");
  const { createApp } = await import("../../server/app.js");
  const app = createApp(openDb(":memory:"), { accounts: false, scheduler: false, backups: false });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}/api/admin/meritev-po-objavi`;
  try {
    const t = await fetch(base);
    assert.equal(t.status, 200);
    const besedilo = await t.text();
    assert.match(besedilo, /Meritev natančnosti po objavi/);
    assert.match(besedilo, /MAT-OS-7\/a: napaka 0, manjša 1, pravilno 3 od 4/);
    assert.match(besedilo, /0,50 \$ od 15 \$/);
    const j = await (await fetch(`${base}?json=1`)).json();
    assert.equal(j.meja_zagon_usd, 1);
    assert.equal(j.meja_teden_usd, 15);
    assert.equal(j.odtisi, undefined);
    // Zahteva od zunaj (prek posrednika) brez skrbniškega računa: 403.
    const zunaj = await fetch(base, { headers: { "x-forwarded-for": "1.2.3.4" } });
    assert.equal(zunaj.status, 403);
  } finally {
    server.close();
    delete process.env.EVKLID_DB;
  }
});

test("skripta v GitHubu: brez ključa ne naredi nič in nič ne zapiše", async () => {
  const { spawnSync } = await import("node:child_process");
  const dir = fs.mkdtempSync(path.join(tmpdir(), "meritev-ci-"));
  const env = { ...process.env, GITHUB_ACTIONS: "true", EVKLID_MERITEV_PO_OBJAVI: "1", ANTHROPIC_API_KEY: "", EVKLID_DB: path.join(dir, "evklid.db"), NODE_ENV: "" };
  delete env.GITHUB_STEP_SUMMARY;
  const r = spawnSync(process.execPath, ["--disable-warning=ExperimentalWarning", new URL("../../scripts/meritve/meritev-po-objavi.mjs", import.meta.url).pathname], { env, encoding: "utf8" });
  assert.equal(r.status, 0, r.stderr);
  assert.match(r.stdout, /izklopljena/);
  assert.deepEqual(fs.readdirSync(dir), [], "ni stanja ne knjige");
});

test("delovni tok: le main, brez PR, skrivnost le v koraku meritve, stanje se shrani vedno", () => {
  const y = fs.readFileSync(new URL("../../.github/workflows/meritev-po-objavi.yml", import.meta.url), "utf8");
  assert.doesNotMatch(y, /^\s+pull_request(_target)?:/m);
  assert.match(y, /if: github\.ref == 'refs\/heads\/main'/);
  assert.equal((y.match(/secrets\./g) || []).length, 1);
  assert.match(y, /cache\/save@[^\n]+\n\s+if: always\(\)/);
  const kljuci = [...y.matchAll(/^\s+key: (.+)$/gm)].map((m) => m[1]);
  assert.equal(kljuci.length, 2);
  assert.equal(kljuci[0], kljuci[1], "restore in save z istim ključem");
  assert.match(y, /restore-keys: meritev-po-objavi-\n/);
  assert.ok(kljuci[0].startsWith("meritev-po-objavi-"));
});

test("pravi zagon skripte: proces počaka na meritev (brez izhodne kode 13 in ubitega otroka)", async () => {
  const { spawnSync } = await import("node:child_process");
  const { root } = repo();
  // Nadomestna »meritev«: počaka 300 ms in zapiše izid; z child.unref() bi starš končal prej (koda 13) in jo ubil.
  fs.writeFileSync(path.join(root, "lazna-meritev.mjs"), `import fs from "node:fs";\nconst i = process.argv.indexOf("--izid-json");\nsetTimeout(() => fs.writeFileSync(process.argv[i + 1], "{}"), 300);\n`);
  const izid = path.join(root, "izid.json");
  const modul = new URL("../../server/pilot/meritev-po-objavi.js", import.meta.url).href;
  const koda = `const { zaženiSkripto } = await import(${JSON.stringify(modul)});
const r = await zaženiSkripto({ idji: ["X/y"], maxUsd: 1, izidFile: ${JSON.stringify(izid)}, logFile: ${JSON.stringify(path.join(root, "m.log"))}, root: ${JSON.stringify(root)}, skripta: "lazna-meritev.mjs" });
console.log(JSON.stringify(r));`;
  const p = spawnSync(process.execPath, ["--disable-warning=ExperimentalWarning", "--input-type=module", "-e", koda], { encoding: "utf8", timeout: 20000 });
  assert.equal(p.status, 0, p.stderr);
  assert.deepEqual(JSON.parse(p.stdout.trim()), { code: 0 });
  assert.ok(fs.existsSync(izid), "meritev je tekla do konca");
});

// Zagon, ki uspe (izhod 0), ocenjenih odgovorov pa je toliko, kot pove ocenjenih(id).
const zagonOcen = (ocenjenih, { razlog = "", usd = 0 } = {}) => {
  const klici = [];
  const fn = async (o) => {
    klici.push(o);
    fs.writeFileSync(o.izidFile, JSON.stringify({ strosek_usd: usd, ponovi: 4, ustavljeno_ob_meji: false, razlog_neocenjenih: razlog, primeri: o.idji.map((id) => ({ id, pogoj: "s", od: ocenjenih(id), napaka: 0, manjsa_napaka: 0, pravilno: ocenjenih(id), razlogi: [] })) }));
    return { code: 0 };
  };
  fn.klici = klici;
  return fn;
};
const A = "MAT-OS-7/a";
const B = "FIZ-OS-8/b";
const cakajo = (file) => Object.keys(preberiStanje(file).cakajo).sort();

test("AUDIT-382: uspešen zagon brez ocenjenih odgovorov je »ni izmerjeno«, lekcija ostane na seznamu do prave meritve", async () => {
  const { root, w, file, knjiga } = repo();
  const o = { root, file, knjiga, merljiv: vse, log() {}, now: ura("2026-12-29T10:00:00Z") };
  await zaženi({ ...o, env: env("c0") });
  assert.deepEqual(cakajo(file), [], "izhodišče: nič ne čaka");
  w("content/lessons/MAT-OS-7/a.md", "a2");
  w("content/lessons/FIZ-OS-8/b.md", "b2");
  await zaženi({ ...o, env: env("c1"), zagon: zagonOcen(() => 0, { razlog: "ponudnik AI je klice zavrnil: na računu ni dobroimetja" }) });
  let s = preberiStanje(file);
  assert.equal(s.zgodovina[0].stanje, "ni izmerjeno");
  assert.match(s.zgodovina[0].razlog, /ni dobroimetja/);
  assert.deepEqual(cakajo(file), [B, A]);
  let t = povzetekBesedilo(s);
  assert.match(t, /objava c1 · ni izmerjeno/);
  assert.match(t, /Čaka na meritev: 2/);
  assert.match(t, /MAT-OS-7\/a: ni izmerjeno \(ocenjenih odgovorov 0 od 4\)/);
  assert.doesNotMatch(t, /končano|od 0/);

  // Naslednja objava brez sprememb: poseben status, seznam ostane, zagona (in stroška) ni.
  const brez = zagonOcen(() => 4);
  await zaženi({ ...o, env: env("c2"), zagon: brez });
  assert.equal(brez.klici.length, 0, "čakajoče lekcije same ne sprožijo plačanega zagona");
  assert.equal(preberiStanje(file).zgodovina[0].stanje, "brez sprememb");
  assert.deepEqual(cakajo(file), [B, A]);

  // Delna meritev: imenovalec na lekcijo, neizmerjena ostane.
  w("content/lessons/MAT-OS-7/a.md", "a3");
  w("content/lessons/FIZ-OS-8/b.md", "b3");
  await zaženi({ ...o, env: env("c3"), zagon: zagonOcen((id) => (id === A ? 3 : 0), { usd: 0.2 }) });
  s = preberiStanje(file);
  assert.equal(s.zgodovina[0].stanje, "delno izmerjeno");
  assert.deepEqual(cakajo(file), [B]);
  assert.match(povzetekBesedilo(s), /MAT-OS-7\/a: napaka 0, manjša 0, pravilno 3 od 3 \(načrtovano 4\)/);
  w("content/lessons/FIZ-OS-8/b.md", "b4");
  await zaženi({ ...o, env: env("c4"), zagon: zagonOcen(() => 4) });
  assert.equal(preberiStanje(file).zgodovina[0].stanje, "končano");
  assert.deepEqual(cakajo(file), []);
});

test("AUDIT-382: tedenska meja, sesut zagon in peta lekcija ostanejo na seznamu; izbrisana lekcija ne", async () => {
  const { root, w, file, knjiga } = repo();
  const o = { root, file, knjiga, merljiv: vse, log() {}, now: ura("2026-12-29T10:00:00Z") };
  await zaženi({ ...o, env: env("c0") });
  vpisiVKnjigo(knjiga, MAX_TEDEN_USD, { now: new Date("2026-12-29T09:00:00Z") });
  w("content/lessons/MAT-OS-7/a.md", "a2");
  const z = zagonOcen(() => 4);
  await zaženi({ ...o, env: env("c1"), zagon: z });
  assert.match(preberiStanje(file).cakajo[A].razlog, /tedenska meja/);
  // Nov teden, ista vsebina: ni zagona, lekcija še vedno čaka.
  const nov = { ...o, now: ura("2027-01-04T10:00:00Z") };
  await zaženi({ ...nov, env: env("c2"), zagon: z });
  assert.equal(z.klici.length, 0);
  assert.deepEqual(cakajo(file), [A]);
  // Sesut zagon: skripta ne zapiše izida.
  w("content/lessons/FIZ-OS-8/b.md", "b2");
  await zaženi({ ...nov, env: env("c3"), zagon: lazniZagon(null, { code: 1 }) });
  assert.equal(preberiStanje(file).zgodovina[0].stanje, "napaka");
  assert.deepEqual(cakajo(file), [B, A]);
  fs.rmSync(path.join(root, "content/lessons/MAT-OS-7/a.md"));
  for (let i = 0; i < MAX_PRIMEROV + 1; i++) w(`content/lessons/KEM-SS-1/k${i}.md`, "k");
  await zaženi({ ...nov, env: env("c4"), zagon: z });
  assert.equal(z.klici[0].idji.length, MAX_PRIMEROV);
  assert.deepEqual(cakajo(file), [B, `KEM-SS-1/k${MAX_PRIMEROV}`]);
});

test("AUDIT-382: ročni zagon »cakajoce« izmeri čakajoče v istih mejah in novih sprememb ne pogoltne", async () => {
  const { root, w, file, knjiga } = repo();
  const o = { root, file, knjiga, merljiv: vse, log() {}, now: ura("2026-12-29T10:00:00Z") };
  const rocno = (id) => ({ ...env("c1"), EVKLID_MERITEV_CAKAJOCE: "1", GITHUB_RUN_ID: id });
  await zaženi({ ...o, env: env("c0") });
  w("content/lessons/MAT-OS-7/a.md", "a2");
  await zaženi({ ...o, env: env("c1"), zagon: zagonOcen(() => 0) });
  w("content/lessons/FIZ-OS-8/b.md", "b2"); // še neobdelana sprememba
  const z = zagonOcen(() => 4, { usd: 0.3 });
  const r = await zaženi({ ...o, env: rocno("77"), zagon: z });
  assert.equal(r.ok, true);
  assert.deepEqual(z.klici.map((k) => k.idji), [[A]]);
  assert.equal(z.klici[0].maxUsd, MAX_ZAGON_USD);
  assert.deepEqual(cakajo(file), []);
  await zaženi({ ...o, env: rocno("77"), zagon: z });
  await zaženi({ ...o, env: rocno("78"), zagon: z });
  assert.equal(z.klici.length, 1, "isti zagon ali prazen seznam ne meri");
  await zaženi({ ...o, env: env("c2"), zagon: z });
  assert.deepEqual(z.klici[1].idji, [B], "spremembo izmeri naslednja objava");
  // Tedenska meja velja tudi za ročni zagon.
  w("content/lessons/MAT-OS-7/a.md", "a3");
  await zaženi({ ...o, env: env("c3"), zagon: zagonOcen(() => 0) });
  vpisiVKnjigo(knjiga, MAX_TEDEN_USD, { now: new Date("2026-12-29T09:00:00Z") });
  assert.equal((await zaženi({ ...o, env: rocno("79"), zagon: z })).ok, false);
  assert.equal(z.klici.length, 2);
  assert.deepEqual(cakajo(file), [A]);
});

test("AUDIT-382: stara zgodovina s »končano« in 0 ocenjenimi se pokaže kot neizmerjena in napolni seznam", async () => {
  const { root, file, knjiga } = repo();
  const o = { root, file, knjiga, merljiv: vse, log() {}, now: ura("2026-12-29T10:00:00Z") };
  await zaženi({ ...o, env: env("c0") });
  const p = (id, od) => ({ id, pogoj: "s", od, napaka: 0, manjsa_napaka: 0, pravilno: od, razlogi: [] });
  const z = (objava, stanje, primeri, razlog = "", idji = primeri.map((x) => x.id)) => ({ cas: "2026-12-20T10:00:00.000Z", objava, teden: "2026-W51", idji, stanje, razlog, strosek_usd: 0, primeri });
  const s = preberiStanje(file);
  delete s.cakajo;
  s.zgodovina = [z("n3", "končano", [p(B, 4)]), z("n2", "končano", [p(A, 0), p("STARO/izbrisana", 0)]), z("n1", "končano", [p(A, 4), p(B, 0)])];
  assert.match(povzetekBesedilo(s), /objava n2 · ni izmerjeno[\s\S]*objava n1 · delno izmerjeno/);
  fs.writeFileSync(file, JSON.stringify(s));
  await zaženi({ ...o, env: env("c0") }); // tudi ob že obdelani objavi (tedenski tek)
  assert.deepEqual(cakajo(file), [A]);
  assert.doesNotMatch(povzetekBesedilo(preberiStanje(file)), /morda ni popoln/);
  // Star zapis, ki je dosegel mejo štirih lekcij: povzetek pove, da seznam morda ni popoln.
  s.zgodovina[1].idji = [A, "KEM-SS-1/x1", "KEM-SS-1/x2", "KEM-SS-1/x3"];
  fs.writeFileSync(file, JSON.stringify(s));
  await zaženi({ ...o, env: env("c0") });
  assert.match(povzetekBesedilo(preberiStanje(file)), /morda ni popoln/);
  // Lekcija, ki je ni več mogoče meriti, ne čaka večno.
  await zaženi({ ...o, env: env("c0"), merljiv: (id) => id !== A });
  assert.deepEqual(cakajo(file), []);
});

test("AUDIT-382: po sesutih ročnih zagonih pridejo na vrsto tudi druge lekcije; neizmerljiva sprememba ni »brez sprememb«", async () => {
  const { root, w, file, knjiga } = repo();
  const o = { root, file, knjiga, merljiv: (id) => id.startsWith("KEM-SS-1/"), log() {}, now: ura("2026-12-29T10:00:00Z") };
  await zaženi({ ...o, env: env("c0") });
  for (let i = 0; i < 6; i++) w(`content/lessons/KEM-SS-1/k${i}.md`, "k");
  await zaženi({ ...o, env: env("c1"), zagon: zagonOcen(() => 0) });
  const izbrani = new Set();
  for (const id of ["1", "2"]) {
    const z = lazniZagon(null, { code: 1 });
    await zaženi({ ...o, env: { ...env("c1"), EVKLID_MERITEV_CAKAJOCE: "1", GITHUB_RUN_ID: id }, zagon: z });
    z.klici[0].idji.forEach((x) => izbrani.add(x));
  }
  assert.equal(izbrani.size, 6);
  w("content/lessons/MAT-OS-7/a.md", "a2");
  await zaženi({ ...o, env: env("c2") });
  assert.equal(preberiStanje(file).zgodovina[0].stanje, "brez merljivih sprememb");
});

test("AUDIT-382: razlog neocenjenih odgovorov je razumljiv", () => {
  assert.equal(razlogNeocenjenih([]), "");
  assert.match(razlogNeocenjenih(["napaka klica: klepet 200: event: error", "napaka klica: klepet 429: {\"error\":\"Inštruktor je za nekaj minut nedosegljiv (dobroimetje za AI je porabljeno).", "napaka klica: klepet 429: dobroimetje za AI je porabljeno"]), /ni dobroimetja/);
  assert.match(razlogNeocenjenih(["napaka klica: klepet 429: počakaj"]), /429/);
  assert.match(razlogNeocenjenih(["napaka klica: fetch failed"]), /dosegljiv/);
  assert.match(razlogNeocenjenih(["napaka klica: klepet 503: "]), /dosegljiv/);
  // Besedilo ocenjevalca s številko ni napaka ponudnika; napaka iz toka je v eni vrstici.
  assert.equal(razlogNeocenjenih(["Masa je 500 g, zato je odgovor nejasen", "429 J ni prav"]), "ocenjevalec ni vrnil veljavne ocene");
  assert.equal(razlogNeocenjenih(['napaka klica: klepet 200: event: error\ndata: {"error":"Ups, nekaj je šlo narobe.","code":1}']), "klic ni uspel: Ups, nekaj je šlo narobe.");
  assert.equal(opozoriloZagona({ ok: false, razlog: "ta objava je že obdelana (največ en zagon na objavo)" }), "", "ponovljen commit ne ponovi opozorila");
  assert.match(opozoriloZagona({ ok: false, razlog: "tedenska meja: porabljeno 15,00 $" }), /^ni izmerjeno: tedenska meja/);
  assert.equal(opozoriloZagona({ ok: true, vnos: { stanje: "končano", razlog: "" } }), "");
  assert.match(opozoriloZagona({ ok: true, vnos: { stanje: "napaka", razlog: "skripta ni zapisala izida" } }), /^napaka: skripta/);
  assert.deepEqual(pokritost([], [A]), { izmerjeni: [], neizmerjeni: [A], stanje: "ni izmerjeno" });
});
