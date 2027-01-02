// Angleška imena iz učnih načrtov (predmeti, programi, fakultete, sklopi, teme in cilji), ki jih strežnik pozna samo v
// slovenščini. Slovar server/vsebina/imena-tem/en-faks.json sestavi scripts/prevodi/imena.mjs; naloži se ob prvi zahtevi v
// angleščini (slovenski učenci zanj ne plačajo pomnilnika). Ključ je slovensko ime, zato id-ji in napredek ostanejo isti.
import fs from "node:fs";

const DATOTEKA = new URL("../vsebina/imena-tem/en-faks.json", import.meta.url);
let slovar = null;
const viri = [];
/** Še en vir parov [slovensko, angleško] (prevodi, ki so v kodi): prebere se ob prvi uporabi, slovar ima prednost. */
export const dodajImena = (vir) => void viri.push(vir);
const naloziSlovar = () => {
  if (!slovar) {
    slovar = new Map(Object.entries(JSON.parse(fs.readFileSync(DATOTEKA, "utf8"))));
    for (const [sl, en] of Object.entries({
      Matematika: "Mathematics", Fizika: "Physics", Kemija: "Chemistry", Naravoslovje: "Science", Biologija: "Biology",
      "Geologija in okolje": "Geology and the environment", Računalništvo: "Computer science", Ekonomija: "Economics",
      "Osnovna šola": "Primary school", "Srednja šola": "Secondary school", Fakulteta: "University",
      "osnovna šola": "primary school", "srednja šola": "secondary school", fakulteta: "university", tekmovanja: "competitions", "Izbirni predmeti": "Electives", "izbirni predmeti": "electives",
    })) if (!slovar.has(sl)) slovar.set(sl, en);
    for (const vir of viri) for (const [sl, en] of vir()) if (sl && en && sl !== en && !slovar.has(sl)) slovar.set(sl, en);
  }
  return slovar;
};

/** Angleško ime ali null, če ga ni. »Matematika (UL FKKT)« in »UL FKKT – Kemija (UN)« sestavi iz imena brez kratice. */
export function imeEn(sl) {
  if (typeof sl !== "string" || sl.length < 3) return null;
  const m = naloziSlovar();
  const v = m.get(sl);
  if (v) return v;
  let r = /^(.+) (\((?:UL|UM|UP|UNG)\b[^()]*\))$/.exec(sl);
  if (r && m.has(r[1])) return `${m.get(r[1])} ${r[2]}`;
  r = /^((?:UL|UM|UP|UNG) [A-ZČŠŽ]{2,8}) – (.+?)( \((?:UN|EMŠ)\))?$/.exec(sl);
  if (r) {
    const st = r[3] || ""; // v podatkih je stopnja lahko že v imenu: »Energetika (UN)«, »Strojništvo (UN) – smer …« (AUDIT-465)
    const ime = (st && (m.get(r[2] + st) ?? m.get(r[2].replace(" – ", `${st} – `)))) || m.get(r[2]);
    if (ime) return `${r[1]} – ${ime.replace(st, "")}${st.replace("EMŠ", "integrated master's")}`;
  }
  r = /^(.+) \((\d)\. (?:letnik|razred)\)$/.exec(sl); // ista tema v dveh letnikih (izpiti)
  if (r && m.has(r[1])) return `${m.get(r[1])} (Year ${r[2]})`;
  r = /^(\d{1,2})\. (?:letnik|razred)$/.exec(sl);
  if (r) return `Year ${r[1]}`;
  if (sl.includes(" · ")) {
    const deli = sl.split(" · ").map((d) => m.get(d) || (/\p{L}/u.test(d) ? null : d));
    if (deli.every(Boolean)) return deli.join(" · ");
  }
  return null;
}
