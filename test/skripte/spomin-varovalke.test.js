// Projektni spomin, najdbe neodvisnega pregleda 30. 12. 2026: vsaka je tu ponovljena. Zapis, ki ga je orodje potrdilo s
// TRAJNO SHRANJENO, se ne sme izgubiti, in nič nepotrjenega ne sme postati zavezujoče.
import { test, before, after } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { razcleni, tajno, ocisti, razdelki } from "../../scripts/spomin/format.mjs";
import { napakeZapisa, napakeRegistra, prekrij, pokriva } from "../../scripts/spomin/odlocitve.mjs";
import { posodobi } from "../../scripts/spomin/niti.mjs";
import { dopolniGithub, nitiIzKoordinacije, strani } from "../../scripts/spomin/zivo.mjs";
import { tmp, izvor, pripravi, pospravi, g, sp, klon, naZivi, ODL, NIT, adr } from "../pomocniki/spomin-repo.js";

before(pripravi);
after(pospravi);
const idIz = (r) => { assert.equal(r.koda, 0, r.izpis); return r.izpis.match(/ADR-\d{6}/)[0]; };
const cakajoci = (id) => naZivi(`docs/wiki/spomin/cakajo/${id}.md`);
const zdruzi = (k, sporocilo) => { g(k, "add", "-A"); g(k, "commit", "-qm", sporocilo); g(k, "pull", "-q", "--no-edit", "--no-rebase", "origin", "main"); g(k, "push", "-q", "origin", "HEAD:main"); };
const zamenjaj = (a, polje, v) => a.map((x, i) => (a[i - 1] === polje ? v : x));

test("varovalke: številka, ki je medtem prišla na main in odšla iz čakalnice, se ne dodeli znova", () => {
  const [a, b] = ["st1", "st2"].map(klon);
  const prva = idIz(sp(a, ODL("Prva na main")));
  zdruzi(a, "prva");
  sp(a, ["osvezi"]);
  assert.equal(cakajoci(prva), null, "umaknjena, ker je na main");
  // b ima star main (klon pred združitvijo): brez svežega branja main bi dobil isto številko.
  const druga = idIz(sp(b, ODL("Druga iz stare kopije")));
  assert.notEqual(druga, prva);
  assert.ok(cakajoci(druga));
});

test("varovalke: popravek druge niti preživi združitev in nadomestitev", () => {
  const [a, b, c] = ["pop1", "pop2", "pop3"].map(klon);
  const id = idIz(sp(a, ODL("Skupna")));
  assert.equal(sp(b, ["popravi", id, "--pr", "55"]).koda, 0);
  zdruzi(a, "skupna brez PR 55");
  sp(a, ["osvezi"]);
  assert.match(cakajoci(id), /pr: \["55"\]/, "main nima PR 55, zato zapis še čaka");
  const nova = idIz(sp(c, ODL("Naslednica", ["--nadomesca", id])));
  const lokalna = fs.readFileSync(path.join(c, `docs/wiki/odlocitve/${id}.md`), "utf8");
  assert.match(lokalna, /NADOMEŠČENO/); assert.match(lokalna, /"55"/, "nadomeščena gre v PR v najnovejši različici");
  // Obe veji sta spremenili isti ADR: spor razreši `prevzemi`, nadomestitev znova zapiše `ustvari`.
  g(c, "add", "-A"); g(c, "commit", "-qm", "naslednica");
  assert.throws(() => g(c, "pull", "-q", "--no-edit", "--no-rebase", "origin", "main"));
  assert.equal(sp(c, ["prevzemi", id]).koda, 0);
  g(c, "add", "-A"); g(c, "commit", "-qm", "spor razrešen"); g(c, "push", "-q", "origin", "HEAD:main");
  sp(c, ["osvezi"]);
  assert.equal(cakajoci(id), null); assert.equal(cakajoci(nova), null);
  const naMain = g(izvor, "show", `main:docs/wiki/odlocitve/${id}.md`);
  assert.match(naMain, /"55"/); assert.match(naMain, /NADOMEŠČENO/);
});

