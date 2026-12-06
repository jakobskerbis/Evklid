# Pokritost matematičnega preverjanja: sodba s SymPy (6. 12. 2026)

Naročilo j (6. 12. 2026, nit »Povečaj pokritost matematičnega preverjanja«): čim večji delež učenčevih rezultatov,
korakov in odgovorov naj preveri deterministična koda, neodvisno od jezikovnega modela; nikoli z nezanesljivimi
potrditvami; brez višjega stroška AI na učenca.

## Kaj je novo (PR 1)

- `server/preverjanje/naloga.js`: prepozna nalogo (enačba, neenačba, sistem, odvod, določeni in nedoločeni integral,
  vrednost, izraz, razstavljanje, ničle, stacionarne točke, ekstrem, teme, pretvorba enot) in prevede slovenski zapis
  (decimalna vejica, »:«, U+2212, »log« = lg, »tg«, stopinje, LaTeX) v zapis za SymPy. Razdeli sporočilo z nalogo in
  odgovorom (AUDIT-119): glagol, prva oseba (»Odvajam …«), gola enačba v prvi vrstici, pripone »vse rešitve«, »na [a, b)«.
- `server/preverjanje/sodba-cas.js`: sodba z obstoječim delavcem SymPy (`server/cas/worker.py`, ukazi korak, solve,
  equal, diff, int, value, units), ko `stepVerdict` ne sodi. Statusi: `izracunano` (simbolno), `numericno`
  (zaokroženo), `delno`, `napaka`, `rezultat` (pravilen rezultat, besedno opisan postopek nepreverjen), brez sodbe.
  Potrditev samo, ko se končni odgovor ujema z referenco iz naloge (simbolno ali z dovoljeno zaokrožitvijo); notranja
  skladnost verige nikoli ne da »pravilno«.
- `server/app.js`: klic za stikalom `EVKLID_SODBA_CAS=1` (**privzeto izklopljeno**: brez stikala je vedenje enako
  kot na `main`); anonimni dnevni števec `kv.sodbe_kode` (brez besedila in učenca, 60 dni).
- `server/sodba-koraka.js` (datoteka kalkulatorja, po dogovoru z nitjo »Prevzemi kalkulator«): samo izvoz
  `WRONG_RULES`, `PARTIAL_RULES`, `RIGHT_RULES`, da je besedilo opomb eno.
- `scripts/generiraj-sodbe.mjs`: 2.400 novih primerov z referenco po konstrukciji (rešitev izberemo najprej, nalogo in
  napačne odgovore sestavimo iz nje; ulomki z BigInt, brez SymPy), 13 predlog, polovica v istem sporočilu.
- `scripts/pokritost-sodbe.mjs --cas [--gen 2400]`: tabele po naboru, predlogi, področju, stopnji.
- `test/sodba-cas.test.js`: 16 testov (branje zapisa, razdelitev, regresije, vzorec 240 generiranih primerov, razvojni
  nabori, pot v `app.js` s stikalom in brez).

Dogovor z lastnikom kalkulatorja (6. 12.): pot SymPy ne sodi tam, kjer `stepVerdict` namenoma ne sodi (golo število na
inštruktorjevo vprašanje z računom, mešana števila AUDIT-105, citat z zavrnitvijo); U+2212 se bere kot minus.

## Izid (ukaz: `node scripts/pokritost-sodbe.mjs --cas --gen 2400`)

k/n z 95-% intervalom (Wilson). Pokritost in pravilne sodbe: večje je boljše. Lažne potrditve in lažne zavrnitve:
manjše je boljše, pričakovano 0.

| Nabor | Primerov | Koda presodi zdaj (main) | S SymPy | Pravilna sodba | Lažne potrditve | Lažne zavrnitve |
|---|---|---|---|---|---|---|
| matura (razvojni) | 121 | 8 (6,6 %) | 48 (39,7 %; 31,4–48,6 %) | 47/48 | 0/33 | 0/15 |
| koraki (razvojni) | 28 | 14 | 15 | 15/15 | 0/11 | 0/4 |
| v2, naloga in odgovor v istem sporočilu (AUDIT-119) | 55 | 0 | 17 (30,9 %) | 17/17 | 0/14 | 0/2 |
| generirano (novo, referenca po konstrukciji) | 2.400 | 367 (15,3 %) | 2.159 (90,0 %; 88,7–91,1 %) | 2.159/2.159 | 0/1.263 | 0/835 |
| skupaj | 2.607 | 389 (14,9 %) | 2.239 (85,9 %) | 2.238/2.239 | 0/1.321 | 0/856 |

