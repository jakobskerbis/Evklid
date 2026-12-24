---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Izpitna naloga: *V glikolizi encim pretvarja glukoza-6-fosfat (G6P) v fruktoza-6-fosfat (F6P). Pri $37\,^\circ\mathrm{C}$ je standardna reakcijska Gibbsova energija $+1{,}7\,\mathrm{kJ/mol}$. V eritrocitu izmerimo $83\,\mathrm{\mu mol/L}$ G6P in $14\,\mathrm{\mu mol/L}$ F6P. V katero smer teče reakcija?*

Drugi zakon pravi, da mora entropija vesolja naraščati. A kako naj iz tega za mešanico v rdeči krvnički izračunaš smer, če nimaš podatkov o okolici? In ali pozitivni predznak res pomeni, da reakcija ne teče? Mnogi študenti tu odgovorijo »ne teče« in izgubijo točke, celica pa medtem mirno razgrajuje glukozo.

Isto vprašanje v drugih oblekah srečaš povsod: inženir izbira temperaturo reaktorja za metanol, metalurg zaščitni plin za peč, farmacevt meri, kako močno se učinkovina veže na receptor. Vsi uporabijo eno količino, **Gibbsovo energijo**. Zgradili jo bomo po majhnih korakih. Vsakega boš preveril s kratkim vprašanjem, na koncu pa rešil nalogo o krvnički.

## Razlaga

### 1. Od entropije vesolja do lastnosti sistema

Drugi zakon zahteva $\mathrm{d}S_\mathrm{sis} + \mathrm{d}S_\mathrm{ok} \ge 0$. Okolica naj bo velika in ima stalno temperaturo $T$. Pri stalnem tlaku in samo prostorninskem delu je toplota, ki jo sistem prejme, enaka $\mathrm{d}H$; okolica jo odda, zato je $\mathrm{d}S_\mathrm{ok} = -\mathrm{d}H/T$. Entropijo okolice smo torej izrazili z lastnostjo sistema. Vstavimo in pomnožimo z $-T$ (neenačaj se obrne):

$$\mathrm{d}H - T\,\mathrm{d}S \le 0$$

**Definicija.** Gibbsova energija (tudi **prosta entalpija**) je funkcija stanja

$$G = H - TS.$$

Pri stalni temperaturi je $\mathrm{d}G = \mathrm{d}H - T\,\mathrm{d}S$, torej ravno leva stran neenačbe.

**Izrek (merilo spontanosti).** V zaprtem sistemu pri stalni temperaturi in stalnem tlaku, ki opravlja samo prostorninsko delo, za vsako spremembo velja $\mathrm{d}G \le 0$. Pri spontani spremembi se $G$ zmanjša, v ravnotežju je $\mathrm{d}G = 0$ in $G$ najmanjša.

*Hitro preverjanje:* ali sme pri spontanem procesu entropija sistema pasti? Odgovor: da, če okolica dobi dovolj toplote; tako zmrzuje voda pri $-10\,^\circ\mathrm{C}$.

### 2. Koliko dela lahko dobimo

Dela je poleg prostorninskega še več vrst: električno, mišično, osmozno. Označimo ga z $w'$; pozitivno je, če ga **prejme** sistem.

**Izpeljava.** Prejeto toploto pišemo z malo črko $q$, ker bo $Q$ pozneje pomenil kvocient reakcije. Prvi zakon: $\mathrm{d}U = \mathrm{d}q - p\,\mathrm{d}V + \mathrm{d}w'$. Pri stalnem tlaku je $\mathrm{d}H = \mathrm{d}U + p\,\mathrm{d}V = \mathrm{d}q + \mathrm{d}w'$. Pri stalni temperaturi zato $\mathrm{d}G = \mathrm{d}q + \mathrm{d}w' - T\,\mathrm{d}S$. Ker je po Clausiusu $\mathrm{d}q \le T\,\mathrm{d}S$, sledi

$$w' \ge \Delta G.$$

Če je $\Delta G = -30\,\mathrm{kJ}$, je $w'$ najmanj $-30\,\mathrm{kJ}$: sistem lahko odda **največ** $30\,\mathrm{kJ}$ neprostorninskega dela, in to le pri reverzibilni izvedbi. Od tod imeni »prosta entalpija« in, v biokemijskih virih, »prosta energija«: to je del energije, ki ga lahko prosto uporabimo za delo.

*Hitro preverjanje:* koliko takega dela odda sistem, v katerem ista reakcija steče v čaši brez elektrod? Odgovor: nič; ves presežek konča kot toplota.

### 3. Tekmovanje med entalpijo in entropijo

Za spremembo pri stalni temperaturi velja

$$\Delta G = \Delta H - T\,\Delta S.$$

| $\Delta H$ | $\Delta S$ | $\Delta G < 0$ |
|---|---|---|
| $-$ | $+$ | pri vsaki $T$ |
| $+$ | $-$ | pri nobeni $T$ |
| $-$ | $-$ | pri nizki $T$ |
| $+$ | $+$ | pri visoki $T$ |

V zadnjih dveh vrsticah se predznak zamenja pri temperaturi $T = \Delta H/\Delta S$, če sta $\Delta H$ in $\Delta S$ v tem območju približno stalni.

Vzemi beljakovino, ki se razvije s $\Delta H^\circ = 418\,\mathrm{kJ/mol}$ in $\Delta S^\circ = 1{,}25\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$. Pri telesni temperaturi je

$$\Delta G^\circ = 418 - 310{,}15 \cdot 1{,}25 = 30{,}3\,\mathrm{kJ/mol},$$

zato ostane zvita. Pri $418/1{,}25 = 334{,}4\,\mathrm{K}$, torej pri $61\,^\circ\mathrm{C}$, je razvite in zvite oblike enako. Dve veliki števili se skoraj izničita, zato že nekaj stopinj odloči o obliki molekule. Iz istega razloga je rezultat občutljiv na napake: če entropijo določiš le za odstotek narobe, se $\Delta G^\circ$ pri telesni temperaturi spremeni za skoraj $4\,\mathrm{kJ/mol}$.

:::premisli
Zakaj povišana temperatura podpre ravno razvito obliko, čeprav se pri tem trga veliko vezi in je $\Delta H^\circ$ močno pozitivna?
---
Temperatura množi entropijski člen. Razvita veriga ima mnogo več možnih oblik, zato je $\Delta S^\circ > 0$ in člen $-T\Delta S^\circ$ z rastočo $T$ postaja bolj negativen. Pri $334{,}4\,\mathrm{K}$ dohiti entalpijskega, nad njo prevlada.
:::

### 4. Standardna reakcijska Gibbsova energija

**Definicija.** $\Delta_\mathrm{r}G^\circ$ je sprememba $G$ na mol reakcije, kot je zapisana, ko **čisti** reaktanti v standardnem stanju povsem preidejo v **čiste** produkte v standardnem stanju ($p^\circ = 1\,\mathrm{bar}$, za topljence $c^\circ = 1\,\mathrm{mol/L}$, idealno obnašanje). Izračunamo jo na dva načina:

$$\Delta_\mathrm{r}G^\circ = \sum_i \nu_i\,\Delta_\mathrm{f}G_i^\circ$$

$$\Delta_\mathrm{r}G^\circ = \Delta_\mathrm{r}H^\circ - T\,\Delta_\mathrm{r}S^\circ$$

Stehiometrično število $\nu_i$ je za produkte pozitivno, za reaktante negativno. Tvorbene vrednosti $\Delta_\mathrm{f}G^\circ$ elementov v najstabilnejši obliki so $0$.

Biokemiki uporabljajo **biokemijsko standardno stanje** s $\mathrm{pH} = 7$ in oznako $\Delta_\mathrm{r}G'^\circ$; koncentracija $\mathrm{H^+}$ je že vključena, zato je v kvocientu reakcije $Q$ (razdelek 5) ne pišemo.

*Hitro preverjanje:* reakcijo zapišeš z dvojnimi koeficienti. Kaj se zgodi z $\Delta_\mathrm{r}G^\circ$? Odgovor: podvoji se, ker je vrednost vezana na zapis enačbe.

### 5. Kako je G odvisna od sestave

Iz $G = U + pV - TS$ in $\mathrm{d}U = T\,\mathrm{d}S - p\,\mathrm{d}V$ dobimo

$$\mathrm{d}G = V\,\mathrm{d}p - S\,\mathrm{d}T.$$

Pri stalni temperaturi za en mol idealnega plina velja $V_\mathrm{m} = RT/p$. Integral od $p^\circ$ do $p$ je $RT\ln(p/p^\circ)$: stisnjen plin ima večjo Gibbsovo energijo.

**Definicija.** Kemijski potencial snovi $i$ je $\mu_i = (\partial G/\partial n_i)$ pri stalnih $T$, $p$ in množinah vseh drugih snovi. Pove, za koliko se $G$ mešanice poveča na mol dodane snovi. Zanj velja

$$\mu_i = \mu_i^\circ + RT\ln a_i,$$

kjer je $a_i$ **aktivnost**: $p_i/p^\circ$ za idealni plin, $c_i/c^\circ$ za razredčen topljenec in $1$ za čisto trdnino ali tekočino.

**Izpeljava ($\Delta_\mathrm{r}G$ in $Q$).** Ko reakcija napreduje za $\mathrm{d}\xi$ (doseg reakcije v molih), se množine spremenijo za $\mathrm{d}n_i = \nu_i\,\mathrm{d}\xi$. Zato je $\mathrm{d}G = \sum_i \nu_i\mu_i\,\mathrm{d}\xi$. Naklon krivulje $G(\xi)$ imenujemo **reakcijska Gibbsova energija**:

$$\Delta_\mathrm{r}G = \sum_i \nu_i\,\mu_i$$

Vstavimo izraz za $\mu_i$. Vsota členov $\nu_i\mu_i^\circ$ je $\Delta_\mathrm{r}G^\circ$, vsota $\nu_i\ln a_i$ pa je logaritem produkta $Q = \prod_i a_i^{\nu_i}$, ki ga imenujemo **kvocient reakcije**: aktivnosti produktov so v števcu, reaktantov v imenovalcu. Dobimo

$$\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q.$$

*Hitro preverjanje:* koliko je $\Delta_\mathrm{r}G$, če so vse aktivnosti $1$? Odgovor: $\ln 1 = 0$, zato je takrat enaka $\Delta_\mathrm{r}G^\circ$.

### 6. Ravnotežje je dno doline

Na sliki je $G$ enega mola zmesi pri pretvorbi $\mathrm{A \rightleftharpoons B}$, za izhodišče vzamemo čisti A.

:::risba graf
opis: Graf Gibbsove energije zmesi v odvisnosti od dosega reakcije ξ od 0 (čisti A) do 1 (čisti B) pri 25 °C. Krivulja je dolina: od točke čisti A pri G = 0 pada do ravnotežja, nato raste do točke čisti B. Izbrana standardna reakcijska Gibbsova energija je {d} kJ/mol, ravnotežje je pri ξ = {1/(1+exp(d/2,48)):.2}. V aplikaciji jo spreminjamo z drsnikom.
x: 0 .. 1 | 0,2 | ξ
y: -8 .. 8 | 2 | G [kJ]
drsnik: d | -6 .. 6 | 1 | 2 | standardna reakcijska Gibbsova energija d v kJ/mol
f: d*x + 2,48*((1-x)*ln(1-x) + x*ln(x)) | modra debelo | 0,0005 .. 0,9995
črta: 0; 0 -> 1; d | siva črtkano
točka: 0; 0 | čisti A | nad desno | siva
točka: 1; d | čisti B | nad levo | siva
točka: 1/(1+exp(d/2,48)); -2,48*ln(1+exp(-d/2,48)) | ravnotežje | pod | oranžna
podnapis: Dolina G(ξ) pri d = {d} kJ/mol; dno je pri ξ = {1/(1+exp(d/2,48)):.2}
:::

Črtkana daljica bi veljala, če se A in B ne bi mešala. Mešanje zniža $G$, zato krivulja visi pod njo in ima dno **vmes**. Razlika višin krajišč je $\Delta_\mathrm{r}G^\circ$ (samo ena številka za vso reakcijo), naklon v izbrani točki pa $\Delta_\mathrm{r}G$ (drugačen pri vsaki sestavi). Levo od dna je naklon negativen in reakcija teče v desno, desno od dna je pozitiven in teče nazaj.

V aplikaciji premakni drsnik z $2$ na $-6$. Dno se pomakne k čistemu B, vendar ga nikoli ne doseže: popolne pretvorbe v raztopini ali plinu ni.

Zdaj pusti razliko višin pri miru in spreminjaj samo sestavo. Pred vsakim premikom napovej predznak naklona, nato preveri, kam teče reakcija; poskusi najti sestavo, pri kateri nastaja B, čeprav je $\Delta_\mathrm{r}G^\circ$ pozitivna.

:::skica gibbs-dolina/sestava
opis: Interaktivna skica. Krivulja Gibbsove energije zmesi A in B pri 25 °C ima stalno razliko višin krajišč +2 kJ/mol in dno pri dosegu 0,31. Na začetku je doseg 0,50, kvocient reakcije 1, naklon +2,0 kJ/mol in nastaja A. Učenec premika sestavo: pri dosegu 0,10 je naklon −3,4 kJ/mol in nastaja B, na dnu je naklon nič, kvocient pa enak konstanti 0,45.
:::

Lego dna lahko tudi izračunamo. **Konstanta ravnotežja** $K$ je vrednost kvocienta $Q$ v ravnotežju. Pri dosegu $\xi$ je v zmesi $1 - \xi$ mola A in $\xi$ molov B, zato je v ravnotežju $K = \xi/(1 - \xi)$. Pri standardni vrednosti $2\,\mathrm{kJ/mol}$ je $K = 0{,}45$ in $\xi = 0{,}45/1{,}45 = 0{,}31$. Skoraj tretjina snovi se torej pretvori, čeprav je čisti B energijsko višje od čistega A.

Na dnu je naklon $0$ in sestava ravnotežna, $Q = K$. Iz zadnje enačbe dobimo