test("varovalke: prevzemi združi podatke iz čakalnice in z main", () => {
  const [a, b] = ["pre1", "pre2"].map(klon);
  const id = idIz(sp(a, ODL("Za prevzem")));
  sp(b, ["popravi", id, "--pr", "71"]);
  const pot = path.join(a, `docs/wiki/odlocitve/${id}.md`);
  fs.writeFileSync(pot, fs.readFileSync(pot, "utf8").replace(/spremenjeno: .*/, "spremenjeno: 2099-01-01T00:00Z\npr: [\"72\"]"));
  zdruzi(a, "ročna sprememba");
  sp(a, ["osvezi"]);
  assert.ok(cakajoci(id), "PR 71 na main manjka");
  assert.equal(sp(a, ["prevzemi", id]).koda, 0);
  const z = razcleni(fs.readFileSync(pot, "utf8")).meta;
  assert.deepEqual([...z.pr].sort(), ["71", "72"]);
});

test("varovalke: zacni ne spremeni zapisa, iz katerega nit nadaljuje", () => {
  const a = klon("zac1");
  g(a, "checkout", "-qb", "claude/delo");
  fs.writeFileSync(path.join(a, "docs/nedokoncano.md"), "x");
  assert.equal(sp(a, ["zapisi", "Bralka", ...NIT]).koda, 0);
  const prej = razcleni(naZivi("docs/wiki/spomin/niti/bralka.md"));
  assert.match(sp(klon("zac2"), ["zacni", "Bralka"]).izpis, /docs\/nedokoncano\.md/);
  const po = razcleni(naZivi("docs/wiki/spomin/niti/bralka.md"));
  assert.equal(po.telo, prej.telo);
  assert.deepEqual({ ...po.meta, prebral: "" }, { ...prej.meta, prebral: "" });
  assert.equal(po.meta.veja, "claude/delo");
});

