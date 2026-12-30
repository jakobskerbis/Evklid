---
razdelek: Začetek
opis: Katera navodila j veljajo zdaj in katera so zamenjana
aliases: [Tvoja veljavna navodila, Veljavna navodila, Navodila j]
tags: [wiki/zacetek]
---
# Tvoja veljavna navodila

[Domov](Domov.md) › Začetek

> [!summary] Na kratko
> - Vse, kar je j naročil in **velja zdaj**, razvrščeno po temah, z datumom in virom.
> - Zamenjana navodila so na dnu pod »Ne velja več«; pri vsakem piše, s čim so zamenjana.
> - Ta stran je **edini seznam** veljavnih navodil: druge strani nanjo kažejo in je ne prepisujejo.
> - Oznake **B…** kažejo na podrobnosti v [Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) (§b).

Velja novejše. Kronika vseh odločitev je v [Odločitvah](Odlocitve.md), neznane besede (PR, CI, zlati nabor …) so v
[Slovarju](Slovar.md). Repozitorij je javen, zato tu ni navodil o osebnih stvareh, cenah posameznih paketov in
Claudovih omejitvah porabe.

## Odločanje in združevanje

| Navodilo | Od | Vir |
|---|---|---|
| Vsako odločitev dobiš takoj, ko obstaja, s priporočilom: združitve na kartici (razen preverjenih popravkov kode in B1a), ostalo na kartici ali kot oštevilčen seznam; največ 4 vprašanja | 15. 11. in 1. 12. 2026 | B2, B3 |
| Manj kartic: preverjen popravek kode (neodvisen pregled, najdbe popravljene, CI popolnoma zelen) nit združi sama. Na tvoji kartici ostanejo videz, vsebina, cene, plačila in vse, kar gre k ljudem ali javno; po razlagi koordinatorja tudi nove funkcije, poziv inštruktorja, osebni podatki, računi in varnost | 30. 12. 2026 | kartica »Limit in manj kartic«, [Koordinacija](../koordinacija.md) §4 |
| Vsak tvoj ukaz dobijo vse niti obeh profilov: nit ga isti dan vpiše v živi del plošče (po razlagi koordinatorja trajna navodila, ne posamezna opravila) | 30. 12. 2026 | klepet projekta, [Koordinacija](../koordinacija.md) §1 |
| Nič ne gre k ljudem ali javno brez tvoje kartice (nočna objava združenega na evklid.app gre po [Posodobitvah](../posodobitve.md)) | 25. 11. 2026 | B1, B11 |
| Izjema: sprememba, ki samo pospeši ali poceni in ne spremeni delovanja, sme brez kartice (s pregledi po [Pregledu](../pregled.md), popolnoma zelenim CI, meritvijo prej in potem ter enako ali boljšo pokritostjo s testi) | 1. 12. 2026 | B1a |
| Kalkulator ima eno nit; preverjen popravek se združi brez kartice (razlaga koordinatorja), nova funkcija na tvoji kartici | 24. 11. in 30. 12. 2026 | CLAUDE.md, B34 |
| Vsako področje ima enega lastnika; drugi mu pošljejo najdbo | 1. 12. 2026 | B34, [Koordinacija](../koordinacija.md) |
| Ničesar ne pošlji ljudem ali javno brez tebe; ključe vpišeš sam | 10. 11. 2026 | B22 |
| Vsak PR, ki ga nit odpre, takoj spremlja (CI, komentarji) in sproti popravlja | 1. 12. 2026 | B4 |
| Pred nalogo preveri, na čem delajo druge niti; ne podvajaj opravljenega dela in obstoječih funkcij | 26. 11. in 1. 12. 2026 | B40 |

## Kakovost in pregledi

