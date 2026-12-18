// Rešljivci besedilnih nalog, ki jih jedro (server/preverjanje/jedro/) nima: odstotki in DDV, obresti in rast,
// statistika (povprečje, mediana, modus, razpon, varianca, standardni odklon), povprečna hitrost, pravokotni trikotnik
// (Pitagora), sinusni in kosinusni izrek, ploščina trikotnika iz dveh stranic in kota. Dogovor z nitjo jedra 10. 12. 2026:
// lasten modul za lastnim stikalom, dvojna kontrola s SymPy (ob nestrinjanju brez sodbe), brez sprememb v jedru.
// Branje naloge je zaprto: vsako število v nalogi mora imeti vlogo v vzorcu, sicer brez sodbe.
// j 10. 12. 2026: »Mislil sem 100% preverljivih korakov odgovorov«.

import { casCheck } from "../cas.js";
import { NOTE_TAG } from "../live-check.js";
import { WRONG_RULES, RIGHT_RULES } from "../sodba-koraka.js";
import { texToText } from "../../public/scan/solvecore.js";
import { racun, enota } from "./racuni-koraka.js";
import { TUTOR_NEVTRALNE } from "./sodba-oblika.js";

const N = String.raw`(\d+(?:[.,]\d+)?)`;
const num = (s) => Number(String(s).replace(",", "."));
const stevila = (t) => (String(t).replace(/(\d)\s(?=\d{3}(?!\d))/g, "$1").match(/\d+(?:[.,]\d+)?/g) || []).length;
const rad = (d) => (d * Math.PI) / 180;
// vprašanje mora biti v celoti eno od znanih (»Koliko meri višina na hipotenuzo?« ni vprašanje po hipotenuzi)
const Q = (re, q) => re.test(String(q).trim());

const DOLZINA = String.raw`(mm|cm|dm|m|km)`;

// vprašanje naloge: zadnja poved z vprašajem ali z »Izračunaj/Določi …«
function vprasanje(n) {
  const povedi = n.split(/(?<=[.?!])\s+/);
  return povedi.filter((p) => /\?$|^(?:izračunaj|določi|koliko|kolikšn|za koliko)/iu.test(p.trim())).at(-1) || "";
}

// --- trikotnik -------------------------------------------------------------------------------------------------
function trikotnik(n) {
  const q = vprasanje(n);
  let m;
  // Pitagora: kateti → hipotenuza; hipotenuza in kateta → druga kateta
  if ((m = new RegExp(String.raw`katet\p{L}*[^.?]*?${N}\s*${DOLZINA}\s*in\s*${N}\s*\2`, "iu").exec(n)) && Q(/^(?:koliko meri|kolikšna je|izračunaj)\s+(?:dolžin\p{L}*\s+)?(?:\p{L}+\s+)?hipotenuz\p{L}*\s*[.?]?$/iu, q) && !/višin|projekcij|razlik|daljš|krajš|za koliko/iu.test(q) && stevila(n) === 2)
    return { v: Math.hypot(num(m[1]), num(m[3])), izraz: `sqrt((${num(m[1])})**2 + (${num(m[3])})**2)`, enota: m[2], ime: /^[cC]$|^hipotenuz\p{L}*$/iu, opis: "Pitagorov izrek" };
  if ((m = new RegExp(String.raw`hipotenuz\p{L}*[^.?]*?${N}\s*${DOLZINA}[^.?]*?katet\p{L}*[^.?]*?${N}\s*\2`, "iu").exec(n)) && Q(/^(?:koliko meri|kolikšna je|izračunaj)\s+(?:dolžin\p{L}*\s+)?drug\p{L}*\s+katet\p{L}*\s*[.?]?$/iu, q) && stevila(n) === 2 && num(m[1]) > num(m[3]))
    return { v: Math.sqrt(num(m[1]) ** 2 - num(m[3]) ** 2), izraz: `sqrt((${num(m[1])})**2 - (${num(m[3])})**2)`, enota: m[2], ime: /^[ab]$|^(?:druga\s+)?katet\p{L}*$/iu, opis: "Pitagorov izrek" };
  // splošni trikotnik: a = 7 cm, b = 5 cm in γ = 60°
  if (!/trikotnik/i.test(n) || /pravokotn|enakokrak|enakostranič|včrtan|očrtan|višin|težišč|obseg/i.test(n)) return null;
  const s = {}, k = {};
  for (const x of n.matchAll(new RegExp(String.raw`(?<!\p{L})([abc])\s*=\s*${N}\s*${DOLZINA}`, "gu"))) s[x[1]] = [num(x[2]), x[3]];
  for (const x of n.matchAll(new RegExp(String.raw`([αβγ])\s*=\s*${N}\s*°`, "gu"))) k[{ α: "a", β: "b", γ: "c" }[x[1]]] = num(x[2]);
  const enote = new Set(Object.values(s).map((x) => x[1]));
  if (enote.size !== 1 || stevila(n) !== Object.keys(s).length + Object.keys(k).length || Object.values(k).some((u) => u <= 0 || u >= 180)) return null;
  const en = [...enote][0];
  if ((m = /^izračunaj\s+(?:stranico\s+)?([abc])\.?$/iu.exec(q.trim()))) {
    const c = m[1];
    if (s[c]) return null;
    const [p, r] = ["a", "b", "c"].filter((u) => u !== c);
    if (s[p] && s[r] && k[c] !== undefined && Object.keys(s).length === 2 && Object.keys(k).length === 1) {
      const v = Math.sqrt(s[p][0] ** 2 + s[r][0] ** 2 - 2 * s[p][0] * s[r][0] * Math.cos(rad(k[c])));
      return { v, izraz: `sqrt((${s[p][0]})**2 + (${s[r][0]})**2 - 2*(${s[p][0]})*(${s[r][0]})*cos(${k[c]}*pi/180))`, enota: en, ime: new RegExp(`^${c}$`), opis: "kosinusni izrek" };
    }
    // sinusni izrek: znana stranica in nasproti ležeči kot ter kot nasproti iskane stranice (ali dva kota)
    const znana = Object.keys(s);
    if (znana.length === 1 && Object.keys(k).length === 2) {
      const z = znana[0];
      const kz = k[z] ?? 180 - Object.values(k).reduce((a, b) => a + b, 0);
      const kc = k[c] ?? 180 - Object.values(k).reduce((a, b) => a + b, 0);
      if (kz <= 0 || kc <= 0 || Object.values(k).reduce((a, b) => a + b, 0) >= 180) return null;
      const v = (s[z][0] * Math.sin(rad(kc))) / Math.sin(rad(kz));
      return { v, izraz: `(${s[z][0]})*sin(${kc}*pi/180)/sin(${kz}*pi/180)`, enota: en, ime: new RegExp(`^${c}$`), opis: "sinusni izrek" };
    }
    return null;
  }
  if (Q(/^izračunaj\s+(?:njegovo\s+)?ploščino(?:\s+trikotnika)?\.?$/iu, q) && Object.keys(s).length === 2 && Object.keys(k).length === 1) {
    const c = ["a", "b", "c"].find((u) => !s[u]);
    if (k[c] === undefined) return null;
    const [p, r] = Object.values(s).map((x) => x[0]);
    return { v: 0.5 * p * r * Math.sin(rad(k[c])), izraz: `(${p})*(${r})*sin(${k[c]}*pi/180)/2`, enota: `${en}^2`, ime: /^[SP]$|^ploščin\p{L}*$/iu, opis: "ploščina trikotnika" };
  }
  return null;
}
function ploscinaKot(n) {
  const m = new RegExp(String.raw`^izračunaj ploščino trikotnika s stranicama ${N}\s*${DOLZINA} in ${N}\s*\2,? ki oklepata kot ${N}\s*°`, "iu").exec(n);
  if (!m || stevila(n) !== 3) return null;
  return { v: 0.5 * num(m[1]) * num(m[3]) * Math.sin(rad(num(m[4]))), izraz: `(${num(m[1])})*(${num(m[3])})*sin(${num(m[4])}*pi/180)/2`, enota: `${m[2]}^2`, ime: /^[SP]$|^ploščin\p{L}*$/iu, opis: "ploščina trikotnika" };
}

