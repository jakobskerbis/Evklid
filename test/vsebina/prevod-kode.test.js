// Prevod besedil v kodi (angleški vmesnik): pretvornik, sprotni prevod in katere module dobi brskalnik.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { analiziraj, pretvori, razcleni } from "../../server/prevodi/pretvornik.js";
import { KOREN, modulZaBrskalnik, prevedeniModuli, slovar, potSlovarja } from "../../server/prevodi/moduli.js";
import { prevajalec, naslov } from "../../public/prevod-kode.js";
import { besedila, izloci, preveriPrevod, sestavi, datoteke } from "../../scripts/prevodi/koda.mjs";

const POMOC = `data:text/javascript,${encodeURIComponent(fs.readFileSync(path.join(KOREN, "public", "prevod-kode.js"), "utf8"))}`;
const pozeni = (src, besede) => import(`data:text/javascript,${encodeURIComponent(pretvori(src, besede, { pomoc: POMOC, streznik: true }))}`);

test("prevod: predloge z zamenjanim vrstnim redom, nizi, seznami; ključi in primerjave ostanejo", async () => {
  const src = `
    const VRSTE = { kislo: "kislo", bazično: "bazično" };
    const ime = "voda", n = 3;
    export const a = \`Snov \${ime} ima \${n} delce.\`;
    export const vrsta = (x) => (x === "kislo" ? "Raztopina je kisla." : VRSTE[x]);
    export const seznam = ["prva naloga", "druga naloga"].join(", ");
    export const kratko = \`Je \${VRSTE.kislo}\`;
    let klici = "";
    const k = (x) => ((klici += x), x);
    export const red = \`Najprej \${k("1")}, nato \${k("2")}.\`;
    export { klici };`;
  const m = await pozeni(src, {
    "Snov ⟨1⟩ ima ⟨2⟩ delce.": "There are ⟨2⟩ particles of ⟨1⟩.",
    voda: "water",
    kislo: "acidic",
    "Raztopina je kisla.": "The solution is acidic.",
    "prva naloga": "first task",
    "druga naloga": "second task",
    "Je ⟨1⟩": "It is ⟨1⟩",
    "Najprej ⟨1⟩, nato ⟨2⟩.": "After ⟨2⟩ came ⟨1⟩.",
  });
  assert.equal(m.a, "There are 3 particles of water.");
  assert.equal(m.vrsta("kislo"), "The solution is acidic.");
  assert.equal(m.seznam, "first task, second task");
  assert.equal(m.kratko, "It is acidic");
  assert.equal(m.red, "After 2 came 1.");
  assert.equal(m.klici, "12", "izrazi se računajo v prvotnem vrstnem redu");
});

test("prevod: brez slovarja in s praznim slovarjem je izid enak izvirniku", async () => {
  const src = "const x = 2; export const s = `Čas je ${x} s`; export const t = [\"mah\", \"lišaj\"].map((v) => v.toUpperCase()).join(\"/\"); export const r = /na$/.test(\"voda na\");";
  for (const besede of [{}, { "Čas je ⟨1⟩ s": "Čas je ⟨1⟩ s", mah: "mah" }]) {
    const m = await pozeni(src, besede);
    assert.deepEqual([m.s, m.t, m.r], ["Čas je 2 s", "MAH/LIŠAJ", true]);
  }
});

test("sprotni prevod: začetnica, pika, presledki; naslovi modulov", () => {
  const p = prevajalec({ "zveza med tokom in napetostjo": "relation between current and voltage" });
  assert.equal(p.t("Zveza med tokom in napetostjo"), "Relation between current and voltage");
  assert.equal(p.t("zveza med tokom in napetostjo."), "relation between current and voltage.");
  assert.equal(p.t("  zveza med tokom in napetostjo "), "  relation between current and voltage ");
  assert.equal(p.t("neznano besedilo"), "neznano besedilo");
  assert.equal(p.a("class", "zveza med tokom in napetostjo"), "zveza med tokom in napetostjo");
  assert.equal(naslov("./a.js"), "./a.js?l=en");
  assert.equal(naslov("./a.js?r=2"), "./a.js?l=en&r=2");
  assert.equal(naslov("/vendor/three.js"), "/vendor/three.js");
  assert.equal(naslov("https://primer.si/a.js"), "https://primer.si/a.js");
});

