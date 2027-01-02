---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V pilotnem obratu hladijo jeklen reaktor. Zmes v njem ima $80\,^\circ\mathrm{C}$, voda v hladilnem plašču v povprečju $20\,^\circ\mathrm{C}$. Stena je iz nerjavnega jekla, debela $5{,}0\,\mathrm{mm}$, njena ploščina je $1{,}2\,\mathrm{m^2}$. Tehnolog uporabi enačbo za ravno steno in napove hladilno moč $\Phi = 16 \cdot 1{,}2 \cdot 60/0{,}0050\,\mathrm{W} = 230\,400\,\mathrm{W}$, torej $230\,\mathrm{kW}$.

Meritev pove nekaj drugega. Skozi plašč teče $0{,}30\,\mathrm{kg/s}$ vode, ki se segreje za $15{,}0\,\mathrm{K}$. Voda torej odnaša le $0{,}30 \cdot 4180 \cdot 15{,}0\,\mathrm{W} = 18\,810\,\mathrm{W}$. Napoved je bila dvanajstkrat prevelika. Če bi po njej načrtovali hlajenje burne reakcije, bi zmes ušla izpod nadzora.

Jeklo je v redu, računanje tudi. Napačna je ena sama tiha predpostavka. Kdor jo zna popraviti, zna oceniti tudi, kako hitro se suši les, ali bo pločevina peči koga opekla in zakaj ventilator reši elektroniko.

## Razlaga

### Mamljiva predpostavka in popravek

Tehnolog je privzel, da ima površina stene enako temperaturo kot tekočina ob njej. Zveni samoumevno: tekočina se stene vendar dotika. Preverimo s termočleni, prilepljenimi na obe strani jekla:

| Mesto | $T$ v $^\circ\mathrm{C}$ | Padec v K |
|---|---|---|
| zmes, daleč od stene | $80{,}0$ | |
| notranja površina | $53{,}9$ | $26{,}1$ |
| zunanja površina | $49{,}0$ | $4{,}9$ |
| voda, daleč od stene | $20{,}0$ | $29{,}0$ |

Na jeklu pade manj kot $5\,\mathrm{K}$ od $60\,\mathrm{K}$. Preostalih $55\,\mathrm{K}$ pade v tekočinah, in sicer v tankih plasteh tik ob steni.

Zakaj prav tam? Tik ob površini tekočina miruje, ker se je zaradi viskoznosti oprijema. V tej plasti ni mešanja, ki bi toploto odnašalo, zato gre toplota skoznjo s prevodom. Tekočine pa prevajajo slabo: voda ima $\lambda \approx 0{,}6\,\mathrm{W/(m\,K)}$, zrak celo $0{,}026\,\mathrm{W/(m\,K)}$. Milimeter vode ovira toploto toliko kot skoraj trije centimetri nerjavnega jekla.

:::risba graf
opis: Temperatura v odvisnosti od lege x v milimetrih. Levo od stene je zmes pri 80 °C; v zadnjih nekaj milimetrih pred steno temperatura zdrsne na 53,9 °C. V jeklu med x = 0 in x = 5 mm pade premo na 49,0 °C. Desno od stene v nekaj milimetrih zdrsne na 20 °C, kolikor ima voda. Črtkani tangenti ob steni dosežeta temperaturo tekočine približno 1 mm od površine.
x: -6 .. 12 | 2 | x [mm]
y: 0 .. 100 | 20 | T [°C]
pravokotnik: 0; 0 .. 5; 100 | siva
f: 80 - 26,1*exp(x) | oranžna debelo | -6 .. 0
črta: 0; 53,9 -> 5; 49 | modra debelo
f: 20 + 29*exp(-(x-5)/1,11) | modra debelo | 5 .. 12
črta: 0; 53,9 -> -1; 80 | siva črtkano
črta: 5; 49 -> 6,11; 20 | siva črtkano
točka: 0; 53,9 | 53,9 | levo
točka: 5; 49 | 49,0 | desno
napis: -3,7; 88 | zmes 80 °C
napis: 2,5; 88 | jeklo
napis: 9; 38 | voda 20 °C
podnapis: Temperatura od zmesi skozi steno do hladilne vode
:::

**Definicija.** **Konvekcija** je prenos toplote v tekočini ali plinu, pri katerem se prevod združi z gibanjem snovi. Pri **prisilni** konvekciji tok poganja črpalka, ventilator ali veter. Pri **naravni** ga poganja vzgon, ker je segreta tekočina redkejša.

**Definicija.** **Temperaturna mejna plast** je območje ob površini, v katerem se temperatura spremeni od temperature površine $T_\mathrm{s}$ skoraj do temperature $T_\infty$ daleč od nje. Znak $\infty$ tu pomeni »zunaj mejne plasti«. V cevi, kjer »daleč« ne obstaja, namesto $T_\infty$ vzamemo povprečno temperaturo toka na danem prerezu.

### Toplotna prestopnost

Prehod toplote med površino in tekočino imenujemo **prestop toplote**. Opišemo ga z enačbo, ki ji pravimo Newtonov zakon ohlajanja:

$$\Phi = \alpha A\,(T_\mathrm{s} - T_\infty)$$

**Definicija.** **Toplotna prestopnost** $\alpha$ je razmerje med gostoto toplotnega toka na površini in razliko med temperaturama površine in tekočine, $\alpha = q/(T_\mathrm{s} - T_\infty)$. Enota je $\mathrm{W/(m^2\,K)}$. V angleški literaturi ima oznako $h$.

Pri reaktorju je $q = 18\,810/1{,}2\,\mathrm{W/m^2} = 15\,675\,\mathrm{W/m^2}$. Na strani zmesi je $\alpha = 15\,675/26{,}1 \approx 601\,\mathrm{W/(m^2\,K)}$, na strani vode $\alpha = 15\,675/29{,}0 \approx 541\,\mathrm{W/(m^2\,K)}$.

Enačba je videti kot zakon narave, a je v resnici definicija količine $\alpha$. Vsa fizika toka je skrita v njej. Prevodnost $\lambda$ poiščeš v tabeli snovi, $\alpha$ pa ne: odvisna je od hitrosti, oblike in velikosti telesa ter od lastnosti tekočine.

**Izpeljava zveze z mejno plastjo.** Naj bo $y$ razdalja od stene.

1. Pri $y = 0$ tekočina miruje, zato je tam prenos čisti prevod in velja Fourierov zakon: $q = -\lambda\,(\mathrm{d}T/\mathrm{d}y)_{y=0}$, kjer je $\lambda$ prevodnost **tekočine**.
2. Isti tok zapišemo s prestopnostjo: $q = \alpha(T_\mathrm{s} - T_\infty)$.
3. Izenačimo in dobimo

$$\alpha = \frac{-\lambda\,(\mathrm{d}T/\mathrm{d}y)_{y=0}}{T_\mathrm{s} - T_\infty}.$$

Če strmino ob steni zapišemo kot $(T_\mathrm{s} - T_\infty)/\delta$, sledi $\alpha = \lambda/\delta$. Dolžina $\delta$ je debelina **nadomestnega filma**: mirujoče plasti, ki bi dala enak upor. Na risbi jo kažeta črtkani tangenti. Za vodo v plašču je $\delta = 0{,}60/541\,\mathrm{m} \approx 1{,}1\,\mathrm{mm}$. Kar tok pospeši ali zmeša, film stanjša in $\alpha$ poveča.

Tipične vrednosti $\alpha$ v $\mathrm{W/(m^2\,K)}$:

| Primer | $\alpha$ |
|---|---|
| zrak, naravna konvekcija | $2$ do $25$ |
| zrak, prisilna | $10$ do $250$ |
| voda, prisilna | $500$ do $10\,000$ |
| vrenje, kondenzacija pare | $2500$ do $100\,000$ |