// --- odstotki --------------------------------------------------------------------------------------------------
const NIZJE = /zniž|znižanj|pocen|zmanjš|padl|pade/i;
const VISJE = /zviš|zvišanj|podraž|poveč|narast|zraste/i;
function odstotki(n) {
  const q = vprasanje(n);
  let m;
  if ((m = new RegExp(String.raw`^(?:koliko je|izračunaj)\s+${N}\s*%\s+(?:od|števila)\s+${N}\s*(€)?\s*\??$`, "iu").exec(n.trim())))
    return { v: (num(m[1]) * num(m[2])) / 100, izraz: `${num(m[1])}*${num(m[2])}/100`, enota: m[3] || null, opis: "delež" };
  if (stevila(n) !== 2) return null;
  // po znižanju / podražitvi za p % stane Y; koliko prej
  if ((m = new RegExp(String.raw`po\s+(\p{L}+)\s+za\s+${N}\s*%\s+(?:stane|je cena|znaša cena|je stal\p{L}*)[^.?]*?${N}\s*€`, "iu").exec(n)) && Q(/^koliko\s+(?:je\s+)?(?:stal\p{L}*|stane\p{L}*|bil\p{L}*|bila\s+cena|je\s+bila\s+cena)\s+(?:\p{L}+\s+)?(?:prej|pred\s+\p{L}+)\s*\??$/iu, q)) {
    const p = num(m[2]) / 100;
    const f = NIZJE.test(m[1]) ? 1 - p : VISJE.test(m[1]) ? 1 + p : null;
    if (!f) return null;
    return { v: num(m[3]) / f, izraz: `${num(m[3])}/(1 ${f < 1 ? "-" : "+"} ${num(m[2])}/100)`, enota: "€", ime: /^(?:x|c|C|C0|c0|cena|prej|prvotna\s+cena|osnovna\s+cena|prej\s+(?:je\s+)?stal\p{L}*|stal\p{L}*\s+prej|je\s+prej\s+stal\p{L}*)$/iu, opis: "osnovna cena" };
  }
  // DDV
  if ((m = new RegExp(String.raw`z\s+DDV\s*\(?${N}\s*%\)?\s*${N}\s*€`, "iu").exec(n)) && Q(/^koliko\s+(?:stane|je\s+cena|znaša\s+cena)(?:\s+\p{L}+)?\s+brez\s+DDV\s*\??$/iu, q))
    return { v: num(m[2]) / (1 + num(m[1]) / 100), izraz: `${num(m[2])}/(1 + ${num(m[1])}/100)`, enota: "€", ime: /^(?:x|c|C|cena|cena\s+brez\s+DDV|brez\s+DDV)$/iu, opis: "cena brez DDV" };
  if ((m = new RegExp(String.raw`brez\s+DDV\s*${N}\s*€[^.?]*?DDV[^.?]*?${N}\s*%`, "iu").exec(n)) && Q(/^koliko\s+(?:stane|je\s+cena|znaša\s+cena)(?:\s+\p{L}+)?\s+z\s+DDV\s*\??$/iu, q))
    return { v: num(m[1]) * (1 + num(m[2]) / 100), izraz: `${num(m[1])}*(1 + ${num(m[2])}/100)`, enota: "€", ime: /^(?:x|c|C|cena|cena\s+z\s+DDV|z\s+DDV)$/iu, opis: "cena z DDV" };
  // cena X €, se zniža/zviša za p %: koliko stane zdaj
  if ((m = new RegExp(String.raw`stane\s+${N}\s*€[^?]*?se\s+(\p{L}+)\s+za\s+${N}\s*%`, "iu").exec(n)) && Q(/^(?:koliko\s+stane\s+(?:\p{L}+\s+)?(?:zdaj|sedaj|po\s+\p{L}+)|kolikšna\s+je\s+nova\s+cena)\s*\??$/iu, q)) {
    const p = num(m[3]) / 100;
    const f = NIZJE.test(m[2]) ? 1 - p : VISJE.test(m[2]) ? 1 + p : null;
    if (!f) return null;
    return { v: num(m[1]) * f, izraz: `${num(m[1])}*(1 ${f < 1 ? "-" : "+"} ${num(m[3])}/100)`, enota: "€", ime: /^(?:x|c|C|C1|c1|cena|nova\s+cena|zdaj|zdaj\s+stane)$/iu, opis: "nova cena",
      // pri 50 % sta popust in nova cena enaka: »36 · 50 % = 18 €« je lahko popust
      nePotrdi: Math.abs(num(m[1]) * f - (num(m[1]) * num(m[3])) / 100) < 1e-9 };
  }
  // najprej za p %, nato za q %: za koliko odstotkov se je spremenila
  if ((m = new RegExp(String.raw`najprej\s+(\p{L}+)\s+za\s+${N}\s*%,?\s+nato\s+(?:pa\s+)?(\p{L}+)\s+za\s+${N}\s*%`, "iu").exec(n)) && Q(/^za\s+koliko\s+odstotkov\s+se\s+je\s+(?:\p{L}+\s+)?(?:spremenil\p{L}*|zvišal\p{L}*|znižal\p{L}*|zmanjšal\p{L}*|povečal\p{L}*|podražil\p{L}*|pocenil\p{L}*)(?:\s+\p{L}+)?\s*\??$/iu, q)) {
    const s1 = NIZJE.test(m[1]) ? -1 : VISJE.test(m[1]) ? 1 : 0, s2 = NIZJE.test(m[3]) ? -1 : VISJE.test(m[3]) ? 1 : 0;
    if (!s1 || !s2) return null;
    const v = ((1 + (s1 * num(m[2])) / 100) * (1 + (s2 * num(m[4])) / 100) - 1) * 100;
    return { v, izraz: `((1 + ${s1 * num(m[2])}/100)*(1 + ${s2 * num(m[4])}/100) - 1)*100`, enota: "%", sprememba: true, opis: "skupna sprememba" };
  }
  // z a % (€) na b % (€): za koliko odstotkov (relativno)
  if ((m = new RegExp(String.raw`z\s+${N}\s*(%|€)\s+na\s+${N}\s*\2`, "iu").exec(n)) && Q(/^za\s+koliko\s+odstotkov\s+se\s+je\s+(?:\p{L}+\s+)?(?:spremenil\p{L}*|zvišal\p{L}*|znižal\p{L}*|zmanjšal\p{L}*|povečal\p{L}*|podražil\p{L}*|pocenil\p{L}*)(?:\s+\p{L}+)?\s*\??$/iu, q) && num(m[1]) > 0) {
    const v = ((num(m[3]) - num(m[1])) / num(m[1])) * 100;
    return { v, izraz: `(${num(m[3])} - ${num(m[1])})/${num(m[1])}*100`, enota: "%", sprememba: true, opis: "relativna sprememba" };
  }
  return null;
}

