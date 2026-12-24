---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

**Digestorij.** V odprto čašo s kislino vržeš košček cinka. Čaša se segreje, vendar malo manj, kot bi se ista zmes v zaprti jekleni posodi. Kemijska reakcija je obakrat enaka. Kam gre razlika?

**Skladišče plinov.** Jeklenki z dušikom se odlomi ventil. Plin bruhne ven, jeklenka poleti kot izstrelek, ventil pa prekrije ivje, čeprav plina ni nihče hladil. Od kod energija za let in od kod mraz?

Zgodbi imata isto zgradbo. V obeh plin odriva okolico in za to porablja **svojo** energijo: v čaši vodik odrine zrak, v skladišču dušik pospeši jeklenko. Kdor zna voditi to knjigo prejemkov in izdatkov, zna iz meritve toplote določiti energijo reakcije, oceniti nevarnost tlačne posode in izračunati hlajenje kompresorja. Knjigovodsko pravilo je prvi zakon termodinamike.

## Razlaga

### En sam poskus, trije izidi

**1. Poskus.** V valju z batom je $1{,}00\,\mathrm{mol}$ argona, plina za zaščitne atmosfere. Valj stoji v veliki vodni kopeli s $T = 298\,\mathrm{K}$, tlak je $10{,}0\,\mathrm{bar}$. Obravnavamo ga kot idealni plin, zato je $V_1 = nRT/p_1 = 2{,}48\,\mathrm{L}$. Plin se razširi do tlaka $1{,}00\,\mathrm{bar}$ in prostornine $V_2 = 24{,}8\,\mathrm{L}$. Koliko dela pri tem opravi?

**2. Delo na meji.** Bat s ploščino $A$ potiska okolica s silo $p_\mathrm{ex}A$, kjer je $p_\mathrm{ex}$ **zunanji tlak**. Ko se bat premakne za $\mathrm{d}x$ navzven, plin premaguje prav to silo. Delo, ki ga **prejme plin**, je zato negativno:

$$\delta W = -p_\mathrm{ex}\,A\,\mathrm{d}x = -p_\mathrm{ex}\,\mathrm{d}V$$

**Dogovor o predznaku (IUPAC).** Delo in toplota sta pozitivna, kadar ju sistem **prejme**, in negativna, kadar ju odda. Pri razširjanju je $W < 0$, pri stiskanju $W > 0$.

**3. V enem koraku.** Zunanji tlak naglo znižamo na $1{,}00\,\mathrm{bar}$ in počakamo. Ker je $p_\mathrm{ex}$ ves čas stalen:

$$W = -p_\mathrm{ex}(V_2 - V_1) \approx -2{,}23\,\mathrm{kJ}$$

**4. V dveh korakih.** Najprej zunanji tlak nastavimo na $4{,}00\,\mathrm{bar}$, plin se razširi do $6{,}19\,\mathrm{L}$; šele nato tlak znižamo na $1{,}00\,\mathrm{bar}$. Deli sta $-1{,}49\,\mathrm{kJ}$ in $-1{,}86\,\mathrm{kJ}$, skupaj $-3{,}34\,\mathrm{kJ}$ (vsota nezaokroženih vrednosti). Začetek in konec sta ista kot prej, dela pa je za polovico več.

:::risba graf
opis: Diagram p(V) za en mol argona pri 298 K. Izoterma pada od točke 2,48 L in 10 bar do točke 24,8 L in 1 bar. Pod njo sta pravokotnika, ki kažeta delo razširjanja v dveh korakih: prvi pri zunanjem tlaku {p} bar do prostornine {24,776/p} L, drugi pri 1 bar do 24,8 L. Skupno delo, ki ga odda plin, je {0,1*(49,551-2,4776*p-24,776/p):.2} kJ. V aplikaciji vmesni tlak spreminja drsnik.
x: 0 .. 28 | 4 | V [L]
y: 0 .. 12 | 2 | p [bar]
drsnik: p | 1 .. 10 | 0,5 | 4 | vmesni zunanji tlak v barih
pravokotnik: 2,4776; 0 .. 24,776/p; p | oranžna
pravokotnik: 24,776/p; 0 .. 24,776; 1 | zelena
f: 24,776/x | modra debelo | 2,4776 .. 24,776
točka: 2,4776; 10 | začetek | desno
točka: 24,776; 1 | konec | nad
napis: 17; 7,5 | oddano delo {0,1*(49,551-2,4776*p-24,776/p):.2} kJ | sredina
podnapis: Ploščina pravokotnikov je delo, ki ga plin odda pri vmesnem tlaku {p} bar.
:::

V aplikaciji premakni drsnik in poišči vmesni tlak, pri katerem je ploščina največja. Ta je pri $\sqrt{10}\,\mathrm{bar} \approx 3{,}2\,\mathrm{bar}$, torej pri enakih **razmerjih** tlakov v obeh korakih.

**5. V neskončno mnogo korakih.** Zunanji tlak naj bo ves čas le za neskončno malo manjši od tlaka plina. Tedaj smemo pisati $p_\mathrm{ex} = p = nRT/V$, stopnice pa se zlijejo z izotermo:

$$W_\mathrm{rev} = -\int_{V_1}^{V_2}\frac{nRT}{V}\,\mathrm{d}V = -nRT\ln\frac{V_2}{V_1}$$

Za naš argon je $W_\mathrm{rev} = -5{,}70\,\mathrm{kJ}$. **Reverzibilna** sprememba poteka prek samih ravnotežnih stanj in jo neskončno majhna sprememba pogojev obrne.

**Izrek.** Med vsemi izotermnimi razširjanji idealnega plina od $V_1$ do $V_2$ odda plin največ dela pri reverzibilnem. **Dokaz.** Bat gre navzven le, če je $p_\mathrm{ex} \le p$. Pri $\mathrm{d}V > 0$ je zato $p_\mathrm{ex}\,\mathrm{d}V \le p\,\mathrm{d}V$; seštejemo po poti in dobimo $-W \le nRT\ln(V_2/V_1)$. Enakost velja le pri $p_\mathrm{ex} = p$. $\blacksquare$

