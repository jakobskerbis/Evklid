---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Satelit Landsat 8 meri temperaturo zemeljskega površja: polj, jezer in mestnih toplotnih otokov. Tipalo njegove toplotne kamere je iz galijevega arzenida (GaAs) in zaznava sevanje z valovno dolžino med $10{,}6$ in $12{,}5\,\mathrm{\mu m}$. Čuden izbor. Čisti kos GaAs vpija le svetlobo z valovno dolžino pod približno $0{,}87\,\mathrm{\mu m}$, za toplotno sevanje Zemlje pa je skoraj prozoren.

Inženirji snovi niso zamenjali. Zložili so jo v plasti, debele nekaj nanometrov, ločene z drugim polprevodnikom. Tanka plast ujame elektrone in začne vpijati tam, kjer debela ne. Barvo, ki jo zazna, določa **debelina** plasti. Klasična fizika za to nima razlage: kroglica v škatli ima lahko poljubno energijo, pa naj bo škatla kakršnakoli. Elektron v tanki plasti ima lahko le nekatere energije.

## Razlaga

### Prva slika: pike, ki narišejo val

Elektrone pošiljamo skozi dve tanki reži proti zaslonu, enega za drugim, tako redko, da je v napravi vedno največ eden.

| Število elektronov | Kaj vidimo na zaslonu |
|---|---|
| 1 | ena pika |
| 100 | na videz naključne pike |
| 100 000 | svetle in temne proge |

Vsak elektron zadene zaslon v eni točki kot delec. Proge pa so interferenčni vzorec, kakršnega poznamo pri valovih.

:::risba graf
opis: Gostota zadetkov elektronov vzdolž zaslona za dvema režama. Vodoravno je lega na zaslonu od −6 do 6 v poljubnih enotah, navpično gostota zadetkov od 0 do 1. Najvišji vrh je v sredini, na vsaki strani sta še dva nižja vrhova. Med vrhovi gostota pade na nič.
x: -6 .. 6 | 2 | lega na zaslonu
y: 0 .. 1,1 | 0,5 | gostota zadetkov
oznake: ne
f: cos(1,3*x)^2*exp(-x^2/12) | modra debelo | -6 .. 6
podnapis: Kam pade posamezen elektron, ne vemo; vemo, kako pogosto bo kje.
:::

:::premisli
Eno režo zapremo. Ali se lahko na mestu, kjer je bila prej temna proga, pojavi **več** zadetkov, čeprav imajo elektroni zdaj eno pot manj?
---
Da. Pri dveh režah sta se tam prispevka obeh poti izničila. Z eno režo izničenja ni več in elektroni padajo tudi tja. Verjetnosti poti se torej ne seštevata; sešteva se nekaj, kar ima lahko nasprotna predznaka.
:::

Tisto »nekaj« je val, ki pripada elektronu. Njegova valovna dolžina je odvisna od gibalne količine $p$ (**de Brogliejeva zveza**, $h$ je Planckova konstanta):

$$\lambda = \frac{h}{p}$$

### Druga slika: val, zaprt v plast

Val, ki je ujet med dve steni, mora biti na obeh stenah enak nič, kot struna na vpetih koncih. Zato gre v plast cel polval, dva polvala, trije … Vmesnih možnosti ni.

:::risba graf
opis: Prva tri stanja v jami. Vodoravno je lega od 0 do L. Vodoravne črte so pri energijah 1, 4 in 9 v enotah najnižje energije. Na črti 1 je val z enim polvalom, na črti 4 z dvema polvaloma in vozlom na sredini, na črti 9 s tremi polvali in dvema vozloma. Razmiki med črtami naraščajo.
x: 0 .. 1 | 0,5 | lega x
y: 0 .. 11 | 1 | E / E_1
oznake: ne
oznakax: 0,5 | L/2
oznakax: 1 | L
oznakay: 1 | 1
oznakay: 4 | 4
oznakay: 9 | 9
črta: 0; 1 -> 1; 1 | siva črtkano
črta: 0; 4 -> 1; 4 | siva črtkano
črta: 0; 9 -> 1; 9 | siva črtkano
f: 1 + 1,1*sin(pi*x) | modra debelo | 0 .. 1
f: 4 + 1,1*sin(2*pi*x) | oranžna debelo | 0 .. 1
f: 9 + 1,1*sin(3*pi*x) | zelena debelo | 0 .. 1
napis: 0,12; 2,3 | n = 1 | sredina
napis: 0,12; 5,7 | n = 2 | sredina
napis: 0,14; 10,6 | n = 3 | sredina
podnapis: Več polvalov pomeni krajši val, večjo gibalno količino in višjo energijo.
:::

Slika že pove skoraj vse: energije so **stopnice**, najnižja ni nič, in v ožji jami je val krajši, stopnice pa višje. Zdaj jo zapišimo s simboli.

### Valovna funkcija

**Definicija.** Stanje delca, ki se giblje vzdolž osi $x$, opiše kompleksna **valovna funkcija** $\Psi(x,t)$. Verjetnost, da ga ob meritvi lege v času $t$ najdemo med $a$ in $b$, je (Bornovo pravilo)

$$P(a \le x \le b) = \int_a^b |\Psi(x,t)|^2\,\mathrm{d}x$$

$|\Psi|^2$ je **gostota verjetnosti** z enoto $\mathrm{m^{-1}}$, ne verjetnost. Da pravilo deluje, mora biti $\Psi$

- **normirana**, saj delec nekje je: $\int_{-\infty}^{\infty}|\Psi|^2\,\mathrm{d}x = 1$;
- zvezna in enolična; odvod $\partial\Psi/\partial x$ je zvezen povsod, kjer potencial nima neskončnega skoka.

Funkciji $\Psi$ in $e^{i\alpha}\Psi$ z realnim $\alpha$ opisujeta isto stanje, ker dasta enake verjetnosti. Pri vsoti dveh funkcij pa je relativna faza pomembna; od tod proge na zaslonu.

