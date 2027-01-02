---
stanje: osnutek
avtor: AI
---

## Zakaj se tega učimo

Ugibaj, preden bereš naprej. Mol svinca in mol diamanta imata enako število atomov. Oba pri sobni temperaturi segrejemo za en kelvin. Kateri potrebuje več toplote in kolikokrat?

| snov pri $298\,\mathrm K$ | $C_p$ v $\mathrm{J/(mol\,K)}$ |
|---|---|
| svinec | $26{,}8$ |
| baker | $24{,}5$ |
| silicij | $20{,}0$ |
| diamant | $6{,}1$ |

Svinec potrebuje več kot štirikrat toliko kot diamant, čeprav atomi v obeh nihajo v treh smereh. Še bolj nenavadno je pri ohlajanju: pri vseh gre toplotna kapaciteta proti nič. Zato lahko kriostat za merilnik v astrofiziki ohladimo z malo tekočega helija, če prej uporabimo tekoči dušik. Koliko helija prihranimo, bomo izračunali v Primeru 3.

Vse štiri snovi bo na koncu približno opisala ena sama krivulja.

## Razlaga

### Prvi kos: klasično pričakovanje

Atomi nihajo okrog ravnovesnih leg. Pri majhnih odmikih so sile sorazmerne z odmiki; temu pravimo **harmonični kristal**. Kristal z $N$ atomi je tedaj, kot vsak sistem z majhnimi nihanji, zbirka $3N$ neodvisnih **lastnih nihanj** (šest jih pri premikih in zasukih celega kristala odpade, kar pri velikem $N$ ni pomembno).

Klasični oscilator ima v toplotnem ravnovesju povprečno energijo $k_BT$. Za mol atomov dobimo **Dulong-Petitovo pravilo**:

$$C_V = 3N_Ak_B = 3R \approx 24{,}9\,\mathrm{J/(mol\,K)}$$

*Preizkus:* kateri snovi v tabeli ga kršita? Silicij in predvsem diamant. Drobni presežek pri svincu nastane predvsem zato, ker merimo $C_p$, ki vsebuje tudi prispevek raztezanja; nekaj dodajo še elektroni.

### Drugi kos: Einsteinov oscilator

Kvantni oscilator s krožno frekvenco $\omega$ sprejema energijo le v obrokih $\hbar\omega$. Njegovo toplotno kapaciteto poznaš iz lekcije o particijski funkciji. **Einsteinov model** vsem $3N$ nihanjem pripiše isto frekvenco $\omega_E$:

$$C_V = 3Nk_B\,\frac{x^2\,\mathrm e^x}{(\mathrm e^x - 1)^2}, \qquad x = \frac{\hbar\omega_E}{k_BT} = \frac{\theta_E}{T}$$

Lahki atomi s trdimi vezmi nihajo hitro. Za diamant je obrok velik, zato pri sobni temperaturi večina nihanj ostane v osnovnem stanju. To razloži tabelo.

Pri $T \ll \theta_E$ model napove eksponentno padanje, sorazmerno z $\left(\frac{\theta_E}{T}\right)^2\mathrm e^{-\theta_E/T}$. Meritve na kristalnih izolatorjih pokažejo mnogo počasnejše padanje.

:::premisli
Vsak posamezni oscilator pri nizki temperaturi res »zamrzne« eksponentno. Kako je potem mogoče, da toplotna kapaciteta celega kristala pada le kot potenca?
---
Oscilatorji nimajo enakih frekvenc. V zelo velikem kristalu ostane pri vsaki, še tako nizki temperaturi nekaj počasnih nihanj s $\hbar\omega < k_BT$, ki se še vedno vzbujajo. Z ohlajanjem zamrzuje vedno več nihanj, a ne vsa pri isti temperaturi. Za račun potrebujemo porazdelitev frekvenc.
:::

### Tretji kos: veriga atomov

Katere frekvence so mogoče? Vzemimo verigo enakih atomov z maso $m$ in razmikom $a$, sosednja povezuje vzmet s koeficientom $K$. Za odmik $u_s$ atoma $s$ velja

$$m\ddot u_s = K(u_{s+1} + u_{s-1} - 2u_s)$$

Poskusimo z valom $u_s = u_0\,\mathrm e^{\mathrm i(ksa - \omega t)}$. Dobimo $m\omega^2 = 2K(1 - \cos ka)$, torej

$$\omega(k) = 2\sqrt{\frac{K}{m}}\,\left\lvert\sin\frac{ka}{2}\right\rvert$$

Zvezi med $\omega$ in $k$ pravimo **disperzijska zveza**.

:::risba graf
opis: Disperzija verige enakih atomov. Na vodoravni osi je ka od minus 3,14 do 3,14, na navpični frekvenca, deljena z največjo. Krivulja je pri k = 0 enaka nič, na začetku skoraj ravna, in se na obeh robovih vodoravno zaključi pri 1. Črtkani premici sta zvočna približka, ki rasteta čez 1.
x: -3,4 .. 3,4 | 1 | ka
y: 0 .. 1,3 | 0,5 | ω/ω_{max}
oznake: ne
oznakax: -3,1416 | −π
oznakax: 0 | 0
oznakax: 3,1416 | π
oznakay: 0,5 | 0,5
oznakay: 1 | 1
f: abs(sin(x/2)) | modra debelo | -3,1416 .. 3,1416
f: abs(x/2) | siva črtkano | -2,5 .. 2,5
črta: 3,1416; 0 -> 3,1416; 1 | siva črtkano
črta: -3,1416; 0 -> -3,1416; 1 | siva črtkano
podnapis: Prva Brillouinova cona; črtkani premici sta dolgovalovni približek
:::

- **Dolgi valovi**, $ka \ll 1$: $\omega \approx vk$ z $v = a\sqrt{K/m}$. To je zvok.
- **Rob pri $k = \frac{\pi}{a}$**: sosednja atoma nihata v nasprotni fazi, skupinska hitrost $\frac{\mathrm d\omega}{\mathrm dk}$ je nič. Val je stoječ. Zanj je $\lambda = 2a$, kar je ravno Braggov pogoj za odboj nazaj.
- **Ponavljanje:** $k$ in $k + \frac{2\pi}{a}$ dasta *enake* odmike vseh atomov. $\frac{2\pi}{a}$ je vektor recipročne mreže. Dovolj je zato interval $-\frac{\pi}{a} < k \le \frac{\pi}{a}$, **prva Brillouinova cona**. V treh razsežnostih je to Wigner-Seitzova celica recipročne mreže.

Če na koncih zahtevamo periodičnost, ima veriga z $N$ atomi v coni natanko $N$ vrednosti $k$. Nihanj je toliko kot atomov, kot mora biti.

*Preizkus:* ali po verigi lahko potuje val s frekvenco, večjo od $2\sqrt{K/m}$? Ne, rešitve z realnim $k$ ni.

