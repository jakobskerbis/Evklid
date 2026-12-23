// AUDIT-248 (ChatGPT na #934, j kartica 19. 12. 2026 »Popravi: razumi zapis in navodilo«): natipkana ali prilepljena
// pretvorba »72 km/h → m/s« je dala »Ne poznam »→««, »->« pa »nepričakovan >«, ker je kalkulator pretvorbo prepoznal le
// po žetonih ⟦…⟧ iz menija Enote. Zdaj nedvoumen zapis (število z enoto → enota) da isto kot meni, nejasen zapis pa
// navodilo »Izberi enoti v meniju Enote«. Brez puščice ostane »72 km/h« račun 72·k·m/h, limita lim_(x->0) ostane limita.
import { test } from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { analyze, previewTex } from "../../public/graph/scisolve.js";
import { evaluate } from "../../public/graph/scicore.js";
import { analyzeLive } from "../../public/graph/sci-vnos.js";
import { tipkanaPretvorba, token } from "../../public/graph/enote.js";
import { LIVE_UI_LANGUAGES } from "../../public/i18n/languages.js";

const MENI = (n, a, b) => `${n} ${token(a)} → ${token(b)}`;
const vrednost = (r) => (r?.error ? r.error : { v: Number(r.value.toPrecision(12)), u: r.unit?.sym });

test("AUDIT-248: natipkana pretvorba je ista kot iz menija Enote", () => {
  const primeri = [
    // natipkano ali prilepljeno, isto iz menija, vrednost, enota
    ["72 km/h → m/s", MENI(72, "km/h", "m/s"), 20, "m/s"],
    ["72 km/h -> m/s", MENI(72, "km/h", "m/s"), 20, "m/s"],
    ["72km/h->m/s", MENI(72, "km/h", "m/s"), 20, "m/s"],
    ["72 km / h → m / s", MENI(72, "km/h", "m/s"), 20, "m/s"],
    ["2 l → ml", MENI(2, "L", "mL"), 2000, "mL"],
    ["5 µm → nm", MENI(5, "μm", "nm"), 5000, "nm"],
    ["9,81 m/s^2 → km/h^2", MENI("9,81", "m/s²", "km/h²"), 127137.6, "km/h²"],
    ["20 °C → K", MENI(20, "°C", "K"), 293.15, "K"],
    ["1 000 m → km", MENI("1 000", "m", "km"), 1, "km"],
    ["3·10^8 m/s → km/h", MENI("3·10^8", "m/s", "km/h"), 1.08e9, "km/h"],
    ["1e3 m → km", MENI("1e3", "m", "km"), 1, "km"],
  ];
  for (const [vnos, meni, v, u] of primeri) {
    const menijski = vrednost(analyze(meni, {}));
    assert.deepEqual(menijski, { v, u }, `meni ${meni}`);
    for (const f of [analyze, evaluate, analyzeLive]) assert.deepEqual(vrednost(f(vnos, {})), menijski, `${f.name}: ${vnos}`);
    assert.equal(previewTex(vnos, {}), previewTex(meni, {}), `zapis ${vnos}`);
  }
  // mešano: leva stran iz menija, desna natipkana
  assert.deepEqual(vrednost(analyze(`72 ${token("km/h")} → m/s`, {})), { v: 20, u: "m/s" });
  // različni količini: napaka pretvorbe kot iz menija, ne »Ne poznam »→««
  assert.deepEqual(analyze("5 km → kg", {}).error, analyze(MENI(5, "km", "kg"), {}).error);
});

test("AUDIT-248: nejasen zapis pretvorbe da navodilo, ne »Ne poznam »→««", () => {
  for (const vnos of ["72 kmh → m/s", "72 km/h →", "72 → m/s", "5 m + 3 m → cm", "72 km/h -> kmh", "1/2 h → min"]) {
    // (sproten predogled napak ne kaže: navodilo pride ob Izračunaj)
    for (const f of [analyze, evaluate]) assert.deepEqual(f(vnos, {})?.error, { code: "unitTarget", info: { typed: true } }, `${f.name}: ${vnos}`);
  }
  // z žetonom iz menija in brez (ali z neznano) ciljne enote ostane dosedanje sporočilo (pregled)
  for (const vnos of [`72 ${token("km/h")} → `, `72 ${token("km/h")} → foo`]) assert.deepEqual(analyze(vnos, {}).error, { code: "unitTarget", info: {} }, vnos);
  // dolg prilepljen vnos: hitro (brez vračanja regularnega izraza)
  const t0 = Date.now();
  for (const vnos of [`1 a${" ".repeat(20000)}! → m`, `1 m → a${" ".repeat(20000)}!`]) tipkanaPretvorba(vnos), analyze(vnos, {});
  assert.ok(Date.now() - t0 < 1000, `${Date.now() - t0} ms`);
  // tri strani ali drugo besedilo s puščico: kot prej (to ni pretvorba)
  for (const vnos of ["72 km/h → m/s → km/h", "x -> 0", "2 NaCl → 2 Na + Cl2"]) assert.equal(tipkanaPretvorba(vnos), null, vnos);
});

