---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V pilotni napravi teče voda po ravni gladki cevi z notranjim premerom $25\,\mathrm{mm}$. Zapisovalnik izpiše pretok $30\,\mathrm{L/min}$ in padec tlaka $0{,}30\,\mathrm{psi}$ na $4{,}0\,\mathrm{m}$ cevi. Šef obrata ima dve vprašanji. Kolikšen bo padec tlaka v desetkrat širši cevi? In kaj, če po njej namesto vode teče olje?

Prva ovira so enote: litri na minuto in funti na kvadratni palec ne gredo naravnost v enačbo. Druga ovira je hujša. Padec tlaka je odvisen od hitrosti, premera, gostote in viskoznosti. Če bi za vsako od štirih količin preskusili 10 vrednosti, bi potrebovali $10^4$ meritev. Dimenzijska analiza pokaže, da jih zadošča približno 10.

## Razlaga

### Od zapisovalnika do ene same številke

Pretvarjamo z **množenjem z 1**. Ker je $1\,\mathrm{min} = 60\,\mathrm{s}$, je ulomek $(1\,\mathrm{min})/(60\,\mathrm{s})$ enak 1 in količine ne spremeni. Ulomek obrnemo tako, da se stara enota pokrajša:

$$q_V = 30\,\frac{\mathrm{L}}{\mathrm{min}} \cdot \frac{10^{-3}\,\mathrm{m^3}}{1\,\mathrm{L}} \cdot \frac{1\,\mathrm{min}}{60\,\mathrm{s}} = 5{,}0 \cdot 10^{-4}\,\mathrm{\frac{m^3}{s}}$$

Presek cevi je $A = \pi D^2/4 = 4{,}91 \cdot 10^{-4}\,\mathrm{m^2}$, zato je povprečna hitrost $v = q_V/A = 1{,}02\,\mathrm{m/s}$. Z $1\,\mathrm{psi} = 6895\,\mathrm{Pa}$ dobimo $\Delta p = 2068\,\mathrm{Pa}$ oziroma $\Delta p/L = 517\,\mathrm{Pa/m}$.

Zdaj sestavimo dve kombinaciji, v katerih se vse enote pokrajšajo. Za vodo vzamemo $\rho = 1000\,\mathrm{kg/m^3}$ in $\eta = 1{,}0 \cdot 10^{-3}\,\mathrm{Pa\,s}$:

$$\mathrm{Re} = \frac{\rho v D}{\eta} = 2{,}55 \cdot 10^4$$

$$\lambda = \frac{(\Delta p/L)\,D}{\rho v^2/2} = 0{,}0249$$

Prva je **Reynoldsovo število**, druga **koeficient trenja**. Enak račun naredimo še za druge cevi in tekočine (računski zgled po Blasiusovi enačbi $\lambda = 0{,}3164/\mathrm{Re}^{0{,}25}$ za turbulentni tok v gladkih ceveh, $\mathrm{Re}$ od približno $4 \cdot 10^3$ do $10^5$). Hitrosti so po vrsti $1{,}5$; $2{,}0$ in $3{,}0\,\mathrm{m/s}$; olje ima $870\,\mathrm{kg/m^3}$ in $10\,\mathrm{mPa\,s}$, zrak $1{,}2\,\mathrm{kg/m^3}$ in $0{,}018\,\mathrm{mPa\,s}$.

| Tok | $\Delta p/L$ [Pa/m] | $\mathrm{Re}$ | $\lambda$ |
|---|---|---|---|
| olje, 100 mm | 290 | $1{,}3 \cdot 10^4$ | 0,0296 |
| voda, 50 mm | 712 | $1{,}0 \cdot 10^5$ | 0,0178 |
| zrak, 50 mm | 3,4 | $1{,}0 \cdot 10^4$ | 0,0316 |

Padci tlaka so si različni za več kot stokrat. Na grafu $\lambda(\mathrm{Re})$ pa vse točke ležijo na eni krivulji:

:::risba graf
opis: Graf koeficienta trenja v odvisnosti od Reynoldsovega števila v logaritemski skali od deset na 3,6 do deset na 5,2. Krivulja pada. Na njej ležijo štiri točke: zrak pri Re 10 000, olje pri 13 000, voda v cevi 25 mm pri 25 500 in voda v cevi 50 mm pri 100 000.
x: 3,6 .. 5,2 | 0,2 | Re
y: 0 .. 0,05 | 0,01 | λ
oznake: ne
oznakax: 4 | 10^4
oznakax: 5 | 10^5
oznakay: 0,01 | 0,01
oznakay: 0,02 | 0,02
oznakay: 0,03 | 0,03
oznakay: 0,04 | 0,04
f: 0,3164/10^(x/4) | modra
točka: 4; 0,0316 | zrak | nad
točka: 4,116; 0,0296 | olje | pod levo
točka: 4,406; 0,0249 | voda, 25 mm | nad desno
točka: 5; 0,0178 | voda, 50 mm | nad
podnapis: Različne cevi in tekočine, ena krivulja
:::

:::premisli
Ista voda teče po desetkrat širši cevi ($250\,\mathrm{mm}$). Napovej: pri kateri hitrosti velja ista točka na grafu in kolikokrat je tam $\Delta p/L$ manjši kot v ozki cevi?
---
Ista točka pomeni enak $\mathrm{Re}$, zato mora biti hitrost desetkrat manjša, $0{,}102\,\mathrm{m/s}$. Tedaj je enak tudi $\lambda$. Ker je $\Delta p/L = \lambda\rho v^2/(2D)$, se $v^2$ zmanjša stokrat, $1/D$ pa desetkrat. Padec je tisočkrat manjši, približno $0{,}52\,\mathrm{Pa/m}$. Nove meritve ne potrebujemo.
:::

Poskusi sam: na skici izberi cev $250\,\mathrm{mm}$ in poišči hitrost, pri kateri se točka na desnem grafu vrne v krogec. Zamenjaj še tekočino. Skica računa po Blasiusovi enačbi, zato v izhodišču kaže $\lambda = 0{,}0250$, malo več od izmerjene vrednosti $0{,}0249$.

:::skica enaka-krivulja/cev
opis: Interaktivna skica z dvema grafoma. Učenec izbere vodo, olje ali zrak, premer cevi 25, 50, 100 ali 250 mm in hitrost. Levi graf kaže padec tlaka na meter v odvisnosti od hitrosti; vsaka tekočina in cev ima svojo črto. Desni graf kaže koeficient trenja v odvisnosti od Reynoldsovega števila; vse točke so na eni krivulji. Začetek: voda, 25 mm, 1,02 m/s, Re 25 500, koeficient trenja 0,0250 po Blasiusovi enačbi, 520 Pa/m. V cevi 250 mm je ista točka pri 0,102 m/s in 0,52 Pa/m.
:::

