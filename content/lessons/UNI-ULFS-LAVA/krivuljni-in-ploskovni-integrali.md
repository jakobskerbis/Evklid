---
stanje: osnutek
avtor: AI
---

## Zakaj se tega učimo

Elektrikar s **tokovnimi kleščami** izmeri tok v vodniku, ne da bi vodnik prerezal ali se ga sploh dotaknil. Klešče sklene okoli žice in odčita ampere. Presenetljivo je, kaj na rezultat *ne* vpliva: žica je lahko na sredini klešč ali tik ob robu, čeljusti so lahko okrogle ali oglate, odčitek je (pri idealnih kleščah) enak. Če klešče zapreš *poleg* žice, pokažejo nič, čeprav je tudi tam magnetno polje.

Še bolj nenavadno je to: magnetno polje ima zunaj žice povsod rotor nič. Seštevek polja vzdolž zanke okoli žice pa ni nič. Kako lahko polje, ki se nikjer na zanki ne vrtinči, po celi zanki vseeno »zakroži«?

Odgovor je v tem, da klešče ne merijo polja v točki, ampak njegov **krivuljni integral**. Enako velja za delo, ki ga opravi robotska roka na svoji poti. Koliko vode teče skozi rešetko v kanalu ali koliko toplote zapusti vroč valj, pa pove **ploskovni integral**. Dva izreka, Gaussov in Stokesov, take integrale po robu povežeta z divergenco in rotorjem v notranjosti. Potrebuješ odvod vektorske funkcije, dvojni in trojni integral ter gradient, divergenco in rotor.

## Razlaga

**1. En poskus, dve poti.** V okrogli posodi se olje enakomerno vrti in potiska majhno kroglico s silo $\vec F(x, y) = (-y, x)$ (v newtonih, koordinati v metrih). Kroglico počasi premaknemo iz točke $A(1, 0)$ v točko $B(0, 1)$, prvič po četrtini krožnice, drugič naravnost. Koliko dela opravi sila olja?

:::risba skica
opis: Točki A(1, 0) in B(0, 1) povezujeta dve poti: četrtina krožnice s polmerom 1 (polna črta, delo 1,57 J) in daljica (črtkana črta, delo 1 J). Puščici kažeta silo olja, ki je pravokotna na zveznico z izhodiščem.
območje: -0,4; -0,3 .. 2; 1,7
enota: 130
puščica: 0; 0 -> 1,6; 0 | x | pod | siva
puščica: 0; 0 -> 0; 1,55 | y | levo | siva
črta: 1; 0 -> 0,966; 0,259 -> 0,866; 0,5 -> 0,707; 0,707 -> 0,5; 0,866 -> 0,259; 0,966 -> 0; 1 | modra debelo
črta: 1; 0 -> 0; 1 | oranžna črtkano debelo
puščica: 0,707; 0,707 -> 0,424; 0,99 | F | nad | zelena
puščica: 1; 0 -> 1; 0,4 | F | desno | zelena
točka: 1; 0 | A | pod
točka: 0; 1 | B | levo
napis: 0,98; 0,75 | lok: 1,57 J | desno
napis: 0,42; 0,32 | daljica: 1 J | sredina
podnapis: Ista začetna in končna točka, različno delo
:::

Pot razdelimo na kratke premike $\Delta\vec r$. Na vsakem je delo približno $\vec F \cdot \Delta\vec r$. Če položaj opišemo s parametrom $t$, je $\Delta\vec r \approx \dot{\vec r}(t)\,\Delta t$, vsota pa preide v navaden integral.

- *Lok:* $\vec r(t) = (\cos t, \sin t)$, $0 \leq t \leq \frac{\pi}{2}$, in $\dot{\vec r} = (-\sin t, \cos t)$. Zato je $\vec F \cdot \dot{\vec r} = \sin^2 t + \cos^2 t = 1$ in delo $\int_0^{\pi/2} 1\,dt = \frac{\pi}{2} \approx 1{,}57\,\mathrm{J}$.
- *Daljica:* $\vec r(t) = (1 - t, t)$, $0 \leq t \leq 1$, in $\dot{\vec r} = (-1, 1)$. Zato je $\vec F \cdot \dot{\vec r} = t + (1 - t) = 1$ in delo $\int_0^1 1\,dt = 1\,\mathrm{J}$.

Delo je odvisno od poti. Pri teži se to ne zgodi nikoli. Kaj loči ti dve sili, bo jasno v 3. točki.

**2. Krivuljni integral.** Zdaj isti postopek zapišemo za poljubno pot.

**Definicija.** Krivulja $C$ je **gladka**, če ima parametrizacijo $\vec r\colon [a, b] \to \mathbb R^3$ razreda $C^1$ z $\dot{\vec r}(t) \neq \vec 0$. Naj bo $f$ zvezno skalarno, $\vec F = (P, Q, R)$ pa zvezno vektorsko polje na $C$. **Krivuljni integral skalarnega polja** je

$$\int_C f\,ds = \int_a^b f(\vec r(t))\,|\dot{\vec r}(t)|\,dt,$$

**krivuljni integral vektorskega polja** pa

$$\int_C \vec F \cdot d\vec r = \int_a^b \vec F(\vec r(t)) \cdot \dot{\vec r}(t)\,dt.$$

Drugega pišemo tudi $\int_C P\,dx + Q\,dy + R\,dz$. Če je $\vec F$ sila, je to njeno **delo**. Pri odsekoma gladki krivulji integrale po gladkih kosih seštejemo.

Prvi integral da pri $f = 1$ dolžino krivulje, pri dolžinski gostoti pa maso žice. Vrednosti obeh integralov nista odvisni od izbrane parametrizacije. Razlikujeta se pri **orientaciji**: če krivuljo prehodimo v nasprotni smeri, se integral vektorskega polja pomnoži z $-1$, integral skalarnega polja pa ostane enak (dolžina poti nima smeri).

Integral po sklenjeni krivulji pišemo $\oint_C \vec F \cdot d\vec r$ in ga imenujemo **cirkulacija** polja. Prav to merijo tokovne klešče.

*Hitro preverjanje:* koliko dela opravi sila olja, če gre kroglica po loku od $B$ nazaj do $A$? Odgovor: $-\frac{\pi}{2}\,\mathrm{J}$.

**3. Kdaj pot ni pomembna.** Spomni se: polje je potencialno, če je $\vec F = \nabla\varphi$.

**Izrek (o potencialu).** Naj bo $\varphi$ razreda $C^1$ na odprti množici $D$ in $C$ odsekoma gladka krivulja v $D$ od točke $A$ do točke $B$. Potem je

$$\int_C \nabla\varphi \cdot d\vec r = \varphi(B) - \varphi(A).$$

