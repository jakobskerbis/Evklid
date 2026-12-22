// Povprečje dveh skupin s točnimi podatki (AUDIT-215). Ocene in točke so cela števila, zato mora biti vsota v skupini
// celo število: povprečje izberemo iz cele vsote S, tako da je S/n natanko število z največ dvema decimalkama, in ga
// izpišemo na dve decimalki (3,40). Tako je vsota enolična, tudi če učenec povprečje bere kot zaokroženo na stotinke
// (n < 200: sosednji vsoti S ± 1 dasta povprečje, ki se razlikuje za več kot 0,01), skupno povprečje pa enoznačno.

// Skupina z n v [nMin, nMax] in necelim točnim povprečjem v [lo, hi]; ok(n, S) doda pogoje generatorja.
// Velikost n ima utež (število dovoljenih vsot)^0,75: velikosti, ki dopuščajo le povprečja x,50 (18, 22, 26), so
// redke, 25 in 20 (povprečja na 0,04 oziroma 0,05) pa ne prevladata kot pri enakomernem žrebu para (n, S) (meritev
// pregleda: x,50 pri 1/2 = 23 %, 3/4 = 18 %, 1 = 13 %; 20 in 25 skupaj 34 %, 43 %, 52 % velikosti). Praštevila (17,
// 19, 23 …) necelega točnega povprečja nimajo. Povprečje je nato enakomerno med vsotami te velikosti. Vrne
// { n, S, m } ali null, ko ni nobene.
export function tocnaSkupina(r, nMin, nMax, lo, hi, ok = () => true) {
  const moznosti = [];
  let vsota = 0;
  for (let n = nMin; n <= nMax; n++) {
    const vsote = [];
    for (let S = Math.ceil(lo * n - 1e-9); S <= Math.floor(hi * n + 1e-9); S++) if ((100 * S) % n === 0 && S % n !== 0 && ok(n, S)) vsote.push(S);
    if (!vsote.length) continue;
    vsota += vsote.length ** 0.75;
    moznosti.push({ n, vsote, meja: vsota });
  }
  if (!moznosti.length) return null;
  const x = r.next() * vsota;
  const { n, vsote } = moznosti.find((o) => x < o.meja) || moznosti.at(-1);
  const S = r.pick(vsote);
  return { n, S, m: (100 * S) / n / 100 };
}

// Ali neuteženo povprečje (m1 + m2)/2, zaokroženo na stotinke, leži manj kot 0,05 od zaokroženega uteženega? Tedaj bi
// preverjanje sprejelo napačen postopek (AUDIT-215, pregled), zato takih parov ne dajemo.
// Računamo v celih stotinkah (šolsko zaokroževanje, brez plavajoče vejice).
const stotinkeKvocienta = (a, b) => Math.floor((2 * a + b) / (2 * b)); // a/b, zaokroženo na celo
export function neutezenoBlizu(A, B) {
  const utezeno = stotinkeKvocienta(100 * (A.S + B.S), A.n + B.n);
  const neutezeno = stotinkeKvocienta(Math.round(100 * A.m) + Math.round(100 * B.m), 2);
  return Math.abs(utezeno - neutezeno) < 5;
}

// Ali skupno povprečje S/N leži natanko na polovici med stotinkama (npr. 3,475)? Takih nalog ne dajemo, da zaokrožitev
// ni odvisna od dogovora ali plavajoče vejice.
export const naPolovici = (S, N) => (1000 * S) % N === 0 && ((1000 * S) / N) % 10 === 5;