**Povprečja.** Količini priredimo operator: legi množenje z $x$, gibalni količini $\hat p = -i\hbar\frac{\partial}{\partial x}$, kjer je $\hbar = h/(2\pi)$. Povprečje mnogih meritev na enako pripravljenih delcih (**pričakovana vrednost**) je

$$\langle Q\rangle = \int_{-\infty}^{\infty}\Psi^*\,\hat Q\,\Psi\,\mathrm{d}x$$

Zvezdica pomeni konjugirano kompleksno funkcijo, zato je $\Psi^*\Psi = |\Psi|^2$.

**Schrödingerjeva enačba.** Časovni razvoj v potencialu $V(x)$ določa

$$i\hbar\,\frac{\partial\Psi}{\partial t} = \hat H\Psi$$

$$\hat H = -\frac{\hbar^2}{2m}\frac{\partial^2}{\partial x^2} + V(x)$$

$\hat H$ je operator energije. Poskusimo z zmnožkom $\Psi = \psi(x)\,e^{-iEt/\hbar}$. Časovni del se pokrajša in ostane **stacionarna Schrödingerjeva enačba**

$$-\frac{\hbar^2}{2m}\,\psi''(x) + V(x)\,\psi(x) = E\,\psi(x)$$

V takem stanju je $|\Psi|^2 = |\psi|^2$ neodvisna od časa in meritev energije da vedno $E$. Zato mu pravimo **stacionarno stanje**.

### Delec v neskončni potencialni jami

Plast z zelo visokimi stenami opišemo s potencialom $V = 0$ za $0 < x < L$ in $V = \infty$ drugje.

**Izrek.** Stacionarna stanja delca z maso $m$ v tej jami so natanko

$$\psi_n(x) = \sqrt{\frac{2}{L}}\,\sin\frac{n\pi x}{L}, \qquad E_n = \frac{n^2h^2}{8mL^2}$$

za $n = 1, 2, 3, \dots$ (zunaj jame je $\psi_n = 0$).

**Dokaz.** Zunaj jame je $\psi = 0$, sicer bi bila energija neskončna. Zaradi zveznosti je $\psi(0) = \psi(L) = 0$.

1. Znotraj velja $\psi'' = -\frac{2mE}{\hbar^2}\psi$. Če je $E = 0$, je rešitev premica; če je $E < 0$, je kombinacija $e^{\kappa x}$ in $e^{-\kappa x}$, kjer je $\kappa = \sqrt{-2mE}/\hbar$. Nobena neničelna taka funkcija nima dveh ničel, zato je $E > 0$.
2. Označimo $k = \sqrt{2mE}/\hbar$. Splošna rešitev je $\psi = B\sin kx + C\cos kx$. Iz $\psi(0) = 0$ sledi $C = 0$.
3. Iz $\psi(L) = 0$ sledi $B\sin kL = 0$. Ker $B = 0$ pomeni, da delca ni, mora biti $kL = n\pi$. Vrednost $n = 0$ da $\psi = 0$, negativni $n$ pa le spremenijo predznak funkcije, torej isto stanje.
4. Energija je $E_n = \frac{\hbar^2k^2}{2m} = \frac{n^2\pi^2\hbar^2}{2mL^2} = \frac{n^2h^2}{8mL^2}$.
5. Normiranje: povprečje $\sin^2$ na celem številu polvalov je $\tfrac12$, zato $|B|^2\cdot\frac L2 = 1$ in $B = \sqrt{2/L}$. $\blacksquare$

Kaj preberemo iz rezultata:

- Najnižja energija $E_1 = \frac{h^2}{8mL^2}$ ni nič. Delec v jami **ne more mirovati**.
- Stanje $\psi_n$ ima $n - 1$ **vozlov** (ničel znotraj jame).
- Pri velikem $n$ so vrhovi $|\psi_n|^2$ tako gosti, da je verjetnost v vsakem opaznem delu jame sorazmerna z njegovo dolžino, kot v klasični sliki.

Pogoj $\psi(L) = 0$ preizkusi v skici. Pri $39\,\mathrm{meV}$ gre v plast debeline $12\,\mathrm{nm}$ natanko en polval. Napovej, pri kateri energiji bo val naslednjič končal na nič, nato povečuj energijo.

:::skica kvantna-jama/ujemi
opis: Interaktivna skica. V plasti GaAs debeline 12 nm ima elektron energijo 39,0 meV; val se začne na levi steni z nič in se na desni konča z nič, torej je stanje dovoljeno (n = 1). Učenec spreminja energijo in debelino. Pri večini energij val na desni steni ni nič in takega stanja ni; naslednji dovoljeni energiji sta 155,9 in 350,8 meV. Če plast stanjšamo na 8 nm, je najnižja energija 87,7 meV.
:::

**Ortogonalnost in superpozicija.** Za $n \ne j$ je

$$\int_0^L\psi_n\psi_j\,\mathrm{d}x = 0$$

saj zmnožek sinusov razpade na dva kosinusa:

$$\psi_n\psi_j = \frac1L\left[\cos\frac{(n-j)\pi x}{L} - \cos\frac{(n+j)\pi x}{L}\right]$$

Integral vsakega od njiju po jami je nič. Vsako stanje v jami lahko zapišemo kot vsoto $\psi = \sum_n c_n\psi_n$. Koeficient dobimo z integralom $c_n = \int_0^L\psi_n\psi\,\mathrm{d}x$. Meritev energije da eno od vrednosti $E_n$, in sicer z verjetnostjo $|c_n|^2$; takoj po meritvi je delec v stanju $\psi_n$.

### Načelo nedoločenosti