V nadaljevanju pokažemo, zakaj to deluje in kako take kombinacije najdemo sami.

### Količina, enota, dimenzija

**Definicija.** Fizikalna **količina** je zmnožek številske vrednosti in enote. **Dimenzija** $[Q]$ pove, iz katerih osnovnih količin je sestavljena, ne glede na izbiro enote. Dolžina v metrih in dolžina v palcih imata različni enoti, a isto dimenzijo $\mathrm{L}$.

SI ima sedem osnovnih količin. V inženirstvu največkrat potrebujemo pet: maso $\mathrm{M}$ (kg), dolžino $\mathrm{L}$ (m), čas $\mathrm{T}$ (s), temperaturo $\Theta$ (K) in množino snovi $\mathrm{N}$ (mol). Druge izpeljemo:

| Količina | Enota | Dimenzija |
|---|---|---|
| sila | $\mathrm{N = kg\,m/s^2}$ | $\mathrm{M\,L\,T^{-2}}$ |
| tlak | $\mathrm{Pa = N/m^2}$ | $\mathrm{M\,L^{-1}\,T^{-2}}$ |
| energija | $\mathrm{J = N\,m}$ | $\mathrm{M\,L^2\,T^{-2}}$ |
| moč | $\mathrm{W = J/s}$ | $\mathrm{M\,L^2\,T^{-3}}$ |
| dinamična viskoznost | $\mathrm{Pa\,s}$ | $\mathrm{M\,L^{-1}\,T^{-1}}$ |

Koristne pretvorbe: $1\,\mathrm{bar} = 10^5\,\mathrm{Pa}$, $1\,\mathrm{atm} = 101\,325\,\mathrm{Pa}$, $1\,\mathrm{kWh} = 3{,}6 \cdot 10^6\,\mathrm{J}$, $1\,\mathrm{kcal} = 4184\,\mathrm{J}$, $1\,\mathrm{cP} = 1\,\mathrm{mPa\,s}$.

Pri dveh količinah množenje ni dovolj ali ni enolično:

- **Temperatura** ima v stopinjah Celzija premaknjeno ničlo, zato prištejemo: $T/\mathrm{K} = t/{}^\circ\mathrm{C} + 273{,}15$. *Razlika* temperatur pa je v obeh enotah številsko enaka.
- **Tlak** je lahko absoluten ali nadtlak. Manometer navadno kaže nadtlak, plinska enačba pa zahteva absolutni tlak $p = p_\mathrm{n} + p_\mathrm{zrak}$.

### Dimenzijska homogenost

**Pravilo.** Fizikalna enačba, ki velja v vsakem skladnem sistemu enot, je **dimenzijsko homogena**: vsi členi vsote in obe strani enačbe imajo isto dimenzijo.

Razlog je preprost. Če bi seštevali dolžino in čas, bi se ob prehodu z metrov na centimetre prvi člen povečal stokrat, drugi pa ne; enakost bi se podrla. Iz istega razloga morajo biti argumenti funkcij $\exp$, $\ln$ in $\sin$ brez dimenzije. Vrsta $e^x = 1 + x + x^2/2 + \dots$ namreč sešteva različne potence istega $x$.

Homogenost je nujna, ne pa zadostna. Enačba $\Delta p = \rho v^2$ je dimenzijsko pravilna, vendar o faktorju pred $\rho v^2$ dimenzije ne povedo ničesar.

**Empirične enačbe** pogosto niso zapisane homogeno. V zapisu $\alpha = 5{,}7 + 3{,}8\,v$ številki skrivata enoti in veljata le za predpisane enote $\alpha$ in $v$. Pred uporabo zamenjamo podatke ali pa pretvorimo koeficiente (Naloga 3).

### Brezdimenzijska števila

**Definicija.** Količina $\Pi$ je **brezdimenzijska**, če je $[\Pi] = 1$. Njena vrednost je enaka v vseh skladnih sistemih enot.

Večina znanih števil je razmerje dveh učinkov. V toku z značilno hitrostjo $v$ in dolžino $l$ je vztrajnostna sila reda velikosti $\rho v^2l^2$, viskozna pa $\eta\,(v/l)\,l^2$. Količnik da ravno Reynoldsovo število:

$$\frac{\rho v^2 l^2}{\eta v l} = \frac{\rho v l}{\eta} = \mathrm{Re}$$

| Število | Definicija | Primerja |
|---|---|---|
| Reynolds | $\mathrm{Re} = \dfrac{\rho v l}{\eta}$ | vztrajnost : viskoznost |
| Froude | $\mathrm{Fr} = \dfrac{v}{\sqrt{gl}}$ | vztrajnost : teža |
| Euler | $\mathrm{Eu} = \dfrac{\Delta p}{\rho v^2}$ | tlak : vztrajnost |
| Weber | $\mathrm{We} = \dfrac{\rho v^2 l}{\sigma}$ | vztrajnost : površinska napetost |
| Nusselt | $\mathrm{Nu} = \dfrac{\alpha l}{\lambda_\mathrm{t}}$ | prestop : prevod toplote |

V zadnjih dveh vrsticah je $\sigma$ površinska napetost, $\alpha$ koeficient prestopa toplote in $\lambda_\mathrm{t}$ toplotna prevodnost tekočine (ne koeficient trenja $\lambda$).

Pri vsakem številu povej, katera dolžina je $l$: v cevi premer, pri mešalu premer mešala, pri plošči njena dolžina. Zato »prelomne« vrednosti (v cevi $\mathrm{Re} \approx 2300$) ne smeš prenesti na drugo geometrijo.

### Koliko takih števil obstaja

Dimenzije količin $Q_1, \dots, Q_k$ zapišemo v **dimenzijsko matriko**: vsaka vrstica je osnovna dimenzija, vsak stolpec količina, v polju je eksponent. **Rang** $r$ je največje število količin, ki so dimenzijsko neodvisne (nobene dimenzije ne dobimo iz drugih z množenjem in potenciranjem).

**Izrek (Buckinghamov izrek Π).** Naj pozitivne količine $Q_1, \dots, Q_k$ povezuje enačba $f(Q_1, \dots, Q_k) = 0$, ki velja v vseh skladnih sistemih enot, in naj ima dimenzijska matrika rang $r$. Potem je enačba enakovredna zvezi

$$F(\Pi_1, \dots, \Pi_{k-r}) = 0$$

med $k - r$ neodvisnimi brezdimenzijskimi produkti potenc teh količin.

**Dokaz.**

