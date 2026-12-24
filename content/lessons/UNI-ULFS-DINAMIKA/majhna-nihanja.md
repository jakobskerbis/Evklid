---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V lakirnici visita na obesnem transporterju dva enaka kosa, vsak na svojem drogu. Povezuje ju mehka vzmet, ki preprečuje trke. Linija stoji. Delavec prvi kos odmakne za $4\,\mathrm{cm}$ in ga spusti, drugi miruje.

Kaj bo čez četrt minute? Večina napove, da bo prvi kos še vedno nihal, drugi pa se bo ob njem malo tresel. V resnici takrat prvi kos skoraj miruje, drugi pa niha s polnimi $4\,\mathrm{cm}$. Še četrt minute pozneje je spet obratno. Trenja nismo krivili: energija se ni izgubila, samo preselila se je.

Enako se energija seli med turbino in generatorjem na skupni gredi, med mačkom žerjava in bremenom ter med atomi v molekuli. Kdor pozna **lastne načine**, tako gibanje izračuna z nekaj kosinusi in ve, katerim frekvencam se mora stroj izogniti.

## Razlaga

**1. Trije poskusi.** Kosa imata maso $m = 10\,\mathrm{kg}$, droga sta lahka, dolga $l = 1{,}09\,\mathrm{m}$, vzmet ima koeficient $k = 6{,}2\,\mathrm{N/m}$. V ravnovesju droga visita navpično in vzmet ni napeta. Vodoravna odmika označimo z $x_1$ in $x_2$. Pri majhnem odmiku teža vleče kos nazaj s silo $\frac{mg}{l}x$, vzmet pa je raztegnjena za $x_2 - x_1$:

$$m\ddot x_1 = -\frac{mg}{l}x_1 + k(x_2 - x_1)$$

$$m\ddot x_2 = -\frac{mg}{l}x_2 - k(x_2 - x_1)$$

*Poskus 1: enaka odmika, $x_1 = x_2 = x$.* Vzmet se ne raztegne. Ostane $\ddot x = -\frac{g}{l}x$, torej navadno nihalo z $\omega_1 = \sqrt{g/l} = 3{,}0\,\mathrm{s^{-1}}$.

*Poskus 2: nasprotna odmika, $x_1 = x$, $x_2 = -x$.* Vzmet se spremeni za $2x$ in pomaga teži: $\ddot x = -\left(\frac{g}{l} + \frac{2k}{m}\right)x$. Dobimo

$$\omega_2 = \sqrt{\frac{g}{l} + \frac{2k}{m}}$$

$$\omega_2 = \sqrt{9{,}0 + 1{,}24}\,\mathrm{s^{-1}} = 3{,}2\,\mathrm{s^{-1}}$$

*Poskus 3: odmaknjen je le prvi kos, $(A, 0)$.* Ta začetek ni nobeden od prejšnjih, je pa njuna vsota: $(A, 0) = \frac A2(1, 1) + \frac A2(1, -1)$. Enačbi sta linearni, zato smemo sešteti tudi gibanji:

$$x_1 = \frac A2(\cos\omega_1t + \cos\omega_2t)$$

$$x_2 = \frac A2(\cos\omega_1t - \cos\omega_2t)$$

Vsoto in razliko kosinusov pretvorimo v produkt. V njem nastopata polovična razlika in polovična vsota obeh frekvenc, $0{,}1$ in $3{,}1$ (v $\mathrm{s^{-1}}$):

$$x_1 = A\cos(0{,}1\,t)\cos(3{,}1\,t)$$

$$x_2 = A\sin(0{,}1\,t)\sin(3{,}1\,t)$$

Hitro nihanje s $3{,}1\,\mathrm{s^{-1}}$ ima počasi spremenljivo amplitudo. Pojavu rečemo **utripanje**. Prvi kos obstane, ko je $0{,}1\,t = \frac\pi2$, torej pri $t = 15{,}7\,\mathrm{s}$.

:::risba graf
opis: Dva časovna poteka drug nad drugim, čas od 0 do 32 sekund. Zgoraj x₁: niha s polno amplitudo na začetku, amplituda pade na nič pri 15,7 sekunde in spet naraste. Spodaj x₂: začne pri nič, polno amplitudo ima pri 15,7 sekunde, nato upada.
x: 0 .. 32 | 8 | t [s]
y: -6 .. 6 | 3 | odmik
oznake: ne
oznakay: 3 | x_1
oznakay: -3 | x_2
oznakax: 15,7 | 15,7
oznakax: 31,4 | 31,4
f: 3 + 2*cos(3,1*x)*cos(0,1*x) | modra
f: -3 + 2*sin(3,1*x)*sin(0,1*x) | oranžna
črta: 15,7; -6 -> 15,7; 6 | siva črtkano
podnapis: Energija se seli s prvega kosa na drugega in nazaj.
:::

:::premisli
Vzmet zamenjamo z dvakrat mehkejšo. Napovej: ali bo drugi kos še dosegel polno amplitudo in ali bo to prej ali pozneje?
---
Polno amplitudo doseže, a pozneje. Razstavitev začetka na $(1, 1)$ in $(1, -1)$ je enaka, zato se prenese vsa energija. Frekvenci pa sta si bližje: $\omega_2 = \sqrt{9{,}62}\,\mathrm{s^{-1}} \approx 3{,}10\,\mathrm{s^{-1}}$, čas $\frac{\pi}{\omega_2 - \omega_1}$ se podaljša na približno $31\,\mathrm{s}$. Šibka vez prenos upočasni, ne prepreči ga.
:::

**2. Vzorec dobi ime.** Obstajata dve posebni razmerji odmikov, ki se med gibanjem ohranjata.

**Definicija.** **Lastni način** (normalni način) je gibanje, pri katerem vse koordinate nihajo z isto krožno frekvenco in gredo hkrati skozi ravnovesje: $\vec\eta(t) = \vec a\cos(\omega t - \delta)$. Številu $\omega$ rečemo **lastna krožna frekvenca**, vektorju $\vec a \neq \vec 0$ **lastni vektor** (oblika nihanja).

