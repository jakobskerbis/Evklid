---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Izpitna naloga: *Kratka veriga DNA se zapogne sama nase v lasnico. V modelu ima eno zaprto stanje z energijo $0$ in $g = 1{,}0 \cdot 10^{19}$ odprtih stanj z molsko energijo $120\,\mathrm{kJ/mol}$. Pri kateri temperaturi je odprta polovica verig? Kolikšen delež je odprt pri $310\,\mathrm K$? Kako visok vrh pokaže kalorimeter?*

Boltzmannova porazdelitev da razmerje obeh oblik. Za kalorimeter pa potrebujemo toplotno kapaciteto, torej povprečno energijo in njen odziv na temperaturo. Bo treba za vsako količino začeti znova?

Ne. Dovolj je ena sama vsota, ki smo jo v prejšnji lekciji zapisali le zato, da je bila vsota verjetnosti $1$. Nalogo bomo rešili v Primeru 3.

## Razlaga

### Prvi kos: vsota po stanjih

**Definicija.** **Particijska funkcija** (tudi fazna vsota) sistema z energijami mikrostanj $E_r$ v ravnovesju z rezervoarjem temperature $T$ je

$$Z = \sum_r \mathrm e^{-\beta E_r}, \qquad \beta = \frac{1}{k_BT}$$

Vsota gre po *stanjih*. Če seštevaš po nivojih, vsak člen pomnoži z degeneracijo $g_i$. Za eno samo molekulo pišemo $z$.

Če osnovno energijo postavimo na $0$, vsako stanje z $E_r \ll k_BT$ prispeva skoraj $1$, stanje z $E_r \gg k_BT$ skoraj nič. $Z$ zato približno pove, *koliko stanj je pri tej temperaturi dosegljivih*. Pri $T \to 0$ ostane degeneracija osnovnega nivoja.

*Preizkus:* stanja z energijami $0$, $0$ in $10\,k_BT$? $Z = 2 + \mathrm e^{-10} \approx 2$.

### Drugi kos: energija in njeno nihanje

Povprečna energija je $U = \sum_r E_rP_r$. Odvod vsote po $\beta$ pred vsak člen postavi $-E_r$, zato:

$$U = -\frac{\partial \ln Z}{\partial\beta} = k_BT^2\,\frac{\partial\ln Z}{\partial T}$$

Pri odvajanju so nivoji stalni (stalna $V$ in $N$). Še en odvod da razpršenost energije. Oglati oklepaji pomenijo povprečje, $\langle E\rangle = U$:

$$\frac{\partial^2\ln Z}{\partial\beta^2} = \langle E^2\rangle - \langle E\rangle^2$$

Leva stran je $-\frac{\partial U}{\partial\beta}$. Ker je $C_V = \frac{\partial U}{\partial T}$ in $\frac{\partial\beta}{\partial T} = -\frac{1}{k_BT^2}$, sledi

$$C_V = \frac{\langle E^2\rangle - \langle E\rangle^2}{k_BT^2}$$

Toplotna kapaciteta torej meri, kako močno energija sistema *niha*. Zato pri sistemu v ravnovesju z rezervoarjem nikoli ni negativna. Pri $N$ neodvisnih delcih je razpršenost sorazmerna z $N$, relativno nihanje energije pa z $1/\sqrt N$.

*Preizkus:* kaj se zgodi z $U$, če vsem energijam prištejemo $E_0$? $Z$ se pomnoži z $\mathrm e^{-\beta E_0}$, $U$ zraste za $E_0$, $C_V$ ostane enak.

### Tretji kos: prosta energija da vse drugo

Za verjetnosti, ki niso enake, entropijo zapišemo splošneje: $S = -k_B\sum_r P_r\ln P_r$. Če je $\Omega$ stanj enako verjetnih, dobimo znano $k_B\ln\Omega$.

**Izrek.** Za sistem z Boltzmannovo porazdelitvijo je Helmholtzova prosta energija $F = U - TS$ enaka

$$F = -k_BT\ln Z$$

Iz $F(T, V, N)$ dobimo entropijo, tlak in **kemijski potencial** $\mu$ (prirast $F$ ob dodanem delcu, torej energija na delec; molski je $N_A$-krat večji):

$$S = -\left(\frac{\partial F}{\partial T}\right)_{V, N}$$

$$p = -\left(\frac{\partial F}{\partial V}\right)_{T, N}$$

$$\mu = \left(\frac{\partial F}{\partial N}\right)_{T, V}$$

**Dokaz.** Iz $\ln P_r = -\beta E_r - \ln Z$ sledi $S = k_B\beta\sum_r P_rE_r + k_B\ln Z = \frac{U}{T} + k_B\ln Z$, torej $F = -k_BT\ln Z$. Preverimo, da je to res termodinamska entropija. Zapišimo jo kot $S = k_B(\beta U + \ln Z)$. Pri stalnih nivojih je $\mathrm d(\ln Z) = -U\,\mathrm d\beta$, zato

$$\mathrm dS = k_B\left(\beta\,\mathrm dU + U\,\mathrm d\beta - U\,\mathrm d\beta\right) = k_B\beta\,\mathrm dU$$

To je $\mathrm dS = \mathrm dU/T$. Splošno je $\mathrm dU = T\,\mathrm dS - p\,\mathrm dV + \mu\,\mathrm dN$. Od tod $\mathrm dF = -S\,\mathrm dT - p\,\mathrm dV + \mu\,\mathrm dN$ in vse tri zveze. $\blacksquare$

*Preizkus:* sistem ima eno samo stanje z energijo $0$. $Z = 1$, $F = 0$, $S = 0$.

:::premisli
Molekula ima dve obliki. Prva je eno stanje z nižjo energijo, druga ima višjo energijo in veliko stanj. Zakaj pri nizki temperaturi prevlada prva, pri visoki pa druga, in katera količina o tem odloča?
---
Odloča prosta energija oblike. Vsota po $g$ stanjih z energijo $\varepsilon$ je $g\,\mathrm e^{-\varepsilon/(k_BT)}$, zato je $F = \varepsilon - k_BT\ln g$. Pri nizki $T$ je pomembna energija, pri visoki število stanj, ker se člen $k_BT\ln g$ povečuje s temperaturo. Obliki sta enako pogosti, ko sta prosti energiji enaki, torej pri $\varepsilon = k_BT\ln g$. To je tudi najpreprostejši model za taljenje lasnice DNA.
:::

### Četrti kos: neodvisni deli se množijo

