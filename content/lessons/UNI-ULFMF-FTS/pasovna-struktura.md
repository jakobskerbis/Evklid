---
stanje: osnutek
avtor: AI
---

## Zakaj se tega učimo

V obratu, ki nanaša kovinske plasti, želijo vedeti, koliko prevodnih elektronov ima kovina. Trak s tokom postavijo v magnetno polje in izmerijo prečno, Hallovo napetost. Iz nje po modelu prostih elektronov izračunajo gostoto nosilcev in jo delijo z gostoto zunanjih elektronov. Če model drži, dobijo $1$.

| kovina | elektroni | razmerje |
|---|---|---|
| natrij | $1$ | $1{,}2$ |
| baker | $1$ | $1{,}5$ |
| indij | $3$ | $-0{,}3$ |

Srednji stolpec je število zunanjih elektronov na atom. Razmerja so izmerjene vrednosti za zelo čiste in hladne kristale v močnem polju (učno gradivo MIT). Natrij se približno ujema. Indij pa se obnaša, kot da tok nosijo *pozitivni* delci, in to trikrat redkejši od pričakovanih. V žici so vendar le elektroni in mirujoči ioni.

Model prostih elektronov tega ne pojasni, ker ne upošteva kristala. V Primeru 4 boš število $-0{,}3$ napovedal s štetjem.

## Razlaga

### Ista mreža, dve nasprotni poti

V lekciji *Molekule in trdna snov* smo začeli z ločenimi atomi in jih povezali v verigo: iz atomskih nivojev so nastali pasovi. Tu gremo z nasprotnega konca. Začnemo s popolnoma prostim elektronom in počasi vklopimo mrežo. Spet dobimo pasove in reže. Primerjajmo prost elektron in elektron v kristalu:

| | prost | v kristalu |
|---|---|---|
| stanje | $\mathrm e^{\mathrm i\vec k\cdot\vec r}$ | moduliran val |
| energija | $\hbar^2k^2/2m_e$ | pasovi $E_n(\vec k)$ |
| hitrost | $\hbar\vec k/m_e$ | naklon pasu |

Predpostavka vse lekcije: elektroni se gibljejo neodvisno v skupnem periodičnem potencialu, ki vpliv drugih elektronov upošteva le povprečno.

### Blochov izrek

**Izrek.** Naj za vsak mrežni vektor $\vec R$ velja $V(\vec r + \vec R) = V(\vec r)$. Lastna stanja elektrona lahko izberemo tako, da je

$$\psi_{\vec k}(\vec r) = \mathrm e^{\mathrm i\vec k\cdot\vec r}\,u_{\vec k}(\vec r)$$

kjer ima $u_{\vec k}$ periodo mreže.

**Dokaz.** Naj operator $\hat T_{\vec R}$ funkcijo premakne: $\hat T_{\vec R}\psi(\vec r) = \psi(\vec r + \vec R)$. Kinetična energija se s premikom ne spremeni, potencial prav tako ne, zato $\hat T_{\vec R}$ komutira s $\hat H$. Premiki komutirajo tudi med seboj. Pri periodičnih robnih pogojih ohranjajo normo, zato obstajajo skupna lastna stanja:

$$\psi(\vec r + \vec R) = c(\vec R)\,\psi(\vec r)$$

Zaradi norme je $\lvert c\rvert = 1$. Dva zaporedna premika sta en sam, zato je $c(\vec R + \vec R') = c(\vec R)\,c(\vec R')$. Obema zahtevama ustreza $c(\vec R) = \mathrm e^{\mathrm i\vec k\cdot\vec R}$ z realnim $\vec k$. Funkcija $u = \mathrm e^{-\mathrm i\vec k\cdot\vec r}\psi$ je potem periodična. $\blacksquare$

Tri posledice:

1. **Oznaka $\vec k$ ni enolična.** Za vektor recipročne mreže je $\mathrm e^{\mathrm i\vec G\cdot\vec R} = 1$, zato $\vec k$ in $\vec k + \vec G$ označujeta isti faktor $c$. Dovolj je prva Brillouinova cona, tako kot pri fononih.
2. **Štetje.** Kristal z $N$ primitivnimi celicami ima v coni $N$ dovoljenih $\vec k$. Vsak pas sprejme $2N$ elektronov, torej **dva na celico**.
3. **Popoln kristal ne povzroča upora.** Blochovo stanje je lastno stanje, zato se v mirujoči popolni mreži elektron ne sipa. Upor nastane zaradi motenj: nihanja mreže, primesi in napak.

### Skoraj prost elektron: kje nastane reža

Naj bo potencial šibek. Mreža poveže val $k$ le z valovi $k + G$, tako kot pri uklonu rentgenskih žarkov. Če imata povezana valova različni energiji, je učinek majhen. Velik je takrat, kadar sta energiji enaki: $\lvert k\rvert = \lvert k - G\rvert$. To je Braggov pogoj. V verigi z razmikom $a$ je prvič izpolnjen na robu cone, $k = \frac{\pi}{a}$, $G = \frac{2\pi}{a}$.

**Izrek.** Naj bo $V_G$ Fourierov koeficient potenciala s povprečjem nič in $\lvert V_G\rvert$ mnogo manjši od $E_0 = \frac{\hbar^2}{2m_e}\left(\frac{\pi}{a}\right)^2$. Blizu roba cone sta v najnižjem približku energiji

$$E_\pm = \frac{\varepsilon_1 + \varepsilon_2}{2} \pm \sqrt{\left(\frac{\varepsilon_1 - \varepsilon_2}{2}\right)^2 + \lvert V_G\rvert^2}$$

kjer je $\varepsilon_1 = \frac{\hbar^2k^2}{2m_e}$ in $\varepsilon_2 = \frac{\hbar^2(k - G)^2}{2m_e}$. Na robu je reža

$$E_g = 2\lvert V_G\rvert$$

**Izpeljava.** Nastavek je $\psi = A\,\mathrm e^{\mathrm ikx} + B\,\mathrm e^{\mathrm i(k - G)x}$. Druge valove opustimo, ker so energijsko daleč. Schrödingerjeva enačba da sistem