Vrnimo se k slikam. Dolg enakomeren val ima natančno valovno dolžino in s tem $p$, a lege ne moremo pokazati s prstom. Ozko »grbo« dobimo le, če seštejemo mnogo valov z različnimi $\lambda$. Lega in gibalna količina zato ne moreta biti obe ostri.

**Definicija.** Nedoločenost količine je standardni odklon rezultatov meritev na enako pripravljenih delcih: $\sigma_x = \sqrt{\langle x^2\rangle - \langle x\rangle^2}$ in enako $\sigma_p$.

**Izrek (Heisenberg).** Za vsako normirano stanje s končnima $\sigma_x$ in $\sigma_p$ velja

$$\sigma_x\,\sigma_p \ge \frac{\hbar}{2}$$

**Dokaz.** Izhodišče osi premaknemo tako, da je $\langle x\rangle = 0$, z množenjem s $e^{-i\langle p\rangle x/\hbar}$ pa dosežemo $\langle p\rangle = 0$; odklona se ne spremenita. Potem je $\sigma_x^2 = \int x^2|\psi|^2\,\mathrm{d}x$, z integracijo po delih pa $\sigma_p^2 = \hbar^2\int|\psi'|^2\,\mathrm{d}x$ (na robovih $\psi$ izgine). Za vsak realen $\alpha$ je

$$0 \le \int|\alpha x\psi + \psi'|^2\,\mathrm{d}x = \alpha^2\sigma_x^2 + \alpha\int x\,(|\psi|^2)'\,\mathrm{d}x + \frac{\sigma_p^2}{\hbar^2}$$

Srednji integral je po delih $-\int|\psi|^2\,\mathrm{d}x = -1$. Kvadratna funkcija $\alpha^2\sigma_x^2 - \alpha + \sigma_p^2/\hbar^2$ ni nikjer negativna, zato njena diskriminanta ni pozitivna: $1 - 4\sigma_x^2\sigma_p^2/\hbar^2 \le 0$. $\blacksquare$

Enačaj velja le za Gaussovo obliko, $\psi' = -\alpha x\psi$. V dokazu nismo omenili nobene merilne naprave: nedoločenost je lastnost **stanja**, ne posledica nerodne meritve.

:::premisli
Delec v jami je v stanju $\psi_1$. Plast stisnemo na polovično debelino. Kaj napoveš za $\sigma_x$, $\sigma_p$ in njun produkt?
---
Oblika funkcije ostane ista, le dvakrat ožja je: $\sigma_x$ se razpolovi, $\sigma_p$ podvoji. Produkt ostane enak, $0{,}568\,\hbar$, kar je nad mejo $0{,}5\,\hbar$. Energija, ki je sorazmerna s $\sigma_p^2$, se početveri.
:::

## Rešeni primeri

### Primer 1: elektron in delec saj

Izračunaj de Brogliejevo valovno dolžino (a) elektrona s kinetično energijo $100\,\mathrm{eV}$, (b) delca saj z maso $1{,}0\cdot 10^{-18}\,\mathrm{kg}$, ki v zraku lebdi s hitrostjo $1{,}0\,\mathrm{mm/s}$.

**Podatki:** $E_\mathrm{k} = 100\,\mathrm{eV} = 1{,}602\cdot 10^{-17}\,\mathrm{J}$, $m_\mathrm{e} = 9{,}109\cdot 10^{-31}\,\mathrm{kg}$, $m_\mathrm{s} = 1{,}0\cdot 10^{-18}\,\mathrm{kg}$, $v = 1{,}0\cdot 10^{-3}\,\mathrm{m/s}$, $h = 6{,}626\cdot 10^{-34}\,\mathrm{J\,s}$
**Iščemo:** $\lambda$ v obeh primerih

:::formula
$\lambda = \dfrac{h}{p}$, $\quad p = \sqrt{2mE_\mathrm{k}}$ oziroma $p = mv$
:::

**Rešitev:**

1. Elektron je počasen v primerjavi s svetlobo, zato velja klasična zveza med $p$ in $E_\mathrm{k}$:

$$p = \sqrt{2\cdot 9{,}109\cdot 10^{-31}\cdot 1{,}602\cdot 10^{-17}} = 5{,}40\cdot 10^{-24}\,\mathrm{kg\,m/s}$$

2. Valovna dolžina elektrona:

$$\lambda = \frac{6{,}626\cdot 10^{-34}}{5{,}40\cdot 10^{-24}} = 1{,}23\cdot 10^{-10}\,\mathrm{m}$$

3. Delec saj ima $p = mv = 1{,}0\cdot 10^{-21}\,\mathrm{kg\,m/s}$:

$$\lambda = \frac{6{,}626\cdot 10^{-34}}{1{,}0\cdot 10^{-21}} = 6{,}6\cdot 10^{-13}\,\mathrm{m}$$

4. Odgovor: elektron ima $\lambda = 0{,}123\,\mathrm{nm}$, primerljivo z razmiki med atomi, zato se na kristalu uklanja. Pri sajah je $\lambda$ več kot stotisočkrat manjša od delca (premer okrog $100\,\mathrm{nm}$) in valovnih pojavov v zraku ne opazimo.

### Primer 2: plast za toplotno kamero

Elektron v plasti GaAs se odziva, kot da bi imel maso $m = 0{,}067\,m_\mathrm{e}$ (**efektivna masa**). Plast debeline $12{,}0\,\mathrm{nm}$ obravnavaj kot neskončno jamo. Katero valovno dolžino vpije elektron pri prehodu z $n = 1$ na $n = 2$? Ali je v atmosferskem oknu med $8$ in $14\,\mathrm{\mu m}$, kjer ozračje toplotno sevanje dobro prepušča?

**Podatki:** $m = 0{,}067\,m_\mathrm{e} = 6{,}10\cdot 10^{-32}\,\mathrm{kg}$, $L = 1{,}20\cdot 10^{-8}\,\mathrm{m}$, $h = 6{,}626\cdot 10^{-34}\,\mathrm{J\,s}$, $c = 2{,}998\cdot 10^{8}\,\mathrm{m/s}$
**Iščemo:** $\lambda$ prehoda

