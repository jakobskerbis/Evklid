// Videz »Globina« (public/globina.css, j 30. 12. 2026): vsaka ikona na ploščici (.ic, .hero-icon, .land-ic …) ima 3D sliko.
// Brez slike bi bila ikona v slogu Čist nevidna (črte so skrite), zato nova ikona v .ic zahteva model v
// scripts/slike/ikone-3d-modeli.js in vrstico v globina.css.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";

const JAVNO = path.join(import.meta.dirname, "..", "..", "public");
const beri = (f) => fs.readFileSync(path.join(JAVNO, f), "utf8");
const css = beri("globina.css");
const slike = (pred) => new Map([...css.matchAll(new RegExp(`^${pred}\\[data-i="([a-z0-9-]+)"\\] \\{ --i3d: url\\("([^"]+)"\\); \\}$`, "gm"))].map((m) => [m[1], m[2]]));
const IC = slike("svg");
const HERO = slike("\\.hero-icon > ");
const moduli = fs.readdirSync(JAVNO).filter((f) => f.endsWith(".js"));

test("vsaka slika obstaja, je WebP in dovolj majhna; nobena datoteka ni odveč", () => {
  const vse = [...IC.values(), ...HERO.values()];
  assert.ok(IC.size > 30 && HERO.size >= 3);
  let skupaj = 0;
  for (const u of vse) {
    const b = fs.readFileSync(path.join(JAVNO, u));
    assert.equal(b.toString("latin1", 8, 12), "WEBP", u);
    assert.ok(b.length < 20 * 1024, `${u}: ${b.length} B`);
    skupaj += b.length;
  }
  assert.ok(skupaj < 320 * 1024, `vse ikone skupaj ${skupaj} B`);
  assert.deepEqual(fs.readdirSync(path.join(JAVNO, "ikone-3d")).sort(), vse.map((u) => path.basename(u)).sort());
});

test("ikone na ploščicah iz index.html in modulov imajo 3D sliko", () => {
  const imena = new Set([...beri("index.html").matchAll(/class="ic"[^>]*><i data-icon="([a-z0-9-]+)"/g)].map((m) => m[1]));
  const hero = new Set();
  for (const f of moduli) {
    const s = beri(f);
    // Neposredno ime: <span class="ic">${icon("camera")}</span>, tudi z izbiro ali rezervo ("a" : "b", || "c").
    for (const [, izraz] of s.matchAll(/class="ic"[^>]*>\$\{ic(?:on)?\(([^)]*(?:\([^)]*\)[^)]*)*)\)\}/g)) for (const m of izraz.matchAll(/"([a-z][a-z0-9-]*)"/g)) imena.add(m[1]);
    for (const m of s.matchAll(/class="hero-icon">\$\{icon\("([a-z0-9-]+)"\)/g)) hero.add(m[1]);
    for (const m of s.matchAll(/class="(?:fb-card-ic|pn-notice-ic)"[^>]*>\$\{icon\(([^)]*)\)/g)) for (const n of m[1].matchAll(/"([a-z][a-z0-9-]*)"/g)) imena.add(n[1]);
    // Vrstice prek pomožne funkcije: row("games", "gamepad-2", …).
    for (const m of s.matchAll(/\brow\("[a-z]+", "([a-z0-9-]+)"/g)) imena.add(m[1]);
  }
  // Seznami, iz katerih se ime ikone bere s spremenljivko.
  const kos = (f, od, do_) => { const s = beri(f), a = s.indexOf(od); assert.ok(a >= 0, `${f}: ${od}`); return s.slice(a, s.indexOf(do_, a)); };
  for (const m of kos("zacetna.js", "GOAL_MODES = {", "};").matchAll(/: \["([a-z0-9-]+)"/g)) imena.add(m[1]);
  for (const m of kos("textbook.js", "REF_ICONS = {", "}").matchAll(/: "([a-z0-9-]+)"/g)) imena.add(m[1]);
  for (const m of beri("quick-start.js").matchAll(/\bic: "([a-z0-9-]+)"/g)) imena.add(m[1]);
  const vodic = moduli.map(beri).find((s) => /GUIDE = \[/.test(s));
  const g = vodic.slice(vodic.indexOf("GUIDE = ["));
  for (const m of g.slice(0, g.indexOf("];")).matchAll(/icon: "([a-z0-9-]+)"/g)) imena.add(m[1]);
  for (const m of kos("pristajalna.js", "PROOFS = [", "];").matchAll(/\["([a-z0-9-]+)"/g)) imena.add(m[1]);
  for (const f of fs.readdirSync(JAVNO).filter((x) => x.endsWith(".html"))) for (const m of beri(f).matchAll(/class="land-ic"[^>]*>\{\{i:([a-z0-9-]+)/g)) imena.add(m[1]);
  for (const n of ["star", "flame", "sparkles"]) imena.add(n); // .stat-ic v index.html, uvod naloge pilota
  imena.delete("check"); // opravljen korak obdrži kljukico
  assert.ok(imena.size > 30, `najdenih samo ${imena.size}`);
  assert.deepEqual([...imena].filter((i) => !IC.has(i)), [], "ikona v .ic brez slike v globina.css");
  assert.deepEqual([...hero].filter((i) => !HERO.has(i)), [], "ikona v .hero-icon brez slike v globina.css");
});

test("3D ikone in prelivi veljajo samo za slog Čist, v lahkem načinu ostanejo črtne ikone", () => {
  const brez = css.replace(/\/\*[\s\S]*?\*\//g, "");
  for (const [, izbirnik, telo] of brez.matchAll(/([^{}]+)\{([^{}]*)\}/g)) {
    if (/--i3d: url/.test(telo)) continue;
    assert.match(izbirnik, /data-style/, izbirnik.trim());
    if (/var\(--i3d\)|visibility: hidden/.test(telo)) assert.match(izbirnik, /\.lite/, izbirnik.trim());
  }
});

test("temne vrednosti za javne strani so enake kot v aplikaciji", () => {
  const vrednosti = (od) => { const a = css.indexOf(od); return css.slice(css.indexOf("{", a) + 1, css.indexOf("}", a)).replace(/\s+/g, " ").trim(); };
  assert.equal(vrednosti(":root:not([data-style], .dark)"), vrednosti(":root.dark:not("));
});