:::premisli
Plin spustimo v izpraznjeno posodo (vakuum), vse je toplotno izolirano. Tlak plina pade na polovico. Koliko dela odda idealni plin in kaj se zgodi z njegovo temperaturo?
---
Nič dela, ker je $p_\mathrm{ex} = 0$. Tudi toplote ni, zato se energija plina ne spremeni. Med delci idealnega plina ni sil, zato ostane enaka tudi temperatura (natančneje v točki 8). Padec tlaka sam po sebi torej še ne pomeni ohladitve; za to mora plin oddati delo.
:::

### Od poskusa k zakonu

**6. Sistem in stanje.** **Sistem** je del sveta, ki ga opazujemo, vse drugo je **okolica**. Zaprt sistem izmenjuje z okolico energijo, ne pa snovi; izoliran ne izmenjuje ničesar. **Funkcija stanja** je količina, katere sprememba je odvisna le od začetnega in končnega stanja. Naše tri poti povezujejo isti stanji, dela pa so $-2{,}23$; $-3{,}34$ in $-5{,}70\,\mathrm{kJ}$: **delo ni funkcija stanja**.

**7. Prvi zakon.** **Notranja energija** $U$ je vsa energija delcev v sistemu: gibanje, medmolekulske sile in kemijske vezi.

**Izrek (prvi zakon).** Za zaprt sistem, ki miruje kot celota, obstaja funkcija stanja $U$, za katero je pri vsaki spremembi

$$\Delta U = Q + W$$

Tu je $Q$ prejeta **toplota** (energija, ki prehaja zaradi razlike temperatur), $W$ pa vse prejeto delo. V izoliranem sistemu je $\Delta U = 0$. Zakon velja za reverzibilne in ireverzibilne spremembe. V starejših virih najdeš $\Delta U = Q - W$; tam je $W$ delo, ki ga sistem odda.

**8. Notranja energija idealnega plina.** Med delci idealnega plina ni sil, zato je $U$ odvisna samo od temperature. **Molarna toplotna kapaciteta pri stalni prostornini** je $C_V = \frac{1}{n}\left(\frac{\partial U}{\partial T}\right)_V$. Če je $C_V$ stalna, velja za **vsako** spremembo idealnega plina, ne le pri stalni prostornini:

$$\Delta U = nC_V\,\Delta T$$

Enoatomni plini imajo $C_V = \frac{3}{2}R$, dvoatomni pri sobni temperaturi približno $\frac{5}{2}R$. Pri izotermni spremembi je torej $\Delta U = 0$ in $Q = -W$: argon je delo plačal s toploto iz kopeli.

### Entalpija: račun za odprto čašo

Reakcije večinoma vodimo pri stalnem tlaku zraka. Tedaj del energije vedno pobere odrivanje okolice, zato uvedemo novo funkcijo stanja.

**Definicija.** **Entalpija** je $H = U + pV$.

**Izrek.** Za zaprt sistem pri stalnem tlaku ($p = p_\mathrm{ex}$), v katerem je edino delo prostorninsko, je $\Delta H = Q_p$. **Dokaz.** Pri stalnem tlaku je $\Delta H = \Delta U + p\Delta V$. Vstavimo $\Delta U = Q_p - p\Delta V$ in ostane $\Delta H = Q_p$. $\blacksquare$

Pri stalni prostornini je $W = 0$, zato je $\Delta U = Q_V$. Zaprta posoda izmeri $\Delta U$, odprta čaša $\Delta H$. Povezuje ju sprememba množine plinov v reakciji, $\Delta n_\mathrm{g}$. Iz definicije je $\Delta H = \Delta U + \Delta(pV)$. Prostornino trdnin in tekočin zanemarimo, za idealne pline je $pV = n_\mathrm{g}RT$. Če sta začetna in končna temperatura enaki, dobimo:

$$\Delta H = \Delta U + \Delta n_\mathrm{g}RT$$

**Molarna toplotna kapaciteta pri stalnem tlaku** je $C_p = \frac{1}{n}\left(\frac{\partial H}{\partial T}\right)_p$. Pri idealnem plinu je $H = U + nRT$. Odvajamo po $T$, delimo z $n$ in dobimo **Mayerjevo zvezo** $C_p - C_V = R$.

### Adiabatna sprememba

**Adiabatna** je sprememba brez izmenjave toplote, $Q = 0$. Vse delo se zato pozna na notranji energiji: $\Delta U = W$. Plin, ki se adiabatno razširja in oddaja delo, se ohlaja. Od tod ivje na ventilu.

Vrni se k argonu iz prvega poskusa in zunanji tlak počasi znižuj. Najprej napovej: kam gre energija, če valj namesto v kopeli stoji v izolaciji, in ali bat pri istem tlaku pride dlje ali manj daleč? Nato preklopi in primerjaj stolpce $Q$, $W$ in $\Delta U$.

:::skica prvi-zakon/bat
opis: Interaktivna skica. En mol argona se reverzibilno razširja z 10 bar in 298 K. Na začetku stoji valj v kopeli, tlak je znižan na 4 bar: prostornina je 6,19 L, temperatura 298 K, delo −2,27 kJ, toplota +2,27 kJ, notranja energija se ne spremeni. Učenec niža tlak do 1 bar in kopel zamenja z izolacijo. Tedaj je toplota nič: pri 4 bar ima plin 4,29 L in 207 K, pri 1 bar 9,86 L in 119 K, delo pa je enako spremembi notranje energije.
:::

**Izrek.** Za **reverzibilno adiabatno** spremembo **idealnega** plina s **stalno** $C_V$ je, z $\gamma = C_p/C_V$,

$$TV^{\gamma-1} = \text{konst.} \qquad pV^{\gamma} = \text{konst.}$$

