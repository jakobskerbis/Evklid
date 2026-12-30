---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Astronavt na Mednarodni vesoljski postaji (ISS) vdihne pol litra zraka. Zrak v kabini ima tlak $1{,}0 \cdot 10^5\,\mathrm{Pa}$ in temperaturo približno $300\,\mathrm{K}$, tako kot na Zemlji. S plinsko enačbo dobiš $n = pV/(RT) \approx 2{,}0 \cdot 10^{-5}\,\mathrm{kmol}$, kar je približno $1{,}2 \cdot 10^{22}$ molekul.

Je to veliko? Vesolje je staro približno $4{,}4 \cdot 10^{17}\,\mathrm{s}$. Če bi od velikega poka štel eno molekulo na sekundo, bi do danes preštel manj kot desettisočinko molekul iz enega samega vdiha.

Iz gibanja teh drobnih delcev vseeno izračunamo, kaj pomeni temperatura, koliko notranje energije ima plin in zakaj ga pri stalnem tlaku težje segreješ kot v zaprti posodi.

## Razlaga

**1. Koliko delcev je v telesu.** En kilomol snovi vsebuje $N_A = 6{,}02 \cdot 10^{26}$ delcev (atomov ali molekul); $N_A$ je **Avogadrova konstanta**. Telo z maso $m$ iz snovi z molsko maso $M$ ima $n = m/M$ kilomolov, zato je število delcev

$$N = \frac{m N_A}{M}$$

Molsko maso pišemo v $\mathrm{kg/kmol}$; številka je enaka kot v $\mathrm{g/mol}$ (železo $56$, voda $18$, helij $4$). Požirek z $18\,\mathrm{g} = 0{,}018\,\mathrm{kg}$ vode ima $0{,}001\,\mathrm{kmol}$, torej $6{,}02 \cdot 10^{23}$ molekul.

*Kratek preizkus:* koliko atomov je v $12\,\mathrm{g}$ ogljika ($M = 12\,\mathrm{kg/kmol}$)? Odgovor: $6{,}02 \cdot 10^{23}$, ker je to spet tisočinka kilomola.

**2. Kako velik je atom.** V trdnini ali kapljevini se atomi skoraj dotikajo. En kilomol ima maso $M$ (v kilogramih), zato zavzame prostornino $M/\rho$, kjer je $\rho$ gostota. Ker je v njem $N_A$ atomov, pride na en atom

$$V_0 = \frac{M}{\rho N_A}$$

Atom si predstavljaj v kocki s stranico $d$, kot kaže slika. Potem je $V_0 = d^3$, premer atoma pa je približno $d = \sqrt[3]{V_0}$.

:::risba skica
opis: Devet enako velikih krogov v treh vrstah in treh stolpcih, ki se dotikajo. En krog je obdan s črtkanim kvadratom s stranico d. Ob strani je napis V₀ = d³.
območje: 0; 0 .. 6; 4
enota: 40
krog: 1; 1 | 0,5 | modra
krog: 2; 1 | 0,5 | modra
krog: 3; 1 | 0,5 | modra
krog: 1; 2 | 0,5 | modra
krog: 2; 2 | 0,5 | modra
krog: 3; 2 | 0,5 | modra
krog: 1; 3 | 0,5 | modra
krog: 2; 3 | 0,5 | modra
krog: 3; 3 | 0,5 | modra
pravokotnik: 2,5; 1,5 .. 3,5; 2,5 | oranžna črtkano
puščica: 4; 1,5 -> 4; 2,5 | d | desno
napis: 4,9; 3,3 | V_0 = d^3 | sredina
podnapis: Vsak atom »zasede« kocko s prostornino V₀ = d³.
:::

Za vodo ($M = 18\,\mathrm{kg/kmol}$, $\rho = 1000\,\mathrm{kg/m^3}$) dobimo $V_0 \approx 3{,}0 \cdot 10^{-29}\,\mathrm{m^3}$ in $d \approx 3 \cdot 10^{-10}\,\mathrm{m}$. Atomi in majhne molekule so veliki okoli $10^{-10}\,\mathrm{m}$ ($0{,}1\,\mathrm{nm}$). To je le ocena velikostnega reda: atomi niso kocke, med njimi so vrzeli.

V plinu pri sobnih pogojih zavzame kilomol okoli $25\,\mathrm{m^3}$, voda pa le $0{,}018\,\mathrm{m^3}$. Prostornina na molekulo je okoli $1400$-krat večja, razdalje pa okoli $\sqrt[3]{1400} \approx 11$-krat. Molekule plina so torej majhne v primerjavi z razdaljami med njimi. V modelu **idealnega plina** so zato drobne kroglice, ki druga na drugo delujejo le ob trkih.

:::premisli
Zlato ima precej večjo gostoto kot železo ($19\,300$ proti $7870\,\mathrm{kg/m^3}$). Ali so zato atomi zlata manjši? Napovej, nato preveri z $M = 197\,\mathrm{kg/kmol}$ za zlato in $56\,\mathrm{kg/kmol}$ za železo.
---
Ne. Za zlato je