$$\Delta_\mathrm{r}G^\circ = -RT\ln K$$

in z vstavljanjem nazaj še priročno obliko

$$\Delta_\mathrm{r}G = RT\ln\frac{Q}{K}.$$

Predznak je torej odvisen le od tega, ali je $Q$ manjši ali večji od $K$. Pri $25\,^\circ\mathrm{C}$ je $RT = 2{,}479\,\mathrm{kJ/mol}$:

| $\Delta_\mathrm{r}G^\circ$ [kJ/mol] | $K$ |
|---|---|
| $-20$ | $3{,}2 \cdot 10^{3}$ |
| $-10$ | $56$ |
| $0$ | $1$ |
| $+10$ | $0{,}018$ |
| $+20$ | $3{,}1 \cdot 10^{-4}$ |

Vsakih $5{,}7\,\mathrm{kJ/mol}$ ($RT\ln 10$) spremeni $K$ za faktor $10$.

:::premisli
Reakcija ima $\Delta_\mathrm{r}G^\circ = +10\,\mathrm{kJ/mol}$, v posodi pa so samo reaktanti. Napovej: se bo sploh kaj zgodilo?
---
Da. Brez produktov je $Q = 0$, zato $\ln Q$ pada proti $-\infty$ in je $\Delta_\mathrm{r}G$ negativna. Nekaj produkta nastane vedno, le ravnotežje je blizu reaktantov, saj je $K = 0{,}018$.
:::

### 7. Sklopljene reakcije

$G$ je funkcija stanja, zato se pri seštevanju reakcij $\Delta_\mathrm{r}G^\circ$ seštevajo, konstante pa množijo. Neugodno reakcijo poženemo tako, da jo **sklopimo** z ugodnejšo prek skupnega vmesnika ali encima. Celica za to porablja ATP, molekulo, katere hidroliza v ADP in fosfat ima $\Delta_\mathrm{r}G'^\circ = -30{,}5\,\mathrm{kJ/mol}$.

*Hitro preverjanje:* ali zadošča, da reakciji potekata v isti posodi vsaka zase? Odgovor: ne; brez skupne snovi vsaka teče k svojemu ravnotežju.

Drugi način, da neugoden korak steče, je odstranjevanje produkta. Če ga naslednja reakcija, membrana ali izločanje sproti odnaša, ostane $Q$ pod $K$. Živa celica zato ni v ravnotežju, temveč v ustaljenem stanju: koncentracije se ne spreminjajo, skozi vsak korak pa ves čas teče snov. Ko bi vse reakcije dosegle $\Delta_\mathrm{r}G = 0$, celica ne bi mogla več opravljati dela.

### 8. Konstanta in temperatura

**Izpeljava.** Delimo $\Delta_\mathrm{r}G^\circ = -RT\ln K$ z $-RT$ in upoštevamo $\Delta_\mathrm{r}G^\circ = \Delta_\mathrm{r}H^\circ - T\Delta_\mathrm{r}S^\circ$:

$$\ln K = -\frac{\Delta_\mathrm{r}H^\circ}{RT} + \frac{\Delta_\mathrm{r}S^\circ}{R}$$

Splošneje, brez predpostavke o stalnih vrednostih: iz $(\partial G/\partial T)_p = -S$ in pravila za odvod količnika sledi **Gibbs-Helmholtzova enačba**

$$\left(\frac{\partial (G/T)}{\partial T}\right)_p = -\frac{H}{T^2}.$$

Uporabimo jo za razliko med produkti in reaktanti, $\Delta_\mathrm{r}G^\circ/T = -R\ln K$, in dobimo **van 't Hoffovo enačbo**:

$$\frac{\mathrm{d}\ln K}{\mathrm{d}T} = \frac{\Delta_\mathrm{r}H^\circ}{RT^2}$$

Če je $\Delta_\mathrm{r}H^\circ$ med $T_1$ in $T_2$ stalna, integracija da

$$\ln\frac{K_2}{K_1} = -\frac{\Delta_\mathrm{r}H^\circ}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right).$$

Predznak entalpije določi smer: pri endotermni reakciji $K$ s temperaturo raste, pri eksotermni pada. Iz konstant pri dveh temperaturah dobimo entalpijo brez kalorimetra. Pri tem ne pozabi na predpostavko: na razponu nekaj deset kelvinov je običajno dobra, na razponu nekaj sto kelvinov daje le oceno.

*Hitro preverjanje:* kaj stori $K$ pri reakciji z $\Delta_\mathrm{r}H^\circ = 0$? Odgovor: od temperature ni odvisna.

## Rešeni primeri

### Primer 1 (lažji): kratka DNA v računalniku

Program za načrtovanje začetnih oligonukleotidov (kratkih enojnih verig DNA) iz zaporedja napove, da se verigi A in B spojita v dvojno vijačnico z $\Delta_\mathrm{r}H^\circ = -326\,\mathrm{kJ/mol}$ in $\Delta_\mathrm{r}S^\circ = -920\,\mathrm{J\,mol^{-1}\,K^{-1}}$. Izračunaj $\Delta_\mathrm{r}G^\circ$ in $K$ pri $37\,^\circ\mathrm{C}$ ter temperaturo, pri kateri je $\Delta_\mathrm{r}G^\circ = 0$.

**Podatki:** $\Delta_\mathrm{r}H^\circ = -326\,\mathrm{kJ/mol}$, $\Delta_\mathrm{r}S^\circ = -920\,\mathrm{J\,mol^{-1}\,K^{-1}}$, $T = 310{,}15\,\mathrm{K}$, $R = 8{,}314\,\mathrm{J\,mol^{-1}\,K^{-1}}$
**Iščemo:** $\Delta_\mathrm{r}G^\circ$, $K$ in temperaturo $T_0$

:::formula
$\Delta_\mathrm{r}G^\circ = \Delta_\mathrm{r}H^\circ - T\Delta_\mathrm{r}S^\circ$, nato $K = e^{-\Delta_\mathrm{r}G^\circ/RT}$ in $T_0 = \Delta_\mathrm{r}H^\circ/\Delta_\mathrm{r}S^\circ$
:::

**Rešitev:**

1. Entropijo zapišemo v kilojoulih, da se enoti ujemata: $-0{,}920\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$.
2. Standardna vrednost je

   $$\Delta_\mathrm{r}G^\circ = -326 + 310{,}15 \cdot 0{,}920 = -40{,}7\,\mathrm{kJ/mol}.$$

3. Logaritem konstante je

   $$\ln K = \frac{40\,662}{8{,}314 \cdot 310{,}15} = 15{,}77,$$

   zato $K = 7{,}1 \cdot 10^{6}$.
4. $T_0 = 326/0{,}920 = 354\,\mathrm{K}$, to je $81\,^\circ\mathrm{C}$.
5. Odgovor: pri $37\,^\circ\mathrm{C}$ je vijačnica stabilna ($\Delta_\mathrm{r}G^\circ = -40{,}7\,\mathrm{kJ/mol}$). V epruveti se razklene že pod $81\,^\circ\mathrm{C}$, ker so verige mnogo bolj razredčene od $1\,\mathrm{mol/L}$ in $Q$ ni $1$.