**Izpeljava.** Iz $\mathrm{d}U = \delta W$ sledi $nC_V\,\mathrm{d}T = -\frac{nRT}{V}\,\mathrm{d}V$. Ločimo spremenljivki: $\frac{\mathrm{d}T}{T} = -\frac{R}{C_V}\frac{\mathrm{d}V}{V}$. Ker je $R/C_V = \gamma - 1$, integral da $\ln T + (\gamma-1)\ln V = \text{konst.}$ Drugo zvezo dobimo s $T = pV/(nR)$. Če v prvo zvezo namesto $V$ vstavimo $nRT/p$ in upoštevamo $(\gamma-1)/\gamma = R/C_p$, je

$$T_2 = T_1\left(\frac{p_2}{p_1}\right)^{R/C_p}$$

Pri **ireverzibilni** adiabati s stalnim $p_\mathrm{ex}$ teh zvez ne smemo uporabiti. Ostane bilanca $nC_V(T_2 - T_1) = -p_\mathrm{ex}(V_2 - V_1)$.

:::risba graf
opis: Diagram p(V) za en mol argona. Iz skupne točke 2,48 L in 10 bar padata dve krivulji do tlaka 1 bar. Izoterma pri 298 K doseže 1 bar pri 24,8 L, reverzibilna adiabata pa že pri 9,86 L, kjer je temperatura 119 K. Adiabata je strmejša in leži pod izotermo.
x: 0 .. 28 | 4 | V [L]
y: 0 .. 12 | 2 | p [bar]
f: 24,776/x | modra | 2,4776 .. 24,776
f: 45,364/x^1,66667 | oranžna debelo | 2,4776 .. 9,863
točka: 2,4776; 10 | 298 K | desno
točka: 24,776; 1 | 298 K | nad
točka: 9,863; 1 | 119 K | desno
napis: 9; 4 | izoterma | desno | modra
napis: 4,3; 1,6 | adiabata | sredina | oranžna
podnapis: Izotermno in reverzibilno adiabatno razširjanje argona z 10 bar na 1 bar
:::

:::premisli
Zakaj adiabata doseže $1\,\mathrm{bar}$ pri manjši prostornini kot izoterma, čeprav se plin obakrat razširja z istega začetka?
---
Pri izotermi kopel sproti vrača energijo, ki jo plin odda kot delo. Pri adiabati te toplote ni, plin se ohladi na $119\,\mathrm{K}$, hladnejši plin pa ima pri istem tlaku manjšo prostornino ($V = nRT/p$).
:::

**Pregled za idealni plin:**

| Sprememba | $W$ | $Q$ |
|---|---|---|
| izohorna ($V$ stalna) | $0$ | $nC_V\Delta T$ |
| izobarna ($p$ stalen) | $-p\Delta V$ | $nC_p\Delta T$ |
| izotermna, rev. | $-nRT\ln\frac{V_2}{V_1}$ | $nRT\ln\frac{V_2}{V_1}$ |
| adiabatna | $nC_V\Delta T$ | $0$ |

V vseh štirih vrsticah je $\Delta U = nC_V\Delta T$ in $\Delta H = nC_p\Delta T$.

### Kako se lotiš naloge

1. Določi sistem in zapiši, katero stanje je začetno in katero končno.
2. Preberi, kaj je stalno: prostornina, tlak, temperatura ali nič od tega, ker je posoda izolirana.
3. Vprašaj se, ali je sprememba reverzibilna. Če besedilo omenja stalen zunanji tlak ali sunkovito spremembo, računaj delo s $p_\mathrm{ex}$.
4. Najprej zapiši člen, ki je nič ($W$, $Q$ ali $\Delta U$). Iz prvega zakona nato sledi povezava med preostalima.
5. Na koncu preveri predznake: segreti plin ima $\Delta U > 0$, plin, ki odriva okolico, pa $W < 0$.

## Rešeni primeri

### Primer 1: vrenje v bioreaktorju

Kvasovke v zaprti raztegljivi vreči pretvarjajo glukozo v etanol in $\mathrm{CO_2}$. Med poskusom pri $37\,^\circ\mathrm{C}$ in stalnem zunanjem tlaku $1{,}00\,\mathrm{bar}$ se vreča napihne za $1{,}20\,\mathrm{L}$, kultura pa odda termostatu $2{,}30\,\mathrm{kJ}$ toplote. Za koliko se spremenita notranja energija in entalpija vsebine vreče?

**Podatki:** $p_\mathrm{ex} = 1{,}00\cdot10^5\,\mathrm{Pa}$, $\Delta V = 1{,}20\cdot10^{-3}\,\mathrm{m^3}$, $Q = -2300\,\mathrm{J}$ (oddana toplota), temperatura $37\,^\circ\mathrm{C}$ stalna
**Iščemo:** $\Delta U$, $\Delta H$

:::formula
$W = -p_\mathrm{ex}\Delta V$, $\quad\Delta U = Q + W$
:::

**Rešitev:**

1. Vreča odriva zrak, delo je negativno:

   $$W = -1{,}00\cdot10^5 \cdot 1{,}20\cdot10^{-3}\,\mathrm{J} = -120\,\mathrm{J}$$

2. Prvi zakon:

   $$\Delta U = -2300\,\mathrm{J} - 120\,\mathrm{J} = -2420\,\mathrm{J}$$

3. Tlak je stalen, zato je $\Delta H = Q = -2300\,\mathrm{J}$.
4. Odgovor: notranja energija se zmanjša za $2{,}42\,\mathrm{kJ}$, entalpija za $2{,}30\,\mathrm{kJ}$. Razlika je šla za napihovanje vreče.

### Primer 2: cink v odprti in zaprti posodi

V odprti čaši pri $298\,\mathrm{K}$ v presežku solne kisline raztopimo $5{,}00\,\mathrm{g}$ cinka ($M = 65{,}38\,\mathrm{g/mol}$): $\mathrm{Zn + 2\,HCl \to ZnCl_2 + H_2}$. Ko se zmes vrne na začetno temperaturo, je oddala $11{,}77\,\mathrm{kJ}$ toplote. Koliko toplote bi oddala v zaprti jekleni posodi?