Če je energija vsota neodvisnih prispevkov, $E = E_a + E_b$, in lahko vsako stanje prvega dela nastopi z vsakim stanjem drugega, vsota razpade:

$$Z = Z_aZ_b, \qquad \ln Z = \ln Z_a + \ln Z_b$$

Proste energije, energije in entropije se torej seštevajo. Za $N$ enakih neodvisnih delcev ločimo dva primera:

- **Razločljivi** (vsak na svojem mestu v kristalu): $Z = z^N$.
- **Nerazločljivi** (plin): zamenjava dveh molekul ne da novega stanja. Zmnožek $z^N$ vsako razporeditev po različnih stanjih šteje $N!$-krat, zato je
$$Z \approx \frac{z^N}{N!}$$

Približek velja, če je dostopnih enodelčnih stanj mnogo več kot delcev, da dva skoraj nikoli nista v istem. Kaj se zgodi, ko to ne drži, pove lekcija o kvantnih plinih.

*Preizkus:* protein ima dve neodvisni vezavni mesti. Prazno ima utež $1$, zasedeno $x$, zato je za vsako $z = 1 + x$. Skupaj je $Z = (1 + x)^2$, člen $2x$ šteje oba načina z eno vezano molekulo.

### Dva osnovna gradnika

**Dva nivoja** z razmikom $\varepsilon$ in degeneracijo zgornjega $g$: $z = 1 + g\,\mathrm e^{-\beta\varepsilon}$.

**Harmonski oscilator** z energijami $\hbar\omega\left(n + \frac{1}{2}\right)$ da geometrijsko vrsto:

$$z = \frac{\mathrm e^{-x/2}}{1 - \mathrm e^{-x}}, \qquad x = \frac{\hbar\omega}{k_BT}$$

$$U = \frac{\hbar\omega}{2} + \frac{\hbar\omega}{\mathrm e^x - 1}$$

$$C = k_B\,\frac{x^2\,\mathrm e^x}{(\mathrm e^x - 1)^2}$$

:::risba graf
opis: Toplotna kapaciteta v enotah k v odvisnosti od kT deljeno z razmikom nivojev. Oscilator, črtkano: skoraj 0 pri nizki temperaturi, nato raste in se bliža 1. Dva nivoja z degeneracijo zgornjega {g}, polna črta: vrh pri vmesni temperaturi, nato pada proti 0. Pri g = 1 je vrh 0,44.
x: 0 .. 3 | 0,5 | kT/ε
y: 0 .. 1,6 | 0,2 | C/k
drsnik: g | 1 .. 5 | 1 | 1 | degeneracija zgornjega nivoja
f: (1/x)^2*exp(1/x)/(exp(1/x)-1)^2 | oranžna črtkano | 0,05 .. 3
f: g*(1/x)^2*exp(1/x)/(exp(1/x)+g)^2 | modra debelo | 0,05 .. 3
podnapis: Črtkano oscilator (ε = ħω), polno dva nivoja z g = {g}
:::

Obe krivulji se začneta pri nič: ko je $k_BT$ mnogo manjši od razmika, se sistem ne more vzbuditi. Pri oscilatorju je na voljo vedno nov nivo, zato se $C$ bliža klasični vrednosti $k_B$. Dva nivoja se nasitita in $C$ spet pade; vrhu pravimo **Schottkyjeva anomalija**. V aplikaciji povečaj $g$ in opazuj, kaj se zgodi z višino in lego vrha.

Dva nivoja z zelo velikim $g$ so tudi model lasnice DNA z začetka lekcije. Preden računamo, ugibajmo. V skici ima vsako stanje stolpec z višino $\mathrm e^{-E/(RT)}$; energija je na mol, zato namesto $k_B$ stoji $R$. Pri kateri temperaturi je odprta polovica verig? Napovej in segrevaj ter hkrati glej skupno višino stolpcev $z$ in vrh $C$. Nato naj bo odprtih stanj desetkrat več: za koliko se premakne ta temperatura? Formulo za $T_m$, s katero premik tudi izračunaš, izpeljemo v Primeru 3.

:::skica taljenje-lasnice/lasnica
opis: Interaktivna skica. Lasnica DNA ima eno zaprto stanje z energijo 0 in g odprtih z energijo 120 kJ/mol, podatki so izmišljeni. Učenec napove, pri kateri temperaturi je odprta polovica verig, in segreva od 290 do 370 K. Pri g = 10 na 19 je to pri 329,9 K: en odprti stolpec je visok 10 na minus 19, vsi skupaj 1, zato je skupna višina z = 2. Skoraj tam je tudi vrh toplotne kapacitete, 3,98 kJ/(mol K). Pri 310 K je odprtih 5,7 % verig. Desetkrat več odprtih stanj temperaturo zniža na 313,4 K, desetkrat manj jo zviša na 348,2 K.
:::

### Enoatomni plin

Atom naj ima eno samo osnovno stanje in premalo toplotne energije za vzbujena, tako kot argon v sobi. Stanja njegovega gibanja v škatli so tako gosta, da vsoto nadomesti integral po legah in gibalnih količinah, deljen s $h^3$ (eno stanje na prostornino $h^3$ faznega prostora):

$$z = \frac{V}{h^3}\left(\int_{-\infty}^{\infty}\mathrm e^{-\beta p_x^2/(2m)}\,\mathrm dp_x\right)^3 = \frac{V}{\lambda^3}$$

$$\lambda = \frac{h}{\sqrt{2\pi mk_BT}}$$

Vsak od treh enakih integralov je $\sqrt{2\pi mk_BT}$. $\lambda$ je **termična valovna dolžina**. Pogoj za $Z = z^N/N!$ je $\frac{N}{V}\lambda^3 \ll 1$. Pri argonu v sobi je vrednost približno $10^{-7}$.

Stirlingov približek $\ln N! \approx N\ln N - N$ da $\ln Z \approx N\ln\frac{V}{N\lambda^3} + N$. Iz tega in $\lambda \propto T^{-1/2}$ dobimo vse:

- $p = k_BT\,\frac{\partial\ln Z}{\partial V} = \frac{Nk_BT}{V}$, plinska enačba;
- $U = \frac{3}{2}Nk_BT$, kar že poznaš iz kinetične teorije;
- entropija (**Sackur-Tetrodejeva enačba**):

$$S = Nk_B\left(\ln\frac{V}{N\lambda^3} + \frac{5}{2}\right)$$

V njej je Planckova konstanta. Entropija plina, izmerjena s kalorimetrom, torej razkriva kvantno naravo stanj.

