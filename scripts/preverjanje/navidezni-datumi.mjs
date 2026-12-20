#!/usr/bin/env node
// Navidezni datumi za nočni preizkus (j, 20. 12. 2026: »Da, pred 31. decembrom«; .github/workflows/datumi-nocni.yml).
// Vsi testi tečejo še enkrat z libfaketime ob trenutkih, ko se napake z datumi pokažejo: konec februarja, silvestrovo
// tik pred polnočjo, prva ura novega leta in noči premika ure (oktobra oba prehoda ponovljene ure). Časi so v UTC (tako teče CI in Render), izbrani
// po uri v Ljubljani (Evklid šteje »danes« po Ljubljani), vsakič naslednji tak trenutek od danes naprej.
//
// Zagon: node scripts/preverjanje/navidezni-datumi.mjs [--matrika]   (--matrika: JSON za strategy.matrix v GitHub Actions)
import { pathToFileURL } from "node:url";

const p2 = (n) => String(n).padStart(2, "0");
const zapis = (d) => `${d.getUTCFullYear()}-${p2(d.getUTCMonth() + 1)}-${p2(d.getUTCDate())} ${p2(d.getUTCHours())}:${p2(d.getUTCMinutes())}:00`;
// Zadnja nedelja v mesecu (0-indeksiran mesec), ob dani uri UTC.
const zadnjaNedelja = (leto, mesec, uraUTC, min) => {
  const d = new Date(Date.UTC(leto, mesec + 1, 0, uraUTC, min));
  d.setUTCDate(d.getUTCDate() - d.getUTCDay());
  return d;
};

// Vrne seznam { ime, cas } za naslednje kritične trenutke po `zdaj`.
export function navidezniDatumi(zdaj = new Date()) {
  const naslednji = (fn) => {
    const letos = fn(zdaj.getUTCFullYear());
    return letos > zdaj ? letos : fn(zdaj.getUTCFullYear() + 1);
  };
  return [
    // Konec meseca: zadnji dan februarja 22.30 v Ljubljani (21.30 UTC). Februar je najkrajši mesec (28 ali 29 dni),
    // zato ujame napake »+1 mesec«, »30 dni« in zadnjega dne v mesecu (rdeč main 30. 11. 2026, #1236).
    { ime: "konec februarja", cas: zapis(naslednji((l) => new Date(Date.UTC(l, 2, 0, 21, 30)))) },
    // 31. 12. 23.30 v Ljubljani = 22.30 UTC: v Ljubljani še staro leto 30 min, v UTC prav tako.
    { ime: "silvestrovo 23.30", cas: zapis(naslednji((l) => new Date(Date.UTC(l, 11, 31, 22, 30)))) },
    // 1. 1. 0.30 v Ljubljani = 31. 12. 23.30 UTC: v Ljubljani je že novo leto, v UTC še staro (zamik dneva).
    { ime: "novo leto 0.30", cas: zapis(naslednji((l) => new Date(Date.UTC(l, 11, 31, 23, 30)))) },
    // Premik ure: zadnja nedelja marca in oktobra ob 1.00 UTC. Posamezni trenutki, ne prehod čez premik (del testov
    // traja nekaj minut): marec 3.10 poletnega časa tik po skoku 2.00 → 3.00 (dan ima 23 ur); oktober 2.40 poletnega
    // časa (prvi prehod ponovljene ure) in 2.10 zimskega časa (drugi prehod, ista ura v Ljubljani drugič).
    { ime: "premik ure (marec, po skoku)", cas: zapis(naslednji((l) => zadnjaNedelja(l, 2, 1, 10))) },
    { ime: "premik ure (oktober, 1. prehod)", cas: zapis(naslednji((l) => zadnjaNedelja(l, 9, 0, 40))) },
    { ime: "premik ure (oktober, 2. prehod)", cas: zapis(naslednji((l) => zadnjaNedelja(l, 9, 1, 10))) },
  ];
}

if (import.meta.url === pathToFileURL(process.argv[1] || "").href) {
  const d = navidezniDatumi();
  console.log(process.argv.includes("--matrika") ? JSON.stringify(d) : d.map((x) => `${x.cas} UTC  ${x.ime}`).join("\n"));
}