Oblika pove le razmerje amplitud. Velikost in fazo določi začetek gibanja.

Spodaj kosa odmakni po svoje. Poišči oba začetka, pri katerih se amplituda ne seli, nato poskusi še začetek, ki ni ne eden ne drugi, na primer $(4, 2)$.

:::skica sklopljeni-nihali/zacetek
opis: Interaktivna skica. Dva enaka kosa na drogovih povezuje vzmet s koeficientom 6,2 N/m; prvi je na začetku odmaknjen za 4 cm, drugi za 0. Deleža sočasnega in nasprotnega načina sta 2 cm, amplituda se v celoti preseli na drugi kos v 15,7 s. Učenec spreminja začetna odmika, čas in vzmet. Pri enakih ali nasprotno enakih odmikih ostane le en način in se amplitudi ne spreminjata.
:::

**3. Zakaj je blizu ravnovesja skoraj vse harmonično.** Naj lego sistema opisuje ena koordinata $q$, sile pa naj imajo potencialno energijo $V(q)$, ki je dvakrat zvezno odvedljiva. Ravnovesje $q_0$ je tam, kjer je $V'(q_0) = 0$. Pišimo $q = q_0 + \eta$ in razvijmo:

$$V(q_0 + \eta) \approx V(q_0) + \frac12V''(q_0)\,\eta^2$$

Linearni člen manjka, ker smo v ravnovesju. Ostane parabola, torej energija vzmeti s koeficientom $V''(q_0)$.

**Izrek (ena prostostna stopnja).** Naj bo $T = \frac12\mu(q)\dot q^2$ z gladko $\mu(q) > 0$ in naj velja $V'(q_0) = 0$, $V''(q_0) > 0$. Potem je linearizirano gibanje okrog $q_0$ harmonično s krožno frekvenco

$$\omega = \sqrt{\frac{V''(q_0)}{\mu(q_0)}}$$

**Izpeljava.** Energija $T + V$ se ohranja. Njen časovni odvod delimo z $\dot q$:

$$\mu(q)\ddot q + \frac12\mu'(q)\dot q^2 + V'(q) = 0$$

Vstavimo $q = q_0 + \eta$ in obdržimo le člene, linearne v $\eta$, $\dot\eta$, $\ddot\eta$. Srednji člen je drugega reda in odpade, $V'(q_0 + \eta) \approx V''(q_0)\eta$. Ostane $\mu(q_0)\ddot\eta + V''(q_0)\eta = 0$. $\blacksquare$

Če je $V''(q_0) < 0$, rešitve linearizirane enačbe vsebujejo $e^{\gamma t}$ z $\gamma > 0$: ravnovesje je nestabilno. Pri $V''(q_0) = 0$ kvadratni približek ne odloči ničesar.

**4. Več koordinat.** Odmike $\eta_1, \ldots, \eta_n$ od ravnovesja zložimo v vektor $\vec\eta$. Do drugega reda je

$$T = \frac12\dot{\vec\eta}^{\,T}M\dot{\vec\eta}$$

$$V = V_0 + \frac12\vec\eta^{\,T}K\vec\eta$$

Tu je $M$ **masna matrika**, izračunana v ravnovesju, $K$ pa **togostna matrika** z elementi $K_{ij} = \frac{\partial^2V}{\partial q_i\partial q_j}$ v ravnovesju. Obe sta simetrični. Zgornji indeks $T$ ob vektorju pomeni transponiranje, ne kinetične energije.

Enačbe gibanja dajo **Lagrangeeve enačbe**. Za $L = T - V$ in vsako koordinato velja

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot\eta_i} - \frac{\partial L}{\partial\eta_i} = 0$$

Za eno točko s kartezično koordinato $x$ je to $m\ddot x = -\frac{\partial V}{\partial x}$, Newtonov zakon. Prednost je v tem, da veljajo za poljubne koordinate, tudi kote. Z našima $T$ in $V$ dobimo

$$M\ddot{\vec\eta} + K\vec\eta = \vec 0$$

Nastavek $\vec\eta = \vec a\cos(\omega t - \delta)$ da **posplošeni problem lastnih vrednosti**:

$$(K - \omega^2M)\,\vec a = \vec 0$$

Neničelni $\vec a$ obstaja natanko tedaj, ko je

$$\det(K - \omega^2M) = 0$$

**Izrek (lastni načini).** Naj bosta $M$ in $K$ realni simetrični matriki $n \times n$, $M$ pozitivno definitna, $K$ pozitivno semidefinitna. (Pozitivno definitna pomeni $\vec a^{\,T}M\vec a > 0$ za vsak $\vec a \neq \vec 0$, pri semidefinitni je dovoljena tudi ničla.) Potem velja:

1. vse rešitve $\lambda = \omega^2$ so realne in $\lambda \geq 0$; če je $K$ pozitivno definitna (dovolj za stabilno ravnovesje), je $\lambda > 0$;
2. lastna vektorja $\vec a, \vec b$ z različnima $\lambda$ sta pravokotna glede na $M$: $\vec a^{\,T}M\vec b = 0$;
3. obstaja $n$ linearno neodvisnih, paroma $M$-pravokotnih lastnih vektorjev, in vsako gibanje je vsota lastnih načinov.

**Dokaz.** (1) Enačbo $K\vec a = \lambda M\vec a$ z leve pomnožimo s konjugirano transponiranim vektorjem $\vec a^{\,*}$:

$$\lambda = \frac{\vec a^{\,*}K\vec a}{\vec a^{\,*}M\vec a}$$

Matriki sta realni in simetrični, zato sta števec in imenovalec realna. Imenovalec je pozitiven, števec nenegativen (pri pozitivno definitni $K$ pozitiven).

(2) Naj bo $K\vec a = \lambda M\vec a$ in $K\vec b = \lambda'M\vec b$. Prvo pomnožimo z $\vec b^{\,T}$, drugo z $\vec a^{\,T}$. Zaradi simetrije sta levi strani enaki, prav tako $\vec b^{\,T}M\vec a = \vec a^{\,T}M\vec b$. Odštejemo: $(\lambda - \lambda')\,\vec a^{\,T}M\vec b = 0$, in ker je $\lambda \neq \lambda'$, je produkt nič.