:::premisli
V savni pri $90\,^\circ\mathrm{C}$ zdržiš deset minut, v vodi pri $90\,^\circ\mathrm{C}$ pa se opečeš v trenutku. Temperatura je enaka. Kaj je drugače in zakaj v savni zapeče, če pihneš na svojo kožo?
---
Prestopnost. Zrak ima majhno $\lambda$, zato je pri naravni konvekciji $\alpha$ le nekaj $\mathrm{W/(m^2\,K)}$; voda jo ima stokrat večjo, zato je večja tudi gostota toka v kožo. S pihanjem stanjšaš mejno plast zraka, $\alpha$ se poveča in koža dobi več toplote, čeprav se temperatura zraka ni zvišala.
:::

### Upor prestopa in toplotna prehodnost

Iz $\Phi = \alpha A\Delta T$ takoj sledi toplotni upor prestopa $R_\alpha = 1/(\alpha A)$. Zdaj lahko popravimo tehnologov račun: verigi uporov dodamo oba prestopa.

**Izrek (toplotna prehodnost).** Naj v stacionarnem stanju brez virov toplota prehaja iz tekočine 1 skozi ravno steno debeline $d$ in prevodnosti $\lambda_\mathrm{s}$ v tekočino 2. Potem je $\Phi = UA\,(T_{1} - T_{2})$, kjer za **toplotno prehodnost** $U$ velja

$$\frac{1}{U} = \frac{1}{\alpha_1} + \frac{d}{\lambda_\mathrm{s}} + \frac{1}{\alpha_2}.$$

**Dokaz.** Skozi oba filma in steno teče isti $q$, sicer bi se toplota kje kopičila. Padci so $q/\alpha_1$, $qd/\lambda_\mathrm{s}$ in $q/\alpha_2$. Njihova vsota je $T_1 - T_2 = q\,(1/\alpha_1 + d/\lambda_\mathrm{s} + 1/\alpha_2)$, po definiciji pa je $q = U(T_1 - T_2)$. ∎

Pri cevi sta notranja in zunanja ploščina različni, zato seštevamo prave upore: $1/(\alpha_1A_1)$, upor valjaste stene in $1/(\alpha_2A_2)$. Prehodnost $U$ nato vedno navedemo skupaj s ploščino, na katero se nanaša.

Prehodnost je manjša od **najmanjše** prestopnosti, saj so vsi členi vsote pozitivni. Največji upor torej določa izid. Spodnji graf to pokaže za tanko kovinsko steno, ki njen upor zanemarimo.

:::risba graf
opis: Prehodnost U v odvisnosti od prestopnosti α₁, ko je druga prestopnost α₂ = {a} W/(m² K) stalna. Krivulja najprej strmo raste, nato se približuje vodoravni črtkani črti pri U = α₂ in je nikoli ne doseže. V aplikaciji se α₂ spreminja z drsnikom.
x: 0 .. 2000 | 500 | α_1
y: 0 .. 1000 | 200 | U
drsnik: a | 100 .. 900 | 100 | 400 | prestopnost α₂ v W/(m² K)
f: x*a/(x+a) | modra debelo
črta: 0; a -> 2000; a | siva črtkano
točka: a; a/2 | U = {a/2} | pod desno
podnapis: Prehodnost U pri α₂ = {a} W/(m² K); obe osi sta v W/(m² K)
:::

:::premisli
Na eni strani tanke stene kondenzira para ($\alpha_1 = 10\,000$), na drugi teče zrak ($\alpha_2 = 40$, oboje v $\mathrm{W/(m^2\,K)}$). Imaš denar za en ukrep: podvojiš $\alpha_1$ ali podvojiš $\alpha_2$. Napovej učinek obeh.
---
Zdaj je $U \approx 39{,}8$. Dvojna $\alpha_1$ da $U \approx 39{,}9$, torej skoraj nič. Dvojna $\alpha_2$ da $U \approx 79{,}4$, skoraj dvakrat več. Izboljšati se splača le stran z večjim uporom; zato ima avtomobilski hladilnik rebra na strani zraka, ne na strani vode.
:::

Isto preskusi na reaktorju iz uvoda. Privzemimo, da je $\alpha$ sorazmerna z $v^{0{,}8}$, kot pri turbulentnem toku v cevi (zakaj, izveš pri korelacijah). Upora obeh filmov sta tam podobna, zato štirikrat hitrejše mešalo dvigne $U$ z $261$ na $369\,\mathrm{W/(m^2\,K)}$, ne na štirikratno vrednost. Nato vodo v plašču zamenjaj z zrakom, ki naj ima prestopnost $40\,\mathrm{W/(m^2\,K)}$: isti ukrep zdaj spremeni $U$ le s $37{,}1$ na $38{,}7\,\mathrm{W/(m^2\,K)}$, štirikrat hitrejši zrak pa bi jo sam dvignil na $97{,}8\,\mathrm{W/(m^2\,K)}$. Opazuj, na kateri strani pade večina temperature.

:::skica prestop-toplote/hitrosti
opis: Interaktivna skica. Temperatura od zmesi pri 80 °C skozi 5 mm jekla do vode pri 20 °C; površini stene imata 53,9 °C in 49,0 °C, prehodnost je 261 W/(m² K). Učenec spreminja hitrost zmesi in hladila ter vodo zamenja z zrakom. Hitrejši tok stanjša svoj film, prehodnost pa se opazno poveča le, če pospeši stran z velikim uporom.
:::

### Zakaj brezdimenzijska števila

Prestopnost pri toku skozi dolgo gladko cev je odvisna od šestih količin: hitrosti $v$, premera $L$, gostote $\rho$, viskoznosti $\eta$ (pogosta je tudi oznaka $\mu$), prevodnosti $\lambda$ in specifične toplote $c_p$. Če bi vsako preskusili pri desetih vrednostih, bi potrebovali milijon meritev. Rešitev ponudi dimenzijska analiza.

**Izrek (Buckinghamov izrek Π).** Če je zveza med $n$ količinami neodvisna od izbire enot in v njih nastopa $k$ neodvisnih osnovnih dimenzij, jo lahko zapišemo kot zvezo med $n - k$ neodvisnimi brezdimenzijskimi števili.

**Uporaba.** Količin je $n = 7$ (šest naštetih in $\alpha$), dimenzije so $k = 4$: masa, dolžina, čas, temperatura. Ostanejo tri števila:

$$\mathrm{Nu} = \frac{\alpha L}{\lambda} \qquad \mathrm{Re} = \frac{\rho vL}{\eta} \qquad \mathrm{Pr} = \frac{\eta c_p}{\lambda}$$

Neodvisna so, ker $\alpha$ nastopa le v prvem, $v$ le v drugem in $c_p$ le v tretjem. Zato je $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$. Pri desetih vrednostih vsakega števila se milijon meritev skrči na sto, rezultat pa velja za vodo, mleko in zrak ter za cev vsakega premera.

| Število | Kaj primerja |
|---|---|
| Nusseltovo $\mathrm{Nu}$ | velikost telesa z debelino filma, $L/\delta$ |
| Reynoldsovo $\mathrm{Re}$ | vztrajnost toka z viskoznostjo |
| Prandtlovo $\mathrm{Pr}$ | prenos gibalne količine s prenosom toplote |
| Grashofovo $\mathrm{Gr}$ | vzgon z viskoznostjo |

$\mathrm{Pr}$ je lastnost snovi: zrak ima približno $0{,}7$, voda pri sobni temperaturi okoli $7$, olja sto in več. Pri naravni konvekciji hitrosti ne poznamo vnaprej, zato $\mathrm{Re}$ nadomesti

$$\mathrm{Gr} = \frac{g\beta\,\Delta T\,L^3}{\nu^2},$$

kjer je $\nu = \eta/\rho$ kinematična viskoznost, $\beta$ temperaturni koeficient prostorninskega raztezanja (za idealni plin $\beta = 1/T$, $T$ v kelvinih), $\Delta T$ pa razlika med površino in okolico. Zmnožek $\mathrm{Ra} = \mathrm{Gr}\,\mathrm{Pr}$ je **Rayleighovo število**.

### Korelacije in njihovi pogoji