$$(\varepsilon_1 - E)A + V_GB = 0$$

$$V_G^*A + (\varepsilon_2 - E)B = 0$$

Neničelna rešitev obstaja, če je $(\varepsilon_1 - E)(\varepsilon_2 - E) = \lvert V_G\rvert^2$. Rešitvi te kvadratne enačbe sta $E_\pm$. Na robu je $\varepsilon_1 = \varepsilon_2 = E_0$ in $E_\pm = E_0 \pm \lvert V_G\rvert$. $\blacksquare$

Na robu sta stanji stoječa vala, $\cos\frac{\pi x}{a}$ in $\sin\frac{\pi x}{a}$. Eden je zgoščen ob ionih, drugi med njimi, zato imata različno energijo. V aplikaciji z drsnikom vklopi mrežo. Kje krivulja zapusti parabolo?

:::risba graf
opis: Energija elektrona v verigi v odvisnosti od valovnega vektorja, v enotah π/a in E₀. Črtkana parabola je prost elektron. Polni krivulji ji sledita, pri vrednostih ±1 pa je med njima reža {2*v:.2} enote. Ob reži sta krivulji vodoravni.
x: -1,8 .. 1,8 | 0,5 | ka/π
y: 0 .. 3,5 | 0,5 | E/E₀
drsnik: v | 0 .. 0,6 | 0,1 | 0,2 | jakost mreže V/E₀
f: x^2 | siva črtkano
f: 1+(abs(x)-1)^2-sqrt(4*(abs(x)-1)^2+v^2) | modra debelo | -1 .. 1
f: 1+(abs(x)-1)^2+sqrt(4*(abs(x)-1)^2+v^2) | oranžna debelo | 1 .. 1,8
f: 1+(abs(x)-1)^2+sqrt(4*(abs(x)-1)^2+v^2) | oranžna debelo | -1,8 .. -1
napis: 1,4; 0,6 | prvi pas | sredina
napis: 0,75; 2,6 | drugi pas | sredina
podnapis: Reža na robu cone je {2*v:.2} E₀
:::

:::premisli
V verigi je pri vsakem robu cone reža, naj bo mreža še tako šibka. V dveh ali treh razsežnostih pa kristal z dvema elektronoma na celico pogosto ostane kovina. Zakaj?
---
Oglišče cone je od njenega središča dlje kot sredina stranice. Pri šibki mreži je vrh prvega pasu v oglišču višje kot dno drugega na sredini stranice. Pasova se prekrivata, elektroni pa prestopijo v drugi pas, preden napolnijo prvega. Račun je v Nalogi 1.
:::

### Hitrost in efektivna masa

Hitrost valovnega paketa je skupinska hitrost. Zunanja sila $\vec F$ spreminja $\vec k$:

$$\vec v = \frac{1}{\hbar}\frac{\partial E}{\partial\vec k}, \qquad \hbar\,\frac{\mathrm d\vec k}{\mathrm dt} = \vec F$$

Enačbi sta **polklasični**. Veljata, če je polje šibko, če se počasi spreminja na razdalji mnogo celic in če elektron ne preskoči v drug pas. Sila mreže je že skrita v $E(\vec k)$. Količina $\hbar\vec k$ zato ni gibalna količina elektrona. Na robu cone iz zgornje slike je naklon pasu nič, zato je nič tudi povprečna hitrost elektrona, čeprav je $\hbar k = \frac{\hbar\pi}{a}$.

Odvod hitrosti po času je v eni razsežnosti $\frac{\mathrm dv}{\mathrm dt} = \frac{1}{\hbar}\frac{\mathrm d^2E}{\mathrm dk^2}\frac{\mathrm dk}{\mathrm dt}$. Primerjava z $F = ma$ vpelje novo maso.

**Definicija.** **Efektivna masa** v ekstremu pasu je določena z ukrivljenostjo:

$$\frac{1}{m^*} = \frac{1}{\hbar^2}\,\frac{\mathrm d^2E}{\mathrm dk^2}$$

V kristalu je lahko odvisna od smeri. Silicij ima ob dnu prevodnega pasu vzdolžno maso $0{,}98\,m_e$ in prečno $0{,}19\,m_e$.

Kaj napove skoraj prost elektron? Naj bo $\kappa$ oddaljenost od roba cone. Za majhne $\kappa$ razvijemo $E_\pm$ in dobimo

$$E_\pm \approx E_0 \pm \lvert V_G\rvert + \frac{\hbar^2\kappa^2}{2m_e}\left(1 \pm \frac{2E_0}{\lvert V_G\rvert}\right)$$

$$\frac{m_e}{m^*_\pm} = 1 \pm \frac{2E_0}{\lvert V_G\rvert}$$

*Preizkus:* za $E_0 = 2{,}35\,\mathrm{eV}$ in $\lvert V_G\rvert = 0{,}25\,\mathrm{eV}$ je zgoraj $m^* \approx 0{,}051\,m_e$, spodaj $-0{,}056\,m_e$.

Iz modela preberemo dvoje. **Ožja reža pomeni lažji elektron.** Ob *vrhu* pasu pa je efektivna masa **negativna**: sila v desno elektron pospeši v levo.

### Vrzel: pas, ki mu nekaj manjka

**Izrek.** Popolnoma zaseden pas ne prispeva k električnemu toku.

**Dokaz.** Potencial je realen, zato je hkrati s $\psi$ rešitev tudi $\psi^*$, ki pripada $-\vec k$. Sledi $E(-\vec k) = E(\vec k)$ in $\vec v(-\vec k) = -\vec v(\vec k)$. Hitrosti se v polnem pasu po parih izničijo. Polje vse $\vec k$ premakne enako; kar na eni strani zapusti cono, je enakovredno stanju na drugi strani. Pas ostane poln. $\blacksquare$

Zdaj odstranimo en elektron iz stanja $\vec k_p$. Tok preostalih je tok polnega pasu, torej nič, zmanjšan za prispevek manjkajočega:

$$\vec j = 0 - \frac{(-e_0)\,\vec v(\vec k_p)}{V} = \frac{+e_0\,\vec v(\vec k_p)}{V}$$

Skoraj poln pas je torej enakovreden enemu delcu z nabojem $+e_0$. To je **vrzel**. Prazno stanje se v polju premika skupaj z drugimi, zato je njegov pospešek $\frac{-e_0\vec E}{m^*}$. Ob vrhu pasu je $m^* < 0$ in pospešek kaže *v smeri* polja:

| | dno pasu | vrh pasu |
|---|---|---|
| nosilec | elektron | vrzel |
| naboj | $-e_0$ | $+e_0$ |
| masa | $m^* > 0$ | $m_h = -m^* > 0$ |

Vrzel je kratek opis gibanja vseh preostalih elektronov.

:::premisli
Polprevodnik ima nekaj elektronov ob dnu prevodnega pasu in nekaj vrzeli ob vrhu valenčnega. Električno polje kaže v desno. V katero smer pospešujejo elektroni in v katero vrzeli? Se njuna prispevka k toku seštejeta ali odštejeta?
---
Elektroni ob dnu pospešujejo v levo, njihov naboj je negativen, zato njihov tok kaže v desno. Vrzeli s pozitivnim nabojem in pozitivno maso pospešujejo v desno, tok prav tako kaže v desno. Prispevka se seštejeta. Predznak nosilcev razkrije šele magnetno polje.
:::

### Kje leži Fermijeva energija

O prevajanju odločata dve stvari: koliko elektronov pride na celico in ali se pasova prekrivata.

| $E_F$ pri $T = 0$ | snov |
|---|---|
| v enem ali več pasovih | prevodnik |
| v ozki reži | polprevodnik |
| v široki reži | izolator |

Iz štetja sledi: *liho* število elektronov na primitivno celico pusti vsaj en pas delno zaseden. V modelu neodvisnih elektronov je tak kristal kovina. *Sodo* število režo dovoljuje, ne pa zagotavlja. Meja med polprevodnikom in izolatorjem je dogovor.

V polprevodniku lego $E_F$ nastavimo s primesmi. Naj bo $E_c$ dno prevodnega in $E_v$ vrh valenčnega pasu. Če je $E_F$ v reži in od obeh robov oddaljen za več $k_BT$, Fermi-Diracovo porazdelitev nadomesti Boltzmannova:

$$n = N_c\,\mathrm e^{-(E_c - E_F)/(k_BT)}$$

$$p = N_v\,\mathrm e^{-(E_F - E_v)/(k_BT)}$$

**Efektivni gostoti stanj** $N_c$ in $N_v$ rasteta kot $T^{3/2}$. V siliciju pri $300\,\mathrm K$ vzemimo $N_c = 2{,}9\cdot10^{19}\,\mathrm{cm^{-3}}$ in $N_v = 3{,}1\cdot10^{19}\,\mathrm{cm^{-3}}$. Zmnožek $np = n_i^2$ od $E_F$ ni odvisen.

Naj bodo vsi donorji ionizirani in $n_i \ll N_D \ll N_c$. Potem je $n \approx N_D$ in

$$E_c - E_F = k_BT\ln\frac{N_c}{N_D}$$

Pri akceptorjih je podobno $E_F - E_v = k_BT\ln\frac{N_v}{N_A}$. V čistem siliciju je $E_F$ le $\frac{1}{2}k_BT\ln\frac{N_v}{N_c} \approx 1\,\mathrm{meV}$ nad sredino reže.

:::risba skica
opis: Trije stolpci pasov v siliciju pri 300 kelvinih z režo 1,12 elektronvolta. Levo, tip n iz Primera 2, je Fermijeva energija 0,25 elektronvolta pod dnom prevodnega pasu. Na sredini, čisti silicij, je na sredini reže. Desno, tip p, je 0,15 elektronvolta nad vrhom valenčnega pasu.
območje: -0,2; -1,4 .. 8,2; 4,7
enota: 36
pravokotnik: 0,2; 3,36 .. 2,2; 4,1 | siva
pravokotnik: 0,2; -0,7 .. 2,2; 0 | siva polno
pravokotnik: 3; 3,36 .. 5; 4,1 | siva
pravokotnik: 3; -0,7 .. 5; 0 | siva polno
pravokotnik: 5,8; 3,36 .. 7,8; 4,1 | siva
pravokotnik: 5,8; -0,7 .. 7,8; 0 | siva polno
črta: 0,2; 2,62 -> 2,2; 2,62 | rdeča črtkano
črta: 3; 1,68 -> 5; 1,68 | rdeča črtkano
črta: 5,8; 0,45 -> 7,8; 0,45 | rdeča črtkano
napis: 1,2; 2,2 | E_F | sredina
napis: 4; 2,1 | E_F | sredina
napis: 6,8; 0,9 | E_F | sredina
napis: 1,2; -1,1 | tip n | sredina
napis: 4; -1,1 | čisti | sredina
napis: 6,8; -1,1 | tip p | sredina
napis: 4; 4,4 | prevodni pas | sredina
podnapis: Spodaj valenčni, zgoraj prevodni pas; vmes je reža 1,12 eV.
:::

Če se tip n in tip p dotakneta, se morata Fermijevi energiji izenačiti. Kaj iz tega nastane, pove lekcija *Diode*.

## Rešeni primeri

Podatki o rezinah in modelnih kristalih so izmišljeni. Uporabljamo $k_BT = 0{,}025852\,\mathrm{eV}$ pri $300\,\mathrm K$, $\frac{h^2}{8m_e} = 0{,}37603\,\mathrm{eV\,nm^2}$ in $hc = 1239{,}84\,\mathrm{eV\,nm}$.

### Primer 1 (lažji): reža iz šibke mreže

Za infrardečo kamero teleskopa iščejo snov. V preprostem modelu je elektron v verigi z $a = 0{,}40\,\mathrm{nm}$ in $\lvert V_G\rvert = 0{,}25\,\mathrm{eV}$. Kolikšni sta energiji obeh pasov na robu cone in do katere valovne dolžine snov zazna svetlobo?

