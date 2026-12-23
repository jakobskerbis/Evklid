# Matura iz fizike: katalog in lekcije

Vir: *Predmetni izpitni katalog za splošno maturo – fizika* (DIC/RIC, izvirni PDF `M-FIZ-2025.pdf`; določil ga je Strokovni svet RS za splošno izobraževanje na 227. seji 20. 4. 2023, uporablja se od spomladanskega roka 2025, dokler ni določen novi; *Maturitetni izpitni katalog za splošno maturo 2027* ga navaja kot podlago za izpit 2027), poglavje 4 »Izpitne vsebine in cilji« (19 sklopov, 4.1–4.19), razdelek 6.2 (laboratorijske vaje) in 9.2 (konstante in enačbe). Novi katalog `M-FIZ-2028.pdf` (251. seja, 16. 4. 2026) velja od roka 2028; razlike so v zadnjem razdelku. Točke so povzete po vrsti in z besedami kataloga (le seznam pojmov); primerov nalog iz poglavja 5 ne povzemamo. Ta preglednica ni nadomestilo za katalog.

**Zvezdica (\*).** Katalog z zvezdico označi pojme, ki so v učnem načrtu posebno znanje. Preverjajo se samo v izpitni poli 2 (strukturirane naloge); izpitna pola 1 (izbirne naloge) preverja le točke brez zvezdice.

**Lekcija.** Pot do lekcije v `content/lessons/` (brez `.md`). Pokritost: »da« = pojem je razložen v lekciji FIZ-SS na gimnazijski ravni, kvantitativni pojem ima vsaj en rešen primer ali vprašanje v »Preveri se«; »delno – …« = omenjen ali razložen le deloma (opomba pove, kaj točno manjka); »manjka« = ni razložen v nobeni lekciji FIZ-SS; »OŠ« = razložen le v lekciji osnovne šole (FIZ-OS). Lekcije tekmovalnega sklopa `FIZ-TEK-SS` (Stefanovo priznanje) so navedene le, kadar so edina razlaga; pokritosti za maturo ne štejejo, ker niso na maturitetni poti.

**Pregled.** Analizo sta preverila dva neodvisna pregledovalca (Opus, 25. 11. 2026): drugi je ponovno preveril popolnost točk in zvezdic, vse ocene »manjka« in »delno«, vsako tretjo oceno »da«, seznam vaj, prilogo s formulami in vse vsote.

**Izpit (poglavje 3).** Ena raven. Izpitna pola 1: 90 min, 35 izbirnih nalog po 1 točko, 35 % ocene, samo vsebine brez zvezdice. Izpitna pola 2: 90 min, 6 strukturiranih nalog po 15 točk, kandidat izbere in reši 3, 45 % ocene; po ena naloga s področij merjenje (sklop 1), mehanika (2–7), termodinamika (7–9), elektrika in magnetizem (10–13), nihanje, valovanje in optika (13–16), moderna fizika in astronomija (4, 17–19); postopek mora biti razviden. Obe poli imata prilogo s periodnim sistemom ter konstantami in enačbami; dovoljeno je osnovno računalo (brez grafov in simbolnega računanja). Laboratorijske vaje s poročili: notranji del, 20 %, vsaj 8 ocenjenih vaj s treh področij. Diferencialni in integralski račun pri reševanju nista potrebna.

**Kako je ocenjeno.** Prvi pregledovalec (Opus), 25. 11. 2026: iskanje pojmov po vseh 42 lekcijah FIZ-SS-1 do FIZ-SS-4 (`grep`) in branje ustreznih odlomkov (razlaga, rešeni primeri, »Preveri se«, »Drugače«). Vse lekcije FIZ-SS imajo v glavi `avtor: AI` in `stanje: preverjeno`, kar pomeni strojno preverjeno (oblika, numerični koraki), ne strokovno recenzirano. Ta preglednica je torej strojna ocena, ki sta jo potrdila dva neodvisna pregledovalca (glej »Pregled«); vzorec naj pred objavo preveri še učitelj fizike.