// --- rast in obresti -------------------------------------------------------------------------------------------
const KRAT = { podvoji: 2, potroji: 3, početveri: 4, prepolovi: 0.5 };
function rast(n) {
  const q = vprasanje(n);
  let m;
  if ((m = new RegExp(String.raw`začetku\s+(?:je|imamo)\s+${N}\s+\p{L}+[^.?]*?vsak\p{L}*\s+(uro|minuto|dan|leto|teden)\s+se\s+(?:njihovo\s+)?(?:število\s+)?(podvoji|potroji|početveri|prepolovi)`, "iu").exec(n)) && stevila(n) === 2) {
    const t = new RegExp(String.raw`po\s+${N}\s+(urah|minutah|dneh|letih|tednih)`, "iu").exec(q);
    if (!t || !Q(/^koliko\s+(?:jih\s+je|\p{L}+\s+(?:je|bo))\s+po\s+\d+\s+\p{L}+\s*\??$/iu, q)) return null;
    const enota = { uro: "ur", minuto: "min", dan: "dn", leto: "let", teden: "ted" }[m[2].toLowerCase()];
    if (!t[2].toLowerCase().startsWith(enota.slice(0, 2))) return null;
    const k = KRAT[m[3].toLowerCase()];
    return { v: num(m[1]) * k ** num(t[1]), izraz: `${num(m[1])}*${k}**${num(t[1])}`, enota: null, ime: /^(?:N|N\s*\(\s*\d+\s*\)|N_?\{?\d+\}?|x|število)$/u, opis: "eksponentna rast" };
  }
  if ((m = new RegExp(String.raw`vložimo\s+${N}\s*€\s+(?:po|z|pri)\s+${N}\s*%\s+letni\s+obrestni\s+meri`, "iu").exec(n)) && stevila(n) === 3) {
    const leta = new RegExp(String.raw`(?:po|čez)\s+${N}\s+let`, "iu").exec(n);
    if (!leta) return null;
    const K = num(m[1]), p = num(m[2]), L = num(leta[1]);
    const navadno = /navadn\p{L}* obrest/iu.test(n), obrestno = /letnim obrestovanjem|obrestn\p{L}* obrest|letno obrestovanje/iu.test(n);
    if (navadno === obrestno) return null;
    const konec = navadno ? K * (1 + (p * L) / 100) : K * (1 + p / 100) ** L;
    const izraz = navadno ? `${K}*(1 + ${p}*${L}/100)` : `${K}*(1 + ${p}/100)**${L}`;
    if (Q(/^koliko\s+obresti\s+(?:dobimo|bomo\s+dobili|dobi|prejmemo|dobite|bo\s+dobil\p{L}*)\s+(?:v|po)\s+\d+\s+letih\s*\??$/iu, q)) return { v: konec - K, izraz: `${izraz} - ${K}`, enota: "€", ime: /^(?:o|O|obresti)$/u, opis: "obresti" };
    if (Q(/^(?:koliko\s+(?:denarja\s+)?(?:bomo|bo|boste|bi)\s+(?:imeli|imel|imela)(?:\s+na\s+banki)?|kolikšn\p{L}*\s+(?:bo\s+)?(?:znesek|vsota|glavnica))\s+(?:čez|po)\s+\d+\s+letih\s*\??$/iu, q)) return { v: konec, izraz, enota: "€", ime: /^(?:Kn|K_?\{?[1-9]\d*\}?|G_?\{?[1-9]\d*\}?|x|znesek|vsota)$/u, opis: "končna vrednost" };
  }
  return null;
}

