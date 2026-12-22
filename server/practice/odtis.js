// Odtis izdane naloge (AUDIT-263). Naloga iz paketa brez povezave in vprašanje kviza v Zapiskih se ob oddaji znova
// sestavita iz (tema, raven, seme). Nov generator teme spremeni žreb, popravek generatorja pa samo nalogo, zato ob
// izdaji zapišemo id generatorja in odtis; če se odtis ob oddaji ne ujema, odgovora ne ocenimo (raje brez sodbe).
import crypto from "node:crypto";

const kratek = (x) => crypto.createHash("sha256").update(x).digest("hex").slice(0, 16);
// Decimalni ostanek zadnjih mest (druga različica Node) ne sme spremeniti odtisa.
const stevilo = (k, v) => (typeof v === "number" && Number.isFinite(v) ? Number(v.toPrecision(12)) : v);

// Vse, od česar je odvisna sodba. Brez razlag napak in besedil možnosti: ta sta odvisna od jezika učenca, ki ga lahko
// med izdajo in oddajo zamenja; pri izbiri zadostujeta pravilni indeks in število možnosti.
export function odtisOdgovora(task) {
  const { mistakes, why, options, ...a } = task.answer;
  return kratek(JSON.stringify([a, Array.isArray(options) ? options.length : null], stevilo));
}

// Samo kar učenec vidi (besedilo in možnosti): id kviza gre k odjemalcu, zato odtis ne sme izdati pravilnega odgovora.
export const odtisVprasanja = (task) => kratek(JSON.stringify([task.text, task.answer.options || null]));

// Paketi, izdani pred stolpcem generator: katero nalogo je učenec videl, ne vemo zanesljivo v temah, ki so 21.–22. 12.
// 2026 dobile nov generator (#1587 »…-oblike«, #1590 »…-druge«). Drugod je žreb ostal enak.
export const novaOblika = (generatorId) => /-(oblike|druge)$/.test(generatorId);