(3) Ker je $M$ pozitivno definitna, obstaja simetrična pozitivno definitna $S$ z $S^2 = M$. Za $\vec c = S\vec a$ se problem glasi $S^{-1}KS^{-1}\vec c = \lambda\vec c$. Ta matrika je simetrična, zato ima po spektralnem izreku $n$ paroma pravokotnih lastnih vektorjev $\vec c_j$. Vektorji $\vec a_j = S^{-1}\vec c_j$ so baza in $\vec a_i^{\,T}M\vec a_j = \vec c_i^{\,T}\vec c_j = 0$ za $i \neq j$. Zapišemo $\vec\eta = \sum_jQ_j(t)\,\vec a_j$, vstavimo v enačbo gibanja in množimo z $\vec a_j^{\,T}$: ostane $\ddot Q_j + \omega_j^2Q_j = 0$. $\blacksquare$

Količine $Q_j$ so **normalne koordinate**: sklopljeni sistem v njih razpade na $n$ neodvisnih oscilatorjev. Če je $\omega_j = 0$, je $Q_j = A + Bt$: sistem se kot celota enakomerno premika ali vrti, vezi se ne napnejo.

**5. Amplitude iz začetka.** Splošno gibanje pri $\omega_j > 0$ je

$$\vec\eta(t) = \sum_j\vec a_j(A_j\cos\omega_jt + B_j\sin\omega_jt)$$

Zaradi pravokotnosti koeficientov ni treba iskati s sistemom enačb:

$$A_j = \frac{\vec a_j^{\,T}M\vec\eta(0)}{\vec a_j^{\,T}M\vec a_j}$$

Za $\omega_jB_j$ velja isti obrazec, le da namesto $\vec\eta(0)$ vstavimo začetno hitrost $\dot{\vec\eta}(0)$.

:::premisli
Vzmet med kosoma prestavimo z uteži na sredino drogov. Katera od obeh lastnih frekvenc se spremeni in v katero smer?
---
Samo $\omega_2$, in sicer se zmanjša. Pri sočasnem nihanju vzmet tudi na sredini ostane nenapeta. Pri nasprotnem se raztegne le za polovico prejšnjega, zato je njena energija štirikrat manjša: $\omega_2^2 = \frac gl + \frac{2k}{4m}$.
:::

## Rešeni primeri

### Primer 1: lebdeče prijemalo

Prijemalo z maso $2{,}0\,\mathrm{kg}$ lebdi nad magnetnim vodilom. Potencialna energija na višini $x$ je $V(x) = mgx + \frac Cx$, ravnovesna višina je $2{,}0\,\mathrm{cm}$. S kolikšno frekvenco zaniha po majhnem navpičnem sunku?

**Podatki:** $m = 2{,}0\,\mathrm{kg}$, $x_0 = 0{,}020\,\mathrm{m}$, $V(x) = mgx + \frac Cx$, $g = 9{,}81\,\mathrm{m/s^2}$
**Iščemo:** frekvenco $\nu$

:::formula
$V'(x_0) = 0$

$$\omega = \sqrt{\frac{V''(x_0)}{m}}$$

$$\nu = \frac{\omega}{2\pi}$$
:::

**Rešitev:**

1. Ravnovesje: $V' = mg - \frac{C}{x^2} = 0$, zato $C = mgx_0^2$. Neznano konstanto smo izrazili z izmerjeno višino.
2. Drugi odvod: $V''(x_0) = \frac{2C}{x_0^3} = \frac{2mg}{x_0}$. Je pozitiven, ravnovesje je stabilno.
3. Vstavimo podatke:

   $$\omega^2 = \frac{2g}{x_0}$$

   $$\omega^2 = \frac{2 \cdot 9{,}81}{0{,}020}\,\mathrm{s^{-2}} = 981\,\mathrm{s^{-2}}$$

   Torej je $\omega = 31{,}3\,\mathrm{s^{-1}}$.
4. Odgovor: $\nu = \frac{\omega}{2\pi} \approx 5{,}0\,\mathrm{Hz}$. Masa se je krajšala, ker smo podali višino.

### Primer 2: turbina in generator

Rotorja turbine ($J_1 = 300\,\mathrm{kg\,m^2}$) in generatorja ($J_2 = 200\,\mathrm{kg\,m^2}$) povezuje lahka gred s torzijsko togostjo $\kappa = 4{,}8 \cdot 10^6\,\mathrm{N\,m/rad}$. Poišči lastna načina sukanja.

**Podatki:** $J_1 = 300\,\mathrm{kg\,m^2}$, $J_2 = 200\,\mathrm{kg\,m^2}$, $\kappa = 4{,}8 \cdot 10^6\,\mathrm{N\,m/rad}$
**Iščemo:** $\omega_1$, $\omega_2$ in razmerji zasukov

:::formula
$T = \frac12J_1\dot\varphi_1^2 + \frac12J_2\dot\varphi_2^2$, $\quad V = \frac12\kappa(\varphi_2 - \varphi_1)^2$, $\quad\det(K - \omega^2M) = 0$
:::

**Rešitev:**

1. Matriki sta

   $$M = \begin{pmatrix}J_1&0\\0&J_2\end{pmatrix}$$

   $$K = \begin{pmatrix}\kappa&-\kappa\\-\kappa&\kappa\end{pmatrix}$$

2. Determinanta da enačbo

   $$(\kappa - \omega^2J_1)(\kappa - \omega^2J_2) - \kappa^2 = 0$$

   Uredimo jo v enačbo

   $$\omega^2\left[\omega^2J_1J_2 - \kappa(J_1 + J_2)\right] = 0$$

3. Prva rešitev je $\omega_1 = 0$ z $\varphi_1 = \varphi_2$: gred se vrti kot togo telo, kar je običajno obratovanje.
4. Druga rešitev:

   $$\omega_2^2 = \kappa\left(\frac1{J_1} + \frac1{J_2}\right) = 40\,000\,\mathrm{s^{-2}}$$

   Torej je $\omega_2 = 200\,\mathrm{s^{-1}}$.