### Četrti kos: dva atoma v bazi

Če ima osnovna celica $p$ atomov, je v treh razsežnostih pri vsakem $\vec k$ po $3p$ nihanj, razporejenih v **veje**. Pri treh gre $\omega \to 0$, ko gre $k \to 0$: to so **akustične** veje, ena pretežno vzdolžna in dve pretežno prečni. Preostalih $3p - 3$ vej je **optičnih**. Pri njih atomi v celici pri dolgih valovih nihajo drug proti drugemu, zato frekvenca tudi pri $k = 0$ ni nič. V ionskem kristalu tako nihanje vzbudi infrardeča svetloba, od tod ime.

:::risba graf
opis: Disperzija verige z dvema atomoma v celici. Spodnja, akustična veja gre od 0 do 4,15 teraherca na robu cone. Zgornja, optična, od 6,61 teraherca pri k = 0 pade na 5,15 teraherca na robu. Med 4,15 in 5,15 teraherca ni nihanj.
x: -3,4 .. 3,4 | 1 | ka
y: 0 .. 8 | 1 | frekvenca (THz)
oznake: ne
oznakax: -3,1416 | −π
oznakax: 0 | 0
oznakax: 3,1416 | π
oznakay: 2 | 2
oznakay: 4 | 4
oznakay: 6 | 6
oznakay: 8 | 8
pravokotnik: -3,1416; 4,15 .. 3,1416; 5,15 | siva ozadje
f: sqrt(21,876-sqrt(478,56-456,8*(sin(x/2))^2)) | modra debelo | -3,1416 .. 3,1416
f: sqrt(21,876+sqrt(478,56-456,8*(sin(x/2))^2)) | oranžna debelo | -3,1416 .. 3,1416
napis: 0; 4,65 | tu ni nihanj | sredina
napis: 0; 7,2 | optična veja | sredina
napis: 0; 3,1 | akustična veja | sredina
podnapis: Veriga z masama natrija in klora ter izmišljenim koeficientom 20 N/m
:::

*Preizkus:* koliko vej ima silicij z dvema atomoma v primitivni celici? Šest, tri akustične in tri optične.

### Peti kos: fonon

Vsako lastno nihanje je kvantni oscilator z energijami $\hbar\omega\left(n + \frac{1}{2}\right)$.

**Definicija.** **Fonon** je kvant lastnega nihanja kristala z energijo $\hbar\omega$. Stanje z $n$ kvanti opišemo kot $n$ fononov.

Fononi so bozoni brez ohranitve števila, zato je njihov kemijski potencial nič kot pri fotonih:

$$\bar n = \frac{1}{\mathrm e^{\hbar\omega/(k_BT)} - 1}$$

Količina $\hbar\vec k$ se v trkih obnaša podobno kot gibalna količina, a je določena le do $\hbar\vec G$. Zato ji pravimo **kvazigibalna količina**.

*Preizkus:* koliko fononov ima kristal pri $T = 0$? Nobenega. Atomi kljub temu nihajo z ničelno energijo $\frac{1}{2}\hbar\omega$ na nihanje.

### Šesti kos: Debyev model

**Definicija.** **Debyev model** predpostavi:

1. kristal je harmoničen;
2. za vse tri polarizacije velja $\omega = vk$ z eno povprečno hitrostjo;
3. nihanj je natanko $3N$, zato se pri **Debyevi frekvenci** $\omega_D$ porazdelitev odreže.

Povprečje določata hitrosti vzdolžnega in prečnega zvoka: $\frac{3}{v^3} = \frac{1}{v_L^3} + \frac{2}{v_T^3}$.

**Gostota stanj.** Na vrednost $\vec k$ pride v recipročnem prostoru prostornina $\frac{(2\pi)^3}{V}$. Krogla s polmerom $k_D$ mora pri vsaki polarizaciji vsebovati $N$ vrednosti:

$$\frac{V}{(2\pi)^3}\cdot\frac{4}{3}\pi k_D^3 = N$$

$$k_D = \left(\frac{6\pi^2N}{V}\right)^{1/3}$$

Število vseh nihanj do $\omega$ je $3N\left(\frac{\omega}{\omega_D}\right)^3$ z $\omega_D = vk_D$. Odvod je gostota stanj:

$$g(\omega) = \frac{9N\omega^2}{\omega_D^3}, \qquad \omega \le \omega_D$$

**Definicija.** **Debyeva temperatura** je $\Theta = \frac{\hbar\omega_D}{k_B}$.

Preden seštejemo, napovej izid s slike. Vsako nihanje je točka v recipročnem prostoru, oddaljena od središča za $k = \frac{\omega}{v}$. Vzbujena so predvsem tista s $\hbar\omega \lesssim k_BT$: krogla, ki s temperaturo raste. V skici kristal ohladiš na polovico temperature. Najprej napovej, kolikokrat se zmanjša njegova kapaciteta, nato isto poskusi okrog $\Theta$ in v Einsteinovem modelu.

:::skica krogla-nihanj/krogla
opis: Interaktivna skica. Prerez Debyeve krogle s pikami, ki so nihanja; barva kaže, koliko nihanje prispeva k toplotni kapaciteti. Z ohlajanjem se krogla vzbujenih nihanj skrči, njen rob je zabrisan. Učenec napove, kolikokrat se zmanjša kapaciteta, ko temperaturo prepolovi. Od 0,1 do 0,05 Debyeve temperature se v Debyevem modelu zmanjša 7,78-krat, od ene do polovice Debyeve temperature le 1,15-krat. Einsteinov model z eno samo frekvenco da od 0,1 do 0,05 Debyeve temperature 284-krat manjšo kapaciteto.
:::

Energijo brez ničelne dobimo, ko seštejemo $\hbar\omega\,\bar n$. Z $x = \frac{\hbar\omega}{k_BT}$ je

$$U = 9Nk_BT\left(\frac{T}{\Theta}\right)^3\int_0^{\Theta/T}\frac{x^3}{\mathrm e^x - 1}\,\mathrm dx$$

Če posamezni oscilator odvajamo po $T$, preden seštejemo, pa je

$$C_V = 9Nk_B\left(\frac{T}{\Theta}\right)^3\int_0^{\Theta/T}\frac{x^4\,\mathrm e^x}{(\mathrm e^x - 1)^2}\,\mathrm dx$$

**Izrek.** V Debyevem modelu velja $C_V \to 3Nk_B$ pri $T \gg \Theta$, pri $T \ll \Theta$ pa

$$C_V \approx \frac{12\pi^4}{5}\,Nk_B\left(\frac{T}{\Theta}\right)^3$$