1. Oštevilčimo tako, da so $Q_1, \dots, Q_r$ dimenzijsko neodvisne. Dimenzija vsake druge $Q_i$ je potem na en sam način zmnožek njihovih potenc. Zato obstajajo eksponenti, pri katerih je $\Pi_i = Q_i/(Q_1^{x_1}\cdots Q_r^{x_r})$ brez dimenzije. Takih produktov je $k - r$. Neodvisni so, ker vsak vsebuje svojo $Q_i$, ki je v drugih ni.
2. Če osnovne enote spremenimo, se vrednost $Q_i$ pomnoži s $c_1^{a_{1i}}\cdots c_m^{a_{mi}}$, kjer so $c_j > 0$ poljubni faktorji, $a_{ji}$ pa eksponenti iz matrike. Zahtevajmo, da imajo $Q_1, \dots, Q_r$ v novih enotah vrednost 1. Po logaritmiranju je to $r$ linearnih enačb za $\ln c_j$. Koeficienti so linearno neodvisni, zato rešitev obstaja.
3. V teh enotah je vrednost vsake druge $Q_i$ enaka $\Pi_i$, ker se $\Pi_i$ z enotami ne spremeni. Enačba velja tudi v njih: $f(1, \dots, 1, \Pi_1, \dots, \Pi_{k-r}) = 0$. To je iskana $F = 0$. Sklep velja tudi v obratni smeri, zato sta zvezi enakovredni. $\square$

Pozor: $r$ je **rang**, ne število osnovnih dimenzij, ki nastopajo. Navadno sta enaka, vedno pa ne. $\Delta p$, $\rho$ in $v$ vsebujejo $\mathrm{M}$, $\mathrm{L}$ in $\mathrm{T}$, toda $[\Delta p] = [\rho][v]^2$, zato je $r = 2$ in obstaja en produkt, $\mathrm{Eu}$.

### Postopek na primeru cevi

1. **Seznam:** $\Delta p/L$, $D$, $v$, $\rho$, $\eta$, torej $k = 5$. Cev je gladka in dolga, zato hrapavosti in vstopa ne štejemo.
2. **Rang:** $D$, $v$ in $\rho$ so dimenzijsko neodvisne, $r = 3$. Pričakujemo $5 - 3 = 2$ produkta.
3. **Ponavljajoče se količine:** izberemo $r$ neodvisnih, tu $\rho$, $v$, $D$. Iskane količine ne damo mednje, sicer bi nastopala v vseh produktih.
4. **Eksponenti:** $\Pi_1 = (\Delta p/L)\,\rho^a v^b D^c$ ima dimenzijo

   $$\mathrm{M^{1+a}\;L^{-2-3a+b+c}\;T^{-2-b}}$$

   Vsi eksponenti morajo biti 0, zato je $a = -1$, $b = -2$ in $c = 1$. Enako dobimo iz $\eta$ produkt $\Pi_2 = \eta/(\rho v D) = 1/\mathrm{Re}$.
5. **Zapis:** produkte smemo obrniti ali pomnožiti s številom. Sledi

   $$\frac{(\Delta p/L)\,D}{\rho v^2/2} = \lambda(\mathrm{Re})$$

Funkcije $\lambda(\mathrm{Re})$ izrek ne pove; dajo jo meritve ali teorija. Če pa ostane *en sam* produkt, mora biti konstanten. V počasnem, razvitem laminarnem toku gostota ne vpliva. Ostanejo $\Delta p/L$, $D$, $v$, $\eta$ in $4 - 3 = 1$ produkt:

$$\frac{\Delta p}{L} = C\,\frac{\eta v}{D^2}$$

Konstanto $C = 32$ da šele teorija (Hagen–Poiseuillov zakon) ali ena meritev.

### Modelna podobnost

Model (m) in izvedba (i) sta **geometrijsko podobna**, če imajo vse ustrezne dolžine isto razmerje $s = l_\mathrm{i}/l_\mathrm{m}$. **Kinematično podobna** sta, če je v ustreznih točkah povsod enako tudi razmerje hitrosti, **dinamično podobna** pa, če je enako razmerje vseh vrst sil.

**Posledica izreka.** Če sta sistema geometrijsko podobna, ju opisuje ista zveza $\Pi_1 = \Phi(\Pi_2, \dots)$ in imata enake vse neodvisne produkte $\Pi_2, \Pi_3, \dots$, potem imata enak tudi $\Pi_1$. Zato izmerjeni $\Pi_1$ z modela smemo prenesti na izvedbo.

:::premisli
Ladja je 25-krat daljša od modela. Upor je odvisen od valov ($\mathrm{Fr}$) in od viskoznosti ($\mathrm{Re}$). Model preskušamo v vodi. Ali lahko hkrati izpolnimo oba pogoja?
---
Ne. Enak $\mathrm{Fr}$ zahteva $v_\mathrm{m} = v_\mathrm{i}/\sqrt{25} = v_\mathrm{i}/5$, enak $\mathrm{Re}$ v isti tekočini pa $v_\mathrm{m} = 25\,v_\mathrm{i}$. Oboje bi šlo le s tekočino, ki ima $25^{3/2} = 125$-krat manjšo kinematično viskoznost $\nu = \eta/\rho$, takšne pa ni. V praksi ohranimo $\mathrm{Fr}$, viskozni del upora pa izračunamo posebej.
:::

Takemu kompromisu rečemo **delna podobnost**. Odločimo se za število, ki opisuje prevladujoči učinek, vpliv drugega pa ocenimo.

## Rešeni primeri

### Primer 1: podatki iz bioreaktorja

Merilni sistem bioreaktorja izpiše porabo kisika $120\,\mathrm{mg/(L\,h)}$. Model v računalniku zahteva $\mathrm{mol/(m^3\,s)}$. Molska masa kisika je $32{,}00\,\mathrm{g/mol}$.

**Podatki:** $r_\mathrm{m} = 120\,\mathrm{mg/(L\,h)}$, $M = 32{,}00\,\mathrm{g/mol}$
**Iščemo:** množinsko hitrost porabe $r_n$ v $\mathrm{mol/(m^3\,s)}$

:::formula
$r_n = \dfrac{r_\mathrm{m}}{M}$, prej pa vsako enoto pomnožimo z ustreznim ulomkom, enakim 1
:::

**Rešitev:**

1. $1\,\mathrm{mg/L} = 1\,\mathrm{g/m^3}$, ker se faktorja $10^{-3}$ v števcu in imenovalcu pokrajšata. Torej je $r_\mathrm{m} = 120\,\mathrm{g/(m^3\,h)}$.
2. Ura ima $3600\,\mathrm{s}$ in je v imenovalcu, zato delimo:

   $$r_\mathrm{m} = \frac{120}{3600}\,\mathrm{\frac{g}{m^3\,s}} = 0{,}0333\,\mathrm{\frac{g}{m^3\,s}}$$

