// Dodatne oblike vprašanj za nabore za razvrščanje (naravoslovje OŠ 6. in 7. razred, biologija OŠ 8. in 9. razred, gimnazija).
// Prej je imela vsaka taka tema eno obliko (»v katero skupino sodi?«) in 6 do 13 primerov, zato se je ista naloga
// ponovila že po nekaj vajah. Tu isti nabori (public/sim/nar-data.js, bio-data.js) dajo več oblik vprašanj:
//   1. stopnja: drži / ne drži; kateri od dveh primerov (ne) sodi v skupino
//   2. stopnja: kateri par (primer – skupina) je pravilen; kateri od treh primerov sodi v skupino; koliko od štirih sodi
//   3. stopnja: kateri par je napačen; kaj NE sodi v skupino; koliko od štirih sodi
// Vsaka tema dobi poleg obstoječega generatorja še generator »…-oblike« z istim naborom; podatki se ne spreminjajo,
// pravilnost vsake naloge izhaja iz ključa skupine v naboru (item[1]).
import { readFileSync } from "node:fs";
import { SETS as NAR } from "../../../public/sim/nar-data.js";
import { SETS as BIO } from "../../../public/sim/bio-data.js";
import { SIM_TOPICS } from "../../../public/sim/katalog.js";
import { NAR_TOPIC_SETS } from "./nar.js";

const SETS = { ...NAR, ...BIO };
// Velika začetnica, razen pri zapisu, ki se začne z malo črko in nadaljuje z veliko (tRNA, pH).
export const cap = (t) => (/^[a-zčšž][A-ZČŠŽ]/.test(t) ? t : t.charAt(0).toUpperCase() + t.slice(1));
// Primeri, ki jih učitelj lahko uvrsti tudi v drugo skupino istega nabora, in neuporabni nabori (razvrscanje-sporni.json):
// nove oblike trdijo tudi, da primer NE sodi v drugo skupino, zato jih izpustijo.
const SPORNI = JSON.parse(readFileSync(new URL("./razvrscanje-sporni.json", import.meta.url), "utf8"));
const lvl = (level) => Math.min(3, Math.max(1, level || 1));
const catName = (def, k) => def.cats.find((c) => c[0] === k)[1];

// Predmet stavka v razlagi: v »…« in brez končne pike (sicer »…​.«.« ali .: ne drži).
const navedi = (item) => `»${cap(item[0]).replace(/\.$/, "")}«`;
// Nabor trditev (skupini »drži« in »ne drži«): besedilo vprašanja in razlaga govorita o trditvah, ne o skupinah.
const jeTrditve = (def) => def.cats.length === 2 && def.cats.every(([, ime]) => ime === "drži" || ime === "ne drži");
// Skupina »oboje«/»obe«/»oba« pomeni, da primer sodi v obe drugi skupini: v novih oblikah bi bil pri vsaki skupini
// hkrati znotraj in zunaj (dva pravilna odgovora), zato jih izpustimo.
const PREKRIVANJE = new Set(["oboje", "obe", "oba", "vse tri"]);
function brezPrekrivanja(def) {
  const k = def.cats.filter(([, ime]) => PREKRIVANJE.has(ime)).map(([x]) => x);
  return k.length ? { ...def, cats: def.cats.filter(([x]) => !k.includes(x)), items: def.items.filter((i) => !k.includes(i[1])) } : def;
}
// Pogoj, brez katerega je uvrstitev dvoumna: sončna celica »daje elektriko«, šteje pa oblika pred pretvorbo (AUDIT-280).
// Prvotno vprašanje nabora (»Katera oblika energije se v tem primeru pretvarja v druge?«) ga pove, nove oblike ga morajo tudi.
const POGOJ = { energija: "Pri vsakem primeru upoštevaj obliko energije pred pretvorbo, ne oblike, ki pri njej nastane." };
const sporni = (set) => new Set((SPORNI.primeri[set] || []).map((c) => c.toLowerCase()));
/** Nabor, pripravljen za nove oblike: brez prekrivajočih skupin in spornih primerov; null, če ostane premalo. */
export function pripraviNabor(set) {
  if (SPORNI.nabori.includes(set)) return null;
  const izlocen = sporni(set);
  const def = brezPrekrivanja({ ...SETS[set], items: SETS[set].items.filter((i) => !izlocen.has(i[0].toLowerCase())) });
  const skupine = def.cats.filter(([k]) => def.items.some((i) => i[1] === k));
  return def.items.length >= 5 && skupine.length >= 2 ? def : null;
}
const zakajNe = (def, o, ime) =>
  jeTrditve(def)
    ? `Trditev ${navedi(o)} ${o[1] === def.cats[0][0] ? def.cats[0][1] : def.cats[1][1]}. ${o[2]}`
    : `${navedi(o)} ne sodi v skupino »${ime}«, ampak v skupino »${catName(def, o[1])}«. ${o[2]}`;

