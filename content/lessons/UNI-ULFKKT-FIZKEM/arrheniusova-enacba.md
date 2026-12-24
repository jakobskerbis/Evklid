---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

»Zdravilo je bilo en dan na $35$ namesto na $25\,^\circ\mathrm{C}$. Nič hudega: pri $10\,^\circ\mathrm{C}$ več se vsaka reakcija podvoji, ker je trkov dvakrat več.« Tako sošolec na praksi v lekarni pomiri pacienta.

V izjavi sta dve trditvi. Prva govori o tem, **koliko** se reakcija pospeši, druga o tem, **zakaj**. Obe sta napačni. Za prvo potrebujemo meritve in Arrheniusovo enačbo, za drugo teorijo trkov. Na koncu boš znal iz nekajtedenskega poskusa pri povišani temperaturi napovedati rok uporabnosti pri sobni.

## Razlaga

### Kaj povedo meritve

Učinkovina v raztopini razpada po reakciji prvega reda. Tabela kaže konstanto hitrosti $k$ pri štirih temperaturah. Podatki so zgledni: izbrani so za učenje in ne opisujejo določenega zdravila.

| $t$ [°C] | $k$ [$10^{-3}\,\mathrm{dan^{-1}}$] | glede na prejšnjo |
|---|---|---|
| 25 | 1,20 | |
| 35 | 3,65 | 3,04-krat |
| 45 | 10,4 | 2,84-krat |
| 55 | 27,6 | 2,66-krat |

Faktor ni $2$ in niti ni stalen. Pravilo o podvojitvi torej pri tej učinkovini odpove že v prvi vrstici.

:::premisli
Napovej: ali bo faktor od $55$ do $65\,^\circ\mathrm{C}$ večji, enak ali manjši od $2{,}66$? Kaj to pove o krivulji $k(T)$: je navadna eksponentna funkcija temperature?
---
Manjši, približno $2{,}5$. Eksponentna funkcija $e^{cT}$ bi pri enakih korakih dala vedno enak faktor. Tu se faktor manjša, zato $T$ v eksponentu ne nastopa v prvi potenci.
:::

Poskusimo z drugo spremenljivko. Izračunamo $\ln k$ ($k$ v $\mathrm{dan^{-1}}$) in obratno vrednost absolutne temperature:

| $1000\,\mathrm{K}/T$ | $\ln k$ |
|---|---|
| 3,354 | −6,725 |
| 3,245 | −5,613 |
| 3,143 | −4,570 |
| 3,047 | −3,591 |

Med katerimakoli sosednjima vrsticama je količnik sprememb enak: $\ln k$ se zmanjša za približno $10{,}2$, ko se $1000\,\mathrm{K}/T$ poveča za $1$. Točke ležijo na premici.

:::risba graf
opis: Arrheniusov graf. Vodoravno je 1000 K deljeno s temperaturo, od 2,9 do 3,5, navpično naravni logaritem konstante hitrosti od −9 do −2. Štiri meritve pri 3,354; 3,245; 3,143 in 3,047 ležijo na padajoči premici z naklonom −10,2. Višje temperature so levo.
x: 2,9 .. 3,5 | 0,1 | 1000 K/T
y: -9 .. -2 | 1 | ln k
f: -6,7254 - 10,2237*(x - 3,35402) | modra debelo | 2,95 .. 3,48
točka: 3,354; -6,725 | 25 °C | desno
točka: 3,245; -5,613 | 35 °C | desno
točka: 3,143; -4,570 | 45 °C | desno
točka: 3,047; -3,591 | 55 °C | desno
podnapis: Levo je toplo, desno hladno; strmina premice pove aktivacijsko energijo.
:::

### Arrheniusova enačba

**Definicija.** Reakcija se vede po Arrheniusu, če na obravnavanem območju temperatur velja

$$k = A\,e^{-E_\mathrm{a}/(RT)}$$

s stalnima $A$ in $E_\mathrm{a}$. **Predeksponentni faktor** $A$ ima enako enoto kot $k$. **Aktivacijska energija** $E_\mathrm{a}$ ima enoto $\mathrm{J/mol}$, $T$ je absolutna temperatura.

Logaritem ($k$ in $A$ delimo z isto enoto) da enačbo premice iz grafa:

$$\ln k = \ln A - \frac{E_\mathrm{a}}{R}\cdot\frac{1}{T}$$

Naklon je $-E_\mathrm{a}/R$, odsek pri $1/T = 0$ pa $\ln A$. Naklon našega grafa je $-1{,}022\cdot 10^{4}\,\mathrm{K}$, zato je

$$E_\mathrm{a} = 8{,}314 \cdot 10\,224 = 85\,000\,\mathrm{J/mol}.$$

Kadar graf ni povsem raven, potrebujemo definicijo, ki velja pri eni sami temperaturi.

**Definicija (splošna).** Aktivacijska energija pri temperaturi $T$ je

$$E_\mathrm{a} = RT^2\,\frac{\mathrm{d}\ln k}{\mathrm{d}T}$$

Pri stalnih $A$ in $E_\mathrm{a}$ se ujema s prvo: $\frac{\mathrm{d}}{\mathrm{d}T}\left(-\frac{E_\mathrm{a}}{RT}\right) = \frac{E_\mathrm{a}}{RT^2}$.

**Izpeljava (dve temperaturi).** Pogoj: $E_\mathrm{a}$ je med $T_1$ in $T_2$ stalna. Ločimo spremenljivki in integriramo:

$$\int_{k_1}^{k_2}\mathrm{d}\ln k = \frac{E_\mathrm{a}}{R}\int_{T_1}^{T_2}\frac{\mathrm{d}T}{T^2}$$

$$\ln\frac{k_2}{k_1} = -\frac{E_\mathrm{a}}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$$

Oblika je enaka kot pri van 't Hoffovi enačbi, le da namesto ravnotežne konstante nastopa konstanta hitrosti.

Zdaj lahko presodimo prvo trditev. Od $25$ do $35\,^\circ\mathrm{C}$ se hitrost podvoji le, če je $E_\mathrm{a} = \frac{R\ln 2}{1/T_1 - 1/T_2} \approx 53\,\mathrm{kJ/mol}$. Pri $85\,\mathrm{kJ/mol}$ se potroji, pri $120\,\mathrm{kJ/mol}$ skoraj popeteri.

### Kaj aktivacijska energija pomeni

Reaktanti morajo na poti do produktov čez energijski prag. Vrh poti imenujemo **prehodno stanje**: stare vezi se še niso povsem pretrgale, nove še niso povsem nastale.

