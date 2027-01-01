# Trenutno stanje

> [!info] Samodejna stran, ne urejaj je ročno
> Kdo kaj dela, kaj čaka j in kaj ustavlja delo. Skript `scripts/spomin/zivo.mjs` (`node scripts/spomin.mjs osvezi`), `main` na `499e281ea6`. Vsebina nazadnje spremenjena: 2027-01-01 15:46 UTC.

- **Niti z zapisom:** 13, od tega zastarelih (dejavna, zapis starejši od 48 ur): 0 (manjše je boljše, cilj 0).
- **Čaka j:** 4. **Blokade:** 1. **Odprte napake P0/P1:** 0 / 7 (manjše je boljše, cilj 0).
- **Objava:** na evklid.app teče `9b6f123ded50`. **Odprtih PR:** 25.

## Združeno, a še ne objavljeno

- Osem popravkov: angleški učbenik, vzporednice, datum cilja, dva zavihka pole, ustno (AUDIT-401, 407, 408, 411, 412, 415–417) (#1745)
- Skener brez SymPy: dotikalna ničla v racionalni neenačbi (AUDIT-404), podkoračitev ni ničla eksponentne enačbe (AUDIT-418) (#1750)
- Paket brez povezave se oceni v jeziku ob izdaji (AUDIT-406) (#1746)
- Kalkulator: AUDIT-409, 410, 413, 414, 419 (#1748)
- Zvezek: enote pri e-zapisu pod −20 in znak mikro s tipkovnice (AUDIT-405) (#1747)

## Niti

| Nit | Stanje | Zdaj | Naslednji korak | Zapis |
|---|---|---|---|---|
| [Vzpostavi revizijski PR za ChatGPT](niti/vzpostavi-revizijski-pr-za-chatgpt.md) | DEJAVNA | Vseh 17 napak iz kartic j 1. 1. 2027 (AUDIT-401, 404–419) je združenih: #1745, #1746 (nov stolpec offline_issued.lang), #1747, #1748, #1750. V registru so PRIPRAVLJENO. #1749 … | 2. 1. po nočni objavi preveri 401 in 404–419 na evklid.app in jih zaključi; preberi #539 po 8272934713 in #934 po 8261748733; kartica j za nenaročene AUDIT-420–424. | 2027-01-01 15:46Z |
| [Popravi napake v kalkulatorju (AUDIT-271–276, 301)](niti/popravi-napake-v-kalkulatorju-audit-271-276-301.md) | DEJAVNA | nič ne teče | čakam nove odobrene najdbe iz niti revizije | 2027-01-01 15:07Z |
| [Naredi zvezek, ki bere in riše natančno](niti/naredi-zvezek-ki-bere-in-rise-natancno.md) | PREMOR | AUDIT-405 ZDRUŽEN: PR #1747 squash 0d338f57 (21/21, pregled OK); SHA poslan niti revizije. AUDIT-420/421 (vpisala nit revizije) nista naročeni, ne popravljam. | Čakam novo nalogo; odprto: j kartica spor na tabli (združi/kopija), 8 najdb AUDIT-305 neskončne table čaka. | 2027-01-01 14:54Z |
| [UI/UX](niti/ui-ux.md) | DEJAVNA | Meritev Sonneta 5.6 stoji: zagon 53108696731 (1. 1. 2027) padel, dobroimetje API porabljeno (block.creditOut), ocenjenih 0/20, dejanski strošek 0 $, knjiga je zaračunala mejo 1,5 … | j napolni dobroimetje API in napiše »napolnjeno«; nato vseh 24 delov od začetka (sha 9b6f123d ali novejši main, isti za vse), meja skupaj 36 $ | 2027-01-01 07:47Z |
| [Prevedi cel Evklid v angleščino](niti/prevedi-cel-evklid-v-anglescino.md) | DEJAVNA | KONČANO. Nočna objava 1. 1. uspela: evklid.app teče na 9b6f123ded (#1741, #1743). Vsi poteki PR #1743 zeleni; na main je rdeča samo Straža od 1. 1. 00:22 UTC (inštruktor AI: … | Nič. Nova ali spremenjena lekcija dobi prevod v istem PR (docs/prevodi.md). | 2027-01-01 04:30Z |
| [Popravi nezanesljive teste v CI](niti/popravi-nezanesljive-teste-v-ci.md) | PREMOR | #1740 je združen 31. 12. 2026 (main 3bd1c842f), pred združitvijo 21 preizkusov zelenih brez ponovitve, neodvisen pregled opravljen, najdbe popravljene. AUDIT-390: zastoj nastane … | 6. 1. 2027 ob 9:00 ponovi meritev ponovitev testov na PR-jih, združenih po #1702 (cilj pod 10 %, manjše je boljše; izhodišče 54 %), izid zapiši v docs/wiki/Preizkusi.md. | 2026-12-31 12:19Z |
| [Vzpostavi trajni projektni spomin Evklida](niti/vzpostavi-trajni-projektni-spomin-evklida.md) | DEJAVNA | Tedenski pregled 31. 12. končan: #1738 združen (b84e8305e), spletni wiki osvežen | Četrtek 7. 1. 2027 (10.47): tedenski in mesečni pregled s preizkusom izgube konteksta | 2026-12-31 11:13Z |
| [Prevzemi delo profila B](niti/prevzemi-delo-profila-b.md) | DEJAVNA | #1698 (manj kartic) je združen; odprtega dela ni | Ob novem trajnem navodilu j ga zapiši z ukazom odlocitev (velja takoj za oba profila); 6. 1. ob 9.00 naslednji tedenski krog 3D kosti (#587, NE ZDRUŽI) | 2026-12-31 09:55Z |
| [Izboljšaj 3D modele laboratorija in atlasa](niti/izboljsaj-3d-modele-laboratorija-in-atlasa.md) | DEJAVNA | AUDIT-389 popravljen, PR #1732 združen 31. 12.; objava v noči na 1. 1. | 7. korak načrta (črevo, želodec, uho), ko koordinator potrdi prostor v dnevni meji | 2026-12-31 09:11Z |
| [Koordinator profila B](niti/koordinator-profila-b.md) | DEJAVNA | pravilnost za kvantni-plini, kristalne-strukture, linearna-vezja, izmenicni-tok; #1726 (8 dokazov Lean) čaka CI in kartico j | AUDIT-371 in zaokroževanja: popravek, pregled, kartica; štiri lekcije v preverjanju: skici, pregled, branje, objava; para 10 in 11 | 2026-12-31 05:18Z |
| [Naredi wiki za razvoj Evklida](niti/naredi-wiki-za-razvoj-evklida.md) | PREMOR | Do združitve PR projektnega spomina ne spreminja docs/wiki in scripts/wiki* | Ponedeljkov pregled izboljšav; po združitvi prevzame objavo spletnega wikija ob spremembah | 2026-12-30 05:20Z |
| [Dokončaj modularizacijo in varnost strežnika](niti/dokoncaj-modularizacijo-in-varnost-streznika.md) | PREMOR | Pet odprtih PR (#1422, #1423, #1426, #1427, #1471) miruje; ali so še združljivi z main: NEPREVERJENO | Lastnik ali koordinator naj odloči: uskladiti z main ali zapreti | 2026-12-30 05:09Z |
| [Priklopi ChatGPT-jevo jedro k sodbi SymPy](niti/priklopi-chatgpt-jevo-jedro-k-sodbi-sympy.md) | PREMOR | Premor zaradi dnevne meje porabe. 16 od 36 novih lekcij ima dokaze na veji (ed584848a), brez PR in brez pregledov | Ko koordinator sprosti porabo: dva neodvisna pregleda teh 16 lekcij, nato drugih 12 (mehanika, elektromagnetizem, optimizacija, organska kemija) | 2026-12-30 05:09Z |

## Zadnje odločitve

- 30. 12. 2026 [ADR-000167](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000167.md) Prevod v angleščino gre na evklid.app takoj po združitvi, brez čakanja na noč
- 30. 12. 2026 [ADR-000163](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000163.md) Nov videz sloga Čist: »Globina« s 3D ikonami
- 30. 12. 2026 [ADR-000165](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000165.md) Za prevod v angleščino omejitev pomočnikov ne velja
- 30. 12. 2026 [ADR-000164](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000164.md) Prevod celega Evklida v angleščino je prednostna naloga
- 24. 12. 2026 [ADR-000139](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000139.md) Sedanji videz in navigacija ostaneta
- 30. 12. 2026 [ADR-000162](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000162.md) Popraviti šest najslabših testov in zastoje pri namestitvi brskalnikov v CI
- 30. 12. 2026 [ADR-000161](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000161.md) Najdbo P0 ali P1 zapre neodvisen pregledovalec, ne ChatGPT
- 26. 11. 2026 [ADR-000160](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000160.md) Druga faza pilota: možnost primerjalne skupine
- 26. 11. 2026 [ADR-000159](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000159.md) Postopno uvajanje v produkcijo in hitra vrnitev
- 26. 11. 2026 [ADR-000158](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000158.md) Zunanji varnostni pregled pred javno komercialno objavo

Podrobno: [aktivne naloge](AKTIVNE-NALOGE.md), [blokade](BLOKADE.md), [odprte odločitve](ODPRTE-ODLOCITVE.md), [opozorila](OPOZORILA.md); [veljavna navodila](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/Navodila.md), [začni tukaj](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/spomin/ZACNI-TUKAJ.md).
