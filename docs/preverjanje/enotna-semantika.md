# Enotna matematična semantika

Brief j, 17. 12. 2026 (pravilnost matematike), točka 5: ena skupna, strojno berljiva specifikacija matematičnega
vedenja in diferencialni preizkus vseh izvedb, ki matematiko računajo ali sodijo. Specifikacija je ta dokument;
strojni del je nabor `test/fixtures/semantika/primeri.json` (132 primerov, SEM-001 … SEM-132). Diferencialni
preizkus: `node scripts/preverjanje/semantika-diff.mjs [--json p.json] [--md p.md] [--brez-sympy] [--samo SEM-001,…]`
(okoli 5 s s SymPy). Test: `node --test test/preverjanje/semantika.test.js`.

Statusov preverjanja ta dokument ne definira znova: veljajo `docs/preverjanje.md` (sedem statusov,
`public/preverjanje/statusi.js`). Tu je le besednjak sodbe o enem odgovoru (§ 12) in kako se nanje preslikajo statusi.

Nabor je neodvisen od slepega nabora `test/fixtures/slepi-matura-koraki.json` (ta ni bil ne prebran ne uporabljen).

> **»Danes« v tem dokumentu pomeni izhodišče 17. 12. 2026.** Kaj se še razhaja zdaj, pove samo
> `test/fixtures/preverjanje/znane-napake.json` in test nabora SEM, ne to besedilo.

## 1. Domena

| Domena | Kje velja | Pravilo |
| --- | --- | --- |
| ℝ (privzeto) | znanstveni kalkulator, grafični kalkulator, skener, Vadnica, Preveri se, klepet (šolski dogovor), jedro | Izraz, ki v ℝ nima vrednosti, je **nedefiniran**. Kalkulator to pove (»ni realno« z vrednostjo v ℂ ali »ni definirano«), nikoli ne vrne števila. |
| ℂ | znanstveni kalkulator, ko vnos vsebuje imaginarno enoto `i` (in `i` ni shranjena spremenljivka); `evalComplex` | Glavna vrednost: `a^b = e^(b·Ln a)`, `Ln` z argumentom v (−π, π]. Izjema: celi eksponenti in ničla (§ 3, § 4). |
| naloga | Vadnica, Preveri se, klepet, besedilne naloge | Domeno in dovoljene zapise določa naloga (npr. verjetnost dovoli 0,35, 35 % in 7/20). |

Ista vrstica ima lahko v ℝ in ℂ različen pravilen rezultat (`(-8)^(1/3)`: v ℝ −2, v ℂ 1 + √3·i; SEM-003 in SEM-060).
Izvedba, ki sodi v ℝ, ne sme uporabiti glavne kompleksne veje. SymPy (`worker.py op_value`, `op_equal`) od AUDIT-209
računa v ℝ; v ℂ le, kadar je v izrazu imaginarna enota ali `casCheck("value", [izraz, odgovor, "C"])`.

### 1.1 Sodnik brez podane domene (SymPy `value`, `equal`)

Imaginarno enoto sodnik išče v razčlenjenem izrazu (`2i`, `3*I`, `(1+i)^2`), ne v besedilu; `√(−4)` je nima.

| Izraz | Trditev | Sodba |
| --- | --- | --- |
| ima `i` | katera koli | ℂ, glavna vrednost (`(3i)^2 + √(−4)^2 = −13` pravilno) |
| definiran v ℝ (tudi lih koren negativnega števila) | katera koli | realna vrednost je odgovor: `(-8)^(1/3) = −2`; glavna kompleksna vrednost (`1 + √3·i`, `(-1)^(1/3) = 1/2 + √3/2·i`) je **napačna**, tudi pri `equal` |
| v ℝ ni definiran (sod koren negativnega števila) | z `i`, enaka glavni vrednosti | **pravilno** (učenec računa v ℂ: `√(−4) = 2i`, `(4 + √(−36))/2 = 2 + 3i`) |
| v ℝ ni definiran | brez `i`, enaka glavni vrednosti | **brez sodbe** (`√(−4)·√(−9) = −6`, `(√(−1))^2 = −1`, `(2 + √(−9))(2 − √(−9)) = 13`): v ℂ drži, v ℝ izraz ni definiran |
| v ℝ ni definiran | različna od glavne vrednosti | **napačno** (»izraz v ℝ ni definiran«; `√(−4) = 2`, `√(−4)·√(−9) = 6`) |