**Dokaz.** Pri $T \gg \Theta$ je $x$ majhen v celem območju, integrand za $C_V$ je približno $x^2$, integral $\frac{1}{3}\left(\frac{\Theta}{T}\right)^3$ in $C_V \to 3Nk_B$. Pri $T \ll \Theta$ zgornjo mejo v $U$ nadomestimo z neskončno; integral je tedaj $\frac{\pi^4}{15}$. Zato je $U \approx \frac{3\pi^4}{5}Nk_B\frac{T^4}{\Theta^3}$ in odvod da izrek. $\blacksquare$

Zakon $T^3$ lahko uganemo brez integrala: vzbujena so nihanja s $\hbar\omega \lesssim k_BT$, teh je delež $\left(\frac{T}{\Theta}\right)^3$, vsako prispeva približno $k_B$. Potenca je prava, koeficient pa ne: pravi je skoraj $80$-krat večji od ocenjenega. Večino namreč prispevajo nihanja, pri katerih je $\hbar\omega$ enak nekaj $k_BT$. Vsako da manj kot $k_B$, a jih je mnogo več, saj število nihanj do $\omega$ raste kot $\omega^3$.

Pri $T = \frac{\Theta}{10}$ zakon kapaciteto preceni za približno $3\,\%$, pri $\frac{\Theta}{20}$ je napaka že zanemarljiva. To velja *znotraj modela*. Pravi kristali zakonu dobro sledijo šele, ko so vzbujeni le dolgi valovi, za katere $\omega = vk$ res velja. Navadno je to pri še nižji temperaturi, nekaj stotink $\Theta$ ali manj.

:::risba graf
opis: Toplotna kapaciteta, deljena s 3R, v odvisnosti od T deljeno z Debyevo temperaturo. Krivulja iz nič najprej raste počasi, pri 0,25 doseže polovico, pri 1 je 0,95, nato se bliža 1. Na njej ali blizu nje so štiri snovi pri 298 kelvinih: diamant pri 0,16 in 0,25, silicij pri 0,46 in 0,80, baker pri 0,86 in 0,98, svinec pri 2,84 in 1,08.
x: 0 .. 3,2 | 0,5 | T/Θ
y: 0 .. 1,3 | 0,25 | C/3R
črta: 0; 0 -> 0,04; 0,005 -> 0,06; 0,017 -> 0,08; 0,040 -> 0,10; 0,076 -> 0,13; 0,152 -> 0,16; 0,244 -> 0,20; 0,369 -> 0,25; 0,503 -> 0,30; 0,608 -> 0,35; 0,687 -> 0,40; 0,746 -> 0,50; 0,825 -> 0,60; 0,874 -> 0,70; 0,905 -> 0,85; 0,934 -> 1,00; 0,952 -> 1,25; 0,969 -> 1,50; 0,978 -> 2,00; 0,988 -> 2,50; 0,992 -> 3,00; 0,994 | modra debelo
črta: 0; 1 -> 3,2; 1 | siva črtkano
točka: 0,16; 0,245 | diamant | desno | oranžna
točka: 0,462; 0,801 | silicij | desno pod | oranžna
točka: 0,859; 0,981 | baker | nad | oranžna
točka: 2,84; 1,076 | svinec | nad | oranžna
podnapis: Črta je model, točke so meritve pri stalnem tlaku in 298 K
:::

Točke smo postavili z $\Theta = 105\,\mathrm K$ za svinec, $347\,\mathrm K$ za baker in $645\,\mathrm K$ za silicij. To so približne vrednosti, kakršne dobimo iz toplotne kapacitete pri nizki temperaturi; viri se razlikujejo, za baker najdeš tudi $315\,\mathrm K$. Pri diamantu smo $\Theta = 1861\,\mathrm K$ prilagodili meritvi, zato leži natanko na krivulji. Baker in svinec sta nad njo predvsem zato, ker smo merili pri stalnem tlaku; nekaj prispevajo tudi elektroni.

:::premisli
V kovini so poleg fononov še elektroni s toplotno kapaciteto $\gamma T$. Pri sobni temperaturi so skoraj nepomembni. Zakaj pri dovolj nizki temperaturi prevladajo in kako iz meritev razbereš oba prispevka?
---
Prispevek mreže pada kot $T^3$, elektronski le kot $T$, zato je elektronski pod neko temperaturo večji. Skupaj je $C = \gamma T + AT^3$ ali $\frac{C}{T} = \gamma + AT^2$. Če $\frac{C}{T}$ narišemo v odvisnosti od $T^2$, dobimo premico: odsek je $\gamma$, iz naklona $A = \frac{12\pi^4R}{5\Theta^3}$ sledi $\Theta$.
:::

## Rešeni primeri

Uporabna vrednost: $\frac{12\pi^4}{5}R \approx 1944\,\mathrm{J/(mol\,K)}$. Plinska konstanta je $R = 8{,}3145\,\mathrm{J/(mol\,K)}$.

### Primer 1 (lažji): baker ali svinec v tekočem heliju

Izračunaj prispevek nihanj k toplotni kapaciteti bakra ($\Theta = 347\,\mathrm K$) in svinca ($\Theta = 105\,\mathrm K$) pri $4{,}22\,\mathrm K$, na mol in na kilogram.

**Podatki:** $T = 4{,}22\,\mathrm K$, $M_{\mathrm{Cu}} = 63{,}55\,\mathrm{g/mol}$, $M_{\mathrm{Pb}} = 207{,}2\,\mathrm{g/mol}$
**Iščemo:** $C_V$ in $c_V$

:::formula
$C_V \approx \dfrac{12\pi^4}{5}R\left(\dfrac{T}{\Theta}\right)^3$, $\quad c_V = \dfrac{C_V}{M}$
:::

**Rešitev:**

1. Pogoj: $\frac{T}{\Theta}$ je $0{,}012$ in $0{,}040$, obakrat pod $\frac{1}{20}$. V modelu je zakon $T^3$ tu točen, za pravi svinec je izid ocena.
2. Baker: $C_V = 1944 \cdot \left(\dfrac{4{,}22}{347}\right)^3 \approx 0{,}00350$ (v $\mathrm{J/(mol\,K)}$).
3. Svinec: $C_V = 1944 \cdot \left(\dfrac{4{,}22}{105}\right)^3 \approx 0{,}126$ (v $\mathrm{J/(mol\,K)}$).
4. Na kilogram: $\dfrac{0{,}00350}{0{,}06355} \approx 0{,}055$ in $\dfrac{0{,}126}{0{,}2072} \approx 0{,}61$ (v $\mathrm{J/(kg\,K)}$).
5. Odgovor: svinec ima na mol $36$-krat, na kilogram $11$-krat večjo kapaciteto. Pri sobni temperaturi je na mol večja le za desetino.

### Primer 2: kateri model opiše diamant

