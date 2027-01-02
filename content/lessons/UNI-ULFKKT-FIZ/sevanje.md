---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Infrardeči spektrometer usmerimo v kožo s temperaturo $33\,^\circ\mathrm{C}$ in pri vsaki valovni dolžini $\lambda$ določimo, koliko moči izseva kvadratni meter na mikrometer spektra. Srednji stolpec kaže vrednosti v $\mathrm{W/(m^2\,\mu m)}$, ki jih koža doseže skoraj natanko. Desni stolpec je napoved fizike 19. stoletja, po kateri ima vsako nihanje elektromagnetnega polja v povprečju energijo $kT$.

| $\lambda$ [$\mu\mathrm{m}$] | koža | klasično |
|---|---|---|
| $50$ | $0{,}77$ | $1{,}3$ |
| $20$ | $12$ | $50$ |
| $10$ | $34$ | $800$ |
| $5$ | $9{,}9$ | $13\,000$ |
| $3$ | $0{,}24$ | $98\,000$ |

Pri dolgih valovih se stolpca približujeta, pri kratkih se napoved popolnoma zlomi. Izmerjeni spekter ima vrh in nato pade, klasični raste brez meje. Če bi klasična napoved držala, bi vsako živo bitje v hipu izsevalo vso energijo in v temi slepeče žarelo.

Rešitev uganke je dala kvantno fiziko. Isti zakoni danes povedo, kako termografska kamera najde vnetje, koliko toplote dobi kruh od stene peči, zakaj ima sprejemnik sončne energije posebno prevleko in kako astronom izmeri temperaturo zvezde, ne da bi se je dotaknil.

## Razlaga

### Korak 1: vsako telo seva

Nabiti delci v snovi se zaradi toplotnega gibanja ves čas pospešujejo, zato oddajajo elektromagnetno valovanje. Temu pravimo **toplotno sevanje**. Za prenos energije ne potrebuje snovi, deluje tudi skozi vakuum.

**Definicija.** *Gostota izsevanega toka* $j$ je moč, ki jo površina izseva na enoto ploščine v ves polprostor pred seboj:

$$j = \frac{P}{S}$$

Enota je $\mathrm{W/m^2}$. *Spektralna gostota* $j_\lambda = \dfrac{\mathrm{d}j}{\mathrm{d}\lambda}$ pove, kako je ta tok razporejen po valovnih dolžinah; ploščina pod grafom $j_\lambda(\lambda)$ je ves $j$.

*Hitra preverba:* ali kos ledu seva? Da, saj ima temperaturo nad absolutno ničlo. Izseva le manj kot tvoja roka, zato se roka ob njem hladi.

### Korak 2: črno telo

Sevanje, ki pade na površino, se deloma vpije, deloma odbije in deloma prepusti. Delež vpitega toka je **absorptivnost** $a$, število med $0$ in $1$.

**Definicija.** *Črno telo* je telo, ki vpije vse vpadlo sevanje, pri vsaki valovni dolžini in iz vsake smeri: $a = 1$.

Najboljši približek je majhna odprtina v votlini s stalno temperaturo. Žarek, ki vstopi, se znotraj mnogokrat odbije in vsakič deloma vpije, zato skoraj nikoli ne najde poti ven. Sevanje, ki iz odprtine prihaja, je *sevanje črnega telesa*. Odvisno je **samo od temperature**, ne od snovi ali barve sten.

*Hitra preverba:* je zenica očesa črna zaradi črnega barvila? Ne. Je odprtina v votlino: svetloba vanjo vstopi in se skoraj vsa vpije.

### Korak 3: dober vpijalec je dober sevalec

**Definicija.** *Emisivnost* $\varepsilon$ je razmerje med gostoto toka, ki ga izseva telo, in gostoto toka črnega telesa z enako temperaturo. Če primerjamo le sevanje pri eni valovni dolžini, pišemo $\varepsilon_\lambda$; enako $a_\lambda$ pomeni vpiti delež pri tej valovni dolžini.

**Izrek (Kirchhoff).** Pri toplotnem ravnovesju je emisivnost telesa pri vsaki valovni dolžini enaka njegovi absorptivnosti:

$$\varepsilon_\lambda = a_\lambda$$

**Dokaz.** Telo damo v zaprto votlino s temperaturo $T$ in počakamo, da ima tudi samo temperaturo $T$. Na enoto površine nanj pada tok črnega telesa $j_\mathrm{č}$. Vpije $a j_\mathrm{č}$, izseva $\varepsilon j_\mathrm{č}$. Če bi bilo $\varepsilon < a$, bi se telo segrevalo na račun enako toplih sten, kar prepoveduje drugi zakon termodinamike; če bi bilo $\varepsilon > a$, bi se samo od sebe hladilo. Zato je $\varepsilon = a$. Če pred telo postavimo filter, ki prepušča le ozek pas valovnih dolžin, vse druge pa odbija, isti razmislek velja za vsako $\lambda$ posebej.

Posledica: nobeno telo s toplotnim sevanjem ne seva močneje od črnega z enako temperaturo.

| Površina | $\varepsilon$ v infrardečem |
|---|---|
| koža, voda, list | $0{,}95$ do $0{,}98$ |
| oksidirano jeklo | okoli $0{,}8$ |
| poliran aluminij | okoli $0{,}05$ |

Koža **vseh** odtenkov je v infrardečem skoraj črna: vidna barva pove le, kaj se vpije med $0{,}4$ in $0{,}7\,\mu\mathrm{m}$.

:::premisli
Dve enaki kovinski posodi z vročo juho imata enako temperaturo, ena je polirana, druga pobarvana z mat belo barvo. Katera s sevanjem izgublja več toplote?
---
Pobarvana. Bela barva odbija vidno svetlobo, v infrardečem pri okoli $8\,\mu\mathrm{m}$ pa skoraj vse vpije ($a \approx 0{,}9$), zato po Kirchhoffu tam tudi dobro seva. Polirana kovina infrardeče odbija in zato slabo seva.
:::

### Korak 4: koliko seva – Stefanov zakon

**Izrek (Stefan).** Črno telo z absolutno temperaturo $T$ izseva po vseh valovnih dolžinah skupaj

$$j = \sigma T^4$$

kjer je $\sigma = 5{,}67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$ **Stefanova konstanta** (zakon srečaš tudi z imenom Stefan-Boltzmannov). Telo s površino $S$ in emisivnostjo $\varepsilon$ torej izseva

$$P = \varepsilon\sigma S T^4$$

Četrta potenca pomeni veliko občutljivost: dvojna temperatura v kelvinih da $2^4 = 16$-krat večji tok.