**Korelacija** je enačba, prilagojena meritvam. Zunaj območja, za katero je bila določena, ne velja. Za to lekcijo zadoščajo štiri vrste toka:

- **Turbulentni tok v cevi** (Dittus–Boelter): $\mathrm{Nu} = 0{,}023\,\mathrm{Re}^{0{,}8}\,\mathrm{Pr}^{n}$, kjer je $n = 0{,}4$ pri segrevanju in $n = 0{,}3$ pri ohlajanju tekočine. Pogoji: gladka cev, $\mathrm{Re} > 10^4$, $0{,}6 < \mathrm{Pr} < 160$, cev daljša od desetih premerov, zmerne temperaturne razlike.
- **Laminarni tok v cevi** ($\mathrm{Re} < 2300$; meja je dogovorna, nekateri viri navajajo $2100$), razvit tok: $\mathrm{Nu} = 3{,}66$ pri stalni temperaturi stene in $4{,}36$ pri stalni gostoti toplotnega toka. Tok je toplotno razvit šele po približno $0{,}05\,\mathrm{Re}\,\mathrm{Pr}$ premerih cevi; pri oljih z velikim $\mathrm{Pr}$ je to lahko več sto metrov. V krajši cevi je $\mathrm{Nu}$ večji.
- **Laminarni tok vzdolž plošče** ($\mathrm{Re} < 5 \cdot 10^5$, $\mathrm{Pr} > 0{,}6$), stalna temperatura površine, povprečje po vsej dolžini: $\mathrm{Nu} = 0{,}664\,\mathrm{Re}^{1/2}\,\mathrm{Pr}^{1/3}$.
- **Naravna konvekcija ob navpični steni** z višino $L$: $\mathrm{Nu} = 0{,}59\,\mathrm{Ra}^{1/4}$ za $10^4 < \mathrm{Ra} < 10^9$ in $\mathrm{Nu} = 0{,}10\,\mathrm{Ra}^{1/3}$ za $10^9 < \mathrm{Ra} < 10^{13}$.

Dolžina $L$ v številih se imenuje **značilna dolžina**. Pri cevi je to notranji premer, pri plošči dolžina v smeri toka, pri navpični steni višina. Snovne lastnosti odčitamo pri povprečni temperaturi tekočine v cevi, pri plošči in naravni konvekciji pa pri **temperaturi filma** $(T_\mathrm{s} + T_\infty)/2$. Korelacije navadno napovejo $\alpha$ na $10$ do $25\,\%$ natančno, zato več kot dve ali tri veljavne števke nimajo pomena.

### Postopek

(1) Ugotovi vrsto toka: prisilni ali naravni, v cevi ali ob površini. (2) Izberi značilno dolžino in temperaturo za snovne lastnosti. (3) Izračunaj $\mathrm{Re}$ (ali $\mathrm{Ra}$) in $\mathrm{Pr}$. (4) Izberi korelacijo in preveri njene pogoje. (5) Iz $\mathrm{Nu}$ izračunaj $\alpha = \mathrm{Nu}\,\lambda/L$. (6) Prestope vključi v verigo uporov.

## Rešeni primeri

### Primer 1 (lažji): hladilno telo pogonske elektronike

Frekvenčni pretvornik, ki krmili motor obdelovalnega stroja, oddaja $45\,\mathrm{W}$ toplote na hladilno telo (kovinski kos z rebri) s skupno površino $0{,}12\,\mathrm{m^2}$. Zrak v omarici ima $25\,^\circ\mathrm{C}$. Med delovanjem ventilatorja izmerimo na površini $55\,^\circ\mathrm{C}$. Kolikšna je prestopnost? Kolikšna bo temperatura površine po okvari ventilatorja, ko prestopnost pade na $5{,}0\,\mathrm{W/(m^2\,K)}$? Sevanje zanemari.

**Podatki:** $\Phi = 45\,\mathrm{W}$, $A = 0{,}12\,\mathrm{m^2}$, $T_\infty = 25\,^\circ\mathrm{C}$, $T_\mathrm{s} = 55\,^\circ\mathrm{C}$, po okvari $\alpha_2 = 5{,}0\,\mathrm{W/(m^2\,K)}$
**Iščemo:** prestopnost $\alpha_1$ in temperaturo površine po okvari

:::formula
$\Phi = \alpha A\,(T_\mathrm{s} - T_\infty)$
:::

**Rešitev:**

1. V stacionarnem stanju gre vsa električna izguba v zrak. Razlika je $55 - 25 = 30\,\mathrm{K}$.
2. $\alpha_1 = 45/(0{,}12 \cdot 30)\,\mathrm{W/(m^2\,K)} = 12{,}5\,\mathrm{W/(m^2\,K)}$.
3. Po okvari mora skozi isto površino isti tok, zato naraste razlika: $T_\mathrm{s} - T_\infty = 45/(5{,}0 \cdot 0{,}12)\,\mathrm{K} = 75\,\mathrm{K}$.
4. Odgovor: prestopnost z ventilatorjem je $12{,}5\,\mathrm{W/(m^2\,K)}$; brez njega se površina segreje na $25\,^\circ\mathrm{C} + 75\,\mathrm{K} = 100\,^\circ\mathrm{C}$. To je preveč za elektroniko in nevarno za roko vzdrževalca.

### Primer 2: mleko v cevi toplotne obdelave

Mleko s povprečno temperaturo $40\,^\circ\mathrm{C}$ segrevamo v cevi z notranjim premerom $25\,\mathrm{mm}$; teče s hitrostjo $1{,}2\,\mathrm{m/s}$. Pri tej temperaturi ima gostoto $1025\,\mathrm{kg/m^3}$, viskoznost $1{,}0 \cdot 10^{-3}\,\mathrm{Pa\,s}$, prevodnost $0{,}57\,\mathrm{W/(m\,K)}$ in specifično toploto $3900\,\mathrm{J/(kg\,K)}$. Izračunaj prestopnost in debelino nadomestnega filma.

**Podatki:** $L = 0{,}025\,\mathrm{m}$, $v = 1{,}2\,\mathrm{m/s}$, $\rho = 1025\,\mathrm{kg/m^3}$, $\eta = 1{,}0 \cdot 10^{-3}\,\mathrm{Pa\,s}$, $\lambda = 0{,}57\,\mathrm{W/(m\,K)}$, $c_p = 3900\,\mathrm{J/(kg\,K)}$, segrevanje
**Iščemo:** $\alpha$ in $\delta$

:::formula
$\mathrm{Re} = \dfrac{\rho vL}{\eta}$, $\mathrm{Pr} = \dfrac{\eta c_p}{\lambda}$, $\mathrm{Nu} = 0{,}023\,\mathrm{Re}^{0{,}8}\,\mathrm{Pr}^{0{,}4}$, $\alpha = \dfrac{\mathrm{Nu}\,\lambda}{L}$
:::

**Rešitev:**

1. $\mathrm{Re} = 1025 \cdot 1{,}2 \cdot 0{,}025/0{,}0010 = 30\,750$. Tok je turbulenten in nad $10^4$.
2. $\mathrm{Pr} = 0{,}0010 \cdot 3900/0{,}57 \approx 6{,}84$, kar je znotraj območja korelacije.
3. Mleko segrevamo, zato je $n = 0{,}4$: $\mathrm{Nu} = 0{,}023 \cdot 30\,750^{0{,}8} \cdot 6{,}84^{0{,}4} \approx 193$.
4. $\alpha = 193 \cdot 0{,}57/0{,}025\,\mathrm{W/(m^2\,K)} \approx 4400\,\mathrm{W/(m^2\,K)}$.
5. Film: $\delta = \lambda/\alpha = 0{,}57/4400\,\mathrm{m} \approx 1{,}3 \cdot 10^{-4}\,\mathrm{m}$.
6. Odgovor: prestopnost je okoli $4{,}4\,\mathrm{kW/(m^2\,K)}$, ves upor pa je v plasti debeline $0{,}13\,\mathrm{mm}$. Tik ob steni ima mleko njeno temperaturo; če ta preseže približno $70\,^\circ\mathrm{C}$, se tam začnejo nalagati beljakovine.

