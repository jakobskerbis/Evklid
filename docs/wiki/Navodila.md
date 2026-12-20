# Tvoja veljavna navodila

Kaj trenutno velja od tega, kar je j naročil, na enem mestu. Velja novejše; kar je zamenjano, je spodaj pod »Ne velja
več«. Oznake **B…** kažejo na podrobnosti in vire v
[Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) (§b). Kronika
vseh odločitev je v [Odločitvah](Odlocitve.md). Nazaj na [Domov](Domov.md).

Repozitorij je javen, zato tu ni navodil o osebnih stvareh, cenah posameznih paketov in Claudovih omejitvah porabe.

## Odločanje in združevanje

| Navodilo | Od | Vir |
|---|---|---|
| Vsako odločitev dobiš na kartici, s priporočilom, takoj ko obstaja; največ 4 vprašanja | 15. 11. 2026 | B2, B3 |
| Nič se ne združi v main in ne objavi brez tvoje kartice | 25. 11. 2026 | B1, B11 |
| Izjema: pospešitev ali pocenitev brez spremembe delovanja sme brez kartice (z dvema pregledoma, zelenim CI, meritvijo prej in potem) | 1. 12. 2026 | B1a |
| Kalkulator ima eno nit in se združuje samo na tvoji kartici | 24. 11. 2026 | CLAUDE.md, B34 |
| Vsako področje ima enega lastnika; drugi mu pošljejo najdbo | 1. 12. 2026 | B34, [Koordinacija](../koordinacija.md) |
| Ničesar ne pošlji ljudem ali javno brez tebe; ključe vpišeš sam | 10. 11. 2026 | B22 |

## Kakovost in pregledi

| Navodilo | Od | Vir |
|---|---|---|
| Vsaka sprememba trikrat pregledana; majhen popravek avtomatski prehod in en pregledovalec | 29. 10. in 4. 11. 2026 | B6, [Pregled](../pregled.md) |
| Vsak popravek ima regresijski test; zelen CI ni dokaz pravilnosti | 1. 12. 2026 | B8 |
| Kakovost in zanesljivost obstoječega pred novimi funkcijami | 26. 11. 2026 | B29 |
| Prednost: inštruktor, matematična pravilnost, kalkulator, Vadnica, matura, UX na telefonu, računalniku in iPadu | 1. 12. 2026 | B31 |
| Zamrznjeno razen popravkov: mednarodni izpiti, zamrznjeni jeziki, aplikacija Expo, 3D, atlas, mikroskop, laboratorij, igre; Lean je odmrznjen | 1. in 7. 12. 2026 | B30 |
| Inštruktor nikoli ne potrdi napačnega in ne zavrne pravilnega koraka | | B20 |
| »Preverjeno« ima en pomen; štirje statusi preverjanja | 25. 11. 2026 | B19 |
| Lekcije pišeta in pregledujeta samo Opus ali Fable | 29. 10. 2026 | B21, CLAUDE.md |
| Sprememba poziva inštruktorja: dva pregleda, meritev z zlatim naborom (3 zagoni prej in 3 potem) in tvoja kartica | 1. 12. 2026 | B16 |

## Videz in uporaba

| Navodilo | Od | Vir |
|---|---|---|
| Vsak klik odpre takoj | 15. 11. 2026 | B32 |
| Nič se ne pomika vstran, formule v eni vrstici, brez malih puščic za pomikanje | 12. 11. 2026 | B32 |
| Drsniki: korak 1/10.000, prikaz na 2 decimalki, cela števila samo kjer je treba | 12. 11. 2026 | |
| Vse platforme enak videz in delovanje; kar zna splet, zna aplikacija | | B32 |
| Ležeč iPad in večji zasloni na dotik: postavitev kot na računalniku | 10. 12. 2026 | #1483 |
| Samo Evklidova tipkovnica, razen pri prijavi | | |
| Obstoječi vmesnik izboljšaj, novega ne dodajaj | 26. 11. 2026 | B32 |
| Novi ali spremenjeni prevodi samo v 6 živih jezikih | 24. 11. 2026 | CLAUDE.md |

## Objava

| Navodilo | Od | Vir |
|---|---|---|
| Objava samo ponoči med 3. in 5. uro; `[nujno]` takoj; hitra vrnitev na prejšnjo različico | 10. 12. 2026 | B10, [Posodobitve](../posodobitve.md) |

## Denar in stroški

| Navodilo | Od | Vir |
|---|---|---|
| Brez tebe se ne porabi noben denar; vsaka plačana meritev ima trdo mejo | 10. 11. 2026 | B14 |
| Marža vsaj 75 %, cene samo na kartici, brez mikrotransakcij | | B13 |
| Brezplačni paket brez oglasov | | |
| Samo odprta orodja, nič vezanega na enega ponudnika | 31. 10. 2026 | |

## Pilot

| Navodilo | Od | Vir |
|---|---|---|
| Zaprt pilot samo s polnoletnimi kandidati za maturo | 25. 11. 2026 | B25 |
| Pilot se ne začne, dokler je odprta resna napaka (P0 ali P1) | 26. 11. 2026 | B27 |
| Konec pilota 31. 1. 2027 | 1. 12. 2026 | B26 |

## Poročanje tebi

| Navodilo | Od | Vir |
|---|---|---|
| Slovensko, kratko in preprosto | | B39 |
| Pri vsaki meritvi piše »večje je boljše« ali »manjše je boljše« in pričakovana vrednost | 3. 12. 2026 | |
| Meritve z velikostjo vzorca, imenovalcem in 95-% intervalom | 26. 11. 2026 | B41 |
| Posnetki zaslona so vedno priloženi neposredno v sporočilu v niti | 12. 11. 2026 | |
| Videi za omrežja so vedno pravi posnetki Evklida | 3. 12. 2026 | |
| Dokazi, ne domneve; povej, česa nisi preveril | 1. 12. 2026 | B40 |

## Razvojna orodja

| Navodilo | Od | Vir |
|---|---|---|
| Wiki za razvoj (Obsidian in iPad); niti vpisujejo trajne odločitve v [Odločitve](Odlocitve.md) | 20. 12. 2026 | CLAUDE.md |
| Tedenski pregled izboljšav delovnega toka vsak ponedeljek, vsak predlog na kartici | 20. 12. 2026 | [Procesi](Procesi.md) |
| Nočni preizkus z navideznimi datumi | 20. 12. 2026 | #1576 |

## Ne velja več

| Prej | Zamenjano z |
|---|---|
| Nit sme navaden PR po enem pregledu in zelenem CI združiti sama (10. 11.) | B1: združitev samo na kartici (25. 11.) |
| Objava takoj po zelenih testih (24. 11.) | objava samo ponoči (od 10. 12.) |
| Največ 2 agenta na nit (do 7. 12.) | B15a: največ en pomočnik naenkrat, več samo na tvojo prošnjo |
| ChatGPT kot revizor z obveznimi ugotovitvami | B37a: ChatGPT je recenzent, ne avtor (8. 12.) |
| Konec pilota 15. 12. 2026 | 31. 1. 2027 |

## Kako se ta stran posodablja

Ko j da novo stalno navodilo, ga nit v istem PR vpiše sem (in v Kako odloča j), zamenjano premakne v »Ne velja več«,
odločitev pa doda v [Odločitve](Odlocitve.md).