:::risba graf
opis: Energijski profil eksotermne reakcije. Reaktanti so pri 0, prehodno stanje pri 80, produkti pri −40 kJ/mol. Polna krivulja je pot brez katalizatorja. Črtkana krivulja s katalizatorjem ima vrh pri 50 kJ/mol, začetek in konec sta enaka.
x: 0 .. 2 | 1 | potek reakcije
y: -60 .. 100 | 20 | energija [kJ/mol]
oznake: ne
oznakay: 0 | 0
oznakay: 80 | 80
oznakay: 50 | 50
oznakay: -40 | −40
f: 40 - 40*cos(pi*x) | modra debelo | 0 .. 1
f: 20 + 60*cos(pi*(x-1)) | modra debelo | 1 .. 2
f: 25 - 25*cos(pi*x) | oranžna črtkano | 0 .. 1
f: 5 + 45*cos(pi*(x-1)) | oranžna črtkano | 1 .. 2
napis: 0,3; -14 | reaktanti | sredina
napis: 1,7; -52 | produkti | sredina
napis: 1; 90 | prehodno stanje | sredina
napis: 1; 38 | s katalizatorjem | sredina
:::

Višina praga z leve je približno $E_\mathrm{a}$ reakcije v desno ($80\,\mathrm{kJ/mol}$), z desne pa $E_\mathrm{a}'$ obratne reakcije ($120\,\mathrm{kJ/mol}$).

**Trditev.** Za povratno elementarno reakcijo v razredčeni raztopini je

$$E_\mathrm{a} - E_\mathrm{a}' = \Delta_\mathrm{r}H^\circ.$$

**Dokaz.** V ravnotežju sta hitrosti v obe smeri enaki, zato je $K = k/k'$ (enote uredimo s standardno koncentracijo). Logaritem odvajamo po $T$ in pomnožimo z $RT^2$: na desni dobimo $E_\mathrm{a} - E_\mathrm{a}'$, na levi po van 't Hoffovi enačbi, $RT^2\,\frac{\mathrm{d}\ln K}{\mathrm{d}T} = \Delta_\mathrm{r}H^\circ$, reakcijsko entalpijo. $\blacksquare$

Pri plinih s konstantami hitrosti v koncentracijah stoji na desni reakcijska notranja energija $\Delta_\mathrm{r}U^\circ$.

**Katalizator** odpre drugo pot z nižjim pragom. Začetek in konec se ne premakneta, zato ostaneta $\Delta_\mathrm{r}H^\circ$ in $K$ enaka; reakcija se pospeši v obe smeri z istim faktorjem.

### Teorija trkov: zakaj sploh eksponent

Obravnavajmo elementarno reakcijo dveh različnih delcev v plinu, A + B → produkti. Teorija ima štiri predpostavke:

1. Plin je idealen in v toplotnem ravnotežju (hitrosti so porazdeljene po Maxwellu).
2. Molekuli sta togi krogli; trčita, ko je razdalja med središčema enaka vsoti polmerov, $d = r_\mathrm{A} + r_\mathrm{B}$.
3. Trk je dovolj močan, če je kinetična energija relativnega gibanja **vzdolž zveznice središč** vsaj $E_\mathrm{c}$ (na mol). To je **pražna energija**.
4. Od dovolj močnih trkov uspe le delež $P$ s pravo medsebojno lego. $P$ je **sterični faktor**.

**Število trkov.** Molekula A v eni sekundi »pomete« valj s **sipalnim presekom** $\sigma = \pi d^2$ in dolžino $\bar u$. Tu je $\bar u$ povprečna relativna hitrost, $\mu$ pa reducirana masa para (na mol):

$$\bar u = \sqrt{\frac{8RT}{\pi\mu}}, \qquad \mu = \frac{M_\mathrm{A}M_\mathrm{B}}{M_\mathrm{A} + M_\mathrm{B}}$$

V valju trči ob vse molekule B, ki so v njem. Število trkov na enoto prostornine in časa je

$$Z = \sigma\,\bar u\,N_\mathrm{A}^2\,[\mathrm{A}][\mathrm{B}].$$

:::premisli
Oceni drugo sošolčevo trditev: za koliko odstotkov se pri stalnih koncentracijah poveča število trkov, ko plin segrejemo s $25$ na $35\,^\circ\mathrm{C}$?
---
$Z$ je sorazmeren s $\sqrt{T}$, zato je razmerje $\sqrt{308{,}15/298{,}15} = 1{,}017$. Trkov je le $1{,}7\,\%$ več. Potrojitve hitrosti s tem ni mogoče pojasniti.
:::

**Delež dovolj močnih trkov.** Trka z relativno energijo $\varepsilon$ (na mol) ne dobimo vedno »v polno«. Če sta poti zamaknjeni za $b$, je energija vzdolž zveznice $\varepsilon(1 - b^2/d^2)$. Pogoj, da doseže $E_\mathrm{c}$, je $b^2 \le d^2(1 - E_\mathrm{c}/\varepsilon)$. Uspešen del preseka je torej $1 - E_\mathrm{c}/\varepsilon$. Energije trkov so porazdeljene z gostoto $\frac{\varepsilon}{(RT)^2}e^{-\varepsilon/(RT)}$, kar sledi iz Maxwellove porazdelitve, saj hitrejši pari trčijo pogosteje. Iskani delež je

$$q = \int_{E_\mathrm{c}}^{\infty}\left(1 - \frac{E_\mathrm{c}}{\varepsilon}\right)\frac{\varepsilon\,e^{-\varepsilon/(RT)}}{(RT)^2}\,\mathrm{d}\varepsilon$$

Zmnožek v integralu je $(\varepsilon - E_\mathrm{c})\,e^{-\varepsilon/(RT)}/(RT)^2$. Z novo spremenljivko $x = (\varepsilon - E_\mathrm{c})/(RT)$ ostane

$$q = e^{-E_\mathrm{c}/(RT)}\int_0^\infty x\,e^{-x}\,\mathrm{d}x = e^{-E_\mathrm{c}/(RT)}.$$

Zmnožimo število trkov, delež $q$ in $P$, preračunamo na mole in primerjamo z zakonom hitrosti $v = k[\mathrm{A}][\mathrm{B}]$:

$$k = P\,N_\mathrm{A}\,\sigma\,\bar u\,e^{-E_\mathrm{c}/(RT)}$$

Pri $E_\mathrm{c} = 50\,\mathrm{kJ/mol}$ in $25\,^\circ\mathrm{C}$ je $q = 1{,}7\cdot 10^{-9}$, pri $35\,^\circ\mathrm{C}$ pa $3{,}3\cdot 10^{-9}$. Trkov je skoraj enako veliko, dovolj močnih skoraj dvakrat več. **O hitrosti odloča energija trkov, ne njihovo število.**

V skici premakni prag in temperaturo, a prej napovej: pri katerem pragu bo segretje najmanj pospešilo reakcijo?