// --- statistika ------------------------------------------------------------------------------------------------
function statistika(n) {
  const m = /:\s*((?:-?\d+(?:,\d+)?(?:,\s+|;\s*))+-?\d+(?:,\d+)?)\.?(?:\s|$)/u.exec(n);
  if (!m) return null;
  const toks = m[1].split(/,\s+|;\s*/);
  if (toks.length < 2 || toks.some((u) => !/^-?\d+(?:,\d+)?$/.test(u))) return null;
  // decimalna vejica in vejica med podatki skupaj (»2,5, 3«): brez sodbe
  if (toks.some((u) => /,/.test(u)) && !/;/.test(m[1])) return null;
  const x = toks.map(num);
  if (stevila(n.replace(m[1], "")) !== 0 && !/populacijsk|vzorčn/i.test(n)) {
    if (stevila(n.replace(m[1], "")) !== 0) return null;
  }
  const q = vprasanje(n) || n;
  // ena sama količina (»Izračunaj povprečje in mediano« je dvoje)
  const kolicine = [/medián|median/i, /standardn\p{L}* odklon/iu, /varianc/i, /povprečj|povprečn|aritmetičn\p{L}* sredin/iu, /razpon|variacijsk\p{L}* razmik/iu, /modus/i].filter((re) => re.test(n)).length;
  if (kolicine !== 1) return null;
  const v = (re) => re.test(q) || re.test(n);
  const nn = x.length, sred = x.reduce((a, b) => a + b, 0) / nn;
  const ss = x.reduce((a, b) => a + (b - sred) ** 2, 0);
  if (v(/medián|median/i)) {
    const u = [...x].sort((a, b) => a - b);
    const med = nn % 2 ? u[(nn - 1) / 2] : (u[nn / 2 - 1] + u[nn / 2]) / 2;
    return { v: med, podatki: x, izraz: `(${u[Math.floor((nn - 1) / 2)]} + ${u[Math.floor(nn / 2)]})/2`, enota: null, ime: /^(?:mediana|me|Me|m)$/iu, opis: "mediana" };
  }
  if (v(/standardn\p{L}* odklon/iu)) {
    const vz = /vzorčn/i.test(n), po = /populacijsk/i.test(n);
    const pop = Math.sqrt(ss / nn), smp = nn > 1 ? Math.sqrt(ss / (nn - 1)) : NaN;
    return { v: vz ? smp : pop, alt: vz || po ? [] : [smp], izraz: `sqrt(${ss}/${vz ? nn - 1 : nn})`, enota: null, ime: /^(?:standardni\s+odklon|odklon|σ)$/iu, opis: "standardni odklon" };
  }
  if (v(/varianc/i)) {
    const vz = /vzorčn/i.test(n), po = /populacijsk/i.test(n);
    return { v: vz ? ss / (nn - 1) : ss / nn, alt: vz || po ? [] : [ss / (nn - 1)], izraz: `${ss}/${vz ? nn - 1 : nn}`, enota: null, ime: /^(?:varianca|σ\s*\^?\s*2|σ²|s\s*\^?\s*2|s²)$/iu, opis: "varianca" };
  }
  if (v(/povprečj|povprečn|aritmetičn\p{L}* sredin/iu))
    return { v: sred, podatki: x, izraz: `(${x.join(" + ")})/${nn}`, enota: null, ime: /^(?:povprečje|povprečna\s+ocena|aritmetična\s+sredina|x̄|μ|\\bar\{?x\}?|xs|x_?s)$/iu, opis: "povprečje" };
  if (v(/razpon|variacijsk\p{L}* razmik/iu))
    return { v: Math.max(...x) - Math.min(...x), izraz: `${Math.max(...x)} - ${Math.min(...x)}`, enota: null, ime: /^(?:razpon|R)$/iu, opis: "razpon" };
  if (v(/modus/i)) {
    const c = new Map();
    for (const u of x) c.set(u, (c.get(u) || 0) + 1);
    const mx = Math.max(...c.values());
    const mod = [...c].filter(([, k]) => k === mx).map(([u]) => u);
    if (mod.length !== 1 || mx === 1) return null;
    return { v: mod[0], izraz: String(mod[0]), enota: null, ime: /^(?:modus|Mo)$/iu, opis: "modus" };
  }
  return null;
}

// --- povprečna hitrost -----------------------------------------------------------------------------------------
function hitrost(n) {
  // vprašanje po celi poti (»na poti nazaj«, »za pot tja« je ena od hitrosti; 33. pregled)
  if (!Q(/^kolikšna\s+je\s+(?:njegova\s+|njena\s+)?povprečn\p{L}*\s+hitrost(?:\s+(?:na\s+celotni\s+poti|na\s+celi\s+poti|za\s+celotno\s+pot|za\s+celo\s+pot|vožnje|celotne\s+vožnje))?\s*\??$/iu, vprasanje(n)) || stevila(n) !== 2) return null;
  if (/daljš|krajš|krat|drug\p{L}*\s+pot|ovinek|obvoz|postan|počiva|ustavi/iu.test(n)) return null;
  const v = [...n.matchAll(new RegExp(String.raw`${N}\s*km\/h`, "g"))].map((x) => num(x[1]));
  if (v.length !== 2) return null;
  if (/nazaj|vrne|polovic\p{L}* poti|isto pot/iu.test(n) && !/polovic\p{L}* časa/iu.test(n))
    return { v: (2 * v[0] * v[1]) / (v[0] + v[1]), izraz: `2*${v[0]}*${v[1]}/(${v[0]} + ${v[1]})`, enota: "km/h", ime: /^(?:v|v_?s|v_?p|vpov|povprečna\s+hitrost|hitrost)$/iu, opis: "povprečna hitrost (enaki poti)" };
  if (/polovic\p{L}* časa/iu.test(n) && !/polovic\p{L}* poti/iu.test(n))
    return { v: (v[0] + v[1]) / 2, izraz: `(${v[0]} + ${v[1]})/2`, enota: "km/h", ime: /^(?:v|v_?s|v_?p|vpov|povprečna\s+hitrost|hitrost)$/iu, opis: "povprečna hitrost (enaka časa)" };
  return null;
}

// Zaprt besednjak naloge po vrsti (33. pregled): beseda zunaj seznama lahko spremeni nalogo (»pozitivnih ocen«, »brez
// najslabše«, »četrtina odmre«, »nova hipotenuza«, »po dvakrat daljši poti«), zato brez sodbe.
const SKUPNE = String.raw`je|so|sta|in|v|z|s|za|na|po|pri|koliko|kolikšn\p{L}*|izračunaj|določi|cm|mm|dm|km|eur\p{L}*`;
const BESEDNJAK = {
  trikotnik: String.raw`katet\p{L}*|pravokotn\p{L}*|trikotnik\p{L}*|merita|meri|merijo|hipotenuz\p{L}*|dolžin\p{L}*|drug[ao]|stranic\p{L}*|ploščin\p{L}*|njegov\p{L}*|ki|oklepata|kot|dan\p{L}*|dolg\p{L}*`,
  rast: String.raw`začetku|imamo|bakterij\p{L}*|celic\p{L}*|vsak\p{L}*|uro|minuto|dan|leto|teden|se|njihovo|število|podvoji|potroji|početveri|prepolovi|jih|bo|urah|minutah|dneh|letih|tednih|vložimo|letni|obrestni|meri|navadn\p{L}*|obrest\p{L}*|letnim|obrestovanjem|letno|obrestovanje|dobimo|bomo|dobili|dobi|prejmemo|dobite|dobil\p{L}*|let|denarja|boste|bi|imeli|imel|imela|bank\p{L}*|obrestovanj\p{L}*|varčevaln\p{L}*|račun|znesek|vsota|glavnica|čez`,
  statistika: String.raw`podatk\p{L}*|ocen\p{L}*|števil\p{L}*|meritev|meritve|vrednost\p{L}*|aritmetičn\p{L}*|sredin\p{L}*|povprečj\p{L}*|povprečn\p{L}*|median\p{L}*|modus|razpon|variacijsk\p{L}*|razmik|varianc\p{L}*|standardn\p{L}*|odklon|vzorčn\p{L}*|populacijsk\p{L}*|dani|dan\p{L}*|učenc\p{L}*|dijak\p{L}*|razred\p{L}*|test\p{L}*|dosegli|dobili|točk\p{L}*|temperatur\p{L}*|izmerili|izmerjen\p{L}*|rezultat\p{L}*|bile|bili|naslednj\p{L}*`,
  hitrost: String.raw`pot|poti|do|šole|prevoziš|prevozi|prevozimo|prevozil\p{L}*|vozi|vozimo|vozil\p{L}*|pelje|hitrostjo|nazaj|isto|povprečn\p{L}*|hitrost\p{L}*|avto|kolesar|iz|kraja|kraj|pa|se|vrne|polovic\p{L}*|časa|celotn\p{L}*|cel[oei]|vožnj\p{L}*|tja`,
};
const DRUZINA = { "Pitagorov izrek": "trikotnik", "kosinusni izrek": "trikotnik", "sinusni izrek": "trikotnik", "ploščina trikotnika": "trikotnik",
  "eksponentna rast": "rast", "končna vrednost": "rast", obresti: "rast", mediana: "statistika", "standardni odklon": "statistika",
  varianca: "statistika", povprečje: "statistika", razpon: "statistika", modus: "statistika",
  "povprečna hitrost (enaki poti)": "hitrost", "povprečna hitrost (enaka časa)": "hitrost" };