5. Iz prve vrstice: $\frac{\varphi_2}{\varphi_1} = \frac{\kappa - \omega_2^2J_1}{\kappa} = -\frac{J_1}{J_2} = -1{,}5$. Lažji rotor niha z večjim zasukom v nasprotno smer; skupna vrtilna količina nihanja je nič.
6. Odgovor: poleg enakomernega vrtenja obstaja torzijsko nihanje s frekvenco $\frac{200}{2\pi}\,\mathrm{Hz} \approx 31{,}8\,\mathrm{Hz}$. Motnji s to frekvenco se mora obratovanje izogniti.

### Primer 3: breme na žerjavu (izpitna raven)

Maček žerjava z maso $m_1 = 200\,\mathrm{kg}$ se brez trenja giblje po vodoravni tirnici in je na okvir vezan z vzmetjo $k = 900\,\mathrm{N/m}$. Na njem visi breme $m = 100\,\mathrm{kg}$ na lahki vrvi dolžine $l = 2{,}18\,\mathrm{m}$. Naj bo $x$ odmik mačka, $s = l\varphi$ pa odmik bremena glede na mačka. Sistem spustimo iz mirovanja pri $x = 0$, $s = 0{,}30\,\mathrm{m}$. Določi lastna načina in gibanje.

**Podatki:** $m_1 = 200\,\mathrm{kg}$, $m = 100\,\mathrm{kg}$, $k = 900\,\mathrm{N/m}$, $l = 2{,}18\,\mathrm{m}$, $x(0) = 0$, $s(0) = 0{,}30\,\mathrm{m}$, začetni hitrosti sta $0$
**Iščemo:** $\omega_1$, $\omega_2$, oblike, $x(t)$ in $s(t)$

:::formula
$T = \frac12m_1\dot x^2 + \frac12m(\dot x + \dot s)^2$, $\quad V = \frac12kx^2 + \frac12\frac{mg}{l}s^2$
:::

**Rešitev:**

1. Vodoravna hitrost bremena je pri majhnem kotu $\dot x + l\dot\varphi = \dot x + \dot s$. Navpična je drugega reda, zato v $T$ prispeva šele člene četrtega reda. V energiji teže je $1 - \cos\varphi \approx \frac12\varphi^2$, od tod drugi člen v $V$.
2. Razmerje $\frac gl = \frac{9{,}81}{2{,}18}\,\mathrm{s^{-2}} = 4{,}5\,\mathrm{s^{-2}}$, zato je $\frac{mg}{l} = 450\,\mathrm{N/m}$. Matriki (v kg in N/m):

   $$M = \begin{pmatrix}300&100\\100&100\end{pmatrix}$$

   $$K = \begin{pmatrix}900&0\\0&450\end{pmatrix}$$

3. Z $\lambda = \omega^2$ dobimo enačbo

   $$(9 - 3\lambda)(4{,}5 - \lambda) - \lambda^2 = 0$$

   Pri tem smo vso determinanto že delili z $10^4$. Uredimo enačbo:

   $$2\lambda^2 - 22{,}5\lambda + 40{,}5 = 0$$

4. Rešitvi sta $\lambda_1 = 2{,}25\,\mathrm{s^{-2}}$ in $\lambda_2 = 9\,\mathrm{s^{-2}}$, torej $\omega_1 = 1{,}5\,\mathrm{s^{-1}}$ in $\omega_2 = 3{,}0\,\mathrm{s^{-1}}$.
5. Druga vrstica sistema pove $(4{,}5 - \lambda)s = \lambda x$. Za $\lambda_1$ je $s = x$, oblika $(1, 1)$. Za $\lambda_2$ je $s = -2x$, oblika $(1, -2)$.
6. Preizkus pravokotnosti: $M(1, -2)^T = (100, -100)^T$, skalarni produkt z $(1, 1)$ je $0$. Navaden skalarni produkt oblik ni nič, zato ga za preizkus ne smemo vzeti.
7. Začetek: iz $a + b = 0$ in $a - 2b = 0{,}30\,\mathrm{m}$ sledi $a = 0{,}10\,\mathrm{m}$, $b = -0{,}10\,\mathrm{m}$. Sinusnih členov ni, ker sistem miruje.
8. Odgovor (v metrih, $t$ v sekundah):

   $$x = 0{,}10\cos1{,}5t - 0{,}10\cos3t$$

   $$s = 0{,}10\cos1{,}5t + 0{,}20\cos3t$$

   Največji kot je $\frac{0{,}30}{2{,}18}\,\mathrm{rad} \approx 7{,}9^\circ$, zato je približek majhnih odmikov upravičen.

### Primer 4: zdaj ti

Dva enaka kosa na transporterju povezuje neznana vzmet. Pri sočasnem nihanju izmerimo nihajni čas $2{,}00\,\mathrm{s}$, pri nasprotnem $1{,}90\,\mathrm{s}$. Odmaknemo samo prvega in ga spustimo. Čez koliko časa prvič obstane?

**Podatki:** $T_1 = 2{,}00\,\mathrm{s}$, $T_2 = 1{,}90\,\mathrm{s}$
**Iščemo:** čas $t_p$ do prvega popolnega prenosa

:::formula
$x_1 = A\cos\left(\dfrac{\omega_2 - \omega_1}{2}t\right)\cos\left(\dfrac{\omega_1 + \omega_2}{2}t\right)$
:::

**Rešitev:**

1. Amplituda je nič, ko je $\frac{\omega_2 - \omega_1}{2}t_p = \frac\pi2$, torej $t_p = \frac{\pi}{\omega_2 - \omega_1}$.
2. Vstavi $\omega = \frac{2\pi}{T}$ in dokončaj:

:::premisli
Izrazi $t_p$ s $T_1$ in $T_2$ ter izračunaj vrednost.
---
$$t_p = \frac{T_1T_2}{2(T_1 - T_2)}$$