:::skica trki/prag
opis: Interaktivna skica. Na začetku je prag 50 kJ/mol, plin segrejemo s 25 na 35 °C. Od desetih milijard trkov jih je dovolj močnih 17 pri 25 °C in 33 pri 35 °C. Število vseh trkov naraste 1,02-krat, delež dovolj močnih 1,92-krat, hitrost 1,96-krat. Učenec spreminja prag in višjo temperaturo; pri pragu 0 se pospeši samo število trkov.
:::

**Zveza z $E_\mathrm{a}$.** Ker je $\bar u \propto \sqrt{T}$, je $\ln k = \text{konst.} + \tfrac12\ln T - \frac{E_\mathrm{c}}{RT}$. Splošna definicija da

$$E_\mathrm{a} = RT^2\left(\frac{1}{2T} + \frac{E_\mathrm{c}}{RT^2}\right) = E_\mathrm{c} + \tfrac12 RT$$

$$A = P\,N_\mathrm{A}\,\sigma\,\bar u\,e^{1/2}$$

Popravek $\tfrac12RT$ je pri sobni temperaturi $1{,}2\,\mathrm{kJ/mol}$, manj od običajne merske napake. Zato je Arrheniusov graf skoraj raven, čeprav $A$ po tej teoriji počasi raste s $T$.

**Meje teorije.** Faktorja $P$ in energije $E_\mathrm{c}$ ne napove, dobimo ju iz meritev. V raztopini se molekuli med topilom srečata redkeje, a ob srečanju trčita večkrat, zato število trkov računamo drugače; Arrheniusova enačba pa tam navadno še vedno dobro opiše meritve.

## Rešeni primeri

### Primer 1: hladilnik

Zgledna učinkovina iz tabele ima $E_\mathrm{a} = 85{,}0\,\mathrm{kJ/mol}$ in $k = 1{,}20\cdot 10^{-3}\,\mathrm{dan^{-1}}$ pri $25\,^\circ\mathrm{C}$. V kolikšnem času razpade $10\,\%$ učinkovine pri $25$ in v kolikšnem pri $5\,^\circ\mathrm{C}$?

**Podatki:** $E_\mathrm{a} = 85{,}0\,\mathrm{kJ/mol}$, $k_1 = 1{,}20\cdot 10^{-3}\,\mathrm{dan^{-1}}$, $T_1 = 298{,}15\,\mathrm{K}$, $T_2 = 278{,}15\,\mathrm{K}$, prvi red
**Iščemo:** čas $t_{90}$, po katerem ostane $90\,\%$ učinkovine, pri obeh temperaturah

:::formula
$\ln\dfrac{k_2}{k_1} = -\dfrac{E_\mathrm{a}}{R}\left(\dfrac{1}{T_2} - \dfrac{1}{T_1}\right)$, $\quad t_{90} = \dfrac{\ln(1/0{,}90)}{k}$
:::

**Rešitev:**

1. Pri prvem redu je $0{,}90 = e^{-kt_{90}}$. Pri $25\,^\circ\mathrm{C}$:

$$t_{90} = \frac{0{,}1054}{1{,}20\cdot 10^{-3}} = 87{,}8\,\mathrm{dneva}$$

2. Razlika obratnih temperatur je pozitivna, ker ohlajamo:

$$\frac{1}{278{,}15} - \frac{1}{298{,}15} = 2{,}412\cdot 10^{-4}\,\mathrm{K^{-1}}$$

3. Logaritem razmerja:

$$\ln\frac{k_2}{k_1} = -\frac{85\,000}{8{,}314}\cdot 2{,}412\cdot 10^{-4} = -2{,}466$$

4. Konstanta v hladilniku je

$$k_2 = 1{,}20\cdot 10^{-3}\cdot e^{-2{,}466} = 1{,}02\cdot 10^{-4}\,\mathrm{dan^{-1}}$$

in zato $t_{90} = 1{,}03\cdot 10^{3}\,\mathrm{dni}$.
5. Odgovor: na sobni temperaturi približno $88$ dni, v hladilniku skoraj dvanajstkrat dlje, okrog $2{,}8$ leta.

### Primer 2: aktivacijska energija iz dveh meritev

Antibiotik v raztopini razpada po reakciji prvega reda. Zgledni meritvi (ne za določeno zdravilo) sta $4{,}10\cdot 10^{-7}\,\mathrm{s^{-1}}$ pri $50\,^\circ\mathrm{C}$ in $3{,}05\cdot 10^{-6}\,\mathrm{s^{-1}}$ pri $70\,^\circ\mathrm{C}$. Določi $E_\mathrm{a}$ in $A$ ter napovej $t_{90}$ pri $25\,^\circ\mathrm{C}$.

**Podatki:** $k_1 = 4{,}10\cdot 10^{-7}\,\mathrm{s^{-1}}$, $T_1 = 323{,}15\,\mathrm{K}$, $k_2 = 3{,}05\cdot 10^{-6}\,\mathrm{s^{-1}}$, $T_2 = 343{,}15\,\mathrm{K}$, $T_3 = 298{,}15\,\mathrm{K}$
**Iščemo:** $E_\mathrm{a}$, $A$ in $t_{90}$ pri $T_3$

:::formula
$E_\mathrm{a} = \dfrac{R\ln(k_2/k_1)}{1/T_1 - 1/T_2}$, $\quad A = k_1\,e^{E_\mathrm{a}/(RT_1)}$
:::

**Rešitev:**

1. $\frac{1}{T_1} - \frac{1}{T_2} = 1{,}8036\cdot 10^{-4}\,\mathrm{K^{-1}}$ in $\ln\frac{k_2}{k_1} = 2{,}007$.
2. Aktivacijska energija:

$$E_\mathrm{a} = \frac{8{,}314\cdot 2{,}007}{1{,}8036\cdot 10^{-4}} = 9{,}25\cdot 10^{4}\,\mathrm{J/mol}$$

3. Eksponent pri $T_1$ je $E_\mathrm{a}/(RT_1) = 34{,}43$. Faktor $A$ ima isto enoto kot $k$:

$$A = 4{,}10\cdot 10^{-7}\cdot e^{34{,}43} = 3{,}7\cdot 10^{8}\,\mathrm{s^{-1}}$$

4. Pri $25\,^\circ\mathrm{C}$ računamo od bližje meritve, da je napoved čim manj odvisna od napake $E_\mathrm{a}$: $k_3 = 2{,}29\cdot 10^{-8}\,\mathrm{s^{-1}}$.
5. $t_{90} = \frac{0{,}1054}{2{,}29\cdot 10^{-8}} = 4{,}6\cdot 10^{6}\,\mathrm{s}$, to je $53$ dni.
6. Odgovor: $E_\mathrm{a} = 92{,}5\,\mathrm{kJ/mol}$, $A = 3{,}7\cdot 10^{8}\,\mathrm{s^{-1}}$, raztopina je uporabna približno $53$ dni.

### Primer 3: sterični faktor (izpitna raven)

