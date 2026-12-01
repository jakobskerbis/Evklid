// Vrstni red nalog pilota (j, 1. 12. 2026, pregled pripravljenosti pilota z odraslimi maturanti): prvi preizkus znanja
// (server/pilot-ucinek.js) je edina meritev učnega učinka, zato mora biti narejen, preden član začne vaditi. Dokler
// prvi preizkus ni končan, je njegova kartica na vrhu zaslona »Pomagaj izboljšati Evklid«, uvodno obvestilo pa vodi
// naravnost k njej. Brez uvozov, da ga testi naložijo v Node (test/pilot-vrstni-red.test.js).

/** Ali je preizkus znanja prvi korak: član, prvi preizkus ni končan in preizkus za njegovo snov obstaja. */
export function quizFirst(s) {
  return !!s?.member && !s.quizNone && !s.quiz?.pre?.done;
}

/** Številke kartic na zaslonu pilota v vrstnem redu prikaza (ključ → številka 1–5). */
export function cardOrder(s) {
  const rest = ["scan", "feature", "flag", "survey"];
  const order = quizFirst(s) ? ["quiz", ...rest] : [...rest, "quiz"];
  return Object.fromEntries(order.map((k, i) => [k, i + 1]));
}