// odstotki: predmeti so poljubni, zato seznam besed, ki dodajo spremembo (druga znižanja, ponovitve)
const DODATNO = /(?<!\p{L})(?:več|manj|dražj\p{L}*|cenejš\p{L}*|spet|zopet|znova|razlik\p{L}*|drug\p{L}*|dodatn\p{L}*|še|ponovno|vnovič|potem|zatem|kasneje|pozneje|vsak\p{L}*|krat|dvakrat|trikrat|povrh|letno|mesečn\p{L}*|brez(?!\s+DDV)|vključ\p{L}*|prišteje\p{L}*|odšteje\p{L}*|skupaj|vse|vseh|vsi|razlik\p{L}*|prihran\p{L}*|popust\p{L}*|plača\p{L}*|kupi\p{L}*|kupil\p{L}*|dva|dve|tri|štiri|kosov|kos)(?!\p{L})/iu;
const KOLICINA = /(?<!\p{L})(?:\p{L}*najst\p{L}*|\p{L}*deset\p{L}*|\p{L}*sto|trij\p{L}*|trem\p{L}*|dvem[aiu]?|ob[aei]|obeh|obema|en\p{L}{0,2}|eden|dv[aeo]|dveh|tri|treh|štir\p{L}*|pet\p{L}*|šest\p{L}*|sedem\p{L}*|sedm\p{L}*|osem\p{L}*|osm\p{L}*|devet\p{L}*|deset\p{L}*|dvajset\p{L}*|sto|tisoč\p{L}*|pol|polovic\p{L}*|četrt\p{L}*|tretjin\p{L}*|ducat\p{L}*|paket\p{L}*|škatl\p{L}*|zavoj\p{L}*|komad\p{L}*|vreč\p{L}*|steklenic\p{L}*|kilogram\p{L}*|gram\p{L}*|dekagram\p{L}*|liter\p{L}*|litr\p{L}*|meter\p{L}*|metr\p{L}*|kg|dag|g|l|m|par|para|ur[aoe]?|uro)(?!\p{L})/iu;
function besednjakOk(n, r) {
  if (/^(?:skupna sprememba|relativna sprememba|delež|osnovna cena|cena brez DDV|cena z DDV|nova cena)$/.test(r.opis))
    // količina z besedo ali enoto (»pol kilograma«, »paket petih zvezkov«) in tretje število: brez sodbe (41. pregled)
    return !DODATNO.test(n) && !KOLICINA.test(n) && (n.match(/\d+(?:[.,]\d+)?/g) || []).length <= 2 &&
      (r.opis === "skupna sprememba" || !/(?<!\p{L})(?:nato|najprej)(?!\p{L})/iu.test(n));
  const d = DRUZINA[r.opis];
  if (!d) return false;
  const re = new RegExp(`^(?:${SKUPNE}|${BESEDNJAK[d]})$`, "iu");
  if (!(n.match(/\p{L}{2,}/gu) || []).every((w) => re.test(w))) return false;
  // rast: ena sama sprememba (»podvoji«), brez drugih (»prepolovi« po prvem letu)
  return d !== "rast" || (n.match(/podvoj|potroj|početver|prepolov|obrestn\p{L}* mer/giu) || []).length <= 1;
}

/** Odgovor besedilne naloge: { v, izraz (SymPy), enota, alt?, sprememba?, ime?, opis } ali null. */
export function resiBesedilo(naloga) {
  const n = String(naloga || "").replace(/\s+/g, " ").replace(/[−–]/g, "-").trim();
  if (!n || n.length > 400 || /\$|\\/.test(n)) return null;
  // tisočice (»1.200 €«, »1 200 €«) bralniki preberejo narobe: brez sodbe (34. pregled)
  if (/\d[.\s]\d{3}(?!\d)/.test(n)) return null;
  // več vprašanj: brez sodbe
  if ((n.match(/\?/g) || []).length > 1 || (n.match(/(?<!\p{L})(?:izračunaj|določi|koliko|kolikšn\p{L}*)(?!\p{L})/giu) || []).length > 1) return null;
  for (const f of [ploscinaKot, trikotnik, odstotki, rast, statistika, hitrost]) {
    const r = f(n);
    if (r && Number.isFinite(r.v)) return besednjakOk(n, r) ? r : null;
  }
  return null;
}

// --- sodba koraka ----------------------------------------------------------------------------------------------

export const resevalciBesedilOn = () => process.env.EVKLID_RESEVALCI_BESEDIL !== "0";