$$V_0 = \frac{197\,\mathrm{m^3}}{19\,300 \cdot 6{,}02 \cdot 10^{26}}$$

$$V_0 \approx 1{,}7 \cdot 10^{-29}\,\mathrm{m^3}$$

za železo pa $1{,}2 \cdot 10^{-29}\,\mathrm{m^3}$. Atom zlata je celo nekoliko večji ($d \approx 2{,}6 \cdot 10^{-10}\,\mathrm{m}$ proti $2{,}3 \cdot 10^{-10}\,\mathrm{m}$). Gostota je velika zato, ker je atom zlata zelo težak, ne ker bi bil majhen.
:::

**3. Povprečna kinetična energija molekul (posebno znanje, pola 2).** Molekule plina letijo v vse smeri in se ves čas zaletavajo. Nekatere so hitre, druge počasne, a povprečna kinetična energija ene molekule je odvisna le od absolutne temperature:

$$\overline{W}_k = \frac{3}{2} k T$$

Ta enačba je na prilogi. Konstanta $k = 1{,}38 \cdot 10^{-23}\,\mathrm{J/K}$ je **Boltzmannova konstanta** (v lekciji o plinski enačbi $k_B$). To je plinska konstanta, preračunana na eno molekulo: $k = R/N_A$. Pri $300\,\mathrm{K}$ je $\overline{W}_k \approx 6{,}2 \cdot 10^{-21}\,\mathrm{J}$, enako za helij, dušik in ogljikov dioksid.

Lažje molekule so zato hitrejše. Iz $\overline{W}_k = m_0 v^2/2$, kjer je $m_0 = M/N_A$ masa ene molekule, dobiš značilno hitrost molekule. Za dušik pri $300\,\mathrm{K}$ je okoli $520\,\mathrm{m/s}$, hitreje od zvoka. Temperatura je torej mera za povprečno kinetično energijo molekul; pri absolutni ničli bi gibanje zamrlo.

V simulaciji spodaj »Hitrost molekul in temperatura« ohladi snov na $-200\,^\circ\mathrm{C}$, nato jo segrej na $200\,^\circ\mathrm{C}$. Absolutna temperatura naraste s $73\,\mathrm{K}$ na $473\,\mathrm{K}$, okoli $6{,}5$-krat. Račun pokaže, da za toliko naraste povprečna kinetična energija, značilna hitrost pa le okoli $2{,}5$-krat ($\sqrt{6{,}5}$).

*Kratek preizkus:* kolikokrat se poveča $\overline{W}_k$, ko plin segreješ s $27\,^\circ\mathrm{C}$ na $327\,^\circ\mathrm{C}$? Odgovor: dvakrat ($300\,\mathrm{K} \to 600\,\mathrm{K}$), ne dvanajstkrat.

**4. Notranja energija idealnega plina (posebno znanje, pola 2).** Notranja energija je vsota kinetičnih in potencialnih energij delcev. V idealnem plinu so molekule daleč narazen in med seboj ne delujejo, zato potencialne energije ni. Pri enoatomnem plinu (helij, neon, argon) je notranja energija le vsota kinetičnih energij $N$ molekul:

$$W_n = \frac{3}{2} N k T$$

Ker je $N = n N_A$ in $k = R/N_A$, je $Nk = nR$; z $n = m/M$ velja tudi

$$W_n = \frac{3}{2}\,\frac{m}{M}\,R T$$

Odvisna je samo od temperature in količine plina, ne od tlaka ali prostornine. Dvoatomne molekule (dušik, kisik, zato tudi zrak) se pri sobni temperaturi še vrtijo. Zato imajo več notranje energije:

$$W_n = \frac{5}{2}\,\frac{m}{M}\,R T$$

Povprečna kinetična energija premega gibanja je še vedno $3kT/2$.

:::premisli
Plin v valju počasi stisnemo, da njegova temperatura ostane enaka. Na plinu smo opravili delo. Ali se mu je notranja energija povečala?
---
Ne. Notranja energija idealnega plina je odvisna samo od temperature, ta pa se ni spremenila, zato je $\Delta W_n = 0$. Energija, ki smo jo plinu dali z delom, je odtekla v okolico kot toplota. To je izotermna sprememba (točka 5).
:::

**5. Izotermna sprememba.** Zveza $p_1 V_1 = p_2 V_2$ in izoterma v diagramu $p$–$V$ sta splošno znanje. Uporaba prvega zakona termodinamike v nadaljevanju točke je posebno znanje (pola 2). Prvi zakon termodinamike poznaš iz lekcije o termodinamiki: $A + Q = \Delta W_n$, kjer sta $A$ delo in $Q$ toplota, ki ju plin *prejme*. Pri stalnem tlaku je $A = -p\,\Delta V$. V isti lekciji sta tudi izobarna in izohorna sprememba. Pri **izotermni spremembi** je temperatura stalna, zato je $\Delta W_n = 0$ in

$$Q = -A$$