:::formula
$\Delta E = E_2 - E_1 = \dfrac{3h^2}{8mL^2}$, $\quad \lambda = \dfrac{hc}{\Delta E}$
:::

**Rešitev:**

1. Najnižja energija:

$$E_1 = \frac{(6{,}626\cdot 10^{-34})^2}{8\cdot 6{,}10\cdot 10^{-32}\cdot(1{,}20\cdot 10^{-8})^2} = 6{,}25\cdot 10^{-21}\,\mathrm{J}$$

2. To je $39{,}0\,\mathrm{meV}$. Ker je $E_2 = 4E_1$, je $\Delta E = 3E_1 = 1{,}87\cdot 10^{-20}\,\mathrm{J}$, torej $117\,\mathrm{meV}$.
3. Foton mora imeti prav to energijo:

$$\lambda = \frac{6{,}626\cdot 10^{-34}\cdot 2{,}998\cdot 10^{8}}{1{,}87\cdot 10^{-20}} = 1{,}06\cdot 10^{-5}\,\mathrm{m}$$

4. Odgovor: $\lambda \approx 10{,}6\,\mathrm{\mu m}$, sredi atmosferskega okna. Stene pravih plasti niso neskončno visoke, zato so prave energije nižje in načrtovalci izberejo tanjše plasti.

### Primer 3: stanje, ki ni stacionarno (izpitna raven)

Delec v jami $0 < x < L$ opiše $\psi(x) = N\,x(L - x)$. (a) Normiraj funkcijo. (b) Izračunaj $\langle E\rangle$ in ga primerjaj z $E_1$. (c) S kolikšno verjetnostjo meritev energije da $E_1$? (d) Preveri načelo nedoločenosti.

**Podatki:** $\psi(x) = N\,x(L-x)$ v jami, $\psi = 0$ zunaj, $V = 0$ v jami, masa $m$
**Iščemo:** $N$, $\langle E\rangle/E_1$, $|c_1|^2$, $\sigma_x\sigma_p$

:::formula
$\langle E\rangle = \dfrac{\hbar^2}{2m}\displaystyle\int_0^L|\psi'|^2\,\mathrm{d}x$, $\quad c_1 = \displaystyle\int_0^L\psi_1\psi\,\mathrm{d}x$
:::

**Rešitev:**

1. (a) Integral kvadrata brez $N$ je

$$\int_0^L x^2(L-x)^2\,\mathrm{d}x = L^5\left(\tfrac13 - \tfrac12 + \tfrac15\right) = \frac{L^5}{30}$$

zato je $N^2 = 30/L^5$.
2. (b) $\psi' = N(L - 2x)$ in $\int_0^L(L-2x)^2\,\mathrm{d}x = \frac{L^3}{3}$. Sledi

$$\langle E\rangle = \frac{\hbar^2}{2m}\cdot\frac{30}{L^5}\cdot\frac{L^3}{3} = \frac{5\hbar^2}{mL^2}$$

3. Ker je $E_1 = \frac{\pi^2\hbar^2}{2mL^2}$, je $\langle E\rangle/E_1 = 10/\pi^2 = 1{,}013$. Povprečje mora biti večje od najnižje mogoče vrednosti, kar drži.
4. (c) Dvakratna integracija po delih da $\int_0^L x(L-x)\sin\frac{\pi x}{L}\,\mathrm{d}x = \frac{4L^3}{\pi^3}$. Zato

$$c_1 = \sqrt{\frac2L}\cdot\sqrt{\frac{30}{L^5}}\cdot\frac{4L^3}{\pi^3} = \frac{4\sqrt{60}}{\pi^3}$$

$$|c_1|^2 = \frac{960}{\pi^6} = 0{,}9986$$

5. (d) Zaradi simetrije je $\langle x\rangle = L/2$. Funkcija je realna, zato je $\langle p\rangle = 0$ in $\sigma_p = \sqrt{2m\langle E\rangle} = \sqrt{10}\,\hbar/L$.
6. Še povprečje kvadrata lege in nedoločenost lege:

$$\langle x^2\rangle = \frac{30}{L^5}\int_0^L x^4(L-x)^2\,\mathrm{d}x = \frac{2L^2}{7}$$

$$\sigma_x^2 = \frac{2L^2}{7} - \frac{L^2}{4} = \frac{L^2}{28}$$

7. Produkt je večji od $0{,}5\,\hbar$, kot zahteva izrek:

$$\sigma_x\sigma_p = \sqrt{10/28}\,\hbar = 0{,}598\,\hbar$$

8. Odgovor: $N^2 = 30/L^5$, $\langle E\rangle = 1{,}013\,E_1$, verjetnost za $E_1$ je $99{,}86\,\%$, produkt nedoločenosti je nad mejo. Parabola je skoraj osnovno stanje, a ne povsem.

### Primer 4: zdaj ti

Kolikšna je verjetnost, da delec v osnovnem stanju najdemo v srednji tretjini jame?

**Podatki:** $\psi_1 = \sqrt{2/L}\,\sin(\pi x/L)$, območje od $L/3$ do $2L/3$
**Iščemo:** $P$

:::formula
$$P = \frac2L\int_{L/3}^{2L/3}\sin^2\frac{\pi x}{L}\,\mathrm{d}x$$

$\sin^2 u = \tfrac12(1 - \cos 2u)$
:::

**Rešitev:**

1. Najprej oceni: klasično bi bila verjetnost $\frac13$. Osnovno stanje ima vrh na sredini, zato pričakuješ več.
2. Integral je $P = \left[\frac xL - \frac{1}{2\pi}\sin\frac{2\pi x}{L}\right]_{L/3}^{2L/3}$. Vstavi meji.

