#!/usr/bin/env node
// Razdelitev npm test na dele CI po izmerjenem trajanju (j 1. 12. 2026: »skrajšaj čas testov pred objavo za vsaj 75 %«).
// Prej --test-shard (enako število datotek na del): del z laboratorijskimi testi je trajal ~6,5 min, drugi ~4,5 min.
// Zdaj: vsak del ima 3 hkratna mesta (node --test na 4-jedrnem stroju), datoteke gredo od najdaljše naprej na mesto,
// ki se prej sprosti (LPT); del dobi datoteke svojih mest, urejene od najdaljše, da node začne z najdaljšimi.
// Nova datoteka brez meritve šteje kot mediana. Vsaka datoteka test/*.test.js je v natanko enem delu.
//   node scripts/razdeli-teste.mjs <del> <delov>            datoteke dela (1..delov), ločene s presledkom
//   node scripts/razdeli-teste.mjs --pregled <delov>        ocena trajanja vsakega dela
//   node scripts/razdeli-teste.mjs --iz-meritve <datoteka>  test/trajanja.json iz vrstic »<sekunde> <izhod> test/<ime>«
//     (meritev: vsaka datoteka posebej v CI, 3 hkrati, npr. ls test/*.test.js | xargs -P 3 …; glej docs/pregled.md)
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const TRAJANJA = path.join(ROOT, "test/trajanja.json");
export const MEST_NA_DEL = 3;

export function vseDatoteke(dir = path.join(ROOT, "test")) {
  return fs.readdirSync(dir).filter((f) => f.endsWith(".test.js")).sort().map((f) => `test/${f}`);
}

export function razdeli(datoteke, trajanja, delov, mest = MEST_NA_DEL) {
  const znane = datoteke.map((f) => trajanja[f]).filter((x) => typeof x === "number").sort((a, b) => a - b);
  const mediana = znane.length ? znane[Math.floor(znane.length / 2)] : 1;
  const cas = (f) => (typeof trajanja[f] === "number" ? trajanja[f] : mediana);
  // Od najdaljše; ob enakem času po imenu, da je razdelitev povsod enaka.
  const vrsta = [...datoteke].sort((a, b) => cas(b) - cas(a) || (a < b ? -1 : 1));
  const mesta = Array.from({ length: delov * mest }, (_, i) => ({ i, t: 0 }));
  const deli = Array.from({ length: delov }, () => ({ datoteke: [], ocena: 0 }));
  for (const f of vrsta) {
    let m = mesta[0];
    for (const x of mesta) if (x.t < m.t) m = x;
    m.t += cas(f);
    const d = deli[m.i % delov];
    d.datoteke.push(f);
  }
  for (let i = 0; i < delov; i++) deli[i].ocena = Math.max(...mesta.filter((m) => m.i % delov === i).map((m) => m.t));
  return deli;
}

function beriTrajanja() {
  return fs.existsSync(TRAJANJA) ? JSON.parse(fs.readFileSync(TRAJANJA, "utf8")) : {};
}

if (process.argv[1] && fileURLToPath(import.meta.url) === path.resolve(process.argv[1])) {
  const [a, b] = process.argv.slice(2);
  if (a === "--iz-meritve") {
    const t = {};
    for (const l of fs.readFileSync(b, "utf8").split("\n")) {
      const m = l.trim().match(/^(\d*\.?\d+)\s+\d+\s+(test\/\S+\.test\.js)$/);
      if (m) t[m[2]] = Math.round(Number(m[1]) * 10) / 10;
    }
    const urejeno = Object.fromEntries(Object.keys(t).sort().map((k) => [k, t[k]]));
    fs.writeFileSync(TRAJANJA, JSON.stringify(urejeno, null, 0).replace(/,"/g, ',\n"').replace(/^\{/, "{\n").replace(/\}$/, "\n}\n"));
    console.log(`test/trajanja.json: ${Object.keys(t).length} datotek`);
  } else if (a === "--pregled") {
    const deli = razdeli(vseDatoteke(), beriTrajanja(), Number(b));
    deli.forEach((d, i) => console.log(`del ${i + 1}: ${d.datoteke.length} datotek, ocena ${Math.round(d.ocena)} s (najdaljša ${d.datoteke[0]})`));
  } else {
    const del = Number(a), delov = Number(b);
    if (!(Number.isInteger(del) && Number.isInteger(delov) && del >= 1 && del <= delov)) {
      console.error("uporaba: node scripts/razdeli-teste.mjs <del> <delov>");
      process.exit(2);
    }
    console.log(razdeli(vseDatoteke(), beriTrajanja(), delov)[del - 1].datoteke.join(" "));
  }
}