| Navodilo | Od | Vir |
|---|---|---|
| Vsaka sprememba trikrat pregledana; majhen popravek avtomatski prehod in en pregledovalec; denar, stroški AI, računi, osebni podatki, poziv inštruktorja in vsebina vedno dva pregledovalca | 29. 10. in 4. 11. 2026 | B6, [Pregled](../pregled.md) |
| Vsak popravek ima regresijski test; zelen CI ni dokaz pravilnosti | 1. 12. 2026 | B8 |
| Napaka s posnetka: posnetek zaslona pomeni naročilo popravka do odprtega PR (ne velja za varnost, tuje področje, poziv, vsebino, denar in osebne podatke); vedno najprej ponovitev; preizkus na telefonu in računalniku; P0/P1 v živo in potrditev ChatGPT; napaka inštruktorja gre niti inštruktorja za zlati nabor | 21. 12. 2026 | [Napaka s posnetka](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/napaka-s-posnetka/SKILL.md) |
| Kakovost in zanesljivost obstoječega pred novimi funkcijami | 26. 11. 2026 | B29 |
| Prednost: inštruktor, matematična pravilnost, kalkulator, Vadnica, matura, UX na telefonu, računalniku in iPadu | 1. 12. 2026 | B31 |
| Zamrznjeno razen popravkov: mednarodni izpiti, zamrznjeni jeziki, aplikacija Expo, igre | 1. 12. 2026 | B30 |
| Odmrznjeno: Lean; 3D svet (modeli, atlas, mikroskop), najprej najšibkejši modeli, cilj čim večja natančnost; laboratorij se nadaljuje. Vsaka združitev na tvoji kartici | 7., 22. in 24. 12. 2026 | B30, [3D](../3d.md), #994, #1669 |
| Inštruktor nikoli ne potrdi napačnega in ne zavrne pravilnega koraka | 1. 11. 2026 | B20 |
| Inštruktor: največ 50 besed (izjemoma 150, skrajno 300, daljše le s »Podrobno razlago«); predlaga pot, izbere učenec; vedno sme dobiti neposreden odgovor | 26. in 27. 11. 2026 | B18 |
| Besedila za stisko in nujno pomoč napišeš ali potrdiš ti | | B17 |
| »Preverjeno« ima en pomen; učenec in poročila poznajo samo štiri stopnje: Preverjeno, Delno preverjeno, Ni preverjeno, Napačno | 21. 12. 2026 | B19, [Preverjanje](../preverjanje.md) |
| Lekcije pišeta in pregledujeta samo Opus ali Fable | 29. 10. 2026 | B21, CLAUDE.md |
| Sprememba poziva inštruktorja: dva pregleda, meritev z zlatim naborom (3 zagoni prej in 3 potem) in tvoja kartica | 1. 12. 2026 | B16 |

## Videz in uporaba

| Navodilo | Od | Vir |
|---|---|---|
| Vsak klik odpre takoj | 15. 11. 2026 | B32 |
| Nič se ne pomika vstran: formula se prilagodi širini zaslona (najprej se pomanjša, nato zloži v več vrstic); brez malih drsnikov s puščicama ▲▼ | 4. in 12. 11. 2026 | B32 |
| Drsniki: korak 1/10.000, prikaz na 2 decimalki, cela števila samo kjer je treba | 12. 11. 2026 | |
| Vse platforme enak videz in delovanje; kar zna splet, zna aplikacija | 1. in 4. 11. 2026 | B32 |
| Ležeč iPad in večji zasloni na dotik: postavitev kot na računalniku | 10. 12. 2026 | #1483 |
| Na zaslonih na dotik samo Evklidova tipkovnica, sistemska samo pri prijavi | 1. 11. 2026 | [Oblikovanje](../oblikovanje.md) |
| Obstoječi vmesnik izboljšaj, novega ne dodajaj | 26. 11. 2026 | B32 |
| Novi ali spremenjeni prevodi samo v 6 živih jezikih | 24. 11. 2026 | CLAUDE.md |

## Objava

| Navodilo | Od | Vir |
|---|---|---|
| Objava samo ponoči med 3. in 5. uro, za vse niti obeh profilov; `[nujno]` takoj; hitra vrnitev na prejšnjo različico. | 10. 12. 2026, za vse potrjeno 29. 12. 2026 | B10, [Posodobitve](../posodobitve.md) |

## Denar in stroški

| Navodilo | Od | Vir |
|---|---|---|
| Brez tebe se ne porabi noben denar; vsaka plačana meritev ima trdo mejo | 10. 11. 2026 | B14 |
| Marža vsaj 75 %, cene samo na kartici, brez mikrotransakcij | 6. 11. 2026 | B13 |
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
| Slovensko, kratko in preprosto | 10. 11. 2026 | B39 |
| Pri vsaki meritvi piše »večje je boljše« ali »manjše je boljše« ali pričakovana vrednost | 3. 12. 2026 | |
| Meritve z velikostjo vzorca, imenovalcem in 95-% intervalom | 26. 11. 2026 | B41 |
| Posnetki zaslona so vedno priloženi neposredno v sporočilu v niti | 12. 11. 2026 | |
| Videi za omrežja so vedno pravi posnetki Evklida | 3. 12. 2026 | |
| Dokazi, ne domneve; povej, česa nisi preveril | 1. 12. 2026 | B40 |

## Zasebnost

| Navodilo | Od | Vir |
|---|---|---|
| Ime otroka nikoli k ponudniku AI; meritve samo anonimne ali psevdonimizirane, posebno varstvo mladoletnih | 26. 11. 2026 | B18, B23, B24 |