Telo hkrati prejema sevanje okolice. Vzemimo telo, ki nima vdolbin in je majhno v primerjavi s prostorom s stenami pri temperaturi $T_o$. Nanj pada tok $\sigma T_o^4$, vpije ga delež $a = \varepsilon$. **Neto oddana moč** je razlika:

$$P_\mathrm{neto} = \varepsilon\sigma S\,(T^4 - T_o^4)$$

Pogoja za ta zapis sta torej enotna temperatura sten in enaka $\varepsilon$ in $a$ za obe sevanji. Če telo obseva Sonce, mu vpiti sončni tok prištejemo posebej, saj je $a$ pri kratkih valovih drugačen (Primer 3).

Pri majhni razliki $T - T_o$ izraz razstavimo: $T^4 - T_o^4 = (T^2 + T_o^2)(T + T_o)(T - T_o)$. Če je $\bar T$ povprečje obeh temperatur, dobimo priročen približek

$$P_\mathrm{neto} \approx 4\varepsilon\sigma S\bar T^3\,(T - T_o)$$

*Hitra preverba:* koliko oddaja telo, ki ima enako temperaturo kot stene? Še vedno seva, $\varepsilon\sigma ST^4$, a toliko tudi prejme. Neto tok je nič.

### Korak 5: kje je vrh – Wienov zakon

Hladnejše telo ne seva samo manj, temveč tudi pri daljših valovih.

**Izrek (Wien).** Valovna dolžina $\lambda_\mathrm{m}$, pri kateri je spektralna gostota $j_\lambda$ črnega telesa največja, je obratno sorazmerna z absolutno temperaturo:

$$\lambda_\mathrm{m} T = k_\mathrm{W}$$

**Wienova konstanta** je $k_\mathrm{W} = 2{,}898 \cdot 10^{-3}\,\mathrm{m\,K} = 2898\,\mu\mathrm{m\,K}$.

| Vir | $T$ [K] | $\lambda_\mathrm{m}$ |
|---|---|---|
| koža | $306$ | $9{,}5\,\mu\mathrm{m}$ |
| žareče jeklo | $1000$ | $2{,}9\,\mu\mathrm{m}$ |
| nitka žarnice | $3000$ | $0{,}97\,\mu\mathrm{m}$ |
| površina Sonca | $5770$ | $0{,}50\,\mu\mathrm{m}$ |

Tudi žarnica z nitko ima vrh še v infrardečem; vidimo le kratkovalovni rob njenega spektra. Zato je bila predvsem grelec, ki malo sveti.

### Korak 6: celoten spekter – Planckov zakon

Oba zakona sta posledici ene krivulje. Planck je pravo obliko izpeljal šele s predpostavko, da se energija med stenami votline in valovanjem s frekvenco $\nu$ izmenjuje v obrokih $h\nu = hc/\lambda$.

**Izrek (Planck).** Spektralna gostota toka črnega telesa je

$$j_\lambda = \frac{2\pi hc^2}{\lambda^5}\cdot\frac{1}{e^{hc/(\lambda kT)} - 1}$$

Pri tem je $k = 1{,}38 \cdot 10^{-23}\,\mathrm{J/K}$ Boltzmannova konstanta. V aplikaciji z drsnikom spreminjaj temperaturo. Opazuj dvoje: vrh se pomika v levo in krivulja se povsod dvigne, tudi pri dolgih valovih.

:::risba graf
opis: Spekter črnega telesa pri temperaturi {T} K (polna krivulja) in pri 280 K (črtkana). Vodoravno je valovna dolžina od 1 do 30 mikrometrov, navpično spektralna gostota toka v vatih na kvadratni meter in mikrometer. Vrh polne krivulje je pri {2898/T:.2} mikrometra. Krivulji se nikjer ne sekata.
x: 0 .. 35 | 5 | λ [μm]
y: 0 .. 80 | 20 | j_λ
višina: 220
drsnik: T | 290 .. 360 | 10 | 340 | temperatura telesa T v kelvinih
f: 3,7418*10^8/(x^5*(exp(14388/(x*280))-1)) | siva črtkano | 1 .. 30
f: 3,7418*10^8/(x^5*(exp(14388/(x*T))-1)) | modra debelo | 1 .. 30
točka: 2898/T; 1,2867*10^-11*T^5
napis: 16; 48 | {T} K: vrh {2898/T:.2} μm | desno
napis: 10,5; 10 | 280 K | sredina
podnapis: Spekter črnega telesa pri T = {T} K, v enotah W/(m² μm)
:::

Zakaj krivulja pri kratkih valovih pade? Pri $\lambda \ll hc/(kT)$ je en foton veliko dražji od povprečne toplotne energije $kT$. Tak foton nastane izredno redko. Klasična fizika je dovoljevala poljubno majhne obroke, zato te zapore ni imela. Pri dolgih valovih so obroki drobni in obe sliki se ujemata, zato sta si stolpca v tabeli z začetka najbližja pri $50\,\mu\mathrm{m}$.

V skici sta Planckova in klasična krivulja narisani pri isti temperaturi, siva pa za primerjavo ostane pri $500\,\mathrm{K}$. Spremeni temperaturo, nato premikaj opazovano valovno dolžino in bodi pozoren na dvoje: koliko $kT$ stane foton in kolikokrat prevelika je klasična napoved.

:::skica planckov-spekter/spekter
opis: Interaktivna skica. Učenec spreminja temperaturo črnega telesa od 500 do 1000 K in opazovano valovno dolžino. Ob Planckovi krivulji je klasična, ki proti kratkim valovom raste čez vse meje. Začetek je pri 800 K z vrhom pri 3,6 mikrometra; od 500 do 1000 K se vrh premakne s 5,8 na 2,9 mikrometra, ploščina pod vso krivuljo pa se poveča 16-krat (osenčeni del do 20 mikrometrov približno 17-krat). V vrhu je klasična napoved vedno približno 29-krat prevelika.
:::

**Izpeljava Stefanovega zakona.** Ploščina pod krivuljo je $j = \int_0^\infty j_\lambda\,\mathrm{d}\lambda$. Vpeljemo brezdimenzijsko spremenljivko $x = \dfrac{hc}{\lambda kT}$. Potem je $\lambda = \dfrac{hc}{xkT}$ in $|\mathrm{d}\lambda| = \dfrac{hc}{kT}\dfrac{\mathrm{d}x}{x^2}$, zato

$$j = \frac{2\pi k^4T^4}{h^3c^2}\int_0^\infty \frac{x^3}{e^x - 1}\,\mathrm{d}x$$

