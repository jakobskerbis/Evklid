// Prevod lekcij, gradiv in listov s formulami v angleščino: izločanje besedila in sestavljanje prevoda.
//   node scripts/prevodi/lekcije.mjs izloci <izvor.md> [<izhod.txt>]     vrstice za prevajalca »št|besedilo«
//   node scripts/prevodi/lekcije.mjs sestavi <izvor.md> <prevod.txt> [<cilj.md>]   preveri in zapiše prevod
//   node scripts/prevodi/lekcije.mjs stanje                              manjkajoči in zastareli prevodi
// Prevajalec dobi samo besedilo: zgradba, formule, risbe in <<RACUN …>> se prepišejo iz izvirnika. Skladnja lekcije
// (glave razdelkov, »**Podatki:**«, »:::premisli« …) ostane slovenska; prevede jo prikaz (server/vsebina/prevod-prikaza.js).
import fs from "node:fs";
import path from "node:path";
import crypto from "node:crypto";
import { besedeVPrevodu } from "../../server/vsebina/besede-formul.js";
import { fileURLToPath } from "node:url";

const KOREN = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
export const JEZIK = "en";
export const odtis = (s) => crypto.createHash("sha256").update(s).digest("hex").slice(0, 12);
// content/lessons/X/y.md → content/prevodi/en/lessons/X/y.md
export const ciljPrevoda = (izvor) => {
  const rel = path.relative(path.join(KOREN, "content"), path.resolve(izvor));
  return path.join(KOREN, "content", "prevodi", JEZIK, rel);
};