3. Iz mase v množino delimo z molsko maso:

   $$r_n = \frac{0{,}0333}{32{,}00}\,\mathrm{\frac{mol}{m^3\,s}} = 1{,}04 \cdot 10^{-3}\,\mathrm{\frac{mol}{m^3\,s}}$$

4. Odgovor: poraba kisika je $1{,}04 \cdot 10^{-3}\,\mathrm{mol/(m^3\,s)}$.

### Primer 2: moč mešala

Moč $P$, ki jo mešalo odda kapljevini, je odvisna od gostote $\rho$, viskoznosti $\eta$, vrtilne frekvence $n$ in premera mešala $d$. Posoda ima pregrade, zato vrtinca na gladini ni in teža ne vpliva. Razmerja mer posode in mešala so stalna. Poišči brezdimenzijsko zvezo.

**Podatki:** $[P] = \mathrm{M\,L^2\,T^{-3}}$, $[\rho] = \mathrm{M\,L^{-3}}$, $[\eta] = \mathrm{M\,L^{-1}\,T^{-1}}$, $[n] = \mathrm{T^{-1}}$, $[d] = \mathrm{L}$
**Iščemo:** neodvisne brezdimenzijske produkte in zvezo med njimi

:::formula
število produktov je $k - r$; $\Pi_1 = P\rho^a n^b d^c$, $\Pi_2 = \eta\rho^a n^b d^c$
:::

**Rešitev:**

1. $k = 5$. Količine $\rho$, $n$, $d$ so dimenzijsko neodvisne, $r = 3$, zato sta produkta dva.
2. Za $\Pi_1$ izenačimo eksponente z 0. $\mathrm{M}$: $1 + a = 0$, zato $a = -1$. $\mathrm{T}$: $-3 - b = 0$, zato $b = -3$. $\mathrm{L}$: $2 - 3a + c = 0$, zato $c = -5$.
3. Za $\Pi_2$: $\mathrm{M}$ da $a = -1$, $\mathrm{T}$ da $b = -1$, $\mathrm{L}$ ($-1 - 3a + c = 0$) da $c = -2$.
4. Drugi produkt obrnemo, da dobimo Reynoldsovo število za mešanje. Prvi je **število moči** $\mathrm{Po}$:

   $$\mathrm{Po} = \frac{P}{\rho n^3 d^5}, \qquad \mathrm{Re} = \frac{\rho n d^2}{\eta}$$

5. Odgovor: velja $\mathrm{Po} = \Phi(\mathrm{Re})$. Namesto štirih spremenljivk v poskusu spreminjamo le $\mathrm{Re}$, na primer z vrtilno frekvenco.

### Primer 3: povečava mešalne posode

Fermentacijska brozga ($\rho_\mathrm{i} = 1100\,\mathrm{kg/m^3}$, $\eta_\mathrm{i} = 55\,\mathrm{mPa\,s}$, privzamemo newtonsko obnašanje) se bo mešala z mešalom premera $1{,}0\,\mathrm{m}$ pri $90\,\mathrm{min^{-1}}$. Model je geometrijsko podoben, v merilu $1 : 10$, v njem je voda ($1000\,\mathrm{kg/m^3}$; $1{,}0\,\mathrm{mPa\,s}$). S katero vrtilno frekvenco poženemo model? Na njegovi gredi nato izmerimo navor $0{,}072\,\mathrm{N\,m}$. Kolikšno moč potrebuje velika naprava?

**Podatki:** $\rho_\mathrm{i} = 1100\,\mathrm{kg/m^3}$, $\eta_\mathrm{i} = 0{,}055\,\mathrm{Pa\,s}$, $n_\mathrm{i} = 90\,\mathrm{min^{-1}}$, $d_\mathrm{i} = 1{,}0\,\mathrm{m}$; $\rho_\mathrm{m} = 1000\,\mathrm{kg/m^3}$, $\eta_\mathrm{m} = 1{,}0 \cdot 10^{-3}\,\mathrm{Pa\,s}$, $d_\mathrm{m} = 0{,}10\,\mathrm{m}$, $M_\mathrm{m} = 0{,}072\,\mathrm{N\,m}$
**Iščemo:** $n_\mathrm{m}$ in $P_\mathrm{i}$

:::formula
$\mathrm{Re}_\mathrm{m} = \mathrm{Re}_\mathrm{i} \Rightarrow \mathrm{Po}_\mathrm{m} = \mathrm{Po}_\mathrm{i}$, $\quad P = 2\pi n M$
:::

**Rešitev:**

1. Vrtilna frekvenca v osnovni enoti: $n_\mathrm{i} = 90/60\,\mathrm{s^{-1}} = 1{,}5\,\mathrm{s^{-1}}$.
2. Reynoldsovo število izvedbe:

   $$\mathrm{Re}_\mathrm{i} = \frac{1100 \cdot 1{,}5 \cdot 1{,}0^2}{0{,}055} = 3{,}0 \cdot 10^4$$

3. Enako mora imeti model, zato izrazimo $n_\mathrm{m} = \mathrm{Re}\,\eta_\mathrm{m}/(\rho_\mathrm{m}d_\mathrm{m}^2)$:

   $$n_\mathrm{m} = \frac{3{,}0 \cdot 10^4 \cdot 10^{-3}}{1000 \cdot 0{,}10^2}\,\mathrm{s^{-1}} = 3{,}0\,\mathrm{s^{-1}}$$

4. Moč modela:

   $$P_\mathrm{m} = 2\pi \cdot 3{,}0 \cdot 0{,}072\,\mathrm{W} = 1{,}36\,\mathrm{W}$$

5. Število moči:

   $$\mathrm{Po} = \frac{1{,}357}{1000 \cdot 3{,}0^3 \cdot 0{,}10^5} = 5{,}03$$

6. Isto $\mathrm{Po}$ velja za izvedbo, ker sta $\mathrm{Re}$ in geometrija enaka:

   $$P_\mathrm{i} = 5{,}03 \cdot 1100 \cdot 1{,}5^3 \cdot 1{,}0^5\,\mathrm{W} = 1{,}87 \cdot 10^4\,\mathrm{W}$$

7. Odgovor: model se vrti s $180\,\mathrm{min^{-1}}$, velika naprava potrebuje približno $18{,}7\,\mathrm{kW}$ na gredi.

### Primer 4: zdaj ti

Preliv jezu hidroelektrarne preskušamo na modelu v merilu $1 : 25$. Na modelu izmerimo hitrost $0{,}60\,\mathrm{m/s}$ in pretok $4{,}0\,\mathrm{L/s}$. Tok s prosto gladino obvladuje teža. Kolikšna sta hitrost in pretok na pravem prelivu?