Integral je samo število, $\pi^4/15$. Vsa odvisnost od temperature je v $T^4$, konstanta pa je

$$\sigma = \frac{2\pi^5k^4}{15h^3c^2}$$

**Izpeljava Wienovega zakona.** Z isto spremenljivko je $j_\lambda$ pri stalni $T$ sorazmeren z $\dfrac{x^5}{e^x - 1}$. V vrhu je odvod nič, od koder sledi enačba

$$x = 5\left(1 - e^{-x}\right)$$

Neničelna rešitev je $x_\mathrm{m} \approx 4{,}965$. Ker je $x_\mathrm{m}$ isto število pri vsaki temperaturi, je $\lambda_\mathrm{m}T = \dfrac{hc}{x_\mathrm{m}k}$ stalen.

:::premisli
Kos jekla segrevamo. Najprej zažari temno rdeče, nato oranžno in nazadnje skoraj belo. Zakaj ne gre skozi zeleno, čeprav vrh spektra na poti v ultravijolično prečka tudi zeleno?
---
Spekter je širok. Ko je vrh v zelenem (pri okoli $5500\,\mathrm{K}$), telo močno seva tudi rdečo in modro svetlobo, oko pa mešanico vidi kot belo. Jeklo se poleg tega stali veliko prej, pri okoli $1800\,\mathrm{K}$, ko je vrh še globoko v infrardečem.
:::

## Rešeni primeri

### Primer 1: stena pekovske peči

Stena pekovske peči ima temperaturo $250\,^\circ\mathrm{C}$ in emisivnost $0{,}90$. Pri kateri valovni dolžini seva najmočneje in kolikšno moč izseva $0{,}50\,\mathrm{m^2}$ stene?

**Podatki:** $T = 250\,^\circ\mathrm{C}$, $\varepsilon = 0{,}90$, $S = 0{,}50\,\mathrm{m^2}$, $\sigma = 5{,}67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$, $k_\mathrm{W} = 2898\,\mu\mathrm{m\,K}$
**Iščemo:** $\lambda_\mathrm{m}$ in $P$

:::formula
$\lambda_\mathrm{m} = \dfrac{k_\mathrm{W}}{T}$, $\quad P = \varepsilon\sigma S T^4$
:::

**Rešitev:**

1. Oba zakona zahtevata absolutno temperaturo: $T = 250 + 273 = 523\,\mathrm{K}$.
2. Vrh spektra: $\lambda_\mathrm{m} = 2898/523\,\mu\mathrm{m} \approx 5{,}54\,\mu\mathrm{m}$, srednje infrardeče območje. Voda v testu to sevanje močno vpija, zato se segreva predvsem tanka površinska plast.
3. Gostota toka črnega telesa:

$$\begin{aligned}\sigma T^4 &= 5{,}67 \cdot 10^{-8} \cdot 523^4\,\mathrm{W/m^2} \\ &\approx 4242\,\mathrm{W/m^2}\end{aligned}$$

4. Moč:

$$\begin{aligned}P &= 0{,}90 \cdot 0{,}50 \cdot 4242\,\mathrm{W} \\ &\approx 1909\,\mathrm{W}\end{aligned}$$

5. Odgovor: stena najmočneje seva pri $5{,}5\,\mu\mathrm{m}$ in izseva približno $1{,}9\,\mathrm{kW}$. Neto moč, ki jo dobi kruh, je manjša, ker tudi sam seva nazaj.

### Primer 2: toplotno ugodje delavca

Pri oceni delovnega mesta varnostni inženir računa, koliko toplote človek oddaja s sevanjem. Površina, ki seva v prostor, meri $1{,}5\,\mathrm{m^2}$, ima povprečno temperaturo $33\,^\circ\mathrm{C}$ in emisivnost $0{,}98$. Stene imajo $22\,^\circ\mathrm{C}$. Kolikšna je neto oddana moč? Primerjaj jo z izsevano.

**Podatki:** $S = 1{,}5\,\mathrm{m^2}$, $T = 33\,^\circ\mathrm{C}$, $\varepsilon = 0{,}98$, $T_o = 22\,^\circ\mathrm{C}$, $\sigma = 5{,}67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$
**Iščemo:** $P_\mathrm{neto}$ in izsevano moč $P$

:::formula
$P_\mathrm{neto} = \varepsilon\sigma S\,(T^4 - T_o^4)$
:::

**Rešitev:**

1. V kelvinih: $T = 306\,\mathrm{K}$, $T_o = 295\,\mathrm{K}$.
2. Izsevana moč:

$$\begin{aligned}P &= 0{,}98 \cdot 5{,}67 \cdot 10^{-8} \cdot 1{,}5 \cdot 306^4\,\mathrm{W} \\ &\approx 731\,\mathrm{W}\end{aligned}$$

3. Prejeta moč od sten:

$$\begin{aligned}&0{,}98 \cdot 5{,}67 \cdot 10^{-8} \cdot 1{,}5 \cdot 295^4\,\mathrm{W} \\ &\quad \approx 631\,\mathrm{W}\end{aligned}$$

4. Neto: $P_\mathrm{neto} = 730{,}8 - 631{,}2 = 99{,}6\,\mathrm{W}$, zaokroženo $100\,\mathrm{W}$.
5. Kontrola s približkom, kjer je $\bar T = 300{,}5\,\mathrm{K}$:

$$\begin{aligned}&4 \cdot 0{,}98 \cdot 5{,}67 \cdot 10^{-8} \cdot 1{,}5 \cdot 300{,}5^3 \cdot 11\,\mathrm{W} \\ &\quad \approx 99{,}5\,\mathrm{W}\end{aligned}$$

Ujemanje je odlično.

6. Odgovor: človek izseva okoli $730\,\mathrm{W}$, zaradi sevanja sten pa neto odda le okoli $100\,\mathrm{W}$. To je red velikosti celotne presnovne moči mirujočega človeka, zato hladne stene neprijetno občutimo tudi v toplem zraku. Račun velja za golo kožo; površina obleke je hladnejša, zato oblečen delavec odda manj.

### Primer 3: temperatura Sonca in sončni sprejemnik

(a) Nad ozračjem je gostota sončnega toka $1361\,\mathrm{W/m^2}$. Polmer Sonca je $6{,}96 \cdot 10^8\,\mathrm{m}$, razdalja do Zemlje $1{,}496 \cdot 10^{11}\,\mathrm{m}$. Določi temperaturo površine Sonca in $\lambda_\mathrm{m}$. (b) Plošča vakuumskega sprejemnika sončne energije prejema $800\,\mathrm{W/m^2}$ in vpije delež $a = 0{,}95$. Hrbtna stran je izolirana, konvekcije v vakuumu ni, okolica ima $293\,\mathrm{K}$. Kolikšno temperaturo doseže brez odvzema toplote, če ima v infrardečem $\varepsilon = 0{,}95$ (črna barva), in kolikšno, če ima $\varepsilon = 0{,}10$ (selektivna prevleka)?

