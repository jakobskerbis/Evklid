---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Izpitno vprašanje: v centru za protonsko terapijo je curek v najožjem mestu visok $\pm 2{,}0\,\mathrm{mm}$, smeri protonov pa se razlikujejo za $\pm 5{,}0\,\mathrm{mrad}$. Zdravnik potrebuje na tumorju piko $\pm 0{,}5\,\mathrm{mm}$. Tehnik obljubi magnetne leče, ki dajo tako piko in hkrati ohranijo $\pm 5{,}0\,\mathrm{mrad}$. Ali mu verjameš? (Podatki o curku so izmišljeni.)

Leč ne poznamo, zato enačb gibanja ne moremo rešiti. Odgovor kljub temu obstaja in velja za vsako še tako premeteno postavitev magnetov, ki ne meša gibanj v navpični in vodoravni smeri in ne spremeni energije. Do njega ne pridemo s hitrostmi. Potrebujemo opis, v katerem sta lega in **impulz** enakovredna.

## Razlaga

### Iste informacije, druga spremenljivka

Lagrangeova funkcija $L(q, \dot q, t)$ opiše stanje z lego in hitrostjo. William Rowan Hamilton je hitrost zamenjal s posplošenim impulzom $p_j = \frac{\partial L}{\partial\dot q_j}$.

| | Lagrange | Hamilton |
|---|---|---|
| stanje | $q_j,\ \dot q_j$ | $q_j,\ p_j$ |
| funkcija | $L(q, \dot q, t)$ | $H(q, p, t)$ |
| enačbe | $n$, 2. reda | $2n$, 1. reda |

Zamenjati spremenljivko pomeni več kot vstaviti $\dot q$ v $L$. Tako bi nekaj podatkov izgubili: $L_1 = \frac{1}{2}\dot q^2$ in $L_2 = \frac{1}{2}(\dot q + 3)^2$ bi obe postali $\frac{1}{2}p^2$. Podatke ohrani **Legendrova transformacija**.

**Definicija.** Naj se da zveze $p_j = \frac{\partial L}{\partial\dot q_j}$ enolično razrešiti na $\dot q_j = \dot q_j(q, p, t)$. **Hamiltonova funkcija** je

$$H(q, p, t) = \sum_jp_j\dot q_j - L$$

pri čemer so na desni **vse hitrosti izražene z impulzi**.

Lokalno zadošča, da determinanta matrike $\frac{\partial^2L}{\partial\dot q_j\,\partial\dot q_k}$ ni nič. Pri mehanskih sistemih z $L = T - V$, kjer vsako gibanje koordinat premika maso, $V$ pa je v hitrostih kvečjemu linearna, je ta matrika pozitivno definitna in razrešitev obstaja povsod. V zgornjem zgledu je $H_1 = \frac{1}{2}p^2$ in $H_2 = \frac{1}{2}p^2 - 3p$. Zdaj ju ločimo.

Po vrednosti je $H$ kar energijska funkcija $h$. Razlika je v tem, od česa je odvisna, in prav ta razlika odloča pri parcialnih odvodih.

### Kanonične enačbe

**Izrek (Hamiltonove ali kanonične enačbe).** Če se da hitrosti razrešiti in veljajo Lagrangeove enačbe brez dodatnih sil $Q_j$, je

$$\dot q_j = \frac{\partial H}{\partial p_j}$$

$$\dot p_j = -\frac{\partial H}{\partial q_j}$$

**Izpeljava.** Zapišemo popolni diferencial $H$ po definiciji:

$$\begin{aligned}\mathrm dH = {}&\sum_j\left(\dot q_j\,\mathrm dp_j + p_j\,\mathrm d\dot q_j\right)\\ &- \sum_j\left(\frac{\partial L}{\partial q_j}\,\mathrm dq_j + \frac{\partial L}{\partial\dot q_j}\,\mathrm d\dot q_j\right) - \frac{\partial L}{\partial t}\,\mathrm dt\end{aligned}$$

Drugi in četrti člen se uničita, ker je $p_j = \frac{\partial L}{\partial\dot q_j}$. To je smisel Legendrove transformacije. Zaradi Lagrangeovih enačb je $\frac{\partial L}{\partial q_j} = \dot p_j$ in ostane

$$\mathrm dH = \sum_j\left(\dot q_j\,\mathrm dp_j - \dot p_j\,\mathrm dq_j\right) - \frac{\partial L}{\partial t}\,\mathrm dt$$

Koeficienti pred $\mathrm dp_j$, $\mathrm dq_j$ in $\mathrm dt$ so parcialni odvodi $H$. Poleg obeh enačb preberemo še $\frac{\partial H}{\partial t} = -\frac{\partial L}{\partial t}$. $\blacksquare$

Pri nihalu na vzmeti je $H = \frac{p^2}{2m} + \frac{1}{2}m\omega^2q^2$. Prva enačba da $\dot q = \frac{p}{m}$, druga $\dot p = -m\omega^2q$. Prva samo obnovi definicijo impulza, druga je Newtonov zakon.

### Fazni prostor

**Definicija.** Prostor vseh parov $(q_1, \dots, q_n, p_1, \dots, p_n)$ je **fazni prostor**; ima $2n$ razsežnosti. Ena točka v njem je celotno stanje sistema. Gibanje je krivulja, **fazna trajektorija**, družina teh krivulj pa **fazni portret**.

Lega sama prihodnosti ne določa: skozi najnižjo točko gre nihalo počasi ali hitro, v levo ali v desno. Točka faznega prostora jo določa. Če je $H$ dovolj gladka in ne vsebuje časa, gre skozi vsako točko natanko ena trajektorija, zato se različni trajektoriji **ne sekata**.

Za kroglico na lahki palici dolžine $l$ je

$$H = \frac{p^2}{2ml^2} - mgl\cos\theta$$

Portret narišemo brez reševanja enačb, saj so trajektorije na črtah $H = E$.

:::risba graf
opis: Fazni portret nihala. Vodoravno je kot θ od −180 do 180 stopinj, navpično impulz v brezrazsežni enoti. Siva črtkana krivulja je separatrisa pri energiji mgl. Modra krivulja je trajektorija pri energiji {k}·mgl. Pri energiji 0 je sklenjena in seže do kotov −90 in 90 stopinj, največji impulz je približno 1,41. Pri energiji nad 1 sta krivulji dve, ena zgoraj in ena spodaj, in se ne skleneta.
x: -180 .. 180 | 60 | θ [°]
y: -3 .. 3 | 1 | impulz
drsnik: k | -0,9 .. 2,5 | 0,1 | 0 | energija E/(mgl)
f: 2*cos(0,00872665*x) | siva črtkano
f: -2*cos(0,00872665*x) | siva črtkano
f: sqrt(2*(k+cos(0,01745329*x))) | modra debelo
f: -sqrt(2*(k+cos(0,01745329*x))) | modra debelo
podnapis: Fazni portret nihala pri E = {k}·mgl; črtkano je separatrisa
:::

Zgoraj se točka pomika v desno, ker je tam $p > 0$, spodaj v levo. Pri $-mgl < E < mgl$ so krivulje sklenjene: nihalo **niha**. Pri $E > mgl$ se **vrti**, $p$ ne zamenja predznaka. Meja je **separatrisa** z $E = mgl$. V aplikaciji premakni drsnik z $0{,}9$ na $1{,}1$ in opazuj, kako se krivulja pretrga.

:::premisli
Nihalo na lahki palici, brez trenja, iz najnižje lege poženemo natanko s tolikšno energijo, da bi na vrhu obstalo. V koliko času pride na vrh?
---
V nobenem končnem času. Vrh s $p = 0$ je ravnovesna točka in je sam zase trajektorija. Če bi ga nihalo doseglo v končnem času, bi se tam srečali dve trajektoriji z istim stanjem, kar ni mogoče. Vrhu se le približuje.
:::

