// Podobna naloga za vajo (funkcija 14 iz seznama 50, j 3. 12. 2026): k nalogi iz Evklidove pole v zvezku (predmet
// »naloga«, vnos »<pola>#<naloga>«) Evklid da novo podobno nalogo iz generatorjev Vadnice (generateTask), brez AI.
// Tema naloge je ista kot pri šibkih točkah (paperTopics: označene teme pole, sicer po besedah); pri nalogi z več deli
// velja tema, ki jo ima največ delov z generatorjem (ob izenačenju prva). Rešitev in odgovor gresta v predmet »vaja«,
// učenec ju odpre šele, ko nalogo reši (»Pokaži rešitev«).
import crypto from "node:crypto";
import { loadOurPaper } from "./izpiti/our-papers.js";
import { paperTopics } from "./napredek/weaknesses.js";
import { contentLanguage } from "../public/i18n/languages.js";
import { angleskaStevila } from "./practice/naloga-en.js";
import { generateTask, hasGenerator, optionsAreTex } from "./practice/index.js";
import { fmt } from "./practice/check.js";
import { getTopic, localTopic } from "./vsebina/curriculum.js";
import { partKey } from "../public/our-paper-key.js";

// isto kot NALOGA_VNOS v server/zvezek.js in public/zvezek/naloga.js
const NALOGA = /^([A-Za-z0-9-]{3,80})#((?:\d+-)?[A-Z]?\d{1,3})$/;
const kljucNaloge = (tk) => `${tk.pola ? `${tk.pola}-` : ""}${tk.section || ""}${tk.n}`;
export const TEMA = /^[A-Za-z0-9._/-]{3,120}$/;
// Težavnost Vadnice (1–3): srednja, za teme do 6. razreda OŠ lažja (NPZ 6: brez negativnih števil na obeh straneh).
export const ravenVaje = (tema) => (/-OS-[1-6]\//.test(tema) ? 1 : 2);
const MAX = 3000; // server/zvezek.js MAX_BESEDILA

// Tema naloge na strani ali null (pole ni, naloge ni, noben del nima teme z generatorjem).
export function temaNaloge(vnos) {
  const m = NALOGA.exec(String(vnos || ""));
  if (!m) return null;
  const paper = loadOurPaper(m[1]);
  const tk = paper?.tasks?.find((x) => kljucNaloge(x) === m[2]);
  if (!tk) return null;
  const teme = paperTopics(m[1], paper);
  const stej = new Map();
  for (const p of tk.parts || []) {
    const tema = teme.get(partKey(tk, p));
    if (tema && hasGenerator(tema)) stej.set(tema, (stej.get(tema) || 0) + 1);
  }
  let naj = null;
  for (const [tema, n] of stej) if (!naj || n > stej.get(naj)) naj = tema;
  return naj;
}

// Število kot v Vadnici (fmt: na predpisane decimalke z zaokroževanjem navzgor pri polovici, sicer vse decimalke), za
// KaTeX: decimalna vejica {,}, minus -. Zelo majhno število v zapisu z e ni za učenca: null.
function stevilo(v, decimals) {
  if (!Number.isFinite(v)) return null;
  const s = fmt(v, Number.isInteger(decimals) && decimals >= 0 ? decimals : null);
  return /e/i.test(s) ? null : s.replace(",", "{,}").replace("−", "-");
}
// Enota za število: potenci kot znaka (m^2 → m²), stopinje brez presledka (30°).
const enota = (u) => {
  const e = String(u).replace(/\^2/g, "²").replace(/\^3/g, "³");
  return e === "°" ? e : ` ${e}`;
};
// Pravi odgovor v zapisu za KaTeX ($…$); null pri vrstah, ki jih pove le rešitev (premica, številska premica …).
export function besediloOdgovora(task) {
  const a = task.answer || {};
  if (a.type === "number") {
    const s = stevilo(a.value, a.decimals);
    return s === null ? null : `$${s}$${a.unit ? enota(a.unit) : ""}`;
  }
  if (a.type === "fraction" && Number.isInteger(a.num) && Number.isInteger(a.den) && a.den) return a.den === 1 ? `$${a.num}$` : `$\\dfrac{${a.num}}{${a.den}}$`;
  if (a.type === "coefficients" && Array.isArray(a.values)) {
    const v = a.values.map((x) => stevilo(x, null));
    return v.every((x) => x !== null) ? `$${v.join(";\\ ")}$` : null;
  }
  if (a.type === "choice" && Array.isArray(a.options) && a.options[a.index] !== undefined) return `${String.fromCharCode(65 + a.index)}) ${moznost(task, a.options[a.index])}`;
  return null;
}
const moznost = (task, o) => (optionsAreTex(task) ? `$${o}$` : String(o));

// Nova naloga teme: { tema, ime, besedilo, resitev, odgovor } ali null (tema brez generatorja).
export function podobnaNaloga(tema, { jezik = "sl", seme = crypto.randomInt(2 ** 31) } = {}) {
  if (!TEMA.test(String(tema || "")) || !hasGenerator(tema)) return null;
  // naloga s sliko (figure) ne gre v zvezek brez slike: drugo seme, največ 5 poskusov
  let task = null;
  for (let i = 0; i < 5 && (!task || task.figure); i++) task = generateTask(tema, ravenVaje(tema), (seme + i * 7919) % 2 ** 31, contentLanguage(jezik) === "en" ? "en-GB" : "sl");
  if (!task || task.figure) return null;
  const izbire = task.answer.type === "choice" ? task.answer.options.map((o, i) => `${String.fromCharCode(65 + i)}) ${moznost(task, o)}`) : [];
  const besedilo = [task.text, ...izbire].join("\n").slice(0, MAX).trim();
  const resitev = [].concat(task.solution || []).filter(Boolean).join("\n").slice(0, MAX).trim();
  if (!besedilo || !resitev) return null;
  const t = getTopic(tema);
  const ime = String(localTopic(t, jezik)?.name || t?.name || tema).replace(/[\u0000-\u001f\u007f]/g, " ").slice(0, 120);
  const odgovor = task.textLang === "en" && besediloOdgovora(task) ? angleskaStevila(besediloOdgovora(task)) : besediloOdgovora(task);
  // odgovor v eni vrstici do 300 znakov (cistPredmet), sicer ga pove le rešitev
  return { tema, ime, besedilo, resitev, ...(odgovor && odgovor.length <= 300 && !odgovor.includes("\n") ? { odgovor } : {}) };
}