Za diamant so izmerili $6{,}115\,\mathrm{J/(mol\,K)}$ pri $298{,}16\,\mathrm K$. Oba modela prilagodimo tej točki: $\theta_E = 1309\,\mathrm K$ in $\Theta = 1861\,\mathrm K$. Druga skupina je izmerila $5{,}308\,\mathrm{J/(mol\,K)}$ pri $277{,}68\,\mathrm K$. Kateri model jo napove bolje? Debyev integral da tam $5{,}251\,\mathrm{J/(mol\,K)}$.

**Podatki:** $\theta_E = 1309\,\mathrm K$, $T = 277{,}68\,\mathrm K$, meritev $5{,}308$, Debye $5{,}251$
**Iščemo:** Einsteinova napoved in odstopanji

:::formula
$C_V = 3R\,\dfrac{x^2\,\mathrm e^x}{(\mathrm e^x - 1)^2}$, $\quad x = \dfrac{\theta_E}{T}$
:::

**Rešitev:**

1. Preverimo prilagoditev: $x = \dfrac{1309}{298{,}16} \approx 4{,}390$ da $C_V \approx 6{,}11$, kot mora.
2. Pri $277{,}68\,\mathrm K$ je $x \approx 4{,}714$ in
   $$C_V = 24{,}943 \cdot \frac{4{,}714^2 \cdot \mathrm e^{4{,}714}}{(\mathrm e^{4{,}714} - 1)^2} \approx 5{,}06$$
3. Odstopanji od meritve sta $\dfrac{5{,}308 - 5{,}06}{5{,}308} \approx 4{,}7\,\%$ in $\dfrac{5{,}308 - 5{,}251}{5{,}308} \approx 1{,}1\,\%$.
4. Odgovor: Debyev model je boljši že pri spremembi za $20\,\mathrm K$. Pri $100\,\mathrm K$ bi se napovedi, $0{,}302$ in $0{,}0088\,\mathrm{J/(mol\,K)}$, razlikovali $34$-krat.

### Primer 3 (izpitna raven): ohladi kriostat in prihrani helij

V kriostatu je $10{,}0\,\mathrm{kg}$ bakra pri $300\,\mathrm K$, ohladiti ga moramo na $4{,}22\,\mathrm K$. Izparilna toplota helija je $20{,}56\,\mathrm{kJ/kg}$, dušika pri $77{,}34\,\mathrm K$ pa $199{,}2\,\mathrm{kJ/kg}$. Koliko helija porabimo (a) brez predhlajenja in (b) s predhlajenjem z dušikom? Upoštevaj le izparevanje, hladnih hlapov ne izkoristimo. Elektrone zanemari.

**Podatki:** $\Theta = 347\,\mathrm K$, $M = 63{,}55\,\mathrm{g/mol}$, $\int_0^{4{,}487}\frac{x^3}{\mathrm e^x - 1}\,\mathrm dx \approx 4{,}418$
**Iščemo:** mase helija in dušika

:::formula
$U = 9RT\left(\dfrac{T}{\Theta}\right)^3\displaystyle\int_0^{\Theta/T}\dfrac{x^3}{\mathrm e^x - 1}\,\mathrm dx$
:::

**Rešitev:**

1. Pri $300\,\mathrm K$ je $\frac{\Theta}{T} \approx 1{,}157$. Razvijemo $\frac{x^3}{\mathrm e^x - 1} \approx x^2 - \frac{x^3}{2} + \frac{x^4}{12}$ in integriramo:
   $$U \approx 3RT\left(1 - \frac{3\Theta}{8T} + \frac{\Theta^2}{20T^2}\right)$$
   $$U_{300} = 7483 \cdot (1 - 0{,}4338 + 0{,}0669) \approx 4738$$
2. Pri $77{,}34\,\mathrm K$ je $\frac{\Theta}{T} \approx 4{,}487$, kar ni ne veliko ne majhno. Uporabimo dani integral:
   $$U_{77} = 9 \cdot 8{,}3145 \cdot 77{,}34 \cdot \frac{4{,}418}{4{,}487^3} \approx 283$$
   Energiji sta v $\mathrm{J/mol}$. Pri $4{,}22\,\mathrm K$ je manjša od $0{,}01\,\mathrm{J/mol}$.
3. Množina bakra je $\dfrac{10{,}0}{0{,}06355} \approx 157{,}4$ (v $\mathrm{mol}$).
4. (a) $Q = 157{,}4 \cdot 4{,}738 \approx 746$ (v $\mathrm{kJ}$), helija $\dfrac{746}{20{,}56} \approx 36{,}3$ (v $\mathrm{kg}$).
5. (b) Dušik prevzame $157{,}4 \cdot (4{,}738 - 0{,}283) \approx 701$ (v $\mathrm{kJ}$), izpari ga $\dfrac{701}{199{,}2} \approx 3{,}52$ (v $\mathrm{kg}$). Za helij ostane $157{,}4 \cdot 0{,}283 \approx 44{,}5$ (v $\mathrm{kJ}$), izpari ga $\dfrac{44{,}5}{20{,}56} \approx 2{,}17$ (v $\mathrm{kg}$).
6. Odgovor: s $3{,}5\,\mathrm{kg}$ dušika porabo helija zmanjšamo s $36$ na $2{,}2\,\mathrm{kg}$, skoraj $17$-krat. Pri $298\,\mathrm K$ je izmerjena $C_p$ bakra za $5\,\%$ večja od modelske, zato je prvi del računa malo prenizek.

Račun velja, če hladni hlapi uidejo neizkoriščeni. Kilogram helija se od vrelišča do $300\,\mathrm K$ segreje s približno $1540\,\mathrm{kJ}$, kar je $75$-krat več od izparilne toplote. Kriostat, v katerem hlapi na poti ven hladijo baker, zato porabi precej manj helija.

### Primer 4 – zdaj ti: elektroni ali mreža

Za neko kovino so izmerili $C = 3{,}525\,\mathrm{mJ/(mol\,K)}$ pri $2{,}00\,\mathrm K$ in $13{,}80\,\mathrm{mJ/(mol\,K)}$ pri $4{,}00\,\mathrm K$ (izmišljena meritev). Določi $\gamma$ in $\Theta$.

**Podatki:** dve meritvi, obe pri $T \ll \Theta$
**Iščemo:** $\gamma$, $\Theta$

:::formula
$\dfrac{C}{T} = \gamma + AT^2$, $\quad A = \dfrac{12\pi^4R}{5\,\Theta^3}$
:::

**Rešitev:**

1. Delimo s $T$: $\dfrac{3{,}525}{2{,}00} \approx 1{,}763$ in $\dfrac{13{,}80}{4{,}00} = 3{,}450$ (v $\mathrm{mJ/(mol\,K^2)}$).
2. Naklon premice: $A = \dfrac{3{,}450 - 1{,}763}{16 - 4} \approx 0{,}1406$ (v $\mathrm{mJ/(mol\,K^4)}$).
3. Naprej sam: odsek, $\Theta$ in temperatura, pri kateri sta prispevka enaka.

