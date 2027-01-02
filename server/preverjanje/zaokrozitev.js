// Ali je učenčeva decimalna vrednost zaokrožitev točne vrednosti? (AUDIT-237, j 21. 12. 2026)
// Prej je sodba končne vrednosti v klepetu (claimNote v server/live-check.js) dopuščala eno enoto zadnjega zapisanega
// mesta, zato je bil »x = 2,4« pri 4x = 10 (točno 2,5) »pravilno«. Zdaj:
//   "da"       vrednost je točna, pravilno zaokrožena (pol enote zadnjega mesta) ali odrezana proti ničli (»0,66« za 2/3);
//   "ne"       točna vrednost ima končen zapis s toliko decimalkami (2,5), zapisana pa je druga (2,4), ali pa je
//              razlika večja od ene enote zadnjega mesta;
//   "nejasno"  do ene enote zadnjega mesta, a ne zaokroženo ne odrezano (»1,42« za √2), ali zapis brez veljavne števke
//              (»0,0« za 0,04): koda ne sodi, presodi model.
// Vrednost brez decimalk (»3« za 10/3) je "da" samo, če je točna.
// Nov modul, ker server/live-check.js ne sme rasti (test/skripte/velikost-meje.json); ne nadomesti nobenega modula.

const decimalke = (zapis) => /[.,](\d+)\s*$/.exec(String(zapis))?.[1].length ?? 0;

/** x: prebrana vrednost, zapis: kot jo je učenec napisal (»2,4«), y: točna vrednost. */
export function zaokrozitev(x, zapis, y) {
  if (!Number.isFinite(x) || !Number.isFinite(y)) return "ne";
  // AUDIT-289: prag je relativen, sicer je pri zelo majhnem rezultatu (10^(-11)) »točna« tudi 0 ali desetkratnik
  // velika cela števila se primerjajo točno: 6000000002 ni 6000000001
  if (Number.isSafeInteger(x) && Number.isSafeInteger(y)) return x === y ? "da" : "ne";
  if (x === y || Math.abs(x - y) <= 1e-9 * Math.abs(y)) return "da";
  // 0 proti skoraj 0: morda le računska napaka pri izračunu y, zato koda ne sodi
  if (x === 0 && Math.abs(y) < 1e-12) return "nejasno";
  const dec = decimalke(zapis);
  if (!dec) return "ne";
  const enota = 10 ** -dec;
  const rob = 1e-9 * enota + 4 * Number.EPSILON * Math.abs(y);
  const razlika = Math.abs(x - y);
  if (razlika > 1.01 * enota) return "ne";
  // točna vrednost ima končen zapis s toliko decimalkami: druga vrednost ni zaokrožitev
  // (odstopanje merjeno v enotah zadnjega mesta, ne relativno: »46,6666666« za 140/3 je odrezano, ne končen zapis)
  const q = Math.abs(y / enota);
  if (Math.abs(q - Math.round(q)) <= 1e-9 + 4 * Number.EPSILON * q) return "ne";
  if (x === 0) return "nejasno";
  if (razlika <= 0.5 * enota + rob) return "da";
  const odrezano = Math.sign(x) === Math.sign(y) && Math.abs(x) <= Math.abs(y) && Math.abs(y) - Math.abs(x) < enota - rob;
  return odrezano ? "da" : "nejasno";
}

/** Najboljši izid proti rešitvam reševalnika za neznanko v (sols: [{ v, x }]). */
export function zaokrozitevResitve(v, x, zapis, sols) {
  const izidi = sols.filter((r) => r.v === v).map((r) => zaokrozitev(x, zapis, r.x));
  return izidi.includes("da") ? "da" : izidi.includes("nejasno") ? "nejasno" : "ne";
}

/**
 * Sodba učenčeve vrednosti x (zapis) neznanke v iz izida verifyAi r in rešitev reševalnika sols: "da", "ne" ali
 * "nejasno" (koda ne sodi). AUDIT-308: le uspešno preverjanje je potrditev; »big« (16 decimalk, kopija s kalkulatorja:
 * 3x = 2 z x = 0,3333333333333333), »unknown«, »kind« … niso, zato odloči primerjava z rešitvami ali nič.
 * AUDIT-289 (ostanek): verifyAi dopušča absolutno 10⁻⁹, zato je pri zelo majhni rešitvi (10000000000000x = 1, prav
 * 10⁻¹³) »potrjen« tudi desetkratnik; ta je zdaj napačen, manjši odmik pa brez sodbe.
 * Rešitve reševalnika so števila v plavajoči vejici in so lahko netočne (manjši koren x² − 14371x + 1 = 0 iz
 * (14371 − 3√22947293)/2 izgubi števke, pregled #1676): kot »ni rešitev« šteje le odmik, večji od 10⁻⁶ |rešitve|;
 * preverjena vrednost je napačna le pri odmiku nad 10⁻³ |rešitve|, česar netočnost reševalnika ne pojasni.
 * priblizne: odgovor reševalnika ima tudi rešitve »≈«, ki jih sols nima.
 */
export function sodbaResitve(r, v, x, zapis, sols, priblizne = false) {
  if (r.reason === "wrong") return sols.length && !r.zunajObmocja ? zaokrozitevResitve(v, x, zapis, sols) : "ne"; // AUDIT-240: pol ni zaokrožitev
  const mine = sols.filter((s) => s.v === v);
  const izid = mine.length && Number.isFinite(x) ? zaokrozitevResitve(v, x, zapis, sols) : null;
  const dalec = (s) => Math.abs(x - s.x) > 1e-6 * Math.abs(s.x);
  // rešitev, ki jo reševalnik da le približno (»x ≈ 0,3473«), v sols ni: brez nje »ne« ni dokazan (pregled 2 #1676)
  const k = sodbaPreverjene(r, x, izid, mine, dalec);
  return k === "ne" && priblizne ? "nejasno" : k;
}
function sodbaPreverjene(r, x, izid, mine, dalec) {
  // potrjeno le zaradi absolutne tolerance (odmik do 10⁻⁶, a ne šum reševalnika): desetkratnik (odmik nad 10⁻³ |rešitve|)
  // je napačen, manjši odmik brez sodbe
  if (r.verified || r.reason === "missing")
    return !izid || izid === "da" || !mine.some((s) => Math.abs(x - s.x) <= 1e-6) || !mine.every(dalec) ? "da" : mine.every((s) => Math.abs(x - s.x) > 1e-3 * Math.abs(s.x)) && izid === "ne" ? "ne" : "nejasno";
  return izid === "ne" && !mine.every(dalec) ? "nejasno" : (izid ?? "nejasno");
}
export { sodbaPribliznih } from "./priblizne-resitve.js"; // AUDIT-325