const SUP = { "⁰": "0", "¹": "1", "²": "2", "³": "3", "⁴": "4", "⁵": "5", "⁶": "6", "⁷": "7", "⁸": "8", "⁹": "9" };
function navaden(text) {
  const raw = String(text || "");
  if (/\\(?:sqrt|[dt]?frac)(?!\s*[{[])/.test(raw) || [...raw.matchAll(/\\([a-zA-Z]+)/g)].some((m) => !/^(?:[dt]?frac|sqrt|cdot|pi|left|right|sin|cos)$/.test(m[1]))) return "";
  return raw
    .replace(/\$\$([\s\S]+?)\$\$|\$([^$\n]+?)\$/g, (_, a, b) => ` ${texToText(a ?? b)} `)
    .replace(/(?<=[\w)])[⁰¹²³⁴⁵⁶⁷⁸⁹]+/g, (m) => `^${[...m].map((c) => SUP[c]).join("")}`)
    .replace(/[   ]/g, " ")
    .replace(/[−–]/g, "-");
}
const DVOM = /(?<!\p{L})(?:ni|ne|nisem|narobe|napačn\p{L}*|napak\p{L}*|zmot\p{L}*|ampak|vendar|toda|če|ali|bi|morda|mogoče|recimo|denimo|predpostav\p{L}*|knjig\p{L}*|piše|pravi|učitelj\p{L}*|sošol\p{L}*|približno|okrog|vmesn\p{L}*|najprej)(?!\p{L})|≠|!=|\?/iu;
// inštruktorjevo vprašanje: namig o metodi ali splošno vprašanje (»Kako izračunaš aritmetično sredino?«, »Uporabi sinusni
// izrek.«). Brez sodbe, ko vprašanje vsebuje števila ali izraze (»Koliko je 15 % od $102$?«), sprašuje po drugi količini
// (»Kolikšna je razlika?«) ali po delu (»vsota«, »prvo leto«).
const DELNA = /(?<!\p{L})(?:vsot\p{L}*|razlik\p{L}*|vmesn\p{L}*(?! kot)|prv\p{L}*|drug\p{L}*|del|dela|delu|polovic\p{L}*|kvadrat\p{L}*|kateremu|katera|katero|obresti|odstot\p{L}*|faktor\p{L}*|koeficient\p{L}*|osnov\p{L}*|višin\p{L}*|polmer\p{L}*|stranic\p{L}* [abc]|popust\p{L}*|ddv|davek|davk\p{L}*|kolikokrat|najprej\s+(?:izračunaj|določi|poišči|preračunaj)|čim|pomnož\p{L}*|množ\p{L}*|deli\p{L}*|delit\p{L}*|znižanj\p{L}*|podražit\p{L}*|zvišanj\p{L}*|sprememb\p{L}*|faktor|eksponent\p{L}*|potenc\p{L}*|(?:zapiši|izpiši|naštej)\s+(?:vse\s+)?(?:podatk\p{L}*|znan\p{L}*|dan\p{L}*)|kaj\s+(?:poznaš|poznamo|veš|vemo|je\s+(?:dano|znano))|podatk\p{L}*\s+(?:zapiši|izpiši)|če|bi|vzemi|namesto|brez|izpust\p{L}*|predpostav\p{L}*|denimo|recimo|kaj\s+pa)(?!\p{L})/iu;
// zaprt besednjak inštruktorjevega vprašanja: nevtralne besede, metoda in ime vprašane količine; opisno spremenjena naloga
// (»Naj bo hitrost nazaj dvakrat večja«, »Odstranimo najslabšo oceno«) ni ujeta z besedami (41. pregled)
const TUTOR_METODA = /^(?:uporabi|uporabiš|obrazec|obrazca|formul[aoi]|izrek|izreka|pravil[oa]|kateri|katero|katerega|sinusn\p{L}*|kosinusn\p{L}*|pitagor\p{L}*|vstavi|vstaviš|podatke|zaokroži|decimalk\p{L}*|natančno|na|dve|eno|mesti|mesta|kolikšn\p{L}*|meri|hipotenuz\p{L}*|katet\p{L}*|ploščin\p{L}*|trikotnik\p{L}*|sredin\p{L}*|aritmetičn\p{L}*|povprečj\p{L}*|povprečn\p{L}*|median\p{L}*|modus|razpon|odklon|standardn\p{L}*|varianc\p{L}*|hitrost\p{L}*|cen[aoe]|končn\p{L}*|vrednost|stranic\p{L}*|narediš|naredi|najprej|s|z|podatki|podatkov|uredi|urediš|uredimo|ko|poznaš|poznamo|vmesni|kot|kota|stranici|za|iz|po|pri|v|od|x)$/iu;
function tutorDopusca(t, r) {
  const s = String(t || "").trim();
  if (!s) return true;
  if (!(s.replace(/\$[^$]*\$/g, " x ").match(/\p{L}+/gu) || []).every((w) => TUTOR_NEVTRALNE.has(w.toLowerCase()) || TUTOR_METODA.test(w) || (r.ime && r.ime.test(w)))) return false;
  // $…$ le posamezna črka (»izračunaj $c$«, »po $t$ urah«), in to vprašana količina (»Izračunaj $r$« ni; 34. pregled)
  if ([...s.matchAll(/\$([^$]*)\$/g)].some((m) => !/^\s*\\?[a-zA-Zαβγ]+\s*$/.test(m[1]) || m[1].trim().length > 6 || !(r.ime && r.ime.test(m[1].trim())))) return false;
  const brez = s.replace(/\$[^$]*\$/g, " x ");
  if (/[\d=<>+*/^√\\%€]/.test(brez)) return false;
  // vprašanje po količini: le po vprašani (»Kolikšna je povprečna hitrost?«)
  if (/(?<!\p{L})(?:koliko|kolikšn\p{L}*)(?!\p{L})/iu.test(brez) && !(r.ime && r.ime.test(brez)) && !new RegExp(r.opis.split(" ")[0], "i").test(brez)) return false;
  return !DELNA.test(brez.replace(/kateri obrazec|kateri izrek|katero formulo|kateri formuli|katero pravilo/giu, " ").replace(new RegExp(r.opis, "giu"), " "));
}
// znak metode v vmesnem računu verige
const PODPIS = {
  "Pitagorov izrek": /√|sqrt|\^\s*2|²/, "kosinusni izrek": /cos/, "sinusni izrek": /sin/, "ploščina trikotnika": /sin/,
  "povprečna hitrost (enaki poti)": /^\s*2\s*[·*⋅]|\/\s*\(/, "povprečna hitrost (enaka časa)": /\/\s*2/,
  "osnovna cena": /\/|:/, "cena brez DDV": /\/|:/, "cena z DDV": /[·*⋅]/, "nova cena": /[·*⋅]|-/,
  "eksponentna rast": /\^|[·*⋅]/, "končna vrednost": /\^/, obresti: /\^|-/, povprečje: /\//, "standardni odklon": /√|sqrt/,
  varianca: /\//, razpon: /-/, delež: /[·*⋅]|\//,
};
const fmt = (v) => String(Number(v.toPrecision(6))).replace(".", ",");
const SMER_DOL = /(?<!\p{L})(?:zniž|zmanjš|pad|pocen)\p{L}*/iu, SMER_GOR = /(?<!\p{L})(?:zviš|poveč|podraž|narast|zrast)\p{L}*/iu;

/**
 * Sodba končnega rezultata besedilne naloge v koraku: { verdict } ali null.
 */
export async function besedilnaNaloga(text, { naloga = "", tutor = "", rok = Date.now() + 1500, cas = casCheck } = {}) {
  const r = resiBesedilo(naloga);
  if (!r || !tutorDopusca(tutor, r)) return null;
  const t = navaden(text);
  if (!t.trim() || t.length > 1000 || DVOM.test(t)) return null;
  const segs = t.split(/\n|;|,\s+(?=\D)|\.\s+(?=\p{L})/u).map((s) => s.trim()).filter(Boolean);
  const zadnji = segs.filter((s) => /\d/.test(s)).at(-1);
  if (!zadnji || segs.indexOf(zadnji) < segs.length - 1) return null;
  const deli = zadnji.replace(/[.!]+$/, "").split(/\s*(?:=|≈|≐)\s*|\s+je\s+/u).map((d) => d.trim()).filter(Boolean);
  // ime le, ko prvi del ni račun (»c = …«, »Mediana je …«); »(60 + 40)/2 = 48 km/h« nima imena
  let ime = deli.length > 1 && !/\d/.test(deli[0]) ? deli[0].replace(/^(?:torej|zato|skupaj|rezultat|odgovor)\s+/iu, "").trim() : "";
  let s = null, k = 0, odstotek = false, smer = 0;
  const konec = deli.at(-1);
  if (/^\s*\+|(?<![\d.,])0\d/.test(konec)) return null;
  if (r.sprememba) {
    // »zmanjšal se je za 25 %«, »-4 %«, »za 4 % nižja«
    const m = /(?:za\s+)?([-+]?\d+(?:[.,]\d+)?)\s*%/.exec(zadnji);
    if (!m || (zadnji.match(/\d+(?:[.,]\d+)?\s*%/g) || []).length !== 1 || /=/.test(zadnji) && !/=\s*[-+]?\d+(?:[.,]\d+)?\s*%\s*\.?$/.test(zadnji)) return null;
    s = num(m[1]);
    k = (m[1].split(/[.,]/)[1] || "").length;
    // »Po znižanju in zvišanju se je cena povečala za 4 %«: smer iz besed konteksta ne znamo ločiti (39. pregled)
    if (SMER_DOL.test(zadnji) && SMER_GOR.test(zadnji)) return null;
    smer = SMER_DOL.test(zadnji) ? -1 : SMER_GOR.test(zadnji) ? 1 : 0;
    if (smer && /^[-+]/.test(m[1])) return null;
    if (smer) s = smer * Math.abs(s);
    odstotek = true;
    // »z 20 % na 25 %«: odgovor v odstotnih točkah (»za 5 %«) je pogost in ga učbeniki ne ločijo dosledno (pregled jedra, PR #1502)
    const pp = /z\s+(\d+(?:[.,]\d+)?)\s*%\s+na\s+(\d+(?:[.,]\d+)?)\s*%/iu.exec(String(naloga));
    if (pp && Math.abs(Math.abs(s) - Math.abs(num(pp[2]) - num(pp[1]))) < 1e-9) return null;
    ime = ime || (smer ? "sprememba" : "");
  } else {
    const rc = racun(konec);
    if (!rc || rc.vrednosti.length !== 1 || /[a-zA-Z]{3,}/.test(konec.replace(/sqrt|sin|cos|π|pi|cm|mm|dm|km|€|eur\p{L}*/giu, ""))) return null;
    s = rc.vrednosti[0];
    odstotek = /%/.test(konec);
    const dec = /(\d+)[.,](\d+)(?!.*\d)/.exec(rc.s);
    k = rc.gol && dec ? dec[2].length : rc.gol ? 0 : -1;
    if (odstotek) s *= 100;
    // enote: preračun v enoto naloge; druga dimenzija je drug (vmesni) rezultat
    if (r.enota && r.enota !== "%") {
      const re = enota(r.enota.replace("^2", "²").replace("^3", "³"));
      if (rc.u) {
        // druga enota iste dimenzije (»7 m/s« za 24 km/h): zaokrožitev v drugi enoti ne znamo presoditi (34. pregled)
        if (!re || rc.u[0] !== re[0] || Math.abs(rc.u[1] - re[1]) > 1e-12 * Math.max(rc.u[1], re[1])) return null;
        s = (s * rc.u[1]) / re[1];
      }
    } else if (rc.u || (odstotek && r.enota !== "%")) return null;
    if (r.enota === "%" && !odstotek) return null;
  }
  if (!Number.isFinite(s)) return null;
  // prepisan podatek naloge (»p = 20 %«, »G = 1000 €«, »Cena se zviša za 10 %, nato …«) ali več imenovanih količin v koraku:
  // učenec piše podatke, ne odgovora (35. pregled)
  const podatki = (String(naloga).replace(/(\d)\s(?=\d{3}(?!\d))/g, "$1").match(/\d+(?:[.,]\d+)?/g) || []).map(num);
  const vrednostiKoraka = (t.match(/\d+(?:[.,]\d+)?/g) || []).map(num);
  if ((!/^(?:mediana|modus)$/.test(r.opis) && podatki.some((p) => Math.abs(p - Math.abs(s)) < 1e-9)) || (r.sprememba && vrednostiKoraka.length > 1 && vrednostiKoraka.every((u) => podatki.some((p) => Math.abs(p - u) < 1e-9)))) return null;
  if ((t.match(/(?<![<>≤≥=!])=(?!=)/g) || []).length > 1 && (t.match(/(?:^|[,;\n]\s*)[\p{L}][\p{L}\d_]*\s*=/gu) || []).length > 1) return null;
  // ali je to rezultat naloge? Napaka le, ko učenec imenuje vprašano količino (»c = 17 cm«); vmesni rezultat z vsemi
  // števili naloge (»c² = 3² + 4² = 25«, »50 · 22 % = 11 €«) ni končni odgovor (32. pregled). Potrditev še ob pravi enoti.
  const imeOk = (!!ime && !!r.ime && r.ime.test(ime.replace(/\s+/g, " ").trim())) || (r.sprememba && smer !== 0);
  const enotaOk = !!r.enota && r.enota !== "%" && /[a-zA-Z€]/.test(konec.replace(/sqrt|sin|cos|π|pi/g, ""));
  if (!imeOk && !enotaOk) return null;
  // ime, ki ni vprašana količina (»o = 10 cm«, »p = 10 cm« pri hipotenuzi): učenec trdi drugo količino, brez sodbe (pregled jedra)
  if (!imeOk && ime && !/^(?:(?:torej|zato|skupaj|rezultat|odgovor|dobim|dobimo|to|tako|in)\s*)*$/iu.test(ime.trim())) return null;
  const segStevil = segs.filter((u) => /\d/.test(u)).length;
  const v = r.v;
  const d = Math.abs(s - v);
  const tolK = k >= 1 ? 1.01 * 10 ** -k : 1e-9 * Math.max(1, Math.abs(v));
  // potrditev: pravilna zaokrožitev (»6,24« za 6,245; »6,3« ni), napaka: dlje od enote zadnjega mesta
  // polovica natanko (»1157,625« → »1157,62«) ni zanesljiva zaokrožitev: brez potrditve (34. pregled)
  const tolP = k >= 1 ? 0.5 * 10 ** -k * (1 - 1e-6) : tolK;
  const celo = Math.abs(v - Math.round(v)) < 1e-9;
  // potrditev le končne številke (»c = √(9 + 16) cm«, »(2 + 4 + 6 + 8)/4«, »80 · 0,85 €« niso; 38. pregled)
  const enako = (r.sprememba || k >= 0) && (k >= 1 ? d <= tolP : k === 0 ? (celo ? d < 1e-9 : false) : d <= 1e-9 * Math.max(1, Math.abs(v)));
  const alt = (r.alt || []).some((a) => Math.abs(s - a) <= Math.max(tolK, 1e-9) || (k === 0 && Math.abs(s - a) <= 0.5));
  // celo število pri necelem rezultatu: zaokrožitev (»7,5« → »8«) ni napaka, drugo je
  const zaokrozeno = k === 0 && !celo && (Math.abs(d) < 0.5 || s === Math.round(v));
  const razlicno = !alt && !zaokrozeno && d > Math.max(tolK, 0.01 * Math.abs(v)) && !(r.sprememba && !smer && Math.abs(Math.abs(s) - Math.abs(v)) <= Math.max(tolK, 0.01 * Math.abs(v)));
  // napaka le ob imenu, ki ni splošna neznanka (»x = 100 €« je lahko popust; 34. pregled)
  // zgodaj zaokrožena kotna funkcija (»24 · 0,17«, »cos 10° ≈ 0,98«): napake ne znamo omejiti (43. pregled)
  const imeNapaka = imeOk && !/^[xX]$/.test(ime.trim()) && !(/sin|cos|tan|tg/.test(`${r.izraz} ${t}`) && (/\d[.,]\d/.test(t) || d <= 0.05 * Math.abs(v)));
  if (!(enako && (imeOk || (enotaOk && r.enota)) && segStevil === 1) && !(razlicno && imeNapaka)) return null;
  // mediana: veriga le »(a + b)/2« ali sama vrednost (»(2 + 4 + 6)/3 = 4« je povprečje)
  if (enako && r.opis === "mediana" && deli.slice(ime ? 1 : 0, -1).some((dd) => !/^\(\s*-?\d+(?:[.,]\d+)?\s*\+\s*-?\d+(?:[.,]\d+)?\s*\)\s*\/\s*2$/.test(dd))) return null;
  // vmesni račun mora uporabiti prave podatke (33. pregled): mediana le srednja dva po velikosti (sodo število podatkov),
  // povprečje vsota vseh podatkov in njihovo število
  if (enako && r.podatki && deli.length > (ime ? 2 : 1)) {
    const st = (u) => (u.match(/-?\d+(?:[.,]\d+)?/g) || []).map(num);
    const enakSeznam = (a, b) => a.length === b.length && [...a].sort((x, y) => x - y).every((x, i) => Math.abs(x - [...b].sort((p, q) => p - q)[i]) < 1e-9);
    const u = [...r.podatki].sort((a, b) => a - b), nn = u.length;
    for (const dd of deli.slice(ime ? 1 : 0, -1)) {
      const z = st(dd);
      if (r.opis === "mediana" && (nn % 2 || !enakSeznam(z.slice(0, 2), [u[nn / 2 - 1], u[nn / 2]]))) return null;
      if (r.opis === "povprečje" && /\+/.test(dd) && !(enakSeznam(z.slice(0, -1), r.podatki) && z.at(-1) === nn)) return null;
      if (r.opis === "povprečje" && !/\+/.test(dd) && /\//.test(dd) && !(z.length === 2 && Math.abs(z[0] - r.podatki.reduce((a, b) => a + b, 0)) < 1e-9 && z[1] === nn)) return null;
    }
  }
  if (enako && r.sprememba && !smer && v !== 0) return null;
  if (enako && r.nePotrdi) return null;
  // potrditev le, ko je vsak del končne verige račun z isto vrednostjo: »P = 4/3 π r^3 = 36π cm^2« ima pravo število po
  // napačnem obrazcu (prostornina), zato ga ne potrdimo
  if (enako && !r.sprememba) {
    const racuni = deli.slice(deli.length > 1 && !/\d/.test(deli[0]) ? 1 : 0);
    // potrditev le gole končne vrednosti (ime, vrednost, enota), kot pri jedru (verigaOdgovora): napačen račun s pravim
    // številom (»c = 3² − 4 = 5 cm«, »v = 2·12 = 24 km/h«) ni potrjen; veriga sme dati le napako (pregled jedra, PR #1502)
    if (racuni.length > 1) return null;
    // račun v verigi mora imeti podpis metode (»c = 3 + 4 − 2 = 5 cm« ni Pitagorov izrek; 32. pregled)
    const podpis = PODPIS[r.opis];
    if (racuni.length > 1 && podpis && !racuni.slice(0, -1).every((dd) => podpis.test(dd))) return null;
    if (!racuni.every((dd) => {
      const q = racun(dd);
      if (!q) return false;
      // kotne funkcije: branje v stopinjah ali radianih (»sin 30«)
      return q.vrednosti.some((y) => {
        const x = q.u ? (y * q.u[1]) / (enota(String(r.enota || "").replace("^2", "²").replace("^3", "³"))?.[1] || q.u[1]) : y * (/%/.test(dd) ? 100 : 1);
        return Math.abs(x - v) <= Math.max(tolK, 0.006 * Math.abs(v));
      });
    })) return null;
  }
  // dvojna kontrola: SymPy izračuna isti izraz neodvisno; ob nestrinjanju brez sodbe
  const kont = await cas("value", [r.izraz, String(Number(v.toPrecision(12)))], { rok });
  if (kont?.ok !== true) return null;
  const pravilno = `${fmt(v)}${r.enota ? ` ${r.enota}` : ""}`;
  if (enako) {
    const finding = `the student's result »${konec}« is the answer of the task (${r.opis}: ${pravilno})`;
    return { verdict: { wrong: false, finding, fact: null, how: "numeric", status: "pravilno", vir: "sympy", izvor: "besedilo",
      note: `<${NOTE_TAG}>\nA numeric check (confirmed with computer algebra) computed the task's answer independently and compared it with the student's final result: ${finding}. Only the final result was checked, not every line before it.\n${RIGHT_RULES}\n</${NOTE_TAG}>` } };
  }
  const finding = `the student's result »${r.sprememba ? zadnji : konec}« is not the answer of the task: ${r.opis} is ${pravilno}`;
  return { verdict: { wrong: true, finding, fact: null, how: "numeric", status: "napaka", vir: "sympy", izvor: "besedilo",
    note: `<${NOTE_TAG}>\nA numeric check (confirmed with computer algebra) computed the task's answer independently and found an error in the student's last message: ${finding}.\n${WRONG_RULES}\n</${NOTE_TAG}>` } };
}
