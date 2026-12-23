// Vsaka vrstica, ki se lahko pomika vstran, je označena (public/drsniki.js, j 2026-11-01).
import { test } from "node:test";
import assert from "node:assert/strict";
import { readFileSync, readdirSync } from "node:fs";
import { DRSNE, IZVZETO, BREZ_POKUKA } from "../../public/drsniki.js";

const pub = new URL("../../public/", import.meta.url);

// Ožji izbirnik (».msg .katex-display«) je zajet, če je v seznamu njegov konec (».katex-display«).
test("vsako pravilo z overflow-x: auto je v seznamu drsnih vrstic", () => {
  const znani = new Set([...DRSNE, ...IZVZETO]);
  const manjka = [];
  for (const f of readdirSync(pub).filter((f) => f.endsWith(".css"))) {
    const css = readFileSync(new URL(f, pub), "utf8").replace(/\/\*[\s\S]*?\*\//g, "");
    for (const [, sel, telo] of css.matchAll(/([^{}]+)\{([^{}]*)\}/g)) {
      if (!/overflow(?:-x)?\s*:\s*(?:auto|scroll)\b/.test(telo)) continue;
      for (const s of sel.split(",").map((x) => x.trim().replace(/\s+/g, " "))) {
        if (s && !znani.has(s) && ![...znani].some((k) => s.endsWith(` ${k}`))) manjka.push(`${f}: ${s}`);
      }
    }
  }
  assert.deepEqual(manjka, []);
});

test("drsniki.css in drsniki.js sta naložena v aplikaciji in kalkulatorju", () => {
  for (const f of ["index.html", "kalkulator.html"]) {
    const html = readFileSync(new URL(f, pub), "utf8");
    assert.match(html, /href="drsniki\.css"/, f);
  }
  assert.match(readFileSync(new URL("app.js", pub), "utf8"), /initDrsniki\(\)/);
  assert.match(readFileSync(new URL("kalkulator.js", pub), "utf8"), /initDrsniki\(\)/);
});

// j 2026-11-04: »never use scrollbars like that again« (mali navpični drsnik ▲▼ ob formuli v vrstici).
test("drsne vrstice nimajo navpičnega drsnika, razen namenoma navpičnih", async () => {
  const { NAVPICNE, SKRITE, BREZ_NAVPICNEGA } = await import("../../public/drsniki.js");
  for (const s of [...NAVPICNE, ...SKRITE]) assert.ok(DRSNE.includes(s), `${s} ni v DRSNE`);
  assert.deepEqual(BREZ_NAVPICNEGA, DRSNE.filter((s) => !NAVPICNE.includes(s) && !SKRITE.includes(s)));
  // Okvir z lastno višino ali »overflow: auto« se pomika tudi navzdol: mora biti v NAVPICNE, sicer ga obrežemo.
  const manjka = [];
  for (const f of readdirSync(pub).filter((f) => f.endsWith(".css"))) {
    const css = readFileSync(new URL(f, pub), "utf8").replace(/\/\*[\s\S]*?\*\//g, "");
    for (const [, sel, telo] of css.matchAll(/([^{}]+)\{([^{}]*)\}/g)) {
      if (!/overflow-x\s*:\s*(?:auto|scroll)\b/.test(telo) || /overflow-y\s*:/.test(telo) || !/(?:^|;)\s*(?:max-)?(?:height|block-size)\s*:/.test(telo)) continue;
      for (const s of sel.split(",").map((x) => x.trim().replace(/\s+/g, " "))) {
        const d = BREZ_NAVPICNEGA.find((k) => s === k || s.endsWith(` ${k}`));
        if (d) manjka.push(`${f}: ${s}`);
      }
    }
  }
  assert.deepEqual(manjka, []);
  assert.match(readFileSync(new URL("drsniki.js", pub), "utf8"), /overflow-y: clip/);
});

// j, 5. 11.: ob odprtju pogovora je bil prvi čip »Preberi lekcijo« zamaknjen (rahel pomik, ki pokaže drsnost vrstice).
test("vrstica oznak pogovora se ob odprtju ne premakne, a ostane drsna", () => {
  assert.equal(BREZ_POKUKA, "#chat-state");
  assert.ok(DRSNE.includes("#chat-state"), "ostane označena (bledenje roba)");
  const src = readFileSync(new URL("drsniki.js", pub), "utf8");
  assert.match(src, /el\.matches\(BREZ_POKUKA\)/, "pokukaj preskoči to vrstico");
  assert.doesNotMatch(src, /Math\.abs\(premik\(el\) - cilj\) <= 2\) el\.scrollTo/, "vrnitev ne sme biti odvisna od natančnega položaja");
  // pregled #460: nazaj samo naš pokuk (0 < premik ≤ cilj + 2), ne učenčevega pomika; poteg prsta tudi ustavi vrnitev
  assert.match(src, /x > 0 && x <= cilj \+ 2\) el\.scrollTo/);
  for (const d of ["touchmove", "pointermove", "pointerdown", "touchstart", "wheel"]) assert.ok(src.includes(`"${d}"`), d);
});

