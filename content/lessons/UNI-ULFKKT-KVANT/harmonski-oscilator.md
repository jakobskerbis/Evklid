---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

»Zdravilo, ki mu na pravih mestih vodik zamenjaš z devterijem, je kemijsko ista snov. Elektroni so isti, naboj jedra je isti, zato je tudi vez enako trdna in telo ga razgradi enako hitro.«

Sošolec ima v prvem delu prav: krivulja potencialne energije vezi je za $\mathrm{C{-}H}$ in $\mathrm{C{-}D}$ v zelo dobrem približku ista. Sklep pa je napačen. Devtetrabenazin, zdravilo za motnje gibanja, je tetrabenazin s šestimi devteriji. Njegovi aktivni presnovki v telesu ostanejo dlje, ker se vezi $\mathrm{C{-}D}$ v encimu cepijo počasneje.

Od kod razlika, če je vzmet ista? Klasična utež na dnu vzmeti miruje in njena masa tam ni pomembna. Kvantna ne more mirovati. Koliko energije ima vez v najnižjem stanju, bomo izračunali, v Primeru 4 pa ocenili, koliko je pri tem vreden devterij.

## Razlaga

### Od vezi do brezrazsežne enačbe

Potencialna energija dveh vezanih atomov ima pri ravnovesni razdalji $r_0$ minimum. Za odmik $x = r - r_0$ jo razvijemo v Taylorjevo vrsto. Linearnega člena v minimumu ni, zato je pri majhnih odmikih

$$V(x) \approx \tfrac{1}{2}kx^2$$

kjer je $k = V''(r_0) > 0$ **konstanta vezi**. Atoma z masama $m_1$ in $m_2$ nihata drug proti drugemu; relativno gibanje je gibanje enega delca z **reducirano maso** $\mu = \frac{m_1m_2}{m_1 + m_2}$. Krožna frekvenca je $\omega = \sqrt{k/\mu}$, tako kot v klasični mehaniki. Vrtenje molekule tu izpustimo.

Stacionarna Schrödingerjeva enačba ima z $\hbar$, $\mu$ in $\omega$ veliko konstant. Iz njih lahko sestavimo eno dolžino, $b$, in eno energijo, $\hbar\omega$. Lego merimo v enotah $b$, energijo v enotah $\hbar\omega$:

$$b = \sqrt{\frac{\hbar}{\mu\omega}}$$

$$\varepsilon = \frac{E}{\hbar\omega}$$

Z $\xi = x/b$ postane enačba brez enot:

$$-\frac{1}{2}\,\frac{\mathrm d^2\psi}{\mathrm d\xi^2} + \frac{1}{2}\,\xi^2\psi = \varepsilon\,\psi$$

Dopustne rešitve morajo biti normirane, zato pri velikih $\lvert\xi\rvert$ padajo proti nič.

### Trije poskusi in vzorec

Poskusimo z $\psi = \mathrm e^{-\xi^2/2}$. Drugi odvod je $(\xi^2 - 1)\,\mathrm e^{-\xi^2/2}$, člena s $\xi^2$ se uničita in ostane $\varepsilon = \frac{1}{2}$. Isti račun ponovimo z dvema polinomoma pred eksponentno funkcijo:

| $\psi$ brez normiranja | $\varepsilon$ | ničle |
|---|---|---|
| $\mathrm e^{-\xi^2/2}$ | $\frac{1}{2}$ | $0$ |
| $\xi\,\mathrm e^{-\xi^2/2}$ | $\frac{3}{2}$ | $1$ |
| $(2\xi^2 - 1)\,\mathrm e^{-\xi^2/2}$ | $\frac{5}{2}$ | $2$ |

Vsaka stopnica je visoka $1$. V neskončni jami so razmiki rasli z $n$, tu pa so videti enaki. Trije primeri niso dokaz. Dokaz bo pokazal še več: med temi energijami ni nobene druge.

### Lestvična operatorja

Izraz $\xi^2 - \frac{\mathrm d^2}{\mathrm d\xi^2}$ je podoben razliki kvadratov. Poskusimo ga razstaviti.

**Definicija.** **Operator zniževanja** $\hat a$ in **operator zviševanja** $\hat a^\dagger$ sta

$$\hat a = \frac{1}{\sqrt 2}\left(\xi + \frac{\mathrm d}{\mathrm d\xi}\right)$$

$$\hat a^\dagger = \frac{1}{\sqrt 2}\left(\xi - \frac{\mathrm d}{\mathrm d\xi}\right)$$

Nista hermitska, sta pa drug drugemu **adjungirana**: za funkciji, ki v neskončnosti dovolj hitro padata, je $\int\varphi^*\hat a\psi\,\mathrm d\xi = \int(\hat a^\dagger\varphi)^*\psi\,\mathrm d\xi$. To sledi iz integracije po delih.

Ker odvod deluje tudi na $\xi$, vrstni red šteje:

$$\hat a\hat a^\dagger = \frac{1}{2}\left(\xi^2 - \frac{\mathrm d^2}{\mathrm d\xi^2} + 1\right)$$

$$\hat a^\dagger\hat a = \frac{1}{2}\left(\xi^2 - \frac{\mathrm d^2}{\mathrm d\xi^2} - 1\right)$$

Odštejemo in dobimo komutator, iz druge vrstice pa Hamiltonov operator:

$$[\hat a, \hat a^\dagger] = \hat a\hat a^\dagger - \hat a^\dagger\hat a = 1$$

$$\hat H = \hbar\omega\left(\hat a^\dagger\hat a + \tfrac{1}{2}\right)$$

Za energije torej potrebujemo lastne vrednosti operatorja $\hat N = \hat a^\dagger\hat a$.

**Izrek.** Lastne vrednosti operatorja $\hat N$ so natanko števila $n = 0, 1, 2, \dots$ in vsaki pripada, do konstantne faze natančno, ena sama normirana lastna funkcija. Energije harmonskega oscilatorja so

$$E_n = \hbar\omega\left(n + \tfrac{1}{2}\right)$$

**Dokaz.** Naj bo $\hat N\psi = \nu\psi$ in $\psi$ normirana.

1. *Spodnja meja.* $\nu = \int\psi^*\hat a^\dagger\hat a\psi\,\mathrm d\xi = \int\lvert\hat a\psi\rvert^2\,\mathrm d\xi \ge 0$. Enačaj velja natanko tedaj, ko je $\hat a\psi = 0$.
2. *Korak navzdol.* Iz komutatorja sledi $\hat N\hat a = (\hat a\hat a^\dagger - 1)\hat a = \hat a(\hat N - 1)$, zato je $\hat N(\hat a\psi) = (\nu - 1)\,\hat a\psi$. Če $\hat a\psi$ ni nič, je torej lastna funkcija z vrednostjo $\nu - 1$.
3. *Lestvica se ustavi.* Vrednosti $\nu, \nu - 1, \nu - 2, \dots$ bi sčasoma postale negativne, kar 1. korak prepoveduje. Zaporedje se zato konča s funkcijo, ki jo $\hat a$ preslika v nič. Ta ima vrednost $0$, torej je $\nu$ nenegativno celo število.
4. *Dno obstaja.* Enačba $\hat a\psi_0 = 0$ je $\psi_0' = -\xi\psi_0$. Njena rešitev je do faktorja ena sama, $\psi_0 \propto \mathrm e^{-\xi^2/2}$, in se da normirati.
5. *Korak navzgor.* Podobno kot v 2. koraku je $\hat N(\hat a^\dagger\psi_n) = (n + 1)\,\hat a^\dagger\psi_n$. Ker je $\int\lvert\hat a^\dagger\psi_n\rvert^2\,\mathrm d\xi = \int\psi_n^*(\hat N + 1)\psi_n\,\mathrm d\xi = n + 1 \neq 0$, lestvica navzgor nima konca.
6. *Ena funkcija na nivo.* Naj to velja za $n - 1$ in naj bo $\hat N\psi = n\psi$, $n \ge 1$. Potem je $\hat a\psi = C\psi_{n-1}$ z neko konstanto $C$ in $n\psi = \hat a^\dagger\hat a\psi = C\,\hat a^\dagger\psi_{n-1}$, torej je $\psi$ do faktorja določena. $\blacksquare$