### Primer 3 (težji): izgube toplovoda

Skozi jekleno cev v toplotni postaji (prostoru, kjer stavba prevzame toploto iz omrežja) teče voda s $60\,^\circ\mathrm{C}$ in hitrostjo $0{,}80\,\mathrm{m/s}$. Notranji premer je $40\,\mathrm{mm}$, zunanji $48\,\mathrm{mm}$, prevodnost jekla $45\,\mathrm{W/(m\,K)}$. Zrak v prostoru ima $20\,^\circ\mathrm{C}$, prestopnost na zunanji strani (konvekcija in sevanje skupaj) je $15\,\mathrm{W/(m^2\,K)}$. Za vodo pri $60\,^\circ\mathrm{C}$ velja: $\rho = 983\,\mathrm{kg/m^3}$, $\eta = 4{,}67 \cdot 10^{-4}\,\mathrm{Pa\,s}$, $\lambda = 0{,}651\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 2{,}99$.
a) Izračunaj prestopnost na strani vode.
b) Izračunaj izgubo na meter cevi, prehodnost glede na zunanjo ploščino in temperaturo zunanje površine.
c) Kako izgubo spremeni dvakratna hitrost vode in kako dvakratna zunanja prestopnost?
d) Cev obložimo s $30\,\mathrm{mm}$ izolacije ($0{,}040\,\mathrm{W/(m\,K)}$); na njeni površini je prestopnost $10\,\mathrm{W/(m^2\,K)}$. Kolikšna je izguba zdaj?

**Podatki:** $d_1 = 0{,}040\,\mathrm{m}$, $d_2 = 0{,}048\,\mathrm{m}$, $d_3 = 0{,}108\,\mathrm{m}$, $\lambda_\mathrm{s} = 45\,\mathrm{W/(m\,K)}$, $\lambda_\mathrm{iz} = 0{,}040\,\mathrm{W/(m\,K)}$, $v = 0{,}80\,\mathrm{m/s}$, $T_1 = 60\,^\circ\mathrm{C}$, $T_2 = 20\,^\circ\mathrm{C}$, $\alpha_2 = 15\,\mathrm{W/(m^2\,K)}$, z izolacijo $10\,\mathrm{W/(m^2\,K)}$, lastnosti vode kot v besedilu, dolžina $l = 1\,\mathrm{m}$
**Iščemo:** $\alpha_1$, $\Phi$ na meter, $U$, temperaturo površine, vpliv sprememb, izgubo z izolacijo

:::formula
$R_\alpha = \dfrac{1}{\alpha\pi dl}$, $R_\mathrm{c} = \dfrac{\ln(d_2/d_1)}{2\pi\lambda_\mathrm{s}l}$, $\Phi = \dfrac{T_1 - T_2}{\sum R}$
:::

**Rešitev:**

1. a) $\mathrm{Re} = 983 \cdot 0{,}80 \cdot 0{,}040/(4{,}67 \cdot 10^{-4}) \approx 67\,360$, tok je turbulenten.
2. Voda se ohlaja, zato $n = 0{,}3$: $\mathrm{Nu} = 0{,}023 \cdot 67\,360^{0{,}8} \cdot 2{,}99^{0{,}3} \approx 233$.
3. $\alpha_1 = 233 \cdot 0{,}651/0{,}040\,\mathrm{W/(m^2\,K)} \approx 3790\,\mathrm{W/(m^2\,K)}$.
4. b) Upori na meter: voda $1/(3790 \cdot \pi \cdot 0{,}040) \approx 0{,}00210\,\mathrm{K/W}$; jeklo $\ln(1{,}2)/(2\pi \cdot 45) \approx 0{,}00064\,\mathrm{K/W}$; zrak $1/(15 \cdot \pi \cdot 0{,}048) \approx 0{,}4421\,\mathrm{K/W}$.
5. Vsota je $0{,}4448\,\mathrm{K/W}$, zato $\Phi = 40/0{,}4448\,\mathrm{W} \approx 89{,}9\,\mathrm{W}$ na meter.
6. $U = 1/(0{,}4448 \cdot \pi \cdot 0{,}048)\,\mathrm{W/(m^2\,K)} \approx 14{,}9\,\mathrm{W/(m^2\,K)}$, komaj manj od $\alpha_2$.
7. Površina: $20\,^\circ\mathrm{C} + 89{,}9 \cdot 0{,}4421\,\mathrm{K} \approx 59{,}8\,^\circ\mathrm{C}$. Zrak nosi $99\,\%$ vsega upora.
8. c) Dvakratna hitrost poveča $\alpha_1$ za $2^{0{,}8} \approx 1{,}74$. Upor vode pade na $0{,}00121\,\mathrm{K/W}$, izguba naraste le na $90{,}1\,\mathrm{W}$. Dvakratna $\alpha_2$ prepolovi največji upor in da $178{,}7\,\mathrm{W}$.
9. d) Izolacija: $\ln(0{,}108/0{,}048)/(2\pi \cdot 0{,}040) \approx 3{,}227\,\mathrm{K/W}$. Zrak ob njej: $1/(10 \cdot \pi \cdot 0{,}108) \approx 0{,}295\,\mathrm{K/W}$.
10. Skupaj s prvima uporoma $3{,}524\,\mathrm{K/W}$, zato $\Phi = 40/3{,}524\,\mathrm{W} \approx 11{,}4\,\mathrm{W}$ na meter.
11. Odgovor: gola cev izgublja $90\,\mathrm{W}$ na meter in ima skoraj temperaturo vode; hitrost vode na izgubo ne vpliva opazno, zunanji zrak pa močno. Tri centimetre izolacije izgubo zmanjšajo na osmino.

### Primer 4 – zdaj ti: sušenje deske

V laboratorijskem sušilniku piha zrak s $60\,^\circ\mathrm{C}$ in hitrostjo $3{,}0\,\mathrm{m/s}$ vzdolž mokre deske, dolge $0{,}20\,\mathrm{m}$ v smeri toka. Dokler je površina mokra, ima zaradi izhlapevanja stalno temperaturo $35\,^\circ\mathrm{C}$ in vsa dovedena toplota se porabi za izhlapevanje (izparilna toplota $2{,}42\,\mathrm{MJ/kg}$). Lastnosti zraka pri temperaturi filma: $\nu = 1{,}8 \cdot 10^{-5}\,\mathrm{m^2/s}$, $\lambda = 0{,}028\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 0{,}71$. Koliko vode na uro izhlapi s kvadratnega metra?

**Podatki:** $T_\infty = 60\,^\circ\mathrm{C}$, $T_\mathrm{s} = 35\,^\circ\mathrm{C}$, $v = 3{,}0\,\mathrm{m/s}$, $L = 0{,}20\,\mathrm{m}$, $q_i = 2{,}42 \cdot 10^6\,\mathrm{J/kg}$, $\nu = 1{,}8 \cdot 10^{-5}\,\mathrm{m^2/s}$, $\lambda = 0{,}028\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 0{,}71$
**Iščemo:** maso izhlapele vode na $1\,\mathrm{m^2}$ in uro, $j$

:::formula
$\mathrm{Re} = \dfrac{vL}{\nu}$, $\mathrm{Nu} = 0{,}664\,\mathrm{Re}^{1/2}\,\mathrm{Pr}^{1/3}$, $j = \dfrac{\alpha\,(T_\infty - T_\mathrm{s})}{q_i}$
:::

**Rešitev:**

1. $\mathrm{Re} = 3{,}0 \cdot 0{,}20/(1{,}8 \cdot 10^{-5}) \approx 33\,333$. To je pod $5 \cdot 10^5$, zato je mejna plast ob plošči laminarna.
2. $\mathrm{Nu} = 0{,}664 \cdot 33\,333^{1/2} \cdot 0{,}71^{1/3} \approx 108{,}15$.
3. Zdaj ti: izračunaj $\alpha$, gostoto toplotnega toka in hitrost izhlapevanja.