**Dokaz.** Za gladko krivuljo je po verižnem pravilu $\nabla\varphi(\vec r(t)) \cdot \dot{\vec r}(t) = \frac{d}{dt}\varphi(\vec r(t))$. Integral tega odvoda od $a$ do $b$ je $\varphi(\vec r(b)) - \varphi(\vec r(a))$. Pri odsekoma gladki krivulji se vmesne vrednosti paroma odštejejo. $\square$

**Izrek (enakovredni pogoji).** Za zvezno polje $\vec F$ na odprti množici $D$, v kateri lahko vsaki dve točki povežemo s krivuljo, je enakovredno:

1. $\vec F$ ima na $D$ potencial;
2. $\int_C \vec F \cdot d\vec r$ je odvisen le od začetne in končne točke krivulje $C$ v $D$;
3. $\oint_C \vec F \cdot d\vec r = 0$ za vsako sklenjeno krivuljo $C$ v $D$.

**Dokaz.** (1 ⇒ 3) Pri sklenjeni krivulji je $A = B$, zato je razlika potencialov nič. (3 ⇒ 2) Dve poti od $A$ do $B$, prva naprej in druga nazaj, tvorita sklenjeno krivuljo; ker je njen integral nič, sta integrala po obeh poteh enaka. (2 ⇒ 1) Izberemo $A$ in definiramo $\varphi(\vec r) = \int_A^{\vec r} \vec F \cdot d\vec r$. Pot do točke $(x + h, y, z)$ naj gre skozi $(x, y, z)$ in nato po daljici v smeri osi $x$. Tedaj je $\frac{\varphi(x + h, y, z) - \varphi(x, y, z)}{h} = \frac1h\int_x^{x+h} P(u, y, z)\,du$, kar gre zaradi zveznosti proti $P(x, y, z)$. Torej je $\varphi_x = P$, enako za $y$ in $z$. $\square$

Sila olja ima $Q_x - P_y = 1 - (-1) = 2 \neq 0$, zato ni potencialna. Na spodnjem grafu jo preizkusi še na drugih poteh.

:::risba graf
opis: Pot od točke (1, 0) do točke (−1, 0) po paraboli y = b(1 − x²). Izbrano je b = {b}, delo sile F = (−y, x) je {8*b/3:.2} J. V aplikaciji drsnik spreminja višino loka b; pri b = 0 je pot ravna in delo 0.
x: -1,5 .. 1,5 | 0,5 | x
y: -0,5 .. 2,5 | 0,5 | y
drsnik: b | 0 .. 2 | 0,1 | 1 | višina loka b
f: b*(1-x^2) | modra debelo | -1 .. 1
točka: 1; 0 | začetek | pod
točka: -1; 0 | konec | pod
napis: 0; 2,3 | delo = {8*b/3:.2} J | sredina
podnapis: Višji lok objame večjo ploščino, zato je delo večje
:::

:::premisli
Pot po loku nadaljujemo po osi $x$ nazaj do začetka, da nastane sklenjena zanka. Na osi $x$ sila olja ne opravi dela. Zakaj je potem delo ravno dvakratnik ploščine, ki jo zanka objame?
---
Rotor je povsod enak $2$: vsak košček ploščine prispeva k cirkulaciji dvakrat svojo ploščino. Pod parabolo je ploščina $\frac{4b}{3}$, delo pa $\frac{8b}{3}$. To je Greenova formula iz 5. točke.
:::

**4. Ploskovni integral in pretok.** Skozi okvir s ploščino $S$ teče voda s hitrostjo $\vec v$. Če stoji okvir pravokotno na tok, gre skozenj vsako sekundo prostornina $|\vec v|S$. Če ga nagnemo, šteje le komponenta hitrosti v smeri normale, torej $\vec v \cdot \vec n\,S$. Okvir, vzporeden s tokom, ne ujame ničesar. Ukrivljeno ploskev razdelimo na majhne, skoraj ravne koščke in prispevke seštejemo.

**Definicija.** Ploskev $\Sigma$ je **gladka**, če ima parametrizacijo $\vec r(u, v)$, $(u, v) \in D$, razreda $C^1$ z $\vec r_u \times \vec r_v \neq \vec 0$. Vektor $\vec r_u \times \vec r_v$ je pravokoten na ploskev, njegova dolžina pa je faktor, s katerim se poveča ploščina: $dS = |\vec r_u \times \vec r_v|\,du\,dv$. Zato je za zvezno polje $f$

$$\iint_\Sigma f\,dS = \iint_D f(\vec r(u, v))\,|\vec r_u \times \vec r_v|\,du\,dv.$$

Ploskev je **orientabilna**, če lahko na njej zvezno izberemo enotsko normalo $\vec n$; izbira ene od obeh možnosti je **orientacija**. (Möbiusov trak orientacije nima.) **Pretok** zveznega polja $\vec F$ skozi orientirano ploskev je

$$\iint_\Sigma \vec F \cdot d\vec S = \iint_\Sigma \vec F \cdot \vec n\,dS = \iint_D \vec F \cdot (\vec r_u \times \vec r_v)\,du\,dv,$$

če $\vec r_u \times \vec r_v$ kaže v smeri $\vec n$; sicer rezultatu spremenimo predznak.

Najpogostejši primer je graf $z = g(x, y)$. S parametroma $x$, $y$ dobimo normalo, ki kaže navzgor:

$$\vec r_x \times \vec r_y = (-g_x, -g_y, 1).$$

| integral | računamo | pomen |
|---|---|---|
| $\int_C f\,ds$ | z $\lvert\dot{\vec r}\rvert\,dt$ | dolžina, masa žice |
| $\int_C \vec F \cdot d\vec r$ | z $\dot{\vec r}\,dt$ | delo, cirkulacija |
| $\iint_\Sigma f\,dS$ | z $\lvert\vec r_u \times \vec r_v\rvert\,du\,dv$ | površina, masa lupine |
| $\iint_\Sigma \vec F \cdot d\vec S$ | z $\vec r_u \times \vec r_v\,du\,dv$ | pretok |

**5. Od roba v notranjost: Greenova in Stokesova formula.** Vzemimo pravokotnik $[a, b] \times [c, d]$ in ravninsko polje $(P, Q)$ razreda $C^1$. Obkrožimo ga v nasprotni smeri urinega kazalca. Desna in leva stranica skupaj prispevata

$$\int_c^d \left(Q(b, y) - Q(a, y)\right)dy = \int_c^d\!\int_a^b Q_x\,dx\,dy,$$

spodnja in zgornja pa $\int_a^b \left(P(x, c) - P(x, d)\right)dx = -\int_a^b\!\int_c^d P_y\,dy\,dx$. Uporabili smo le osnovni izrek integralskega računa. Cirkulacija po robu je torej dvojni integral funkcije $Q_x - P_y$.

