// Varovalo za premike datotek (j 9. 12. 2026, razdelitev kode po mapah; scripts/premakni.mjs): vsak relativni uvoz
// v kodi in vsak new URL("<relativna pot>", import.meta.url) mora kazati na datoteko ali mapo v repozitoriju.
// Brez tega bi napačna pot v datoteki, ki je noben test ne naloži (npr. modul vmesnika), počakala do uporabnika.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { gitDatoteke, popraviBesedilo } from "../scripts/premakni.mjs";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const P = path.posix;
const KODA = /\.(m?js|cjs)$/;
// Knjižnice tretjih oseb in vnaprej zgrajene datoteke: njihove poti niso naše.
const TUJE = /(^|\/)(node_modules|vendor|lib)\/|\.min\.js$|^public\/3d\/three|^mobile\/|^lean\//;

const datoteke = gitDatoteke(ROOT);
const obstaja = new Set(datoteke);
const mape = new Set();
for (const f of datoteke) for (let d = P.dirname(f); d !== "."; d = P.dirname(d)) mape.add(d);

// Statični uvozi, dinamični uvozi z nizom, require z nizom in new URL(niz, import.meta.url).
const VZORCI = [
  /\b(?:import|export)\s[^'"`;]*?\sfrom\s*(["'])(\.{1,2}\/[^"'\n]+)\1/g,
  /\bimport\s*(["'])(\.{1,2}\/[^"'\n]+)\1/g,
  /\bimport\(\s*(["'])(\.{1,2}\/[^"'\n]+)\1\s*\)/g,
  /\brequire\(\s*(["'])(\.{1,2}\/[^"'\n]+)\1\s*\)/g,
  /\bnew URL\(\s*(["'])(\.{1,2}(?:\/[^"'\n]*)?)\1\s*,\s*import\.meta\.url\s*\)/g,
];

// Poti, ki jih ni v gitu, ker jih ustvari ali postreže strežnik (server/app.js, server/tri-d.js) ali npm.
const NAVIDEZNE = /^(node_modules|data)\/|^public\/(vendor\/|lene-odvisnosti\.js$|i18n\/zasloni-sl\.js$|3d\/modeli\/seznam\.json$)/;
// Niz z uvozom znotraj testa (iskanje po izvorni kodi ali koda za drug proces), ne pravi uvoz: ime datoteke → niz.
const V_NIZU = new Set([
  "3d-podpora.test.js ./pregledovalnik.js",
  "instruktor-kandidat.test.js ./server/prompt.js",
  "kaj-se-ne-znam.test.js ./vrzeli.js",
  "pilot-mnenja.test.js ./mnenje.js",
]);

export function manjkajociUvozi(seznam = datoteke) {
  const manjka = [];
  for (const f of seznam) {
    if (!KODA.test(f) || TUJE.test(f)) continue;
    const src = fs.readFileSync(path.join(ROOT, f), "utf8");
    if (f.endsWith("struktura-uvozi.test.js")) continue; // primeri v tej datoteki niso pravi uvozi
    for (const re of VZORCI) {
      for (const m of src.matchAll(re)) {
        const vrstica = src.slice(src.lastIndexOf("\n", m.index) + 1, m.index);
        if (/^\s*(\/\/|\*|\/\*)/.test(vrstica)) continue; // komentar
        if (V_NIZU.has(`${P.basename(f)} ${m[2]}`)) continue;
        const lit = m[2].replace(/[?#].*$/, "");
        const cilj = P.normalize(P.join(P.dirname(f), lit)).replace(/\/$/, "");
        if (cilj === "." || obstaja.has(cilj) || mape.has(cilj) || NAVIDEZNE.test(cilj)) continue;
        // CommonJS dovoli uvoz brez končnice.
        if (/require/.test(re.source) && (obstaja.has(cilj + ".js") || obstaja.has(cilj + ".cjs") || obstaja.has(cilj + "/index.js"))) continue;
        manjka.push(`${f}: ${m[2]}`);
      }
    }
  }
  return manjka;
}

test("vsak relativni uvoz v repozitoriju kaže na obstoječo datoteko", () => {
  assert.deepEqual(manjkajociUvozi(), []);
});

// Primeri spodaj so sestavljeni iz kosov, da jih orodje ob premiku te datoteke ne popravi samih.
test("premakni: preračuna relativne poti, poti od korena in poti iz mape datoteke", () => {
  const dat = new Map([
    ["server/a.js", "server/jedro/a.js"],
    ["test/a.test.js", "test/jedro/a.test.js"],
  ]);
  const vse = ["server/a.js", "server/b.js", "test/a.test.js", "public/x.js", "public/i18n/sl.js"];
  const mapeT = new Set(["server", "test", "public", "public/i18n"]);
  const ctx = {
    dat,
    mape: new Map(),
    jeDatoteka: (p) => vse.includes(p),
    jeMapa: (p) => mapeT.has(p),
    korenske: { re: /(^|[^\w./@-])(server\/a\.js|test\/a\.test\.js)(?![\w-]|\.[\w])/gm, map: dat },
  };
  // Premaknjena datoteka: uvoz soseda, pot v public, path.join in new URL("..").
  const a = popraviBesedilo(
    [
      'import b from "./b.js";',
      'const here = path.dirname(fileURLToPath(import.meta.url));',
      "const pub = path" + '.join(here, "..", "public");',
      "const root = new " + 'URL("..", import.meta.url);',
      "const sl = new URL(" + '"' + ".." + '/public/i18n/sl.js", import.meta.url);',
      'const db = "./data/evklid.db";',
      "const f = (x) => new URL(`." + "./public/${x}`, import.meta.url);",
    ].join("\n"),
    "server/a.js",
    "server/jedro/a.js",
    ctx,
  ).besedilo;
  assert.match(a, /from "\.\.\/b\.js"/);
  assert.match(a, /path\.join\(here, "\.\.", "\.\.", "public"\)/);
  assert.match(a, /new URL\("\.\.\/\.\.\/", import\.meta\.url\)/);
  assert.match(a, /new URL\("\.\.\/\.\.\/public\/i18n\/sl\.js", import\.meta\.url\)/);
  assert.match(a, /"\.\/data\/evklid\.db"/, "pot, ki ne obstaja v repozitoriju (relativna na delovno mapo), ostane");
  assert.match(a, /new URL\(`\.\.\/\.\.\/public\/\$\{x\}`/, "stalni začetek predloge");
  // Nepremaknjena datoteka, ki uvozi premaknjeno, in pot od korena v besedilu.
  const b = popraviBesedilo('import a from "./a.js";\n// glej server/a.js in test/a.test.js', "server/b.js", "server/b.js", ctx).besedilo;
  assert.match(b, /from "\.\/jedro\/a\.js"/);
  assert.match(b, /glej server\/jedro\/a\.js in test\/jedro\/a\.test\.js/);
  // Pot, ki je samo del daljše poti, ostane.
  const c = popraviBesedilo("public/server/a.js server/a.jsx", "docs/x.md", "docs/x.md", ctx).besedilo;
  assert.equal(c, "public/server/a.js server/a.jsx");
});
