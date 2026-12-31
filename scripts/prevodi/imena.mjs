#!/usr/bin/env node
// Angleška imena, ki pridejo iz učnih načrtov (predmeti, programi, fakultete, sklopi, teme, cilji in opisi virov fakultet ter
// slovenskih poti brez vnosa v imena-tem/en.json) → server/vsebina/imena-tem/en-faks.json ({ slovensko: angleško }).
//   node scripts/prevodi/imena.mjs izloci  [--vse] [mapa]   še neprevedena imena v pakete NN.txt (»št|besedilo«)
//   node scripts/prevodi/imena.mjs sestavi [mapa]           iz prevodov mapa/../imena-out/NN.txt (»št|angleško«) v slovar
//   node scripts/prevodi/imena.mjs stanje                   koliko imen je prevedenih
// Privzeta mapa: /tmp/prevod/imena-in. Navodila prevajalcu: scripts/prevodi/NAVODILA.md.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { ALL_SUBJECTS } from "../../server/vsebina/subjects.js";
import { allReferenceItems, programReferences } from "../../server/vsebina/references.js";
import { getPath, listPaths, listProgramPaths, listPrograms, localTopic, localUnitTitle } from "../../server/vsebina/curriculum.js";

const CILJ = fileURLToPath(new URL("../../server/vsebina/imena-tem/en-faks.json", import.meta.url));
const PAKET = 100_000; // bajtov
const beri = () => (fs.existsSync(CILJ) ? JSON.parse(fs.readFileSync(CILJ, "utf8")) : {});
// »Matematika (UL FKKT)«: ime predmeta brez kratice fakultete (server/prevodi/imena.js jo doda nazaj).
const brezFakultete = (s) => s.replace(/ \((?:UL|UM|UP|UNG)\b[^()]*\)$/, "");

export function vsaImena() {
  const skupine = [[], [], [], [], []]; // vrstni red paketov: osnovno, sklopi, teme, cilji, viri
  const videno = new Set();
  const znano = beri(); // že prevedena imena ostanejo na seznamu (stanje)
  const dodaj = (g, s) => {
    if (typeof s !== "string" || !s.trim() || videno.has(s)) return;
    videno.add(s);
    skupine[g].push(s);
  };
  for (const s of ALL_SUBJECTS)
    for (const p of listPaths(s)) {
      dodaj(0, p.label);
      for (const u of getPath(p.key).units) {
        if (znano[u.title] || localUnitTitle(u, "en") === u.title) dodaj(0, u.title);
        for (const t of u.topics) {
          const n = localTopic(t, "en");
          if (znano[t.name] || n.name === t.name) dodaj(0, t.name);
          if (znano[t.goals] || n.goals === t.goals) dodaj(0, t.goals);
        }
      }
    }
  const predmeti = new Set();
  for (const p of listPrograms()) {
    for (const x of [p.universityName, p.facultyName, p.name]) dodaj(0, x);
    for (const c of listProgramPaths(p.id)) predmeti.add(c.key);
  }
  for (const k of predmeti) dodaj(0, brezFakultete(getPath(k).label));
  for (const k of predmeti) for (const u of getPath(k).units) dodaj(1, u.title);
  for (const k of predmeti) for (const u of getPath(k).units) for (const t of u.topics) dodaj(2, t.name);
  for (const k of predmeti) for (const u of getPath(k).units) for (const t of u.topics) dodaj(3, t.goals);
  for (const p of listPrograms())
    for (const c of programReferences(p.id)?.courses || []) {
      for (const x of c.themes || []) dodaj(4, x);
      for (const x of c.items || []) dodaj(4, x.desc);
    }
  for (const x of allReferenceItems()) dodaj(4, x.desc);
  return skupine;
}

function izloci(mapa, vse) {
  const slovar = vse ? {} : beri();
  fs.mkdirSync(mapa, { recursive: true });
  for (const f of fs.readdirSync(mapa)) if (/^\d+\.txt$/.test(f)) fs.rmSync(path.join(mapa, f));
  const paketi = [];
  const [osnovno, sklopi, teme, cilji, opisi] = vsaImena().map((g) => g.filter((s) => !slovar[s]));
  for (const del of [osnovno, [...sklopi, ...teme], cilji, opisi]) {
    let t = [];
    let b = 0;
    for (const s of del) {
      if (b > PAKET) paketi.push(t), (t = []), (b = 0);
      t.push(s);
      b += Buffer.byteLength(s) + 5;
    }
    if (t.length) paketi.push(t);
  }
  paketi.forEach((t, i) => {
    const f = path.join(mapa, `${String(i + 1).padStart(2, "0")}.txt`);
    fs.writeFileSync(f, t.map((s, j) => `${j + 1}|${s.replace(/\n/g, " ")}`).join("\n") + "\n", { flag: "wx", mode: 0o600 }); // stare pakete smo zgoraj pobrisali
    console.log(f, t.length, "vrstic", fs.statSync(f).size, "B");
  });
}

function sestavi(mapa) {
  const out = path.join(mapa, "..", "imena-out");
  const slovar = beri();
  let napak = 0;
  for (const f of fs.existsSync(out) ? fs.readdirSync(out).filter((x) => /^\d+\.txt$/.test(x)).sort() : []) {
    const vir = new Map(vrstice(path.join(mapa, f)));
    const prevod = vrstice(path.join(out, f));
    let n = 0;
    for (const [k, en] of prevod) {
      const sl = vir.get(k);
      if (!sl || !en || /[čšžČŠŽ]/.test(en.replace(/\p{Lu}\p{L}*[čšžČŠŽ]\p{L}*/gu, ""))) {
        console.warn(`${f}:${k} preskočeno: ${en}`);
        napak++;
        continue;
      }
      slovar[sl] = en;
      n++;
    }
    console.log(`${f}: ${n}/${vir.size}`);
  }
  fs.writeFileSync(CILJ, "{\n" + Object.entries(slovar).map(([a, b]) => `${JSON.stringify(a)}: ${JSON.stringify(b)}`).join(",\n") + "\n}\n");
  if (napak) process.exitCode = 1;
}
const vrstice = (f) =>
  fs
    .readFileSync(f, "utf8")
    .split("\n")
    .filter((l) => /^\d+\|/.test(l))
    .map((l) => [l.slice(0, l.indexOf("|")), l.slice(l.indexOf("|") + 1).trim()]);

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const [ukaz, ...ostalo] = process.argv.slice(2);
  const mapa = ostalo.find((x) => !x.startsWith("--")) || "/tmp/prevod/imena-in";
  if (ukaz === "izloci") izloci(mapa, ostalo.includes("--vse"));
  else if (ukaz === "sestavi") sestavi(mapa);
  else {
    const s = beri();
    console.log(vsaImena().map((g, i) => `${["osnovno", "sklopi", "teme", "cilji", "opisi virov"][i]}: ${g.filter((x) => s[x]).length}/${g.length}`).join("\n"));
  }
}
