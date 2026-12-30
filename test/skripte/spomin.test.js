// Trajni projektni spomin (scripts/spomin.mjs, j 30. 12. 2026): odločitve in delovni zapisi se ne smejo izgubiti ne ob hkratnem
// pisanju ne ob prekinitvi, predlog ne sme postati odobritev, skrivnost ne sme v javni repozitorij. Začasna repozitorija Git, brez omrežja.
import { test, before, after } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { razcleni, sestavi, tajno } from "../../scripts/spomin/format.mjs";
import { napakeZapisa, napakeRegistra, prekrij, lokalne } from "../../scripts/spomin/odlocitve.mjs";
import { posodobi, zastarela } from "../../scripts/spomin/niti.mjs";
import { strani, odprteNapake } from "../../scripts/spomin/zivo.mjs";
import { glede } from "../../scripts/spomin/preveri.mjs";
import { zastarele } from "../../scripts/spomin/dokumenti.mjs";
import { KOREN, SKRIPT, tmp, izvor, pripravi, pospravi, g, okolje, sp, spHkrati, klon, naZivi, ODL, NIT, adr } from "../pomocniki/spomin-repo.js";

before(pripravi);
after(pospravi);

test("spomin: dve niti hkrati dobita različni številki in noben zapis se ne izgubi", async () => {
  const [a, b, c] = ["h1", "h2", "h3"].map(klon);
  const izidi = await Promise.all([[a, "Prva"], [b, "Druga"], [c, "Tretja"]].map(([k, n]) => spHkrati(k, ODL(n))));
  for (const i of izidi) { assert.equal(i.koda, 0, i.izpis); assert.match(i.izpis, /TRAJNO SHRANJENO: ADR-\d{6}/); }
  const idji = izidi.map((i) => i.izpis.match(/ADR-\d{6}/)[0]);
  assert.equal(new Set(idji).size, 3, idji.join());
  for (const id of idji) assert.ok(naZivi(`docs/wiki/spomin/cakajo/${id}.md`), id);
  assert.ok(fs.existsSync(path.join(a, `docs/wiki/odlocitve/${idji[0]}.md`)), "ista datoteka je v delovni mapi za PR");
});

test("spomin: nova odločitev je takoj vidna drugi niti, nadomeščena takoj preneha veljati", () => {
  const [a, b] = ["v1", "v2"].map(klon);
  const stara = sp(a, ODL("Stara")).izpis.match(/ADR-\d{6}/)[0];
  assert.equal(sp(b, ["zapisi", "Nit B", ...NIT]).koda, 0);
  const nova = sp(a, ODL("Nova", ["--nadomesca", stara])).izpis.match(/ADR-\d{6}/)[0];
  const z = sp(b, ["zacni", "Nit B"]).izpis;
  assert.match(z, new RegExp(`${nova} \\[VELJAVNO`));
  assert.match(z, new RegExp(`${stara} \\[NADOMEŠČENO[\\s\\S]*?nadomešča jo ${nova}`));
  assert.match(fs.readFileSync(path.join(a, `docs/wiki/odlocitve/${stara}.md`), "utf8"), /stanje: NADOMEŠČENO/);
});

test("spomin: odločitev s podvojenim ključem, brez dokaza ali s predlogom kot odobritvijo je zavrnjena", () => {
  const a = klon("z1");
  assert.equal(sp(a, ODL("Meja", ["--kljuc", "meja-test"])).koda, 0);
  const dvojna = sp(a, ODL("Druga meja", ["--kljuc", "meja-test"]));
  assert.equal(dvojna.koda, 2); assert.match(dvojna.izpis, /že velja ADR-/);
  const brez = ODL("Brez dokaza"); brez[brez.indexOf("--odobritev") + 1] = "NEPREVERJENO";
  assert.match(sp(a, brez).izpis, /NI SHRANJENO[\s\S]*brez dokaza odobritve/);
  assert.match(sp(a, ODL("Predlog", ["--stanje", "PREDLAGANO"])).izpis, /predlog ni odobritev/);
  assert.match(sp(a, ["odlocitev", "Samo naslov"]).izpis, /Manjka: --tema.*NEPREVERJENO; ne ugibaj/s);
});