### Molekule

Dokler sta vrtenje in nihanje skoraj neodvisna, je $z = z_{\mathrm{tr}}\,z_{\mathrm{rot}}\,z_{\mathrm{nih}}\,z_{\mathrm{el}}$ in njihovi prispevki se seštejejo. Za linearno molekulo pri $T \gg \theta$ je

$$z_{\mathrm{rot}} \approx \frac{T}{\sigma\theta}, \qquad \theta = \frac{hcB}{k_B}$$

$B$ je rotacijska konstanta, $\sigma$ pa pove, koliko zasukov molekulo preslika vase: $2$ za $\mathrm{N_2}$, $1$ za $\mathrm{CO}$. Ker je $\ln z_{\mathrm{rot}} = \ln T + \text{konst.}$, vrtenje k $C_V$ prispeva $k_B$ na molekulo.

:::premisli
Zakaj so toplotne kapacitete $C_V$ dušika, kisika in podobnih lahkih dvoatomnih plinov pri sobni temperaturi blizu $\frac{5}{2}k_B$ na molekulo in ne $\frac{7}{2}k_B$, kolikor da klasični račun z nihanjem vred?
---
Rotacijski razmiki so navadno mnogo manjši od $k_BT$, zato vrtenje prispeva polni $k_B$ poleg $\frac{3}{2}k_B$ gibanja. Nihajni kvant lahkih dvoatomnih molekul je pri sobni temperaturi mnogo večji od $k_BT$. Skoraj vse molekule so v najnižjem nihajnem stanju in toplota ga skoraj ne spremeni. Pri težkih molekulah s šibko vezjo, na primer pri $\mathrm{I_2}$, kjer nihajni kvant ustreza približno $310\,\mathrm K$, nihanje prispeva že pri sobni temperaturi.
:::

## Rešeni primeri

V primerih so $k_B = 1{,}380649 \cdot 10^{-23}\,\mathrm{J/K}$, $h = 6{,}62607 \cdot 10^{-34}\,\mathrm{J\,s}$, $R = 8{,}31446\,\mathrm{J/(mol\,K)}$ in $\mathrm u = 1{,}66054 \cdot 10^{-27}\,\mathrm{kg}$.

### Primer 1 (lažji): kanal v celični membrani

Model ionskega kanala ima tri nedegenerirana stanja: zaprto z energijo $0$, odprto z $2{,}0\,k_BT$ in blokirano z $-1{,}0\,k_BT$ (izmišljeni podatki). Izračunaj $Z$, verjetnosti, $U$, $F$ in $S$.

**Podatki:** $E/(k_BT) = 0$; $2{,}0$; $-1{,}0$
**Iščemo:** $Z$, $P_r$, $U$, $F$, $S$

:::formula
$Z = \sum_r \mathrm e^{-\beta E_r}$, $\quad U = \sum_r E_rP_r$, $\quad F = -k_BT\ln Z$, $\quad S = \dfrac{U - F}{T}$
:::

**Rešitev:**

1. $Z = 1 + \mathrm e^{-2} + \mathrm e^{1} \approx 3{,}854$.
2. Vsak člen delimo z $Z$: zaprto $\dfrac{1}{3{,}854} \approx 0{,}259$, odprto $\dfrac{0{,}1353}{3{,}854} \approx 0{,}035$, blokirano $\dfrac{2{,}7183}{3{,}854} \approx 0{,}705$.
3. $\dfrac{U}{k_BT} = 2 \cdot 0{,}0351 - 0{,}7054 \approx -0{,}635$.
4. $\dfrac{F}{k_BT} = -\ln 3{,}854 \approx -1{,}349$.
5. $\dfrac{S}{k_B} = -0{,}635 + 1{,}349 = 0{,}714$.
6. Odgovor: kanal je odprt $3{,}5\,\%$ časa. Entropija je manjša od $\ln 3 \approx 1{,}10$ (v enotah $k_B$), ker stanja niso enako verjetna.

### Primer 2: nihanje dušika

Nihajni prehod molekule $\mathrm{N_2}$ ima valovno število $2329{,}9\,\mathrm{cm^{-1}}$. Izračunaj molsko toplotno kapaciteto $C_p$ pri $300$ in $1000\,\mathrm K$. Vrednost iz tabel pri $1000\,\mathrm K$ je $32{,}69\,\mathrm{J/(mol\,K)}$.

**Podatki:** $\tilde\nu = 2329{,}9\,\mathrm{cm^{-1}}$, $k_B/(hc) = 0{,}695035\,\mathrm{cm^{-1}/K}$
**Iščemo:** $C_p(300\,\mathrm K)$, $C_p(1000\,\mathrm K)$

:::formula
$\dfrac{C_p}{R} = \dfrac{7}{2} + \dfrac{x^2\,\mathrm e^x}{(\mathrm e^x - 1)^2}$, $\quad x = \dfrac{hc\tilde\nu}{k_BT}$
:::

**Rešitev:**

1. Gibanje prispeva $\frac{3}{2}R$, vrtenje $R$, delo pri stalnem tlaku še $R$: skupaj $\frac{7}{2}R$. Dodamo nihanje.
2. $\dfrac{hc\tilde\nu}{k_B} = \dfrac{2329{,}9}{0{,}695035} \approx 3352$ (v $\mathrm K$).
3. Pri $300\,\mathrm K$ je $x \approx 11{,}17$ in nihajni člen $11{,}17^2 \cdot \mathrm e^{-11{,}17} \approx 0{,}0018$. Zato je $C_p \approx 3{,}502 \cdot 8{,}31446 \approx 29{,}1$ (v $\mathrm{J/(mol\,K)}$).
4. Pri $1000\,\mathrm K$ je $x = 3{,}352$ in nihajni člen
   $$\frac{3{,}352^2 \cdot \mathrm e^{3{,}352}}{(\mathrm e^{3{,}352} - 1)^2} \approx 0{,}4225$$
   $$C_p = 3{,}9225 \cdot 8{,}31446 \approx 32{,}61\,\mathrm{J/(mol\,K)}$$
5. Odgovor: $29{,}1$ in $32{,}6\,\mathrm{J/(mol\,K)}$. Od tabele pri $1000\,\mathrm K$ odstopamo za $0{,}2\,\%$. Prava molekula ni natanko harmonična in se pri vrtenju raztegne.

### Primer 3 (izpitna raven): lasnica DNA

