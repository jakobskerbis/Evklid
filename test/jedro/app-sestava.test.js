// Sestavljen /app.js (server/jedro/sestava-app.js, j 10. 12. 2026 »Razdeli, strežnik jo sestavi«): izvorna koda ostane v
// public/app.js in public/aplikacija/*.js, brskalnik pa dobi en modul z isto kodo, istimi izvozi in istim vrstnim redom
// izvajanja; prvo odprtje brez ločenih zahtev za dele.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import { sestaviApp, preveriSestavo } from "../../server/jedro/sestava-app.js";
import { razcleni, prostaImena, imenaNaVrhu } from "../pomocniki/prosta-imena.js";

const PUB = fileURLToPath(new URL("../../public", import.meta.url));
const DELI = fs.readdirSync(path.join(PUB, "aplikacija")).filter((f) => f.endsWith(".js")).sort();

async function streznik(env, fn) {
  const prej = Object.fromEntries(Object.keys(env).map((k) => [k, process.env[k]]));
  Object.assign(process.env, env);
  // Okolje velja ves čas (vstopna stran se sestavi ob prvi zahtevi).
  let s;
  try {
    s = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } }).listen(0);
    return await fn(`http://127.0.0.1:${s.address().port}`);
  } finally {
    s?.close();
    for (const [k, v] of Object.entries(prej)) v === undefined ? delete process.env[k] : (process.env[k] = v);
  }
}