**Podatki:** $a = 0{,}40\,\mathrm{nm}$, $\lvert V_G\rvert = 0{,}25\,\mathrm{eV}$
**Iščemo:** $E_-$, $E_+$, največjo valovno dolžino $\lambda$

:::formula
$E_0 = \dfrac{h^2}{8m_ea^2}$, $\quad E_\pm = E_0 \pm \lvert V_G\rvert$, $\quad \lambda = \dfrac{hc}{E_g}$
:::

**Rešitev:**

1. $E_0 = \dfrac{0{,}37603}{0{,}40^2} \approx 2{,}35$ (v $\mathrm{eV}$).
2. $E_- = 2{,}35 - 0{,}25 = 2{,}10$ in $E_+ = 2{,}35 + 0{,}25 = 2{,}60$ (v $\mathrm{eV}$).
3. Reža je $0{,}50\,\mathrm{eV}$, zato je $\lambda = \dfrac{1239{,}84}{0{,}50} \approx 2480$ (v $\mathrm{nm}$).
4. Odgovor: roba sta pri $2{,}10$ in $2{,}60\,\mathrm{eV}$, snov zazna svetlobo do približno $2{,}5\,\mathrm{\mu m}$.

### Primer 2: iz tipa n v tip p

Rezina silicija ima $N_D = 2{,}0\cdot10^{15}\,\mathrm{cm^{-3}}$ donorjev. V peči vanjo vnesejo še $N_A = 1{,}0\cdot10^{17}\,\mathrm{cm^{-3}}$ atomov bora. Kje je $E_F$ prej in kje potem, pri $300\,\mathrm K$? Reža je $1{,}12\,\mathrm{eV}$, vse primesi so ionizirane.

**Podatki:** $N_D$, $N_A$, $E_g$ v besedilu, $N_c = 2{,}9\cdot10^{19}$, $N_v = 3{,}1\cdot10^{19}\,\mathrm{cm^{-3}}$
**Iščemo:** lego $E_F$ pred obdelavo in po njej

:::formula
$E_c - E_F = k_BT\ln\dfrac{N_c}{n}$, $\quad E_F - E_v = k_BT\ln\dfrac{N_v}{p}$
:::

**Rešitev:**

1. Prej je $n \approx N_D$: $E_c - E_F = 0{,}025852\cdot\ln\dfrac{2{,}9\cdot10^{19}}{2{,}0\cdot10^{15}} \approx 0{,}248$ (v $\mathrm{eV}$).
2. Potem elektroni donorjev zapolnijo del vrzeli. Ostane $p \approx N_A - N_D = 9{,}8\cdot10^{16}\,\mathrm{cm^{-3}}$.
3. $E_F - E_v = 0{,}025852\cdot\ln\dfrac{3{,}1\cdot10^{19}}{9{,}8\cdot10^{16}} \approx 0{,}149$ (v $\mathrm{eV}$).
4. Prej je bila $E_F$ za $1{,}12 - 0{,}248 = 0{,}872$ (v $\mathrm{eV}$) nad $E_v$. Premik je $0{,}872 - 0{,}149 = 0{,}723$ (v $\mathrm{eV}$) navzdol.
5. Odgovor: $E_F$ se z $0{,}25\,\mathrm{eV}$ pod prevodnim pasom preseli na $0{,}15\,\mathrm{eV}$ nad valenčnega.

### Primer 3 (izpitna raven): šest dolin v siliciju

Prevodni pas silicija ima šest enakovrednih minimumov (dolin). V vsakem je masa v eni smeri $m_l = 0{,}98\,m_e$, v drugih dveh $m_t = 0{,}19\,m_e$. (a) Izračunaj $N_c$ pri $300\,\mathrm K$. (b) Za $N_D = 1{,}0\cdot10^{16}\,\mathrm{cm^{-3}}$ določi $E_c - E_F$ pri $300$ in $400\,\mathrm K$. (c) Ali je pri $400\,\mathrm K$ še upravičeno vzeti $n \approx N_D$? Reža naj ostane $1{,}12\,\mathrm{eV}$, $N_v = 3{,}1\cdot10^{19}\,\mathrm{cm^{-3}}$ pri $300\,\mathrm K$. Za eno dolino z maso $m$ v vseh smereh je $N_1 = 2\left(\frac{2\pi mk_BT}{h^2}\right)^{3/2}$; za $m = m_e$ je to $2{,}509\cdot10^{19}\,\mathrm{cm^{-3}}$ pri $300\,\mathrm K$.

**Podatki:** $m_l$, $m_t$, $N_D$, $E_g$, $N_v$ v besedilu
**Iščemo:** $N_c$, $E_c - E_F$ pri dveh temperaturah, $n_i$ pri $400\,\mathrm K$

:::formula
$N_c = 6N_1$ z $m = (m_lm_t^2)^{1/3}$, $\quad n_i = \sqrt{N_cN_v}\,\mathrm e^{-E_g/(2k_BT)}$
:::

**Rešitev:**

1. (a) Energija doline je $E - E_c = \frac{\hbar^2k_x^2}{2m_l} + \frac{\hbar^2(k_y^2 + k_z^2)}{2m_t}$. Ploskve enake energije so elipsoidi s prostornino, sorazmerno s $\sqrt{m_lm_t^2}$. V krogli bi bila sorazmerna z $m^{3/2}$, zato je $m = (m_lm_t^2)^{1/3}$.
2. $m = (0{,}98\cdot0{,}19^2)^{1/3} \approx 0{,}328$ (v enotah $m_e$) in $N_c = 6\cdot0{,}328^{3/2}\cdot2{,}509\cdot10^{19} \approx 2{,}83\cdot10^{19}$ (v $\mathrm{cm^{-3}}$). Viri navajajo od $2{,}8$ do $2{,}9\cdot10^{19}$.
3. (b) Pri $300\,\mathrm K$: $0{,}025852\cdot\ln\dfrac{2{,}83\cdot10^{19}}{10^{16}} \approx 0{,}205$ (v $\mathrm{eV}$).
4. Pri $400\,\mathrm K$ je $k_BT = 0{,}034469\,\mathrm{eV}$ in $N_c = 2{,}83\cdot10^{19}\cdot\left(\frac{4}{3}\right)^{3/2} \approx 4{,}36\cdot10^{19}$ (v $\mathrm{cm^{-3}}$). Dobimo $0{,}034469\cdot\ln\dfrac{4{,}36\cdot10^{19}}{10^{16}} \approx 0{,}289$ (v $\mathrm{eV}$).
5. (c) $N_v$ zraste na $4{,}77\cdot10^{19}\,\mathrm{cm^{-3}}$, zato je $n_i = 4{,}56\cdot10^{19}\cdot\mathrm e^{-1{,}12/0{,}068939} \approx 4{,}0\cdot10^{12}$ (v $\mathrm{cm^{-3}}$).
6. Odgovor: $N_c \approx 2{,}8\cdot10^{19}\,\mathrm{cm^{-3}}$; $0{,}21$ in $0{,}29\,\mathrm{eV}$; $n_i$ je še $2500$-krat manjši od $N_D$, zato je približek dober. Pri segrevanju se $E_F$ pomika proti sredini reže.