const base = (def, text, options, index, why, solution) => ({
  text,
  answer: { type: "choice", options, index, why },
  hint: def.hint,
  data: false,
  formula: false,
  solution,
});

// Drži / ne drži: »Primer sodi v skupino …«
function drziNeDrzi(def, r) {
  const item = r.pick(def.items);
  const drzi = r.int(0, 1) === 1;
  const wrongCat = r.pick(def.cats.filter(([k]) => k !== item[1]));
  const shown = drzi ? catName(def, item[1]) : wrongCat[1];
  const prav = catName(def, item[1]);
  const options = ["Drži", "Ne drži"];
  const why = drzi
    ? [null, `Trditev drži: »${cap(item[0])}« sodi v skupino »${prav}«. ${item[2]}`]
    : [`»${cap(item[0])}« ne sodi v skupino »${shown}«, ampak v skupino »${prav}«. ${item[2]}`, null];
  return base(
    def,
    `Ali trditev drži?\n\n**»${cap(item[0])}« sodi v skupino »${shown}«.**`,
    options,
    drzi ? 0 : 1,
    why,
    `${drzi ? "Drži" : "Ne drži"}: »${cap(item[0])}« sodi v skupino »${prav}«.\n${item[2]}`,
  );
}

// Kateri od n primerov sodi v skupino: en primer iz skupine, ostali iz drugih skupin.
function izbira(def, r, n) {
  const cats = def.cats.filter(([k]) => def.items.some((i) => i[1] === k) && def.items.filter((i) => i[1] !== k).length >= n - 1);
  if (!cats.length) return null;
  const [k, ime] = r.pick(cats);
  const pravi = r.pick(def.items.filter((i) => i[1] === k));
  const tuji = r.shuffle(def.items.filter((i) => i[1] !== k)).slice(0, n - 1);
  const opts = r.shuffle([pravi, ...tuji]);
  return base(
    def,
    jeTrditve(def) ? `Katera trditev ${ime}?` : `Kateri primer sodi v skupino »${ime}«?`,
    opts.map((o) => cap(o[0])),
    opts.indexOf(pravi),
    opts.map((o) => (o === pravi ? null : zakajNe(def, o, ime))),
    `${navedi(pravi)} ${jeTrditve(def) ? ime : `sodi v skupino »${ime}«`}.\n${pravi[2]}`,
  );
}

const par = (def, item, k) => `${cap(item[0])} – ${catName(def, k)}`;

// Štiri pare primer – skupina: pravilen ali napačen je natanko eden (odvisno od `napacen`).
function pari(def, r, napacen) {
  const items = r.shuffle(def.items).slice(0, 4);
  const posebni = items[0]; // pri napacen: napačen par; sicer: pravilen par
  const vsi = items.map((it, i) => {
    const pravilen = napacen ? i !== 0 : i === 0;
    const k = pravilen ? it[1] : r.pick(def.cats.filter(([x]) => x !== it[1]))[0];
    return { it, k, pravilen };
  });
  const opts = r.shuffle(vsi);
  const iskan = opts.findIndex((o) => o.it === posebni);
  const sol = `${par(def, posebni, posebni[1])}.\n${posebni[2]}`;
  const why = opts.map((o, i) => {
    if (i === iskan) return null;
    if (napacen) return `Ta par je pravilen: »${cap(o.it[0])}« sodi v skupino »${catName(def, o.k)}«. ${o.it[2]}`;
    return `»${cap(o.it[0])}« ne sodi v skupino »${catName(def, o.k)}«, ampak v skupino »${catName(def, o.it[1])}«. ${o.it[2]}`;
  });
  return base(
    def,
    napacen ? "Kateri par (primer – skupina) je **napačen**?" : "Kateri par (primer – skupina) je **pravilen**?",
    opts.map((o) => par(def, o.it, o.k)),
    iskan,
    why,
    napacen ? `Napačen par je »${cap(posebni[0])}« – »${catName(def, opts[iskan].k)}«: pravilno je »${catName(def, posebni[1])}«.\n${posebni[2]}` : sol,
  );
}