:::premisli
Za kovino velja $\frac{C}{T} = \gamma + AT^2$ z $A = 0{,}1406\,\mathrm{mJ/(mol\,K^4)}$, pri $2{,}00\,\mathrm K$ je $\frac{C}{T} = 1{,}763\,\mathrm{mJ/(mol\,K^2)}$. Kolikšna sta $\gamma$ in Debyeva temperatura? Pri kateri temperaturi sta prispevka elektronov in mreže enaka?
---
$\gamma = 1{,}763 - 4 \cdot 0{,}1406 \approx 1{,}20\,\mathrm{mJ/(mol\,K^2)}$. Iz $A$ sledi $\Theta = \left(\frac{1944}{0{,}1406 \cdot 10^{-3}}\right)^{1/3} \approx 240\,\mathrm K$. Prispevka sta enaka pri $\gamma T = AT^3$, torej $T = \sqrt{\frac{1{,}20}{0{,}1406}} \approx 2{,}9\,\mathrm K$.
:::

## Pogoste napake

- **Zakon $T^3$ pri previsoki temperaturi.** Za baker pri $150\,\mathrm K$ da $157\,\mathrm{J/(mol\,K)}$, šestkrat več od klasične meje. Najprej preveri $\frac{T}{\Theta}$.
- **»Fononov je $3N$.«** $3N$ je *nihanj*. Število fononov se s temperaturo spreminja, pri $T = 0$ jih ni.
- **»Optične veje ima vsak kristal.«** Pri enem atomu v primitivni celici jih ni, zato jih baker nima, silicij pa jih ima.
- **»Večja $\Theta$ pomeni večjo toplotno kapaciteto.«** Obratno: večji obrok energije pomeni, da nihanja zamrznejo že pri višji temperaturi.
- **»Debyeva frekvenca je največja frekvenca kristala.«** Je odrez modela, izbran tako, da se ujema število nihanj. Prave veje se končajo drugje.

## Povzetek

- **Klasično:** $3N$ nihanj po $k_BT$ da $C_V = 3R \approx 24{,}9\,\mathrm{J/(mol\,K)}$.
- **Veriga:** na robu cone je val stoječ;

$$\omega(k) = 2\sqrt{\frac{K}{m}}\,\left\lvert\sin\frac{ka}{2}\right\rvert$$

- **Veje:** $p$ atomov v celici da $3$ akustične in $3p - 3$ optičnih vej.
- **Fonon** je kvant nihanja z energijo $\hbar\omega$; število fononov se ne ohranja.
- **Debyev model:** $\omega = vk$ do $\omega_D$, skupaj $3N$ nihanj;

$$g(\omega) = \frac{9N\omega^2}{\omega_D^3}$$

$$\Theta = \frac{\hbar\omega_D}{k_B} = \frac{\hbar v}{k_B}\left(\frac{6\pi^2N}{V}\right)^{1/3}$$

- **Nizka temperatura**, $T \ll \Theta$:

$$C_V \approx \frac{12\pi^4}{5}\,Nk_B\left(\frac{T}{\Theta}\right)^3$$

- **Kovine:** dodamo $\gamma T$; premica $\frac{C}{T}$ proti $T^2$ loči oba prispevka.

## Za izpit

Znati moraš povedati:

- Dulong-Petitovo pravilo in zakaj odpove;
- Einsteinov model in kje se loči od meritev;
- izpeljavo disperzije verige, pomen prve Brillouinove cone in obeh vrst vej;
- definicijo fonona in zakaj je njegov kemijski potencial nič;
- predpostavke Debyevega modela, izpeljavo $g(\omega)$, $k_D$ in $\Theta$;
- obe limiti $C_V$ z dokazom.

### Naloga 1

Aluminij ima gostoto $2700\,\mathrm{kg/m^3}$, molsko maso $26{,}98\,\mathrm{g/mol}$ in $\Theta = 433\,\mathrm K$. (a) Izračunaj $k_D$, $\omega_D$ in povprečno hitrost $v$. (b) Hitrost vzdolžnega zvoka v velikem kosu aluminija je približno $6330\,\mathrm{m/s}$. Oceni hitrost prečnega. (c) Kolikšna je najkrajša valovna dolžina v modelu? (d) Izračunaj $C_V$ pri $20\,\mathrm K$.

**Rešitev:**

1. (a) $\dfrac{N}{V} = \dfrac{2700 \cdot 6{,}022 \cdot 10^{23}}{0{,}02698} \approx 6{,}03 \cdot 10^{28}$ (v $\mathrm{m^{-3}}$).
2. $k_D = (6\pi^2 \cdot 6{,}03 \cdot 10^{28})^{1/3} \approx 1{,}53 \cdot 10^{10}$ (v $\mathrm{m^{-1}}$).
3. $\omega_D = \dfrac{k_B\Theta}{\hbar} = \dfrac{1{,}381 \cdot 10^{-23} \cdot 433}{1{,}0546 \cdot 10^{-34}} \approx 5{,}67 \cdot 10^{13}$ (v $\mathrm{s^{-1}}$), zato je $v = \dfrac{\omega_D}{k_D} \approx 3{,}71 \cdot 10^3$ (v $\mathrm{m/s}$).
4. (b) Iz $\frac{3}{v^3} = \frac{1}{v_L^3} + \frac{2}{v_T^3}$ sledi $v_T = \left(\dfrac{2}{3/3710^3 - 1/6330^3}\right)^{1/3} \approx 3320$ (v $\mathrm{m/s}$). Povprečje je bliže počasnejšima, prečnima valovoma, ker imata pri isti frekvenci več stanj. Iz strižnega modula $2{,}5 \cdot 10^{10}\,\mathrm{Pa}$ dobimo $v_T = \sqrt{G/\varrho} \approx 3040\,\mathrm{m/s}$. Razlika ni računska napaka: $\Theta$ iz toplotne kapacitete in $\Theta$ iz elastičnih konstant se pri realni snovi nekoliko razlikujeta.
5. (c) $\lambda_{min} = \dfrac{2\pi}{k_D} \approx 4{,}1 \cdot 10^{-10}$ (v $\mathrm m$), reda velikosti razdalje med atomi.
6. (d) $\frac{T}{\Theta} \approx \frac{1}{22}$, zato velja zakon $T^3$: $C_V = 1944 \cdot \left(\dfrac{20}{433}\right)^3 \approx 0{,}19$ (v $\mathrm{J/(mol\,K)}$).
7. Odgovor: $v \approx 3{,}7\,\mathrm{km/s}$, $v_T \approx 3{,}3\,\mathrm{km/s}$, $\lambda_{min} \approx 0{,}41\,\mathrm{nm}$, $C_V$ je manj kot stotina klasične vrednosti.