test("orodje za prevajalca: formule, izrazi in števila se preverijo", () => {
  const k = "V $5\\ \\mathrm{g}$ vode je ⟨1⟩ % soli, $m_{raztopine} = 1{,}5$.";
  assert.equal(preveriPrevod(k, "⟨1⟩ % of salt is in ⟦1⟧ of water, $m_\\text{solution} = 1.5$.").en, "⟨1⟩ % of salt is in $5\\ \\mathrm{g}$ of water, $m_\\text{solution} = 1.5$.");
  assert.ok(preveriPrevod(k, "⟨1⟩ % of salt, $m = 1.5$.").napake.some((x) => x.includes("⟦1⟧")));
  assert.ok(preveriPrevod(k, "⟨1⟩ % of salt is in ⟦1⟧ of water, $m = 1.6$.").napake.some((x) => x.includes("števila")));
  assert.ok(preveriPrevod(k, "⟨2⟩ % of salt is in ⟦1⟧ of water, $m = 1.5$.").napake.some((x) => x.includes("⟨2⟩")));
});

test("slovarji: vsak ključ je še v izvorni kodi, prevodi so preverjeni", () => {
  const napake = [];
  for (const f of datoteke()) {
    const abs = path.join(KOREN, f);
    if (!fs.existsSync(potSlovarja(abs))) continue;
    for (const [k, v] of Object.entries(slovar(abs))) {
      if ((k.match(/⟨\d+⟩/g) || []).some((x) => !k.includes(x)) || (v.match(/⟨(\d+)⟩/g) || []).some((x) => !k.includes(x))) napake.push(`${f}: neznan izraz v prevodu »${v.slice(0, 60)}«`);
      if ((k.match(/(?<!\\)\$/g) || []).length !== (v.match(/(?<!\\)\$/g) || []).length) napake.push(`${f}: znaki $ v »${v.slice(0, 60)}«`);
      if (!v.trim()) napake.push(`${f}: prazen prevod »${k.slice(0, 60)}«`);
    }
  }
  assert.deepEqual(napake.slice(0, 20), []);
});

test("izločanje je ponovljivo: enaka vrstica da enak ključ (generator in simulacija)", () => {
  for (const f of ["server/practice/generators/kem.js", "public/sim/fiz-magnet.js"]) {
    const abs = path.join(KOREN, f);
    const v = besedila(abs), r = sestavi(abs, izloci(abs).join("\n"));
    assert.ok(v.length > 5, f);
    assert.equal(r.manjka.length, 0);
    for (const [k, en] of Object.entries(r.slovar)) assert.equal(en.replace(/(\d)\.(?=\d)/g, "$1,"), k.replace(/\{,\}/g, ",").replace(/(\d)\.(?=\d)/g, "$1,"), f);
  }
});

