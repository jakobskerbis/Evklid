// Prevod naših pol (content/exam-papers) v angleščino.
//   node scripts/prevodi/pole.mjs izloci <id> <izhod.txt>      vrstice za prevajalca »št|besedilo« (pravila: NAVODILA.md)
//   node scripts/prevodi/pole.mjs sestavi <id> <prevod.txt>    preveri in zapiše content/prevodi/en/exam-papers/<id>.json
//   node scripts/prevodi/pole.mjs stanje                       pole brez popolnega prevoda
// Besedila pole se zložijo v eno besedilo kot lekcija, zato veljajo ista pravila in isto preverjanje (lekcije.mjs).
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { OUR_PAPERS_DIR, ourPaperIds } from "../../server/izpiti/our-papers.js";
import { zamenjajBesedila, odtisBesedila, polaEn } from "../../server/izpiti/pole-en.js";
import { primerjajPrevod } from "../../server/vsebina/prevod-preverjanje.js";
import { izloci, sestavi, segmenti } from "./lekcije.mjs";

const CILJ = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "content", "prevodi", "en", "exam-papers");
const beri = (id) => JSON.parse(fs.readFileSync(path.join(OUR_PAPERS_DIR, `${id}.json`), "utf8"));

/** { md, mesta: [[besedilo, prva vrstica, število vrstic]] }: vsako različno besedilo pole enkrat. */
export function besedilaPole(pola) {
  const mesta = [], videno = new Set(), vrstice = [""];
  zamenjajBesedila(pola, (s) => {
    if (!videno.has(s)) {
      videno.add(s);
      const v = s.split("\n");
      mesta.push([s, vrstice.length, v.length]);
      vrstice.push(...v, "");
    }
    return s;
  });
  return { md: vrstice.join("\n"), mesta };
}
// Vrstice brez besed za prevajalca: »1 t.: $…$«, »4. r.« (razred), »C(4,5; 4)«, »(v $…$)«, krvna skupina 0, decimalna vejica.
const kratko = (s) =>
  pike(
    s
      .replace(/(?<![\d,])(\d+) t\.(?=[:\s]|$)/g, (_, n) => `${n} ${n === "1" ? "mark" : "marks"}`)
      .replace(/^(\s*)(\d)\. r\.(\s*)$/, "$1Year $2$3")
      .replace(/\(v (?=\$)/g, "(in ")
      .replace(/^\| \*\*0\*\* \|(?= [✓✗])/u, "| **O** |")
      .replace(/^(\s*\p{Lu}?\()([^()$]*;[^()$]*)(\)\s*)$/u, (_, a, b, c) => a + b.replace(/(\d),(?=\d)/g, "$1.").replace(/;/g, ",") + c),
  );
const pike = (s) => s.split(/(\$[^$]*\$)/).map((d, k) => (k % 2 ? d : d.replace(/(?<![\d,([{])(\d+),(\d+)(?![\d,])/g, "$1.$2"))).join("");

export function sestaviPolo(pola, prevodTxt) {
  const { md, mesta } = besedilaPole(pola);
  const r = sestavi(md, prevodTxt);
  const glava = r.md.split("\n").length - md.split("\n").length;
  const vrstice = r.md.split("\n").slice(glava);
  const prevedene = new Set(segmenti(md).seg.map((x) => x.n));
  const besedila = {};
  for (const [s, od, n] of mesta) besedila[odtisBesedila(s)] = vrstice.slice(od, od + n).map((v, i) => (prevedene.has(od + i) ? v : kratko(v))).join("\n");
  const p = primerjajPrevod(md, r.md);
  return { besedila, napake: [...r.napake, ...p.napake], opozorila: p.opozorila };
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const [ukaz, id, pot] = process.argv.slice(2);
  if (ukaz === "izloci") fs.writeFileSync(pot, izloci(besedilaPole(beri(id)).md));
  else if (ukaz === "sestavi") {
    const r = sestaviPolo(beri(id), fs.readFileSync(pot, "utf8"));
    const hude = r.napake.filter((x) => !/: opozorilo: /.test(x));
    for (const x of [...r.napake, ...r.opozorila.map((o) => `opozorilo: ${o}`)]) console.log(`${id}: ${x}`);
    if (hude.length) process.exit(1);
    fs.mkdirSync(CILJ, { recursive: true });
    fs.writeFileSync(path.join(CILJ, `${id}.json`), `${JSON.stringify({ besedila: r.besedila }, null, 1)}\n`);
    console.log(`${id}: zapisano`);
  } else {
    const manjka = [...ourPaperIds().keys()].filter((x) => !polaEn(x, beri(x)));
    console.log(manjka.join("\n"), `\npol brez popolnega prevoda: ${manjka.length} od ${ourPaperIds().size}`);
  }
}