## Razvojna orodja

| Navodilo | Od | Vir |
|---|---|---|
| Privzeto Sonnet 5.6; Opus 5.6 za 3D, lekcije in drugo vsebino, matematiko in preglede. Modeli, ki jih kliče aplikacija, se s tem ne spremenijo | 22. 12. 2026 | B15c |
| Fakultetne lekcije: najprej 237 tem, ki so v vsaj 5 programih (piše jih samo koordinator B); raven vsaj kot sedanje, dokazi Lean in skice sproti, primeri iz stroke študentov | 24. 12. 2026 | [navodila za pomočnike](../fakultetne-lekcije-navodila.md) |
| Največ 2 pomočnika (agenta) naenkrat na nit | 29. 12. 2026 | B15d |
| ChatGPT je recenzent, ne avtor; njegova recenzija ni obvezna in ne šteje kot pregled | 8. 12. 2026 | B37 |
| Wiki za razvoj (Obsidian in iPad); niti vpisujejo trajne odločitve v [Odločitve](Odlocitve.md) | 20. 12. 2026 | CLAUDE.md |
| Tedenski pregled izboljšav delovnega toka vsak ponedeljek, vsak predlog na kartici | 20. 12. 2026 | [Procesi](Procesi.md) |
| Nočni preizkus z navideznimi datumi (teče od združitve #1576, pred 31. 12.) | 20. 12. 2026 | #1576 |

## Ne velja več

| Prej | Zamenjano z |
|---|---|
| Nič se ne združi v main brez tvoje kartice (25. 11.); kalkulator samo na kartici (24. 11.); »izboljšave v kodi … sam odpraviš in združiš« samo v wikiju (22. 12.) | Manj kartic (30. 12. 2026) |
| Nit sme navaden PR po enem pregledu in zelenem CI združiti sama (10. 11.) | B1: združitev samo na kartici (25. 11.) |
| Izjema za koordinatorja B: objava takoj po zelenih testih (»Ignoriraj prepoved objav«, 10. 12.) | nočna objava velja za vse (29. 12.) |
| Objava takoj po zelenih testih (24. 11.) | objava samo ponoči (od 10. 12.) |
| Največ 2 agenta na nit (do 7. 12.) | B15a: največ en pomočnik naenkrat, več samo na tvojo prošnjo |
| Največ en pomočnik naenkrat, več samo na tvojo prošnjo (7. 12.) | B15b: brez omejitve števila pomočnikov (21. 12.) |
| Brez omejitve števila pomočnikov (21. 12.), pri fakultetnih lekcijah čim več (24. 12.) | B15d: največ 2 naenkrat na nit (29. 12.) |
| 3D, atlas, mikroskop in laboratorij zamrznjeni (1. 12.) | odmrznjeni (22. in 24. 12.) |
| Sonnet samo za mehansko delo (7. 12.) | B15c: Opus 5.6 za 3D, vsebino in preglede, Sonnet 5.6 za običajno programiranje (22. 12.) |
| ChatGPT kot revizor (njegove najdbe so šle v register AUDIT) | B37: ChatGPT je recenzent, ne avtor (8. 12.) |
| Ena koordinacijska nit na profil prejme vse odločitve (25. 11.) | odločitve so v lastniških nitih, na njihovih karticah (od 1. 12., B33) |
| Pilot s 4. letnikom (11. 11.) | B25: samo polnoletni kandidati za maturo (25. 11.) |
| Sprememba poziva: en zagon meritve (21. 11.) | B16: trije zagoni prej in trije potem (1. 12.) |
| Vse zadržano delo odmrznjeno (25. 11.) | B30: zamrznitev (1. 12.), Lean odmrznjen 7. 12. |
| Konec pilota 15. 12. 2026 | 31. 1. 2027 |
| Štirje statusi formalno dokazano, računsko preverjeno, nepreverjeno, preverjanje ni uspelo (25. 11.) | štiri stopnje Preverjeno, Delno preverjeno, Ni preverjeno, Napačno (21. 12.) |

## Kako se ta stran posodablja

Ko j da novo stalno navodilo, ga nit v istem PR vpiše sem (in v Kako odloča j), zamenjano premakne v »Ne velja več«,
odločitev pa doda v [Odločitve](Odlocitve.md).

## Glej tudi

- [Koordinacija](../koordinacija.md): lastništvo datotek in kaj sme nit sama
- [Odločitve](Odlocitve.md): kdaj je bilo kaj odločeno
- [Pot spremembe](Pot-spremembe.md): kje v poti spremembe pride tvoja kartica