$$t_p = \frac{2{,}00 \cdot 1{,}90}{2 \cdot 0{,}10}\,\mathrm{s} = 19\,\mathrm{s}$$

Prvi kos prvič obstane po približno $19\,\mathrm{s}$.
:::

## Pogoste napake

- **»Vsako telo ima svojo lastno frekvenco.«** Lastna frekvenca pripada obliki gibanja celega sistema. Če odmaknemo le prvi kos, se prebudita oba načina in gibanje ni preprost kosinus.
- **Vzmet raztegnjena za $x$ namesto za $2x$.** Pri nasprotnem nihanju se premakneta oba konca. Zato je $\omega_2^2 = \frac gl + \frac{2k}{m}$, ne $\frac gl + \frac km$. Raztezek vedno zapiši kot razliko odmikov.
- **Razvoj energije le do prvega reda.** Z $\cos\varphi \approx 1$ teža izgine iz $V$ in nihalo »nima« povratne sile. V energiji obdrži kvadratne člene: $1 - \cos\varphi \approx \frac12\varphi^2$.
- **Oblike preverjene z navadnim skalarnim produktom.** Kadar mase niso enake, velja $\vec a^{\,T}M\vec b = 0$. Račun $\vec a \cdot \vec b \neq 0$ zato ne pomeni napake.
- **Iz determinante beremo $\omega$ namesto $\omega^2$.** Neznanka polinoma je $\lambda = \omega^2$; na koncu koreni.

## Povzetek

- **Majhno nihanje** nastane, ko $V$ okrog stabilnega ravnovesja nadomestimo s kvadratnim približkom.
- Pri eni koordinati je

$$\omega = \sqrt{\frac{V''(q_0)}{\mu(q_0)}}$$

- **Lastni način**: vse koordinate nihajo z isto $\omega$ in v stalnem razmerju.
- Frekvence da enačba

$$\det(K - \omega^2M) = 0$$

- **Oblike** so paroma pravokotne glede na $M$: $\vec a^{\,T}M\vec b = 0$.
- Vsako majhno gibanje je **vsota lastnih načinov**; koeficiente določi začetek.
- **Enaki sklopljeni nihali**: $\omega_1^2 = \frac gl$ (sočasno) in $\omega_2^2 = \frac gl + \frac{2k}{m}$ (nasprotno).
- Šibka vez povzroči **utripanje**; čas prenosa je $\frac{\pi}{\omega_2 - \omega_1}$.

## Za izpit

Znati moraš povedati:

- definicijo lastnega načina, lastne frekvence in normalnih koordinat;
- kvadratni približek energije in izpeljavo $\omega$ za eno koordinato, s pogoji;
- kako iz $T$ in $V$ sestaviš $M$ in $K$ ter zakaj mora biti determinanta nič;
- izrek o lastnih načinih s pogoji ter dokaz realnosti in pravokotnosti;
- izpeljavo utripanja in časa prenosa energije;
- pomen lastne frekvence nič.

### Naloga 1

Dvodelna obesa na montažni liniji je dvojno nihalo: na lahki palici dolžine $l = 0{,}50\,\mathrm{m}$ visi utež $m$, na njej na enaki lahki palici še ena utež $m$. Kota $\varphi_1$ in $\varphi_2$ merimo od navpičnice. (a) Zapiši kvadratna približka $T$ in $V$. (b) Izpelji lastni frekvenci in obliki. (c) Sistem spustimo iz mirovanja pri $\varphi_1 = 0{,}10$, $\varphi_2 = 0$. Določi $\varphi_1(t)$ in $\varphi_2(t)$.

**Rešitev:**

1. (a) Vodoravni hitrosti sta $l\dot\varphi_1$ in $l(\dot\varphi_1 + \dot\varphi_2)$, zato je $T = \frac12ml^2\left[\dot\varphi_1^2 + (\dot\varphi_1 + \dot\varphi_2)^2\right]$.
2. Prva utež se dvigne za $\frac l2\varphi_1^2$, druga za $\frac l2(\varphi_1^2 + \varphi_2^2)$. Torej $V = \frac12mgl(2\varphi_1^2 + \varphi_2^2)$.
3. (b) Matriki sta

   $$M = ml^2\begin{pmatrix}2&1\\1&1\end{pmatrix}$$

   $$K = mgl\begin{pmatrix}2&0\\0&1\end{pmatrix}$$

4. Pišimo $\omega^2 = \beta\frac gl$. Determinanta da $2(1 - \beta)^2 - \beta^2 = 0$, kar je enačba $\beta^2 - 4\beta + 2 = 0$ z rešitvama $\beta = 2 \pm \sqrt2$.
5. Z $\frac gl = 19{,}62\,\mathrm{s^{-2}}$ je $\omega_1 = \sqrt{11{,}49}\,\mathrm{s^{-1}} \approx 3{,}39\,\mathrm{s^{-1}}$ in $\omega_2 = \sqrt{66{,}99}\,\mathrm{s^{-1}} \approx 8{,}18\,\mathrm{s^{-1}}$.
6. Druga vrstica: $(1 - \beta)\varphi_2 = \beta\varphi_1$. Za $\beta = 2 - \sqrt2$ je $\varphi_2 = \sqrt2\varphi_1$, za $\beta = 2 + \sqrt2$ pa $\varphi_2 = -\sqrt2\varphi_1$. V počasnem načinu se palici nagneta na isto stran, v hitrem na nasprotni.
7. (c) Iz $a + b = 0{,}10$ in $\sqrt2(a - b) = 0$ sledi $a = b = 0{,}05$.
8. Odgovor:

   $$\varphi_1 = 0{,}05(\cos\omega_1t + \cos\omega_2t)$$

   $$\varphi_2 = 0{,}05\sqrt2(\cos\omega_1t - \cos\omega_2t)$$

### Naloga 2