### Primer 4 – zdaj ti: indij z začetka

V čistem in hladnem kristalu v zelo močnem magnetnem polju vsi nosilci potujejo prečno z enako hitrostjo, ne glede na maso in predznak. (Pogoj je, da se njihove tirnice v polju sklenejo.) Hallov koeficient je tedaj $R_H = \frac{1}{e_0(p - n)}$. Indij ima en atom na primitivno celico in tri zunanje elektrone. Napovej razmerje iz uvoda.

**Podatki:** $3$ elektroni na celico, prvi pas poln; v drugem pasu naj bodo nosilci vrzeli, v tretjem elektroni, višji pasovi so prazni
**Iščemo:** razmerje $r = -\dfrac{1}{R_He_0n_z}$, $n_z$ je gostota zunanjih elektronov

:::formula
$r = \dfrac{n - p}{n_z}$, vsak pas sprejme $2$ elektrona na celico
:::

**Rešitev:**

1. Pri natriju je $p = 0$ in $n = n_z$, zato je $r = 1$.
2. Pri indiju prvi pas vzame dva elektrona. En elektron na celico ostane za drugi in tretji pas.
3. Naj jih bo $x$ v tretjem. Naprej sam: preštej vrzeli v drugem pasu.

:::premisli
Kovina ima tri zunanje elektrone na celico. Prvi pas je poln, v tretjem je $x$ elektronov na celico, drugi pas vsebuje preostale. Koliko je v drugem pasu vrzeli in kolikšna je razlika med številom elektronov in vrzeli, deljena s številom zunanjih elektronov?
---
V drugem pasu je $1 - x$ elektronov, vrzeli je $2 - (1 - x) = 1 + x$. Razlika je $n - p = x - (1 + x) = -1$ na celico in $x$ se pokrajša. Razmerje je $-\frac{1}{3} \approx -0{,}33$, izmerjeno pa $-0{,}3$. Negativni predznak povzročijo vrzeli v drugem pasu.
:::

## Pogoste napake

- **»$\hbar k$ je gibalna količina elektrona.«** To velja za prost elektron. V kristalu je hitrost določena z naklonom $E(k)$.
- **»Elektron se zaletava v ione mreže, zato ima kovina upor.«** V popolni mirujoči mreži je Blochov val lastno stanje. Sipajo ga *odstopanja* od periodičnosti.
- **»Reža je enaka $\lvert V_G\rvert$.«** En rob se spusti in drugi dvigne, vsak za $\lvert V_G\rvert$. Reža je $2\lvert V_G\rvert$.
- **»Dva elektrona na celico, torej izolator.«** Pas bi bil ravno poln, a le, če se ne prekriva z naslednjim. Preveri najvišjo točko prvega in najnižjo točko drugega pasu v *vseh* smereh.

## Povzetek

- **Blochov izrek** v periodičnem potencialu:

$$\psi_{\vec k} = \mathrm e^{\mathrm i\vec k\cdot\vec r}u_{\vec k}(\vec r)$$

- **Štetje:** pas sprejme dva elektrona na primitivno celico.
- **Reža** pri šibki mreži nastane na robu cone:

$$E_g = 2\lvert V_G\rvert$$

- **Efektivna masa** je obratna ukrivljenost pasu:

$$\frac{1}{m^*} = \frac{1}{\hbar^2}\,\frac{\mathrm d^2E}{\mathrm dk^2}$$

- **Hitrost** je naklon pasu, $v = \frac{1}{\hbar}\frac{\mathrm dE}{\mathrm dk}$; poln pas toka ne nosi.
- **Vrzel** je prazno stanje ob vrhu pasu, z nabojem $+e_0$ in maso $-m^*$.
- **Fermijeva energija** v polprevodniku tipa n:

$$E_c - E_F = k_BT\ln\frac{N_c}{N_D}$$

## Za izpit

Znati moraš povedati:

- Blochov izrek s pogoji in dokazom prek premikov;
- zakaj gre v pas $2N$ elektronov in kaj sledi za liho in sodo število;
- izpeljavo reže $2\lvert V_G\rvert$ iz dveh valov in njeno zvezo z Braggovim pogojem;
- polklasični enačbi, definicijo efektivne mase in njen predznak;
- dokaz, da poln pas ne nosi toka, in pomen vrzeli;
- izrazi za $n$, $p$ in $E_F$ s pogoji.

### Naloga 1

Elektroni so v kvadratni mreži z $a = 0{,}40\,\mathrm{nm}$ in šibkim potencialom $V = 2V_1\left(\cos\frac{2\pi x}{a} + \cos\frac{2\pi y}{a}\right)$ z $\lvert V_1\rvert = 0{,}50\,\mathrm{eV}$. Na celico prideta dva elektrona. (a) Izračunaj najvišjo energijo prvega pasu v oglišču cone. (b) Izračunaj najnižjo energijo drugega pasu na sredini stranice. (c) Ali je snov kovina? (d) Pri kateri $\lvert V_1\rvert$ bi se odprla reža? Učinek potenciala upoštevaj le tam, kjer sta valova izrojena.