:::premisli
Kolikšne so $\alpha$, $q$ in $j$? Ali bi dvakratna hitrost zraka sušenje podvojila?
---
$\alpha = 108{,}15 \cdot 0{,}028/0{,}20 \approx 15{,}14\,\mathrm{W/(m^2\,K)}$, $q = 15{,}14 \cdot 25 = 378{,}5\,\mathrm{W/m^2}$, $j = 378{,}5 \cdot 3600/(2{,}42 \cdot 10^6) \approx 0{,}56\,\mathrm{kg}$ na kvadratni meter in uro. Dvakratna hitrost ga ne podvoji: pri laminarnem toku je $\alpha \propto v^{1/2}$, zato se poveča le za faktor $1{,}41$. Ko se površina osuši, hitrost zraka izgubi pomen, saj sušenje omejuje pot vode skozi les.
:::

## Pogoste napake

- **Površina ima temperaturo tekočine.** Napaka iz uvoda. Približno drži le ob strani z zelo majhnim uporom (voda v Primeru 3). Na strani z velikim uporom je razlika med površino in tekočino lahko skoraj vsa razpoložljiva razlika.
- **Prevodnost stene v Nusseltovem številu.** V $\mathrm{Nu} = \alpha L/\lambda$ je $\lambda$ prevodnost **tekočine**, ker opisuje film. Kdor v Primeru 3 vstavi jeklo, dobi skoraj sedemdesetkrat preveliko $\alpha$.
- **Korelacija brez preverjenih pogojev.** Olje v ozki cevi pogosto teče laminarno. Dittus–Boelterjeva enačba tudi tedaj vrne število, a napačno. Najprej $\mathrm{Re}$, nato izbira enačbe.
- **Seštevanje prestopnosti.** Prestopa z obeh strani stene sta zaporedna upora, zato seštevamo $1/\alpha$. Prehodnost $U$ ne more preseči manjše od obeh prestopnosti.
- **Izboljševanje napačne strani.** »Pospešimo vodo, pa bo grelo bolje« ne pomaga, če je $99\,\%$ upora v zraku. Pred ukrepom primerjaj upore.

## Povzetek

- **Konvekcija** je prevod, združen z gibanjem tekočine; prisilno poganja črpalka ali ventilator, naravno vzgon.
- **Prestop toplote** na površini:

$$\Phi = \alpha A\,(T_\mathrm{s} - T_\infty)$$

- **Toplotna prestopnost** $\alpha$ ni snovna lastnost; odvisna je od toka, oblike in tekočine. Velja $\alpha = \lambda/\delta$, $\delta$ je debelina nadomestnega filma.
- **Upor prestopa** je $1/(\alpha A)$; za ravno steno je

$$\frac{1}{U} = \frac{1}{\alpha_1} + \frac{d}{\lambda_\mathrm{s}} + \frac{1}{\alpha_2}$$

- Prehodnost $U$ je manjša od najmanjše $\alpha$; izboljšaj stran z največjim uporom.
- **Brezdimenzijska števila:** $\mathrm{Nu} = \alpha L/\lambda$, $\mathrm{Re} = \rho vL/\eta$, $\mathrm{Pr} = \eta c_p/\lambda$. Prisilna konvekcija: $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$, naravna: $\mathrm{Nu} = f(\mathrm{Gr}, \mathrm{Pr})$.
- Turbulentno v cevi je $\alpha \propto v^{0{,}8}$. Vsaka korelacija velja le v svojem območju.

## Za izpit

Znati moraš povedati:

- definicije konvekcije, temperaturne mejne plasti, toplotne prestopnosti in toplotne prehodnosti z enotami;
- izpeljavo zveze $\alpha = -\lambda\,(\mathrm{d}T/\mathrm{d}y)_{y=0}/(T_\mathrm{s} - T_\infty)$ in pomen nadomestnega filma;
- izrek o prehodnosti z dokazom in pogoji (stacionarno stanje, brez virov, ravna stena);
- Buckinghamov izrek in izpeljavo $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$;
- definicije in fizikalni pomen števil $\mathrm{Nu}$, $\mathrm{Re}$, $\mathrm{Pr}$, $\mathrm{Gr}$ ter pogoje za Dittus–Boelterjevo korelacijo.

### Naloga 1: kondenzator parne elektrarne

Na zunanji strani cevi kondenzira para iz turbine, po ceveh teče hladilna voda s povprečno temperaturo $40\,^\circ\mathrm{C}$. Notranji premer je $20\,\mathrm{mm}$. Pri stalnih razmerah na strani pare so izmerili prehodnost glede na notranjo ploščino:

| $v$ v m/s | $U$ v $\mathrm{W/(m^2\,K)}$ |
|---|---|
| $0{,}50$ | $1672$ |
| $1{,}0$ | $2222$ |
| $2{,}0$ | $2741$ |
| $3{,}0$ | $3003$ |

a) Pokaži, da je $1/U$ linearna funkcija spremenljivke $v^{-0{,}8}$, in iz skrajnih meritev določi upor na strani pare skupaj s steno ter prestopnost vode pri $1{,}0\,\mathrm{m/s}$. Preveri z ostalima meritvama.
b) Primerjaj prestopnost z Dittus–Boelterjevo korelacijo ($\rho = 992\,\mathrm{kg/m^3}$, $\eta = 6{,}53 \cdot 10^{-4}\,\mathrm{Pa\,s}$, $\lambda = 0{,}631\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 4{,}32$, voda se segreva).
c) Kolikšna je največja prehodnost, ki jo lahko dosežemo z večanjem hitrosti?
d) Po pol leta je pri $1{,}0\,\mathrm{m/s}$ prehodnost le še $1600\,\mathrm{W/(m^2\,K)}$. Kolikšen je upor obloge v ceveh?

**Rešitev:**

1. a) Upora pare in stene od hitrosti vode nista odvisna; njuno vsoto označimo $R_0$. Pri turbulentnem toku je $\alpha = \alpha_0v^{0{,}8}$, kjer je $\alpha_0$ prestopnost pri $1\,\mathrm{m/s}$. Zato je $1/U = R_0 + v^{-0{,}8}/\alpha_0$: premica z naklonom $1/\alpha_0$ in odsekom $R_0$.
2. Vrednosti $v^{-0{,}8}$: pri $0{,}50\,\mathrm{m/s}$ je $0{,}50^{-0{,}8} \approx 1{,}7411$, pri $3{,}0\,\mathrm{m/s}$ je $3{,}0^{-0{,}8} \approx 0{,}4152$.
3. Obratni vrednosti: $1/1672 \approx 5{,}981 \cdot 10^{-4}$ in $1/3003 \approx 3{,}330 \cdot 10^{-4}$, v $\mathrm{m^2\,K/W}$.
4. Naklon: $(5{,}981 - 3{,}330) \cdot 10^{-4}/(1{,}7411 - 0{,}4152) \approx 2{,}00 \cdot 10^{-4}$, zato $\alpha_0 \approx 5000\,\mathrm{W/(m^2\,K)}$.
5. Odsek: $R_0 = 5{,}981 \cdot 10^{-4} - 2{,}00 \cdot 10^{-4} \cdot 1{,}7411 \approx 2{,}50 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$.
6. Preverba pri $1{,}0\,\mathrm{m/s}$: $1/(4{,}50 \cdot 10^{-4}) \approx 2222$; pri $2{,}0\,\mathrm{m/s}$, kjer je $v^{-0{,}8} \approx 0{,}5743$: $1/(3{,}649 \cdot 10^{-4}) \approx 2741$. Oboje se ujema.
7. b) $\mathrm{Re} = 992 \cdot 1{,}0 \cdot 0{,}020/(6{,}53 \cdot 10^{-4}) \approx 30\,380$, $\mathrm{Nu} = 0{,}023 \cdot 30\,380^{0{,}8} \cdot 4{,}32^{0{,}4} \approx 159$ in $\alpha = 159 \cdot 0{,}631/0{,}020 \approx 5020\,\mathrm{W/(m^2\,K)}$. Razlika je pod odstotkom, veliko manj od običajne negotovosti korelacije.
8. c) Ko $v$ raste, gre $v^{-0{,}8}$ proti $0$, zato gre $U$ proti $1/R_0 = 4000\,\mathrm{W/(m^2\,K)}$. Te meje ne preseže nobena črpalka.
9. d) Obloga je dodaten zaporeden upor: $1/1600 - 1/2222 \approx 1{,}75 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$.
10. Odgovor: $R_0 \approx 2{,}5 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$, $\alpha_0 \approx 5{,}0\,\mathrm{kW/(m^2\,K)}$, meja je $4{,}0\,\mathrm{kW/(m^2\,K)}$, obloga prinaša $1{,}75 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$. Graf $1/U$ proti $v^{-0{,}8}$ se imenuje Wilsonov diagram in loči prestopnosti, ne da bi merili temperaturo stene.