Iz norm v 1. in 5. koraku ob običajni izbiri predznakov sledi

$$\hat a\,\psi_n = \sqrt n\,\psi_{n-1}$$

$$\hat a^\dagger\psi_n = \sqrt{n + 1}\,\psi_{n+1}$$

:::premisli
Operator zniževanja $\hat a$ iz lastne funkcije harmonskega oscilatorja naredi funkcijo z energijo, manjšo za $\hbar\omega$. Zakaj z njim iz osnovnega stanja ne dobimo stanja z energijo $-\frac{1}{2}\hbar\omega$?
---
Ker je $\hat a\psi_0 = 0$. Ničelna funkcija ni stanje, saj je ni mogoče normirati. Negativna energija bi bila tudi v nasprotju s tem, da sta kinetični in potencialni prispevek $\langle p^2\rangle/(2\mu)$ in $\frac{1}{2}k\langle x^2\rangle$ oba nenegativna.
:::

### Valovne funkcije

Vsako stanje dobimo z dviganjem iz osnovnega: $\psi_n = \frac{1}{\sqrt{n!}}(\hat a^\dagger)^n\psi_0$. Pred eksponentno funkcijo se pri tem nabere polinom stopnje $n$, **Hermitov polinom** $H_n$. Kot funkcije lege so normirane rešitve

$$\psi_n(x) = \frac{1}{\sqrt{2^n\,n!\,\sqrt\pi\,b}}\;H_n(\xi)\,\mathrm e^{-\xi^2/2}$$

| $n$ | $H_n(\xi)$ |
|---|---|
| $0$ | $1$ |
| $1$ | $2\xi$ |
| $2$ | $4\xi^2 - 2$ |
| $3$ | $8\xi^3 - 12\xi$ |

Naslednje dobimo iz zveze

$$H_{n+1}(\xi) = 2\xi H_n(\xi) - 2n\,H_{n-1}(\xi)$$

Polinomi s sodim $n$ so sode funkcije, z lihim $n$ lihe. Funkcija $\psi_n$ ima $n$ ničel. Na sliki je vsaka narisana ob svojem nivoju.

:::risba graf
opis: Parabola potencialne energije in štirje enako razmaknjeni nivoji pri 0,5; 1,5; 2,5 in 3,5 v enotah ħω. Ob vsakem nivoju je narisana valovna funkcija z nič, eno, dvema in tremi ničlami. Vse funkcije segajo čez točki, kjer nivo seka parabolo.
x: -4 .. 5,4 | 1 | ξ
y: 0 .. 4,4 | 1 | E/(ħω)
f: x^2/2 | siva debelo | -2,95 .. 2,95
črta: -4; 0,5 -> 4; 0,5 | siva črtkano
črta: -4; 1,5 -> 4; 1,5 | siva črtkano
črta: -4; 2,5 -> 4; 2,5 | siva črtkano
črta: -4; 3,5 -> 4; 3,5 | siva črtkano
f: 0,5 + 0,376*exp(-x^2/2) | modra debelo | -4 .. 4
f: 1,5 + 0,531*x*exp(-x^2/2) | oranžna debelo | -4 .. 4
f: 2,5 + 0,266*(2*x^2 - 1)*exp(-x^2/2) | modra debelo | -4 .. 4
f: 3,5 + 0,217*(2*x^3 - 3*x)*exp(-x^2/2) | oranžna debelo | -4 .. 4
napis: 4,6; 0,62 | n = 0 | sredina
napis: 4,7; 1,5 | n = 1 | sredina
napis: 4,7; 2,5 | n = 2 | sredina
napis: 4,7; 3,5 | n = 3 | sredina
podnapis: Nivoji in valovne funkcije
:::

### Kaj je pri tem oscilatorju posebnega

**Lega in gibalna količina.** Iz definicij izrazimo $x = \frac{b}{\sqrt 2}(\hat a + \hat a^\dagger)$ in $\hat p = -\frac{\mathrm i\hbar}{\sqrt 2\,b}(\hat a - \hat a^\dagger)$. Povprečji v stanju $\psi_n$ sta nič, ker $\hat a$ in $\hat a^\dagger$ stanje premakneta v drugega, ta pa je ortogonalen na prvega. V kvadratu prispevata le člena $\hat a\hat a^\dagger$ in $\hat a^\dagger\hat a$, skupaj $2n + 1$:

$$\langle x^2\rangle = b^2\left(n + \tfrac{1}{2}\right)$$

$$\langle p^2\rangle = \frac{\hbar^2}{b^2}\left(n + \tfrac{1}{2}\right)$$

Od tod $\sigma_x\sigma_p = \hbar\left(n + \frac{1}{2}\right)$. Osnovno stanje doseže najmanjšo vrednost, ki jo načelo nedoločenosti dopušča. Povprečna kinetična in povprečna potencialna energija sta enaki, vsaka je $\frac{1}{2}E_n$.

**Ničelna energija.** Najnižja energija ni nič, temveč $E_0 = \frac{1}{2}\hbar\omega$. Delec na dnu z energijo nič bi moral imeti $\sigma_x = 0$ in $\sigma_p = 0$ hkrati. Te energije oscilator ne more oddati, ker nižjega stanja nima. Opazimo pa jo, kadar primerjamo oscilatorja z različnima $\omega$, denimo vezi z različnima izotopoma.

**Onkraj obračališča.** Klasični delec z energijo $E_n$ se obrne pri $\lvert x\rvert = b\sqrt{2n + 1}$, kjer je $V = E_n$. Kvantni delec ima za to točko še vedno neničelno verjetnost:

| $n$ | verjetnost zunaj |
|---|---|
| $0$ | $15{,}7\,\%$ |
| $1$ | $11{,}2\,\%$ |
| $2$ | $9{,}5\,\%$ |
| $10$ | $6{,}0\,\%$ |

Kinetična energija tam ni negativna. Izmerimo lahko lego ali energijo, stanja z obema natančno določenima pa ni.

:::premisli
Oscilator je v osnovnem stanju z energijo $\frac{1}{2}\hbar\omega$. Kje je verjetnostna gostota za lego največja? Kje pa bi najpogosteje našel klasični oscilator z enako energijo, če bi ga pogledal ob mnogih naključnih časih?
---
Kvantna gostota osnovnega stanja je največja na sredini, pri $x = 0$. Klasični oscilator gre skozi sredino najhitreje in se najdlje zadržuje pri obračališčih, zato je njegova časovno povprečena gostota največja tam. Sliki sta si pri $n = 0$ nasprotni. Pri velikih $n$ gosti vrhovi kvantne gostote v povprečju sledijo klasični krivulji.
:::

### Nihanje molekul in infrardeči spekter

V spektroskopiji nihajno kvantno število pišemo $v$, namesto energije pa navajamo **valovno število** $\tilde\nu = \frac{1}{\lambda} = \frac{\Delta E}{hc}$, običajno v $\mathrm{cm^{-1}}$. Za harmonsko vez je razlika sosednjih nivojev

$$\tilde\nu = \frac{1}{2\pi c}\sqrt{\frac{k}{\mu}}$$

**Izbirno pravilo.** Svetloba molekuli preda energijo prek električnega dipolnega momenta. Če se ta z odmikom spreminja linearno, je verjetnost prehoda $n \to m$ sorazmerna s kvadratom integrala $\int\psi_m^*\,x\,\psi_n\,\mathrm dx$. Izraz $x\psi_n = \frac{b}{\sqrt 2}\left(\sqrt n\,\psi_{n-1} + \sqrt{n+1}\,\psi_{n+1}\right)$ vsebuje le sosednji stanji, zato je dovoljen samo $\Delta v = \pm 1$. Hkrati se mora dipolni moment pri nihanju spreminjati. Pri $\mathrm N_2$ in $\mathrm O_2$ je zaradi simetrije ves čas nič in vibracija v infrardečem spektru v tem približku ne absorbira.