Rešimo nalogo z začetka: eno zaprto stanje z energijo $0$ in $g = 1{,}0 \cdot 10^{19}$ odprtih z molsko energijo $\varepsilon = 120\,\mathrm{kJ/mol}$ (izmišljena podatka; vključujeta tudi vpliv vode). (a) Poišči temperaturo tališča $T_m$, pri kateri je odprta polovica. (b) Kolikšen delež je odprt pri $310\,\mathrm K$? (c) Izpelji presežno molsko toplotno kapaciteto in njeno vrednost pri $T_m$. (d) Oceni širino prehoda.

**Podatki:** $g = 1{,}0 \cdot 10^{19}$, $\varepsilon = 120\,\mathrm{kJ/mol}$, $T = 310\,\mathrm K$
**Iščemo:** $T_m$, delež $f$, $C(T_m)$, širina

:::formula
$z = 1 + K$, $\quad K = g\,\mathrm e^{-\varepsilon/(RT)}$, $\quad f = \dfrac{K}{1 + K}$
:::

**Rešitev:**

1. (a) Polovica pomeni $K = 1$, zato $\varepsilon = RT_m\ln g$. Ker je $\ln g \approx 43{,}749$, je
   $$T_m = \frac{120\,000}{8{,}31446 \cdot 43{,}749} \approx 329{,}9\,\mathrm K$$
2. (b) $\ln K = 43{,}749 - \dfrac{120\,000}{8{,}31446 \cdot 310} \approx -2{,}808$, torej $K \approx 0{,}0603$ in $f = \dfrac{0{,}0603}{1{,}0603} \approx 0{,}057$.
3. (c) Povprečna molska energija je $U = \varepsilon f$. Iz $\frac{\mathrm d\ln K}{\mathrm dT} = \frac{\varepsilon}{RT^2}$ sledi $\frac{\mathrm df}{\mathrm dT} = f(1 - f)\frac{\varepsilon}{RT^2}$ in
   $$C = \frac{\varepsilon^2}{RT^2}\,f(1 - f)$$
4. Vrh je skoraj natanko pri $T_m$, kjer je $f(1 - f) = \frac{1}{4}$:
   $$C = \frac{120\,000^2}{4 \cdot 8{,}31446 \cdot 329{,}9^2} \approx 3{,}98 \cdot 10^3\,\mathrm{J/(mol\,K)}$$