// Kaj NE sodi v izbrano skupino: n − 1 primerov iz skupine in en tuj.
function neSodi(def, r, n = 4) {
  const cats = def.cats.filter(([k]) => def.items.filter((i) => i[1] === k).length >= n - 1 && def.items.some((i) => i[1] !== k));
  if (!cats.length) return null;
  const [k, ime] = r.pick(cats);
  const tuj = r.pick(def.items.filter((i) => i[1] !== k));
  const znotraj = r.shuffle(def.items.filter((i) => i[1] === k)).slice(0, n - 1);
  const opts = r.shuffle([tuj, ...znotraj]);
  return base(
    def,
    `Kateri primer **ne sodi** v skupino »${ime}«?`,
    opts.map((o) => cap(o[0])),
    opts.indexOf(tuj),
    opts.map((o) => (o === tuj ? null : `${navedi(o)} sodi v skupino »${ime}«. ${o[2]}`)),
    `${navedi(tuj)} ne sodi v skupino »${ime}«, ampak v skupino »${catName(def, tuj[1])}«.\n${tuj[2]}`,
  );
}

// Koliko od štirih naštetih primerov sodi v skupino (0 do 4).
function stevilo(def, r) {
  const [k, ime] = r.pick(def.cats.filter(([x]) => def.items.some((i) => i[1] === x)));
  const items = r.shuffle(def.items).slice(0, 4);
  const sodi = items.filter((i) => i[1] === k);
  const options = ["0", "1", "2", "3", "4"];
  const trd = jeTrditve(def);
  const mn = ime === "drži" ? "držijo" : "ne držijo"; // množina za razlago pri nizih trditev
  const razlaga = sodi.length
    ? `${trd ? `Trditve, ki ${mn}` : `V skupino »${ime}« sodi`}: ${sodi.map(navedi).join(", ")}.`
    : trd ? `Trditve, ki ${mn}: ni nobene.` : `V skupino »${ime}« ne sodi noben od naštetih primerov.`;
  return base(
    def,
    `${trd ? `Koliko od naštetih trditev ${ime}?` : `Koliko od naštetih primerov sodi v skupino »${ime}«?`}\n\n${items.map((i) => `- ${cap(i[0])}`).join("\n")}`,
    options,
    sodi.length,
    options.map((o, i) => (i === sodi.length ? null : `Točno ${sodi.length} (ne ${o}): ${razlaga}`)),
    `${sodi.length}. ${razlaga}\n${items.map((i) => `${navedi(i)}: ${catName(def, i[1])}.`).join(" ")}`,
  );
}

/** Naloga iz nabora `set` v eni od dodatnih oblik za stopnjo `level` (1–3). */
export function oblikaNaloge(set, level, r) {
  const t = oblikaBrezPogoja(set, level, r);
  return POGOJ[set] ? { ...t, text: `${POGOJ[set]}\n\n${t.text}` } : t;
}
function oblikaBrezPogoja(set, level, r) {
  const def = pripraviNabor(set);
  const l = lvl(level);
  const oblike = jeTrditve(def)
    ? l === 1
      ? [(d, q) => izbira(d, q, 2), stevilo]
      : l === 2
        ? [(d, q) => izbira(d, q, 3), stevilo]
        : [(d, q) => izbira(d, q, 4), stevilo]
    : l === 1 ? [(d, q) => drziNeDrzi(d, q), (d, q) => izbira(d, q, 2), (d, q) => neSodi(d, q, 2)] : l === 2 ? [(d, q) => pari(d, q, false), (d, q) => izbira(d, q, 3), stevilo] : [(d, q) => pari(d, q, true), (d, q) => neSodi(d, q), stevilo];
  const prva = r.int(0, oblike.length - 1);
  for (let i = 0; i < oblike.length; i++) {
    const t = oblike[(prva + i) % oblike.length](def, r);
    if (t) return t;
  }
  return pari(def, r, l === 3);
}

const BIO_SETS = Object.entries(SIM_TOPICS)
  .filter(([id]) => id.startsWith("BIO-"))
  .map(([id, v]) => [id, (Array.isArray(v[0]) ? v : [v]).filter((x) => x[0] === "uvrsti").map((x) => x[2].set)])
  .filter(([, sets]) => sets.length);

const gen = (id, topic, sets) => {
  const uporabni = sets.filter((x) => pripraviNabor(x));
  return uporabni.length
    ? {
        id,
        topics: [topic],
        gen(level, r) {
          return oblikaNaloge(r.pick(uporabni), level, r);
        },
      }
    : null;
};

export const RAZVRSCANJE_OBLIKE = [
  ...Object.entries(NAR_TOPIC_SETS).map(([topic, sets]) => gen(`nar-${topic.split("/")[1]}-oblike`, topic, sets)),
  ...BIO_SETS.map(([topic, sets]) => gen(`bio-${topic.split("/")[0].slice(4).toLowerCase()}-${topic.split("/")[1]}-oblike`, topic, sets)),
].filter(Boolean);