Ker so razmiki enaki, harmonski model napove *eno samo* črto, ne glede na to, koliko nivojev je zasedenih. Pri sobni temperaturi je razmerje med številom molekul $\mathrm{CO}$ v prvem vzbujenem in v osnovnem stanju le približno $3 \cdot 10^{-5}$, zato opazujemo skoraj izključno prehod $0 \to 1$.

**Izotopi.** Krivuljo $V(x)$ določajo elektroni in naboji jeder. Zamenjava izotopa zato $k$ v zelo dobrem približku ohrani, spremeni pa $\mu$:

$$\frac{\tilde\nu'}{\tilde\nu} = \sqrt{\frac{\mu}{\mu'}}$$

Premakni drsnik in opazuj, kaj se zgodi z nivoji in kaj s parabolo.

:::risba graf
opis: Parabola potencialne energije ostane ista, nivoji pa so odvisni od reducirane mase. Pri razmerju mas {m} je najnižji nivo pri {1/(2*sqrt(m)):.2} enote, razmik med nivoji je {1/sqrt(m):.2} enote. Pri začetni vrednosti 1 so nivoji pri 0,5; 1,5; 2,5 in 3,5. Pri 2 se vsi znižajo za faktor približno 0,71.
x: -3 .. 3 | 1 | odmik
y: 0 .. 4 | 1 | energija
drsnik: m | 1 .. 3 | 0,1 | 1 | razmerje reduciranih mas, težji proti lažjemu
f: x^2/2 | siva debelo | -2,8 .. 2,8
črta: -sqrt(1/sqrt(m)); 1/(2*sqrt(m)) -> sqrt(1/sqrt(m)); 1/(2*sqrt(m)) | modra debelo
črta: -sqrt(3/sqrt(m)); 3/(2*sqrt(m)) -> sqrt(3/sqrt(m)); 3/(2*sqrt(m)) | oranžna
črta: -sqrt(5/sqrt(m)); 5/(2*sqrt(m)) -> sqrt(5/sqrt(m)); 5/(2*sqrt(m)) | oranžna
črta: -sqrt(7/sqrt(m)); 7/(2*sqrt(m)) -> sqrt(7/sqrt(m)); 7/(2*sqrt(m)) | oranžna
podnapis: Razmerje mas {m} · najnižji nivo pri {1/(2*sqrt(m)):.2}
:::

Težji izotop ima najnižji nivo globlje v isti dolini. Do roba doline, kjer vez razpade, mu manjka več energije.

### Kje model odpove

Parabola raste v neskončnost, prava vez pa se pri velikem raztegu pretrga. Boljši približek je **Morsejeva krivulja** z globino $D_e$. Njeni nivoji, merjeni od dna in izraženi z valovnim številom, so

$$G(v) = \tilde\nu_e\left(v + \tfrac{1}{2}\right) - \tilde\nu_ex_e\left(v + \tfrac{1}{2}\right)^2$$

Število $x_e > 0$ meri **anharmoničnost**. Za Morsejevo krivuljo je $\frac{D_e}{hc} = \frac{\tilde\nu_e}{4x_e}$. Posledice v spektru so:

- razmiki med nivoji se z $v$ manjšajo in nivojev je končno mnogo;
- pojavijo se šibki **višji toni**, prehodi z $\Delta v = 2, 3, \dots$, malo pod mnogokratniki osnovnega;
- energija, potrebna za razcep iz najnižjega stanja, je $D_0 = D_e - hcG(0)$, ne $D_e$.

Harmonski približek je dober za najnižje stanje in prvi prehod, slab pa blizu razpada vezi. Če je v minimumu $V'' = 0$, ga ni mogoče uporabiti niti za majhne odmike.

V skici sta oba približka za vodikov klorid. Najprej pri paraboli napovej, kaj se premakne, ko vodik zamenjaš z devterijem, nato parabolo zamenjaj z Morsejevo krivuljo. Na koncu primerjaj še zamenjavo klora $\mathrm{^{35}Cl}$ s $\mathrm{^{37}Cl}$: zakaj je premik tako majhen?

:::skica ista-krivulja/izotop
opis: Interaktivna skica. Potencialna energija vezi v vodikovem kloridu z nihajnimi nivoji in infrardečo črto. Učenec napove, kaj se spremeni, ko vodik zamenja z devterijem. Parabola ostane ista, najnižji nivo se zniža s 1495 na 1072, črta se premakne z 2990 na 2144 recipročnih centimetrov. Pri Morsejevi krivulji z globino 42 981 je črta H-35-Cl pri 2886, črta D-35-Cl pri 2091; energija za razcep iz najnižjega nivoja je 41 499 oziroma 41 916. Pri zamenjavi klora 35 s klorom 37 se črta premakne le za približno 2.
:::

Za črto $\mathrm{D^{35}Cl}$ lahko tako dobiš tri števila, odvisno od tega, s čim začneš:

| začetek ($\mathrm{cm^{-1}}$) | račun | $\mathrm{D^{35}Cl}$ |
|---|---|---|
| $2990$ (dno) | parabola | $2144$ |
| $2886$ (meritev) | parabola | $2070$ |
| $2990$ in $x_e$ | Morse | $2091$ |

Izmerjena črta je pri približno $2091\,\mathrm{cm^{-1}}$. Vrednost $2990\,\mathrm{cm^{-1}}$ ustreza ukrivljenosti dna krivulje, izmerjenih $2886\,\mathrm{cm^{-1}}$ že vsebuje anharmonični popravek, ta pa se z maso spremeni drugače kot harmonski del, zato množenje s $\sqrt{\mu/\mu'}$ da le približek. V nalogah vedno preveri, ali je dana izmerjena črta ali harmonsko valovno število $\tilde\nu_e$.

## Rešeni primeri

V primerih so $\hbar = 1{,}05457 \cdot 10^{-34}\,\mathrm{J\,s}$, $c = 2{,}99792 \cdot 10^{10}\,\mathrm{cm/s}$, atomska enota mase $u = 1{,}66054 \cdot 10^{-27}\,\mathrm{kg}$ in $1\,\mathrm{eV}$ ustreza $8065{,}54\,\mathrm{cm^{-1}}$.

### Primer 1 (lažji): ogljikov monoksid

Osnovni nihajni prehod molekule $\mathrm{^{12}C^{16}O}$ v plinu je pri $2143{,}27\,\mathrm{cm^{-1}}$. V harmonskem približku izračunaj konstanto vezi in ničelno energijo ter napovej lego istega prehoda pri $\mathrm{^{13}C^{16}O}$. Mase so $12{,}0000$; $13{,}0034$ in $15{,}9949\,u$.

**Podatki:** $\tilde\nu = 2143{,}27\,\mathrm{cm^{-1}}$, $m(\mathrm{^{12}C}) = 12{,}0000\,u$, $m(\mathrm{^{13}C}) = 13{,}0034\,u$, $m(\mathrm{^{16}O}) = 15{,}9949\,u$
**Iščemo:** $k$, $E_0$, $\tilde\nu'$

:::formula
$k = \mu(2\pi c\tilde\nu)^2$, $\quad E_0 = \frac{1}{2}hc\tilde\nu$, $\quad \tilde\nu' = \tilde\nu\sqrt{\dfrac{\mu}{\mu'}}$
:::

**Rešitev:**

1. Reducirani masi sta $\mu = \dfrac{12{,}0000 \cdot 15{,}9949}{27{,}9949} \approx 6{,}8562$ in $\mu' = \dfrac{13{,}0034 \cdot 15{,}9949}{28{,}9983} \approx 7{,}1724$ (v enotah $u$).
2. Krožna frekvenca je $\omega = 2\pi c\tilde\nu \approx 4{,}037 \cdot 10^{14}\,\mathrm{s^{-1}}$, zato je $k = 1{,}13850 \cdot 10^{-26} \cdot (4{,}0372 \cdot 10^{14})^2 \approx 1856$ (v $\mathrm{N/m}$).
3. Ničelna energija je polovica kvanta, $1071{,}6\,\mathrm{cm^{-1}}$ oziroma $0{,}133\,\mathrm{eV}$.
4. Napoved: $\tilde\nu' = 2143{,}27 \cdot \sqrt{6{,}8562/7{,}1724} \approx 2095{,}5$ (v $\mathrm{cm^{-1}}$).
5. Odgovor: $k \approx 1{,}86 \cdot 10^3\,\mathrm{N/m}$, $E_0 \approx 0{,}133\,\mathrm{eV}$, premik na $2095{,}5\,\mathrm{cm^{-1}}$. Izmerjena vrednost je $2096{,}07\,\mathrm{cm^{-1}}$; razlika je predvsem posledica anharmoničnosti. Zaradi nje je tudi $k$ iz osnovnega prehoda malo prenizek: s harmonskim valovnim številom $2169{,}8\,\mathrm{cm^{-1}}$ (razdelek »Kje model odpove«) dobimo približno $1902\,\mathrm{N/m}$.

