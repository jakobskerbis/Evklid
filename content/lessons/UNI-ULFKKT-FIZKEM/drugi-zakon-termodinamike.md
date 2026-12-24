---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Poskusi rešiti tole izpitno vprašanje:

> Farmacevtski obrat zavrže $20\,\mathrm{kW}$ toplote v obliki vroče vode s $90\,^\circ\mathrm{C}$. Hladilna voda ima $15\,^\circ\mathrm{C}$. Ponudnik A obljublja napravo, ki iz vsake $1{,}00\,\mathrm{kWh}$ odpadne toplote naredi $0{,}30\,\mathrm{kWh}$ elektrike. Ponudnik B obljublja le $0{,}12\,\mathrm{kWh}$, naprava pa stane $9720$ €. S kom podpišeš pogodbo?

Prvi zakon ti ne pomaga: pri obeh ponudbah se energija ohrani, preostanek pač odteče s hladilno vodo. Manjka merilo, ki pove, koliko dela je iz toplote **sploh mogoče** dobiti. To merilo je entropija. Z njo ločimo dobro ponudbo od nemogoče, ocenimo izgube v elektrarni in razložimo, zakaj voda zmrzne in zakaj se beljakovina pri segrevanju razvije. Na vprašanje odgovorimo v Primeru 3.

## Razlaga

### Dve funkciji stanja, dve različni pravili

**1. Stari poskus, novo vprašanje.** Poskus poznaš iz lekcije o prvem zakonu. En mol argona se pri $298\,\mathrm{K}$ v veliki vodni kopeli izotermno razširi z $10{,}0$ na $1{,}00\,\mathrm{bar}$; pri poti v dveh korakih se vmes ustavi pri $4{,}00\,\mathrm{bar}$. Delo in toplota sta odvisna od poti (po dogovoru IUPAC sta pozitivna, kadar ju sistem prejme). Zdaj toploto delimo s temperaturo in dodamo še kopel:

| Pot | $Q$ plina | $\Delta S$ kopeli | $\Delta S$ plina |
|---|---|---|---|
| en korak | $2{,}23\,\mathrm{kJ}$ | $-7{,}5\,\mathrm{J/K}$ | $19{,}1\,\mathrm{J/K}$ |
| dva koraka | $3{,}34\,\mathrm{kJ}$ | $-11{,}2\,\mathrm{J/K}$ | $19{,}1\,\mathrm{J/K}$ |
| reverzibilno | $5{,}70\,\mathrm{kJ}$ | $-19{,}1\,\mathrm{J/K}$ | $19{,}1\,\mathrm{J/K}$ |

Zadnji stolpec je povsod enak, ker ga vedno računamo po reverzibilni poti med istima stanjema: $5705\,\mathrm{J}/298\,\mathrm{K} = 19{,}1\,\mathrm{J/K}$. Toplota ni funkcija stanja, **reverzibilna toplota, deljena s temperaturo, pa je**.

**2. Definicija entropije.** **Entropija** $S$ je funkcija stanja, katere sprememba je

$$\Delta S = \int_1^2 \frac{\delta Q_\mathrm{rev}}{T}$$

Tu je $\delta Q_\mathrm{rev}$ majhen obrok toplote, ki ga sistem prejme pri temperaturi $T$. Integriramo po katerikoli **reverzibilni** poti od stanja 1 do stanja 2. Enota je $\mathrm{J/K}$.

**Dokaz za idealni plin.** Prvi zakon za reverzibilno spremembo da $\delta Q_\mathrm{rev} = nC_V\,\mathrm{d}T + \frac{nRT}{V}\,\mathrm{d}V$. Ta izraz je odvisen od poti, saj je pri $\mathrm{d}V$ tudi $T$. Ko delimo s $T$, se spremenljivki ločita:

$$\Delta S = nC_V\ln\frac{T_2}{T_1} + nR\ln\frac{V_2}{V_1}$$

Rezultat vsebuje le začetne in končne vrednosti, torej je $S$ funkcija stanja ($C_V$ smo vzeli za stalno). $\blacksquare$

**3. Kje se entropija loči od energije.** V tabeli seštej zadnja stolpca. Pri reverzibilni poti dobiš $0$, pri dveh korakih $+7{,}9\,\mathrm{J/K}$, pri enem $+11{,}7\,\mathrm{J/K}$. Skupna energija plina in okolice (kopel in bat) se ne spremeni nikoli, **skupna entropija pa se lahko poveča**.

| | Notranja energija $U$ | Entropija $S$ |
|---|---|---|
| funkcija stanja | da | da |
| prenos s toploto | $Q$ | $Q/T$ pri temperaturi $T$ |
| prenos z delom | $W$ | nič |
| v izoliranem sistemu | se ohrani | se ohrani ali naraste |

**Drugi zakon termodinamike.** Zakona ne dokazujemo, povzema izkušnjo iz poskusov. Za vsako spremembo zaprtega sistema, ki prejema toploto pri temperaturi okolice $T_\mathrm{ok}$, velja **Clausiusova neenačba**

$$\mathrm{d}S \ge \frac{\delta Q}{T_\mathrm{ok}}$$

Enačaj velja za reverzibilne, neenačaj za ireverzibilne spremembe. V izoliranem sistemu je $\delta Q = 0$, zato je $\Delta S \ge 0$. Sistem in njegova okolica skupaj sta izoliran sistem:

$$\Delta S_\mathrm{skup} = \Delta S + \Delta S_\mathrm{ok} \ge 0$$

$$\Delta S_\mathrm{ok} = -\frac{Q}{T_\mathrm{ok}}$$

Izraz za okolico velja, če je ta dovolj velika, da se ji temperatura ne spremeni. Spontane so torej spremembe, pri katerih **skupna** entropija naraste.

**4. Zakaj toplota teče na hladno.** Toplota $q > 0$ naj prehaja s telesa pri $T_\mathrm{H}$ na telo pri $T_\mathrm{C}$. Prvo izgubi $q/T_\mathrm{H}$ entropije, drugo dobi $q/T_\mathrm{C}$. Vsota $q\,(1/T_\mathrm{C} - 1/T_\mathrm{H})$ je pozitivna natanko tedaj, ko je $T_\mathrm{C} < T_\mathrm{H}$. To je **Clausiusova oblika** drugega zakona: toplota sama od sebe ne prehaja s hladnejšega na toplejše telo.

