// Wiki za razvoj v Obsidianu (docs/wiki/, j 20. 12. 2026): vse povezave wikija vodijo na obstoječe datoteke,
// zemljevid (platno .canvas) kaže na obstoječe strani, nastavitve Obsidiana so veljaven JSON, skript
// scripts/wiki.mjs pa sestavi samodejne strani iz repozitorija. Svežine samodejnih strani test ne preverja,
// da PR drugih niti ne pade zaradi novega dokumenta (osveži jih `node scripts/wiki.mjs`).
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { povzetekDokumenta, opisiIzReadme, opisIzKode, vseStrani } from "../../scripts/wiki.mjs";

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const DOCS = path.join(ROOT, "docs");
const WIKI = path.join(DOCS, "wiki");

// Osebni zapiski (wiki/zapiski/, razen README.md) niso v repozitoriju (.gitignore), zato jih test ne preverja.
const osebni = (p) => path.relative(WIKI, p).startsWith(`zapiski${path.sep}`) && path.basename(p) !== "README.md";
// Sledene datoteke pod potjo; null, kadar to ni repozitorij Git (razpakiran arhiv).
function sledene(pot) {
  const r = spawnSync("git", ["ls-files", "--", pot], { cwd: ROOT, encoding: "utf8" });
  return r.status === 0 ? r.stdout.split("\n").filter(Boolean) : null;
}

function vse(dir, konc) {
  const out = [];
  for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
    const p = path.join(dir, e.name);
    if (e.isDirectory()) out.push(...vse(p, konc));
    else if (e.name.endsWith(konc) && !osebni(p)) out.push(p);
  }
  return out;
}

