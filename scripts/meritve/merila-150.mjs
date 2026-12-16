#!/usr/bin/env node
// Register 150 meril kakovosti (docs/kakovost/register-150.csv, nit »Dvigni celoten Evklid na 9,5«, j 10. 12. 2026):
// izmeri merila, ki jih lahko izmeri koda brez omrežja, AI in brskalnika, in jih primerja z izhodiščem.
//
//   node scripts/meritve/merila-150.mjs           preglednica: merilo, smer, izhodišče, zdaj, cilj, premik
//   node scripts/meritve/merila-150.mjs --json    isto kot JSON (za CI ali nadzorno ploščo)
//
// Register ostane izhodišče (10. 12. 2026); skript ga samo bere. Merila iz registra revizije
// (docs/revizija/register.md na veji review/chatgpt-audit) se izmerijo le, če je veja dosegljiva
// (`git fetch origin review/chatgpt-audit`), sicer »ni podatka«.
import { readFileSync, readdirSync, statSync, existsSync } from "node:fs";
import { join, dirname, relative } from "node:path";
import { fileURLToPath } from "node:url";
import { execFileSync } from "node:child_process";

const KOREN = join(dirname(fileURLToPath(import.meta.url)), "..", "..");
const pot = (...p) => join(KOREN, ...p);
const beri = (p) => readFileSync(pot(p), "utf8");

/** Preprost bralnik CSV (narekovaji, vejice v narekovajih, "" v narekovajih). */
export function beriCsv(besedilo) {
  const vrstice = [];
  let polje = "";
  let vrsta = [];
  let v = false;
  for (let i = 0; i < besedilo.length; i++) {
    const z = besedilo[i];
    if (v) {
      if (z === '"' && besedilo[i + 1] === '"') (polje += '"'), i++;
      else if (z === '"') v = false;
      else polje += z;
    } else if (z === '"') v = true;
    else if (z === ",") vrsta.push(polje), (polje = "");
    else if (z === "\n") vrsta.push(polje), vrstice.push(vrsta), (vrsta = []), (polje = "");
    else if (z !== "\r") polje += z;
  }
  if (polje || vrsta.length) vrsta.push(polje), vrstice.push(vrsta);
  const [glava, ...ostalo] = vrstice;
  if (glava?.[0]) glava[0] = glava[0].replace(/^\uFEFF/, "");
  return ostalo.map((r) => Object.fromEntries(glava.map((g, i) => [g, r[i] ?? ""])));
}

export const register = () => beriCsv(beri("docs/kakovost/register-150.csv"));