Analizatorji izdihanega dušikovega oksida, s katerimi spremljajo vnetje pri astmi, izkoriščajo reakcijo NO + O₃ → NO₂ + O₂. Konstanta hitrosti je $4{,}48\cdot 10^{6}\,\mathrm{L\,mol^{-1}\,s^{-1}}$ pri $250\,\mathrm{K}$ in $1{,}18\cdot 10^{7}\,\mathrm{L\,mol^{-1}\,s^{-1}}$ pri $298\,\mathrm{K}$. Vzemi $d = 0{,}38\,\mathrm{nm}$ ter molski masi $30{,}0$ in $48{,}0\,\mathrm{g/mol}$. Določi $E_\mathrm{a}$, $A$, $E_\mathrm{c}$ in sterični faktor pri $298\,\mathrm{K}$.

**Podatki:** $k_1 = 4{,}48\cdot 10^{6}$ in $k_2 = 1{,}18\cdot 10^{7}\,\mathrm{L\,mol^{-1}\,s^{-1}}$, $T_1 = 250\,\mathrm{K}$, $T_2 = 298\,\mathrm{K}$, $d = 3{,}8\cdot 10^{-10}\,\mathrm{m}$, $M_\mathrm{A} = 30{,}0$, $M_\mathrm{B} = 48{,}0\,\mathrm{g/mol}$
**Iščemo:** $E_\mathrm{a}$, $A$, $E_\mathrm{c}$, $P$

:::formula
$E_\mathrm{a} = E_\mathrm{c} + \tfrac12RT$, $\quad A = P\,N_\mathrm{A}\,\sigma\,\bar u\,e^{1/2}$
:::

**Rešitev:**

1. Iz dveh temperatur:

$$E_\mathrm{a} = \frac{8{,}314\cdot 0{,}9685}{6{,}443\cdot 10^{-4}} = 1{,}25\cdot 10^{4}\,\mathrm{J/mol}$$

2. Eksponent pri $T_2$ je $E_\mathrm{a}/(RT_2) = 5{,}044$. V enoti $\mathrm{L\,mol^{-1}\,s^{-1}}$ je

$$A = 1{,}18\cdot 10^{7}\cdot e^{5{,}044} = 1{,}83\cdot 10^{9}$$

3. Pražna energija je za $\tfrac12RT_2$ manjša:

$$E_\mathrm{c} = 12{,}5 - 1{,}24 = 11{,}3\,\mathrm{kJ/mol}$$

4. Presek je $\sigma = \pi d^2 = 4{,}54\cdot 10^{-19}\,\mathrm{m^2}$, reducirana masa $\mu = \frac{30{,}0\cdot 48{,}0}{78{,}0} = 18{,}46\,\mathrm{g/mol}$. V enačbo za hitrost vstavimo $\mathrm{kg/mol}$:

$$\bar u = \sqrt{\frac{8\cdot 8{,}314\cdot 298}{\pi\cdot 0{,}01846}} = 585\,\mathrm{m/s}$$

5. Zmnožek preseka in hitrosti, preračunan na mol, je

$$N_\mathrm{A}\,\sigma\,\bar u = 1{,}60\cdot 10^{8}\,\mathrm{m^3\,mol^{-1}\,s^{-1}}$$

V litrih je to tisočkrat večje število, $1{,}60\cdot 10^{11}$. Pomnožimo z $e^{1/2} = 1{,}649$ in dobimo $2{,}63\cdot 10^{11}$ (v $\mathrm{L\,mol^{-1}\,s^{-1}}$).
6. Sterični faktor je razmerje izmerjenega $A$ in te vrednosti:

$$P = \frac{1{,}83\cdot 10^{9}}{2{,}63\cdot 10^{11}} = 7{,}0\cdot 10^{-3}$$

7. Odgovor: $E_\mathrm{a} = 12{,}5\,\mathrm{kJ/mol}$, $A = 1{,}83\cdot 10^{9}\,\mathrm{L\,mol^{-1}\,s^{-1}}$, $E_\mathrm{c} = 11{,}3\,\mathrm{kJ/mol}$ in $P \approx 0{,}007$. Od tisoč dovolj močnih trkov jih je uspešnih približno sedem.

### Primer 4: zdaj ti

Encim zniža aktivacijsko energijo neke razgradnje s $75$ na $50\,\mathrm{kJ/mol}$ (zgledni vrednosti). Kolikokrat se reakcija pri $37\,^\circ\mathrm{C}$ pospeši, če privzamemo enak $A$?

**Podatki:** $E_{\mathrm{a},1} = 75\,\mathrm{kJ/mol}$, $E_{\mathrm{a},2} = 50\,\mathrm{kJ/mol}$, $T = 310{,}15\,\mathrm{K}$, enak $A$
**Iščemo:** razmerje $k_2/k_1$

:::formula
$\dfrac{k_2}{k_1} = e^{(E_{\mathrm{a},1} - E_{\mathrm{a},2})/(RT)}$
:::

**Rešitev:**

1. Obe konstanti zapišemo z Arrheniusovo enačbo in delimo; $A$ se pokrajša.
2. Razlika aktivacijskih energij je $25\,000\,\mathrm{J/mol}$. Izračunaj eksponent in razmerje.

:::premisli
Kolikšno je razmerje $k_2/k_1$?
---
Eksponent je $\frac{25\,000}{8{,}314\cdot 310{,}15} = 9{,}695$, razmerje pa $e^{9{,}695} = 1{,}6\cdot 10^{4}$. Reakcija steče približno šestnajsttisočkrat hitreje.
:::

## Pogoste napake

- **»$10\,^\circ\mathrm{C}$ več pomeni dvakrat hitreje.«** To velja le okrog $25\,^\circ\mathrm{C}$ pri $E_\mathrm{a} \approx 53\,\mathrm{kJ/mol}$. Pri večji $E_\mathrm{a}$ je faktor večji, pri višji temperaturi manjši.
- **»Reakcija je hitrejša, ker je trkov več.«** Pri stalnih koncentracijah jih je na $10\,\mathrm{K}$ le $1{,}7\,\%$ več. Močno naraste delež tistih z energijo nad pragom.
- **Stopinje Celzija v $1/T$.** Enačba velja za absolutno temperaturo. Tudi pri razliki $1/T_2 - 1/T_1$ se $273{,}15$ ne pokrajša.
- **$E_\mathrm{a}$ v kilojoulih, $R$ v joulih.** Eksponent je potem tisočkrat premajhen in razmerje skoraj $1$. Pred vstavljanjem pretvori v $\mathrm{J/mol}$.
- **»Reakcija z veliko $E_\mathrm{a}$ je endotermna.«** Prag in razlika med začetkom in koncem sta različni stvari. Na zgornjem profilu je prag $80$, reakcijska entalpija pa $-40\,\mathrm{kJ/mol}$.

## Povzetek

- **Arrheniusova enačba** opiše vpliv absolutne temperature:

$$k = A\,e^{-E_\mathrm{a}/(RT)}$$

- **Arrheniusov graf** $\ln k$ proti $1/T$ ima naklon $-E_\mathrm{a}/R$ in odsek $\ln A$.
- **Dve temperaturi** (stalna $E_\mathrm{a}$):

$$\ln\frac{k_2}{k_1} = -\frac{E_\mathrm{a}}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$$

- **Občutljivost** na segrevanje je večja pri veliki $E_\mathrm{a}$ in nizki $T$.
- **Teorija trkov** zmnoži število trkov, delež dovolj močnih in delež prave lege $P$:

$$k = P\,N_\mathrm{A}\,\sigma\,\bar u\,e^{-E_\mathrm{c}/(RT)}$$

- **Pražna energija:** $E_\mathrm{a} = E_\mathrm{c} + \tfrac12RT$.
- **Katalizator** zniža $E_\mathrm{a}$ v obe smeri; $K$ in $\Delta_\mathrm{r}H^\circ$ ostaneta enaka.

## Za izpit

Znati moraš povedati:

- Arrheniusovo enačbo, pomen in enoti $A$ in $E_\mathrm{a}$ ter splošno definicijo $E_\mathrm{a}$ z odvodom;
- izpeljavo enačbe za dve temperaturi in pogoj, pod katerim velja;
- dokaz zveze med $E_\mathrm{a}$, $E_\mathrm{a}'$ in $\Delta_\mathrm{r}H^\circ$;
- predpostavke teorije trkov, izpeljavo $k$ in zveze $E_\mathrm{a} = E_\mathrm{c} + \tfrac12RT$;
- zakaj je število trkov skoraj neodvisno od temperature, hitrost pa ne.

### Naloga 1

Zgledni podatki pospešenega testa stabilnosti tablet (ne za določeno zdravilo): razpad sledi prvemu redu. Po $90$ dneh pri $40\,^\circ\mathrm{C}$ ostane $95{,}0\,\%$ učinkovine, po $60$ dneh pri $50\,^\circ\mathrm{C}$ $90{,}4\,\%$ in po $40$ dneh pri $60\,^\circ\mathrm{C}$ $83{,}5\,\%$. (a) Določi $E_\mathrm{a}$ in preveri, ali podatki sledijo Arrheniusu. (b) Napovej $t_{90}$ pri $25\,^\circ\mathrm{C}$. (c) Pošiljka je bila $5$ dni v vozilu pri $55\,^\circ\mathrm{C}$. Koliko dnem pri $25\,^\circ\mathrm{C}$ to ustreza?

**Rešitev:**

1. Iz $k = \ln(1/w)/t$, kjer je $w$ preostali delež, dobimo zapored $5{,}70\cdot 10^{-4}$, $1{,}68\cdot 10^{-3}$ in $4{,}51\cdot 10^{-3}\,\mathrm{dan^{-1}}$.
2. Logaritmi so $-7{,}470$; $-6{,}388$; $-5{,}402$, vrednosti $1/T$ pa $3{,}1934$; $3{,}0945$ in $3{,}0017\cdot 10^{-3}\,\mathrm{K^{-1}}$.
3. (a) Med prvima točkama dobimo $E_\mathrm{a} = 91\,\mathrm{kJ/mol}$, med drugima $88\,\mathrm{kJ/mol}$. Razlika je majhna in v mejah merske napake, zato je premica smiselna. Naklon po najmanjših kvadratih je $-1{,}079\cdot 10^{4}\,\mathrm{K}$:

$$E_\mathrm{a} = 8{,}314\cdot 1{,}079\cdot 10^{4} = 8{,}97\cdot 10^{4}\,\mathrm{J/mol}$$

4. (b) Premica gre skozi povprečje točk $(3{,}0965\cdot 10^{-3}\,\mathrm{K^{-1}}; -6{,}420)$. Pri $25\,^\circ\mathrm{C}$ je $1/T = 3{,}3540\cdot 10^{-3}\,\mathrm{K^{-1}}$:

$$\ln k = -6{,}420 - 10\,790\cdot 2{,}575\cdot 10^{-4} = -9{,}198$$

5. Od tod dobimo konstanto in rok:

$$k = e^{-9{,}198} = 1{,}01\cdot 10^{-4}\,\mathrm{dan^{-1}}$$

$$t_{90} = \frac{0{,}1054}{k} = 1{,}04\cdot 10^{3}\,\mathrm{dni}$$

6. (c) Razmerje konstant pri $55$ in $25\,^\circ\mathrm{C}$ je

$$e^{10\,790\,(1/298{,}15 - 1/328{,}15)} = 27{,}3$$

7. Pet dni ustreza $5\cdot 27{,}3 = 137$ dnem.
8. Odgovor: $E_\mathrm{a} \approx 90\,\mathrm{kJ/mol}$, rok $t_{90}$ pri $25\,^\circ\mathrm{C}$ je približno $2{,}8$ leta, pet vročih dni pa porabi za $137$ dni tega roka. Napoved velja, če se mehanizem razpada med $25$ in $60\,^\circ\mathrm{C}$ ne spremeni.

### Naloga 2

Natančno navedi predpostavke teorije trkov za reakcijo A + B v plinu. Izhajaj iz $k = P\,N_\mathrm{A}\,\sigma\,\bar u\,e^{-E_\mathrm{c}/(RT)}$ in izpelji zvezo med $E_\mathrm{a}$ in $E_\mathrm{c}$ ter izraz za $A$. Nato za $E_\mathrm{c} = 50\,\mathrm{kJ/mol}$ loči prispevka števila trkov in njihove energije pri segretju s $25$ na $35\,^\circ\mathrm{C}$.

**Rešitev:**

1. Predpostavke: idealen plin v toplotnem ravnotežju; togi krogli s presekom $\sigma = \pi d^2$; dovolj energije vzdolž zveznice ($\ge E_\mathrm{c}$); delež $P$ s pravo lego, neodvisen od $T$.
2. Od temperature sta odvisna le $\bar u \propto T^{1/2}$ in eksponent, zato je $\frac{\mathrm{d}\ln k}{\mathrm{d}T} = \frac{1}{2T} + \frac{E_\mathrm{c}}{RT^2}$.
3. Pomnožimo z $RT^2$ in dobimo $E_\mathrm{a} = E_\mathrm{c} + \tfrac12RT$.
4. V $k = A\,e^{-E_\mathrm{a}/(RT)}$ vstavimo to zvezo: $e^{-E_\mathrm{a}/(RT)} = e^{-E_\mathrm{c}/(RT)}\,e^{-1/2}$. Zato je $A = P\,N_\mathrm{A}\,\sigma\,\bar u\,e^{1/2}$.
5. Število trkov prispeva faktor $\sqrt{308{,}15/298{,}15} = 1{,}017$.
6. Delež dovolj močnih trkov prispeva faktor