### Primer 2: kako celica ujame glukozo

Fosforilacija glukoze, $\mathrm{glukoza + P_i \rightleftharpoons G6P}$, ima $\Delta_\mathrm{r}G'^\circ = +13{,}8\,\mathrm{kJ/mol}$ ($\mathrm{P_i}$ je fosfat). Encim jo sklopi s hidrolizo ATP ($-30{,}5\,\mathrm{kJ/mol}$). V eritrocitu so pri $37\,^\circ\mathrm{C}$ koncentracije v $\mathrm{mmol/L}$: glukoza $5{,}0$; ATP $1{,}85$; ADP $0{,}14$; G6P $0{,}083$. Izračunaj $K'$ sklopljene reakcije in dejansko $\Delta_\mathrm{r}G$ v celici.

**Podatki:** $\Delta_\mathrm{r}G'^\circ_1 = +13{,}8\,\mathrm{kJ/mol}$, $\Delta_\mathrm{r}G'^\circ_2 = -30{,}5\,\mathrm{kJ/mol}$, $T = 310{,}15\,\mathrm{K}$, koncentracije $5{,}0$; $1{,}85$; $0{,}14$; $0{,}083\,\mathrm{mmol/L}$
**Iščemo:** $K'$ in $\Delta_\mathrm{r}G$ reakcije $\mathrm{glukoza + ATP \rightleftharpoons G6P + ADP}$

:::formula
$\Delta_\mathrm{r}G = \Delta_\mathrm{r}G'^\circ + RT\ln Q$, kjer je $Q = \dfrac{[\mathrm{G6P}][\mathrm{ADP}]}{[\mathrm{glukoza}][\mathrm{ATP}]}$
:::

**Rešitev:**

1. Fosfat se pri seštevanju okrajša:

   $$\Delta_\mathrm{r}G'^\circ = 13{,}8 - 30{,}5 = -16{,}7\,\mathrm{kJ/mol}.$$

2. Pri tej temperaturi je

   $$RT = 8{,}314 \cdot 310{,}15 = 2579\,\mathrm{J/mol},$$

   zato $\ln K' = 16\,700/2579 = 6{,}48$ in $K' \approx 650$. Brez sklopitve bi bil le $0{,}0047$.
3. Kvocient reakcije je

   $$Q = \frac{0{,}083 \cdot 0{,}14}{5{,}0 \cdot 1{,}85} = 1{,}26 \cdot 10^{-3}.$$

   Milimoli se okrajšajo, ker sta v števcu in imenovalcu po dva faktorja.
4. Drugi člen je

   $$RT\ln Q = 2{,}579 \cdot (-6{,}68) = -17{,}2\,\mathrm{kJ/mol}.$$

5. Vsota je

   $$\Delta_\mathrm{r}G = -16{,}7 - 17{,}2 = -33{,}9\,\mathrm{kJ/mol}.$$

6. Odgovor: $K' \approx 650$, v celici je $\Delta_\mathrm{r}G = -33{,}9\,\mathrm{kJ/mol}$. Ker je $Q$ daleč pod $K'$, korak teče praktično samo v eno smer in glukoza ostane ujeta v celici.

### Primer 3 (izpitna raven): reaktor za metanol

Metanol pridobivajo po reakciji $\mathrm{CO(g) + 2\,H_2(g) \rightleftharpoons CH_3OH(g)}$. Pri $298{,}15\,\mathrm{K}$ je $\Delta_\mathrm{r}H^\circ = -90{,}5\,\mathrm{kJ/mol}$ in $\Delta_\mathrm{r}G^\circ = -25{,}1\,\mathrm{kJ/mol}$. V reaktorju pri $500\,\mathrm{K}$ so parcialni tlaki $12\,\mathrm{bar}$ CO, $30\,\mathrm{bar}$ $\mathrm{H_2}$ in $8{,}0\,\mathrm{bar}$ $\mathrm{CH_3OH}$. Izračunaj $K$ pri obeh temperaturah, določi smer reakcije v reaktorju z $\Delta_\mathrm{r}G$ in poišči najvišjo temperaturo, pri kateri iz te zmesi še nastaja metanol. Privzemi idealne pline in stalno $\Delta_\mathrm{r}H^\circ$.

**Podatki:** $T_1 = 298{,}15\,\mathrm{K}$, $\Delta_\mathrm{r}H^\circ = -90{,}5\,\mathrm{kJ/mol}$, $\Delta_\mathrm{r}G^\circ(T_1) = -25{,}1\,\mathrm{kJ/mol}$, $T_2 = 500\,\mathrm{K}$, tlaki $12$, $30$ in $8{,}0\,\mathrm{bar}$, $p^\circ = 1\,\mathrm{bar}$
**Iščemo:** $K_1$, $K_2$, $\Delta_\mathrm{r}G$ pri $500\,\mathrm{K}$, mejno temperaturo

:::formula
$\ln K_1 = -\dfrac{\Delta_\mathrm{r}G^\circ}{RT_1}$; van 't Hoffova enačba za $K_2$; $\Delta_\mathrm{r}G = RT\ln\dfrac{Q}{K}$; na meji je $K = Q$
:::

**Rešitev:**

1. Pri nižji temperaturi je

   $$\ln K_1 = \frac{25\,100}{8{,}314 \cdot 298{,}15} = 10{,}13,$$

   torej $K_1 = 2{,}5 \cdot 10^{4}$.
2. Razlika obratnih temperatur:

   $$\frac{1}{500} - \frac{1}{298{,}15} = -1{,}354 \cdot 10^{-3}\,\mathrm{K^{-1}}.$$

3. Iz entalpije dobimo

   $$-\Delta_\mathrm{r}H^\circ/R = 90\,500/8{,}314 = 10\,885\,\mathrm{K},$$

   zato

   $$\ln K_2 = 10{,}126 - 10\,885 \cdot 1{,}354 \cdot 10^{-3} = -4{,}61$$

   in $K_2 = 9{,}9 \cdot 10^{-3}$.
4. Kvocient reakcije je

   $$Q = \frac{8{,}0}{12 \cdot 30^2} = 7{,}4 \cdot 10^{-4}.$$

   Vodik je na kvadrat zaradi koeficienta $2$.
5. Pri $500\,\mathrm{K}$ je $RT = 4{,}157\,\mathrm{kJ/mol}$, $\ln Q$ pa $-7{,}208$. Zato je

   $$\Delta_\mathrm{r}G = 4{,}157 \cdot (-7{,}208 + 4{,}613) = -10{,}8\,\mathrm{kJ/mol},$$

   reakcija teče v desno.
6. Na meji je $\ln K = \ln Q = -7{,}208$. Iz van 't Hoffove enačbe sledi

   $$\frac{1}{T} = \frac{1}{298{,}15} + \frac{-7{,}208 - 10{,}126}{10\,885} = 1{,}762 \cdot 10^{-3}\,\mathrm{K^{-1}},$$

   torej $T = 568\,\mathrm{K}$.
