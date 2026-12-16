import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync, readdirSync } from "node:fs";

const root = new URL("../../", import.meta.url);
const read = (file) => readFileSync(new URL(file, root), "utf8");
const css = read("public/style.css");
const rules = read("public/folio.css");
const declarations = (s) => Object.fromEntries([...s.matchAll(/--([\w-]+):\s*([^;]+);/g)].map(([, k, v]) => [k, v.trim()]));
const light = declarations(css.match(/:root \{\n([\s\S]*?)\n\}/)[1]);
const dark = declarations(css.match(/:root\.dark \{\n([\s\S]*?)\n\}/)[1]);
function lum(hex) {
  const values = hex.slice(1).match(/../g).map((s) => parseInt(s, 16) / 255)
    .map((x) => x <= 0.04045 ? x / 12.92 : ((x + 0.055) / 1.055) ** 2.4);
  return values[0] * 0.2126 + values[1] * 0.7152 + values[2] * 0.0722;
}
const contrast = (a, b) => (Math.max(lum(a), lum(b)) + 0.05) / (Math.min(lum(a), lum(b)) + 0.05);
test("Folio text, accent and buttons are legible in both modes", () => {
  for (const p of [light, dark]) {
    for (const bg of ["bg", "surface", "surface-2", "accent-soft"]) {
      assert.ok(contrast(p.text, p[bg]) >= 7, "text on " + bg);
      assert.ok(contrast(p.muted, p[bg]) >= 4.5, "muted on " + bg);
      assert.ok(contrast(p.accent, p[bg]) >= 4.5, "accent on " + bg);
    }
    assert.ok(contrast(p.accent, p["accent-text"]) >= 4.5);
    for (const hero of ["hero-a", "hero-b"]) assert.ok(contrast(p[hero], "#ffffff") >= 4.5);
  }
});
test("all standalone HTML entry points use Folio", () => {
  for (const name of readdirSync(new URL("public/", root)).filter((x) => x.endsWith(".html"))) {
    assert.match(read("public/" + name), /href="\/?folio\.css"/, name);
  }
});
test("native shell shares the web palette", () => {
  const mobile = read("mobile/src/lib/theme.ts");
  for (const [mode, p] of [["light", light], ["dark", dark]]) {
    const b = mobile.match(new RegExp("const " + mode + "(?:: typeof light)? = \\{([\\s\\S]*?)\\n\\};"))[1];
    for (const [native, web] of Object.entries({ bg: "bg", surface: "surface", surface2: "surface-2", text: "text", muted: "muted", border: "border", accent: "accent", accentSoft: "accent-soft", accentText: "accent-text", heroA: "hero-a", heroB: "hero-b" })) {
      assert.equal(b.match(new RegExp("\\b" + native + ': "(#[0-9A-Fa-f]{6})"'))[1].toLowerCase(), p[web], mode + " " + native);
    }
  }
});
test("Folio leaves hidden views and the existing navigation in charge", () => {
  assert.doesNotMatch(rules, /\[hidden\]\s*\{[^}]*display\s*:/);
  assert.doesNotMatch(rules, /padding-inline-start: var\(--folio-rail\)/);
  assert.match(rules, /\.docked, \.pad-open, \.tk-open/);
  assert.match(rules, /forced-colors: active/);
});