**Ponovna ocena (10. 12. 2026).** Po prvi oceni so bile dodane štiri lekcije: `FIZ-SS-3/duseno-in-vsiljeno-nihanje`, `FIZ-SS-3/stojece-valovanje`, `FIZ-SS-4/jedrske-reakcije-in-reaktor` in `FIZ-SS-4/meritve-grafi-in-porocilo` (od PR #1459 vse štiri `stanje: preverjeno` po treh pregledih Opus). Ocenjenih je zdaj 46 lekcij FIZ-SS-1 do FIZ-SS-4 (ob prvi oceni 42). Vse točke z oceno »delno«, »manjka« ali »OŠ«, ki bi jih nova lekcija lahko pokrila, je ponovno ocenil Opus z branjem teh lekcij po istih merilih (10. 12. 2026); nova lekcija je dodana kot vir tudi pri točkah »da«, ki jih očitno dopolni. Ocene drugih točk so iz 25. 11. 2026. Vse vsote (tudi z zvezdico) so preštete iz preglednic s skripto, ne ročno.


## Povzetek pokritosti

Točk (preverjanih pojmov in konceptov): 235. Pokrito (»da«): 235 (100 %), delno: 0, manjka: 0, snov OŠ: 0. Od tega z zvezdico: 77 točk (da 77, delno 0, manjka 0, OŠ 0). Brez zvezdice (pola 1 in pola 2): 158 točk (da 158, delno 0, manjka 0, OŠ 0). Stanje po novi lekciji F4 `FIZ-SS-1/prozni-trki-in-trki-v-ravnini` (16. 12. 2026; pred njo da 232, delno 2, manjka 1, OŠ 0), po novi lekciji F7 `FIZ-SS-2/elektricno-polje-in-prevodniki` (16. 12. 2026; pred njo da 226, delno 5, manjka 1, OŠ 3), po novi lekciji F16 `FIZ-SS-3/zrcala-in-oko` (16. 12. 2026; pred njo da 222, delno 9, manjka 1, OŠ 3), po novi lekciji F5 `FIZ-SS-2/kineticna-teorija-plinov` (11. 12. 2026; pred njo da 216, delno 14, manjka 2, OŠ 3) in po vseh 16 dopolnitvah obstoječih lekcij, F1–F3, F6, F8–F15 in F17–F20 (10. 12. 2026; pred njimi da 190, delno 36, manjka 3, OŠ 6). Ob prvi oceni (25. 11. 2026, 42 lekcij): da 170 (72,3 %), delno 48, manjka 11, OŠ 6; z zvezdico 41 / 29 / 7 / 0, brez zvezdice 129 / 19 / 4 / 6.

| Sklop | Točk | da | delno | manjka | OŠ | Z zvezdico (da / delno / manjka) |
|---|---|---|---|---|---|---|
| 4.1 Fizikalne količine in enote | 9 | 9 | 0 | 0 | 0 | 1 (1 / 0 / 0) |
| 4.2 Premo in krivo gibanje | 18 | 18 | 0 | 0 | 0 | 6 (6 / 0 / 0) |
| 4.3 Sila in navor | 15 | 15 | 0 | 0 | 0 | 3 (3 / 0 / 0) |
| 4.4 Newtonovi zakoni in gravitacija | 8 | 8 | 0 | 0 | 0 | 2 (2 / 0 / 0) |
| 4.5 Izrek o gibalni količini | 6 | 6 | 0 | 0 | 0 | 2 (2 / 0 / 0) |
| 4.6 Delo in energija | 8 | 8 | 0 | 0 | 0 | 2 (2 / 0 / 0) |
| 4.7 Tekočine | 3 | 3 | 0 | 0 | 0 | 1 (1 / 0 / 0) |
| 4.8 Temperatura | 9 | 9 | 0 | 0 | 0 | 2 (2 / 0 / 0) |
| 4.9 Notranja energija in toplota | 19 | 19 | 0 | 0 | 0 | 8 (8 / 0 / 0) |
| 4.10 Električni naboj in polje | 19 | 19 | 0 | 0 | 0 | 6 (6 / 0 / 0) |
| 4.11 Električni tok | 15 | 15 | 0 | 0 | 0 | 4 (4 / 0 / 0) |
| 4.12 Magnetno polje | 14 | 14 | 0 | 0 | 0 | 7 (7 / 0 / 0) |
| 4.13 Indukcija | 12 | 12 | 0 | 0 | 0 | 7 (7 / 0 / 0) |
| 4.14 Nihanje | 15 | 15 | 0 | 0 | 0 | 5 (5 / 0 / 0) |
| 4.15 Valovanje | 19 | 19 | 0 | 0 | 0 | 7 (7 / 0 / 0) |
| 4.16 Svetloba in optika | 13 | 13 | 0 | 0 | 0 | 4 (4 / 0 / 0) |
| 4.17 Atom | 11 | 11 | 0 | 0 | 0 | 1 (1 / 0 / 0) |
| 4.18 Atomsko jedro | 16 | 16 | 0 | 0 | 0 | 7 (7 / 0 / 0) |
| 4.19 Astronomija | 6 | 6 | 0 | 0 | 0 | 2 (2 / 0 / 0) |
| **Skupaj** | **235** | **235** | **0** | **0** | **0** | **77 (77 / 0 / 0)** |

Nove lekcije so zaprle sklope 4.1 (merjenje), 4.15 (razen Machovega stožca) in večino 4.14 in 4.18; dopolnitve F1, F2, F3, F6, F8 in F9 so zaprle še sklope 4.3, 4.4 in 4.11, dopolnitve F17–F20 sklopa 4.18 in 4.19, dopolnitve F10–F12 sklop 4.12, dopolnitve F13–F15 sklope 4.13, 4.14 in 4.15, nova lekcija F5 (11. 12. 2026) sklopa 4.9 in 4.17, nova lekcija F16 (16. 12. 2026) sklop 4.16, nova lekcija F7 (16. 12. 2026) sklop 4.10, nova lekcija F4 (16. 12. 2026) pa še zadnji odprti sklop 4.5. Vse točke so »da«.

### Manjka

Brez zvezdice: nobena (od 10. 12. 2026; prej 14.5.2, 15.3.2, 15.4.3, 18.4.5).

Z zvezdico: nobena (od 16. 12. 2026). (5.2.4\* Izrek o gibalni količini v dveh dimenzijah je od 16. 12. 2026 »da« v `FIZ-SS-1/prozni-trki-in-trki-v-ravnini`; 15.7.3\* Machov stožec je od 10. 12. 2026 »da« v `FIZ-SS-3/zvok`, 9.1.7\* Specifična toplota pri stalnem tlaku in stalni prostornini od 11. 12. 2026 v `FIZ-SS-2/kineticna-teorija-plinov`.)

### Samo snov OŠ

Nobena (od 16. 12. 2026). (10.1.2 Prevodniki in izolatorji, 10.1.3 Elektroskop in 10.5.1 Mikroskopska razlaga influence so od 16. 12. 2026 »da« v `FIZ-SS-2/elektricno-polje-in-prevodniki`; 12.1.1 in 12.1.2 od 10. 12. 2026 v `FIZ-SS-3/magnetno-polje`.)

### Delno (po številkah)

Nobena (od 16. 12. 2026). (5.1.1 in 5.2.3\* sta od 16. 12. 2026 »da« v `FIZ-SS-1/prozni-trki-in-trki-v-ravnini`; 10.2.5, 10.3.3 in 10.3.4 so od 16. 12. 2026 »da« v `FIZ-SS-2/elektricno-polje-in-prevodniki`; 13.1.5, 13.3.1, 13.4.1, 14.1.4, 14.1.5, 14.2.3 in 14.3.2 so od 10. 12. 2026 »da«; 9.1.6, 9.4.1, 9.4.2, 17.1.1 in 17.1.2 od 11. 12. 2026; 16.4.1, 16.4.2, 16.4.3 in 16.4.4 od 16. 12. 2026.)


## Po sklopih

### 4.1 Fizikalne količine in enote

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 1.1.1 | Osnovne enote SI | | `FIZ-SS-1/fizikalne-kolicine-in-enote` | da |
| 1.1.2 | Sestavljene enote | | `FIZ-SS-1/fizikalne-kolicine-in-enote` | da |
| 1.1.3 | Pretvarjanje enot, eksponentni zapis in velikostni redi | | `FIZ-SS-1/fizikalne-kolicine-in-enote` | da |
| 1.2.1 | Merjenje fizikalnih količin | | `FIZ-SS-1/merske-napake` | da – merila, najmanjši razdelek, slučajne in sistematične napake |
| 1.2.2 | Povprečna vrednost, absolutna in relativna napaka meritev | | `FIZ-SS-1/merske-napake` | da |
| 1.2.3 | Zapis rezultata z absolutno in relativno mersko napako | | `FIZ-SS-1/merske-napake`, `FIZ-SS-4/meritve-grafi-in-porocilo` | da |
| 1.2.4 | Računanje z napakami (seštevanje, odštevanje, množenje, deljenje, potenciranje) | * | `FIZ-SS-4/meritve-grafi-in-porocilo` | da – vsota, razlika, produkt, količnik in potenca na fizikalnih meritvah (Primeri 1, 2 in 4, vprašanji) |
| 1.2.5 | Grafične predstavitve meritev | | `FIZ-SS-4/meritve-grafi-in-porocilo`, `FIZ-SS-1/proznost`, `FIZ-SS-1/merske-napake` | da – osi, merilo, daljice napak, premica najboljšega prileganja, linearizacija (T² proti l, p proti 1/V) |
| 1.2.6 | Razbiranje vrednosti fizikalnih količin iz grafov meritev | | `FIZ-SS-1/proznost`, `FIZ-SS-2/elektricni-tok`, `FIZ-SS-2/elektricno-polje`, `FIZ-SS-4/meritve-grafi-in-porocilo` | da – k iz F(x), R iz I(U), C iz grafa e(U), g iz naklona T²(l) (Primer 3, vprašanje) |

### 4.2 Premo in krivo gibanje

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 2.1.1 | Lega, premik in pot | | `FIZ-SS-1/premo-enakomerno-gibanje`, `FIZ-SS-1/enakomerno-pospeseno-gibanje` | da – razlika med premikom in potjo v »Drugače: Bolj natančno« |
| 2.1.2 | Trenutna in povprečna hitrost | | `FIZ-SS-1/premo-enakomerno-gibanje`, `FIZ-SS-1/enakomerno-pospeseno-gibanje` | da – tudi tangenta na graf s(t) |
| 2.1.3 | Pospešek | | `FIZ-SS-1/enakomerno-pospeseno-gibanje` | da |
| 2.1.4 | Enakomerno gibanje | | `FIZ-SS-1/premo-enakomerno-gibanje` | da |
| 2.1.5 | Enakomerno pospešeno gibanje | | `FIZ-SS-1/enakomerno-pospeseno-gibanje`, `FIZ-SS-1/prosti-pad-in-navpicni-met` | da |
| 2.1.6 | Grafi časovne odvisnosti lege, poti, hitrosti in pospeška | | `FIZ-SS-1/premo-enakomerno-gibanje`, `FIZ-SS-1/enakomerno-pospeseno-gibanje` | da |
| 2.1.7 | Kvalitativno določanje hitrosti iz grafa lege od časa | | `FIZ-SS-1/premo-enakomerno-gibanje` | da |
| 2.1.8 | Kvantitativno določanje hitrosti iz grafa lege od časa | * | `FIZ-SS-1/premo-enakomerno-gibanje` | da – Primer 2 |
| 2.1.9 | Kvalitativno določanje premika in pospeška iz grafa hitrosti od časa | | `FIZ-SS-1/enakomerno-pospeseno-gibanje` | da |
| 2.1.10 | Kvantitativno določanje premika in pospeška iz grafa hitrosti od časa | * | `FIZ-SS-1/enakomerno-pospeseno-gibanje`, `FIZ-SS-1/premo-enakomerno-gibanje` | da – ploščina in naklon, vprašanja v »Preveri se« |
| 2.2.1 | Lega in premik pri gibanju v ravnini | * | `FIZ-SS-1/vektorji-v-kinematiki` | da |
| 2.2.2 | Hitrost pri gibanju v ravnini | * | `FIZ-SS-1/vektorji-v-kinematiki` | da |
| 2.2.3 | Pospešek pri gibanju v ravnini | * | `FIZ-SS-1/vektorji-v-kinematiki`, `FIZ-SS-2/enakomerno-krozenje` | da – Δv pri kroženju, g pri vodoravnem metu |
| 2.2.4 | Razstavljanje gibanja na pravokotni smeri: vodoravni met | * | `FIZ-SS-1/vektorji-v-kinematiki` | da |
| 2.3.1 | Obhodni čas | | `FIZ-SS-2/enakomerno-krozenje` | da |
| 2.3.2 | Frekvenca | | `FIZ-SS-2/enakomerno-krozenje` | da |
| 2.3.3 | Lok in obodna hitrost | | `FIZ-SS-2/enakomerno-krozenje` | da |
| 2.3.4 | Radialni pospešek pri enakomernem kroženju | | `FIZ-SS-2/enakomerno-krozenje` | da – z izpeljavo a = v²/r |

### 4.3 Sila in navor

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 3.1.1 | Sila kot medsebojni vpliv teles in učinki sil | | `FIZ-SS-1/sile` | da |
| 3.1.2 | Grafično sestavljanje in razstavljanje sil v ravnini | | `FIZ-SS-1/sile` | da |
| 3.1.3 | Razstavljanje sil na komponente v pravokotnem koordinatnem sistemu | * | `FIZ-SS-1/sile`, `FIZ-SS-1/trenje` | da |
| 3.2.1 | Izrek o ravnovesju sil | | `FIZ-SS-1/sile` | da |
| 3.2.2 | Sile na klancu | * | `FIZ-SS-1/trenje` | da |
| 3.3.1 | Zunanje in notranje sile | | `FIZ-SS-1/newtonovi-zakoni`, `FIZ-SS-1/gibalna-kolicina` | da – sistem, okolica, notranje in zunanje sile (točka 6), Primer 5 (vozička z vrvjo), vprašanje (10. 12. 2026) |
| 3.4.1 | Prožnostne lastnosti vzmeti (Hookov zakon) | | `FIZ-SS-1/proznost` | da |
| 3.4.2 | Vzmet kot merilnik sil | | `FIZ-SS-1/proznost`, `FIZ-SS-1/sile` | da – dinamometer, Primer 1 |
| 3.5.1 | Kvalitativno: trenje, lepenje in sila upora sredstva | | `FIZ-SS-1/trenje` | da – sila upora sredstva (hitrost, oblika, sredstvo) in končna hitrost padalca, vprašanje (10. 12. 2026) |
| 3.5.2 | Trenje in koeficient trenja | | `FIZ-SS-1/trenje` | da |
| 3.5.3 | Lepenje in koeficient lepenja | * | `FIZ-SS-1/trenje` | da |
| 3.6.1 | Površinsko porazdeljene sile in tlak | | `FIZ-SS-1/tlak-in-vzgon` | da |
| 3.7.1 | Navori sil v ravnini | | `FIZ-SS-1/navor-in-ravnovesje` | da |
| 3.7.2 | Ravnovesje navorov | | `FIZ-SS-1/navor-in-ravnovesje` | da |
| 3.7.3 | Prijemališče teže | | `FIZ-SS-1/navor-in-ravnovesje` | da – težišče, podporna ploskev |

### 4.4 Newtonovi zakoni in gravitacija

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 4.1.1 | Vpliv sil na premo gibanje (1. in 2. Newtonov zakon) | | `FIZ-SS-1/newtonovi-zakoni` | da |
| 4.1.2 | Zakon o vzajemnem učinku (3. Newtonov zakon) | | `FIZ-SS-1/newtonovi-zakoni` | da |
| 4.1.3 | Newtonovi zakoni in kroženje | | `FIZ-SS-2/enakomerno-krozenje`, `FIZ-SS-2/gravitacijski-zakon` | da |
| 4.2.1 | Teža in masa | | `FIZ-SS-1/sile`, `FIZ-SS-1/newtonovi-zakoni` | da |
| 4.2.2 | Masa in gostota | | `FIZ-SS-1/tlak-in-vzgon` | da – blok o masi in gostoti s preglednico, Primer 5 (akvarij), vprašanje (10. 12. 2026) |
| 4.3.1 | Gravitacijski zakon | | `FIZ-SS-2/gravitacijski-zakon` | da |
| 4.3.2 | Odvisnost težnega pospeška od razdalje do središča Zemlje | * | `FIZ-SS-2/gravitacijski-zakon` | da |
| 4.3.3 | Gibanje planetov in satelitov | * | `FIZ-SS-2/gravitacijski-zakon`, `FIZ-SS-4/osoncje-in-gibanje-planetov` | da |

### 4.5 Izrek o gibalni količini

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 5.1.1 | Sunek sile v vektorski obliki | | `FIZ-SS-1/gibalna-kolicina`, `FIZ-SS-1/prozni-trki-in-trki-v-ravnini` | da – F⃗Δt = Δp⃗, poševni odboj žogice od stene (komponenti, trikotnik Δp⃗ = p⃗′ − p⃗, Primer 1), vprašanje s smerjo Δp⃗ na risbi (16. 12. 2026) |
| 5.1.2 | Gibalna količina v vektorski obliki | | `FIZ-SS-1/gibalna-kolicina` | da |
| 5.2.1 | Izrek o gibalni količini v eni dimenziji | | `FIZ-SS-1/gibalna-kolicina` | da |
| 5.2.2 | Neprožni trki in odrivi dveh teles v eni dimenziji | | `FIZ-SS-1/gibalna-kolicina`, `FIZ-SS-1/newtonovi-zakoni` | da – sokol in grivar, ribič in čoln, drsalca |
| 5.2.3 | Prožni trki | * | `FIZ-SS-1/gibalna-kolicina`, `FIZ-SS-1/prozni-trki-in-trki-v-ravnini` | da – ohranitev gibalne količine in kinetične energije, v₁ − v₂ = v₂′ − v₁′ z izpeljavo, posebni primeri (enaki masi, stena, težko v lahko), primerjava z neprožnim trkom, Primer 2 (obe hitrosti po trku), dve vprašanji (16. 12. 2026) |
| 5.2.4 | Izrek o gibalni količini v dveh dimenzijah | * | `FIZ-SS-1/prozni-trki-in-trki-v-ravnini` | da – ohranitev po komponentah x in y, Primer 3 (kovanca, trikotnik gibalnih količin), Primer 4 (trk na križišču, obratna naloga), dve vprašanji (16. 12. 2026) |

### 4.6 Delo in energija

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 6.1.1 | Delo sile, vzporedne s premikom prijemališča | | `FIZ-SS-1/delo-in-moc` | da |
| 6.1.2 | Delo sile, ki ni vzporedna s premikom | * | `FIZ-SS-1/delo-in-moc` | da |
| 6.1.3 | Moč | | `FIZ-SS-1/delo-in-moc` | da |
| 6.1.4 | Kinetična energija pri translacijskem gibanju | | `FIZ-SS-1/energija` | da |
| 6.1.5 | Potencialna energija v homogenem težnem polju | | `FIZ-SS-1/energija` | da |
| 6.1.6 | Prožnostna energija vzmeti | | `FIZ-SS-1/energija` | da |
| 6.2.1 | Izrek o mehanski energiji | | `FIZ-SS-1/energija` | da – delo drugih sil je sprememba mehanske energije |
| 6.3.1 | Delo tlaka | * | `FIZ-SS-2/termodinamika` | da – predznak se razlikuje od priloge (glej 9.2) |

### 4.7 Tekočine

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 7.1.1 | Kvalitativni opis težnega tlaka v mirujočih tekočinah | | `FIZ-SS-1/tlak-in-vzgon` | da |
| 7.1.2 | Kvantitativni opis težnega tlaka v mirujočih tekočinah | * | `FIZ-SS-1/tlak-in-vzgon` | da |
| 7.1.3 | Vzgon | | `FIZ-SS-1/tlak-in-vzgon` | da |

### 4.8 Temperatura

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 8.1.1 | Kelvinova temperaturna lestvica | | `FIZ-SS-2/temperatura-in-raztezanje`, `FIZ-SS-2/plinska-enacba` | da – tudi absolutna ničla iz grafa V(t) |
| 8.2.1 | Kvalitativno: linearna temperaturna razteznost | | `FIZ-SS-2/temperatura-in-raztezanje` | da |
| 8.2.2 | Kvantitativno: linearna temperaturna razteznost | * | `FIZ-SS-2/temperatura-in-raztezanje` | da |
| 8.2.3 | Prostorninska temperaturna razteznost | * | `FIZ-SS-2/temperatura-in-raztezanje` | da |
| 8.3.1 | Splošna plinska enačba | | `FIZ-SS-2/plinska-enacba` | da – v molih in v kilomolih kot priloga (glej 9.2) |
| 8.3.2 | Spremembe pri stalni temperaturi | | `FIZ-SS-2/plinska-enacba` | da |
| 8.3.3 | Spremembe pri stalnem tlaku | | `FIZ-SS-2/plinska-enacba` | da |
| 8.3.4 | Spremembe pri stalni prostornini | | `FIZ-SS-2/plinska-enacba` | da |
| 8.3.5 | Spremembe na diagramu p–V | | `FIZ-SS-2/plinska-enacba`, `FIZ-SS-2/termodinamika` | da |

### 4.9 Notranja energija in toplota

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 9.1.1 | Toplota kot način izmenjave energije | | `FIZ-SS-2/notranja-energija-in-toplota` | da |
| 9.1.2 | Notranja energija – kvalitativni opisi pojavov | | `FIZ-SS-2/notranja-energija-in-toplota` | da |
| 9.1.3 | Energijski zakon | | `FIZ-SS-2/termodinamika` | da – zapis s priloge A + Q = ΔW_n, A = −pΔV (glej 9.2) |
| 9.1.4 | Specifična toplota | | `FIZ-SS-2/notranja-energija-in-toplota` | da |
| 9.1.5 | Delo tlaka | * | `FIZ-SS-2/termodinamika` | da |
| 9.1.6 | Energijski zakon in termodinamične spremembe idealnega plina | * | `FIZ-SS-2/termodinamika`, `FIZ-SS-2/kineticna-teorija-plinov` | da – izobarna in izohorna sprememba v `termodinamika`; izotermna sprememba (ΔW_n = 0, Q = −A, izoterma v diagramu p–V), preglednica vseh treh sprememb in ΔW_n = m c_v ΔT v `kineticna-teorija-plinov` (točki 5 in 6, Primera 3 in 4, vprašanje z diagramom p–V; 11. 12. 2026); hitro stiskanje le kvalitativno |
| 9.1.7 | Specifična toplota pri stalnem tlaku in stalni prostornini | * | `FIZ-SS-2/kineticna-teorija-plinov` | da – c_v = 3R/(2M), c_p − c_v = R/M, enoatomni in dvoatomni plin (zrak), toplota pri stalnem tlaku (točka 6, Primer 3, vprašanji: M iz c_p − c_v in delež dela pri stalnem tlaku; 11. 12. 2026) |
| 9.1.8 | Agregatna stanja in fazni prehodi | | `FIZ-SS-2/notranja-energija-in-toplota` | da |
| 9.1.9 | Latentna toplota (talilna, izparilna, sežigna) | * | `FIZ-SS-2/notranja-energija-in-toplota` | da – sežigna toplota Q = qm (točka 8, preglednica goriv), Primer 5 (butan), vprašanje (10. 12. 2026) |
| 9.2.1 | Toplotni tok | | `FIZ-SS-2/prevajanje-toplote-in-sevanje` | da |
| 9.2.2 | Koeficient toplotne prevodnosti | | `FIZ-SS-2/prevajanje-toplote-in-sevanje` | da |
| 9.2.3 | Toplotni tok v stacionarnih razmerah | | `FIZ-SS-2/prevajanje-toplote-in-sevanje` | da |
| 9.3.1 | Moč in gostota svetlobnega toka točkastega svetila | * | `FIZ-SS-4/zvezde-in-vesolje`, `FIZ-SS-3/zvok` | da – j = P/(4πr²) |
| 9.3.2 | Stefanov zakon | * | `FIZ-SS-2/prevajanje-toplote-in-sevanje`, `FIZ-SS-4/zvezde-in-vesolje` | da |
| 9.4.1 | Povprečna kinetična energija molekul | * | `FIZ-SS-2/kineticna-teorija-plinov`, `FIZ-SS-2/plinska-enacba` | da – W̄_k = 3kT/2 kot na prilogi, k = R/N_A, značilna hitrost molekule (točka 3, Primer 2 z ozračjem Marsa, vprašanje helij–dušik; 11. 12. 2026) |
| 9.4.2 | Notranja energija idealnega plina kot posledica gibanja molekul | * | `FIZ-SS-2/kineticna-teorija-plinov`, `FIZ-SS-2/notranja-energija-in-toplota` | da – W_n = (3/2)NkT = (3/2)(m/M)RT za enoatomni idealni plin, odvisna le od temperature; dvoatomni plin 5/2 (točka 4, Primer 3, vprašanje z notranjo energijo helija; 11. 12. 2026) |
| 9.5.1 | Krožna sprememba | | `FIZ-SS-2/termodinamika` | da |
| 9.5.2 | Toplotni stroji | | `FIZ-SS-2/termodinamika` | da |
| 9.5.3 | Izkoristek | | `FIZ-SS-2/termodinamika` | da – tudi Carnotova meja |

### 4.10 Električni naboj in električno polje

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 10.1.1 | Naelektritev teles | | `FIZ-SS-2/elektricni-naboj-in-coulombov-zakon` | da |
| 10.1.2 | Prevodniki in izolatorji | | `FIZ-SS-2/elektricno-polje-in-prevodniki` | da – prosti elektroni, naboj na površini prevodnika, polarizacija dielektrika (razdelek 5, vprašanje) |
| 10.1.3 | Delovanje elektroskopa | | `FIZ-SS-2/elektricno-polje-in-prevodniki` | da – naelektritev z dotikom in z influenco (z ozemljitvijo), zakaj se lističa razmakneta (razdelek 7, risba, vprašanje razvrsti) |
| 10.1.4 | Smer sil med naelektrenimi točkastimi telesi | | `FIZ-SS-2/elektricni-naboj-in-coulombov-zakon` | da |
| 10.1.5 | Povezava med električnim tokom in nabojem | | `FIZ-SS-2/elektricni-tok` | da |
| 10.1.6 | Osnovni naboj in ohranitev naboja | | `FIZ-SS-2/elektricni-naboj-in-coulombov-zakon` | da |
| 10.2.1 | Sila na naboj v električnem polju | | `FIZ-SS-2/elektricno-polje` | da |
| 10.2.2 | Jakost električnega polja | | `FIZ-SS-2/elektricno-polje` | da |
| 10.2.3 | Grafična ponazoritev polja točkastega naboja in ploščnega kondenzatorja | | `FIZ-SS-2/elektricno-polje` | da – silnice |
| 10.2.4 | Napetost med točkama homogenega polja | * | `FIZ-SS-2/elektricno-polje` | da – U = Ed |
| 10.2.5 | Ekvipotencialne ploskve za homogeno polje in polje točkastega naboja | * | `FIZ-SS-2/elektricno-polje-in-prevodniki`, `FIZ-SS-2/elektricno-polje` | da – ravnine v homogenem polju in krogle okoli točkastega naboja, pravokotne na silnice, brez dela po ploskvi (risbi, vprašanje z risbo) |
| 10.3.1 | Coulombov zakon | | `FIZ-SS-2/elektricni-naboj-in-coulombov-zakon` | da |
| 10.3.2 | Polje točkastega naboja – kvantitativno | | `FIZ-SS-2/elektricno-polje` | da |
| 10.3.3 | Polje dveh ali več nabojev | * | `FIZ-SS-2/elektricno-polje-in-prevodniki` | da – vektorska vsota, točka na zveznici in zunaj nje s komponentami (Primeri 1, 2 in 4, vprašanje) |
| 10.3.4 | Polje enakomerno nabite razsežne plošče | * | `FIZ-SS-2/elektricno-polje-in-prevodniki`, `FIZ-SS-2/elektricno-polje` | da – E = e/(2ε₀S) za eno ploščo, dve nasprotno nabiti plošči e/(ε₀S) vmes in 0 zunaj (Primer 3, vprašanje) |
| 10.4.1 | Kapaciteta kondenzatorja | | `FIZ-SS-2/elektricno-polje` | da |
| 10.4.2 | Zveze med nabojem, jakostjo polja in napetostjo pri ploščnem kondenzatorju | * | `FIZ-SS-2/elektricno-polje` | da |
| 10.5.1 | Mikroskopska razlaga influence v kovinah | | `FIZ-SS-2/elektricno-polje-in-prevodniki` | da – prerazporeditev prostih elektronov, E = 0 v prevodniku v ravnovesju, naboj na površini, Faradayeva kletka (razdelek 6, vprašanje) |
| 10.6.1 | Energija kondenzatorja | * | `FIZ-SS-2/elektricno-polje` | da |

### 4.11 Električni tok

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 11.1.1 | Naboj in jakost električnega toka | | `FIZ-SS-2/elektricni-tok` | da |
| 11.1.2 | Napetost vira in napetost na porabniku | | `FIZ-SS-2/elektricna-vezja` | da |
| 11.1.3 | Kirchhoffova izreka v preprostih vezjih | | `FIZ-SS-2/elektricna-vezja` | da |
| 11.1.4 | Kirchhoffova izreka v sestavljenih vezjih | * | `FIZ-SS-2/elektricna-vezja` | da – postopek za vezja z več viri, Primer 5 (dva vira, dve zanki), vprašanje z negativnim tokom (10. 12. 2026) |
| 11.2.1 | Napetost in tok pri idealnih upornikih | | `FIZ-SS-2/elektricni-tok` | da |
| 11.2.2 | Upor upornika | | `FIZ-SS-2/elektricni-tok` | da |
| 11.2.3 | Specifični upor snovi | | `FIZ-SS-2/elektricni-tok` | da – R = ζl/S v razlagi (točka 7, oznaka kot priloga), Primer 5 (grelna žica), vprašanje (10. 12. 2026) |
| 11.2.4 | Nadomestni upor pri zaporedni in vzporedni vezavi | | `FIZ-SS-2/elektricna-vezja` | da |
| 11.2.5 | Merjenje električnega toka | | `FIZ-SS-2/elektricni-tok` | da |
| 11.2.6 | Merjenje električne napetosti | | `FIZ-SS-2/elektricni-tok` | da |
| 11.3.1 | Električno delo in moč pri enosmernem toku | | `FIZ-SS-2/elektricna-vezja` | da |
| 11.3.2 | Elektronvolt kot enota za energijo | | `FIZ-SS-4/fotoefekt-in-foton` | da – šele v 4. letniku |
| 11.4.1 | Sinusno nihajoča napetost | * | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | da |
| 11.4.2 | Delo in moč izmeničnega toka za posamezen porabnik | * | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | da |
| 11.4.3 | Efektivna napetost in tok | * | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | da |

### 4.12 Magnetno polje

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 12.1.1 | Sile med magneti | | `FIZ-SS-3/magnetno-polje` | da |
| 12.1.2 | Polje paličastega in podkvastega magneta ter Zemlje | | `FIZ-SS-3/magnetno-polje` | da |
| 12.2.1 | Kvalitativno: polje ravnega vodnika | | `FIZ-SS-3/magnetno-polje` | da |
| 12.2.2 | Kvalitativno: polje tuljave | | `FIZ-SS-3/magnetno-polje` | da |
| 12.2.3 | Delovanje in uporaba elektromagneta | * | `FIZ-SS-3/magnetno-polje` | da |
| 12.3.1 | Lastnosti sile na tokovni vodnik v magnetnem polju | | `FIZ-SS-3/magnetna-sila` | da |
| 12.4.1 | Gostota magnetnega polja | | `FIZ-SS-3/magnetno-polje`, `FIZ-SS-3/magnetna-sila` | da |
| 12.4.2 | Gostota polja v okolici ravnega vodnika | * | `FIZ-SS-3/magnetno-polje` | da |
| 12.4.3 | Gostota polja znotraj dolge tuljave | * | `FIZ-SS-3/magnetno-polje` | da |
| 12.5.1 | Lastnosti sile na gibajoči se nabiti delec v homogenem magnetnem polju | | `FIZ-SS-3/magnetna-sila` | da |
| 12.5.2 | Velikost te sile | * | `FIZ-SS-3/magnetna-sila` | da |
| 12.5.3 | Tir nabitih delcev v homogenem električnem in magnetnem polju, masni spektrometer | * | `FIZ-SS-3/magnetna-sila` | da |
| 12.6.1 | Navor na tokovno zanko v homogenem magnetnem polju | * | `FIZ-SS-3/magnetna-sila` | da |
| 12.7.1 | Magnetni pretok skozi ploskev v homogenem polju | * | `FIZ-SS-3/indukcija` | da |

### 4.13 Indukcija

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 13.1.1 | Kvalitativno: indukcija pri premikanju vodnika v magnetnem polju | | `FIZ-SS-3/indukcija` | da |
| 13.1.2 | Kvalitativno: indukcija pri spreminjanju polja v tuljavi | | `FIZ-SS-3/indukcija` | da |
| 13.1.3 | Splošni indukcijski zakon | * | `FIZ-SS-3/indukcija` | da |
| 13.1.4 | Lenzovo pravilo | * | `FIZ-SS-3/indukcija` | da |
| 13.1.5 | Kvantitativno: indukcija pri vrtenju tuljave v magnetnem polju | * | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | da – U_i = ωSB sin ωt (priloga) in U₀ = NSBω, šolski generator (Primer 5, vprašanje) |
| 13.2.1 | Transformiranje napetosti | | `FIZ-SS-3/indukcija` | da |
| 13.3.1 | Induktivnost tuljave | * | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | da – L = Φ/I (Φ skozi vse ovoje), samoindukcija U_i = −LΔI/Δt (točka 8, Primer 6, vprašanje) |
| 13.4.1 | Energija tuljave, po kateri teče tok | * | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | da – W_m = LI²/2 v točki 8 (Primer 6, dve vprašanji) |
| 13.5.1 | Nihajni krog – kvalitativno: zgradba in delovanje | | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | da |
| 13.5.2 | Energijske pretvorbe v nihajnem krogu | * | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | da |
| 13.5.3 | Lastni nihajni čas nihajnega kroga | * | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | da |
| 13.5.4 | Kvalitativno: nastanek elektromagnetnega valovanja | | `FIZ-SS-3/elektromagnetno-valovanje` | da |

### 4.14 Nihanje

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 14.1.1 | Odmik, amplituda in ravnovesna lega | | `FIZ-SS-3/nihanje` | da |
| 14.1.2 | Nihajni čas in frekvenca | | `FIZ-SS-3/nihanje` | da |
| 14.1.3 | Graf odmika od časa pri sinusnem nihanju | | `FIZ-SS-3/nihanje` | da |
| 14.1.4 | Grafi odmika, hitrosti in pospeška pri periodičnem gibanju | * | `FIZ-SS-3/nihanje` | da – grafi x/x₀, v/v₀, a/a₀ z zamikom četrt nihaja in a = −ω²x (točka 6, vprašanje z grafom) |
| 14.1.5 | Časovna odvisnost odmika, hitrosti in pospeška pri sinusnem nihanju | * | `FIZ-SS-3/nihanje` | da – x = x₀ sin ωt, v = ωx₀ cos ωt, a = −ω²x₀ sin ωt s priloge (točka 6, Primer 4, vprašanje) |
| 14.2.1 | Nihalo na vijačno vzmet | | `FIZ-SS-3/nihanje` | da |
| 14.2.2 | Nitno nihalo | | `FIZ-SS-3/nihanje`, `FIZ-SS-4/mesane-maturitetne-naloge` | da |
| 14.2.3 | Newtonov zakon za nihajni čas nihala na vzmet | * | `FIZ-SS-3/nihanje` | da – ω² = k/m iz ma = −kx (točka 6, vprašanje s pospeškom in odmikom) |
| 14.3.1 | Energijske pretvorbe pri nihalu na vzmet | | `FIZ-SS-3/nihanje` | da |
| 14.3.2 | Energijske pretvorbe pri nitnem nihalu | | `FIZ-SS-3/nihanje` | da – h = l(1 − cos φ₀), mgh = mv₀²/2 (Primer 5 z gugalnico, vprašanje) |
| 14.4.1 | Kvalitativno: dušeno nihanje in razlogi za dušenje | | `FIZ-SS-3/duseno-in-vsiljeno-nihanje`, `FIZ-SS-3/nihanje` | da |
| 14.4.2 | Graf dušenega nihanja, eksponentno pojemanje amplitude | * | `FIZ-SS-3/duseno-in-vsiljeno-nihanje` | da – ovojnica, razpolovni čas amplitude, razmerje zaporednih amplitud (točka 2, skica deske, Primer 1), x₀(0)·e^(−t/τ) (»Bolj natančno«) |
| 14.4.3 | Energija pri dušenem nihanju | * | `FIZ-SS-3/duseno-in-vsiljeno-nihanje` | da – W ∝ x₀², delež energije po N nihajih in po razpolovnih časih (točka 3, Primer 1, vprašanje) |
| 14.5.1 | Vsiljeno nihanje in lastna frekvenca | | `FIZ-SS-3/duseno-in-vsiljeno-nihanje`, `FIZ-SS-3/nihanje`, `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | da – vsiljeno nihanje s frekvenco vzbujanja (točka 4), lastna frekvenca kompresorja in brvi (Primera 2 in 3) |
| 14.5.2 | Resonančna krivulja | | `FIZ-SS-3/duseno-in-vsiljeno-nihanje` | da – vpliv dušenja na višino in širino vrha (točki 5 in 6, skica resonančne krivulje), blažilniki, vprašanje z odčitavanjem krivulje |

### 4.15 Valovanje

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 15.1.1 | Trenutna slika sinusnega valovanja | | `FIZ-SS-3/valovanje` | da |
| 15.1.2 | Zveza med hitrostjo, valovno dolžino in frekvenco | | `FIZ-SS-3/valovanje` | da |
| 15.2.1 | Longitudinalno in transverzalno valovanje | | `FIZ-SS-3/valovanje` | da |
| 15.3.1 | Grafično sestavljanje valovanj | | `FIZ-SS-3/valovanje` | da |
| 15.3.2 | Odboj valovanja na krajišču vrvi | | `FIZ-SS-3/stojece-valovanje` | da – prosto in vpeto krajišče, obrat faze |
| 15.4.1 | Zaporedne slike gibanja delov snovi pri potujočem valovanju | * | `FIZ-SS-3/stojece-valovanje`, `FIZ-SS-3/valovanje` | da – premik slike za cΔt, smer gibanja delcev (Primer 1) |
| 15.4.2 | Zaporedne slike gibanja delov snovi pri stoječem valovanju | * | `FIZ-SS-3/stojece-valovanje` | da |
| 15.4.3 | Nastanek in lastnosti stoječega valovanja na struni | | `FIZ-SS-3/stojece-valovanje` | da – vozli, hrbti, energija ujeta med vozli (vprašanje) |
| 15.4.4 | Stoječe valovanje na struni, pogoj za lastna nihanja | * | `FIZ-SS-3/stojece-valovanje` | da – L = nλ/2, ν_n = nc/(2L) (Primer 2, vprašanje) |
| 15.4.5 | Hitrost valovanja in napetost strune | * | `FIZ-SS-3/stojece-valovanje`, `FIZ-SS-3/valovanje` | da – c = √(Fl/m) s priloge (Primera 2 in 3, vprašanje) |
| 15.5.1 | Prehod valovanja med območjema z različnima hitrostma | | `FIZ-SS-3/valovanje` | da – frekvenca ostane, spremenita se hitrost in valovna dolžina |
| 15.5.2 | Lomni zakon | | `FIZ-SS-3/stojece-valovanje`, `FIZ-SS-3/geometrijska-optika` | da – sin α/sin β = c₁/c₂ za valove na vodi (vprašanje) |
| 15.6.1 | Uklon valovanja | | `FIZ-SS-3/valovna-optika` | da |
| 15.6.2 | Interferenca, ojačitve in oslabitve | | `FIZ-SS-3/valovanje` | da |
| 15.6.3 | Smeri ojačitev in oslabitev pri dveh sočasnih izvirih | * | `FIZ-SS-3/valovanje`, `FIZ-SS-3/valovna-optika` | da |
| 15.7.1 | Kvalitativno: Dopplerjev pojav | | `FIZ-SS-3/zvok` | da |
| 15.7.2 | Dopplerjev pojav in sprememba frekvence | * | `FIZ-SS-3/zvok` | da |
| 15.7.3 | Gibanje, hitrejše od valov, Machov stožec in njegov kot | * | `FIZ-SS-3/zvok` | da – Machov stožec, sin α = c/v (skica, Primer 5 z nadzvočnim letalom, vprašanje) |
| 15.8.1 | Zvok kot longitudinalno valovanje | | `FIZ-SS-3/zvok` | da |

### 4.16 Svetloba in optika

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 16.1.1 | Spekter elektromagnetnih valovanj | | `FIZ-SS-3/elektromagnetno-valovanje` | da |
| 16.2.1 | Uklon svetlobe | | `FIZ-SS-3/valovna-optika` | da |
| 16.2.2 | Kvalitativno: interferenca na dveh režah in uklonski mrežici | | `FIZ-SS-3/valovna-optika` | da |
| 16.2.3 | Uklonska mrežica in merjenje valovne dolžine | * | `FIZ-SS-3/valovna-optika` | da |
| 16.3.1 | Odbojni zakon | | `FIZ-SS-3/geometrijska-optika` | da |
| 16.3.2 | Lomni zakon in lomni količnik | | `FIZ-SS-3/geometrijska-optika` | da |
| 16.3.3 | Popolni odboj | | `FIZ-SS-3/geometrijska-optika` | da |
| 16.4.1 | Grafično: preslikave z ravnim in ukrivljenim zrcalom | | `FIZ-SS-3/zrcala-in-oko`, `FIZ-OS-8/odboj-svetlobe` | da – ravno zrcalo s konstrukcijo, vbočeno (zbiralno) zrcalo (predmet za C in med F in zrcalom) in izbočeno (razpršilno) zrcalo z značilnimi žarki, vse s :::risba; imeni in oznaka središča S kot v maturitetnih nalogah (točke 1–4, vprašanje »katera trditev drži«; 16. 12. 2026) |
| 16.4.2 | Grafično: preslikave z lečami | | `FIZ-SS-3/geometrijska-optika`, `FIZ-SS-3/zrcala-in-oko` | da – konstrukcija za zbiralno lečo v `geometrijska-optika`; za razpršilno lečo trije značilni žarki in risba v `zrcala-in-oko` (točka 6, simulacija »Razpršilna in zbiralna leča«, vprašanje z risbo, predmet v gorišču; 16. 12. 2026) |
| 16.4.3 | Enačbe preslikav z lečami in zrcali | * | `FIZ-SS-3/geometrijska-optika`, `FIZ-SS-3/zrcala-in-oko` | da – enačba leče in povečava v `geometrijska-optika`; f = r/2, enačba zrcala 1/f = 1/a + 1/b, dogovor o predznakih (f < 0 izbočeno, b < 0 navidezna za zrcalom) in povečava S/P = b/a v `zrcala-in-oko` (točka 5, Primera 1 in 2, vpiši-število s kozmetičnim zrcalom; 16. 12. 2026) |
| 16.4.4 | Kvalitativno: model fotoaparata in človeško oko | | `FIZ-SS-3/geometrijska-optika`, `FIZ-SS-3/zrcala-in-oko` | da – fotoaparat (Primer 3) v `geometrijska-optika`; v `zrcala-in-oko` model fotoaparata ob očesu, akomodacija, bližnja in daljna točka, kratkovidnost in daljnovidnost s popravkom, lomnost D = 1/f v dioptrijah, risba kratkovidnega očesa z očali (točka 7, Primer 3, vprašanji o očalih in o izostritvi očesa in fotoaparata; 16. 12. 2026) |
| 16.5.1 | Moč in gostota svetlobnega toka točkastega svetila | * | `FIZ-SS-4/zvezde-in-vesolje` | da |
| 16.5.2 | Stefanov zakon | * | `FIZ-SS-4/zvezde-in-vesolje`, `FIZ-SS-2/prevajanje-toplote-in-sevanje` | da |

### 4.17 Atom

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 17.1.1 | Velikost atoma | | `FIZ-SS-2/kineticna-teorija-plinov`, `FIZ-SS-2/elektricni-naboj-in-coulombov-zakon` | da – ocena iz gostote, molske mase in N_A: V₀ = M/(ρN_A), d ≈ ∛V₀, s skico (točka 2, Primer 1 z železom, »Premisli« z zlatom, vprašanje z aluminijem; 11. 12. 2026) |
| 17.1.2 | Število molekul ali atomov v dani masi čiste snovi | | `FIZ-SS-2/kineticna-teorija-plinov`, `FIZ-SS-2/plinska-enacba` | da – N = mN_A/M s kilomoli kot na prilogi (točka 1, Primer 1, obratno vprašanje z maso helija; 11. 12. 2026) |
| 17.1.3 | Sestava atoma s periodnim sistemom | | `FIZ-SS-4/jedro-in-radioaktivnost` | da |
| 17.1.4 | Naboj in masa elektrona | | `FIZ-SS-2/elektricni-naboj-in-coulombov-zakon` | da |
| 17.2.1 | Energija fotona | | `FIZ-SS-4/fotoefekt-in-foton` | da |
| 17.2.2 | Fotoefekt in delovanje fotocelice | | `FIZ-SS-4/fotoefekt-in-foton` | da – fotocelica v razlagi (katoda, anoda, fototok, nasičeni tok ∝ jakost, zaporna napetost e₀U_z = W_k), vprašanje |
| 17.2.3 | Izstopno delo, mejna frekvenca, kinetična energija elektronov | * | `FIZ-SS-4/fotoefekt-in-foton` | da |
| 17.3.1 | Energijska stanja atomov | | `FIZ-SS-4/atom` | da |
| 17.3.2 | Prehodi med energijskimi stanji | | `FIZ-SS-4/atom` | da |
| 17.3.3 | Črtasti emisijski in absorpcijski spekter plinov | | `FIZ-SS-4/atom` | da |
| 17.3.4 | Valovna dolžina svetlobe pri prehodu med stanjema | | `FIZ-SS-4/atom` | da |

### 4.18 Atomsko jedro

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 18.1.1 | Naboj in masa nukleonov | | `FIZ-SS-4/jedro-in-radioaktivnost` | da |
| 18.1.2 | Sestava in velikost jedra | | `FIZ-SS-4/jedro-in-radioaktivnost` | da – r = r₀∛A, r₀ ≈ 1,2 fm, U-238 ≈ 7,4 fm v razlagi; vprašanje (Al-27) |
| 18.1.3 | Masno in vrstno število | | `FIZ-SS-4/jedro-in-radioaktivnost` | da |
| 18.1.4 | Izotopi | | `FIZ-SS-4/jedro-in-radioaktivnost` | da |
| 18.1.5 | Zveza med maso in energijo | | `FIZ-SS-4/jedro-in-radioaktivnost`, `FIZ-SS-4/zvezde-in-vesolje` | da |
| 18.2.1 | Masni defekt in vezavna energija | | `FIZ-SS-4/jedro-in-radioaktivnost` | da – Primer 4 |
| 18.2.2 | Specifična vezavna energija in stabilnost jedra | * | `FIZ-SS-4/jedro-in-radioaktivnost` | da |
| 18.3.1 | Razpadi alfa, beta in gama ter njihove lastnosti | | `FIZ-SS-4/jedro-in-radioaktivnost` | da |
| 18.3.2 | Reakcijska energija pri razpadu jedra | * | `FIZ-SS-4/jedrske-reakcije-in-reaktor` | da – razpada alfa in beta iz atomskih mas (Primer 2, vprašanje s ⁶⁰Co) |
| 18.3.3 | Aktivnost, razpolovni čas in razpadna konstanta | * | `FIZ-SS-4/jedro-in-radioaktivnost` | da – λ = ln 2/t₁/₂, A = λN, N = N₀e^(−λt) (Primer 5, vprašanje z radonom) |
| 18.4.1 | Jedrske reakcije s periodnim sistemom | * | `FIZ-SS-4/jedrske-reakcije-in-reaktor`, `FIZ-SS-4/jedro-in-radioaktivnost` | da – obstreljevanje, neznani delec iz A in Z (Primer 1) |
| 18.4.2 | Jedrska cepitev in zlivanje jeder | | `FIZ-SS-4/jedro-in-radioaktivnost` | da |
| 18.4.3 | Ohranitveni zakoni pri jedrskih reakcijah | * | `FIZ-SS-4/jedrske-reakcije-in-reaktor`, `FIZ-SS-4/jedro-in-radioaktivnost` | da – tudi energija in gibalna količina (odboj pri razpadu alfa, Primer 2) |
| 18.4.4 | Energija jedrskih reakcij | * | `FIZ-SS-4/jedrske-reakcije-in-reaktor`, `FIZ-SS-4/zvezde-in-vesolje` | da – Δm · 931,5 MeV/u za cepitev in reakcije z obstreljevanjem (Primeri 1, 3 in 4) |
| 18.4.5 | Verižna reakcija | | `FIZ-SS-4/jedrske-reakcije-in-reaktor` | da – faktor množenja, kritična masa (vprašanji) |
| 18.4.6 | Zgradba in delovanje jedrskega reaktorja | * | `FIZ-SS-4/jedrske-reakcije-in-reaktor`, `FIZ-SS-4/jedro-in-radioaktivnost` | da – gorivo, moderator, kontrolne palice, hladilo, NEK (vprašanje) |

### 4.19 Astronomija

| Točka | Pojem ali koncept (kataloga) | * | Lekcija | Pokritost |
|---|---|---|---|---|
| 19.1.1 | Glavni tipi objektov v Osončju (planet, satelit, asteroid, komet, meteoroid) | | `FIZ-SS-4/osoncje-in-gibanje-planetov` | da – meteoroid, meteor in meteorit v razlagi, vprašanje |
| 19.2.1 | Glavni tipi objektov v vesolju (zvezda, zvezdna kopica, galaksija, jata galaksij) | | `FIZ-SS-4/zvezde-in-vesolje` | da – razsuta in kroglasta kopica, galaksija, jata galaksij (razlaga 7), vprašanje |
| 19.2.2 | Velikosti in razdalje v Osončju in vesolju, svetlobno leto | | `FIZ-SS-4/zvezde-in-vesolje`, `FIZ-SS-4/osoncje-in-gibanje-planetov` | da |
| 19.3.1 | Gravitacijski zakon pri kroženju planetov in satelitov | * | `FIZ-SS-4/osoncje-in-gibanje-planetov`, `FIZ-SS-2/gravitacijski-zakon` | da |
| 19.4.1 | Temperatura površja Sonca in gostota svetlobnega toka | * | `FIZ-SS-4/zvezde-in-vesolje` | da |
| 19.5.1 | Zlivanje jeder kot vir energije v zvezdah | | `FIZ-SS-4/zvezde-in-vesolje` | da |


## Laboratorijske vaje (6.2)

Vaje so notranji del izpita (20 %); katalog jih predlaga, učitelj izbere. Evklid ima virtualni laboratorij; tu je ocenjeno le, ali katera lekcija razloži meritev in obdelavo podatkov (»da«), samo fiziko ozadja brez meritve (»delno – …«) ali nič (»ne«). Vaje z oznako ∆ katalog priporoča izvesti z računalnikom in vmesnikom. Sestavo poročila (6.3), računanje z napakami in risanje grafa meritev od 10. 12. 2026 razlaga `FIZ-SS-4/meritve-grafi-in-porocilo` (na primeru nitnega nihala); načrtovanja poskusa iz eksperimentalnih ciljev 2.2 ne razlaga nobena lekcija.

Povzetek (10. 12. 2026): 62 vaj; da 23, delno 26, ne 13 (ob prvi oceni da 23, delno 21, ne 18).

| Področje | Vaja | Lekcija | Razlaga meritve in analize |
|---|---|---|---|
| Mehanika | Merjenje dolžine, mase, prostornine, gostote | `FIZ-SS-1/merske-napake`, `FIZ-SS-4/meritve-grafi-in-porocilo` | delno – napake in računanje z njimi da, gostota le OŠ |
| Mehanika | Dolžina žice v svitku (posredna meritev) | – | ne |
| Mehanika | Razstavljanje in sestavljanje sil | `FIZ-SS-1/sile` | da – trije dinamometri na obročku |
| Mehanika | Hookov zakon za prožno vzmet | `FIZ-SS-1/proznost` | da |
| Mehanika | Lepenje in trenje | `FIZ-SS-1/trenje` | da |
| Mehanika | Ravnovesje na klancu | `FIZ-SS-1/trenje` | da – mejni kot |
| Mehanika | Vzgon | `FIZ-SS-1/tlak-in-vzgon` | delno – teorija, ne meritev z dinamometrom |
| Mehanika | Ravnovesje vzvoda | `FIZ-SS-1/navor-in-ravnovesje` | delno – teorija |
| Mehanika | Nosilec na dveh oporah | `FIZ-SS-1/navor-in-ravnovesje` | delno – ravnovesje navorov, ne nosilec |
| Mehanika | Torzijska tehtnica | – | ne (le zgodovinska omemba pri Coulombovem zakonu) |
| Mehanika | Lega težišča teles in sistema točkastih teles | `FIZ-SS-1/navor-in-ravnovesje` | delno – težišče teles, sistem točkastih teles ne |
| Mehanika | Prožnostni modul snovi | – | ne |
| Mehanika | ∆ Analiza gibanja | `FIZ-SS-1/prosti-pad-in-navpicni-met`, `FIZ-SS-1/enakomerno-pospeseno-gibanje` | da – posnetek s 240 sličicami na sekundo |
| Mehanika | Vodoravni met | `FIZ-SS-1/vektorji-v-kinematiki` | da |
| Mehanika | ∆ Vrtenje: frekvenca, obodna hitrost, obhodni čas | `FIZ-SS-2/enakomerno-krozenje` | delno – teorija in simulacija |
| Mehanika | ∆ Gibanje pod vplivom stalne sile | `FIZ-SS-1/newtonovi-zakoni` | da – voziček, graf a(F) |
| Mehanika | ∆ Neprožni in prožni trk | `FIZ-SS-1/gibalna-kolicina`, `FIZ-SS-1/prozni-trki-in-trki-v-ravnini` | delno – prožni trk računsko, tabela izmerjenih hitrosti drsnikov na zračni drči s preverjanjem ohranitve gibalne količine in kinetične energije (16. 12. 2026); metoda merjenja hitrosti ne |
| Mehanika | ∆ Ohranitev gibalne količine | `FIZ-SS-1/gibalna-kolicina` | da |
| Termodinamika | Temperaturna razteznost | `FIZ-SS-2/temperatura-in-raztezanje` | da |
| Termodinamika | Joulov poskus | – | ne |
| Termodinamika | ∆ Specifična toplota snovi | `FIZ-SS-2/notranja-energija-in-toplota` | da – kalorimeter, toplotna bilanca |
| Termodinamika | Talilna in izparilna toplota vode | `FIZ-SS-2/notranja-energija-in-toplota` | da |
| Termodinamika | ∆ Plinski zakoni | `FIZ-SS-2/plinska-enacba` | da |
| Elektrika in magnetizem | Coulombov zakon | `FIZ-SS-2/elektricni-naboj-in-coulombov-zakon` | da |
| Elektrika in magnetizem | Kapaciteta kondenzatorjev | `FIZ-SS-2/elektricno-polje` | da – razmerje e/U, graf |
| Elektrika in magnetizem | Uporaba kondenzatorjev | `FIZ-SS-2/elektricno-polje` | delno – bliskavica kot primer |
| Elektrika in magnetizem | Električna konstanta | `FIZ-SS-2/elektricno-polje` | delno – C = ε₀S/d s primerom, meritev ε₀ ne |
| Elektrika in magnetizem | ∆ Polnjenje in praznjenje kondenzatorja | – | ne |
| Elektrika in magnetizem | Napetost, tok in upor | `FIZ-SS-2/elektricni-tok` | da – vezava instrumentov, vrstni red korakov |
| Elektrika in magnetizem | ∆ Notranji upor galvanskega člena | – | ne (le tekmovalna `FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili`) |
| Elektrika in magnetizem | ∆ Karakteristika žarnice in termistorja | `FIZ-SS-2/elektricni-tok` | delno – meje Ohmovega zakona za žarnico, termistor ne |
| Elektrika in magnetizem | Wheatstonov most | – | ne |
| Elektrika in magnetizem | Osciloskop | – | ne |
| Elektrika in magnetizem | Gostota magnetnega polja (tehtanje sile, ∆ indukcija, ∆ Hallov merilnik, primerjanje) | `FIZ-SS-3/magnetna-sila`, `FIZ-SS-3/indukcija`, `FIZ-SS-3/magnetno-polje` | delno – primerjanje z Zemljinim poljem da, tehtanje in indukcija le kot naloga, Hallov merilnik ne |
| Nihanje, valovanje, optika | Lastni nihajni čas nihal | `FIZ-SS-3/nihanje` | da |
| Nihanje, valovanje, optika | ∆ Vzmetno nihalo | `FIZ-SS-3/nihanje` | da |
| Nihanje, valovanje, optika | ∆ Dušeno nihanje težnega nihala | `FIZ-SS-3/duseno-in-vsiljeno-nihanje` | delno – fizika ozadja (ovojnica, razpolovni čas amplitude), meritev ne |
| Nihanje, valovanje, optika | Težni pospešek z nihalom | `FIZ-SS-3/nihanje`, `FIZ-SS-4/mesane-maturitetne-naloge`, `FIZ-SS-4/meritve-grafi-in-porocilo` | da – tudi graf T² proti l in g z napako |
| Nihanje, valovanje, optika | Resonanca | `FIZ-SS-3/duseno-in-vsiljeno-nihanje` | delno – resonančna krivulja, meritev ne |
| Nihanje, valovanje, optika | ∆ Dušeno nihanje električnega kroga | `FIZ-SS-3/duseno-in-vsiljeno-nihanje` | delno – le upor kot vzrok dušenja; električne količine in meritev ne |
| Nihanje, valovanje, optika | Vsiljeno nihanje električnega nihajnega kroga | `FIZ-SS-3/duseno-in-vsiljeno-nihanje`, `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | delno – resonanca nihajnega kroga v sprejemniku (vprašanje), meritev ne |
| Nihanje, valovanje, optika | Oscilator | – | ne |
| Nihanje, valovanje, optika | ∆ Hitrost zvoka | `FIZ-SS-3/zvok` | delno – podatek, ne metoda |
| Nihanje, valovanje, optika | ∆ Analiza zvoka z računalnikom | – | ne |
| Nihanje, valovanje, optika | Dopplerjev pojav | `FIZ-SS-3/zvok` | delno – teorija, ne meritev |
| Nihanje, valovanje, optika | Lomni količnik | `FIZ-SS-3/geometrijska-optika` | da – tabela izmerjenih kotov |
| Nihanje, valovanje, optika | Optična prizma | – | ne (disperzija ni razložena) |
| Nihanje, valovanje, optika | Totalni odboj | `FIZ-SS-3/geometrijska-optika` | delno – mejni kot, ne meritev |
| Nihanje, valovanje, optika | Goriščna razdalja zbiralne in razpršilne leče | `FIZ-SS-3/geometrijska-optika`, `FIZ-SS-3/zrcala-in-oko` | delno – konstrukcija za razpršilno lečo v `zrcala-in-oko` (16. 12. 2026); meritev ne |
| Nihanje, valovanje, optika | Preslikave z lečami in zrcali | `FIZ-SS-3/geometrijska-optika`, `FIZ-SS-3/zrcala-in-oko` | delno – teorija za leče in zrcala da (zrcala od 16. 12. 2026 v `zrcala-in-oko`); meritev ne |
| Nihanje, valovanje, optika | Valovna dolžina z uklonsko mrežico | `FIZ-SS-3/valovna-optika` | da |
| Nihanje, valovanje, optika | Mikrovalovi: stoječe valovanje, Braggov uklon | `FIZ-SS-3/stojece-valovanje` | delno – stoječe valovanje (vozli na λ/2); Braggov uklon in meritev ne |
| Nihanje, valovanje, optika | Hitrost EMV v koaksialnem kablu | – | ne |
| Nihanje, valovanje, optika | ∆ Porazdelitev energije v spektru svetlobe | `FIZ-SS-4/zvezde-in-vesolje` | delno – barva in temperatura |
| Nihanje, valovanje, optika | ∆ Gostota svetlobnega toka pada s kvadratom razdalje | `FIZ-SS-4/zvezde-in-vesolje`, `FIZ-SS-3/zvok` | delno – zakon, ne meritev |
| Nihanje, valovanje, optika | ∆ Absorpcija svetlobe v tekočini | – | ne |
| Moderna fizika in astronomija | Fotoefekt, Planckova konstanta | `FIZ-SS-4/fotoefekt-in-foton` | da – naklon grafa W_k(ν) |
| Moderna fizika in astronomija | Analiza svetlobe, ki jo seva plin | `FIZ-SS-4/atom` | da – spektroskop |
| Moderna fizika in astronomija | Merjenje aktivnosti | `FIZ-SS-4/jedro-in-radioaktivnost` | da – Geigerjev števec |
| Moderna fizika in astronomija | Absorpcija sevanja gama v aluminiju | `FIZ-SS-4/jedro-in-radioaktivnost` | delno – le preglednica dosega |
| Moderna fizika in astronomija | Absorpcija sevanja beta in gama | `FIZ-SS-4/jedro-in-radioaktivnost` | delno – le preglednica dosega |
| Moderna fizika in astronomija | Odklon delcev alfa in beta v magnetnem polju | `FIZ-SS-3/magnetna-sila` | delno – krožni tir naboja, alfa in beta ne |


## Priloga s formulami (9.2)

Enačbe s priloge, ki jih nobena lekcija ne uporablja ali jih lekcije pišejo drugače. Ker kandidat na izpitu dobi prilogo, je razlika v zapisu ali predznaku sama po sebi vir napak.

| Enačba v prilogi | Lekcija | Kaj je drugače ali manjka |
|---|---|---|
| A + Q = ΔW | `FIZ-SS-2/termodinamika` | Urejeno (10. 12. 2026): lekcija računa z A + Q = ΔW_n, A je delo, ki ga plin prejme (točka 2, Primera 1 in 2, Povzetek, vprašanja); zapis ΔW_n = Q − A′ z delom plina A′ = −A ostane le kot opomba v »Drugače«. Enako miselni vzorec, generator `dod-fiz-ss-prvi-zakon`, rešitev naloge 17 v `MATURA-FIZ-2025-spomladanski` in izpis simulacije »Plin v valju: p–V diagram«. |
| A = −pΔV | `FIZ-SS-2/termodinamika` | Urejeno (10. 12. 2026): A = −pΔV v točki 1 (pri razpenjanju A < 0), Primer 2, vprašanje s p–V in novo vprašanje o predznaku A. |
| N_A = 6,02·10²⁶ kmol⁻¹, R = 8,31·10³ J kmol⁻¹ K⁻¹ | `FIZ-SS-2/plinska-enacba` | Urejeno (10. 12. 2026): blok »Kilomoli, kot na prilogi« (n = m/M = N/N_A, isti nRT v mol in kmol), korak 4 v Primeru 3 in vprašanje z jeklenko kisika s konstantami s priloge; primeri v molih ostanejo. |
| n = m/M = N/N_A | `FIZ-SS-2/plinska-enacba`, `FIZ-SS-2/kineticna-teorija-plinov` | Urejeno (11. 12. 2026): `FIZ-SS-2/kineticna-teorija-plinov` računa N = mN_A/M s kilomoli (točka 1, Primer 1, vprašanje); `FIZ-SS-2/plinska-enacba` ima n = m/M = N/N_A v bloku »Kilomoli, kot na prilogi«. |
| W_k = 3kT/2 | `FIZ-SS-2/kineticna-teorija-plinov` | Urejeno (11. 12. 2026): W̄_k = 3kT/2 z Boltzmannovo konstanto k kot na prilogi (točka 3, Primer 2, vprašanje); `FIZ-SS-2/plinska-enacba` ima pV = Nk_BT (oznaka k_B) v »Drugače«. |
| Q = qm | `FIZ-SS-2/notranja-energija-in-toplota` | Urejeno (10. 12. 2026): sežigna toplota Q = qm (točka 8, Primer 5); talilno in izparilno toploto lekcija piše z q_t in q_i. |
| G = mv, FΔt = ΔG | `FIZ-SS-1/gibalna-kolicina`, `FIZ-SS-1/prozni-trki-in-trki-v-ravnini` | Lekciji pišeta p (vektorsko F⃗Δt = Δp⃗ v `FIZ-SS-1/prozni-trki-in-trki-v-ravnini`); oznako G omeni `FIZ-SS-1/gibalna-kolicina`. |
| F = k_t F_n | `FIZ-SS-1/trenje` | Lekcija: F_tr = k_tr F_p. |
| R = ζl/S | `FIZ-SS-2/elektricni-tok` | Urejeno (10. 12. 2026): lekcija piše ζ kot priloga (točka 7, Primer 5, »Drugače«). |
| P = λSΔT/Δl | `FIZ-SS-2/prevajanje-toplote-in-sevanje` | Lekcija označi debelino plasti z d namesto Δl; enakovredno. |
| E = e/(2ε₀S) | `FIZ-SS-2/elektricno-polje`, `FIZ-SS-2/elektricno-polje-in-prevodniki` | Urejeno (16. 12. 2026): `FIZ-SS-2/elektricno-polje-in-prevodniki` ima E = e/(2ε₀S) za eno ploščo in vsoto dveh plošč e/(ε₀S) (točka 3, Primer 3, vprašanje); `FIZ-SS-2/elektricno-polje` ima E = e/(ε₀S) med ploščama kondenzatorja (10.3.4\*). |
| M = NISB sin α | `FIZ-SS-3/magnetna-sila` | Urejeno (10. 12. 2026): navor v obliki s priloge, α med poljem in pravokotnico na ploskev (točka 7, Primer 5, vprašanje). |
| Φ = BS cos α | `FIZ-SS-3/indukcija` | Urejeno (10. 12. 2026): Φ = BS cos α v točki 2, Primer 5 in vprašanje. |
| U_i = lvB | `FIZ-SS-3/indukcija` | Urejeno (10. 12. 2026): palica na tirnicah (točka 6, Primer 4, vprašanje s krili letala). |
| U_i = ωSB sin ωt | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | Urejeno (10. 12. 2026): zapis s priloge za en ovoj in U₀ = NSBω za tuljavo (Primer 5, vprašanje). |
| U_i = −ΔΦ/Δt | `FIZ-SS-3/indukcija`, `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | Urejeno (10. 12. 2026): `FIZ-SS-3/indukcija` računa z U_i = NΔΦ/Δt in razloži zapis s priloge (minus kot Lenzovo pravilo, Primer 5); `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` ga uporabi za samoindukcijo, U_i = −ΔΦ/Δt = −LΔI/Δt (točka 8). |
| L = Φ/I, W_m = LI²/2 | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | Urejeno (10. 12. 2026): točka 8 (Φ pretok skozi vse ovoje), Primer 6, vprašanji. |
| x = x₀ sin ωt, v = ωx₀ cos ωt, a = −ω²x₀ sin ωt | `FIZ-SS-3/nihanje` | Urejeno (10. 12. 2026): zapis s priloge v točki 6 (grafi, Primer 4, vprašanje); lekcija pojasni, da je kosinusni zapis iz točke 3 in »Drugače« le drug začetek štetja časa. |
| c = √(Fl/m) | `FIZ-SS-3/stojece-valovanje`, `FIZ-SS-3/valovanje` | Urejeno (10. 12. 2026): `FIZ-SS-3/stojece-valovanje` uporablja obliko s priloge (Primera 2 in 3, vprašanje); `FIZ-SS-3/valovanje` ima še c = √(F/μ) v »Drugače«. |
| sin α = c/v (Machov stožec) | `FIZ-SS-3/zvok` | Urejeno (10. 12. 2026): Machov stožec s skico, Primer 5, vprašanje (15.7.3\*). |
| ν = ν₀/(1 ∓ v/c), ν = ν₀(1 ± v/c) | `FIZ-SS-3/zvok` | Lekcija: ν′ = νc/(c ∓ v) in ν′ = ν(c ± u)/c; enakovredno, a v drugi obliki in z drugimi oznakami. |
| sin α/sin β = c₁/c₂ = n₂/n₁ | `FIZ-SS-3/geometrijska-optika`, `FIZ-SS-3/stojece-valovanje` | `FIZ-SS-3/geometrijska-optika`: n₁ sin α = n₂ sin β. Obliko s hitrostma za splošno valovanje ima od 10. 12. 2026 `FIZ-SS-3/stojece-valovanje` (vprašanje z morskimi valovi). |
| N = N₀e^(−λt), λ = ln 2/t₁/₂, A = λN | `FIZ-SS-4/jedro-in-radioaktivnost` | Urejeno (10. 12. 2026): blok »Razpadna konstanta« in Primer 4 uporabljata zapis s priloge. |
| r³/t₀² = konst. | `FIZ-SS-4/osoncje-in-gibanje-planetov`, `FIZ-SS-4/mesane-maturitetne-naloge` | Obhodni čas označujeta s T (priloga in `FIZ-SS-2/gravitacijski-zakon`: t₀). |
| W_f = ΔW_n, ΔW = Δmc² | `FIZ-SS-4/atom`, `FIZ-SS-4/zvezde-in-vesolje`, `FIZ-SS-4/jedrske-reakcije-in-reaktor` | `FIZ-SS-4/atom` in `FIZ-SS-4/zvezde-in-vesolje` pišeta energijo z E (E_n, E = mc²), priloga z W; `FIZ-SS-4/jedrske-reakcije-in-reaktor` piše W_r = Δm c² kot priloga. |
| m_u c² = 931,494 MeV | `FIZ-SS-4/jedro-in-radioaktivnost`, `FIZ-SS-4/jedrske-reakcije-in-reaktor` | `FIZ-SS-4/jedro-in-radioaktivnost` računa prek kilogramov in c² (z 1 u = 1,661·10⁻²⁷ kg); `FIZ-SS-4/jedrske-reakcije-in-reaktor` uporablja bližnjico 931,5 MeV/u (od 10. 12. 2026). |


## Vrzeli za 4. letnik

*Stanje 25. 11. 2026, ohranjeno za sled. Predlogi 1, 2, 3 in 5 so izvedeni; veljavni načrt za preostale točke je v razdelku »Načrt dopolnitev (10. 12. 2026)« na koncu.*

Seznam zapre vseh 65 točk z oceno »delno«, »manjka« ali »OŠ«. Pot sledi letniku, v katerem Evklid že razlaga sorodno snov (nihanje, valovanje in optika so v FIZ-SS-3, termodinamika in elektrostatika v FIZ-SS-2); nova snov 4. letnika in vadbene lekcije za maturo so v FIZ-SS-4. Vse nove lekcije in razširitve naj bodo vključene v maturitetno učno pot, da jih četrtošolci (matura 2027) najdejo ne glede na mapo.

Prednost: **P0** = točke brez zvezdice (preverjajo se tudi v poli 1, ki je 35 % ocene) in sklop 1 (cela strukturirana naloga »merjenje« v poli 2); **P1** = točke z zvezdico, ki jih priloga pokriva z enačbami, a jih nobena lekcija ne uči; **P2** = vadbene lekcije po tipu pole; **P3** = snov OŠ, ki jo katalog preverja.

| # | Prednost | Pot | Naslov | Zapre točke | Vrsta |
|---|---|---|---|---|---|
| 1 | P0 | `FIZ-SS-3/stojece-valovanje` | Odboj valovanja in stoječe valovanje | 15.3.2, 15.4.1\*, 15.4.2\*, 15.4.3, 15.4.4\*, 15.4.5\*, 15.5.2 (7) | nova (c = √(F/μ) iz »Drugače« v `FIZ-SS-3/valovanje` naj uporabi in dopolni s primerom, ne podvoji) |
| 2 | P0 | `FIZ-SS-3/duseno-in-vsiljeno-nihanje` | Dušeno in vsiljeno nihanje, resonanca | 14.4.1, 14.4.2\*, 14.4.3\*, 14.5.1, 14.5.2 (5); še vaje: dušeno nihalo, resonanca, dušeni in vsiljeni nihajni krog | nova |
| 3 | P0 | `FIZ-SS-4/jedrske-reakcije-in-reaktor` | Jedrske reakcije, verižna reakcija in jedrski reaktor | 18.3.2\*, 18.4.1\*, 18.4.3\*, 18.4.4\*, 18.4.5, 18.4.6\* (6) | nova |
| 4 | P0 | `FIZ-SS-3/zrcala-in-oko` | Zrcala, oko in optične naprave | 16.4.1, 16.4.2, 16.4.3\*, 16.4.4 (4); še vaje: prizma in disperzija, goriščna razdalja razpršilne leče | nova |
| 5 | P0 | `FIZ-SS-4/meritve-grafi-in-porocilo` | Merske napake, grafi meritev in laboratorijsko poročilo | 1.2.4\*, 1.2.5 (2); še poglobitev 1.2.6, poročilo po 6.3, cilji 2.2 | nova (podlaga za strukturirano nalogo »merjenje«) |
| 6 | P0 | `FIZ-SS-1/newtonovi-zakoni`, `FIZ-SS-1/trenje` | Sistem teles in notranje sile; upor sredstva in končna hitrost | 3.3.1, 3.5.1 (2) | razširitev |
| 7 | P0 | `FIZ-SS-2/elektricni-tok`, `FIZ-SS-4/fotoefekt-in-foton`, `FIZ-SS-4/jedro-in-radioaktivnost`, `FIZ-SS-4/osoncje-in-gibanje-planetov`, `FIZ-SS-4/zvezde-in-vesolje` | Manjše dopolnitve: specifični upor v razlago s primerom; fotocelica; velikost jedra; meteoroidi; zvezdne kopice in jate galaksij | 11.2.3, 17.2.2, 18.1.2, 19.1.1, 19.2.1 (5) | razširitve |
| 8 | P1 | `FIZ-SS-3/tuljava-v-magnetnem-polju` | Tuljava v magnetnem polju: navor, pretok, generator in induktivnost | 12.6.1\*, 12.7.1\*, 13.1.1, 13.1.5\*, 13.3.1\*, 13.4.1\* (6) | nova |
| 9 | P1 | `FIZ-SS-2/kineticna-teorija-plinov` | Molekule, kinetična teorija in specifični toploti plinov | 9.1.6\*, 9.1.7\*, 9.4.1\*, 9.4.2\*, 17.1.1, 17.1.2 (6) | nova (nadgradi kvalitativno sliko molekul iz `FIZ-SS-2/notranja-energija-in-toplota` in `FIZ-SS-2/plinska-enacba`) |
| 10 | P1 | `FIZ-SS-2/elektricno-polje-in-prevodniki` | Polje več nabojev, nabita plošča, ekvipotencialne ploskve, prevodniki in influenca | 10.1.2, 10.1.3, 10.2.5\*, 10.3.3\*, 10.3.4\*, 10.5.1 (6) | nova |
| 11 | P1 | `FIZ-SS-1/prozni-trki-in-trki-v-ravnini` | Prožni trki in trki v ravnini | 5.1.1, 5.2.3\*, 5.2.4\* (3) | nova (`FIZ-SS-1/gibalna-kolicina` je že polne velikosti) |
| 12 | P1 | `FIZ-SS-3/nihanje` | Sinusno nihanje: x(t), v(t), a(t), ω² = k/m iz Newtonovega zakona, energija nitnega nihala | 14.1.4\*, 14.1.5\*, 14.2.3\*, 14.3.2 (4) | razširitev (vsebino iz »Drugače« v razlago, dodati grafa in primer) |
| 13 | P1 | `FIZ-SS-3/magnetna-sila`, `FIZ-SS-2/elektricna-vezja`, `FIZ-SS-3/zvok`, `FIZ-SS-4/jedro-in-radioaktivnost`, `FIZ-SS-2/notranja-energija-in-toplota` | Manjše dopolnitve: tir v električnem polju in masni spektrometer; vezje z dvema viroma; Machov stožec; razpadna konstanta; sežigna toplota | 12.5.3\*, 11.1.4\*, 15.7.3\*, 18.3.3\*, 9.1.9\* (5) | razširitve |
| 14 | P2 | `FIZ-SS-4/matura-pola-1` | Izpitna pola 1: izbirne naloge iz splošnega znanja | vadba vseh 158 točk brez zvezdice | nova vadbena |
| 15 | P2 | `FIZ-SS-4/matura-pola-2-merjenje`, `-mehanika`, `-termodinamika`, `-elektrika-in-magnetizem`, `-nihanje-valovanje-optika`, `-moderna-fizika-in-astronomija` | Izpitna pola 2: strukturirane naloge po področjih (15 točk, vrednotenje postopka) | vadba po področjih iz 3.3.2 | 6 novih vadbenih |
| 16 | P3 | `FIZ-SS-3/magnetno-polje` | Trajni magneti, polje Zemlje in elektromagnet na ravni SŠ | 12.1.1, 12.1.2, 12.2.3\* (3) | razširitev |
| 17 | P3 | `FIZ-SS-1/tlak-in-vzgon` | Kratek blok o gostoti z računom mase iz gostote | 4.2.2 (1) | razširitev |

Točke brez zvezdice v predlogih P1 in P3 (13.1.1 v 8; 17.1.1 in 17.1.2 v 9; 10.1.2, 10.1.3 in 10.5.1 v 10; 5.1.1 v 11; 14.3.2 v 12; 12.1.1 in 12.1.2 v 16; 4.2.2 v 17) se preverjajo tudi v poli 1, zato naj bodo pri pisanju teh predlogov na vrsti prve.

Skupaj: 9 novih vsebinskih lekcij (1–5, 8–11), 7 novih vadbenih lekcij (14, 15), razširitve 13 obstoječih lekcij (6, 7, 12, 13, 16, 17). Zaprte točke: 7 + 5 + 6 + 4 + 2 + 2 + 5 + 6 + 6 + 6 + 3 + 4 + 5 + 3 + 1 = 65.

**Mešane maturitetne naloge po tipu pole.** Manjkajo. Obstoječa `FIZ-SS-4/mesane-maturitetne-naloge` uči le metodo razmerij (kolikokrat se količina spremeni) s 7 vprašanji in ne posnema nobene pole: ni sklopa 35 izbirnih nalog samo iz splošnega znanja (pola 1) in ni nobene strukturirane naloge s 15 točkami, izbiro 3 od 6 in vrednotenjem postopka (pola 2). Predlog 14 in 15 to zapolni; področje »merjenje« (predlog 15) gradi na predlogu 5.

**Odvisnosti in odločitve.** Predlog 9 je smiseln šele po odločitvi o zapisu prvega zakona termodinamike (lekcije zdaj ΔW_n = Q − A, priloga A + Q = ΔW) in o molih ali kilomolih; ista odločitev velja za `FIZ-SS-2/termodinamika`. Predlog 8 naj sledi 12 ali gre hkrati (generator rabi sinusni zapis). Predlog 3 uporabi razpadno konstanto iz predloga 13. Predloga 1 in 2 sta neodvisna in najnujnejša, ker vsebujeta točke brez zvezdice, ki jih lahko vpraša tudi pola 1. Vse spremembe lekcij so vsebinske, zato po `CLAUDE.md` zahtevajo pisanje in pregled z Opusom ter tri preglede pred združitvijo.


## Spremembe v katalogu 2028

Primerjava `M-FIZ-2028.pdf` (določen na 251. seji 16. 4. 2026, velja od spomladanskega roka 2028) z `M-FIZ-2025.pdf`:

- **Poglavje 4 (izpitne vsebine):** brez sprememb. Vseh 235 točk ima enako številko, besedilo in oznako zvezdice; ni dodanih, odvzetih ali preoblikovanih točk. Ta preglednica zato velja tudi za maturo 2028.
- **Poglavje 3 (zgradba in ocenjevanje), 6.2 (laboratorijske vaje) in 5 (primeri nalog):** brez vsebinskih sprememb (le prelom vrstic in postavitev).
- **Priloga 9.2:** pri težnem pospešku je dodano »g = 9,81 m s⁻² ≈ 10 m s⁻²« (zaokrožena vrednost je odslej dovoljena za ocene); »Avogadrovo število« je preimenovano v »Avogadrova konstanta« (lekcije že uporabljajo izraz konstanta, npr. `FIZ-SS-2/plinska-enacba`).
- **Ostalo:** spremenjeni so letnica, seja, avtorji kataloga in podpisniki; na vsebino izpita to ne vpliva.


## Načrt dopolnitev (10. 12. 2026)

Načrt razvrsti vseh 45 točk, ki po ponovni oceni niso »da« (delno 36, manjka 3, OŠ 6; od tega 24 z zvezdico), v 20 paketov: 16 dopolnitev obstoječih lekcij in 4 nove lekcije. Vsaka točka je v natanko enem paketu. Dopolnitev je izbrana, kadar manjka le odstavek, rešeni primer ali vprašanje; nova lekcija le za povezano skupino vsaj treh odprtih točk ali za snov, ki je nobena maturitetna lekcija ne obravnava. Pot sledi letniku, v katerem Evklid in gimnazijski učni načrt sorodno snov že razlagata. Stolpec »Zdaj« pove sedanje ocene točk v paketu, zadnji stolpec pa, koliko točk paket premakne v »da« (v oklepaju tiste z zvezdico). Lekcije pišeta in pregledata Opus (ali Fable).

### a) Dopolnitev obstoječe lekcije

| Paket | Lekcija | Postavke | Kaj dodati | Zdaj | V »da« |
|---|---|---|---|---|---|
| F1 | `FIZ-SS-1/newtonovi-zakoni` | 3.3.1 | Sistem, okolica, zunanje in notranje sile; rešeni primer z vrvjo med vozičkoma. Opravljeno 10. 12. 2026. | 1 delno | 1 |
| F2 | `FIZ-SS-1/trenje` | 3.5.1 | Odstavek o sili upora sredstva in končni hitrosti, vprašanje s padalcem. Opravljeno 10. 12. 2026. | 1 delno | 1 |
| F3 | `FIZ-SS-1/tlak-in-vzgon` | 4.2.2 | Kratek blok o gostoti z rešenim računom mase iz gostote in prostornine. Opravljeno 10. 12. 2026. | 1 OŠ | 1 |
| F6 | `FIZ-SS-2/notranja-energija-in-toplota` | 9.1.9\* | Sežigna toplota Q = qm z rešenim primerom (gorivo za ogrevanje vode). Opravljeno 10. 12. 2026. | 1 delno | 1 (z \* 1) |
| F8 | `FIZ-SS-2/elektricna-vezja` | 11.1.4\* | Rešeni primer vezja z dvema viroma in dvema zankama po Kirchhoffovih izrekih. Opravljeno 10. 12. 2026. | 1 delno | 1 (z \* 1) |
| F9 | `FIZ-SS-2/elektricni-tok` | 11.2.3 | R = ζl/S iz »Drugače« v razlago, rešeni primer, oznaka ζ kot na prilogi. Opravljeno 10. 12. 2026. | 1 delno | 1 |
| F10 | `FIZ-SS-3/magnetno-polje` | 12.1.1, 12.1.2, 12.2.3\* | Sile med magneti, silnice paličastega in podkvastega magneta, polje Zemlje, elektromagnet (rele) z vprašanji. Opravljeno 10. 12. 2026. | 1 delno, 2 OŠ | 3 (z \* 1) |
| F11 | `FIZ-SS-3/magnetna-sila` | 12.5.3\*, 12.6.1\* | Parabola v električnem polju, masni spektrometer, navor M = NISB sin α z rešenim primerom. Opravljeno 10. 12. 2026. | 2 delno | 2 (z \* 2) |
| F12 | `FIZ-SS-3/indukcija` | 12.7.1\*, 13.1.1 | Φ = BS cos α; palica na tirnicah, U_i = lvB z rešenim primerom. Opravljeno 10. 12. 2026. | 2 delno | 2 (z \* 1) |
| F13 | `FIZ-SS-3/izmenicni-tok-in-nihajni-krog` | 13.1.5\*, 13.3.1\*, 13.4.1\* | U₀ = NSBω za generator, L = Φ/I in samoindukcija, W = LI²/2 z rešenim primerom. Opravljeno 10. 12. 2026. | 3 delno | 3 (z \* 3) |
| F14 | `FIZ-SS-3/nihanje` | 14.1.4\*, 14.1.5\*, 14.2.3\*, 14.3.2 | Grafi x(t), v(t), a(t); ω² = k/m iz ma = −kx; energija nitnega nihala s primerom. Opravljeno 10. 12. 2026. | 4 delno | 4 (z \* 3) |
| F15 | `FIZ-SS-3/zvok` | 15.7.3\* | Machov stožec, sin α = c/v, rešeni primer z nadzvočnim letalom. Opravljeno 10. 12. 2026. | 1 manjka | 1 (z \* 1) |
| F17 | `FIZ-SS-4/fotoefekt-in-foton` | 17.2.2 | Fotocelica kot vezje: katoda, anoda, fototok in zaporna napetost v razlago, vprašanje. Opravljeno 10. 12. 2026. | 1 delno | 1 |
| F18 | `FIZ-SS-4/jedro-in-radioaktivnost` | 18.1.2, 18.3.3\* | Velikost jedra v fm; λ, A = λN, N = N₀e^(−λt), λ = ln 2/t₁/₂ s primerom. Opravljeno 10. 12. 2026. | 2 delno | 2 (z \* 1) |
| F19 | `FIZ-SS-4/osoncje-in-gibanje-planetov` | 19.1.1 | Meteoroid, meteor in meteorit, z vprašanjem v »Preveri se«. Opravljeno 10. 12. 2026. | 1 delno | 1 |
| F20 | `FIZ-SS-4/zvezde-in-vesolje` | 19.2.1 | Zvezdne kopice in jate galaksij, z vprašanjem v »Preveri se«. Opravljeno 10. 12. 2026. | 1 delno | 1 |

Skupaj 16 dopolnitev, 26 točk; opravljenih vseh 16 (10. 12. 2026: 26 točk, od tega 14 z zvezdico).

### b) Nova lekcija

| Paket | Pot | Naslov | Postavke | Vsebina | Zdaj | V »da« |
|---|---|---|---|---|---|---|
| F4 | `FIZ-SS-1/prozni-trki-in-trki-v-ravnini` | *Prožni trki in trki v ravnini* | 5.1.1, 5.2.3\*, 5.2.4\* | Vektorski sunek (poševni odboj), prožni trk z ohranitvijo kinetične energije, trk v ravnini. Opravljeno 16. 12. 2026 (naslov teme v učnem načrtu: »Prožni trki in trki v ravnini«, za »Gibalna količina«). | 2 delno, 1 manjka | 3 (z \* 2) |
| F5 | `FIZ-SS-2/kineticna-teorija-plinov` | *Molekule, kinetična teorija in specifični toploti plinov* | 9.1.6\*, 9.1.7\*, 9.4.1\*, 9.4.2\*, 17.1.1, 17.1.2 | Število molekul, velikost atoma, povprečna 3kT/2, notranja energija plina, izotermna sprememba, c_p in c_v. Opravljeno 11. 12. 2026 (naslov teme v učnem načrtu: »Kinetična teorija plinov«, za »Termodinamika«). | 5 delno, 1 manjka | 6 (z \* 4) |
| F7 | `FIZ-SS-2/elektricno-polje-in-prevodniki` | *Polje več nabojev, prevodniki in influenca* | 10.1.2, 10.1.3, 10.2.5\*, 10.3.3\*, 10.3.4\*, 10.5.1 | Vektorska vsota polj, polje plošče e/(2ε₀S), ekvipotencialne ploskve, prevodniki, elektroskop, influenca. Opravljeno 16. 12. 2026 (naslov teme v učnem načrtu: »Električno polje in prevodniki«, da se ujema z id `elektricno-polje-in-prevodniki`, za »Električno polje«). | 3 delno, 3 OŠ | 6 (z \* 3) |
| F16 | `FIZ-SS-3/zrcala-in-oko` | *Zrcala, oko in optične naprave* | 16.4.1, 16.4.2, 16.4.3\*, 16.4.4 | Ravno in ukrivljeno zrcalo, f = r/2, konstrukcija za razpršilno lečo, oko, akomodacija, napake vida. Opravljeno 16. 12. 2026 (naslov teme v učnem načrtu: »Zrcala in oko«, da se ujema z id `zrcala-in-oko`, za »Geometrijska optika«). | 4 delno | 4 (z \* 1) |

Skupaj 4 nove lekcije, 19 točk; opravljeni F5 (11. 12. 2026: 6 točk, od tega 4 z zvezdico), F16 (16. 12. 2026: 4 točke, od tega 1 z zvezdico), F7 (16. 12. 2026: 6 točk, od tega 3 z zvezdico) in F4 (16. 12. 2026: 3 točke, od tega 2 z zvezdico), torej vse 4.

### Učinek in vrstni red

- Po opravljenih vseh 16 dopolnitvah (F1–F3, F6, F8–F15, F17–F20; 10. 12. 2026) je »da« 216 od 235 (91,9 %; z zvezdico 67 od 77, brez zvezdice 149 od 158).
- Po novi lekciji F5 (11. 12. 2026) je »da« 222 od 235 (94,5 %; z zvezdico 71 od 77, brez zvezdice 151 od 158).
- Po novi lekciji F16 (16. 12. 2026) je »da« 226 od 235 (96,2 %; z zvezdico 72 od 77, brez zvezdice 154 od 158).
- Po novi lekciji F7 (16. 12. 2026) je »da« 232 od 235 (98,7 %; z zvezdico 75 od 77, brez zvezdice 157 od 158).
- Po novi lekciji F4 (16. 12. 2026) je »da« 235 od 235 (100 %; z zvezdico 77 od 77, brez zvezdice 158 od 158).
- Samo dopolnitve: 216 (91,9 %), cilj ≥ 90 % je dosežen.
- Prednost: najprej točke brez zvezdice, ker jih preverja tudi pola 1: novi lekciji F16 in F7 (večinoma točke brez zvezdice ali OŠ); nato novi lekciji F4 in F5 (po ena ali dve točki brez zvezdice). Vse dopolnitve (F1–F3, F6, F8–F15, F17–F20) so opravljene 10. 12. 2026, nove lekcije F5 (11. 12. 2026), F16, F7 in F4 (16. 12. 2026) tudi; odprt ni noben paket.
- Odvisnosti: odvisnost F5 od odločitve o zapisu prvega zakona termodinamike in o molih ali kilomolih je razrešena (j, 10. 12. 2026: lekcije uporabljajo zapis s priloge). `FIZ-SS-2/termodinamika` računa z A + Q = ΔW_n (A delo, ki ga plin prejme, A = −pΔV), `FIZ-SS-2/plinska-enacba` pokaže kilomole s priloge; F5 naj sledi istemu zapisu.
- Zunaj paketov (niso točke poglavja 4): vadbeni lekciji po tipu pole (predloga 14 in 15 v razdelku »Vrzeli za 4. letnik«) ostajata odprta; podlaga za področje »merjenje« je zdaj `FIZ-SS-4/meritve-grafi-in-porocilo`.
- Štiri lekcije, dodane po prvi oceni (PR #1459), in nova lekcija F5 `FIZ-SS-2/kineticna-teorija-plinov` (pisec, pregled 2 in bralec 3, vsi Opus, 11. 12. 2026) so `stanje: preverjeno`; strokovno jih ni pregledal človek.
- Nova lekcija F16 `FIZ-SS-3/zrcala-in-oko` (pisec Opus, 16. 12. 2026) je po drugem (pregledovalec Opus) in tretjem prehodu (bralec Opus) `stanje: preverjeno`; strokovno (človeško) še ni pregledana.
- Nova lekcija F7 `FIZ-SS-2/elektricno-polje-in-prevodniki` (pisec Opus, 16. 12. 2026) je po drugem (pregledovalec Opus) in tretjem prehodu (bralec Opus) `stanje: preverjeno`; strokovno (človeško) še ni pregledana.
- Nova lekcija F4 `FIZ-SS-1/prozni-trki-in-trki-v-ravnini` (pisec Opus, 16. 12. 2026) je po drugem (pregledovalec Opus) in tretjem prehodu (bralec Opus) `stanje: preverjeno`; strokovno (človeško) ni pregledana.
