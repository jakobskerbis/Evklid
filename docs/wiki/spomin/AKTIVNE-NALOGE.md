# Aktivne naloge

> [!info] Samodejna stran, ne urejaj je ročno
> Vsaka naloga ima lastnika, stanje in naslednji korak. Skript `scripts/spomin/zivo.mjs` (`node scripts/spomin.mjs osvezi`), `main` na `befdcd6ae4`. Vsebina nazadnje spremenjena: 2026-12-31 09:20 UTC.

## Popravi napake v kalkulatorju (AUDIT-271–276, 301)

- **Stanje:** DEJAVNA; **profil:** A; **področje:** kalkulator in preverjanje odgovorov; [Popravi napake v kalkulatorju (AUDIT-271–276, 301)](niti/popravi-napake-v-kalkulatorju-audit-271-276-301.md)
- **Naročilo:** j, 30. 12. 2026, kartica niti revizije »Popravi resni in srednje«: AUDIT-338 (P1), nato 340–349 in 351; prej odobreno 273, 322, 324, 325, 329, 301. Majhne najdbe (skupina 367) niso odobrene.
- **Naslednji korak:** AUDIT-273 ostanek, 322, 324, 329, 325, 301 ostanek
- **Veja:** `claude/project-thread-nlvj2s-a393` na `6a36efb3e026`; **PR:** [#1683](https://github.com/jakobskerbis/Evklid/pull/1683) (zaprt brez združitve), [#1699](https://github.com/jakobskerbis/Evklid/pull/1699) (zaprt brez združitve), [#1703](https://github.com/jakobskerbis/Evklid/pull/1703) (zaprt brez združitve), [#1709](https://github.com/jakobskerbis/Evklid/pull/1709) (združen 30. 12. 2026), [#1711 združen e9b8ef06](https://github.com/jakobskerbis/Evklid/pull/1711 združen e9b8ef06), [#1712 ostanek AUDIT-323 (odvod-preverba.js), pregled FAIL → popravljeno, CI teče](https://github.com/jakobskerbis/Evklid/pull/1712 ostanek AUDIT-323 (odvod-preverba.js), pregled FAIL → popravljeno, CI teče), [#1721 AUDIT-384–386 (j »Popravi vseh osem« 20.05 UTC), 3 pregledi, zadnji PASS, CI teče](https://github.com/jakobskerbis/Evklid/pull/1721 AUDIT-384–386 (j »Popravi vseh osem« 20.05 UTC), 3 pregledi, zadnji PASS, CI teče)
- **Neizvedeno in znane napake:** 2026-12-30 07:22Z: AUDIT-275 kvartična regresija pri x ~ 10⁸³ (koeficienti pod obsegom plavajoče vejice) ostane v registru kot skrajni rob 2026-12-30 05:09Z: AUDIT-340, 344, 346, 347, 348, 351 v enem PR (v delu); 341, 342, 343, 345, 349; 273 ostanek, 322, 324, 329; 325; 301 ostanek

## Izboljšaj 3D modele laboratorija in atlasa

- **Stanje:** DEJAVNA; **profil:** A; **področje:** 3D; [Izboljšaj 3D modele laboratorija in atlasa](niti/izboljsaj-3d-modele-laboratorija-in-atlasa.md)
- **Naročilo:** 3D modeli laboratorija in atlasa proti slepi oceni 9,5 (večje je boljše)
- **Naslednji korak:** 7. korak načrta (črevo, želodec, uho), ko koordinator potrdi prostor v dnevni meji
- **Veja:** `lab-389` na `859bc78829d0`; **PR:** [#1677](https://github.com/jakobskerbis/Evklid/pull/1677) (združen 30. 12. 2026), [#1669](https://github.com/jakobskerbis/Evklid/pull/1669) (združen 30. 12. 2026)
- **Neizvedeno in znane napake:** 2026-12-30 05:09Z: atlas na telefonu ni preverjen

## Prevedi cel Evklid v angleščino

- **Stanje:** DEJAVNA; **profil:** A; **področje:** NEPREVERJENO; [Prevedi cel Evklid v angleščino](niti/prevedi-cel-evklid-v-anglescino.md)
- **Naročilo:** Prevod vsega v angleščino: naredi, preglej, objavi danes
- **Naslednji korak:** Preveri evklid.app kot angleški učenec, sporoči j; nato ostanki: lastne izpitne pole, razrezi v strani-en.js linearno, napake v slovenskih izvirnikih v register
- **Veja:** `claude/project-thread-kz8mvz` na `cba4e186ee66`

## Prenovi vizualne elemente Evklida

- **Stanje:** DEJAVNA; **profil:** A; **področje:** NEPREVERJENO; [Prenovi vizualne elemente Evklida](niti/prenovi-vizualne-elemente-evklida.md)
- **Naročilo:** Nov videz vseh vizualnih elementov Evklida (krog 2: smer Globina)
- **Naslednji korak:** 1. 1. po 5. uri preveri #1717 na evklid.app, izid v enem stavku pošlji niti revizije ChatGPT (AUDIT-387), sporoči j in zapri nit.
- **Veja:** `claude/project-thread-fkdbjx` na `a9e747637501`; **PR:** [#1714](https://github.com/jakobskerbis/Evklid/pull/1714) (združen 30. 12. 2026), [#1717](https://github.com/jakobskerbis/Evklid/pull/1717) (združen 31. 12. 2026)

## Koordinator profila B

- **Stanje:** DEJAVNA; **profil:** B; **področje:** fakultetne lekcije s skicami in viri, Lean za te lekcije, 3D, zvestoba jedra, pregled stanja profila B; [Koordinator profila B](niti/koordinator-profila-b.md)
- **Naročilo:** Najprej do konca pokrij fiziko na UL FMF (j, 29. 12. 2026)
- **Naslednji korak:** AUDIT-371 in zaokroževanja: popravek, pregled, kartica; štiri lekcije v preverjanju: skici, pregled, branje, objava; para 10 in 11
- **Veja:** `claude/fakultetne-lekcije-4` na `457908737045`; **PR:** [#1725](https://github.com/jakobskerbis/Evklid/pull/1725) (združen 31. 12. 2026), [#1726](https://github.com/jakobskerbis/Evklid/pull/1726) (združen 31. 12. 2026)

## Popravi nezanesljive teste v CI

- **Stanje:** PREMOR; **profil:** A; **področje:** CI, testi; [Popravi nezanesljive teste v CI](niti/popravi-nezanesljive-teste-v-ci.md)
- **Naročilo:** Odpravi nezanesljive teste in počasno namestitev brskalnikov v CI
- **Naslednji korak:** 6. 1. 2027 ponovi meritev ponovitev testov samo na PR-jih po #1702 (skripte v kopiji mape; cilj pod 10 % PR-jev, manjše je boljše; izhodišče 54 %); poglej tudi anketa-teden-splet, varnost in jedro/sw-mesanje
- **Veja:** `claude/project-thread-vz5jiw` na `150a88506b37`; **PR:** [#1702](https://github.com/jakobskerbis/Evklid/pull/1702) (združen 30. 12. 2026), [#1723](https://github.com/jakobskerbis/Evklid/pull/1723) (združen 31. 12. 2026)
- **Neizvedeno in znane napake:** 2026-12-31 01:42Z: jedro/sw-mesanje »nov zavihek in osvežitev« je 30. 12. enkrat potekel (page.reload 10 s), vzrok neznan; ob ponovitvi išči pravo obvisenje service workerja 2026-12-30 05:09Z: audit-271-sodi-poli.test.js je enkrat padel v CI (vzrok neznan, lastnik kalkulator)

## Vzpostavi revizijski PR za ChatGPT

- **Stanje:** DEJAVNA; **profil:** A; **področje:** register AUDIT, recenzije; [Vzpostavi revizijski PR za ChatGPT](niti/vzpostavi-revizijski-pr-za-chatgpt.md)
- **Naročilo:** Vodi register najdb AUDIT (neodvisna revizija ChatGPT), vsako najdbo ponovi v kodi in popravi tiste, ki nimajo svoje niti. Pravila: docs/revizija/README.md na review/chatgpt-audit.
- **Naslednji korak:** 31. 12. zjutraj preveri popravke na evklid.app in zapri najdbe po pogojih iz glave registra; preveri nove komentarje na #539 in #934
- **Veja:** `(ločen HEAD)` na `1040173836fd`; **PR:** [#1697](https://github.com/jakobskerbis/Evklid/pull/1697) (združen 30. 12. 2026), [#1696](https://github.com/jakobskerbis/Evklid/pull/1696) (združen 30. 12. 2026), [#1701](https://github.com/jakobskerbis/Evklid/pull/1701) (združen 30. 12. 2026), [#1708](https://github.com/jakobskerbis/Evklid/pull/1708) (združen 30. 12. 2026), [#1715](https://github.com/jakobskerbis/Evklid/pull/1715) (združen 30. 12. 2026), [#1718](https://github.com/jakobskerbis/Evklid/pull/1718) (združen 30. 12. 2026)
- **Neizvedeno in znane napake:** 2026-12-30 11:16Z: AUDIT-381 (P3, Zvezek: zapis 3e2 pred enoto) in ostanka 375 (naravoslovni pojmi v igrah) in 380 (več kot 300 čakajočih vaj): zapisani, niso naročeni 2026-12-30 05:09Z: ponovni pregled P1 001, 042, 058, 092, 105, 237, 271

## Izboljšaj UI/UX po celem Evklidu

- **Stanje:** DEJAVNA; **profil:** A; **področje:** NEPREVERJENO; [Izboljšaj UI/UX po celem Evklidu](niti/izboljsaj-ui-ux-po-celem-evklidu.md)
- **Naročilo:** j 22. 12. 2026: »Sistematično uzboljsaj vse animacije in modele ter ui/ux v evklidu« (ta nit samo UI/UX; krogi 1–3 združeni in objavljeni 24. 12.). 30. 12. po naročilu koordinatorja: gumb »Začni test« v lekciji pod krogi Nazaj · Naprej na telefonu (#1633)
- **Naslednji korak:** 31. 12. preveri, ali je nocni-preveri (telefon-webkit) zelen in ali se je #1633 sama zaprla; nato KONČANA
- **Veja:** `claude/project-thread-7p57za-12` na `b6a31212e0b3`; **PR:** [#1706](https://github.com/jakobskerbis/Evklid/pull/1706) (združen 30. 12. 2026)
- **Neizvedeno in znane napake:** 2026-12-30 07:40Z: UX-198: lekcije z več povezavami, nemščina na 360 × 640, povečano besedilo

## Vzpostavi trajni projektni spomin Evklida

- **Stanje:** DEJAVNA; **profil:** A; **področje:** projektni spomin, wiki, pravila dela; [Vzpostavi trajni projektni spomin Evklida](niti/vzpostavi-trajni-projektni-spomin-evklida.md)
- **Naročilo:** j, 30. 12. 2026, 04.40 UTC (14 točk): trajni projektni spomin in samodejno vzdrževanje wikija za oba profila; izvesti, ne samo načrtovati; stalna odgovornost.
- **Naslednji korak:** končno poročilo j; nato tedensko vzdrževanje ob četrtkih
- **Veja:** `claude/project-thread-movcnb` na `1fa0f7a0f7aa`; **PR:** [#1705](https://github.com/jakobskerbis/Evklid/pull/1705) (združen 30. 12. 2026)

## Naredi skener zanesljiv

- **Stanje:** DEJAVNA; **profil:** A; **področje:** skener; [Naredi skener zanesljiv](niti/naredi-skener-zanesljiv.md)
- **Naročilo:** Skener naj bere in računa zanesljivo; j, 30. 12. 2026: popravi AUDIT-326, 328, 337 (P1), 339 in 350
- **Naslednji korak:** Združi #1710 ob zelenem CI po vrsti s table; lastnik zapis preveri in dopolni
- **Veja:** `claude/project-thread-0kda1p` na `1ae61e71d922`; **PR:** [#1695](https://github.com/jakobskerbis/Evklid/pull/1695) (združen 30. 12. 2026), [#1710](https://github.com/jakobskerbis/Evklid/pull/1710) (združen 30. 12. 2026)
- **Neizvedeno in znane napake:** 2026-12-30 05:09Z: znan robni primer 2^3^2/2 m

## Naredi wiki za razvoj Evklida

- **Stanje:** PREMOR; **profil:** A; **področje:** wiki; [Naredi wiki za razvoj Evklida](niti/naredi-wiki-za-razvoj-evklida.md)
- **Naročilo:** Wiki za razvoj (Obsidian, iPad, Android) in tedenski pregled izboljšav (ponedeljek)
- **Naslednji korak:** Ponedeljkov pregled izboljšav; po združitvi prevzame objavo spletnega wikija ob spremembah
- **Veja:** `main` na `c03f88307882`

## Naredi zvezek, ki bere in riše natančno

- **Stanje:** PREMOR; **profil:** A; **področje:** Zvezek; [Naredi zvezek, ki bere in riše natančno](niti/naredi-zvezek-ki-bere-in-rise-natancno.md)
- **Naročilo:** Zvezek bere rokopis in riše natančno
- **Naslednji korak:** Po združitvi #1695 preveri Zvezek; sicer čaka novo naročilo j
- **Veja:** `main` na `c03f88307882`

## Dokončaj modularizacijo in varnost strežnika

- **Stanje:** PREMOR; **profil:** A; **področje:** strežnik, mape; [Dokončaj modularizacijo in varnost strežnika](niti/dokoncaj-modularizacijo-in-varnost-streznika.md)
- **Naročilo:** Razdeli velike datoteke in mape brez spremembe vedenja
- **Naslednji korak:** Lastnik ali koordinator naj odloči: uskladiti z main ali zapreti
- **Veja:** `claude/project-thread-d1yp8a-app-razdeli` na `819a6db5dfe4`; **PR:** [#1422](https://github.com/jakobskerbis/Evklid/pull/1422) (odprt, **spor z main**, CI rdeč (1)), [#1423](https://github.com/jakobskerbis/Evklid/pull/1423) (odprt, **spor z main**, CI rdeč (2)), [#1426](https://github.com/jakobskerbis/Evklid/pull/1426) (odprt, CI zelen), [#1427](https://github.com/jakobskerbis/Evklid/pull/1427) (odprt, CI zelen), [#1471](https://github.com/jakobskerbis/Evklid/pull/1471) (odprt, CI zelen)

## Prevzemi delo profila B

- **Stanje:** DEJAVNA; **profil:** A; **področje:** koordinacija med profiloma; [Prevzemi delo profila B](niti/prevzemi-delo-profila-b.md)
- **Naročilo:** Vse, kar je prej vodil koordinator B; nova navodila j v živi del
- **Naslednji korak:** Ob novem trajnem navodilu j ga zapiši (do združitve orodij v živi del); ob spremembi stanja P1 posodobi pilot-pripravljenost
- **Veja:** `main` na `a996fc0555b2`
- **Neizvedeno in znane napake:** 2026-12-30 05:09Z: docs/pilot-pripravljenost.md je iz 1. 12.: našteva 6 P1, zdaj jih je 9

## Priklopi ChatGPT-jevo jedro k sodbi SymPy

- **Stanje:** PREMOR; **profil:** A; **področje:** jedro, Lean; [Priklopi ChatGPT-jevo jedro k sodbi SymPy](niti/priklopi-chatgpt-jevo-jedro-k-sodbi-sympy.md)
- **Naročilo:** Dokazi Lean za fakultetne lekcije (cilj vsaj 60 % vrstic); jedro kot drugo mnenje k SymPy
- **Naslednji korak:** Ko koordinator sprosti porabo: dva neodvisna pregleda teh 16 lekcij, nato drugih 12 (mehanika, elektromagnetizem, optimizacija, organska kemija)
- **Veja:** `claude/project-thread-0zaodb-uninove` na `ed584848aedf`
- **Neizvedeno in znane napake:** 2026-12-30 05:09Z: 8 lekcij je začela druga seja: najprej preveri, ali jih še dokončuje

## Odprti PR

Nedokončane spremembe na GitHubu, tudi iz niti brez delovnega zapisa.

- [#1736](https://github.com/jakobskerbis/Evklid/pull/1736) Kalkulator: »6/2+1« ni količnik, točen izpis velikih in majhnih rešitev, ena točka dotika, logaritemske enačbe v RAD (AUDIT-391, 393, 395, … · veja `claude/project-thread-nlvj2s-a393`
- [#1735](https://github.com/jakobskerbis/Evklid/pull/1735) Učbenik: pomen črk po nalogah v vadbeni poli; odstotek v Napredku; a/b pri 2e-3 (AUDIT-396, 398, 400) · veja `claude/project-thread-onj59l-n539-deset`
- [#1734](https://github.com/jakobskerbis/Evklid/pull/1734) Zvezek: e-zapis tik pred enoto in brez vodilne ničle (AUDIT-394) · veja `claude/project-thread-oq9k7t-a394`
- [#1733](https://github.com/jakobskerbis/Evklid/pull/1733) Bump the npm-minor-patch group across 1 directory with 6 updates · veja `dependabot/npm_and_yarn/npm-minor-patch-1d5c1d9f8a`
- [#1731](https://github.com/jakobskerbis/Evklid/pull/1731) Bump js-yaml from 4.3.2 to 4.3.3 in /mobile · veja `dependabot/npm_and_yarn/mobile/js-yaml-4.3.3`
- [#1728](https://github.com/jakobskerbis/Evklid/pull/1728) AUDIT-371: drobne napake v fakultetnih lekcijah in skicah, zaokroževanja · veja `claude/lekcije-popravki-371`
- [#1707](https://github.com/jakobskerbis/Evklid/pull/1707) Bump ua-parser-js from 0.7.41 to 0.7.42 in /mobile · veja `dependabot/npm_and_yarn/mobile/ua-parser-js-0.7.42`
- [#1687](https://github.com/jakobskerbis/Evklid/pull/1687) Bump node-forge from 1.4.5 to 1.5.0 in /mobile · veja `dependabot/npm_and_yarn/mobile/node-forge-1.5.0`
- [#1579](https://github.com/jakobskerbis/Evklid/pull/1579) (osnutek) Zvezek: PDF neskončne table upošteva spremenljivke iz nenaloženih kosov · veja `chatgpt/zvezek-pdf-kontekst-539`
- [#1495](https://github.com/jakobskerbis/Evklid/pull/1495) (osnutek) NE ZDRUŽI: Folio – celostni oblikovni poskus · veja `chatgpt/folio-test`
- [#1494](https://github.com/jakobskerbis/Evklid/pull/1494) Bump the actions-minor-patch group across 1 directory with 2 updates · veja `dependabot/github_actions/actions-minor-patch-691d920fc0`
- [#1491](https://github.com/jakobskerbis/Evklid/pull/1491) AUDIT-191: prazen krožec pri odstranljivi prekinitvi na grafu · veja `codex/graf-odstranljiva-prekinitev`
- [#1484](https://github.com/jakobskerbis/Evklid/pull/1484) Improve English landing page and core interface copy · veja `chatgpt/en-interface-copy-review-2026-12-11`
- [#1471](https://github.com/jakobskerbis/Evklid/pull/1471) public/app.js v 10 modulov, strežnik jih pošlje kot en modul (prvo nalaganje enako) · veja `claude/project-thread-d1yp8a-appjs`
- [#1427](https://github.com/jakobskerbis/Evklid/pull/1427) docs/ po mapah: vsebina, instruktor, varnost, objava, posel · veja `claude/project-thread-d1yp8a-docs`
- [#1426](https://github.com/jakobskerbis/Evklid/pull/1426) public/ po mapah: 87 modulov v 14 področnih map · veja `claude/project-thread-d1yp8a-javno`
- [#1423](https://github.com/jakobskerbis/Evklid/pull/1423) Skripte: preveri-aplikacijo in meritev-zmogljivosti razdeljeni v module · veja `claude/project-thread-d1yp8a-skripte-razdeli`
- [#1422](https://github.com/jakobskerbis/Evklid/pull/1422) Strežnik: server/app.js razdeljen v module (2.770 → 497 vrstic) · veja `claude/project-thread-d1yp8a-app-razdeli`
- [#1391](https://github.com/jakobskerbis/Evklid/pull/1391) (osnutek) Lean coverage: ordinary exact periodic solution notation (offline only) · veja `chatgpt/lean-pokritost-trig`
- [#1390](https://github.com/jakobskerbis/Evklid/pull/1390) (osnutek) Offline mathematical integration: address REV-01–07 · veja `chatgpt/lean-jedro-integracija-rev`
- [#1367](https://github.com/jakobskerbis/Evklid/pull/1367) (osnutek) Dnevnik v zvezku: inštruktor sprejme vprašanje iz zvezka (za stikalom, 1. del) · veja `claude/project-thread-drh1id`
- [#1198](https://github.com/jakobskerbis/Evklid/pull/1198) (osnutek) Lean L2: dokazi lekcij 6. razreda (MAT-OS-6) · veja `claude/lean-l2-os6`
- [#1195](https://github.com/jakobskerbis/Evklid/pull/1195) (osnutek) Lean L3: dokazi izpitnih pol (NPZ 6, NPZ 9, poklicna matura 2024) · veja `claude/lean-l3-pole`
- [#1172](https://github.com/jakobskerbis/Evklid/pull/1172) (osnutek) Lean L5: delavec na prenosniku (vrsta dokazov, varnostni filter) · veja `claude/lean-l5-delavec`
- [#1148](https://github.com/jakobskerbis/Evklid/pull/1148) (osnutek) Načrt dviga kakovosti do 9,5 za profil B (NE ZDRUŽI brez j) · veja `claude/project-thread-o62c5n-nacrt`
- [#934](https://github.com/jakobskerbis/Evklid/pull/934) (osnutek) Neodvisni audit Evklida – predlogi izboljšav (NE ZDRUŽI) · veja `review/chatgpt-audit`
- [#587](https://github.com/jakobskerbis/Evklid/pull/587) (osnutek) Atlas v2: postopek na stegnenici (NE ZDRUŽI) · veja `claude/atlas-v2-stegnenica`