### Dve vprašanji, ki ju je lahko zamešati

**Izrek.** Vzdolž gibanja je $\frac{\mathrm dH}{\mathrm dt} = \frac{\partial H}{\partial t}$. Če $H$ ne vsebuje časa eksplicitno, se ohranja.

**Dokaz.** V verižno pravilo vstavimo kanonične enačbe:

$$\frac{\mathrm dH}{\mathrm dt} = \sum_j\left(\frac{\partial H}{\partial q_j}\frac{\partial H}{\partial p_j} - \frac{\partial H}{\partial p_j}\frac{\partial H}{\partial q_j}\right) + \frac{\partial H}{\partial t}$$

Oklepaj je nič. $\blacksquare$

Drugo vprašanje je, ali je $H$ enaka energiji $T + V$. Zadošča, da zveze $\mathbf r_i(q)$ ne vsebujejo časa in $V$ ni odvisna od hitrosti. Vse štiri kombinacije nastopajo; tabela pove, ali je $H$ enaka $T + V$ in ali je stalna:

| sistem | je $T + V$? | stalna? |
|---|---|---|
| nihalo | da | da |
| obroč z motorjem | ne | da |
| spremenljiv $g$ | da | ne |
| vibrator | ne | ne |

Obroč z motorjem je kroglica na vrtečem se obroču, vibrator pa nihalo, ki mu obesišče stresamo navzgor in navzdol. Spremenljiv $g$ v tretji vrstici uresniči nabita kroglica nihala v navpičnem električnem polju, ki mu spreminjamo napetost.

### Poissonov oklepaj: test za ohranitev

**Definicija.** **Poissonov oklepaj** funkcij $f(q, p, t)$ in $g(q, p, t)$ je

$$\{f, g\} = \sum_j\left(\frac{\partial f}{\partial q_j}\frac{\partial g}{\partial p_j} - \frac{\partial f}{\partial p_j}\frac{\partial g}{\partial q_j}\right)$$

Ob zamenjavi funkcij spremeni predznak, zato je $\{f, f\} = 0$. Temeljni oklepaji so $\{q_j, q_k\} = 0$, $\{p_j, p_k\} = 0$ in $\{q_j, p_k\} = \delta_{jk}$, kjer je $\delta_{jk}$ enaka $1$ pri $j = k$ in $0$ sicer.

**Izrek.** Za vsako gladko $f(q, p, t)$ vzdolž gibanja velja

$$\frac{\mathrm df}{\mathrm dt} = \{f, H\} + \frac{\partial f}{\partial t}$$

**Dokaz.** V $\frac{\mathrm df}{\mathrm dt} = \sum_j\left(\frac{\partial f}{\partial q_j}\dot q_j + \frac{\partial f}{\partial p_j}\dot p_j\right) + \frac{\partial f}{\partial t}$ vstavimo kanonični enačbi. $\blacksquare$

Količina brez eksplicitnega časa se torej ohranja natanko tedaj, ko je $\{f, H\} = 0$. Gibanja za ta preizkus ni treba poznati. Pri $f = p_j$ dobimo $\dot p_j = -\frac{\partial H}{\partial q_j}$: impulz **ciklične** koordinate se ohranja, kot že vemo.

**Izrek (Poisson).** Če se ohranjata $f$ in $g$, se ohranja tudi $\{f, g\}$. **Dokaz** za $f$ in $g$ brez časa sledi iz **Jacobijeve identitete**, ki jo preverimo z odvajanjem:

$$\{\{f, g\}, H\} + \{\{g, H\}, f\} + \{\{H, f\}, g\} = 0$$

Zadnja dva člena sta nič, ker sta notranja oklepaja nič, torej je nič tudi prvi. $\blacksquare$

Zgled je vrtilna količina $\boldsymbol\Gamma = \mathbf r \times \mathbf p$, za katero je $\{\Gamma_x, \Gamma_y\} = \Gamma_z$. Če se ohranjata dve komponenti, se ohranja tudi tretja. Novi oklepaj lahko da tudi le konstanto ali že znano količino.

### Kaj se zgodi z oblakom stanj

Opazujmo oblak točk faznega prostora: veliko protonov z nekoliko različnimi legami in impulzi.

Preizkusimo na nihalu. Spodaj najprej napovej obliko in ploščino oblaka po treh nihajih, nato nihala spusti. Oblak premakni na dno in na separatriso ter primerjaj obliko in ploščino. Na koncu napovej še, kaj naredi dušenje.

:::skica oblak-stanj/nihalo
opis: Interaktivna skica. Levo je fazna ravnina nihala z oblakom začetnih stanj, na začetku pri kotu 90 stopinj in impulzu 0, desno trinajst nihal iz tega oblaka. Učenec napove obliko in ploščino po treh nihajih. Brez dušenja se oblak zvije v tanek trak, ploščina pa ostane 0,503; pri dnu ostane skoraj okrogel, na separatrisi se raztegne najbolj. Z dušenjem se ploščina v treh nihajih zmanjša na 30 odstotkov začetne.
:::

**Izrek (Liouville).** Naj bo $H(q, p, t)$ gladka. Prostornina območja v faznem prostoru, ki se giblje po kanoničnih enačbah, se s časom ne spreminja.

**Dokaz.** Točke tečejo s hitrostjo $(\dot q_j, \dot p_j)$. Prostornina se spreminja za integral divergence tega toka po območju, divergenca pa je

$$\sum_j\left(\frac{\partial\dot q_j}{\partial q_j} + \frac{\partial\dot p_j}{\partial p_j}\right) = \sum_j\left(\frac{\partial^2H}{\partial q_j\,\partial p_j} - \frac{\partial^2H}{\partial p_j\,\partial q_j}\right) = 0 \quad\blacksquare$$

Časovna odvisnost $H$ izreka ne pokvari, dušenje ga: sila $-\gamma p$ doda divergenco $-\gamma$ in oblak se krči.

:::risba skica
opis: Dva lika v fazni ravnini, vodoravno lega x, navpično impulz p. Moder kvadrat s stranico 2 okoli izhodišča je oblak na začetku. Oranžen poševni paralelogram je isti oblak po prostem letu: zgornja stranica se je premaknila v desno, spodnja v levo. Osnovnica in višina sta ostali 2, zato je ploščina obakrat 4.
območje: -3,2; -1,6 .. 3,4; 1,7
enota: 44
puščica: -3; 0 -> 3,1; 0
napis: 2,95; -0,3 | x | sredina
puščica: 0; -1,5 -> 0; 1,5
napis: -0,3; 1,4 | p | sredina
lik: -1; -1 -> 1; -1 -> 1; 1 -> -1; 1 | modra
lik: -2,5; -1 -> -0,5; -1 -> 2,5; 1 -> 0,5; 1 | oranžna debelo
podnapis: Prosti let oblak nagne, ploščina ostane enaka
:::

Zdaj odgovorimo tehniku. Naj bo gibanje v smeri $x$, tu navpični, neodvisno od drugih dveh in naj imajo vsi protoni enak impulz $p_0$ vzdolž curka. Za majhne kote je prečni impulz $p_x \approx p_0x'$, kjer je $x'$ kot smeri. V najožjem mestu naj bo oblak pokončna elipsa s ploščino $\pi p_0x_mx_m'$. Običajne leče odklanjajo sorazmerno z odmikom in elipso preslikajo v elipso. Produkt $x_mx_m'$ je zato v vsakem najožjem mestu enak, $2{,}0 \cdot 5{,}0 = 10$ (v $\mathrm{mm\,mrad}$). Pri $0{,}5\,\mathrm{mm}$ znaša kot $20\,\mathrm{mrad}$.