Ko se plin izotermno razširi, opravi delo ($A < 0$) in prav toliko toplote prejme iz okolice ($Q > 0$). Ko ga izotermno stisnemo, je $A > 0$ in plin odda toploto ($Q < 0$). Sprememba mora biti počasna, plin pa v stiku z okolico stalne temperature.

V diagramu $p$–$V$ je izoterma krivulja $pV = \text{konst.}$: dvakrat večja prostornina, pol manjši tlak. Pri višji temperaturi leži izoterma višje. Velikost dela je ploščina pod krivuljo.

:::risba graf
opis: Diagram p–V z dvema izotermama. Na vodoravni osi je prostornina V v litrih od 0 do 4, na navpični tlak p v enotah 10⁵ Pa od 0 do 5. Spodnja krivulja je izoterma pri temperaturi T₁ in gre skozi točki A (1 L; 2) in B (2 L; 1). Zgornja krivulja je izoterma pri dvakrat višji temperaturi. Ploščina pod spodnjo krivuljo med A in B je osenčena.
x: 0 .. 4 | 1 | V [L]
y: 0 .. 5 | 1 | p [10^5 Pa]
lik: 1; 0 -> 1; 2 -> 1,25; 1,6 -> 1,5; 1,333 -> 1,75; 1,143 -> 2; 1 -> 2; 0 | modra
f: 2/x | modra debelo | 0,5 .. 3,7
f: 4/x | rdeča črtkano | 0,8 .. 3,7
točka: 1; 2 | A | desno
točka: 2; 1 | B | nad
napis: 3,3; 0,95 | T_1 | sredina
napis: 2,9; 2 | T_2 = 2T_1 | sredina
podnapis: Izotermna razširitev od A do B: osenčena ploščina je velikost dela, Q = −A.
:::

Vse tri spremembe skupaj (prvi stolpec pove, katera količina je stalna: izohorna, izobarna, izotermna; specifični toploti $c_v$ in $c_p$ razložimo v točki 6):

| Stalna | $A$ | $Q$ |
|---|---|---|
| $V$ | $0$ | $m c_v \Delta T$ |
| $p$ | $-p\,\Delta V$ | $m c_p \Delta T$ |
| $T$ | $-Q$ | $-A$ |

Pri vseh treh je $\Delta W_n = m c_v \Delta T$ (točka 6), pri izotermni torej $0$.

**6. Specifični toploti plina (posebno znanje, pola 2).** Pri trdninah in kapljevinah velja $Q = m c \Delta T$. Pri plinu pa je toplota za isto segrevanje odvisna od tega, ali se plin pri tem razpenja.

*Stalna prostornina.* Plin ne opravi dela ($A = 0$), vsa toplota gre v notranjo energijo. Za enoatomni plin je

$$Q = \Delta W_n = \frac{3}{2}\,\frac{m}{M}\,R\,\Delta T$$

To zapišemo kot $Q = m c_v \Delta T$, kjer je **specifična toplota pri stalni prostornini**

$$c_v = \frac{3R}{2M}$$

*Stalni tlak.* Plin se pri segrevanju razširi in opravi delo. Iz $pV = nRT$ z $n = m/M$ pri stalnem $p$ sledi $p\,\Delta V = nR\,\Delta T$, zato je $A = -nR\,\Delta T$. Notranja energija je odvisna le od temperature, zato je tudi tu $\Delta W_n = m c_v \Delta T$. Toplota mora pokriti še delo, $Q = \Delta W_n - A$:

$$Q = m c_v \Delta T + \frac{m}{M} R\,\Delta T$$

To zapišemo kot $Q = m c_p \Delta T$, kjer je **specifična toplota pri stalnem tlaku** $c_p$. Ko zgornjo vrstico deliš z $m\,\Delta T$, sledi

$$c_p - c_v = \frac{R}{M}$$

Za enoatomni plin je $c_p = 5R/(2M)$. Za helij to da $c_v \approx 3120\,\mathrm{J/(kg\,K)}$ in $c_p \approx 5190\,\mathrm{J/(kg\,K)}$. Za dvoatomni plin je $c_v = 5R/(2M)$ in $c_p = 7R/(2M)$; za zrak ($M = 29\,\mathrm{kg/kmol}$) to da $716$ in $1003\,\mathrm{J/(kg\,K)}$, izmerjeno je $718$ in $1005\,\mathrm{J/(kg\,K)}$.

Ker je notranja energija odvisna samo od temperature, velja $\Delta W_n = m c_v \Delta T$ pri vsaki spremembi idealnega plina, tudi pri izobarni.

## Rešeni primeri

### Primer 1: košček železnega meteorita (lažji)

Košček železnega meteorita ima maso $56\,\mathrm{g}$. Gostota železa je $7870\,\mathrm{kg/m^3}$, molska masa $56\,\mathrm{kg/kmol}$. Koliko atomov je v koščku in kako velik je približno en atom?