5. (d) Tangenta v $T_m$ gre od $f = 0$ do $1$ na širini $\dfrac{1}{f'} = \dfrac{4RT_m^2}{\varepsilon} = \dfrac{4 \cdot 8{,}31446 \cdot 329{,}9^2}{120\,000} \approx 30{,}2$ (v $\mathrm K$).
6. Odgovor: $T_m \approx 330\,\mathrm K$ ($57\,^\circ\mathrm C$), pri $310\,\mathrm K$ je odprtih $5{,}7\,\%$, vrh je $4{,}0\,\mathrm{kJ/(mol\,K)}$, prehod je širok približno $30\,\mathrm K$. Prave spremembe faze ena kratka veriga nima; pri istem $T_m$ je prehod ostrejši, če je $\varepsilon$ večji. *Preizkus:* v skici lasnice v Razlagi po segrevanju povleci gumb na $310\,\mathrm K$ in primerjaj delež z (b).

### Primer 4 – zdaj ti: entropija argona

Izračunaj molsko entropijo argona ($39{,}948\,\mathrm u$) pri $298{,}15\,\mathrm K$ in $1\,\mathrm{bar}$ ter jo primerjaj s tabelirano vrednostjo $154{,}846\,\mathrm{J/(mol\,K)}$.

**Podatki:** $m = 39{,}948\,\mathrm u$, $T = 298{,}15\,\mathrm K$, $p = 1{,}00000 \cdot 10^5\,\mathrm{Pa}$
**Iščemo:** molska entropija $S$

:::formula
$S = R\left(\ln\dfrac{v}{\lambda^3} + \dfrac{5}{2}\right)$, $\quad v = \dfrac{V}{N} = \dfrac{k_BT}{p}$, $\quad \lambda = \dfrac{h}{\sqrt{2\pi mk_BT}}$
:::

**Rešitev:**

1. $m = 39{,}948 \cdot 1{,}66054 \cdot 10^{-27} \approx 6{,}6335 \cdot 10^{-26}$ (v $\mathrm{kg}$) in $k_BT \approx 4{,}1164 \cdot 10^{-21}\,\mathrm J$.
2. Termična valovna dolžina:
   $$2\pi mk_BT = 2\pi \cdot 6{,}6335 \cdot 10^{-26} \cdot 4{,}1164 \cdot 10^{-21} \approx 1{,}7157 \cdot 10^{-45}$$
   $$\lambda = \frac{6{,}62607 \cdot 10^{-34}}{\sqrt{1{,}7157 \cdot 10^{-45}}} \approx 1{,}5997 \cdot 10^{-11}\,\mathrm m$$
3. Prostornina na atom je $v = \dfrac{4{,}1164 \cdot 10^{-21}}{10^5} = 4{,}1164 \cdot 10^{-26}$ (v $\mathrm{m^3}$).
4. Naprej sam: izračunaj $\ln(v/\lambda^3)$ in entropijo.

:::premisli
Argon pri $298{,}15\,\mathrm K$ in $1\,\mathrm{bar}$ ima termično valovno dolžino $1{,}5997 \cdot 10^{-11}\,\mathrm m$ in prostornino $4{,}1164 \cdot 10^{-26}\,\mathrm{m^3}$ na atom. Kolikšna je njegova molska entropija? Kaj bi dobil brez deljenja z $N!$?
---
$v/\lambda^3 \approx 1{,}0055 \cdot 10^7$, logaritem je $16{,}124$. Entropija je $8{,}31446 \cdot 18{,}624 \approx 154{,}85\,\mathrm{J/(mol\,K)}$, enako kot v tabeli. Brez $N!$ bi v logaritmu ostala celotna prostornina $V$ namesto $V/N$. Entropija na mol bi bila odvisna od velikosti posode: dva enaka mola skupaj bi je imela več kot dvakrat toliko kot eden.
:::

## Pogoste napake

- **Seštevanje po nivojih brez degeneracije.** $Z$ je vsota po stanjih. V Primeru 3 bi brez $g$ zaprta oblika prevladala pri vsaki temperaturi.
- **»$Z$ je verjetnost.«** Verjetnost je člen, deljen z $Z$. Sama $Z$ je lahko ogromna, njena vrednost pa je odvisna od izbire ničle energije.
- **$Z = Nz$ namesto $z^N$.** Stanja neodvisnih delov se množijo, seštevajo se logaritmi.
- **$N!$ povsod ali nikjer.** Pri plinu ga potrebuješ, pri atomih na stalnih mestih v kristalu ne.
- **Odvod $U$ iz $F$.** $U$ ni $-\frac{\partial F}{\partial T}$; to je entropija. Velja $U = F + TS$.

## Povzetek

- **Particijska funkcija** je vsota po vseh stanjih; z ničlo energije v osnovnem stanju je to približno število dosegljivih stanj:

$$Z = \sum_r \mathrm e^{-E_r/(k_BT)}$$

- **Energija in njeno nihanje:**

$$U = -\frac{\partial\ln Z}{\partial\beta}$$

$$C_V = \frac{\langle E^2\rangle - \langle E\rangle^2}{k_BT^2}$$

- **Prosta energija** da $S$, $p$ in $\mu$ z odvodi po $T$, $V$ in $N$:

$$F = -k_BT\ln Z$$

- **Neodvisni deli:** $Z = Z_aZ_b$; razločljivi delci $z^N$, razredčen plin $z^N/N!$.
- **Oscilator** se pri visoki $T$ bliža $C = k_B$, **dva nivoja** imata vrh in nato padec.
- **Enoatomni plin:** $z = V/\lambda^3$, od tod $pV = Nk_BT$, $U = \frac{3}{2}Nk_BT$ in absolutna entropija.

## Za izpit

Znati moraš povedati:

- definicijo $Z$, njen pomen in mejo pri nizki temperaturi;
- izpeljavo $U$ in zveze med $C_V$ in nihanjem energije;
- dokaz $F = -k_BT\ln Z$ in odvode, ki dajo $S$, $p$, $\mu$;
- kdaj velja $z^N$, kdaj $z^N/N!$ in pogoj $\frac{N}{V}\lambda^3 \ll 1$;
- izpeljavo za dva nivoja, oscilator in enoatomni plin.

### Naloga 1

Na površini je $M$ enakih mest. Na vsako se lahko veže največ en atom argona z vezavno energijo $\varepsilon_0 = 0{,}10\,\mathrm{eV}$ (izmišljen podatek), vezani atomi med seboj ne vplivajo, njihovo nihanje zanemarimo. (a) Zapiši $Z$ za $N$ vezanih atomov in izpelji njihov kemijski potencial. (b) Izpelji kemijski potencial enoatomnega plina. (c) Izpelji pokritost $\Theta = N/M$ v ravnovesju s plinom pri tlaku $p$. (d) Izračunaj $\Theta$ pri $10\,\mathrm{kPa}$ in temperaturah $80$ ter $300\,\mathrm K$; $m = 6{,}6335 \cdot 10^{-26}\,\mathrm{kg}$, $1\,\mathrm{eV} = 1{,}602177 \cdot 10^{-19}\,\mathrm J$.

**Rešitev:**

1. (a) $N$ zasedenih mest izberemo na $\binom{M}{N}$ načinov, vsi imajo energijo $-N\varepsilon_0$:
   $$Z = \binom{M}{N}\,\mathrm e^{\beta N\varepsilon_0}$$
2. Po Stirlingu je $\frac{\partial}{\partial N}\ln\binom{M}{N} = \ln\frac{M - N}{N}$, zato je $\mu_{\mathrm{vez}} = -\varepsilon_0 + k_BT\ln\frac{\Theta}{1 - \Theta}$.
3. (b) $F = -k_BT\left(N\ln\frac{V}{N\lambda^3} + N\right)$, zato $\mu_{\mathrm{pl}} = k_BT\ln\frac{N\lambda^3}{V} = k_BT\ln\frac{p\lambda^3}{k_BT}$. Tu $N$ šteje atome plina.
4. (c) Izmenjava atomov izenači kemijska potenciala. Od tod je $\frac{\Theta}{1 - \Theta} = \frac{p}{p_0}$ in
   $$\Theta = \frac{p}{p + p_0}, \qquad p_0 = \frac{k_BT}{\lambda^3}\,\mathrm e^{-\varepsilon_0/(k_BT)}$$
   To je Langmuirjeva izoterma. Pri $p = p_0$ je zasedena polovica mest.
5. (d) Pri $80\,\mathrm K$ je $\lambda \approx 3{,}088 \cdot 10^{-11}\,\mathrm m$, $\dfrac{k_BT}{\lambda^3} \approx 3{,}75 \cdot 10^{10}\,\mathrm{Pa}$ in $\dfrac{\varepsilon_0}{k_BT} \approx 14{,}51$. Od tod $p_0 \approx 1{,}88 \cdot 10^4\,\mathrm{Pa}$ in $\Theta = \dfrac{10}{10 + 18{,}8} \approx 0{,}35$.
6. Pri $300\,\mathrm K$ je $\lambda \approx 1{,}595 \cdot 10^{-11}\,\mathrm m$, $\dfrac{\varepsilon_0}{k_BT} \approx 3{,}868$ in $p_0 \approx 2{,}13 \cdot 10^{10}\,\mathrm{Pa}$. Zato je $\Theta \approx 4{,}7 \cdot 10^{-7}$.
7. Odgovor: pri $80\,\mathrm K$ je zasedenih $35\,\%$ mest, pri $300\,\mathrm K$ manj kot milijoninka. Segrevanje površino očisti; plin »zmaga« zaradi ogromnega števila stanj, ne zaradi energije.

### Naloga 2

Mol neodvisnih spinov $\frac{1}{2}$ v kristalu ima stanji z energijama $\mp\mu_BB$, $\mu_B/k_B = 0{,}671714\,\mathrm{K/T}$. (a) Izpelji $Z$, $F$, entropijo in magnetni moment $p_m = -\frac{\partial F}{\partial B}$. (b) Kolikšna je entropija pri $1{,}00\,\mathrm K$ v polju $2{,}00\,\mathrm T$? (c) Koliko toplote spini oddajo, ko polje pri stalni temperaturi $1{,}00\,\mathrm K$ počasi povečamo z zelo majhnega na $2{,}00\,\mathrm T$? (d) Nato jih toplotno izoliramo in polje počasi zmanjšamo na $0{,}100\,\mathrm T$. Kolikšna je končna temperatura? Zakaj ne dosežemo absolutne ničle, ko gre $B$ proti $0$?

**Rešitev:**

1. (a) $z = \mathrm e^y + \mathrm e^{-y} = 2\cosh y$, kjer je $y = \frac{\mu_BB}{k_BT}$. Spini so na stalnih mestih, zato $Z = z^N$ in $F = -Nk_BT\ln(2\cosh y)$.
2. Odvajanje da
   $$p_m = N\mu_B\tanh y$$
   $$S = Nk_B\left[\ln(2\cosh y) - y\tanh y\right]$$
3. (b) $y = 0{,}671714 \cdot 2{,}00 \approx 1{,}3434$, zato $\ln(2\cosh y) - y\tanh y \approx 0{,}2372$ in $S = 8{,}31446 \cdot 0{,}2372 \approx 1{,}97$ (v $\mathrm{J/K}$).
4. (c) V zelo majhnem polju je $S = R\ln 2 \approx 5{,}76\,\mathrm{J/K}$. Sprememba je obrnljiva, zato je oddana toplota $1{,}00 \cdot (5{,}763 - 1{,}972) \approx 3{,}79$ (v $\mathrm J$).
5. (d) Pri izolirani počasni spremembi je $S$ stalna. Odvisna je le od $y$, torej od $B/T$:
   $$T_2 = 1{,}00 \cdot \frac{0{,}100}{2{,}00} = 0{,}0500\,\mathrm K$$
6. Odgovor: $S = 1{,}97\,\mathrm{J/K}$, oddana toplota $3{,}79\,\mathrm J$, končna temperatura $50\,\mathrm{mK}$ (če zanemarimo toplotno kapaciteto kristalne mreže). Pri zelo majhnem $B$ model odpove: spini čutijo šibko polje sosedov, ki ga ne moremo izklopiti, zato razmik nivojev ne gre proti nič. To je **adiabatno razmagnetenje**.

### Naloga 3

a) Definiraj $Z$ in izpelji $U = -\frac{\partial\ln Z}{\partial\beta}$ ter $C_V = \frac{\langle E^2\rangle - \langle E\rangle^2}{k_BT^2}$. b) Dokaži $F = -k_BT\ln Z$. c) Utemelji, ali drži: »Dva sistema z enako toplotno kapaciteto $C_V(T)$ pri vseh temperaturah imata enako particijsko funkcijo.«