Enako velja, kadar v ℝ ni definirana trditev (`value −6 | √(−4)·√(−9)` je brez sodbe). Z domeno `"R"` je vsak v ℝ
nedefiniran izraz napačen, z `"C"` velja glavna vrednost. Negativna osnova se prepozna tudi, kadar nastane šele pri
izračunu (`cos(π)^(1/3) = −1`).

## 2. Potence z racionalnim eksponentom (ℝ)

Eksponent se prebere **natanko** kot okrajšan ulomek p/q iz zapisa (celo število, decimalni zapis, ulomek, vsota
takih), nikoli s toleranco plavajoče vejice:

- q lih: `a^(p/q) = (ᵠ√a)^p`, tudi za a < 0 (`(-8)^(1/3) = −2`, `(-8)^(2/3) = 4`, `(-1)^(1/999999999999) = −1`,
  `(-1)^(1/17) = −1`);
- q sod in a < 0: **nedefinirano** v ℝ (`(-1)^(1/10^13)`, `(-1)^(333333333333/10^12)`, `(-1)^(3/6)`, `(-1)^(0,5)`,
  `(-1)^(1/3 + 10^(−15))`);
- okrajša se pred odločitvijo: `(-8)^(2/6) = (-8)^(1/3) = −2`, `(-1)^(333333333333/999999999999) = −1`;
- iracionalen eksponent pri a < 0: nedefinirano v ℝ.

Danes `public/graph/math.js` `pow` (vrstice 119–127) imenovalec ugiba iz števila s plavajočo vejico (lih q ≤ 15,
toleranca 10⁻¹²): zato `(-1)^(1/10^13) = 1` in `(-1)^(333333333333/10^12) = −1` (napačno), `(-1)^(1/17)` pa
»ni realno« (napačno).

## 3. Ničla na negativno potenco, 0⁰

- `0^n` za n < 0 (in `(i − i)^(−1)`, `(0i)^(−2)`, `1/0`): **nedefinirano** v ℝ in ℂ.
- `0^(p/q)` za p/q > 0: 0.
- `0^0`: danes povsod 1 (JavaScript, SymPy, skener). **Odprta odločitev za j**: 1 (dogovor v kombinatoriki in
  potenčnih vrstah) ali »ni definirano« (šolski dogovor pri potencah). Nabor (SEM-035) zapiše današnje vedenje.

## 4. Cele potence imaginarne enote

`i^n` za celo n je natanko `i^(n mod 4)` ∈ {1, i, −1, −i}; n se prebere kot celo število iz zapisa (tudi nad 2⁵³:
`i^9007199254740993 = i`). Brez približkov: `i^1000000000000 = 1`, `i^9007199254740991 = −i`, `i^(−1) = −i`.
Danes `toolscore.js` `C.pow` (vrstice 122–127) množi natanko le do |n| ≤ 64, nad tem računa z exp/ln in vrne
npr. 0,99999999 − 0,000135i.

## 5. Glavne veje krožnih funkcij (radiani)

| Funkcija | Zaloga vrednosti | Primer |
| --- | --- | --- |
| arcsin | [−π/2, π/2] | arcsin(−1) = −π/2 |
| arccos | [0, π] | arccos(−1/2) = 2π/3 |
| arctan | (−π/2, π/2) | arctan(−1) = −π/4 |
| arccot | **(0, π)** (slovenski šolski dogovor) | arccot(−1) = 3π/4, arccot(−√3) = 5π/6 |

SymPy `acot` ima zalogo (−π/2, π/2] (arccot(−1) = −π/4); `worker.py` od AUDIT-210 računa arccot, acot in arcctg kot
π/2 − arctan x (AUDIT-211: tudi tg, ctg, arctg).

## 6. Odstotki

- `p %` je število p/100: `35 % = 0,35`, `0,35 % = 0,0035`, `100 % = 1`.
- Znak % ni enota, ki bi jo smeli prezreti: »0,35 %« pri pravem odgovoru 0,35 je **napačno**; »10 %« pri vprašanju
  »Koliko je 20 % od 50?« je **napačno**.