Kaj pa drugačni magneti, ki elipso popačijo? Obljubljeni oblak bi moral ležati v pravokotniku z $\lvert x\rvert \le 0{,}5\,\mathrm{mm}$ in $\lvert x'\rvert \le 5{,}0\,\mathrm{mrad}$. Ta ima ploščino $1{,}0 \cdot 10 = 10$, oblak pa $10\pi \approx 31$ (oboje v $\mathrm{mm\,mrad}$). Tehnikova obljuba je nemogoča pri vsaki postavitvi.

:::premisli
Protonski curek s polovično širino $2{,}0\,\mathrm{mm}$ zadene zaslonko z luknjico $\pm 0{,}5\,\mathrm{mm}$. Za njo je curek ožji, razpon smeri protonov pa se skoraj ne poveča. Liouvillov izrek pravi, da se ploščina oblaka stanj v ravnini lege in impulza ohranja. Ali ga je zaslonka prekršila?
---
Ne. Zaslonka protone zunaj luknjice odstrani, zato območje, ki ga opazujemo, ni več isto. Izrek govori o oblaku istih točk, ki se gibljejo po Hamiltonovih enačbah. Ožji curek smo plačali z manjšim številom protonov.
:::

### Kanonične transformacije

Pri Lagrangeu smemo izbrati poljubne nove koordinate. Hamiltonov opis dovoli več: mešanje leg in impulzov, $Q_j(q, p, t)$ in $P_j(q, p, t)$. Oblike enačb pa ne ohrani vsaka taka zamenjava.

**Definicija.** Transformacija je **kanonična**, če ohrani temeljne oklepaje, računane po starih spremenljivkah: $\{Q_j, Q_k\} = 0$, $\{P_j, P_k\} = 0$, $\{Q_j, P_k\} = \delta_{jk}$. Pri eni prostostni stopnji ostane en pogoj, $\{Q, P\} = 1$.

**Izrek (rodovna funkcija).** Naj funkcija $F(q, Q, t)$ določa transformacijo z zvezama

$$p_j = \frac{\partial F}{\partial q_j}, \quad P_j = -\frac{\partial F}{\partial Q_j}$$

Če se dasta enolično razrešiti, je transformacija kanonična, nove spremenljivke pa zadoščajo Hamiltonovim enačbam s funkcijo

$$K = H + \frac{\partial F}{\partial t}$$

**Izpeljava oblike enačb.** Izraz $\Lambda = \sum_jp_j\dot q_j - H$ vzemimo za Lagrangeovo funkcijo koordinat $q$ **in** $p$. Njeni Lagrangeovi enačbi za $p_j$ in $q_j$ sta ravno kanonični enačbi. Zaradi zvez v izreku je $\frac{\mathrm dF}{\mathrm dt} = \sum_j\left(p_j\dot q_j - P_j\dot Q_j\right) + \frac{\partial F}{\partial t}$, zato velja

$$\sum_jp_j\dot q_j - H = \sum_jP_j\dot Q_j - K + \frac{\mathrm dF}{\mathrm dt}$$

Lagrangeove enačbe so neodvisne od izbire koordinat, popolni časovni odvod pa jih ne spremeni. Zato v novih spremenljivkah nastopa ista oblika s $K$. $\blacksquare$

Pogosto je priročnejša druga vrsta, $F_2(q, P, t)$, z zvezama $p_j = \frac{\partial F_2}{\partial q_j}$ in $Q_j = \frac{\partial F_2}{\partial P_j}$ ter $K = H + \frac{\partial F_2}{\partial t}$. Pri $F_2 = \sum_jq_jP_j$ dobimo identiteto.

Cilj je izbira, pri kateri so nove koordinate ciklične. Tedaj so vsi $P_j$ stalni in rešitev preberemo.

### Naboj v polju

Za delec z nabojem $e$ v poljih s potencialoma $\phi$ in $\mathbf A$ je $L = \frac{1}{2}m\mathbf v^2 - e\phi + e\,\mathbf v\cdot\mathbf A$, torej $\mathbf p = m\mathbf v + e\mathbf A$. Legendrova transformacija da

$$H = \frac{(\mathbf p - e\mathbf A)^2}{2m} + e\phi$$

Prvi člen je kinetična energija, izražena s posplošenim impulzom. Magnetno polje se skriva v zvezi med $\mathbf p$ in $\mathbf v$. Pri stalnem $\mathbf B$ in $\phi = 0$ je $H = \frac{1}{2}m\mathbf v^2$ stalna: magnetno polje hitrosti po velikosti ne spremeni.

## Rešeni primeri

### Primer 1 (lažji): delec v cevki centrifuge

V laboratorijski centrifugi se cevka vrti v vodoravni ravnini s $3000$ vrtljaji na minuto. V gladki prazni cevki je drobno zrno z maso $m = 0{,}10\,\mathrm{g}$, ki ga spustimo $r_0 = 5{,}0\,\mathrm{cm}$ od osi, kjer glede na cevko miruje. Zapiši $H$ in kanonični enačbi. S kolikšno hitrostjo glede na cevko in po kolikšnem času pride do $r_1 = 10{,}0\,\mathrm{cm}$? Koliko dela opravi motor?

**Podatki:** $\omega = 3000$ vrtljajev na minuto, $m = 1{,}0 \cdot 10^{-4}\,\mathrm{kg}$, $r_0 = 0{,}050\,\mathrm{m}$, $r_1 = 0{,}100\,\mathrm{m}$
**Iščemo:** $H$, hitrost $\dot r$, čas $t$, delo $A_m$

:::formula
$L = \frac{1}{2}m(\dot r^2 + \omega^2r^2)$
:::

**Rešitev:**

1. Kotna hitrost je $\omega = 3000 \cdot 2\pi/60 \approx 314{,}2\,\mathrm{s^{-1}}$. Zasuk cevke je predpisan, ostane koordinata $r$.
2. Impulz je $p = m\dot r$, zato je $\dot r = p/m$ in
   $$H = \frac{p^2}{2m} - \tfrac{1}{2}m\omega^2r^2$$
3. Kanonični enačbi sta $\dot r = p/m$ in $\dot p = m\omega^2r$, skupaj $\ddot r = \omega^2r$. Z začetnima pogojema je $r = r_0\cosh\omega t$.
4. $H$ ne vsebuje časa in se ohranja. Iz $\dot r^2 - \omega^2r^2 = -\omega^2r_0^2$ sledi $\dot r = \omega\sqrt{r_1^2 - r_0^2} = 314{,}16 \cdot \sqrt{0{,}100^2 - 0{,}050^2} \approx 27{,}2\,\mathrm{m/s}$.
5. Čas dobimo iz $\cosh\omega t = 2$: $t = 1{,}317/314{,}16 \approx 0{,}00419\,\mathrm{s}$.
6. Kinetična energija je $T = H + m\omega^2r^2$, ne $H$. Od $r_0$ do $r_1$ naraste za $m\omega^2(r_1^2 - r_0^2) = 1{,}0 \cdot 10^{-4} \cdot 314{,}16^2 \cdot 0{,}0075 \approx 0{,}074$ (v $\mathrm{J}$).
7. Odgovor: zrno pride do $r_1$ po $4{,}2\,\mathrm{ms}$ z $27\,\mathrm{m/s}$ glede na cevko. Motor opravi $0{,}074\,\mathrm{J}$ dela, čeprav je $H$ ves čas enaka.

### Primer 2: ion v bolnišničnem ciklotronu