**Podatki:** $m = 5{,}00\,\mathrm{g}$, $M = 65{,}38\,\mathrm{g/mol}$, $T = 298\,\mathrm{K}$, $Q_p = -11{,}77\,\mathrm{kJ}$, na mol cinka nastane $1\,\mathrm{mol}$ plina $\mathrm{H_2}$
**Iščemo:** $Q_V$

:::formula
$Q_V = \Delta U = \Delta H - \Delta n_\mathrm{g}RT$, $\quad\Delta H = Q_p$
:::

**Rešitev:**

1. Množina vodika je enaka množini cinka:

   $$\Delta n_\mathrm{g} = \frac{5{,}00}{65{,}38}\,\mathrm{mol} \approx 0{,}0765\,\mathrm{mol}$$

2. Delo ob odrivanju zraka:

   $$W = -\Delta n_\mathrm{g}RT = -0{,}0765 \cdot 8{,}314 \cdot 298\,\mathrm{J} \approx -190\,\mathrm{J}$$

3. Notranja energija:

   $$\Delta U = Q_p + W = -11{,}77\,\mathrm{kJ} - 0{,}19\,\mathrm{kJ} = -11{,}96\,\mathrm{kJ}$$

4. V zaprti posodi dela ni, zato je $Q_V = \Delta U = -11{,}96\,\mathrm{kJ}$.
5. Odgovor: zaprta posoda bi oddala $11{,}96\,\mathrm{kJ}$. Manjkajočih $0{,}19\,\mathrm{kJ}$ iz uvodne čaše je vodik porabil za odrivanje zraka.

### Primer 3: tlačni preskus posode (izpitna raven)

Posodo s prostornino $0{,}200\,\mathrm{m^3}$ preskušajo z dušikom pri $5{,}00\,\mathrm{bar}$ in $300\,\mathrm{K}$. Varnostni inženir oceni energijo, ki se sprosti, če posoda poči in se plin adiabatno razširi do $1{,}00\,\mathrm{bar}$. Izračunaj končno temperaturo in delo za (a) reverzibilno razširjanje, ki da zgornjo mejo, in (b) razširjanje proti stalnemu tlaku $1{,}00\,\mathrm{bar}$.

**Podatki:** $V_1 = 0{,}200\,\mathrm{m^3}$, $p_1 = 5{,}00\cdot10^5\,\mathrm{Pa}$, $T_1 = 300\,\mathrm{K}$, $p_2 = p_\mathrm{ex} = 1{,}00\cdot10^5\,\mathrm{Pa}$, idealni plin, $C_V = \frac{5}{2}R$, $C_p = \frac{7}{2}R$
**Iščemo:** $T_2$ in $W$ v obeh primerih

:::formula
Obakrat: $Q = 0$, $W = \Delta U = nC_V(T_2 - T_1)$

(a) $T_2 = T_1\left(\dfrac{p_2}{p_1}\right)^{R/C_p}$

(b) $nC_V(T_2 - T_1) = -p_\mathrm{ex}(V_2 - V_1)$
:::

**Rešitev:**

1. Namesto $n$ izračunamo produkt

   $$nR = \frac{p_1V_1}{T_1} = \frac{5{,}00\cdot10^5 \cdot 0{,}200}{300}\,\mathrm{J/K} \approx 333{,}3\,\mathrm{J/K}$$

2. (a) Eksponent je $R/C_p = 2/7$:

   $$T_2 = 300\,\mathrm{K}\cdot 0{,}200^{2/7} \approx 189{,}4\,\mathrm{K}$$

3. Delo v primeru (a):

   $$W_a = \frac{5}{2} \cdot 333{,}3 \cdot (189{,}4 - 300)\,\mathrm{J} \approx -92{,}2\,\mathrm{kJ}$$

4. (b) V bilanco vstavimo $V = nRT/p$ in krajšamo z $nR$:

   $$\frac{5}{2}(T_2 - T_1) = -\left(T_2 - T_1\frac{p_2}{p_1}\right)$$

5. Zberemo člene s $T_2$: $\frac{7}{2}T_2 = \left(\frac{5}{2} + 0{,}200\right)T_1$, torej $T_2 = \frac{2{,}7}{3{,}5}\cdot 300\,\mathrm{K} \approx 231{,}43\,\mathrm{K}$.
6. Delo v primeru (b):

   $$W_b = \frac{5}{2} \cdot 333{,}3 \cdot (231{,}43 - 300)\,\mathrm{J} \approx -57{,}1\,\mathrm{kJ}$$

7. Odgovor: (a) $189\,\mathrm{K}$ in največ $92\,\mathrm{kJ}$ oddanega dela, (b) $231\,\mathrm{K}$ in $57\,\mathrm{kJ}$. Zgornja meja ustreza približno $20\,\mathrm{g}$ TNT, zato posode raje preskušajo z vodo: ta se skoraj ne stisne in ob počenju odda zelo malo dela.

### Primer 4: zdaj ti – zrak za oblaganje tablet

Kompresor v farmacevtskem obratu dobavlja zrak za razprševanje obloge na tablete. Na vsakih $10{,}0\,\mathrm{mol}$ zraka ga izotermno in reverzibilno stisne pri $295\,\mathrm{K}$ z $1{,}00$ na $7{,}00\,\mathrm{bar}$. Koliko toplote mora odvesti hladilna voda?

**Podatki:** $n = 10{,}0\,\mathrm{mol}$, $T = 295\,\mathrm{K}$, $p_1 = 1{,}00\,\mathrm{bar}$, $p_2 = 7{,}00\,\mathrm{bar}$, idealni plin, upoštevamo samo stiskanje
**Iščemo:** $Q$

:::formula
$W = -nRT\ln\dfrac{V_2}{V_1} = nRT\ln\dfrac{p_2}{p_1}$, $\quad\Delta U = 0$
:::

**Rešitev:**

1. Pri stalni temperaturi je $V_2/V_1 = p_1/p_2$, zato se ulomek v logaritmu obrne.
2. Najprej produkt:

   $$nRT = 10{,}0 \cdot 8{,}314 \cdot 295\,\mathrm{J} \approx 24{,}53\,\mathrm{kJ}$$