Ko dva pravokotnika staknemo, po skupni stranici potujemo enkrat gor in enkrat dol. Prispevka se izničita in ostane samo zunanji rob.

:::risba skica
opis: Dva sosednja pravokotnika, vsak obkrožen v nasprotni smeri urinega kazalca. Na skupni stranici kažeta puščici v nasprotni smeri, zato se prispevka izničita. Ostane le obhod po zunanjem robu.
območje: -0,3; -0,5 .. 6,3; 3,5
enota: 48
pravokotnik: 0; 0 .. 3; 3 | siva
pravokotnik: 3; 0 .. 6; 3 | siva
puščica: 0,5; 0,25 -> 2,4; 0,25 | | modra
puščica: 2,7; 0,5 -> 2,7; 2,5 | | modra debelo
puščica: 2,4; 2,75 -> 0,5; 2,75 | | modra
puščica: 0,3; 2,5 -> 0,3; 0,5 | | modra
puščica: 3,6; 0,25 -> 5,5; 0,25 | | oranžna
puščica: 5,7; 0,5 -> 5,7; 2,5 | | oranžna
puščica: 5,5; 2,75 -> 3,6; 2,75 | | oranžna
puščica: 3,3; 2,5 -> 3,3; 0,5 | | oranžna debelo
napis: 1,5; 1,5 | rot F · n | sredina
napis: 4,5; 1,5 | rot F · n | sredina
podnapis: Na skupni stranici se prispevka izničita
:::

**Izrek (Greenova formula).** Naj bo $D \subset \mathbb R^2$ omejeno območje z odsekoma gladkim robom $\partial D$, orientiranim tako, da je $D$ na levi, in naj bosta $P$, $Q$ razreda $C^1$ na odprti množici, ki vsebuje $D$ in rob. Potem je

$$\oint_{\partial D} P\,dx + Q\,dy = \iint_D (Q_x - P_y)\,dx\,dy.$$

Enako zlaganje koščkov deluje na ukrivljeni ploskvi v prostoru; vlogo $Q_x - P_y$ prevzame komponenta rotorja v smeri normale.

**Izrek (Stokes).** Naj bo $\Sigma$ odsekoma gladka orientirana ploskev z odsekoma gladkim sklenjenim robom $\partial\Sigma$ in $\vec F$ razreda $C^1$ na odprti množici, ki vsebuje $\Sigma$. Če sta orientaciji usklajeni po pravilu desne roke (palec kaže v smeri $\vec n$, prsti v smeri obhoda roba), je

$$\oint_{\partial\Sigma} \vec F \cdot d\vec r = \iint_\Sigma \operatorname{rot}\vec F \cdot d\vec S.$$

**Posledica 1.** Dve ploskvi z istim, enako orientiranim robom imata enak pretok rotorja. Izbereš tisto, ki je za račun lažja.

**Posledica 2.** Območje $D$ je **enostavno povezano**, če je povezano in lahko vsako sklenjeno krivuljo v njem zvezno skrčimo v točko, ne da bi zapustili $D$. Na takem območju je polje razreda $C^1$ z $\operatorname{rot}\vec F = \vec 0$ potencialno: krivulja omeji ploskev v $D$, po Stokesu je cirkulacija nič, nato uporabimo pogoj 3 iz 3. točke.

Zdaj znamo razložiti klešče. Prostor brez žice *ni* enostavno povezan, saj zanke okoli žice ne moremo skrčiti. Vsaka ploskev, napeta na zanko, seka žico, in tam teče tok. Klešče zato izmerijo tok skozi zanko, ne glede na njeno obliko.

**6. Gaussov izrek.** Pri pretoku iz telesa velja podobno: kar teče iz enega koščka v sosednjega, se na skupni steni izniči. Ostane pretok skozi zunanjo površino.

**Izrek (Gauss).** Naj bo $V \subset \mathbb R^3$ omejeno telo z odsekoma gladkim robom $\partial V$, orientiranim z **zunanjo** normalo, in $\vec F$ razreda $C^1$ na odprti množici, ki vsebuje $V$ in rob. Potem je

$$\iint_{\partial V} \vec F \cdot d\vec S = \iiint_V \operatorname{div}\vec F\,dV.$$

**Dokaz za člen z $R$.** Naj telo leži med grafoma: $V = \{(x, y) \in D,\; g_1(x, y) \leq z \leq g_2(x, y)\}$. Tedaj je $\iiint_V R_z\,dV = \iint_D \left(R(x, y, g_2) - R(x, y, g_1)\right)dx\,dy$. Na zgornji ploskvi je zunanja normala $(-g_{2x}, -g_{2y}, 1)$, na spodnji nasprotna $(g_{1x}, g_{1y}, -1)$, na navpičnem plašču pa nima komponente $z$. Desna stran je zato ravno pretok polja $(0, 0, R)$ skozi $\partial V$. Enako obravnavamo $P$ in $Q$; bolj zapleteno telo razrežemo na take kose. $\square$

Če izrek uporabimo na majhni krogli in delimo z njeno prostornino, dobimo pomen divergence, ki smo ga prej le povedali: pretok navzven na enoto prostornine.

:::premisli
Skozi zaprto mrežasto kletko v reki voda teče nemoteno, $\operatorname{div}\vec v = 0$. Kletko zamenjamo z dvakrat večjo in jo še zasukamo. Kaj se zgodi s skupnim pretokom skozi njeno površino in zakaj?
---
Ostane nič. Po Gaussovem izreku je skupni pretok $\iiint_V 0\,dV = 0$ za vsako obliko in lego. Skozi eno stran priteče natanko toliko vode, kot je skozi druge odteče.
:::

## Rešeni primeri

### Primer 1: delo pri gibu robotske roke (lažji)

Prijemalo robota nosi breme z maso $2{,}0\,\mathrm{kg}$. Vzmetni mehanizem ga vleče proti navpični osi robota s silo $-k(x, y, 0)$, kjer je $k = 200\,\mathrm{N/m}$. Prijemalo gre naravnost iz točke $A(0{,}1;\,0;\,0)$ v točko $B(0{,}3;\,0{,}4;\,0{,}5)$ (metri, os $z$ navpično navzgor). Koliko dela opravita teža in vzmet skupaj? Vzemi $g = 9{,}81\,\mathrm{m/s^2}$.

**Podatki:** $m = 2{,}0\,\mathrm{kg}$, $k = 200\,\mathrm{N/m}$, $A(0{,}1;\,0;\,0)$, $B(0{,}3;\,0{,}4;\,0{,}5)$, $g = 9{,}81\,\mathrm{m/s^2}$
**Iščemo:** delo $W$ sile $\vec F = (-kx, -ky, -mg)$

:::formula
$W = \int_a^b \vec F(\vec r(t)) \cdot \dot{\vec r}(t)\,dt$; za preizkus $W = \varphi(B) - \varphi(A)$
:::

