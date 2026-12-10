// Neznanka z indeksom (»V_1«, »x_0«, »a_n«, AUDIT-183): lokalno preverjanje in SymPy imata ime neznanke za eno črko
// (verify.js, server/scan.js casScan; AI ime odreže na 2 znaka), zato je »V_1^2 = 4« z rešitvama 2 in −2 dobil lažno
// »Napačno« (»2 ni rešitev«, ker je preverjal x). Neznanko dosledno preimenujemo v svežo črko, ki je ni nikjer v
// besedilu ne v odgovoru; preimenovanje simbola povsod hkrati vrednosti trditve ne spremeni. Brez DOM, teče tudi v Node.

// Črke, ki jih ponudimo namesto imena z indeksom: najprej x (graf in koraki so v x), nato redke črke (ne e, i, k: konstante
// in parameter periodičnih rešitev).
const SVEZE = ["x", "u", "w", "z", "t", "y", "q", "s", "r", "p", "m", "n"];

// Sveža črka: ne nastopa nikjer v nobenem od besedil (tudi ne v imenih funkcij, npr. x v »exp«). null, če je ni.
export function svezaCrka(besedila) {
  const vse = besedila.map((b) => String(b ?? "")).join(" ");
  return SVEZE.find((c) => !vse.includes(c)) ?? null;
}

// Vzorec za ime z indeksom v zapisu (»V_1«, »V_{1}«, »V_(1)«, »a_n«, »v_{max}«), kot ga razčlenjevalnik prebere v ime
// »osnova_indeks«; null za ime brez indeksa ali z nenavadnimi znaki. Števka pred imenom je koeficient (»2V_1«).
export function vzorecImena(ime) {
  const m = /^([A-Za-z])_([A-Za-z0-9]+)$/.exec(String(ime ?? ""));
  if (!m) return null;
  const [, o, i] = m;
  return new RegExp(`(?<![A-Za-z_\\\\])${o}_(?:\\{\\s*${i}\\s*\\}|\\(\\s*${i}\\s*\\)|${i}(?![A-Za-z0-9]))`, "g");
}

// Preimenuj neznanko z indeksom v vseh besedilih (naloga, rešitve …). Vrne { crka, besedila } ali null (ime brez indeksa,
// ni sveže črke, ali se nobeno besedilo ne spremeni). Klicatelj še preveri, da je v novem besedilu naloge edina neznanka crka.
export function preimenujIndeks(ime, besedila) {
  const re = vzorecImena(ime);
  if (!re) return null;
  const crka = svezaCrka(besedila);
  if (!crka) return null;
  const nova = besedila.map((b) => (typeof b === "string" ? b.replace(re, crka) : b));
  return nova[0] === besedila[0] ? null : { crka, besedila: nova };
}