**Podatki:** $j_0 = 1361\,\mathrm{W/m^2}$, $R = 6{,}96 \cdot 10^8\,\mathrm{m}$, $r = 1{,}496 \cdot 10^{11}\,\mathrm{m}$, $j_\mathrm{s} = 800\,\mathrm{W/m^2}$, $a = 0{,}95$, $T_o = 293\,\mathrm{K}$, $\varepsilon_1 = 0{,}95$, $\varepsilon_2 = 0{,}10$
**Iščemo:** $T_\odot$, $\lambda_\mathrm{m}$ in ravnovesni temperaturi plošče

:::formula
$\sigma T_\odot^4 \cdot 4\pi R^2 = j_0 \cdot 4\pi r^2$, $\quad a j_\mathrm{s} = \varepsilon\sigma(T^4 - T_o^4)$
:::

**Rešitev:**

1. Vsa moč, ki zapusti Sonce, gre skozi kroglo s polmerom $r$, zato je $\sigma T_\odot^4 = j_0\,(r/R)^2$. Številsko:

$$\begin{aligned}&1361 \cdot \left(\dfrac{1{,}496 \cdot 10^{11}}{6{,}96 \cdot 10^8}\right)^2\,\mathrm{W/m^2} \\ &\quad \approx 6{,}29 \cdot 10^7\,\mathrm{W/m^2}\end{aligned}$$

2. Temperatura:

$$\begin{aligned}T_\odot &= \sqrt[4]{\dfrac{6{,}29 \cdot 10^7}{5{,}67 \cdot 10^{-8}}}\,\mathrm{K} \\ &\approx 5{,}77 \cdot 10^3\,\mathrm{K}\end{aligned}$$

3. Vrh: $\lambda_\mathrm{m} = 2898/5770\,\mu\mathrm{m} \approx 0{,}502\,\mu\mathrm{m}$, sredi vidnega območja.
4. V ravnovesju plošča odda toliko, kot vpije:

$$T^4 = T_o^4 + \dfrac{a j_\mathrm{s}}{\varepsilon\sigma}$$

Pri tem je $T_o^4 = 293^4\,\mathrm{K^4} \approx 7{,}37 \cdot 10^9\,\mathrm{K^4}$.

5. Črna barva (v $\mathrm{K^4}$):

$$\begin{aligned}T^4 &= 7{,}37 \cdot 10^9 + \dfrac{0{,}95 \cdot 800}{0{,}95 \cdot 5{,}67 \cdot 10^{-8}} \\ &\approx 2{,}15 \cdot 10^{10}\end{aligned}$$

Torej je $T \approx 383\,\mathrm{K} = 110\,^\circ\mathrm{C}$.

6. Selektivna prevleka (v $\mathrm{K^4}$):

$$\begin{aligned}T^4 &= 7{,}37 \cdot 10^9 + \dfrac{0{,}95 \cdot 800}{0{,}10 \cdot 5{,}67 \cdot 10^{-8}} \\ &\approx 1{,}41 \cdot 10^{11}\end{aligned}$$

Torej je $T \approx 613\,\mathrm{K} = 340\,^\circ\mathrm{C}$.

7. To ne nasprotuje Kirchhoffu: $a = 0{,}95$ velja pri valovnih dolžinah okoli $0{,}5\,\mu\mathrm{m}$, $\varepsilon = 0{,}10$ pa pri nekaj mikrometrih, kjer seva plošča.
8. Odgovor: Sonce ima približno $5770\,\mathrm{K}$ in vrh pri $0{,}50\,\mu\mathrm{m}$. Črna plošča doseže okoli $110\,^\circ\mathrm{C}$, selektivna okoli $340\,^\circ\mathrm{C}$; v resnici nekaj manj, ker z nosilci izgublja tudi s prevajanjem.

### Primer 4: zdaj ti – grelni element za sintranje

Pri sintranju se prah pod tališčem zraste v trden kos. Grelni element iz silicijevega karbida za tako peč pred vgradnjo preizkusijo zunaj peči, v prostoru s sobno temperaturo. S sevanjem oddaja $1000\,\mathrm{W}$, ima površino $0{,}020\,\mathrm{m^2}$ in emisivnost $0{,}90$. Oceni temperaturo elementa in $\lambda_\mathrm{m}$, če sevanje okolice zanemariš.

**Podatki:** $P = 1000\,\mathrm{W}$, $S = 0{,}020\,\mathrm{m^2}$, $\varepsilon = 0{,}90$, $\sigma = 5{,}67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$
**Iščemo:** $T$ in $\lambda_\mathrm{m}$

:::formula
$T = \sqrt[4]{\dfrac{P}{\varepsilon\sigma S}}$, $\quad \lambda_\mathrm{m} = \dfrac{k_\mathrm{W}}{T}$
:::

**Rešitev:**

1. Iz Stefanovega zakona:

$$\begin{aligned}T^4 &= \dfrac{1000}{0{,}90 \cdot 5{,}67 \cdot 10^{-8} \cdot 0{,}020}\,\mathrm{K^4} \\ &\approx 9{,}80 \cdot 10^{11}\,\mathrm{K^4}\end{aligned}$$

2. Četrti koren in vrh spektra izračunaj sam.

:::premisli
Kolikšna sta $T$ in $\lambda_\mathrm{m}$? Ali smeš sevanje okolice s sobno temperaturo zanemariti?
---
$T \approx 995\,\mathrm{K}$ in $\lambda_\mathrm{m} = 2898/995\,\mu\mathrm{m} \approx 2{,}91\,\mu\mathrm{m}$. Okolica pri $293\,\mathrm{K}$ bi k $T^4$ prispevala $7{,}4 \cdot 10^9\,\mathrm{K^4}$, manj kot odstotek, zato je zanemaritev upravičena. V vroči peči to ne velja več.
:::

## Pogoste napake