**Podatki:** $m = 56\,\mathrm{g}$, $\rho = 7870\,\mathrm{kg/m^3}$, $M = 56\,\mathrm{kg/kmol}$, $N_A = 6{,}02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$
**Iščemo:** število atomov $N$ in premer atoma $d$

:::formula
$N = \dfrac{m N_A}{M}$, $V_0 = \dfrac{M}{\rho N_A}$, $d \approx \sqrt[3]{V_0}$
:::

**Rešitev:**

1. Maso pretvorimo v kilograme, ker je $M$ v $\mathrm{kg/kmol}$: $m = 0{,}056\,\mathrm{kg}$.
2. Število atomov:

   $$N = \frac{0{,}056 \cdot 6{,}02 \cdot 10^{26}}{56}$$

   $$N = 6{,}02 \cdot 10^{23}$$
3. Prostornina na atom:

   $$V_0 = \frac{56\,\mathrm{m^3}}{7870 \cdot 6{,}02 \cdot 10^{26}}$$

   $$V_0 \approx 1{,}18 \cdot 10^{-29}\,\mathrm{m^3}$$
4. Tretji koren je lažji, če eksponent razdeliš s $3$: $1{,}18 \cdot 10^{-29} = 11{,}8 \cdot 10^{-30}$, $\sqrt[3]{11{,}8} \approx 2{,}28$ in $\sqrt[3]{10^{-30}} = 10^{-10}$.
5. Odgovor: košček ima $6{,}02 \cdot 10^{23}$ atomov, premer atoma železa je približno $2{,}3 \cdot 10^{-10}\,\mathrm{m}$.

### Primer 2: molekule v ozračju Marsa (posebno znanje, pola 2)

Ozračje Marsa je skoraj iz samega ogljikovega dioksida ($M = 44\,\mathrm{kg/kmol}$). Povprečna temperatura na površju je $210\,\mathrm{K}$. Kolikšna je povprečna kinetična energija ene molekule in kolikšna je njena značilna hitrost?

**Podatki:** $T = 210\,\mathrm{K}$, $M = 44\,\mathrm{kg/kmol}$, $k = 1{,}38 \cdot 10^{-23}\,\mathrm{J/K}$, $N_A = 6{,}02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$
**Iščemo:** $\overline{W}_k$ in hitrost $v$

:::formula
$\overline{W}_k = \dfrac{3}{2} k T$, $m_0 = \dfrac{M}{N_A}$, $v = \sqrt{\dfrac{2 \overline{W}_k}{m_0}}$
:::

**Rešitev:**

1. Povprečna kinetična energija:

   $$\overline{W}_k = 1{,}5 \cdot 1{,}38 \cdot 10^{-23} \cdot 210$$

   $$\overline{W}_k \approx 4{,}35 \cdot 10^{-21}\,\mathrm{J}$$
2. Masa ene molekule:

   $$m_0 = \frac{44\,\mathrm{kg}}{6{,}02 \cdot 10^{26}}$$

   $$m_0 \approx 7{,}31 \cdot 10^{-26}\,\mathrm{kg}$$
3. Iz $\overline{W}_k = \frac{1}{2} m_0 v^2$ izrazimo hitrost:

   $$v = \sqrt{\frac{2 \cdot 4{,}35 \cdot 10^{-21}}{7{,}31 \cdot 10^{-26}}}\,\mathrm{m/s}$$

   $$v \approx 345\,\mathrm{m/s}$$
4. Odgovor: molekula ima v povprečju $4{,}35 \cdot 10^{-21}\,\mathrm{J}$ kinetične energije in se giblje s hitrostjo okoli $345\,\mathrm{m/s}$.

### Primer 3: helijev balon v stratosferi (posebno znanje, pola 2, težji)

Raziskovalni balon nosi $0{,}40\,\mathrm{kg}$ helija. Sonce helij segreje za $20\,\mathrm{K}$, tlak v balonu pa ostane stalen. Za koliko se spremeni notranja energija helija, kolikšno delo prejme in koliko toplote mu da Sonce?

**Podatki:** $m = 0{,}40\,\mathrm{kg}$, $M = 4\,\mathrm{kg/kmol}$ (enoatomni plin), $\Delta T = 20\,\mathrm{K}$, $p$ stalen, $R = 8{,}31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$
**Iščemo:** $\Delta W_n$, $A$ in $Q$

:::formula
$\Delta W_n = \dfrac{3}{2}\,\dfrac{m}{M}\,R\,\Delta T$, $A = -\dfrac{m}{M}R\,\Delta T$, $Q = \Delta W_n - A$
:::

**Rešitev:**

1. Količina helija: $n = m/M = 0{,}10\,\mathrm{kmol}$.
2. Notranja energija je odvisna le od temperature:

   $$\Delta W_n = 1{,}5 \cdot 0{,}10 \cdot 8310 \cdot 20$$

   $$\Delta W_n = 24\,930\,\mathrm{J} \approx 24{,}9\,\mathrm{kJ}$$
3. Balon se razširi, helij odda delo:

   $$A = -0{,}10 \cdot 8310 \cdot 20\,\mathrm{J}$$

   $$A = -16\,620\,\mathrm{J}$$