Trije vozički z masami $2\,\mathrm{kg}$, $1\,\mathrm{kg}$, $2\,\mathrm{kg}$ stojijo v vrsti na vodoravni progi brez trenja. Sosednja povezujeta enaki vzmeti $k = 200\,\mathrm{N/m}$. (a) Poišči lastne načine. (b) Prvi voziček s trkom v hipu dobi hitrost $1\,\mathrm{m/s}$, druga mirujeta. Določi $x_1(t)$.

**Rešitev:**

1. (a) Enačbe: $2\ddot x_1 = 200(x_2 - x_1)$, $\ddot x_2 = 200(x_1 - 2x_2 + x_3)$, $2\ddot x_3 = 200(x_2 - x_3)$.
2. Skupni premik $(1, 1, 1)$ vzmeti ne napne: $\omega_1 = 0$.
3. V obliki $(1, 0, -1)$ sili na srednji voziček v vsoti dasta nič, zato miruje. Prva enačba da $\omega_2^2 = 100\,\mathrm{s^{-2}}$, $\omega_2 = 10\,\mathrm{s^{-1}}$.
4. Tretja oblika je $M$-pravokotna na obe: $2a_1 - 2a_3 = 0$ in $2a_1 + a_2 + 2a_3 = 0$, torej $(1, -4, 1)$. Prva enačba: $-2\omega_3^2 = 200(-4 - 1)$, zato $\omega_3^2 = 500\,\mathrm{s^{-2}}$, $\omega_3 \approx 22{,}4\,\mathrm{s^{-1}}$.
5. (b) Hitrost $(1, 0, 0)$ razstavimo z obrazcem $\frac{\vec a^{\,T}M\vec v}{\vec a^{\,T}M\vec a}$. Imenovalci so $5$, $4$ in $20$, števec je vsakič $2$. Koeficienti so $0{,}4$; $0{,}5$ in $0{,}1$, njihova vsota je $1$, kot mora biti.
6. Pri $\omega = 0$ prispevek raste linearno, pri drugih hitrost delimo z $\omega$. Odgovor (v metrih, $t$ v sekundah):

   $$x_1 = 0{,}4t + y_2 + y_3$$

   Nihajna dela sta $y_2 = 0{,}05\sin10t$ in $y_3 = 0{,}0045\sin22{,}4t$.

   Težišče se giblje s hitrostjo $0{,}4\,\mathrm{m/s}$. Enako zgradbo načinov ima linearna molekula $\mathrm{CO_2}$ pri nihanju vzdolž osi.

### Naloga 3

(a) Natančno navedi izrek o frekvenci majhnega nihanja za eno koordinato. (b) Dokaži: pri več koordinatah je energija vsota energij lastnih načinov, brez mešanih členov. (c) Utemelji, ali je vsako gibanje sistema z dvema neničelnima lastnima frekvencama periodično.

**Rešitev:**

1. (a) Če je $T = \frac12\mu(q)\dot q^2$, $\mu$ gladka in pozitivna, $V'(q_0) = 0$ in $V''(q_0) > 0$, je linearizirano gibanje harmonično z $\omega^2 = \frac{V''(q_0)}{\mu(q_0)}$.
2. (b) Vstavimo $\vec\eta = \sum_jQ_j\vec a_j$. V $T$ nastopajo členi $\frac12\dot Q_i\dot Q_j\,\vec a_i^{\,T}M\vec a_j$. Za $i \neq j$ so nič zaradi $M$-pravokotnosti.
3. V $V$ nastopajo $\frac12Q_iQ_j\,\vec a_i^{\,T}K\vec a_j$. Ker je $K\vec a_j = \omega_j^2M\vec a_j$, so mešani členi prav tako nič.
4. Z $M_j = \vec a_j^{\,T}M\vec a_j$ ostane

   $$E = \sum_j\frac12M_j\left(\dot Q_j^2 + \omega_j^2Q_j^2\right)$$

   Vsak seštevek je energija enega oscilatorja in se ohranja posebej. $\blacksquare$
5. (c) Ne. Gibanje, ki vsebuje oba načina, se ponovi po času $\tau > 0$ le, če sta $\omega_1\tau$ in $\omega_2\tau$ večkratnika $2\pi$. To je mogoče natanko tedaj, ko je $\frac{\omega_1}{\omega_2}$ racionalno število. V primeru 3 je razmerje $\frac12$ in gibanje je periodično. Pri dvojnem nihalu je $\frac{\omega_2}{\omega_1} = \sqrt2 + 1$, zato se ne ponovi nikoli natanko.

## Drugače: Korak za korakom s številkami

Kosa iz začetka lekcije, vzmet pa pripeta na sredini drogov. Raztezek je $\frac{x_2 - x_1}{2}$, zato vzmet deluje, kot bi bila na utežeh s koeficientom $\frac k4 = 1{,}55\,\mathrm{N/m}$.

1. Enačbi delimo z $m = 10\,\mathrm{kg}$. Na diagonali stoji $9 + 0{,}155 = 9{,}155$, zunaj nje $-0{,}155$ (vse v $\mathrm{s^{-2}}$).
2. Determinanta: $(9{,}155 - \lambda)^2 = 0{,}155^2$.
3. Koren ima dva predznaka: $9{,}155 - \lambda = \pm0{,}155$. Dobimo $\lambda_1 = 9$ in $\lambda_2 = 9{,}31$.
4. Frekvenci: $\omega_1 = 3{,}000\,\mathrm{s^{-1}}$, $\omega_2 = 3{,}051\,\mathrm{s^{-1}}$.
5. Oblika za $\lambda_1$: $0{,}155x_1 - 0{,}155x_2 = 0$, torej $(1, 1)$. Za $\lambda_2$: $(1, -1)$.
6. Čas prenosa: $\frac{\pi}{0{,}0512}\,\mathrm s \approx 61\,\mathrm{s}$, približno štirikrat dlje kot prej.

## Drugače: Bolj natančno

**Dušenje.** Pri viskoznem trenju dobimo $M\ddot{\vec\eta} + D\dot{\vec\eta} + K\vec\eta = \vec 0$. Oblike ostanejo iste, kadar je $D = \alpha M + \beta K$ (Rayleighovo dušenje). V splošnem pa dušenje načine poveže med seboj in koordinate ne gredo več hkrati skozi ravnovesje.

