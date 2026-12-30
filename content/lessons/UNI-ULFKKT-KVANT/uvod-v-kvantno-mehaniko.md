---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Izpitna naloga: *Raztopina barvila pinacianol najmočneje absorbira pri valovni dolžini $605\,\mathrm{nm}$. V verigi med dušikovima atomoma je $8$ elektronov, ki niso vezani na posamezen atom. Oceni, po kako dolgi poti se lahko gibljejo.*

Videti je, da podatki manjkajo. Kaj ima barva raztopine z dolžino molekule? Po klasični mehaniki nič: elektron v škatli ima lahko katerokoli energijo, zato škatla ne izbira barve. V kvantni mehaniki pa že sama dolžina škatle določi energije in s tem barvo. V Primeru 2 bo za odgovor dovolj ena vrstica računa.

Z istim računom načrtujejo plasti v polprevodniških laserjih, z njegovim nadaljevanjem pa razložijo mikroskop, ki otipa posamezne atome.

## Razlaga

### Kaj klasični sliki manjka

Dve dejstvi že poznaš. Pri **fotoefektu** svetloba energijo oddaja v obrokih $h\nu$. Delcu z gibalno količino $p$ pa pripada **de Brogliejeva valovna dolžina** $\lambda = h/p$, zato curek elektronov na kristalu tvori uklonsko sliko.

Kaj pa, če elektrone skozi dve reži pošiljamo tako redko, da je v napravi hkrati le eden? Preden prebereš naprej, v skici napovej, kaj bo na zaslonu po enem, po desetih in po tisoč elektronih. Nato eno režo zapri in poglej, kaj se zgodi na prej temnih mestih.

:::skica pika-za-piko/rezi
opis: Interaktivna skica. Elektroni z valovno dolžino 50 pm gredo posamič skozi dve reži, razmaknjeni za 250 nm, zaslon na razdalji 1,0 m pa beleži zadetke. Učenec napove, kaj bo na zaslonu po 1, 10 in 1000 elektronih. En elektron pusti eno piko, deset elektronov deset pik brez vidnega vzorca, po tisoč elektronih so vidne proge z razmikom 0,20 mm. Nato je ena reža zaprta: prog ni, na prej temnih mestih pa je zadetkov več. Učenec lahko izbira odprti reži in poskus ponovi z drugimi elektroni.
:::

Da gredo posamezne pike in proge res skupaj, pokaže poskus z zelo šibkim curkom elektronov, v katerem je v napravi hkrati večinoma največ en elektron. Izvedli so ga v Bologni v 70. letih in pri Hitachiju leta 1989; curka tam niso delili z režama, temveč z nabito nitko. Elektroni gredo mimo nje po obeh straneh, zato ima nitka enako vlogo kot dve reži. Vsak elektron na zaslonu pusti eno samo piko, nikoli razmazane lise. Iz tisočev pik pa počasi zrastejo interferenčne proge.

Elektron torej ni valovanje v smislu razmazane snovi in tudi ne klasična kroglica, ki ji samo ne poznamo poti. Valovno se obnaša nekaj drugega: količina, ki določa *verjetnost* za piko.

| | klasično | kvantno |
|---|---|---|
| stanje | $x$, $p$ | $\psi$ |
| napoved | izid | verjetnosti |
| zakon | Newtonov | valovna enačba |

### Valovna funkcija

Obravnavamo en delec z maso $m$, ki se giblje vzdolž osi $x$.

**Definicija.** Stanje delca opiše kompleksna **valovna funkcija** $\psi(x, t)$. Verjetnost, da ga ob meritvi lege najdemo med $a$ in $b$, je (**Bornovo pravilo**)

$$P(a \le x \le b) = \int_a^b \lvert\psi\rvert^2\,\mathrm dx$$

Količina $\lvert\psi\rvert^2 = \psi^*\psi$ je **verjetnostna gostota**; zvezdica pomeni konjugirano kompleksno vrednost, v kateri $\mathrm i$ zamenjamo z $-\mathrm i$. Delec nekje je, zato zahtevamo **normiranost**:

$$\int_{-\infty}^{\infty} \lvert\psi\rvert^2\,\mathrm dx = 1$$

Od tod enota: $\psi$ ima v eni razsežnosti enoto $\mathrm{m^{-1/2}}$. Število $\mathrm e^{\mathrm i\alpha} = \cos\alpha + \mathrm i\sin\alpha$ ima pri realnem $\alpha$ absolutno vrednost $1$. Funkciji $\psi$ in $\mathrm e^{\mathrm i\alpha}\psi$ s stalnim $\alpha$ zato dasta enake napovedi, torej opišeta isto stanje. Razlika faz med dvema *členoma* vsote pa je merljiva. Pri dveh odprtih režah je $\psi$ na zaslonu vsota prispevkov obeh rež: kjer sta v fazi, nastane svetla proga, kjer se izničita, temna.

Funkcija $\psi$ mora biti zvezna. Zvezen je tudi njen odvod, razen tam, kjer potencialna energija skoči v neskončnost.

### Operatorji in opazljivke

Ravni val $\mathrm e^{\mathrm ikx}$ ima valovno dolžino $2\pi/k$, torej po de Broglieju gibalno količino $p = \hbar k$, kjer je $\hbar = h/(2\pi)$. To število dobimo iz funkcije z odvajanjem: $-\mathrm i\hbar\frac{\mathrm d}{\mathrm dx}\mathrm e^{\mathrm ikx} = \hbar k\,\mathrm e^{\mathrm ikx}$. Zato gibalni količini priredimo **operator**, predpis, ki funkciji priredi funkcijo:

$$\hat p = -\mathrm i\hbar\frac{\partial}{\partial x}$$

Legi pripada množenje z $x$. Energiji pripada **Hamiltonov operator**, ki ga dobimo iz klasične energije $\frac{p^2}{2m} + V(x)$:

$$\hat H = -\frac{\hbar^2}{2m}\frac{\partial^2}{\partial x^2} + V(x)$$

**Definicija.** Operator $\hat A$ je **hermitski**, če za vse dopustne funkcije $\varphi$ in $\psi$ velja $\int \varphi^*\hat A\psi\,\mathrm dx = \int (\hat A\varphi)^*\psi\,\mathrm dx$. Dopustne so tiste, ki se dajo normirati, izpolnjujejo robne pogoje naloge in jim $\hat A$ priredi funkcijo, ki se tudi da normirati. Število $a$ in dopustna funkcija $\psi \neq 0$ sta njegova **lastna vrednost** in **lastna funkcija**, če je $\hat A\psi = a\psi$.

Merljive količine (**opazljivke**) opišemo s hermitskimi operatorji. Razlog je izrek.

**Izrek.** Lastne vrednosti hermitskega operatorja so realne. Normirani lastni funkciji, ki pripadata različnima lastnima vrednostma, sta ortogonalni: $\int \psi_1^*\psi_2\,\mathrm dx = 0$.

**Dokaz.** Naj bo $\hat A\psi_1 = a_1\psi_1$ in $\hat A\psi_2 = a_2\psi_2$. V definicijo vstavimo $\varphi = \psi_1$ in $\psi = \psi_2$: na levi dobimo $a_2\int\psi_1^*\psi_2\,\mathrm dx$, na desni $a_1^*\int\psi_1^*\psi_2\,\mathrm dx$. Če je $\psi_2 = \psi_1$, je integral enak $1$ in sledi $a_1 = a_1^*$. Če sta lastni vrednosti različni, je $(a_2 - a_1)\int\psi_1^*\psi_2\,\mathrm dx = 0$, zato je integral nič. $\blacksquare$

