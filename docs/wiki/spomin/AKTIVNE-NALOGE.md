# Aktivne naloge

> [!info] Samodejna stran, ne urejaj je ročno
> Vsaka naloga ima lastnika, stanje in naslednji korak. Skript `scripts/spomin/zivo.mjs` (`node scripts/spomin.mjs osvezi`), `main` na `dc4b874eef`. Vsebina nazadnje spremenjena: 2026-12-30 05:54 UTC.

## Vzpostavi trajni projektni spomin Evklida

- **Stanje:** DEJAVNA; **profil:** A; **področje:** projektni spomin, wiki, pravila dela; [Vzpostavi trajni projektni spomin Evklida](niti/vzpostavi-trajni-projektni-spomin-evklida.md)
- **Naročilo:** j, 30. 12. 2026, 04.40 UTC (14 točk): trajni projektni spomin in samodejno vzdrževanje wikija za oba profila; izvesti, ne samo načrtovati; stalna odgovornost.
- **Naslednji korak:** Najdbe pregleda popravi, ob zelenem CI pošlji j kartico za združitev #1705 (po zapori: #1703, #1702, #1696, #1701); po združitvi objavi spletni wiki, uredi živo ploščo, končno poročilo
- **Veja:** `claude/project-thread-movcnb` na `05121f289ab3`; **PR:** [#1705](https://github.com/jakobskerbis/Evklid/pull/1705) (odprt, CI rdeč (1))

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

## Izboljšaj 3D modele laboratorija in atlasa

- **Stanje:** ČAKA NA J; **profil:** A; **področje:** 3D; [Izboljšaj 3D modele laboratorija in atlasa](niti/izboljsaj-3d-modele-laboratorija-in-atlasa.md)
- **Naročilo:** 3D modeli laboratorija in atlasa proti slepi oceni 9,5 (večje je boljše)
- **Naslednji korak:** Po odgovoru j združi ob zelenem CI ali naredi še en krog; potem črevo (tretji krog), želodec, uho
- **Veja:** `claude/atlas-tkiva` na `6a5e772d6e5c`; **PR:** [#1677](https://github.com/jakobskerbis/Evklid/pull/1677) (odprt, za main, CI zelen), [#1669](https://github.com/jakobskerbis/Evklid/pull/1669) (odprt, **spor z main**, CI zelen)
- **Neizvedeno in znane napake:** 2026-12-30 05:09Z: atlas na telefonu ni preverjen

## Naredi skener zanesljiv

- **Stanje:** DEJAVNA; **profil:** A; **področje:** skener; [Naredi skener zanesljiv](niti/naredi-skener-zanesljiv.md)
- **Naročilo:** Skener naj bere in računa zanesljivo; j, 30. 12. 2026: popravi AUDIT-326, 328, 337 (P1), 339 in 350
- **Naslednji korak:** Ko je #1697 združen, uskladi #1695 z main, združi ob zelenem CI in SHA pošlji niti revizije in niti kalkulatorja
- **Veja:** `claude/project-thread-0kda1p` na `1ab2d1291c65`; **PR:** [#1695](https://github.com/jakobskerbis/Evklid/pull/1695) (združen 30. 12. 2026)
- **Neizvedeno in znane napake:** 2026-12-30 05:09Z: znan robni primer 2^3^2/2 m

## Popravi napake v kalkulatorju (AUDIT-271–276, 301)

- **Stanje:** DEJAVNA; **profil:** A; **področje:** kalkulator in preverjanje odgovorov; [Popravi napake v kalkulatorju (AUDIT-271–276, 301)](niti/popravi-napake-v-kalkulatorju-audit-271-276-301.md)
- **Naročilo:** j, 30. 12. 2026, kartica niti revizije »Popravi resni in srednje«: AUDIT-338 (P1), nato 340–349 in 351; prej odobreno 273, 322, 324, 325, 329, 301. Majhne najdbe (skupina 367) niso odobrene.
- **Naslednji korak:** Po združitvi #1697 in #1695 uskladi in združi najprej #1703 (AUDIT-338), nato #1683 in #1699; potem obvesti nit za nezanesljive teste (#1702)
- **Veja:** `claude/project-thread-nlvj2s-a338` na `bf4dba1515a1`; **PR:** [#1683](https://github.com/jakobskerbis/Evklid/pull/1683) (odprt, **spor z main**, CI zelen), [#1699](https://github.com/jakobskerbis/Evklid/pull/1699) (odprt, **spor z main**, CI ni tekel), [#1703](https://github.com/jakobskerbis/Evklid/pull/1703) (odprt, **spor z main**, CI zelen)
- **Neizvedeno in znane napake:** 2026-12-30 05:09Z: AUDIT-340, 344, 346, 347, 348, 351 v enem PR (v delu); 341, 342, 343, 345, 349; 273 ostanek, 322, 324, 329; 325; 301 ostanek

## Popravi nezanesljive teste v CI

- **Stanje:** DEJAVNA; **profil:** A; **področje:** CI, testi; [Popravi nezanesljive teste v CI](niti/popravi-nezanesljive-teste-v-ci.md)
- **Naročilo:** Odpravi nezanesljive teste in počasno namestitev brskalnikov v CI
- **Naslednji korak:** Ko nit kalkulatorja sporoči, uskladi in združi #1702, preveri predpomnilnik brskalnikov na main; čez teden dni ponovi meritev
- **Veja:** `claude/project-thread-vz5jiw` na `7d980f82b2bc`; **PR:** [#1702](https://github.com/jakobskerbis/Evklid/pull/1702) (odprt, **spor z main**, CI zelen)
- **Neizvedeno in znane napake:** 2026-12-30 05:09Z: audit-271-sodi-poli.test.js je enkrat padel v CI (vzrok neznan, lastnik kalkulator)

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

## Vzpostavi revizijski PR za ChatGPT

- **Stanje:** DEJAVNA; **profil:** A; **področje:** register AUDIT, recenzije; [Vzpostavi revizijski PR za ChatGPT](niti/vzpostavi-revizijski-pr-za-chatgpt.md)
- **Naročilo:** Vodi register najdb AUDIT in popravke najdb, ki nimajo svoje niti; ureja vrsto nujnih združitev 30. 12.
- **Naslednji korak:** Združi #1697 ob zelenem CI, obvesti skener; po #1702 združi #1696 in #1701; nato odstrani zaporo z živega dela
- **Veja:** `claude/project-thread-onj59l-n539-priprava` na `acdbfa89ab48`; **PR:** [#1697](https://github.com/jakobskerbis/Evklid/pull/1697) (združen 30. 12. 2026), [#1696](https://github.com/jakobskerbis/Evklid/pull/1696) (odprt, za main, CI zelen), [#1701](https://github.com/jakobskerbis/Evklid/pull/1701) (odprt, za main, CI zelen)
- **Neizvedeno in znane napake:** 2026-12-30 05:09Z: ponovni pregled P1 001, 042, 058, 092, 105, 237, 271

## Odprti PR

Nedokončane spremembe na GitHubu, tudi iz niti brez delovnega zapisa.

- [#1705](https://github.com/jakobskerbis/Evklid/pull/1705) Trajni projektni spomin: register odločitev, delovni zapisi niti in samodejni wiki · veja `claude/project-thread-movcnb`
- [#1704](https://github.com/jakobskerbis/Evklid/pull/1704) Kalkulator: neznanka z indeksom, natipkana pretvorba enot, ostanek števila v odgovoru (AUDIT-338, 274, 327) · veja `claude/project-thread-nlvj2s-skupaj`
- [#1703](https://github.com/jakobskerbis/Evklid/pull/1703) Kalkulator: enačba z neznanko z indeksom (v₀, x₁) ima rešitev (AUDIT-338) · veja `claude/project-thread-nlvj2s-a338`
- [#1702](https://github.com/jakobskerbis/Evklid/pull/1702) Nezanesljivi testi in namestitev brskalnikov v CI; napis med čakanjem na počasni napravi · veja `claude/project-thread-vz5jiw`
- [#1701](https://github.com/jakobskerbis/Evklid/pull/1701) Vadnica, igre, dnevna uganka, zapiski in ustno (AUDIT-353–356, 358, 361, 364) · veja `claude/project-thread-onj59l-n539-vaje`
- [#1699](https://github.com/jakobskerbis/Evklid/pull/1699) Vadnica: »3!«, »3e999«, »3x«, »3 ali 4« niso odgovor 3 (AUDIT-327) · veja `claude/project-thread-nlvj2s-c327`
- [#1696](https://github.com/jakobskerbis/Evklid/pull/1696) Izrez pole, poročilo o pilotu, točne ničle in ovojnica v skici (AUDIT-249, 352, 365, 366) · veja `claude/project-thread-onj59l-n539-mali`
- [#1689](https://github.com/jakobskerbis/Evklid/pull/1689) Pravila in wiki: vsako pravilo ima en vir, brez podvojenih in zastarelih navodil · veja `claude/poenotena-pravila`
- [#1687](https://github.com/jakobskerbis/Evklid/pull/1687) Bump node-forge from 1.4.5 to 1.5.0 in /mobile · veja `dependabot/npm_and_yarn/mobile/node-forge-1.5.0`
- [#1686](https://github.com/jakobskerbis/Evklid/pull/1686) Bump the npm-minor-patch group across 1 directory with 15 updates · veja `dependabot/npm_and_yarn/npm-minor-patch-e6bb692120`
- [#1683](https://github.com/jakobskerbis/Evklid/pull/1683) Kalkulator: natipkana pretvorba z 10⁻⁹ in pikami med tisočicami (AUDIT-274 ostanek) · veja `claude/project-thread-nlvj2s-a274b`
- [#1677](https://github.com/jakobskerbis/Evklid/pull/1677) Atlas telesa: prava tkiva, zaobljene kosti in novo tanko črevo · veja `claude/atlas-tkiva`
- [#1669](https://github.com/jakobskerbis/Evklid/pull/1669) Laboratorij: fotografski prikaz za pet poskusov (galvanski člen, slina, energija, hitrost, elektroliza) · veja `claude/project-thread-fsvpsk`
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