**Rešitev:**

1. a) $Z = \sum_r\mathrm e^{-\beta E_r}$. Prvi odvod je $\frac{\partial Z}{\partial\beta} = -\sum_rE_r\mathrm e^{-\beta E_r} = -Z\langle E\rangle$, zato $U = -\frac{\partial\ln Z}{\partial\beta}$.
2. Drugi odvod je $\frac{\partial^2Z}{\partial\beta^2} = Z\langle E^2\rangle$. Zato je $\frac{\partial^2\ln Z}{\partial\beta^2} = \langle E^2\rangle - \langle E\rangle^2 = -\frac{\partial U}{\partial\beta}$. Z $\frac{\partial\beta}{\partial T} = -\frac{1}{k_BT^2}$ dobimo $C_V = \frac{\langle E^2\rangle - \langle E\rangle^2}{k_BT^2}$.
3. b) V $S = -k_B\sum_rP_r\ln P_r$ vstavimo $\ln P_r = -\beta E_r - \ln Z$. Dobimo $S = \frac{U}{T} + k_B\ln Z$, torej $U - TS = -k_BT\ln Z$.
4. c) Ne drži. $C_V$ določa drugi odvod $\ln Z$ po $\beta$, zato $\ln Z$ določi le do člena $a - \beta E_0$ s poljubnima konstantama $a$ in $E_0$. Konstanta $E_0$ premakne ničlo energije, $a = \ln g_0$ pa pomnoži število vseh stanj. Primer: neodvisen spin brez polja $Z$ podvoji, $C_V$ pa ne spremeni.

## Drugače: Na sliki

Nariši lestvico stanj oscilatorja in nad vsako stanje postavi stolpec z višino $\mathrm e^{-E/(k_BT)}$, energijo merimo od osnovnega stanja. $z$ je *skupna višina vseh stolpcev*. Hladno, $k_BT = \hbar\omega$:

:::risba stolpci
opis: Boltzmannovi faktorji stanj oscilatorja pri kT enakem razmiku nivojev: 1; 0,368; 0,135; 0,050; 0,018; 0,007. Hitro padajo, vsota vseh je 1,58.
os: Boltzmannov faktor
korak: 0,2
stolpec: 0 | 1
stolpec: 1 | 0,368
stolpec: 2 | 0,135
stolpec: 3 | 0,050
stolpec: 4 | 0,018
stolpec: 5 | 0,007
podnapis: Hladno: vsota vseh stolpcev je 1,58
:::

Trikrat topleje, $k_BT = 3\hbar\omega$:

:::risba stolpci
opis: Boltzmannovi faktorji stanj oscilatorja pri kT enakem trem razmikom nivojev: 1; 0,717; 0,513; 0,368; 0,264; 0,189; 0,135; 0,097. Padajo počasi, vsota vseh, tudi nenarisanih, je 3,53.
os: Boltzmannov faktor
korak: 0,2
stolpec: 0 | 1
stolpec: 1 | 0,717
stolpec: 2 | 0,513
stolpec: 3 | 0,368
stolpec: 4 | 0,264
stolpec: 5 | 0,189
stolpec: 6 | 0,135
stolpec: 7 | 0,097
podnapis: Toplo: vsota vseh stolpcev, tudi nenarisanih, je 3,53
:::

S slike prebereš vse. Verjetnost stanja je delež njegovega stolpca v skupni višini: osnovno stanje ima na hladnem $1/1{,}58 \approx 0{,}63$, na toplem $1/3{,}53 \approx 0{,}28$. Energija $U$ je težišče stolpcev. Toplotna kapaciteta je povezana s tem, kako široko so razmazani.

## Drugače: Bolj natančno

**Ekviparticija iz integrala.** Naj bo energija klasičnega sistema $E = aq^2 + E'$, kjer $E'$ ni odvisen od $q$, in $a > 0$. Prispevek te spremenljivke je

$$\int_{-\infty}^{\infty}\mathrm e^{-\beta aq^2}\,\mathrm dq = \sqrt{\frac{\pi}{a\beta}}$$

Logaritem vsebuje $-\frac{1}{2}\ln\beta$, zato vsak kvadratni člen prispeva $U = \frac{1}{2}k_BT$ ne glede na $a$. Pogoj je, da smemo vsoto nadomestiti z integralom, torej razmiki nivojev mnogo manjši od $k_BT$.