**Rešitev:**

1. Daljico parametriziramo z $\vec r(t) = A + t(B - A) = (0{,}1 + 0{,}2t;\; 0{,}4t;\; 0{,}5t)$, $0 \leq t \leq 1$. Odvod je $\dot{\vec r} = (0{,}2;\; 0{,}4;\; 0{,}5)$.
2. Vzmet: $-200\left((0{,}1 + 0{,}2t) \cdot 0{,}2 + 0{,}4t \cdot 0{,}4\right) = -200(0{,}02 + 0{,}2t) = -4 - 40t$.
3. Teža: $mg = 2 \cdot 9{,}81 = 19{,}62\,\mathrm{N}$, skalarni produkt je $-19{,}62 \cdot 0{,}5 = -9{,}81$.
4. Integriramo po $t$ od $0$ do $1$: vzmet da $-4 - 20 = -24\,\mathrm{J}$, teža $-9{,}81\,\mathrm{J}$.
5. Preizkus: polje ima potencial $\varphi = -\frac{k}{2}(x^2 + y^2) - mgz$. V $A$ je $-100 \cdot 0{,}01 = -1\,\mathrm{J}$, v $B$ pa $-100 \cdot 0{,}25 - 9{,}81 = -34{,}81\,\mathrm{J}$. Razlika je $-33{,}81\,\mathrm{J}$, kar se ujema.
6. Odgovor: sili opravita $W = -33{,}8\,\mathrm{J}$. Motorji morajo pri počasnem gibu dodati $33{,}8\,\mathrm{J}$, in to po katerikoli poti od $A$ do $B$.

### Primer 2: pretok skozi poševno rešetko v kanalu

Kanal pravokotnega prereza je širok $4\,\mathrm{m}$, voda je globoka $1{,}5\,\mathrm{m}$. Meritve hitrosti (v $\mathrm{m/s}$) opiše polje $\vec v = \left(1{,}2\left(1 - \frac{y^2}{4}\right)\sqrt{\frac{z}{1{,}5}},\, 0,\, 0\right)$, kjer je $y \in [-2, 2]$ razdalja od sredine in $z \in [0;\,1{,}5]$ višina nad dnom. Rešetka, ki lovi plavje, je nagnjena za $45^\circ$ in leži v ravnini $x = z$. Kolikšen je pretok $\Phi$ skozi rešetko (hidrologi mu pravijo tudi pretok vodotoka, v $\mathrm{m^3/s}$) in kolikšna je povprečna hitrost v prečnem prerezu?

**Podatki:** širina $4\,\mathrm{m}$, globina $1{,}5\,\mathrm{m}$, $\vec v = (v_x, 0, 0)$ kot zgoraj, rešetka $x = z$
**Iščemo:** pretok $\Phi$ in povprečno hitrost $\bar v$

:::formula
$\Phi = \iint_D \vec v \cdot (\vec r_y \times \vec r_z)\,dy\,dz$, $\bar v = \frac{\Phi}{S}$, kjer je $S$ ploščina prečnega prereza
:::

**Rešitev:**

1. Rešetka: $\vec r(y, z) = (z, y, z)$. Odvoda sta $\vec r_y = (0, 1, 0)$ in $\vec r_z = (1, 0, 1)$.
2. Normala: $\vec r_y \times \vec r_z = (1, 0, -1)$. Prva komponenta je pozitivna, torej kaže v smeri toka.
3. Skalarni produkt je $\vec v \cdot (1, 0, -1) = v_x$. Nagib se je izgubil: rešetka je sicer $\sqrt 2$-krat večja od prereza, a jo tok zadeva poševno.
4. Integral razpade na produkt. Po širini: $\int_{-2}^{2}\left(1 - \frac{y^2}{4}\right)dy = 4 - \frac{4}{3} = \frac{8}{3}$. Po globini: $\int_0^{1{,}5}\sqrt{\frac{z}{1{,}5}}\,dz = \frac23 \cdot 1{,}5 = 1$.
5. Pretok: $\Phi = 1{,}2 \cdot \frac83 \cdot 1 = 3{,}2\,\mathrm{m^3/s}$.
6. Prečni prerez ima ploščino $S = 4 \cdot 1{,}5 = 6\,\mathrm{m^2}$, zato je $\bar v = \frac{3{,}2}{6} = 0{,}53\,\mathrm{m/s}$.
7. Odgovor: skozi rešetko teče $3{,}2\,\mathrm{m^3/s}$, enako kot skozi navpični prerez; povprečna hitrost je $0{,}53\,\mathrm{m/s}$, manj kot polovica največje.

### Primer 3: tok v vodniku iz magnetnega polja (raven izpita)

V dolgem valjastem vodniku s polmerom $2\,\mathrm{mm}$ je jakost magnetnega polja (v $\mathrm{A/mm}$, koordinate v $\mathrm{mm}$)

$$\vec H = 2\left(1 - \frac{x^2 + y^2}{8}\right)(-y,\, x,\, 0).$$

Po Amperovem zakonu je gostota toka $\vec J = \operatorname{rot}\vec H$. Krivulja $C$ je presek valja $x^2 + y^2 = 1$ z ravnino $z = x$, orientirana v nasprotni smeri urinega kazalca, gledano z vrha osi $z$. Izračunaj $\vec J$, nato cirkulacijo $\vec H$ po $C$ s Stokesovim izrekom in še neposredno. Kolikšen tok teče po celem vodniku?

**Podatki:** $\vec H$ kot zgoraj, polmer vodnika $2\,\mathrm{mm}$, $C$: $x^2 + y^2 = 1$, $z = x$
**Iščemo:** $\vec J$, $\oint_C \vec H \cdot d\vec r$ na dva načina, celotni tok $I$

:::formula
$\operatorname{rot}\vec H = (R_y - Q_z,\; P_z - R_x,\; Q_x - P_y)$; $\oint_{\partial\Sigma}\vec H \cdot d\vec r = \iint_\Sigma \operatorname{rot}\vec H \cdot d\vec S$
:::

**Rešitev:**