- **Stopinje Celzija v četrti potenci.** Telo pri $40\,^\circ\mathrm{C}$ ne seva šestnajstkrat močneje kot pri $20\,^\circ\mathrm{C}$. V kelvinih je razmerje $313/293$, četrta potenca pa le približno $1{,}3$.
- **$(T - T_o)^4$ namesto $T^4 - T_o^4$.** Telo in okolica sevata vsak zase, zato odštevamo dva toka, ne temperatur pred potenciranjem. V Primeru 2 bi napačni izraz dal približno tisočinko vata.
- **»Črno telo je črno.«** Ime pove, da vpije vse. Dovolj vroče črno telo močno sveti; Sonce je dober približek črnega telesa.
- **»Wienov vrh pove barvo.«** Vrh je le najvišja točka širokega spektra. Telo z vrhom v infrardečem lahko žari rdeče, telo z vrhom v zelenem je videti belo.
- **»Svetla površina slabo seva.«** Emisivnost pri valovnih dolžinah okoli $10\,\mu\mathrm{m}$ se iz vidne barve ne da prebrati. Bel papir je v infrardečem skoraj črn, polirana kovina ni.

## Povzetek

- **Črno telo** vpije vse vpadlo sevanje ($a = 1$); njegov spekter je odvisen samo od temperature.
- **Kirchhoffov zakon:** pri isti valovni dolžini je $\varepsilon_\lambda = a_\lambda$, dober vpijalec je dober sevalec.
- **Stefanov zakon** za telo z emisivnostjo $\varepsilon$ ($T$ v kelvinih):

$$P = \varepsilon\sigma S T^4$$

- **Neto oddana moč** majhnega telesa v prostoru s stenami pri $T_o$:

$$P_\mathrm{neto} = \varepsilon\sigma S\,(T^4 - T_o^4)$$

- **Wienov zakon:** vrh spektra se z višanjem temperature pomika h krajšim valovom:

$$\lambda_\mathrm{m}T = 2898\,\mu\mathrm{m\,K}$$

- **Planckov zakon** opiše cel spekter; temelji na obrokih $h\nu$. Iz njega sledita Stefanov (ploščina) in Wienov (vrh).

## Za izpit

Znati moraš povedati:

- Definicije črnega telesa, absorptivnosti, emisivnosti, gostote toka $j$ in spektralne gostote $j_\lambda$.
- Kirchhoffov zakon in dokaz z votlino v toplotnem ravnovesju.
- Stefanov in Wienov zakon z enotami konstant; pogoje za $P_\mathrm{neto} = \varepsilon\sigma S(T^4 - T_o^4)$.
- Zakaj klasična napoved pri kratkih valovih odpove in kaj spremeni Planckova predpostavka.
- Izpeljavo Stefanovega in Wienovega zakona iz Planckovega.

### Naloga 1

Pred sušenjem z zamrzovanjem (liofilizacijo, pri kateri led v vakuumu sublimira) moramo ohladiti kroglico zamrznjene suspenzije kvasovk. Polmer kroglice je $5{,}0\,\mathrm{mm}$, gostota $920\,\mathrm{kg/m^3}$, specifična toplota $1900\,\mathrm{J/(kg\,K)}$. V tankem, tesno prilegajočem se ovoju z emisivnostjo $0{,}95$, ki med hlajenjem prepreči sublimacijo, je obešena v vakuumu med stenami, hlajenimi s tekočim dušikom ($77\,\mathrm{K}$). (a) Kako hitro se začne ohlajati pri $260\,\mathrm{K}$? (b) V kolikšnem času se ohladi z $260\,\mathrm{K}$ na $200\,\mathrm{K}$, če zanemariš sevanje sten, maso ovoja in razlike temperature v kroglici? (c) Utemelji zanemaritev sevanja sten.

**Rešitev:**

1. Notranja energija se zmanjšuje zaradi izsevane moči:

$$mc\,\dfrac{\mathrm{d}T}{\mathrm{d}t} = -\varepsilon\sigma S T^4$$

Tu je $c$ specifična toplota.

2. Za kroglo je $\dfrac{m}{S} = \dfrac{\rho \cdot \frac{4}{3}\pi r^3}{4\pi r^2} = \dfrac{\rho r}{3}$, zato $\dfrac{\mathrm{d}T}{\mathrm{d}t} = -\dfrac{3\varepsilon\sigma}{\rho r c}\,T^4$.
3. (a) Imenovalec:

$$\begin{aligned}\rho r c &= 920 \cdot 0{,}0050 \cdot 1900 \\ &= 8740\,\mathrm{J/(m^2\,K)}\end{aligned}$$

Začetna hitrost je približno $5\,\mathrm{K}$ na minuto:

$$\begin{aligned}&\dfrac{3 \cdot 0{,}95 \cdot 5{,}67 \cdot 10^{-8} \cdot 260^4}{8740}\,\mathrm{K/s} \\ &\quad \approx 0{,}0845\,\mathrm{K/s}\end{aligned}$$

4. (b) Hitrost z ohlajanjem pada, zato ne smemo kar deliti; spremenljivki ločimo in integriramo:

$$\int_{T_2}^{T_1}\frac{\mathrm{d}T}{T^4} = \frac{3\varepsilon\sigma}{\rho r c}\,t$$

5. Integral je $\dfrac{1}{3}\left(\dfrac{1}{T_2^3} - \dfrac{1}{T_1^3}\right)$, torej $t = \dfrac{\rho r c}{9\varepsilon\sigma}\left(\dfrac{1}{T_2^3} - \dfrac{1}{T_1^3}\right)$.
6. Oklepaj: $\dfrac{1}{200^3} - \dfrac{1}{260^3} \approx 6{,}81 \cdot 10^{-8}$ (v $\mathrm{K^{-3}}$).
7. Čas, približno $20\,\mathrm{min}$:

$$\begin{aligned}t &= \dfrac{8740 \cdot 6{,}81 \cdot 10^{-8}}{9 \cdot 0{,}95 \cdot 5{,}67 \cdot 10^{-8}}\,\mathrm{s} \\ &\approx 1{,}23 \cdot 10^3\,\mathrm{s}\end{aligned}$$

8. (c) Razmerje prejetega in izsevanega toka je $(77/T)^4$: na začetku $0{,}8\,\%$, na koncu $(77/200)^4 \approx 0{,}022$, torej $2{,}2\,\%$. Čas bi se podaljšal le za odstotek ali dva.
9. Odgovor: kroglica se začne hladiti z $0{,}085\,\mathrm{K/s}$, do $200\,\mathrm{K}$ potrebuje približno $20\,\mathrm{min}$; sevanje sten je zanemarljivo.

### Naloga 2

Zapiši Planckov zakon za $j_\lambda$ in iz njega izpelji Stefanov ter Wienov zakon. Privzemi $\int_0^\infty \dfrac{x^3}{e^x-1}\,\mathrm{d}x = \dfrac{\pi^4}{15}$. Pokaži še, da pri dolgih valovih dobimo klasično napoved $j_\lambda = 2\pi ckT/\lambda^4$.