$$e^{\frac{50\,000}{8{,}314}(1/298{,}15 - 1/308{,}15)} = 1{,}92$$

7. Odgovor: skupni faktor je $1{,}017\cdot 1{,}924 = 1{,}96$; skoraj vse povečanje izvira iz energije trkov.

### Naloga 3

Pri zdravljenju z vdihavanjem NO v dihalnem sistemu poteka 2 NO + O₂ → 2 NO₂. Predlagan mehanizem: 2 NO ⇌ N₂O₂ je hitro ravnotežje s konstanto $K_1$ in reakcijsko notranjo energijo $\Delta_\mathrm{r}U_1$, nato počasi N₂O₂ + O₂ → 2 NO₂ s $k_2$ in $E_2$. (a) Izpelji zakon hitrosti in izmerjeno $E_\mathrm{a}$. (b) Utemelji, ali je $E_\mathrm{a}$ lahko negativna. (c) Vzemi $E_\mathrm{a} = -4{,}4\,\mathrm{kJ/mol}$. Kako se spremeni $k$, ko se plin ohladi s $37$ na $20\,^\circ\mathrm{C}$?

**Rešitev:**

1. (a) Hitrost določa počasni korak: $v = k_2[\mathrm{N_2O_2}][\mathrm{O_2}]$.
2. Iz ravnotežja je $[\mathrm{N_2O_2}] = K_1[\mathrm{NO}]^2$, zato $v = k_2K_1[\mathrm{NO}]^2[\mathrm{O_2}]$ in $k = k_2K_1$.
3. $\ln k = \ln k_2 + \ln K_1$ odvajamo in pomnožimo z $RT^2$: $E_\mathrm{a} = E_2 + \Delta_\mathrm{r}U_1$.
4. (b) Da. Nastanek dimera je eksotermen, $\Delta_\mathrm{r}U_1 < 0$. Če je $|\Delta_\mathrm{r}U_1| > E_2$, je $E_\mathrm{a} < 0$. To ni višina enega praga: pri segrevanju dimera zmanjka hitreje, kot se pospeši drugi korak.
5. (c) Razmerje konstant:

$$\ln\frac{k(293)}{k(310)} = \frac{4400}{8{,}314}\left(\frac{1}{293{,}15} - \frac{1}{310{,}15}\right) = 0{,}099$$

6. Odgovor: razmerje je $e^{0{,}099} = 1{,}10$; v hladnejšem plinu je konstanta za $10\,\%$ večja.

## Drugače: Korak za korakom s številkami

Vzemimo izmišljeno zdravilo, ki se hrani pri $8\,^\circ\mathrm{C}$ in ima tam $t_{90} = 24$ mesecev. Pacient ga je tri dni pustil na $30\,^\circ\mathrm{C}$. Koliko roka je izgubil, če je $E_\mathrm{a} = 95\,\mathrm{kJ/mol}$?

1. **Kelvini:** $281{,}15\,\mathrm{K}$ in $303{,}15\,\mathrm{K}$.
2. **Obratni vrednosti odštej:**

$$\frac{1}{281{,}15} - \frac{1}{303{,}15} = 2{,}581\cdot 10^{-4}\,\mathrm{K^{-1}}$$

3. **Pomnoži z $E_\mathrm{a}/R$:** $\frac{95\,000}{8{,}314} = 11\,427\,\mathrm{K}$, produkt je $2{,}949$.
4. **Preveri predznak:** segrevamo, eksponent mora biti pozitiven.
5. **Potenciraj:** $e^{2{,}949} = 19{,}1$. Vsak dan na toplem šteje za $19$ dni v hladilniku.
6. **Prevedi v čas:** $3\cdot 19{,}1 = 57$ dni, torej skoraj dva meseca od štiriindvajsetih.

Račun velja za kemijski razpad z znano $E_\mathrm{a}$. Za pravo zdravilo velja navodilo proizvajalca, ne ta račun. Beljakovinsko zdravilo se lahko pri povišani temperaturi razvije ali zlepi, česar ta številka ne zajame.

## Drugače: Bolj natančno

**Teorija prehodnega stanja.** Namesto togih krogel obravnava ravnotežje med reaktanti in aktiviranim kompleksom, to je skupkom atomov v prehodnem stanju. Eyringova enačba (zapisana za prvi red) je

$$k = \frac{k_\mathrm{B}T}{h}\,e^{\Delta^\ddagger S^\circ/R}\,e^{-\Delta^\ddagger H^\circ/(RT)}$$

Iz splošne definicije za reakcijo v raztopini sledi $E_\mathrm{a} = \Delta^\ddagger H^\circ + RT$. Vlogo steričnega faktorja prevzame aktivacijska entropija $\Delta^\ddagger S^\circ$: zahtevna medsebojna lega pomeni izgubo entropije in majhen $A$.

**Tolmanova razlaga.** $E_\mathrm{a}$ je razlika med povprečno energijo parov, ki reagirajo, in povprečno energijo vseh parov v zmesi. Zato je lastnost množice molekul in ne energija, ki bi jo morala imeti vsaka od njih.

**Ukrivljen graf.** Pri dveh vzporednih poteh prevlada pri visoki $T$ tista z večjo $E_\mathrm{a}$ in graf je strmejši na topli strani. Če zaporedni počasni korak zamenja drug (na primer difuzija skozi pore katalizatorja), je graf na topli strani položnejši.

## Drugače: Uporaba v stroki

- **Farmacija:** pospešeno testiranje pri $40\,^\circ\mathrm{C}$ in $75\,\%$ relativni vlažnosti v šestih mesecih pokaže spremembe, ki bi pri sobni temperaturi trajale precej dlje.
- **Laboratorijska biomedicina:** aktivnost encimov v serumu merijo pri nadzorovani temperaturi, navadno $37\,^\circ\mathrm{C}$, ker že majhno odstopanje spremeni rezultat.
- **Kemijsko inženirstvo:** hitrost sproščanja toplote raste s $T$ eksponentno, odvajanje skozi steno približno linearno. Zato lahko eksotermna reakcija uide nadzoru.
- **Materiali:** difuzija v trdnih kovinah sledi enaki obliki, $D = D_0\,e^{-Q/(RT)}$, kjer je $D$ difuzijski koeficient, $Q$ pa aktivacijska energija difuzije; iz nje določijo temperaturo in čas žarjenja.
- **Bioinformatika:** konstante hitrosti iz podatkovnih zbirk so izmerjene pri različnih temperaturah; pred uporabo v modelu presnove jih je treba uskladiti.

## Preveri se