1. Komponenti sta $P = -2y + \frac{y(x^2 + y^2)}{4}$ in $Q = 2x - \frac{x(x^2 + y^2)}{4}$. Od $z$ nista odvisni in $R = 0$, zato ima rotor samo tretjo komponento.
2. $Q_x = 2 - \frac{3x^2 + y^2}{4}$ in $P_y = -2 + \frac{x^2 + 3y^2}{4}$. Torej je $J_z = Q_x - P_y = 4 - (x^2 + y^2)$ v $\mathrm{A/mm^2}$. Na osi je gostota toka $4\,\mathrm{A/mm^2}$, na površini vodnika nič.
3. Za $\Sigma$ vzamemo kos ravnine $z = x$ nad krogom $x^2 + y^2 \leq 1$. Normala navzgor je $(-1, 0, 1)$ in je po pravilu desne roke usklajena s $C$. Zato je $\vec J \cdot (-1, 0, 1) = 4 - (x^2 + y^2)$.
4. V polarnih koordinatah: $\oint_C \vec H \cdot d\vec r = \int_0^{2\pi}\!\int_0^1 (4 - \rho^2)\rho\,d\rho\,d\alpha = 2\pi\left(2 - \frac14\right) = \frac{7\pi}{2} \approx 11{,}0\,\mathrm{A}$.
5. Neposredno: $\vec r(t) = (\cos t, \sin t, \cos t)$, $0 \leq t \leq 2\pi$. Na $C$ je $\vec H = 2 \cdot \frac78(-\sin t, \cos t, 0)$ in $\vec H \cdot \dot{\vec r} = \frac74$. Integral je $\frac74 \cdot 2\pi = \frac{7\pi}{2}$, kot prej.
6. Celotni tok dobimo z integralom do polmera $2$: $I = 2\pi\left(2 \cdot 4 - \frac{16}{4}\right) = 8\pi \approx 25{,}1\,\mathrm{A}$.
7. Odgovor: $\vec J = (0, 0, 4 - x^2 - y^2)\,\mathrm{A/mm^2}$, zanka objame $11{,}0\,\mathrm{A}$, po vodniku teče $25{,}1\,\mathrm{A}$.

### Primer 4: zdaj ti – toplota iz vročega valja

Jeklen valj s polmerom $0{,}10\,\mathrm{m}$ in višino $0{,}20\,\mathrm{m}$ se segreva z električnim tokom. Gostota toplotnega toka v njem je $\vec q = (20x,\, 20y,\, 10z)$ (v $\mathrm{kW/m^2}$, koordinate v metrih, spodnja ploskev leži v ravnini $z = 0$, os valja je os $z$). Koliko toplote na sekundo zapusti valj in koliko od tega skozi plašč?

**Podatki:** polmer $0{,}10\,\mathrm{m}$, višina $0{,}20\,\mathrm{m}$, $\vec q = (20x,\, 20y,\, 10z)$
**Iščemo:** celotni toplotni tok $\Phi_{\mathrm{vse}}$ in tok skozi plašč $\Phi_{\mathrm{pl}}$

:::formula
$\iint_{\partial V}\vec q \cdot d\vec S = \iiint_V \operatorname{div}\vec q\,dV$
:::

**Rešitev:**

1. Divergenca je stalna: $\operatorname{div}\vec q = 20 + 20 + 10 = 50\,\mathrm{kW/m^3}$. Toliko toplote nastaja v vsakem kubičnem metru.
2. Prostornina valja je $\pi \cdot 0{,}10^2 \cdot 0{,}20 = 0{,}002\pi\,\mathrm{m^3}$, zato je $\Phi_{\mathrm{vse}} = 50 \cdot 0{,}002\pi = 0{,}1\pi\,\mathrm{kW} \approx 314\,\mathrm{W}$.
3. Skozi spodnjo ploskev ($z = 0$) ne teče nič, ker je tam $q_z = 0$.
4. Pretok skozi zgornjo ploskev in skozi plašč določi sam:

:::premisli
Kolikšen je pretok skozi zgornjo ploskev in koliko ostane za plašč?
---
Zgoraj je $q_z = 10 \cdot 0{,}20 = 2\,\mathrm{kW/m^2}$, ploščina $0{,}01\pi\,\mathrm{m^2}$, pretok $0{,}02\pi\,\mathrm{kW} \approx 63\,\mathrm{W}$. Za plašč ostane $\Phi_{\mathrm{pl}} = 0{,}1\pi - 0{,}02\pi = 0{,}08\pi\,\mathrm{kW} \approx 251\,\mathrm{W}$. Preizkus: na plašču je $\vec q \cdot \vec n = 20 \cdot 0{,}10 = 2\,\mathrm{kW/m^2}$, njegova ploščina je $0{,}04\pi\,\mathrm{m^2}$, produkt je $0{,}08\pi\,\mathrm{kW}$.
:::

## Pogoste napake

- **»Rotor je nič, torej je cirkulacija nič.«** To sledi samo, če lahko na krivuljo napneš ploskev, na kateri je polje povsod definirano in razreda $C^1$. Pri žici take ploskve ni. Najprej preveri območje, šele nato uporabi izrek.
- **Gaussov izrek na odprti ploskvi.** Polkrogelna lupina ali plašč valja nista rob telesa. Ploskev najprej zapri s pokrovom, izračunaj skupni pretok in nato odštej pretok skozi pokrov.
- **Izgubljena velikost normale.** Kdor pri pretoku vzame enotsko normalo in $du\,dv$, pozabi na faktor ploščine. V $\vec r_u \times \vec r_v$ sta smer in faktor že združena; vektorja ne normiraj.
- **Neusklajena orientacija.** Nasprotna smer obhoda spremeni predznak rezultata. Pri Stokesu vedno uporabi pravilo desne roke, pri Gaussu zunanjo normalo.
- **Delo iz začetne in končne točke pri nepotencialni sili.** Razlika potencialov velja le, če potencial obstaja. Pri sili olja ga ni, zato moraš integrirati po dejanski poti.

## Povzetek

- **Krivuljni integral** (delo): polje vstavimo v parametrizacijo in skalarno množimo z odvodom,
$$\int_C \vec F \cdot d\vec r = \int_a^b \vec F(\vec r(t)) \cdot \dot{\vec r}(t)\,dt.$$
- **Potencialno polje:** delo je $\varphi(B) - \varphi(A)$, po sklenjeni krivulji nič.
- **Pretok** skozi ploskev računamo z normalo $\vec r_u \times \vec r_v$, pri grafu $(-g_x, -g_y, 1)$.
- **Stokes:** cirkulacija po robu je pretok rotorja skozi ploskev (pravilo desne roke); v ravnini je to Greenova formula.
- **Gauss:** pretok skozi *zaprto* ploskev navzven je trojni integral divergence.
- **Pogoj:** polje mora biti razreda $C^1$ na vsej ploskvi oziroma v vsem telesu.

## Za izpit

Znati moraš povedati:

- definiciji krivuljnega integrala skalarnega in vektorskega polja ter vpliv orientacije,
- izrek o potencialu z dokazom in tri enakovredne pogoje za potencialnost,
- definicijo pretoka in normalo grafa funkcije,
- Greenovo formulo z dokazom za pravokotnik in Stokesov izrek z vsemi pogoji,
- Gaussov izrek z vsemi pogoji in dokazom za člen z $R$,
- zakaj $\operatorname{rot}\vec F = \vec 0$ zadošča za potencial le na enostavno povezanem območju.

