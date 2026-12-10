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

const N = String.raw`(\d+(?:[.,]\d+)?)`;
const num = (s) => Number(String(s).replace(",", "."));
const stevila = (t) => (String(t).replace(/(\d)\s(?=\d{3}(?!\d))/g, "$1").match(/\d+(?:[.,]\d+)?/g) || []).length;
const rad = (d) => (d * Math.PI) / 180;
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
  if ((m = new RegExp(String.raw`katet\p{L}*[^.?]*?${N}\s*${DOLZINA}\s*in\s*${N}\s*\2`, "iu").exec(n)) && /hipotenuz/i.test(q) && stevila(n) === 2)
    return { v: Math.hypot(num(m[1]), num(m[3])), izraz: `sqrt((${num(m[1])})**2 + (${num(m[3])})**2)`, enota: m[2], ime: /^[cC]$|hipotenuz/, opis: "Pitagorov izrek" };
  if ((m = new RegExp(String.raw`hipotenuz\p{L}*[^.?]*?${N}\s*${DOLZINA}[^.?]*?katet\p{L}*[^.?]*?${N}\s*\2`, "iu").exec(n)) && /drug\p{L}* katet/i.test(q) && stevila(n) === 2 && num(m[1]) > num(m[3]))
    return { v: Math.sqrt(num(m[1]) ** 2 - num(m[3]) ** 2), izraz: `sqrt((${num(m[1])})**2 - (${num(m[3])})**2)`, enota: m[2], ime: /^[ab]$|katet/, opis: "Pitagorov izrek" };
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
  if (/ploščin/i.test(q) && Object.keys(s).length === 2 && Object.keys(k).length === 1) {
    const c = ["a", "b", "c"].find((u) => !s[u]);
    if (k[c] === undefined) return null;
    const [p, r] = Object.values(s).map((x) => x[0]);
    return { v: 0.5 * p * r * Math.sin(rad(k[c])), izraz: `(${p})*(${r})*sin(${k[c]}*pi/180)/2`, enota: `${en}^2`, ime: /^[SP]$|ploščin/, opis: "ploščina trikotnika" };
  }
  return null;
}
function ploscinaKot(n) {
  const m = new RegExp(String.raw`ploščin\p{L}* trikotnika s stranicama ${N}\s*${DOLZINA} in ${N}\s*\2,? ki oklepata kot ${N}\s*°`, "iu").exec(n);
  if (!m || stevila(n) !== 3) return null;
  return { v: 0.5 * num(m[1]) * num(m[3]) * Math.sin(rad(num(m[4]))), izraz: `(${num(m[1])})*(${num(m[3])})*sin(${num(m[4])}*pi/180)/2`, enota: `${m[2]}^2`, ime: /^[SP]$|ploščin/, opis: "ploščina trikotnika" };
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
  if ((m = new RegExp(String.raw`po\s+(\p{L}+)\s+za\s+${N}\s*%\s+(?:stane|je cena|znaša cena|je stal\p{L}*)[^.?]*?${N}\s*€`, "iu").exec(n)) && /prej|pred/i.test(q)) {
    const p = num(m[2]) / 100;
    const f = NIZJE.test(m[1]) ? 1 - p : VISJE.test(m[1]) ? 1 + p : null;
    if (!f) return null;
    return { v: num(m[3]) / f, izraz: `${num(m[3])}/(1 ${f < 1 ? "-" : "+"} ${num(m[2])}/100)`, enota: "€", opis: "osnovna cena" };
  }
  // DDV
  if ((m = new RegExp(String.raw`z\s+DDV\s*\(?${N}\s*%\)?\s*${N}\s*€`, "iu").exec(n)) && /brez\s+DDV/i.test(q))
    return { v: num(m[2]) / (1 + num(m[1]) / 100), izraz: `${num(m[2])}/(1 + ${num(m[1])}/100)`, enota: "€", opis: "cena brez DDV" };
  if ((m = new RegExp(String.raw`brez\s+DDV\s*${N}\s*€[^.?]*?DDV[^.?]*?${N}\s*%`, "iu").exec(n)) && /z\s+DDV/i.test(q))
    return { v: num(m[1]) * (1 + num(m[2]) / 100), izraz: `${num(m[1])}*(1 + ${num(m[2])}/100)`, enota: "€", opis: "cena z DDV" };
  // cena X €, se zniža/zviša za p %: koliko stane zdaj
  if ((m = new RegExp(String.raw`stane\s+${N}\s*€[^?]*?se\s+(\p{L}+)\s+za\s+${N}\s*%`, "iu").exec(n)) && /koliko\s+(?:stane|je)\s+(?:zdaj|po|nova)|nova\s+cena|kolikšna\s+je\s+(?:nova|cena)/iu.test(q)) {
    const p = num(m[3]) / 100;
    const f = NIZJE.test(m[2]) ? 1 - p : VISJE.test(m[2]) ? 1 + p : null;
    if (!f) return null;
    return { v: num(m[1]) * f, izraz: `${num(m[1])}*(1 ${f < 1 ? "-" : "+"} ${num(m[3])}/100)`, enota: "€", opis: "nova cena" };
  }
  // najprej za p %, nato za q %: za koliko odstotkov se je spremenila
  if ((m = new RegExp(String.raw`najprej\s+(\p{L}+)\s+za\s+${N}\s*%,?\s+nato\s+(?:pa\s+)?(\p{L}+)\s+za\s+${N}\s*%`, "iu").exec(n)) && /za koliko odstot/i.test(q) && !/točk/i.test(q)) {
    const s1 = NIZJE.test(m[1]) ? -1 : VISJE.test(m[1]) ? 1 : 0, s2 = NIZJE.test(m[3]) ? -1 : VISJE.test(m[3]) ? 1 : 0;
    if (!s1 || !s2) return null;
    const v = ((1 + (s1 * num(m[2])) / 100) * (1 + (s2 * num(m[4])) / 100) - 1) * 100;
    return { v, izraz: `((1 + ${s1 * num(m[2])}/100)*(1 + ${s2 * num(m[4])}/100) - 1)*100`, enota: "%", sprememba: true, opis: "skupna sprememba" };
  }
  // z a % (€) na b % (€): za koliko odstotkov (relativno)
  if ((m = new RegExp(String.raw`z\s+${N}\s*(%|€)\s+na\s+${N}\s*\2`, "iu").exec(n)) && /za koliko odstot/i.test(q) && !/točk/i.test(q) && num(m[1]) > 0) {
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
    if (!t || !/^koliko/i.test(q.trim())) return null;
    const enota = { uro: "ur", minuto: "min", dan: "dn", leto: "let", teden: "ted" }[m[2].toLowerCase()];
    if (!t[2].toLowerCase().startsWith(enota.slice(0, 2))) return null;
    const k = KRAT[m[3].toLowerCase()];
    return { v: num(m[1]) * k ** num(t[1]), izraz: `${num(m[1])}*${k}**${num(t[1])}`, enota: null, opis: "eksponentna rast" };
  }
  if ((m = new RegExp(String.raw`vložimo\s+${N}\s*€\s+(?:po|z|pri)\s+${N}\s*%\s+letni\s+obrestni\s+meri`, "iu").exec(n)) && stevila(n) === 3) {
    const leta = new RegExp(String.raw`(?:po|čez)\s+${N}\s+let`, "iu").exec(n);
    if (!leta) return null;
    const K = num(m[1]), p = num(m[2]), L = num(leta[1]);
    const navadno = /navadn\p{L}* obrest/iu.test(n), obrestno = /letnim obrestovanjem|obrestn\p{L}* obrest|letno obrestovanje/iu.test(n);
    if (navadno === obrestno) return null;
    const konec = navadno ? K * (1 + (p * L) / 100) : K * (1 + p / 100) ** L;
    const izraz = navadno ? `${K}*(1 + ${p}*${L}/100)` : `${K}*(1 + ${p}/100)**${L}`;
    if (/obresti/i.test(q) && !/glavnic|denarja|vsota|znesek|imel/i.test(q)) return { v: konec - K, izraz: `${izraz} - ${K}`, enota: "€", opis: "obresti" };
    if (/koliko\s+(?:denarja|bo|bomo|imamo|bo imel)|kolikšn\p{L}*\s+(?:bo\s+)?(?:znesek|vsota|glavnica)/iu.test(q)) return { v: konec, izraz, enota: "€", opis: "končna vrednost" };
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
  const v = (re) => re.test(q) || re.test(n);
  const nn = x.length, sred = x.reduce((a, b) => a + b, 0) / nn;
  const ss = x.reduce((a, b) => a + (b - sred) ** 2, 0);
  if (v(/medián|median/i)) {
    const u = [...x].sort((a, b) => a - b);
    const med = nn % 2 ? u[(nn - 1) / 2] : (u[nn / 2 - 1] + u[nn / 2]) / 2;
    return { v: med, izraz: `(${u[Math.floor((nn - 1) / 2)]} + ${u[Math.floor(nn / 2)]})/2`, enota: null, ime: /median/i, opis: "mediana" };
  }
  if (v(/standardn\p{L}* odklon/iu)) {
    const vz = /vzorčn/i.test(n), po = /populacijsk/i.test(n);
    const pop = Math.sqrt(ss / nn), smp = nn > 1 ? Math.sqrt(ss / (nn - 1)) : NaN;
    return { v: vz ? smp : pop, alt: vz || po ? [] : [smp], izraz: `sqrt(${ss}/${vz ? nn - 1 : nn})`, enota: null, ime: /odklon|σ|^s$/i, opis: "standardni odklon" };
  }
  if (v(/varianc/i)) {
    const vz = /vzorčn/i.test(n), po = /populacijsk/i.test(n);
    return { v: vz ? ss / (nn - 1) : ss / nn, alt: vz || po ? [] : [ss / (nn - 1)], izraz: `${ss}/${vz ? nn - 1 : nn}`, enota: null, ime: /varianc|σ\^?2|σ²/i, opis: "varianca" };
  }
  if (v(/povprečj|povprečn|aritmetičn\p{L}* sredin/iu))
    return { v: sred, izraz: `(${x.join(" + ")})/${nn}`, enota: null, ime: /povpreč|sredin|x̄/i, opis: "povprečje" };
  if (v(/razpon|variacijsk\p{L}* razmik/iu))
    return { v: Math.max(...x) - Math.min(...x), izraz: `${Math.max(...x)} - ${Math.min(...x)}`, enota: null, ime: /razpon/i, opis: "razpon" };
  if (v(/modus/i)) {
    const c = new Map();
    for (const u of x) c.set(u, (c.get(u) || 0) + 1);
    const mx = Math.max(...c.values());
    const mod = [...c].filter(([, k]) => k === mx).map(([u]) => u);
    if (mod.length !== 1 || mx === 1) return null;
    return { v: mod[0], izraz: String(mod[0]), enota: null, ime: /modus/i, opis: "modus" };
  }
  return null;
}

// --- povprečna hitrost -----------------------------------------------------------------------------------------
function hitrost(n) {
  if (!/povprečn\p{L}* hitrost/iu.test(vprasanje(n)) || stevila(n) !== 2) return null;
  const v = [...n.matchAll(new RegExp(String.raw`${N}\s*km\/h`, "g"))].map((x) => num(x[1]));
  if (v.length !== 2) return null;
  if (/nazaj|vrne|polovic\p{L}* poti|isto pot/iu.test(n) && !/polovic\p{L}* časa/iu.test(n))
    return { v: (2 * v[0] * v[1]) / (v[0] + v[1]), izraz: `2*${v[0]}*${v[1]}/(${v[0]} + ${v[1]})`, enota: "km/h", opis: "povprečna hitrost (enaki poti)" };
  if (/polovic\p{L}* časa/iu.test(n) && !/polovic\p{L}* poti/iu.test(n))
    return { v: (v[0] + v[1]) / 2, izraz: `(${v[0]} + ${v[1]})/2`, enota: "km/h", opis: "povprečna hitrost (enaka časa)" };
  return null;
}

/** Odgovor besedilne naloge: { v, izraz (SymPy), enota, alt?, sprememba?, ime?, opis } ali null. */
export function resiBesedilo(naloga) {
  const n = String(naloga || "").replace(/\s+/g, " ").replace(/[−–]/g, "-").trim();
  if (!n || n.length > 400 || /\$|\\/.test(n)) return null;
  // več vprašanj: brez sodbe
  if ((n.match(/\?/g) || []).length > 1 || (n.match(/(?<!\p{L})(?:izračunaj|določi|koliko|kolikšn\p{L}*)(?!\p{L})/giu) || []).length > 1) return null;
  for (const f of [ploscinaKot, trikotnik, odstotki, rast, statistika, hitrost]) {
    const r = f(n);
    if (r && Number.isFinite(r.v)) return r;
  }
  return null;
}

// --- sodba koraka ----------------------------------------------------------------------------------------------

export const resevalciBesedilOn = () => process.env.EVKLID_RESEVALCI_BESEDIL === "1";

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
const DELNA = /(?<!\p{L})(?:vsot\p{L}*|razlik\p{L}*|vmesn\p{L}*(?! kot)|prv\p{L}*|drug\p{L}*|del|dela|delu|polovic\p{L}*|kvadrat\p{L}*|kateremu|katera|katero|obresti|odstot\p{L}*|faktor\p{L}*|koeficient\p{L}*|osnov\p{L}*|višin\p{L}*|polmer\p{L}*|stranic\p{L}* [abc])(?!\p{L})/iu;
function tutorDopusca(t, r) {
  const s = String(t || "").trim();
  if (!s) return true;
  // $…$ le posamezna črka (»izračunaj $c$«, »po $t$ urah«)
  if ([...s.matchAll(/\$([^$]*)\$/g)].some((m) => !/^\s*\\?[a-zA-Zαβγ]+\s*$/.test(m[1]) || m[1].trim().length > 6)) return false;
  const brez = s.replace(/\$[^$]*\$/g, " x ");
  if (/[\d=<>+*/^√\\%€]/.test(brez)) return false;
  // vprašanje po količini: le po vprašani (»Kolikšna je povprečna hitrost?«)
  if (/(?<!\p{L})(?:koliko|kolikšn\p{L}*)(?!\p{L})/iu.test(brez) && !(r.ime && r.ime.test(brez)) && !new RegExp(r.opis.split(" ")[0], "i").test(brez)) return false;
  return !DELNA.test(brez.replace(/kateri obrazec|kateri izrek|katero formulo|kateri formuli|katero pravilo/giu, " ").replace(new RegExp(r.opis, "giu"), " "));
}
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
  let ime = deli.length > 1 ? deli[0].replace(/^(?:torej|zato|skupaj|rezultat|odgovor)\s+/iu, "").trim() : "";
  let s = null, k = 0, odstotek = false, smer = 0;
  const konec = deli.at(-1);
  if (r.sprememba) {
    // »zmanjšal se je za 25 %«, »-4 %«, »za 4 % nižja«
    const m = /(?:za\s+)?([-+]?\d+(?:[.,]\d+)?)\s*%/.exec(zadnji);
    if (!m || (zadnji.match(/\d+(?:[.,]\d+)?\s*%/g) || []).length !== 1 || /=/.test(zadnji) && !/=\s*[-+]?\d+(?:[.,]\d+)?\s*%\s*\.?$/.test(zadnji)) return null;
    s = num(m[1]);
    k = (m[1].split(/[.,]/)[1] || "").length;
    smer = SMER_DOL.test(zadnji) ? -1 : SMER_GOR.test(zadnji) ? 1 : 0;
    if (smer && /^[-+]/.test(m[1])) return null;
    if (smer) s = smer * Math.abs(s);
    odstotek = true;
    ime = ime || (smer ? "sprememba" : "");
  } else {
    const rc = racun(konec);
    if (!rc || rc.vrednosti.length !== 1 || /[a-zA-Z]{3,}/.test(konec.replace(/sqrt|sin|cos|π|pi|cm|mm|dm|km|€|eur\p{L}*/giu, ""))) return null;
    s = rc.vrednosti[0];
    odstotek = /%/.test(konec);
    const dec = /(\d+)[.,](\d+)(?!.*\d)/.exec(konec);
    k = rc.gol && dec ? dec[2].length : rc.gol ? 0 : -1;
    if (odstotek) s *= 100;
    // enote: preračun v enoto naloge; druga dimenzija je drug (vmesni) rezultat
    if (r.enota && r.enota !== "%") {
      const re = enota(r.enota.replace("^2", "²").replace("^3", "³"));
      if (rc.u) {
        if (!re || rc.u[0] !== re[0]) return null;
        s = (s * rc.u[1]) / re[1];
      }
    } else if (rc.u || (odstotek && r.enota !== "%")) return null;
    if (r.enota === "%" && !odstotek) return null;
  }
  if (!Number.isFinite(s)) return null;
  // ali je to rezultat naloge? ime količine, vsa števila naloge v koraku ali (le za potrditev) prava enota
  const stNaloge = (naloga.replace(/(\d)\s(?=\d{3}(?!\d))/g, "$1").match(/\d+(?:[.,]\d+)?/g) || []).map(num);
  // »1,03« in »0,15« nosita odstotek naloge (3 %, 15 %)
  const stKoraka = new Set((t.replace(/(\d)\s(?=\d{3}(?!\d))/g, "$1").match(/\d+(?:[.,]\d+)?/g) || []).map(num)
    .flatMap((x) => (x > 0 && x < 2 && !Number.isInteger(x) ? [x, Number(((x >= 1 ? x - 1 : x) * 100).toFixed(6))] : [x])));
  const imeOk = !!ime && !!r.ime && r.ime.test(ime) || (r.sprememba && smer !== 0);
  const vsaStevila = stNaloge.length > 0 && stNaloge.every((x) => stKoraka.has(x));
  const enotaOk = !!r.enota && r.enota !== "%" && /[a-zA-Z€]/.test(konec.replace(/sqrt|sin|cos|π|pi/g, ""));
  if (!imeOk && !vsaStevila && !enotaOk) return null;
  const v = r.v;
  const d = Math.abs(s - v);
  const tolK = k >= 1 ? 1.01 * 10 ** -k : 1e-9 * Math.max(1, Math.abs(v));
  const celo = Math.abs(v - Math.round(v)) < 1e-9;
  const enako = k >= 1 ? d <= tolK : k === 0 ? (celo ? d < 1e-9 : false) : d <= 1e-9 * Math.max(1, Math.abs(v));
  const alt = (r.alt || []).some((a) => Math.abs(s - a) <= Math.max(tolK, 1e-9) || (k === 0 && Math.abs(s - a) <= 0.5));
  // celo število pri necelem rezultatu: zaokrožitev (»7,5« → »8«) ni napaka, drugo je
  const zaokrozeno = k === 0 && !celo && (Math.abs(d) < 0.5 || s === Math.round(v));
  const razlicno = !alt && !zaokrozeno && d > Math.max(tolK, 0.01 * Math.abs(v)) && !(r.sprememba && !smer && Math.abs(Math.abs(s) - Math.abs(v)) <= Math.max(tolK, 0.01 * Math.abs(v)));
  if (!(enako && (imeOk || vsaStevila || enotaOk)) && !(razlicno && (imeOk || vsaStevila))) return null;
  if (enako && r.sprememba && !smer && v !== 0) return null;
  // potrditev le, ko je vsak del končne verige račun z isto vrednostjo: »P = 4/3 π r^3 = 36π cm^2« ima pravo število po
  // napačnem obrazcu (prostornina), zato ga ne potrdimo
  if (enako && !r.sprememba) {
    const racuni = deli.slice(ime ? 1 : 0);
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
      note: `<${NOTE_TAG}>\nAn exact check computed the task's answer independently and compared it with the student's final result: ${finding}. Only the final result was checked, not every line before it.\n${RIGHT_RULES}\n</${NOTE_TAG}>` } };
  }
  const finding = `the student's result »${r.sprememba ? zadnji : konec}« is not the answer of the task: ${r.opis} is ${pravilno}`;
  return { verdict: { wrong: true, finding, fact: null, how: "numeric", status: "napaka", vir: "sympy", izvor: "besedilo",
    note: `<${NOTE_TAG}>\nAn exact check computed the task's answer independently and found an error in the student's last message: ${finding}.\n${WRONG_RULES}\n</${NOTE_TAG}>` } };
}