### Primer 2: čez rob

(a) Izračunaj verjetnost, da je oscilator v stanju $n = 1$ zunaj klasičnih obračališč. Vrednost integrala $I = \frac{2}{\sqrt\pi}\int_{\sqrt 3}^\infty\mathrm e^{-\xi^2}\,\mathrm d\xi \approx 0{,}01431$ je dana. (b) Kako daleč sta obračališči osnovnega stanja molekule $\mathrm{^1H^{35}Cl}$ z $\mu = 0{,}97959\,u$ in $\tilde\nu = 2886\,\mathrm{cm^{-1}}$ od ravnovesne lege? Razdalja med jedroma je približno $0{,}127\,\mathrm{nm}$.

**Podatki:** $n = 1$, $I = 0{,}01431$, $\mu = 0{,}97959\,u$, $\tilde\nu = 2886\,\mathrm{cm^{-1}}$
**Iščemo:** $P$, $b$

:::formula
$P = 2\displaystyle\int_{\sqrt 3}^{\infty}\frac{2}{\sqrt\pi}\,\xi^2\mathrm e^{-\xi^2}\,\mathrm d\xi$, $\quad b = \sqrt{\dfrac{\hbar}{\mu\omega}}$
:::

**Rešitev:**

1. (a) Obračališči sta tam, kjer je $\frac{1}{2}\xi^2 = \frac{3}{2}$, torej $\xi = \pm\sqrt 3$. Gostota je $\psi_1^2 = \frac{2}{\sqrt\pi}\xi^2\mathrm e^{-\xi^2}$ (na enoto $\xi$), faktor $2$ v formuli šteje obe strani.
2. Integriramo po delih z $\int\xi \cdot \xi\mathrm e^{-\xi^2}\,\mathrm d\xi$, ker drugi faktor znamo integrirati:
   $$P = \frac{2\sqrt 3}{\sqrt\pi}\,\mathrm e^{-3} + I$$
3. Prvi člen je $1{,}9544 \cdot 0{,}049787 \approx 0{,}0973$, skupaj $P \approx 0{,}1116$.
4. (b) V osnovnem stanju sta obračališči pri $\xi = \pm 1$, torej pri $x = \pm b$. Z $\omega \approx 5{,}436 \cdot 10^{14}\,\mathrm{s^{-1}}$ je $b \approx 1{,}092 \cdot 10^{-11}\,\mathrm m$.
5. Odgovor: verjetnost je $11{,}2\,\%$. Obračališči sta $10{,}9\,\mathrm{pm}$ od ravnovesne lege, približno $9\,\%$ dolžine vezi. Vez torej tudi pri absolutni ničli nima ene same dolžine.

### Primer 3 (izpitna raven): spekter pove, kdaj vez poči

V spektru $\mathrm{^1H^{35}Cl}$ so nihajni prehodi iz osnovnega stanja pri $2886$; $5668$ in $8347\,\mathrm{cm^{-1}}$. (a) Iz prvih dveh določi $\tilde\nu_e$ in $\tilde\nu_ex_e$. (b) Napovej tretjega. (c) Oceni energijo disociacije $D_0$ in jo primerjaj z izmerjeno, $35\,748\,\mathrm{cm^{-1}}$. (d) Napovej osnovni prehod za $\mathrm{^2H^{35}Cl}$; $\mu/\mu' = 0{,}51438$.

**Podatki:** $\tilde\nu_{0\to1} = 2886\,\mathrm{cm^{-1}}$, $\tilde\nu_{0\to2} = 5668\,\mathrm{cm^{-1}}$, $\tilde\nu_{0\to3} = 8347\,\mathrm{cm^{-1}}$, $\mu/\mu' = 0{,}51438$
**Iščemo:** $\tilde\nu_e$, $\tilde\nu_ex_e$, $D_0$, prehod v $\mathrm{DCl}$

:::formula
$\tilde\nu_{0\to v} = G(v) - G(0) = \tilde\nu_ev - \tilde\nu_ex_e\,v(v + 1)$
:::

**Rešitev:**

1. (a) Enačbi sta $\tilde\nu_e - 2\tilde\nu_ex_e = 2886$ in $2\tilde\nu_e - 6\tilde\nu_ex_e = 5668$. Dvakratnik prve minus druga da $2\tilde\nu_ex_e = 104$, torej $\tilde\nu_ex_e = 52$ in $\tilde\nu_e = 2990$ (vse v $\mathrm{cm^{-1}}$).
2. (b) $3 \cdot 2990 - 12 \cdot 52 = 8346$. Ujemanje z izmerjenim $8347\,\mathrm{cm^{-1}}$ potrdi obliko nivojev; harmonski model bi dal $3 \cdot 2886 = 8658$.
3. (c) Globina krivulje je $\dfrac{2990^2}{4 \cdot 52} \approx 42\,981$, najnižji nivo leži pri $G(0) = 1495 - 13 = 1482$ (oboje v $\mathrm{cm^{-1}}$). Razlika je $41\,499\,\mathrm{cm^{-1}}$ oziroma $5{,}15\,\mathrm{eV}$.
4. Izmerjena vrednost je $4{,}43\,\mathrm{eV}$, ocena je za $16\,\%$ previsoka. Iz treh najnižjih nivojev sklepamo daleč navzgor, prava krivulja pa pri velikih razdaljah ni Morsejeva.
5. (d) Ker je $\tilde\nu_e \propto \mu^{-1/2}$ in $\tilde\nu_ex_e \propto \mu^{-1}$, sta novi konstanti $2990 \cdot 0{,}71720 \approx 2144{,}4$ in $52 \cdot 0{,}51438 \approx 26{,}75$.
6. Prehod je pri $2144{,}4 - 53{,}5 = 2090{,}9$ (v $\mathrm{cm^{-1}}$).
7. Odgovor: $\tilde\nu_e = 2990\,\mathrm{cm^{-1}}$, $\tilde\nu_ex_e = 52\,\mathrm{cm^{-1}}$, ocena $D_0 \approx 5{,}15\,\mathrm{eV}$ je za $16\,\%$ previsoka, $\mathrm{DCl}$ absorbira pri približno $2091\,\mathrm{cm^{-1}}$. Iz objavljenih konstant $2145{,}16$ in $27{,}18\,\mathrm{cm^{-1}}$ za $\mathrm{DCl}$ dobimo $2090{,}8\,\mathrm{cm^{-1}}$.

### Primer 4 – zdaj ti: koliko je vreden devterij

Valenčno nihanje $\mathrm{C{-}H}$ v zdravilu ima približno $2900\,\mathrm{cm^{-1}}$ (značilna vrednost). Vez obravnavaj kot dvoatomno molekulo z reduciranima masama $0{,}9297\,u$ za $\mathrm{C{-}H}$ in $1{,}7246\,u$ za $\mathrm{C{-}D}$. Napovej lego nihanja $\mathrm{C{-}D}$ in razliko ničelnih energij v $\mathrm{kJ/mol}$. Kolikokrat počasneje bi potekala cepitev pri $37\,\mathrm{^\circ C}$, če bi v prehodnem stanju razlika med izotopoma popolnoma izginila? Upoštevaj samo to nihanje in zanemari tuneliranje.