4. Prvi zakon, $Q = \Delta W_n - A$:

   $$Q = 24\,930\,\mathrm{J} + 16\,620\,\mathrm{J}$$

   $$Q = 41\,550\,\mathrm{J} \approx 41{,}6\,\mathrm{kJ}$$
5. Preverba: $c_p = 5R/(2M)$ je približno $5194\,\mathrm{J/(kg\,K)}$, zato je $Q = m c_p \Delta T \approx 41{,}6\,\mathrm{kJ}$.
6. Odgovor: notranja energija naraste za $24{,}9\,\mathrm{kJ}$, helij prejme delo $A \approx -16{,}6\,\mathrm{kJ}$ (to pomeni, da $16{,}6\,\mathrm{kJ}$ dela odda), Sonce mu da $41{,}6\,\mathrm{kJ}$ toplote. V togi jeklenki bi za isto segrevanje zadoščalo $24{,}9\,\mathrm{kJ}$.

### Primer 4 – zdaj ti: zračna črpalka na postaji (posebno znanje, pola 2)

V valju črpalke na postaji sta $2{,}0\,\mathrm{L}$ zraka pri tlaku $1{,}0 \cdot 10^5\,\mathrm{Pa}$. Bat počasi potisnemo, da ima zrak le še $1{,}0\,\mathrm{L}$, temperatura pa ostane $300\,\mathrm{K}$. Pri tem zrak prejme $139\,\mathrm{J}$ dela. Kolikšen je končni tlak in koliko toplote zrak izmenja z okolico?

**Podatki:** $V_1 = 2{,}0\,\mathrm{L}$, $p_1 = 1{,}0 \cdot 10^5\,\mathrm{Pa}$, $V_2 = 1{,}0\,\mathrm{L}$, $T = 300\,\mathrm{K}$ stalna, $A = 139\,\mathrm{J}$
**Iščemo:** tlak $p_2$ in toploto $Q$

:::formula
$p_1 V_1 = p_2 V_2$, $A + Q = \Delta W_n$ z $\Delta W_n = 0$
:::

**Rešitev:**

1. Izotermna sprememba, $p_2 = p_1 V_1/V_2$:

   $$p_2 = \frac{1{,}0 \cdot 10^5 \cdot 2{,}0}{1{,}0}\,\mathrm{Pa}$$

   $$p_2 = 2{,}0 \cdot 10^5\,\mathrm{Pa}$$
2. Temperatura je stalna, zato je $\Delta W_n = 0$.
3. Iz prvega zakona izračunaj $Q$ sam in povej, ali zrak toploto prejme ali odda.

:::premisli
Koliko je $Q$?
---
$Q = -A = -139\,\mathrm{J}$. Zrak odda okolici $139\,\mathrm{J}$ toplote, prav toliko, kot je prejel dela; zato se ne segreje.
:::

## Pogoste napake

- **»Težje molekule imajo večjo kinetično energijo.«** Pri isti temperaturi imajo vse molekule enako povprečno kinetično energijo $3kT/2$. Težja molekula ima enako energijo pri manjši hitrosti.
- **Temperatura v stopinjah Celzija.** V $\overline{W}_k = 3kT/2$ in $W_n = 3mRT/(2M)$ je $T$ absolutna temperatura. Z $27\,^\circ\mathrm{C}$ namesto $300\,\mathrm{K}$ dobiš enajstkrat premalo.
- **»Izotermno pomeni brez toplote.«** Brez izmenjave toplote je adiabatna sprememba ($Q = 0$). Pri izotermni se ne spremeni notranja energija, toplota pa teče: $Q = -A$.
- **Kilomoli in moli skupaj.** $M$ v $\mathrm{kg/kmol}$ zahteva $N_A = 6{,}02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$ in $R = 8{,}31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$. Mešanje da rezultat, ki je tisočkrat napačen.
- **$\Delta W_n = m c_p \Delta T$ pri stalnem tlaku.** S $c_p$ izračunaš toploto. Notranja energija se pri vsaki spremembi spremeni za $m c_v \Delta T$; razlika je delo.

## Povzetek

- **Število delcev** v masi $m$: $N = m N_A/M$, kjer je $N_A = 6{,}02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$, $M$ v $\mathrm{kg/kmol}$.
- **Velikost atoma** oceniš iz $V_0 = M/(\rho N_A)$ in $d \approx \sqrt[3]{V_0}$; atomi merijo okoli $10^{-10}\,\mathrm{m}$.
- **Povprečna kinetična energija** molekule: $\overline{W}_k = 3kT/2$, kjer je $k = 1{,}38 \cdot 10^{-23}\,\mathrm{J/K}$, $T$ v kelvinih.
- **Notranja energija** enoatomnega idealnega plina: $W_n = 3NkT/2$ ali $W_n = 3mRT/(2M)$; odvisna je le od temperature.
- **Izotermna sprememba:** $\Delta W_n = 0$, zato $Q = -A$.
- **Specifični toploti:** $c_p - c_v = R/M$; enoatomni plin $c_v = 3R/(2M)$, dvoatomni $5R/(2M)$.
- Pri vsaki spremembi: $\Delta W_n = m c_v \Delta T$.