**Rešitev:**

1. $j_\lambda = \dfrac{2\pi hc^2}{\lambda^5}\cdot\dfrac{1}{e^x - 1}$, kjer je $x = \dfrac{hc}{\lambda kT}$.
2. Iz $\lambda = \dfrac{hc}{xkT}$ sledi $\dfrac{1}{\lambda^5} = \left(\dfrac{xkT}{hc}\right)^5$ in $|\mathrm{d}\lambda| = \dfrac{hc}{kT}\dfrac{\mathrm{d}x}{x^2}$. Meji se zamenjata, kar porabi negativni predznak.
3. Vstavimo in izpostavimo konstante:

$$\begin{aligned}j &= 2\pi hc^2\left(\dfrac{kT}{hc}\right)^4\int_0^\infty\dfrac{x^3}{e^x-1}\,\mathrm{d}x \\ &= \dfrac{2\pi^5k^4}{15h^3c^2}\,T^4\end{aligned}$$

To je Stefanov zakon in hkrati izraz za $\sigma$.

4. Pri stalni $T$ iščemo vrh funkcije $g(x) = \dfrac{x^5}{e^x-1}$. Iz $g'(x) = 0$ sledi $5(e^x - 1) = xe^x$ ali $x = 5(1 - e^{-x})$.
5. Začnemo z $x = 5$ in ponavljamo: $4{,}966$; $4{,}965$; vrednost se ustali pri $x_\mathrm{m} \approx 4{,}965$. Ker gre $g$ proti nič pri $x \to 0$ in $x \to \infty$, je to maksimum.
6. Izračunamo konstanto:

$$\begin{aligned}\lambda_\mathrm{m}T &= \dfrac{hc}{x_\mathrm{m}k} \\ &= \dfrac{6{,}626 \cdot 10^{-34} \cdot 2{,}998 \cdot 10^8}{4{,}965 \cdot 1{,}381 \cdot 10^{-23}}\,\mathrm{m\,K} \\ &\approx 2{,}90 \cdot 10^{-3}\,\mathrm{m\,K}\end{aligned}$$

7. Dolgi valovi pomenijo $x \ll 1$ in $e^x - 1 \approx x$. Tedaj je $j_\lambda \approx \dfrac{2\pi hc^2}{\lambda^5}\cdot\dfrac{\lambda kT}{hc} = \dfrac{2\pi ckT}{\lambda^4}$. Planckova konstanta se pokrajša, zato je klasična fizika tu uspešna.
8. Odgovor: $j = \sigma T^4$ in $\lambda_\mathrm{m}T = 2{,}90 \cdot 10^{-3}\,\mathrm{m\,K}$ sta posledici Planckovega zakona, klasična napoved pa njegova limita za $hc/\lambda \ll kT$.

### Naloga 3

V vakuumski peči za toplotno obdelavo orodnih jekel je vroča stena pri $1200\,\mathrm{K}$, zunanja pri $400\,\mathrm{K}$. Med velikima vzporednima ploščama brez dotika postavimo $N$ tankih sevalnih zaslonov. Vse površine obravnavaj kot črne. Dokaži, da zasloni zmanjšajo neto tok na $\dfrac{1}{N+1}$ prvotnega. Izračunaj tok brez zaslonov, tok s tremi zasloni in temperaturo zaslona ob vroči steni.

**Rešitev:**

1. Med velikima vzporednima črnima ploščama pade vse sevanje ene na drugo, zato je neto gostota toka $q = \sigma(T_\mathrm{a}^4 - T_\mathrm{b}^4)$.
2. V stacionarnem stanju zaslon ne kopiči energije. Skozi vseh $N+1$ vmesnih prostorov teče isti tok $q_N$.
3. Za zaporedne površine s temperaturami $T_0, T_1, \dots, T_{N+1}$ velja $T_{i}^4 - T_{i+1}^4 = \dfrac{q_N}{\sigma}$. Ko enačbe seštejemo, vmesne temperature odpadejo: $T_0^4 - T_{N+1}^4 = (N+1)\dfrac{q_N}{\sigma}$.
4. S tem je trditev dokazana:

$$q_N = \dfrac{\sigma(T_0^4 - T_{N+1}^4)}{N+1} = \dfrac{q_0}{N+1}$$

5. Brez zaslonov:

$$\begin{aligned}q_0 &= 5{,}67 \cdot 10^{-8} \cdot (1200^4 - 400^4)\,\mathrm{W/m^2} \\ &\approx 1{,}16 \cdot 10^5\,\mathrm{W/m^2}\end{aligned}$$

6. S tremi:

$$\begin{aligned}q_3 &= \dfrac{116{,}1}{4}\,\mathrm{kW/m^2} \\ &\approx 29{,}0\,\mathrm{kW/m^2}\end{aligned}$$

7. Prvi zaslon (v $\mathrm{K^4}$):

$$\begin{aligned}T_1^4 &= 1200^4 - \dfrac{1}{4}(1200^4 - 400^4) \\ &\approx 1{,}56 \cdot 10^{12}\end{aligned}$$

Torej je $T_1 \approx 1118\,\mathrm{K}$.

8. Odgovor: tok pade s $116$ na $29\,\mathrm{kW/m^2}$, prvi zaslon ima okoli $1120\,\mathrm{K}$. Zasloni iz polirane kovine bi zaradi majhne emisivnosti tok zmanjšali še veliko bolj.

## Drugače: Na sliki

Graf za kožo pri $306\,\mathrm{K}$: polna črta je Planckova krivulja, črtkana klasična napoved.

:::risba graf
opis: Spekter kože pri 306 K. Planckova krivulja ima vrh 34,5 pri 9,5 mikrometra in nato pada. Klasična krivulja je pri 20 mikrometrih štirikrat višja, proti krajšim valovom pa strmo raste in zapusti sliko pri okoli 17 mikrometrih. Pri 50 mikrometrih sta krivulji že blizu.
x: 0 .. 60 | 10 | λ [μm]
y: 0 .. 100 | 20 | j_λ
višina: 210
f: 3,7418*10^8/(x^5*(exp(14388/(x*306))-1)) | modra debelo | 1 .. 50
f: 26007*306/x^4 | oranžna črtkano | 16,8 .. 50
točka: 9,47; 34,5
napis: 19; 80 | klasična | desno
napis: 9,47; 42 | Planck | sredina
:::

