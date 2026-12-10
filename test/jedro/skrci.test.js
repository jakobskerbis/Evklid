// Skrčene datoteke JS in CSS (N-08c, server/jedro/skrci.js): manjši prenos, ista koda in isti slogi; vendor in sw.js
// nespremenjena, aplikacija se s skrčenimi datotekami odpre brez napak.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import zlib from "node:zlib";
import { createRequire } from "node:module";
import { fileURLToPath } from "node:url";
import * as acorn from "acorn";
import { createApp } from "../../server/app.js";
import { openDb } from "../../server/db.js";
import os from "node:os";
import path from "node:path";
import { skrciJs, skrciVklopljeno, skrciVrsta } from "../../server/jedro/skrci.js";
import { compressedStatic } from "../../server/jedro/compress.js";
import { sestaviApp } from "../../server/jedro/sestava-app.js";

const require = createRequire(import.meta.url);

test("vklop: produkcija ali EVKLID_SKRCI=1; EVKLID_SKRCI=0 izklopi; razvoj in testi brez", () => {
  assert.equal(skrciVklopljeno({}), false);
  assert.equal(skrciVklopljeno({ EVKLID_SKRCI: "1" }), true);
  assert.equal(skrciVklopljeno({ RENDER: "true" }), true);
  assert.equal(skrciVklopljeno({ NODE_ENV: "production" }), true);
  assert.equal(skrciVklopljeno({ RENDER: "true", EVKLID_SKRCI: "0" }), false);
});