## Drugače: Na sliki

:::risba skica
opis: Dve enaki posodi z enakim številom molekul. V levi, hladni posodi pri temperaturi T so puščice hitrosti kratke. V desni, topli posodi pri temperaturi 4T so puščice dvakrat daljše.
območje: 0; 0 .. 10; 5
enota: 30
pravokotnik: 0,5; 0,5 .. 4,5; 4 | siva
pravokotnik: 5,5; 0,5 .. 9,5; 4 | siva
krog: 1,5; 1,5 | 0,2 | modra polno
krog: 3,2; 1,2 | 0,2 | modra polno
krog: 2,2; 3 | 0,2 | modra polno
krog: 3,6; 2,8 | 0,2 | modra polno
puščica: 1,5; 1,5 -> 2,1; 1,8 | | | modra
puščica: 3,2; 1,2 -> 2,8; 1,6 | | | modra
puščica: 2,2; 3 -> 2,1; 2,4 | | | modra
puščica: 3,6; 2,8 -> 4,1; 3,2 | | | modra
krog: 6,5; 1,5 | 0,2 | rdeča polno
krog: 8,2; 1,2 | 0,2 | rdeča polno
krog: 7,2; 3 | 0,2 | rdeča polno
krog: 8,6; 2,8 | 0,2 | rdeča polno
puščica: 6,5; 1,5 -> 7,7; 2,1 | | | rdeča
puščica: 8,2; 1,2 -> 7,4; 2 | | | rdeča
puščica: 7,2; 3 -> 7,0; 1,8 | | | rdeča
puščica: 8,6; 2,8 -> 9,4; 3,6 | | | rdeča
napis: 2,5; 4,5 | hladen plin, T | sredina
napis: 7,5; 4,5 | topel plin, 4T | sredina
podnapis: Pri štirikrat višji absolutni temperaturi je povprečna kinetična energija štirikrat večja, hitrost pa le dvakrat.
:::

Puščica pomeni hitrost molekule. Ko so puščice dvakrat daljše, je kinetična energija ($\propto v^2$) štirikrat večja, zato je tudi absolutna temperatura štirikrat višja. Notranja energija, vsota energij vseh molekul, je v desni posodi štirikrat večja.

Hitrejše molekule močneje zadevajo stene, zato je tlak večji. Če se posoda pri stalnem tlaku razširi, molekule potiskajo steno in del energije oddajo kot delo. Zato je $c_p > c_v$.

## Drugače: Bolj natančno

**Od kod $3kT/2$.** Ko seštejemo sunke molekul, ki se odbijajo od sten posode, dobimo $pV = 2N\overline{W}_k/3$. Plinska enačba v obliki $pV = NkT$ pove isto stvar z merljivo temperaturo. Primerjava obeh zapisov da $\overline{W}_k = 3kT/2$.

**Prostostne stopnje.** Vsak neodvisen način gibanja molekule ima v povprečju $kT/2$ energije. Premo gibanje v treh smereh da $3kT/2$. Dvoatomna molekula se lahko vrti še okoli dveh osi, zato ima $5kT/2$. Nihanje atomov v molekuli se oglasi šele pri visokih temperaturah. Razmerje $\kappa = c_p/c_v$ je za enoatomni plin $5/3$, za dvoatomni $7/5$.

**Delo pri izotermni spremembi.** Krivulja $pV = \text{konst.}$ ni ravna, zato ploščine pod njo ne izračunaš s pravokotnikom. Z višjo matematiko dobimo $A = p_1 V_1 \ln(V_1/V_2)$: pri stiskanju ($V_2 < V_1$) je $A > 0$, pri razširitvi $A < 0$. V Primeru 4 je $A = 200\,\mathrm{J} \cdot \ln 2 \approx 139\,\mathrm{J}$. Na maturi je delo pri izotermi navadno podano ali ga oceniš iz ploščine na grafu.

## Preveri se

? V posodi je $3{,}01 \cdot 10^{26}$ atomov helija ($M = 4\,\mathrm{kg/kmol}$). Kolikšna je masa helija?
= 2 kg | 0,01
~ 2000 | Delil si z $N_A$ za mol ($6{,}02 \cdot 10^{23}$), $M$ pa vzel v $\mathrm{kg/kmol}$. S kilomoli: $N_A = 6{,}02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$.
~ 0,125 | Količino $n = 0{,}5\,\mathrm{kmol}$ si delil z $M$. Masa je $m = nM$.
> $n = N/N_A = 0{,}5\,\mathrm{kmol}$, $m = nM = 0{,}5 \cdot 4\,\mathrm{kg} = 2\,\mathrm{kg}$.