**Rešitev:**

1. Potencial je vsota dveh enakih verig, zato se energiji obeh smeri seštejeta. Za verigo je prvi pas od približno $0$ do $E_0 - \lvert V_1\rvert$, drugi se začne pri $E_0 + \lvert V_1\rvert$. Kot v Primeru 1 je $E_0 = 2{,}35\,\mathrm{eV}$.
2. (a) V oglišču sta obe smeri na robu: $2\cdot(2{,}35 - 0{,}50) = 3{,}70$ (v $\mathrm{eV}$).
3. (b) Na sredini stranice je ena smer na robu v drugem pasu, druga v središču: $0 + 2{,}35 + 0{,}50 = 2{,}85$ (v $\mathrm{eV}$).
4. (c) Vrh prvega pasu je za $3{,}70 - 2{,}85 = 0{,}85$ (v $\mathrm{eV}$) nad dnom drugega. Pasova se prekrivata. Dva elektrona na celico zasedeta del obeh, snov je kovina z elektroni in vrzelmi.
5. (d) Meja je enačba $2(E_0 - \lvert V_1\rvert) = E_0 + \lvert V_1\rvert$, torej $\lvert V_1\rvert = \frac{E_0}{3} \approx 0{,}78$ (v $\mathrm{eV}$).
6. Odgovor: $3{,}70$ in $2{,}85\,\mathrm{eV}$, kovina; izolator šele nad približno $0{,}8\,\mathrm{eV}$. Tam potencial ni več zelo šibek, zato je to ocena.

### Naloga 2

Na rezini silicija pri $300\,\mathrm K$ v šibkem polju izmerijo Hallov koeficient $R_H = -6{,}24\cdot10^{-3}\,\mathrm{m^3/C}$ in specifični upor $0{,}045\,\mathrm{\Omega\,m}$. Za eno vrsto nosilcev vzemi $R_H = \mp\frac{1}{e_0n}$. (a) Določi tip, gostoto in gibljivost nosilcev. (b) Kje je $E_F$? (c) Koliko bora na enoto prostornine morajo dodati, da bo $E_F$ za $0{,}20\,\mathrm{eV}$ nad $E_v$? $N_c$ in $N_v$ sta kot v Primeru 2. (Meritvi sta izmišljeni.)

**Rešitev:**

1. (a) Predznak je negativen: tip n. $n = \dfrac{1}{1{,}602\cdot10^{-19}\cdot6{,}24\cdot10^{-3}} \approx 1{,}00\cdot10^{21}$ (v $\mathrm{m^{-3}}$), to je $1{,}0\cdot10^{15}\,\mathrm{cm^{-3}}$.
2. Iz $\frac{1}{\varrho_e} = e_0n\mu_n$ sledi $\mu_n = \dfrac{\lvert R_H\rvert}{\varrho_e} = \dfrac{6{,}24\cdot10^{-3}}{0{,}045} \approx 0{,}139$ (v $\mathrm{m^2/(V\,s)}$).
3. (b) $E_c - E_F = 0{,}025852\cdot\ln\dfrac{2{,}9\cdot10^{19}}{1{,}0\cdot10^{15}} \approx 0{,}266$ (v $\mathrm{eV}$).
4. (c) Potrebno je $p = 3{,}1\cdot10^{19}\cdot\mathrm e^{-0{,}20/0{,}025852} \approx 1{,}35\cdot10^{16}$ (v $\mathrm{cm^{-3}}$).
5. Bor mora najprej nadomestiti donorje: $N_A = p + N_D \approx 1{,}45\cdot10^{16}$ (v $\mathrm{cm^{-3}}$).
6. Odgovor: tip n, $10^{15}\,\mathrm{cm^{-3}}$, $0{,}14\,\mathrm{m^2/(V\,s)}$; $0{,}27\,\mathrm{eV}$ pod $E_c$; $1{,}5\cdot10^{16}\,\mathrm{cm^{-3}}$ bora.

### Naloga 3

a) Navedi in dokaži Blochov izrek. b) Dokaži, da poln pas ne prispeva k toku. c) Utemelji, ali drži: »Elektron v Blochovem stanju s $k = \frac{\pi}{a}$ ima gibalno količino $\frac{\hbar\pi}{a}$.«

**Rešitev:**

1. a) Izrek in dokaz sta v razlagi. Ključni koraki: premiki komutirajo s $\hat H$ in med seboj, lastna vrednost ima velikost $1$ in je multiplikativna, zato je $\mathrm e^{\mathrm i\vec k\cdot\vec R}$.
2. b) Iz realnega potenciala sledi $E(-k) = E(k)$, zato je hitrost liha funkcija. V polnem pasu se hitrosti izničijo po parih. Polje premakne vse $k$, zasedenost pa ostane enaka.
3. c) Ne drži. Pri $V_G \ne 0$ je stanje na robu stoječi val, na primer $\cos\frac{\pi x}{a}$. To je enakomerna mešanica valov z gibalnima količinama $\pm\frac{\hbar\pi}{a}$. Povprečje je nič, kar se ujema z ničelnim naklonom pasu.

## Drugače: Na sliki

Elektronova gostota na robu cone, $a$ je razmik med ioni:

:::risba graf
opis: Gostoti dveh stoječih valov v verigi ionov. Modra polna krivulja ima vrhove pri ionih, torej pri 0, 1, 2 in 3 razmikih. Oranžna črtkana krivulja ima vrhove na sredini med ioni in je pri ionih nič.
x: -0,3 .. 3,3 | 1 | x/a
y: -0,4 .. 1,3 | 0,5 | gostota (rel.)
f: cos(pi*x)^2 | modra debelo
f: sin(pi*x)^2 | oranžna črtkano
točka: 0; -0,2 | ion | desno | siva
točka: 1; -0,2 | ion | desno | siva
točka: 2; -0,2 | ion | desno | siva
točka: 3; -0,2 | | desno | siva
podnapis: Polno stanje pod režo, črtkano stanje nad njo
:::

