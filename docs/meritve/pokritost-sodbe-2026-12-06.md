# Pokritost matematičnega preverjanja: sodba s SymPy (6. 12. 2026)

Naročilo j (6. 12. 2026, nit »Povečaj pokritost matematičnega preverjanja«): čim večji delež učenčevih rezultatov,
korakov in odgovorov naj preveri deterministična koda, neodvisno od jezikovnega modela; nikoli z nezanesljivimi
potrditvami; brez višjega stroška AI na učenca.

## Kaj je novo (PR #1384)

- `server/preverjanje/naloga.js`: prepozna nalogo (enačba, neenačba, sistem, odvod, določeni in nedoločeni integral,
  vrednost, izraz, razstavljanje, ničle, stacionarne točke, ekstrem, teme, pretvorba enot) in prevede slovenski zapis
  (decimalna vejica, »:« in »÷« z ulomki, U+2212, »log« = lg, »tg«, stopinje, LaTeX, tudi `\sqrt3`) v zapis za SymPy.
  Razdeli prvo sporočilo z nalogo in odgovorom (AUDIT-119).
- `server/preverjanje/sodba-cas.js`: sodba z obstoječim delavcem SymPy (`server/cas/worker.py`, ukazi korak, solve,
  equal, diff, int, value, units), ko `stepVerdict` ne sodi. Potrditev samo, ko se končni odgovor ujema z referenco iz
  naloge (simbolno ali z dovoljeno zaokrožitvijo) in je prebrana vsaka rešena oblika v sporočilu; notranja skladnost
  verige nikoli ne da »pravilno«. Napaka: napačen korak, napačen vmesni rezultat ob pravem končnem, napačno splošno
  pravilo (»(a^m)^n = a^(m^n)«, protiprimer SymPy). Besedno opisan postopek (»prečrtam 9 zgoraj in spodaj«) potrdi le
  rezultat (status `rezultat`); enako pravilo, ki ga SymPy ne zna ne potrditi ne ovreči, ali dvoumno zapisano pravilo
  (»a^mn«, »1/ab«). Hipoteze (»Če je x = 4 …«), zavrnjeni kandidati, pogoji (»pogoj: x > 1«) in vprašanja
  na koncu (»a je to to?«) niso trditve.
- `server/app.js`: en blok za stikalom `EVKLID_SODBA_CAS=1` (**privzeto izklopljeno**: brez stikala je vedenje enako
  kot na `main`). Prvo sporočilo s sodbo kode ni »trditev«: opomba gre modelu, odgovor ni zadržan in ni ponovnega
  odgovora (nov strošek AI bi zahteval kartico j). Anonimni dnevni števec `kv.sodbe_kode` (brez besedila in učenca).
- `server/cas.js`: neobvezen rok klica (`opts.rok`); klic po roku se ne izvede, med izvajanjem velja krajši rok, iztek
  proračuna se ne šteje kot izpad za Stražo. Sodba v klepetu tako ne zadrži skupne vrste SymPy drugim učencem do 9 s.
- `server/sodba-koraka.js` (datoteka kalkulatorja; lastnik, nit »Prevzemi kalkulator«, odobril 6. 12.): samo izvoz
  `WRONG_RULES`, `PARTIAL_RULES`, `RIGHT_RULES`.
- `scripts/generiraj-sodbe.mjs`: 2.400 novih primerov z referenco po konstrukciji (BigInt ulomki, brez SymPy).
- `test/fixtures/slepi-nabor-v1.json`: 300 primerov, ki jih je napisal ločen agent (Opus) brez vpogleda v kodo in
  obstoječe nabore; reference preveril s 162 preverbami SymPy. Po prvi meritvi je razvojni nabor (gl. spodaj).
- `scripts/pokritost-sodbe.mjs --cas [--gen 2400] [--slepi]`, `test/sodba-cas.test.js` (25 testov).

## Izid

k/n z 95-% intervalom (Wilson). Pokritost in pravilne sodbe: večje je boljše. Lažne potrditve in lažne zavrnitve:
manjše je boljše, pričakovano 0.

### Slepi nabor, prva meritev (neodvisna, na `67ea6f4b`)

| Meritev | Main | S SymPy |
|---|---|---|
| Pokritost | 9/300 (3,0 %) | 71/300 (23,7 %; 19,2–28,8 %) |
| Pravilna sodba od presojenih | – | 64/71 (90,1 %) |
| Lažne potrditve | – | 0/36 |
| Napačen postopek potrjen kot pravilen | – | 4 |
| Lažne zavrnitve | – | 3/24 (2 od teh že na `main`, v `stepVerdict`) |

Napake te meritve so popravljene (napačno splošno pravilo, `\sqrt3`, opisan postopek v vrstici z enačbo). Po popravkih
(slepi nabor je odslej razvojni): 67/300 (22,3 %), 0 lažnih potrditev, 0 potrjenih napačnih postopkov, 2 lažni
zavrnitvi, obe iz `stepVerdict` na `main` (s-140 sinusni izrek, s-199 kot med vektorjema; prijavljeno lastniku).

### Po področju (slepi nabor po popravkih)