**Pravila meritve.** Naj ima vsaka lastna vrednost $a_n$ do faktorja eno samo normirano lastno funkcijo $\psi_n$ in naj se da normirano stanje zapisati kot $\psi = \sum_n c_n\psi_n$.

- Mogoči izidi so lastne vrednosti $a_n$.
- Izid $a_n$ dobimo z verjetnostjo $\lvert c_n\rvert^2$, kjer je $c_n = \int\psi_n^*\psi\,\mathrm dx$.
- Takoj po idealni meritvi z izidom $a_n$ je stanje $\psi_n$.

Povprečje izidov na mnogih enako pripravljenih delcih je **pričakovana vrednost**. V normiranem stanju je

$$\langle A\rangle = \int \psi^*\hat A\psi\,\mathrm dx$$

Razpršenost izidov meri standardni odklon $\sigma_A = \sqrt{\langle A^2\rangle - \langle A\rangle^2}$. V lastnem stanju je $\sigma_A = 0$: vsaka meritev da isto.

### Schrödingerjeva enačba

Kako se stanje spreminja, dokler ne merimo, pove **časovno odvisna Schrödingerjeva enačba**. Je osnovni zakon, ki ga ne izpeljemo, potrjujejo pa ga poskusi:

$$\mathrm i\hbar\frac{\partial\psi}{\partial t} = \hat H\psi$$

Naj $V$ ni odvisen od časa. Poskusimo z zmnožkom $\psi(x, t) = \psi(x)\,f(t)$ in delimo z njim:

$$\mathrm i\hbar\,\frac{f'(t)}{f(t)} = \frac{\hat H\psi(x)}{\psi(x)}$$

Leva stran je odvisna le od časa, desna le od lege. Enaki sta lahko samo, če sta obe ista konstanta $E$. Časovni del da $f = \mathrm e^{-\mathrm iEt/\hbar}$, krajevni pa **stacionarno Schrödingerjevo enačbo**

$$-\frac{\hbar^2}{2m}\frac{\mathrm d^2\psi}{\mathrm dx^2} + V(x)\,\psi = E\psi$$

To je enačba za lastne vrednosti energije. V stanju $\psi_n(x)\,\mathrm e^{-\mathrm iE_nt/\hbar}$ je $\lvert\psi\rvert^2$ neodvisna od časa, zato ga imenujemo **stacionarno stanje**. Enačba je linearna, zato je rešitev tudi vsota takih stanj. V neskončni jami in pri drugih sistemih s samimi ločenimi energijami tako zapišemo vsako stanje:

$$\psi(x, t) = \sum_n c_n\psi_n(x)\,\mathrm e^{-\mathrm iE_nt/\hbar}$$

Faze členov z različnimi energijami se razhajajo, zato se gostota lahko s časom spreminja, kot pokaže Primer 3.

### Delec v neskončni potencialni jami

Naj bo $V = 0$ za $0 < x < L$ in $V = \infty$ drugod. Zunaj jame je $\psi = 0$, zaradi zveznosti tudi $\psi(0) = \psi(L) = 0$. Znotraj velja

$$\psi'' = -k^2\psi$$

$$k^2 = \frac{2mE}{\hbar^2}$$

**Izpeljava.**

1. *Energija je pozitivna.* Stacionarno enačbo množimo s $\psi^*$ in integriramo po delih. Robni člen odpade, ostane $E = \frac{\hbar^2}{2m}\int_0^L\lvert\psi'\rvert^2\,\mathrm dx$. Integral bi bil nič le pri konstantni $\psi$, ta pa je zaradi robov enaka nič in ne opisuje delca.
2. *Splošna rešitev* je $\psi = A\sin kx + B\cos kx$. Iz $\psi(0) = 0$ sledi $B = 0$.
3. *Drugi rob:* $A\sin kL = 0$ z $A \neq 0$, zato je $kL = n\pi$, $n = 1, 2, 3, \dots$ Negativni $n$ spremeni le predznak $\psi$, torej ne da novega stanja.
4. *Normiranje:* $A^2\int_0^L\sin^2\frac{n\pi x}{L}\,\mathrm dx = A^2\frac{L}{2} = 1$.

$$\psi_n(x) = \sqrt{\frac{2}{L}}\,\sin\frac{n\pi x}{L}$$

$$E_n = \frac{\hbar^2\pi^2n^2}{2mL^2} = \frac{h^2n^2}{8mL^2}$$

$\blacksquare$

Energija je **kvantizirana**, ker mora valovna funkcija ustrezati *obema* robovoma; prost delec take omejitve nima. Za elektron v jami z $L = 1\,\mathrm{nm}$ je $E_1 = 0{,}376\,\mathrm{eV}$.

Primerjaj gostoto s klasično. Kroglica, ki se brez trenja odbija med stenama, je v naključnem trenutku povsod enako verjetna. Preden premakneš drsnik, napovej, koliko ničel ima gostota med stenama pri $n = 4$ in kaj se dogaja pri velikih $n$.

:::risba graf
opis: Verjetnostna gostota v jami med x = 0 in x = L za stanje n = {n}, v enotah 1/L. Krivulja ima {n} enako visokih vrhov z višino 2, na robovih je nič. Vodoravna črtkana črta pri 1 je klasična gostota. Pri začetni vrednosti n = 2 sta vrhova pri četrtini in treh četrtinah jame, na sredini je ničla.
x: 0 .. 1 | 0,25 | x/L
y: 0 .. 2,4 | 0,5 | gostota · L
drsnik: n | 1 .. 12 | 1 | 2 | kvantno število n
f: 2*(sin(n*pi*x))^2 | modra debelo
f: 1 | oranžna črtkano
podnapis: Gostota pri n = {n} in klasična vrednost (črtkano)
:::

Pri velikih $n$ so vrhovi tako gosti, da merilnik z dano ločljivostjo zazna le povprečje, to pa je klasična vrednost.

:::premisli
Elektron v neskončni jami je v stanju $n = 2$. Na sredini jame je verjetnostna gostota nič. Kako pride z leve polovice na desno, če na sredini nikoli ni?
---
Vprašanje predpostavi, da elektron potuje po tiru od leve proti desni. Stanje $n = 2$ takega tira ne vsebuje, določa le verjetnosti za izid meritve lege. Funkcija $\psi_2$ je ves čas različna od nič na obeh polovicah; ničla na sredini je enak pojav kot temna proga pri interferenci. Stanje, v katerem bi bil elektron zanesljivo v levi polovici, je drugo: v celi jami ni stacionarno in je sestavljeno iz več lastnih funkcij.
:::

### Načelo nedoločenosti

**Izrek (Heisenberg).** Za standardna odklona lege in gibalne količine v istem stanju velja

$$\sigma_x\sigma_p \ge \frac{\hbar}{2}$$

če sta oba končna in $\psi$ na robovih območja pada proti nič. Dokaz je v razdelku »Bolj natančno«.

Kaj trditev pravi? Pripravimo mnogo delcev v *istem* stanju. Na polovici merimo lego, na drugi polovici gibalno količino, vsak delec izmerimo enkrat. Širini obeh porazdelitev sta $\sigma_x$ in $\sigma_p$. Noben delec ni bil izmerjen dvakrat in merilniki so lahko poljubno dobri. Neenačba je torej lastnost *stanja*, ne nerodnosti pri merjenju. Da meritev stanje na splošno spremeni, je res, vendar je to druga trditev.

Preverimo za jamo. Zaradi simetrije je $\langle x\rangle = L/2$ in $\langle p\rangle = 0$. Ker je v jami $V = 0$, je $\langle p^2\rangle = 2mE_n$, torej $\sigma_p = \frac{n\pi\hbar}{L}$. Integral z $x^2$ da

$$\sigma_x = L\sqrt{\frac{1}{12} - \frac{1}{2n^2\pi^2}}$$

Pri $n = 1$ je zmnožek $0{,}568\,\hbar$, pri $n = 2$ že $1{,}670\,\hbar$. Od tod tudi razlaga **ničelne energije** $E_1 > 0$: v jami je $\sigma_x$ omejen, zato $\sigma_p$ in z njim $\langle p^2\rangle$ ne moreta biti nič. Ožja jama pomeni večjo najnižjo energijo.

### Pregrada, ki pušča

Prostemu delcu je v točki $x = 0$ na poti pregrada z višino $V_0$ in debelino $d$; pred njo in za njo je $V = 0$. Delec ima energijo $E < V_0$. Klasično se odbije. V pregradi pa je stacionarna enačba $\psi'' = \kappa^2\psi$ z

$$\kappa = \frac{\sqrt{2m(V_0 - E)}}{\hbar}$$

Rešitve so eksponentne funkcije, ne nič. Če je pregrada končno debela, valovna funkcija na drugi strani ni nič. Pojav je **tuneliranje**. Iz zveznosti $\psi$ in $\psi'$ na obeh robovih sledi **prepustnost**, delež curka, ki pride čez:

$$T = \left[1 + \frac{V_0^2\sinh^2\kappa d}{4E(V_0 - E)}\right]^{-1}$$

Pri tem je $\sinh u = \frac{1}{2}(\mathrm e^u - \mathrm e^{-u})$.

Pri debeli pregradi ($\kappa d \gg 1$) je $\sinh^2\kappa d \approx \frac{1}{4}\mathrm e^{2\kappa d}$, enica v oklepaju je zanemarljiva in

$$T \approx \frac{16E(V_0 - E)}{V_0^2}\,\mathrm e^{-2\kappa d}$$

Delec energije pri tem ne izgubi in si je tudi ne »izposodi«: vsa funkcija pripada eni sami energiji $E$. Pada le verjetnostna gostota.

:::premisli
Elektron in proton z enako energijo $E$ prileti na enako pregrado z višino $V_0 > E$. Pregrada je za oba debela. Kateri z večjo verjetnostjo pride skozi in zakaj?
---
Elektron. Prepustnost debele pregrade z debelino $d$ pada kot $\mathrm e^{-2\kappa d}$, kjer je $\kappa = \sqrt{2m(V_0 - E)}/\hbar$. Eksponent $2\kappa d$ je torej sorazmeren s korenom iz mase, proton pa ima približno $1836$-krat večjo maso, zato je njegov eksponent približno $43$-krat večji. Pri elektronu z $2\kappa d = 5$ je eksponentni faktor približno $7 \cdot 10^{-3}$, pri protonu približno $10^{-93}$. Kljub temu tudi protoni tunelirajo, če je pregrada dovolj tanka in nizka, na primer pri prenosu vodika v nekaterih encimih.
:::

### Jama v dveh in treh razsežnostih

Naj bo delec zaprt v kvadru s stranicami $L_x$, $L_y$, $L_z$ z neskončno visokimi stenami. Potencialna energija znotraj je nič, zato nastavek $\psi = X(x)\,Y(y)\,Z(z)$ enačbo razdeli na tri enodimenzionalne. Valovna funkcija je zmnožek treh sinusov, energije pa se seštejejo:

$$E = \frac{h^2}{8m}\left(\frac{n_x^2}{L_x^2} + \frac{n_y^2}{L_y^2} + \frac{n_z^2}{L_z^2}\right)$$

**Definicija.** Nivo je $g$-krat **degeneriran**, če mu pripada največ $g$ linearno neodvisnih lastnih funkcij.

V enodimenzionalni jami degeneracije ni. V kocki s stranico $L$ in $E_1 = \frac{h^2}{8mL^2}$ pa trojice, ki se razlikujejo le po vrstnem redu, dajo isto energijo:

| $(n_x, n_y, n_z)$ | $E/E_1$ | $g$ |
|---|---|---|
| $(1, 1, 1)$ | $3$ | $1$ |
| $(2, 1, 1)$ | $6$ | $3$ |
| $(2, 2, 1)$ | $9$ | $3$ |
| $(3, 1, 1)$ | $11$ | $3$ |
| $(2, 2, 2)$ | $12$ | $1$ |

Razlog je simetrija: kocke, zavrtene za $90^\circ$, ne ločimo od prvotne. Če eno stranico raztegnemo, se nivo $(2, 1, 1)$ razcepi. Redkeje se dve različni vsoti ujemata po naključju, na primer $5^2 + 1^2 + 1^2 = 3^2 + 3^2 + 3^2 = 27$.

## Rešeni primeri

V primerih so $h = 6{,}62607 \cdot 10^{-34}\,\mathrm{J\,s}$, $\hbar = 1{,}05457 \cdot 10^{-34}\,\mathrm{J\,s}$, masa elektrona $m_e = 9{,}10938 \cdot 10^{-31}\,\mathrm{kg}$, $c = 2{,}99792 \cdot 10^8\,\mathrm{m/s}$ in $1\,\mathrm{eV} = 1{,}60218 \cdot 10^{-19}\,\mathrm J$. Iz njih sledi priročna zveza za elektron: $\dfrac{h^2}{8m_eL^2} = \dfrac{0{,}37603\,\mathrm{eV\,nm^2}}{L^2}$. Za fotone je $hc = 1239{,}84\,\mathrm{eV\,nm}$.

### Primer 1 (lažji): kje je elektron

Elektron je v neskončni jami, široki $1{,}00\,\mathrm{nm}$. Kolikšna je verjetnost, da ga ob meritvi najdemo v levi tretjini jame, če je v stanju $n = 1$, $n = 2$ ali $n = 3$? Kolikšna je pripadajoča energija?

**Podatki:** $L = 1{,}00\,\mathrm{nm}$, $n = 1; 2; 3$, območje $0 \le x \le L/3$
**Iščemo:** $P_n$, $E_n$

:::formula
$P_n = \displaystyle\int_0^{L/3}\frac{2}{L}\sin^2\frac{n\pi x}{L}\,\mathrm dx$, $\quad E_n = \dfrac{h^2n^2}{8m_eL^2}$
:::

**Rešitev:**

1. Kvadrat sinusa zapišemo kot $\sin^2u = \frac{1}{2}(1 - \cos 2u)$, ker znamo kosinus takoj integrirati.
2. Dobimo $P_n = \dfrac{1}{3} - \dfrac{1}{2\pi n}\sin\dfrac{2\pi n}{3}$. Prvi člen je klasična napoved, drugi kvantni popravek.
3. Za $n = 1$: $P_1 = \frac{1}{3} - \frac{0{,}8660}{2\pi} \approx 0{,}196$, ker je gostota največja na sredini.
4. Za $n = 2$: $P_2 = \frac{1}{3} + \frac{0{,}8660}{4\pi} \approx 0{,}402$, ker je vrh pri $L/4$.
5. Za $n = 3$ je $\sin 2\pi = 0$ in $P_3 = \frac{1}{3}$: v vsaki tretjini je natanko en vrh.
6. Energije: $E_1 \approx 0{,}376$, $E_2 = 4 \cdot 0{,}37603 \approx 1{,}504$ in $E_3 = 9 \cdot 0{,}37603 \approx 3{,}384$ (v $\mathrm{eV}$).
7. Odgovor: verjetnosti so $19{,}6\,\%$; $40{,}2\,\%$ in $33{,}3\,\%$, energije pa $0{,}376$; $1{,}504$ in $3{,}384\,\mathrm{eV}$.

### Primer 2: barvilo iz uvoda

Pinacianol v etanolu najmočneje absorbira pri približno $605\,\mathrm{nm}$. Veriga med dušikovima atomoma ima $6$ vezi in $8$ delokaliziranih elektronov. Elektrone obravnavaj kot neodvisne delce v neskončni jami, v vsakem nivoju sta največ dva. (a) Kolikšna je dolžina jame? (b) Primerjaj jo z dolžino verige, če za vez vzameš $0{,}139\,\mathrm{nm}$, kolikor meri vez v benzenu. (c) Kaj se zgodi z valovno dolžino, če verigo podaljšamo za dva ogljikova atoma in dva elektrona?

**Podatki:** $\lambda = 605\,\mathrm{nm}$, $N = 8$, $6$ vezi po $0{,}139\,\mathrm{nm}$
**Iščemo:** $L$, primerjavo, $\lambda'$

:::formula
$\dfrac{hc}{\lambda} = E_{N/2 + 1} - E_{N/2} = \dfrac{h^2}{8m_eL^2}(N + 1)$ $\;\Rightarrow\;$ $L = \sqrt{\dfrac{(N + 1)h\lambda}{8m_ec}}$
:::

**Rešitev:**

1. Osem elektronov zasede nivoje do $n = 4$. Foton z najmanjšo energijo dvigne elektron s četrtega na peti nivo, razlika kvadratov je $25 - 16 = 9$.
2. Energija fotona je $hc/\lambda \approx 2{,}049\,\mathrm{eV}$.
3. (a) $L^2 = \dfrac{9 \cdot 0{,}37603}{2{,}0493} \approx 1{,}651$ (v $\mathrm{nm^2}$), zato je $L \approx 1{,}285\,\mathrm{nm}$.
4. (b) Veriga meri $6 \cdot 0{,}139 = 0{,}834$ (v nanometrih). Jama je za $0{,}45\,\mathrm{nm}$ daljša: konca molekule nista neskončni steni, elektroni segajo še v obroča ob dušikih.
5. (c) Jama se podaljša za dve vezi na $1{,}285 + 0{,}278 = 1{,}563$ (v nanometrih), $N = 10$ in razlika kvadratov je $36 - 25 = 11$. Energija je $\dfrac{11 \cdot 0{,}37603}{1{,}563^2} \approx 1{,}693$ (v $\mathrm{eV}$), kar ustreza približno $732\,\mathrm{nm}$.
6. Odgovor: elektroni se gibljejo po poti, dolgi približno $1{,}29\,\mathrm{nm}$. Pri daljši verigi model napove premik proti rdečemu. Dolžina $L$ je tu prilagojena enemu podatku, zato je preizkus modela šele napoved v (c).

### Primer 3 (izpitna raven): stanje, ki niha

Elektron v jami z $L = 1{,}00\,\mathrm{nm}$ je ob $t = 0$ v stanju $\psi = \frac{1}{\sqrt 2}(\psi_1 + \psi_2)$. (a) Katere energije lahko izmerimo, s kolikšno verjetnostjo, in kolikšni sta $\langle E\rangle$ in $\sigma_E$? (b) Izračunaj $\langle x\rangle$ v odvisnosti od časa in nihajni čas. (c) Kolikšna je ob $t = 0$ verjetnost, da je elektron v levi polovici?

**Podatki:** $c_1 = c_2 = \frac{1}{\sqrt 2}$, $E_1 = 0{,}37603\,\mathrm{eV}$, $E_2 = 4E_1$, $L = 1{,}00\,\mathrm{nm}$
**Iščemo:** $\langle E\rangle$, $\sigma_E$, $\langle x\rangle(t)$, $t_0$, $P$

:::formula
$\langle E\rangle = \sum_n\lvert c_n\rvert^2E_n$, $\quad \omega = \dfrac{E_2 - E_1}{\hbar}$, $\quad \displaystyle\int_0^Lx\,\psi_1\psi_2\,\mathrm dx = -\frac{16L}{9\pi^2}$
:::

**Rešitev:**

1. (a) Izida sta $E_1$ in $E_2$, vsak z verjetnostjo $\frac{1}{2}$. Povprečje je $\langle E\rangle = 2{,}5E_1 \approx 0{,}940\,\mathrm{eV}$; tega izida ne dobimo pri nobeni posamezni meritvi.
2. Oba izida sta od povprečja oddaljena za $1{,}5E_1$, zato je $\sigma_E = 1{,}5E_1 \approx 0{,}564\,\mathrm{eV}$.
3. (b) Vsak člen dobi svojo fazo. V $\lvert\psi\rvert^2$ skupna faza odpade, ostane razlika:
   $$\lvert\psi\rvert^2 = \tfrac{1}{2}\psi_1^2 + \tfrac{1}{2}\psi_2^2 + \psi_1\psi_2\cos\omega t$$
4. Prva člena sta simetrična glede na sredino in skupaj prispevata $L/2$. Mešani člen da
   $$\langle x\rangle = \frac{L}{2} - \frac{16L}{9\pi^2}\cos\omega t$$
5. Amplituda je $\frac{16}{9\pi^2} \approx 0{,}180$ (v enotah $L$), torej $0{,}18\,\mathrm{nm}$.
6. Nihajni čas je $t_0 = \dfrac{h}{E_2 - E_1} = \dfrac{h}{3E_1} \approx 3{,}67 \cdot 10^{-15}\,\mathrm s$.
7. (c) Prva člena data skupaj $\frac{1}{2}$. Mešani: $\int_0^{L/2}\psi_1\psi_2\,\mathrm dx = \frac{4}{3\pi}$, zato je $P = \frac{1}{2} + \frac{4}{3\pi} \approx 0{,}924$.
8. Odgovor: energija je $0{,}376$ ali $1{,}504\,\mathrm{eV}$, povprečje $0{,}940\,\mathrm{eV}$. Težišče gostote niha z amplitudo $0{,}18\,\mathrm{nm}$ in časom $3{,}67\,\mathrm{fs}$; na začetku je elektron z verjetnostjo $92\,\%$ v levi polovici. V vsakem od obeh stanj samem zase bi gostota mirovala.

### Primer 4 – zdaj ti: konica, ki čuti atome

V tunelskem mikroskopu elektroni tunelirajo skozi vakuumsko režo med kovinsko konico in vzorcem. Pregrada je za $4{,}5\,\mathrm{eV}$ višja od energije elektronov (izbrana vrednost, značilna za kovine). Tok je sorazmeren z $\mathrm e^{-2\kappa d}$. Kolikokrat se poveča, če se konica približa za $0{,}100\,\mathrm{nm}$? Kolikšno spremembo razdalje pomeni $1$-odstotna sprememba toka?

**Podatki:** $V_0 - E = 4{,}5\,\mathrm{eV}$, $\Delta d = 0{,}100\,\mathrm{nm}$, sprememba toka $1\,\%$
**Iščemo:** razmerje tokov, $\delta$

:::formula
$\kappa = \dfrac{\sqrt{2m_e(V_0 - E)}}{\hbar}$, $\quad \dfrac{I'}{I} = \mathrm e^{2\kappa\,\Delta d}$
:::

**Rešitev:**

1. Pregrada je visoka $4{,}5 \cdot 1{,}60218 \cdot 10^{-19} \approx 7{,}2098 \cdot 10^{-19}$ (v joulih). Števec je $\sqrt{2 \cdot 9{,}10938 \cdot 10^{-31} \cdot 7{,}2098 \cdot 10^{-19}} \approx 1{,}1461 \cdot 10^{-24}$, zato je $\kappa \approx 1{,}087 \cdot 10^{10}\,\mathrm{m^{-1}} = 10{,}87\,\mathrm{nm^{-1}}$.
2. Naprej sam: izračunaj razmerje tokov in razdaljo $\delta$, pri kateri se tok spremeni za $1\,\%$.

:::premisli
Tok v tunelskem mikroskopu je sorazmeren z $\mathrm e^{-2\kappa d}$, kjer je $\kappa = 10{,}87\,\mathrm{nm^{-1}}$ in $d$ širina reže. Kolikokrat se tok poveča, če se konica približa za $0{,}100\,\mathrm{nm}$, in kolikšen premik ga poveča za $1\,\%$?
---
Razmerje je $\mathrm e^{2 \cdot 10{,}87 \cdot 0{,}100} = \mathrm e^{2{,}174} \approx 8{,}8$. Za $1\,\%$ velja $2\kappa\delta = \ln 1{,}01$, zato je $\delta \approx 4{,}6 \cdot 10^{-4}\,\mathrm{nm}$, slaba pol tisočinke nanometra. Mikroskop je občutljiv zato, ker je tok od razdalje odvisen eksponentno; pri dovolj ostri konici ga večina teče skozi atom, ki je vzorcu najbližji.
:::

## Pogoste napake

- **»Elektron je val, razmazan po jami.«** Ob meritvi lege najdemo cel elektron na enem mestu, nikoli pol naboja. Razmazana je verjetnost. Vsaka pika na zaslonu je en elektron, proge nastanejo iz mnogih.
- **»Nedoločenost je posledica slabih merilnikov ali motenja z merjenjem.«** V neenačbi $\sigma_x\sigma_p \ge \hbar/2$ merilnika ni. Standardna odklona sta lastnosti stanja in ju dobimo tudi, če lego in gibalno količino merimo na različnih, enako pripravljenih delcih.
- **»Meritev energije da pričakovano vrednost.«** Posamezna meritev da eno od lastnih vrednosti. Pričakovana vrednost je povprečje mnogih in je lahko število, ki ga nobena meritev ne da.
- **»Najnižje stanje ima $n = 0$ in energijo nič.«** Pri $n = 0$ je $\psi$ povsod nič in ne opisuje delca. Klasično mirovanje bi zahtevalo hkrati $\sigma_x = 0$ in $\sigma_p = 0$.
- **»Za tuneliranje si delec izposodi energijo, zato pride skozi počasnejši.«** Energija je na obeh straneh ista. Manjša je amplituda, torej verjetnost, ne hitrost.

## Povzetek

- **Bornovo pravilo:** $\lvert\psi\rvert^2$ je verjetnostna gostota za lego, $\int\lvert\psi\rvert^2\,\mathrm dx = 1$.
- **Opazljivke** so hermitski operatorji; mogoči izidi so njihove lastne vrednosti, izid $a_n$ ima verjetnost $\lvert c_n\rvert^2$.
- **Pričakovana vrednost** je povprečje izidov: $\langle A\rangle = \int\psi^*\hat A\psi\,\mathrm dx$.
- **Schrödingerjeva enačba:**

$$\mathrm i\hbar\frac{\partial\psi}{\partial t} = \hat H\psi$$

- **Stacionarno stanje** zadošča $\hat H\psi = E\psi$; njegova gostota se s časom ne spreminja.
- **Neskončna jama:**

$$E_n = \frac{h^2n^2}{8mL^2}$$

- **Nedoločenost** je lastnost stanja:

$$\sigma_x\sigma_p \ge \frac{\hbar}{2}$$

- **Tuneliranje:** pri debeli pregradi je prepustnost sorazmerna z $\mathrm e^{-2\kappa d}$; energija se ne spremeni.
- **Degeneracija:** v kocki ima prvi vzbujeni nivo tri stanja, ker so stranice enake.

## Za izpit

Znati moraš povedati:

- Bornovo pravilo, normiranost in zveznost valovne funkcije;
- definicijo hermitskega operatorja in dokaz, da so lastne vrednosti realne, lastne funkcije pri različnih vrednostih pa ortogonalne;
- kako iz časovno odvisne enačbe s separacijo dobiš stacionarno in zakaj je gostota stacionarnega stanja stalna;
- celotno izpeljavo energij in valovnih funkcij v neskončni jami;
- natančen pomen načela nedoločenosti in kaj z njim *ni* mišljeno;
- kako je tuneliranje odvisno od mase, višine in debeline pregrade.

### Naloga 1

Kvantno piko iz galijevega arzenida opišemo kot kocko s stranico $10{,}0\,\mathrm{nm}$ in neskončno visokimi stenami. Elektron se v kristalu obnaša, kot da bi imel maso $m^* = 0{,}067\,m_e$. Mere so izmišljene. (a) Izračunaj energije prvih treh nivojev, merjene od dna jame, in njihove degeneracije. (b) Katero valovno dolžino absorbira elektron pri prehodu z najnižjega na naslednji nivo? (c) Eno stranico podaljšamo na $11{,}0\,\mathrm{nm}$. Kako se razcepi drugi nivo in kolikšna je zdaj največja valovna dolžina prehoda iz osnovnega stanja?

**Rešitev:**

1. (a) Enota energije je $\varepsilon = \dfrac{h^2}{8m^*L^2} = \dfrac{0{,}37603}{0{,}067 \cdot 100} \approx 0{,}05612$ (v $\mathrm{eV}$).
2. Nivoji so $3\varepsilon \approx 168{,}4\,\mathrm{meV}$ ($g = 1$), $6\varepsilon \approx 336{,}7\,\mathrm{meV}$ ($g = 3$) in $9\varepsilon \approx 505{,}1\,\mathrm{meV}$ ($g = 3$).
3. (b) Razlika je $3\varepsilon \approx 168{,}4\,\mathrm{meV}$, zato je $\lambda = \dfrac{1239{,}84}{0{,}16837} \approx 7364$ (v nanometrih), v infrardečem.
4. (c) Naj bo podaljšana stranica $x$. Njen člen se pomnoži z $r = 10^2/11^2 \approx 0{,}8264$.
5. Osnovno stanje: $(2 + r)\varepsilon \approx 158{,}6\,\mathrm{meV}$.
6. Stanje $(2, 1, 1)$: $(2 + 4r)\varepsilon \approx 297{,}8\,\mathrm{meV}$. Stanji $(1, 2, 1)$ in $(1, 1, 2)$: $(5 + r)\varepsilon \approx 327{,}0\,\mathrm{meV}$. Stranici $y$ in $z$ sta še enaki, zato nivo ostane dvakrat degeneriran.
7. Najmanjša razlika je $3r\varepsilon \approx 139{,}1\,\mathrm{meV}$, valovna dolžina približno $8{,}91\,\mathrm{\mu m}$.
8. Odgovor: trikrat degenerirani nivo se razcepi na enojnega pri $297{,}8\,\mathrm{meV}$ in dvojnega pri $327{,}0\,\mathrm{meV}$; prva absorpcija se premakne s $7{,}36$ na $8{,}91\,\mathrm{\mu m}$.

### Naloga 2

Delec v neskončni jami je ob $t = 0$ v stanju $\psi(x) = Ax(L - x)$ za $0 \le x \le L$. (a) Določi pozitivno konstanto $A$. (b) Izračunaj $\langle E\rangle$ in ga primerjaj z $E_1$. (c) S kolikšno verjetnostjo meritev energije da $E_1$? (d) Preveri načelo nedoločenosti. (e) Študent izračuna $\hat H\hat H\psi = 0$ in sklepa, da je $\langle E^2\rangle = 0$. Kaj je narobe in kolikšen je $\langle E^2\rangle$?

**Rešitev:**

1. (a) $\int_0^Lx^2(L - x)^2\,\mathrm dx = \dfrac{L^5}{30}$, zato je $A = \sqrt{30/L^5}$.
2. (b) Drugi odvod je $\psi'' = -2A$, torej $\hat H\psi = \dfrac{\hbar^2A}{m}$. Od tod
   $$\langle E\rangle = \frac{\hbar^2A^2}{m}\int_0^Lx(L - x)\,\mathrm dx = \frac{\hbar^2}{m}\cdot\frac{30}{L^5}\cdot\frac{L^3}{6} = \frac{5\hbar^2}{mL^2}$$
3. Ker je $E_1 = \dfrac{\pi^2\hbar^2}{2mL^2}$, je $\langle E\rangle/E_1 = 10/\pi^2 \approx 1{,}013$. Povprečje ne more biti pod najnižjo lastno vrednostjo.
4. (c) Z dvakratno integracijo po delih dobimo $\int_0^Lx(L - x)\sin\frac{\pi x}{L}\,\mathrm dx = \dfrac{4L^3}{\pi^3}$. Zato je
   $$c_1 = \sqrt{\frac{2}{L}}\sqrt{\frac{30}{L^5}}\cdot\frac{4L^3}{\pi^3} = \frac{8\sqrt{15}}{\pi^3}$$
5. Verjetnost je $c_1^2 = \dfrac{960}{\pi^6} \approx 0{,}9986$.
6. (d) $\langle x^2\rangle = \dfrac{30}{L^5}\int_0^Lx^4(L - x)^2\,\mathrm dx = \dfrac{2L^2}{7}$, zato je $\sigma_x^2 = \dfrac{2L^2}{7} - \dfrac{L^2}{4} = \dfrac{L^2}{28}$. Funkcija je realna, torej $\langle p\rangle = 0$ in $\sigma_p^2 = 2m\langle E\rangle = \dfrac{10\hbar^2}{L^2}$.
7. Zmnožek je $\sigma_x\sigma_p = \hbar\sqrt{10/28} \approx 0{,}598\,\hbar$, več kot $\hbar/2$.
8. (e) Funkcija $\hat H\psi$ je v jami konstantna in na robovih ni nič. Zato ni v množici dopustnih funkcij in hermitskosti z njo ne smemo uporabiti; $\hat H\hat H\psi$ znotraj jame spregleda skoka ob stenah. Pravilno je
   $$\langle E^2\rangle = \int_0^L\lvert\hat H\psi\rvert^2\,\mathrm dx = \frac{\hbar^4A^2L}{m^2} = \frac{30\hbar^4}{m^2L^4}$$
9. Odgovor: $A = \sqrt{30/L^5}$, $\langle E\rangle = 1{,}013E_1$, verjetnost za $E_1$ je $99{,}86\,\%$, zmnožek odklonov je $0{,}598\,\hbar$. Iz $\langle E^2\rangle$ in $\langle E\rangle^2 = 25\hbar^4/(m^2L^4)$ sledi $\sigma_E = \sqrt 5\,\hbar^2/(mL^2)$: stanje je podobno $\psi_1$, a ni lastno stanje.

### Naloga 3

a) Zapiši definicijo hermitskega operatorja in dokaži, da so njegove lastne vrednosti realne. b) Pokaži, da je operator $\hat p = -\mathrm i\hbar\frac{\mathrm d}{\mathrm dx}$ hermitski na odvedljivih funkcijah, ki so na robovih jame enake nič. c) Utemelji, ali drži: »V stanju $\psi_1$ v jami je $\langle p\rangle = 0$ in gostota se s časom ne spreminja, zato delec miruje.«

