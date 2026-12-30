// Angleška e-pošta, potisna obvestila in preproste strani strežnika (j, 30. 12. 2026). Predloge (server/accounts/email.js,
// weekly.js, goal-reminder.js, potrdilo.js, server/placila/*) ostanejo slovenske; tik pred pošiljanjem se prevedejo zadeva,
// navadno besedilo po vrsticah in besedilni deli HTML. Slovar: server/prevodi/en/posta.json (zapis kot sporocila.json).
// Besedila potrditev pri nakupu ostanejo slovenska: to je shranjeno besedilo (ADR-000134).
// Novo pismo: dodaj vrstice v slovar; test/jezik/posta-en.test.js pove, kaj manjka.
import fs from "node:fs";
import { contentLanguage } from "../../public/i18n/languages.js";
import { imeEn } from "./imena.js";
import { jezikTeka, poSlovarju, prevediSporocilo, razcleniSlovar, vrednostEn, zneski } from "./sporocila.js";

let SLOVAR = null;
const slovar = () => (SLOVAR ||= razcleniSlovar(JSON.parse(fs.readFileSync(new URL("./en/posta.json", import.meta.url), "utf8"))));

const mn = (ena, vec) => (_, n) => `${n} ${Number(n) === 1 ? ena : vec}`;
const CILJI = { "Test v šoli": "School test", Tekmovanje: "Competition", Izpit: "Exam", "Sprotno učenje": "Ongoing learning" };
// Števila z besedo (slovenska dvojina in množina) v sestavljenih stavkih poročila.
const KOLICINE = [
  [/(\d+) (?:dan|dneva|dnevi|dni) vaje(?!\p{L})/gu, mn("day of practice", "days of practice")],
  [/(\d+) (?:dan|dneva|dnevi|dni) zapored(?!\p{L})/gu, mn("day in a row", "days in a row")],
  [/še (\d+) (?:dan|dneva|dnevi|dni)(?!\p{L})/gu, mn("day to go", "days to go")],
  [/(\d+) nov\p{L} osvojen\p{L}+ tem\p{L}?(?!\p{L})/gu, mn("new topic mastered", "new topics mastered")],
  [/(\d+) novih osvojenih tem(?!\p{L})/gu, mn("new topic mastered", "new topics mastered")],
  [/(\d+) nov(?:a|i|e|ih) tem\p{L}?(?!\p{L})/gu, mn("new topic", "new topics")],
  [/(\d+) (?:tema čaka|temi čakata|teme čakajo|tem čaka)(?!\p{L})/gu, mn("topic is waiting", "topics are waiting")],
  [/(\d+) (?:naloga|nalogi|naloge|nalog)(?!\p{L})/gu, mn("task", "tasks")],
  [/(\d+) (?:rešena|rešeni|rešene|rešenih)(?!\p{L})/gu, (_, n) => `${n} solved`],
  [/^(?:naloga|nalogi|naloge|nalog), /u, "tasks, "],
  [/^(?:vprašanje|vprašanji|vprašanja|vprašanj) inštruktorju$/u, "questions to the tutor"],
  [/danes je dan cilja/g, "today is the day"],
  [/(?<!\p{L})(?:Test v šoli|Tekmovanje|Izpit|Sprotno učenje)(?=:? )/gu, (c) => CILJI[c]],
  [/ – (?=today|\d+ days? to go)/g, ": "],
  [/^(\d+) od (\d+)$/, "$1 of $2"],
  [/(\d) %/g, "$1%"],
];
const kolicine = (s) => KOLICINE.reduce((t, [re, v]) => t.replace(re, v), s);
const velika = (s) => s.charAt(0).toUpperCase() + s.slice(1);
const mala = (s) => s.charAt(0).toLowerCase() + s.slice(1);