**Podatki:** $s = 25$, $v_\mathrm{m} = 0{,}60\,\mathrm{m/s}$, $q_\mathrm{m} = 4{,}0\,\mathrm{L/s} = 4{,}0 \cdot 10^{-3}\,\mathrm{m^3/s}$
**Iščemo:** $v_\mathrm{i}$ in $q_\mathrm{i}$

:::formula
$\mathrm{Fr}_\mathrm{m} = \mathrm{Fr}_\mathrm{i}$, $\quad q_V = vA$
:::

**Rešitev:**

1. Enak $\mathrm{Fr}$ pomeni $v_\mathrm{i}/\sqrt{l_\mathrm{i}} = v_\mathrm{m}/\sqrt{l_\mathrm{m}}$, ker je $g$ enak. Sledi $v_\mathrm{i} = v_\mathrm{m}\sqrt{s}$.
2. Ploščina se poveča za $s^2$. Določi, s katero potenco $s$ raste pretok, in izračunaj oba rezultata:

:::premisli
Kolikšna sta $v_\mathrm{i}$ in $q_\mathrm{i}$?
---
Hitrost je

$$v_\mathrm{i} = 0{,}60 \cdot 5\,\mathrm{m/s} = 3{,}0\,\mathrm{m/s}$$

Pretok raste s $s^{1/2} \cdot s^2 = s^{5/2} = 3125$, zato je

$$q_\mathrm{i} = 3125 \cdot 4{,}0 \cdot 10^{-3}\,\mathrm{\frac{m^3}{s}} = 12{,}5\,\mathrm{\frac{m^3}{s}}$$
:::

## Pogoste napake

- **Potence pri pretvorbi.** »$1\,\mathrm{cm^2}$ je $10^{-2}\,\mathrm{m^2}$.« Potenca velja za celotno enoto: $(10^{-2}\,\mathrm{m})^2 = 10^{-4}\,\mathrm{m^2}$.
- **Pozabljene minute.** V $\mathrm{Re}$ in $\mathrm{Po}$ vstavi vrtilno frekvenco v $\mathrm{s^{-1}}$, pretok pa v $\mathrm{m^3/s}$. Napaka pri $\mathrm{Po}$ je $60^3$-kratna, ker je $n$ na tretjo potenco.
- **Rang zamenjan s številom dimenzij.** Trditev »nastopajo M, L in T, torej $r = 3$« je le domneva. Preveri, ali res obstajajo tri dimenzijsko neodvisne količine.
- **Enaka hitrost namesto enakega števila.** Podobnost ne zahteva enakih hitrosti. Če model pomanjšaš in hitrost ohraniš, se $\mathrm{Re}$ in $\mathrm{Fr}$ spremenita.
- **Izpuščena ali odvečna količina.** Izrek ne opozori na napačen seznam. Izpuščena viskoznost da lepo, a napačno zvezo; dodana nepomembna količina da odvečen produkt.

## Povzetek

- Enote pretvarjamo z množenjem z ulomki, enakimi 1; pri temperaturi v $^\circ\mathrm{C}$ upoštevamo še premik ničle.
- **Dimenzijska homogenost**: vsi členi enačbe imajo isto dimenzijo, argumenti $\exp$, $\ln$, $\sin$ so brez dimenzije.
- **Brezdimenzijsko število** ima enako vrednost v vseh skladnih sistemih enot in navadno primerja dva učinka:

$$\mathrm{Re} = \frac{\rho v l}{\eta}, \qquad \mathrm{Fr} = \frac{v}{\sqrt{gl}}$$

- **Buckinghamov izrek**: zveza med $k$ količinami z rangom dimenzijske matrike $r$ je zveza med $k - r$ neodvisnimi brezdimenzijskimi produkti.
- Če je produkt en sam, je konstanten; vrednosti konstante analiza ne pove.
- **Modelna podobnost**: enaka geometrija in enaki vsi neodvisni produkti ⇒ enak tudi iskani produkt.
- $\mathrm{Re}$ in $\mathrm{Fr}$ v isti tekočini in pomanjšanem modelu ne moreta biti hkrati enaka kot v izvedbi.

## Za izpit

Znati moraš povedati:

- razliko med količino, enoto in dimenzijo ter pravilo dimenzijske homogenosti z utemeljitvijo;
- Buckinghamov izrek z vsemi pogoji in dokaz s spremembo osnovnih enot;
- postopek določanja produktov in zahteve za ponavljajoče se količine;
- definicije in pomen $\mathrm{Re}$, $\mathrm{Fr}$, $\mathrm{Eu}$, $\mathrm{We}$, $\mathrm{Nu}$;
- geometrijsko, kinematično in dinamično podobnost ter zakaj $\mathrm{Re}$ in $\mathrm{Fr}$ hkrati navadno nista izpolnjena.

### Naloga 1

Natančno navedi Buckinghamov izrek in dokaži, da obstaja $k - r$ neodvisnih produktov ter da jih povezuje enačba $F = 0$. Nato ga uporabi: lastna frekvenca nihanja kapljice $f_0$ je odvisna od gostote $\rho$, površinske napetosti $\sigma$ (enota $\mathrm{N/m}$) in polmera $R$. Utemelji, koliko različnih kapljic moraš najmanj izmeriti.

**Rešitev:**

1. Pogoji: količine so pozitivne, enačba $f(Q_1, \dots, Q_k) = 0$ velja v vseh skladnih sistemih enot, rang dimenzijske matrike je $r$. Trditev: enačba je enakovredna $F(\Pi_1, \dots, \Pi_{k-r}) = 0$.
2. Izberemo $r$ dimenzijsko neodvisnih količin. Vsako od drugih $k - r$ delimo z zmnožkom njihovih potenc, ki ima isto dimenzijo. Nastali produkti so neodvisni, ker vsak vsebuje svojo količino.
3. Osnovne enote izberemo tako, da imajo neodvisne količine vrednost 1. To je mogoče, ker ima sistem za logaritme faktorjev linearno neodvisne vrstice.
4. V teh enotah so vrednosti drugih količin kar $\Pi_i$, zato je $f(1, \dots, 1, \Pi_1, \dots) = 0$. $\square$
5. Kapljica: $[f_0] = \mathrm{T^{-1}}$, $[\rho] = \mathrm{M\,L^{-3}}$, $[\sigma] = \mathrm{M\,T^{-2}}$, $[R] = \mathrm{L}$. Količine $\rho$, $\sigma$, $R$ so neodvisne, zato je $4 - 3 = 1$ produkt.
6. Ker je $[\sigma/(\rho R^3)] = \mathrm{T^{-2}}$, velja

   $$f_0 = C\sqrt{\frac{\sigma}{\rho R^3}}$$