### Naloga 2

V verigi se izmenjujeta atoma z masama $m_1 < m_2$, enake vzmeti imajo koeficient $K$, celica je dolga $a$. (a) Izpelji $\omega(k)$. (b) Določi frekvence pri $k = 0$ in na robu cone. (c) Izračunaj jih za $m_1 = 22{,}99\,\mathrm u$, $m_2 = 35{,}45\,\mathrm u$ in $K = 20\,\mathrm{N/m}$ (izmišljen koeficient), $1\,\mathrm u = 1{,}6605 \cdot 10^{-27}\,\mathrm{kg}$.

**Rešitev:**

1. (a) Za odmika $u_s$ in $w_s$ v celici $s$ velja $m_1\ddot u_s = K(w_s + w_{s-1} - 2u_s)$ in $m_2\ddot w_s = K(u_{s+1} + u_s - 2w_s)$.
2. Nastavka $u_s = u\,\mathrm e^{\mathrm i(ksa - \omega t)}$ in $w_s = w\,\mathrm e^{\mathrm i(ksa - \omega t)}$ dasta homogen sistem. Njegova determinanta mora biti nič:
   $$(2K - m_1\omega^2)(2K - m_2\omega^2) = 4K^2\cos^2\frac{ka}{2}$$
3. Z okrajšavo $q = \frac{1}{m_1} + \frac{1}{m_2}$ ima kvadratna enačba za $\omega^2$ rešitvi
   $$\omega_\pm^2 = K\left(q \pm \sqrt{q^2 - \frac{4\sin^2(ka/2)}{m_1m_2}}\right)$$
4. (b) Pri $k = 0$: $\omega_- = 0$ in $\omega_+^2 = 2K\left(\frac{1}{m_1} + \frac{1}{m_2}\right)$. Na robu je desna stran enačbe iz 2. koraka nič: $\omega_-^2 = \frac{2K}{m_2}$, $\omega_+^2 = \frac{2K}{m_1}$. Tam se giblje le ena vrsta atomov.
5. (c) Frekvence $\nu = \frac{\omega}{2\pi}$ so $6{,}61\,\mathrm{THz}$ pri $k = 0$ ter $4{,}15\,\mathrm{THz}$ in $5{,}15\,\mathrm{THz}$ na robu.
6. Odgovor: med $4{,}15$ in $5{,}15\,\mathrm{THz}$ nihanj ni. Pri enakih masah reža izgine: veriga ima tedaj v resnici celico z dolžino $\frac{a}{2}$.

### Naloga 3

a) Navedi predpostavke Debyevega modela. b) Izpelji, s katero potenco $T$ pri nizki temperaturi narašča toplotna kapaciteta dvorazsežnega kristala s ploščino $S$, v katerem imajo vse veje $\omega = vk$. c) Utemelji, ali drži: »Pri visoki temperaturi je toplotna kapaciteta stalna, zato je stalno tudi število fononov.«

**Rešitev:**

1. a) Harmonični kristal, linearna disperzija z eno povprečno hitrostjo za vse polarizacije, odrez pri $\omega_D$, ki da pravo število nihanj.
2. b) V ravnini pride na vrednost $\vec k$ ploščina $\frac{(2\pi)^2}{S}$. Do $k$ je v eni veji $\frac{S\pi k^2}{(2\pi)^2}$ nihanj, zato je $g(\omega) \propto \omega$.
3. $U \propto \int_0^{\omega_D}\frac{\omega \cdot \hbar\omega}{\mathrm e^{\hbar\omega/(k_BT)} - 1}\,\mathrm d\omega$. Z $x = \frac{\hbar\omega}{k_BT}$ gre predenj $T^3$. Pri $T \ll \Theta$ je zgornja meja praktično neskončna in integral je število.
4. Zato je $U \propto T^3$ in $C \propto T^2$. Splošno v $D$ razsežnostih $C \propto T^D$.
5. c) Ne drži. Pri $k_BT \gg \hbar\omega$ je $\bar n \approx \frac{k_BT}{\hbar\omega}$: število fononov raste sorazmerno s $T$. Kapaciteta je stalna, ker tudi energija raste sorazmerno s $T$ in je njen odvod stalen.

## Drugače: Na sliki

Vsako nihanje je točka v recipročnem prostoru, točke so posejane enakomerno:

:::risba skica
opis: Dva koncentrična kroga. Veliki ima polmer 1 in je Debyeva krogla z vsemi nihanji. Mali, poln, ima polmer 0,3 in vsebuje nihanja, ki so vzbujena pri temperaturi 0,3 Debyeve. Nihanja med krogoma so zamrznjena.
območje: -1,9; -1,35 .. 1,9; 1,35
enota: 80
krog: 0; 0 | 1 | modra ozadje
krog: 0; 0 | 0,3 | oranžna polno
puščica: 0; 0 -> 0,766; 0,643 | | desno | siva
napis: 1,05; 0,8 | k_D | desno
puščica: -1,12; 0,1 -> -0,3; 0 | | desno | siva
napis: -1,5; 0,12 | vzbujena | sredina
napis: 0; -0,62 | zamrznjena | sredina
napis: 0; 1,2 | vsa nihanja | sredina
podnapis: Prerez krogle pri T = 0,3 Θ
:::

Polmer male krogle je $\frac{T}{\Theta}$ polmera velike. V prostoru je v njej delež $0{,}3^3 = 0{,}027$ vseh nihanj. Če temperaturo prepolovimo, jih je v njej osemkrat manj. Od tod $T^3$ pri nizki temperaturi. Ko mala krogla zraste čez veliko, novih nihanj ni več: to je Dulong-Petitovo pravilo. Meja male krogle je v resnici zabrisana, saj prispevek nihanja z oddaljenostjo od središča pojema postopoma. Zato delež $0{,}027$ ni kar razmerje $\frac{C_V}{3Nk_B}$: to je pri $0{,}3\,\Theta$ že $0{,}61$. Zakon $T^3$ velja šele, ko je tudi ves zabrisani rob znotraj velike krogle.

Einsteinov model je na tej sliki ena tanka lupina: dokler je zabrisani rob male krogle ne doseže, se ne zgodi skoraj nič.

## Drugače: Bolj natančno

**Debyeva temperatura ni ena sama številka.** Za diamant pri sobni temperaturi najbolje ustreza $1861\,\mathrm K$, v tabelah za $T \to 0$ pa najdeš približno $2250\,\mathrm K$. S to vrednostjo bi model pri $298\,\mathrm K$ napovedal le $3{,}98$ namesto $6{,}11\,\mathrm{J/(mol\,K)}$. Prava gostota stanj ni parabola: disperzija se ukrivi in diamant ima tudi optične veje. Vrednosti $\Theta$ zato navajaj skupaj s temperaturo in načinom določitve.

