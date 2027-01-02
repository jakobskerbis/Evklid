// »Vprašaj Evklida« pri nalogi iz Vadnice: besedilo sporočila, ki ga učenec pošlje inštruktorju (pot /tasks/:taskId/help),
// v jeziku učenca. kind: null = pomoč ob napačnem odgovoru, »explain« = razlaga naloge, »review« = pregled rezultata.
export function besediloPomoci({ kind, naloga, odgovor = null, reseno = false, imaOdgovor = false, delo = "" }, jezik = "sl") {
  if (jezik === "en") {
    const koraki = delo ? `My working:\n${delo}\n\n` : "";
    const moj = odgovor != null ? `My answer: ${odgovor}${reseno ? " (the app marked it as correct)" : ""}.\n\n` : "I have not submitted an answer yet.\n\n";
    if (kind === "explain") return `I am solving this problem:\n\n${naloga}\n\n${moj}${koraki}Explain to me how to solve this problem and why, step by step.`;
    if (kind === "review") return `Check my result${delo ? " and working" : ""} for this problem:\n\n${naloga}\n\n${moj}${koraki}Is it right? If not, show me where I went wrong.`;
    return `I am solving a problem from Practice:\n\n${naloga}\n\n${koraki}${imaOdgovor ? `My answer was: ${odgovor}. It is not correct.` : "I do not know how to start."} Can you help me find where I am stuck? Do not tell me the solution.`;
  }
  const koraki = delo ? `Moji vmesni koraki:\n${delo}\n\n` : "";
  const moj = odgovor != null ? `Moj odgovor: ${odgovor}${reseno ? " (aplikacija ga je označila kot pravilnega)" : ""}.\n\n` : "Odgovora še nisem oddal.\n\n";
  if (kind === "explain") return `Rešujem nalogo:\n\n${naloga}\n\n${moj}${koraki}Razloži mi, kako se reši ta naloga in zakaj, po korakih.`;
  if (kind === "review") return `Preglej moj rezultat${delo ? " in postopek" : ""} pri tej nalogi:\n\n${naloga}\n\n${moj}${koraki}Je prav? Če ni, mi pokaži, kje sem se zmotil.`;
  return `Rešujem nalogo iz Vadnice:\n\n${naloga}\n\n${koraki}${imaOdgovor ? `Moj odgovor je bil: ${odgovor}. Ni pravilen.` : "Ne vem, kako začeti."} Mi pomagaš najti, kje se zatakne? Rešitve mi ne povej.`;
}