### Naloga 2: teorija in poskus na modelu

Prestopnost pri prisilnem toku je odvisna od $v$, $L$, $\rho$, $\eta$, $\lambda$ in $c_p$. Natančno navedi Buckinghamov izrek in izpelji, da je $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$. Nato utemelji, ali držita trditvi:
a) »Model lopatice v merilu $1 : 4$ preskusimo v isti tekočini pri štirikrat večji hitrosti. Prestopnost modela je enaka prestopnosti prave lopatice.«
b) »Če je med vzporednima ploščama z razmikom $L$ mirujoča tekočina, je $\mathrm{Nu} = 1$.«

**Rešitev:**

1. Izrek: zvezo med $n$ količinami, ki ni odvisna od izbire enot in vsebuje $k$ neodvisnih osnovnih dimenzij, lahko zapišemo z $n - k$ neodvisnimi brezdimenzijskimi števili.
2. Tu je $n = 7$. Količine $L$, $\rho$, $\eta$, $\lambda$ skupaj vsebujejo dolžino, maso, čas in temperaturo na neodvisne načine, zato je $k = 4$ in ostanejo tri števila.
3. Vsako od preostalih količin dopolnimo do brezdimenzijskega števila. Iz $v$ dobimo $\rho vL/\eta$, iz $c_p$ dobimo $\eta c_p/\lambda$, iz $\alpha$ dobimo $\alpha L/\lambda$.
4. Preverba zadnjega: $\mathrm{W/(m^2\,K)} \cdot \mathrm{m}$, deljeno z $\mathrm{W/(m\,K)}$, je $1$. Števila so neodvisna, ker vsako vsebuje količino, ki je v drugih dveh ni. Sledi $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$.
5. a) Ne drži. Zmnožek $vL$ je enak, tekočina ista, zato sta enaka $\mathrm{Re}$ in $\mathrm{Pr}$, torej tudi $\mathrm{Nu}$. Prestopnost $\alpha = \mathrm{Nu}\,\lambda/L$ pa je na modelu **štirikrat večja**, ker je $L$ štirikrat manjši. Enaka so števila, ne prestopnosti.
6. b) Drži. Skozi mirujočo plast gre čisti prevod: $q = \lambda\Delta T/L$. Iz $q = \alpha\Delta T$ sledi $\alpha = \lambda/L$ in $\mathrm{Nu} = 1$. Zato $\mathrm{Nu}$ v taki reži pove, kolikokrat gibanje poveča prenos glede na sam prevod. Za telesa v neomejeni tekočini vrednost $1$ nima tega pomena.

### Naloga 3: varna temperatura stene žarilne peči

Navpična stena manjše peči za toplotno obdelavo jekla je visoka $0{,}50\,\mathrm{m}$ in široka $0{,}80\,\mathrm{m}$. Njena zunanja površina ima $70\,^\circ\mathrm{C}$, zrak v delavnici $20\,^\circ\mathrm{C}$ in miruje. Lastnosti zraka pri $45\,^\circ\mathrm{C}$ ($318\,\mathrm{K}$): $\nu = 1{,}75 \cdot 10^{-5}\,\mathrm{m^2/s}$, $\lambda = 0{,}0276\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 0{,}705$; vzemi $g = 9{,}81\,\mathrm{m/s^2}$.
a) Izračunaj konvekcijsko izgubo skozi steno.
b) Izračunaj še prestopnost za enako vročo steno, visoko $1{,}50\,\mathrm{m}$.
c) Izpelji, da pri $\mathrm{Ra} > 10^9$ prestopnost ni odvisna od višine stene.

**Rešitev:**

1. a) Ker zrak miruje, gre za naravno konvekcijo. Temperatura filma je $45\,^\circ\mathrm{C}$, $\beta = 1/318\,\mathrm{K^{-1}}$ in $\Delta T = 50\,\mathrm{K}$.
2. $\mathrm{Gr} = 9{,}81 \cdot 50 \cdot 0{,}50^3/(318 \cdot (1{,}75 \cdot 10^{-5})^2) \approx 6{,}30 \cdot 10^8$.
3. $\mathrm{Ra} = 6{,}30 \cdot 10^8 \cdot 0{,}705 \approx 4{,}44 \cdot 10^8$. To je pod $10^9$, zato vzamemo potenco $1/4$.
4. $\mathrm{Nu} = 0{,}59 \cdot (4{,}44 \cdot 10^8)^{1/4} \approx 85{,}64$ in $\alpha = 85{,}64 \cdot 0{,}0276/0{,}50 \approx 4{,}727\,\mathrm{W/(m^2\,K)}$.
5. $\Phi = 4{,}727 \cdot 0{,}50 \cdot 0{,}80 \cdot 50\,\mathrm{W} \approx 94{,}5\,\mathrm{W}$.
6. b) Višina je trikrat večja, zato je $\mathrm{Ra}$ večji za $3^3 = 27$: $\mathrm{Ra} \approx 1{,}20 \cdot 10^{10}$. Tok je turbulenten, velja potenca $1/3$.
7. $\mathrm{Nu} = 0{,}10 \cdot (1{,}20 \cdot 10^{10})^{1/3} \approx 229$ in $\alpha = 229 \cdot 0{,}0276/1{,}50 \approx 4{,}21\,\mathrm{W/(m^2\,K)}$.
8. c) $\alpha = \dfrac{\lambda}{L} \cdot 0{,}10\left(\dfrac{g\beta\Delta T\,L^3\,\mathrm{Pr}}{\nu^2}\right)^{1/3}$. Tretji koren iz $L^3$ je $L$ in se krajša z imenovalcem, zato ostane $\alpha = 0{,}10\,\lambda\left(\dfrac{g\beta\Delta T\,\mathrm{Pr}}{\nu^2}\right)^{1/3}$, neodvisno od $L$.
9. Odgovor: stena s konvekcijo odda okoli $95\,\mathrm{W}$, prestopnost visoke stene je $4{,}2\,\mathrm{W/(m^2\,K)}$. Celotna izguba je v resnici večja, ker površina tudi seva. Kovina pri $70\,^\circ\mathrm{C}$ kožo opeče že v sekundi, zato bi varnostni pregled zahteval debelejšo izolacijo ali zaščitno mrežo.

## Drugače: Uporaba v stroki

**Merjenje hitrosti zraka.** Anemometer z vročo žičko meri hitrost posredno. Tanka žička je električno segreta na stalno temperaturo; hitrejši zrak ima večjo $\alpha$, zato žička potrebuje več moči. Iz moči in umeritvene krivulje $\mathrm{Nu}(\mathrm{Re})$ elektronika izračuna hitrost. Ker je žička tanka le nekaj mikrometrov, zazna tudi hitre turbulentne sunke.