test("skrciJs: brez komentarjev, imena ostanejo, koda se razčleni; sw.js in ne-JS se ne krčita", async () => {
  const src = fs.readFileSync(new URL("../../public/aplikacija/nastavitve.js", import.meta.url)); // del app.js (reloadIfNewer)
  const out = await skrciJs(src, "public/aplikacija/nastavitve.js");
  assert.ok(out.length < src.length * 0.8, `manjša datoteka (${out.length} / ${src.length})`);
  const code = out.toString("utf8");
  assert.doesNotThrow(() => acorn.parse(code, { ecmaVersion: "latest", sourceType: "module" }));
  assert.ok(!/\/\/ Service worker izve/.test(code), "komentarji odstranjeni");
  assert.ok(/function reloadIfNewer\(/.test(code), "imena funkcij ostanejo (berljive napake)");
  assert.equal(await skrciJs(fs.readFileSync(new URL("../../public/sw.js", import.meta.url)), "public/sw.js"), null);
  assert.equal(await skrciJs(Buffer.from("<p>besedilo</p>"), "public/index.html"), null);
  assert.equal(await skrciJs(Buffer.from("{}"), "public/i18n/ui/en.json"), null);
});

test("skrciJs: CSS brez komentarjev in presledkov; vrednosti, vrstni red in licenčni komentar ostanejo", async () => {
  const src = [
    "/* komentar */",
    '.a  >  .b[data-x="y"] { color : #ffffff ; margin : 0.5px 0px ; }',
    "@media (max-width: 600px) {",
    "  .a { top: calc(1px + 2px); --rob: 1px solid red; }",
    "}",
    "/*! licenca */",
    "",
  ].join("\n");
  const out = (await skrciJs(Buffer.from(src), "public/x.css")).toString();
  // brez minifySyntax: #ffffff ne postane #fff, 0.5px ne .5px, 0px ne 0; presledka v calc() in v lastnosti po meri ostaneta
  assert.equal(out, ".a>.b[data-x=y]{color:#ffffff;margin:0.5px 0px}@media(max-width:600px){.a{top:calc(1px + 2px);--rob: 1px solid red}}/*! licenca */\n");
});

test("skrciJs: slog z napako v zapisu gre nespremenjen (esbuild bi jo popravil po svoje); enkrat na datoteko v dnevnik", async (t) => {
  const warn = t.mock.method(console, "warn", () => {});
  // odvečen zaklepaj, nezaprt blok, calc brez presledka pred minusom: esbuild vse tri popravi in samo opozori
  for (const src of [".a{color:red}} .b{color:blue}", ".a{color:red} @media (max-width:600px){.b{color:blue}", ".a{width:calc(100% -10px)}"]) {
    assert.equal(await skrciJs(Buffer.from(src), "public/slab.css"), null, src);
  }
  assert.equal(await skrciJs(Buffer.from(".a{color:red}}"), "public/slab2.css"), null);
  assert.equal(warn.mock.callCount(), 2);
  assert.match(String(warn.mock.calls[0].arguments[0]), /slog public\/slab\.css ni skrčen, gre nespremenjen/);
  // veljaven slog se krči naprej; opozorilo esbuild pri JS datoteke ne ustavi (tam ne spremeni pomena)
  assert.equal((await skrciJs(Buffer.from(".a { color: red }\n"), "public/dober.css")).toString(), ".a{color:red}\n");
  assert.ok(await skrciJs(Buffer.from("if (a == NaN) b();\n"), "public/opozorilo.js"));
});

test("skrciJs: navadni skripti ES5 ostanejo ES5 (catch z imenom); napaka krčenja enkrat v dnevnik", async (t) => {
  const out = (await skrciJs(Buffer.from("var a;\ntry { a = f(); } catch (e) { a = 0; }\n"), "zacetek.js")).toString();
  assert.match(out, /catch\(e\)/, out);
  const warn = t.mock.method(console, "warn", () => {});
  await assert.rejects(skrciJs(Buffer.from("const = ;"), "slaba1.js"));
  await assert.rejects(skrciJs(Buffer.from("let let;"), "slaba2.js"));
  assert.equal(warn.mock.callCount(), 1);
  assert.match(String(warn.mock.calls[0].arguments[0]), /krčenje JS ni uspelo \(slaba1\.js\)/);
});

test("skrciJs: največ dve krčenji hkrati (prvo odprtje po objavi: ~130 modulov naenkrat, esbuild sicer zraste)", async () => {
  const src = fs.readFileSync(new URL("../../public/app.js", import.meta.url));
  const vse = Array.from({ length: 12 }, (_, i) => skrciJs(src, `public/a${i}.js`));
  assert.deepEqual(skrciVrsta(), { tece: 2, caka: 10 });
  let najvec = 0;
  const merilnik = setInterval(() => (najvec = Math.max(najvec, skrciVrsta().tece)), 1);
  const izhod = await Promise.all(vse);
  clearInterval(merilnik);
  assert.ok(najvec <= 2, `hkrati ${najvec}`);
  assert.ok(izhod.every((b) => b.equals(izhod[0]) && b.length < src.length * 0.8));
  assert.deepEqual(skrciVrsta(), { tece: 0, caka: 0 });
  // napaka razčlenjevanja sprosti mesto
  await assert.rejects(skrciJs(Buffer.from("const = ;"), "public/x.js"));
  assert.deepEqual(skrciVrsta(), { tece: 0, caka: 0 });
});

test("strežnik z vklopom: /app.js skrčen (brotli), oznaka ETag -s; /sw.js in vendor nespremenjena; brez vklopa izvirnik", async () => {
  const get = async (base, p) => {
    const r = await fetch(base + p, { headers: { "accept-encoding": "br" } });
    const buf = Buffer.from(await r.arrayBuffer());
    // fetch v Node sam razpakira; glava pove, ali je bil odgovor stisnjen
    return { buf, etag: r.headers.get("etag") || "", enc: r.headers.get("content-encoding"), app: r.headers.get("x-evklid-app") };
  };
  const zagon = async (skrci) => {
    const prej = process.env.EVKLID_SKRCI;
    process.env.EVKLID_SKRCI = skrci ? "1" : "0";
    try {
      const app = createApp(openDb(":memory:"), { scheduler: false, log: { error() {}, warn() {}, info() {} } });
      const s = app.listen(0);
      return { base: `http://127.0.0.1:${s.address().port}`, close: () => s.close() };
    } finally {
      if (prej === undefined) delete process.env.EVKLID_SKRCI;
      else process.env.EVKLID_SKRCI = prej;
    }
  };
  // /app.js je sestavljen iz public/app.js in delov v public/aplikacija/ (server/jedro/sestava-app.js).
  const src = Buffer.from(sestaviApp(fileURLToPath(new URL("../../public", import.meta.url))).koda);
  const slog = fs.readFileSync(new URL("../../public/style.css", import.meta.url));
  const z = await zagon(true);
  let zApp;
  try {
    const a = await get(z.base, "/app.js");
    zApp = a.app;
    assert.ok(a.buf.length < src.length * 0.8, `skrčen app.js (${a.buf.length} / ${src.length})`);
    assert.match(a.etag, /-br-s"$/);
    const css = await get(z.base, "/style.css");
    assert.ok(css.buf.length < slog.length * 0.85 && !css.buf.includes("/*"), `skrčen style.css (${css.buf.length} / ${slog.length})`);
    assert.match(css.etag, /-br-s"$/);
    const sw = await get(z.base, "/sw.js");
    assert.ok(sw.buf.toString().includes("const TIMEOUT"), "sw.js ni skrčen");
    const katex = await get(z.base, "/vendor/katex/katex.min.js");
    assert.ok(katex.buf.length > 1000 && !/-s"$/.test(katex.etag), "vendor nespremenjen");
  } finally {
    z.close();
  }
  const n = await zagon(false);
  try {
    const a = await get(n.base, "/app.js");
    assert.ok(a.buf.equals(src), "brez vklopa izvirnik (nesestavljen ni skrčen)");
    assert.ok((await get(n.base, "/style.css")).buf.equals(slog), "brez vklopa izvirni style.css");
    // Vklop/izklop brez nove gradnje (iste datoteke, isti commit): nova različica datotek, sicer service worker
    // (public/sw.js appFile, kopija iste različice brez omrežja) še naprej streže skrčene kopije.
    assert.ok(zApp && a.app && zApp !== a.app, `različica datotek ${zApp} / ${a.app}`);
  } finally {
    n.close();
  }
});

test("compressedStatic s krčenjem: ETag iz načina krčenja, 304, napaka krčenja pošlje izvirnik", async () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "skrci-"));
  const src = `// komentar\nexport const a = ${JSON.stringify("x".repeat(2000))};\n`;
  fs.writeFileSync(path.join(dir, "m.js"), src);
  fs.writeFileSync(path.join(dir, "slab.js"), "const = ;\n".repeat(200));
  const klic = async (mw, url, headers = {}) => {
    const res = { headers: {}, status: 200, body: null, setHeader(k, v) { this.headers[k.toLowerCase()] = v; }, end(b) { this.body = b ?? null; return this; } };
    res.status = function (c) { this.code = c; return this; };
    let naprej = false;
    await mw({ method: "GET", path: url, headers: { "accept-encoding": "br", ...headers } }, res, () => (naprej = true));
    return { naprej, code: res.code || 200, etag: res.headers.etag, body: res.body && zlib.brotliDecompressSync(res.body).toString() };
  };
  const krci = (oznaka) => Object.assign((buf, f) => skrciJs(buf, f), { oznaka });
  const a = compressedStatic([["/", dir]], { skrci: krci("esbuild-1") });
  const b = compressedStatic([["/", dir]], { skrci: krci("esbuild-2") });
  const brez = compressedStatic([["/", dir]]);
  const ra = await klic(a, "/m.js");
  assert.ok(!ra.body.includes("komentar") && ra.body.length < src.length, "skrčeno");
  assert.match(ra.etag, /-br-s"$/);
  assert.notEqual((await klic(b, "/m.js")).etag, ra.etag, "nova različica esbuild: nova oznaka (brskalnik ne obdrži stare skrčene kopije)");
  assert.notEqual((await klic(brez, "/m.js")).etag, ra.etag);
  assert.equal((await klic(a, "/m.js", { "if-none-match": ra.etag })).code, 304);
  const slab = await klic(a, "/slab.js");
  assert.equal(slab.code, 200);
  assert.equal(slab.body, fs.readFileSync(path.join(dir, "slab.js"), "utf8"), "napaka krčenja: izvirnik");
  fs.rmSync(dir, { recursive: true, force: true });
});

// Vse datoteke CSS aplikacije (public/ brez knjižnic v vendor).
const PUBLIC = fileURLToPath(new URL("../../public", import.meta.url));
function slogi(dir = PUBLIC) {
  const najdene = [];
  for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
    const p = path.join(dir, e.name);
    if (e.isDirectory()) e.name === "vendor" || najdene.push(...slogi(p));
    else if (e.name.endsWith(".css")) najdene.push(p);
  }
  return najdene.sort();
}

// Besedilo CSS brez komentarjev in presledkov, z enotnim zapisom tega, kar esbuild zapiše drugače, pomeni pa v vseh
// brskalnikih isto: ubežni zapis znaka v nizu (\00a0 → znak), narekovaji v url() in okoli imena v izbirniku atributa
// ([a="b"] → [a=b]), podpičje pred zaklepajem.
function brezOblike(css) {
  let o = "";
  for (let i = 0; i < css.length; ) {
    const c = css[i];
    if (c === "/" && css[i + 1] === "*") {
      const j = css.indexOf("*/", i + 2);
      i = j < 0 ? css.length : j + 2;
    } else if (c === '"' || c === "'") {
      let j = i + 1;
      while (j < css.length && css[j] !== c) j += css[j] === "\\" ? 2 : 1;
      o += `"${css.slice(i + 1, j).replace(/\\([0-9a-f]{1,6}) ?/gi, (_, h) => String.fromCodePoint(parseInt(h, 16)))}"`;
      i = j + 1;
    } else {
      if (!/\s/.test(c)) o += c;
      i++;
    }
  }
  return o
    .replace(/url\("([^"\\()\s]*)"\)/g, "url($1)")
    .replace(/="(-?[A-Za-z_][\w-]*)"(?=\]|[is]\])/g, "=$1")
    .replace(/;+\}/g, "}")
    .replace(/;+$/, "");
}