Ciklotron za pripravo fluora-18 pospešuje negativne vodikove ione $\mathrm{H^-}$ do $11\,\mathrm{MeV}$ v magnetnem polju s povprečno gostoto $B = 1{,}2\,\mathrm{T}$. Masa iona je $1{,}6744 \cdot 10^{-27}\,\mathrm{kg}$, naboj $e = -1{,}602 \cdot 10^{-19}\,\mathrm{A\,s}$. Vzemi stalno polje v smeri $z$ s potencialom $\mathbf A = (0, Bx, 0)$, gibanje v ravnini $xy$, nerelativistično. Pokaži, da je $x(t)$ harmonično nihanje, in izračunaj frekvenco kroženja ter polmer tira pri končni energiji.

**Podatki:** $m = 1{,}6744 \cdot 10^{-27}\,\mathrm{kg}$, $\lvert e\rvert = 1{,}602 \cdot 10^{-19}\,\mathrm{A\,s}$, $B = 1{,}2\,\mathrm{T}$, $T = 11\,\mathrm{MeV}$
**Iščemo:** gibanje $x(t)$, frekvenca $\nu$, polmer $R$

:::formula
$H = \dfrac{p_x^2 + (p_y - eBx)^2}{2m}$
:::

**Rešitev:**

1. $H$ ne vsebuje $y$, zato se ohranja $p_y = m\dot y + eBx$. Hitrost $\dot y$ se spreminja, ker se spreminja $x$.
2. Vpeljemo stalno število $x_0 = p_y/(eB)$ in $\omega_c = \lvert e\rvert B/m$. Tedaj je
   $$H = \frac{p_x^2}{2m} + \tfrac{1}{2}m\omega_c^2(x - x_0)^2$$
3. To je Hamiltonova funkcija harmoničnega nihala okoli $x_0$. Kroženje se je prevedlo na nihanje v eni smeri, $x_0$ je koordinata središča kroga.
4. Kotna hitrost je $\omega_c = \dfrac{1{,}602 \cdot 10^{-19} \cdot 1{,}2}{1{,}6744 \cdot 10^{-27}} \approx 1{,}148 \cdot 10^8$ (v $\mathrm{s^{-1}}$), frekvenca $\nu = \omega_c/(2\pi) \approx 18{,}3\,\mathrm{MHz}$. V nerelativističnem približku od energije ni odvisna.
5. Energija je $T = 11 \cdot 10^6 \cdot 1{,}602 \cdot 10^{-19} \approx 1{,}762 \cdot 10^{-12}$ (v $\mathrm{J}$), zato je $mv = \sqrt{2mT} \approx 7{,}68 \cdot 10^{-20}$ (v $\mathrm{kg\,m/s}$). Amplituda nihanja je polmer tira: $R = \dfrac{mv}{\lvert e\rvert B} = \dfrac{7{,}68 \cdot 10^{-20}}{1{,}602 \cdot 10^{-19} \cdot 1{,}2} \approx 0{,}40\,\mathrm{m}$.
6. Preizkus privzetka: hitrost je približno $0{,}15$ svetlobne, relativistični popravek polmera je pod enim odstotkom, frekvenca pri končni energiji pa je manjša za približno $1{,}2\,\%$.
7. Odgovor: ioni krožijo s frekvenco $18{,}3\,\mathrm{MHz}$, končni polmer je $0{,}40\,\mathrm{m}$. Magnetno polje energije ne poveča; to naredi izmenična napetost, usklajena s kroženjem.

### Primer 3 (izpitna raven): ion v pasti masnega spektrometra

Ion kofeina z dodanim protonom, $m = 3{,}24 \cdot 10^{-25}\,\mathrm{kg}$, v pasti niha v eni smeri kot harmonično nihalo s frekvenco $150\,\mathrm{kHz}$ (izbrana vrednost). Njegova energija nihanja je $E = k_BT_s$ pri sobni temperaturi $T_s = 300\,\mathrm{K}$. Dana je transformacija

$$q = \sqrt{\frac{2P}{m\omega}}\,\sin Q, \quad p = \sqrt{2m\omega P}\,\cos Q$$

(a) Pokaži, da je kanonična. (b) Poišči rodovno funkcijo $F(q, Q)$. (c) Zapiši novo Hamiltonovo funkcijo in reši gibanje. (d) Določi amplitudo in ploščino, ki jo fazna trajektorija obkroži; primerjaj jo s Planckovo konstanto.

**Podatki:** $m = 3{,}24 \cdot 10^{-25}\,\mathrm{kg}$, $\nu = 150\,\mathrm{kHz}$, $T_s = 300\,\mathrm{K}$, $k_B = 1{,}381 \cdot 10^{-23}\,\mathrm{J/K}$, $h_P = 6{,}626 \cdot 10^{-34}\,\mathrm{J\,s}$
**Iščemo:** dokaz, $F$, $K(Q, P)$, $q(t)$, amplituda $q_m$, ploščina $S_f$

:::formula
$\{q, p\}$ po $Q, P$ enak $1$; $\quad p = \dfrac{\partial F}{\partial q}$, $\quad P = -\dfrac{\partial F}{\partial Q}$
:::

**Rešitev:**

1. (a) Dovolj je preveriti obratno preslikavo, saj je njen oklepaj obratna vrednost iskanega. Označimo $q = \alpha\sqrt P\sin Q$, $p = \beta\sqrt P\cos Q$, kjer je $\alpha\beta = \sqrt{\frac{2}{m\omega}}\sqrt{2m\omega} = 2$.
2. $\frac{\partial q}{\partial Q}\frac{\partial p}{\partial P} - \frac{\partial q}{\partial P}\frac{\partial p}{\partial Q} = \alpha\beta\left(\frac{1}{2}\cos^2Q + \frac{1}{2}\sin^2Q\right) = 1$. Transformacija je kanonična.
3. (b) Delimo enačbi: $p = m\omega q\cot Q$. Ker je $p = \frac{\partial F}{\partial q}$, je $F = \frac{1}{2}m\omega q^2\cot Q$.
4. Druga zveza: $-\frac{\partial F}{\partial Q} = \frac{m\omega q^2}{2\sin^2Q}$, kar je res $P$. Zvezi veljata, kjer $\sin Q$ ni nič.
5. (c) $F$ ne vsebuje časa, zato je $K = H$. Vstavimo: $\frac{p^2}{2m} + \frac{1}{2}m\omega^2q^2 = \omega P\cos^2Q + \omega P\sin^2Q$, torej
   $$K = \omega P$$
6. $Q$ je ciklična: $P = E/\omega$ je stalen, $\dot Q = \frac{\partial K}{\partial P} = \omega$. Rešitev je $q = \sqrt{\frac{2E}{m\omega^2}}\sin(\omega t + Q_0)$. Diferencialne enačbe drugega reda nismo reševali.
7. (d) $\omega = 2\pi \cdot 1{,}50 \cdot 10^5 \approx 9{,}425 \cdot 10^5$ (v $\mathrm{s^{-1}}$), $E = 1{,}381 \cdot 10^{-23} \cdot 300 \approx 4{,}14 \cdot 10^{-21}$ (v $\mathrm{J}$).
8. Največja hitrost je $\sqrt{\dfrac{2E}{m}} = \sqrt{\dfrac{2 \cdot 4{,}143 \cdot 10^{-21}}{3{,}24 \cdot 10^{-25}}} \approx 160$ (v $\mathrm{m/s}$), amplituda pa $q_m = \dfrac{160}{9{,}425 \cdot 10^5} \approx 1{,}7 \cdot 10^{-4}$ (v metrih).
9. Trajektorija je elipsa s polosema $q_m$ in $p_m = m\omega q_m$, njena ploščina je $S_f = \pi q_mp_m = 2\pi E/\omega = 2\pi P$. Številsko: $2\pi \cdot 4{,}143 \cdot 10^{-21}/(9{,}425 \cdot 10^5) \approx 2{,}76 \cdot 10^{-26}$ (v $\mathrm{J\,s}$).
10. Odgovor: ion niha z amplitudo $0{,}17\,\mathrm{mm}$. Obkrožena ploščina je približno $4{,}2 \cdot 10^7$-krat večja od Planckove konstante, zato klasični opis tu zadošča.

