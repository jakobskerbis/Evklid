// Varovalo odvisnosti iz sintaktičnega drevesa (MOVE-001, ARCH-002; scripts/preverjanje/graf-uvozov.mjs).
// Dopolni test/skripte/struktura-uvozi.test.js (regularni izrazi, vse vrste datotek): tu za vse module ES v server/,
// public/, scripts/ in test/ še uvožena imena, krožni uvozi in smeri med mapami. Obstoječa odstopanja so v
// test/skripte/odvisnosti-meje.json in se smejo samo krčiti.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { razcleni, zgradiGraf, nerazreseni, manjkajocaImena, napakeRazclembe, cikliModulov, povezavePodrocij, krozneMape, komponente, podrocje, krogiMap, krogSkozi, dvoumniIzvozi, nepreverljiviUvozi } from "../../scripts/preverjanje/graf-uvozov.mjs";

const MEJE = JSON.parse(fs.readFileSync(new URL("./odvisnosti-meje.json", import.meta.url), "utf8"));
const g = zgradiGraf();
const pov = povezavePodrocij(g);
const uvoziIz = (pred, cilj) => [...g.moduli].flatMap(([f, m]) => (pred(f) ? m.uvozi.filter((u) => u.cilj && cilj(u.cilj)).map((u) => `${f}:${u.vrstica} → ${u.spec}`) : []));

test("vsak modul ES se razčleni (tudi tisti, ki ga noben test ne naloži)", () => {
  assert.ok(g.moduli.size > 1000, `modulov ${g.moduli.size}`);
  assert.deepEqual(napakeRazclembe(g), []);
});

test("vsak relativni uvoz (statični, ponovni izvoz, dinamični z nizom) kaže na datoteko", () => {
  assert.deepEqual(nerazreseni(g), []);
});

test("vsako uvoženo ime (tudi prek export * in export … from) ciljni modul res izvaža", () => {
  assert.deepEqual(manjkajocaImena(g), []);
});

test("krožni statični uvozi: brez novih (odvisnosti-meje.json cikliModulov se sme samo krčiti)", () => {
  const zdaj = cikliModulov(g);
  const dovoljeni = MEJE.cikliModulov.map((c) => new Set(c));
  const novi = zdaj.filter((c) => !dovoljeni.some((d) => c.every((f) => d.has(f))));
  assert.deepEqual(novi, [], "nov krožni uvoz: razbij ga (skupna koda v manjši modul brez povratnega uvoza)");
  const stari = MEJE.cikliModulov.filter((d) => !zdaj.some((c) => c.length === d.length && c.every((f) => d.includes(f))));
  assert.deepEqual(stari, [], "krog je manjši ali ga ni več: posodobi cikliModulov v test/skripte/odvisnosti-meje.json");
});

test("krožne odvisnosti map v server/: brez novih (krozneMape se sme samo krčiti)", () => {
  const zdaj = krozneMape(pov).filter((x) => x.startsWith("server/"));
  const novi = zdaj.filter((x) => !MEJE.krozneMape.includes(x));
  assert.deepEqual(novi.map((x) => [x, ...x.split(" ↔ ").flatMap((a, i, arr) => pov.get(`${a} → ${arr[1 - i]}`).slice(0, 2))]), [], "nova dvosmerna odvisnost med mapami");
  assert.deepEqual(MEJE.krozneMape.filter((x) => !zdaj.includes(x)), [], "dvosmerne odvisnosti ni več: odstrani jo iz krozneMape");
});

test("krogi map poljubne dolžine v server/ (Tarjan): brez novih krožnih povezav (kroznePovezave se sme samo krčiti)", () => {
  const { povezave } = krogiMap(pov);
  const novi = povezave.filter((x) => !MEJE.kroznePovezave.includes(x)).map((x) => {
    const [a, b] = x.split(" → ");
    return `${x} (krog: ${krogSkozi(pov, a, b)?.join(" → ")}; npr. ${pov.get(x).slice(0, 2).join(", ")})`;
  });
  assert.deepEqual(novi, [], "nova povezava zapre krog med mapami: skupno kodo premakni v mapo, ki ne uvaža nazaj");
  assert.deepEqual(MEJE.kroznePovezave.filter((x) => !povezave.includes(x)), [], "povezava ni več na krogu: odstrani jo iz kroznePovezave");
});

