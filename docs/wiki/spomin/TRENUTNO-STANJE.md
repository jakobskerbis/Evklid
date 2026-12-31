# Trenutno stanje

> [!info] Samodejna stran, ne urejaj je ročno
> Kdo kaj dela, kaj čaka j in kaj ustavlja delo. Skript `scripts/spomin/zivo.mjs` (`node scripts/spomin.mjs osvezi`), `main` na `4dfde2e24e`. Vsebina nazadnje spremenjena: 2026-12-31 01:42 UTC.

- **Niti z zapisom:** 14, od tega zastarelih (dejavna, zapis starejši od 48 ur): 0 (manjše je boljše, cilj 0).
- **Čaka j:** 5. **Blokade:** 1. **Odprte napake P0/P1:** 0 / 9 (manjše je boljše, cilj 0).
- **Objava:** na evklid.app teče `400e7a4b9a07`. **Odprtih PR:** 24.

## Združeno, a še ne objavljeno

- Test izbire delov v atlasu: lažji nabor modelov, da ne poteče čas v CI (#1724)
- Test AUDIT-388 ni več odvisen od hitrosti računalnika (#1722)
- Znanstveni kalkulator: sistem ne zaokroži necele rešitve, zgodovina pokaže vneseno število, bralnik loči √(4·9) od √(4)·9 (AUDIT-384–386) (#1721)
- AUDIT-382, 383: neizmerjene lekcije v meritvi natančnosti, kartice s fakulteto (#1718)
- Laboratorij: gumb za fotografije pri magneziju preklopi, kar je na sliki (AUDIT-388) (#1720)
- Zvezek: število v e-zapisu pred enoto (AUDIT-381) (#1719)
- Videz »Globina«: mehke sence in 3D ikone (#1714)
- Vadnica: »3x^2 a« ni več pravilen odgovor 3 (AUDIT-378) (#1716)
- AUDIT-380, 375, 377, 379: vaje ob odjavi, teme v igrah, formule med pisanjem, skica Spin (#1715)
- Laboratorij: fotografski prikaz za pet poskusov (galvanski člen, slina, energija, hitrost, elektroliza) (#1669)
- Atlas telesa: prava tkiva, zaobljene kosti in novo tanko črevo (#1677)
- AUDIT-330 (ostanek): odjava vpraša, preden izbriše neshranjen odgovor iz učbenika (#1713)
- Znanstveni kalkulator: odvod v točki zavrne majhen vogal in sprejme x + 10¹² (ostanek AUDIT-323) (#1712)
- Učbenik: gumb za test predznanja je na telefonu višje, ne pod krogi (UX-197, #1633) (#1706)
- Vadnica: »3=4« ni več pravilen odgovor 3 (ostanek AUDIT-327) (#1711)
- Skener: zapis z oklepajem (0.(6)) ne dobi lokalne oznake Preverjeno (ostanek AUDIT-326) (#1710)
- AUDIT-360 (ostanek): odkljukani sklopi testa vrnejo pripravo na privzete (#1708)
- Kalkulator: 11 srednjih napak iz revizije (AUDIT-340–349, 351) (#1709)
- Trajni projektni spomin: register odločitev, delovni zapisi, samodejni wiki (j, 30. 12.) (#1705)
- Vadnica, igre, dnevna uganka, zapiski in ustno (AUDIT-353–356, 358, 361, 364) (#1701)
- Izrez pole, poročilo o pilotu, točne ničle in ovojnica v skici (AUDIT-249, 352, 365, 366) (#1696)
- Nezanesljivi testi in namestitev brskalnikov v CI; napis med čakanjem na počasni napravi (#1702)
- Kalkulator: neznanka z indeksom, natipkana pretvorba enot, ostanek števila v odgovoru (AUDIT-338, 274, 327) (#1704)
- Skener: periodična decimalna števila (AUDIT-326), območje v neenačbah (AUDIT-328), decimalni imenovalec in potenca pred ulomkom (AUDIT-337, 339), zaporedje …
- Priprava na test, urnik in uvoz PowerPointa (AUDIT-357, 359, 360, 362, 363, 373) (#1697)
- Fizika UL FMF: kvantna mehanika (4 lekcije) (#1700)
- Pravila: manj kartic in vsak ukaz j za vse profile (j, 30. 12.) (#1698)
- Kalkulator: izpis regresije z letnicami in tangenta brez odvoda (AUDIT-275 ostanek, AUDIT-323) (#1680)

## Niti

| Nit | Stanje | Zdaj | Naslednji korak | Zapis |
|---|---|---|---|---|
| [Popravi nezanesljive teste v CI](niti/popravi-nezanesljive-teste-v-ci.md) | DEJAVNA | #1702 združen. #1723 (preveri-aplikacijo okna, geslo-racuna, povabi-brskalnik) pregledan, najdbe popravljene, usklajen z main (864dd185), čaka zelen CI | Ko je CI zelen: squash #1723. 6. 1. 2027 ponovi meritev ponovitev testov samo na PR-jih po #1702 (cilj pod 10 % PR-jev, manjše je boljše; izhodišče 54 %) | 2026-12-31 01:42Z |
| [Izboljšaj 3D modele laboratorija in atlasa](niti/izboljsaj-3d-modele-laboratorija-in-atlasa.md) | DEJAVNA | PR #1724 združen (samo test), CI zelen v prvem poskusu; čakam nočno objavo | 31. 12. ob 5:20 preveri atlas, laboratorij in gumb pri magneziju v živo, sporoči j in zaključi nit | 2026-12-31 01:41Z |
| [Popravi napake v kalkulatorju (AUDIT-271–276, 301)](niti/popravi-napake-v-kalkulatorju-audit-271-276-301.md) | DEJAVNA | nič ne teče | AUDIT-273 ostanek, 322, 324, 329, 325, 301 ostanek | 2026-12-30 21:35Z |
| [Prenovi vizualne elemente Evklida](niti/prenovi-vizualne-elemente-evklida.md) | DEJAVNA | AUDIT-387, PR #1717: pregledan (2), CI na 28e3ab67 zelen, usklajen z main (#1718) in znova v CI. CodeQL opozorilo 347 (srednje) čaka karto j. | Ko j odgovori na kartico in je CI zelen: squash #1717, SHA v nit revizije; 31. 12. po 5. uri preveri evklid.app (#1714, #1717). | 2026-12-30 21:00Z |
| [Vzpostavi revizijski PR za ChatGPT](niti/vzpostavi-revizijski-pr-za-chatgpt.md) | DEJAVNA | 31. 12. zjutraj preveri na evklid.app popravke 330–388 in zapri najdbe po glavi registra; čaka SHA za 384–386 (kalkulator) in 387 (#1717) | 31. 12. zjutraj preveri popravke na evklid.app in zapri najdbe po pogojih iz glave registra; preveri nove komentarje na #539 in #934 | 2026-12-30 20:59Z |
| [Prevedi cel Evklid v angleščino](niti/prevedi-cel-evklid-v-anglescino.md) | DEJAVNA | popis in orodje za prevod | orodje za izločanje besedil, nato vzporedni prevod po sklopih | 2026-12-30 20:08Z |
| [Izboljšaj UI/UX po celem Evklidu](niti/izboljsaj-ui-ux-po-celem-evklidu.md) | DEJAVNA | Čaka na nočni zagon v WebKitu (matrika-nocna) in nočno objavo | 31. 12. preveri, ali je nocni-preveri (telefon-webkit) zelen in ali se je #1633 sama zaprla; nato KONČANA | 2026-12-30 08:41Z |
| [Vzpostavi trajni projektni spomin Evklida](niti/vzpostavi-trajni-projektni-spomin-evklida.md) | DEJAVNA | #1705 združen (1fa0f7a0f), tok spomin.yml deluje na main (zagon 52702315402), wiki objavljen, #1689 zaprt, živa tabla skrčena | končno poročilo j; nato tedensko vzdrževanje ob četrtkih | 2026-12-30 07:24Z |
| [Naredi skener zanesljiv](niti/naredi-skener-zanesljiv.md) | DEJAVNA | #1695 je združen (dc4b874ee); odprt #1710 (ostanek AUDIT-326) | Združi #1710 ob zelenem CI po vrsti s table; lastnik zapis preveri in dopolni | 2026-12-30 07:23Z |
| [Naredi wiki za razvoj Evklida](niti/naredi-wiki-za-razvoj-evklida.md) | PREMOR | Do združitve PR projektnega spomina ne spreminja docs/wiki in scripts/wiki* | Ponedeljkov pregled izboljšav; po združitvi prevzame objavo spletnega wikija ob spremembah | 2026-12-30 05:20Z |
| [Naredi zvezek, ki bere in riše natančno](niti/naredi-zvezek-ki-bere-in-rise-natancno.md) | PREMOR | Odprtega dela ni; s spremembo skenerja v evklid-racun.js (#1695) se strinja | Po združitvi #1695 preveri Zvezek; sicer čaka novo naročilo j | 2026-12-30 05:20Z |
| [Dokončaj modularizacijo in varnost strežnika](niti/dokoncaj-modularizacijo-in-varnost-streznika.md) | PREMOR | Pet odprtih PR (#1422, #1423, #1426, #1427, #1471) miruje; ali so še združljivi z main: NEPREVERJENO | Lastnik ali koordinator naj odloči: uskladiti z main ali zapreti | 2026-12-30 05:09Z |
| [Prevzemi delo profila B](niti/prevzemi-delo-profila-b.md) | DEJAVNA | #1698 (manj kartic) je združen; odprtega dela ni | Ob novem trajnem navodilu j ga zapiši (do združitve orodij v živi del); ob spremembi stanja P1 posodobi pilot-pripravljenost | 2026-12-30 05:09Z |
| [Priklopi ChatGPT-jevo jedro k sodbi SymPy](niti/priklopi-chatgpt-jevo-jedro-k-sodbi-sympy.md) | PREMOR | Premor zaradi dnevne meje porabe. 16 od 36 novih lekcij ima dokaze na veji (ed584848a), brez PR in brez pregledov | Ko koordinator sprosti porabo: dva neodvisna pregleda teh 16 lekcij, nato drugih 12 (mehanika, elektromagnetizem, optimizacija, organska kemija) | 2026-12-30 05:09Z |

## Zadnje odločitve

- 30. 12. 2026 [ADR-000166](cakajo/ADR-000166.md) Samo 30. 12. 2026: omejitev na 2 pomočnika ne velja v nobeni niti
- 30. 12. 2026 [ADR-000165](cakajo/ADR-000165.md) Za prevod v angleščino omejitev pomočnikov ne velja
- 30. 12. 2026 [ADR-000164](cakajo/ADR-000164.md) Prevod celega Evklida v angleščino je prednostna naloga
- 30. 12. 2026 [ADR-000163](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000163.md) Nov videz sloga Čist: »Globina« s 3D ikonami
- 24. 12. 2026 [ADR-000139](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000139.md) Sedanji videz in navigacija ostaneta
- 30. 12. 2026 [ADR-000162](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000162.md) Popraviti šest najslabših testov in zastoje pri namestitvi brskalnikov v CI
- 30. 12. 2026 [ADR-000161](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000161.md) Najdbo P0 ali P1 zapre neodvisen pregledovalec, ne ChatGPT
- 26. 11. 2026 [ADR-000160](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000160.md) Druga faza pilota: možnost primerjalne skupine
- 26. 11. 2026 [ADR-000159](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000159.md) Postopno uvajanje v produkcijo in hitra vrnitev
- 26. 11. 2026 [ADR-000158](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000158.md) Zunanji varnostni pregled pred javno komercialno objavo

Podrobno: [aktivne naloge](AKTIVNE-NALOGE.md), [blokade](BLOKADE.md), [odprte odločitve](ODPRTE-ODLOCITVE.md), [opozorila](OPOZORILA.md); [veljavna navodila](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/Navodila.md), [začni tukaj](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/spomin/ZACNI-TUKAJ.md).