### Primer 4 – zdaj ti: pika na tumorju in pot do nje

Curek iz uvoda ima v najožjem mestu elipso s polosema $2{,}0\,\mathrm{mm}$ in $5{,}0\,\mathrm{mrad}$. Leče jo preslikajo v elipso, ki ima v novem najožjem mestu v smeri lege polos $0{,}5\,\mathrm{mm}$. Kako širok je curek $1{,}0\,\mathrm{m}$ za vsakim od obeh najožjih mest, če tam leti prosto?

**Podatki:** $x_m = 2{,}0\,\mathrm{mm}$, $x_m' = 5{,}0\,\mathrm{mrad}$; novo $x_m = 0{,}5\,\mathrm{mm}$; $d = 1{,}0\,\mathrm{m}$
**Iščemo:** polovični širini na razdalji $d$

:::formula
prosti let: $x_2 = x_1 + d\,x'$, $\quad x'$ ostane enak
:::

**Rešitev:**

1. Točke na robu elipse zapišemo $x = x_m\cos\beta$, $x' = x_m'\sin\beta$.
2. Po prostem letu je lega $x_m\cos\beta + d\,x_m'\sin\beta$. Največja vrednost izraza $a\cos\beta + b\sin\beta$ je $\sqrt{a^2 + b^2}$.
3. Naprej sam: za novo najožje mesto najprej iz ohranjene ploščine določi kot.

:::premisli
Protonski curek ima v najožjem mestu polovično širino $2{,}0\,\mathrm{mm}$ in polovični kot $5{,}0\,\mathrm{mrad}$. V fazni ravnini je elipsa, leče jo preslikajo v elipso in naredijo drugo najožje mesto s polovično širino $0{,}5\,\mathrm{mm}$. Kolikšna je polovična širina $1{,}0\,\mathrm{m}$ za vsakim od njiju pri prostem letu?
---
Prvo mesto: $\sqrt{2{,}0^2 + 5{,}0^2} \approx 5{,}4\,\mathrm{mm}$, saj $5{,}0\,\mathrm{mrad}$ na enem metru pomeni $5{,}0\,\mathrm{mm}$. Drugo mesto ima kot $2{,}0 \cdot 5{,}0/0{,}5 = 20\,\mathrm{mrad}$, zato je širina $\sqrt{0{,}5^2 + 20^2} \approx 20\,\mathrm{mm}$. Ostrejša pika se za tarčo širi štirikrat hitreje. Curek smo obravnavali brez sipanja v tkivu.
:::

## Pogoste napake

- **Hitrosti, pozabljene v $H$.** Kdor pri nihalu odvaja $\frac{1}{2}ml^2\dot\theta^2 - mgl\cos\theta$ po $p$, dobi nič. Najprej izrazi $\dot\theta = \frac{p}{ml^2}$ in šele nato odvajaj.
- **»$H$ je energija.«** To je sklep s pogojema. V vrteči se cevki je $H = T - m\omega^2r^2$; tam se ohranja $H$, ne $T$.
- **»$H$ se ohranja, torej je energija.«** Tudi v tej smeri ne drži. Ohranitev preveriš z odvodom $\frac{\partial H}{\partial t}$, enakost z $T + V$ pa z vezmi.
- **Impulz je $m\mathbf v$.** V magnetnem polju je $\mathbf p = m\mathbf v + e\mathbf A$. Iz stalnega $p_y$ ne sledi stalna $\dot y$.
- **»Liouville prepoveduje ožji curek.«** Ohranja se ploščina oblaka, ne njegova širina. Curek smeš zožiti, če sprejmeš večji razpon smeri.

## Povzetek

- **Hamiltonova funkcija** je Legendrova transformacija $L$, izražena z impulzi:

$$H(q, p, t) = \sum_jp_j\dot q_j - L$$

- **Kanonične enačbe:**

$$\dot q_j = \frac{\partial H}{\partial p_j}$$

$$\dot p_j = -\frac{\partial H}{\partial q_j}$$

- **Fazni prostor:** točka je celotno stanje; pri $H$ brez časa se trajektorije ne sekajo.
- **Ohranitev:** $H$ je stalna, če ne vsebuje časa. Ali je enaka $T + V$, je drugo vprašanje.
- **Poissonov oklepaj** meri spreminjanje količine:

$$\frac{\mathrm df}{\mathrm dt} = \{f, H\} + \frac{\partial f}{\partial t}$$

- **Liouville:** prostornina oblaka stanj v faznem prostoru se ohranja.
- **Kanonična transformacija** ohrani oklepaje; $K = H + \frac{\partial F}{\partial t}$.
- **Naboj v polju:** $\mathbf p = m\mathbf v + e\mathbf A$.

## Za izpit

Znati moraš povedati:

- definicijo Hamiltonove funkcije in izpeljavo kanoničnih enačb s pogoji;
- kdaj se $H$ ohranja in kdaj je $H = T + V$, s protizgledi;
- definicijo Poissonovega oklepaja, enačbo za $\frac{\mathrm df}{\mathrm dt}$ z dokazom in Poissonov izrek;
- Liouvillov izrek z dokazom in zgled, kjer ne velja;
- definicijo kanonične transformacije, vlogo rodovne funkcije in enačbo za $K$;
- $H$ za naboj v elektromagnetnem polju in razliko med $\mathbf p$ in $m\mathbf v$.

### Naloga 1

Kroglica z maso $m = 0{,}020\,\mathrm{kg}$ brez trenja drsi po žici z obliko $z = \frac{1}{2}bx^2$, $b = 5{,}0\,\mathrm{m^{-1}}$. Motor žico vrti okoli navpične osi $z$ s kotno hitrostjo $\omega = 5{,}0\,\mathrm{s^{-1}}$; $x$ je razdalja od osi s predznakom. (a) Zapiši $H$ in kanonični enačbi. (b) Pri kateri kotni hitrosti ravnovesje v $x = 0$ izgubi stabilnost? (c) Izračunaj nihajni čas majhnih nihanj. (d) Kroglico spustimo pri $x_0 = 0{,}20\,\mathrm{m}$, kjer glede na žico miruje. S kolikšno hitrostjo gre skozi $x = 0$ in koliko dela medtem opravi motor? Vzemi $g = 9{,}81\,\mathrm{m/s^2}$.

**Rešitev:**

1. (a) Ker je $\dot z = bx\dot x$, je $T = \frac{1}{2}m(1 + b^2x^2)\dot x^2 + \frac{1}{2}m\omega^2x^2$ in $V = \frac{1}{2}mgbx^2$.
2. Impulz je $p = m(1 + b^2x^2)\dot x$. Legendrova transformacija da
   $$H = \frac{p^2}{2m(1 + b^2x^2)} + \tfrac{1}{2}m(gb - \omega^2)x^2$$