test("export *: brez dvoumnih imen in brez uvozov, ki jih ni mogoče preveriti", () => {
  assert.deepEqual(dvoumniIzvozi(g), []);
  assert.deepEqual(nepreverljiviUvozi(g), []);
});

test("smeri: public/ ne uvaža iz server/, scripts/ ali test/; server/ ne iz test/; server/ iz scripts/ samo znano", () => {
  assert.deepEqual(uvoziIz((f) => f.startsWith("public/"), (c) => /^(server|scripts|test)\//.test(c)), [], "odjemalec ne more naložiti strežniške kode");
  assert.deepEqual(uvoziIz((f) => f.startsWith("server/"), (c) => c.startsWith("test/")), []);
  const izSkript = [...new Set(uvoziIz((f) => f.startsWith("server/"), (c) => c.startsWith("scripts/")).map((x) => x.replace(/:\d+ → .*$/, "")))].sort();
  assert.deepEqual(izSkript.filter((x) => !MEJE.streznikIzSkript.includes(x)), [], "strežnik ne sme uvažati iz scripts/: skupno kodo daj v server/");
  assert.deepEqual(MEJE.streznikIzSkript.filter((x) => !izSkript.includes(x)), [], "odstrani iz streznikIzSkript");
});

test("server/app.js (sestava aplikacije) uvaža v server/ samo server/index.js", () => {
  assert.deepEqual(uvoziIz((f) => f.startsWith("server/") && f !== "server/index.js", (c) => c === "server/app.js"), []);
});

// --- orodje samo ---
test("razcleni: statični, privzeti, imenski, ponovni in dinamični uvozi ter izvozi", () => {
  // Poti so sestavljene (${D}), da jih test/skripte/struktura-uvozi.test.js ne bere kot prave uvoze te datoteke.
  const D = "./";
  const m = razcleni(`import a, { b, c as d } from "${D}x.js";
export { e } from "${D}y.js";
export * from "${D}z.js";
export * as ns from "${D}w.js";
export const [f, { g: h }] = [1, { g: 2 }];
export function i() { return import("${D}lena.js"); }
export default class {}
const t = import(\`${D}tmpl.js\`); const dyn = import(ime);`);
  assert.equal(m.napaka, null);
  assert.deepEqual(m.uvozi.map((u) => [u.spec, u.dinamicen, u.imena.join(","), u.privzeto]), [
    ["./x.js", false, "b,c", true],
    ["./y.js", false, "e", false],
    ["./z.js", false, "", false],
    ["./w.js", false, "", false],
    ["./lena.js", true, "", false],
    ["./tmpl.js", true, "", false],
  ]);
  assert.deepEqual([...m.izvozi].sort(), ["default", "e", "f", "h", "i", "ns"]);
  assert.deepEqual(m.zvezde, ["./z.js"]);
  assert.match(razcleni("import {").napaka, /Unexpected/);
});

test("komponente: najde krog, samozanko in ne prijavi drevesa", () => {
  const graf = new Map([
    ["a", ["b"]],
    ["b", ["c"]],
    ["c", ["a", "d"]],
    ["d", []],
    ["e", ["e"]],
  ]);
  assert.deepEqual(komponente(graf), [["a", "b", "c"], ["e"]]);
  assert.equal(podrocje("server/accounts/auth.js"), "server/accounts");
  assert.equal(podrocje("server/db.js"), "server/(vrh)");
  assert.equal(podrocje("test/skripte/x.test.js"), "test");
});

test("manjkajocaImena: romb in krog export *, modul brez izvozov", async () => {
  const fs2 = await import("node:fs");
  const os = await import("node:os");
  const path = await import("node:path");
  const { execFileSync } = await import("node:child_process");
  const dir = fs2.mkdtempSync(path.join(os.tmpdir(), "evklid-graf-"));
  const D = "./";
  const pisi = (f, s) => fs2.writeFileSync(path.join(dir, "server", f), s);
  fs2.mkdirSync(path.join(dir, "server"));
  pisi("d3.js", "export const ok = 1;");
  pisi("d1.js", `export * from "${D}d3.js";`);
  pisi("d2.js", `export * from "${D}d3.js";`);
  pisi("dd.js", `export * from "${D}d1.js"; export * from "${D}d2.js";`);
  pisi("k1.js", `export * from "${D}k2.js"; export const k = 1;`);
  pisi("k2.js", `export * from "${D}k1.js";`);
  pisi("prazen.js", "const x = 1;");
  pisi("a.js", `import { ok, bogus } from "${D}dd.js"; import { k, zzz } from "${D}k2.js"; import { nic } from "${D}prazen.js";`);
  execFileSync("git", ["init", "-q"], { cwd: dir });
  execFileSync("git", ["add", "."], { cwd: dir });
  const g2 = zgradiGraf(dir, { koreni: ["server"] });
  assert.deepEqual(manjkajocaImena(g2).sort(), ["server/a.js:1 {bogus} ← ./dd.js", "server/a.js:1 {nic} ← ./prazen.js", "server/a.js:1 {zzz} ← ./k2.js"]);
  fs2.rmSync(dir, { recursive: true, force: true });
});

test("krogiMap: krog treh map najde (pari ga ne vidijo), povezava v krog od zunaj ni krožna; krogSkozi da pot", () => {
  const pov2 = new Map([["server/a → server/b", ["x:1"]], ["server/b → server/c", ["y:1"]], ["server/c → server/a", ["z:1"]], ["server/d → server/a", ["w:1"]], ["server/a → public/x", ["v:1"]]]);
  assert.deepEqual(krozneMape(pov2), [], "pari ne vidijo kroga treh");
  const r = krogiMap(pov2);
  assert.deepEqual(r.komponente, [["server/a", "server/b", "server/c"]]);
  assert.deepEqual(r.povezave, ["server/a → server/b", "server/b → server/c", "server/c → server/a"]);
  assert.deepEqual(krogSkozi(pov2, "server/c", "server/a"), ["server/c", "server/a", "server/b", "server/c"]);
  assert.equal(krogSkozi(pov2, "server/d", "server/a"), null);
});

test("podrocje: server/app.js in server/index.js sta sestavni koren, ostali moduli na vrhu ne", () => {
  assert.equal(podrocje("server/app.js"), "server/(sestava)");
  assert.equal(podrocje("server/index.js"), "server/(sestava)");
  assert.equal(podrocje("server/db.js"), "server/(vrh)");
  assert.equal(podrocje("server/accounts/auth.js"), "server/accounts");
});

test("export *: dvoumno ime (dve zvezdi, različen izvor) je napaka uvoza; romb in lastni izvoz nista; zvezda v ne-modul se javi", async () => {
  const fs2 = await import("node:fs");
  const os = await import("node:os");
  const path = await import("node:path");
  const { execFileSync } = await import("node:child_process");
  const dir = fs2.mkdtempSync(path.join(os.tmpdir(), "evklid-graf-"));
  const pisi = (f, s) => fs2.writeFileSync(path.join(dir, "server", f), s);
  fs2.mkdirSync(path.join(dir, "server"));
  pisi("x.js", "export const ime = 1; export const samoX = 1;");
  pisi("y.js", "export const ime = 2;");
  pisi("vmes.js", 'export * from "./x.js";');
  pisi("dvoumen.js", 'export * from "./x.js"; export * from "./y.js";');
  pisi("zasencen.js", 'export * from "./x.js"; export * from "./y.js"; export const ime = 3;');
  pisi("romb.js", 'export * from "./x.js"; export * from "./vmes.js";');
  pisi("naprej.js", 'export * from "./dvoumen.js";');
  pisi("stari.cjs", "module.exports = { a: 1 };");
  pisi("zvezdaCjs.js", 'export * from "./stari.cjs";');
  // Posredni izvoz istega imena po dveh poteh ni dvoumen (Node ga naloži): export { ime } from in import + export.
  pisi("px1.js", 'export { ime } from "./x.js";');
  pisi("px2.js", 'import { ime } from "./x.js"; export { ime };');
  pisi("posredno.js", 'export * from "./px1.js"; export * from "./px2.js"; export * from "./vmes.js";');
  pisi("b.js", 'import { ime } from "./posredno.js";');
  pisi("a.js", 'import { ime, samoX } from "./dvoumen.js"; import { ime as i2 } from "./zasencen.js"; import { ime as i3 } from "./romb.js"; import { ime as i4 } from "./naprej.js"; import { a } from "./zvezdaCjs.js";');
  execFileSync("git", ["init", "-q"], { cwd: dir });
  execFileSync("git", ["add", "."], { cwd: dir });
  const g2 = zgradiGraf(dir, { koreni: ["server"] });
  assert.deepEqual(dvoumniIzvozi(g2), ["server/dvoumen.js: ime", "server/naprej.js: ime"]);
  assert.deepEqual(manjkajocaImena(g2).sort(), ["server/a.js:1 {ime} (dvoumno: export *) ← ./dvoumen.js", "server/a.js:1 {ime} (dvoumno: export *) ← ./naprej.js"]);
  assert.deepEqual(nepreverljiviUvozi(g2), ["server/a.js:1 ← ./zvezdaCjs.js"]);
  fs2.rmSync(dir, { recursive: true, force: true });
});

test("export: krogi posrednih izvozov se končajo in se ujemajo z Node (razreši, kar Node naloži; javi, kar Node zavrne)", async () => {
  const fs2 = await import("node:fs");
  const os = await import("node:os");
  const path = await import("node:path");
  const { execFileSync } = await import("node:child_process");
  const dir = fs2.mkdtempSync(path.join(os.tmpdir(), "evklid-graf-"));
  const pisi = (f, s) => fs2.writeFileSync(path.join(dir, "server", f), s);
  fs2.mkdirSync(path.join(dir, "server"));
  // Node naloži: x iz a gre v b, ta prek zvezde nazaj v a (krog, brez rezultata) in v c (najde).
  pisi("a.js", 'export { x } from "./b.js";');
  pisi("b.js", 'export * from "./a.js"; export * from "./c.js";');
  pisi("c.js", "export const x = 1;");
  // Node zavrne: y samo v krogu zvezde; z v krogu posrednih izvozov; helper v krogu sodov (barrel).
  pisi("a2.js", 'export { y } from "./b2.js";');
  pisi("b2.js", 'export * from "./a2.js";');
  pisi("r1.js", 'export { z } from "./r2.js";');
  pisi("r2.js", 'export { z } from "./r1.js";');
  pisi("idx.js", 'export * from "./ba.js"; export * from "./bc.js";');
  pisi("ba.js", 'import { helper } from "./idx.js"; export { helper };');
  pisi("bc.js", "export const drugo = 1;");
  pisi("upor.js", 'import { x } from "./a.js"; import { y } from "./a2.js"; import { z } from "./r1.js"; import { helper } from "./idx.js";');
  execFileSync("git", ["init", "-q"], { cwd: dir });
  execFileSync("git", ["add", "."], { cwd: dir });
  const g2 = zgradiGraf(dir, { koreni: ["server"] });
  const manjka = manjkajocaImena(g2).filter((x) => x.startsWith("server/upor.js")).sort();
  assert.deepEqual(manjka, ["server/upor.js:1 {helper} ← ./idx.js", "server/upor.js:1 {y} ← ./a2.js", "server/upor.js:1 {z} ← ./r1.js"]);
  assert.deepEqual(dvoumniIzvozi(g2), []);
  fs2.rmSync(dir, { recursive: true, force: true });
});