**Ničelna energija.** V Debyevem modelu je

$$U_0 = \int_0^{\omega_D}\frac{\hbar\omega}{2}\,g(\omega)\,\mathrm d\omega = \frac{9}{8}Nk_B\Theta$$

Za diamant s $\Theta = 2250\,\mathrm K$ je to približno $21\,\mathrm{kJ/mol}$.

**Česa harmonični kristal ne zmore.** Lastna nihanja v njem ne vplivajo drugo na drugo. Ne bi se raztezal in popoln kristal fononom ne bi nudil nobenega upora. Raztezanje in končno toplotno prevodnost dajo šele anharmonični členi.

## Preveri se

? Katera trditev o Debyevem modelu drži?
- Pri nizki temperaturi pada toplotna kapaciteta eksponentno.
~ To napove Einsteinov model z eno samo frekvenco. V Debyevem ostanejo vzbujeni počasni valovi.
- Vsa nihanja imajo frekvenco $\omega_D$.
~ $\omega_D$ je zgornja meja, ne skupna frekvenca.
+ Pri visoki temperaturi se bliža vrednosti $3Nk_B$ ne glede na snov.
- Število fononov je enako $3N$.
~ $3N$ je število nihanj. Število fononov je odvisno od temperature.
> Pri $T \gg \Theta$ ima vsako nihanje klasično energijo $k_BT$.

? Izmišljen izolator ima pri $10{,}0\,\mathrm K$ molsko toplotno kapaciteto $0{,}240\,\mathrm{J/(mol\,K)}$. Oceni Debyevo temperaturo v kelvinih ($\frac{12\pi^4}{5}R = 1944\,\mathrm{J/(mol\,K)}$).
= 200,8 | 1,5
~ 47,0 | Namesto 1944 si uporabil 3R. To je klasična meja, ne koeficient zakona T³.
~ 900 | Namesto tretjega korena si vzel kvadratnega.
~ 81000 | Korena nisi izračunal: to je 10 · 1944/0,240.
> $\Theta = 10{,}0 \cdot \left(\frac{1944}{0{,}240}\right)^{1/3} \approx 201\,\mathrm K$. Razmerje $\frac{T}{\Theta} \approx \frac{1}{20}$ uporabo zakona v Debyevem modelu opravičuje.

? Študent računa toplotno kapaciteto bakra ($\Theta = 347\,\mathrm K$) pri $150\,\mathrm K$: »$C_V = 1944 \cdot \left(\frac{150}{347}\right)^3 \approx 157\,\mathrm{J/(mol\,K)}$.« Kje je napaka?
- Temperaturi bi moral vstaviti v stopinjah Celzija.
~ V razmerju temperatur morajo biti kelvini.
- Razmerje je obrnil, prav bi bilo $\frac{\Theta}{T}$.
~ Potem bi kapaciteta pri ohlajanju rasla.
+ Zakona $T^3$ pri tej temperaturi ne sme uporabiti.
- Koeficient 1944 velja le za diamant.
~ Koeficient je za mol atomov enak pri vseh snoveh, snov vstopa z $\Theta$.
> $\frac{T}{\Theta} \approx 0{,}43$ ni majhno. Izid presega $3R$, kar v Debyevem modelu ni mogoče. Celotni integral da približno $19\,\mathrm{J/(mol\,K)}$.

? Graf kaže toplotni kapaciteti dveh izmišljenih kristalov, ki ju opiše Debyev model. Atomi imajo enako maso in enake razdalje, za $K$ vzemi koeficient vzmeti med sosedoma. Kaj lahko sklepaš?
:::risba graf
opis: Toplotna kapaciteta v odvisnosti od temperature od 0 do 300 kelvinov. Krivulja A doseže 12,55 pri 25 kelvinih in 23,7 pri 100 kelvinih. Krivulja B doseže 12,55 šele pri 100 kelvinih in 22,9 pri 300 kelvinih. Obe se bližata 24,9.
x: 0 .. 310 | 50 | T (K)
y: 0 .. 28 | 5 | C (J/(mol K))
črta: 0; 0 -> 5; 0,24 -> 10; 1,89 -> 15; 5,31 -> 20; 9,20 -> 25; 12,55 -> 30; 15,16 -> 40; 18,60 -> 50; 20,59 -> 60; 21,80 -> 80; 23,10 -> 100; 23,74 -> 125; 24,16 -> 150; 24,40 -> 200; 24,63 -> 250; 24,74 -> 300; 24,81 | modra debelo
črta: 0; 0 -> 10; 0,03 -> 15; 0,10 -> 20; 0,24 -> 25; 0,47 -> 30; 0,82 -> 40; 1,89 -> 50; 3,45 -> 60; 5,31 -> 80; 9,20 -> 100; 12,55 -> 125; 15,70 -> 150; 17,92 -> 200; 20,59 -> 250; 22,02 -> 300; 22,86 | oranžna debelo
točka: 25; 12,55 | A | levo | modra
točka: 100; 12,55 | B | desno | oranžna
podnapis: Krivulji A in B
:::
- B ima približno $4$-krat trše vzmeti.
~ Štirikratna je Debyeva temperatura. Frekvenca je sorazmerna s korenom iz K.
+ B ima približno $16$-krat trše vzmeti.
- A ima trše vzmeti, ker ima povsod večjo kapaciteto.
~ Trše vzmeti pomenijo večji obrok energije in manjšo kapaciteto pri isti temperaturi.
- Vzmeti so enako trde, saj se krivulji bližata isti meji.
~ Meja 3R je za vse snovi enaka in o vzmeteh ne pove nič.
> Isto kapaciteto doseže B pri štirikratni temperaturi, zato je $\Theta_B = 4\Theta_A$. Iz $\omega \propto \sqrt{K/m}$ sledi $K_B = 16K_A$.

? Kristal izolatorja pri $0{,}40\,\mathrm K$ absorbira foton in se za hip segreje za majhen $\Delta T$. Detektor ohladiš na $0{,}10\,\mathrm K$. Kaj se zgodi z $\Delta T$ pri enakem fotonu, če ostane majhen?
- Ostane enak, ker je energija fotona enaka.
~ Enaka energija pri manjši toplotni kapaciteti da večje segretje.
- Je $4$-krat večji.
~ Tako bi bilo pri kapaciteti, sorazmerni s T, kot pri elektronih v kovini.
+ Je $64$-krat večji.
- Je $64$-krat manjši.
~ Kapaciteta je 64-krat manjša, segretje je obratno sorazmerno z njo.
> $\Delta T = \frac{E}{C}$ in $C \propto T^3$. Kapaciteta se zmanjša za faktor $4^3 = 64$. Z ohlajanjem občutljivost takega detektorja hitro raste.