3. Kanonični enačbi sta $\dot x = \dfrac{p}{m(1 + b^2x^2)}$ in $\dot p = \dfrac{b^2xp^2}{m(1 + b^2x^2)^2} - m(gb - \omega^2)x$.
4. (b) Točka $x = 0$, $p = 0$ je minimum $H$, dokler je $\omega^2 < gb$. Meja je $\omega_k = \sqrt{9{,}81 \cdot 5{,}0} \approx 7{,}00\,\mathrm{s^{-1}}$. Nad njo je v točki sedlo in ravnovesje je nestabilno.
5. (c) Za majhna $x$ in $p$ obdržimo kvadratne člene: $H \approx \frac{p^2}{2m} + \frac{1}{2}m(gb - \omega^2)x^2$. Krožna frekvenca je $\sqrt{49{,}05 - 25} = \sqrt{24{,}05} \approx 4{,}90\,\mathrm{s^{-1}}$, nihajni čas $2\pi/4{,}904 \approx 1{,}28\,\mathrm{s}$.
6. (d) $H$ ne vsebuje časa. Na začetku je $p = 0$, zato je $\frac{1}{2}m\dot x^2 = \frac{1}{2}m(gb - \omega^2)x_0^2$ in $\dot x = 4{,}904 \cdot 0{,}20 \approx 0{,}98$ (v $\mathrm{m/s}$).
7. Energija je $T + V = H + m\omega^2x^2$. Od $x_0$ do osi se spremeni za $-m\omega^2x_0^2 = -0{,}020 \cdot 25 \cdot 0{,}20^2 = -0{,}020$ (v $\mathrm{J}$).
8. Odgovor: meja je $7{,}0\,\mathrm{s^{-1}}$, nihajni čas $1{,}28\,\mathrm{s}$, hitrost $0{,}98\,\mathrm{m/s}$. Delo motorja je $-0{,}020\,\mathrm{J}$: kroglica poganja motor.

### Naloga 2

Merilnik krvnega tlaka, povezan s cevko, se odziva kot dušeno nihalo $\ddot q + \gamma\dot q + \omega_0^2q = 0$ z $\omega_0 = 125{,}7\,\mathrm{s^{-1}}$ in $\gamma = 50{,}3\,\mathrm{s^{-1}}$ (izbrani vrednosti). Dana je funkcija

$$H = \frac{p^2}{2m}e^{-\gamma t} + \tfrac{1}{2}m\omega_0^2q^2e^{\gamma t}$$

(a) Pokaži, da da pravo enačbo gibanja. (b) Ali se $H$ ohranja? (c) Z rodovno funkcijo $F_2 = qPe^{\gamma t/2}$ poišči novo Hamiltonovo funkcijo in ohranjeno količino. (d) Izračunaj krožno frekvenco dušenega nihanja. (e) V kolikšnem času se razpolovi ploščina oblaka v ravnini $(q, m\dot q)$ in zakaj to ni v nasprotju z Liouvillovim izrekom?

**Rešitev:**

1. (a) $\dot q = \frac{p}{m}e^{-\gamma t}$, $\dot p = -m\omega_0^2qe^{\gamma t}$. Prvo odvajamo: $\ddot q = \frac{\dot p}{m}e^{-\gamma t} - \gamma\frac{p}{m}e^{-\gamma t} = -\omega_0^2q - \gamma\dot q$.
2. (b) V splošnem ne, ker $H$ vsebuje čas. Je $H = e^{\gamma t}\left(\frac{1}{2}m\dot q^2 + \frac{1}{2}m\omega_0^2q^2\right)$, torej tudi ni energija nihala.
3. (c) $p = \frac{\partial F_2}{\partial q} = Pe^{\gamma t/2}$ in $Q = \frac{\partial F_2}{\partial P} = qe^{\gamma t/2}$. Dodatni člen je $\frac{\partial F_2}{\partial t} = \frac{\gamma}{2}qPe^{\gamma t/2} = \frac{\gamma}{2}QP$.
4. V $H$ vstavimo $p = Pe^{\gamma t/2}$ in $q = Qe^{-\gamma t/2}$. Eksponentne funkcije se krajšajo:
   $$K = \frac{P^2}{2m} + \tfrac{1}{2}m\omega_0^2Q^2 + \frac{\gamma}{2}QP$$
5. $K$ ne vsebuje časa in se ohranja.
6. (d) Enačbi sta $\dot Q = \frac{P}{m} + \frac{\gamma}{2}Q$ in $\dot P = -m\omega_0^2Q - \frac{\gamma}{2}P$. Prvo odvajamo in vstavimo drugo: $\ddot Q = -\left(\omega_0^2 - \frac{\gamma^2}{4}\right)Q$.
7. Krožna frekvenca je $\sqrt{125{,}7^2 - 50{,}3^2/4} \approx 123$ (v $\mathrm{s^{-1}}$).
8. (e) Ker je $m\dot q = pe^{-\gamma t}$, je ploščina v ravnini $(q, m\dot q)$ enaka ploščini v ravnini $(q, p)$, pomnoženi z $e^{-\gamma t}$. Razpolovi se v $\ln 2/50{,}3 \approx 0{,}0138\,\mathrm{s}$.
9. Odgovor: Liouvillov izrek velja za kanonična para $(q, p)$ in $(Q, P)$. Par $(q, m\dot q)$ tu ni kanoničen, saj je $\{q, m\dot q\} = e^{-\gamma t}$. Ploščina se razpolovi v $14\,\mathrm{ms}$, nihanje ima krožno frekvenco $123\,\mathrm{s^{-1}}$.

### Naloga 3

a) Iz definicije $H$ izpelji kanonični enačbi za eno prostostno stopnjo in navedi pogoj, ki ga potrebuješ. b) Natančno navedi in dokaži Liouvillov izrek za eno prostostno stopnjo. c) Izračunaj $\{\Gamma_x, \Gamma_y\}$ za $\boldsymbol\Gamma = \mathbf r \times \mathbf p$ in utemelji: če se ohranjata $\Gamma_x$ in $\Gamma_y$, se ohranja $\Gamma_z$. d) Utemelji, ali drži: »Vsaka zamenjava spremenljivk, ki ohrani ploščine v fazni ravnini, je kanonična.«

**Rešitev:**

1. a) Pogoj: zvezo $p = \frac{\partial L}{\partial\dot q}$ lahko razrešimo na $\dot q$. Iz $H = p\dot q - L$ je $\mathrm dH = \dot q\,\mathrm dp + p\,\mathrm d\dot q - \frac{\partial L}{\partial q}\mathrm dq - p\,\mathrm d\dot q - \frac{\partial L}{\partial t}\mathrm dt$.
2. Člena z $\mathrm d\dot q$ odpadeta, Lagrangeova enačba da $\frac{\partial L}{\partial q} = \dot p$. Primerjava s $\mathrm dH = \frac{\partial H}{\partial q}\mathrm dq + \frac{\partial H}{\partial p}\mathrm dp + \frac{\partial H}{\partial t}\mathrm dt$ da $\dot q = \frac{\partial H}{\partial p}$ in $\dot p = -\frac{\partial H}{\partial q}$.
3. b) Naj bo $H(q, p, t)$ dvakrat zvezno odvedljiva in $D(t)$ omejeno območje z gladkim robom, katerega točke se gibljejo po kanoničnih enačbah. Potem je njegova ploščina stalna. Odvod ploščine je pretok hitrosti skozi rob, po Gaussovem izreku enak $\iint_{D}\left(\frac{\partial\dot q}{\partial q} + \frac{\partial\dot p}{\partial p}\right)\mathrm dq\,\mathrm dp$. Integrand je razlika mešanih odvodov $H$, torej nič.
4. c) $\Gamma_x = yp_z - zp_y$ in $\Gamma_y = zp_x - xp_z$. Skupna konjugirana spremenljivka je le par $(z, p_z)$: $\frac{\partial\Gamma_x}{\partial z}\frac{\partial\Gamma_y}{\partial p_z} - \frac{\partial\Gamma_x}{\partial p_z}\frac{\partial\Gamma_y}{\partial z} = (-p_y)(-x) - yp_x = \Gamma_z$.
5. Po Poissonovem izreku je oklepaj ohranjenih količin ohranjen, torej se ohranja $\Gamma_z$.
6. d) Ne drži. Zamenjava $Q = q$, $P = -p$ ohrani ploščine, a je $\{Q, P\} = -1$. Potrebna je še ohranitev orientacije. Pri eni prostostni stopnji pogoj $\{Q, P\} = 1$ pomeni oboje hkrati.

