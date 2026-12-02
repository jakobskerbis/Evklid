// Zvezek: most do Evklida (kalkulator, inštruktor, Vadnica). V 1. različici samo dogovor, brez delovanja.
// Načelo (j 1. 12. 2026): kar uporabnik nariše ali napiše in Evklid zna, začne delovati in ostane živo, ko zvezek spet
// odpre. Prepoznava teče samo na zahtevo (laso + »Nariši« / »Izračunaj«) ali enkrat ob nastanku predmeta.
//
// Šivi za naslednje različice (docs: poročilo »Zvezek s pisalom«, točke 4, 6b in dodatki):
// - branje izbranih potez: izrez potez (laso) → obstoječi POST /api/students/:id/calc/read (server/app.js), brez novega
//   klica modela; prebrani zapis se pokaže natipkan in popravljiv, preden se kaj nariše;
// - živi predmeti: vsebina strani ima seznam `predmeti` (server/zvezek.js cistaVsebina; zdaj mora biti prazen). Predmet
//   je zapis { vrsta, … } (graf: formule, izhodišče in enota v karih; kalkulator: vnosi), ne slika, in se ob odprtju
//   izriše znova; kalkulator samo prek javnih funkcij (public/graph/*: buildModel, GraphView), ki jih ima seja
//   kalkulatorja;
// - kar doda Evklid, je v zeleni barvi (PERO_BARVE.zelena, učencu ni na voljo) in ima svoj »Razveljavi«;
// - register »kaj Evklid zna«: vrsta predmeta → kar ga sproži, ukaz, lastnik.

// Vrste živih predmetov, ki jih ta različica pozna (prazno: stran ne sprejme nobenega).
export const ZIVI_PREDMETI = Object.freeze([]);

// Ali Evklid na tej strani že zna kaj narediti iz izbranih potez (1. različica: nič).
export function zmoreIzbor(/* poteze */) {
  return [];
}