? Oceni premer atoma aluminija. Gostota aluminija je $2700\,\mathrm{kg/m^3}$, molska masa $27\,\mathrm{kg/kmol}$. Rezultat vpiši v nanometrih.
= 0,26 nm | 0,02
~ 0,026 | $M$ si vzel v $\mathrm{kg/mol}$ ($0{,}027$), $N_A$ pa na kilomol. Prostornina je zato tisočkrat premajhna.
~ 0,017 | To je prostornina na atom v $\mathrm{nm^3}$. Premer je tretji koren te prostornine.
> $V_0 = M/(\rho N_A) = 27/(2700 \cdot 6{,}02 \cdot 10^{26})\,\mathrm{m^3} \approx 1{,}66 \cdot 10^{-29}\,\mathrm{m^3}$, $d \approx \sqrt[3]{V_0} \approx 2{,}6 \cdot 10^{-10}\,\mathrm{m} = 0{,}26\,\mathrm{nm}$.

? V posodi sta pomešana helij in dušik pri isti temperaturi. Kaj velja za povprečni kinetični energiji njunih molekul?
- Dušikove molekule imajo večjo, ker so težje.
~ Večja masa pri isti energiji pomeni manjšo hitrost. Energijo določa le temperatura.
+ Enaki sta; helijeve molekule so zato hitrejše.
- Helijeve molekule imajo večjo, ker so hitrejše.
~ Helij je res hitrejši, a njegove molekule so lažje. Pri isti temperaturi je $m_0 v^2/2$ enak.
> $\overline{W}_k = 3kT/2$ je odvisna le od temperature. Lažja molekula ima pri enaki energiji večjo hitrost.

? Kolikšna je notranja energija $1{,}0\,\mathrm{kg}$ helija ($M = 4\,\mathrm{kg/kmol}$) pri $300\,\mathrm{K}$? Vpiši v kilojoulih.
= 935 kJ | 5
~ 623 | To je $nRT$. Kinetična energija enoatomnega plina je $3nRT/2$.
~ 1558 | Uporabil si $5/2$, ki velja za dvoatomne molekule. Helij je enoatomen.
~ 0,935 | $R$ si vzel za mol, $M$ pa v $\mathrm{kg/kmol}$. Vzemi $R = 8{,}31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$.
> $W_n = 1{,}5\,(m/M)\,RT = 1{,}5 \cdot 0{,}25 \cdot 8{,}31 \cdot 10^3 \cdot 300\,\mathrm{J} \approx 935\,\mathrm{kJ}$.

? Diagram $p$–$V$ kaže tri spremembe plina iz istega začetnega stanja Z. Pri kateri velja $\Delta W_n = 0$ in zato $Q = -A$?
:::risba graf
opis: Diagram p–V. Na vodoravni osi je prostornina V v litrih od 0 do 4, na navpični tlak p v enotah 10⁵ Pa od 0 do 4. Iz točke Z (1 L; 3) vodijo tri črte: črta 1 je vodoravna do (3 L; 3), črta 2 je navpična navzdol do (1 L; 1), črta 3 je padajoča krivulja pV = konst. do (3 L; 1).
x: 0 .. 4 | 1 | V [L]
y: 0 .. 4 | 1 | p [10^5 Pa]
črta: 1; 3 -> 3; 3 | modra debelo
črta: 1; 3 -> 1; 1 | oranžna debelo
f: 3/x | zelena debelo | 1 .. 3
točka: 1; 3 | Z | levo
napis: 2; 3,3 | 1 | sredina
napis: 0,7; 2 | 2 | sredina
napis: 2,3; 1,6 | 3 | sredina
:::
- Pri črti 1.
~ Pri stalnem tlaku se prostornina poveča, zato se plin segreje: $\Delta W_n > 0$.
- Pri črti 2.
~ Pri stalni prostornini tlak pade, ker se plin ohladi: $\Delta W_n < 0$ in $A = 0$.
+ Pri črti 3.
> Na krivulji 3 je $pV$ stalen ($3 \cdot 1 = 1 \cdot 3$), torej tudi temperatura. Notranja energija se ne spremeni, zato $Q = -A$: plin prejme toliko toplote, kolikor dela odda.

? Za neki plin izmerimo $c_p = 5190\,\mathrm{J/(kg\,K)}$ in $c_v = 3120\,\mathrm{J/(kg\,K)}$. Kolikšna je njegova molska masa v $\mathrm{kg/kmol}$?
= 4,0 kg/kmol | 0,1
~ 1,6 | Delil si $R$ s $c_p$. Molsko maso da razlika: $M = R/(c_p - c_v)$.
~ 2,7 | Delil si $R$ s $c_v$. Uporabi razliko obeh specifičnih toplot.
~ 0,004 | Vzel si $R$ za mol. Z $R = 8{,}31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$ dobiš $M$ v $\mathrm{kg/kmol}$.
> $M = R/(c_p - c_v) = (8{,}31 \cdot 10^3 / 2070)\,\mathrm{kg/kmol} \approx 4{,}0\,\mathrm{kg/kmol}$. To je helij.

