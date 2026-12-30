# Trenutno stanje

> [!info] Samodejna stran, ne urejaj je ročno
> Kdo kaj dela, kaj čaka j in kaj ustavlja delo. Skript `scripts/spomin/zivo.mjs` (`node scripts/spomin.mjs osvezi`), `main` na `600c72d6dd`. Vsebina nazadnje spremenjena: 2026-12-30 06:14 UTC.

- **Niti z zapisom:** 11, od tega zastarelih (dejavna, zapis starejši od 48 ur): 0 (manjše je boljše, cilj 0).
- **Čaka j:** 7. **Blokade:** 4. **Odprte napake P0/P1:** 0 / 9 (manjše je boljše, cilj 0).
- **Objava:** na evklid.app teče `400e7a4b9a07`. **Odprtih PR:** 28.

## Združeno, a še ne objavljeno

- Kalkulator: neznanka z indeksom, natipkana pretvorba enot, ostanek števila v odgovoru (AUDIT-338, 274, 327) (#1704)
- Skener: periodična decimalna števila (AUDIT-326), območje v neenačbah (AUDIT-328), decimalni imenovalec in potenca pred ulomkom (AUDIT-337, 339), zaporedje …
- Priprava na test, urnik in uvoz PowerPointa (AUDIT-357, 359, 360, 362, 363, 373) (#1697)
- Fizika UL FMF: kvantna mehanika (4 lekcije) (#1700)
- Pravila: manj kartic in vsak ukaz j za vse profile (j, 30. 12.) (#1698)
- Kalkulator: izpis regresije z letnicami in tangenta brez odvoda (AUDIT-275 ostanek, AUDIT-323) (#1680)

## Niti

| Nit | Stanje | Zdaj | Naslednji korak | Zapis |
|---|---|---|---|---|
| [Vzpostavi trajni projektni spomin Evklida](niti/vzpostavi-trajni-projektni-spomin-evklida.md) | DEJAVNA | PR #1705 (2ef7b9b22) čaka na kartico j in vrsto #1704, #1702, #1696, #1701 | kartica j za združitev #1705, ko so testi zeleni in so #1703, #1702, #1696, #1701 združeni; nato čiščenje žive table, objava wikija, končno poročilo | 2026-12-30 06:14Z |
| [Naredi wiki za razvoj Evklida](niti/naredi-wiki-za-razvoj-evklida.md) | PREMOR | Do združitve PR projektnega spomina ne spreminja docs/wiki in scripts/wiki* | Ponedeljkov pregled izboljšav; po združitvi prevzame objavo spletnega wikija ob spremembah | 2026-12-30 05:20Z |
| [Naredi zvezek, ki bere in riše natančno](niti/naredi-zvezek-ki-bere-in-rise-natancno.md) | PREMOR | Odprtega dela ni; s spremembo skenerja v evklid-racun.js (#1695) se strinja | Po združitvi #1695 preveri Zvezek; sicer čaka novo naročilo j | 2026-12-30 05:20Z |
| [Dokončaj modularizacijo in varnost strežnika](niti/dokoncaj-modularizacijo-in-varnost-streznika.md) | PREMOR | Pet odprtih PR (#1422, #1423, #1426, #1427, #1471) miruje; ali so še združljivi z main: NEPREVERJENO | Lastnik ali koordinator naj odloči: uskladiti z main ali zapreti | 2026-12-30 05:09Z |
| [Izboljšaj 3D modele laboratorija in atlasa](niti/izboljsaj-3d-modele-laboratorija-in-atlasa.md) | ČAKA NA J | Kartici za #1677 (atlas) in #1669 (laboratorij) sta poslani | Po odgovoru j združi ob zelenem CI ali naredi še en krog; potem črevo (tretji krog), želodec, uho | 2026-12-30 05:09Z |
| [Naredi skener zanesljiv](niti/naredi-skener-zanesljiv.md) | DEJAVNA | #1695 je pregledan (tudi nit kalkulatorja: PASS) in čaka na #1697 | Ko je #1697 združen, uskladi #1695 z main, združi ob zelenem CI in SHA pošlji niti revizije in niti kalkulatorja | 2026-12-30 05:09Z |
| [Popravi napake v kalkulatorju (AUDIT-271–276, 301)](niti/popravi-napake-v-kalkulatorju-audit-271-276-301.md) | DEJAVNA | #1683 (AUDIT-274), #1699 (AUDIT-327) in #1703 (AUDIT-338) so pregledani in čakajo na vrsto združitev | Po združitvi #1697 in #1695 uskladi in združi najprej #1703 (AUDIT-338), nato #1683 in #1699; potem obvesti nit za nezanesljive teste (#1702) | 2026-12-30 05:09Z |
| [Popravi nezanesljive teste v CI](niti/popravi-nezanesljive-teste-v-ci.md) | DEJAVNA | #1702 je pregledan (2 pregleda) in čaka na vrsto za nujnimi popravki | Ko nit kalkulatorja sporoči, uskladi in združi #1702, preveri predpomnilnik brskalnikov na main; čez teden dni ponovi meritev | 2026-12-30 05:09Z |
| [Prevzemi delo profila B](niti/prevzemi-delo-profila-b.md) | DEJAVNA | #1698 (manj kartic) je združen; odprtega dela ni | Ob novem trajnem navodilu j ga zapiši (do združitve orodij v živi del); ob spremembi stanja P1 posodobi pilot-pripravljenost | 2026-12-30 05:09Z |
| [Priklopi ChatGPT-jevo jedro k sodbi SymPy](niti/priklopi-chatgpt-jevo-jedro-k-sodbi-sympy.md) | PREMOR | Premor zaradi dnevne meje porabe. 16 od 36 novih lekcij ima dokaze na veji (ed584848a), brez PR in brez pregledov | Ko koordinator sprosti porabo: dva neodvisna pregleda teh 16 lekcij, nato drugih 12 (mehanika, elektromagnetizem, optimizacija, organska kemija) | 2026-12-30 05:09Z |
| [Vzpostavi revizijski PR za ChatGPT](niti/vzpostavi-revizijski-pr-za-chatgpt.md) | DEJAVNA | #1697 (priprava na test) čaka zelen CI; zapora združitev velja do združitve #1697, #1695 in #1703 | Združi #1697 ob zelenem CI, obvesti skener; po #1702 združi #1696 in #1701; nato odstrani zaporo z živega dela | 2026-12-30 05:09Z |

## Zadnje odločitve

- 30. 12. 2026 [ADR-000161](cakajo/ADR-000161.md) Najdbo P0 ali P1 zapre neodvisen pregledovalec, ne ChatGPT
- 26. 11. 2026 [ADR-000160](cakajo/ADR-000160.md) Druga faza pilota: možnost primerjalne skupine
- 26. 11. 2026 [ADR-000159](cakajo/ADR-000159.md) Postopno uvajanje v produkcijo in hitra vrnitev
- 26. 11. 2026 [ADR-000158](cakajo/ADR-000158.md) Zunanji varnostni pregled pred javno komercialno objavo
- 26. 11. 2026 [ADR-000157](cakajo/ADR-000157.md) V preglede vključi tudi človeške strokovnjake
- 26. 11. 2026 [ADR-000156](cakajo/ADR-000156.md) Meri tudi pokritost, nepreverjene trditve in lažne alarme; neodvisen nabor za biologijo
- 30. 12. 2026 [ADR-000155](cakajo/ADR-000155.md) Lekcije za fiziko na UL FMF se združijo brez kartice
- 29. 12. 2026 [ADR-000154](cakajo/ADR-000154.md) Fakultetne lekcije: najprej vsa fizika na UL FMF

Podrobno: [aktivne naloge](AKTIVNE-NALOGE.md), [blokade](BLOKADE.md), [odprte odločitve](ODPRTE-ODLOCITVE.md), [opozorila](OPOZORILA.md); [veljavna navodila](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/Navodila.md), [začni tukaj](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/spomin/ZACNI-TUKAJ.md).