### Naloga 1: sila vode na podvodno kupolo

Betonska kupola v obliki polkrogle s polmerom $2\,\mathrm{m}$ stoji na dnu jezera, globokega $10\,\mathrm{m}$, in je na dno zatesnjena, tako da pod njo ni vode. Tlak vode (brez zračnega tlaka) je $p = \rho g(10 - z)$, kjer je $z$ višina nad dnom, $\rho = 1000\,\mathrm{kg/m^3}$ in $g = 9{,}81\,\mathrm{m/s^2}$. Sila vode na košček površine je $-p\,\vec n\,dS$ ($\vec n$ je zunanja normala). (a) Z Gaussovim izrekom pokaži, da na telo s prostornino $V$, ki je *v celoti* obdano z vodo, deluje sila $\rho g V$ navzgor. (b) Izračunaj navpično silo na kupolo. (c) Preveri jo z neposrednim ploskovnim integralom.

**Rešitev:**

1. (a) Navpična komponenta sile je $F_z = -\iint_{\partial V} p\,n_z\,dS$, torej negativni pretok polja $(0, 0, p)$. Njegova divergenca je $p_z = -\rho g$.
2. Po Gaussu je $F_z = -\iiint_V (-\rho g)\,dV = \rho g V$. Vodoravni komponenti sta nič, ker je $p_x = p_y = 0$. To je Arhimedov zakon.
3. (b) Kupola sama ni zaprta ploskev. Zapremo jo s krogom $z = 0$; dobimo polkroglo s prostornino $V = \frac23\pi \cdot 2^3 = \frac{16\pi}{3} = 16{,}76\,\mathrm{m^3}$.
4. Če bi voda pritiskala na vso površino, bi bila sila $\rho g V$ navzgor. Od tega bi spodnji krog prispeval tlak na dnu krat ploščina, $\rho g \cdot 10 \cdot 4\pi = 40\pi\rho g$ navzgor. V resnici ta prispevek manjka.
5. Zato je $F_z = \rho g\left(\frac{16\pi}{3} - 40\pi\right) = -\frac{104\pi}{3}\rho g$.
6. S številkami: $\rho g = 9810\,\mathrm{N/m^3}$ in $\frac{104\pi}{3} = 108{,}9\,\mathrm{m^3}$, zato je $F_z \approx -1{,}07 \cdot 10^6\,\mathrm{N}$.
7. (c) S kotom $\vartheta$ od navpičnice je $z = 2\cos\vartheta$, $n_z = \cos\vartheta$ in $dS = 4\sin\vartheta\,d\vartheta\,d\alpha$. Torej je $F_z = -\rho g \cdot 8\pi\int_0^{\pi/2}(10 - 2\cos\vartheta)\cos\vartheta\sin\vartheta\,d\vartheta$.
8. Vrednost integrala je $10 \cdot \frac12 - 2 \cdot \frac13 = \frac{13}{3}$, zato je $F_z = -\frac{104\pi}{3}\rho g$, enako kot v točki 5.
9. Odgovor: voda pritiska kupolo ob dno s silo približno $1{,}07\,\mathrm{MN}$. Vzgona ni, ker voda ne pride pod kupolo.

### Naloga 2: ploščina parcele iz koordinat

(a) Natančno navedi Greenovo formulo in iz nje izpelji $S = \frac12\oint_{\partial D} x\,dy - y\,dx$. (b) Izpelji obrazec za ploščino mnogokotnika z oglišči $(x_i, y_i)$, naštetimi v nasprotni smeri urinega kazalca. (c) Geodet je izmeril lomne točke parcele (v metrih): $(0, 0)$, $(40, 0)$, $(50, 30)$, $(20, 45)$, $(-5, 25)$. Izračunaj ploščino.

**Rešitev:**

1. (a) Naj bo $D$ omejeno območje z odsekoma gladkim robom, ki ga obhodimo tako, da je $D$ na levi, in naj bosta $P$, $Q$ razreda $C^1$ na okolici $D$ z robom. Tedaj je $\oint_{\partial D} P\,dx + Q\,dy = \iint_D (Q_x - P_y)\,dx\,dy$.
2. Vzamemo $P = -\frac{y}{2}$ in $Q = \frac{x}{2}$. Potem je $Q_x - P_y = \frac12 + \frac12 = 1$, dvojni integral pa je ploščina $S$.
3. (b) Stranico od $(x_i, y_i)$ do $(x_{i+1}, y_{i+1})$ parametriziramo linearno: $x = x_i + t\,\Delta x$, $y = y_i + t\,\Delta y$, $0 \leq t \leq 1$.
4. Na njej je $x\,\Delta y - y\,\Delta x = x_i\,\Delta y - y_i\,\Delta x$, ker se člena s $t$ odštejeta. Ko vstavimo razliki koordinat, ostane $x_i y_{i+1} - x_{i+1} y_i$.
5. Seštejemo po vseh stranicah: $S = \frac12\sum_i (x_i y_{i+1} - x_{i+1} y_i)$, pri čemer zadnjemu oglišču sledi prvo.
6. (c) Prispevki po vrsti so: $0$; $40 \cdot 30 - 50 \cdot 0 = 1200$; $50 \cdot 45 - 20 \cdot 30 = 1650$; $20 \cdot 25 - (-5) \cdot 45 = 725$; $0$.
7. Vsota je $1200 + 1650 + 725 = 3575$, ploščina $S = \frac{3575}{2} = 1787{,}5\,\mathrm{m^2}$.
8. Odgovor: parcela meri $1787{,}5\,\mathrm{m^2}$. Dovolj so bile meritve na meji; notranjosti geodetu ni treba obhoditi.

### Naloga 3: naboj v zaprti ploskvi

Točkast naboj $e = 5{,}0\,\mathrm{nC}$ v izhodišču ustvarja električno polje $\vec E = \frac{e}{4\pi\varepsilon_0}\frac{\vec r}{r^3}$, kjer je $\varepsilon_0 = 8{,}854 \cdot 10^{-12}\,\mathrm{As/(Vm)}$. Zunaj izhodišča je $\operatorname{div}\vec E = 0$. (a) Izračunaj pretok $\vec E$ skozi sfero s polmerom $a$ in središčem v izhodišču. (b) Utemelji, ali je to v nasprotju z Gaussovim izrekom. (c) Dokaži, da je pretok enak skozi vsako zaprto gladko ploskev, ki objame naboj. (d) Kolikšen je pretok skozi eno ploskev kocke, ki ima naboj v središču?

**Rešitev:**