test("CSS: skrčena datoteka ima razen komentarjev in presledkov isto besedilo kot izvirnik (vse datoteke aplikacije)", async (t) => {
  // Varuje tudi pravila, ki jih Chromium ne pozna (-webkit-, -moz-): spodnji test z brskalnikom jih ne vidi.
  const datoteke = slogi();
  assert.ok(datoteke.length >= 25, `datotek ${datoteke.length}`);
  let izv = 0;
  let skr = 0;
  for (const f of datoteke) {
    const a = fs.readFileSync(f);
    // null: esbuild pri tej datoteki opozarja (napaka v zapisu), strežnik jo pošlje nespremenjeno
    const m = (await skrciJs(a, f)) ?? a;
    if (m === a) t.diagnostic(`${path.relative(PUBLIC, f)} ni skrčena (esbuild opozarja na napako v zapisu)`);
    izv += a.length;
    skr += m.length;
    const x = brezOblike(a.toString("utf8"));
    const y = brezOblike(m.toString("utf8"));
    let i = 0;
    while (i < x.length && x[i] === y[i]) i++;
    assert.ok(x === y, `${path.relative(PUBLIC, f)}: izvirnik »${x.slice(Math.max(0, i - 40), i + 40)}«, skrčeno »${y.slice(Math.max(0, i - 40), i + 40)}«`);
  }
  assert.ok(skr < izv * 0.85, `skrčeno ${skr} / ${izv}`);
});