? Z energijskega profila razberi, katera trditev je pravilna.
:::risba graf
opis: Energijski profil. Reaktanti so pri 0, vrh pri 60 in produkti pri 20 kJ/mol. Vodoravno je potek reakcije.
x: 0 .. 2 | 1 | potek reakcije
y: -10 .. 80 | 20 | energija [kJ/mol]
oznake: ne
oznakay: 0 | 0
oznakay: 20 | 20
oznakay: 40 | 40
oznakay: 60 | 60
f: 30 - 30*cos(pi*x) | modra debelo | 0 .. 1
f: 40 + 20*cos(pi*(x-1)) | modra debelo | 1 .. 2
napis: 0,35; -5 | reaktanti | sredina
napis: 1,75; 13 | produkti | sredina
:::
- Reakcija v desno je eksotermna, ker se energija za vrhom zniža.
~ Primerjaj začetek in konec, ne vrha in konca. Produkti so $20\,\mathrm{kJ/mol}$ nad reaktanti.
- Aktivacijska energija obratne reakcije je $60\,\mathrm{kJ/mol}$.
~ To je prag z leve. Obratna reakcija začne pri $20\,\mathrm{kJ/mol}$.
+ Aktivacijska energija obratne reakcije je približno $40\,\mathrm{kJ/mol}$.
- S katalizatorjem bi se produkti spustili na $0$.
~ Katalizator spremeni le pot in višino praga, začetka in konca ne.
> Z desne je do vrha $60 - 20 = 40\,\mathrm{kJ/mol}$. Preizkus: $60 - 40 = 20\,\mathrm{kJ/mol}$, kar je reakcijska entalpija.

? Vzorec krvi je namesto v prostoru z $20\,^\circ\mathrm{C}$ stal pri $37\,^\circ\mathrm{C}$. Kolikokrat hitreje je razpadal analit, če vzamemo zgledno vrednost $E_\mathrm{a} = 60\,\mathrm{kJ/mol}$? Zaokroži na dve decimalki.
= 3,85 | 0,03
~ 1,00 | Aktivacijsko energijo si pustil v kilojoulih. Pretvori v $60\,000\,\mathrm{J/mol}$.
~ 0,26 | Predznak: pri višji temperaturi mora biti razpad hitrejši, razmerje je večje od $1$.
~ 1,06 | To je razmerje absolutnih temperatur. Hitrost ni premo sorazmerna s $T$.
> $\ln\dfrac{k_2}{k_1} = \dfrac{60\,000}{8{,}314}\left(\dfrac{1}{293{,}15} - \dfrac{1}{310{,}15}\right) = 1{,}349$, zato je razmerje $e^{1{,}349} = 3{,}85$.

? Konstanta hitrosti se med $25$ in $40\,^\circ\mathrm{C}$ potroji. Študent računa: (1) $T_1 = 298{,}15\,\mathrm{K}$, $T_2 = 313{,}15\,\mathrm{K}$. (2) $1/T_1 - 1/T_2 = 1{,}607\cdot 10^{-4}\,\mathrm{K^{-1}}$. (3) $E_\mathrm{a} = \frac{8{,}314\cdot 0{,}477}{1{,}607\cdot 10^{-4}} = 24{,}7\,\mathrm{kJ/mol}$. Kje je napaka?
- V koraku (1), ker se pri razliki temperatur $273{,}15$ pokrajša.
~ Pokrajša se v $T_2 - T_1$, ne pa v razliki obratnih vrednosti. Pretvorba je potrebna.
- V koraku (2), ker bi morala biti razlika negativna.
~ $1/T_1$ je večji od $1/T_2$, ker je $T_1$ nižja. Razlika je pravilno pozitivna.
+ V koraku (3), kjer je uporabil desetiški logaritem namesto naravnega.
- V koraku (3), kjer bi moral z razliko množiti in ne deliti.
~ Iz enačbe za dve temperaturi $E_\mathrm{a}$ dobimo z deljenjem z razliko obratnih temperatur.
> $\ln 3 = 1{,}099$, ne $0{,}477$. Pravilno je $E_\mathrm{a} = 56{,}9\,\mathrm{kJ/mol}$.

? Štiri reakcije segrejemo za $10\,\mathrm{K}$. Razvrsti jih od tiste, ki se pospeši za najmanjši faktor, do tiste z največjim.
1. $E_\mathrm{a} = 50\,\mathrm{kJ/mol}$, začetna temperatura $325\,^\circ\mathrm{C}$
2. $E_\mathrm{a} = 50\,\mathrm{kJ/mol}$, začetna temperatura $25\,^\circ\mathrm{C}$
3. $E_\mathrm{a} = 85\,\mathrm{kJ/mol}$, začetna temperatura $25\,^\circ\mathrm{C}$
4. $E_\mathrm{a} = 120\,\mathrm{kJ/mol}$, začetna temperatura $25\,^\circ\mathrm{C}$
> Faktorji so $1{,}18$; $1{,}92$; $3{,}04$ in $4{,}81$. Občutljivost raste z $E_\mathrm{a}$ in pada s temperaturo.

? Zgled: biološko zdravilo (beljakovino) testirajo pri $25$, $35$, $45$ in $75\,^\circ\mathrm{C}$. Prve tri točke na Arrheniusovem grafu ležijo na premici, četrta je visoko nad njo, ker se beljakovina pri $75\,^\circ\mathrm{C}$ razvije. Kako napovedati rok pri $5\,^\circ\mathrm{C}$?
- Skozi vse štiri točke potegniti premico, saj več podatkov pomeni manjšo napako.
~ Četrta točka pripada drugemu procesu. Premica bi postala prestrma in rok pri $5\,^\circ\mathrm{C}$ predolg.
- Uporabiti le točki pri $25$ in $75\,^\circ\mathrm{C}$, ker sta najbolj narazen.
~ Velik razmik pomaga le, če pri obeh temperaturah poteka ista reakcija.
+ Uporabiti prve tri točke in napoved potrditi z dolgotrajnim testom pri $5\,^\circ\mathrm{C}$.
- Privzeti, da se hitrost na vsakih $10\,^\circ\mathrm{C}$ podvoji, in računati od $25\,^\circ\mathrm{C}$.
~ Faktor $2$ velja le za posebno vrednost $E_\mathrm{a}$. Tu jo lahko določimo iz meritev.
> Arrheniusova enačba zahteva isti mehanizem na vsem območju. Temperatura $5\,^\circ\mathrm{C}$ je zunaj izmerjenega območja, zato mora napoved potrditi še meritev.