**Vsiljeno nihanje.** Sila $\vec F\cos\Omega t$ vzbuja $j$-ti način sorazmerno z $\vec a_j^{\,T}\vec F$. Če je ta produkt nič, pri $\Omega = \omega_j$ resonance ni. Sila v vozlu oblike torej tega načina ne vzbudi.

**Meja približka.** Zanemarili smo višje člene. Pri nihalu z amplitudo $\varphi_0$ je pravi nihajni čas daljši za faktor približno $1 + \frac{\varphi_0^2}{16}$, kar je pri $0{,}14\,\mathrm{rad}$ (največji kot v primeru 3) le dobra desetinka odstotka.

## Drugače: Uporaba v stroki

- **Strojništvo.** Pri modalni analizi konstrukcijo vzbudijo z merilnim kladivom ali stresalnikom in s pospeškomeri izmerijo odziv. Iz njega določijo lastne frekvence in oblike ter jih primerjajo z računskim modelom.
- **Energetika.** Rotor vetrnice stolp vzbuja s frekvenco vrtenja in s frekvenco, s katero gredo lopatice mimo stolpa. Stolp zato načrtujejo tako, da njegova najnižja lastna frekvenca ni blizu nobeni od njiju.
- **Mehatronika.** Motor in robotska roka, ki ju povezuje podajen reduktor, sta sistem dveh vztrajnosti kot v primeru 2. Neničelna lastna frekvenca omejuje, kako hitro sme krmilnik popravljati lego, ne da bi roka zanihala.
- **Fizika molekul.** Pri $\mathrm{CO_2}$ simetrični vzdolžni način, pri katerem ogljik miruje, ne spreminja električnega dipolnega momenta, zato ne absorbira infrardeče svetlobe. Nesimetrični vzdolžni način jo absorbira. K učinku tople grede največ prispeva upogibni način, ki ga model samo z vzdolžnimi premiki ne zajame.

## Preveri se

? Katera trditev o lastnem načinu je pravilna?
- V lastnem načinu imajo vsa telesa enako amplitudo.
~ Enaka je frekvenca. Amplitude so v stalnem razmerju, ki je lahko tudi $1 : (-1{,}5)$ kot pri turbini in generatorju.
+ Vse koordinate nihajo z isto frekvenco in v stalnem razmerju.
- Lastno frekvenco določi začetni odmik.
~ Začetek določi le, koliko je katerega načina. Frekvence so odvisne od $M$ in $K$.
- Vsako telo niha s svojo lastno frekvenco.
~ Frekvenca pripada obliki gibanja celega sistema, ne posameznemu telesu.
> Lastni način je $\vec a\cos(\omega t - \delta)$: ena frekvenca, ena faza, stalna oblika $\vec a$.

? Graf kaže odmik prvega od dveh enakih, sklopljenih nihal; črtkana je ovojnica. Drugo nihalo je na začetku mirovalo. Z grafa odčitaj, kdaj prvo nihalo prvič obstane, in izračunaj $\omega_2 - \omega_1$ v $\mathrm{s^{-1}}$ na tri decimalke.
:::risba graf
opis: Odmik prvega nihala v odvisnosti od časa od 0 do 20 sekund. Amplituda je na začetku 1, pada po črtkani ovojnici, je nič pri 10 sekundah in nato naraste nazaj na 1 pri 20 sekundah.
x: 0 .. 20 | 5 | t [s]
y: -1,5 .. 1,5 | 1 | x₁
f: cos(3*x)*cos(0,15708*x) | modra
f: abs(cos(0,15708*x)) | siva črtkano
f: -abs(cos(0,15708*x)) | siva črtkano
:::
= 0,314 | 0,005
~ 0,628 | Uporabil si $\frac{2\pi}{t}$. Do prvega postanka ovojnica opravi le četrtino svoje periode, zato je $\omega_2 - \omega_1 = \frac{\pi}{t}$.
~ 0,157 | To je polovična razlika, torej frekvenca ovojnice $\frac{\omega_2 - \omega_1}{2}$.
> Prvo nihalo obstane pri $10\,\mathrm{s}$. Iz $\frac{\omega_2 - \omega_1}{2} \cdot 10\,\mathrm{s} = \frac\pi2$ sledi $\omega_2 - \omega_1 = \frac{\pi}{10}\,\mathrm{s^{-1}} \approx 0{,}314\,\mathrm{s^{-1}}$.

? Študent išče frekvenco nasprotnega nihanja dveh enakih kosov z vzmetjo med utežema. (1) Postavi $x_1 = x$, $x_2 = -x$. (2) Vzmet je raztegnjena za $x$, zato vleče s silo $kx$. (3) Zapiše $m\ddot x = -\frac{mg}{l}x - kx$. (4) Prebere $\omega^2 = \frac gl + \frac km$. Kje je prva napaka?
- V koraku 1.
~ Nasprotna odmika sta prav oblika $(1, -1)$, ki jo iščemo.
+ V koraku 2.
- V koraku 3.
~ Enačba pravilno sledi iz koraka 2; napaka je že v raztezku.
- V koraku 4.
~ Frekvenca je iz enačbe prebrana prav. Enačba ima napačno silo že od prej.
> Premakneta se oba konca, zato je sprememba dolžine $2x$ in sila $2kx$. Pravilno je $\omega^2 = \frac gl + \frac{2k}{m}$.

? Vzmet med kosoma iz razlage ($\omega_1 = 3{,}0\,\mathrm{s^{-1}}$, $\omega_2 = 3{,}2\,\mathrm{s^{-1}}$) zamenjamo s štirikrat bolj togo. Kako se novi frekvenci primerjata s prejšnjima?
- Obe se podvojita.
~ Vzmet ni edini vir povratne sile. Pri sočasnem nihanju sploh ne deluje, pri nasprotnem pa del prispeva teža.
- $\omega_1$ ostane enaka, $\omega_2$ se podvoji.
~ Štirikrat večji je le člen $\frac{2k}{m}$, člen $\frac gl$ ostane $9\,\mathrm{s^{-2}}$.
+ $\omega_1$ ostane enaka, $\omega_2$ naraste na približno $3{,}7\,\mathrm{s^{-1}}$.
> $\omega_2^2 = 9 + 4 \cdot 1{,}24 = 13{,}96$ (v $\mathrm{s^{-2}}$), koren je približno $3{,}74\,\mathrm{s^{-1}}$. Sočasno nihanje vzmeti ne napne.