test("varovalke: zacni pokaže veljavno zaporo združitev in zaključeno nit", () => {
  const a = klon("zap1");
  g(a, "fetch", "-q", "origin", "ziva"); g(a, "checkout", "-qb", "ziva", "origin/ziva");
  fs.writeFileSync(path.join(a, "docs/koordinacija-stanje.md"), "# K\n\n## Začasna zapora združitev\n\nNe združujte.\n\n## Drugo\n\nx\n");
  g(a, "add", "."); g(a, "commit", "-qm", "zapora"); g(a, "push", "-q", "origin", "ziva"); g(a, "checkout", "-q", "main");
  sp(a, ["zapisi", "Zaključena", ...NIT, "--stanje", "KONČANA"]);
  const { izpis } = sp(a, ["zacni", "Zaključena"]);
  assert.match(izpis, /Ne združujte\./); assert.doesNotMatch(izpis, /## Drugo/);
  assert.match(izpis, /bila zaključena/); assert.doesNotMatch(izpis, /NOVA NIT/);
});

test("varovalke: ograja kode ali naslov v vnosu ne pogoltne drugih razdelkov", () => {
  const a = klon("ogr1");
  assert.equal(sp(a, ["zapisi", "Ograja", "--narocilo", "x", "--zdaj", "y", "--naslednji", "poženi\n```\nnpm test\n## Ne razdelek", "--caka", "kartica A", "--blokada", "ključ", "--odobritev", "j: da"]).koda, 0);
  assert.equal(sp(a, ["zapisi", "Ograja", "--naslednji", "novo"]).koda, 0);
  const r = razdelki(razcleni(naZivi("docs/wiki/spomin/niti/ograja.md")).telo);
  assert.equal(r.get("Naslednji korak"), "novo");
  assert.match(r.get("Čaka j"), /kartica A/); assert.match(r.get("Blokade"), /ključ/); assert.match(r.get("Odobritve"), /j: da/);
  assert.equal(ocisti("~~~js\n# a\n#523"), "'''js\n### a\n#523");
});

test("varovalke: nepotrjena odločitev ne zavezuje in j se ne pripiše brez dokaza", () => {
  const a = klon("nep1");
  const meta = (r) => razcleni(cakajoci(idIz(r))).meta;
  for (const p of ["nihce", "NEPREVERJENO", "nepreverjeno"]) {
    const m = meta(sp(a, zamenjaj(zamenjaj(ODL(`Predlog ${p}`), "--potrdil", p), "--odobritev", "ni")));
    assert.equal(m.stanje, "ČAKA NA ODOBRITEV"); assert.equal(m.potrdil, "nihče"); assert.equal(m.predlagal, "NEPREVERJENO");
  }
  assert.match(sp(a, zamenjaj(ODL("Jakob"), "--potrdil", "Jakob")).izpis, /--potrdil je lahko samo/);
  assert.equal(sp(a, zamenjaj([...ODL("Izsiljena"), "--stanje", "VELJAVNO"], "--potrdil", "NEPREVERJENO")).koda, 2);
  assert.match(sp(a, zamenjaj(ODL("Čaka"), "--odobritev", "čaka na kartico")).izpis, /brez dokaza odobritve/);
  const id = idIz(sp(a, zamenjaj(zamenjaj(ODL("Predlog za kartico"), "--potrdil", "nihče"), "--odobritev", "čaka na kartico")));
  assert.match(sp(a, ["popravi", id, "--stanje", "VELJAVNO", "--potrdil", "j"]).izpis, /zahteva --odobritev/);
  assert.equal(sp(a, ["popravi", id, "--stanje", "VELJAVNO", "--potrdil", "j", "--odobritev", "kartica 10.00: »Da«"]).koda, 0);
  assert.match(sp(a, ["popravi", id, "--stanje", "PREKLICANO"]).izpis, /zahteva --odobritev/);
  const nit = sp(a, zamenjaj(ODL("Nit razveljavi j", ["--nadomesca", id]), "--potrdil", "nit"));
  assert.equal(nit.koda, 2); assert.match(nit.izpis, /ne more nadomestiti/);
  assert.match(sp(a, ["popravi", id, "--nadomescena", "ADR-999999"]).izpis, /neobstoječ/);
});

test("varovalke: nadomeščena odločitev ne oživi, ko je nadomeščena tudi njena naslednica", () => {
  const v = prekrij([adr("ADR-000001"), adr("ADR-000002", { nadomesca: ["ADR-000001"], stanje: "NADOMEŠČENO", nadomescena_z: ["ADR-000003"] }), adr("ADR-000003", { nadomesca: ["ADR-000002"] })]);
  assert.deepEqual(v.map((z) => z.meta.stanje), ["NADOMEŠČENO", "NADOMEŠČENO", "VELJAVNO"]);
  const nit = prekrij([adr("ADR-000001"), adr("ADR-000002", { nadomesca: ["ADR-000001"], potrdil: "nit" })]);
  assert.equal(nit[0].meta.stanje, "VELJAVNO");
  assert.match(napakeRegistra(nit).join(), /ne more nadomestiti/);
  assert.match(napakeZapisa(adr("ADR-000001", { potrdil: "Jakob" })).join(), /ni dovoljen/);
});

test("varovalke: umik iz čakalnice zahteva vsebino, ne samo številke in časa", () => {
  const a = adr("ADR-000001"), novejsi = { spremenjeno: "2026-12-02T10:00Z" };
  assert.equal(pokriva(a, a), true);
  assert.equal(pokriva(undefined, a), false);
  assert.equal(pokriva(adr("ADR-000001", { naslov: "Tuja z isto številko", ...novejsi }), a), false);
  assert.equal(pokriva(adr("ADR-000001", { izvedba: "OBJAVLJENO" }), a), false, "isti čas, druga vsebina");
  assert.equal(pokriva(adr("ADR-000001", novejsi), adr("ADR-000001", { pr: ["5"] })), false);
  assert.equal(pokriva(adr("ADR-000001", { pr: ["5", "6"], ...novejsi }), adr("ADR-000001", { pr: ["5"] })), true);
});

test("varovalke: dve imeni z isto datoteko se ne prepišeta, dnevnik in nit se ne mešata", () => {
  const a = klon("ime1");
  assert.equal(sp(a, ["zapisi", "Popravki C++", ...NIT]).koda, 0);
  const r = sp(a, ["zapisi", "Popravki C#", ...NIT]);
  assert.equal(r.koda, 2); assert.match(r.izpis, /pripada niti »Popravki C\+\+«/);
  assert.equal(sp(a, ["zapisi", "popravki  c++", "--zdaj", "z"]).koda, 0, "velikost črk in presledki niso druga nit");
  sp(a, ["zapisi", "Delo", ...NIT, ...Array.from({ length: 27 }, (_, i) => ["--opravljeno", `k${i}`]).flat()]);
  sp(a, ["zapisi", "Delo dnevnik", ...NIT, "--stanje", "KONČANA"]);
  assert.match(naZivi("docs/wiki/spomin/niti/arhiv/dnevnik/delo.md"), /k0/);
  assert.match(naZivi("docs/wiki/spomin/niti/arhiv/delo-dnevnik.md"), /nit: Delo dnevnik/);
});

test("varovalke: ponovljen izid testa ostane, --reseno zapre natanko eno stvar", () => {
  let b = null;
  for (const [i, t] of ["zelen", "rdeč", "zelen", "zelen"].entries()) b = posodobi(b, "N", { narocilo: "x", naslednji: "y", test: t }, { cas: `2026-12-01T10:0${i}Z` }).besedilo;
  assert.deepEqual([...b.matchAll(/^- .*: (zelen|rdeč)$/gm)].map((m) => m[1]), ["zelen", "rdeč", "zelen"]);
  b = posodobi(b, "N", { caka: ["kartica A", "kartica B"] }).besedilo;
  assert.throws(() => posodobi(b, "N", { reseno: "" }), /prazen/);
  assert.throws(() => posodobi(b, "N", { reseno: "kartica" }), /več vrsticam/);
  const po = posodobi(b, "N", { reseno: "kartica A" }).besedilo;
  assert.match(razdelki(razcleni(po).telo).get("Čaka j"), /^- .*kartica B$/);
});

test("varovalke: izgubljen odgovor na push ne naredi druge odločitve", () => {
  const a = klon("odg1");
  const lazni = path.join(tmp, "lazni"); fs.mkdirSync(lazni);
  // git, ki prvi push izvede, nato pa javi napako (kot prekinjena povezava).
  fs.writeFileSync(path.join(lazni, "git"), `#!/bin/sh\nPATH="${process.env.PATH}"; export PATH\ncase " $* " in *" push "*) if [ ! -e "${lazni}/enkrat" ]; then : > "${lazni}/enkrat"; git "$@"; echo "povezava prekinjena" >&2; exit 1; fi;; esac\nexec git "$@"\n`, { mode: 0o755 });
  const id = idIz(sp(a, ODL("Samo enkrat", ["--kljuc", "enkrat"]), { PATH: `${lazni}:${process.env.PATH}` }));
  const vsi = g(izvor, "ls-tree", "-r", "--name-only", "ziva", "docs/wiki/spomin/cakajo/").split("\n").filter((p) => /Samo enkrat/.test(naZivi(p)));
  assert.deepEqual(vsi, [`docs/wiki/spomin/cakajo/${id}.md`]);
});

test("varovalke: filter skrivnosti ujame ključe v okolju in JSON, slik in kode pa ne ustavi", () => {
  const x = (n) => "aB3".repeat(n);
  for (const t of [`RENDER_API_KEY=${"rnd"}_${x(6)}`, `SESSION_SECRET=${x(5)}`, `DB_PASSWORD=${x(4)}`, `"password": "${x(4)}"`, `Authorization: Bearer ${x(8)}`, "kliči 041123456"]) assert.ok(tajno(t).length, t);
  for (const t of ["icon@2x.png", "git@github.com:jakobskerbis/Evklid.git", "api_key: process.env.X_KEY", "geslo: …", "sha 0411234567ab", "12345+x@users.noreply.github.com"]) assert.deepEqual(tajno(t), [], t);
});

test("varovalke: seja brez dostopa do GitHuba ohrani zadnje znane podatke", () => {
  const polno = dopolniGithub({ pri: [{ number: 5, title: "T", draft: false, head: { ref: "v", sha: "x" } }], zdruzeni: new Map([["4", "združen"]]), stanjePr: new Map([["5", "CI zelen"]]), objavljeno: "abc", neobjavljeno: ["n"] }, null);
  const prazno = dopolniGithub({ pri: null, zdruzeni: new Map(), objavljeno: null }, polno.json);
  assert.equal(prazno.json, polno.json);
  assert.equal(prazno.github.zdruzeni.get("4"), "združen");
  const k = nitiIzKoordinacije("## 1. X\n| A | ne |\n## 2. Niti\n| Profil | Nit |\n|---|---|\n| A | Nit brez zapisa | x |\n## 3. Y\n| A | tudi ne |");
  assert.deepEqual(k, [{ profil: "A", nit: "Nit brez zapisa" }]);
  const s = strani({ koordinacija: "## 2. Niti\n| A | Nit brez zapisa | x |", niti: [], main: [adr("ADR-000001", { spremenjeno: "2026-12-29T00:00Z" })], cakajo: [adr("ADR-000001", { pr: ["5"], spremenjeno: "2026-12-28T00:00Z" })], register: "", github: prazno.github, mainCommit: "abc", zdaj: Date.parse("2026-12-30T00:00Z") });
  assert.match(s["docs/wiki/spomin/OPOZORILA.md"], /Nit brez zapisa/);
  assert.match(s["docs/wiki/spomin/OPOZORILA.md"], /ADR-000001.*prevzemi ADR-000001/);
});