let chromium = null;
try {
  chromium = await require("playwright").chromium.launch();
} catch {}
// WebKit (Safarijev pogon): v CI je nameščen, lokalno navadno ne; brez njega se test izpusti.
let webkit = null;
try {
  webkit = await require("playwright").webkit.launch();
} catch {}
test.after(() => Promise.all([chromium?.close(), webkit?.close()]));

for (const [ime, brskalnik] of [["Chromium", () => chromium], ["WebKit", () => webkit]])
  test(`CSS: ${ime} skrčeno datoteko razčleni v ista pravila in iste deklaracije kot izvirnik (vse datoteke aplikacije)`, { skip: brskalnik() ? false : `Playwright ${ime} ni nameščen`, timeout: 120000 }, () => istaPravila(brskalnik()));

// Primerjava dveh zapisov istega sloga v brskalniku: vrstica na pravilo (P), deklaracijo (D) ali pravilo brez telesa (B).
// Vrne razlike (največ 5) ter število pravil in deklaracij izvirnika.
const primerjajSloga = (p, izvirnik, skrceno) =>
  p.evaluate(
    ([izvirnik, skrceno]) => {
      // Vrednost z var() ali env() in lastnost po meri brskalnik hrani kot besedilo: presledek za vejico in narekovaji
      // v url() tam ostanejo, kot so zapisani, pomen pa je isti. Vse druge vrednosti so zapisane iz razčlenjene oblike.
      const enotno = (v) => v.replace(/,\s+/g, ",").replace(/url\((["'])([^"'()\\\s]+)\1\)/g, "url($2)");
      // Medijsko lastnost, ki je brskalnik ne pozna (WebKit: prefers-reduced-transparency), hrani kot besedilo, zato
      // presledek za dvopičjem ostane, kot je zapisan; taka lastnost ni izpolnjena ne glede na presledek. Samo pri @media
      // in samo za dvopičjem: presledek pred oklepajem (»not (« proti »not(«) pomen spremeni in mora ostati razlika.
      const pogoj = (r) => (r instanceof CSSMediaRule ? r.conditionText.replace(/:\s+/g, ":") : r.conditionText);
      const zapis = (css) => {
        const list = new CSSStyleSheet();
        list.replaceSync(css);
        const vrstice = [];
        const sprehod = (pravila, globina) => {
          for (const r of pravila) {
            const glava = r.selectorText ?? (r.conditionText == null ? null : pogoj(r)) ?? r.name ?? r.keyText ?? "";
            vrstice.push(`${globina}|P|${r.constructor.name}|${glava}`);
            if (r.style)
              for (let i = 0; i < r.style.length; i++) {
                const l = r.style[i];
                vrstice.push(`${globina}|D|${l}|${enotno(r.style.getPropertyValue(l))}|${r.style.getPropertyPriority(l)}`);
              }
            else if (!r.cssRules) vrstice.push(`${globina}|B|${r.cssText}`);
            if (r.cssRules?.length) sprehod(r.cssRules, globina + 1);
          }
        };
        sprehod(list.cssRules, 0);
        return vrstice;
      };
      const x = zapis(izvirnik);
      const y = zapis(skrceno);
      const razlike = [];
      // Enako dolga zapisa: vse različne vrstice (ena razlika drugih ne zamakne); sicer prva in obe dolžini.
      for (let i = 0; i < Math.max(x.length, y.length) && razlike.length < 5; i++)
        if (x[i] !== y[i]) {
          razlike.push({ vrstica: i, izvirnik: x[i], skrceno: y[i], ...(x.length === y.length ? {} : { vrstic: [x.length, y.length] }) });
          if (x.length !== y.length) break;
        }
      return { razlike, pravil: x.filter((v) => v.split("|")[1] === "P").length, deklaracij: x.filter((v) => v.split("|")[1] === "D").length };
    },
    [izvirnik, skrceno],
  );

async function istaPravila(brskalnik) {
  const p = await brskalnik.newPage();
  try {
    await p.setContent("<!doctype html><html><body></body></html>");
    let pravil = 0;
    let deklaracij = 0;
    const razlike = [];
    for (const f of slogi()) {
      const a = fs.readFileSync(f);
      const m = (await skrciJs(a, f)) ?? a;
      const r = await primerjajSloga(p, a.toString("utf8"), m.toString("utf8"));
      for (const x of r.razlike) razlike.push({ datoteka: path.relative(PUBLIC, f), ...x });
      pravil += r.pravil;
      deklaracij += r.deklaracij;
    }
    // Vse razlike vseh datotek naenkrat: WebKit teče samo v CI, en zagon naj pokaže vse.
    assert.deepEqual(razlike, []);
    assert.ok(pravil > 5000 && deklaracij > 30000, `pravil ${pravil}, deklaracij ${deklaracij}`);
  } finally {
    await p.close();
  }
}

test("CSS: primerjava pravil spregleda samo presledek v neznani medijski lastnosti; prave razlike ostanejo", { skip: chromium || webkit ? false : "Playwright ni nameščen", timeout: 60000 }, async () => {
  const p = await (chromium || webkit).newPage();
  try {
    const telo = "{a{color:red}}";
    const razlik = async (x, y) => (await primerjajSloga(p, x + telo, y + telo)).razlike.length;
    // Neznana lastnost ostane besedilo (Chromium in WebKit): izvirnik s presledkom, skrčeno brez.
    assert.equal(await razlik("@media (neznana-lastnost: 3) and (min-width: 600px)", "@media(neznana-lastnost:3)and (min-width:600px)"), 0);
    assert.equal(await razlik("@media (min-width: 600px)", "@media (min-width: 601px)"), 1, "druga vrednost");
    assert.equal(await razlik("@media (neznana-lastnost: 3)", "@media (neznana-lastnost: 4)"), 1, "druga vrednost neznane lastnosti");
    assert.equal(await razlik("@media not (hover: hover)", "@media not(hover:hover)"), 1, "»not(« je funkcija, ne zanikanje");
    assert.equal(await razlik("@supports (height: 1dvh)", "@supports (height: 2dvh)"), 1, "@supports");
    assert.equal((await primerjajSloga(p, "a{color:red;margin:0}", "a{color:red}")).razlike.length, 1, "manjkajoča deklaracija");
    assert.deepEqual((await primerjajSloga(p, "a{color:red}b{color:blue}", "a{color:red}")).razlike[0]?.vrstic, [4, 2], "manjkajoče pravilo");
  } finally {
    await p.close();
  }
});

test("aplikacija s skrčenimi datotekami: Učna pot se odpre, inštruktor odgovori, brez napak na strani", { skip: chromium ? false : "Playwright Chromium ni nameščen", timeout: 180000 }, async () => {
  process.env.EVKLID_SKRCI = "1";
  const META = '\n<<META subject=MAT topic="-" error=0 mode=A flag=none done=0>>';
  const streamFn = async ({ onText }) => {
    const text = "Seštej enice: $2 + 0 = 2$." + META;
    onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn" };
  };
  let app;
  try {
    app = createApp(openDb(":memory:"), { scheduler: false, streamFn, log: { error() {}, warn() {}, info() {} } });
  } finally {
    delete process.env.EVKLID_SKRCI;
  }
  const s = app.listen(0);
  const base = `http://127.0.0.1:${s.address().port}`;
  const ctx = await chromium.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, serviceWorkers: "block" });
  try {
    const p = await ctx.newPage();
    const napake = [];
    p.on("pageerror", (e) => napake.push(e.message));
    await p.goto(base + "/healthz");
    const id = await p.evaluate(() =>
      fetch("/api/students", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify({ name: "Nika", settings: { interests: [], educational_track: "OSNOVNA_SOLA", curriculum_level: "9. razred", subject: "MAT" } }) })
        .then((r) => r.json())
        .then((x) => x.id),
    );
    await p.evaluate((id) => (localStorage.setItem("studentId", String(id)), localStorage.setItem("evklid.tour", "1")), id);
    const skrcen = p.waitForResponse((r) => r.url().endsWith("/app.js"));
    await p.goto(base + "/");
    assert.match((await skrcen).headers()["etag"] || "", /-s"$/, "brskalnik dobi skrčen app.js");
    await p.waitForSelector("#view-path #xp-card .hero", { timeout: 60000 });
    await p.waitForFunction(() => window.evklid && window.evklid.showView, null, { timeout: 60000 });
    await p.evaluate(() => window.evklid.showView("chat"));
    await p.waitForSelector("#input", { state: "visible" });
    await p.fill("#input", "Koliko je 12 + 30?");
    await p.click("#send");
    await p.waitForSelector(".msg.assistant:not(.typing) .katex", { timeout: 30000 });
    await p.evaluate(() => window.evklid.showView("textbook"));
    await p.waitForSelector("#tb-q", { state: "visible" });
    assert.deepEqual(napake, []);
  } finally {
    await ctx.close();
    s.close();
  }
});