? V elektrarni motilni navor gred iz primera 2 vzbuja prav s krožno frekvenco $200\,\mathrm{s^{-1}}$. Kateri ukrep lastno frekvenco premakne stran od motnje?
- Vztrajnostna momenta in togost gredi hkrati podvojimo.
~ V $\omega_2^2 = \kappa\left(\frac1{J_1} + \frac1{J_2}\right)$ se faktorja krajšata, frekvenca ostane $200\,\mathrm{s^{-1}}$.
- Zmanjšamo začetni zasuk med rotorjema.
~ Lastna frekvenca majhnih nihanj ni odvisna od amplitude.
+ Vgradimo gred z dvakrat večjo torzijsko togostjo.
> Nova frekvenca je $200\sqrt2\,\mathrm{s^{-1}} \approx 283\,\mathrm{s^{-1}}$, daleč od motnje.

<<RACUN
vrednost: 9.81/1.09 | 9.0
resi: (9+0.62-y)^2-0.62^2=0 | y | 9, 10.24
enako: (cos(3*t)+cos(3.2*t))/2 | cos(0.1*t)*cos(3.1*t)
enako: (cos(3*t)-cos(3.2*t))/2 | sin(0.1*t)*sin(3.1*t)
vrednost: pi/0.2 | 15.7
vrednost: pi/(sqrt(9.62)-3) | 30.9
odvod: a*x+c/x | x | a-c/x^2
vrednost: sqrt(2*9.81/0.020) | 31.3
vrednost: sqrt(981)/(2*pi) | 5.0
vrednost: sqrt(4.8*10^6*(1/300+1/200)) | 200
vrednost: 200/(2*pi) | 31.8
resi: (900-300*y)*(450-100*y)-(100*y)^2=0 | y | 9/4, 9
resi: a+b=0, a-2*b=3/10 | a, b | a=1/10, b=-1/10
vrednost: 0.30/2.18*180/pi | 7.9
vrednost: 2.00*1.90/(2*0.10) | 19
resi: y^2-4*y+2=0 | y | 2-sqrt(2), 2+sqrt(2)
vrednost: sqrt((2-sqrt(2))*19.62) | 3.39
vrednost: sqrt((2+sqrt(2))*19.62) | 8.18
resi: 2*a-2*c=0, 2*a+b+2*c=0, a=1 | a, b, c | a=1, b=-4, c=1
vrednost: 0.1/sqrt(500) | 0.0045
vrednost: pi/(sqrt(9.31)-3) | 61.3
vrednost: pi/10 | 0.314
vrednost: sqrt(9+4*1.24) | 3.74
vrednost: 200*sqrt(2) | 282.8
>>

:::simboli
m | masa kosa (bremena, uteži) | | kg
m_1 | masa mačka žerjava | | kg
g | težni pospešek | | m/s^2
l | dolžina nihala | | m
k | koeficient vzmeti | | N/m
x_1, x_2 | odmika teles od ravnovesja | | m
x | odmik (pri prijemalu višina) | | m
s | odmik bremena glede na mačka | s = l\varphi | m
A | začetna amplituda | | m
y_2, y_3 | nihajna dela odmika v Nalogi 2 | | m
t | čas | | s
t_p | čas do prvega popolnega prenosa | t_p = \frac{\pi}{\omega_2 - \omega_1} | s
T_1, T_2 | nihajna časa obeh načinov | T = \frac{2\pi}{\omega} | s
\omega_1, \omega_2 | lastni krožni frekvenci | | s^{-1}
\omega | krožna frekvenca | \omega = 2\pi\nu | s^{-1}
\omega_j | $j$-ta lastna krožna frekvenca | | s^{-1}
\nu | frekvenca | \nu = \frac{\omega}{2\pi} | Hz
\lambda | kvadrat lastne krožne frekvence | \lambda = \omega^2 | s^{-2}
q_0 | ravnovesna vrednost koordinate | V'(q_0) = 0 |
q | koordinata, ki opisuje lego | | | m ali rad
x_0 | ravnovesna višina | V'(x_0) = 0 | m
\eta | odmik od ravnovesja | \eta = q - q_0 |
\mu | koeficient v kinetični energiji (posplošena masa) | T = \frac12\mu\dot q^2 | | kg ali $\mathrm{kg\,m^2}$
V | potencialna energija | | J
V_0 | potencialna energija v ravnovesju | | J
T | kinetična energija | | J
L | Lagrangeeva funkcija | L = T - V | J
M | masna matrika | |
K | togostna matrika | K_{ij} = \frac{\partial^2V}{\partial q_i\partial q_j} |
\vec\eta | vektor odmikov od ravnovesja | |
\eta_i | $i$-ti odmik od ravnovesja | |
\vec a | lastni vektor (oblika nihanja) | (K - \omega^2M)\vec a = \vec 0 |
\vec a_j | $j$-ti lastni vektor | |
A_j, B_j | koeficienta $j$-tega načina | | | določi ju začetek gibanja
J_1, J_2 | vztrajnostna momenta rotorjev | | kg\,m^2
\kappa | torzijska togost gredi | | N\,m/rad
\varphi_1, \varphi_2 | kota zasuka | | rad
\dot\varphi_1, \dot\varphi_2 | kotni hitrosti | | rad/s
\dot Q_j | hitrost normalne koordinate | |
j | zaporedna številka načina | |
Q_j | normalna koordinata | \vec\eta = \sum_jQ_j\vec a_j |
M_j | posplošena masa načina | M_j = \vec a_j^{\,T}M\vec a_j |
E | celotna energija nihanja | | J
:::