:::simboli
C, C_V | toplotna kapaciteta pri stalni prostornini | C_V = \frac{\mathrm dU}{\mathrm dT} | J/K | v primerih na mol
C_p | toplotna kapaciteta pri stalnem tlaku | | J/(mol\,K) | to merimo
c_V | specifična toplota | c_V = \frac{C_V}{M} | J/(kg\,K)
U, U_{300}, U_{77} | energija nihanj brez ničelne | | J | v Primeru 3 na mol, indeks je temperatura
U_0 | ničelna energija | U_0 = \frac{9}{8}Nk_B\Theta | J
N | število atomov | | –
N_A | Avogadrova konstanta | | mol^{-1}
R | plinska konstanta | R = N_Ak_B | J/(mol\,K)
k_B | Boltzmannova konstanta | | J/K
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
T | temperatura | | K
x | razmerje obroka energije in $k_BT$ | x = \frac{\hbar\omega}{k_BT} | –
\theta_E | Einsteinova temperatura | \theta_E = \frac{\hbar\omega_E}{k_B} | K
\omega_E | frekvenca v Einsteinovem modelu | | s^{-1}
\Theta | Debyeva temperatura | \Theta = \frac{\hbar\omega_D}{k_B} | K
\omega, \omega_-, \omega_+ | krožna frekvenca nihanja; $-$ akustična, $+$ optična veja | | s^{-1}
\omega_D | Debyeva frekvenca | \omega_D = vk_D | s^{-1}
k | valovno število | k = \frac{2\pi}{\lambda} | m^{-1}
k_D | polmer Debyeve krogle | k_D = \left(\frac{6\pi^2N}{V}\right)^{1/3} | m^{-1}
g | gostota stanj (nihanj) | g(\omega) = \frac{9N\omega^2}{\omega_D^3} | s
v, v_L, v_T | hitrost zvoka: povprečna, vzdolžna, prečna | \frac{3}{v^3} = \frac{1}{v_L^3} + \frac{2}{v_T^3} | m/s
V | prostornina kristala | | m^3
K | koeficient vzmeti med sosedoma | | N/m
m, m_1, m_2 | masa atoma | | kg
a | dolžina celice verige | | m
u_s, u_{s+1}, u_{s-1} | odmik atoma | | m
\ddot u_s | pospešek atoma | | m/s^2
\bar n | povprečno število fononov v nihanju | \bar n = \frac{1}{\mathrm e^{\hbar\omega/(k_BT)} - 1} | –
q | vsota obratnih mas | q = \frac{1}{m_1} + \frac{1}{m_2} | kg^{-1}
\gamma | koeficient elektronskega prispevka | | J/(mol\,K^2)
A | koeficient zakona $T^3$ | A = \frac{12\pi^4R}{5\,\Theta^3} | J/(mol\,K^4)
M | molska masa | | kg/mol
\varrho | gostota | | kg/m^3
G | strižni modul | | Pa
p | število atomov v osnovni celici | | –
s | zaporedna številka atoma ali celice | | –
\nu | frekvenca | \nu = \frac{\omega}{2\pi} | Hz
\lambda, \lambda_{min} | valovna dolžina; najkrajša v modelu | \lambda_{min} = \frac{2\pi}{k_D} | m
d | znak za diferencial v odvodih in integralih | | –
e | osnova naravnih logaritmov | | –
i | imaginarna enota | | – | $\mathrm i^2 = -1$
:::

<<RACUN
vrednost: 3*8.31446 | 24.943
vrednost: 12*pi^4/5*8.31446 | 1943.77
vrednost: 12*pi^4/5/3 | 77.93
vrednost: 1944*(4.22/347)^3 | 0.0034966
vrednost: 1944*(4.22/105)^3 | 0.12620
vrednost: (347/105)^3 | 36.09
vrednost: 0.0034966/0.06355 | 0.05502
vrednost: 0.12620/0.2072 | 0.6091
vrednost: 24.943*(1309/298.16)^2*exp(1309/298.16)/(exp(1309/298.16)-1)^2 | 6.1109
vrednost: 24.943*(1309/277.68)^2*exp(1309/277.68)/(exp(1309/277.68)-1)^2 | 5.0614
vrednost: 24.943*13.09^2*exp(13.09)/(exp(13.09)-1)^2 | 0.008829
vrednost: 0.302/0.00883 | 34.20
vrednost: 7483*(1-3/8*347/300+(347/300)^2/20) | 4737.8
vrednost: 9*8.3145*77.34*4.418/4.487^3 | 283.0
vrednost: 157.4*4.738/20.56 | 36.27
vrednost: 157.4*(4.738-0.283)/199.2 | 3.520
vrednost: 157.4*0.283/20.56 | 2.167
vrednost: 24.47/23.33 | 1.0489
integral: x^2-x^3/2+x^4/12 | x | x^3/3-x^4/8+x^5/60
odvod: 3*pi^4/5*N*k*T^4/Q^3 | T | 12*pi^4/5*N*k*T^3/Q^3
odvod: 3*N*(w/W)^3 | w | 9*N*w^2/W^3
enako: 2*K*(1-cos(q)) | 4*K*sin(q/2)^2
vrednost: (3.450-1.763)/12 | 0.14058
vrednost: 1.763-4*0.1406 | 1.2006
vrednost: (1944/0.0001406)^(1/3) | 240.01
vrednost: sqrt(1.20/0.1406) | 2.9214
vrednost: 1944*(150/347)^3 | 157.03
vrednost: 2700*6.02214/0.0269815/10^5 | 6.02627
vrednost: (6*pi^2*60.26)^(1/3) | 15.281
vrednost: 1.380649*433/1.0545718/10 | 56.689
vrednost: 56.689/15.281*1000 | 3709.8
vrednost: (2/(3/3710^3-1/6330^3))^(1/3) | 3316.91
vrednost: sqrt((7.5+4/3*2.5)*10^10/2700) | 6334.3
vrednost: sqrt(2.5*10^10/2700) | 3042.9
vrednost: (1563.3-20.56)/20.56 | 75.04
vrednost: 2*pi/15.281 | 0.41118
vrednost: 1944*(20/433)^3 | 0.19157
vrednost: sqrt(2*20/(35.45*1.6605)*10^27)/(2*pi)/10^12 | 4.1488
vrednost: sqrt(2*20/(22.99*1.6605)*10^27)/(2*pi)/10^12 | 5.1518
vrednost: sqrt(2*20*(1/22.99+1/35.45)/1.6605*10^27)/(2*pi)/10^12 | 6.6147
vrednost: 9/8*8.31446*2250 | 21046
vrednost: 10*(1944/0.24)^(1/3) | 200.83
vrednost: 10*(24.943/0.24)^(1/3) | 47.02
vrednost: 10*sqrt(1944/0.24) | 900
integral: h*w/2*9*N*w^2/W^3 | w | 9*N*h*w^4/(8*W^3)
>>