:::premisli
Plin se v izolirani posodi razširi v vakuum. Toplote ni, torej je $Q/T = 0$. Ali je zato $\Delta S = 0$?
---
Ne. Sprememba je ireverzibilna, zato $Q/T$ ni sprememba entropije. Poiščemo reverzibilno pot med istima stanjema: izotermno razširjanje s $\Delta S = nR\ln(V_2/V_1) > 0$. Okolica se ne spremeni, skupna entropija naraste in plin se sam od sebe ne vrne.
:::

**5. Kaj entropija šteje.** Boltzmannova enačba $S = k_\mathrm{B}\ln\Omega$ poveže entropijo s številom mikrostanj $\Omega$, torej razporeditev delcev, ki dajo isto makroskopsko stanje. Če se prostornina podvoji, ima vsaka od $N_\mathrm{A}$ molekul dvakrat več mest: $\Omega$ naraste za faktor $2^{N_\mathrm{A}}$. Zato je na mol

$$\Delta S = k_\mathrm{B}N_\mathrm{A}\ln 2 = R\ln 2 \approx 5{,}76\,\mathrm{J/K}$$

enako kot po definiciji s toploto.

**6. Kako računamo.** Izberi reverzibilno pot, tudi če je resnična sprememba ireverzibilna:

| Sprememba | $\Delta S$ sistema |
|---|---|
| segrevanje, $p$ stalen | $nC_p\ln\frac{T_2}{T_1}$ |
| fazni prehod pri ravnotežni $T$ | $\frac{\Delta H}{T}$ |
| idealni plin, $T$ in $p$ | $nC_p\ln\frac{T_2}{T_1} - nR\ln\frac{p_2}{p_1}$ |
| reverzibilna adiabata | $0$ |

Po **tretjem zakonu** je entropija popolnega kristala pri $0\,\mathrm{K}$ enaka nič. Zato v tabelah najdemo absolutne vrednosti $S^\circ$ in iz njih izračunamo reakcijsko entropijo kot vsoto produktov minus vsoto reaktantov, vsako s svojim stehiometrijskim koeficientom.

**Mešanje in ločevanje.** Ko se idealni plini pri istih $T$ in $p$ pomešajo, se vsak razširi v celotno prostornino. Vsota prispevkov $nR\ln(V_2/V_1)$ da

$$\Delta S_\mathrm{meš} = -nR\sum_i x_i\ln x_i$$

Tu je $x_i$ množinski delež $i$-te sestavine. Deleži so manjši od $1$, zato je vsota vedno pozitivna in mešanje steče samo. Za zrak ($21\,\%$ kisika, preostanek obravnavamo kot dušik) dobimo $4{,}27\,\mathrm{J/K}$ na mol. Ločevanje pri $298\,\mathrm{K}$ mora to entropijo prenesti v okolico, kar stane vsaj $298 \cdot 4{,}27\,\mathrm{J} \approx 1{,}27\,\mathrm{kJ}$ dela na mol zraka. Manj ne bo porabila nobena naprava za kisik, naj bo še tako izpopolnjena.

**Vrstni red dela pri nalogah.** Pri vprašanju »ali se to zgodi samo od sebe« ravnaj takole:

1. Zapiši začetno in končno stanje sistema ter temperaturo okolice.
2. Med stanjema sestavi reverzibilno pot iz korakov v zgornji tabeli in seštej $\Delta S$.
3. Iz prvega zakona določi **dejansko** toploto $Q$; pri stalnem tlaku je to $\Delta H$.
4. Izračunaj $\Delta S_\mathrm{ok} = -Q/T_\mathrm{ok}$ in seštej. Pozitivna vsota pomeni spontano spremembo, nič ravnotežje, negativna pa, da spontano teče obratna sprememba.

### Toplotni stroj: koliko dela smemo pričakovati

**7. Bilanca stroja.** **Toplotni stroj** krožno ponavlja isto spremembo: prejme toploto $Q_\mathrm{H} > 0$ iz vročega rezervoarja, odda $Q_\mathrm{C} < 0$ hladnemu in opravi delo ($W < 0$). Po enem krogu je $\Delta U = 0$, zato je $-W = Q_\mathrm{H} + Q_\mathrm{C}$. **Izkoristek** je oddano delo, deljeno s prejeto toploto iz vročega rezervoarja, torej s tisto, ki jo plačamo:

$$\eta = \frac{-W}{Q_\mathrm{H}} = 1 + \frac{Q_\mathrm{C}}{Q_\mathrm{H}}$$

**Izrek (Carnot).** Vsak stroj, ki deluje med rezervoarjema s temperaturama $T_\mathrm{H} > T_\mathrm{C}$, ima

$$\eta \le 1 - \frac{T_\mathrm{C}}{T_\mathrm{H}}$$

Enakost velja za vse reverzibilne stroje, ne glede na delovno snov.

**Dokaz.** Po celem krogu je $\Delta S$ stroja nič, ker je $S$ funkcija stanja. Spremenita se le rezervoarja: $\Delta S_\mathrm{skup} = -\frac{Q_\mathrm{H}}{T_\mathrm{H}} - \frac{Q_\mathrm{C}}{T_\mathrm{C}} \ge 0$. Od tod je $\frac{Q_\mathrm{C}}{Q_\mathrm{H}} \le -\frac{T_\mathrm{C}}{T_\mathrm{H}}$. Vstavimo v izraz za $\eta$ in dobimo izrek. $\blacksquare$

Če hladnega rezervoarja ne bi bilo, bi bila skupna sprememba $-Q_\mathrm{H}/T_\mathrm{H} < 0$. Stroj, ki bi toploto enega samega rezervoarja krožno pretvarjal v delo, je zato nemogoč (**Kelvinova oblika** drugega zakona).

**8. Carnotov krog.** Zgornjo mejo doseže krog iz štirih reverzibilnih korakov: izotermno razširjanje pri $T_\mathrm{H}$ (A → B), adiabatno razširjanje (B → C), izotermno stiskanje pri $T_\mathrm{C}$ (C → D) in adiabatno stiskanje (D → A).

