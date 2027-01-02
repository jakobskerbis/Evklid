# Trenutno stanje

> [!info] Samodejna stran, ne urejaj je ročno
> Kdo kaj dela, kaj čaka j in kaj ustavlja delo. Skript `scripts/spomin/zivo.mjs` (`node scripts/spomin.mjs osvezi`), `main` na `6f37d7776a`. Vsebina nazadnje spremenjena: 2027-01-02 12:10 UTC.

- **Niti z zapisom:** 15, od tega zastarelih (dejavna, zapis starejši od 48 ur): 2 (manjše je boljše, cilj 0).
- **Čaka j:** 5. **Blokade:** 1. **Odprte napake P0/P1:** 0 / 7 (manjše je boljše, cilj 0).
- **Objava:** na evklid.app teče `83bff1ddcd0b`. **Odprtih PR:** 25.

## Združeno, a še ne objavljeno

- Zvezek: 1 cal je 4,184 J ali 4,1868 J, korak 1 cal → 4,19 J ni narobe (AUDIT-455) (#1766)
- Tri drobne najdbe revizije: enota »au«, težja raven sorazmerij, »(UN)« enkrat (AUDIT-459, 460, 465) (#1764)
- Angleščina: opisi virov, množina in zadnje slovenske naloge (AUDIT-456, 457, 458) (#1765)
- Kalkulator: pogoji potenc in ln, limite ob odštevanju, D le za cela števila (AUDIT-461, 462, 463) (#1762)
- Zvezek: preveri korak pri zaokroženih rezultatih (AUDIT-454) (#1761)
- Stalno dovoljenje j: šest vrst sprememb brez kartice (ADR-000168) (#1759)
- Skener: mešano število v odgovoru, D in v treh števil, prenos odvoda na graf, integral brez SymPy, frac (AUDIT-425, 428, 433, 434, 436, 437) (#1755)
- 15 popravkov iz revizije: naloge v Vadnici, ustno, angleške strani, kartice, polna shramba (AUDIT-422, 426, 427, 430, 432, 439, 441, 443, 445–450, 452) (#1752)
- Lekciji: linearna vezja, izmenični tok (UL FMF), slovensko in angleško (#1763)
- Lekciji: kvantni plini, kristalne strukture (UL FMF), slovensko in angleško (#1758)
- AUDIT-371: drobne napake v fakultetnih lekcijah in skicah, zaokroževanja (#1728)
- Kalkulator: 8 najdb revizije (AUDIT-420, 423, 424, 429, 435, 442, 444, 453) (#1757)
- Zvezek: preveri korak z enotami, produkt enot, branje .5, velike vrednosti (AUDIT-438, 421, 440, 451) (#1754)
- Pregled aplikacije: neuspela priprava profila je ena napaka z izbirnikom, ne 26 (AUDIT-431) (#1751)

## Niti

| Nit | Stanje | Zdaj | Naslednji korak | Zapis |
|---|---|---|---|---|
| [Popravi napake v kalkulatorju (AUDIT-271–276, 301)](niti/popravi-napake-v-kalkulatorju-audit-271-276-301.md) | PREMOR | Paket Pro, novo delo ustavljeno. Vse odprto delo kalkulatorja je združeno. AUDIT-466–468 ostanejo v registru. | AUDIT-467: veja claude/project-thread-nlvj2s-n467 (d0b81779a, brez PR): Taylor napačni ±∞ 29 → 7 od 120. Pregled FAIL s should-fix: 100+x^(-0.2) v 0+ zdaj NaN (prava ∞); predlog … | 2027-01-02 12:10Z |
| [Vzpostavi revizijski PR za ChatGPT](niti/vzpostavi-revizijski-pr-za-chatgpt.md) | DEJAVNA | Vseh 34 popravkov AUDIT-420–453 in tudi 454, 456–463, 465 je v main (#1764 = b5956491). Paket Pro: novega dela do preklica ne začenjam, nove najdbe samo v register. | 3. 1. ob 6.37 preverjanje na evklid.app, ZAKLJUČENO v registru, novi komentarji ChatGPT v register. Čakajo: 455 (PR kalkulatorja), 464, 466–468. | 2027-01-02 11:59Z |
| [Prevedi cel Evklid v angleščino](niti/prevedi-cel-evklid-v-anglescino.md) | DEJAVNA | KONČANO. PR #1765 (AUDIT-456, 457, 458) združen v main 2. 1. 2027 ob popolnoma zelenem CI po neodvisnem pregledu (ADR-000168). Na evklid.app pride z nočno objavo. | Nič. Nova ali spremenjena naloga, lekcija ali vir dobi prevod v istem PR (docs/prevodi.md). | 2027-01-02 11:48Z |
| [Naredi zvezek, ki bere in riše natančno](niti/naredi-zvezek-ki-bere-in-rise-natancno.md) | PREMOR | AUDIT-454 ZDRUŽEN: PR #1761 squash 192db757 (21/21, 3 krogi pregleda, ADR-000168 skupina 2); SHA poslan niti revizije in kalkulatorju (ta je na vrsti s #1762, sme spremeniti … | Čakam novo nalogo; odprto: j kartica spor na tabli (združi/kopija), 8 najdb AUDIT-305 neskončne table čaka. | 2027-01-02 11:09Z |
| [Vzpostavi trajni projektni spomin Evklida](niti/vzpostavi-trajni-projektni-spomin-evklida.md) | DEJAVNA | #1759 združen (c50105106), vrsta predana Zvezku (#1761), spletni wiki osvežen | Četrtek 7. 1. 2027: pregled; v varčnem načinu (ADR-000169) samo najnujnejše, prevzemi ADR-000169; brez drugega novega dela | 2027-01-02 10:59Z |
| [Popravi najpomembnejše težave v Evklidu](niti/popravi-najpomembnejse-tezave-v-evklidu.md) | DEJAVNA | Veja claude/popravki-obhoda-2027-01-02 (lokalno): računi, zaklep laboratorija, geslo-dialog, fokus, glava/zavihki/lekcija/3D pri 200 % | Igre (filtri, razlaga), nastavitve videza, AUDIT-464 na ločeni veji, testi, PR | 2027-01-02 10:06Z |
| [Razširi digitalni razred na ves Evklid](niti/razsiri-digitalni-razred-na-ves-evklid.md) | DEJAVNA | j izbral popravke visokih in srednjih najdb; izvaja jih nit »Popravi najpomembnejše težave v Evklidu«, ne ta nit. PR #1756 in #1760 zelena. | Skrbeti za PR #1756 in #1760 (CI, konflikti, pregledi); AI obhod na j-jevem PC, ko bo dostopen. | 2027-01-02 09:50Z |
| [Koordinator profila B](niti/koordinator-profila-b.md) | DEJAVNA | #1763 (linearna vezja, izmenični tok) čaka CI; rentgenska-difrakcija in fononi: neodvisni pregled; pasovna-struktura in diode: pisanje | združi #1728 (kartica j) in #1758 (fizika brez kartice); angleški prevod in objava para 12; par 10 naprej | 2027-01-02 09:26Z |
| [Popravi nezanesljive teste v CI](niti/popravi-nezanesljive-teste-v-ci.md) | PREMOR | AUDIT-431: #1751 je združen 2. 1. 2027 (main 56ba838f4), pregled opravljen, tri P3 popravljene, 21 preizkusov zelenih. Isti izpad: prej 26 napak v 124 s, zdaj 1 v okoli 14 s … | 6. 1. 2027 ob 9:00 ponovi meritev ponovitev testov na PR-jih, združenih po #1702 (cilj pod 10 %, manjše je boljše; izhodišče 54 %), poglej nočne teke WebKita (#1744), izid zapiši … | 2027-01-02 07:47Z |
| [UI/UX](niti/ui-ux.md) | DEJAVNA | Meritev Sonneta 5.6 stoji: zagon 53108696731 (1. 1. 2027) padel, dobroimetje API porabljeno (block.creditOut), ocenjenih 0/20, dejanski strošek 0 $, knjiga je zaračunala mejo 1,5 … | j napolni dobroimetje API in napiše »napolnjeno«; nato vseh 24 delov od začetka (sha 9b6f123d ali novejši main, isti za vse), meja skupaj 36 $ | 2027-01-01 07:47Z |
| [Prevzemi delo profila B](niti/prevzemi-delo-profila-b.md) | DEJAVNA ⚠️ zastarel zapis | #1698 (manj kartic) je združen; odprtega dela ni | Ob novem trajnem navodilu j ga zapiši z ukazom odlocitev (velja takoj za oba profila); 6. 1. ob 9.00 naslednji tedenski krog 3D kosti (#587, NE ZDRUŽI) | 2026-12-31 09:55Z |
| [Izboljšaj 3D modele laboratorija in atlasa](niti/izboljsaj-3d-modele-laboratorija-in-atlasa.md) | DEJAVNA ⚠️ zastarel zapis | AUDIT-389 popravljen, PR #1732 združen 31. 12.; objava v noči na 1. 1. | 7. korak načrta (črevo, želodec, uho), ko koordinator potrdi prostor v dnevni meji | 2026-12-31 09:11Z |
| [Naredi wiki za razvoj Evklida](niti/naredi-wiki-za-razvoj-evklida.md) | PREMOR | Do združitve PR projektnega spomina ne spreminja docs/wiki in scripts/wiki* | Ponedeljkov pregled izboljšav; po združitvi prevzame objavo spletnega wikija ob spremembah | 2026-12-30 05:20Z |
| [Dokončaj modularizacijo in varnost strežnika](niti/dokoncaj-modularizacijo-in-varnost-streznika.md) | PREMOR | Pet odprtih PR (#1422, #1423, #1426, #1427, #1471) miruje; ali so še združljivi z main: NEPREVERJENO | Lastnik ali koordinator naj odloči: uskladiti z main ali zapreti | 2026-12-30 05:09Z |
| [Priklopi ChatGPT-jevo jedro k sodbi SymPy](niti/priklopi-chatgpt-jevo-jedro-k-sodbi-sympy.md) | PREMOR | Premor zaradi dnevne meje porabe. 16 od 36 novih lekcij ima dokaze na veji (ed584848a), brez PR in brez pregledov | Ko koordinator sprosti porabo: dva neodvisna pregleda teh 16 lekcij, nato drugih 12 (mehanika, elektromagnetizem, optimizacija, organska kemija) | 2026-12-30 05:09Z |

## Zadnje odločitve

- 2. 1. 2027 [ADR-000169](cakajo/ADR-000169.md) Začasno varčna poraba v obeh profilih
- 2. 1. 2027 [ADR-000168](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000168.md) Stalno dovoljenje: šest vrst sprememb gre brez kartice
- 30. 12. 2026 [ADR-000155](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000155.md) Lekcije za fiziko na UL FMF se združijo brez kartice
- 24. 12. 2026 [ADR-000140](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000140.md) Fakultetne lekcije: 237 tem iz vsaj 5 programov (po fiziki UL FMF)
- 24. 12. 2026 [ADR-000136](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000136.md) Laboratorij je odmrznjen za boljše modele
- 23. 12. 2026 [ADR-000135](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000135.md) Lekcije z ilustracijami in interaktivnimi skicami
- 22. 12. 2026 [ADR-000126](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000126.md) 3D svet je odmrznjen
- 25. 11. 2026 [ADR-000068](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000068.md) Odobren načrt ni odobrena koda; odobrena koda ni odobrena združitev
- 30. 12. 2026 [ADR-000144](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000144.md) Manj kartic: preverjen popravek kode se združi brez kartice
- 1. 12. 2026 [ADR-000083](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/odlocitve/ADR-000083.md) Vsaka odločitev gre na kartico

Podrobno: [aktivne naloge](AKTIVNE-NALOGE.md), [blokade](BLOKADE.md), [odprte odločitve](ODPRTE-ODLOCITVE.md), [opozorila](OPOZORILA.md); [veljavna navodila](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/Navodila.md), [začni tukaj](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/spomin/ZACNI-TUKAJ.md).