**Kaljenje jekla.** Žareč kos, potopljen v vodo, najprej obda plast pare. Ta deluje kot izolacija, zato je $\alpha$ sprva majhna. Ko se parna plast sesuje, voda na površini vre in $\alpha$ poskoči na več deset tisoč $\mathrm{W/(m^2\,K)}$. Neenakomeren prehod med obema stanjema povzroči napetosti in razpoke, zato izbira kalilnega sredstva pomeni izbiro poteka $\alpha$.

**Veter in ozebline.** Merilniki vremena na gradbiščih in smučiščih ob temperaturi izpišejo še občuteno temperaturo. Termometer v vetru ne kaže manj, koža pa zaradi večje $\alpha$ hitreje izgublja toploto. Varnostna pravila za delo na prostem zato upoštevajo hitrost vetra, ne samo temperature.

**Povečevanje reaktorja.** Pri desetkrat večjem premeru posode se prostornina poveča za tisočkrat, površina za stokrat. Reakcija, ki jo v laboratoriju hladi že zrak, v proizvodnji potrebuje hladilno kačo. Prestopnost mešane zmesi napovejo iz korelacije $\mathrm{Nu}(\mathrm{Re}, \mathrm{Pr})$, izmerjene na majhni posodi.

## Drugače: Korak za korakom s številkami

Ista cev z notranjim premerom $25\,\mathrm{mm}$, tri tekočine. Kako se spremeni $\alpha$?

1. **Mleko pri $1{,}2\,\mathrm{m/s}$.** Iz Primera 2 je $\mathrm{Re} = 30\,750$, $\mathrm{Nu} \approx 193$, $\alpha \approx 4400\,\mathrm{W/(m^2\,K)}$.
2. **Zrak pri $10\,\mathrm{m/s}$.** Vzamemo $\nu = 1{,}6 \cdot 10^{-5}\,\mathrm{m^2/s}$, $\lambda = 0{,}026\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 0{,}71$. Najprej $\mathrm{Re} = 10 \cdot 0{,}025/(1{,}6 \cdot 10^{-5}) = 15\,625$.
3. Tok je turbulenten, zrak segrevamo: $\mathrm{Nu} = 0{,}023 \cdot 15\,625^{0{,}8} \cdot 0{,}71^{0{,}4} \approx 45{,}4$ in $\alpha = 45{,}4 \cdot 0{,}026/0{,}025 \approx 47\,\mathrm{W/(m^2\,K)}$.
4. **Hidravlično olje pri $1{,}2\,\mathrm{m/s}$.** Vzamemo $\rho = 870\,\mathrm{kg/m^3}$, $\eta = 0{,}050\,\mathrm{Pa\,s}$, $\lambda = 0{,}14\,\mathrm{W/(m\,K)}$. Zdaj je $\mathrm{Re} = 870 \cdot 1{,}2 \cdot 0{,}025/0{,}050 = 522$.
5. Tok je laminaren, zato potence $0{,}8$ ne smemo uporabiti. Za razvit tok pri stalni temperaturi stene je $\mathrm{Nu} = 3{,}66$ in $\alpha = 3{,}66 \cdot 0{,}14/0{,}025 \approx 20\,\mathrm{W/(m^2\,K)}$.
6. **Primerjava.** Mleko ima skoraj stokrat večjo $\alpha$ kot zrak, čeprav teče osemkrat počasneje. Olje je v razvitem toku kljub gostoti slabše od zraka, ker ga viskoznost zadrži v laminarnem toku. Do razvitega toka pa bi tu potrebovalo več sto metrov cevi; v nekaj metrov dolgi cevi je njegova $\alpha$ nekajkrat večja od izračunane, a še vedno veliko manjša kot pri mleku. Zato v oljnih hladilnikih vgrajujejo vložke, ki tok zmešajo.

## Preveri se

? Primerjaj števila $\mathrm{Nu}$, $\mathrm{Re}$, $\mathrm{Gr}$ in $\mathrm{Pr}$. Katero je med njimi vsiljivec, ker je samo lastnost snovi in se ne spremeni, če povečamo telo ali pospešimo tok?
- $\mathrm{Nu}$
~ $\mathrm{Nu} = \alpha L/\lambda$ vsebuje velikost telesa in prestopnost, ki je odvisna od toka. Zamenjal si ga s prevodnostjo, ki je res lastnost snovi.
- $\mathrm{Re}$
~ $\mathrm{Re} = \rho vL/\eta$ vsebuje hitrost in velikost. Snovni sta le gostota in viskoznost.
+ $\mathrm{Pr}$
- $\mathrm{Gr}$
~ $\mathrm{Gr}$ sicer nima hitrosti, vsebuje pa $L^3$ in temperaturno razliko, zato je odvisen od telesa in razmer.
> $\mathrm{Pr} = \eta c_p/\lambda$ je sestavljen iz samih snovnih lastnosti. Zato ga najdeš v tabelah, npr. okoli $0{,}7$ za zrak.

? Graf kaže temperaturo v stacionarnem stanju od tople tekočine (levo) skozi steno do hladne tekočine (desno). Prestopnost na levi strani je $800\,\mathrm{W/(m^2\,K)}$. Kolikšna je prestopnost na desni strani?
:::risba graf
opis: Temperatura od leve proti desni. Topla tekočina ima 90 °C, leva površina stene 80 °C, desna površina stene 75 °C, hladna tekočina 25 °C. Stena leži med x = 4 in x = 6, filma sta med x = 3 in 4 ter med x = 6 in 7.
x: 0 .. 10 | 2 | lega (ni v merilu)
y: 0 .. 100 | 10 | T [°C]
pravokotnik: 4; 0 .. 6; 100 | siva
črta: 0; 90 -> 3; 90 -> 4; 80 -> 6; 75 -> 7; 25 -> 10; 25 | modra debelo
točka: 4; 80 | 80 °C | levo
točka: 6; 75 | 75 °C | desno
napis: 1,5; 96 | 90 °C
napis: 8,5; 31 | 25 °C
:::
= 160 W/(m² K) | 1
~ 800 | Enak je na obeh straneh toplotni tok, ne prestopnost. Na desni pade petkrat več stopinj.
~ 4000 | Razmerje si obrnil: večji padec temperature pomeni večji upor in manjšo prestopnost.
~ 145 | Na desni si vzel padec od leve površine stene (55 K), zato si vključil še upor stene.
> Skozi oba filma teče isti $q = 800 \cdot 10 = 8000\,\mathrm{W/m^2}$. Na desni je padec $75 - 25 = 50\,\mathrm{K}$, zato $\alpha_2 = 8000/50 = 160\,\mathrm{W/(m^2\,K)}$.

? Zrak v sušilnici lesa grejejo cevi, v katerih kondenzira para. Na zunanjo stran cevi privarijo rebra. Zakaj se toplotni tok močno poveča?
- Ker rebra zvišajo temperaturo pare v ceveh.
~ Temperaturo kondenzacije določa tlak pare, ne oblika cevi.
- Ker kovina rebra dobro prevaja, zato se zmanjša upor stene cevi.
~ Upor kovinske stene je bil že prej zanemarljiv; njegovo zmanjšanje se skoraj ne pozna.
+ Ker je skoraj ves upor na strani zraka, rebra pa povečajo ploščino prav tam in zmanjšajo $1/(\alpha A)$.
- Ker se prestopnosti pare in zraka seštejeta, rebra pa povečajo obe.
~ Seštevajo se upori, ne prestopnosti. Rebra na zunanji strani na paro ne vplivajo.
> Vzrok je velik upor zraka zaradi majhne $\alpha$. Posledica: ukrep, ki zmanjša prav ta upor, skoraj sorazmerno poveča celotni tok.