3. Izračunaj delo in iz prvega zakona toploto.

:::premisli
Kolikšni sta $W$ in $Q$ in kakšna predznaka imata?
---
$$W = 24{,}53\,\mathrm{kJ} \cdot \ln 7{,}00 \approx +47{,}7\,\mathrm{kJ}$$

(plin delo prejme). Ker je $\Delta U = 0$, je $Q = -47{,}7\,\mathrm{kJ}$: hladilna voda mora odvesti $47{,}7\,\mathrm{kJ}$, prav toliko, kolikor je vložil kompresor.
:::

## Pogoste napake

- **Tlak plina namesto zunanjega tlaka.** Pri sunkovitem razširjanju nekateri računajo $W = -\int p\,\mathrm{d}V$ s tlakom plina, ker je »to tlak v valju«. Delo na meji določa sila okolice, torej $p_\mathrm{ex}$. Tlaka smeš zamenjati le pri reverzibilni spremembi.
- **Adiabatno pomeni isto kot izotermno.** Sklep »ni toplote, torej se temperatura ne spremeni« je napačen: temperaturo spremeni tudi delo. Pri adiabati je $Q = 0$, pri izotermi idealnega plina $\Delta U = 0$.
- **$pV^\gamma$ za vsako adiabato.** Zveza je izpeljana z $p_\mathrm{ex} = p$. Pri razširjanju proti stalnemu tlaku uporabi energijsko bilanco (Primer 3b), sicer dobiš prenizko temperaturo.
- **Obrnjen predznak dela.** Kdor zapiše $W = +p_\mathrm{ex}\Delta V$ in ga sešteje s $Q$, meša dva dogovora. Preveri z vprašanjem: ali je sistem energijo prejel? Razširjanje jo oddaja, zato minus.
- **$\Delta U = nC_V\Delta T$ samo pri stalni prostornini.** Pri idealnem plinu zveza velja vedno, ker je $U$ odvisna le od $T$. Na stalno prostornino je vezano $Q = nC_V\Delta T$.

## Povzetek

- **Prvi zakon:** sprememba notranje energije zaprtega sistema je vsota prejete toplote in prejetega dela.

$$\Delta U = Q + W$$

- **Delo** pri razširjanju določa zunanji tlak: $\delta W = -p_\mathrm{ex}\,\mathrm{d}V$. Pri izotermnem razširjanju med istima stanjema plin odda največ dela po reverzibilni poti.
- $U$ in $H$ sta **funkciji stanja**, $Q$ in $W$ sta odvisna od poti.
- **Zaprta posoda** meri $Q_V = \Delta U$, **odprta čaša** $Q_p = \Delta H$.

$$\Delta H = \Delta U + \Delta n_\mathrm{g}RT$$

- **Idealni plin:** $\Delta U = nC_V\Delta T$ in $\Delta H = nC_p\Delta T$ za vsako spremembo; $C_p - C_V = R$.
- **Izotermno:** $\Delta U = 0$, $Q = -W$.
- **Adiabatno:** $Q = 0$, $\Delta U = W$; $pV^\gamma$ je stalen le pri reverzibilni spremembi.

## Za izpit

Znati moraš povedati:

- prvi zakon z dogovorom o predznakih in razliko med funkcijo stanja in količino, odvisno od poti;
- definicijo reverzibilne spremembe in dokaz, da je takrat oddano izotermno delo največje;
- definicijo entalpije, dokaz $\Delta H = Q_p$ in njegove pogoje;
- izpeljavi Mayerjeve zveze in enačbe reverzibilne adiabate;
- zakaj enačbe adiabate ne veljajo za ireverzibilno razširjanje.

### Naloga 1

En mol enoatomnega idealnega plina ($C_V = \frac{3}{2}R$) opravi reverzibilno krožno spremembo. Iz stanja A ($300\,\mathrm{K}$; $1{,}00\,\mathrm{bar}$) ga izohorno segrejemo do B ($600\,\mathrm{K}$), nato izotermno razširimo do C ($1{,}00\,\mathrm{bar}$) in izobarno ohladimo nazaj v A. Za vsako stopnjo določi $Q$, $W$, $\Delta U$ in $\Delta H$. Koliko dela odda plin v enem krogu?

**Rešitev:**

1. **A → B.** $W = 0$.

   $$\Delta U = Q = \frac{3}{2} \cdot 8{,}314 \cdot 300\,\mathrm{J} \approx 3741\,\mathrm{J},$$

   $$\Delta H = \frac{5}{2} \cdot 8{,}314 \cdot 300\,\mathrm{J} \approx 6236\,\mathrm{J}$$

   Tlak se podvoji na $2{,}00\,\mathrm{bar}$.
2. **B → C.** $\Delta U = \Delta H = 0$. Tlak pade na polovico, prostornina se podvoji:

   $$W = -8{,}314 \cdot 600 \cdot \ln 2\,\mathrm{J} \approx -3458\,\mathrm{J},$$

   $Q = +3458\,\mathrm{J}$.
3. **C → A.** $Q = \Delta H = -6236\,\mathrm{J}$, $\Delta U = -3741\,\mathrm{J}$. Delo je

   $$W = -p\Delta V = -nR\Delta T = 8{,}314 \cdot 300\,\mathrm{J} \approx 2494\,\mathrm{J}$$

4. **Preskus.** Vsota $\Delta U$ in vsota $\Delta H$ sta nič, kot mora biti pri funkcijah stanja. Skupno delo je

   $$W = -3458\,\mathrm{J} + 2494\,\mathrm{J} = -964\,\mathrm{J},$$

   skupna toplota

   $$Q = 3741\,\mathrm{J} + 3458\,\mathrm{J} - 6236\,\mathrm{J} = 963\,\mathrm{J}$$

   (razlika $1\,\mathrm{J}$ je posledica zaokroževanja).
5. Odgovor: plin v krogu odda približno $964\,\mathrm{J}$ dela in neto prejme enako toplote.

### Naloga 2