**Rešitev:**

1. a) $\int\varphi^*\hat A\psi\,\mathrm dx = \int(\hat A\varphi)^*\psi\,\mathrm dx$ za vse dopustne $\varphi$, $\psi$. Za normirano lastno funkcijo z $\hat A\psi = a\psi$ vstavimo $\varphi = \psi$: leva stran je $a$, desna $a^*$, torej je $a$ realen.
2. b) Integriramo po delih: $\int_0^L\varphi^*(-\mathrm i\hbar\psi')\,\mathrm dx = -\mathrm i\hbar\left[\varphi^*\psi\right]_0^L + \mathrm i\hbar\int_0^L(\varphi^*)'\psi\,\mathrm dx$.
3. Robni člen je nič. Preostanek je $\int_0^L(-\mathrm i\hbar\varphi')^*\psi\,\mathrm dx$, ker konjugiranje obrne predznak $\mathrm i$. To je definicija hermitskosti. Brez pogoja na robovih sklep na splošno ne velja.
4. c) Trditev ne drži. Povprečje $\langle p\rangle$ je nič, ker sta smeri enako verjetni. Kinetična energija pa je $\langle p^2\rangle/(2m) = E_1 > 0$ in $\sigma_p = \pi\hbar/L$. Za mirovanje bi moral biti $\langle p^2\rangle = 0$.

## Drugače: Na sliki

Graf kaže verjetnostno gostoto pri tuneliranju skozi pregrado, ki je dvakrat višja od energije delca. Dolžino merimo v enotah $1/\kappa$, pregrada sega od $0$ do $1{,}5$. Curek prihaja z leve.

:::risba graf
opis: Verjetnostna gostota pri tuneliranju. Levo od pregrade krivulja močno niha med skoraj 0 in 3,6. V pregradi, med x = 0 in x = 1,5, gladko pade z 1,8 na 0,18. Desno od pregrade je ravna črta pri 0,18, brez nihanja.
x: -6 .. 6 | 1 | x · κ
y: 0 .. 4 | 1 | gostota
črta: 0; 0 -> 0; 3,3 -> 1,5; 3,3 -> 1,5; 0 | siva črtkano
f: 0,1807*(10,068 - 10,018*sin(2*x)) | modra debelo | -6 .. 0
f: 0,1807*(exp(2*(x-1,5)) + exp(-2*(x-1,5)))/2 | modra debelo | 0 .. 1,5
f: 0,1807 | modra debelo | 1,5 .. 5,4
napis: 1,9; 3,65 | pregrada | sredina
napis: 3; 0,55 | prešlo | sredina
podnapis: Gostota (vpadni val ima gostoto 1)
:::

Preberi sliko po delih:

- **Levo** se vpadni in odbiti val seštejeta v skoraj popolno stoječe valovanje. Minimumi niso čisto nič, ker je odbiti val malo šibkejši.
- **V pregradi** gostota pada, na prvem robu pa je različna od nič. Pri neskončni steni bi bila tam nič.
- **Desno** je en sam val, ki potuje stran. Njegova *funkcija* še vedno niha z enako valovno dolžino kot levo, gostota pa je ravna. Višina črte je kar prepustnost, $T \approx 0{,}18$.

Enaka valovna dolžina na obeh straneh pomeni enako gibalno količino in energijo. Skozi pride manj delcev, ne šibkejši delci.

## Drugače: Uporaba v stroki

**Kemija barvil.** Daljša konjugirana veriga pomeni daljšo jamo in absorpcijo pri daljših valovnih dolžinah. Primer 2 je groba različica modela, s katerim kemiki ocenijo smer premika, preden se lotijo natančnejšega računa. Barvila te vrste uporabljajo za barvanje bioloških vzorcev.

**Polprevodniški laserji.** Nekaj nanometrov debela plast polprevodnika med plastema z večjo energijsko režo je jama v eni smeri. Z debelino plasti nastavijo energije nivojev in s tem valovno dolžino. Stene so v resnici visoke le nekaj desetin elektronvolta, zato so nivoji nižji, kot jih napove neskončna jama.

**Elektronika.** V bliskovnem pomnilniku vrste NAND elektroni pri zapisovanju tunelirajo skozi tanek oksid v izolirano plast. Ko napetosti ni, je pregrada zanje debela, zato naboj ostane shranjen dolgo po izklopu. V najmanjših tranzistorjih pa je tuneliranje skozi izolator vir neželenega toka.

**Mikroskopija.** Tunelski mikroskop premika konico tako, da je tok stalen, in beleži njeno višino. Slika ni fotografija atomov: tok je odvisen od višine površine in od tega, koliko elektronskih stanj je tam na voljo pri izbrani napetosti.

## Drugače: Bolj natančno

**Dokaz načela nedoločenosti.** Naj bo $\psi$ normirana, $a = \langle x\rangle$ in $b = \langle p\rangle$. Za vsak realen $\lambda$ je

$$I(\lambda) = \int\left\lvert(x - a)\psi + \lambda(\hbar\psi' - \mathrm ib\psi)\right\rvert^2\mathrm dx \ge 0$$

Izraz v oklepaju je $\mathrm i(\hat p - b)\psi$, zato integral kvadrata drugega člena da $\lambda^2\sigma_p^2$, prvega pa $\sigma_x^2$. V mešanem členu del z $\mathrm ib$ odpade, ker je čisto imaginaren. Preostane

$$\lambda\hbar\int(x - a)\left(\psi^*\psi' + \psi\,\psi^{*\prime}\right)\mathrm dx = \lambda\hbar\int(x - a)\frac{\mathrm d\lvert\psi\rvert^2}{\mathrm dx}\,\mathrm dx = -\lambda\hbar$$

V zadnjem koraku smo integrirali po delih; tu potrebujemo, da $(x - a)\lvert\psi\rvert^2$ na robovih pade na nič. Torej je $I(\lambda) = \sigma_x^2 - \hbar\lambda + \sigma_p^2\lambda^2 \ge 0$ za vsak $\lambda$. Diskriminanta ne sme biti pozitivna: $\hbar^2 - 4\sigma_x^2\sigma_p^2 \le 0$. $\blacksquare$

Enačaj velja natanko tedaj, ko je izraz pod integralom nič pri nekem $\lambda$. To je linearna diferencialna enačba prvega reda. Na celi osi so njene normirane rešitve, do konstantne faze, Gaussove funkcije

$$\psi(x) = \frac{1}{(2\pi\sigma_x^2)^{1/4}}\,\exp\left(-\frac{(x - a)^2}{4\sigma_x^2} + \frac{\mathrm ibx}{\hbar}\right)$$

**Od kod ta $\hbar$.** V ozadju je **komutator**. Za vsako odvedljivo $\psi$ je

$$[\hat x, \hat p]\,\psi = \hat x\hat p\,\psi - \hat p\hat x\,\psi = -\mathrm i\hbar x\psi' + \mathrm i\hbar(x\psi)' = \mathrm i\hbar\psi$$

Vrstni red operacij torej šteje. Za splošni opazljivki velja $\sigma_A\sigma_B \ge \frac{1}{2}\lvert\langle[\hat A, \hat B]\rangle\rvert$, če so vsi izrazi definirani. Pogoj ni formalnost: delcu na obroču kot in vrtilna količina zaradi skoka kota pri $2\pi$ te neenačbe v običajni obliki ne izpolnjujeta.

**Energija in čas.** Zveza $\Delta E\,\Delta t \ge \hbar/2$ je drugačne vrste, ker čas v tej teoriji ni operator. V njej $\Delta t$ pomeni čas, v katerem se povprečje kake količine spremeni za en njen standardni odklon. V Primeru 3 je razpon energij res povezan s hitrostjo nihanja: večja razlika $E_2 - E_1$ pomeni krajši nihajni čas.

## Preveri se

? Kaj pravi neenačba $\sigma_x\sigma_p \ge \hbar/2$?
- Merilnik lege vedno sune delec in mu spremeni gibalno količino.
~ Meritev stanje res na splošno spremeni, a neenačba velja tudi, če lego in gibalno količino merimo na različnih delcih v istem stanju.
- Delec ima točno lego in gibalno količino, naši merilniki pa ju ne zmorejo prebrati.
~ V neenačbi ni ničesar o merilnikih; velja za še tako natančne.
+ V nobenem stanju nista hkrati poljubno ozki porazdelitev izidov za lego in porazdelitev izidov za gibalno količino.
- Zmnožek napak pri eni sami meritvi je natanko $\hbar/2$.
~ Količini sta standardna odklona mnogih izidov; enačaj velja le za Gaussove funkcije.
> Odklona opisujeta razpršenost izidov na mnogih enako pripravljenih delcih.

? Curek elektronov z energijo $1\,\mathrm{eV}$ prileti na $5\,\mathrm{eV}$ visoko in $0{,}5\,\mathrm{nm}$ debelo pregrado. Na obeh straneh je $V = 0$. Zakaj imajo elektroni, ki pridejo skozi, še vedno energijo $1\,\mathrm{eV}$?
- Ker so si v pregradi izposodili $4\,\mathrm{eV}$ in jih na drugi strani vrnili.
~ Izposoje v računu ni: vsa valovna funkcija pripada energiji 1 eV, tudi v pregradi.
+ Ker je curek v stanju z energijo $1\,\mathrm{eV}$ na obeh straneh; pregrada zmanjša le amplitudo.
- Ker so skozi prišli le tisti z energijo nad $5\,\mathrm{eV}$ in so izgubili $4\,\mathrm{eV}$.
~ V curku takih elektronov ni; vsi imajo 1 eV.
- Pravzaprav je nimajo, energija pada v pregradi eksponentno.
~ Eksponentno pada verjetnostna gostota, ne energija.
> Potencialna energija ni odvisna od časa, zato je energija določena in enaka povsod. Skozi pride približno $9 \cdot 10^{-5}$ elektronov.

? Graf kaže verjetnostno gostoto elektrona v neskončni jami, široki $2\,\mathrm{nm}$. V jami s širino $1\,\mathrm{nm}$ bi bila najnižja energija $0{,}376\,\mathrm{eV}$. Kolikšna je energija elektrona na grafu, v elektronvoltih?
:::risba graf
opis: Verjetnostna gostota v jami med 0 in 2 nm. Krivulja ima tri enako visoke vrhove, med njimi sta dve ničli, nič je tudi na obeh robovih.
x: 0 .. 2 | 0,5 | x (nm)
y: 0 .. 1,2 | 0,5 | gostota (1/nm)
f: (sin(1,5*pi*x))^2 | modra debelo
:::
= 0,846 | 0,006
~ 3,384 | Kvantno število je pravo, vendar si pozabil na širino: dvakrat širša jama ima štirikrat manjše energije.
~ 1,504 | Štel si vse ničle skupaj z robovoma in dobil 4; kvantno število je število vrhov, 3.
~ 0,282 | Energija raste s kvadratom kvantnega števila, ne linearno.
> Trije vrhovi pomenijo $n = 3$, zato je $E = 0{,}376 \cdot 9/2^2 = 0{,}846\,\mathrm{eV}$.

? Elektron v neskončni jami pri prehodu iz osnovnega v prvo vzbujeno stanje absorbira svetlobo z valovno dolžino $1500\,\mathrm{nm}$. Oceni širino jame v nanometrih, na dve decimalki. Za elektron je $8m_ec/h = 3{,}297 \cdot 10^{12}\,\mathrm{m^{-1}}$.
= 1,17 | 0,02
~ 1,35 | Vzel si energijo drugega nivoja, ne razlike med nivojema: kvadrata se odštejeta, 4 − 1 = 3.
~ 0,67 | Vzel si energijo najnižjega nivoja; foton prinese razliko, ki je trikrat večja.
> $L = \sqrt{\dfrac{3h\lambda}{8m_ec}} = \sqrt{\dfrac{3 \cdot 1{,}5 \cdot 10^{-6}}{3{,}297 \cdot 10^{12}}} \approx 1{,}17 \cdot 10^{-9}$ (v metrih).

? Delec je v pravokotni ravninski jami, ki je v smeri $x$ dvakrat daljša kot v smeri $y$. Razvrsti stanja $(n_x, n_y)$ od najnižje do najvišje energije.
1. $(1, 1)$
2. $(2, 1)$
3. $(3, 1)$
4. $(1, 2)$
5. $(2, 2)$
> Energija je sorazmerna z $n_x^2 + 4n_y^2$, torej $5$, $8$, $13$, $17$ in $20$. Vzbuditev v daljši smeri stane manj.

:::simboli
\psi | valovna funkcija | | m^{-1/2} | v eni razsežnosti
\psi' | odvod valovne funkcije po legi | | m^{-3/2}
\psi'' | drugi odvod valovne funkcije po legi | | m^{-5/2}
\psi_n | lastna funkcija n-tega stanja | | m^{-1/2}
\psi_1, \psi_2 | lastni funkciji prvih dveh stanj | | m^{-1/2}
P | verjetnost | P = \int_a^b\lvert\psi\rvert^2\,\mathrm dx | –
P_n | verjetnost v n-tem stanju | | –
a, b | meji območja | | m | v dokazu nedoločenosti: povprečji lege in gibalne količine
x | lega | | m
t | čas | | s
L | širina jame | | m
L_x, L_y, L_z | stranice kvadra | | m
n | kvantno število | | –
n_x, n_y, n_z | kvantna števila v treh smereh | | –
N | število elektronov v verigi | | –
h | Planckova konstanta | | J\,s
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
m | masa delca | | kg
m_e | masa elektrona | | kg
\hat p | operator gibalne količine | \hat p = -\mathrm i\hbar\frac{\partial}{\partial x} | kg\,m/s
\hat x | operator lege | | m
\hat H | Hamiltonov operator (operator energije) | | J
\hat A | operator opazljivke A | |
A | normirna konstanta ali opazljivka | |
V | potencialna energija | | J
V_0 | višina pregrade | | J
E | energija | | J
E_n | energija n-tega stanja | E_n = \frac{h^2n^2}{8mL^2} | J
E_1, E_2 | energiji prvih dveh stanj | | J
E_{N/2} | najvišji zasedeni nivo | | J
f | časovni del rešitve | f = \mathrm e^{-\mathrm iEt/\hbar} | –
c_n | koeficient v razvoju po lastnih funkcijah | c_n = \int\psi_n^*\psi\,\mathrm dx | –
c_1 | koeficient pri prvi lastni funkciji | | –
k | valovno število | k = \frac{\sqrt{2mE}}{\hbar} | m^{-1}
\kappa | konstanta pojemanja v pregradi | \kappa = \frac{\sqrt{2m(V_0 - E)}}{\hbar} | m^{-1}
d | debelina pregrade | | m
\Delta d | približanje konice | | m
T | prepustnost pregrade | | –
I, I' | tunelski tok pred premikom in po njem | | A | v dokazu nedoločenosti: pomožni integral
\sigma_x | standardni odklon lege | \sigma_x = \sqrt{\langle x^2\rangle - \langle x\rangle^2} | m
\sigma_p | standardni odklon gibalne količine | | kg\,m/s
\lambda | valovna dolžina | | m | v dokazu nedoločenosti: realni parameter
c | hitrost svetlobe | | m/s
\omega | krožna frekvenca nihanja gostote | \omega = \frac{E_2 - E_1}{\hbar} | s^{-1}
i | imaginarna enota | | –
e | osnova naravnih logaritmov | | –
d | znak za odvajanje ali integriranje | |
:::

<<RACUN
vrednost: (6.62607015*10^(-34))^2/(8*9.1093837*10^(-31)*10^(-18)*1.602176634*10^(-19)) | 0.37603
vrednost: 1/3-sin(2*pi/3)/(2*pi) | 0.1955
vrednost: 1/3-sin(4*pi/3)/(4*pi) | 0.4022
vrednost: 4*0.37603 | 1.504
vrednost: 9*0.37603 | 3.384
vrednost: 1239.84/605 | 2.0493
vrednost: sqrt(9*0.37603/2.0493) | 1.285
vrednost: 11*0.37603/1.563^2 | 1.693
vrednost: 1239.84/1.6931 | 732.3
vrednost: 2.5*0.37603 | 0.940
vrednost: 1.5*0.37603 | 0.564
vrednost: 16/(9*pi^2) | 0.1801
vrednost: 6.62607*10^(-34)/(3*0.37603*1.602177*10^(-19))*10^15 | 3.666
vrednost: 1/2+4/(3*pi) | 0.9244
vrednost: sqrt(2*9.10938*10^(-31)*4.5*1.602177*10^(-19))/(1.054572*10^(-34))*10^(-9) | 10.868
vrednost: exp(2*10.868*0.1) | 8.79
vrednost: ln(1.01)/(2*10.868) | 0.000458
vrednost: pi*sqrt(1/12-1/(2*pi^2)) | 0.568
vrednost: 2*pi*sqrt(1/12-1/(8*pi^2)) | 1.670
vrednost: 0.37603/(0.067*100)*1000 | 56.12
vrednost: 3*56.124 | 168.37
vrednost: 6*56.124 | 336.74
vrednost: 9*56.124 | 505.1
vrednost: 1239.84/0.16837 | 7364
vrednost: (2+100/121)*56.124 | 158.6
vrednost: (2+4*100/121)*56.124 | 297.8
vrednost: (5+100/121)*56.124 | 327.0
vrednost: 1239.84/(3*100/121*0.056124)/1000 | 8.91
vrednost: 960/pi^6 | 0.998555
vrednost: 10/pi^2 | 1.0132
enako: 30*(1/5-2/6+1/7)-1/4 | 1/28
vrednost: sqrt(10/28) | 0.598
enako: 1/3-2/4+1/5 | 1/30
vrednost: 1/(1+25*sinh(sqrt(2*9.10938*10^(-31)*4*1.602177*10^(-19))/(1.054572*10^(-34))*5*10^(-10))^2/16)*10^5 | 9.08
vrednost: 1/cosh(1.5)^2 | 0.1807
vrednost: 0.37603*9/4 | 0.846
vrednost: sqrt(3*1.5*10^(-6)/(3.297*10^12))*10^9 | 1.168
odvod: x/2-sin(2*pi*x)/(4*pi) | x | sin(pi*x)^2
>>