test("spomin: skrivnosti in osebni podatki ne pridejo na javno vejo", () => {
  const a = klon("s1");
  const kljuc = ["sk", "ant", "api03", "A".repeat(40)].join("-");
  const r = sp(a, ["zapisi", "Skrivna", ...NIT, "--ugotovitev", `ključ ${kljuc}`]);
  assert.equal(r.koda, 2); assert.match(r.izpis, /repozitorij je javen/);
  assert.equal(naZivi("docs/wiki/spomin/niti/skrivna.md"), null);
  assert.ok(tajno("piši na ime.priimek@gmail.com").length && tajno("tel. 041 123 456").length);
  assert.deepEqual(tajno("PR #1698, commit 6a9893b9, 30. 12. 2026 ob 04:40, AUDIT-275"), []);
});

test("spomin: brez povezave ukaz pove, da zapis NI trajen, in ne pusti lokalne datoteke", () => {
  const a = klon("n1");
  g(a, "remote", "set-url", "origin", path.join(tmp, "ni-ga.git"));
  const hitro = { SPOMIN_POSKUSOV: "2" };
  const r = sp(a, ["zapisi", "Brez mreže", ...NIT], hitro);
  assert.equal(r.koda, 2); assert.match(r.izpis, /NI TRAJNO SHRANJENO/); assert.doesNotMatch(r.izpis, /^TRAJNO/m);
  assert.equal(sp(a, ODL("Izgubljena"), hitro).koda, 2);
  assert.equal(lokalne(a).length, 0);
});