7. Odgovor: $K$ pade z $2{,}5 \cdot 10^{4}$ na $9{,}9 \cdot 10^{-3}$, a metanol pri $500\,\mathrm{K}$ še nastaja ($\Delta_\mathrm{r}G = -10{,}8\,\mathrm{kJ/mol}$). Nad približno $568\,\mathrm{K}$ ($295\,^\circ\mathrm{C}$) bi začel razpadati. Visok tlak pomaga, ker zmanjša $Q$, segrevanje pa le pospeši reakcijo.

### Primer 4 – zdaj ti: naloga o krvnički

Vrni se k uvodu: $\mathrm{G6P \rightleftharpoons F6P}$ v eritrocitu.

**Podatki:** $\Delta_\mathrm{r}G'^\circ = +1{,}7\,\mathrm{kJ/mol}$, $T = 310{,}15\,\mathrm{K}$, $[\mathrm{G6P}] = 83\,\mathrm{\mu mol/L}$, $[\mathrm{F6P}] = 14\,\mathrm{\mu mol/L}$
**Iščemo:** $K'$, $Q$, $\Delta_\mathrm{r}G$ in smer reakcije

:::formula
$K' = e^{-\Delta_\mathrm{r}G'^\circ/RT}$, $\quad \Delta_\mathrm{r}G = \Delta_\mathrm{r}G'^\circ + RT\ln Q$
:::

**Rešitev:**

1. Logaritem konstante je

   $$\ln K' = -1700/2579 = -0{,}659,$$

   zato $K' = 0{,}52$.
2. $Q = 14/83 = 0{,}169$.
3. Primerjaj $Q$ s $K'$, izračunaj $\Delta_\mathrm{r}G$ in odgovori na vprašanje iz uvoda.

:::premisli
Kolikšna je $\Delta_\mathrm{r}G$ v celici in kam teče reakcija?
---
$\ln 0{,}169 = -1{,}78$, zato

$$\Delta_\mathrm{r}G = 1{,}7 + 2{,}579 \cdot (-1{,}78) = -2{,}9\,\mathrm{kJ/mol}.$$

Ker je $Q < K'$, reakcija teče v desno, k F6P. Pozitivna standardna vrednost pove le, da je v ravnotežju več G6P. Naslednji korak glikolize sproti porablja F6P in ohranja $Q$ majhen.
:::

## Pogoste napake

- **»Če je $\Delta_\mathrm{r}G^\circ > 0$, reakcija ne teče.«** Zamenjana sta naklon in razlika višin. Smer določa $\Delta_\mathrm{r}G$ pri dejanski sestavi; $\Delta_\mathrm{r}G^\circ$ pove le, kje je ravnotežje. Vedno primerjaj $Q$ in $K$.
- **»V ravnotežju je $\Delta_\mathrm{r}G^\circ = 0$.«** Nič je $\Delta_\mathrm{r}G$. Standardna vrednost je nič samo, če je $K = 1$.
- **Mešanje J in kJ.** Entropija je v tabelah v joulih, entalpija v kilojoulih. Če v eksponent vstaviš kilojoule in $R$ v joulih, dobiš $K \approx 1$ za skoraj vsako reakcijo. Tak rezultat je opozorilni znak.
- **Celzijeve stopinje v $RT$ ali $1/T$.** Vse enačbe zahtevajo absolutno temperaturo. Tudi $1/T_2 - 1/T_1$ ni enako $1/(T_2 - T_1)$.
- **»Negativna $\Delta_\mathrm{r}G$ pomeni hitro reakcijo.«** Termodinamika pove smer in mejo, o hitrosti ne ve ničesar. ATP je v vodi brez encima obstojen, čeprav je njegova hidroliza močno ugodna.

## Povzetek

- **Gibbsova energija** pri stalnih $T$ in $p$ kaže smer: spontano se zmanjšuje, v ravnotežju je najmanjša.

$$\Delta G = \Delta H - T\,\Delta S$$

- **Reakcijska Gibbsova energija** je odvisna od sestave:

$$\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$$

- **V ravnotežju** je $\Delta_\mathrm{r}G = 0$ in $Q = K$, zato

$$\Delta_\mathrm{r}G^\circ = -RT\ln K$$

- **Smer:** pri $Q < K$ v desno, pri $Q > K$ v levo.
- **Sklopitev:** $\Delta_\mathrm{r}G^\circ$ se seštevajo, konstante množijo.
- **Van 't Hoffova enačba** velja pri stalni $\Delta_\mathrm{r}H^\circ$; $K$ endotermne reakcije s $T$ raste, eksotermne pada:

$$\ln\frac{K_2}{K_1} = -\frac{\Delta_\mathrm{r}H^\circ}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$$

## Za izpit

Znati moraš povedati:

- definicijo $G$ in merilo spontanosti z vsemi pogoji (zaprt sistem, stalna $T$ in $p$, samo prostorninsko delo);
- dokaz, da je $w' \ge \Delta G$, in pomen za največje delo, ki ga sistem odda;
- razliko med $\Delta_\mathrm{r}G$ (naklon pri dani sestavi) in $\Delta_\mathrm{r}G^\circ$ (razlika med čistimi snovmi);
- izpeljavo $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$ iz kemijskih potencialov;
- Gibbs-Helmholtzovo in van 't Hoffovo enačbo s predpostavkami.

### Naloga 1

Pri razvoju zdravila izmerijo konstanto **vezave** učinkovine L na receptor R, $\mathrm{R + L \rightleftharpoons RL}$: $4{,}2 \cdot 10^{6}$ pri $15\,^\circ\mathrm{C}$ in $1{,}0 \cdot 10^{6}$ pri $35\,^\circ\mathrm{C}$ ($c^\circ = 1\,\mathrm{mol/L}$). Določi $\Delta_\mathrm{r}H^\circ$. Izračunaj $K$, $\Delta_\mathrm{r}G^\circ$ in $\Delta_\mathrm{r}S^\circ$ pri $37\,^\circ\mathrm{C}$. Kolikšen delež receptorjev je pri tej temperaturi zaseden, če je koncentracija proste učinkovine $5{,}0\,\mathrm{\mu mol/L}$? Kaj poganja vezavo, entalpija ali entropija?

**Rešitev:**

1. Razlika obratnih temperatur je

   $$\frac{1}{308{,}15} - \frac{1}{288{,}15} = -2{,}252 \cdot 10^{-4}\,\mathrm{K^{-1}},$$

   logaritem razmerja konstant pa $\ln(1{,}0/4{,}2) = -1{,}435$.
2. Van 't Hoffova enačba da

   $$\Delta_\mathrm{r}H^\circ = -R\,\frac{\ln(K_2/K_1)}{1/T_2 - 1/T_1} = -8{,}314 \cdot \frac{-1{,}435}{-2{,}252 \cdot 10^{-4}} = -5{,}30 \cdot 10^{4}\,\mathrm{J/mol},$$

   torej $-53{,}0\,\mathrm{kJ/mol}$.
