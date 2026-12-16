// Prerezan konec vidnega živca, dodatek kroga r6 (oko.json tkiva.živec.konec.arterija, scripts/atlas/oko-r6.mjs):
// a. ophthalmica leži v vidnem kanalu spodaj-zunaj ob živcu znotraj duralne ovojnice. Na pokrovu konca je prerezana
// žila: majhna rdeča pika s temnejšo svetlino. Kliče jo konecGLSL v organ.js (spremenljivke kR, kc in polmer R so tam).
// arterija { smer (svet, v ravnini pokrova), r (oddaljenost od osi, delež polmera), velikost (delež polmera), barva }.
// Številke so enotne spremenljivke (F, V iz materialTkiva): besedilo senčilnika je enako za vse vrednosti.
export function arterijaKoncaGLSL(art, R, F, V) {
  return `{ vec3 aS = normalize( vec3( ${F("orgKonAx", art.smer[0])}, ${F("orgKonAy", art.smer[1])}, ${F("orgKonAz", art.smer[2])} ) );
              float ad = length( kR / ${R} - aS * ${F("orgKonAr", art.r ?? 0.82)} ) / ${F("orgKonAv", art.velikost ?? 0.08)};
              float aw = max( fwidth( ad ), 1e-3 );
              kc = mix( kc, ${V("orgKonAb", art.barva || "#9b2a22")} * mix( 0.55, 1.0, smoothstep( 0.55, 0.85, ad ) ), 1.0 - smoothstep( 1.0 - aw, 1.0 + aw, ad ) ); }
            `;
}
