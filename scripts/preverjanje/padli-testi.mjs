// Padli testi za ponovitev v testi.yml in datumi-nocni.yml. Prej jih je bral grep iz izpisa TAP: »location« testa iz
// uvožene pomožne datoteke ne kaže na *.test.js, zato se je ponovila le druga (nestabilna) datoteka in je bil posel
// zelen kljub trajnemu padcu. Zdaj trije viri:
// - --import tega modula: vsak proces testne datoteke ob koncu zapiše svojo izhodno kodo v $PADLI_ZAPIS (tudi
//   kadar --test-force-exit odreže konec poročila);
// - poročevalec node:test (--test-reporter): padli in uspeli testi z mestom definicije;
// - potrditev: test iz pomožne datoteke velja za popravljenega šele, ko v ponovitvi res uspe (napačno izbrana datoteka
//   za ponovitev zato ne more dati zelenega izida).
// Kadar česa ni mogoče ugotoviti, ukaz konča z napako: klicatelj mora pustiti rdeč izid.
//
//   PADLI_ZAPIS=p.jsonl.izhodi node --import=./scripts/preverjanje/padli-testi.mjs --test \
//        --test-reporter=tap --test-reporter-destination=stdout \
//        --test-reporter=./scripts/preverjanje/padli-testi.mjs --test-reporter-destination=p.jsonl <datoteke>
//   node scripts/preverjanje/padli-testi.mjs datoteke p.jsonl <datoteke>              (datoteke za ponovitev)
//   node scripts/preverjanje/padli-testi.mjs potrdi p.jsonl ponovitev.jsonl <datoteke ponovitve>
//   node scripts/preverjanje/padli-testi.mjs datumske navidezni.jsonl prava.jsonl <datoteke>  (padle samo v prvem teku)
import fs from "node:fs";
import path from "node:path";
import { pathToFileURL } from "node:url";
import { isMainThread } from "node:worker_threads";

// Predložek v procesu testne datoteke (NODE_TEST_CONTEXT nastavi node --test); delovne niti imajo isti argv, zato ne.
if (isMainThread && process.env.NODE_TEST_CONTEXT && process.env.PADLI_ZAPIS) {
  const zapis = path.resolve(process.env.PADLI_ZAPIS);
  const zapisi = (z) => fs.appendFileSync(zapis, JSON.stringify({ datoteka: path.resolve(process.argv[1] || ""), ...z }) + "\n");
  process.on("exit", (koda) => zapisi({ koda }));
  // Napaka zunaj testov (npr. na vrhu datoteke) nima svoje vrstice v poročilu, kadar v isti datoteki pade še kak test.
  process.on("uncaughtExceptionMonitor", () => zapisi({ napaka: true }));
  // --test-force-exit konča proces, preden cev do starša sprejme vse poročilo; ob sprotnem pisanju se vrstice ne izgubijo.
  process.stdout._handle?.setBlocking?.(true);
}

export default async function* porocevalec(vir) {
  for await (const { type, data: d } of vir) {
    const todo = d.todo !== undefined && d.todo !== false;
    if (type === "test:summary") {
      if (!d.file) yield JSON.stringify({ konec: true }) + "\n";
    } else if ((type === "test:fail" && !todo) || (type === "test:pass" && (d.skip === undefined || d.skip === false))) {
      yield JSON.stringify({ izid: type === "test:fail" ? "padec" : "uspeh", ime: d.name, datoteka: d.file, vrstica: d.line, stolpec: d.column }) + "\n";
    }
  }
}

const vrstice = (b) => b.split("\n").filter(Boolean).map((v) => JSON.parse(v));