3. Do $310{,}15\,\mathrm{K}$ računamo od prve meritve:

   $$\frac{1}{310{,}15} - \frac{1}{288{,}15} = -2{,}462 \cdot 10^{-4}\,\mathrm{K^{-1}}.$$

   Prva meritev da $\ln(4{,}2 \cdot 10^{6}) = 15{,}251$, van 't Hoffov popravek je $-1{,}568$. Zato

   $$\ln K = 15{,}251 - 1{,}568 = 13{,}68$$

   in $K = 8{,}8 \cdot 10^{5}$.
4. Gibbsova energija je

   $$\Delta_\mathrm{r}G^\circ = -2{,}579 \cdot 13{,}68 = -35{,}3\,\mathrm{kJ/mol}.$$

5. Entropija je

   $$\Delta_\mathrm{r}S^\circ = \frac{-53{,}0 + 35{,}3}{310{,}15} = -0{,}057\,\mathrm{kJ\,mol^{-1}\,K^{-1}},$$

   torej $-57\,\mathrm{J\,mol^{-1}\,K^{-1}}$.
6. Iz $K = [\mathrm{RL}]/([\mathrm{R}][\mathrm{L}])$ je zasedeni delež

   $$\theta = \frac{K[\mathrm{L}]}{1 + K[\mathrm{L}]} = \frac{4{,}38}{5{,}38} = 0{,}81.$$

7. Odgovor: vezavo poganja entalpija, entropija ji nasprotuje. Pri $37\,^\circ\mathrm{C}$ je $K = 8{,}8 \cdot 10^{5}$, $\Delta_\mathrm{r}G^\circ = -35{,}3\,\mathrm{kJ/mol}$ in zasedenih je $81\,\%$ receptorjev.

### Naloga 2

Bakrene dele žarijo pri $1000\,^\circ\mathrm{C}$ v argonu s tlakom $1{,}00\,\mathrm{bar}$, ki vsebuje $5{,}0\,\mathrm{ppm}$ kisika (množinski delež $5{,}0 \cdot 10^{-6}$). Za $\mathrm{4\,Cu(s) + O_2(g) \rightleftharpoons 2\,Cu_2O(s)}$ je $\Delta_\mathrm{r}H^\circ = -337{,}2\,\mathrm{kJ/mol}$; standardne entropije v $\mathrm{J\,mol^{-1}\,K^{-1}}$ so $33{,}15$ (Cu), $205{,}15$ ($\mathrm{O_2}$) in $93{,}14$ ($\mathrm{Cu_2O}$). Ali površina oksidira? Do katerega tlaka kisika bi morali očistiti argon? Nad katero temperaturo bi zadoščal že sedanji plin? Vzemi, da sta entalpija in entropija reakcije stalni.

**Rešitev:**

1. Entropija reakcije je

   $$\Delta_\mathrm{r}S^\circ = 2 \cdot 93{,}14 - 4 \cdot 33{,}15 - 205{,}15 = -151{,}5\,\mathrm{J\,mol^{-1}\,K^{-1}}.$$

   Plin izgine, entropija pade.
2. Gibbsova energija je

   $$\Delta_\mathrm{r}G^\circ = -337{,}2 + 1273{,}15 \cdot 0{,}1515 = -144{,}3\,\mathrm{kJ/mol}.$$

3. Trdnini imata aktivnost $1$, zato $K = p^\circ/p_\mathrm{O_2}$. Ravnotežni tlak:

   $$\ln(p_\mathrm{O_2}/p^\circ) = \frac{\Delta_\mathrm{r}G^\circ}{RT} = \frac{-144\,300}{10\,585} = -13{,}63,$$

   torej $p_\mathrm{O_2} = 1{,}2 \cdot 10^{-6}\,\mathrm{bar}$.
4. V argonu je $p_\mathrm{O_2} = 5{,}0 \cdot 10^{-6}\,\mathrm{bar}$, kar je več od ravnotežnega. Zato je $Q < K$ in

   $$\Delta_\mathrm{r}G = -144{,}3 + 10{,}585 \cdot 12{,}21 = -15{,}1\,\mathrm{kJ/mol}.$$

5. Meja za sedanji plin:

   $$\Delta_\mathrm{r}H^\circ - T\Delta_\mathrm{r}S^\circ - RT\ln(5{,}0 \cdot 10^{-6}) = 0.$$

   Sledi

   $$T = \frac{337\,200}{151{,}5 + 101{,}5} = 1333\,\mathrm{K},$$

   to je $1060\,^\circ\mathrm{C}$.
6. Odgovor: baker oksidira. Tlak kisika mora biti pod $1{,}2 \cdot 10^{-6}\,\mathrm{bar}$, sedanji plin pa bi zadoščal šele nad $1060\,^\circ\mathrm{C}$, tik pod tališčem bakra ($1085\,^\circ\mathrm{C}$).

### Naloga 3

(a) Natančno navedi pogoje in izpelji zvezo $\Delta_\mathrm{r}G^\circ = -RT\ln K$ iz kemijskih potencialov. (b) Izpelji van 't Hoffovo enačbo v diferencialni obliki. (c) Laborant trdi: »Encim v diagnostičnem testu poveča $K$, zato dobimo več barvila.« Utemelji, ali ima prav.

**Rešitev:**

1. (a) Pogoji: zaprt sistem, stalni $T$ in $p$, samo prostorninsko delo. Pri napredku $\mathrm{d}\xi$ je $\mathrm{d}G = \sum_i \nu_i\mu_i\,\mathrm{d}\xi$; označimo $\Delta_\mathrm{r}G = \sum_i \nu_i\mu_i$.
2. Vstavimo $\mu_i = \mu_i^\circ + RT\ln a_i$ in upoštevamo $\sum_i \nu_i\ln a_i = \ln\prod_i a_i^{\nu_i} = \ln Q$. Dobimo $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$.
3. V ravnotežju je $G$ najmanjša, zato $\Delta_\mathrm{r}G = 0$, aktivnosti so ravnotežne in $Q = K$. Sledi $\Delta_\mathrm{r}G^\circ = -RT\ln K$.
4. (b) $\ln K = -\Delta_\mathrm{r}G^\circ/(RT)$. Odvod količnika:

   $$\frac{\mathrm{d}}{\mathrm{d}T}\left(\frac{\Delta_\mathrm{r}G^\circ}{T}\right) = \frac{1}{T}\frac{\mathrm{d}\Delta_\mathrm{r}G^\circ}{\mathrm{d}T} - \frac{\Delta_\mathrm{r}G^\circ}{T^2}.$$

5. Ker je

   $$\mathrm{d}\Delta_\mathrm{r}G^\circ/\mathrm{d}T = -\Delta_\mathrm{r}S^\circ,$$

   je desna stran enaka

   $$-\frac{T\Delta_\mathrm{r}S^\circ + \Delta_\mathrm{r}G^\circ}{T^2} = -\frac{\Delta_\mathrm{r}H^\circ}{T^2}.$$

   Delimo z $-R$ in dobimo

   $$\frac{\mathrm{d}\ln K}{\mathrm{d}T} = \frac{\Delta_\mathrm{r}H^\circ}{RT^2}.$$

   Stalne $\Delta_\mathrm{r}H^\circ$ tu nismo potrebovali.