const GLAVE = /^## +(Zakaj se tega učimo|Razlaga|Rešeni primeri|Pogoste napake|Povzetek|Za maturo|Za izpit|Ponovitev|Preveri se|Drugače: (Bolj natančno|Na sliki|Korak za korakom s številkami|Z analogijo|Uporaba v stroki|Iz vsakdanjega življenja|Kot zgodba)) *$/;
const MAT = /(?<!\\)\$\$[\s\S]*?(?<!\\)\$\$|(?<!\\)\$(?:\\.|[^$\\])*\$/g;
// Slovenska beseda znotraj formule (\text{…}, indeksi): takrat mora formulo zapisati prevajalec.
const ENOTE = /^(?:[a-zA-ZμµΩ°%·/^{}_\d\s\\,.()=+\-−:;<>!'|]{0,4}|mol|min|max|lim|rad|deg|mmol|kmol|atm|bar|kWh|MeV|keV|GeV|dyn|cal|kcal|ppm|sin|cos|tan|cot|log|exp|det|rang|dim|ker|Re|Im|const|mbar|kPa|MPa|hPa|GPa|kHz|MHz|GHz|THz|kmol|NaCl|HCl|NaOH|pKa|pOH|EDTA|ATP|ADP|NADH|NAD|DNA|RNA)$/;
export function slovenskaFormula(m) {
  for (const x of m.matchAll(/\\(?:text|mathrm|operatorname|textbf|textit|mbox|mathit|mathbf)\s*\{((?:[^{}]|\{[^{}]*\})*)\}/g)) {
    const besede = x[1].replace(/\$[^$]*\$/g, " ").replace(/\\[a-zA-Z]+/g, " ").match(/[a-zA-ZčšžČŠŽćđ]{3,}/g) || [];
    if (/[čšžČŠŽ]/.test(x[1])) return true;
    if (besede.some((b) => !ENOTE.test(b) && !/^(?:[A-Z][a-z]?\d*)+$/.test(b) && !/^(?:aq|[A-Z][A-Za-z]*[A-Z][A-Za-z]*)$/.test(b))) return true;
    if (/\\text/.test(x[0]) && / (?:in|ali|je|za|če|pri|na|od|do) /.test(` ${x[1]} `)) return true;
  }
  return false;
}
// Decimalna vejica → pika, podpičje v oklepajih → vejica, tg/ctg → tan/cot.
export function formulaEn(m) {
  return m
    .replace(/(\d)\{,\}(?=\d)/g, "$1.")
    .replace(/(\d),(?=\d)/g, "$1{,}") // zaporedje indeksov (a_{1,2}) ostane brez presledka
    .replace(/(?<!\\);/g, ",")
    .replace(/\\operatorname\{tg\}|\\mathrm\{tg\}|\\text\{tg\}|\\tg\b/g, "\\tan ")
    .replace(/\\operatorname\{ctg\}|\\mathrm\{ctg\}|\\text\{ctg\}|\\ctg\b/g, "\\cot ")
    .replace(/\\operatorname\{arctg\}|\\mathrm\{arctg\}|\\arctg\b/g, "\\arctan ");
}

const KLJUC_RISBE = new Set(
  "nad pod levo desno sredina spodaj zgoraj modra rdeča zelena oranžna vijolična siva črna bela rumena rjava roza turkizna ozadje svetla temna debela tanka črtkana debelo tanko črtkano pikčasto prazen poln prazna polna da ne brez polno svetlo temno sin cos tan tg ctg cot sqrt abs exp ln log min max pi e pow round floor ceil sign asin acos atan arctg"
    .split(" "),
);
const SLOG_RISBE = /^(?:(?:modra|rdeča|zelena|oranžna|siva|črtkano|debelo|puščica|polno|ozadje|zaprto|prazna|nad|pod|levo|desno|sredina)\s*)+$/;
// Polje vrstice v risbi je besedilo, če ima besedo, ki ni ključna beseda ali del izraza.
function poljeJeBesedilo(p) {
  const s = p.trim();
  if (!s) return false;
  const brez = s.replace(MAT, " ").replace(/\{[^{}]*\}/g, " ");
  const besede = brez.match(/[A-Za-zčšžČŠŽćđ]{2,}/g) || [];
  if (!besede.length) return false;
  if (besede.every((b) => KLJUC_RISBE.has(b))) return false;
  if (/->|\.\./.test(s) || (/^[-+*/^().,;\d\sA-Za-z_]+$/.test(s) && /[*^]|\d\s*[;]/.test(s) && !/[čšž]/.test(s))) return false;
  return true;
}

// Napis v risbi, ki je ena sama velika črka (»napis: 1; 2 | K«): prevajalec ga ne dobi, lahko pa ga prevede (glej sestavi).
const NAPIS_CRKA = /^\s*\p{Lu}\s*$/u;

/** Razčleni vrstice: [{ n, vrsta, predpona, polja: [indeksi], deli }]; besedilo je za prevajalca. */
export function segmenti(src) {
  const vrstice = src.replace(/\r\n/g, "\n").split("\n");
  const out = [];
  const crke = new Map(); // vrstica risbe → polja z napisom iz ene črke
  let i = 0;
  if (vrstice[0] === "---") {
    i = 1;
    while (i < vrstice.length && vrstice[i] !== "---") i++;
    i++;
  }
  let blok = null; // risba | skica | simboli | racun | mat
  for (; i < vrstice.length; i++) {
    const v = vrstice[i];
    const t = v.trim();
    if (blok === "racun") {
      if (/>>\s*$/.test(t)) blok = null;
      continue;
    }
    if (/^<<\s*RA[CČ]UN/.test(t)) {
      if (!/>>\s*$/.test(t)) blok = "racun";
      continue;
    }
    if (blok === "mat") {
      const konec = /\$\$/.test(t);
      if (slovenskaFormula(v)) out.push({ n: i, tip: "surovo", t: v });
      if (konec) blok = null;
      continue;
    }
    if (!t) continue;
    if (/^:::/.test(t)) {
      const m = /^:::[ \t]*([a-zčšž-]*)/.exec(t);
      blok = t === ":::" ? null : m[1];
      if (blok === "formula" || blok === "premisli") blok = null;
      continue;
    }
    if (blok === "simboli") {
      const deli = v.split(/(?<!\\)\|/);
      // 6 in več: neubežana »|« v opombi (»|J| pove …«) jo razbije na več delov
      const polja = [1, ...deli.keys()].filter((k, i) => (!i || k > 3) && k < deli.length && (k > 5 ? /[a-zčšž]{2}/ : /[A-Za-zčšžČŠŽ]{2}/).test(deli[k]) && deli[k].trim());
      if (deli[2] && slovenskaFormula(deli[2])) polja.push(2);
      if (deli[0] && slovenskaFormula(`$${deli[0]}$`)) polja.push(0);
      polja.sort((a, b) => a - b);
      if (polja.length) out.push({ n: i, tip: "polja", deli, polja, simbol: deli[0].trim() });
      continue;
    }
    if (blok === "risba" || blok === "skica") {
      const m = /^(\s*(?:opis|podnapis|naslov|premik|vprašanje|namig)\s*:\s*)(.*)$/.exec(v);
      if (m) {
        out.push({ n: i, tip: "risba", pred: m[1], t: m[2] });
        continue;
      }
      const g = /^(\s*[^:|]{1,25}:)(.*)$/.exec(v);
      if (!g) continue;
      const deli = g[2].split(/(?<!\\)\|/);
      const polja = deli.map((_, k) => k).filter((k) => poljeJeBesedilo(deli[k]));
      if (polja.length) out.push({ n: i, tip: "polja", pred: g[1], deli, polja, risba: true });
      else {
        const enaCrka = deli.map((_, k) => k).filter((k) => k > 0 && NAPIS_CRKA.test(deli[k]));
        if (enaCrka.length) crke.set(i, { pred: g[1], deli, polja: enaCrka });
      }
      continue;
    }
    if (GLAVE.test(t)) continue;
    if (/^\|?[\s:|-]+$/.test(t) || t === "---") continue;
    if (t.startsWith("$$") && !(t.length > 4 && /\$\$/.test(t.slice(2)))) {
      // večvrstična formula
      if (slovenskaFormula(v)) out.push({ n: i, tip: "surovo", t: v });
      blok = "mat";
      continue;
    }
    if (/^\*\*(?:Podatki|Iščemo|Rešitev|Postopek|Formule|Pazi na):?\*\*:?$/.test(t)) continue;
    if (/^= /.test(t) && !/[A-Za-zčšžČŠŽ]{4,}/.test(t)) continue;
    const brez = t.replace(MAT, (m) => (slovenskaFormula(m) ? " beseda " : " "));
    if (!/[A-Za-zčšžČŠŽ]{2,}/.test(brez) && !/(?:^|\s)[a-zA-Z](?:\s|$)/.test(brez)) continue;
    out.push({ n: i, tip: "vrstica", t: v });
  }
  return { vrstice, seg: out, crke };
}

// Prikaz za prevajalca: vrstica z oštevilčenimi formulami ⟦k:…⟧; v prevodu zadošča ⟦k⟧.
function prikaz(s) {
  let k = 0;
  return s.replace(MAT, (m) => `⟦${++k}${slovenskaFormula(m) ? "!" : ""}:${m}⟧`);
}
const zaPrevajalca = (x) => (x.tip === "polja" ? `${x.simbol ? `(${x.simbol}) ` : ""}${x.polja.map((k) => prikaz(x.deli[k].trim())).join(" ¦ ")}` : x.tip === "surovo" ? `FORMULA ${x.t}` : prikaz(x.t));

export function izloci(src) {
  return segmenti(src).seg.map((x) => `${x.n + 1}|${zaPrevajalca(x)}`).join("\n") + "\n";
}

const nizFormul = (s) => [...s.matchAll(MAT)].map((m) => m[0]);
function vstavi(prevod, izvor, risba, napaka) {
  const f = nizFormul(izvor);
  const rabljene = new Set();
  let out = prevod.replace(/⟦(\d+)!?(?::((?:(?!⟧)[\s\S])*))?⟧/g, (_, k, lastna) => {
    const m = f[k - 1];
    if (!m) return napaka(`ni formule ⟦${k}⟧`), "";
    rabljene.add(+k);
    if (lastna !== undefined) return lastna;
    if (slovenskaFormula(m)) napaka(`formula ⟦${k}!⟧ ima slovensko besedilo, zapiši jo v celoti: ${m}`);
    return m; // v angleški zapis jo pretvori zadnja vrstica, samo enkrat (dvakrat: x_{1,2} → x_{1{,}2} → x_{1.2})
  });
  const manjka = f.map((_, i) => i + 1).filter((k) => !rabljene.has(k));
  // Formula, zapisana dobesedno, namesto ⟦k⟧: dovoljena, če je formul enako.
  const dobesednih = nizFormul(prevod.replace(/⟦[^⟧]*⟧/g, "")).length;
  if (manjka.length > dobesednih) napaka(`manjkajo formule ${manjka.map((k) => `⟦${k}⟧`).join(" ")}`);
  if (/⟦|⟧/.test(out)) napaka("ostal je znak ⟦ ali ⟧");
  return out.replace(MAT, formulaEn);
}

const SKLADNJA = ["**Podatki:**", "**Iščemo:**", "**Rešitev:**", "**Odgovor:**", "*Preveri:*", "**Preveri:**", "**Preizkus:**", "**Točkovanje:**", "**Postopek**", "**Formule**", "**Pazi na**"];
const OBVEZNA = new Set(["**Podatki:**", "**Iščemo:**", "**Rešitev:**"]);

/**
 * Sestavi prevedeno lekcijo. Vrne { md, napake }.
 * Poleg »št|besedilo« sprejme dve posebni obliki:
 *   »76!|Level 4 gets …«  vrstni števnik na začetku (»4. raven: …«) ni številka seznama, v prevodu odpade;
 *   »486|F«               črka v risbi (»točka: -2 | H«), ki je kratica slovenske besede; več črk loči » ¦ «.
 */
export function sestavi(src, prevodTxt) {
  const { vrstice, seg, crke } = segmenti(src);
  const napake = [];
  const brezStevnika = new Set();
  const prevod = new Map();
  let zadnja = null;
  for (const l of prevodTxt.replace(/\r\n/g, "\n").split("\n")) {
    const m = /^(\d+)(!?)\|(.*)$/.exec(l);
    if (m) {
      zadnja = +m[1];
      if (prevod.has(zadnja)) napake.push(`${zadnja}: vrstica je prevedena dvakrat`);
      prevod.set(zadnja, m[3]);
      if (m[2]) brezStevnika.add(zadnja);
    } else if (l.trim() && zadnja !== null) napake.push(`po vrstici ${zadnja}: vrstica brez številke »${l.slice(0, 60)}«`);
  }
  const out = vrstice.slice();
  for (const x of seg) {
    const nr = x.n + 1;
    const napaka = (s) => napake.push(`${nr}: ${s}`);
    let p = prevod.get(nr);
    if (p === undefined) {
      napaka("manjka prevod");
      continue;
    }
    prevod.delete(nr);
    if (x.tip === "surovo") {
      out[x.n] = p.replace(/^FORMULA ?/, "");
      if ((x.t.match(/[{}]/g) || []).length !== (out[x.n].match(/[{}]/g) || []).length && !/\{,\}/.test(x.t)) napaka("drugačno število zavitih oklepajev v formuli");
      continue;
    }
    if (x.tip === "polja") {
      if (x.simbol && p.startsWith(`(${x.simbol})`)) p = p.slice(x.simbol.length + 2);
      const deli = p.split("¦");
      if (deli.length !== x.polja.length) {
        napaka(`pričakovanih polj ${x.polja.length}, dobljenih ${deli.length}`);
        continue;
      }
      const d = x.deli.slice();
      x.polja.forEach((k, i) => {
        if (x.risba && SLOG_RISBE.test(x.deli[k].trim())) return; // slog (»puščica«, »zaprto«) je ključ, ne napis
        const v = vstavi(deli[i].trim(), x.deli[k], x.risba, napaka).replace(/(?<!\\)\|/g, "\\|");
        d[k] = `${/^\s/.test(x.deli[k]) ? " " : ""}${v}${/\s$/.test(x.deli[k]) ? " " : ""}`;
      });
      if (!x.risba) for (const k of [2, 4, 5]) if (d[k] && !x.polja.includes(k)) d[k] = formulaEn(d[k]);
      out[x.n] = `${x.pred || ""}${d.join("|")}`;
      continue;
    }
    if (x.tip === "risba") {
      const iz = (x.t.match(/\{[^{}]+\}/g) || []).sort().join();
      const pr = (p.match(/\{[^{}]+\}/g) || []).sort().join();
      if (iz !== pr && !/⟦/.test(p) && !/\$/.test(x.t)) napaka(`izrazi v {…} morajo ostati enaki: ${iz}`);
      out[x.n] = x.pred + vstavi(p, x.t, true, napaka);
      continue;
    }
    const zacetek = /^(\s*)(#{1,4} |[-*] |\d+\. |[?+\-~>=] |\| ?|> )?/.exec(x.t);
    const stevnik = /^\d+\. $/.test(zacetek[2] || "");
    let v = vstavi(p, x.t, false, napaka);
    if (brezStevnika.has(nr)) {
      if (!stevnik) napaka("oznaka »!« velja le za vrstico, ki se v izvirniku začne s števnikom (»4. raven«)");
    } else if (zacetek[2] && !v.trimStart().startsWith(zacetek[2].trim())) napaka(`vrstica se mora začeti z »${zacetek[2].trim()}«${stevnik ? ` (če je to vrstni števnik in ne seznam, piši »${nr}!|…«)` : ""}`);
    if (zacetek[1] && !v.startsWith(zacetek[1])) v = zacetek[1] + v.trimStart();
    if (/^\s*## Drugače: /.test(x.t) && !/^\s*## Drugače: /.test(v)) napaka("glava mora ostati »## Drugače: …« (prevedi samo del za dvopičjem)");
    if (/^\s*\|/.test(x.t) && (x.t.match(/(?<!\\)\|/g) || []).length !== (v.match(/(?<!\\)\|/g) || []).length) napaka("drugačno število celic tabele");
    for (const s of SKLADNJA) {
      const a = x.t.split(s).length, b = v.split(s).length;
      const beseda = s === "**Podatki:**" && x.t.trim().startsWith(`- ${s}`) && v.trim().startsWith("- **Data:**"); // alineja o podatkih, ne »Given:«
      if (a !== b && !beseda && (OBVEZNA.has(s) || a > b)) napaka(`oznaka ${s} mora ostati slovenska`);
    }
    if (/^= /.test(x.t.trim()) && x.t.split("|").length !== v.split("|").length) napaka("vrstica »= vrednost enota | toleranca« ima drugačno obliko");
    out[x.n] = v;
  }
  for (const [i, x] of crke) {
    const p = prevod.get(i + 1);
    if (p === undefined) continue;
    prevod.delete(i + 1);
    const nove = p.split("¦").map((c) => c.trim());
    if (nove.length !== x.polja.length || nove.some((c) => !NAPIS_CRKA.test(c))) {
      napake.push(`${i + 1}: napis v risbi mora biti ena velika črka (polj ${x.polja.length})`);
      continue;
    }
    const d = x.deli.slice();
    x.polja.forEach((k, j) => (d[k] = d[k].replace(/\p{Lu}/u, nove[j])));
    out[i] = `${x.pred}${d.join("|")}`;
  }
  for (const nr of prevod.keys()) napake.push(`${nr}: opozorilo: vrstica ni med besedili za prevod (prezrta)`);
  // Neprevedene vrstice zunaj risb: v formulah decimalna pika.
  const rabljene = new Set(seg.map((x) => x.n));
  let blok = null, i = 0, glava = vrstice[0] === "---" ? 1 : 0;
  for (; i < out.length; i++) {
    const t = vrstice[i].trim();
    if (glava) {
      if (i > 0 && t === "---") glava = 0;
      continue;
    }
    if (/^:::[ \t]*(risba|skica|simboli)/.test(t)) blok = "r";
    else if (t === ":::") blok = null;
    if (/^<<\s*RA[CČ]UN/.test(t)) blok = "x";
    if (blok === null && t.startsWith("|")) out[i] = out[i].replace(/(\|\s*)([IVX]{1,4})\.(?=\s)/g, "$1$2"); // »II.« (drugi) → »II«
    if (!rabljene.has(i)) {
      if (blok === null && /^[=~] /.test(t)) out[i] = out[i].replace(/(\d),(?=\d)/g, "$1.");
      else if (blok === null) out[i] = enotaVOklepaju(formulaVrstice(t.startsWith("|") || /^[+\-−]?[\s\d,]+$/.test(t) ? decimalnePike(out[i]) : out[i], mnogovrstica(vrstice, i)));
      else if (blok === "r" && /(?<!\\)\|/.test(t) && !/:/.test(t.split("|")[0])) out[i] = out[i].split(/(?<!\\)\|/).map((d, k) => (k === 2 || k > 3 ? formulaEn(d) : d)).join("|");
    } else if (blok === null && /^(?:= |~ [-−]?\d)/.test(t)) {
      const d = out[i].split("|");
      d[0] = d[0].replace(/(\d),(?=\d)/g, "$1.");
      if (/^= /.test(t) && d[1]) d[1] = d[1].replace(/(\d),(?=\d)/g, "$1.");
      out[i] = d.join("|");
    }
    if (blok === "x" && />>\s*$/.test(t)) blok = null;
  }
  let md = besedeVPrevodu(out.join("\n"));
  const dolocilo = `izvirnik: ${odtis(src)}`;
  md = vrstice[0] === "---" ? md.replace("---\n", `---\n${dolocilo}\n`) : `---\n${dolocilo}\n---\n${md}`;
  napake.push(...slovenskiOstanki(out, seg));
  return { md, napake };
}
// Vrstica samih števil (tabela, pisno računanje), ki je prevajalec ne dobi: 0,5 → 0.5. Seznam »1, 2« ali »1,2,3«, par »(1,2)« in
// formule ($…$) ostanejo.
const decimalnePike = (s) => s.split(/(\$[^$]*\$)/).map((d, k) => (k % 2 ? d : d.replace(/(?<![\d,([{])(\d+),(\d+)(?![\d,])/g, "$1.$2"))).join("");
// »… ≈ 63,86$ (v $\mathrm{MHz}$)«: vrstica je sicer brez besedila, zato je prevajalec ne dobi.
const enotaVOklepaju = (s) => s.replace(/\(v (?=\$)/g, "(in ");
// Je vrstica znotraj večvrstične $$ … $$?
function mnogovrstica(v, i) {
  let n = 0;
  for (let k = 0; k <= i; k++) n += (v[k].match(/(?<!\\)\$\$/g) || []).length * (k < i ? 1 : 0);
  return n % 2 === 1;
}
const formulaVrstice = (s, znotraj) => (znotraj ? formulaEn(s) : s.replace(MAT, formulaEn).replace(/^(\s*\$\$(?!.*\$\$).*)$/, (m) => formulaEn(m)));

const SL_BESEDE = /\b(?:ker|kjer|zato|torej|samo|lahko|vsak[aeo]?|število|enačb[aeio]|vrednost|naloga|rešitev|kolik[oa]|izračunaj|določi|kadar|vendar|pri|ali|tudi|nato)\b/i;
function slovenskiOstanki(out, seg) {
  const n = [];
  for (const x of seg) {
    const s = out[x.n].replace(/\*{1,2}(?:Podatki|Iščemo|Rešitev|Odgovor|Preveri|Preizkus|Točkovanje|Postopek|Formule|Pazi na|Hiter test|Hitri test|Hitro preveri|Kratko vprašanje|Hitro vprašanje):?\*{1,2}:?|\((?:\*)?(?:Odgovor|Rešitev|Namig):|^\s*## Drugače:|^\s*[a-zčšž]+\s*:/g, " ");
    const samo = x.tip === "polja" ? x.polja.map((k) => s.split(/(?<!\\)\|/)[k] || "").join(" ") : s;
    if (SL_BESEDE.test(samo) || /[čšž]/.test(samo.replace(/\p{Lu}[\p{L}]+/gu, " "))) n.push(`${x.n + 1}: opozorilo: slovenska beseda? »${samo.trim().slice(0, 90)}«`);
  }
  return n;
}

function vseDatoteke() {
  const out = [];
  for (const m of ["lessons", "gradiva", "formulas"]) {
    const d = path.join(KOREN, "content", m);
    for (const f of fs.readdirSync(d, { recursive: true })) if (f.endsWith(".md") && path.basename(f) !== "README.md") out.push(path.join(d, f));
  }
  return out.sort();
}
export function stanje() {
  const manjka = [], zastarelo = [];
  for (const f of vseDatoteke()) {
    const c = ciljPrevoda(f);
    if (!fs.existsSync(c)) manjka.push(path.relative(KOREN, f));
    else if (!fs.readFileSync(c, "utf8").slice(0, 400).includes(`izvirnik: ${odtis(fs.readFileSync(f, "utf8"))}`)) zastarelo.push(path.relative(KOREN, f));
  }
  return { manjka, zastarelo };
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const [, , ukaz, a, b, c] = process.argv;
  if (ukaz === "izloci") {
    const txt = izloci(fs.readFileSync(a, "utf8"));
    if (b) fs.writeFileSync(b, txt);
    else process.stdout.write(txt);
  } else if (ukaz === "sestavi") {
    const { md, napake } = sestavi(fs.readFileSync(a, "utf8"), fs.readFileSync(b, "utf8"));
    const hude = napake.filter((x) => !x.includes("opozorilo"));
    for (const x of napake) console.log(`${path.basename(b)}:${x}`);
    if (!hude.length) {
      const cilj = c || ciljPrevoda(a);
      fs.mkdirSync(path.dirname(cilj), { recursive: true });
      fs.writeFileSync(cilj, md);
      console.log(`${path.relative(KOREN, cilj)}: zapisano${napake.length ? `, opozoril ${napake.length}` : ""}`);
    } else process.exitCode = 1;
  } else if (ukaz === "stanje") {
    const s = stanje();
    console.log(`manjka ${s.manjka.length}, zastarelo ${s.zastarelo.length}`);
    for (const f of [...s.manjka, ...s.zastarelo].slice(0, 40)) console.log(` ${f}`);
  } else console.log("izloci <izvor.md> [izhod] | sestavi <izvor.md> <prevod.txt> [cilj] | stanje");
}