? Praktikant računa prestopnost za olje, ki se segreva v cevi: (A) izračuna $\mathrm{Re} = 800$ iz notranjega premera; (B) iz tabele vzame $\mathrm{Pr} = 150$ pri povprečni temperaturi olja; (C) vstavi v $\mathrm{Nu} = 0{,}023\,\mathrm{Re}^{0{,}8}\,\mathrm{Pr}^{0{,}4}$; (D) izračuna $\alpha = \mathrm{Nu}\,\lambda/L$ s prevodnostjo olja. Kateri korak je napačen?
- Korak A, ker bi moral vzeti zunanji premer.
~ Olje teče znotraj cevi, zato je značilna dolžina prav notranji premer.
- Korak B, ker bi moral vzeti $\mathrm{Pr}$ pri temperaturi stene.
~ Pri toku v cevi lastnosti odčitamo pri povprečni temperaturi tekočine. Vrednost $150$ je za olje običajna.
+ Korak C, ker korelacija velja le za turbulentni tok nad $\mathrm{Re} = 10^4$.
- Korak D, ker bi moral vzeti prevodnost cevi.
~ Nusseltovo število opisuje film tekočine, zato vsebuje prevodnost tekočine.
> Pri $\mathrm{Re} = 800$ je tok laminaren. V dolgi cevi velja $\mathrm{Nu} = 3{,}66$ (stalna temperatura stene) ali $4{,}36$ (stalna gostota toka).

? Izračunati moraš toplotni tok iz vode v cevi v okoliški zrak. Razvrsti korake v smiseln vrstni red.
1. Določi vrsto toka in značilno dolžino.
2. Odčitaj snovne lastnosti in izračunaj $\mathrm{Re}$ ter $\mathrm{Pr}$.
3. Preveri pogoje in izberi korelacijo za $\mathrm{Nu}$.
4. Iz $\mathrm{Nu}$ izračunaj prestopnost $\alpha$.
5. Seštej upore obeh prestopov in stene.
6. Temperaturno razliko deli s skupnim uporom.
> Korelacije ne moreš izbrati brez $\mathrm{Re}$ in $\mathrm{Pr}$, upora prestopa ne brez $\alpha$, toka pa ne brez celotne verige uporov.

:::simboli
\Phi | toplotni tok | \Phi = \alpha A(T_\mathrm{s} - T_\infty) | W
q | gostota toplotnega toka | q = \frac{\Phi}{A} | W/m^2
\alpha, \alpha_1, \alpha_2 | toplotna prestopnost | \alpha = \frac{q}{T_\mathrm{s} - T_\infty} | W/(m^2\,K) | ni snovna lastnost
\alpha_0 | prestopnost vode pri hitrosti $1\,\mathrm{m/s}$ | | W/(m^2\,K)
A | ploščina površine | | m^2
T | temperatura | | K
T_\mathrm{s} | temperatura površine | | K | tudi v °C
T_\infty | temperatura tekočine zunaj mejne plasti | | K | tudi v °C
T_1, T_2 | temperaturi tekočin na obeh straneh stene | | K | tudi v °C
\Delta T | temperaturna razlika | | K
\lambda | toplotna prevodnost tekočine | | W/(m\,K)
\lambda_\mathrm{s} | toplotna prevodnost stene | | W/(m\,K)
\lambda_\mathrm{iz} | toplotna prevodnost izolacije | | W/(m\,K)
y | razdalja od stene | | m
\delta | debelina nadomestnega filma | \delta = \frac{\lambda}{\alpha} | m
U | toplotna prehodnost | | W/(m^2\,K) | manjša od najmanjše prestopnosti
d | debelina stene ali premer cevi | | m
d_1, d_2 | notranji in zunanji premer cevi | | m
d_3 | zunanji premer izolacije | | m
R_0 | upor pare in stene skupaj na enoto ploščine | | m^2\,K/W
l | dolžina cevi | | m
R | toplotni upor | R = \frac{\Delta T}{\Phi} | K/W
R_\alpha | toplotni upor prestopa | R_\alpha = \frac{1}{\alpha A} | K/W
R_\mathrm{c} | toplotni upor stene cevi | R_\mathrm{c} = \frac{\ln(d_2/d_1)}{2\pi\lambda_\mathrm{s}l} | K/W
L | značilna dolžina | | m | cev: notranji premer; stena: višina
v | hitrost toka | | m/s
\rho | gostota tekočine | | kg/m^3
\eta | dinamična viskoznost | | Pa\,s
\nu | kinematična viskoznost | \nu = \frac{\eta}{\rho} | m^2/s
c_p | specifična toplota pri stalnem tlaku | | J/(kg\,K)
g | težni pospešek | | m/s^2
\beta | koeficient prostorninskega raztezanja | | K^{-1} | idealni plin: $1/T$
\mathrm{Nu} | Nusseltovo število | \mathrm{Nu} = \frac{\alpha L}{\lambda} | –
\mathrm{Re} | Reynoldsovo število | \mathrm{Re} = \frac{\rho vL}{\eta} | –
\mathrm{Pr} | Prandtlovo število | \mathrm{Pr} = \frac{\eta c_p}{\lambda} | – | lastnost snovi
\mathrm{Gr} | Grashofovo število | \mathrm{Gr} = \frac{g\beta\Delta T L^3}{\nu^2} | –
\mathrm{Ra} | Rayleighovo število | \mathrm{Ra} = \mathrm{Gr}\,\mathrm{Pr} | –
q_i | specifična izparilna toplota | | J/kg
j | masa izhlapele vode na ploščino in čas | j = \frac{q}{q_i} | kg/(m^2\,s)
:::

<<RACUN
vrednost: 16*1.2*60/0.0050 | 230400
vrednost: 0.30*4180*15 | 18810
vrednost: 18810/1.2/26.1 | 600.6
vrednost: 18810/1.2/29 | 540.5
vrednost: 18810/1.2*0.005/16 | 4.9
vrednost: 1/(1/10000+1/40) | 39.8
vrednost: 1/(1/20000+1/40) | 39.9
vrednost: 1/(1/10000+1/80) | 79.4
vrednost: 45/(0.12*30) | 12.5
vrednost: 45/(5*0.12) | 75
vrednost: 1025*1.2*0.025/0.001 | 30750
vrednost: 0.023*30750^0.8*(0.001*3900/0.57)^0.4 | 193.2
vrednost: 0.023*67360^0.8*2.99^0.3 | 232.9
vrednost: 40/(1/(3790*pi*0.04)+ln(1.2)/(2*pi*45)+1/(15*pi*0.048)) | 89.9
vrednost: 40/(1/(3790*2^0.8*pi*0.04)+ln(1.2)/(2*pi*45)+1/(15*pi*0.048)) | 90.1
vrednost: 40/(1/(3790*pi*0.04)+ln(1.2)/(2*pi*45)+1/(30*pi*0.048)) | 178.7
vrednost: ln(0.108/0.048)/(2*pi*0.04) | 3.227
vrednost: 40/3.524 | 11.4
vrednost: 0.664*33333^0.5*0.71^(1/3) | 108.15
vrednost: 15.14*25 | 378.5
vrednost: 15.14*25*3600/2420000 | 0.56
vrednost: (1/1672-1/3003)/(0.5^(-0.8)-3^(-0.8)) | 0.000200
vrednost: 0.023*30380^0.8*4.32^0.4 | 159.2
vrednost: 1/1600-1/2222 | 0.000175
vrednost: 0.59*(9.81*50*0.5^3*0.705/(318*0.0000175^2))^0.25 | 85.64
vrednost: 85.64*0.0276/0.5 | 4.727
vrednost: 4.727*0.5*0.8*50 | 94.5
vrednost: 0.1*(9.81*50*1.5^3*0.705/(318*0.0000175^2))^(1/3) | 228.8
vrednost: 0.023*15625^0.8*0.71^0.4 | 45.4
vrednost: 870*1.2*0.025/0.05 | 522
vrednost: 3.66*0.14/0.025 | 20.5
vrednost: 1/(1/(600.6*4^0.8)+0.005/16+1/540.5) | 369
vrednost: 1/(1/600.6+0.005/16+1/40) | 37.1
vrednost: 1/(1/(600.6*4^0.8)+0.005/16+1/40) | 38.7
vrednost: 1/(1/600.6+0.005/16+1/(40*4^0.8)) | 97.8
vrednost: 800*10/50 | 160
>>