6. (c) Nima prav. $\Delta_\mathrm{r}G^\circ$ je razlika med produkti in reaktanti, encim pa se po reakciji obnovi in v njej ne nastopa. $K$ se ne spremeni. Več barvila v določenem času dobi zato, ker encim pospeši pot do istega ravnotežja.

## Drugače: Na sliki

Na navpično os nanesemo $\ln K$, na vodoravno $1000/T$. Van 't Hoffova enačba je zdaj premica z naklonom $-\Delta_\mathrm{r}H^\circ/R$.

:::risba graf
opis: Van 't Hoffov graf: ln K v odvisnosti od 1000/T. Polna rastoča premica je nastanek metanola (eksotermna reakcija), črtkana padajoča premica njegov razpad (endotermna). Sekata se pri 1000/T = 2,42 in ln K = 0, torej pri 413 K.
x: 1,4 .. 3,4 | 0,4 | 1000/T [1/K]
y: -12 .. 12 | 4 | ln K
f: 10,126 + 10,885*(x - 3,354) | modra debelo
f: -10,126 - 10,885*(x - 3,354) | oranžna črtkano
točka: 2,424; 0 | T = 413 K | desno | zelena
napis: 2,95; 9 | nastanek | levo | modra
napis: 2,95; -9 | razpad | levo | oranžna
podnapis: Proti desni temperatura pada
:::

Toplo je na **levi**, hladno na desni. Pri eksotermnem nastanku metanola premica proti desni raste: hlajenje povečuje $K$. Obratna reakcija ima zrcalno premico, ker je njena $\ln K$ nasprotna. V presečišču je $K = 1$; takrat je $T = \Delta_\mathrm{r}H^\circ/\Delta_\mathrm{r}S^\circ$. Strmejša premica pomeni po velikosti večjo reakcijsko entalpijo in močnejši vpliv temperature.

## Drugače: Bolj natančno

**Toplotna kapaciteta.** Entalpija reakcije se s temperaturo spreminja po Kirchhoffu, $\Delta_\mathrm{r}H^\circ(T) = \Delta_\mathrm{r}H^\circ(T_1) + \Delta_\mathrm{r}C_p(T - T_1)$. Če to vstavimo v diferencialno van 't Hoffovo enačbo in integriramo pri stalni $\Delta_\mathrm{r}C_p$, se integrirani obliki pridruži popravek

$$\delta = \frac{\Delta_\mathrm{r}C_p}{R}\left(\ln\frac{T_2}{T_1} + \frac{T_1}{T_2} - 1\right).$$

Van 't Hoffov graf je tedaj ukrivljen. Pri razvijanju beljakovin je $\Delta_\mathrm{r}C_p$ velika in pozitivna, zato se nekatere razvijejo tudi pri močnem ohlajanju.

**Aktivnost in fugativnost.** V $K$ nastopajo aktivnosti brez enot. V krvi ali pri $50\,\mathrm{bar}$ delci čutijo sosede, zato je $a_i = \gamma_i c_i/c^\circ$ oziroma namesto tlaka vzamemo fugativnost. Biokemijske $\Delta_\mathrm{r}G'^\circ$ to delno že skrijejo v dogovorjeni $\mathrm{pH}$ in ionsko jakost.

## Drugače: Uporaba v stroki

- **Laboratorijska diagnostika:** pri encimskih testih se neugodna reakcija sklopi z drugo, ki sproti odstrani produkt. $Q$ ostane majhen in zreagira skoraj vsa snov iz vzorca.
- **Zobozdravstvo:** ob nizkem $\mathrm{pH}$ ioni $\mathrm{H^+}$ porabljajo fosfat in $\mathrm{OH^-}$ iz raztopine ob sklenini. $Q$ raztapljanja pade pod $K$ in mineral se topi.
- **Materiali:** diagram premic $\Delta_\mathrm{r}G^\circ(T)$ za okside pokaže, s čim lahko pri dani temperaturi reduciramo rudo.

## Preveri se

? Na grafu je Gibbsova energija zmesi pri reakciji $\mathrm{A \rightleftharpoons B}$. Sestava ustreza točki P. Kaj velja?
:::risba graf
opis: Graf Gibbsove energije v odvisnosti od dosega reakcije ξ. Krivulja pada od čistega A pri ξ = 0 do najnižje točke M pri ξ = 0,69 in nato raste do čistega B pri ξ = 1, ki leži nižje od čistega A. Točka N je pri ξ = 0,2 na padajočem delu, točka P pri ξ = 0,95 na rastočem delu.
x: 0 .. 1 | 0,2 | ξ
y: -4 .. 2 | 1 | G [kJ]
f: -2*x + 2,48*((1-x)*ln(1-x) + x*ln(x)) | modra debelo | 0,0005 .. 0,9995
točka: 0,2; -1,641 | N | nad desno | siva
točka: 0,691; -2,915 | M | pod | oranžna
točka: 0,95; -2,392 | P | levo | zelena
:::
- Reakcija teče v desno, ker ima čisti B nižjo $G$ od čistega A.
~ Primerjal si krajišči, kar je $\Delta_\mathrm{r}G^\circ$. Smer pove naklon v točki P.
+ $\Delta_\mathrm{r}G > 0$ in nastaja A.
- $\Delta_\mathrm{r}G < 0$ in nastaja B.
~ To velja za točko N, levo od dna. V P krivulja raste.
- Reakcija je v ravnotežju, ker je skoraj ves A že porabljen.
~ Ravnotežje je v najnižji točki M, ne tam, kjer zmanjka reaktanta.
> V točki P je naklon pozitiven, zato $G$ pada proti levi: del B se pretvori nazaj v A, dokler sestava ne doseže M.

? Razcep neke vezi v biokemijskem testu ima pri $25\,^\circ\mathrm{C}$ $\Delta_\mathrm{r}G'^\circ = -11{,}4\,\mathrm{kJ/mol}$. Oceni konstanto ravnotežja (dve pravilni števki zadoščata).
= 99 | 4
~ 0,01 | Izgubil si minus: iz $\ln K = -\Delta_\mathrm{r}G'^\circ/RT$ pri negativni vrednosti sledi $K > 1$.
~ 1,00 | V eksponentu si kilojoule delil z jouli. Pretvori $11{,}4\,\mathrm{kJ/mol}$ v $11\,400\,\mathrm{J/mol}$.
~ 4,6 | To je $\ln K$. Potrebuješ še eksponentno funkcijo.
> $11{,}4$ je dvakrat $5{,}7\,\mathrm{kJ/mol}$, vsakih $5{,}7$ pa pomeni faktor $10$: $K \approx 10^2$. Natančneje $e^{4{,}60} = 99$.