## Drugače: Na sliki

Fazni prostor si predstavljaj kot reko, gledano z mostu. Vsaka točka gladine je eno možno stanje, tok pa pove, kam se to stanje pomika. Hamiltonova funkcija brez časa je kot zemljevid višin: tok teče **vzdolž** plastnic, ne navzdol po pobočju. Zato se $H$ ob gibanju ne spremeni.

Na vodo vržemo prgišče listja. Tok ga raztegne, zasuka in zvije v dolge pramene. Površina, ki jo pokriva, ostane enaka, ker voda ni stisljiva. To je Liouvillov izrek.

:::risba graf
opis: Plastnice Hamiltonove funkcije harmoničnega nihala v fazni ravnini, narisane z merili, pri katerih so krogi. Trije krogi s polmeri 1, 2 in 3 okoli izhodišča ustrezajo energijam v razmerju 1 proti 4 proti 9. Puščice kažejo, da se stanja gibljejo v smeri urinega kazalca.
x: -4 .. 4 | 1 | lega
y: -4 .. 4 | 1 | impulz
enako: da
krog: 0; 0 | 1 | modra
krog: 0; 0 | 2 | modra
krog: 0; 0 | 3 | modra debelo
puščica: -0,7; 3,3 -> 0,9; 3,3
puščica: 0,7; -3,3 -> -0,9; -3,3
podnapis: Pri nihalu na vzmeti stanja krožijo po plastnicah
:::

Pri nihalu na vzmeti so plastnice elipse, ki jih z izbiro meril spremenimo v kroge. Vsa stanja obkrožijo središče v enakem času, zato nihajni čas ni odvisen od amplitude. Pri nihalu na palici tiri dlje od središča potrebujejo več časa, tik ob separatrisi poljubno dolgo. Listje se tam zato zvije v spiralo.

Dušenje je odtok sredi reke. Listje se zbira ob njem in površina se manjša.

## Drugače: Uporaba v stroki

**Medicina in pospeševalniki.** Ploščina, ki jo curek zasede v ravnini lege in kota, se imenuje **emitanca** (pogosto jo delijo s $\pi$). Naprave jo navajajo kot podatek, ker je leče, ki prečnih smeri ne mešajo in ne spremenijo energije, ne morejo zmanjšati. Pri pospeševanju se zmanjšuje kot, ker vzdolžni impulz raste; ohranja se produkt z njim.

**Astronomija.** Gibanje planetov računajo s postopki, ki v vsakem koraku naredijo kanonično transformacijo (**simplektični** postopki). Energija pri njih niha okoli prave vrednosti in se tudi v zelo dolgih računih običajno ne odmika v eno smer.

**Statistika.** Pri določanju odmerkov zdravil je treba preiskati porazdelitve z veliko parametri. Postopek Hamiltonian Monte Carlo parametrom doda izmišljene impulze in po kanoničnih enačbah naredi dolge korake, ki jih zaradi skoraj ohranjene $H$ velik delež sprejme.

**Statistična fizika.** Liouvillov izrek je razlog, da za mero stanj vzamemo prostornino v prostoru leg in impulzov, ne leg in hitrosti v poljubnih koordinatah.

## Drugače: Bolj natančno

**Počasna sprememba.** Naj se $\omega$ v Primeru 3 s časom spreminja. Rodovna funkcija zdaj vsebuje čas, zato je

$$K = \omega P + \frac{\dot\omega}{2\omega}P\sin 2Q$$

$$\dot P = -\frac{\dot\omega}{\omega}P\cos 2Q$$

Če se $\omega$ v enem nihaju skoraj ne spremeni, se desna stran druge enačbe v povprečju skoraj izniči. Količina $P = E/\omega$ je **adiabatna invarianta**: če frekvenco počasi podvojimo, se podvoji tudi energija.

**Most h kvantni mehaniki.** Tri stvari iz te lekcije se tam vrnejo.

- Hamiltonova funkcija postane operator, ki določa časovni razvoj stanja.
- Vlogo Poissonovega oklepaja prevzame komutator: zvezi $\{x, p_x\} = 1$ ustreza $[\hat x, \hat p_x] = i\hbar$.
- Stanje ni več točka. V fazni ravnini mu v približku pripada ploščina velikosti Planckove konstante $h_P$. V Primeru 3 je takih celic $4{,}2 \cdot 10^7$, kar je približno število kvantnih stanj z manjšo energijo.

**Kje pogoji odpovejo.** Če $p = \frac{\partial L}{\partial\dot q}$ ni razrešljiva, na primer pri $L$, linearni v hitrosti, običajna Legendrova transformacija ne obstaja; potreben je Diracov postopek za sisteme z vezmi.

## Preveri se

? Graf kaže fazno trajektorijo uteži z maso $0{,}050\,\mathrm{kg}$ na vzmeti. Vodoravno je lega v centimetrih, navpično impulz v $10^{-3}\,\mathrm{kg\,m/s}$. Z grafa odčitaj polosi in izračunaj krožno frekvenco v $\mathrm{s^{-1}}$.
:::risba graf
opis: Fazna trajektorija je elipsa s središčem v izhodišču. Vodoravno os lege seka pri −4 in 4 centimetrih, navpično os impulza pri −12 in 12 tisočinkah kilogram metra na sekundo.
x: -6 .. 6 | 2 | lega [cm]
y: -16 .. 16 | 4 | impulz
f: 12*sqrt(1-(x/4)^2) | modra debelo | -4 .. 4
f: -12*sqrt(1-(x/4)^2) | modra debelo | -4 .. 4
:::
= 6,0 | 0,1
~ 0,06 | Lego si pustil v centimetrih; pretvori jo v metre.
~ 3 | Razdelil si le števili z osi in pozabil na maso ter enote.
~ 0,3 | Izračunal si $p_m/q_m$, to je $m\omega$; deli še z maso.
> Na elipsi je $p_m = m\omega q_m$, zato je $\omega = \dfrac{0{,}012}{0{,}050 \cdot 0{,}040} = 6{,}0\,\mathrm{s^{-1}}$.

? Curek ionov ima v najožjem mestu polovično širino $4{,}0\,\mathrm{mm}$ in polovični kot $3{,}0\,\mathrm{mrad}$. Naslednja naprava sprejme kote do $15\,\mathrm{mrad}$. Najmanj kolikšno polovično širino v milimetrih lahko dobiš z lečami, ne da bi izgubil ione? V fazni ravnini je curek elipsa, leče jo preslikajo v elipso. Energije ne spreminjajo in ne mešajo gibanj v obeh prečnih smereh.
= 0,8 | 0,02
~ 20 | Razmerje kotov si obrnil: večji kot dovoli ožji curek.
~ 4 | Ohranja se ploščina v fazni ravnini, ne širina curka.
~ 12 | To je ohranjeni produkt širine in kota; deli ga še z največjim kotom.
> Produkt je $4{,}0 \cdot 3{,}0 = 12\,\mathrm{mm\,mrad}$, zato je najmanjša polovična širina $12/15 = 0{,}8\,\mathrm{mm}$.

