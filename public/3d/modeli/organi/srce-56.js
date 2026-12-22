// Primerjalno srce (preizkus novega modela Opus 5.6, 22. 12. 2026): zgrajeno na novo iz CT-povprečja (Rodero 2021, CC BY 4.0),
// brez kode in mrež dosedanjega srca. Gradi ga scripts/atlas/srce56/. Samo na primerjalni veji, ni za združitev.
export const info = {
  id: "organ-srce-56",
  naslov: "Srce (primerjava)",
  podrocje: "organi",
  predmet: "BIO",
  opis: "Primerjalni model srca: štiri votline, zaklopke s tetivami, velike in venčne žile; prerez odpre vse štiri votline.",
  merilo: { m: 0.2, oznaka: "20 cm" },
};
export const organ = "srce-56";
export const zgradi = (THREE, ctx) => ctx.organ(organ);