**Podatki:** $\tilde\nu_{\mathrm H} = 2900\,\mathrm{cm^{-1}}$, $\mu_{\mathrm H} = 0{,}9297\,u$, $\mu_{\mathrm D} = 1{,}7246\,u$, $T = 310{,}15\,\mathrm K$; $1\,\mathrm{cm^{-1}}$ ustreza $0{,}0119627\,\mathrm{kJ/mol}$
**Iščemo:** $\tilde\nu_{\mathrm D}$, $\Delta E_0$, razmerje hitrosti

:::formula
$\tilde\nu_{\mathrm D} = \tilde\nu_{\mathrm H}\sqrt{\dfrac{\mu_{\mathrm H}}{\mu_{\mathrm D}}}$, $\quad \Delta E_0 = \frac{1}{2}hc(\tilde\nu_{\mathrm H} - \tilde\nu_{\mathrm D})$, $\quad \dfrac{k_{\mathrm H}}{k_{\mathrm D}} \approx \mathrm e^{\Delta E_0/(RT)}$
:::

**Rešitev:**

1. $\tilde\nu_{\mathrm D} = 2900 \cdot \sqrt{0{,}9297/1{,}7246} \approx 2129$ (v $\mathrm{cm^{-1}}$).
2. Obe vezi imata isto krivuljo in isti vrh pregrade. $\mathrm{C{-}D}$ začne niže, zato mora čez višjo pregrado; razlika je $\Delta E_0$.
3. Naprej sam: izračunaj $\Delta E_0$ in razmerje, z $RT = 2{,}579\,\mathrm{kJ/mol}$.

:::premisli
Nihanje $\mathrm{C{-}H}$ je pri $2900\,\mathrm{cm^{-1}}$, $\mathrm{C{-}D}$ pri $2129\,\mathrm{cm^{-1}}$; $1\,\mathrm{cm^{-1}}$ ustreza $0{,}0119627\,\mathrm{kJ/mol}$, $RT$ pri telesni temperaturi je $2{,}579\,\mathrm{kJ/mol}$. Kolikšna je razlika ničelnih energij in kolikšen faktor pri hitrosti cepitve ustreza njej, če razlika v prehodnem stanju izgine? Tuneliranje in druga nihanja zanemari.
---
$\Delta E_0 = \frac{1}{2} \cdot 771 \cdot 0{,}0119627 \approx 4{,}61$ (v $\mathrm{kJ/mol}$). Faktor je $\mathrm e^{4{,}61/2{,}579} \approx 6{,}0$. Sklep, da se zaradi enake krivulje obe vezi cepita enako hitro, torej ne drži: krivulja je ista, najnižji nivo v njej pa ne. To je odgovor sošolcu iz uvoda. V telesu je učinek pogosto manjši, ker del razlike v prehodnem stanju ostane in ker cepitev vezi ni nujno najpočasnejši korak. Tuneliranje vodika ga lahko tudi poveča.
:::

## Pogoste napake

- **»Vez z devterijem se cepi počasneje, ker je trša.«** Konstanta $k$ je skoraj enaka. Spremeni se $\mu$, s tem $\omega$ in lega nivojev. Trša vez bi frekvenco *zvišala*.
- **Masa namesto reducirane mase.** Pri prehodu s $\mathrm{HCl}$ na $\mathrm{DCl}$ faktor ni $1/\sqrt 2$ in tudi ne koren razmerja molskih mas. V formulo sodi $\mu/\mu'$, kar da $0{,}717$.
- **»Pri absolutni ničli atomi mirujejo.«** V osnovnem stanju je $\langle p^2\rangle = \hbar^2/(2b^2)$, torej kinetična energija ni nič. Oscilator te energije ne more oddati.
- **»Prvi nivo je $\hbar\omega$, ker je $E = n\hbar\omega$.«** Najnižji nivo je pri $\frac{1}{2}\hbar\omega$. Za razlike med nivoji *istega* oscilatorja polovica odpade, za primerjavo izotopov pa je bistvena.
- **»Zunaj obračališč ima delec negativno kinetično energijo.«** To bi sledilo, če bi imel hkrati natančno določeni lego in energijo. V stanju $\psi_n$ je določena le energija.

## Povzetek

- **Harmonski približek:** ob minimumu je $V \approx \frac{1}{2}kx^2$, relativno gibanje dveh atomov ima reducirano maso $\mu$ in $\omega = \sqrt{k/\mu}$.
- **Lestvična operatorja** premikata stanje za eno stopnico, $[\hat a, \hat a^\dagger] = 1$.
- **Energije** so enako razmaknjene, nivoji nedegenerirani:

$$E_n = \hbar\omega\left(n + \tfrac{1}{2}\right)$$

- **Valovne funkcije** so Hermitov polinom krat Gaussova funkcija; $\psi_n$ ima $n$ ničel.
- **Ničelna energija** $\frac{1}{2}\hbar\omega$ je posledica načela nedoločenosti.
- **Obračališči** sta pri $\pm b\sqrt{2n + 1}$; v osnovnem stanju je zunaj njiju verjetnost $15{,}7\,\%$.
- **Izbirno pravilo:** $\Delta v = \pm 1$, dipolni moment se mora spreminjati.
- **Izotopi** spremenijo $\mu$, ne $k$:

$$\frac{\tilde\nu'}{\tilde\nu} = \sqrt{\frac{\mu}{\mu'}}$$

- **Anharmoničnost** zmanjša razmike in omogoči višje tone.

## Za izpit

Znati moraš povedati:

- prehod na brezrazsežno enačbo ter pomen $b$ in $\hbar\omega$;
- definicijo lestvičnih operatorjev, izračun komutatorja in razcep Hamiltonovega operatorja;
- celoten dokaz, da so energije natanko $\hbar\omega(n + \frac{1}{2})$;
- osnovno valovno funkcijo iz pogoja $\hat a\psi_0 = 0$ in obliko višjih;
- $\langle x^2\rangle$, $\langle p^2\rangle$ in zmnožek nedoločenosti v stanju $\psi_n$;
- izbirno pravilo, izotopski premik in tri znake anharmoničnosti.

### Naloga 1

Ion $\mathrm{^{40}Ca^+}$ z maso $6{,}636 \cdot 10^{-26}\,\mathrm{kg}$ in nabojem $q = 1{,}602 \cdot 10^{-19}\,\mathrm C$ je v pasti, ki je vzdolž osi $x$ harmonski oscilator s frekvenco $1{,}000\,\mathrm{MHz}$, v osnovnem stanju. V trenutku vklopimo šibko homogeno električno polje $\mathcal E = 0{,}100\,\mathrm{V/m}$ v smeri osi (podatki o pasti so izmišljeni). (a) Poišči nove energijske nivoje. (b) S kolikšno verjetnostjo je ion takoj po vklopu v *novem* osnovnem stanju? (c) Kolikšna je pričakovana vrednost energije nad novim osnovnim stanjem?

**Rešitev:**

1. (a) Nova potencialna energija je $\frac{1}{2}m\omega^2x^2 - q\mathcal Ex$. Dopolnimo do kvadrata:
   $$V = \tfrac{1}{2}m\omega^2(x - d)^2 - \tfrac{1}{2}m\omega^2d^2$$
   z $d = \dfrac{q\mathcal E}{m\omega^2}$.
2. To je isti oscilator, premaknjen za $d$. Nivoji so $E_n' = \hbar\omega(n + \frac{1}{2}) - \frac{1}{2}m\omega^2d^2$: vsi se znižajo enako, razmiki ostanejo.
3. Z $\omega = 6{,}2832 \cdot 10^6\,\mathrm{s^{-1}}$ je $d = \dfrac{1{,}602 \cdot 10^{-20}}{6{,}636 \cdot 10^{-26} \cdot 3{,}9478 \cdot 10^{13}} \approx 6{,}115 \cdot 10^{-9}$ (v metrih).
4. Dolžina oscilatorja je $b = \sqrt{\hbar/(m\omega)} \approx 15{,}90\,\mathrm{nm}$.
5. (b) Ob nenadnem vklopu valovna funkcija ostane, kakršna je bila. Verjetnost je kvadrat prekrivanja dveh enakih Gaussovih funkcij, razmaknjenih za $d$:
   $$c_0 = \frac{1}{\sqrt\pi\,b}\int_{-\infty}^{\infty}\mathrm e^{-\frac{x^2 + (x - d)^2}{2b^2}}\,\mathrm dx = \mathrm e^{-\frac{d^2}{4b^2}}$$
   Pri tem smo uporabili $x^2 + (x - d)^2 = 2(x - \frac{d}{2})^2 + \frac{d^2}{2}$.