Pri ekstrakciji učinkovin iz rastlin uporabljajo stisnjen $\mathrm{CO_2}$. En mol $\mathrm{CO_2}$ se pri $310\,\mathrm{K}$ izotermno in reverzibilno razširi z $0{,}500\,\mathrm{L}$ na $10{,}0\,\mathrm{L}$. Velja van der Waalsova enačba z $a = 0{,}364\,\mathrm{Pa\,m^6\,mol^{-2}}$ in $b = 4{,}27\cdot10^{-5}\,\mathrm{m^3/mol}$, zanjo pa $\left(\frac{\partial U}{\partial V}\right)_T = \frac{n^2a}{V^2}$. Izpelji izraz za delo ter izračunaj $W$, $\Delta U$ in $Q$. Primerjaj z idealnim plinom.

**Rešitev:**

1. Tlak je $p = \frac{nRT}{V - nb} - \frac{n^2a}{V^2}$. Integriramo $W = -\int p\,\mathrm{d}V$ po členih:

$$W = -nRT\ln\frac{V_2 - nb}{V_1 - nb} - n^2a\left(\frac{1}{V_2} - \frac{1}{V_1}\right)$$

2. Prvi člen:

   $$\ln\frac{10{,}0 - 0{,}0427}{0{,}500 - 0{,}0427} \approx 3{,}081,$$

   torej

   $$-8{,}314 \cdot 310 \cdot 3{,}081\,\mathrm{J} \approx -7941\,\mathrm{J}$$

3. Drugi člen:

   $$-0{,}364 \cdot (100 - 2000)\,\mathrm{J} \approx 692\,\mathrm{J}$$

4. Delo:

   $$W = -7941\,\mathrm{J} + 692\,\mathrm{J} = -7249\,\mathrm{J}$$

5. Notranja energija:

   $$\Delta U = \int \frac{n^2a}{V^2}\,\mathrm{d}V = -n^2a\left(\frac{1}{V_2} - \frac{1}{V_1}\right) \approx 692\,\mathrm{J}$$

6. Toplota:

   $$Q = \Delta U - W = 692\,\mathrm{J} + 7249\,\mathrm{J} = 7941\,\mathrm{J}$$

7. Idealni plin bi imel $\Delta U = 0$ in

   $$W = -8{,}314 \cdot 310 \cdot \ln 20{,}0\,\mathrm{J} \approx -7721\,\mathrm{J}$$

8. Odgovor: $W \approx -7{,}25\,\mathrm{kJ}$, $\Delta U \approx 0{,}69\,\mathrm{kJ}$, $Q \approx 7{,}94\,\mathrm{kJ}$. Realni plin odda manj dela, ker del toplote porabi za razmikanje molekul, ki se privlačijo. Pri realnem plinu »izotermno« ne pomeni $\Delta U = 0$.

### Naloga 3

Biokemik sežge glukozo v kalorimetrični bombi (zaprti jekleni posodi s kisikom):

$$\mathrm{C_6H_{12}O_6(s) + 6\,O_2(g) \to 6\,CO_2(g) + 6\,H_2O(l)}$$

(a) Natančno navedi, katero funkcijo stanja meri bomba, in to dokaži. (b) Izpelji zvezo med $\Delta H$ in $\Delta U$ za reakcijo s plini. (c) Utemelji, ali je treba izmerjeno vrednost za glukozo popraviti, da dobimo $\Delta H$.

**Rešitev:**

1. (a) Bomba meri $\Delta U$. Prostornina je stalna, zato je prostorninsko delo $W = -\int p_\mathrm{ex}\,\mathrm{d}V = 0$. Če drugega dela ni, prvi zakon da $\Delta U = Q_V$.
2. (b) Iz definicije $H = U + pV$ sledi $\Delta H = \Delta U + \Delta(pV)$. Prostornino trdnin in tekočin zanemarimo, za pline vzamemo $pV = n_\mathrm{g}RT$. Pri enaki začetni in končni temperaturi je $\Delta H = \Delta U + \Delta n_\mathrm{g}RT$.
3. (c) Šteje samo plin: $\Delta n_\mathrm{g} = 6 - 6 = 0$. Voda je tekoča, zato je ne štejemo.
4. Odgovor: pri glukozi je v tem približku $\Delta H = \Delta U$ in popravek ni potreben. Pri maščobah, ki porabijo več kisika, kot nastane $\mathrm{CO_2}$, je $\Delta n_\mathrm{g} < 0$ in popravek je potreben.

## Drugače: Z analogijo

Predstavljaj si akumulacijsko jezero. **Gladina** je notranja energija. Voda priteče po **reki** (toplota) ali pade kot **dež** (delo), po istih dveh poteh tudi odteče ali izhlapi.

- Ko je voda v jezeru, ne moreš vprašati, koliko je je od dežja. Enako v plinu ni »shranjene toplote« ali »shranjenega dela«; shranjena je le energija.
- Isto spremembo gladine dosežeš z veliko dežja in malo reke ali obratno. Zato $\Delta U$ določata začetek in konec, $Q$ in $W$ pa pot.
- Zaprta zapornica na reki je adiabatna stena: gladina se še vedno spreminja zaradi dežja.
- Izotermno razširjanje idealnega plina je jezero s stalno gladino: kolikor vode priteče po reki, toliko je izhlapi.

Primerjava odpove pri temperaturi: gladino jezera vidiš naravnost, notranje energije pa iz same temperature ne moreš razbrati, ker je pri realnih snoveh odvisna tudi od prostornine in agregatnega stanja. Led in voda pri $0\,^\circ\mathrm{C}$ imata isto temperaturo in različno notranjo energijo.

## Drugače: Bolj natančno

**Popolni in nepopolni diferenciali.** Notranja energija ima popolni diferencial, zato je njen integral po vsaki sklenjeni poti nič: $\oint \mathrm{d}U = 0$. Za delo in toploto to ne velja; v Nalogi 1 je $\oint \delta W = -964\,\mathrm{J}$. Zato pišemo $\delta$ namesto $\mathrm{d}$ in nikoli $\Delta Q$ ali $\Delta W$.

