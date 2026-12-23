// Srce v 3D (»Organi v 3D«): zgrajeno iz povprečnega srca CT (Rodero 2021, CC BY 4.0; scripts/atlas/srce56), deli in besedila v ../organi-3d/srce.json.
// Gradi ga skupni graditelj organov iz GLB (public/3d/organ.js, docs/3d.md »Organi iz GLB«).
export const info = {
  id: "organ-srce",
  naslov: "Srce",
  podrocje: "organi",
  predmet: "BIO",
  opis: "Štirje srčni prostori, zaklopke s tetivami, velike in venčne žile; prerez odpre oba prekata, oba preddvora in začetek pljučnega debla.",
  merilo: { m: 0.2, oznaka: "20 cm" }, // obseg modela z velikimi žilami (organ.js ga povozi z izmerjenim)
};
export const organ = "srce";
export const zgradi = (THREE, ctx) => ctx.organ(organ);
