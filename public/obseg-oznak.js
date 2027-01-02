// Oznake (:::simboli) enega podrazdelka lekcije (»### Naloga 26 …«): v njem veljajo namesto oznak lekcije, da ista črka
// v dveh nalogah nima pomena iz druge naloge (AUDIT-400). Strežnik jih da ob razdelek: oznake: [{ h, symbols }], h je
// vrstica naslova podrazdelka (server/vsebina/textbook.js parseLesson).
// Čista funkcija nad Markdownom: razdelek ali njegov del (korak) razdeli pri naslovih ### in vsak del izriše s svojimi oznakami.
export function izrisZObsegom(md, oznake, oznakeLekcije, izris) {
  const src = String(md ?? "");
  if (!oznake?.length) return izris(src, oznakeLekcije);
  const deli = [];
  for (const del of src.split(/^(?=### )/m)) {
    const h = del.split("\n", 1)[0].trim();
    const s = oznake.find((o) => o.h === h)?.symbols || oznakeLekcije;
    const zadnji = deli[deli.length - 1];
    if (zadnji && zadnji.s === s) zadnji.md += del;
    else deli.push({ md: del, s });
  }
  return deli.map((d) => (d.md.trim() ? izris(d.md, d.s) : "")).join("");
}