:::simboli
k | konstanta hitrosti reakcije | k = A\,e^{-E_\mathrm{a}/(RT)} | | enota je odvisna od reda reakcije
k' | konstanta hitrosti obratne reakcije | | | v ravnotežju je $K = k/k'$
k_1, k_2, k_3 | konstante hitrosti pri različnih temperaturah | | | v Nalogi 3 je $k_2$ konstanta drugega koraka
A | predeksponentni faktor | | | enota kot pri $k$
E_\mathrm{a} | aktivacijska energija | E_\mathrm{a} = RT^2\,\frac{\mathrm{d}\ln k}{\mathrm{d}T} | J/mol
E_\mathrm{a}' | aktivacijska energija obratne reakcije | | J/mol
E_{\mathrm{a},1}, E_{\mathrm{a},2} | aktivacijska energija brez encima in z njim | | J/mol
E_2 | aktivacijska energija drugega koraka (Naloga 3) | | J/mol
E_\mathrm{c} | pražna energija trka | | J/mol | energija vzdolž zveznice središč
R | splošna plinska konstanta | | J\,mol^{-1}\,K^{-1} | $8{,}314$
T | absolutna temperatura | | K
T_1, T_2, T_3 | absolutne temperature meritev | | K
v | hitrost reakcije | | | pri reakciji A + B je $v = k[\mathrm{A}][\mathrm{B}]$
K, K_1 | ravnotežna konstanta | | | $K_1$: nastanek dimera v Nalogi 3
t | čas (v tabeli meritev temperatura v °C) | | dan
w | preostali delež učinkovine | | –
t_{90} | čas, po katerem ostane $90\,\%$ učinkovine | t_{90} = \frac{\ln(1/0{,}90)}{k} | dan
P | sterični faktor | | – | delež trkov s pravo lego
N_\mathrm{A} | Avogadrova konstanta | | mol^{-1}
\sigma | sipalni presek trka | \sigma = \pi d^2 | m^2
d | razdalja središč ob trku | d = r_\mathrm{A} + r_\mathrm{B} | m
r_\mathrm{A}, r_\mathrm{B} | polmera delcev A in B | | m
b | zamik med potema delcev ob trku | | m | pri $b = 0$ je trk čelen
\bar u | povprečna relativna hitrost molekul | \bar u = \sqrt{\frac{8RT}{\pi\mu}} | m/s
\mu | reducirana masa para na mol | \mu = \frac{M_\mathrm{A}M_\mathrm{B}}{M_\mathrm{A} + M_\mathrm{B}} | kg/mol
M_\mathrm{A}, M_\mathrm{B} | molski masi delcev A in B | | kg/mol
Z | število trkov na enoto prostornine in časa | | m^{-3}\,s^{-1}
\mathrm{A}, \mathrm{B} | reaktanta v trku | | mol/m^3 | v oglatem oklepaju: koncentracija
q | delež dovolj močnih trkov | q = e^{-E_\mathrm{c}/(RT)} | –
\varepsilon | relativna energija trka na mol | | J/mol
x | energija nad pragom, deljena z $RT$ | x = \frac{\varepsilon - E_\mathrm{c}}{RT} | –
\Delta_\mathrm{r} | sprememba pri reakciji (na mol) | | | $\Delta_\mathrm{r}H^\circ$: standardna reakcijska entalpija
H | entalpija | | J/mol
U, U_1 | notranja energija | | J/mol | $\Delta_\mathrm{r}U_1$: sprememba pri nastanku dimera
S | entropija | | J\,mol^{-1}\,K^{-1}
D, D_0 | difuzijski koeficient in njegov predeksponentni faktor | D = D_0\,e^{-Q/(RT)} | m^2/s
Q | aktivacijska energija difuzije | | J/mol
c | poljubna konstanta v eksponentni funkciji $e^{cT}$ | | K^{-1}
\pi | razmerje med obsegom in premerom kroga | | – | približno $3{,}142$
e | osnova naravnega logaritma | | – | približno $2{,}718$
k_\mathrm{B} | Boltzmannova konstanta | | J/K
h | Planckova konstanta | | J\,s
\Delta | sprememba | | | z znakom $\ddagger$: od reaktantov do aktiviranega kompleksa
:::

<<RACUN
odvod: ln(A)-E/(R*T) | T | E/(R*T^2)
odvod: ln(T)/2-E/(R*T) | T | 1/(2*T)+E/(R*T^2)
integral: x*exp(-x) | x | 0 | oo | 1
vrednost: 1.2*exp(85000/8.314*(1/298.15-1/308.15)) | 3.65
vrednost: 1.2*exp(85000/8.314*(1/298.15-1/318.15)) | 10.4
vrednost: 1.2*exp(85000/8.314*(1/298.15-1/328.15)) | 27.6
vrednost: 8.314*ln(2)/(1/298.15-1/308.15)/1000 | 52.9
vrednost: sqrt(308.15/298.15) | 1.017
vrednost: exp(-50000/(8.314*298.15)) | 1.7*10^-9
vrednost: exp(-50000/(8.314*308.15)) | 3.3*10^-9
vrednost: ln(1/0.9)/0.0012 | 87.8
vrednost: 1.2e-3*exp(-85000/8.314*(1/278.15-1/298.15)) | 1.02*10^-4
vrednost: 8.314*ln(3.05/0.41)/(1/323.15-1/343.15)/1000 | 92.5
vrednost: 4.1e-7*exp(34.43) | 3.7*10^8
vrednost: 4.1e-7*exp(-92504/8.314*(1/298.15-1/323.15)) | 2.29*10^-8
vrednost: ln(1/0.9)/(2.285*10^(-8)*86400) | 53.4
vrednost: 3.0*10^(-12)*exp(-1500/250)*6.022*10^20 | 4.48*10^6
vrednost: 3.0*10^(-12)*exp(-1500/298)*6.022*10^20 | 1.18*10^7
vrednost: 8.314*ln(11.8/4.48)/(1/250-1/298)/1000 | 12.5
vrednost: 1.18e7*exp(5.044) | 1.83*10^9
vrednost: sqrt(8*8.314*298/(pi*0.01846)) | 585
vrednost: 6.022*10^23*pi*(3.8*10^(-10))^2*585*1000 | 1.60*10^11
vrednost: 1.83*10^9/(2.63*10^11) | 0.0070
vrednost: exp(25000/(8.314*310.15)) | 1.6*10^4
vrednost: ln(1/0.95)/90 | 5.70*10^-4
vrednost: ln(1/0.904)/60 | 1.68*10^-3
vrednost: ln(1/0.835)/40 | 4.51*10^-3
vrednost: exp(-9.198) | 1.01*10^-4
vrednost: exp(10790*(1/298.15-1/328.15)) | 27.3
vrednost: exp(50000/8.314*(1/298.15-1/308.15)) | 1.92
vrednost: exp(4400/8.314*(1/293.15-1/310.15)) | 1.10
vrednost: exp(95000/8.314*(1/281.15-1/303.15)) | 19.1
vrednost: exp(60000/8.314*(1/293.15-1/310.15)) | 3.85
vrednost: 8.314*ln(3)/(1/298.15-1/313.15)/1000 | 56.9
vrednost: exp(50000/8.314*(1/598.15-1/608.15)) | 1.18
vrednost: exp(120000/8.314*(1/298.15-1/308.15)) | 4.81
kemija: NO + O3 -> NO2 + O2
kemija: 2 NO + O2 -> 2 NO2
>>