6. $c_0^2 = \mathrm e^{-d^2/(2b^2)}$ z $\dfrac{d^2}{2b^2} = \dfrac{6{,}115^2}{2 \cdot 15{,}90^2} \approx 0{,}0740$, torej $c_0^2 \approx 0{,}929$.
7. (c) Kinetični del se ne spremeni, novi potencialni del $\frac{1}{2}m\omega^2\langle(x - d)^2\rangle$ je večji za $\frac{1}{2}m\omega^2d^2$. Presežek je $\frac{1}{2}m\omega^2d^2 = \hbar\omega\,\dfrac{d^2}{2b^2} \approx 0{,}074\,\hbar\omega$.
8. Odgovor: vsi nivoji se znižajo za $0{,}074\,\hbar\omega$, ion je z verjetnostjo $92{,}9\,\%$ v novem osnovnem stanju, v povprečju je $0{,}074\,\hbar\omega$ nad njim.

### Naloga 2

(a) Delec z maso $m$ čuti $V = \frac{1}{2}m\omega^2x^2$ za $x > 0$ in neskončno steno pri $x = 0$. Poišči energije in $\langle x\rangle$ v osnovnem stanju. (b) Delec se giblje v ravnini z $V = \frac{1}{2}m\omega^2(x^2 + y^2)$. Določi energije in degeneracije. (c) V smeri $y$ konstanto vzmeti povečamo na štirikratnik. Kaj se zgodi z degeneracijami?

**Rešitev:**

1. (a) Za $x > 0$ je enačba enaka kot prej, dodaten je pogoj $\psi(0) = 0$. Vsaka rešitev se da liho nadaljevati na $x < 0$ in je tam rešitev polnega oscilatorja. Ustrezajo torej natanko lihi $n = 2j + 1$:
   $$E_j = \hbar\omega\left(2j + \tfrac{3}{2}\right)$$
   za $j = 0, 1, 2, \dots$ Razmik je $2\hbar\omega$.
2. Verjetnost je zdaj na polovici osi, zato funkcijo pomnožimo s $\sqrt 2$ in gostoto z $2$. Osnovno stanje ima gostoto $\frac{4}{\sqrt\pi}\xi^2\mathrm e^{-\xi^2}$ na enoto $\xi$.
3. $\langle x\rangle = b \cdot \dfrac{4}{\sqrt\pi}\displaystyle\int_0^\infty\xi^3\mathrm e^{-\xi^2}\,\mathrm d\xi = b \cdot \frac{4}{\sqrt\pi} \cdot \frac{1}{2} = \frac{2b}{\sqrt\pi} \approx 1{,}128\,b$.
4. (b) Spremenljivki ločimo, energiji se seštejeta: $E = \hbar\omega(n_x + n_y + 1)$. Z $n = n_x + n_y$ je mogočih $n_x = 0, 1, \dots, n$, zato je degeneracija $n + 1$.
5. (c) Frekvenca v smeri $y$ se podvoji: $E = \hbar\omega\left(n_x + 2n_y + \frac{3}{2}\right)$. Za $n = n_x + 2n_y$ je mogočih $n_y = 0, 1, \dots$ do $n/2$, navzdol zaokroženo.
6. Odgovor: degeneracije so $1, 1, 2, 2, 3, 3, \dots$ namesto $1, 2, 3, 4, \dots$ Popolnoma ne izginejo, ker je razmerje frekvenc celo število; pri iracionalnem razmerju bi bili vsi nivoji enojni.

### Naloga 3

a) Iz definicij $\hat a$ in $\hat a^\dagger$ izračunaj komutator in dokaži, da operator $\hat a^\dagger\hat a$ nima necelih in nima negativnih lastnih vrednosti. b) Izpelji $\sigma_x\sigma_p$ v stanju $\psi_n$. c) Utemelji, ali drži: »Molekula v osnovnem nihajnem stanju ne more absorbirati infrardeče svetlobe, ker se njena ničelna energija ne da porabiti.«

**Rešitev:**

1. a) Za poljubno odvedljivo $\psi$ je $(\xi + \frac{\mathrm d}{\mathrm d\xi})(\xi - \frac{\mathrm d}{\mathrm d\xi})\psi = \xi^2\psi - \psi'' + \psi$, v obratnem vrstnem redu pa $\xi^2\psi - \psi'' - \psi$. Polovica razlike je $\psi$, torej $[\hat a, \hat a^\dagger] = 1$.
2. Pri $\hat a^\dagger\hat a\psi = \nu\psi$ je $\nu = \int\lvert\hat a\psi\rvert^2\,\mathrm d\xi \ge 0$ za normirano $\psi$, zato negativnih vrednosti ni.
3. Funkcija $\hat a\psi$ je nič ali pa pripada vrednosti $\nu - 1$. Če $\nu$ ne bi bilo celo, bi z zniževanjem prišli do vrednosti med $-1$ in $0$, ne da bi kdaj dobili funkcijo nič (ta nastopi le pri $\nu = 0$). To je protislovje.
4. b) $\langle x\rangle = \langle p\rangle = 0$. Iz $x = \frac{b}{\sqrt 2}(\hat a + \hat a^\dagger)$ je $\langle x^2\rangle = \frac{b^2}{2}\langle\hat a\hat a^\dagger + \hat a^\dagger\hat a\rangle = \frac{b^2}{2}(2n + 1)$. Enako je $\langle p^2\rangle = \frac{\hbar^2}{2b^2}(2n + 1)$. Zmnožek odklonov je $\hbar(n + \frac{1}{2})$.
5. c) Trditev ne drži. Oscilator v osnovnem stanju energije ne more *oddati*, lahko pa jo sprejme. Pri absorpciji fotona z energijo $\hbar\omega$ preide v $v = 1$, če se dipolni moment pri nihanju spreminja. Ravno ta prehod da najmočnejšo črto.

## Drugače: Korak za korakom s številkami

Valovne funkcije lahko izračunamo brez polinomov, samo z lestvico. Iz $\xi\psi_n = \frac{1}{\sqrt 2}(\sqrt n\,\psi_{n-1} + \sqrt{n + 1}\,\psi_{n+1})$ izrazimo naslednjo funkcijo:

$$\psi_{n+1} = \sqrt{\frac{2}{n + 1}}\,\xi\,\psi_n - \sqrt{\frac{n}{n + 1}}\,\psi_{n-1}$$

Izberimo točko $\xi = 1$, obračališče osnovnega stanja. Vrednosti so v enotah $b^{-1/2}$.

1. Osnovno stanje: $\pi^{-1/4}\,\mathrm e^{-1/2} \approx 0{,}7511 \cdot 0{,}6065 \approx 0{,}4556$.
2. $n = 1$: $\sqrt 2 \cdot 1 \cdot 0{,}4556 \approx 0{,}6443$.
3. $n = 2$: $1 \cdot 0{,}6443 - 0{,}7071 \cdot 0{,}4556 \approx 0{,}3221$.
4. $n = 3$: $0{,}8165 \cdot 0{,}3221 - 0{,}8165 \cdot 0{,}6443 \approx -0{,}2631$.

Preizkus s polinomom: $H_3(1) = 8 - 12 = -4$, zato je $\psi_3 = \dfrac{-4 \cdot 0{,}4556}{\sqrt{8 \cdot 6}} \approx -0{,}2630$. Ujema se do zaokrožitve.

Kvadrati povedo, kako verjetna je okolica te točke:

| $n$ | $\psi_n(1)$ | $\psi_n^2(1)$ |
|---|---|---|
| $0$ | $0{,}456$ | $0{,}208$ |
| $1$ | $0{,}644$ | $0{,}415$ |
| $2$ | $0{,}322$ | $0{,}104$ |
| $3$ | $-0{,}263$ | $0{,}069$ |