test("AUDIT-248: brez puščice km/h ostane račun k·m/h, puščica v limiti ostane limita (AUDIT-051)", () => {
  for (const vnos of ["72 km/h", "72 km/h + 3", "2 m"]) {
    assert.equal(tipkanaPretvorba(vnos), null, vnos);
    assert.ok(!analyze(vnos, {})?.unit, vnos);
  }
  assert.equal(analyze("72 km/h", {}).kind, "sym");
  for (const vnos of ["lim_(x->0)(sin(x)/x)", "lim_(x→0)(sin(x)/x)", "lim_{x->0} sin(x)/x"]) {
    assert.equal(tipkanaPretvorba(vnos), null, vnos);
    const r = analyze(vnos, {});
    assert.equal(r.value, 1, vnos);
  }
});

test("AUDIT-248: navodilo v vseh živih jezikih vmesnika", async () => {
  const sl = (await import("../../public/i18n/sl.js")).default;
  assert.match(sl["sc.errUnitTyped"], /meniju Enote/);
  for (const l of LIVE_UI_LANGUAGES.filter((x) => x !== "sl")) {
    const j = JSON.parse(fs.readFileSync(`public/i18n/ui/${l}.json`, "utf8"));
    assert.ok(j["sc.errUnitTyped"], l);
  }
});

const require = createRequire(import.meta.url);
let playwright = null;
try {
  playwright = require("playwright");
} catch {}
const PUB = path.resolve("public");
const KX = path.resolve("node_modules/katex/dist");
const PAGE = `<!doctype html><meta charset="utf-8"><link rel="stylesheet" href="/vendor/katex/katex.min.css"><link rel="stylesheet" href="/graph.css"><script src="/vendor/katex/katex.min.js"></script><div id="s" style="height:700px"></div>
<script type="module">
import { createScientific } from "/graph/sci.js";
localStorage.clear();
window.sci = createScientific(document.getElementById("s"), { t: (k) => k, icon: () => "", locale: () => "sl", storageKey: () => "t-sci", toast() {}, canSteps: () => false });
window.ready = true;
</script>`;

test("AUDIT-248: v kalkulatorju prilepljeno, natipkano in iz menija da 20 m/s, nejasno navodilo", { skip: playwright ? false : "Playwright ni nameščen" }, async (t) => {
  const server = http.createServer((req, res) => {
    const url = decodeURIComponent(req.url.split("?")[0]);
    if (url === "/stran.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(PAGE);
    const file = url.startsWith("/vendor/katex/") ? path.join(KX, url.slice(14)) : path.join(PUB, path.normalize(url));
    if (!(file.startsWith(PUB) || file.startsWith(KX)) || !fs.existsSync(file) || fs.statSync(file).isDirectory()) return res.writeHead(404).end();
    res.writeHead(200, { "content-type": file.endsWith(".js") ? "text/javascript" : file.endsWith(".css") ? "text/css" : "application/octet-stream" }).end(fs.readFileSync(file));
  });
  await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
  const browser = await playwright.chromium.launch();
  t.after(async () => {
    await browser.close();
    server.close();
  });
  const page = await browser.newPage();
  await page.goto(`http://127.0.0.1:${server.address().port}/stran.html`);
  await page.waitForFunction(() => window.ready);
  const rezultati = () => page.$$eval(".sc-h-row .sc-h-res annotation", (l) => l.map((a) => a.textContent));
  // prilepljeno (celotno besedilo naenkrat) in natipkano (tipka za tipko, tudi »->«)
  await page.fill(".sc-input", "72 km/h → m/s");
  await page.press(".sc-input", "Enter");
  await page.fill(".sc-input", "");
  await page.type(".sc-input", "72 km/h -> m/s");
  await page.press(".sc-input", "Enter");
  // iz menija Enote: 72, tipka km/h, tipka →, tipka m/s
  await page.fill(".sc-input", "72");
  // plošča Enote (izriše se ob prvem odprtju) prek plošče »Več«
  await page.$eval('.sc-key[data-ins="#more"]', (b) => b.click());
  await page.$eval('.sc-more .sc-mk[data-ins="#units"]', (b) => b.click());
  for (const ins of [token("km/h"), "→", token("m/s")]) await page.$eval(`.sc-units .sc-mk[data-ins="${ins}"]`, (b) => b.click());
  assert.equal(await page.inputValue(".sc-input"), MENI(72, "km/h", "m/s").replace(/ /g, ""));
  await page.press(".sc-input", "Enter");
  const r = await rezultati();
  assert.equal(r.length, 3, JSON.stringify(r));
  for (const x of r) assert.match(x, /20.*m\/s/, JSON.stringify(r));
  // nejasno: navodilo (t je tu ključ besedila)
  await page.fill(".sc-input", "72 kmh → m/s");
  await page.press(".sc-input", "Enter");
  assert.match(await page.textContent(".sc-live"), /sc\.errUnitTyped/);
});