1. (a) Na sferi je $\vec n = \frac{\vec r}{a}$, zato je $\vec E \cdot \vec n = \frac{e}{4\pi\varepsilon_0 a^2}$ stalen. Pomnožimo s površino $4\pi a^2$ in dobimo $\Phi = \frac{e}{\varepsilon_0}$, neodvisno od $a$.
2. $\Phi = \frac{5{,}0 \cdot 10^{-9}}{8{,}854 \cdot 10^{-12}} = 565\,\mathrm{Vm}$.
3. (b) Ni v nasprotju. Izrek zahteva, da je polje razreda $C^1$ v *vsem* telesu, $\vec E$ pa v izhodišču ni definirano. Izreka na krogli ne smemo uporabiti.
4. (c) Naj ploskev $\Sigma$ objame naboj. Izberemo majhno sfero $\Sigma_a$ okoli izhodišča, ki cela leži znotraj $\Sigma$. V telesu med njima je polje razreda $C^1$ in $\operatorname{div}\vec E = 0$, zato je skupni pretok skozi rob tega telesa nič.
5. Rob sestavljata $\Sigma$ z zunanjo normalo in $\Sigma_a$ z normalo, ki kaže proti izhodišču. Pretok skozi $\Sigma$ minus pretok skozi $\Sigma_a$ navzven je torej nič, zato sta enaka: $\frac{e}{\varepsilon_0}$.
6. (d) Kocka je zaprta ploskev (ostre robove zajame odsekoma gladka oblika izreka). Šest ploskev ima zaradi simetrije enake pretoke, zato skozi eno teče $\frac{565}{6} = 94\,\mathrm{Vm}$.
7. Odgovor: pretok je $565\,\mathrm{Vm}$ skozi vsako ploskev okoli naboja in $94\,\mathrm{Vm}$ skozi eno ploskev kocke.

## Drugače: Z analogijo

Predstavljaj si trgovsko hišo z veliko sobami.

- **Gauss.** Koliko ljudi v eni minuti zapusti hišo? Lahko stojiš pri zunanjih vratih in šteješ izhode minus vhode. Lahko pa v vsaki sobi ugotoviš, za koliko več ljudi je odšlo iz nje, kot je vanjo prišlo, in sešteješ. Prehodi med sobami se izničijo: kdor zapusti eno sobo, vstopi v sosednjo.
- **Stokes.** Na mizi leži veliko zobnikov, ki se vsi vrtijo v levo. Kjer se dva dotikata, se gibljeta v nasprotnih smereh. Kot celota pa jermen okoli vseh zobnikov čuti vrtenje v levo. Jermen je rob, zobniki so rotor.
- **Potencial.** Višinska razlika med dvema kočama je enaka po vseh poteh. Število korakov ni. Prvo je razlika potencialov, drugo pravi krivuljni integral.

Primerjava s hišo ima mejo: ljudje so posamezni, polje pa je zvezno. Zato vsoto po sobah nadomesti integral divergence.

## Drugače: Uporaba v stroki

- **Elektrotehnika.** Tokovne klešče in tuljava Rogowskega merita cirkulacijo magnetnega polja in s tem tok. V Maxwellovih enačbah Gaussov in Stokesov izrek povezujeta integralni zapis, ki ga merimo, z diferencialnim, ki ga rešuje program.
- **Vodarstvo.** Pretok reke določijo tako, da prečni prerez razdelijo na navpične pasove, v vsakem izmerijo hitrost v nekaj globinah in seštejejo produkte hitrosti in ploščine. To je približek ploskovnega integrala.
- **Geodezija.** Planimeter izmeri ploščino lika na načrtu samo s sledenjem robu. Programi za zemljiški kataster računajo ploščine iz koordinat lomnih točk, oboje po Greenovi formuli.
- **Gradbeništvo.** Sila vode na ukrivljeno pregrado ali podvodni rov je ploskovni integral tlaka; z zapiranjem ploskve ga pogosto dobiš skoraj brez računanja.
- **Strojništvo in energetika.** Metoda končnih prostornin razdeli tekočino na celice in za vsako zapiše Gaussov izrek. Kar zapusti eno celico, vstopi v sosednjo, zato se masa in energija ohranjata.

## Drugače: Bolj natančno

**En sam izrek.** Osnovni izrek integralskega računa, izrek o potencialu, Greenova formula, Stokesov in Gaussov izrek imajo isto zgradbo: integral odvoda po območju je enak integralu po robu. V jeziku diferencialnih form je to $\int_M d\omega = \int_{\partial M}\omega$, kjer je $M$ orientirana mnogoterost z robom.

**Koliko tokov objame zanka?** Naj bo $\vec F = \left(\frac{-y}{x^2 + y^2}, \frac{x}{x^2 + y^2}, 0\right)$. Krajevno je to gradient polarnega kota. Po sklenjeni krivulji, ki osi $z$ ne seka, je zato cirkulacija celotna sprememba kota, $2\pi N$, kjer je $N$ **ovojno število**: kolikokrat krivulja obkroži os. Pri tuljavi z $N$ ovoji skozi klešče odčitek ravno zato naraste $N$-krat.

**Vektorski potencial.** Če je $\vec F = \operatorname{rot}\vec A$ z $\vec A$ razreda $C^2$, je pretok $\vec F$ skozi vsako zaprto ploskev nič, saj je $\operatorname{div}\operatorname{rot}\vec A = 0$ oziroma ploskev nima roba. Obrat velja na zvezdastih območjih (npr. na $\mathbb R^3$), na $\mathbb R^3$ brez točke pa ne. Polje naboja iz naloge 3 ima divergenco nič in pretok $\frac{e}{\varepsilon_0}$, zato vektorskega potenciala na celem tem območju nima.

## Preveri se

? Merilnik v prezračevalnem kanalu določi hitrost zraka $\vec v$ v točkah mreže $\Sigma$. Kaj pove $\iint_\Sigma \vec v \cdot d\vec S$?
- Povprečno hitrost zraka skozi mrežo.
~ Povprečje dobiš šele, ko integral deliš s ploščino. Enota integrala je $\mathrm{m^3/s}$, ne $\mathrm{m/s}$.
+ Prostornino zraka, ki v časovni enoti preide mrežo v smeri izbrane normale.
- Delo, ki ga zrak opravi pri prehodu skozi mrežo.
~ Delo je krivuljni integral sile po poti. Tu integriramo hitrost po ploskvi.
> Pretok sešteva $\vec v \cdot \vec n\,dS$: normalna komponenta hitrosti krat ploščina. Enota je $\mathrm{m/s} \cdot \mathrm{m^2} = \mathrm{m^3/s}$.

? Razvrsti sklenjene poti v vrtečem se olju s silo $\vec F = (-y, x)$ po delu te sile, od najmanjšega (tudi negativnega) do največjega.
1. krožnica s polmerom $1$, v smeri urinega kazalca
2. rob kvadrata s stranico $1$, v nasprotni smeri urinega kazalca
3. krožnica s polmerom $1$, v nasprotni smeri urinega kazalca
4. rob kvadrata s stranico $2$, v nasprotni smeri urinega kazalca
> Po Greenu je delo dvakrat ploščina, s predznakom orientacije: $-2\pi \approx -6{,}28$; $2$; $2\pi \approx 6{,}28$; $8$. Lega središča ni pomembna, ker je rotor povsod $2$.

