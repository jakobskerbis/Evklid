# Trenutno stanje

> [!info] Samodejna stran, ne urejaj je ročno
> Kdo kaj dela, kaj čaka j in kaj ustavlja delo. Skript `scripts/spomin/zivo.mjs` (`node scripts/spomin.mjs osvezi`), `main` na `46ba6f2bd8`. Vsebina nazadnje spremenjena: 2027-01-02 08:09 UTC.

- **Niti z zapisom:** 14, od tega zastarelih (dejavna, zapis starejši od 48 ur): 0 (manjše je boljše, cilj 0).
- **Čaka j:** 5. **Blokade:** 1. **Odprte napake P0/P1:** 0 / 7 (manjše je boljše, cilj 0).
- **Objava:** na evklid.app teče `83bff1ddcd0b`. **Odprtih PR:** 29.

## Združeno, a še ne objavljeno

- Zvezek: preveri korak z enotami, produkt enot, branje .5, velike vrednosti (AUDIT-438, 421, 440, 451) (#1754)
- Pregled aplikacije: neuspela priprava profila je ena napaka z izbirnikom, ne 26 (AUDIT-431) (#1751)

## Niti

| Nit | Stanje | Zdaj | Naslednji korak | Zapis |
|---|---|---|---|---|
| [Razširi digitalni razred na ves Evklid](niti/razsiri-digitalni-razred-na-ves-evklid.md) | DEJAVNA | Zaganjam Remote Control na j-jevem PC za obhod vseh 18 uporabnikov (veja claude/obhod-digitalni-razred, nova mapa). | Sproti pošiljati najdbe po funkcijah iz sproti.md; na koncu poročilo v projektne datoteke. | 2027-01-02 08:09Z |
| [Popravi napake v kalkulatorju (AUDIT-271–276, 301)](niti/popravi-napake-v-kalkulatorju-audit-271-276-301.md) | DEJAVNA | PR #1757: AUDIT-420, 423, 424, 429, 435, 442, 444, 453 (j »Popravi vseh 34«, 2. 1. 2027); pregled 1 FAIL popravljen, potrditvi PASS; testi 1280/0 in 659/0, Vadnica A/B 0 razlik | zelen CI, zacni, združitev brez kartice (pravilo 30. 12.), PR in SHA niti revizije in koordinatorju, ostanki v register | 2027-01-02 08:08Z |
| [Naredi zvezek, ki bere in riše natančno](niti/naredi-zvezek-ki-bere-in-rise-natancno.md) | PREMOR | AUDIT-438/421/440/451 ZDRUŽENE: PR #1754 squash 46ba6f2b (21/21, pregled + ponovni pregled OK); SHA poslan niti revizije. Predlagani v register: cal=4,184 J (kalkulator), … | Čakam novo nalogo; odprto: j kartica spor na tabli (združi/kopija), 8 najdb AUDIT-305 neskončne table čaka. | 2027-01-02 08:03Z |
| [Popravi nezanesljive teste v CI](niti/popravi-nezanesljive-teste-v-ci.md) | PREMOR | AUDIT-431: #1751 je združen 2. 1. 2027 (main 56ba838f4), pregled opravljen, tri P3 popravljene, 21 preizkusov zelenih. Isti izpad: prej 26 napak v 124 s, zdaj 1 v okoli 14 s … | 6. 1. 2027 ob 9:00 ponovi meritev ponovitev testov na PR-jih, združenih po #1702 (cilj pod 10 %, manjše je boljše; izhodišče 54 %), poglej nočne teke WebKita (#1744), izid zapiši … | 2027-01-02 07:47Z |
| [Vzpostavi revizijski PR za ChatGPT](niti/vzpostavi-revizijski-pr-za-chatgpt.md) | DEJAVNA | j 2. 1.: »Popravi vseh 34« (AUDIT-420–453). Moja PR #1752 (Vadnica) in #1753 (ustno, angleške strani, kartice, polna shramba) v neodvisnem pregledu; ostale najdbe popravljajo … | Popravki po pregledu, združitev ob zelenih testih brez kartice, po nočni objavi preverjanje na evklid.app in ZAKLJUČENO v registru. | 2027-01-02 07:36Z |
| [Koordinator profila B](niti/koordinator-profila-b.md) | DEJAVNA | #1728 (AUDIT-371, zaokroževanja): drugi neodvisni pregled; kvantni-plini in kristalne-strukture: neodvisni pregled; linearna-vezja in izmenicni-tok: skici narejeni | #1728: uskladi z main, angleški prevodi, kartica j; štiri lekcije: pregled, študentsko branje, angleški prevod, objava brez kartice; para 10 in 11 | 2027-01-02 07:15Z |
| [UI/UX](niti/ui-ux.md) | DEJAVNA | Meritev Sonneta 5.6 stoji: zagon 53108696731 (1. 1. 2027) padel, dobroimetje API porabljeno (block.creditOut), ocenjenih 0/20, dejanski strošek 0 $, knjiga je zaračunala mejo 1,5 … | j napolni dobroimetje API in napiše »napolnjeno«; nato vseh 24 delov od začetka (sha 9b6f123d ali novejši main, isti za vse), meja skupaj 36 $ | 2027-01-01 07:47Z |
| [Prevedi cel Evklid v angleščino](niti/prevedi-cel-evklid-v-anglescino.md) | DEJAVNA | KONČANO. Nočna objava 1. 1. uspela: evklid.app teče na 9b6f123ded (#1741, #1743). Vsi poteki PR #1743 zeleni; na main je rdeča samo Straža od 1. 1. 00:22 UTC (inštruktor AI: … | Nič. Nova ali spremenjena lekcija dobi prevod v istem PR (docs/prevodi.md). | 2027-01-01 04:30Z |
| [Vzpostavi trajni projektni spomin Evklida](niti/vzpostavi-trajni-projektni-spomin-evklida.md) | DEJAVNA | Tedenski pregled 31. 12. končan: #1738 združen (b84e8305e), spletni wiki osvežen | Četrtek 7. 1. 2027 (10.47): tedenski in mesečni pregled s preizkusom izgube konteksta | 2026-12-31 11:13Z |
| [Prevzemi delo profila B](niti/prevzemi-delo-profila-b.md) | DEJAVNA | #1698 (manj kartic) je združen; odprtega dela ni | Ob novem trajnem navodilu j ga zapiši z ukazom odlocitev (velja takoj za oba profila); 6. 1. ob 9.00 naslednji tedenski krog 3D kosti (#587, NE ZDRUŽI) | 2026-12-31 09:55Z |
| [Izboljšaj 3D modele laboratorija in atlasa](niti/izboljsaj-3d-modele-laboratorija-in-atlasa.md) | DEJAVNA | AUDIT-389 popravljen, PR #1732 združen 31. 12.; objava v noči na 1. 1. | 7. korak načrta (črevo, želodec, uho), ko koordinator potrdi prostor v dnevni meji | 2026-12-31 09:11Z |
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