// Povezave Markdown [besedilo](cilj), brez spletnih naslovov, sidrnih povezav in kode.
function povezave(besedilo) {
  const brezKode = besedilo.replace(/```[\s\S]*?```/g, "").replace(/`[^`\n]*`/g, "");
  return [...brezKode.matchAll(/\]\(([^)\s]+)\)/g)]
    .map((m) => m[1])
    .filter((c) => !/^(https?:|mailto:|#)/.test(c))
    .map((c) => decodeURIComponent(c.split("#")[0]));
}

test("wiki: vsaka relativna povezava v ročnih straneh docs/wiki vodi na obstoječo datoteko", () => {
  // Samodejne strani (docs/wiki/samodejno/) izpustimo: izbrisan dokument ne sme podreti PR druge niti.
  const strani = vse(WIKI, ".md").filter((f) => !f.includes(`${path.sep}samodejno${path.sep}`));
  assert.ok(strani.length >= 10, `premalo strani wikija: ${strani.length}`);
  const manjka = [];
  for (const stran of strani) {
    for (const cilj of povezave(fs.readFileSync(stran, "utf8"))) {
      const abs = path.resolve(path.dirname(stran), cilj);
      if (!fs.existsSync(abs) || !fs.statSync(abs).isFile()) manjka.push(`${path.relative(ROOT, stran)} → ${cilj}`);
    }
  }
  assert.deepEqual(manjka, []);
});

test("wiki: zemljevid (.canvas) kaže na obstoječe strani in vozlišča", () => {
  for (const platno of vse(WIKI, ".canvas")) {
    const { nodes, edges } = JSON.parse(fs.readFileSync(platno, "utf8"));
    const ids = new Set(nodes.map((n) => n.id));
    assert.equal(ids.size, nodes.length, "id-ji vozlišč so enkratni");
    for (const n of nodes) {
      // Poti v platnu so od korena trezorja (docs/).
      const sporocilo = (pot) => `${n.id}: ${pot} ne obstaja; posodobi pot v docs/wiki/Zemljevid.canvas (poti so od docs/)`;
      if (n.type === "file") assert.ok(fs.existsSync(path.join(DOCS, n.file)), sporocilo(n.file));
      if (n.type === "text") for (const c of povezave(n.text)) assert.ok(fs.existsSync(path.join(DOCS, c)), sporocilo(c));
    }
    for (const e of edges) assert.ok(ids.has(e.fromNode) && ids.has(e.toNode), `povezava ${e.id}`);
  }
});

test("wiki: mapi za zapiske in predloge obstajata, nastavitve Obsidiana niso v repozitoriju", () => {
  // Obsidian piše v docs/.obsidian ob vsaki spremembi nastavitev: sledena datoteka bi ustavila posodobitev (git).
  assert.ok(fs.existsSync(path.join(WIKI, "zapiski/README.md")));
  assert.ok(vse(path.join(WIKI, "predloge"), ".md").length >= 3);
  // Na disku .obsidian in zapiski smejo biti (Obsidian jih ustvari), v Gitu pa ne.
  assert.deepEqual(sledene("docs/.obsidian") ?? [], [], "docs/.obsidian ne sodi v repozitorij (.gitignore)");
  assert.deepEqual((sledene("docs/wiki/zapiski") ?? []).filter((f) => f !== "docs/wiki/zapiski/README.md"), [], "osebni zapiski ne sodijo v repozitorij");
});

test("AUDIT-307: osebni zapiski in nastavitve Obsidiana so izločeni iz Gita (komentar 7889203877)", { skip: sledene("docs") === null && "ni repozitorij Git" }, () => {
  const izlocena = (pot) => spawnSync("git", ["check-ignore", "-q", "--no-index", pot], { cwd: ROOT }).status === 0;
  for (const pot of ["docs/wiki/zapiski/osnutek.md", "docs/wiki/zapiski/platno.canvas", "docs/wiki/zapiski/mapa/slika.png", "docs/.obsidian/app.json"]) assert.ok(izlocena(pot), pot);
  assert.ok(!izlocena("docs/wiki/zapiski/README.md"));
});

test("wiki.mjs: povzetek dokumenta vzame naslov in prvi odstavek brez oblikovanja", () => {
  const p = povzetekDokumenta("---\nname: x\n---\n# Naslov\n\n> opomba\n\nPrvi **odstavek** z [povezavo](a.md).\nŠe vrstica.\n\nDrugi.");
  assert.equal(p.naslov, "Naslov");
  assert.equal(p.opis, "Prvi odstavek z povezavo. Še vrstica.");
});

test("wiki.mjs: opisi stikal iz README in iz komentarja v kodi", () => {
  const o = opisiIzReadme("| `EVKLID_A` / `EVKLID_B` | `1` | Kaj dela. |\n| Ime | x | y |");
  assert.equal(o.get("EVKLID_B").opis, "Kaj dela.");
  assert.equal(o.get("EVKLID_A").privzeto, "`1`");
  assert.equal(o.get("EVKLID_B").privzeto, "kot `EVKLID_A`");
  // Ime v glavi datoteke: stavek z imenom, ne opis datoteke nad njim.
  assert.equal(opisIzKode("// Prijave napak.\n//\n// Prvi stavek. EVKLID_X=1 izklopi klepet za vse. Drugo.\nimport a;", "EVKLID_X"), "EVKLID_X=1 izklopi klepet za vse.");
  assert.equal(opisIzKode("// Meja klicev na minuto.\nconst m = Number(process.env.EVKLID_M || 5);", "EVKLID_M"), "Meja klicev na minuto.");
  assert.equal(opisIzKode("x = process.env.EVKLID_N; // Število poskusov.", "EVKLID_N"), "Število poskusov.");
  // Ne začne sredi stavka: komentar v isti vrstici z malo začetnico in blok nad vrstico od prve vrstice naprej.
  assert.equal(opisIzKode("x = process.env.EVKLID_N; // enkrat); nato", "EVKLID_N"), "");
  assert.equal(opisIzKode("// Prva vrstica\n// in druga.\nconst m = process.env.EVKLID_M;", "EVKLID_M"), "Prva vrstica in druga.");
  assert.equal(povzetekDokumenta("---\r\na: b\r\n---\r\n# N\r\n\r\nBesedilo.\r\n").opis, "Besedilo.");
});

test("wiki.mjs: samodejne strani zajamejo vse dokumente in stikala", () => {
  const strani = vseStrani("2000-01-01");
  assert.deepEqual(Object.keys(strani).sort(), ["deli-kode.md", "dokumenti.md", "lekcije.md", "merila.md", "pokritost.md", "stikala.md", "testi.md", "tokovi.md"]);
  const dok = strani["dokumenti.md"];
  for (const f of vse(DOCS, ".md").filter((f) => !f.startsWith(WIKI + path.sep))) {
    const rel = path.relative(path.join(WIKI, "samodejno"), f).split(path.sep).map(encodeURIComponent).join("/");
    assert.ok(dok.includes(`](${rel})`), `manjka ${path.relative(ROOT, f)}`);
  }
  assert.match(strani["stikala.md"], /\| `EVKLID_DB` \|/);
});
