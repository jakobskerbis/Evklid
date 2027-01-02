// Angleški zapis zunanjega vira (content/references/*.json) pod »Reference material« (AUDIT-456). Opis in ime področja sta v
// slovarju imen (imena.js). Naslov slovenskega ali hrvaškega dela ostane, kot je: pod tem imenom ga bralec najde. Pri angleških
// delih prevedemo samo slovenski pripis (»9. poglavje zapiskov«), pri založniku in avtorju pa znana slovenska imena.
import { imeEn } from "./imena.js";

const BESEDE = {
  "EU-OSHA: varnost in zdravje pri delu": "EU-OSHA: safety and health at work",
  "EFSA – Evropska agencija za varnost hrane": "EFSA – European Food Safety Authority",
  "Evropska agencija za okolje (EEA)": "European Environment Agency (EEA)",
  "ECB: razlage denarne politike in financ": "ECB: monetary policy and finance explained",
  "Skupna kmetijska politika EU": "The EU common agricultural policy",
  "Okoljsko pravo in upravljanje EU": "EU environmental law and governance",
  "PhET Interaktivne simulacije: fizika": "PhET Interactive Simulations: physics",
  Wikipedija: "Wikipedia",
  "Univerzitetna založba Univerze v Mariboru": "University of Maribor Press",
  "Založba Univerze v Ljubljani": "University of Ljubljana Press",
  "Založba UL FRI": "UL FRI Press",
  "Evropska agencija za okolje": "European Environment Agency",
  "Evropska centralna banka": "European Central Bank",
  "Evropska komisija": "European Commission",
  "Springer (odprti dostop)": "Springer (open access)",
  "O'Reilly (spletna različica)": "O'Reilly (online version)",
  "Zavod za gozdove Slovenije": "Slovenia Forest Service",
  "Geološki zavod Slovenije": "Geological Survey of Slovenia",
  "UL Fakulteta za strojništvo": "UL Faculty of Mechanical Engineering",
  "Uprava RS za zaščito in reševanje": "Administration of the Republic of Slovenia for Civil Protection and Disaster Relief",
  "Šolski center Ptuj, Biotehniška šola": "Ptuj School Centre, Biotechnical School",
  "Univerza v Helsinkih": "University of Helsinki",
  "več avtorjev": "several authors",
  "prost dostop": "free access",
  "javna domena": "public domain",
};
const PRIPISI = [
  [/(\d+)\. poglavje zapiskov\)$/, "chapter $1 of the notes)"],
  [/(\d+)\. poglavje\)$/, "chapter $1)"],
  [/(\d+)\. srečanje\)$/, "class $1)"],
  [/(\d+)\. in (\d+)\. predavanje\)$/, "lectures $1 and $2)"],
  [/(\d+)\. predavanje\)$/, "lecture $1)"],
  [/predavanje ([\d.]+)\)$/, "lecture $1)"],
  [/27\. in 29\. februar 2008(?= \()/, "27 and 29 February 2008"],
  [/(\d+)\. razdelek\)$/, "section $1)"],
  [/, poglavje (\d+):/, ", chapter $1:"],
  [/, razdelek ([\d.]+):/, ", section $1:"],
  [/razdelek ([\d.]+) o tipalu temperature\)$/, "section $1 on the temperature sensor)"],
  [/navodila za vajo\)$/, "lab guide)"],
  [/zapiski predmeta\)$/, "course notes)"],
  [/\(zapiski\)$/, "(notes)"],
  [/\(zbirka\)$/, "(collection)"],
  [/: priročniki$/, ": guides"],
];
const beseda = (s) => (typeof s === "string" && Object.hasOwn(BESEDE, s) ? BESEDE[s] : s);
const naslov = (s) => BESEDE[s] || PRIPISI.reduce((v, [re, en]) => v.replace(re, en), s);

const avtor = (s) =>
  s ? beseda(s).replace(/ in drugi$| idr\.(?=,|$)/, " et al.").replace("(ur.)", "(ed.)").replace(/([,;]) prevod (?=\p{Lu})/u, "$1 translated by ") : null;

/** Kopija vira za angleški prikaz; brez znanega prevoda polje ostane. */
export const virEn = (v) => ({
  ...v,
  title: v.lang === "sl" ? v.title : naslov(v.title),
  source: beseda(v.source),
  author: avtor(v.author),
  desc: imeEn(v.desc) ?? v.desc,
  license: beseda(v.license),
  theme: imeEn(v.theme) ?? v.theme,
});