// Štiri prekinitve iz naročila: sredi naloge, po neuspelem testu, po odobritvi j, pred združitvijo PR. Nadaljuje svež klon.
test("spomin: po prekinitvi svež klon iz zapisa dobi stanje, neuspeh, odobritev, PR in naslednji korak", () => {
  const a = klon("p1");
  sp(a, ["zapisi", "Prekinjena", "--narocilo", "Popravi izračun", "--zdaj", "Popravljam", "--naslednji", "Dodaj test za 0"]);
  fs.writeFileSync(path.join(a, "docs/nedokoncano.md"), "x");
  sp(a, ["zapisi", "Prekinjena", "--test", "sodba.test.js PADE: 3 od 40", "--poskus", "zaokroževanje na 6 mest ne reši", "--naslednji", "Popravi primerjavo z nič"]);
  sp(a, ["zapisi", "Prekinjena", "--odobritev", "j, kartica 10:00: »Združi, ko je zeleno«, velja samo za PR 77", "--pr", "77", "--caka", "nič razen CI"]);
  const { izpis } = sp(klon("p2"), ["zacni", "Prekinjena"]);
  for (const r of [/Popravi izračun/, /## Naslednji korak\n\nPopravi primerjavo z nič/, /PADE: 3 od 40/, /zaokroževanje na 6 mest/, /velja samo za PR 77/, /PR 77/, /docs\/nedokoncano\.md/, /DEJANSKO STANJE/]) assert.match(izpis, r);
  assert.match(sp(a, ["zapisi", "Prekinjena", "--reseno", "razen CI"]).izpis, /TRAJNO/);
  assert.doesNotMatch(naZivi("docs/wiki/spomin/niti/prekinjena.md"), /## Čaka j/);
});

test("spomin: končana nit gre v arhiv brez izgube zgodovine", () => {
  const a = klon("k1");
  sp(a, ["zapisi", "Končna", ...NIT, "--opravljeno", "vse"]);
  assert.equal(sp(a, ["zapisi", "Končna", "--stanje", "KONČANA"]).koda, 0);
  assert.equal(naZivi("docs/wiki/spomin/niti/koncna.md"), null);
  assert.match(naZivi("docs/wiki/spomin/niti/arhiv/koncna.md"), /Naredi X[\s\S]*vse/);
});

test("spomin: osveži umakne iz čakalnice samo zapis, ki je že na main, in brez spremembe ne naredi commita", () => {
  const a = klon("o1");
  const id = sp(a, ODL("Gre na main")).izpis.match(/ADR-\d{6}/)[0];
  g(a, "add", "."); g(a, "commit", "-qm", "adr"); g(a, "push", "-q", "origin", "HEAD:main");
  const druga = sp(a, ODL("Še čaka")).izpis.match(/ADR-\d{6}/)[0];
  assert.equal(sp(a, ["osvezi"]).koda, 0);
  assert.equal(naZivi(`docs/wiki/spomin/cakajo/${id}.md`), null);
  assert.ok(naZivi(`docs/wiki/spomin/cakajo/${druga}.md`));
  const prej = g(izvor, "rev-parse", "ziva");
  assert.match(sp(a, ["osvezi"]).izpis, /brez commita/);
  assert.equal(g(izvor, "rev-parse", "ziva"), prej);
  assert.match(naZivi("docs/wiki/spomin/BLOKADE.md"), /AUDIT-001/);
});

test("spomin: register najde podvojene številke, krog, manjkajočo zamenjavo in dve nasprotni veljavni", () => {
  const n = (...z) => napakeRegistra(z).join("\n");
  assert.equal(n(adr("ADR-000001"), adr("ADR-000002")), "");
  assert.match(n(adr("ADR-000001"), adr("ADR-000001")), /podvojen/);
  assert.match(n(adr("ADR-000001", { kljuc: "k" }), adr("ADR-000002", { kljuc: "k" })), /dve veljavni/);
  assert.match(n(adr("ADR-000001", { nadomesca: ["ADR-000009"] })), /neobstoječ/);
  assert.match(n(adr("ADR-000001"), adr("ADR-000002", { nadomesca: ["ADR-000001"] })), /je še VELJAVNO/);
  assert.match(n(adr("ADR-000001", { nadomesca: ["ADR-000002"], nadomescena_z: ["ADR-000002"], stanje: "NADOMEŠČENO" }), adr("ADR-000002", { nadomesca: ["ADR-000001"], nadomescena_z: ["ADR-000001"], stanje: "NADOMEŠČENO" })), /krog/);
  for (const [m, re] of [[{ vir: "" }, /brez vira/], [{ stanje: "MORDA" }, /neveljavno stanje/], [{ izvedba: "SKORAJ" }, /neveljavna izvedba/], [{ vrsta: "polna" }, /manjka razdelek/]]) assert.match(napakeZapisa(adr("ADR-000001", m)).join("\n"), re);
  const p = prekrij([adr("ADR-000001")], [adr("ADR-000002", { nadomesca: ["ADR-000001"], stanje: "PREDLAGANO", potrdil: "nihče" })]);
  assert.equal(p[0].meta.stanje, "VELJAVNO", "predlog ne razveljavi potrjene odločitve");
});

test("spomin: zapis niti ne podvaja, dolge sezname prestavi v dnevnik in zazna zastarel zapis", () => {
  let b = posodobi(null, "N", { narocilo: "x", naslednji: "y", opravljeno: "a" }, { cas: "2026-12-01T10:00Z" }).besedilo;
  b = posodobi(b, "N", { opravljeno: "a" }, { cas: "2026-12-01T11:00Z" }).besedilo;
  assert.equal(b.match(/: a$/gm).length, 1);
  const r = posodobi(b, "N", { opravljeno: Array.from({ length: 30 }, (_, i) => `k${i}`) }, { cas: "2026-12-01T12:00Z" });
  assert.equal([...r.besedilo.matchAll(/: k\d+$/gm)].length + r.arhiv.filter((x) => /: k\d+$/.test(x)).length, 30);
  const z = { meta: { stanje: "DEJAVNA", posodobljeno: "2026-12-01T12:00Z" } };
  assert.equal(zastarela(z, Date.parse("2026-12-03T11:00Z")), false);
  assert.equal(zastarela(z, Date.parse("2026-12-03T13:00Z")), true);
});

test("spomin: opozorila povedo za združen PR brez posodobljene odločitve in dolgo čakanje", () => {
  const s = strani({ niti: [], main: [adr("ADR-000001", { izvedba: "PR ODPRT", pr: ["5"] })], cakajo: [adr("ADR-000002")], register: "", github: { pri: [], zdruzeni: new Map([["5", "združen 2. 12. 2026"]]), objavljeno: null }, mainCommit: "abc", zdaj: Date.parse("2026-12-30T00:00Z") });
  const o = s["docs/wiki/spomin/OPOZORILA.md"];
  assert.match(o, /ADR-000001.*PR #5 je združen/); assert.match(o, /ADR-000002.*7 dni/);
  assert.equal(odprteNapake("| AUDIT-1 | P1 | a | b | c | ZAKLJUČENO | d | e | |\n| AUDIT-2 | P0 | a | b | c | NOVO | d | e | |").length, 1);
});

test("spomin: glava YAML preživi branje in pisanje tudi s posebnimi znaki", () => {
  const m = { id: "ADR-000001", naslov: 'Meja: »5 %« # ni komentar, "ja"', pr: ["1", "2"] };
  assert.deepEqual(razcleni(sestavi(m, "# x")).meta, m);
});

// Pravi register repozitorija: napaka tu ustavi PR (popravi zapis ali poženi `node scripts/spomin.mjs ustvari`).
test("spomin: register odločitev v docs/wiki/odlocitve je veljaven in samodejne strani so sveže", () => {
  const z = lokalne(KOREN);
  assert.ok(z.length >= 150, `odločitev je ${z.length}; stara odločitev se nikoli ne izbriše`);
  assert.deepEqual([...z.flatMap(napakeZapisa), ...napakeRegistra(z)], []);
  assert.deepEqual(zastarele(KOREN), [], "poženi node scripts/spomin.mjs ustvari");
  const o = glede(KOREN);
  assert.deepEqual(o.napake, []);
  if (process.env.GITHUB_EVENT_NAME === "pull_request") assert.ok(o.znana, "testi.yml: checkout potrebuje fetch-depth: 2");
});

test("spomin: kljuke kažejo na obstoječ ukaz, izpis pred kompakcijo in po njej vodi k zapisu", () => {
  const n = JSON.parse(fs.readFileSync(path.join(KOREN, ".claude/settings.json"), "utf8"));
  assert.deepEqual(Object.keys(n.hooks).sort(), ["PreCompact", "SessionStart"]);
  for (const d of ["PreCompact", "SessionStart"]) {
    const r = spawnSync(process.execPath, [SKRIPT, "kljuka"], { input: JSON.stringify({ hook_event_name: d, source: "compact" }), encoding: "utf8", env: okolje(KOREN) });
    assert.equal(r.status, 0); assert.match(r.stdout, /spomin\.mjs zacni/); assert.ok(r.stdout.length < 10000);
  }
});

test("spomin: delovni tok piše samo na živo vejo in ne more sprožiti zanke", () => {
  const t = fs.readFileSync(path.join(KOREN, ".github/workflows/spomin.yml"), "utf8");
  assert.match(t, /permissions:\n {2}contents: write\n {2}pull-requests: read\n {2}checks: read\n/);
  assert.match(t, /branches: \[main\]/); assert.doesNotMatch(t, /git push|ANTHROPIC|secrets\.(?!GITHUB_TOKEN)/);
  assert.match(fs.readFileSync(path.join(KOREN, "scripts/spomin/ziva-veja.mjs"), "utf8"), /\[skip ci\]/);
  for (const [, u] of t.matchAll(/uses: (\S+)/g)) assert.match(u, /@[0-9a-f]{40}$/);
});