// Vrednost v vzorcu: znano besedilo, ime (tudi z malo začetnico), našteta imena, sicer števila in datumi.
function vrednost(x) {
  const s = String(x);
  const znano = poSlovarju(slovar(), s, vrednost) ?? imeEn(s);
  if (znano) return znano;
  const ime = /^\p{Ll}/u.test(s) ? imeEn(velika(s)) : null;
  if (ime) return mala(ime);
  const nasteto = nastej(s);
  if (nasteto) return nasteto;
  const sporocilo = prevediSporocilo(s);
  return sporocilo === s ? vrednostEn(kolicine(s)) : sporocilo;
}
// »Ulomki, Potence« → »Fractions, Powers«: samo, kadar je znano vsako ime (imena tem imajo lahko tudi vejico).
function nastej(s) {
  for (const locilo of [", ", " in "]) {
    if (!s.includes(locilo)) continue;
    const deli = s.split(locilo).map((d) => slovar().natancno.get(d) ?? imeEn(d));
    if (deli.every(Boolean)) return deli.join(locilo === ", " ? ", " : " and ");
  }
  return null;
}

function predmet(t) {
  const [, ime, teme] = /^([^:]{2,60}): (.+)$/su.exec(t) || [];
  const en = ime && imeEn(ime);
  return en ? `${en}: ${vrednost(teme)}` : null;
}

/** Angleško besedilo ene vrstice ali enega dela HTML; neznano ostane. */
export function prevediVrstico(s) {
  const t = s.trim();
  if (!/\p{L}|\d/u.test(t)) return s;
  // »1. korak« (navadno besedilo) in »Matematika: Ulomki, Potence«: predpona posebej.
  const [, stevilka, korak] = /^(\d{1,2}\. )(\p{Lu}.*)$/su.exec(t) || [];
  if (stevilka) return s.replace(t, () => stevilka + prevediVrstico(korak));
  const p = poSlovarju(slovar(), t, vrednost) ?? predmet(t) ?? zneski(vrednost(t));
  return p === t ? s : s.replace(t, () => p);
}

const ZNAKI = { "&amp;": "&", "&lt;": "<", "&gt;": ">", "&quot;": '"', "&#39;": "'" };
const razvezi = (s) => s.replace(/&(?:amp|lt|gt|quot|#39);/g, (e) => ZNAKI[e]);
const ubezi = (s) => s.replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);

/** Prevede samo besedilo med oznakami; slogi, povezave in vsebina <style>/<script> ostanejo. */
export function prevediHtml(html) {
  let vSlogu = false;
  return String(html)
    .split(/(<[^>]*>)/)
    .map((d) => {
      if (d.startsWith("<")) {
        if (/^<(?:style|script)\b/i.test(d)) vSlogu = true;
        else if (/^<\/(?:style|script)/i.test(d)) vSlogu = false;
        return /^<html\b/i.test(d) ? d.replace(/lang="sl"/, 'lang="en"') : d;
      }
      if (vSlogu || !/\p{L}|\d/u.test(d)) return d;
      const b = razvezi(d);
      const p = prevediVrstico(b);
      return p === b ? d : ubezi(p);
    })
    .join("");
}

/** Pismo { subject, html, text } v jeziku prejemnika. */
export function prevediPosto(msg, jezik) {
  if (contentLanguage(jezik) !== "en") return msg;
  return {
    ...msg,
    ...(msg.subject ? { subject: prevediVrstico(msg.subject) } : {}),
    ...(msg.text ? { text: msg.text.split("\n").map(prevediVrstico).join("\n") } : {}),
    ...(msg.html ? { html: prevediHtml(msg.html) } : {}),
  };
}

/** Jezik prejemnika: angleški, kadar imajo angleški vmesnik vsi profili računa; brez profila jezik zahteve, ki teče. */
export function jezikPrejemnika(db, email) {
  try {
    const profili = db
      .prepare("SELECT s.settings FROM students s JOIN parents p ON p.id = s.parent_id WHERE p.email = ? COLLATE NOCASE")
      .all(String(email || ""));
    if (!profili.length) return jezikTeka();
    const jezik = (r) => contentLanguage(JSON.parse(r.settings || "{}").language);
    return profili.every((r) => jezik(r) === "en") ? "en" : "sl";
  } catch {
    return "sl"; // brez podatka: slovensko kot prej
  }
}