Za HCl je $b = 10{,}9\,\mathrm{pm}$. Verjetnost, da je vez v osnovnem stanju raztegnjena za $10{,}9$ do $11{,}9\,\mathrm{pm}$, je približno $0{,}208 \cdot 1/10{,}9 \approx 0{,}019$. V resnici je malo manjša, ker gostota na tem odseku pada.

## Drugače: Uporaba v stroki

**Dihalni test.** Bolnik zaužije sečnino, označeno z $\mathrm{^{13}C}$. Če ima v želodcu bakterijo *Helicobacter pylori*, jo ta razgradi in v izdihanem zraku se poveča delež $\mathrm{^{13}CO_2}$. Nekateri analizatorji ga od $\mathrm{^{12}CO_2}$ ločijo prav po izotopskem premiku infrardečih črt.

**Razvoj zdravil.** Devterij vgradijo na mesta, kjer encim cepi vez $\mathrm{C{-}H}$. Primer 4 pokaže, zakaj to lahko pomaga in zakaj faktor ni neomejen. Kje zamenjava koristi, mora pokazati poskus.

**Določanje vezi.** Trak $\mathrm{C{-}D}$ pri približno $2100$ do $2200\,\mathrm{cm^{-1}}$ pade v del spektra, kjer ima večina bioloških molekul malo trakov. Zato z devterijem označeno snov v celicah poiščejo z ramansko mikroskopijo.

**Anestezija.** Merilnik $\mathrm{CO_2}$ v izdihanem zraku meri absorpcijo pri $4{,}3\,\mathrm{\mu m}$. Kisik in dušik sama v tem območju skoraj ne absorbirata. Visok delež kisika pa s trki razširi črte $\mathrm{CO_2}$ in izmerek malo zniža, zato ga je treba popraviti.

## Drugače: Bolj natančno

**Najnižja energija brez diferencialne enačbe.** Naj bo $\psi$ poljubno normirano stanje s končno energijo. Ker je $\langle x^2\rangle \ge \sigma_x^2$ in $\langle p^2\rangle \ge \sigma_p^2$, velja

$$\langle E\rangle = \frac{\langle p^2\rangle}{2\mu} + \frac{\mu\omega^2\langle x^2\rangle}{2} \ge \omega\,\sigma_x\sigma_p \ge \frac{\hbar\omega}{2}$$

Prvi korak je neenakost med aritmetično in geometrijsko sredino, drugi načelo nedoločenosti. Enačaj zahteva Gaussovo funkcijo s povprečji nič, torej natanko $\psi_0$.

**Zakaj reducirana masa.** Kinetična energija dveh delcev v koordinatah težišča $X$ in razdalje $r$ je $-\frac{\hbar^2}{2M}\frac{\partial^2}{\partial X^2} - \frac{\hbar^2}{2\mu}\frac{\partial^2}{\partial r^2}$, kjer je $M = m_1 + m_2$. Potencialna energija je odvisna le od $r$, zato se valovna funkcija razcepi na gibanje težišča in relativno gibanje. Račun je natančen, ne približek $m_1 \ll m_2$.

**Povprečja se gibljejo klasično.** Za vsako stanje oscilatorja z dovolj hitro padajočo valovno funkcijo je

$$\frac{\mathrm d\langle x\rangle}{\mathrm dt} = \frac{\langle p\rangle}{\mu}$$

$$\frac{\mathrm d\langle p\rangle}{\mathrm dt} = -k\langle x\rangle$$

zato $\langle x\rangle$ niha natanko s krožno frekvenco $\omega$ ali miruje. V stacionarnih stanjih miruje. Premaknjeno osnovno stanje iz Naloge 1 niha kot celota, ne da bi se mu širina spremenila; takim stanjem pravimo **koherentna**.

**Popolnost.** Funkcije $\psi_n$ sestavljajo popoln ortonormiran sistem: vsako kvadratno integrabilno funkcijo lahko razvijemo po njih, pri čemer vrsta konvergira v povprečju kvadratov. Zato lestvica zajame vsa stanja oscilatorja, ne le stacionarnih.

## Preveri se

? Katera trditev o harmonskem oscilatorju s krožno frekvenco $\omega$ je pravilna?
- Razmiki med sosednjimi nivoji z $n$ rastejo.
~ To velja za neskončno jamo, kjer je energija sorazmerna z n². Pri oscilatorju so razmiki enaki.
- V osnovnem stanju je kinetična energija nič, vsa energija je potencialna.
~ Povprečni kinetična in potencialna energija sta enaki, vsaka je ħω/4.
+ Razmik med sosednjima nivojema je $\hbar\omega$, najnižji nivo pa leži $\frac{1}{2}\hbar\omega$ nad dnom.
- Pri dovolj nizki temperaturi oscilator odda tudi ničelno energijo.
~ Nižjega stanja ni, zato ničelne energije ne more oddati.
> $E_n = \hbar\omega(n + \frac{1}{2})$.

? Graf kaže verjetnostno gostoto za lego harmonskega oscilatorja v stacionarnem stanju. Razmik med sosednjimi nivoji je $0{,}20\,\mathrm{eV}$. Kolikšna je energija tega stanja nad dnom potencialne energije, v elektronvoltih?
:::risba graf
opis: Verjetnostna gostota v odvisnosti od brezrazsežnega odmika. Krivulja je simetrična, ima štiri vrhove, zunanja dva sta najvišja. Med vrhovi so tri ničle, srednja je pri odmiku nič.
x: -4 .. 4 | 1 | ξ
y: 0 .. 0,4 | 0,1 | gostota
f: 0,18806*(2*x^3 - 3*x)^2*exp(-x^2) | modra debelo
:::
= 0,70 | 0,01
~ 0,60 | Pozabil si na ničelno energijo: k trem kvantom prišteješ še polovico.
~ 0,90 | Štel si vrhove; kvantno število oscilatorja je število ničel, 3.
~ 0,80 | Vsak nivo si dvignil za cel kvant; dno lestvice je pri polovici kvanta.
> Tri ničle pomenijo $n = 3$, zato je $E = 0{,}20 \cdot 3{,}5 = 0{,}70\,\mathrm{eV}$.

? Študent napoveduje nihanje $\mathrm{^2H^{35}Cl}$ iz $2886\,\mathrm{cm^{-1}}$ za $\mathrm{^1H^{35}Cl}$ v harmonskem približku: »(1) Konstanta vezi ostane enaka. (2) Valovno število je sorazmerno z $\sqrt{k/\mu}$. (3) Masa vodika se podvoji, zato je $\mu' = 2\mu$. (4) Rezultat je $2886/\sqrt 2 \approx 2041\,\mathrm{cm^{-1}}$.« Kje je napaka?
- V koraku (1): devterij ima dodaten nevtron, zato je vez trša.
~ Nevtron nima naboja; krivulja potencialne energije ostane v zelo dobrem približku enaka.
- V koraku (2): valovno število je sorazmerno z $\sqrt{\mu/k}$.
~ To je sorazmerno z nihajnim časom, ne s frekvenco.
+ V koraku (3): reducirana masa se pri podvojeni masi vodika poveča za manj kot dvakrat.
- V koraku (4): deliti bi moral z $2$.
~ Koren je pravilen, ker je frekvenca sorazmerna s korenom iz obratne vrednosti reducirane mase.
> $\mu$ zraste z $0{,}980$ na $1{,}904\,u$, za faktor $1{,}944$. Pravilna napoved v tem približku je $2886 \cdot 0{,}717 \approx 2070\,\mathrm{cm^{-1}}$. Izmerjena črta je pri približno $2091\,\mathrm{cm^{-1}}$; razlika je posledica anharmoničnosti. V skici je bila črta pri paraboli pri $2144\,\mathrm{cm^{-1}}$, ker smo tam začeli s harmonskim valovnim številom $2990\,\mathrm{cm^{-1}}$ in ne z izmerjeno črto.

? Razvrsti molekule vodikovega klorida z različnimi izotopi od najmanjše do največje ničelne energije nihanja. $\mathrm T$ je tritij, $\mathrm{^3H}$.
1. $\mathrm{T^{35}Cl}$
2. $\mathrm{D^{37}Cl}$
3. $\mathrm{D^{35}Cl}$
4. $\mathrm{H^{37}Cl}$
5. $\mathrm{H^{35}Cl}$
> Konstanta vezi je skupna, zato manjša reducirana masa pomeni večjo ničelno energijo. Lažji atom vpliva močno, zamenjava klora le malo.