test("Folio is the final app stylesheet and remains in first-paint styles", () => {
  const links = [...read("public/index.html").matchAll(/<link rel="stylesheet" href="([^"]+)">/g)].map((m) => m[1]);
  assert.equal(links.at(-1), "folio.css");
  assert.match(read("server/jedro/vstopna-stran.js"), /PRVI_IZRIS = \[[^\]]*"folio\.css"/);
  assert.match(rules, /--folio-revision: 6;/);
});
test("Folio study index retains actual actions, state and visible keyboard targets", () => {
  const markup = read("public/zacetna.js");
  assert.match(markup, /data-open="\$\{tp.id\}"/);
  assert.match(markup, /p.next.id === tp.id/);
  assert.match(markup, /--p:\$\{pct\}/);
  assert.match(rules, /#path-content \.node\.current::before \{ content: none; \}/);
  assert.match(rules, /#path-content \.node \{[\s\S]*?min-height: 48px;/);
});

test("Folio original illustrated index shows only data derived from the learning path", () => {
  const markup = read("public/zacetna.js");
  assert.match(markup, /const completed = relevant\.filter/);
  assert.match(markup, /value="\$\{completed\}" max="\$\{relevant.length\}"/);
  for (const name of ["compass", "pencil", "review", "notebook", "cards"]) {
    const svg = read("public/folio/" + name + ".svg");
    assert.match(svg, /<svg/);
    assert.doesNotMatch(svg, /<script|<image|https?:\/\/(?!www\.w3\.org)/);
  }
});

test("Folio 4 reuses the full mathematical solid viewer and releases it when hidden", () => {
  const bridge = read("public/graph/folio-telesa.js");
  assert.match(read("public/graph/tools-groups.js"), /\["geo", \["vec", "plot3", "telesa"\]\]/);
  assert.match(bridge, /import\("\.\.\/3d\/modeli\/matematika\/telesa\.js"\)/);
  assert.match(bridge, /api\.unici\(\)/);
  assert.match(bridge, /new ResizeObserver\(resize\)/);
  assert.match(read("public/3d/modeli/matematika/telesa.js"), /uInk \* \(1\.0 - uSteklo\)/);
  assert.match(read("public/3d/pregledovalnik.js"), /info\.id === "telesa" && String\(zacetek\.folio\) === "1"/);
  assert.match(rules, /--folio-key-bed: #2b2420/);
  const links = [...read("public/kalkulator.html").matchAll(/<link rel="stylesheet" href="([^"]+)">/g)].map((m) => m[1]);
  assert.equal(links.at(-1), "folio.css");
});

test("Folio 5 ships the local ink plates and a complete set of tab drawings", () => {
  const sources = new Set([...rules.matchAll(/url\("\/folio\/([\w-]+\.svg)"\)/g)].map((m) => m[1]));
  for (const name of ["stamps", "alps", "edge", "edge-dark", "line", "paper"]) assert.ok(sources.has(name + ".svg"), name);
  for (const name of sources) {
    const svg = read("public/folio/" + name);
    assert.match(svg, /^<svg/);
    assert.doesNotMatch(svg, /<script|<image|<foreignObject|https?:\/\/(?!www\.w3\.org)/i);
  }
  const stamps = read("public/folio/stamps.svg");
  const tiles = [...rules.matchAll(/--stamp: ([\d.]+)% ([\d.]+)%;/g)].map(([, x, y]) => Math.round(+x / 20) + 6 * Math.round(+y * 3 / 100));
  assert.deepEqual(tiles, [...Array(24).keys()]);
  assert.equal((stamps.match(/<g id="/g) || []).length, tiles.length);
  const tabs = [...read("public/index.html").matchAll(/<button [^>]+data-view="[^"]+"[^>]*><i data-icon="([^"]+)"/g)];
  assert.ok(tabs.length >= 15);
  for (const [, name] of tabs) assert.ok(rules.includes(`[data-i="${name}"]`), name);
  const loader = read("public/icons.js").split("  let stamps;")[1].split("\n}")[0];
  assert.ok(loader.includes("stamps.onload") && loader.includes("stamps.onerror"));
  assert.ok(read("scripts/slike/build-icons.js").includes(loader), "regeneration preserves the offline fallback");
});

test("Native tabs use bundled 1x and 3x illustrations without changing destinations", () => {
  const tabs = read("mobile/src/app/(tabs)/_layout.tsx");
  assert.deepEqual([...tabs.matchAll(/<NativeTabs.Trigger name="(\w+)"/g)].map((m) => m[1]), ["index", "textbook", "tutor", "scan", "me"]);
  for (const name of ["map", "book", "tutor", "camera", "profile"]) {
    assert.ok(tabs.includes("assets/folio/" + name + ".png"));
    for (const [suffix, size] of [["", 25], ["@3x", 75]]) {
      const file = readFileSync(new URL(`mobile/assets/folio/${name}${suffix}.png`, root));
      assert.equal(file.readUInt32BE(16), size);
      assert.equal(file.readUInt32BE(20), size);
    }
  }
});

test("Folio – preizkusna prijava in stran 404 imata vdelano risbo brez dodatnega prenosa", async () => {
  const { folioGlava, folioSlog } = await import("../../server/jedro/folio-list.js");
  const { simplePage } = await import("../../server/jedro/ni-strani.js");
  const page = simplePage({ title: "Te strani ni", body: "<p>404</p>" });
  assert.ok(page.includes(folioGlava) && page.includes(folioSlog));
  assert.doesNotMatch(page, /<script\b|<link rel="stylesheet"/);
  assert.equal(Buffer.from(folioGlava.match(/base64,([^"]+)/)[1], "base64").toString(), read("public/folio/alps.svg"));
  assert.match(folioSlog, /prefers-color-scheme: dark/);
  assert.match(folioSlog, /:focus-visible/);
});
