// Organi v lekcijah (načrt modelov 22. 12. 2026, korak 1): vsak model organa in tkiva »pod povečavo« je pri vsaj eni
// lekciji, besedilo lekcije ga omeni z naslovom iz kataloga in stikala, ki jih lekcija našteje, v modelu res obstajajo.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { SIM_TOPICS, simsForTopic } from "../../public/sim/katalog.js";
import { lessonSteps, demoSteps } from "../../public/lesson-steps.js";
import ORGANI from "../../public/3d/modeli/organi/index.js";

const LEKCIJE = {
  "BIO-OS-8/prebavila-in-prehrana": ["jetra"],
  "BIO-OS-8/dihala": ["pljuca", "mesicki"],
  "BIO-OS-8/kri-in-krvozilje": ["srce"],
  "BIO-OS-8/izlocala": ["ledvica", "nefron"],
  "BIO-OS-8/zivcevje-in-hormoni": ["mozgani"],
  "BIO-OS-8/cutila": ["oko", "mreznica"],
  "NAR-OS-7/dihanje-in-krvni-obtok": ["pljuca", "srce"],
  "NAR-OS-7/cutila-in-zivcevje": ["oko"],
  "BIO-SS-2/prehrana-in-prebava": ["jetra", "jetrni-reznjic"],
  "BIO-SS-2/dihanje": ["pljuca", "mesicki"],
  "BIO-SS-2/kri-in-obtocila": ["srce"],
  "BIO-SS-2/izlocala": ["ledvica", "nefron"],
  "BIO-SS-3/zivcevje-in-vedenje": ["mozgani"],
  "BIO-SS-3/cutila": ["oko", "mreznica"],
  "FIZ-SS-3/zrcala-in-oko": ["oko"],
};
const besedilo = (id) => fs.readFileSync(new URL(`../../content/lessons/${id}.md`, import.meta.url), "utf8");

test("organi: vsak model je pri vsaj eni lekciji, 15 lekcij ima svoj organ", () => {
  const povezani = new Set(Object.keys(SIM_TOPICS).flatMap((t) => simsForTopic(t)).map((d) => d.id));
  assert.deepEqual(ORGANI.filter((o) => !povezani.has(`3d-${o.id}`)).map((o) => o.id), []);
  for (const [t, organi] of Object.entries(LEKCIJE)) {
    const ids = simsForTopic(t).map((d) => d.id);
    for (const o of organi) assert.equal(ids.filter((x) => x === `3d-organ-${o}`).length, 1, `${t}: ${o}`);
  }
});

test("organi: vsak model je na koraku razlage, ki ga omenja, ne šele pri rešenih primerih", async () => {
  const { lessonView } = await import("../../server/vsebina/textbook.js");
  for (const [t, organi] of Object.entries(LEKCIJE)) {
    const L = lessonView(t);
    const { sections, checks } = L.lesson;
    const koraki = lessonSteps(sections, checks.length);
    const kje = demoSteps(koraki, L.demos, sections.findIndex((x) => /rešen/i.test(x.title)));
    for (const o of organi) {
      const i = L.demos.findIndex((d) => d.id === `3d-organ-${o}`);
      const { title } = L.demos[i];
      assert.ok(kje[i].length >= 1, `${t}: ${o} ni na nobenem koraku`);
      for (const k of kje[i]) {
        assert.ok(koraki[k].md.includes(`»${title}«`), `${t}: »${title}« je na koraku, ki ga ne omenja`);
        assert.match(koraki[k].title, /razlag/i, `${t}: »${title}«`);
      }
    }
  }
});

// Napisi, ki jih učenec vidi v modelu: deli organa in stikalo »Prerez« (JSON), pri tkivih nizi v kodi modela.
function napisi(o) {
  const json = new URL(`../../public/3d/modeli/organi-3d/${o}.json`, import.meta.url);
  if (!fs.existsSync(json)) return (ime) => fs.readFileSync(new URL(`../../public/3d/modeli/organi/${o}.js`, import.meta.url), "utf8").includes(`"${ime}"`);
  const j = JSON.parse(fs.readFileSync(json, "utf8"));
  return (ime) => (ime === "Prerez" ? !!j.pogledi?.prerez : j.deli.some((d) => d.ime === ime));
}

test("organi: vsak napis v »…«, ki ga omenita lekcija ali naloga pod modelom, v modelu obstaja", () => {
  let n = 0;
  for (const [t, organi] of Object.entries(LEKCIJE)) {
    const demos = simsForTopic(t);
    const naslovi = demos.map((d) => d.title);
    const modeli = organi.map((o) => ({ o, ima: napisi(o), d: demos.find((d) => d.id === `3d-organ-${o}`) }));
    // odstavek lahko omenja dva modela: napis mora biti v modelu, ki je v besedilu nazadnje omenjen pred njim
    for (const odst of besedilo(t).split("\n").filter((v) => modeli.some((m) => v.includes(`»${m.d.title}«`)))) {
      let zdaj = null;
      for (const [, ime] of odst.matchAll(/»([^«]+)«/g)) {
        if (naslovi.includes(ime)) zdaj = modeli.find((m) => m.d.title === ime);
        else if (zdaj) { n++; assert.ok(zdaj.ima(ime), `${t}: »${ime}« ni v modelu ${zdaj.o}`); }
      }
    }
    for (const { o, ima, d } of modeli) {
      const p = d.opts.poskusi;
      for (const [, ime] of String(p?.razmisli || p || "").matchAll(/»([^«]+)«/g)) { n++; assert.ok(ima(ime), `${t}: naloga omenja »${ime}«, ki ga v modelu ${o} ni`); }
    }
  }
  assert.ok(n >= 30, `le ${n} napisov`);
});

test("organi: v lekcijah OŠ so razlage delov na ravni OŠ, drugje po profilu", () => {
  for (const [t, organi] of Object.entries(LEKCIJE))
    for (const o of organi.filter((x) => fs.existsSync(new URL(`../../public/3d/modeli/organi-3d/${x}.json`, import.meta.url))))
      assert.equal(simsForTopic(t).find((d) => d.id === `3d-organ-${o}`).opts.raven, t.includes("-OS-") ? 1 : undefined, `${t}: ${o}`);
  assert.match(fs.readFileSync(new URL("../../public/3d/sim.js", import.meta.url), "utf8"), /raven: opts\.raven/);
});

test("pas s stikali v lekciji ne prekrije okroglih gumbov: na telefonu je pod odrom, na ozkem odru so gumbi vrstico nižje", () => {
  const css = fs.readFileSync("public/3d/3d.css", "utf8");
  assert.match(css, /\.k3-organ :is\(\.k3-plosca, \.k3-spodaj\) > \.k3-nadzor \{ position: static;/);
  const pas = css.match(/\.k3-organ \.k3-nadzor \{[^}]*top: (\d+)px/);
  const gumbi = css.match(/@container k3oder \(max-width: (\d+)px\) \{[^@]*?\.k3-orodja \{ top: (\d+)px/);
  assert.ok(pas && gumbi, "pravili za pas in gumbe manjkata");
  // pas je širok do ~305 px, štirje gumbi z odmikom ~215 px; pas je visok 50 px (stikalo 40 + odmik 8 + rob 2)
  assert.ok(Number(gumbi[1]) >= 305 + 215, `pravilo velja le do ${gumbi[1]} px`);
  assert.ok(Number(gumbi[2]) >= Number(pas[1]) + 50, `gumbi pri ${gumbi[2]} px se prekrivajo s pasom`);
});