7. Odgovor: neznana je le konstanta $C$, zato načeloma zadošča ena kapljica. Druge meritve služijo preverjanju, ali je bil seznam količin popoln.

### Naloga 2

Hitrost usedanja kroglice $v$ je odvisna od premera $d$, gostote tekočine $\rho$, viskoznosti $\eta$ in razlike specifičnih tež $\gamma = (\rho_\mathrm{s} - \rho)g$. (a) Izpelji zvezo med dvema produktoma tako, da $v$ nastopa le v enem. (b) Zrno peska ($d = 0{,}20\,\mathrm{mm}$, $\rho_\mathrm{s} = 2650\,\mathrm{kg/m^3}$, obravnavamo ga kot kroglico) v vodi ($1000\,\mathrm{kg/m^3}$; $1{,}0\,\mathrm{mPa\,s}$) je premajhno za opazovanje. Kako velika steklena kroglica ($2500\,\mathrm{kg/m^3}$) ga posnema v mešanici glicerola in vode ($1200\,\mathrm{kg/m^3}$, $60\,\mathrm{mPa\,s}$)? (c) Kroglica se useda s hitrostjo $8{,}3\,\mathrm{cm/s}$. Kako hitro se useda zrno? Vzemi $g = 9{,}81\,\mathrm{m/s^2}$.

**Rešitev:**

1. (a) $k = 5$, $r = 3$, torej sta produkta dva. Za ponavljajoče se vzamemo $d$, $\rho$, $\eta$, saj $v$ ne sme biti med njimi.
2. Iz $v$ dobimo $\mathrm{Re} = \rho v d/\eta$. Iz $\gamma$ z $[\gamma] = \mathrm{M\,L^{-2}\,T^{-2}}$ dobimo $\gamma\rho^a\eta^b d^c$. $\mathrm{T}$: $-2 - b = 0$, zato $b = -2$. $\mathrm{M}$: $1 + a + b = 0$, zato $a = 1$. $\mathrm{L}$: $-2 - 3a - b + c = 0$, zato $c = 3$.

   $$\mathrm{Ar} = \frac{\gamma\rho d^3}{\eta^2}, \qquad \mathrm{Re} = \Phi(\mathrm{Ar})$$

   $\mathrm{Ar}$ je Arhimedovo število.
3. (b) Zrno:

   $$\gamma = 1650 \cdot 9{,}81\,\mathrm{\frac{N}{m^3}} = 1{,}619 \cdot 10^4\,\mathrm{\frac{N}{m^3}}$$

   $$\mathrm{Ar} = \frac{1{,}619 \cdot 10^4 \cdot 1000 \cdot (2{,}0 \cdot 10^{-4})^3}{(10^{-3})^2} = 129{,}5$$

4. Kroglica:

   $$\gamma_\mathrm{m} = 1300 \cdot 9{,}81\,\mathrm{\frac{N}{m^3}} = 1{,}275 \cdot 10^4\,\mathrm{\frac{N}{m^3}}$$

   Enak $\mathrm{Ar}$ zahteva

   $$d_\mathrm{m}^3 = \frac{129{,}5 \cdot 0{,}060^2}{1{,}275 \cdot 10^4 \cdot 1200}\,\mathrm{m^3} = 3{,}05 \cdot 10^{-8}\,\mathrm{m^3}$$

   Torej je $d_\mathrm{m} = 3{,}12\,\mathrm{mm}$.
5. (c) Reynoldsovo število kroglice:

   $$\mathrm{Re} = \frac{1200 \cdot 0{,}083 \cdot 3{,}12 \cdot 10^{-3}}{0{,}060} = 5{,}18$$

6. Zrno ima isti $\mathrm{Ar}$, zato tudi isti $\mathrm{Re}$:

   $$v = \frac{5{,}18 \cdot 10^{-3}}{1000 \cdot 2{,}0 \cdot 10^{-4}}\,\mathrm{\frac{m}{s}} = 0{,}0259\,\mathrm{\frac{m}{s}}$$

7. Odgovor: potrebujemo kroglico s premerom $3{,}1\,\mathrm{mm}$; zrno se useda s hitrostjo $2{,}6\,\mathrm{cm/s}$. Ker $\mathrm{Re}$ ni majhen, Stokesov zakon tu ne bi bil dober.

### Naloga 3

Za prestop toplote z gladke plošče na zrak pri hitrosti vetra do približno $5\,\mathrm{m/s}$ se uporablja empirična enačba $\alpha = 5{,}7 + 3{,}8\,v$, kjer je $\alpha$ v $\mathrm{W/(m^2\,K)}$ in $v$ v $\mathrm{m/s}$. Zapiši jo za $\alpha'$ v $\mathrm{kcal/(m^2\,h\,K)}$ in $v'$ v $\mathrm{km/h}$. Rezultat preveri pri $18\,\mathrm{km/h}$.

**Rešitev:**

1. Številski vrednosti: $v = v'/3{,}6$. Ker je $1\,\mathrm{W} = 3600\,\mathrm{J/h}$ in $1\,\mathrm{kcal} = 4184\,\mathrm{J}$, je

   $$\alpha' = \frac{3600}{4184}\,\alpha = 0{,}8604\,\alpha$$

2. Vstavimo:

   $$\alpha' = 0{,}8604\left(5{,}7 + \frac{3{,}8}{3{,}6}\,v'\right)$$

3. Prvi koeficient je $0{,}8604 \cdot 5{,}7 = 4{,}90$, drugi $0{,}8604 \cdot 3{,}8/3{,}6 = 0{,}908$.
4. Preizkus: $18\,\mathrm{km/h} = 5\,\mathrm{m/s}$. Prvotna enačba da $5{,}7 + 3{,}8 \cdot 5 = 24{,}7$, torej $24{,}7 \cdot 0{,}8604 = 21{,}25$. Nova da $4{,}90 + 0{,}908 \cdot 18 = 21{,}24$. Razlika je le zaokrožitev.
5. Odgovor: $\alpha' = 4{,}90 + 0{,}908\,v'$. Koeficienta imata enoti, zato se ob zamenjavi enot spremenita.

## Drugače: Uporaba v stroki