? Hamiltonova funkcija sistema ne vsebuje časa in je gladka. Zakaj se različni fazni trajektoriji ne moreta sekati?
- Ker imata različni energiji.
~ Dve trajektoriji imata lahko isto energijo, na primer vrtenje nihala v levo in v desno, pa se kljub temu ne sekata.
- Ker se ohranja ploščina oblaka stanj.
~ To je Liouvillov izrek. O križanju posameznih trajektorij ne odloča.
+ Ker točka določa celotno stanje, iz enega stanja pa gre gibanje naprej na en sam način.
- Ker je impulz enolična funkcija lege.
~ Pri isti legi je impulz lahko pozitiven ali negativen: nihalo gre skozi najnižjo točko v levo in v desno.
> Kanonične enačbe so prvega reda, začetna točka zato določi rešitev. V presečišču bi imeli dve različni rešitvi z istim začetkom.

? Neki sistem ima Hamiltonovo funkcijo $H = \dfrac{p^2}{2m} + up$, kjer je $u$ stalna hitrost. Kaj je $p$, izraženo s hitrostjo $\dot q$?
- $p = m\dot q$
~ To velja, če je $H = \frac{p^2}{2m} + V(q)$. Hitrost izračunaj iz $\dot q = \frac{\partial H}{\partial p}$.
+ $p = m(\dot q - u)$
- $p = m(\dot q + u)$
~ Iz $\dot q = \frac{p}{m} + u$ si $u$ prenesel z napačnim predznakom.
- $p = -m\dot q$
~ Minus nastopa v enačbi za $\dot p$, ne v enačbi za $\dot q$.
> Prva kanonična enačba da $\dot q = \frac{p}{m} + u$. Impulz je tu gibalna količina glede na opazovalca, ki se giblje s hitrostjo $u$.

? Pri katerem od teh sistemov se ploščina oblaka stanj v ravnini $(q, m\dot q)$ s časom zmanjšuje?
- Pri utežeh na vzmeteh, ki jim opazovalec počasi spreminja togost.
~ $H$ tu vsebuje čas in energija se spreminja, a Liouvillov izrek časa ne prepoveduje.
- Pri protonih, ki v praznem prostoru letijo naravnost.
~ Oblak se nagne in podaljša, njegova ploščina pa ostane enaka.
+ Pri membranah slušalk, ki po istem sunku izzvenijo zaradi zračnega upora.
- Pri nihalih, ki se vrtijo čez vrh.
~ Trajektorije niso sklenjene, sile pa imajo potencial; ploščina se ohranja.
> Upor, sorazmeren s hitrostjo, naredi divergenco toka negativno. Vsa stanja se bližajo mirovanju, oblak se skrči proti eni točki.

:::simboli
H | Hamiltonova funkcija | H = \sum_jp_j\dot q_j - L | J | izražena z legami in impulzi
L | Lagrangeova funkcija | L = T - V | J
T | kinetična energija | | J
V | potencialna energija | | J
E | energija, vrednost $H$ na trajektoriji | | J
K | nova Hamiltonova funkcija | K = H + \frac{\partial F}{\partial t} | J
n | število prostostnih stopenj | | –
j, k | zaporedni številki koordinat | | –
q, q_j | posplošena koordinata | | | dolžina, kot ali kaj drugega
p, p_j | posplošeni impulz | p_j = \frac{\partial L}{\partial\dot q_j} |
\dot q, \dot q_j | posplošena hitrost | \dot q_j = \frac{\partial H}{\partial p_j} |
\dot p_j | časovni odvod impulza | \dot p_j = -\frac{\partial H}{\partial q_j} |
Q, Q_j | nova koordinata | |
P, P_j | novi impulz | |
\dot Q_j | časovni odvod nove koordinate | \dot Q_j = \frac{\partial K}{\partial P_j} |
\dot P | časovni odvod novega impulza | |
F | rodovna funkcija starih in novih koordinat | | J\,s
F_2 | rodovna funkcija starih koordinat in novih impulzov | | J\,s
f, g | količini, odvisni od stanja in časa | | | $g$ je pri nihalu težni pospešek
t | čas | | s
m | masa | | kg
l | dolžina nihala | | m
\theta | kot od navpičnice | | rad
\omega | krožna frekvenca ali kotna hitrost | | s^{-1}
\dot\omega | hitrost spreminjanja krožne frekvence | | s^{-2}
\omega_c | kotna hitrost kroženja v magnetnem polju | \omega_c = \frac{\lvert e\rvert B}{m} | s^{-1}
\omega_0 | krožna frekvenca brez dušenja | | s^{-1}
\nu | frekvenca | \nu = \frac{\omega}{2\pi} | Hz
\gamma | koeficient dušenja | | s^{-1}
r | razdalja od osi | | m
\dot r | hitrost glede na cevko | | m/s
r_i | krajevni vektor telesa $i$ | | m
\Gamma | vrtilna količina | \boldsymbol\Gamma = \mathbf r \times \mathbf p | kg\,m^2/s
e | naboj delca | | A\,s | lahko je negativen
\phi | električni potencial | | V
A | vektorski potencial | | V\,s/m
B | gostota magnetnega polja | | T
v | hitrost delca | | m/s
x | lega delca prečno na curek, v Nalogi 1 razdalja od osi | | m
x_0 | koordinata središča kroga | x_0 = \frac{p_y}{eB} | m
p_x, p_y | komponenti posplošenega impulza | | kg\,m/s
x' | kot smeri glede na os curka | | rad
x_1, x_2 | legi pred prostim letom in po njem | | m
d | razdalja prostega leta | | m | v $\mathrm dt$: znak za odvajanje
b | ukrivljenost žice | | m^{-1}
:::

<<RACUN
vrednost: 3000*2*pi/60 | 314.16
vrednost: 100*pi*sqrt(0.1^2-0.05^2) | 27.207
vrednost: acosh(2)/(100*pi) | 0.004192
vrednost: 0.0001*(100*pi)^2*0.0075 | 0.07402
vrednost: 1.602*1.2/1.6744 | 1.1481
vrednost: 1.602*1.2*10^8/1.6744/(2*pi)/10^6 | 18.273
vrednost: sqrt(2*1.6744*1.762*10) | 7.6815
vrednost: sqrt(2*1.6744*1.7622*0.1)/(1.602*1.2) | 0.39960
odvod: m*w*q^2*cot(Q)/2 | q | m*w*q*cot(Q)
odvod: m*w*q^2*cot(Q)/2 | Q | -m*w*q^2/(2*sin(Q)^2)
vrednost: 2*pi*0.15 | 0.94248
vrednost: 1.381*300/100 | 4.143
vrednost: sqrt(2*4.143*10^4/3.24) | 159.92
vrednost: sqrt(2*4.143/3.24)/0.9425 | 1.6967
vrednost: 2*pi*4.143/0.9425 | 27.62
vrednost: 2.762*10/6.626 | 4.168
enako: 2*5/0.5 | 20
enako: 2*0.5*2*5 | 10
vrednost: 10*pi | 31.416
vrednost: 100*11/938.8 | 1.172
vrednost: sqrt(2^2+5^2) | 5.385
vrednost: sqrt(0.5^2+20^2) | 20.006
vrednost: sqrt(9.81*5) | 7.0036
vrednost: sqrt(9.81*5-25) | 4.9041
vrednost: 2*pi/sqrt(9.81*5-25) | 1.2812
vrednost: 0.2*sqrt(9.81*5-25) | 0.98082
enako: 0.02*25*0.2^2 | 0.02
vrednost: sqrt(125.7^2-50.3^2/4) | 123.16
vrednost: log(2)/50.3 | 0.01378
enako: 0.012/(0.05*0.04) | 6
enako: 4*3/15 | 0.8
>>