:::premisli
Kolikšna je verjetnost?
---
Sinusa pri $\frac{4\pi}{3}$ in $\frac{2\pi}{3}$ sta $-\frac{\sqrt3}{2}$ in $\frac{\sqrt3}{2}$, zato je

$$P = \frac13 + \frac{\sqrt3}{2\pi} = 0{,}609$$

V srednji tretjini ga najdemo v $61\,\%$ meritev.
:::

## Pogoste napake

- **»$|\psi|^2$ je verjetnost.«** To je gostota z enoto $\mathrm{m^{-1}}$ in je lahko večja od $1\,\mathrm{nm^{-1}}$. Verjetnost je šele ploščina pod krivuljo.
- **»Elektron se razleze kot oblak naboja.«** Ob meritvi ga vedno najdemo celega na enem mestu. Razlezena je verjetnost zadetka.
- **»Nedoločenost izvira iz slabih naprav.«** V dokazu naprave ni. Tudi z idealno napravo rezultati na enako pripravljenih delcih nihajo.
- **Stanje $n = 0$.** Da $\psi = 0$ povsod, kar pomeni, da delca ni. Štetje se začne z $n = 1$, energija $E_1$ ni nič.
- **Povprečje kot rezultat ene meritve.** Pri superpoziciji $\psi_1$ in $\psi_2$ meritev energije nikoli ne da $\langle E\rangle$, ampak $E_1$ ali $E_2$.

## Povzetek

- **Valovna funkcija** $\Psi$ opiše stanje; $|\Psi|^2$ je gostota verjetnosti, zato je $\Psi$ normirana:

$$\int_{-\infty}^{\infty}|\Psi|^2\,\mathrm{d}x = 1$$

- **De Broglie:** $\lambda = h/p$.
- **Stacionarno stanje** ima ostro energijo in gostoto, neodvisno od časa.
- **Neskončna jama** širine $L$, $n = 1, 2, 3, \dots$:

$$E_n = \frac{n^2h^2}{8mL^2}$$

$$\psi_n = \sqrt{\frac2L}\,\sin\frac{n\pi x}{L}$$

- **Ničelna energija:** $E_1 > 0$, delec ne more mirovati.
- **Superpozicija:** meritev da $E_n$ z verjetnostjo $|c_n|^2$.
- **Načelo nedoločenosti** velja za vsako stanje, ne glede na napravo:

$$\sigma_x\,\sigma_p \ge \frac{\hbar}{2}$$

## Za izpit

Znati moraš povedati:

- Bornovo pravilo in zahteve za valovno funkcijo;
- časovno in stacionarno Schrödingerjevo enačbo ter kaj je stacionarno stanje;
- izpeljavo $\psi_n$ in $E_n$ za neskončno jamo, vključno z izločitvijo $E \le 0$ in $n = 0$;
- ortogonalnost stanj in pomen koeficientov $c_n$;
- načelo nedoločenosti z definicijo $\sigma$, pogoji in dokazom.

### Naloga 1

Elektron v jami širine $L = 12{,}0\,\mathrm{nm}$ z efektivno maso $0{,}067\,m_\mathrm{e}$ ($E_1 = 39{,}0\,\mathrm{meV}$) je ob $t = 0$ v stanju $\Psi = \frac{1}{\sqrt2}(\psi_1 + \psi_2)$. (a) Kaj pokaže meritev energije in kolikšno je povprečje? (b) Izpelji $|\Psi(x,t)|^2$ in periodo nihanja. (c) Izračunaj verjetnost $P_\mathrm{L}(t)$, da je elektron v levi polovici, in njeni skrajni vrednosti.

**Rešitev:**

1. (a) Meritev da $39{,}0\,\mathrm{meV}$ ali $4\cdot 39{,}0 = 156\,\mathrm{meV}$, vsako z verjetnostjo $\frac12$. Povprečje je $\langle E\rangle = \frac52E_1 = 97{,}5\,\mathrm{meV}$.
2. (b) Vsak člen dobi svojo časovno fazo:

$$\Psi = \tfrac{1}{\sqrt2}\left(\psi_1e^{-iE_1t/\hbar} + \psi_2e^{-iE_2t/\hbar}\right)$$

3. Zmnožimo s konjugirano funkcijo; mešana člena se združita v kosinus. Z $\omega = (E_2 - E_1)/\hbar$ je

$$|\Psi|^2 = \tfrac12\psi_1^2 + \tfrac12\psi_2^2 + \psi_1\psi_2\cos\omega t$$

4. Razlika energij je $3E_1 = 117\,\mathrm{meV}$ ali $1{,}87\cdot 10^{-20}\,\mathrm{J}$. Perioda je

$$t_0 = \frac{h}{E_2 - E_1} = \frac{6{,}626\cdot 10^{-34}}{1{,}87\cdot 10^{-20}} = 3{,}54\cdot 10^{-14}\,\mathrm{s}$$

5. (c) Prva člena sta simetrična glede na sredino, vsak prispeva $\frac14$. Mešani člen integriramo z $u = \pi x/L$. Zmnožek sinusov razstavimo:

$$2\sin u\sin 2u = \cos u - \cos 3u$$

$$\int_0^{L/2}\psi_1\psi_2\,\mathrm{d}x = \frac1\pi\left[\sin u - \tfrac13\sin 3u\right]_0^{\pi/2} = \frac{4}{3\pi}$$

6. $P_\mathrm{L}(t) = \frac12 + \frac{4}{3\pi}\cos\omega t$, zato je med $0{,}076$ in $0{,}924$.
7. Odgovor: elektron niha med levo in desno polovico s periodo $35\,\mathrm{fs}$. V čistem $\psi_1$ ali $\psi_2$ tega nihanja ne bi bilo.

### Naloga 2