**Razlika toplotnih kapacitet.** Za poljubno snov je

$$C_p - C_V = \left[p + \left(\frac{\partial U_\mathrm{m}}{\partial V_\mathrm{m}}\right)_T\right]\left(\frac{\partial V_\mathrm{m}}{\partial T}\right)_p$$

Pri idealnem plinu je prvi odvod nič, drugi pa $R/p$, in ostane Mayerjeva zveza. Pri trdninah je raztezek majhen, razlika pa prav tako večinoma majhna; pri tekočinah, ki se s segrevanjem bolj raztezajo, je že opazna.

**Od kod vemo, da je $U$ idealnega plina odvisna le od $T$?** Joule je plin spustil v izpraznjeno posodo, potopljeno v vodo, in spremembe temperature ni zaznal. Ker je bilo $Q = 0$ in $W = 0$, je sklepal, da se $U$ s prostornino ne spremeni. Natančnejši poskusi pri realnih plinih pokažejo majhno ohladitev: molekule se razmaknejo in pri tem premagujejo privlak, kar v Nalogi 2 opisuje člen z $a$.

**Drugo delo.** Prvi zakon vključuje vsako delo, tudi električno v galvanskem členu ali delo površinske napetosti. Izrek $\Delta H = Q_p$ takrat ne velja več: pri stalnem tlaku je $\Delta H = Q_p + W_\mathrm{drugo}$.

## Drugače: Uporaba v stroki

**Stabilnost beljakovin in zdravil.** Diferenčni kalorimeter primerja toploto, ki jo med segrevanjem prejmeta vzorec in slepi vzorec pri stalnem tlaku. Ploščina vrha v krivulji je zato entalpija razvitja beljakovine ali taljenja učinkovine.

**Kovinski prahovi.** Pri plinski atomizaciji curek argona razbije talino v kapljice za 3D-tisk. Plin se v šobi skoraj adiabatno razširi, ohladi in pospeši: notranja energija in delo tlaka se pretvorita v kinetično energijo curka.

**Analizatorji krvi.** Občutljive reakcije vodijo pri $37\,^\circ\mathrm{C}$. Termostat mora sproti odvesti prav toliko toplote, kot je reakcija odda, sicer se temperatura in z njo hitrost encimske reakcije spremenita.

## Preveri se

? Isto količino učinkovine topimo pri stalnem tlaku. Prvič se raztopi sama od sebe, drugič raztopino ves čas meša motorček. Začetno in končno stanje sta enaki. Katera količina je v obeh poskusih zagotovo enaka?
- oddana toplota $Q$
~ Toplota je odvisna od poti: motorček sistemu dovaja delo, zato mora ta oddati več toplote.
- prejeto delo $W$
~ Delo je odvisno od poti; prav v tem se poskusa razlikujeta.
+ sprememba notranje energije $\Delta U$
- nobena, ker sta poti različni
~ Od poti nista odvisni funkciji stanja $U$ in $H$. Različni poti spremenita le $Q$ in $W$.
> $U$ je funkcija stanja. Vsota $Q + W$ je v obeh poskusih enaka, čeprav sta posamezna člena različna.

? Plin se izotermno razširi z istega začetka do istega konca na štiri načine. Razvrsti jih od najmanj do največ dela, ki ga plin **odda**.
1. razširjanje v vakuum
2. en korak proti stalnemu končnemu tlaku
3. dva koraka: najprej proti vmesnemu, nato proti končnemu tlaku
4. reverzibilno razširjanje
> Večji ko je zunanji tlak med potjo, več dela plin odda. V vakuumu je $p_\mathrm{ex} = 0$, pri reverzibilni spremembi pa je zunanji tlak vedno največji možen, skoraj enak tlaku plina.

? Dušik v izolirani posodi se razširi do $1\,\mathrm{bar}$. Kaj se zgodi s končno temperaturo, če se namesto reverzibilno razširi sunkovito proti stalnemu tlaku $1\,\mathrm{bar}$?
- Je enaka, ker je obakrat $Q = 0$.
~ $Q = 0$ pove le, da je $\Delta U = W$. Delo je v obeh primerih različno, zato tudi temperatura.
- Je nižja, ker je sunkovito razširjanje hitrejše.
~ O temperaturi ne odloča hitrost, ampak oddano delo. Sunkovito razširjanje ga odda manj.
+ Je višja, ker plin odda manj dela.
- Ostane enaka začetni, ker brez toplote ni spremembe temperature.
~ To velja le pri razširjanju v vakuum. Tu plin odriva okolico in delo plača z notranjo energijo.
> Pri adiabatni spremembi je $nC_V\Delta T = W$. Proti stalnemu nizkemu tlaku plin odda manj dela, zato se manj ohladi (v Primeru 3 na $231\,\mathrm{K}$ namesto na $189\,\mathrm{K}$).

? Diagram kaže pot plina v batu dozirne naprave: A → B → C. Koliko dela **prejme** plin na vsej poti? Vpiši v joulih, s predznakom.
:::risba graf
opis: Diagram p(V). Točka A je pri 2 L in 4 bar, točka B pri 6 L in 4 bar, točka C pri 6 L in 1 bar. Pot gre vodoravno od A do B in nato navpično navzdol od B do C.
x: 0 .. 8 | 1 | V [L]
y: 0 .. 5 | 1 | p [bar]
puščica: 2; 4 -> 6; 4 | | nad | modra debelo
puščica: 6; 4 -> 6; 1 | | desno | modra debelo
točka: 2; 4 | A | nad
točka: 6; 4 | B | nad
točka: 6; 1 | C | desno
:::
= -1600 J | 10
~ 1600 J | Velikost je prava, predznak pa ne: plin se razširja, zato delo odda in je prejeto delo negativno.
~ -400 J | Vzel si končni tlak 1 bar. Med razširjanjem od A do B je tlak 4 bar.
~ -1000 J | To je ploščina pod daljico od A do C. Pot gre prek B, delo pa je odvisno od poti.
~ -16 J | Zmnožil si bare in litre brez pretvorbe: 1 bar · 1 L = 100 J.
> Od A do B je $W = -4\cdot10^5 \cdot 4\cdot10^{-3}\,\mathrm{J} = -1600\,\mathrm{J}$, od B do C se prostornina ne spremeni in dela ni.