? Merilnik v operacijski dvorani z infrardečo svetlobo meri $\mathrm{CO_2}$ v izdihanem zraku. Zakaj kisika $\mathrm{O_2}$ na ta način ne more?
- Ker molekula $\mathrm{O_2}$ ne niha.
~ Niha, tudi v osnovnem stanju. Nihanja zazna ramanska spektroskopija.
- Ker je njena konstanta vezi premajhna.
~ Vez je celo trdna; trdota določa lego prehoda, ne tega, ali svetlobo absorbira.
+ Ker se njen električni dipolni moment pri nihanju ne spreminja.
- Ker so vse molekule kisika v vzbujenem nihajnem stanju.
~ Pri telesni temperaturi so skoraj vse v osnovnem stanju, iz katerega bi absorpcija lahko potekla.
> Zaradi simetrije je dipolni moment $\mathrm{O_2}$ pri vsaki dolžini vezi nič. Pri $\mathrm{CO_2}$ se pri asimetričnem raztezanju spreminja, čeprav je v ravnovesju prav tako nič.

:::simboli
\psi | valovna funkcija | | m^{-1/2}
\psi_n | normirana lastna funkcija n-tega nivoja | | m^{-1/2}
\psi_{n-1}, \psi_{n+1} | lastni funkciji sosednjih nivojev | | m^{-1/2}
\psi_0 | osnovno stanje | \psi_0 \propto \mathrm e^{-\xi^2/2} | m^{-1/2}
V | potencialna energija | V = \frac{1}{2}kx^2 | J
k | konstanta vezi | k = \mu\omega^2 | N/m
k_{\mathrm H}, k_{\mathrm D} | hitrostni konstanti za vodik in devterij | |
x | odmik od ravnovesne lege | x = r - r_0 | m
r | razdalja med atomoma | | m
\mu | reducirana masa | \mu = \frac{m_1m_2}{m_1 + m_2} | kg
\mu' | reducirana masa z drugim izotopom | | kg
\mu_{\mathrm H}, \mu_{\mathrm D} | reducirani masi za vodik in devterij | | kg
M | skupna masa | M = m_1 + m_2 | kg
m | masa delca | | kg
\omega | krožna frekvenca | \omega = \sqrt{\frac{k}{\mu}} | s^{-1}
b | dolžina oscilatorja | b = \sqrt{\frac{\hbar}{\mu\omega}} | m
\xi | brezrazsežni odmik | \xi = \frac{x}{b} | –
\varepsilon | brezrazsežna energija | \varepsilon = \frac{E}{\hbar\omega} | –
E | energija | | J
E_n | energija n-tega nivoja | E_n = \hbar\omega\left(n + \frac{1}{2}\right) | J
E_0 | ničelna energija | E_0 = \frac{1}{2}\hbar\omega | J
E_j | energija oscilatorja s steno | | J
\Delta E_0 | razlika ničelnih energij | | J
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
h | Planckova konstanta | | J\,s
\hat a | operator zniževanja | | –
\hat H | Hamiltonov operator | | J
n | kvantno število | | –
j | zaporedna številka nivoja ob steni | | –
H_n | Hermitov polinom | | –
H_{n+1}, H_{n-1} | sosednja Hermitova polinoma | | –
p | gibalna količina | | kg\,m/s
\sigma_x | standardni odklon lege | | m
\sigma_p | standardni odklon gibalne količine | | kg\,m/s
\tilde\nu | valovno število | \tilde\nu = \frac{\Delta E}{hc} | cm^{-1}
\tilde\nu_e | harmonsko valovno število | | cm^{-1}
\tilde\nu_{\mathrm H}, \tilde\nu_{\mathrm D} | valovni števili za vodik in devterij | | cm^{-1}
\tilde\nu_{0\to v} | valovno število prehoda iz osnovnega stanja | | cm^{-1}
x_e | anharmoničnost | | –
G | nihajni člen (energija v valovnih številih) | | cm^{-1}
v | nihajno kvantno število | | –
c | hitrost svetlobe | | m/s
c_0 | prekrivanje s premaknjenim osnovnim stanjem | c_0 = \mathrm e^{-d^2/(4b^2)} | –
d | premik ravnovesne lege | d = \frac{q\mathcal E}{m\omega^2} | m | pokončen: znak za odvajanje
I | dani integral Gaussove funkcije | | –
P | verjetnost zunaj obračališč | | –
R | plinska konstanta | | J\,mol^{-1}\,K^{-1}
T | temperatura | | K
t | čas | | s
e | osnova naravnih logaritmov | | –
:::

<<RACUN
odvod: -x*exp(-x^2/2) | x | (x^2-1)*exp(-x^2/2)
odvod: (1-x^2)*exp(-x^2/2) | x | (x^3-3*x)*exp(-x^2/2)
enako: -4+2*x*4*x+(2*x^2-1) | 5*(2*x^2-1)
enako: 2*x*(4*x^2-2)-4*(2*x) | 8*x^3-12*x
vrednost: 12*15.994915/(12+15.994915) | 6.8562
vrednost: 13.003355*15.994915/(13.003355+15.994915) | 7.1724
vrednost: 6.8562*1.660539*10^(-27)*(2*pi*2.99792458*10^10*2143.27)^2 | 1855.6
vrednost: 2143.27/2 | 1071.6
vrednost: 2143.27/(2*8065.54) | 0.13287
vrednost: 2143.27*sqrt(6.85621/7.17241) | 2095.5
vrednost: 2*pi*2.99792458*10^10*2143.27/10^14 | 4.0372
vrednost: exp(-1.4387769*2143.27/298.15)*10^5 | 3.22
vrednost: 2*sqrt(3)/sqrt(pi)*exp(-3)+0.01431 | 0.1116
vrednost: 2*pi*2.99792458*10^10*2886/10^14 | 5.436
vrednost: sqrt(1.0545718*10^(-34)/(0.97959*1.660539*10^(-27)*5.43623*10^14))*10^12 | 10.92
vrednost: 10.92/127*100 | 8.6
vrednost: (2*2886-5668)/2 | 52
vrednost: 2886+2*52 | 2990
vrednost: 3*2990-12*52 | 8346
vrednost: 2990^2/(4*52)/1000 | 42.981
vrednost: 2990/2-52/4 | 1482
vrednost: 42981.25-1482 | 41499
vrednost: 41499/8065.54 | 5.145
vrednost: 35748/8065.54 | 4.432
vrednost: 41499/35748 | 1.161
vrednost: 2990*sqrt(0.51438)-2*52*0.51438 | 2090.9
vrednost: 2145.16-2*27.18 | 2090.8
vrednost: 2900*sqrt(0.9297/1.7246) | 2129
vrednost: (2900-2129.3)/2*0.0119627 | 4.61
vrednost: exp(4.61/2.579) | 5.97
vrednost: 1.602*10^(-20)/(6.636*10^(-26)*(2*pi*10^6)^2)*10^9 | 6.115
vrednost: sqrt(1.0545718*10^(-34)/(6.636*10^(-26)*2*pi*10^6))*10^9 | 15.90
vrednost: 6.115^2/(2*15.90^2) | 0.0740
vrednost: 1855.6*(2169.8/2143.27)^2 | 1902
vrednost: exp(-0.0740) | 0.929
vrednost: 2/sqrt(pi) | 1.128
vrednost: pi^(-1/4)*exp(-1/2) | 0.4556
vrednost: sqrt(2)*0.45558 | 0.6443
vrednost: 0.64429-sqrt(1/2)*0.45558 | 0.3221
vrednost: sqrt(2/3)*(0.32214-0.64429) | -0.2630
vrednost: 0.2076/10.92 | 0.0190
vrednost: 0.20*3.5 | 0.70
vrednost: 2886*0.7172 | 2070
vrednost: 2990*sqrt(0.51438) | 2144
vrednost: 1.90441/0.97959 | 1.944
>>