// j, 25. 11. (posnetek plošče čašaste celice na prenosniku z Windows): navpični drsniki plošč so bili sistemski, s
// puščicama ▲▼. Vsa aplikacija in 3D svet z mikroskopom imata tanek drsnik brez puščic (Firefox: scrollbar-width thin).
test("navpični drsniki plošč so tanki in brez puščic (aplikacija, 3D svet, mikroskop)", () => {
  for (const f of ["style.css", "3d/3d.css"]) {
    const css = readFileSync(new URL(f, pub), "utf8");
    assert.match(css, /::-webkit-scrollbar-button \{ display: none;/, `${f}: brez puščic`);
    assert.match(css, /::-webkit-scrollbar \{ width: 6px; height: 6px; \}/, `${f}: tanek drsnik`);
    assert.match(css, /@supports not selector\(::-webkit-scrollbar\)/, `${f}: Firefox`);
  }
  // Chromium ne upošteva ::-webkit-scrollbar, če ima element scrollbar-width: plošča učne poti ga zato nima več.
  assert.doesNotMatch(readFileSync(new URL("ui.css", pub), "utf8"), /path-side \{[^}]*scrollbar-width: thin/);
  // drsne vrstice (drsniki.css): standardni lastnosti samo v Firefoxu, sicer bi Chromium narisal puščici ◄►
  const drs = readFileSync(new URL("drsniki.css", pub), "utf8");
  assert.match(drs, /@supports not selector\(::-webkit-scrollbar\) \{\n  :where\(\.drs\) \{ scrollbar-width: thin;/);
  assert.match(drs, /:where\(\.drs\)::-webkit-scrollbar-button \{ display: none;/);
});

// UX-194: rahel premik ob prvem prikazu (pokukaj) in scroll-snap sta v nagradni poti pustila vrstico premaknjeno,
// prva stopnja je bila zbledela, kot da je levo še kaj.
test("drsne vrstice s seznama nimajo scroll-snap, ki bi jih po premiku zadržal zamaknjene", () => {
  const najdeno = [];
  for (const f of readdirSync(pub).filter((f) => f.endsWith(".css"))) {
    const css = readFileSync(new URL(f, pub), "utf8").replace(/\/\*[\s\S]*?\*\//g, "");
    for (const [, sel, telo] of css.matchAll(/([^{}]+)\{([^{}]*)\}/g))
      if (/scroll-snap-type\s*:(?!\s*none)/.test(telo) && sel.split(",").some((s) => DRSNE.some((d) => s.trim() === d || s.trim().endsWith(` ${d}`)))) najdeno.push(`${f}: ${sel.trim()}`);
  }
  assert.deepEqual(najdeno, []);
});
