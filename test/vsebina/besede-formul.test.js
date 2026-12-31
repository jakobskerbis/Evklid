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

test("vsaka oznaka z vsakim indeksom: drugi zagon da isto (I_ob → I_obj → I_enc)", () => {
  const oznake = new Set(PARI.map(([sl]) => /^(\\{0,2}[A-Za-z]+) \S+$/.exec(sl)?.[1].replace(/^\\+/, "\\")).filter((o) => o && (o.length === 1 || o[0] === "\\")));
  assert.ok(oznake.size > 10, String(oznake.size));
  for (const o of oznake)
    for (const [sl, en] of PARI)
      for (const b of [sl.split(" ").pop(), en]) {
        const enkrat = besedeFormule(`${o}_\\text{${b}}`);
        assert.equal(besedeFormule(enkrat), enkrat, `${o} ${b}`);
      }
});

test("soda: masa sode ostane snov, soda funkcija je even", () => {
  assert.equal(besedeFormule("$m_\\text{sode} = 6$"), "$m_\\text{soda} = 6$");
  assert.equal(besedeFormule("$m_\\text{soda} = 6$"), "$m_\\text{soda} = 6$");
  assert.equal(besedeFormule("\\underbrace{\\frac{f(x)}{2}}_{\\text{soda}}"), "\\underbrace{\\frac{f(x)}{2}}_{\\text{even}}");
});

test("isti indeks ob drugi oznaki, sestavljen indeks, kratice in opomba brez $", () => {
  for (const [sl, en] of [
    ["A_\\mathrm{pl} = S_{pl}", "A_\\mathrm{gas} = S_{lat}"],
    ["K_{sp}, V_{sp}", "K_{sp}, V_{low}"],
    ["\\Delta S_\\mathrm{ok}, f_{ok}", "\\Delta S_\\mathrm{surr}, f_{eye}"],
    ["p_\\mathrm{nad,1}, F_{tr2}, \\dot n_{i,\\mathrm{izst}}", "p_\\mathrm{gauge,1}, F_{fr2}, \\dot n_{i,\\mathrm{out}}"],
    ["\\vec F^{\\text{zun}}", "\\vec F^{\\text{ext}}"],
    ["\\mathrm{KIK_{OS}}", "\\mathrm{CEC_{OM}}"],
    ["0{,}7\\,\\mathrm{\\mu kat/L}", "0{,}7\\,\\mathrm{\\mu kat/L}"],
  ])
    assert.equal(besedeFormule(sl), en);
  assert.equal(besedeVPrevodu(":::simboli\nF | force | F = ma | N | F = F_vz − mg, σ ≤ σ_dop\n:::"), ":::simboli\nF | force | F = ma | N | F = F_b − mg, σ ≤ σ_allow\n:::");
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