Natančno zapiši nalogo za delec v neskončni jami med $x = 0$ in $x = L$. Izpelji dovoljene energije in normirane funkcije ter dokaži, da sta stanji z različnima $n$ ortogonalni. Kako bi se energije spremenile, če jamo premakneš na območje med $-L/2$ in $L/2$?

**Rešitev:**

1. Naloga: $-\frac{\hbar^2}{2m}\psi'' = E\psi$ na $(0, L)$, $\psi = 0$ zunaj, $\psi$ zvezna, torej $\psi(0) = \psi(L) = 0$.
2. $E \le 0$ da premico ali vsoto realnih eksponentnih funkcij; z dvema ničlama je le $\psi = 0$. Zato je $E > 0$ in $\psi = B\sin kx + C\cos kx$, $k = \sqrt{2mE}/\hbar$.
3. $\psi(0) = 0$ da $C = 0$, $\psi(L) = 0$ da $k = n\pi/L$, $n = 1, 2, \dots$, in $E_n = \frac{n^2h^2}{8mL^2}$.
4. Normiranje da $B = \sqrt{2/L}$:

$$|B|^2\int_0^L\sin^2\frac{n\pi x}{L}\,\mathrm{d}x = |B|^2\,\frac L2 = 1$$

5. Ortogonalnost: za $n \ne j$ je $\int_0^L\psi_n\psi_j\,\mathrm{d}x$ enak

$$\frac1L\left[\frac{\sin\frac{(n-j)\pi x}{L}}{(n-j)\pi/L} - \frac{\sin\frac{(n+j)\pi x}{L}}{(n+j)\pi/L}\right]_0^L = 0$$

ker je sinus celega mnogokratnika $\pi$ nič.

6. Premik: potencial ima isto obliko, zato so energije iste. V funkcijah $x$ nadomestimo z $x + L/2$; za lihe $n$ dobimo kosinuse, za sode sinuse (do predznaka).

### Naloga 3

(a) Dokaži, da za vsako stanje delca v jami širine $L$ velja $\sigma_x \le L/2$, in iz načela nedoločenosti izpelji spodnjo mejo za $\langle E\rangle$. (b) Primerjaj jo z $E_1$ za elektron pri $L = 1{,}00\,\mathrm{nm}$. (c) Utemelji, ali drži: »Ker je v $\psi_1$ povprečna gibalna količina nič, elektron miruje.«

**Rešitev:**

1. (a) Povprečni kvadrat odmika je najmanjši, če odmik merimo od povprečja. Zato je $\sigma_x^2 \le \langle(x - L/2)^2\rangle$. V jami je $|x - L/2| \le L/2$, torej $\sigma_x \le L/2$.
2. Iz načela nedoločenosti sledi $\sigma_p \ge \frac{\hbar}{2\sigma_x} \ge \frac{\hbar}{L}$.
3. V jami je $V = 0$, zato $\langle E\rangle = \frac{\langle p^2\rangle}{2m} \ge \frac{\sigma_p^2}{2m} \ge \frac{\hbar^2}{2mL^2}$.
4. (b) Meja je

$$\frac{(1{,}055\cdot 10^{-34})^2}{2\cdot 9{,}109\cdot 10^{-31}\cdot 10^{-18}} = 6{,}1\cdot 10^{-21}\,\mathrm{J}$$

to je $0{,}038\,\mathrm{eV}$. Točna vrednost $E_1 = 0{,}376\,\mathrm{eV}$ je $\pi^2$-krat večja, kar meji ne nasprotuje.
5. (c) Ne drži. $\langle p\rangle = 0$ pove, da sta smeri enako verjetni. Mirovanje bi zahtevalo $\sigma_p = 0$, dejansko pa je $\sigma_p = \sqrt{2mE_1} = \pi\hbar/L$.
6. Odgovor: že omejitev v prostoru zahteva $\langle E\rangle \ge \hbar^2/(2mL^2) > 0$.

## Drugače: Z analogijo

Kitarska struna je vpeta na obeh koncih. Zaigra lahko osnovni ton in višje harmonične tone, vmesnih ne. Razlog je enak kot v jami: med pritrdišči mora biti celo število polvalov.

| Struna | Elektron v jami |
|---|---|
| vpeta konca | neskončni steni |
| število polvalov | kvantno število $n$ |
| krajša struna, višji ton | ožja jama, višja energija |
| akord | superpozicija stanj |

Analogija ima tri meje. Frekvence strune rastejo z $n$, energije v jami z $n^2$. Odmik strune vidimo, $\psi$ neposredno ne moremo izmeriti. Struna tudi lahko obmiruje, elektron v jami pa ne.

## Drugače: Uporaba v stroki

- **Opazovanje Zemlje:** toplotna kamera na satelitu Landsat 8 uporablja detektorje s kvantnimi jamami iz GaAs. Občutljivi so v območju, kjer seva površje; iz meritev ocenjujejo tudi izhlapevanje s polj.
- **Elektronika in fotonika:** v laserskih diodah debelina kvantnih jam določa valovno dolžino izsevane svetlobe.
- **Kemija barvil:** elektrone vzdolž verige izmeničnih dvojnih in enojnih vezi v grobem opiše model jame. Daljša veriga pomeni manjše razlike energij, zato vpija svetlobo z večjo valovno dolžino.
- **Nanomateriali:** kvantne pike iz iste snovi svetijo različno glede na velikost; manjše svetijo bolj modro.
- **Mikroskopija:** elektroni z energijo več deset kiloelektronvoltov imajo valovno dolžino nekaj pikometrov, zato elektronski mikroskop loči bistveno manjše podrobnosti kot svetlobni.

## Drugače: Bolj natančno

**Končna jama.** Če so stene visoke $V_0 < \infty$, valovna funkcija na steni ni nič. V steno sega in tam upada kot $e^{-\kappa x}$, kjer je $\kappa = \sqrt{2m(V_0 - E)}/\hbar$. Zdaj sta na robu zvezna $\psi$ in $\psi'$. Val ima več prostora, zato so energije nižje kot v neskončni jami, vezanih stanj pa je končno mnogo; v eni razsežnosti je vedno vsaj eno.

