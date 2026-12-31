// Kratke slovenske besede v formulah (server/vsebina/besede-formul.js): prevod smemo pognati večkrat, drugi zagon ne
// spremeni ničesar (prej: »sode« → »soda« → »even« in indeks »ne« → »not« → »int«).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { besedeFormule, besedeVPrevodu } from "../../server/vsebina/besede-formul.js";

const KODA = fs.readFileSync(new URL("../../server/vsebina/besede-formul.js", import.meta.url), "utf8");
const PARI = [...KODA.matchAll(/par\(`([\s\S]*?)`\)/g)].flatMap((m) => m[1].split(";").map((x) => x.split("=").map((y) => y.trim())));

test("vsak vnos slovarja: drugi zagon da isto kot prvi", () => {
  assert.ok(PARI.length > 150, String(PARI.length));
  for (const [sl, en] of PARI)
    for (const beseda of [sl.replace(/^\\?[A-Za-z]+ (?=\S+$)/, ""), sl, en])
      for (const predloga of ["\\text{#}", "\\mathrm{#}", "_{#}", "m_\\text{#}", "V_{\\text{#}}", "F_{\\mathrm{#}}", "\\rho_{#}", "\\text{# nekaj}"]) {
        const enkrat = besedeFormule(predloga.replace("#", () => beseda));
        assert.equal(besedeFormule(enkrat), enkrat, `${predloga} ${beseda}`);
      }
});

test("soda: masa sode ostane snov, soda funkcija je even", () => {
  assert.equal(besedeFormule("$m_\\text{sode} = 6$"), "$m_\\text{soda} = 6$");
  assert.equal(besedeFormule("$m_\\text{soda} = 6$"), "$m_\\text{soda} = 6$");
  assert.equal(besedeFormule("\\underbrace{\\frac{f(x)}{2}}_{\\text{soda}}"), "\\underbrace{\\frac{f(x)}{2}}_{\\text{even}}");
});

test("prevedene lekcije: ponovni zagon jih ne spremeni", () => {
  const mapa = new URL("../../content/prevodi/en/", import.meta.url);
  const lekcije = fs.readdirSync(mapa, { recursive: true }).map(String).filter((f) => f.endsWith(".md"));
  assert.ok(lekcije.length > 100);
  for (const f of lekcije) {
    const s = fs.readFileSync(new URL(f.split("\\").join("/"), mapa), "utf8");
    assert.equal(besedeVPrevodu(s), s, f);
  }
});
