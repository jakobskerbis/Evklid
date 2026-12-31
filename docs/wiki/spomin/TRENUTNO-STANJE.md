# Trenutno stanje

> [!info] Samodejna stran, ne urejaj je ročno
> Kdo kaj dela, kaj čaka j in kaj ustavlja delo. Skript `scripts/spomin/zivo.mjs` (`node scripts/spomin.mjs osvezi`), `main` na `9b6f123ded`. Vsebina nazadnje spremenjena: 2026-12-31 16:56 UTC.

- **Niti z zapisom:** 13, od tega zastarelih (dejavna, zapis starejši od 48 ur): 0 (manjše je boljše, cilj 0).
- **Čaka j:** 4. **Blokade:** 1. **Odprte napake P0/P1:** 0 / 7 (manjše je boljše, cilj 0).
- **Objava:** na evklid.app teče `cb25f15c5a92`. **Odprtih PR:** 24.

## Združeno, a še ne objavljeno

- Angleščina: 6 novih lekcij fizike; dokazi Lean po popravkih lekcij; ci-stanje loči poteke (#1743)
- Kalkulator: ostanki AUDIT-273, 301, 322, 324, 325, 329 (#1742)
- Vsebina: popravljene napake v 27 lekcijah, 7 polah in nalogah (sl in en) (#1741)
- Test menjave service workerja: brez zastoja, ki ga povzroči razhroščevalnik (AUDIT-390) (#1740)
- Prevodi: zastarel angleški prevod z drugim odstopanjem ali enoto se ne pokaže (#1739)
- Projektni spomin: tedenski pregled 31. 12. in --pr samo s številkami (#1738)
- Učbenik: pomen črk po nalogah v vadbeni poli; odstotek v Napredku; a/b pri 2e-3 (AUDIT-396, 398, 400) (#1735)

## Niti

| Nit | Stanje | Zdaj | Naslednji korak | Zapis |
|---|---|---|---|---|
| [Prevedi cel Evklid v angleščino](niti/prevedi-cel-evklid-v-anglescino.md) | DEJAVNA | #1741 in #1743 združena 31. 12.; vsi prevodi (manjka 0) in popravki izvirnikov so na main. | 1. 1. zjutraj preveri, da je nočna objava uspela (healthz/stanje) in da je main zelen; nato zaključi nit | 2026-12-31 16:56Z |
| [Popravi napake v kalkulatorju (AUDIT-271–276, 301)](niti/popravi-napake-v-kalkulatorju-audit-271-276-301.md) | DEJAVNA | nič ne teče | čakam nove odobrene najdbe iz niti revizije | 2026-12-31 16:36Z |
| [Popravi nezanesljive teste v CI](niti/popravi-nezanesljive-teste-v-ci.md) | PREMOR | #1740 je združen 31. 12. 2026 (main 3bd1c842f), pred združitvijo 21 preizkusov zelenih brez ponovitve, neodvisen pregled opravljen, najdbe popravljene. AUDIT-390: zastoj nastane … | 6. 1. 2027 ob 9:00 ponovi meritev ponovitev testov na PR-jih, združenih po #1702 (cilj pod 10 %, manjše je boljše; izhodišče 54 %), izid zapiši v docs/wiki/Preizkusi.md. | 2026-12-31 12:19Z |
| [Vzpostavi trajni projektni spomin Evklida](niti/vzpostavi-trajni-projektni-spomin-evklida.md) | DEJAVNA | Tedenski pregled 31. 12. končan: #1738 združen (b84e8305e), spletni wiki osvežen | Četrtek 7. 1. 2027 (10.47): tedenski in mesečni pregled s preizkusom izgube konteksta | 2026-12-31 11:13Z |
| [Vzpostavi revizijski PR za ChatGPT](niti/vzpostavi-revizijski-pr-za-chatgpt.md) | DEJAVNA | Vseh deset napak iz kartice j 31. 12. (AUDIT-389, 391, 393–400) je združenih: #1732, #1734, #1735, #1736. V register so vpisane kot PRIPRAVLJENO. AUDIT-390 je znova odprt, … | 1. 1. po nočni objavi preveri 387, 389, 391 in 393–400 na evklid.app in jih zaključi v registru; preberi nove komentarje na #539 (po 8244037604) in #934 (po 8232332390). Nova, … | 2026-12-31 11:06Z |
| [Naredi zvezek, ki bere in riše natančno](niti/naredi-zvezek-ki-bere-in-rise-natancno.md) | PREMOR | Odprtega dela ni; popravki pretvornika enot iz revizije so združeni | Čaka novo najdbo ali naročilo j | 2026-12-31 09:55Z |
| [Prevzemi delo profila B](niti/prevzemi-delo-profila-b.md) | DEJAVNA | #1698 (manj kartic) je združen; odprtega dela ni | Ob novem trajnem navodilu j ga zapiši z ukazom odlocitev (velja takoj za oba profila); 6. 1. ob 9.00 naslednji tedenski krog 3D kosti (#587, NE ZDRUŽI) | 2026-12-31 09:55Z |
| [Izboljšaj 3D modele laboratorija in atlasa](niti/izboljsaj-3d-modele-laboratorija-in-atlasa.md) | DEJAVNA | AUDIT-389 popravljen, PR #1732 združen 31. 12.; objava v noči na 1. 1. | 7. korak načrta (črevo, želodec, uho), ko koordinator potrdi prostor v dnevni meji | 2026-12-31 09:11Z |
| [Prenovi vizualne elemente Evklida](niti/prenovi-vizualne-elemente-evklida.md) | DEJAVNA | #1717 (AUDIT-387) združen 31. 12. 2026; #1714 je v živo. | 1. 1. po 5. uri preveri #1717 na evklid.app, izid v enem stavku pošlji niti revizije ChatGPT (AUDIT-387), sporoči j in zapri nit. | 2026-12-31 06:17Z |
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