? Zakaj se pri eksotermni reakciji konstanta $K$ s segrevanjem zmanjša?
- Ker višja temperatura upočasni reakcijo v desno.
~ Segrevanje pospeši obe smeri. Hitrost sama ne pove, kje je ravnotežje.
- Ker je $\Delta_\mathrm{r}S^\circ$ eksotermne reakcije vedno negativna.
~ Ni nujno: pri gorenju je lahko pozitivna. $K$ vseeno pada, ker o smeri odloča $\Delta_\mathrm{r}H^\circ$.
+ Ker oddana toplota pri višji $T$ manj poveča entropijo okolice.
- Ker se $\Delta_\mathrm{r}H^\circ$ s segrevanjem približuje nič.
~ V van 't Hoffovi enačbi je lahko stalna, pa $K$ še vedno pada zaradi $1/T$.
> Prispevek okolice k $\ln K$ je $-\Delta_\mathrm{r}H^\circ/(RT)$. Ista toplota, deljena z večjo $T$, prispeva manj, zato $K$ pade.

? Obratno vprašanje: konstanta vezave protitelesa se med $25\,^\circ\mathrm{C}$ in $35\,^\circ\mathrm{C}$ podvoji. Kolikšna je $\Delta_\mathrm{r}H^\circ$ v $\mathrm{kJ/mol}$?
= 52,9 kJ/mol | 0,5
~ -52,9 | Predznak: če $K$ s temperaturo raste, je reakcija endotermna.
~ 0,058 | Delil si z $1/(10\,\mathrm{K})$, torej z obratno vrednostjo razlike. Potrebuješ razliko obratnih temperatur.
~ 0,50 | V $1/T$ si vstavil Celzijeve stopinje; uporabi $298{,}15\,\mathrm{K}$ in $308{,}15\,\mathrm{K}$.
> $\Delta_\mathrm{r}H^\circ = \dfrac{8{,}314 \cdot \ln 2}{1/298{,}15 - 1/308{,}15} = \dfrac{5{,}763}{1{,}088 \cdot 10^{-4}} = 5{,}29 \cdot 10^{4}\,\mathrm{J/mol}$.

? V zobni sklenini lahko fluorid zamenja hidroksid: $\mathrm{Ca_5(PO_4)_3OH(s) + F^-(aq) \rightleftharpoons Ca_5(PO_4)_3F(s) + OH^-(aq)}$. Vzemi $K = 7$. V slini je $[\mathrm{OH^-}] = 1 \cdot 10^{-7}\,\mathrm{mol/L}$, po umivanju zob $[\mathrm{F^-}] = 2 \cdot 10^{-5}\,\mathrm{mol/L}$. Kaj sledi?
- Zamenjava skoraj ne teče, ker je $K$ komaj večja od $1$.
~ $K$ sama ne pove smeri. Primerjati jo moraš s $Q$, ki je tu zelo majhen.
- Smeri ni mogoče napovedati, ker ne poznamo koncentracij obeh trdnin.
~ Čisti trdnini imata aktivnost $1$ in v $Q$ ne nastopata.
+ Zamenjava teče v desno, ker je $Q = 0{,}005$ mnogo manjši od $K$.
- Zamenjava teče v levo, ker je $Q = 200$ večji od $K$.
~ Ulomek si obrnil. $\mathrm{OH^-}$ je produkt in spada v števec.
> $Q = [\mathrm{OH^-}]/[\mathrm{F^-}] = 1 \cdot 10^{-7}/(2 \cdot 10^{-5}) = 0{,}005 < 7$, zato je $\Delta_\mathrm{r}G = RT\ln(Q/K)$ negativna.

:::simboli
G | Gibbsova energija | G = H - TS | kJ
H | entalpija | H = U + pV | kJ
S | entropija | | J/K
T | absolutna temperatura | | K
U | notranja energija | | kJ
p | tlak | | bar
V | prostornina | | L
q | toplota, ki jo prejme sistem | | kJ
w' | neprostorninsko delo, ki ga prejme sistem | w' \ge \Delta G | kJ | negativno, če sistem delo odda
\Delta | sprememba (končno minus začetno stanje) | |
\Delta_\mathrm{r} | sprememba na mol zapisane reakcije | | | $\Delta_\mathrm{r}G$: naklon $G(\xi)$; znak $^\circ$ pomeni standardno stanje
\Delta_\mathrm{f} | sprememba pri tvorbi snovi iz elementov | | | za elemente v najstabilnejši obliki 0
C_p | toplotna kapaciteta pri stalnem tlaku | | J\,mol^{-1}\,K^{-1} | $\Delta_\mathrm{r}C_p$: razlika produkti minus reaktanti
e | osnova naravnega logaritma | | –
\nu_i | stehiometrično število snovi $i$ | | – | produkti plus, reaktanti minus
\mu_i | kemijski potencial snovi $i$ | \mu_i = \mu_i^\circ + RT\ln a_i | kJ/mol
a_i | aktivnost snovi $i$ | | – | čista trdnina ali tekočina: 1
i | zaporedna oznaka snovi | | –
R | splošna plinska konstanta | | J\,mol^{-1}\,K^{-1} | $8{,}314$
Q | kvocient reakcije | Q = \prod_i a_i^{\nu_i} | – | s trenutnimi aktivnostmi
K | konstanta ravnotežja | K = e^{-\Delta_\mathrm{r}G^\circ/RT} | – | odvisna le od temperature
K_1, K_2 | konstanti ravnotežja pri temperaturah $T_1$ in $T_2$ | | –
T_1, T_2 | temperaturi, ki ju primerjamo | | K
\theta | delež zasedenih receptorjev | | –
\delta | popravek $\ln(K_2/K_1)$ zaradi toplotne kapacitete | | –
:::

<<RACUN
vrednost: 418-310.15*1.25 | 30.3
vrednost: 418/1.25 | 334.4
vrednost: -326+310.15*0.920 | -40.7
vrednost: 40662/(8.314*310.15) | 15.77
vrednost: 326/0.920 | 354.3
vrednost: exp(16700/(8.314*310.15)) | 650
vrednost: exp(-13800/(8.314*310.15)) | 0.0047
vrednost: -16.7+8.314*0.31015*ln(0.083*0.14/(5.0*1.85)) | -33.9
vrednost: exp(-1700/(8.314*310.15)) | 0.52
vrednost: 1.7+8.314*0.31015*ln(14/83) | -2.9
vrednost: 25100/(8.314*298.15) | 10.13
vrednost: exp(10.126+10885*(1/500-1/298.15)) | 0.0099
vrednost: 4.157*(ln(8.0/(12*30^2))+4.613) | -10.8
resi: 10.126+10885*(1/x-1/298.15)=-7.208 | x | 567.7
vrednost: -8.314*ln(1.0/4.2)/(1/308.15-1/288.15)/1000 | -53.0
vrednost: 0.875*5.0/(1+0.875*5.0) | 0.81
vrednost: 2*93.14-4*33.15-205.15 | -151.5
vrednost: -337.2+1273.15*0.1515 | -144.3
vrednost: 337200/(151.5-8.314*ln(5.0e-6)) | 1333
vrednost: exp(11400/(8.314*298.15)) | 99
vrednost: 8.314*ln(2)/(1/298.15-1/308.15)/1000 | 52.9
odvod: -a/(R*T)+b/R | T | a/(R*T^2)
kemija: CO + 2 H2 -> CH3OH
kemija: 4 Cu + O2 -> 2 Cu2O
>>
