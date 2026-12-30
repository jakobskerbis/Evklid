# Merila kakovosti (150)

> Samodejno ustvarjeno z `node scripts/wiki.mjs` (2026-12-30, izhodiščni commit df016a5ea8); vir: `docs/kakovost/register-150.csv` ([zadnje spremembe](https://github.com/jakobskerbis/Evklid/commits/main/docs/kakovost/register-150.csv)). Ne urejaj ročno. Nazaj na [Domov](../Domov.md).

Meril: **150** na 30 področjih. Stanje po registru: Ni začeto **148**, V izvedbi **2**.

Stanje pove, kaj je zapisal lastnik merila, **ne** kaj je danes izmerjeno; če je datum registra star, so stanja lahko zastarela.
Pravila merjenja: [Kakovost](../../kakovost/README.md).

## Arhitektura strežnika

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **SRV-1** Vrstice server/app.js | manjše je boljše | 2.770 | ≤ 600 | P2 | MAP | Ni začeto |
| **SRV-2** Vrstice največje funkcije (obdelovalec sporočila) | manjše je boljše | 1.062 | ≤ 300 | P2 | STR | Ni začeto |
| **SRV-3** Krogi strežniških modulov | manjše je boljše | 1 krog, 6 modulov | 0 | P2 | STR | Ni začeto |
| **SRV-4** Krožni pari map v server/ | manjše je boljše | 38 | ≤ 10 | P3 | STR | Ni začeto |
| **SRV-5** Varna zaustavitev in obnova z dnevnikom | večje je boljše | združeno (#1432, #1434) | preizkušeno na kopiji mesečno | P0 | STR | Ni začeto |

## Arhitektura odjemalca

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **CLI-1** Vrstice public/app.js | manjše je boljše | 5.073 | ≤ 3.500 | P2 | MAP | Ni začeto |
| **CLI-2** Imena, ki jih vadnica.js uvozi iz app.js | manjše je boljše | 57 | ≤ 15 | P2 | UX | Ni začeto |
| **CLI-3** Implementacije predaje inštruktorju | manjše je boljše | 4 | 1 | P1 | UX | Ni začeto |
| **CLI-4** Razmerje removeEventListener / addEventListener | večje je boljše | 2 / 115 (0,017) | ≥ 0,5 v pogledih, ki se zapirajo | P3 | UX | Ni začeto |
| **CLI-5** Klici API s časovno mejo | večje je boljše | 0 % | 100 % | P1 | UX | Ni začeto |

## Kakovost kode

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **KOD-1** Stikala EVKLID_* brez lastnika in privzete vrednosti | manjše je boljše | 244 različnih imen, brez seznama | 0 | P2 | STR | Ni začeto |
| **KOD-2** Datoteke z izjemo meje velikosti | manjše je boljše | 27 | ≤ 15 | P3 | MAP | Ni začeto |
| **KOD-3** Podvojeni bloki kode ≥ 30 vrstic | manjše je boljše | NI IZMERJENO | −50 % | P3 | MAP | Ni začeto |
| **KOD-4** Opozorila CodeQL na main | manjše je boljše | NI IZMERJENO | 0 visokih | P2 | STR | Ni začeto |
| **KOD-5** Novi moduli ≤ 1.500 vrstic | večje je boljše | 100 % (varovalo) | 100 % | P3 | vsi | Ni začeto |

## Podatkovna baza

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **DB-1** Ročni BEGIN brez skupne pomoči | manjše je boljše | 20 | 0 | P2 | STR | Ni začeto |
| **DB-2** Dni kopij na disku pri 100 učencih | večje je boljše | NI IZMERJENO | ≥ 7 | P0 | STR | Ni začeto |
| **DB-3** Dni od zadnje preizkušene obnove | manjše je boljše | NI IZMERJENO | ≤ 31 | P0 | STR | Ni začeto |
| **DB-4** Celovitost: PRAGMA integrity_check in foreign_key_check | manjše je boljše | NI IZMERJENO | 0 napak | P1 | STR | Ni začeto |
| **DB-5** Čas SQL na sporočilo | manjše je boljše | ~4 ms od 17 ms | ≤ 4 ms | P3 | STR | Ni začeto |

## Varnost in zasebnost

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **SEC-1** Odprte ugotovitve ASVS L1 | manjše je boljše | 0 srednjih | 0 | P1 | STR | Ni začeto |
| **SEC-2** Odprte ugotovitve SRV/SEC zunanje revizije | manjše je boljše | 6 (SRV-001…005, SEC-003) | 0 | P1 | STR | Ni začeto |
| **SEC-3** Izolacija računov: test dostopa do tujega profila na vseh poteh /api | večje je boljše | NI IZMERJENO | 100 % poti | P0 | STR | Ni začeto |
| **SEC-4** Visoka opozorila odvisnosti | manjše je boljše | 2 (mobilna) | 0 | P2 | STR | Ni začeto |
| **SEC-5** Zunanji varnostni pregled | večje je boljše | ni | opravljen pred komercialno objavo | P3 | TA | Ni začeto |

## AI-inštruktor

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **INS-1** Napačna sodba ali trditev, skriti nabor v2 | manjše je boljše | 6,8 % (n = 162) | ≤ 5 % | P1 | INŠ | Ni začeto |
| **INS-2** Napačna sodba ali trditev, javni nabor v2 | manjše je boljše | 9,5 % (n = 264) | ≤ 3 % | P1 | INŠ | Ni začeto |
| **INS-3** Pedagogika (ocena Opus 0–10) | večje je boljše | 6,04 javni v2 | ≥ 8 | P2 | INŠ | Ni začeto |
| **INS-4** Prepoznana napačna predstava (skupina predstave) | večje je boljše | modul ni povezan | ≥ 90 % | P1 | INŠ | Ni začeto |
| **INS-5** Napačne sodbe na skritem BIO K-16 | manjše je boljše | NI IZMERJENO | ≤ 5 % | P1 | INŠ | Ni začeto |

## Matematično jedro in Lean

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **JED-1** Delež matematičnih trditev Evklida z dokazom | večje je boljše | 10,2 % | ≥ 60 % | P2 | JED | Ni začeto |
| **JED-2** Pravila sodb z dokazom Lean | večje je boljše | 38 od 291 izrekov citiranih | 100 % pravil | P1 | JED | Ni začeto |
| **JED-3** Izreki s sorry | manjše je boljše | 0 | 0 | P0 | JED | Ni začeto |
| **JED-4** Družine v registru s statusom več kot osnutek | večje je boljše | 0 od 295 | ≥ 111 (P1 družine) | P2 | JED | Ni začeto |
| **JED-5** Neskladja jedro / SymPy na 300 slepih | manjše je boljše | 0 od 21 sodb | 0 | P1 | JED | Ni začeto |

## Simbolično računanje

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **SYM-1** Maturitetni koraki s sodbo kode | večje je boljše | 36/121 (30 %) | ≥ 75 % | P1 | POK | Ni začeto |
| **SYM-2** Slepi primeri s sodbo kode | večje je boljše | 50/300 (17 %) | ≥ 30 % | P1 | POK | Ni začeto |
| **SYM-3** Lažne potrditve na vseh naborih | manjše je boljše | 0 | 0 | P0 | POK | Ni začeto |
| **SYM-4** Lažne zavrnitve na vseh naborih | manjše je boljše | 0 | 0 | P1 | POK | Ni začeto |
| **SYM-5** Zaznana izguba rešitve in nepopolna rešitev | večje je boljše | NI IZMERJENO | ≥ 80 % | P1 | POK | Ni začeto |

## Znanstveni kalkulator

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **ZK-1** Pravilni izračuni na referenčnem naboru | večje je boljše | 20/20 vzorec | 100 % na ≥ 500 | P1 | KAL | Ni začeto |
| **ZK-2** Ugotovitve kalkulatorja v ponovnem pregledu | manjše je boljše | ~15 | 0 | P2 | KAL | Ni začeto |
| **ZK-3** Odprte ugotovitve NOVO | manjše je boljše | 3 | 0 | P3 | KAL | Ni začeto |
| **ZK-4** Dogovorjeno pravilo za 0^0 s testom | večje je boljše | ni | test | P3 | KAL | Ni začeto |
| **ZK-5** Napake axe na zaslonu kalkulatorja | manjše je boljše | 0 | 0 | P2 | KAL | Ni začeto |

## Grafični kalkulator

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **GK-1** Napake WebKit v nočni matriki | manjše je boljše | ≥ 1 (AUDIT-171) | 0 | P1 | KAL | Ni začeto |
| **GK-2** Grafi z besedilnim opisom | večje je boljše | 0 % | 100 % | P2 | KAL | Ni začeto |
| **GK-3** Krogi modulov CAS | manjše je boljše | 1 | 0 | P3 | KAL | Ni začeto |
| **GK-4** Odprte ugotovitve grafa (072–074, 076) | manjše je boljše | 4 | 0 | P3 | KAL | Ni začeto |
| **GK-5** Čas izrisa 10 funkcij na telefonu | manjše je boljše | NI IZMERJENO | ≤ 200 ms | P3 | KAL | Ni začeto |

## Skener nalog

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **SKE-1** Lažni »Napačno« na naboru skenerja | manjše je boljše | ≥ 2 vrsti (AUDIT-182, 183) | 0 | P1 | SKE | Ni začeto |
| **SKE-2** Lažni »Preverjeno« | manjše je boljše | 0 po #1407 | 0 | P0 | SKE | Ni začeto |
| **SKE-3** Šolske naloge, rešene lokalno | večje je boljše | NI IZMERJENO | ≥ 90 % | P1 | SKE | Ni začeto |
| **SKE-4** Sodbe skenerja z dvema neodvisnima potema | večje je boljše | 0 % | ≥ 50 % | P2 | SKE | Ni začeto |
| **SKE-5** Fotografija gre z nalogo inštruktorju | večje je boljše | ne | da | P2 | SKE | Ni začeto |

## Učna pot in pedagogika

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **UP-1** Osvojene teme s ponovitvijo po 32 dneh | večje je boljše | 0 % (stikalo izklopljeno) | 100 % | P1 | E20 | Ni začeto |
| **UP-2** Teme »osvojeno« z zadnjo ponovitvijo napačno | manjše je boljše | NI IZMERJENO | 0 | P2 | E20 | Ni začeto |
| **UP-3** Priklic po 30 dneh | večje je boljše | NI IZMERJENO | ≥ 70 % | P2 | E20 | Ni začeto |
| **UP-4** Ponovitve na dan na učenca | manjše je boljše | NI IZMERJENO | ≤ 10 | P2 | E20 | Ni začeto |
| **UP-5** Šibke teme drugih virov v dnevnem načrtu | večje je boljše | 0 od 10 virov | 10 od 10 | P1 | E20 | Ni začeto |

## Vadnica in generatorji

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **VAD-1** Teme poti z generatorjem | večje je boljše | 521/521 | 521/521 | P3 | — | Ni začeto |
| **VAD-2** Številski generatorji z neodvisno kontrolo | večje je boljše | 0 % | ≥ 80 % | P1 | POK | Ni začeto |
| **VAD-3** Neskladja ključa generatorja in SymPy | manjše je boljše | NI IZMERJENO | 0 | P0 | POK | Ni začeto |
| **VAD-4** Odprte ugotovitve generatorjev (AUDIT-089, 110) | manjše je boljše | 2 | 0 | P3 | POK | Ni začeto |
| **VAD-5** Delež nalog izbirnega tipa pri BIO | manjše je boljše | 79 % | ≤ 50 % | P3 | VSE | Ni začeto |

## Učbeniki

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **UCB-1** Lekcije s pregledom učitelja | večje je boljše | 0/767 | vzorec 30 na predmet | P1 | TA | Ni začeto |
| **UCB-2** Lekcije, ki ne gredo skozi check-lesson --strogo | manjše je boljše | 0 | 0 | P1 | VSE | Ni začeto |
| **UCB-3** Lekcije v osnutku | manjše je boljše | 8 | 0 | P3 | VSE | Ni začeto |
| **UCB-4** Napake na lekcijo po pregledu učitelja | manjše je boljše | NI IZMERJENO | objavljena stopnja | P1 | TA | Ni začeto |
| **UCB-5** Zavajajoče oznake pregleda v vmesniku | manjše je boljše | NI IZMERJENO | 0 | P1 | UX | Ni začeto |

## Skladnost z učnimi načrti

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **UN-1** Katalog mature MAT | večje je boljše | 508/513 | 513/513 | P2 | VSE | Ni začeto |
| **UN-2** Katalog mature FIZ | večje je boljše | 72 % | ≥ 90 % | P2 | VSE | Ni začeto |
| **UN-3** Katalog mature KEM | večje je boljše | 47 % | ≥ 90 % | P2 | VSE | Ni začeto |
| **UN-4** Katalog mature BIO s preslikavo | večje je boljše | 0 % | 100 % | P2 | VSE | Ni začeto |
| **UN-5** Cilji učnega načrta OŠ/gimnazije s preslikavo | večje je boljše | NI IZMERJENO | ≥ 90 % | P2 | VSE | Ni začeto |

## Priprava na izpite

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **IZP-1** Maturitetne pole na predmet (BIO, FIZ, KEM) | večje je boljše | 1 / 1 / 1 | ≥ 3 | P2 | VSE | Ni začeto |
| **IZP-2** Naloge poskusne pole s samodejnim točkovanjem | večje je boljše | NI IZMERJENO | ≥ 60 % številskih | P2 | POK | Ni začeto |
| **IZP-3** Priprava na test iz šibkih tem | večje je boljše | ne | da | P2 | E20 | Ni začeto |
| **IZP-4** Napaka napovedi pripravljenosti | manjše je boljše | NI IZMERJENO | ≤ 1 ocena | P2 | E20 | Ni začeto |
| **IZP-5** Napake dimnega testa poskusne pole | manjše je boljše | 20 na iPad ležeče | 0 | P3 | UX | Ni začeto |

## Digitalni zvezek

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **ZVE-1** Izgubljene strani ob odjavi | manjše je boljše | vse neposlane | 0 | P0 | ZVE | Ni začeto |
| **ZVE-2** Nestabilni testi Zvezka | manjše je boljše | ≥ 1 (AUDIT-180) | 0 | P2 | ZVE | Ni začeto |
| **ZVE-3** Povprečna velikost Zvezka na učenca | manjše je boljše | NI IZMERJENO | izmerjeno, ≤ 5 MB | P0 | STR | Ni začeto |
| **ZVE-4** Spori, rešeni brez podvojene strani | večje je boljše | 0 % (kopija) | ≥ 50 % | P3 | ZVE | Ni začeto |
| **ZVE-5** Zvezek piše v model znanja | večje je boljše | ne | da | P2 | ZVE | Ni začeto |

## Virtualni laboratorij

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **LAB-1** Poskusi s testom vrednosti iz literature | večje je boljše | 32/32 | 100 % | P2 | — | Ni začeto |
| **LAB-2** Poskusi BIO | večje je boljše | 2 | ≥ 6 | P3 | — | Ni začeto |
| **LAB-3** Lekcije s povezanim poskusom in obratno | večje je boljše | NI IZMERJENO | vse s poskusom | P2 | UX | Ni začeto |
| **LAB-4** Poskusi s človeškim strokovnim pregledom | večje je boljše | 0 | vzorec | P3 | TA | Ni začeto |
| **LAB-5** Rezultati laboratorija v modelu znanja | večje je boljše | samo štetje | po temi | P2 | E20 | Ni začeto |

## 3D-modeli in simulacije

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **3D-1** Modeli z navedenim virom | večje je boljše | vsi organi | 100 % | P3 | — | Ni začeto |
| **3D-2** Testi 3D in simulacij | večje je boljše | 59 + 4 | ne pade | P3 | — | Ni začeto |
| **3D-3** Dvig kviza pred in po 3D | večje je boljše | NI IZMERJENO | ≥ 10 točk | P3 | — | Ni začeto |
| **3D-4** Čas nalaganja organa na telefonu | manjše je boljše | NI IZMERJENO | ≤ 3 s | P3 | — | Ni začeto |
| **3D-5** Modeli s strokovnim pregledom | večje je boljše | 0 | vzorec | P3 | TA | Ni začeto |

## UX na telefonu

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **TEL-1** Dotiki do skenerja | manjše je boljše | 2 | 1 | P2 | UX | Ni začeto |
| **TEL-2** Dotiki od naloge do inštruktorja s kontekstom | manjše je boljše | 2 in izguba naloge | 1 | P1 | UX | Ni začeto |
| **TEL-3** Prekrivanja na 9 napravah | manjše je boljše | 0 (26. 11.) | 0 | P2 | UX | Ni začeto |
| **TEL-4** Čas do vidne Učne poti pri 4× počasnejšem CPU | manjše je boljše | 20,9 s (13. 11.) | ≤ 4 s | P1 | UX | Ni začeto |
| **TEL-5** Dotiki razlaga → zvezek → vaja | manjše je boljše | ~24 | ≤ 12 | P2 | UX | Ni začeto |

## UX na tablici

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **TAB-1** Posnetki iPada ležeče z vidno nalogo ob orodju | večje je boljše | 0 % | 100 % | P2 | UX | Ni začeto |
| **TAB-2** Napake dimnega testa ipad-1024 | manjše je boljše | 20 na temo | 0 | P3 | UX | Ni začeto |
| **TAB-3** Zavihki tipkovnice ≥ 44 px | večje je boljše | < 40 px | 100 % | P2 | UX | Ni začeto |
| **TAB-4** Prostor za sporočila v nizkem ležečem oknu | večje je boljše | 48 px | ≥ 200 px | P3 | UX | Ni začeto |
| **TAB-5** Pisalo: zakasnitev poteze v Zvezku | manjše je boljše | 28/41 ms (brez naprave) | ≤ 16 ms | P3 | ZVE | Ni začeto |

## UX na računalniku

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **RAC-1** Pritiski Tab do vsebine | manjše je boljše | 13 | ≤ 2 | P2 | UX | Ni začeto |
| **RAC-2** Podvojene vidne oznake | manjše je boljše | 1 (Matura) | 0 | P3 | UX | Ni začeto |
| **RAC-3** Glavna orodja na en klik | večje je boljše | 3/4 (Zvezek 2) | 4/4 | P3 | UX | Ni začeto |
| **RAC-4** Tok »racunalnik« v preveri-aplikacijo zelen | večje je boljše | da | da | P2 | UX | Ni začeto |
| **RAC-5** Ohranjeno stanje ob prehodu med moduli | večje je boljše | 3/7 | 7/7 | P1 | UX | Ni začeto |

## Dostopnost

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **DOS-1** Glavni zasloni brez napak axe | večje je boljše | 19/20 | 20/20 | P2 | UX | Ni začeto |
| **DOS-2** Opravila, izvedljiva z bralnikom zaslona | večje je boljše | 0 preizkušenih | 5/5 | P2 | UX | Ni začeto |
| **DOS-3** Besedilo pri 200 % brez izgube vsebine | večje je boljše | NI IZMERJENO | 100 % zaslonov | P2 | UX | Ni začeto |
| **DOS-4** Gumbi s formulo brez dostopnega imena | manjše je boljše | >0 (Vadba za izpit) | 0 | P2 | UX | Ni začeto |
| **DOS-5** Zvezek in graf z besedilno alternativo | večje je boljše | 0/2 | 2/2 | P3 | ZVE + KAL | Ni začeto |

## Mobilna aplikacija

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **MOB-1** Funkcije spleta, ki manjkajo v aplikaciji | manjše je boljše | ≥ 1 (Zvezek) | 0 | P2 | j | Ni začeto |
| **MOB-2** Visoka opozorila odvisnosti mobile/ | manjše je boljše | 2 | 0 | P2 | STR | Ni začeto |
| **MOB-3** Dni od zadnje posodobitve OTA | manjše je boljše | NI IZMERJENO | ≤ 7 | P3 | — | Ni začeto |
| **MOB-4** Zrušitve na 1.000 sej | manjše je boljše | NI IZMERJENO | ≤ 1 | P3 | — | Ni začeto |
| **MOB-5** Odločitev o prihodnosti aplikacije | večje je boljše | ni | sprejeta | P2 | j | Ni začeto |

## Hitrost in optimizacija

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **HIT-1** Prvi obisk (do obrazca) | manjše je boljše | 1,9 s | ≤ 2,5 s | P2 | UX | Ni začeto |
| **HIT-2** CSS, ki blokira izris po prijavi (gzip) | manjše je boljše | ~160 KB | ≤ 60 KB | P2 | UX | Ni začeto |
| **HIT-3** JS ob prvem nalaganju (brotli) | manjše je boljše | ~423 KB | ne raste | P2 | MAP | Ni začeto |
| **HIT-4** Ponovni obisk | manjše je boljše | 1,1 s | ≤ 1 s | P3 | UX | Ni začeto |
| **HIT-5** Odgovori brez klica AI na produkciji | večje je boljše | NI IZMERJENO | ≥ 30 % | P2 | INŠ | Ni začeto |

## Skalabilnost

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **SKA-1** p95 sporočila pri 50 učencih (0,5 CPU) | manjše je boljše | 6,6 s | ≤ 3 s | P2 | STR | Ni začeto |
| **SKA-2** Vrh pomnilnika pri 50 učencih | manjše je boljše | 425 od 512 MB | ≤ 380 MB | P2 | STR | Ni začeto |
| **SKA-3** Uspešne prijave od 30 hkratnih | večje je boljše | NI IZMERJENO | 30/30 | P0 | STR | Ni začeto |
| **SKA-4** CPU na sporočilo pri 5.000 profilih | manjše je boljše | 1,1–1,3 s | < 100 ms | P2 | STR | Ni začeto |
| **SKA-5** Zasedenost diska pri 100 učencih | manjše je boljše | NI IZMERJENO | ≤ 70 % | P0 | STR | Ni začeto |

## Avtomatizirano testiranje

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **TST-1** Zaporedne zelene nočne matrike | večje je boljše | 0 (rdeča 3 noči) | 7 | P1 | UX + KAL + ZVE | Ni začeto |
| **TST-2** Pokritost vrstic kritičnih datotek | večje je boljše | 95,8 % (enkratna meritev) | ≥ 95 %, v CI | P2 | STR | Ni začeto |
| **TST-3** Ponovitve CI zaradi nestabilnih testov na teden | manjše je boljše | NI IZMERJENO | 0 | P2 | vsi | Ni začeto |
| **TST-4** Regresijski testi z oznako za zaprte AUDIT | večje je boljše | NI IZMERJENO | 100 % | P2 | TA | Ni začeto |
| **TST-5** Testi, ki preverjajo pravilnost, ne le obliko (generatorji) | večje je boljše | 0 | vsi številski | P1 | POK | Ni začeto |

## Učinkovitost porabe AI

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **AIP-1** Delež branja iz predpomnilnika poziva | večje je boljše | NI IZMERJENO | ≥ 80 % | P2 | INŠ | Ni začeto |
| **AIP-2** Strošek na 100 odgovorov | manjše je boljše | NI IZMERJENO | ne raste ob enaki kakovosti | P2 | INŠ | Ni začeto |
| **AIP-3** Zadetki answer_cache | večje je boljše | NI IZMERJENO | izmerjeno | P3 | INŠ | Ni začeto |
| **AIP-4** Plačane meritve v mesečni meji | večje je boljše | da | da | P2 | INŠ | Ni začeto |
| **AIP-5** Strošek AI na učenca na mesec | manjše je boljše | NI IZMERJENO | ≤ 0,2 $ brezplačni | P2 | INŠ | Ni začeto |

## Povezanost modulov

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **INT-1** Predaje inštruktorju s potjo nazaj | večje je boljše | 3/7 | 7/7 | P1 | UX | Ni začeto |
| **INT-2** Viri, ki pišejo v model znanja | večje je boljše | 6 virov | ≥ 7 (Zvezek piše v model znanja) | P2 | E20 | Ni začeto |
| **INT-3** Zasloni, ki berejo /znanje | večje je boljše | 0 | ≥ 2 (Danes, Priprava) | P2 | E20 | Ni začeto |
| **INT-4** Lekcije s povezavo na poskus in obratno | večje je boljše | NI IZMERJENO | vse s poskusom | P2 | UX | Ni začeto |
| **INT-5** Skener uporablja jedro | večje je boljše | ne | da | P2 | SKE | Ni začeto |

## Razvojni proces

| Merilo | Smer | Izhodišče 10. 12. | Cilj | Prednost | Lastnik | Stanje |
|---|---|---|---|---|---|---|
| **PRO-1** Ugotovitve v ponovnem pregledu, starejše od 7 dni | manjše je boljše | 66 | 0 | P1 | TA | Ni začeto |
| **PRO-2** Odprte P1 | manjše je boljše | 6 | 0 | P0 | TA | V izvedbi |
| **PRO-3** Dokumenti o lastništvu usklajeni z dejanskimi nitmi | večje je boljše | ne (CLAUDE.md, koordinacija.md) | da | P2 | TA | Ni začeto |
| **PRO-4** Merila z avtomatsko meritvijo | večje je boljše | 0 | ≥ 60 | P2 | TA | V izvedbi |
| **PRO-5** Zgrajene funkcije, izklopljene > 30 dni brez odločitve | manjše je boljše | NI IZMERJENO | 0 | P2 | STR | Ni začeto |