? Helij v balonu segrevamo pri stalnem tlaku. Kolikšen del dovedene toplote odda helij kot delo pri razpenjanju?
- Nič, ker se tlak ne spremeni.
~ Delo ni odvisno od spremembe tlaka, ampak od spremembe prostornine: $A = -p\,\Delta V$.
- $60\,\%$
~ To je delež, ki ostane v notranji energiji: $c_v/c_p = 3/5$.
+ $40\,\%$
- $100\,\%$
~ Vsa toplota gre v delo le pri izotermni spremembi. Tu se helij segreva, zato mu notranja energija naraste.
> $Q = 5nR\,\Delta T/2$, delo, ki ga plin odda, je $nR\,\Delta T$, torej $2/5 = 40\,\%$ toplote. Ostalih $60\,\%$ poveča notranjo energijo (Primer 3: $16{,}6$ od $41{,}6\,\mathrm{kJ}$).

:::simboli
N | število delcev | N = \frac{m N_A}{M} | –
m | masa telesa ali plina | | kg
M | molska masa | | kg/kmol | ista številka kot v g/mol
N_A | Avogadrova konstanta | | kmol^{-1} | $6{,}02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$
V_0 | prostornina na en atom | V_0 = \frac{M}{\rho N_A} | m^3
\rho | gostota snovi | | kg/m^3
d | premer atoma (ocena) | d = \sqrt[3]{V_0} | m | okoli $10^{-10}\,\mathrm{m}$
\overline{W}_k | povprečna kinetična energija molekule | \overline{W}_k = \frac{3}{2} k T | J
k | Boltzmannova konstanta | k = \frac{R}{N_A} | J/K | $1{,}38 \cdot 10^{-23}\,\mathrm{J/K}$
T | absolutna temperatura | | K
m_0 | masa ene molekule | m_0 = \frac{M}{N_A} | kg
v | značilna hitrost molekule | v = \sqrt{\frac{2 \overline{W}_k}{m_0}} | m/s
W_n | notranja energija | W_n = \frac{3}{2} N k T | J | za enoatomni idealni plin
\Delta W_n | sprememba notranje energije | \Delta W_n = A + Q | J | na prilogi $\Delta W$
R | splošna plinska konstanta | | J/(kmol\,K) | $8{,}31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$
n | količina plina | n = \frac{m}{M} | kmol
A | delo, ki ga plin prejme | A = -p\,\Delta V | J | pri stalnem tlaku
Q | toplota, ki jo plin prejme | | J
\Delta T | sprememba temperature | | K
c_v | specifična toplota pri stalni prostornini | c_v = \frac{3R}{2M} | J/(kg\,K) | za enoatomni plin
c_p | specifična toplota pri stalnem tlaku | c_p = c_v + \frac{R}{M} | J/(kg\,K)
p, p_1, p_2 | tlak plina | | Pa
V, V_1, V_2 | prostornina plina | | m^3 | v Primeru 4 v litrih
\Delta V | sprememba prostornine | | m^3
:::

<<RACUN
vrednost: 1.0*10^(5)*0.5*10^(-3)/(8.31*10^(3)*300) | 2.006*10^(-5)
vrednost: 2.006*10^(-5)*6.02*10^(26) | 1.208*10^(22)
vrednost: 0.056*6.02*10^(26)/56 | 6.02*10^(23)
vrednost: 56/(7870*6.02*10^(26)) | 1.182*10^(-29)
vrednost: (1.182*10^(-29))^(1/3) | 2.278*10^(-10)
vrednost: 18/(1000*6.02*10^(26)) | 2.99*10^(-29)
vrednost: 197/(19300*6.02*10^(26)) | 1.696*10^(-29)
vrednost: 8310/(6.02*10^(26)) | 1.38*10^(-23)
vrednost: 1.5*1.38*10^(-23)*300 | 6.21*10^(-21)
vrednost: 1.5*1.38*10^(-23)*210 | 4.347*10^(-21)
vrednost: 44/(6.02*10^(26)) | 7.309*10^(-26)
vrednost: sqrt(2*4.347*10^(-21)/(7.309*10^(-26))) | 344.9
vrednost: 3*8310*20/(2*10) | 24930
vrednost: -8310*20/10 | -16620
vrednost: 24930+16620 | 41550
vrednost: 0.40*2.5*8.31*10^(3)/4*20 | 41550
vrednost: 1.5*8.31*10^(3)/4 | 3116.25
vrednost: 2.5*8.31*10^(3)/4 | 5193.75
vrednost: 2.5*8.31*10^(3)/29 | 716.4
vrednost: 3.5*8.31*10^(3)/29 | 1002.9
vrednost: 1.0*10^(5)*2.0/1.0 | 2.0*10^(5)
vrednost: 3.01*10^(26)/(6.02*10^(26))*4 | 2
vrednost: (27/(2700*6.02*10^(26)))^(1/3) | 2.5515*10^(-10)
vrednost: 1.5*0.25*8.31*10^(3)*300 | 934875
vrednost: 8.31*10^(3)/(5190-3120) | 4.0145
>>