:::risba graf
opis: Carnotov krog v diagramu p(V) za en mol enoatomnega idealnega plina med 600 K in 300 K. Točka A je pri 10 L in 4,99 bar, B pri 20 L in 2,49 bar, C pri 56,6 L in 0,44 bar, D pri 28,3 L in 0,88 bar. Od A do B in od C do D potekata izotermi, od B do C in od D do A strmejši adiabati. Krog teče v smeri urinega kazalca.
x: 0 .. 64 | 8 | V [L]
y: 0 .. 6 | 1 | p [bar]
f: 49,884/x | rdeča debelo | 10 .. 20
f: 367,55/x^1,66667 | siva debelo | 20 .. 56,569
f: 24,942/x | modra debelo | 28,284 .. 56,569
f: 231,54/x^1,66667 | siva debelo | 10 .. 28,284
točka: 10; 4,988 | A | nad
točka: 20; 2,494 | B | desno
točka: 56,569; 0,441 | C | nad
točka: 28,284; 0,882 | D | pod
napis: 17; 4 | izoterma 600 K | desno
napis: 35; 1,5 | adiabata | desno
podnapis: Carnotov krog med 600 K in 300 K; ploščina kroga je oddano delo
:::

V koraku A → B plin prejme vso toploto $Q_\mathrm{H}$, od C do D odda $Q_\mathrm{C}$. Adiabati toplote ne izmenjata; njuna naloga je, da plin spravita na temperaturo naslednjega rezervoarja. Tako toplota nikjer ne prehaja prek končne razlike temperatur in entropija nikjer ne nastaja.

Pri teh temperaturah je $\eta = 1 - 300/600 = 0{,}50$. Od $3{,}46\,\mathrm{kJ}$ prejete toplote krog odda $1{,}73\,\mathrm{kJ}$ dela.

**9. Cena entropije.** Primerjaj resnični stroj z najboljšim možnim pri isti $Q_\mathrm{H}$. Iz prvega zakona je $Q_\mathrm{C} = -W - Q_\mathrm{H}$. To vstavimo v $\Delta S_\mathrm{skup}$ iz dokaza, pomnožimo s $T_\mathrm{C}$ in uredimo:

$$W_\mathrm{izg} = T_\mathrm{C}\,\Delta S_\mathrm{skup}$$

Tu je $W_\mathrm{izg}$ **izgubljeno delo**, razlika med največjim možnim in dejansko oddanim delom. Vsak ustvarjeni $\mathrm{J/K}$ stane $T_\mathrm{C}$ joulov dela. Optimizacija procesa zato pomeni iskanje mest, kjer entropija nastaja: trenje, dušenje v ventilih, mešanje in prenos toplote pri veliki razliki temperatur. Povsem brez izgub pa bi stroj tekel neskončno počasi, zato inženir vedno tehta med energijo in ceno naprave.

V skici teče Carnotov krog iz točke 8. Najprej napovej, kaj se zgodi pri izkoristku $70\,\%$, nato premakni prvi drsnik in primerjaj oba toka. Potem z drugim drsnikom poišči hladno temperaturo, pri kateri tak stroj spet postane mogoč.

:::skica entropijski-tok/bilanca
opis: Interaktivna skica. Isti stroj je narisan dvakrat, kot tok energije in kot tok entropije. Iz rezervoarja s 600 K prejme 3,46 kJ toplote in z njo 5,76 J/K entropije. Pri izkoristku 50 % odda 1,73 kJ dela in 1,73 kJ toplote rezervoarju s 300 K, vanj odteče vseh 5,76 J/K. Učenec spreminja izkoristek in hladno temperaturo: pri manjšem izkoristku entropija nastaja, pri 70 % pa bi odteklo le 3,46 J/K, zato tak stroj ni mogoč.
:::

:::premisli
Elektrarna lahko temperaturo pare zviša za $20\,\mathrm{K}$ ali temperaturo hladilne vode zniža za $20\,\mathrm{K}$. Kaj bolj poveča Carnotovo mejo?
---
Znižanje $T_\mathrm{C}$. Odloča razmerje $T_\mathrm{C}/T_\mathrm{H}$, isti $20\,\mathrm{K}$ pa je večji delež manjšega števila. Pri $300$ in $800\,\mathrm{K}$ je meja $62{,}5\,\%$; prvi ukrep da $63{,}4\,\%$, drugi $65{,}0\,\%$. V praksi hladno temperaturo določa okolje, zato inženirji večinoma zvišujejo $T_\mathrm{H}$.
:::

**10. Obrnjen krog.** Hladilnik za vzorce z delom $W > 0$ prečrpava toploto $Q_\mathrm{C} > 0$ iz hladne komore. Po istem dokazu njegovo **hladilno število** $\varepsilon = Q_\mathrm{C}/W$ ne preseže $\frac{T_\mathrm{C}}{T_\mathrm{H} - T_\mathrm{C}}$. Med $253\,\mathrm{K}$ in $293\,\mathrm{K}$ je to $253/40 \approx 6{,}3$; ker primerjamo prečrpano toploto in delo, vrednost nad $1$ ni v nasprotju s prvim zakonom.

## Rešeni primeri

### Primer 1: hladilni vložek za vzorce krvi

V transportni škatli za vzorce se pri $273{,}15\,\mathrm{K}$ stali $500\,\mathrm{g}$ ledu. Toplota prihaja iz prostora s $293{,}15\,\mathrm{K}$. Talilna toplota ledu je $334\,\mathrm{J/g}$. Za koliko se spremenijo entropija ledu, prostora in obeh skupaj?

**Podatki:** $m = 500\,\mathrm{g}$, $q_\mathrm{t} = 334\,\mathrm{J/g}$, $T = 273{,}15\,\mathrm{K}$, $T_\mathrm{ok} = 293{,}15\,\mathrm{K}$
**Iščemo:** $\Delta S$, $\Delta S_\mathrm{ok}$, $\Delta S_\mathrm{skup}$

:::formula
$\Delta S = \dfrac{Q}{T}$, $\quad\Delta S_\mathrm{ok} = -\dfrac{Q}{T_\mathrm{ok}}$, $\quad Q = m\,q_\mathrm{t}$
:::

**Rešitev:**

1. Prejeta toplota: $Q = 500 \cdot 334\,\mathrm{J} = 167\,000\,\mathrm{J}$.
2. Led se tali pri ravnotežni temperaturi, zato je

   $$\Delta S = \frac{167\,000}{273{,}15}\,\mathrm{J/K} \approx 611{,}4\,\mathrm{J/K}$$

3. Prostor isto toploto odda pri višji temperaturi:

   $$\Delta S_\mathrm{ok} = -\frac{167\,000}{293{,}15}\,\mathrm{J/K} \approx -569{,}7\,\mathrm{J/K}$$

4. Skupaj:

   $$611{,}4\,\mathrm{J/K} - 569{,}7\,\mathrm{J/K} = 41{,}7\,\mathrm{J/K}$$