function datoteke(mapa, konec = /\.(?:c|m)?js$/) {
  const out = [];
  const hodi = (d) => {
    if (!existsSync(d)) return;
    for (const ime of readdirSync(d)) {
      if (ime === "node_modules" || ime.startsWith(".")) continue;
      const p = join(d, ime);
      if (statSync(p).isDirectory()) hodi(p);
      else if (typeof konec === "string" ? ime.endsWith(konec) : konec.test(ime)) out.push(p);
    }
  };
  hodi(pot(mapa));
  return out;
}
const vrstic = (p) => beri(p).split("\n").length - (beri(p).endsWith("\n") ? 1 : 0);
const steviloVzorca = (p, re) => (beri(p).match(re) || []).length;
const vDatotekah = (mapa, re, konec, brez = []) => datoteke(mapa, konec).filter((f) => !brez.some((b) => f.endsWith(b))).reduce((s, f) => s + (readFileSync(f, "utf8").match(re) || []).length, 0);
const datotekZ = (mapa, re, konec) => datoteke(mapa, konec).filter((f) => re.test(readFileSync(f, "utf8"))).length;
const lekcijZ = (re) => datoteke("content/lessons", ".md").filter((f) => !f.endsWith("README.md") && re.test(readFileSync(f, "utf8"))).length;
// Različni viri (source: "…"), ki v kodi strežnika pišejo v model znanja (recordSkill, recordToolResult).
function viriZnanja() {
  const viri = new Set();
  for (const f of datoteke("server")) for (const m of readFileSync(f, "utf8").matchAll(/record(?:Skill|ToolResult)\(([\s\S]{0,400}?)\}\s*\)/g)) {
    const k = m[1].match(/source:\s*["'`]([\w-]+)/);
    if (k) viri.add(k[1]);
  }
  return viri.size;
}

let registerRevizije;
function vrsticeRevizije() {
  if (registerRevizije !== undefined) return registerRevizije;
  registerRevizije = null;
  for (const ref of ["origin/review/chatgpt-audit", "review/chatgpt-audit"]) {
    try {
      const md = execFileSync("git", ["show", `${ref}:docs/revizija/register.md`], { cwd: KOREN, encoding: "utf8", stdio: ["ignore", "pipe", "ignore"] });
      registerRevizije = md
        .split("\n")
        .filter((l) => l.startsWith("| AUDIT-"))
        .map((l) => l.split(/(?<!\\)\|/).map((c) => c.trim()))
        .map((c) => ({ id: c[1], prioriteta: c[2], podrocje: c[3], status: c[5] }));
      break;
    } catch {
      /* veja ni dosegljiva */
    }
  }
  return registerRevizije;
}
const odprto = (s) => !/^ZAKLJUČENO|^ZAVRNJENO/.test(s);

// Vsako merilo: izhodišče kot število, izmerjeno s tem skriptom na main e247f407 (10. 12. 2026; merila iz registra
// revizije na stanju veje 10. 12. dopoldne), za smer premika; in funkcija, ki vrne število ali null.
export const MERILA = {
  "SRV-1": { prej: 2770, meri: () => vrstic("server/app.js") },
  "SRV-3": { prej: 1, meri: () => JSON.parse(beri("test/skripte/odvisnosti-meje.json")).cikliModulov.filter((c) => c.some((f) => f.startsWith("server/"))).length, enota: "krogov" },
  "SRV-4": { prej: 38, meri: () => JSON.parse(beri("test/skripte/odvisnosti-meje.json")).krozneMape.filter((p) => p.startsWith("server/")).length },
  "CLI-1": { prej: 5073, meri: () => vrstic("public/app.js") },
  "CLI-4": { prej: 2 / 115, meri: () => steviloVzorca("public/app.js", /removeEventListener/g) / Math.max(1, steviloVzorca("public/app.js", /addEventListener/g)), oblika: (x) => x.toFixed(3) },
  "KOD-1": { prej: 244, meri: () => new Set(["server", "scripts", "public"].flatMap((m) => datoteke(m).flatMap((f) => readFileSync(f, "utf8").match(/EVKLID_[A-Z0-9_]+/g) || []))).size, opomba: "vsa različna imena EVKLID_*; registra stikal še ni" },
  "KOD-2": { prej: 27, meri: () => Object.keys(JSON.parse(beri("test/skripte/velikost-meje.json"))).filter((k) => !k.startsWith("_")).length },
  "KOD-5": { prej: 1, meri: () => (existsSync(pot("test/skripte/velikost-datotek.test.js")) ? 1 : 0), oblika: (x) => (x ? "varovalo je" : "varovala ni") },
  "DB-1": { prej: 20, meri: () => vDatotekah("server", /["'`]\s*BEGIN(?: IMMEDIATE| EXCLUSIVE| DEFERRED)?\b/g, undefined, ["server/jedro/transakcija.js"]), opomba: "brez skupne pomoči server/jedro/transakcija.js" },
  "JED-3": { prej: 0, meri: () => vDatotekah("lean", /\bsorry\b/g, ".lean") },
  "GK-3": { prej: 1, meri: () => JSON.parse(beri("test/skripte/odvisnosti-meje.json")).cikliModulov.filter((c) => c.some((f) => f.startsWith("public/graph/"))).length },
  "UCB-1": { prej: 0, meri: () => lekcijZ(/^pregledal:/m), opomba: "lekcije z glavo »pregledal:«" },
  "UCB-3": { prej: 8, meri: () => lekcijZ(/^stanje:\s*osnutek/m) },
  "INT-2": { prej: 6, meri: viriZnanja, opomba: "različni viri v klicih recordSkill/recordToolResult" },
  "INT-3": { prej: 0, meri: () => datotekZ("public", /\/api\/students\/[^"'\s]*\/znanje\b|["'`]\/(?:api\/)?znanje\b/) },
  "ZK-3": { prej: 3, meri: () => vrsticeRevizije()?.filter((r) => r.status === "NOVO" && /alkulator/.test(r.podrocje)).length ?? null },
  "PRO-1": { prej: 66, meri: () => vrsticeRevizije()?.filter((r) => r.status.startsWith("PRIPRAVLJENO")).length ?? null, opomba: "vse s statusom PRIPRAVLJENO (starosti register ne hrani)" },
  "PRO-2": { prej: 6, meri: () => vrsticeRevizije()?.filter((r) => r.prioriteta === "P1" && odprto(r.status)).length ?? null },
};
MERILA["PRO-4"] = { prej: 0, meri: () => Object.keys(MERILA).length };

export function izmeri() {
  const reg = new Map(register().map((r) => [r["ID merila"], r]));
  return Object.entries(MERILA).map(([id, m]) => {
    const r = reg.get(id);
    if (!r) throw new Error(`${id} ni v docs/kakovost/register-150.csv`);
    let zdaj = null;
    try {
      zdaj = m.meri();
    } catch {
      zdaj = null;
    }
    const vecje = r.Smer.startsWith("večje");
    const premik = zdaj == null ? "ni podatka" : zdaj === m.prej || Math.abs(zdaj - m.prej) < 1e-9 ? "enako" : zdaj > m.prej === vecje ? "boljše" : "slabše";
    return { id, merilo: r.Merilo, smer: r.Smer, izhodisce: r["Izhodišče (10. 12. 2026)"], zdaj, zdajBesedilo: zdaj == null ? "ni podatka" : m.oblika ? m.oblika(zdaj) : String(zdaj), cilj: r["Ciljno stanje"], premik, opomba: m.opomba || "" };
  });
}

if (process.argv[1] && relative(process.argv[1], fileURLToPath(import.meta.url)) === "") {
  const izid = izmeri();
  if (process.argv.includes("--json")) console.log(JSON.stringify(izid, null, 2));
  else {
    console.log(`Merila z avtomatsko meritvijo: ${izid.length} od ${register().length} (večje je boljše, cilj ≥ 60)\n`);
    for (const r of izid) console.log(`${r.id.padEnd(6)} ${r.merilo.slice(0, 58).padEnd(58)} | ${r.smer.padEnd(16)} | prej ${r.izhodisce.slice(0, 18).padEnd(18)} | zdaj ${r.zdajBesedilo.padEnd(10)} | cilj ${r.cilj.slice(0, 22).padEnd(22)} | ${r.premik}${r.opomba ? ` (${r.opomba})` : ""}`);
  }
}
