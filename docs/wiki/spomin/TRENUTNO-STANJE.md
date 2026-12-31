# Trenutno stanje

> [!info] Samodejna stran, ne urejaj je ročno
> Kdo kaj dela, kaj čaka j in kaj ustavlja delo. Skript `scripts/spomin/zivo.mjs` (`node scripts/spomin.mjs osvezi`), `main` na `6f13cd5aa2`. Vsebina nazadnje spremenjena: 2026-12-31 08:49 UTC.

- **Niti z zapisom:** 15, od tega zastarelih (dejavna, zapis starejši od 48 ur): 0 (manjše je boljše, cilj 0).
- **Čaka j:** 5. **Blokade:** 1. **Odprte napake P0/P1:** 0 / 7 (manjše je boljše, cilj 0).
- **Objava:** na evklid.app teče `a515457cd960`. **Odprtih PR:** 23.

## Združeno, a še ne objavljeno

- [nujno] Evklid v angleščini: lekcije, naloge, simulacije, 3D, strani (#1730)
- Angleški prevodi: lekcije, gradiva in slovarji (samo vsebina) (#1729)
- 3D ikone brez povezave tudi po menjavi sloga (AUDIT-387) (#1717)
- Dokazi Lean za 8 fakultetnih lekcij (matematika, statistika, prenos toplote) (#1726)
- Lekcije: statistična termodinamika (Boltzmannova porazdelitev, particijska funkcija) (#1727)
- Štiri lekcije sodobne fizike (UL FMF): atom, spin, perturbacije, trdna snov (#1725)

## Niti

| Nit | Stanje | Zdaj | Naslednji korak | Zapis |
|---|---|---|---|---|
| [Prevedi cel Evklid v angleščino](niti/prevedi-cel-evklid-v-anglescino.md) | DEJAVNA | #1729 (prevodi) in #1730 (koda, [nujno]) združena 31. 12. 2026; objava na evklid.app teče. | Preveri evklid.app kot angleški učenec, sporoči j; nato ostanki: lastne izpitne pole, razrezi v strani-en.js linearno, napake v slovenskih izvirnikih v register | 2026-12-31 08:49Z |
| [Prenovi vizualne elemente Evklida](niti/prenovi-vizualne-elemente-evklida.md) | DEJAVNA | #1717 (AUDIT-387) združen 31. 12. 2026; #1714 je v živo. | 1. 1. po 5. uri preveri #1717 na evklid.app, izid v enem stavku pošlji niti revizije ChatGPT (AUDIT-387), sporoči j in zapri nit. | 2026-12-31 06:17Z |
| [Izboljšaj 3D modele laboratorija in atlasa](niti/izboljsaj-3d-modele-laboratorija-in-atlasa.md) | DEJAVNA | Vse združeno in preverjeno v živo 31. 12. ob 7:03 (atlas #1677, laboratorij #1669, gumb #1720: datoteke na evklid.app enake main) | 7. korak načrta (tretji krog črevesa, želodec, uho; veja atlas-organi f41acd1fe, varnostne kopije v 3d-atlas/{crevo,zelodec,uho}-24dec), ko koordinator potrdi prostor v dnevni meji | 2026-12-31 06:04Z |
| [Koordinator profila B](niti/koordinator-profila-b.md) | DEJAVNA | pravilnost za kvantni-plini, kristalne-strukture, linearna-vezja, izmenicni-tok; #1726 (8 dokazov Lean) čaka CI in kartico j | AUDIT-371 in zaokroževanja: popravek, pregled, kartica; štiri lekcije v preverjanju: skici, pregled, branje, objava; para 10 in 11 | 2026-12-31 05:18Z |
| [Popravi nezanesljive teste v CI](niti/popravi-nezanesljive-teste-v-ci.md) | PREMOR | #1702 in #1723 združena (a515457cd) | 6. 1. 2027 ponovi meritev ponovitev testov samo na PR-jih po #1702 (skripte v kopiji mape; cilj pod 10 % PR-jev, manjše je boljše; izhodišče 54 %); poglej tudi … | 2026-12-31 02:05Z |
| [Popravi napake v kalkulatorju (AUDIT-271–276, 301)](niti/popravi-napake-v-kalkulatorju-audit-271-276-301.md) | DEJAVNA | nič ne teče | AUDIT-273 ostanek, 322, 324, 329, 325, 301 ostanek | 2026-12-30 21:35Z |
| [Vzpostavi revizijski PR za ChatGPT](niti/vzpostavi-revizijski-pr-za-chatgpt.md) | DEJAVNA | 31. 12. zjutraj preveri na evklid.app popravke 330–388 in zapri najdbe po glavi registra; čaka SHA za 384–386 (kalkulator) in 387 (#1717) | 31. 12. zjutraj preveri popravke na evklid.app in zapri najdbe po pogojih iz glave registra; preveri nove komentarje na #539 in #934 | 2026-12-30 20:59Z |
| [Izboljšaj UI/UX po celem Evklidu](niti/izboljsaj-ui-ux-po-celem-evklidu.md) | DEJAVNA | Čaka na nočni zagon v WebKitu (matrika-nocna) in nočno objavo | 31. 12. preveri, ali je nocni-preveri (telefon-webkit) zelen in ali se je #1633 sama zaprla; nato KONČANA | 2026-12-30 08:41Z |
| [Vzpostavi trajni projektni spomin Evklida](niti/vzpostavi-trajni-projektni-spomin-evklida.md) | DEJAVNA | #1705 združen (1fa0f7a0f), tok spomin.yml deluje na main (zagon 52702315402), wiki objavljen, #1689 zaprt, živa tabla skrčena | končno poročilo j; nato tedensko vzdrževanje ob četrtkih | 2026-12-30 07:24Z |
| [Naredi skener zanesljiv](niti/naredi-skener-zanesljiv.md) | DEJAVNA | #1695 je združen (dc4b874ee); odprt #1710 (ostanek AUDIT-326) | Združi #1710 ob zelenem CI po vrsti s table; lastnik zapis preveri in dopolni | 2026-12-30 07:23Z |
| [Naredi wiki za razvoj Evklida](niti/naredi-wiki-za-razvoj-evklida.md) | PREMOR | Do združitve PR projektnega spomina ne spreminja docs/wiki in scripts/wiki* | Ponedeljkov pregled izboljšav; po združitvi prevzame objavo spletnega wikija ob spremembah | 2026-12-30 05:20Z |
| [Naredi zvezek, ki bere in riše natančno](niti/naredi-zvezek-ki-bere-in-rise-natancno.md) | PREMOR | Odprtega dela ni; s spremembo skenerja v evklid-racun.js (#1695) se strinja | Po združitvi #1695 preveri Zvezek; sicer čaka novo naročilo j | 2026-12-30 05:20Z |
| [Dokončaj modularizacijo in varnost strežnika](niti/dokoncaj-modularizacijo-in-varnost-streznika.md) | PREMOR | Pet odprtih PR (#1422, #1423, #1426, #1427, #1471) miruje; ali so še združljivi z main: NEPREVERJENO | Lastnik ali koordinator naj odloči: uskladiti z main ali zapreti | 2026-12-30 05:09Z |
| [Prevzemi delo profila B](niti/prevzemi-delo-profila-b.md) | DEJAVNA | #1698 (manj kartic) je združen; odprtega dela ni | Ob novem trajnem navodilu j ga zapiši (do združitve orodij v živi del); ob spremembi stanja P1 posodobi pilot-pripravljenost | 2026-12-30 05:09Z |
| [Priklopi ChatGPT-jevo jedro k sodbi SymPy](niti/priklopi-chatgpt-jevo-jedro-k-sodbi-sympy.md) | PREMOR | Premor zaradi dnevne meje porabe. 16 od 36 novih lekcij ima dokaze na veji (ed584848a), brez PR in brez pregledov | Ko koordinator sprosti porabo: dva neodvisna pregleda teh 16 lekcij, nato drugih 12 (mehanika, elektromagnetizem, optimizacija, organska kemija) | 2026-12-30 05:09Z |

## Zadnje odločitve

- 30. 12. 2026 [ADR-000163](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000163.md) Nov videz sloga Čist: »Globina« s 3D ikonami
- 30. 12. 2026 [ADR-000166](cakajo/ADR-000166.md) Samo 30. 12. 2026: omejitev na 2 pomočnika ne velja v nobeni niti
- 30. 12. 2026 [ADR-000165](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000165.md) Za prevod v angleščino omejitev pomočnikov ne velja
- 30. 12. 2026 [ADR-000164](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000164.md) Prevod celega Evklida v angleščino je prednostna naloga
- 24. 12. 2026 [ADR-000139](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000139.md) Sedanji videz in navigacija ostaneta
- 30. 12. 2026 [ADR-000162](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000162.md) Popraviti šest najslabših testov in zastoje pri namestitvi brskalnikov v CI
- 30. 12. 2026 [ADR-000161](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000161.md) Najdbo P0 ali P1 zapre neodvisen pregledovalec, ne ChatGPT
- 26. 11. 2026 [ADR-000160](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000160.md) Druga faza pilota: možnost primerjalne skupine
- 26. 11. 2026 [ADR-000159](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000159.md) Postopno uvajanje v produkcijo in hitra vrnitev
- 26. 11. 2026 [ADR-000158](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000158.md) Zunanji varnostni pregled pred javno komercialno objavo

Podrobno: [aktivne naloge](AKTIVNE-NALOGE.md), [blokade](BLOKADE.md), [odprte odločitve](ODPRTE-ODLOCITVE.md), [opozorila](OPOZORILA.md); [veljavna navodila](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/Navodila.md), [začni tukaj](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/spomin/ZACNI-TUKAJ.md).