**Kdaj vsota ne obstaja.** Prost atom vodika v neskončnem prostoru ima neskončno vezanih nivojev z energijo manj kot $13{,}6\,\mathrm{eV}$ nad osnovnim in z degeneracijo $2n^2$. Vsota zato divergira pri vsaki $T > 0$. V plinu je atomom na voljo končen prostor in zelo razsežna stanja izginejo. Zato pri zvezdnih atmosferah vsoto odrežejo.

**Splošni zapis.** V kvantni mehaniki je $Z = \mathrm{Sl}\,\mathrm e^{-\beta\hat H}$, sled po celotnem prostoru stanj. Neodvisna je od izbrane baze. Pri nerazločljivih delcih zajema sled le simetrična oziroma antisimetrična stanja. Od tod $1/N!$ kot približek za razredčen plin.

**Izmenjava delcev.** Če sistem z rezervoarjem izmenjuje tudi delce, utež postane $\mathrm e^{-\beta(E_r - \mu N_r)}$. S to **velekanonično** vsoto bomo obravnavali kvantne pline.

## Drugače: Uporaba v stroki

**Biofizika.** Kalorimeter lahko meri $C(T)$ raztopine DNA kot v Primeru 3. Ploščina pod vrhom, deljena z množino verig, je molska energija prehoda. Iz oblike vrha po modelu dveh stanj dobimo $\varepsilon$ še enkrat. Če se vrednosti razlikujeta bolj, kot dopušča napaka meritve, model dveh stanj za ta vzorec ni ustrezen.

**Astrofizika.** Absorpcijska črta pove, koliko atomov je na njenem spodnjem nivoju. V toplotnem ravnovesju dobimo število vseh atomov iste ionizacijske stopnje, če to zasedenost pomnožimo z $\frac{z}{g_i}\,\mathrm e^{E_i/(k_BT)}$. Za to potrebujemo temperaturo in particijsko funkcijo atoma $z$.

**Fizika nizkih temperatur.** Schottkyjev vrh v toplotni kapaciteti razkrije razmik $\varepsilon$ med nivojema. Pri dveh nedegeneriranih nivojih je vrh pri $T \approx 0{,}42\,\varepsilon/k_B$. Vrh pri $1\,\mathrm K$ torej pomeni razmik približno $0{,}2\,\mathrm{meV}$.

## Preveri se

? Molekula ima štiri nedegenerirana stanja. Slika kaže njihove Boltzmannove faktorje (izmišljeni podatki). Kolikšna je verjetnost stanja B?
:::risba stolpci
opis: Boltzmannovi faktorji štirih stanj: A 1,0; B 0,6; C 0,3 in D 0,1.
os: Boltzmannov faktor
korak: 0,2
stolpec: A | 1
stolpec: B | 0,6
stolpec: C | 0,3
stolpec: D | 0,1
:::
= 0,30 | 0,01
~ 0,6 | To je Boltzmannov faktor, ne verjetnost. Deliti ga je treba z vsoto vseh.
~ 0,25 | Stanja niso enako verjetna, ker imajo različne energije.
~ 0,375 | Delil si z 1,6. Vsota mora zajeti vsa štiri stanja.
> $Z = 1 + 0{,}6 + 0{,}3 + 0{,}1 = 2$, zato je $P_B = \frac{0{,}6}{2} = 0{,}30$.

? Približno koliko rotacijskih stanj je dosegljivih molekuli $\mathrm{N_2}$ ($\sigma = 2$, $\theta = 2{,}86\,\mathrm K$) pri $300\,\mathrm K$? Oceni $z_{\mathrm{rot}}$.
= 52 | 3
~ 105 | Izpustil si simetrijsko število 2. Zasuk za pol obrata N₂ preslika vase.
~ 210 | S simetrijskim številom si množil namesto delil.
> $z_{\mathrm{rot}} \approx \frac{T}{\sigma\theta} = \frac{300}{2 \cdot 2{,}86} \approx 52$.

? Zakaj gre toplotna kapaciteta oscilatorja pri nizki temperaturi proti nič?
- Oscilator se ustavi in nima več energije.
~ V osnovnem stanju ima energijo ½ħω. Ta se s temperaturo ne spreminja, zato k C ne prispeva.
+ Prvi kvant je mnogo večji od $k_BT$, zato se verjetnost vzbuditve in s tem $U$ skoraj ne spremeni.
- $Z$ gre proti nič, zato ni nobenega stanja več.
~ Osnovno stanje ostane. Z ničlo energije v njem gre z proti 1.
- Ekviparticijski izrek da $k_BT$, ta pa gre proti nič.
~ Po ekviparticiji bi bil C = k pri vsaki temperaturi. Izrek pri nizki temperaturi ne velja.
> Verjetnost vzbuditve je približno $\mathrm e^{-\hbar\omega/(k_BT)}$ in gre proti nič hitreje kot katera koli potenca $T$.

? Meritev magnetnega prispevka k toplotni kapaciteti kristala pokaže en sam vrh: proti nič gre pri zelo nizkih *in* pri visokih temperaturah. Kaj lahko sklepaš o nivojih?
- Nivoji so enako razmaknjeni in jih je neskončno.
~ To je oscilator; njegova C se bliža k in ne pade.
- Nivoji so zvezni kot pri prostem delcu.
~ Prosto gibanje da stalno C, tudi pri visoki temperaturi.
+ Energija prispevka je navzgor omejena: nivojev je končno mnogo in se pri visoki $T$ nasitijo.
- Sistem ima en sam nivo.
~ En nivo ima stalno energijo, zato je C povsod nič in vrha ni.
> Ko so vsa stanja skoraj enako zasedena, segrevanje energije skoraj ne poveča več. To je Schottkyjeva anomalija.

? Protitelo ima dve enaki, neodvisni vezavni mesti. Pri dani koncentraciji je utež zasedenega mesta $x = 2$ (izmišljen podatek), praznega $1$. Kolikšna je verjetnost, da sta zasedeni obe?
= 0,44 | 0,01
~ 0,67 | To je verjetnost, da je zasedeno eno izbrano mesto. Za obe jo kvadriraj.
~ 0,57 | V vsoti si stanje z enim zasedenim mestom štel enkrat. Mogoče je na dva načina.
~ 0,33 | Možnosti nič, ena in dve zasedeni mesti niso enako verjetne.
> $Z = (1 + 2)^2 = 9$, utež obeh zasedenih je $2^2 = 4$, zato $\frac{4}{9} \approx 0{,}44$.

