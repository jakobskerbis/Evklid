// Varovalo za premike datotek (j 9. 12. 2026, razdelitev kode po mapah; scripts/premakni.mjs): vsak relativni uvoz
// v kodi in vsak new URL("<relativna pot>", import.meta.url) mora kazati na datoteko ali mapo v repozitoriju.
// Brez tega bi napačna pot v datoteki, ki je noben test ne naloži (npr. modul vmesnika), počakala do uporabnika.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import os from "node:os";
import { execFileSync } from "node:child_process";
import { gitDatoteke, popraviBesedilo, premakni, razsiriPremike, korenskiVzorec as korenskiZaTest } from "../../scripts/premakni.mjs";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const P = path.posix;
const KODA = /\.(m?js|cjs|tsx?)$/;
const TS_PRIPONE = [".ts", ".tsx", ".js", "/index.ts", "/index.tsx", "/index.js"];
// Knjižnice tretjih oseb in vnaprej zgrajene datoteke: njihove poti niso naše.
const TUJE = /(^|\/)(node_modules|vendor|lib)\/|\.min\.js$/;

const datoteke = gitDatoteke(ROOT);
const obstaja = new Set(datoteke);
const mape = new Set();
for (const f of datoteke) for (let d = P.dirname(f); d !== "."; d = P.dirname(d)) mape.add(d);