| Področje | Pokritost prej | Pokritost potem | Primerov | Napačne potrditve | Napačne zavrnitve | Preostale omejitve |
|---|---|---|---|---|---|---|
| aritmetika | 3 | 12 | 37 | 0 | 0 | odstotki, besedilne naloge |
| algebra | 3 | 24 | 41 | 0 | 0 | absolutna vrednost, parametri |
| funkcije | 0 | 10 | 37 | 0 | 0 | definicijsko območje, asimptote, inverz kot odgovor |
| trigonometrija | 1 | 8 | 36 | 0 | 1 (main) | periodične množice v stopinjah, intervali |
| analiza | 0 | 4 | 39 | 0 | 0 | limite, tangente, zaporedja v besedilu |
| geometrija | 2 | 2 | 38 | 0 | 1 (main) | vektorji, razdalje, ploščine: ni preverjevalnika |
| verjetnost in statistika | 0 | 0 | 36 | 0 | 0 | ni preverjevalnika |
| enote in fizika | 0 | 7 | 36 | 0 | 0 | formule z imeni količin |
| skupaj | 9 | 67 | 300 | 0 | 2 (main) | |

### Razvojni in generirani nabori (`node scripts/pokritost-sodbe.mjs --cas --gen 2400 --slepi`)

| Nabor | Primerov | Main | S SymPy | Lažne potrditve | Lažne zavrnitve |
|---|---|---|---|---|---|
| matura (razvojni) | 121 | 8 (6,6 %) | 48 (39,7 %; 31,4–48,6 %) | 0/33 | 0/15 |
| koraki (razvojni) | 28 | 14 | 15 | 0/11 | 0/4 |
| v2, naloga in odgovor v istem sporočilu (AUDIT-119) | 55 | 0 | 14 (25,5 %) | 0/12 | 0/1 |
| generirano (referenca po konstrukciji) | 2.400 | 367 (15,3 %) | 2.302 (95,9 %) | 0/1.335 | 0/906 |

Edina neujemajoča sodba v razvojnih naborih: `matura/log-definicijsko` (koda »napačno«, nabor »nepopolno«): učenec
navede tudi tujo rešitev zunaj definicijskega območja, zato je »napačno« matematično pravilno; nabora ne uglašujemo.

**Pridržki:** matura, koraki, v2 in generirani nabor so razvojni (generirani nabor je pisala ista seja, zato so oblike
zapisa ugodnejše kot pri pravih učencih: 95,9 % tam proti 22,3 % na slepem naboru). Skriti kontrolni nabor
(`v2-skrito.enc`) ni bil uporabljen. Noben pregled ni človeški: ocene so avtomatske ali modelske (2 neodvisna
pregledovalca Opus, lastnik kalkulatorja, slepi nabor Opus).

## Strošek in obremenitev (j 6. 12.: »ne poveča stroškov AI na učenca«)

S stikalom izklopljenim: 0 sprememb (0 dodatnih žetonov, 0 dodatnih klicev AI).

S stikalom vklopljenim, ocena brez živega prometa (manjše je boljše):

| Meritev | Vrednost |
|---|---|
| Dodatni klici AI na sodbo kode | 0 (SymPy je lokalen) |
| Prvo sporočilo (AUDIT-119) in sodba SymPy na vprašanje (»x = 5?«) | samo opomba modelu; brez zadržanega in brez ponovnega odgovora |
| Vhodni žetoni opombe | povprečno ≈ 180 (716 znakov), največ ≈ 340; le v klicu tega odgovora |
| Strošek opombe na 100 sodb | Haiku ≈ 0,002 $; Sonnet (način mid) ≈ 0,04 $; Opus (»Razloži podrobneje«) ≈ 0,07 $ |
| Prihranek na poznejšem sporočilu | odpade pregled sodbe Sonnet (≈ 0,002 $), ker `modelReview` teče le brez sodbe kode |
| Premik pregleda | brez `verdictChecked` lahko pri plačljivih učencih na Haiku teče `reviewAnswer` (obstaja na `main`) |
| Ponovni odgovor, ko inštruktor prezre sodbo kode (le poznejša sporočila, kot na `main`) | Haiku ≈ 0,0005 $, Sonnet ali Opus ≈ 0,02–0,05 $ na ponovitev; sodba SymPy nosi `asked`/`vals` kot `stepVerdict`, da vprašanje »Kako si prišel do tega?« ne šteje kot prezrta sodba |
| CPU (Node) | 1,8 ms na primer |
| Pomnilnik | Node +23 MB (predpomnilnik 2.000 zapisov); delavec SymPy ≈ 59 MB RSS (že na `main`) |
| Čas sodbe p50 / p95 / p99 | 2 / 28 / 63 ms (vsi nabori); proračun 2.500 ms pred prvim žetonom odgovora |

Pravo meritev žetonov, klicev AI in stroška na 100 odgovorov naredi nit »Dvigni kakovost AI-inštruktorja na 8,8« z
zlatim naborom 3 + 3 (stikalo vklopljeno proti izklopljenemu), po združitvi in samo s kartico j.

## Najdbe za lastnika kalkulatorja (`stepVerdict`, že na `main`)

- s-140: »b = a·sin β/sin α = 10 · (√2/2)/(1/2) = 10√2 ≈ 14,14« → napačno (pravilno je).
- s-199: »cos φ = 1/(1·√2) = √2/2, φ = 45°« → napačno (pravilno je).
- Poznejše sporočilo »x = 3, x = -3 ni rešitev« pri x² = 9: `stepVerdict` zavrnitev prezre in reče »pravilno«.

## Kaj ostane

Geometrija (vektorji, razdalje, ploščine), verjetnost in statistika, zaporedja, limite v besedilu, definicijsko
območje in asimptote kot samostojni odgovori, trigonometrija s periodo v stopinjah, formule z imeni količin, Lean
(le raziskava, zamrznjeno).