// Imena, ki jih moduli zunaj app.js in njegovih delov uvažajo iz app.js (vadnica.js, kalkulator-zaslon.js, vrzeli.js …).
function uvozeniIzApp() {
  const imena = new Set();
  const hodi = (d) => {
    for (const e of fs.readdirSync(d, { withFileTypes: true })) {
      const f = path.join(d, e.name);
      if (e.isDirectory()) {
        if (f !== path.join(PUB, "aplikacija") && e.name !== "vendor") hodi(f);
      } else if (e.name.endsWith(".js") && f !== path.join(PUB, "app.js")) {
        for (const m of fs.readFileSync(f, "utf8").matchAll(/^import\s*\{([^}]*)\}\s*from\s*["']((?:\.\.?\/)+)app\.js["']/gm))
          if (path.resolve(path.dirname(f), `${m[2]}app.js`) === path.join(PUB, "app.js"))
            for (const x of m[1].split(",").map((s) => s.trim().split(/\s+as\s+/)[0]).filter(Boolean)) imena.add(x);
      }
    }
  };
  hodi(PUB);
  return imena;
}

const izvoziModula = (ast) => ast.body.filter((s) => s.type === "ExportNamedDeclaration").flatMap((s) => s.specifiers.map((x) => x.exported.name));

test("sestava: vsi deli, brez statičnih uvozov delov, isti izvozi kot public/app.js, preverjanje z esbuild", async () => {
  const s = sestaviApp(PUB);
  assert.deepEqual(s.datoteke.map((f) => path.relative(PUB, f)).sort(), ["app.js", ...DELI.map((f) => `aplikacija/${f}`)].sort());
  assert.equal(s.datoteke.at(-1), path.join(PUB, "app.js"), "app.js se izvede zadnji");
  for (const f of DELI) assert.ok(s.koda.includes(`// ---- aplikacija/${f} ----`), f);
  assert.doesNotMatch(s.koda, /from\s*["'](?:\.\.?\/)*aplikacija\//, "statični uvoz dela");
  assert.doesNotMatch(s.koda, /import\s*\(\s*["'`](?:\.\.\/|\.\/aplikacija\/)/, "dinamični uvoz glede na /aplikacija/");
  // Razčlenitev kot modul (acorn: podvojeno ime na vrhu, tudi function ali var, je napaka) in isti izvozi.
  const ast = razcleni(s.koda);
  assert.deepEqual(izvoziModula(ast).sort(), izvoziModula(razcleni(fs.readFileSync(path.join(PUB, "app.js"), "utf8"))).sort());
  const izvozi = new Set(izvoziModula(ast));
  const rabljeni = uvozeniIzApp();
  assert.ok(rabljeni.size > 10, `uvozi iz app.js (${rabljeni.size})`);
  for (const ime of rabljeni) assert.ok(izvozi.has(ime), `»${ime}« ni izvožen iz sestavljenega /app.js`);
  await preveriSestavo(PUB, s);
});

test("sestava: ime, ki je v delu globalno (prosto), ni na vrhu drugega dela (skupen obseg ga ne preusmeri)", () => {
  const vrh = new Set(imenaNaVrhu(razcleni(sestaviApp(PUB).koda).body));
  for (const f of ["app.js", ...DELI.map((d) => `aplikacija/${d}`)]) {
    const prosta = [...prostaImena(razcleni(fs.readFileSync(path.join(PUB, f), "utf8"))).keys()];
    assert.deepEqual(prosta.filter((n) => vrh.has(n)), [], `${f}: globalno ime je v sestavi deklarirano na vrhu`);
  }
});

// Majhen primer s krožnimi uvozi in zunanjimi moduli: sestava se v Node izvede v istem vrstnem redu kot ločeni moduli,
// z istimi živimi vezavami in istimi izvozi.
test("sestava: vrstni red izvajanja, krožni uvozi in žive vezave kot pri ločenih modulih", async () => {
  // Dve enaki mapi: ločeni moduli v eni, sestava v drugi (vsaka s svojimi zunanjimi moduli, ki se izvedejo znova).
  const mapi = [fs.mkdtempSync(path.join(os.tmpdir(), "sestava-")), fs.mkdtempSync(path.join(os.tmpdir(), "sestava-"))];
  const dir = mapi[0];
  try {
    for (const d of mapi) {
      const pisi = (f, src) => (fs.mkdirSync(path.dirname(path.join(d, f)), { recursive: true }), fs.writeFileSync(path.join(d, f), src));
      pisi("z1.js", `globalThis.__red.push("z1");\nexport const z = 1;\n`);
      pisi("z2.js", `globalThis.__red.push("z2");\nexport const w = 2;\nexport default 7;\n`);
      pisi("lib/z3.js", `globalThis.__red.push("z3");\nexport const q = 3;\n`);
      pisi("dinamicen.js", `export const d = "d";\n`);
      pisi(
        "app.js",
        `import { z } from "./z1.js";\nimport priv, * as Z2 from "./z2.js";\nimport "./lib/z3.js";\nimport { a, povecaj } from "./aplikacija/a.js";\nimport { b } from "./aplikacija/b.js";\nglobalThis.__red.push("app:" + a() + b + z + Z2.w + priv);\nexport let stevec = 0;\nexport function nastavi(x) { stevec = x; }\nexport { a, povecaj };\n`,
      );
      pisi("aplikacija/a.js", `import { b, beri } from "./b.js";\nimport { stevec } from "../app.js";\nimport { q } from "../lib/z3.js";\nglobalThis.__red.push("a");\nlet n = 0;\nfunction a() { return "a" + q + beri(); }\nfunction povecaj() { n++; return stevec + n; }\nconst nalozi = () => import("../dinamicen.js");\nexport { a, povecaj, nalozi };\n`);
      pisi("aplikacija/b.js", `import { a } from "./a.js";\nimport { z } from "../z1.js";\nglobalThis.__red.push("b:" + typeof a + z);\nconst b = "B";\nfunction beri() { return b; }\nexport { b, beri };\n`);
    }
    const s = sestaviApp(dir);
    fs.writeFileSync(path.join(mapi[1], "sestava.js"), s.koda);
    const zazeni = async (f) => {
      globalThis.__red = [];
      const m = await import(pathToFileURL(f).href);
      return { red: globalThis.__red, m };
    };
    const loceno = await zazeni(path.join(mapi[0], "app.js"));
    const sest = await zazeni(path.join(mapi[1], "sestava.js"));
    assert.deepEqual(sest.red, loceno.red);
    assert.deepEqual(loceno.red, ["z1", "z2", "z3", "b:function1", "a", "app:a3BB127"]);
    assert.deepEqual(Object.keys(sest.m).sort(), Object.keys(loceno.m).sort());
    // Živa vezava: nastavi() v app.js vidi povecaj() v delu a.js.
    sest.m.nastavi(10);
    assert.equal(sest.m.povecaj(), 11);
    assert.equal(s.zunanji.join(" "), "./z1.js ./z2.js ./lib/z3.js");
    assert.match(s.koda, /import\("\.\/dinamicen\.js"\)/);
    await preveriSestavo(dir, s);
  } finally {
    delete globalThis.__red;
    for (const d of mapi) fs.rmSync(d, { recursive: true, force: true });
  }
});

test("sestava: česar ne zna natančno, je napaka (strežnik takrat streže nesestavljene dele)", () => {
  const primer = (deli, sporocilo) => {
    const dir = fs.mkdtempSync(path.join(os.tmpdir(), "sestava-"));
    try {
      fs.mkdirSync(path.join(dir, "aplikacija"));
      fs.writeFileSync(path.join(dir, "zunaj.js"), "export const x = 1;\n");
      for (const [f, src] of Object.entries(deli)) fs.writeFileSync(path.join(dir, f), src);
      assert.throws(() => sestaviApp(dir), sporocilo);
    } finally {
      fs.rmSync(dir, { recursive: true, force: true });
    }
  };
  const app = `import { a } from "./aplikacija/a.js";\nexport { a };\n`;
  primer({ "app.js": `import { a as b } from "./aplikacija/a.js";\n`, "aplikacija/a.js": "function a() {}\nexport { a };\n" }, /pod drugim imenom/);
  primer({ "app.js": app, "aplikacija/a.js": "function b() {}\nexport { b as a };\n" }, /preimenovan izvoz/);
  primer({ "app.js": app, "aplikacija/a.js": "export function a() {}\n" }, /samo export \{/);
  primer({ "app.js": app, "aplikacija/a.js": 'export { x as a } from "../zunaj.js";\n' }, /samo export \{/);
  primer({ "app.js": `export * from "./zunaj.js";\n${app}`, "aplikacija/a.js": "function a() {}\nexport { a };\n" }, /export … from v app\.js/);
  primer({ "app.js": app, "aplikacija/a.js": 'function a() { return import("./b.js"); }\nexport { a };\n' }, /brez poti \.\.\//);
  primer({ "app.js": app, "aplikacija/a.js": "const u = import.meta.url;\nfunction a() {}\nexport { a };\n" }, /import\.meta/);
  primer({ "app.js": `import { b } from "./aplikacija/b.js";\n${app}`, "aplikacija/b.js": "function a() {}\nconst b = 1;\nexport { b };\n", "aplikacija/a.js": "function a() {}\nexport { a };\n" }, /na vrhu že/);
  primer({ "app.js": `import { b } from "./aplikacija/b.js";\n${app}`, "aplikacija/b.js": "const b = 1;\nexport { b };\n", "aplikacija/a.js": 'import { x } from "../zunaj.js";\nfunction a() {}\nexport { a };\n' }, /prvič uvozi šele za kodo/);
  primer({ "app.js": `import { x } from "./zunaj.js";\n${app}`, "aplikacija/a.js": 'import { y as x } from "../drugo.js";\nfunction a() {}\nexport { a };\n' }, /uvoženo od drugod/);
});

test("strežnik: /app.js je en modul (vsi deli, brez zahtev zanje), ETag in 304, no-cache, X-Evklid-App; modulepreload brez delov", () =>
  streznik({}, async (base) => {
    const r = await fetch(base + "/app.js", { headers: { "accept-encoding": "br" } });
    assert.equal(r.status, 200);
    assert.equal(r.headers.get("content-encoding"), "br");
    assert.equal(r.headers.get("cache-control"), "no-cache");
    assert.match(r.headers.get("content-type"), /^text\/javascript/);
    assert.ok(r.headers.get("x-evklid-app"));
    const koda = await r.text();
    assert.equal(koda, sestaviApp(PUB).koda, "testi brez krčenja: sestava kot je");
    const etag = r.headers.get("etag");
    assert.match(etag, /-br"$/);
    assert.equal((await fetch(base + "/app.js", { headers: { "accept-encoding": "br", "if-none-match": etag } })).status, 304);
    const brez = await fetch(base + "/app.js", { headers: { "accept-encoding": "identity" } });
    assert.equal(brez.headers.get("content-encoding"), null);
    assert.equal(await brez.text(), koda);
    const html = await (await fetch(base + "/")).text();
    assert.match(html, /<link rel="modulepreload" href="\/app\.js"/);
    assert.doesNotMatch(html, /aplikacija\//, "vstopna stran ne nalaga delov posebej");
    assert.doesNotMatch(await (await fetch(base + "/lene-odvisnosti.js")).text(), /aplikacija\//, "leni moduli ne nalagajo delov posebej");
  }));

test("strežnik z EVKLID_SESTAVA=0: /app.js in deli kot datoteke (kot pred sestavo)", () =>
  streznik({ EVKLID_SESTAVA: "0" }, async (base) => {
    assert.equal(await (await fetch(base + "/app.js")).text(), fs.readFileSync(path.join(PUB, "app.js"), "utf8"));
    assert.match(await (await fetch(base + "/")).text(), /modulepreload" href="\/aplikacija\/api\.js"/);
  }));
