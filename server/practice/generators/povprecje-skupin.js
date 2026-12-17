// Povprečje dveh skupin s točnimi podatki (AUDIT-215). Ocene in točke so cela števila, zato mora biti vsota v skupini
// celo število: povprečje izberemo iz cele vsote S, tako da je S/n natanko število z največ dvema decimalkama, in ga
// izpišemo na dve decimalki (3,40). Tako je vsota enolična, tudi če učenec povprečje bere kot zaokroženo na stotinke
// (n < 200: sosednji vsoti S ± 1 dasta povprečje, ki se razlikuje za več kot 0,01), skupno povprečje pa enoznačno.

// Skupina z n v [nMin, nMax] in necelim točnim povprečjem v [lo, hi]; ok(n, S) doda pogoje generatorja.
// Vrne { n, S, m } ali null, če v nekaj poskusih ni ustrezne (generator tedaj poskusi znova).
export function tocnaSkupina(r, nMin, nMax, lo, hi, ok = () => true) {
  for (let i = 0; i < 40; i++) {
    const n = r.int(nMin, nMax);
    const vsote = [];
    for (let S = Math.ceil(lo * n); S <= Math.floor(hi * n); S++) if ((100 * S) % n === 0 && S % n !== 0 && ok(n, S)) vsote.push(S);
    if (!vsote.length) continue;
    const S = r.pick(vsote);
    return { n, S, m: (100 * S) / n / 100 };
  }
  return null;
}

// Ali skupno povprečje S/N leži natanko na polovici med stotinkama (npr. 3,475)? Takih nalog ne dajemo, da zaokrožitev
// ni odvisna od dogovora ali plavajoče vejice.
export const naPolovici = (S, N) => (1000 * S) % N === 0 && ((1000 * S) / N) % 10 === 5;