5. Odgovor: entropija ledu naraste za $611\,\mathrm{J/K}$, prostora pade za $570\,\mathrm{J/K}$, skupna naraste za $42\,\mathrm{J/K}$. Taljenje v toplem prostoru je spontano.

### Primer 2: boljša zlitina za turbino

Parna turbina prejme $1000\,\mathrm{MJ}$ toplote pri $823\,\mathrm{K}$ in odda $400\,\mathrm{MJ}$ dela; hladi se pri $303\,\mathrm{K}$. Temperaturo omejuje lezenje jekla (počasno raztezanje obremenjene kovine pri visoki temperaturi). Koliko dela se izgublja? Koliko bi pridobili z zlitino, ki zdrži $873\,\mathrm{K}$, če turbina doseže enak delež Carnotove meje?

**Podatki:** $Q_\mathrm{H} = 1000\,\mathrm{MJ}$, $W = -400\,\mathrm{MJ}$, $T_\mathrm{H} = 823\,\mathrm{K}$, $T_\mathrm{H}' = 873\,\mathrm{K}$, $T_\mathrm{C} = 303\,\mathrm{K}$
**Iščemo:** $W_\mathrm{izg}$, $\Delta S_\mathrm{skup}$ in dodatno delo z novo zlitino

:::formula
$\eta_\mathrm{max} = 1 - \dfrac{T_\mathrm{C}}{T_\mathrm{H}}$, $\quad W_\mathrm{izg} = T_\mathrm{C}\,\Delta S_\mathrm{skup}$
:::

**Rešitev:**

1. Meja: $\eta_\mathrm{max} = 1 - \frac{303}{823} \approx 0{,}632$, torej največ $632\,\mathrm{MJ}$ dela.
2. Izgubljeno delo:

   $$W_\mathrm{izg} = 632\,\mathrm{MJ} - 400\,\mathrm{MJ} = 232\,\mathrm{MJ}$$

3. Preskus z entropijo. Oddana toplota je $Q_\mathrm{C} = -600\,\mathrm{MJ}$, zato je

   $$\Delta S_\mathrm{skup} = -\frac{1000}{823}\,\mathrm{MJ/K} + \frac{600}{303}\,\mathrm{MJ/K} \approx 0{,}765\,\mathrm{MJ/K}$$

   Zmnožek $303 \cdot 0{,}765\,\mathrm{MJ} \approx 232\,\mathrm{MJ}$ se ujema.
4. Nova meja je $1 - \frac{303}{873} \approx 0{,}653$. Delež meje ostane $\frac{400}{632} \approx 0{,}633$, zato turbina odda

   $$0{,}653 \cdot 0{,}633 \cdot 1000\,\mathrm{MJ} \approx 413\,\mathrm{MJ}$$

5. Odgovor: izgublja se $232\,\mathrm{MJ}$ dela; nova zlitina prinese okoli $13\,\mathrm{MJ}$ več na vsakih $1000\,\mathrm{MJ}$ toplote, torej dobre $3\,\%$ več elektrike iz istega goriva.

### Primer 3: katero ponudbo podpisati (izpitna raven)

Vrnimo se k uvodnemu vprašanju. Naprava bi delala $6000\,\mathrm{h}$ na leto, elektrika stane $0{,}15$ €/kWh. Privzemi, da toplota ves čas prihaja pri $90\,^\circ\mathrm{C}$. Preveri obe ponudbi z drugim zakonom in za izvedljivo izračunaj dobo vračila ter izgubljeno delo na kilovatno uro toplote.

**Podatki:** toplotni tok $20\,\mathrm{kW}$, $T_\mathrm{H} = 363{,}15\,\mathrm{K}$, $T_\mathrm{C} = 288{,}15\,\mathrm{K}$, $\eta_A = 0{,}30$, $\eta_B = 0{,}12$, cena naprave B $9720$ €, $6000\,\mathrm{h}$ na leto, $0{,}15$ €/kWh
**Iščemo:** izvedljivost obeh ponudb, dobo vračila in $W_\mathrm{izg}$

:::formula
$\Delta S_\mathrm{skup} = -\dfrac{Q_\mathrm{H}}{T_\mathrm{H}} - \dfrac{Q_\mathrm{C}}{T_\mathrm{C}} \ge 0$, $\quad Q_\mathrm{C} = -(1 - \eta)\,Q_\mathrm{H}$
:::

**Rešitev:**

1. Carnotova meja: $\eta_\mathrm{max} = 1 - \frac{288{,}15}{363{,}15} \approx 0{,}207$. Ponudba A jo presega.
2. Potrditev za A. Pri $Q_\mathrm{H} = 3600\,\mathrm{kJ}$ je $Q_\mathrm{C} = -2520\,\mathrm{kJ}$, zato je

   $$\Delta S_\mathrm{skup} = -\frac{3600}{363{,}15}\,\mathrm{kJ/K} + \frac{2520}{288{,}15}\,\mathrm{kJ/K} \approx -1{,}17\,\mathrm{kJ/K}$$

   Negativna skupna entropija pomeni, da naprava ne more delovati.
3. Za B je $Q_\mathrm{C} = -3168\,\mathrm{kJ}$ in

   $$\Delta S_\mathrm{skup} = -\frac{3600}{363{,}15}\,\mathrm{kJ/K} + \frac{3168}{288{,}15}\,\mathrm{kJ/K} \approx 1{,}08\,\mathrm{kJ/K}$$

   Drugi zakon jo dovoljuje.
4. Izgubljeno delo:

   $$W_\mathrm{izg} = 288{,}15 \cdot 1{,}081\,\mathrm{kJ} \approx 311\,\mathrm{kJ}$$

   To je približno $0{,}087\,\mathrm{kWh}$ na kilovatno uro toplote.
5. Letni prihodek B: $20 \cdot 6000 \cdot 0{,}12 = 14\,400$ kWh, vredno $14\,400 \cdot 0{,}15 = 2160$ €.
6. Doba vračila: $\frac{9720}{2160} = 4{,}5$ leta.
7. Odgovor: ponudba A krši drugi zakon in je ne podpišemo ne glede na ceno. B je izvedljiva, dosega $58\,\%$ Carnotove meje in se povrne v $4{,}5$ leta (brez vzdrževanja in obresti).