Beri sliko od desne proti levi. Desno so fotoni drobni in krivulji se zbližujeta. Ko greš v levo, klasična uide navzgor. Planckova se obrne, ker za drage fotone ni dovolj toplotne energije. Ploščina pod polno črto je $497\,\mathrm{W/m^2}$, toliko kot $\sigma T^4$. Ploščina pod črtkano bi bila neskončna; temu zgodovinsko pravimo **ultravijolična katastrofa**.

## Drugače: Uporaba v stroki

**Biokemija in medicina.** Termografska kamera meri v pasu od $8$ do $14\,\mu\mathrm{m}$. Tam je vrh sevanja kože, ozračje pa je dobro prepustno. Področje, toplejše za $1\,\mathrm{K}$, seva okoli $1{,}3\,\%$ več, kar kamera zazna.

**Živilstvo.** Infrardeči termometer nadzira hladno verigo brez dotika. Nad bleščečo aluminijasto folijo zataji, ker vidi odsev okolice; meriti je treba matiran del embalaže ali nalepko.

**Materiali in proizvodnja.** Pirometer, merilnik temperature iz sevanja, spremlja talino in valjanec. Dvobarvni pirometer meri razmerje tokov pri dveh bližnjih valovnih dolžinah. Če je emisivnost pri obeh približno enaka, se pokrajša in je ni treba poznati.

**Energetika in astrofizika.** Selektivne prevleke, stekla z nizkoemisijskim nanosom in večplastna izolacija satelitov izkoriščajo isto zamisel: majhna $\varepsilon$ tam, kjer telo toplotno seva. Astronom iz spektra zvezde razbere temperaturo, iz izseva pa nato polmer.

## Drugače: Bolj natančno

**Vrh je odvisen od spremenljivke.** Če spekter narišemo na enoto frekvence, je vrh pri $x \approx 2{,}821$, ne pri $4{,}965$. Zato $\lambda_\mathrm{m}\nu_\mathrm{m} \ne c$. Vrh gostote ni posebna točka narave, ploščina pod delom spektra pa je ne glede na izbiro ista.

**Smer in geometrija.** Črna površina seva po Lambertovem zakonu: moč na prostorski kot je sorazmerna s kosinusom kota od pravokotnice. Iz tega pride faktor $\pi$ v Planckovem zakonu za polprostor. Kadar okolica telesa ne obdaja v celoti, v neto tok vstopi še *vidni faktor*, delež izsevanega toka, ki zadene drugo površino.

**Siva telesa.** Enačba za neto moč privzame, da $\varepsilon$ ni odvisna od valovne dolžine; tako telo je *sivo*. Med dvema velikima vzporednima sivima ploščama tok med črnima pomnožimo s faktorjem $\dfrac{1}{1/\varepsilon_1 + 1/\varepsilon_2 - 1}$, ker se sevanje med njima večkrat odbije.

## Preveri se

? Graf kaže spektra dveh črnih teles. Vsak je narisan v svojem merilu, tako da je njegov vrh $1$. Kolikokrat večjo gostoto toka izseva telo A?
:::risba graf
opis: Dva spektra črnih teles, vsak v svojem merilu z vrhom 1. Vrh krivulje A je pri 5 mikrometrih, vrh krivulje B pri 10 mikrometrih.
x: 0 .. 30 | 5 | λ [μm]
y: 0 .. 1,2 | 0,2 | delež vrha
f: (5/x)^5*142,3/(exp(24,825/x)-1) | modra debelo | 1 .. 25
f: (10/x)^5*142,3/(exp(49,65/x)-1) | oranžna črtkano | 1 .. 25
točka: 5; 1 | A | nad
točka: 10; 1 | B | nad
:::
- Enako, ker sta vrhova enako visoka.
~ Vsaka krivulja ima svoje merilo, zato višin ne smeš primerjati. Primerjaj legi vrhov.
- $2$-krat.
~ To je razmerje temperatur. Gostota toka raste s četrto potenco.
+ $16$-krat.
- $32$-krat.
~ S peto potenco temperature raste višina vrha. Ploščina, torej celotni tok, raste s četrto.
> Vrhova sta pri $5$ in $10\,\mu\mathrm{m}$, zato je po Wienu $T_\mathrm{A} = 2T_\mathrm{B}$. Po Stefanu je razmerje tokov $2^4 = 16$.

? Oceni, pri kateri valovni dolžini (v mikrometrih) najmočneje seva površina telesa s temperaturo $37\,^\circ\mathrm{C}$.
= 9,35 μm | 0,15
~ 78,3 | V Wienov zakon si vstavil stopinje Celzija. Potrebuješ kelvine: $37 + 273 = 310$.
~ 0,107 | Obrnil si ulomek: $\lambda_\mathrm{m} = k_\mathrm{W}/T$, ne $T/k_\mathrm{W}$.
> $\lambda_\mathrm{m} = \dfrac{2898}{310}\,\mu\mathrm{m} \approx 9{,}35\,\mu\mathrm{m}$, srednje infrardeče območje. Tu merijo termografske kamere.

? Zakaj ljudje v popolni temi ne žarimo vidno, čeprav sevamo okoli $500\,\mathrm{W/m^2}$?
- Ker telo pri sobni temperaturi sten neha sevati.
~ Telo seva vedno. V ravnovesju s stenami je nič le neto tok.
- Ker je naša emisivnost v infrardečem premajhna.
~ Nasprotno, okoli $0{,}98$ je. Sevamo skoraj kot črno telo, le ne v vidnem območju.
+ Ker je energija vidnega fotona veliko večja od $kT$, zato takih fotonov skoraj ni.
- Ker je celotna izsevana moč premajhna za oko.
~ Moči je dovolj, oko bi zaznalo že drobec te moči. Odločilno je, pri katerih valovnih dolžinah pride.
> Vidni foton ima okoli $2\,\mathrm{eV}$, $kT$ pri $310\,\mathrm{K}$ pa le okoli $0{,}027\,\mathrm{eV}$. Planckov faktor $1/(e^x - 1)$ je pri $x \approx 75$ neizmerno majhen.

? Površina žarilne plošče pri $300\,\mathrm{K}$ izseva določen tok. Do katere temperature (v kelvinih) jo je treba segreti, da izseva $81$-krat večji tok? Emisivnost se ne spremeni.
= 900 K | 5
~ 24300 | Tok ni sorazmeren s $T$, temveč s $T^4$. Vzeti moraš četrti koren iz $81$.
~ 2700 | Vzel si kvadratni koren. Potrebuješ četrtega: $\sqrt[4]{81} = 3$.
> $\left(\dfrac{T}{300\,\mathrm{K}}\right)^4 = 81$, zato $T = 3 \cdot 300\,\mathrm{K} = 900\,\mathrm{K}$.