Edina neujemajoča sodba: `matura/log-definicijsko` (koda »napačno«, nabor pričakuje »nepopolno«): učenec navede tudi
tujo rešitev zunaj definicijskega območja, zato je »napačno« matematično pravilno; nabora ne uglašujemo.

Po področju (vsi nabori skupaj; pokritost, večje je boljše): algebra 23,7 → 88,7 %, aritmetika 13,5 → 83,4 %,
analiza 0 → 90,8 %, enote 0 → 74,2 %, trigonometrija 0 → 27,8 %, funkcije 0 → 25,0 %, geometrija 0 → 0 %,
verjetnost in statistika 0 → 0 %. Lažne potrditve v vseh področjih 0.

**Pridržki (pošteno):**
- Matura, koraki in v2 so razvojni nabori: na njih je bila koda razvita, zato izid ni neodvisen dokaz.
- Generirani nabor je pisala ista seja kot kodo; oblike zapisa so zato verjetno ugodnejše kot pri pravih učencih.
  Na njem je meritev ujela 1 lažno potrditev in 27 lažnih zavrnitev (deljenje »6/8 : 4/9«, izgubljen predznak
  »-x - 3y«, »a je to to?« kot izraz, napaka generatorja pri odvodu), vse popravljene pred tem izidom.
- Neodvisni slepi nabor (napiše ločen agent Opus, preden vidi kodo) je naslednji korak, prav tako geometrija,
  verjetnost in statistika. Skriti kontrolni nabor (`v2-skrito.enc`) ni bil uporabljen.
- Noben pregled ni človeški: vse ocene so avtomatske ali modelske.

## Strošek in obremenitev (j 6. 12.: »ne poveča stroškov AI na učenca«)

S stikalom izklopljenim: 0 sprememb (0 dodatnih žetonov, 0 dodatnih klicev AI).

S stikalom vklopljenim, ocena brez živega prometa (manjše je boljše):

| Meritev | Vrednost | Opomba |
|---|---|---|
| Dodatni klici AI na sodbo kode | 0 | SymPy je lokalen |
| Vhodni žetoni opombe | povprečno 716 znakov ≈ 180 žetonov, največ 1.366 znakov ≈ 340 | le v klicu tega odgovora |
| Strošek opombe (Haiku, 0,10 $/M vhod) | ≈ 0,002 $ na 100 presojenih odgovorov | |
| Prihranek: odpade plačani pregled sodbe (Sonnet) | ≈ 0,002 $ na pregled (≈ 800 vhodnih + 60 izhodnih žetonov) | `modelReview` teče le, ko koda ne sodi (`app.js`) |
| Neto na 100 učenčevih trditev (matura: +40 sodb kode) | ≈ −0,08 $ (prihranek), če bi inštruktor ob vseh dal sodbo | zgornja meja; dejanski delež izmeri zlati nabor |
| Ponovni odgovor, ko inštruktor prezre sodbo kode | ≈ 0,0005 $ na ponovitev (Haiku) | obstaja že na `main`; pogostost izmeri zlati nabor 3 + 3 |
| CPU (Node) | 1,8 ms na primer | 807 primerov |
| Pomnilnik | Node +23 MB (predpomnilnik 2.000 zapisov); delavec SymPy ≈ 59 MB RSS | delavec že obstaja na `main` |
| Čas sodbe p50 / p95 / p99 | 2 / 26 / 55 ms (vsi nabori); najdlje 534 ms | proračun 2.500 ms (`EVKLID_SODBA_CAS_MS`) |

Pravo meritev žetonov, klicev AI in stroška na 100 odgovorov naredi nit »Dvigni kakovost AI-inštruktorja na 8,8« z
zlatim naborom 3 + 3 (stikalo vklopljeno proti izklopljenemu), po združitvi in samo s kartico j.

## Kaj ostane

Geometrija (vektorji, razdalje), verjetnost in statistika, zaporedja, definicijsko območje in asimptote kot samostojni
odgovori, več oblik prve vrstice (vektorji, množice), trigonometrija v stopinjah s periodo, slepi nabor, Lean (le
raziskava, zamrznjeno).
