// Znova sestavi vse prevode iz mape prevajalčevih datotek (po popravku orodja): node scripts/prevodi/sestavi-vse.mjs <mapa>
import fs from "node:fs";
import path from "node:path";
import { sestavi, ciljPrevoda } from "./lekcije.mjs";
const mapa = process.argv[2];
let n = 0, slabih = 0;
for (const f of fs.readdirSync(mapa)) {
  const izvor = path.join("content", f.replace(/\.txt$/, ".md").replace(/__/g, "/"));
  const { md, napake } = sestavi(fs.readFileSync(izvor, "utf8"), fs.readFileSync(path.join(mapa, f), "utf8"));
  const hude = napake.filter((x) => !x.includes("opozorilo"));
  if (hude.length) {
    slabih++;
    for (const x of hude) console.log(`${f}:${x}`);
    continue;
  }
  const c = ciljPrevoda(izvor);
  fs.mkdirSync(path.dirname(c), { recursive: true });
  fs.writeFileSync(c, md);
  n++;
}
console.log(`sestavljenih ${n}, z napako ${slabih}`);