Preden podpišeš, preveri še tretjo možnost. Če obrat hkrati kupuje toploto za ogrevanje po $0{,}08$ €/kWh, je kilovatna ura vroče vode kot toplota vredna $0{,}08$ €, kot elektrika iz naprave B pa le $0{,}12 \cdot 0{,}15 = 0{,}018$ €. Toploto z nizko temperaturo je najbolje porabiti kot toploto.

### Primer 4: zdaj ti – ali se lizocim pri 25 °C razvije?

Lizocim je encim iz jajčnega beljaka. Pri $348\,\mathrm{K}$ sta zvita in razvita oblika v ravnotežju, entalpija razvitja je tam $509\,\mathrm{kJ/mol}$. Razvita oblika ima za $6{,}3\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$ večjo toplotno kapaciteto. Izračunaj skupno spremembo entropije za razvitje pri $298\,\mathrm{K}$.

**Podatki:** $T_\mathrm{m} = 348\,\mathrm{K}$, $\Delta H(T_\mathrm{m}) = 509\,\mathrm{kJ/mol}$, $\Delta C_p = 6{,}3\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$ (stalna), $T = 298\,\mathrm{K}$
**Iščemo:** $\Delta S_\mathrm{skup}$ na mol pri $298\,\mathrm{K}$

:::formula
$\Delta S(T) = \dfrac{\Delta H(T_\mathrm{m})}{T_\mathrm{m}} + \Delta C_p\ln\dfrac{T}{T_\mathrm{m}}$

$\Delta H(T) = \Delta H(T_\mathrm{m}) + \Delta C_p(T - T_\mathrm{m})$
:::

**Rešitev:**

1. Pri $T_\mathrm{m}$ je prehod reverzibilen, zato je

   $$\Delta S(T_\mathrm{m}) = \frac{509}{348} \approx 1{,}463\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$$

2. Popravek na $298\,\mathrm{K}$: $6{,}3 \cdot \ln\frac{298}{348} \approx -0{,}977$, torej

   $$\Delta S = 1{,}463 - 0{,}977 = 0{,}486\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$$

3. Entalpija:

   $$\Delta H = 509 + 6{,}3 \cdot (298 - 348) = 194\,\mathrm{kJ/mol}$$

4. Dodaj še okolico in presodi.

:::premisli
Kolikšni sta $\Delta S_\mathrm{ok}$ in $\Delta S_\mathrm{skup}$? Ali se lizocim razvije sam od sebe?
---
Za okolico dobimo

$$\Delta S_\mathrm{ok} = -\frac{194}{298} \approx -0{,}651\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$$

skupaj pa

$$0{,}486 - 0{,}651 = -0{,}165\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$$

Vsota je negativna, zato razvitje pri $25\,^\circ\mathrm{C}$ ni spontano, čeprav entropija same beljakovine z vodo naraste.
:::

## Pogoste napake

- **»Entropija ne more pasti.«** To velja za izoliran sistem. Voda v zamrzovalniku izgublja entropijo, ker jo hkrati oddaja okolici. Vedno preveri vsoto sistema in okolice.
- **$\Delta S = Q/T$ z dejansko toploto.** Pri ireverzibilni spremembi dejanska $Q/T_\mathrm{ok}$ pove, kaj se zgodi z okolico, za sistem pa je premajhna. Za sistem poišči nadomestno reverzibilno pot.
- **Stopinje Celzija v Carnotovi formuli.** Izraz $1 - 15/90 = 0{,}83$ je napačen, ker razmerje temperatur nima smisla na lestvici s poljubno ničlo. Pretvori v kelvine: $0{,}207$.
- **Izkoristek pod $100\,\%$ pripišemo le trenju.** Tudi povsem reverzibilen stroj mora oddati toploto, sicer ne odda entropije, ki jo je prejel. Trenje mejo samo še dodatno oddalji.
- **Adiabatno pomeni $\Delta S = 0$.** To drži le za reverzibilno adiabato. Pri sunkovitem adiabatnem razširjanju entropija plina naraste.

## Povzetek

- **Entropija** je funkcija stanja; računamo jo po reverzibilni poti.

$$\Delta S = \int \frac{\delta Q_\mathrm{rev}}{T}$$

- **Drugi zakon:** entropija izoliranega sistema se ne zmanjša. Pri spontani spremembi skupna entropija naraste, pri reverzibilni ostane enaka.

$$\Delta S_\mathrm{skup} = \Delta S - \frac{Q}{T_\mathrm{ok}} \ge 0$$

- **Idealni plin:** $\Delta S = nC_V\ln\frac{T_2}{T_1} + nR\ln\frac{V_2}{V_1}$.
- **Fazni prehod** pri ravnotežni temperaturi: $\Delta S = \Delta H/T$.
- **Carnotova meja** velja za vsak stroj med dvema rezervoarjema; temperaturi sta v kelvinih.

$$\eta \le 1 - \frac{T_\mathrm{C}}{T_\mathrm{H}}$$

- **Izgubljeno delo** stroja je $W_\mathrm{izg} = T_\mathrm{C}\,\Delta S_\mathrm{skup}$.

## Za izpit

Znati moraš povedati:

- definicijo entropije in dokaz, da je pri idealnem plinu funkcija stanja;
- drugi zakon v Clausiusovi, Kelvinovi in entropijski obliki;
- Clausiusovo neenačbo in kdaj velja enačaj;
- Carnotov izrek z dokazom ter opis štirih korakov Carnotovega kroga;
- zakaj za ireverzibilno spremembo računamo po nadomestni poti.

### Naloga 1

Pri sušenju cepiva z zamrzovanjem se voda v viali podhladi in zmrzne šele pri $-10\,^\circ\mathrm{C}$. Za $1{,}00\,\mathrm{mol}$ vode izračunaj $\Delta S$, $\Delta S_\mathrm{ok}$ in $\Delta S_\mathrm{skup}$, če je polica pri $263{,}15\,\mathrm{K}$. Podatki: $\Delta H_\mathrm{tal}(273{,}15\,\mathrm{K}) = 6010\,\mathrm{J/mol}$, $C_p(\mathrm{l}) = 75{,}3$ in $C_p(\mathrm{s}) = 37{,}7\,\mathrm{J\,mol^{-1}\,K^{-1}}$.

**Rešitev:**

1. Zmrzovanje podhlajene vode je ireverzibilno. Nadomestna pot: vodo segrejemo na $273{,}15\,\mathrm{K}$, jo tam zamrznemo in led ohladimo.
2. Segrevanje:

   $$75{,}3 \cdot \ln\frac{273{,}15}{263{,}15}\,\mathrm{J/K} \approx 2{,}81\,\mathrm{J/K}$$