**Zakaj je $\psi'$ na neskončni steni nezvezen.** Enačbo integriramo čez rob: skok odvoda je sorazmeren z integralom $V\psi$, ta pa je pri neskončnem $V$ lahko različen od nič.

## Preveri se

? Detektor meri lego elektrona v ozki plasti. V neki točki je $|\psi|^2 = 0{,}20\,\mathrm{nm^{-1}}$. Kaj to pomeni?
- Verjetnost, da je elektron natanko v tej točki, je $20\,\%$.
~ Verjetnost za eno samo točko je nič. Podatek ima enoto $\mathrm{nm^{-1}}$, torej je gostota.
+ V odseku širine $0{,}01\,\mathrm{nm}$ okrog te točke ga najdemo z verjetnostjo približno $0{,}002$.
- V tej točki je petina naboja elektrona.
~ Ob meritvi vedno najdemo cel elektron. Razporejena je verjetnost, ne deli elektrona.
- Elektron prebije v tej točki petino časa, preostali čas potuje.
~ Valovna funkcija ne opisuje poti od točke do točke, ampak verjetnosti izidov meritve.
> Verjetnost je gostota krat širina ozkega odseka: $0{,}20\cdot 0{,}01 = 0{,}002$.

? Razvrsti delce v neskončnih jamah od najnižje do najvišje energije $E_1$ ($m_\mathrm{p} = 1836\,m_\mathrm{e}$).
1. proton v jami širine $1\,\mathrm{nm}$
2. elektron z efektivno maso $0{,}067\,m_\mathrm{e}$ v jami širine $10\,\mathrm{nm}$
3. prost elektron v jami širine $2\,\mathrm{nm}$
4. prost elektron v jami širine $1\,\mathrm{nm}$
> $E_1$ je obratno sorazmerna z $mL^2$. V enotah $m_\mathrm{e}\,\mathrm{nm^2}$ je $mL^2$ zapored $1836$; $6{,}7$; $4$ in $1$.

? Kaj se zgodi z valovno dolžino svetlobe za prehod z $n = 1$ na $n = 2$, če debelino plasti razpolovimo (model neskončne jame)?
- Podvoji se, ker se energijski nivoji zgostijo.
~ V ožji jami se nivoji razmaknejo, ne zgostijo.
- Razpolovi se, ker se razpolovi valovna dolžina elektrona.
~ Valovna dolžina elektrona in svetlobe nista ista stvar. Svetlobo določa razlika energij, ta pa je sorazmerna z $1/L^2$.
+ Zmanjša se na četrtino.
- Ostane enaka, ker je snov ista.
~ Snov določa maso, širina plasti pa energije. Prav zato detektor uglasimo z debelino.
> $\Delta E = 3h^2/(8mL^2)$ se početveri, zato je $\lambda = hc/\Delta E$ štirikrat manjša.

? Na grafu je gostota verjetnosti stanja v jami. Kolikšna je verjetnost, da delec najdemo med $0$ in $L/3$? Rezultat zapiši na dve decimalki.
:::risba graf
opis: Gostota verjetnosti v jami od 0 do L. Trije enaki vrhovi z višino 2 deljeno z L so pri L/6, L/2 in 5L/6. Gostota je nič pri 0, L/3, 2L/3 in L.
x: 0 .. 1 | 0,5 | lega x
y: 0 .. 2,2 | 1 | gostota · L
oznake: ne
oznakax: 0,333 | L/3
oznakax: 0,667 | 2L/3
oznakax: 1 | L
oznakay: 1 | 1
oznakay: 2 | 2
f: 2*sin(3*pi*x)^2 | modra debelo | 0 .. 1
:::
= 0,33 | 0,01
~ 0,67 | Višino vrha si pomnožil s širino. Ploščina pod vrhom je le polovica tega pravokotnika.
~ 0,20 | To je delež za srednjo tretjino pri $n = 2$. Preštej vrhove: stanje na grafu ima $n = 3$.
~ 0,11 | Računal si z $1/n^2$. Verjetnost je ploščina pod krivuljo.
> Pod grafom so trije enaki vrhovi, ploščina vseh skupaj je $1$. Med $0$ in $L/3$ je natanko eden, zato je verjetnost $\frac13$.

? Prost elektron je omejen tako, da je $\sigma_x = 5{,}0\,\mathrm{nm}$. Kolikšna je najmanjša mogoča nedoločenost njegove hitrosti v $\mathrm{km/s}$? ($\hbar = 1{,}055\cdot 10^{-34}\,\mathrm{J\,s}$, $m_\mathrm{e} = 9{,}11\cdot 10^{-31}\,\mathrm{kg}$)
= 11,6 km/s | 0,1
~ 23,2 | Pozabil si na polovico: spodnja meja je $\hbar/2$.
~ 72,7 | Namesto $\hbar$ si vstavil $h$.
> $\sigma_p \ge \dfrac{1{,}055\cdot 10^{-34}}{2\cdot 5{,}0\cdot 10^{-9}} = 1{,}06\cdot 10^{-26}\,\mathrm{kg\,m/s}$. Delimo z maso in dobimo $1{,}16\cdot 10^{4}\,\mathrm{m/s}$.