? Pirometer izračuna temperaturo iz celotnega sevanja in privzame $\varepsilon = 1$. Usmerimo ga v talino s temperaturo $1200\,\mathrm{K}$ in emisivnostjo $0{,}3$; sevanje okolice je zanemarljivo. Kaj pokaže?
- $360\,\mathrm{K}$, ker talina seva s $30\,\%$ močjo.
~ Tok je res $30\,\%$, vendar je temperatura sorazmerna s četrtim korenom toka.
+ Okoli $890\,\mathrm{K}$, torej premalo.
- Okoli $1620\,\mathrm{K}$, torej preveč.
~ Smer je obrnjena: talina seva manj kot črno telo, zato jo merilnik ima za hladnejšo.
- $1200\,\mathrm{K}$, ker je vrh spektra odvisen le od temperature.
~ To velja za lego vrha sivega telesa. Ta merilnik meri celotni tok, ki je odvisen tudi od emisivnosti.
> Velja $\sigma T_\mathrm{p}^4 = 0{,}3\,\sigma T^4$, torej $T_\mathrm{p} = \sqrt[4]{0{,}3} \cdot 1200\,\mathrm{K} \approx 0{,}74 \cdot 1200\,\mathrm{K} \approx 888\,\mathrm{K}$. Na merilniku je zato treba nastaviti pravo emisivnost.

<<RACUN
vrednost: 2898/523 | 5.54
vrednost: 5.67*10^-8*523^4/1000 | 4.242
vrednost: 0.90*0.50*5.67*10^-8*523^4/1000 | 1.91
vrednost: 0.98*5.67*10^-8*1.5*(306^4-295^4) | 99.5
vrednost: 4*0.98*5.67*10^-8*1.5*300.5^3*11 | 99.5
vrednost: (1361*(1.496*10^11/(6.96*10^8))^2/(5.67*10^-8))^(1/4)/1000 | 5.77
vrednost: (293^4+800/(5.67*10^-8))^(1/4)/1000 | 0.383
vrednost: (293^4+0.95*800/(0.10*5.67*10^-8))^(1/4)/1000 | 0.613
vrednost: (1000/(0.90*5.67*10^-8*0.020))^(1/4)/1000 | 0.995
vrednost: 2898/5770 | 0.502
vrednost: 3*0.95*5.67*10^-8*260^4/8740 | 0.0845
vrednost: 8740*(1/200^3-1/260^3)/(9*0.95*5.67*10^-8)/1000 | 1.23
enako: 2*pi*h*c^2*(k*T/(h*c))^4*pi^4/15 | 2*pi^5*k^4*T^4/(15*h^3*c^2)
odvod: x^5/(e^x-1) | x | 5*x^4/(e^x-1)-x^5*e^x/(e^x-1)^2
integral: 1/T^4 | T | 200 | 260 | (1/200^3-1/260^3)/3
vrednost: 5.67*10^-8*(1200^4-400^4)/1000 | 116.1
vrednost: (1200^4-(1200^4-400^4)/4)^(1/4)/1000 | 1.118
vrednost: 2898/310 | 9.35
vrednost: 0.3^(1/4)*1200/1000 | 0.888
vrednost: 0.98*5.67*10^-8*1.5*306^4/1000 | 0.731
vrednost: 0.98*5.67*10^-8*1.5*295^4/1000 | 0.631
vrednost: 1361*(1.496*10^11/(6.96*10^8))^2/10^7 | 6.29
vrednost: 920*0.0050*1900/1000 | 8.74
vrednost: 6.626*2.998/(4.965*1.381) | 2.90
vrednost: 300*81^(1/4) | 900
>>

:::simboli
j | gostota izsevanega toka | j = \frac{P}{S} | W/m^2
j_\lambda | spektralna gostota toka | j_\lambda = \frac{\mathrm{d}j}{\mathrm{d}\lambda} | W/m^3 | v grafih na mikrometer
P | izsevana moč | P = \varepsilon\sigma S T^4 | W
P_\mathrm{neto} | neto oddana moč | P_\mathrm{neto} = \varepsilon\sigma S\,(T^4 - T_o^4) | W
S | površina telesa | | m^2
T | absolutna temperatura površine | | K
T_o | temperatura okolice | | K
\bar T | povprečje temperatur telesa in okolice | \bar T = \frac{T + T_o}{2} | K
T_\odot | temperatura površine Sonca | | K
T_1, T_2 | začetna oziroma končna temperatura | | K | v Nalogi 3 je $T_1$ temperatura zaslona
\sigma | Stefanova konstanta | \sigma = \frac{2\pi^5k^4}{15h^3c^2} | W/(m^2\,K^4) | $5{,}67 \cdot 10^{-8}$
\varepsilon | emisivnost | \varepsilon = \frac{j}{\sigma T^4} | – | med 0 in 1
\varepsilon_\lambda | emisivnost pri valovni dolžini $\lambda$ | | –
a | absorptivnost | | – | delež vpitega toka
a_\lambda | absorptivnost pri valovni dolžini $\lambda$ | | –
\lambda | valovna dolžina | | m
\nu | frekvenca valovanja | \nu = \frac{c}{\lambda} | Hz
\lambda_\mathrm{m} | valovna dolžina vrha spektra | \lambda_\mathrm{m} = \frac{k_\mathrm{W}}{T} | m
k_\mathrm{W} | Wienova konstanta | k_\mathrm{W} = \lambda_\mathrm{m}T | m\,K | $2{,}898 \cdot 10^{-3}$
h | Planckova konstanta | | J\,s | $6{,}626 \cdot 10^{-34}$
c | hitrost svetlobe v vakuumu | | m/s | v Nalogi 1 specifična toplota
k | Boltzmannova konstanta | | J/K | $1{,}38 \cdot 10^{-23}$
x | razmerje energije fotona in $kT$ | x = \frac{hc}{\lambda kT} | –
e | osnova naravnega logaritma | | –
R | polmer Sonca | | m
r | razdalja Sonce–Zemlja | | m | v Nalogi 1 polmer kroglice
j_0 | gostota sončnega toka nad ozračjem | | W/m^2
j_\mathrm{s} | gostota sončnega toka na plošči | | W/m^2
\rho | gostota kroglice | | kg/m^3
m | masa kroglice | m = \frac{4}{3}\pi r^3\rho | kg
N | število sevalnih zaslonov | | –
t | čas ohlajanja | | s
q | neto gostota toka med ploščama | q = \sigma(T_\mathrm{a}^4 - T_\mathrm{b}^4) | W/m^2
:::