? Pretok $\operatorname{rot}\vec F$ skozi raven krog je $5$. Krog zamenjamo s polkrogelno kapo, ki ima isti rob in usklajeno orientacijo; $\vec F$ je povsod razreda $C^1$. Kaj se zgodi s pretokom rotorja?
- Podvoji se, ker ima polkrogla dvakrat večjo površino kot krog.
~ Površina res postane dvakrat večja, a normala kaže v različne smeri. Pretok določa rob, ne površina.
+ Ostane $5$.
- Postane $0$, ker polkrogla objame prostor.
~ Nič bi bil pretok skozi *zaprto* ploskev, torej skozi kapo in krog skupaj. Kapa sama ima rob.
> Po Stokesovem izreku sta oba pretoka enaka cirkulaciji $\vec F$ po skupnem robu.

? Veter potiska dron s stalno silo $\vec F = (3, 2)\,\mathrm{N}$. Dron preleti pot na sliki od $A$ do $B$ (koordinate v metrih). Koliko dela opravi veter?
:::risba graf
opis: Lomljena pot drona od A(1, 1) navzgor do (1, 4), nato desno do (6, 4) in navzdol do B(6, 3).
x: 0 .. 7 | 1 | x
y: 0 .. 5 | 1 | y
črta: 1; 1 -> 1; 4 -> 6; 4 -> 6; 3 | modra debelo
točka: 1; 1 | A | pod
točka: 6; 3 | B | pod
:::
= 19 J | 0,1
~ 23 | Zadnji del poti gre navzdol, zato je tam delo $2 \cdot (-1) = -2$, ne $+2$.
~ 32,4 | Velikost sile si pomnožil z dolžino poti. Upoštevati moraš smer: skalarni produkt.
~ 24 | Seštel si koordinati končne točke namesto premika od $A$ do $B$.
> Stalna sila ima potencial $3x + 2y$, zato je delo odvisno le od premika $(5, 2)$: $3 \cdot 5 + 2 \cdot 2 = 19\,\mathrm{J}$.

? V reaktorju oblike kvadra s stranicami $1\,\mathrm{m}$, $2\,\mathrm{m}$ in $3\,\mathrm{m}$ (z robovi vzdolž koordinatnih osi) je gostota snovnega toka $\vec j = (2x + y,\; 3y - z,\; z + x^2)$ v $\mathrm{mol/(m^2\,s)}$. Koliko molov na sekundo teče skozi celotno površino navzven?
= 36 mol/s | 0,1
~ 6 | To je divergenca, torej tok iz enega kubičnega metra. Pomnoži jo še s prostornino.
~ 132 | Divergenco si pomnožil s površino kvadra ($22\,\mathrm{m^2}$) namesto s prostornino.
> $\operatorname{div}\vec j = 2 + 3 + 1 = 6$, prostornina je $6\,\mathrm{m^3}$, po Gaussu je pretok $6 \cdot 6 = 36\,\mathrm{mol/s}$.

:::simboli
\vec F | vektorsko polje (npr. sila) | \vec F = (P, Q, R) |
P, Q, R | komponente vektorskega polja | |
f | skalarno polje | |
C | orientirana krivulja | |
\vec r | krajevni vektor; parametrizacija krivulje ali ploskve | | m
\dot{\vec r} | odvod parametrizacije po parametru (tangentni vektor) | |
t | parameter krivulje | |
a, b | začetna in končna vrednost parametra | | | pri pravokotniku meji za $x$
c, d | meji pravokotnika za $y$ | |
s | dolžina krivulje | ds = |\dot{\vec r}|\,dt | m
\varphi | potencial polja | \nabla\varphi = \vec F |
\nabla | operator nabla | |
A, B | začetna in končna točka poti | |
x, y, z | koordinate | | m
\Sigma | orientirana ploskev | |
\partial\Sigma | rob ploskve | |
D | območje v ravnini | |
\partial D | rob ravninskega območja | |
V | telo oziroma njegova prostornina | | m^3
\partial V | rob telesa, orientiran z zunanjo normalo | |
\vec S | orientirani element ploskve | d\vec S = \vec n\,dS | m^2
S | ploščina oziroma površina | | m^2
\vec n | enotska normala | | – | dolžina 1
u, v | parametra ploskve | |
g | funkcija, katere graf je ploskev | z = g(x, y) | | v nalogah s silo težni pospešek
\operatorname{rot} | rotor vektorskega polja | |
\operatorname{div} | divergenca vektorskega polja | |
W | delo | W = \int_C \vec F \cdot d\vec r | J
\Phi | pretok skozi ploskev | \Phi = \iint_\Sigma \vec v \cdot d\vec S | | pri vodi v $\mathrm{m^3/s}$
\vec v | hitrost tekočine | | m/s
\bar v | povprečna hitrost v prerezu | \bar v = \frac{\Phi}{S} | m/s
\vec H | jakost magnetnega polja | | A/mm
\vec q | gostota toplotnega toka | | kW/m^2
:::

<<RACUN
integral: 1 | t | 0 | pi/2 | pi/2
integral: 2*b*x^2+b*(1-x^2) | x | -1 | 1 | 8*b/3
integral: -4-40*t | t | 0 | 1 | -24
vrednost: -24-2*9.81*0.5 | -33.81
integral: 1-y^2/4 | y | -2 | 2 | 8/3
integral: sqrt(z/1.5) | z | 0 | 1.5 | 1
vrednost: 1.2*8/3 | 3.2
vrednost: 3.2/6 | 0.53
odvod: 2*x-x*(x^2+y^2)/4 | x | 2-(3*x^2+y^2)/4
odvod: -2*y+y*(x^2+y^2)/4 | y | -2+(x^2+3*y^2)/4
integral: 2*pi*(4-r^2)*r | r | 0 | 1 | 7*pi/2
integral: 2*pi*(4-r^2)*r | r | 0 | 2 | 8*pi
vrednost: 50*pi*0.1^2*0.2*1000 | 314
vrednost: 0.08*pi*1000 | 251
integral: (10-2*cos(t))*cos(t)*sin(t) | t | 0 | pi/2 | 13/3
vrednost: 9810*(16*pi/3-40*pi) | -1.07*10^6
vrednost: (40*30-50*0+50*45-20*30+20*25+5*45)/2 | 1787.5
vrednost: 5*10^-9/(8.854*10^-12) | 565
vrednost: 565/6 | 94
vrednost: 3*5+2*2 | 19
vrednost: (2+3+1)*1*2*3 | 36
>>