:::simboli
\Psi | valovna funkcija, odvisna od lege in časa | | m^{-1/2} | kompleksna
\psi | krajevni del valovne funkcije | | m^{-1/2}
\psi', \psi'' | prvi in drugi odvod funkcije $\psi$ po legi | | | enoti $\mathrm{m^{-3/2}}$ in $\mathrm{m^{-5/2}}$
\psi_n | stacionarno stanje jame s kvantnim številom $n$ | \psi_n = \sqrt{\frac2L}\,\sin\frac{n\pi x}{L} | m^{-1/2}
\psi_1, \psi_2, \psi_j | stanja jame s kvantnimi števili $1$, $2$ in $j$ | | m^{-1/2}
P | verjetnost, da delec najdemo na izbranem območju | P = \int_a^b\Psi^*\Psi\,\mathrm{d}x | –
P_\mathrm{L} | verjetnost, da je elektron v levi polovici jame | | –
a, b | meji območja | | m
x | lega delca | | m
t | čas | | s
t_0 | perioda nihanja gostote | t_0 = \frac{h}{E_2 - E_1} | s
\lambda | valovna dolžina (delca ali svetlobe) | \lambda = \frac hp | m
p | gibalna količina | | kg\,m/s
\hat p | operator gibalne količine | \hat p = -i\hbar\frac{\partial}{\partial x} | kg\,m/s
h | Planckova konstanta | | J\,s | $6{,}626\cdot 10^{-34}$
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
Q, \hat Q | količina in njen operator | |
\hat H | operator energije | \hat H = -\frac{\hbar^2}{2m}\frac{\partial^2}{\partial x^2} + V | J
V | potencialna energija | | J
V_0 | višina sten končne jame | | J
E | energija | | J
E_n, E_1, E_2 | dovoljene energije v jami | E_n = \frac{n^2h^2}{8mL^2} | J
E_\mathrm{k} | kinetična energija | | J
\Delta E | razlika energij pri prehodu | \Delta E = E_2 - E_1 | J
m | masa (tudi efektivna masa) delca | | kg
m_\mathrm{e}, m_\mathrm{p}, m_\mathrm{s} | masa elektrona, protona in delca saj | | kg
L | širina jame | | m
n, j | kvantni števili | | – | $1, 2, 3, \dots$
c | hitrost svetlobe | | m/s
c_n, c_1 | koeficient stanja v superpoziciji | c_n = \int_0^L\psi_n\psi\,\mathrm{d}x | – | kvadrat absolutne vrednosti je verjetnost
N | normirna konstanta | | m^{-5/2}
\sigma | nedoločenost (standardni odklon rezultatov meritev) | | | enota je enaka kot pri količini
\sigma_x | nedoločenost lege | \sigma_x = \sqrt{\langle x^2\rangle - \langle x\rangle^2} | m
\sigma_p | nedoločenost gibalne količine | | kg\,m/s
\alpha | poljubno realno število | | | v $e^{i\alpha}$ faza brez enote, v dokazu načela nedoločenosti z enoto $\mathrm{m^{-2}}$
v | hitrost | | m/s
e | osnova naravnega logaritma | | – | približno $2{,}718$
k | valovno število v jami | k = \frac{\sqrt{2mE}}{\hbar} | m^{-1}
\kappa | hitrost upadanja funkcije v steni | \kappa = \frac{\sqrt{2m(V_0 - E)}}{\hbar} | m^{-1} | v dokazu za jamo je $V_0 = 0$
C | konstanta pred kosinusom v splošni rešitvi | | m^{-1/2} | iz $\psi(0) = 0$ sledi $C = 0$
\pi | razmerje med obsegom in premerom kroga | | – | približno $3{,}142$
B | konstanta v rešitvi, določi jo normiranje | B = \sqrt{\frac2L} | m^{-1/2}
u | pomožna spremenljivka | u = \frac{\pi x}{L} | –
\omega | krožna frekvenca nihanja gostote | \omega = \frac{E_2 - E_1}{\hbar} | s^{-1}
i | imaginarna enota | i^2 = -1 | –
:::

<<RACUN
vrednost: 1240/1.42/1000 | 0.873
vrednost: sqrt(2*9.109e-31*1.602e-17) | 5.40*10^-24
vrednost: 6.626e-34/5.40e-24 | 1.23*10^-10
vrednost: (6.626e-34)^2/(8*6.103e-32*(1.2e-8)^2) | 6.24*10^-21
vrednost: 1000*(6.626e-34)^2/(8*6.103e-32*(1.2e-8)^2)/1.602e-19 | 39.0
vrednost: 6.626e-34*2.998e8/(3*6.244e-21) | 1.06*10^-5
integral: x^2*(L-x)^2 | x | 0 | L | L^5/30
integral: (L-2*x)^2 | x | 0 | L | L^3/3
integral: x^4*(L-x)^2 | x | 0 | L | L^7/105
integral: x*(1-x)*sin(pi*x) | x | 0 | 1 | 4/pi^3
vrednost: 960/pi^6 | 0.9986
vrednost: 10/pi^2 | 1.013
vrednost: sqrt(10/28) | 0.598
enako: 2/7-1/4 | 1/28
integral: 2*sin(pi*x)^2 | x | 0 | 1 | 1
integral: 2*sin(pi*x)*sin(2*pi*x) | x | 0 | 1 | 0
integral: 2*sin(pi*x)^2 | x | 1/3 | 2/3 | 1/3+sqrt(3)/(2*pi)
vrednost: 1/3+sqrt(3)/(2*pi) | 0.609
integral: 2*sin(pi*x)*sin(2*pi*x) | x | 0 | 1/2 | 4/(3*pi)
vrednost: 1/2+4/(3*pi) | 0.924
vrednost: 1/2-4/(3*pi) | 0.076
vrednost: 6.626e-34/(3*6.244e-21) | 3.54*10^-14
vrednost: pi*sqrt(1/12-1/(2*pi^2)) | 0.568
vrednost: (1.055e-34)^2/(2*9.109e-31*1e-18)/1.602e-19 | 0.038
vrednost: (6.626e-34)^2/(8*9.109e-31*1e-18)/1.602e-19 | 0.376
integral: 2*sin(3*pi*x)^2 | x | 0 | 1/3 | 1/3
vrednost: 1.055e-34/(2*5e-9)/9.11e-31/1000 | 11.6
>>