:::simboli
Z, Z_a, Z_b | particijska funkcija sistema | Z = \sum_r \mathrm e^{-\beta E_r} | –
z | particijska funkcija enega delca | | –
z_{\mathrm{tr}}, z_{\mathrm{rot}}, z_{\mathrm{nih}}, z_{\mathrm{el}} | prispevki gibanja, vrtenja, nihanja in elektronov | | –
r | oznaka mikrostanja | | –
E_r | energija mikrostanja r | | J
E_0 | premik ničle energije | | J
E, E_a, E_b | energija sistema | | J
P_r | verjetnost mikrostanja r | P_r = \frac{\mathrm e^{-\beta E_r}}{Z} | –
\beta | obratna temperatura | \beta = \frac{1}{k_BT} | J^{-1}
T, T_2 | temperatura | | K
T_m | temperatura, pri kateri je odprta polovica | T_m = \frac{\varepsilon}{R\ln g} | K
U | povprečna (notranja) energija | U = -\frac{\partial\ln Z}{\partial\beta} | J
C_V, C | toplotna kapaciteta | C_V = \frac{\partial U}{\partial T} | J/K
C_p | molska toplotna kapaciteta pri stalnem tlaku | | J/(mol\,K)
F | Helmholtzova prosta energija | F = -k_BT\ln Z | J
S | entropija | S = \frac{U - F}{T} | J/K
p | tlak | p = -\left(\frac{\partial F}{\partial V}\right)_{T, N} | Pa
p_0 | tlak pri polovični pokritosti | p_0 = \frac{k_BT}{\lambda^3}\,\mathrm e^{-\varepsilon_0/(k_BT)} | Pa
p_x | komponenta gibalne količine | | kg\,m/s
\mu, \mu_{\mathrm{vez}}, \mu_{\mathrm{pl}} | kemijski potencial | \mu = \left(\frac{\partial F}{\partial N}\right)_{T, V} | J
V | prostornina | | m^3
v | prostornina na atom | v = \frac{V}{N} | m^3
N | število delcev | | –
M | število vezavnih mest | | –
\Theta | pokritost površine | \Theta = \frac{N}{M} | –
g, g_i | degeneracija nivoja | | –
\varepsilon | razmik nivojev, v Primeru 3 na mol | | J
\varepsilon_0 | vezavna energija atoma na površini | | J
K | razmerje odprte in zaprte oblike | K = g\,\mathrm e^{-\varepsilon/(RT)} | –
f | delež odprtih verig | f = \frac{K}{1 + K} | –
x | razmerje kvanta in termične energije; pri vezavi utež | x = \frac{\hbar\omega}{k_BT} | –
y | razmerje magnetne in termične energije | y = \frac{\mu_BB}{k_BT} | –
\omega | krožna frekvenca oscilatorja | | s^{-1}
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
h | Planckova konstanta | | J\,s
c | hitrost svetlobe | | m/s
\tilde\nu | valovno število nihajnega prehoda | | cm^{-1}
\lambda | termična valovna dolžina | \lambda = \frac{h}{\sqrt{2\pi mk_BT}} | m
m | masa atoma | | kg
\theta | rotacijska temperatura | \theta = \frac{hcB}{k_B} | K
B | rotacijska konstanta; v Nalogi 2 magnetno polje | | cm^{-1}
\sigma | simetrijsko število molekule | | –
p_m | magnetni moment | p_m = -\frac{\partial F}{\partial B} | J/T
\mu_B | Bohrov magneton | | J/T
k_B | Boltzmannova konstanta | | J/K
R | splošna plinska konstanta | R = N_Ak_B | J/(mol\,K)
N_A | Avogadrova konstanta | | mol^{-1}
q | klasična spremenljivka v kvadratnem členu | |
a | pozitivna konstanta kvadratnega člena | |
e | osnova naravnih logaritmov | | –
d | znak za diferencial | |
:::

<<RACUN
vrednost: 1+exp(-2)+exp(1) | 3.8536
vrednost: exp(1)/3.8536 | 0.7054
vrednost: 2*0.0351-0.7054 | -0.6352
vrednost: -ln(3.8536) | -1.3490
vrednost: 2329.9/0.695035 | 3352.2
vrednost: 11.17^2*exp(-11.17) | 0.00176
vrednost: 3.352^2*exp(3.352)/(exp(3.352)-1)^2 | 0.4225
vrednost: 3.9225*8.31446 | 32.61
vrednost: ln(10^19) | 43.749
vrednost: 120000/(8.31446*43.749) | 329.90
vrednost: 43.749-120000/(8.31446*310) | -2.808
vrednost: exp(-2.808)/(1+exp(-2.808)) | 0.05689
vrednost: 120000^2/(4*8.31446*329.9^2) | 3978.4
vrednost: 4*8.31446*329.9^2/120000 | 30.16
vrednost: 39.948*1.66054 | 66.335
vrednost: 6.62607*10^(-34)/sqrt(2*pi*6.6335*10^(-26)*4.1164*10^(-21))*10^11 | 1.5997
vrednost: 4.1164*10^(-26)/(1.5997*10^(-11))^3/10^7 | 1.0055
vrednost: 8.31446*(ln(1.0055*10^7)+5/2) | 154.845
vrednost: 1.602177*10^(-20)/(1.380649*10^(-23)*80) | 14.506
vrednost: 1.380649*10^(-23)*80/(3.0882*10^(-11))^3*exp(-14.506)/10^4 | 1.880
vrednost: 10/(10+18.8) | 0.3472
vrednost: 1.602177*10^(-20)/(1.380649*10^(-23)*300) | 3.868
vrednost: 10^4/(2.13*10^10)*10^7 | 4.695
vrednost: 0.671714*2 | 1.34343
vrednost: ln(2*cosh(1.34343))-1.34343*tanh(1.34343) | 0.23717
vrednost: 8.31446*(ln(2)-0.23717) | 3.791
odvod: ln(1+g*exp(-b*w)) | b | -g*w*exp(-b*w)/(1+g*exp(-b*w))
enako: exp(-t/2)/(1-exp(-t)) | 1/(2*sinh(t/2))
vrednost: 1/(1-exp(-1)) | 1.58198
vrednost: 1/(1-exp(-1/3)) | 3.52773
vrednost: 0.6/2 | 0.3
vrednost: 300/(2*2.86) | 52.45
vrednost: 4/9 | 0.4444
vrednost: 4/7 | 0.5714
>>
