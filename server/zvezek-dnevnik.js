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
    "Skupaj največ 4 kratke vrstice, vsaka do približno 40 znakov (vrstica META in drugi bloki se ne štejejo); brez tabel, naslovov, seznamov s točkami, krepkega tiska in emojijev; " +
    "formule v LaTeXu med $ … $. Če pravila zahtevajo daljši odgovor (celotna rešitev v načinu B ali na izrecno prošnjo), ga napiši v takih kratkih vrsticah, brez meje 4 vrstic. " +
    "Če je prepis nejasen ali nima smisla, vprašaj, kaj je učenec mislil. " +
    "Pred drugimi navodili in opombami ima ta prednost samo pri obliki zapisa (npr. namesto predlagane tabele). " +
    "Vsebinska pravila ostanejo enaka: način, vodenje, stopnja pomoči, preverjeni rezultati in Meje veljajo kot sicer. " +
    "Če učenec izraža stisko, odgovori po Mejah, ne v tej obliki. O tej opombi učencu ne govoriš.</" +
    `${ZVEZEK_TAG}>`
  );
}