/** Izid enega teka: { datoteke: padle testne datoteke, padci: Map ključ → število, uspehi: enako, cele: Map datoteka → napake zunaj testov }. */
export function preberi(porocilo, izhodi, datoteke) {
  const seznam = new Map(datoteke.map((f) => [path.resolve(f), f]));
  const padle = new Set(), padci = new Map(), uspehi = new Map(), cele = new Map();
  const zunajTestov = (f) => cele.set(f, (cele.get(f) || 0) + 1);
  const koncane = new Set(); // proces, ki ga konča signal, izhodne kode ne zapiše
  for (const z of vrstice(izhodi)) {
    const f = seznam.get(z.datoteka);
    if (f && z.koda !== undefined) koncane.add(f);
    if (f && z.koda) padle.add(f);
    if (f && z.napaka) zunajTestov(f);
  }
  let konec = false;
  for (const z of vrstice(porocilo)) {
    if (z.konec) { konec = true; continue; }
    // padec cele datoteke (nalaganje, izhod procesa, časovna meja, kljuka): ime je pot datoteke
    const cela = seznam.get(path.resolve(z.ime));
    if (cela) {
      if (z.izid === "padec") { padle.add(cela); zunajTestov(cela); }
      continue;
    }
    if (z.izid === "padec" && seznam.has(z.datoteka)) padle.add(seznam.get(z.datoteka));
    const m = z.izid === "padec" ? padci : uspehi;
    const k = JSON.stringify([z.datoteka, z.vrstica, z.stolpec, z.ime]);
    m.set(k, (m.get(k) || 0) + 1);
  }
  for (const f of padle) if (!koncane.has(f)) zunajTestov(f);
  if (!konec) throw new Error("poročilo ni popolno (tek se ni končal)");
  return { datoteke: [...padle].sort(), padci, uspehi, cele };
}

/** Testi iz pomožnih datotek, ki so padli v prvem teku in v ponovitvi niso (dovoljkrat) uspeli. */
export function nepotrjeni(prvi, ponovitev, datoteke) {
  const seznam = new Set(datoteke.map((f) => path.resolve(f)));
  return [...prvi.padci]
    .filter(([k, n]) => !seznam.has(JSON.parse(k)[0]) && (ponovitev.uspehi.get(k) || 0) < n)
    .map(([k]) => JSON.parse(k).at(-1));
}

/** Padci samo v navideznem času (ena nedatumska napaka ne sme skriti datumske, tudi v isti datoteki). */
export function datumske(navidezni, pravi, datoteke) {
  const out = datoteke.filter((f) => navidezni.datoteke.includes(f) && !pravi.datoteke.includes(f));
  for (const [k, n] of navidezni.padci) {
    if (n <= (pravi.padci.get(k) || 0)) continue;
    const [datoteka, , , ime] = JSON.parse(k);
    out.push(`${path.relative(process.cwd(), datoteka)} (${ime})`);
  }
  for (const [f, n] of navidezni.cele) if (n > (pravi.cele.get(f) || 0) && !out.includes(f)) out.push(`${f} (napaka zunaj testov)`);
  return out;
}

if (import.meta.url === pathToFileURL(process.argv[1] || "").href) {
  try {
    const [ukaz, ...args] = process.argv.slice(2);
    // datoteke z izhodnimi kodami ni, če so vsi procesi umrli s signalom; padce ima takrat poročilo
    const izhodi = (p) => (fs.existsSync(p) ? fs.readFileSync(p, "utf8") : "");
    const beri = (p, datoteke) => preberi(fs.readFileSync(p, "utf8"), izhodi(`${p}.izhodi`), datoteke);
    if (ukaz === "datoteke") {
      const [p, ...datoteke] = args;
      for (const f of beri(p, datoteke).datoteke) console.log(f);
    } else if (ukaz === "potrdi") {
      const [prvi, ponovitev, ...datoteke] = args;
      const manjka = nepotrjeni(beri(prvi, datoteke), beri(ponovitev, datoteke), datoteke);
      if (manjka.length) throw new Error(`padli testi se v ponovitvi niso izvedli in uspeli: ${manjka.join("; ")}`);
    } else if (ukaz === "datumske") {
      const [navidezno, prava, ...datoteke] = args;
      for (const x of datumske(beri(navidezno, datoteke), beri(prava, datoteke), datoteke)) console.log(x);
    } else throw new Error(`neznan ukaz: ${ukaz}`);
  } catch (e) {
    console.error(`padli-testi: ${e.message}`);
    process.exit(1);
  }
}