Obe krivulji imata isto valovno dolžino in enako povprečje. Prost elektron bi imel v obeh stanjih enako energijo. Ioni elektron privlačijo, zato je polna krivulja energijsko ugodnejša. Razlika energij je reža.

Če je valovna dolžina malo drugačna, vrhovi niso več pripeti na ione. Učinek se v povprečju skoraj izniči in energija je blizu tisti za prost elektron.

## Drugače: Uporaba v stroki

**Zakaj svetleča dioda ni iz silicija.** Vrh valenčnega in dno prevodnega pasu silicija sta pri različnih $\vec k$. Taka reža je **posredna**. Foton z energijo reže ima valovno dolžino $1{,}1\,\mathrm{\mu m}$ in njegov valovni vektor je približno tisočkrat manjši od velikosti cone. Razlike ne more prevzeti, zato mora sodelovati še fonon in sevanje je malo verjetno. Galijev arzenid in galijev nitrid imata **neposredno** režo in svetita mnogo učinkoviteje.

**Krojenje reže.** Z mešanjem snovi reža zvezno prehaja med vrednostma sestavin. Zlitino $\mathrm{HgCdTe}$ uporabljajo za infrardeče slike, $\mathrm{InGaAsP}$ za optične zveze, zlitine $\mathrm{GaInAlN}$ za zelene, modre in ultravijolične svetleče diode.

## Preveri se

? Zakaj popolnoma zaseden pas ne prispeva k toku?
- Ker elektroni v njem mirujejo.
~ Posamezni elektroni imajo v splošnem hitrost, določeno z naklonom pasu. Izniči se šele vsota.
- Ker nanje električno polje ne deluje.
~ Polje deluje na vse in premakne vse k. Zasedenost pa se ne spremeni, ker je pas poln.
+ Ker na vsako zasedeno stanje s hitrostjo $v$ pride zasedeno stanje s hitrostjo $-v$ in polje tega ne more spremeniti.
- Ker se elektroni v polnem pasu prepogosto sipajo.
~ V polnem pasu ni praznih stanj, v katera bi se sipali.
> $E(-k) = E(k)$, zato je $v(-k) = -v(k)$. Premik vseh $k$ v polju pas le preslika samega vase.

? Graf (izmišljeni podatki) kaže pasova v verigi. Model skoraj prostega elektrona velja. Kolikšen je $\lvert V_G\rvert$ v elektronvoltih?
:::risba graf
opis: Dva pasova v odvisnosti od valovnega vektorja v enotah π/a. Spodnji raste od 0 v sredini do 1,6 elektronvolta na robu cone. Zgornji ima na robu cone najnižjo vrednost 2,4 elektronvolta in proti sredini raste.
x: -1 .. 1 | 0,5 | ka/π
y: 0 .. 4,8 | 0,4 | E (eV)
f: max(0; 2*(1+(abs(x)-1)^2-sqrt(4*(abs(x)-1)^2+0,04))) | modra debelo
f: 2*(1+(abs(x)-1)^2+sqrt(4*(abs(x)-1)^2+0,04)) | oranžna debelo | 0,5 .. 1
f: 2*(1+(abs(x)-1)^2+sqrt(4*(abs(x)-1)^2+0,04)) | oranžna debelo | -1 .. -0,5
:::
= 0,4 eV | 0,05
~ 0,8 | To je reža. Od energije prostega elektrona se vsak rob premakne le za polovico.
~ 1,6 | To je vrh spodnjega pasu, ne razlika.
~ 2,0 | To je energija prostega elektrona na robu cone, na sredini med robovoma.
> Reža je $2{,}4 - 1{,}6 = 0{,}8$ (v $\mathrm{eV}$) in je enaka $2\lvert V_G\rvert$.

? Silicij pri $300\,\mathrm K$ vsebuje $1{,}0\cdot10^{16}\,\mathrm{cm^{-3}}$ ioniziranih akceptorjev in nič donorjev. Koliko elektronvoltov nad vrhom valenčnega pasu je Fermijeva energija? $N_v = 3{,}1\cdot10^{19}\,\mathrm{cm^{-3}}$, $k_BT = 0{,}0259\,\mathrm{eV}$.
= 0,21 eV | 0,01
~ 0,09 | Uporabil si desetiški logaritem namesto naravnega.
~ 0,91 | To je razdalja do prevodnega pasu. Pri tipu p je Fermijeva energija blizu valenčnega.
~ 0,56 | To je sredina reže, torej čisti silicij.
> $E_F - E_v = 0{,}0259\cdot\ln 3100 \approx 0{,}21$ (v $\mathrm{eV}$).

? Dva kristala z enakim razmikom $a$ opišemo z modelom skoraj prostega elektrona. Nad režo ima elektron v kristalu A maso $0{,}05\,m_e$, v kristalu B $0{,}15\,m_e$. Kaj lahko sklepaš o režah?
- A ima širšo režo, ker je elektron v njem hitrejši.
~ Obratno. Majhna masa pomeni veliko ukrivljenost, ta pa nastane ob ozki reži.
- Reži sta enaki, ker je razmik $a$ enak.
~ Razmik določa energijo E₀. Reža je odvisna od jakosti potenciala.
+ B ima približno trikrat širšo režo.
- Nič, ker masa ni povezana z režo.
~ V tem modelu je povezana: m/m* = 1 + 2E₀/|V|.
> Za A je $\frac{2E_0}{\lvert V_G\rvert} = 20 - 1 = 19$, za B $6{,}67 - 1 = 5{,}67$. Razmerje jakosti je $\frac{19}{5{,}67} \approx 3{,}4$.