3. Zmrzovanje: $-\frac{6010}{273{,}15}\,\mathrm{J/K} \approx -22{,}00\,\mathrm{J/K}$.
4. Ohlajanje ledu:

   $$37{,}7 \cdot \ln\frac{263{,}15}{273{,}15}\,\mathrm{J/K} \approx -1{,}41\,\mathrm{J/K}$$

5. Voda:

   $$\Delta S = 2{,}81 - 22{,}00 - 1{,}41 = -20{,}60\,\mathrm{J/K}$$

6. Entalpija po isti poti:

   $$\Delta H = 75{,}3 \cdot 10 - 6010 - 37{,}7 \cdot 10 = -5634\,\mathrm{J}$$

7. Polica to toploto prejme:

   $$\Delta S_\mathrm{ok} = \frac{5634}{263{,}15}\,\mathrm{J/K} \approx 21{,}41\,\mathrm{J/K}$$

8. Odgovor:

   $$\Delta S_\mathrm{skup} = 21{,}41\,\mathrm{J/K} - 20{,}60\,\mathrm{J/K} = 0{,}81\,\mathrm{J/K} > 0$$

   Zmrzovanje je spontano, čeprav entropija vode pade.

### Naloga 2

Po šaržni reakciji (reaktor napolnimo, izpraznimo in začnemo znova) ostane $1000\,\mathrm{kg}$ vode pri $90\,^\circ\mathrm{C}$; okolica ima $15\,^\circ\mathrm{C}$. Specifična toplota vode je $c = 4180\,\mathrm{J\,kg^{-1}\,K^{-1}}$. Izpelji izraz za največje delo, ki ga da ohlajanje vode na temperaturo okolice, ga izračunaj in pojasni, zakaj Carnotova formula s $T_\mathrm{H} = 363{,}15\,\mathrm{K}$ da preveč.

**Rešitev:**

1. Največ dela dobimo pri $\Delta S_\mathrm{skup} = 0$. Voda se ohladi s $T_1 = 363{,}15\,\mathrm{K}$ na $T_0 = 288{,}15\,\mathrm{K}$, njena entropija se spremeni za $-mc\ln\frac{T_1}{T_0}$.
2. Okolica mora zato prejeti natanko $T_0\,mc\ln\frac{T_1}{T_0}$ toplote. Ostalo je delo:

$$W_\mathrm{max} = mc\left[(T_1 - T_0) - T_0\ln\frac{T_1}{T_0}\right]$$

3. Oddana toplota vode:

   $$1000 \cdot 4180 \cdot 75\,\mathrm{J} = 313{,}5\,\mathrm{MJ}$$

4. Delež za okolico:

   $$288{,}15 \cdot 1000 \cdot 4180 \cdot \ln\frac{363{,}15}{288{,}15}\,\mathrm{J} \approx 278{,}6\,\mathrm{MJ}$$

5. Največje delo je

   $$W_\mathrm{max} = 313{,}5\,\mathrm{MJ} - 278{,}6\,\mathrm{MJ} = 34{,}9\,\mathrm{MJ}$$

   To je približno $9{,}7\,\mathrm{kWh}$.
6. Odgovor: dobimo največ $34{,}9\,\mathrm{MJ}$, torej $11{,}1\,\%$ toplote. Carnotova meja $20{,}7\,\%$ velja le za prvi joule; ko se voda ohlaja, se vroča temperatura niža in vsak naslednji joule je manj vreden.

### Naloga 3

(a) Natančno navedi Carnotov izrek. (b) Z idealnim plinom kot delovno snovjo izpelji izkoristek Carnotovega kroga, ne da bi uporabil entropijo. (c) Utemelji, ali zvijanje beljakovine v urejeno obliko krši drugi zakon.

**Rešitev:**

1. (a) Noben stroj med rezervoarjema $T_\mathrm{H} > T_\mathrm{C}$ nima izkoristka, večjega od $1 - T_\mathrm{C}/T_\mathrm{H}$. Vsi reverzibilni stroji med istima rezervoarjema dosežejo to vrednost, neodvisno od delovne snovi.
2. (b) Pri izotermah je $\Delta U = 0$, zato je $Q_\mathrm{H} = nRT_\mathrm{H}\ln\frac{V_B}{V_A}$ in $Q_\mathrm{C} = nRT_\mathrm{C}\ln\frac{V_D}{V_C}$.
3. Za adiabati je $T_\mathrm{H}V_B^{\gamma-1} = T_\mathrm{C}V_C^{\gamma-1}$ in $T_\mathrm{H}V_A^{\gamma-1} = T_\mathrm{C}V_D^{\gamma-1}$, kjer je $\gamma = C_p/C_V$. Enačbi delimo in dobimo $\frac{V_B}{V_A} = \frac{V_C}{V_D}$.
4. Zato je $\ln\frac{V_D}{V_C} = -\ln\frac{V_B}{V_A}$ in $\frac{Q_\mathrm{C}}{Q_\mathrm{H}} = -\frac{T_\mathrm{C}}{T_\mathrm{H}}$. Izkoristek je $\eta = 1 + \frac{Q_\mathrm{C}}{Q_\mathrm{H}} = 1 - \frac{T_\mathrm{C}}{T_\mathrm{H}}$.
5. (c) Ne krši ga. Beljakovina ni izoliran sistem. Pri zvijanju odda toploto in s tem poveča entropijo okolice, molekule vode ob nepolarnih delih pa postanejo gibljivejše. Pogoj je le $\Delta S_\mathrm{skup} > 0$.

## Drugače: Na sliki

Carnotov krog je v diagramu $T(S)$ kar pravokotnik: izotermi sta vodoravni, reverzibilni adiabati navpični, ker je tam $\Delta S = 0$. Reverzibilna toplota je $\int T\,\mathrm{d}S$, torej ploščina pod črto.