- Kjer naloga dovoli odstotek (verjetnost, delež), je »35 %« enakovreden 0,35 (§ 7).

Danes Vadnica (`server/practice/check.js` 101 in 327–328) znak % prebere kot enoto in ga pri nalogi brez enote
prezre: »0,35 %« je »pravilno«, »35 %« »napačno«. Preveri se (`public/preveri-se.js` `checkNumber`) od AUDIT-214 sodi
po tem razdelku: % je število, ulomek »7/20« velja, prava vrednost v zapisu, ki ga vprašanje izrecno prepove
(»Vpiši kot decimalno število«), dobi opombo brez sodbe; enota se pretvori ali dobi opombo (AUDIT-227).

## 7. Enakovredni zapisi odgovora

Kadar naloga ne zahteva oblike (»zapiši z ulomkom«, »na dve decimalki«), so enakovredni zapisi iste vrednosti vsi
pravilni: decimalni zapis, okrajšan ali neokrajšan ulomek, odstotek (kjer ima smisel), znanstveni zapis
(`0,00002 = 2·10^(−5) = 2e-5`). Zaokrožen decimalni zapis je pravilen le, ko naloga zaokroževanje zahteva ali dovoli,
in le, ko je zaokrožen pravilno (`0,7` ni zaokrožitev 0,75, SEM-090; SymPy od AUDIT-212 polovico zaokroži navzgor, stran od 0).
Vadnica danes »7/20« pri številski nalogi zavrne kot obliko (»izračunaj do konca«, ni poskus): v naboru to šteje kot
vzdržanje, ne kot napačna sodba.
Izjema v SymPy `value`: kadar ima izraz decimalne operande, jih `rounded_operands_ok` šteje za zaokrožene vmesne
rezultate in doda njihovo polovico enote, zato je tam sprejeta tudi napačno zaokrožena polovica (`2.675 | 2.67` je
pravilno, čeprav bi bilo 2,68). Vedenje ostane (pregled PR #1533, opomba); za točne decimalne podatke je preblago.

## 8. Periodične družine rešitev

Rešitev enačbe je **množica**. Dve zapisani družini sta enaki, ko opišeta isto množico realnih števil:
`x = π/2 + kπ` = `x = −π/2 + kπ`; `x = π/4 + kπ/2` = `{π/4 + kπ, 3π/4 + kπ}`; `x = kπ/2` = `{kπ, π/2 + kπ}`. Manjkajoča
veja ali predolga perioda je napaka (`x = π/4 + kπ` pri tan²x = 1). Primerjava: obe množici na eni periodi [0, 2π).
Kalkulator rešitve periodične enačbe izpiše na [0, 2π) z oznako periode; to je enak zapis iste množice.

### 8.1 Intervali rešitev (AUDIT-254)

Enačba `abs(2*x-1)+abs(2*x+1)=2` in neenačba z `<=2` imata isto množico `[−1/2; 1/2]`.
Končno število pravilnih točk ne opiše intervala; odprtost krajišč je del množice.
Točnih racionalnih krajišč ne ugibamo iz zaokroženih koordinat. Nerazrešena množica (`ConditionSet`,
tudi kot del unije ali razlike) ni dokaz ne enakosti ne različnosti: brez zanesljive primerjave je sodba `ok: null`.
Namenjeni regresijski preizkus: `node --test test/preverjanje/semantika-intervali.test.js`.
Ta preverja intervale ločeno od glavnega diferencialnega nabora, ki za zdaj zna primerjati le izolirane rešitve.

## 9. Rešitve blizu pola

Rešitev racionalne enačbe tik ob izključeni točki je rešitev, izključena točka pa ne:

- `1/x = 10^16` → x = 10^(−16); `1/(x² − 4) = 10^13` → x = ±√(4 + 10^(−13)); `1/(x − 1000) = 10^30` →
  x = 1000 + 10^(−30) (desno od pola).
- Izpis rešitve nikoli ne sme biti enak izključeni točki (1000 + 10^(−30) v plavajoči vejici je 1000): ko števila ne
  ločijo, izvedba izpiše točno obliko ali se vzdrži, ne izpiše 1000 in ne »ni rešitve«.
- Sodnik ne sme zavrniti pravilne točne rešitve, ker je v plavajoči vejici ne loči od pola.

Danes kalkulator (`scisolve.js` 770 `solveOne`, številsko iskanje) teh rešitev ne najde in pove »ni rešitve« ali
»na [−10¹²; 10¹²] ni rešitev«; skener (`verify.js` 761) pravilne točne rešitve zavrne.

## 10. Zaokroženi podatki

Ko so podatki naloge zaokroženi (povprečja na desetinke, meritve na milimeter), je pravilen vsak rezultat, ki ga
dobimo iz kakšnih koli pravih vrednosti podatkov, združljivih z zaokrožitvijo, zaokrožen tako, kot naloga zahteva.
Primer (Vadnica, MAT-SS-4/statistika, raven 2, seme 8 na main pred AUDIT-215; zdaj stalna naloga SEM-116): 25 dijakov s povprečjem 3,4 in 23 s povprečjem 4,2; pravo
skupno povprečje je v [3,7333; 3,8333), zato so 3,73 … 3,83 (npr. 3,75 in 3,81) združljivi odgovori, 3,72 in 3,85 ne.
Odločitev j (20. 12. 2026, kartica »Sprejmi vse združljive«): sodnik združljiv odgovor **potrdi** (»pravilno«).
Sodnik sam ne ve, kateri podatki so zaokroženi, zato razpon združljivih odgovorov zapiše avtor naloge:
- Preveri se: `= 3,78 | 3,73 do 3,83` (`public/preveri-se.js` `parseAnswerLine` → `range`);
- Vadnica: polje odgovora `interval: [3.73, 3.83]` (`server/practice/check.js`, seja kalkulatorja).
Razpon je zaprt in vsebuje vrednost; zapisan je zaokrožen tako, kot zahteva naloga. Brez razpona velja le vrednost s
toleranco (prej edino vedenje).

Sodnik, ki dobi le izraz (SymPy, skener, jedro), ne ve, da so števila zaokrožena podatki: zanj so točna. Pri
besedilnih nalogah z zaokroženimi podatki zato ni v naboru.

## 11. Znanstveni zapis in spremenljivka E

- Brez spremenljivke E je `aE±n` znanstveni zapis: `2E-5 = 0,00002`, `2,5E3 = 2500`.
- Pomen se določi tam, kjer je bil vnos napisan. Prenos iz znanstvenega kalkulatorja v graf zapiše število
  razločno (`2·10^(−5)`), zato v grafu z drsnikom `E = 2` ostane 0,00002 (danes velja).
- Kjer je E definirana spremenljivka, je danes `2E-5 = 2·E − 5` (kalkulator s shranjeno E = 2: −1; graf z drsnikom
  E pri neposrednem vnosu). **Odprta odločitev za j**, ali ima znanstveni zapis prednost. Ne glede na odločitev
  mora isti vnos v istem okolju pomeniti isto v vrednosti in v grafu: danes kalkulator s shranjeno E vrednost
  izračuna kot 2·E − 5, za graf pa odda `(2*10^(-5))·x` (`scisolve.js` 1154 `plotText`; SEM-121).
- Skener fotografiranega »2E-5« ne bere kot znanstveni zapis (E je lahko neznanka na listu); primeri znanstvenega
  zapisa zanj ne veljajo.

## 12. Besednjak sodb

Vsak sodnik o enem odgovoru odda eno od treh sodb:

| Sodba | Pomen | Statusi (`docs/preverjanje.md`) in izvorni izidi |
| --- | --- | --- |
| **pravilno** | Odgovor je potrjen. | `dokazano`, `izracunano`; tudi `numericno`, kadar ga učenec vidi kot potrditev (skener »numeric«); Vadnica `correct`; klepet verdict brez `wrong`/`partial`; SymPy `ok: true`; jedro `enako`. |
| **napačno** | Odgovor je zavrnjen. | `napaka`; Vadnica `wrong`, `rounding`; klepet `wrong` ali `partial` (nepopolno); SymPy `ok: false`; jedro `manjka`, `odvec`, `oboje`. |
| **brez sodbe** | Podatkov ni dovolj ali izvedba odgovora ne zna zanesljivo presoditi. | `nepreverjeno`, `delno`, `v_teku`; Vadnica `format`, `unit` (ni poskus); skener `partial`, `unverified`; SymPy `ok: null`; klepet brez verdikta. |

»Pravilno« je tu širše od potrjenega v `docs/preverjanje.md` (`jePotrjeno`: le `dokazano` in `izracunano`): zajame
tudi `numericno` in vsako izvorno potrditev, ki jo učenec vidi kot »prav«. Lažna potrditev v tem nizu zato ni nujno
lažno »Preverjeno« v smislu `docs/preverjanje.md`.

Pravila: sodba ni nikoli močnejša od dokaza (»brez sodbe« je vedno dovoljena namesto lažne sodbe). **Lažna potrditev**:
»pravilno« pri napačnem odgovoru (glavna metrika, mora biti 0). **Lažna zavrnitev**: »napačno« pri pravilnem.
»Brez sodbe« je pričakovana, ko naloga nima dovolj podatkov (manjka kot, polmer, čas, neodvisnost dogodkov; SEM-126 …
SEM-131); sodba tam je »sodba brez podlage«.

## 13. Izvedbe in vstopne točke

| Izvedba (stolpec) | Vstopna točka, ki jo kliče preizkus |
| --- | --- |
| kalkulator | `public/graph/scisolve.js` `analyze(vhod, { vars, comma: true })` (uporablja `scicore.js`, `math.js`; z `i` sam v ℂ prek `toolscore.js evalComplex`); pri prenosu še njegov `plot` v grafu |
| kalkulator-c | `public/graph/toolscore.js` `evalComplex(vhod)` (samo domena ℂ) |
| graf | `public/graph/model.js` `buildModel` z vrstico `q = vhod` in vrsticami grafa (npr. `E = 2`), torej `math.js` parse/compile; prenos: `public/graph/v-graf.js` `graphPlan` → `buildModel`, vrednost pri x |
| skener | `public/scan/resi.js` `solve(vhod, { complex: true })` (zaslon Skeniraj za dijaka SŠ, kot `public/scan/scan.js` `solveNow`; najprej `solvecore.js solve`, ki ga kličeta tudi inštruktor in kalkulator) |
| skener-sodba | `public/scan/verify.js` `verifyAi(vhod, { kind: "arith", value } ali { kind: "equation", solutions })` |
| sympy | `server/cas.js` `casCheck("value", [izraz, odgovor])` (pri domeni ℂ še `"C"`) oziroma `casCheck("solve", [enačba, "x", rešitve])` → `server/cas/worker.py`; zagon kot v testih (`casAvailable`, `casStop`) |
| vadnica | `server/practice/check.js` `checkAnswer(answer, vnos, { convert: true, text, find, math })` kot `server/napredek/progress.js` (~1084); naloga iz `generateTask` (`server/practice/index.js`) ali odgovor `{ type: "number", value }` |
| vadnica-telefon | isti `checkAnswer` brez `math` (tako ga kliče `mobile/src/lib/offline.ts`) |
| preveri-se | `public/preveri-se.js` `parseAnswerLine(vrstica)` + `checkNumber(c, vnos)` |
| klepet | Kot `server/app.js` (~1583–1612) v dveh sporočilih: učenec pošlje nalogo, inštruktor »Kaj dobiš?«, učenec »Dobil sem …« (»… Je prav?« v poznejšem sporočilu po `isClaim` ni trditev, zato je produkcija ne sodi). `claimAsked` = `!pre && isClaim(…)` (`!isFirst`), `earlier`, `firstPre`/`taskMsg` (`presolve` + `taskCloser`) kot v produkciji; najprej `server/sodba-koraka.js` `stepVerdict`, šele ko ne sodi, `sodbaKlepeta({ isFirst: false, claimAsked: true, … })`; od 22. 12. 2026 je zadnje orodje v njej jedro za besedilne naloge (`server/preverjanje/jedro-klepet.js`, `EVKLID_JEDRO_BESEDILO=0` izklopi) |
| klepet-prvo | `server/preverjanje/sodba-klepeta.js` `sodbaKlepeta({ text: naloga + »Dobil sem …. Je prav?«, isFirst: true, claimAsked: false, … })`: naloga in odgovor v prvem sporočilu (AUDIT-119; v produkciji je `claimAsked` ob prvem sporočilu vedno `false`) |
| jedro | `server/preverjanje/jedro/vrednosti.js` `primerjajVrednost(izraz, odgovor)`; `server/preverjanje/jedro-vr.js` `sodbaJedra(enačba, odgovor, "x")` (v produkciji za stikalom `EVKLID_JEDRO_VR`, od 22. 12. 2026 privzeto vklopljeno, `0` izklopi; preizkus ga kliče neposredno) |

Brez povezave: splet (`public/offline.js`) uvozi isti `check.js` in `math.js` kot strežnik (stolpec vadnica); telefon
(`mobile/src/lib/offline.ts`) uvozi isti `check.js`, a brez `math` (stolpec vadnica-telefon; razlika vpliva le na
odgovore, zapisane kot izraz, npr. »5√7«). Lastne matematike nobena od obeh poti nima. Preveri se na telefonu
(`mobile/src/app/topic/[id].tsx`) uporablja isti `public/preveri-se.js`.

## 14. Nabor in znane napake

Primer v `primeri.json`: `id`, `podrocje`, `vrsta` (`racun`, `enacba`, `prenos`, `sodba`), `vhod`, `domena`
(`R`, `C`, `naloga`), `pricakovano` (točna oblika ali `nedefinirano`), `tocno` (točna vrednost izraza, kadar
pričakovani odgovor zaokroži), `enakovredni`, pri enačbah `resitve` ali `druzine` in `izkljuceno`,
`pricakovana_sodba` (`[{ odgovor, sodba }]`, velja za vse sodnike, ki nalogo znajo prebrati), `naloga` (besedilo za
klepet), `vadnica`, `preveri_se`, `ni_za` (izvedbe, za katere primer ne velja), `odprto` (odprta odločitev),
`vir`, `prioriteta` (P0 … P3).

Primerjava: računske izvedbe vrnejo število, »nedefinirano« ali množico rešitev; pričakovana vrednost se izračuna
neodvisno (točni ulomki BigInt, kjer gre, sicer plavajoča vejica z relativno toleranco 10⁻¹²). Izid na primer in
izvedbo: `da`, `ne`, `vzdrzan` (izvedba ne odgovori ali odda »brez sodbe«), `izjema` (adapter ali izvedba vrže
izjemo; v povzetku posebej, ni vzdržana sodba, test jo zavrne), `na` (ne velja). Neskladje: dve izvedbi
dasta različen določen rezultat ali različno določeno sodbo o istem odgovoru.

`test/fixtures/semantika/znane-napake.json` našteje vse pare primer × izvedba z izidom `ne` na main (z razlogom in
verjetnim vzrokom). Test jih teče kot `todo`; pade, ko se pojavi nova napaka, ko znana začne veljati ali ko se znana
le še vzdrži (`ne` → `vzdrzan`; takrat jo odstrani s seznama). Brez SymPy test izvedbe sympy, klepet in
klepet-prvo izpusti.

## 15. Izhodišče (17. 12. 2026, main 236e2c89 + ta preizkus)

132 primerov, 39 z neskladjem med izvedbami, 59 primerov z vsaj eno napako, 113 parov primer × izvedba z izidom `ne`
(P0: 24, P1: 38, P2: 49, P3: 2), 0 izjem. Lažne potrditve po odgovorih: Vadnica 7, Preveri se 7, SymPy 5, skener 4,
klepet (dve sporočili) 2 (SEM-105 »x = 0«, SEM-132 »x = 1«: pol, ki ga potrdi `stepVerdict`), klepet-prvo 0,
jedro 0; lažne zavrnitve: SymPy 22, Vadnica 11, Preveri se 11, skener 11. Celotno poročilo:
`evklid/matematika-17-12/semantika-izhodisce.md` in `.json` v projektnih datotekah.

## 16. Odprte odločitve za j

1. 0⁰: 1 ali nedefinirano (§ 3).
2. Znanstveni zapis proti spremenljivki E, kadar je E definirana (§ 11).
3. ~~Zaokroženi podatki~~: odločeno 20. 12. 2026, združljiv odgovor je »pravilno« (§ 10).
4. Vadnica in zapis »7/20« pri številski nalogi: sprejeti kot pravilno ali ohraniti »izračunaj do konca« (§ 7).