? Zrcalo je iz mnogo enakih parov tankih prozornih plasti z različnima lomnima količnikoma. V ozkem območju valovnih dolžin odbije skoraj vso svetlobo, čeprav je ne absorbira. Kateri opis ustreza elektronom v kristalu?
- Plasti so primesi, ki svetlobo naključno sipajo.
~ Plasti so urejene periodično. Naključno sipanje ne bi dalo ostro omejenega območja.
+ Periodičnost odpre frekvenčno režo okoli Braggovega pogoja; val s tako frekvenco se v notranjosti ne more širiti.
- Fotoni napolnijo pas do konca in naslednjih pas ne sprejme.
~ Fotoni so bozoni in pasu ne morejo napolniti. Reža nastane iz valovanja, ne iz Paulijevega načela.
- Svetloba v zrcalu dobi negativno maso in se zato obrne.
~ Odboj nastane, ker pri frekvenci v reži ni dovoljenih valov, ne zaradi mase.
> Reža je lastnost valov v periodičnem sredstvu. Paulijevo načelo šele pove, kateri pasovi so zasedeni.

:::simboli
\psi, \psi_{\vec k} | valovna funkcija elektrona | \psi_{\vec k} = \mathrm e^{\mathrm i\vec k\cdot\vec r}u_{\vec k} |
u, u_{\vec k} | periodični del Blochovega stanja | u_{\vec k}(\vec r + \vec R) = u_{\vec k}(\vec r) |
\vec r, x, y | krajevna koordinata elektrona | | m | v Primeru 4 je $x$ število elektronov v tretjem pasu
\vec R | mrežni vektor | | m
c | lastna vrednost premika | c(\vec R) = \mathrm e^{\mathrm i\vec k\cdot\vec R} | –
\vec k, k, k_x, k_y, k_z | valovni vektor elektrona | | m^{-1}
\vec k_p | valovni vektor praznega stanja | | m^{-1}
\kappa | oddaljenost od roba cone | | m^{-1}
G, \vec G | vektor recipročne mreže | G = \frac{2\pi}{a} | m^{-1}
a | razmik v verigi ali kvadratni mreži | | m
V | potencialna energija elektrona; v izrazu za tok prostornina | | J
V_G | Fourierov koeficient potenciala | | J
V_1 | Fourierov koeficient kvadratne mreže | | J
A, B | amplitudi dveh ravnih valov | |
E | energija elektrona | | J
\vec E | jakost električnega polja | | V/m
E_\pm, E_+, E_- | energiji nad režo in pod njo | E_\pm = E_0 \pm \lvert V_G\rvert | J
E_0 | energija prostega elektrona na robu cone | E_0 = \frac{\hbar^2}{2m_e}\left(\frac{\pi}{a}\right)^2 | J
\varepsilon_1, \varepsilon_2 | energiji prostih valov $k$ in $k - G$ | | J
E_g | energijska reža | E_g = 2\lvert V_G\rvert | J
E_F | Fermijeva energija | | J
E_c, E_v | dno prevodnega in vrh valenčnega pasu | | J
\vec v, v | hitrost elektrona | \vec v = \frac{1}{\hbar}\frac{\partial E}{\partial\vec k} | m/s
\vec F | zunanja sila | | N
m | masa enakovredne doline | m = (m_lm_t^2)^{1/3} | kg
m_e | masa prostega elektrona | | kg
m_l, m_t | vzdolžna in prečna masa | | kg
m_h | masa vrzeli | m_h = -m^* | kg
\vec j | gostota toka | | A/m^2
e_0 | osnovni naboj | | C
n, p | gostota prevodnih elektronov in vrzeli | np = n_i^2 | m^{-3}
n_i | gostota nosilcev v čistem polprevodniku | n_i = \sqrt{N_cN_v}\,\mathrm e^{-E_g/(2k_BT)} | m^{-3}
n_z | gostota zunanjih elektronov | | m^{-3}
N_c, N_v | efektivni gostoti stanj | | m^{-3}
N_1 | efektivna gostota stanj ene doline | N_1 = 2\left(\frac{2\pi mk_BT}{h^2}\right)^{3/2} | m^{-3}
N_D, N_A | gostota donorjev in akceptorjev | | m^{-3}
R_H | Hallov koeficient | | m^3/C
r | razmerje iz Hallove meritve | r = -\frac{1}{R_He_0n_z} | –
\lambda | valovna dolžina svetlobe | \lambda = \frac{hc}{E_g} | m | v zmnožku $hc$ je $c$ svetlobna hitrost
k_B | Boltzmannova konstanta | | J/K
T | temperatura | | K
\hbar, h | Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
i | imaginarna enota | \mathrm i^2 = -1 | –
e | osnova naravnih logaritmov | | –
d | znak za diferencial | |
t | čas | | s
\pi | razmerje obsega in premera kroga | | –
:::

<<RACUN
vrednost: 0.37603/0.4^2 | 2.3502
vrednost: 1239.84/0.5 | 2479.7
vrednost: 1/(1+2*2.35/0.25) | 0.050505
vrednost: 1/(1-2*2.35/0.25) | -0.05618
vrednost: 0.025852*ln(2.9*10^19/(2*10^15)) | 0.24771
vrednost: 0.025852*ln(3.1*10^19/(9.8*10^16)) | 0.14882
vrednost: 1.12-0.248-0.149 | 0.723
vrednost: 0.5*0.025852*ln(3.1/2.9) | 0.000862
vrednost: (0.98*0.19^2)^(1/3) | 0.32828
vrednost: 6*0.32828^(3/2)*2.5094 | 2.832
vrednost: 0.025852*ln(2.832*10^3) | 0.20549
vrednost: 2.832*(4/3)^(3/2) | 4.360
vrednost: 0.034469*ln(4360) | 0.28886
vrednost: 3.1*(4/3)^(3/2) | 4.773
vrednost: sqrt(4.36*4.773)*10^19*exp(-1.12/0.068939)/10^12 | 4.013
vrednost: (1-2)/3 | -0.33333
vrednost: 2*(2.35-0.5) | 3.7
resi: 2*(2.35-v)=2.35+v | v | 0.78333
vrednost: 1/(1.602*10^(-19)*6.24*10^(-3))/10^21 | 1.0004
vrednost: 0.00624/0.045 | 0.13867
vrednost: 0.025852*ln(29000) | 0.26563
vrednost: 3.1*10^19*exp(-0.2/0.025852)/10^16 | 1.3537
vrednost: 0.0259*ln(3100) | 0.2082
vrednost: 19/(1/0.15-1) | 3.353
>>