:::risba graf
opis: Carnotov krog v diagramu T(S) je pravokotnik med entropijama 1 in 6,76 J/K. Zgornja stranica je pri 600 K, spodnja pri {c} K. Ploščina pravokotnika je oddano delo {5,763*(600-c):.0} J, ploščina pod njim do osi pa toplota, ki jo stroj odda hladnemu rezervoarju. Izkoristek je {1-c/600:.2}. V aplikaciji hladno temperaturo spreminja drsnik.
x: 0 .. 8 | 1 | S [J/K]
y: 0 .. 800 | 100 | T [K]
drsnik: c | 50 .. 550 | 50 | 300 | hladna temperatura v kelvinih
pravokotnik: 1; c .. 6,763; 600 | oranžna debelo
pravokotnik: 1; 0 .. 6,763; c | siva črtkano
napis: 3,9; 650 | izkoristek {1-c/600:.2} | sredina
napis: 3,9; c/2 + 300 | delo {5,763*(600-c):.0} J | sredina
napis: 3,9; c/2 | oddana toplota | sredina
podnapis: Vroča temperatura je 600 K, hladna {c} K; obe ploščini skupaj sta prejeta toplota.
:::

Premakni spodnjo stranico. Zgornja ploščina raste, spodnja se manjša, nikoli pa ne izgine: do $\eta = 1$ bi prišel šele pri $T_\mathrm{C} = 0\,\mathrm{K}$. Slika pokaže tudi, zakaj delovna snov ni pomembna. V razmerju ploščin nastopata samo višini, širina $\Delta S$ se krajša.

Resnični krogi imajo zaobljene vogale. Vsak je včrtan v pravokotnik med svojo najvišjo in najnižjo temperaturo, zato je njegov izkoristek manjši.

## Drugače: Uporaba v stroki

**Moč ali izkoristek.** Reverzibilni stroj ima največji izkoristek in nič moči, ker toplota brez razlike temperatur teče neskončno počasi. Poenostavljen model stroja z upori pri prenosu toplote da pri **največji moči** izkoristek $1 - \sqrt{T_\mathrm{C}/T_\mathrm{H}}$. Za elektrarno med $838\,\mathrm{K}$ in $298\,\mathrm{K}$ je to $40\,\%$ namesto Carnotovih $64\,\%$, kar je blizu dejanskim vrednostim. Projektant izbere točko, kjer je vsota stroškov goriva in opreme najmanjša.

**Zaporedja DNA.** Bioinformatiki z isto matematično obliko merijo negotovost: $-\sum p_i\log_2 p_i$ bitov na mesto v zaporedju. Če so vse štiri baze enako pogoste, dobimo $2$ bita, če je baza vedno ista, $0$. Mesta z nizko vrednostjo so ohranjena in pogosto pomembna za vezavo beljakovin.

**Visokoentropijske zlitine.** Če pomešamo pet kovin v enakih deležih, je entropija mešanja v idealnem približku $R\ln 5 \approx 13{,}4\,\mathrm{J\,mol^{-1}\,K^{-1}}$. Pri visoki temperaturi ta prispevek pomaga, da nastane ena sama trdna raztopina namesto več krhkih spojin. Take zlitine preskušajo tudi za dele, ki delajo pri visokih temperaturah.

**Načrtovanje zdravil.** Ko učinkovina zasede vezavno mesto, izgubi gibljivost, voda, ki jo izrine, pa jo pridobi. Kemiki molekulo zato vnaprej utrdijo z obroči: manj entropije ima za izgubiti, močneje se lahko veže.

## Preveri se

? Diagram kaže reverzibilni krog manjše naprave za izrabo odpadne toplote. Koliko dela **odda** naprava v enem krogu? Vpiši v kJ.
:::risba graf
opis: Diagram T(S). Pravokotnik ima vogale pri entropiji 2 in 5 kJ/K ter pri temperaturi 300 in 450 K. Krog teče v smeri urinega kazalca.
x: 0 .. 6 | 1 | S [kJ/K]
y: 0 .. 600 | 150 | T [K]
puščica: 2; 450 -> 5; 450 | | nad | modra debelo
puščica: 5; 450 -> 5; 300 | | desno | modra debelo
puščica: 5; 300 -> 2; 300 | | pod | modra debelo
puščica: 2; 300 -> 2; 450 | | levo | modra debelo
:::
= 450 kJ | 5
~ 1350 kJ | To je vsa prejeta toplota, ploščina pod zgornjo stranico do osi. Del je naprava odda hladnemu rezervoarju.
~ 900 kJ | To je oddana toplota pod spodnjo stranico, ne delo.
~ 750 kJ | Višino si pomnožil s končno entropijo 5 kJ/K. Šteje sprememba entropije, to je 3 kJ/K.
> Delo je ploščina kroga: $(450 - 300)\,\mathrm{K} \cdot (5 - 2)\,\mathrm{kJ/K} = 450\,\mathrm{kJ}$.

? Sežigalnica odpadkov pridobiva paro s $500\,^\circ\mathrm{C}$, hladi se z reko pri $20\,^\circ\mathrm{C}$. Oceni največji možni izkoristek v odstotkih.
= 62 % | 2
~ 96 % | Vstavil si stopinje Celzija. V razmerju morata biti absolutni temperaturi.
~ 38 % | To je razmerje $T_\mathrm{C}/T_\mathrm{H}$, delež toplote, ki ga stroj odda. Izkoristek je $1$ minus to razmerje.
> $1 - \frac{293}{773} \approx 0{,}62$. Dejanski izkoristek je zaradi ireverzibilnosti opazno manjši.

? Zakaj tudi stroj povsem brez trenja ne pretvori vse prejete toplote v delo?
- Ker se del energije med krogom izgubi.
~ Energija se ohrani. Del je le zapusti stroj kot toplota, ne kot delo.
- Ker brez trenja stroj ne more delovati krožno.
~ Trenje delovanje poslabša, ni pa zanj potrebno. Reverzibilni krog je brez trenja.
+ Ker mora s toploto prejeto entropijo oddati hladnemu rezervoarju.
- Ker delovna snov ni idealni plin.
~ Carnotova meja velja za vsako delovno snov, tudi za idealni plin.
> Po krogu mora biti entropija stroja spet enaka. Delo entropije ne prenaša, zato jo stroj lahko odda le s toploto.

? Reverzibilni stroj oddaja toploto pri $300\,\mathrm{K}$ in ima izkoristek $40\,\%$. Pri kateri temperaturi jo prejema? Vpiši v kelvinih.
= 500 K | 1
~ 750 K | Delil si $300\,\mathrm{K}$ z $0{,}40$. Razmerje $T_\mathrm{C}/T_\mathrm{H}$ je $1 - 0{,}40 = 0{,}60$.
~ 420 K | Temperaturo si povečal za $40\,\%$. Izkoristek je delež vroče temperature, ne hladne.
> $\frac{T_\mathrm{C}}{T_\mathrm{H}} = 0{,}60$, torej $T_\mathrm{H} = \frac{300\,\mathrm{K}}{0{,}60} = 500\,\mathrm{K}$.