- **Programi in podatki.** Nasin orbiter Mars Climate Orbiter je bil leta 1999 izgubljen, ker je en program sunek sile zapisal v $\mathrm{lbf\,s}$, drugi pa ga je bral kot $\mathrm{N\,s}$. Faktor je približno $4{,}45$. Zato datoteke z meritvami nosijo enoto ob vsakem stolpcu.
- **Bioprocesi in živilstvo.** Ob povečavi mešalnih posod ni mogoče ohraniti vsega hkrati. Tehnolog izbere merilo, na primer enako moč na prostornino ali enak prenos kisika, ter preveri, kaj se je zgodilo z drugimi.
- **Metalurgija.** Tok taline v livarskih posodah preskušajo na prozornih vodnih modelih. Voda ima namreč pri sobni temperaturi podobno kinematično viskoznost kot staljeno jeklo.
- **Strojništvo.** Modele letal, vozil in stavb preskušajo v vetrovnikih. Koeficienti upora in vzgona so brezdimenzijski, zato veljajo tudi za izvedbo, če je podobnost dovolj dobra.
- **Prenosniki toplote.** Tabele prestopa toplote so zapisane kot zveze med $\mathrm{Nu}$, $\mathrm{Re}$ in $\mathrm{Pr}$. Prandtlovo število $\mathrm{Pr}$ primerja kinematično viskoznost s temperaturno prevodnostjo snovi.

## Drugače: Z analogijo

Pomisli na podobne trikotnike. Stranice so »dimenzijske«: v centimetrih ali palcih imajo različne vrednosti, na povečavi so daljše. Koti in razmerja stranic pa se ne spremenijo, ne glede na enoto in povečavo.

Če poznaš dva kota, je oblika določena. Dovolj je preučiti en trikotnik in rezultat velja za vse podobne; višino drevesa izmeriš s senco palice. Brezdimenzijska števila so »koti« fizikalnega sistema. Dve cevi z enakim $\mathrm{Re}$ sta kot podobna trikotnika: razmerje sil je v obeh enako, čeprav so tlaki in hitrosti povsem različni.

Analogija ima mejo. Pri trikotniku oblika določa vse, pri toku pa moraš najprej ugotoviti, *katera* števila sploh opisujejo pojav.

## Drugače: Bolj natančno

Produkt $\Pi = Q_1^{x_1}\cdots Q_k^{x_k}$ je brez dimenzije natanko tedaj, ko eksponenti rešijo homogeni sistem $\mathbf{A}\mathbf{x} = \mathbf{0}$, kjer je $\mathbf{A}$ dimenzijska matrika velikosti $m \times k$. Rešitve tvorijo vektorski prostor z razsežnostjo $k - r$. Množenje produktov ustreza seštevanju vektorjev, potenciranje množenju s številom.

Nabor produktov zato ni enoličen, kot ni enolična baza prostora. Namesto $(\lambda, \mathrm{Re})$ smemo vzeti $(\lambda \mathrm{Re}^2, \mathrm{Re})$. Ta izbira pride prav, ko je hitrost neznana, saj $\lambda \mathrm{Re}^2$ hitrosti ne vsebuje. Enako smo v Nalogi 2 izbrali $\mathrm{Ar}$.

Kot je v SI brez dimenzije (radian je razmerje loka in polmera), a na rezultat vpliva. Dimenzijska analiza ga ne »vidi«, zato ga na seznam dodamo kot samostojen produkt. Enako velja za geometrijska razmerja, kot je relativna hrapavost $\varepsilon/D$.

## Preveri se

? Tri izmed količin so brez dimenzije. Katera je vsiljivec? ($P$ je moč, $n$ vrtilna frekvenca, $d$ in $D$ sta premera.)
- $\dfrac{\rho v D}{\eta}$
~ To je Reynoldsovo število, razmerje vztrajnostnih in viskoznih sil.
- $\dfrac{P}{\rho n^3 d^5}$
~ To je število moči; $\rho n^3 d^5$ ima dimenzijo moči.
+ $\dfrac{\eta v}{\rho D}$
- $\dfrac{\Delta p}{\rho v^2}$
~ To je Eulerjevo število; $\rho v^2$ ima dimenzijo tlaka.
> $[\eta/\rho] = \mathrm{L^2\,T^{-1}}$ in $[v/D] = \mathrm{T^{-1}}$, zato ima vsiljivec dimenzijo $\mathrm{L^2\,T^{-2}}$ (kvadrat hitrosti).

? Voda ($\rho = 1000\,\mathrm{kg/m^3}$, $\eta = 1{,}0\,\mathrm{mPa\,s}$) teče s pretokom $2{,}4\,\mathrm{L/min}$ po cevi z notranjim premerom $8{,}0\,\mathrm{mm}$. Kolikšno je Reynoldsovo število glede na premer cevi?
= 6370 | 40
~ 382000 | Pretoka nisi pretvoril iz minut v sekunde; rezultat je 60-krat prevelik.
~ 1590 | V ploščini si premer vzel za polmer. Velja $A = \pi D^2/4$.
~ 3180 | V $\mathrm{Re}$ si vstavil polmer; v cevi je značilna dolžina premer.
> $q_V = 4{,}0 \cdot 10^{-5}\,\mathrm{m^3/s}$, $A = 5{,}03 \cdot 10^{-5}\,\mathrm{m^2}$, $v = 0{,}796\,\mathrm{m/s}$ in $\mathrm{Re} = 1000 \cdot 0{,}796 \cdot 0{,}0080/0{,}0010 \approx 6370$.

? Geometrijsko podoben model ventila v merilu $1 : 5$ preskušamo z isto tekočino in *enako hitrostjo* kot v izvedbi. Kaj je posledica?
- Podobnost je popolna, ker sta tekočina in hitrost enaki.
~ Odloča $\mathrm{Re}$, v katerem je tudi dolžina. Ta se je zmanjšala.
+ $\mathrm{Re}$ modela je petkrat manjši, zato izmerjenega $\mathrm{Eu}$ v splošnem ne smemo prenesti.
- $\mathrm{Re}$ modela je petkrat večji, zato hitrost v modelu zmanjšamo.
~ $\mathrm{Re}$ je premo sorazmeren z dolžino, zato se v manjšem modelu zmanjša, ne poveča.
> Za enak $\mathrm{Re}$ bi morala biti hitrost v modelu petkrat večja. Izjema je območje, kjer se $\mathrm{Eu}$ z $\mathrm{Re}$ skoraj ne spreminja več.

? Tlačna razlika $\Delta p$ med notranjostjo in zunanjostjo kapljice je odvisna od površinske napetosti $\sigma$ (enota $\mathrm{N/m}$) in polmera $R$. Kateri korak študentovega sklepa je prvi napačen?
- 1. korak: $[\Delta p] = \mathrm{M\,L^{-1}\,T^{-2}}$, $[\sigma] = \mathrm{M\,T^{-2}}$, $[R] = \mathrm{L}$.
~ Dimenzije so pravilne: $\mathrm{N/m} = \mathrm{kg/s^2}$.
+ 2. korak: Nastopajo tri osnovne dimenzije, zato je $r = 3$.
- 3. korak: Število produktov je $k - r$, kar je pri $k = 3$ in $r = 3$ enako 0.
~ Odštevanje je izpeljano prav iz prejšnjega koraka; napaka je nastala že prej.
> $\mathrm{M}$ in $\mathrm{T}$ nastopata le skupaj kot $\mathrm{M\,T^{-2}}$, zato je $r = 2$. Obstaja en produkt, $\Delta p\,R/\sigma$, in velja $\Delta p = C\sigma/R$ (teorija da $C = 2$).

