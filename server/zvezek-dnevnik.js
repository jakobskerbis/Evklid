// Dnevnik v zvezku (j, 5. 12. 2026, kartica »B: Vse v zvezku«; načrt https://claude.ai/artifact/EAcBqgzbjqQu82j11ekr93):
// učenec vprašanje ali korak napiše z roko v zvezek, Evklid ga prebere (POST …/zvezek/vprasanje, server/zvezek.js),
// učenec prepis po potrebi popravi in ga pošlje inštruktorju z zastavico zvezek: true. Inštruktor odgovori kot sicer,
// odjemalec pa odgovor izpiše na stran v ročni pisavi.
//
// Ta modul ima samo stikalo in skrito opombo za inštruktorja. Opomba spremeni le OBLIKO odgovora (kratko, brez tabel,
// ker gre na papir); vsebinska pravila poziva in vse ostale opombe veljajo kot doslej, zato se poziv ne spremeni.
// Opomba je zadnja pred učenčevim besedilom in pove, da ima pri obliki prednost (npr. pred »skica ali tabela« iz
// server/stopnja-namiga.js).
//
// Stikalo EVKLID_ZVEZEK_DNEVNIK=1 (privzeto izklopljeno, prebere se ob vsakem klicu). Tudi vklopljeno velja samo za
// račune, ki jim je zvezek odprt (EVKLID_ZVEZEK_EMAILS, zvezekOdprt v server/zvezek.js), in ne za gumb »Razloži
// podrobneje« (tam bi opomba dvignila rezervo odgovora in lahko tiho zamenjala model, gl. #1341).
export const dnevnikOn = (okolje = process.env) => okolje.EVKLID_ZVEZEK_DNEVNIK === "1";

export const ZVEZEK_TAG = "zvezek_oblika";

// največja dolžina prepisa vprašanja (claude.js vprasanjeZvezka), toliko sprejme tudi odjemalec
export const MAX_VPRASANJA = 400;

export function opombaZvezka() {
  return (
    `<${ZVEZEK_TAG}>Učenec je to vprašanje ali korak napisal z roko v svoj zvezek; Evklid je zapis prebral, učenec je prepis potrdil. ` +
    "Tvoj odgovor se bo izpisal v zvezek v ročni pisavi, kot bi pisal s svinčnikom na karo papir. Za obliko tega odgovora velja: " +
    "prva vrstica je kratka opomba za rob ob učenčevi vrstici, do 25 znakov (npr. »✓ Prav.«, »✗ Preveri predznak.«, »Razcepi.«); " +
    "daljšo razlago, če je potrebna, napiši v naslednjih vrsticah, ki se izpišejo pod učenčevo vrstico. " +
    "Skupaj največ 4 kratke vrstice, vsaka do približno 40 znakov; brez tabel, naslovov, seznamov s točkami, krepkega tiska in emojijev; " +
    "formule v LaTeX med $ … $. Če je za odgovor potrebnih več korakov, napiši samo naslednji korak in vprašaj, ali naj nadaljuješ. " +
    "Če je prepis nejasen ali nima smisla, vprašaj, kaj je učenec mislil. " +
    "Kadar se kakšna druga opomba o obliki s tem ne ujema (npr. predlog tabele), velja ta. Vsebinska pravila ostanejo enaka.</" +
    `${ZVEZEK_TAG}>`
  );
}