? Učinkovina iz raztopine sama od sebe kristalizira. Entropija sistema (raztopina in kristali) se pri tem zmanjša. Kaj iz tega sledi?
- Drugi zakon pri kristalizaciji ne velja.
~ Velja vedno, vendar govori o skupni entropiji sistema in okolice.
- Kristalizacija mora sprejemati toploto iz okolice.
~ Tedaj bi entropija okolice padla in tudi vsota bi bila negativna; sprememba ne bi bila spontana.
+ Kristalizacija oddaja toploto in entropija okolice naraste bolj, kot entropija sistema pade.
- Sprememba je reverzibilna, ker se entropiji izničita.
~ Pri spontani spremembi se ne izničita: vsota je večja od nič.
> Spontanost zahteva $\Delta S - Q/T_\mathrm{ok} > 0$. Pri $\Delta S < 0$ mora biti $Q < 0$, torej je kristalizacija takrat eksotermna.

:::simboli
S | entropija | \Delta S = \int \frac{\delta Q_\mathrm{rev}}{T} | J/K | funkcija stanja
\Delta S | sprememba entropije sistema | \Delta S = \int \frac{\delta Q_\mathrm{rev}}{T} | J/K
\Delta S_\mathrm{ok} | sprememba entropije okolice | \Delta S_\mathrm{ok} = -\frac{Q}{T_\mathrm{ok}} | J/K
\Delta S_\mathrm{skup} | skupna sprememba entropije | \Delta S_\mathrm{skup} = \Delta S + \Delta S_\mathrm{ok} | J/K | nikoli negativna
\delta | majhen prispevek, odvisen od poti | | | $\delta Q$ ni popolni diferencial
Q | prejeta toplota | | J | negativna, če jo sistem odda
Q_\mathrm{rev} | prejeta toplota pri reverzibilni spremembi | | J
q | toplota, ki preide med telesoma | | J | pozitivno število
q_\mathrm{t} | specifična talilna toplota | | J/g
Q_\mathrm{H} | toplota iz vročega rezervoarja | | J | pri stroju pozitivna
Q_\mathrm{C} | toplota, izmenjana s hladnim rezervoarjem | Q_\mathrm{C} = -W - Q_\mathrm{H} | J | pri stroju negativna
W | prejeto delo | | J | pri stroju negativno
W_\mathrm{max} | največje možno oddano delo | | J | pozitivno število
W_\mathrm{izg} | izgubljeno delo | W_\mathrm{izg} = T_\mathrm{C}\,\Delta S_\mathrm{skup} | J
\eta, \eta_A, \eta_B | izkoristek | \eta = \frac{-W}{Q_\mathrm{H}} | –
\eta_\mathrm{max} | Carnotova meja izkoristka | \eta_\mathrm{max} = 1 - \frac{T_\mathrm{C}}{T_\mathrm{H}} | –
\gamma | razmerje toplotnih kapacitet | \gamma = \frac{C_p}{C_V} | –
\varepsilon | hladilno število | \varepsilon = \frac{Q_\mathrm{C}}{W} | –
T | absolutna temperatura | | K
T_1, T_2 | začetna in končna temperatura | | K
T_0 | temperatura okolice | | K
T_\mathrm{ok} | temperatura okolice | | K
T_\mathrm{H}, T_\mathrm{H}' | temperatura vročega rezervoarja | | K
T_\mathrm{C} | temperatura hladnega rezervoarja | | K
T_\mathrm{m} | temperatura ravnotežja zvite in razvite oblike | | K
\Delta H | sprememba entalpije | | J | v Primeru 4 na mol
\Delta C_p | razlika toplotnih kapacitet razvite in zvite oblike | | kJ\,mol^{-1}\,K^{-1}
C_V, C_p | molarni toplotni kapaciteti | | J\,mol^{-1}\,K^{-1} | pri stalni prostornini oziroma tlaku
n | množina snovi | | mol
R | splošna plinska konstanta | R = k_\mathrm{B}N_\mathrm{A} | J\,mol^{-1}\,K^{-1} | $8{,}314$
V_1, V_2 | začetna in končna prostornina | | m^3
V | prostornina | | m^3
p_1, p_2 | začetni in končni tlak | | Pa
\Delta S_\mathrm{meš} | entropija mešanja | | J/K
x_i | množinski delež sestavine | | –
i | zaporedna številka sestavine | | –
k_\mathrm{B} | Boltzmannova konstanta | | J/K
N_\mathrm{A} | Avogadrova konstanta | | mol^{-1}
\Omega | število mikrostanj | | –
m | masa | | kg
c | specifična toplota | | J\,kg^{-1}\,K^{-1}
p_i | delež baze na izbranem mestu | | – | samo v »Uporaba v stroki«
:::

<<RACUN
vrednost: 8.314*ln(10) | 19.1
vrednost: 8.314*ln(10)-8.314*(1-0.1) | 11.7
vrednost: 8.314*ln(2) | 5.76
vrednost: 500*334/273.15 | 611.4
vrednost: 500*334/273.15-500*334/293.15 | 41.7
vrednost: 1-303/823 | 0.632
vrednost: -1000/823+600/303 | 0.765
vrednost: 400*(1-303/873)/(1-303/823) | 413.35
vrednost: 1-288.15/363.15 | 0.207
vrednost: -3600/363.15+2520/288.15 | -1.17
vrednost: -3600/363.15+3168/288.15 | 1.08
vrednost: 9720/(20*6000*0.12*0.15) | 4.5
vrednost: 509/348+6.3*ln(298/348) | 0.485
vrednost: 509/348+6.3*ln(298/348)-194/298 | -0.166
vrednost: 75.3*ln(273.15/263.15)-6010/273.15+37.7*ln(263.15/273.15) | -20.60
vrednost: 5634/263.15-20.60 | 0.81
vrednost: 4.18*(75-288.15*ln(363.15/288.15)) | 34.9
vrednost: -8.314*(0.21*ln(0.21)+0.79*ln(0.79)) | 4.27
vrednost: 8.314*ln(5) | 13.4
vrednost: 1-sqrt(298/838) | 0.40
vrednost: 1-293/773 | 0.62
vrednost: 8.314*600*ln(2)/1000 | 3.46
vrednost: 1000*0.3*8.314*600*ln(2)/1000/300 | 3.46
resi: 1-300/x=0.4 | x | 500
>>