? Razvrsti korake dimenzijske analize v pravilni vrstni red.
1. Zapiši vse količine, ki vplivajo na pojav, in njihove dimenzije.
2. Določi rang dimenzijske matrike in število produktov.
3. Izberi dimenzijsko neodvisne ponavljajoče se količine.
4. Iz pogoja, da so vsi eksponenti dimenzij enaki 0, izračunaj produkte.
5. Z meritvami določi funkcijo, ki produkte povezuje.
> Rang pove, koliko ponavljajočih se količin izbereš, zato pride pred izbiro. Funkcijo določijo šele meritve ali teorija.

<<RACUN
vrednost: 30*0.001/60 | 5.0*10^-4
vrednost: 5.0*10^-4/(pi*0.025^2/4) | 1.02
vrednost: 0.30*6894.76 | 2068.4
vrednost: 2068.5/4 | 517
vrednost: 1000*1.0186*0.025/0.001 | 2.55*10^4
vrednost: 517.1*0.025/(1000*1.0186^2/2) | 0.0249
vrednost: 0.3164/13050^0.25 | 0.0296
vrednost: 0.3164/100000^0.25 | 0.0178
vrednost: 0.3164/10000^0.25 | 0.0316
vrednost: 120/3600/32 | 1.04*10^-3
resi: 1+a=0, -3-b=0, 2-3*a+c=0 | a, b, c | a=-1, b=-3, c=-5
resi: 1+a=0, -2-b=0, -2-3*a+b+c=0 | a, b, c | a=-1, b=-2, c=1
vrednost: 1100*1.5/0.055 | 3.0*10^4
vrednost: 2*pi*3*0.072 | 1.357
vrednost: 1.357/(1000*27*10^-5) | 5.03
vrednost: 5.027*1100*1.5^3 | 1.87*10^4
vrednost: 25^2.5 | 3125
vrednost: 3125*0.004 | 12.5
vrednost: 1650*9.81*1000*(2*10^-4)^3/10^-6 | 129.5
vrednost: 1000*(129.5*0.06^2/(1300*9.81*1200))^(1/3) | 3.12
vrednost: 1200*0.083*0.00312/0.06 | 5.18
vrednost: 5.18*0.001/(1000*0.0002) | 0.0259
vrednost: 5.7*3600/4184 | 4.90
vrednost: 3.8/3.6*3600/4184 | 0.908
vrednost: 2.4/60000/(pi*0.008^2/4)*8000 | 6.37*10^3
>>

:::simboli
q_V | prostorninski pretok | q_V = vA | m^3/s |
D | notranji premer cevi | | m |
A | ploščina preseka | A = \frac{\pi D^2}{4} | m^2 |
v | hitrost (v cevi povprečna) | v = \frac{q_V}{A} | m/s |
\Delta p | tlačna razlika | | Pa |
L | dolžina cevi | | m | pokončna črka pomeni dimenzijo dolžine
\rho | gostota tekočine | | kg/m^3 |
\eta | dinamična viskoznost | | Pa\,s |
\mathrm{Re} | Reynoldsovo število | \mathrm{Re} = \frac{\rho v l}{\eta} | – | vztrajnost proti viskoznosti
\lambda | koeficient trenja v cevi | \lambda = \frac{(\Delta p/L)\,D}{\rho v^2/2} | – | odvisen od $\mathrm{Re}$
l | značilna dolžina | | m | v cevi premer
\mathrm{Fr} | Froudovo število | \mathrm{Fr} = \frac{v}{\sqrt{gl}} | – | vztrajnost proti teži
g | težni pospešek | | m/s^2 |
F | funkcija, ki povezuje brezdimenzijske produkte | | |
\Pi_1, \Pi_{k-r}, \Pi_2 | brezdimenzijski produkti | | – |
k | število količin | | – |
r | rang dimenzijske matrike | | – |
C | brezdimenzijska konstanta | | – | v laminarni cevi 32
\mathrm{M} | dimenzija mase | | |
\mathrm{L} | dimenzija dolžine | | |
\mathrm{T} | dimenzija časa | | |
a, b, c | eksponenti ponavljajočih se količin | | – |
r_\mathrm{m} | masna hitrost porabe kisika | | g/(m^3\,s) |
r_n | množinska hitrost porabe kisika | r_n = \frac{r_\mathrm{m}}{M} | mol/(m^3\,s) |
M | molska masa | | g/mol | v Primeru 3 je $M$ navor
P | moč na gredi mešala | P = 2\pi n M | W |
n | vrtilna frekvenca | | s^{-1} |
d | premer mešala oziroma kroglice | | m |
\mathrm{Po} | število moči | \mathrm{Po} = \frac{P}{\rho n^3 d^5} | – |
\mathrm{Re}_\mathrm{i}, \mathrm{Re}_\mathrm{m} | Reynoldsovo število izvedbe oziroma modela | | – |
\mathrm{Po}_\mathrm{i}, \mathrm{Po}_\mathrm{m} | število moči izvedbe oziroma modela | | – |
\mathrm{Fr}_\mathrm{i}, \mathrm{Fr}_\mathrm{m} | Froudovo število izvedbe oziroma modela | | – |
n_\mathrm{m} | vrtilna frekvenca modela | | s^{-1} |
P_\mathrm{i} | moč izvedbe | | W |
q_\mathrm{i} | prostorninski pretok izvedbe | | m^3/s |
s | razmerje dolžin izvedbe in modela | s = \frac{l_\mathrm{i}}{l_\mathrm{m}} | – |
f_0 | lastna frekvenca kapljice | f_0 = C\sqrt{\frac{\sigma}{\rho R^3}} | s^{-1} |
\sigma | površinska napetost | | N/m |
R | polmer kapljice | | m |
\gamma | razlika specifičnih tež | \gamma = (\rho_\mathrm{s} - \rho)g | N/m^3 |
\mathrm{Ar} | Arhimedovo število | \mathrm{Ar} = \frac{\gamma\rho d^3}{\eta^2} | – |
\Phi | neznana funkcija brezdimenzijskih števil | | |
d_\mathrm{m} | premer modelne kroglice | | m |
\alpha | koeficient prestopa toplote | | W/(m^2\,K) |
\alpha' | številska vrednost koeficienta v $\mathrm{kcal/(m^2\,h\,K)}$ | | |
v' | številska vrednost hitrosti v $\mathrm{km/h}$ | | |
:::