? V peči pri $1100\,\mathrm{K}$ žgemo apnenec za keramiko: $\mathrm{CaCO_3(s) \to CaO(s) + CO_2(g)}$, $\Delta H = 170{,}0\,\mathrm{kJ}$ na mol. Kolikšna je $\Delta U$ na mol? Vpiši v kJ na eno decimalko.
= 160,9 kJ | 0,1
~ 179,1 kJ | Člen $\Delta n_\mathrm{g}RT$ si prištel. Ker je $\Delta H = \Delta U + \Delta n_\mathrm{g}RT$, ga moraš odšteti.
~ 170,0 kJ | Nastane plin, ki odriva okolico, zato $\Delta U$ in $\Delta H$ nista enaki.
> $\Delta n_\mathrm{g} = 1$, torej $\Delta U = 170{,}0\,\mathrm{kJ} - 8{,}314\cdot10^{-3} \cdot 1100\,\mathrm{kJ} \approx 160{,}9\,\mathrm{kJ}$. Razliko porabi $\mathrm{CO_2}$ za odrivanje okolice.

:::simboli
U | notranja energija | \Delta U = Q + W | J | funkcija stanja
H | entalpija | H = U + pV | J | funkcija stanja
\delta | majhen prispevek, odvisen od poti | | | $\delta W$, $\delta Q$; ni popolni diferencial
\Delta U | sprememba notranje energije | \Delta U = Q + W | J
\Delta H | sprememba entalpije | \Delta H = \Delta U + \Delta(pV) | J | pri stalnem tlaku enaka $Q_p$
Q | prejeta toplota | Q = \Delta U - W | J | negativna, če jo sistem odda
Q_p | toplota pri stalnem tlaku | Q_p = \Delta H | J
Q_V | toplota pri stalni prostornini | Q_V = \Delta U | J
W | prejeto delo | \delta W = -p_\mathrm{ex}\,\mathrm{d}V | J | negativno pri razširjanju
W_\mathrm{rev} | delo pri reverzibilni izotermni spremembi | W_\mathrm{rev} = -nRT\ln\frac{V_2}{V_1} | J
W_\mathrm{drugo} | delo, ki ni prostorninsko | | J | npr. električno
p | tlak plina | p = \frac{nRT}{V} | Pa
p_\mathrm{ex} | zunanji tlak | | Pa | tlak okolice na bat
p_1, p_2 | začetni in končni tlak | | Pa
V | prostornina | V = \frac{nRT}{p} | m^3
V_1, V_2 | začetna in končna prostornina | | m^3
T | absolutna temperatura | | K
T_1, T_2 | začetna in končna temperatura | | K
n | množina snovi | | mol
\Delta n_\mathrm{g} | sprememba množine plinov v reakciji | | mol | trdnin in tekočin ne štejemo
R | splošna plinska konstanta | | J\,mol^{-1}\,K^{-1} | $8{,}314$
C_V | molarna toplotna kapaciteta pri stalni prostornini | C_V = \frac{1}{n}\left(\frac{\partial U}{\partial T}\right)_V | J\,mol^{-1}\,K^{-1}
C_p | molarna toplotna kapaciteta pri stalnem tlaku | C_p = \frac{1}{n}\left(\frac{\partial H}{\partial T}\right)_p | J\,mol^{-1}\,K^{-1} | pri idealnem plinu $C_V + R$
\gamma | razmerje toplotnih kapacitet | \gamma = \frac{C_p}{C_V} | –
A | ploščina bata | | m^2 | v Nalogi 1 oznaka stanja
x | premik bata | | m
a | van der Waalsova konstanta privlaka | | Pa\,m^6\,mol^{-2}
b | van der Waalsova lastna prostornina | | m^3/mol
U_\mathrm{m} | molarna notranja energija | U_\mathrm{m} = \frac{U}{n} | J/mol
V_\mathrm{m} | molarna prostornina | V_\mathrm{m} = \frac{V}{n} | m^3/mol
:::

<<RACUN
vrednost: 8.314*298/(10*10^5)*1000 | 2.48
vrednost: -10^5*8.314*298*(1/10^5-1/10^6) | -2230
vrednost: -4*10^5*8.314*298*(1/(4*10^5)-1/10^6)-10^5*8.314*298*(1/10^5-1/(4*10^5)) | -3345
vrednost: -8.314*298*ln(10) | -5705
vrednost: 298*0.1^0.4 | 118.6
vrednost: -2300-120 | -2420
vrednost: 5.00/65.38 | 0.0765
vrednost: -5.00/65.38*8.314*298 | -189
vrednost: 300*0.2^(2/7) | 189.4
vrednost: 2.5*10^5/300*(300*0.2^(2/7)-300)/1000 | -92.2
resi: 2.5*(x-300)=-(x-300*0.2) | x | 1620/7
vrednost: 2.5*10^5/300*(1620/7-300)/1000 | -57.1
vrednost: 10*8.314*295*ln(7)/1000 | 47.7
vrednost: 1.5*8.314*300 | 3741
vrednost: 2.5*8.314*300 | 6236
vrednost: -8.314*600*ln(2)+8.314*300 | -963
vrednost: -8.314*310*ln(9.9573/0.4573)-0.364*(100-2000) | -7248
vrednost: -8.314*310*ln(20) | -7721
integral: n*R*T/(V-n*b)-n^2*a/V^2 | V | n*R*T*ln(V-n*b)+n^2*a/V
vrednost: 170-0.008314*1100 | 160.9
kemija: Zn + 2 HCl -> ZnCl2 + H2
kemija: C6H12O6 + 6 O2 -> 6 CO2 + 6 H2O
kemija: CaCO3 -> CaO + CO2
>>