test("brskalnik: noben modul se ne naloži dvakrat (z ?l=en in brez)", () => {
  const moduli = prevedeniModuli();
  assert.ok(moduli.has("app.js") && moduli.has("sim/fiz-magnet.js"));
  for (const m of ["i18n-osnova.js", "zagon.js", "prevod-kode.js", "odgovor.js"]) assert.ok(!moduli.has(m), m);
  const napake = [];
  for (const f of fs.readdirSync(path.join(KOREN, "public"), { recursive: true })) {
    const rel = f.split(path.sep).join("/");
    if (!rel.endsWith(".js") || rel.startsWith("vendor/")) continue;
    const src = fs.readFileSync(path.join(KOREN, "public", rel), "utf8");
    if (!/\b(?:import|export)\b/.test(src)) continue;
    const vSet = moduli.has(rel);
    const koda = vSet ? modulZaBrskalnik(rel) : src;
    let ast;
    try {
      ast = razcleni(koda);
    } catch (e) {
      napake.push(`${rel}: ${e.message}`);
      continue;
    }
    for (const n of ast.body) {
      const spec = n.source?.value;
      if (typeof spec !== "string" || !/^[./]/.test(spec)) continue;
      const cilj = (spec.startsWith("/") ? spec.slice(1) : path.posix.join(path.posix.dirname(rel), spec)).replace(/\?.*$/, "");
      if (cilj === "lene-odvisnosti.js" || cilj.startsWith("vendor/")) continue;
      if (/[?&]l=en/.test(spec) !== moduli.has(cilj)) napake.push(`${rel} → ${spec}`);
    }
  }
  assert.deepEqual(napake.slice(0, 20), []);
});

test("modul brez angleške različice kaže na skupni modul; analiza ne spremeni ključev predmetov", () => {
  assert.match(modulZaBrskalnik("i18n-osnova.js"), /^export \* from "\/i18n-osnova\.js";/);
  assert.equal(modulZaBrskalnik("ni-take-datoteke.js"), null);
  assert.equal(modulZaBrskalnik("../server/app.js"), null);
  const a = analiziraj('const o = { "topli zrak": 1 }; o["topli zrak"]; f("topli zrak");');
  assert.ok(a.nizi.filter((x) => x.kljuc === "topli zrak").every((x) => !x.neposredno), "niz, ki je tudi ključ, se v kodi ne zamenja");
});

test("datumi: »21. junija« je v angleščini »21 June«, »21. 6.« je »21/6«; slovenski modul se ne spremeni", async () => {
  const koren = new URL("../../", import.meta.url);
  const beri = (p) => fs.readFileSync(new URL(p, koren), "utf8");
  // Vsaka predloga, ki je samo datum, ima prevod (sicer bi angleški učenec videl slovensko piko: »21. June«).
  let datumov = 0;
  const mapa = "server/prevodi/en/koda/public/";
  for (const f of fs.readdirSync(new URL(mapa, koren), { recursive: true }).map(String).filter((x) => x.endsWith(".js.json"))) {
    const slovar = JSON.parse(beri(mapa + f));
    for (const p of analiziraj(beri(`public/${f.slice(0, -5)}`)).predloge) {
      if (!/^⟨1⟩\. ⟨2⟩(?:\.|\. ⟨3⟩)?$/.test(p.kljuc) || !/UTC|MESECI|m \+ 1/.test(p.izrazi.map((e) => beri(`public/${f.slice(0, -5)}`).slice(e.node.start, e.node.end)).join())) continue;
      datumov++;
      assert.ok(slovar[p.kljuc] && !/\. /.test(slovar[p.kljuc]), `${f}: ${p.kljuc}`);
    }
  }
  assert.ok(datumov >= 3, String(datumov));
  // Izračun v prevedenem modulu: samo datumske vrstice letnih časov.
  const pot = "3d/modeli/vesolje/letni-casi.js";
  const vrstice = beri(`public/${pot}`).split("\n").filter((v) => /^const (?:MESECI|kratko|dolgo) = /.test(v));
  const src = `const datum = () => [21, 5];\n${vrstice.join("\n")}\nexport const izid = [dolgo(1), kratko(1)];`;
  const uvozi = async (koda) => (await import(`data:text/javascript,${encodeURIComponent(koda)}`)).izid;
  assert.deepEqual(await uvozi(src), ["21. junija", "21. 6."]);
  assert.deepEqual(await uvozi(pretvori(src, JSON.parse(beri(`${mapa}${pot}.json`)), { pomoc: new URL("public/prevod-kode.js", koren).href })), ["21 June", "21/6"]);
});