// Statični uvozi, dinamični uvozi z nizom, require z nizom in new URL(niz, import.meta.url).
// Statični uvoz se začne na začetku vrstice (tako komentar z besedo »import« ne pogoltne uvoza pod njim).
const VZORCI = [
  /^[ \t]*(?:import|export)\s[^'"`;]*?\sfrom\s*(["'])(\.{1,2}\/[^"'\n]+)\1/gm,
  /^[ \t]*import\s*(["'])(\.{1,2}\/[^"'\n]+)\1/gm,
  /\bimport\(\s*(["'])(\.{1,2}\/[^"'\n]+)\1\s*\)/g,
  /\brequire\(\s*(["'])(\.{1,2}\/[^"'\n]+)\1\s*\)/g,
  /\bnew URL\(\s*(["'])(\.{1,2}(?:\/[^"'\n]*)?)\1\s*,\s*import\.meta\.url\s*\)/g,
];

// Poti, ki jih ni v gitu, ker jih ustvari ali postreže strežnik (server/app.js, server/orodja/tri-d.js) ali npm.
const NAVIDEZNE = /^(node_modules|data)\/|^public\/(vendor\/|lene-odvisnosti\.js$|i18n\/zasloni-sl\.js$|3d\/modeli\/seznam\.json$)/;
// Niz z uvozom znotraj testa (iskanje po izvorni kodi ali koda za drug proces), ne pravi uvoz: ime datoteke → niz.
const V_NIZU = new Set([
  "3d-podpora.test.js ./pregledovalnik.js",
  "instruktor-kandidat.test.js ./server/instruktor/prompt.js",
  "kaj-se-ne-znam.test.js ./vrzeli.js",
  "pilot-mnenja.test.js ./mnenje.js",
]);

export function manjkajociUvozi(seznam = datoteke) {
  const manjka = [];
  for (const f of seznam) {
    if (!KODA.test(f) || TUJE.test(f) || f.endsWith("struktura-uvozi.test.js")) continue; // primeri tu niso pravi uvozi
    const src = fs.readFileSync(path.join(ROOT, f), "utf8");
    // Uvoz brez »./« z imenom datoteke (from "schedule.js") je ime paketa: Node ga ne najde.
    for (const m of src.matchAll(/^[ \t]*(?:import|export)\s[^'"`;]*?\sfrom\s*["']([\w-]+\.(?:m?js|cjs))["']/gm)) manjka.push(`${f}: ${m[1]} (brez ./)`);
    for (const re of VZORCI) {
      for (const m of src.matchAll(re)) {
        const vrstica = src.slice(src.lastIndexOf("\n", m.index) + 1, m.index);
        if (/^\s*(\/\/|\*|\/\*)/.test(vrstica)) continue; // komentar
        // Uvoz znotraj drugega niza na isti vrstici ('… import("../server/app.js") …') je besedilo druge datoteke.
        const q = m[1];
        if (["'", '"', "`"].some((o) => o !== q && (vrstica.split(o).length - 1) % 2 === 1)) continue;
        if (V_NIZU.has(`${P.basename(f)} ${m[2]}`)) continue;
        const lit = m[2].replace(/[?#].*$/, "");
        const cilj = P.normalize(P.join(P.dirname(f), lit)).replace(/\/$/, "");
        if (cilj === "." || obstaja.has(cilj) || mape.has(cilj) || NAVIDEZNE.test(cilj)) continue;
        // TypeScript (mobile/) uvaža brez končnice.
        if (/\.tsx?$/.test(f) && TS_PRIPONE.some((e) => obstaja.has(cilj + e))) continue;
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

test("premakni: ugotovitve pregleda #1409 (brez ./, niz »./«, tuja mapa dir, ROOT, mapa kot cilj, Markdown)", () => {
  const dat = new Map([
    ["server/a.js", "server/x/a.js"],
    ["server/urnik.js", "server/accounts/urnik.js"],
  ]);
  const vse = ["server/a.js", "server/urnik.js", "server/accounts/billing.js", "docs/pregled.md", "docs/a.md"];
  const mapeT = new Set(["server", "server/accounts", "docs"]);
  const ctx = { dat, mape: new Map(), jeDatoteka: (p) => vse.includes(p), jeMapa: (p) => mapeT.has(p), korenske: { re: null } };
  const pop = (src, a, b) => popraviBesedilo(src, a, b, ctx).besedilo;
  // Uvoz soseda, ki gre v mapo uvoznika: »./urnik.js«, ne »urnik.js« (ime paketa).
  assert.equal(pop('import u from "../urnik.js";', "server/accounts/billing.js", "server/accounts/billing.js"), 'import u from "./urnik.js";');
  // »./« sam je niz za primerjavo; dir iz mkdtemp ni mapa datoteke.
  const src = 'const dir = mkdtemp(); path' + '.join(dir, "evklid.db"); s.startsWith("./"); "../" + s;';
  assert.equal(pop(src, "server/a.js", "server/x/a.js"), src);
  // Pot od korena, razbita na dele.
  const koren = "path" + '.join(ROOT, "server", "urnik' + '.js")';
  assert.equal(pop(koren, "test/a.test.js", "test/a.test.js"), "path" + '.join(ROOT, "server", "accounts", "urnik.js")');
  // Povezava v Markdownu brez »./« iz premaknjenega dokumenta.
  assert.equal(pop("[pregled](" + "pregled.md#1)", "docs/a.md", "docs/navodila/a.md"), "[pregled](../pregled.md#1)");
});

test("premakni: predloga z začetkom imena (`./nabor-${k}.json`) sledi datotekam, ki so šle v isto mapo", () => {
  const dat = new Map([
    ["test/k.test.js", "test/i/k.test.js"],
    ["test/n-d.json", "test/fixtures/n/n-d.json"],
    ["test/n-e.json", "test/fixtures/n/n-e.json"],
  ]);
  const ctx = { dat, mape: new Map(), jeDatoteka: (p) => dat.has(p), jeMapa: (p) => p === "test", korenske: { re: null } };
  const src = "new URL(`." + "/n-${k}.json`, import.meta.url)";
  assert.equal(popraviBesedilo(src, "test/k.test.js", "test/i/k.test.js", ctx).besedilo, "new URL(`../fixtures/n/n-${k}.json`, import.meta.url)");
});

test("premakni: cilj je obstoječa mapa brez »/« → datoteka gre vanjo", () => {
  const { dat } = razsiriPremike([["server/urnik.js", "server/accounts"]], ["server/urnik.js", "server/accounts/billing.js"]);
  assert.equal(dat.get("server/urnik.js"), "server/accounts/urnik.js");
});

test("premakni: »./« + pot od korena, pot v regularnem izrazu, niz v nizu ostane", () => {
  const dat = new Map([["test/lu.mjs", "test/pom/lu.mjs"], ["test/m.test.js", "test/k/m.test.js"], ["server/a.js", "server/j/a.js"]]);
  const vse = [...dat.keys()];
  const ctx = { dat, mape: new Map(), jeDatoteka: (p) => vse.includes(p), jeMapa: (p) => ["test", "server"].includes(p), rocno: [] };
  ctx.korenske = korenskiZaTest(dat);
  const pop = (src, a, b) => popraviBesedilo(src, a, b, ctx).besedilo;
  assert.equal(pop('["--import", "./' + 'test/lu.mjs"]', "test/x.test.js", "test/x.test.js"), '["--import", "./test/pom/lu.mjs"]');
  assert.equal(pop("/\\(test\\/" + "m\\.test\\.js, X\\)/", "test/x.test.js", "test/x.test.js"), "/\\(test\\/k\\/m\\.test\\.js, X\\)/");
  const niz = "assert.ok(src.indexOf('await import(\"." + './server/a.js")\') > 0);';
  assert.equal(pop(niz, "test/x.test.js", "test/k/x.test.js"), niz);
  assert.equal(ctx.rocno.length, 1);
});

// Ime »xa.js« je izmišljeno: orodje popravlja samo poti do datotek, ki jih res premika.
test("premakni: join iz node:path in dirname brez path., mapa data/ ni v gitu", () => {
  const [od, kam] = ["server/" + "xa.js", "server/preverjanje/" + "xa.js"];
  const dat = new Map([[od, kam]]);
  const ctx = { dat, mape: new Map(), jeDatoteka: (p) => dat.has(p), jeMapa: (p) => p === "server", korenske: { re: null }, rocno: [] };
  const src = "const HERE = dirname(fileURLToPath(import.meta.url));\nconst ROOT = join" + '(HERE, "..");\nconst D = join' + '(HERE, "..", "data");\nconst s = arr.join(",");';
  assert.equal(
    popraviBesedilo(src, od, kam, ctx).besedilo,
    "const HERE = dirname(fileURLToPath(import.meta.url));\nconst ROOT = join" + '(HERE, "..", "..");\nconst D = join' + '(HERE, "..", "..", "data");\nconst s = arr.join(",");',
  );
  const p2 = "const K = path2.join" + '(path2.dirname(fileURLToPath(import.meta.url)), "..");';
  assert.equal(popraviBesedilo(p2, od, kam, ctx).besedilo, "const K = path2.join" + '(path2.dirname(fileURLToPath(import.meta.url)), "..", "..");');
});

test("premakni: TypeScript uvoz brez končnice (mobile/)", () => {
  const [od, kam] = ["mobile/src/lib/" + "xa.ts", "mobile/src/lib/omrezje/" + "xa.ts"];
  const dat = new Map([[od, kam]]);
  const ctx = { dat, mape: new Map(), jeDatoteka: (p) => dat.has(p), jeMapa: () => false, korenske: { re: null }, rocno: [] };
  const src = 'import { a } from "' + '../lib/xa";';
  assert.equal(popraviBesedilo(src, "mobile/src/app/x.tsx", "mobile/src/app/x.tsx", ctx).besedilo, 'import { a } from "../lib/omrezje/xa";');
  // V .js datoteki uvoz brez končnice ni pot (Node ga ne najde), zato ostane.
  assert.equal(popraviBesedilo(src, "mobile/src/app/x.js", "mobile/src/app/x.js", ctx).besedilo, src);
});

test("premakni: datotek drugih niti ne premakne, ne premakne v njihovo mapo in ne zlomi uvoza v njih", () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "premakni-"));
  try {
    const pisi = (f, t) => {
      fs.mkdirSync(path.join(dir, path.dirname(f)), { recursive: true });
      fs.writeFileSync(path.join(dir, f), t);
    };
    pisi("public/graph/" + "a.js", 'import b from "' + '../xb.js";\n');
    pisi("public/" + "xb.js", "export default 1;\n");
    pisi("public/" + "xc.js", "// glej ../public/graph/a.js\nexport default 2;\n");
    pisi("public/graph/" + "d.js", "// " + "../xc.js je pomožna\nexport default 3;\n");
    execFileSync("git", ["init", "-q"], { cwd: dir });
    execFileSync("git", ["add", "-A"], { cwd: dir });
    const tiho = { root: dir, izpis: () => {} };
    assert.throws(() => premakni([["public/graph/" + "a.js", "public/x/"]], tiho), /drugih niti/);
    assert.throws(() => premakni([["public/" + "xc.js", "public/graph/"]], tiho), /drugih niti/);
    assert.throws(() => premakni([["public/" + "xb.js", "public/y/"]], tiho), /zlomil kodo[\s\S]*public\/graph\/a\.js/);
    // Koda za komentarjem v isti vrstici ni komentar; CSS url() je koda.
    pisi("public/graph/" + "e.js", "/* x */ import c from " + '"../xc.js";\n');
    execFileSync("git", ["add", "-A"], { cwd: dir });
    assert.throws(() => premakni([["public/" + "xc.js", "public/z/"]], tiho), /zlomil kodo[\s\S]*e\.js/);
    // »image/*« in »**/*.js« v nizu ne odpreta komentarja: uvoz v naslednji vrstici je koda.
    pisi("public/graph/" + "e.js", 'const v = { accept: "image/*", g: "src/**/*.js" };\nconst m = await import(' + '"../xc.js");\n');
    execFileSync("git", ["add", "-A"], { cwd: dir });
    assert.throws(() => premakni([["public/" + "xc.js", "public/z/"]], tiho), /zlomil kodo[\s\S]*e\.js: 2/);
    fs.rmSync(path.join(dir, "public/graph/" + "e.js"));
    pisi("public/" + "s.css", "@font-face { src: url(" + '"./xc.js"); }\n');
    execFileSync("git", ["add", "-A"], { cwd: dir });
    assert.throws(() => premakni([["public/" + "xc.js", "public/z/"]], tiho), /zlomil kodo[\s\S]*s\.css/);
    fs.rmSync(path.join(dir, "public/" + "s.css"));
    pisi("public/graph/" + "e.js", "const a = 1; // " + "../xc.js\n");
    pisi("mobile/src/" + "a.ts", "export const a = 1;\n");
    execFileSync("git", ["add", "-A"], { cwd: dir });
    assert.throws(() => premakni([["mobile/src/" + "a.ts", "mobile/src/b/"]], tiho), /mobile\/ niso podprti/);
    // Samo komentar v datoteki druge niti: premik gre, komentar ostane.
    premakni([["public/" + "xc.js", "public/z/"]], tiho);
    assert.ok(fs.existsSync(path.join(dir, "public/z/" + "xc.js")));
    assert.match(fs.readFileSync(path.join(dir, "public/graph/" + "d.js"), "utf8"), /\.\.\/xc\.js/);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});
