---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Na gladko kuhinjsko mizo položi dva kovanca za 1 evro. Enega s prstom sunkovito švigni naravnost v drugega. Prvi kovanec obstane skoraj na mestu, drugi zdrsi naprej s skoraj enako hitrostjo. Zdaj švigni kovanec za 1 cent v mirujoč kovanec za 2 evra: mali kovanec se odbije nazaj. Na koncu zadeni mirujoči evro malo po strani. Kovanca se razletita in njuni poti oklepata skoraj pravi kot.

Zakon o ohranitvi gibalne količine iz lekcije »Gibalna količina« vsega tega ne pojasni. Pri prvem poskusu bi dovoljeval tudi, da se kovanca sprimeta in nadaljujeta s polovično hitrostjo. Pri tretjem pa se kovanca ne gibljeta več po isti premici. Potrebujemo gibalno količino kot pravi vektor in še eno ohranjeno količino, ki jo poznaš iz lekcije »Energija«.

## Razlaga

**1. Sunek sile kot vektor.** Žogica za namizni tenis z maso $2{,}7\,\mathrm{g}$ prileti s hitrostjo $10\,\mathrm{m/s}$ v steno s ploščicami pod kotom $30^\circ$ glede na steno. Odbije se skoraj prožno: z enako veliko hitrostjo in pod enakim kotom. Hitrost razstavimo na komponenti, kot v lekciji »Vektorji v kinematiki«: **vzporedno s steno** $v_\parallel = v\cos 30^\circ \approx 8{,}66\,\mathrm{m/s}$ in **pravokotno na steno** $v_\perp = v\sin 30^\circ = 5\,\mathrm{m/s}$.

:::risba skica
opis: Pogled od zgoraj na odboj žogice od stene, ki je zgoraj. Modra puščica v prileti od spodaj levo pod kotom 30 stopinj glede na steno. Oranžna puščica v′ odleti navzdol desno pod enakim kotom. Črtkani komponenti: vzporedna s steno v∥ je pred odbojem in po njem enaka in kaže desno; pravokotna v⊥ pred odbojem kaže proti steni, po odboju od nje.
območje: 0; 3,4 .. 10; 7,4
enota: 30
črta: 0; 6,3 -> 10; 6,3 | siva debelo
napis: 5; 6,9 | stena | sredina
krog: 5; 6 | 0,3 | siva
puščica: 1,536; 4 -> 5; 6 | v | pod desno | modra debelo
puščica: 5; 6 -> 8,464; 4 | v′ | pod levo | oranžna debelo
puščica: 1,536; 4 -> 1,536; 6 | v_⊥ | levo | modra črtkano
puščica: 1,536; 6 -> 5; 6 | v_∥ | pod levo | modra črtkano
puščica: 5; 6 -> 8,464; 6 | v_∥ | pod desno | oranžna črtkano
puščica: 8,464; 6 -> 8,464; 4 | v_⊥ | desno | oranžna črtkano
podnapis: Vzporedna komponenta ostane enaka, pravokotna se obrne.
:::

Stena deluje na žogico le s silo, pravokotno na steno (trenje zanemarimo). Vzporedna komponenta se zato ne spremeni, pravokotna pa se obrne. Izrek o gibalni količini zdaj zapišemo z vektorji:

$$\vec F\,\Delta t = \Delta\vec p$$

$$\Delta\vec p = m\,\vec v' - m\,\vec v$$

Na maturitetni prilogi z enačbami je gibalna količina označena z $G$ (tam $G = mv$); to je ista količina kot naša $p$.

Razliko vektorjev narišemo tako, da $\vec p$ in $\vec p\,'$ začneta v isti točki. Puščica $\Delta\vec p$ gre od konice $\vec p$ do konice $\vec p\,'$, saj velja $\vec p + \Delta\vec p = \vec p\,'$:

:::risba skica
opis: Trikotnik gibalnih količin pri odboju žogice, stena je zgoraj. Iz iste točke gresta modra puščica p, nagnjena proti steni, in oranžna puščica p′, nagnjena od stene. Zelena puščica Δp gre od konice p navpično navzdol do konice p′, torej pravokotno od stene, in je dolga 0,027 N s. Črtkana vodoravna črta je vzporedna komponenta, enaka za p in p′.
območje: 0; 0 .. 8; 7,2
enota: 37
črta: 0; 6,8 -> 8; 6,8 | siva
napis: 4; 6,8 | stena | nad
puščica: 0,5; 3,2 -> 5,177; 5,9 | p | nad levo | modra debelo
puščica: 0,5; 3,2 -> 5,177; 0,5 | p′ | pod levo | oranžna debelo
puščica: 5,177; 5,9 -> 5,177; 0,5 | Δp | desno | zelena debelo
črta: 0,5; 3,2 -> 5,177; 3,2 | siva črtkano
napis: 2,8; 3,2 | p_∥ | pod
podnapis: Δp = p′ − p kaže pravokotno od stene.
:::

Pravokotna komponenta gibalne količine se spremeni z $+m v_\perp$ na $-m v_\perp$, zato je sprememba velika $\Delta p = 2\,m\,v_\perp$. Vzporedna se ne spremeni. Smer $\Delta\vec p$ je smer sunka stene, torej pravokotno od stene, ne v smeri gibanja žogice.

:::premisli
Žogica z enako veliko hitrostjo prileti pravokotno na steno. Bo sunek stene večji, manjši ali enak kot pri poševnem odboju pod $30^\circ$?
---
Dvakrat večji. Zdaj je vsa hitrost pravokotna na steno, $v_\perp = 10\,\mathrm{m/s}$, zato je sprememba gibalne količine (v $\mathrm{N\,s}$):

$$\Delta p = 2 \cdot 0{,}0027 \cdot 10 = 0{,}054$$

Pri poševnem odboju je bila $0{,}027\,\mathrm{N\,s}$: žogica steno le »oplazi«.
:::

**2. Prožni trk: kaj se še ohrani (posebno znanje, pola 2).** Na zračni drči v šolskem laboratoriju drsnik 1 s hitrostjo $0{,}6\,\mathrm{m/s}$ zadene mirujoči drsnik 2. Odbijača sta iz prožnih vzmeti. Izmerjene hitrosti pred trkom ($v$) in po njem ($v'$) v $\mathrm{m/s}$:

| $m_1$; $m_2$ [kg] | $v_1$; $v_2$ | $v_1'$; $v_2'$ |
|---|---|---|
| A: $0{,}2$; $0{,}2$ | $0{,}6$; $0$ | $0$; $0{,}6$ |
| B: $0{,}2$; $0{,}6$ | $0{,}6$; $0$ | $-0{,}3$; $0{,}3$ |
| C: $0{,}6$; $0{,}2$ | $0{,}6$; $0$ | $0{,}3$; $0{,}9$ |

Gibalna količina se ohrani v vseh treh vrsticah, to že veš. Izračunaj še vsoto kinetičnih energij $W_k = \frac{m v^2}{2}$ iz lekcije »Energija« pred trkom in po njem. Pri A in B dobiš pred in po $0{,}036\,\mathrm{J}$, pri C pred in po $0{,}108\,\mathrm{J}$. Primerjaj s trkom iz lekcije »Gibalna količina«, kjer se kosa ledu po $2\,\mathrm{kg}$ s hitrostma $4$ in $-1\,\mathrm{m/s}$ sprimeta in nadaljujeta z $1{,}5\,\mathrm{m/s}$: pred trkom imata $17\,\mathrm{J}$, po njem le $4{,}5\,\mathrm{J}$. Razlika postane notranja energija (segrevanje, deformacija).

Trku, pri katerem se ohranita gibalna količina **in** kinetična energija, pravimo **prožni trk**:

$$m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'$$

$$\frac{m_1 v_1^2}{2} + \frac{m_2 v_2^2}{2} = \frac{m_1 v_1'^2}{2} + \frac{m_2 v_2'^2}{2}$$

Skoraj prožni so trki biljardnih krogel, jeklenih kroglic in kovancev.

**3. Relativna hitrost (posebno znanje, pola 2).** Poglej še enkrat tabelo. Drsnika se pred trkom približujeta z $0{,}6\,\mathrm{m/s}$ in se po njem razmikata z $0{,}6\,\mathrm{m/s}$, v vseh treh vrsticah. S tem pravilom smo v lekciji »Gibalna količina« opisali prožni trk. Zdaj pokažimo, da sledi iz obeh ohranitev. Enačbi zgoraj preuredimo tako, da so na levi količine telesa 1 (energijsko pomnožimo še z 2):

$$m_1 (v_1 - v_1') = m_2 (v_2' - v_2)$$

$$m_1 (v_1^2 - v_1'^2) = m_2 (v_2'^2 - v_2^2)$$

Na obeh straneh druge enačbe je razlika kvadratov, $v_1^2 - v_1'^2 = (v_1 - v_1')(v_1 + v_1')$. Hitrosti se pri trku spremenita ($v_1' \ne v_1$), zato drugo enačbo delimo s prvo in dobimo $v_1 + v_1' = v_2 + v_2'$, kar preuredimo v pravilo

$$v_1 - v_2 = v_2' - v_1'$$

Pri prožnem trku je **hitrost razmikanja enaka hitrosti približevanja**. Skupaj z ohranitvijo gibalne količine da dve linearni enačbi za neznanki $v_1'$ in $v_2'$. Za mirujoče drugo telo ($v_2 = 0$) je rešitev

$$v_1' = \frac{m_1 - m_2}{m_1 + m_2}\,v_1$$

$$v_2' = \frac{2\,m_1}{m_1 + m_2}\,v_1$$

Posebni primeri:

- **Enaki masi** ($m_1 = m_2$): $v_1' = 0$, $v_2' = v_1$. Telesi si izmenjata hitrosti, kot kovanca za 1 evro.
- **Lahko telo zadene zelo težko** ($m_2 \gg m_1$): $v_1' \approx -v_1$, $v_2' \approx 0$. Žogica se odbije kot od stene.
- **Težko telo zadene lahko** ($m_1 \gg m_2$): $v_1' \approx v_1$, $v_2' \approx 2\,v_1$. Lahko telo odleti s skoraj dvojno hitrostjo težkega; zato žogica za golf po udarcu leti hitreje od glave palice.

:::premisli
Kovanec za 1 cent ($2{,}3\,\mathrm{g}$) prožno zadene mirujoč kovanec za 2 evra ($8{,}5\,\mathrm{g}$). Je hitrost centa po trku večja ali manjša od njegove hitrosti pred trkom? Kam kaže?
---
Manjša in kaže nazaj. $v_1' = \frac{2{,}3 - 8{,}5}{10{,}8}\,v_1 \approx -0{,}57\,v_1$. Kovanec za 2 evra ni neskončno težak, zato odnese del energije in cent se ne odbije s polno hitrostjo kot od stene.
:::

V simulaciji spodaj »Prožni trk: hitrosti in kinetična energija« izberi prožni trk, nastavi $m_1 = 1\,\mathrm{kg}$, $v_1 = 3\,\mathrm{m/s}$, $m_2 = 5\,\mathrm{kg}$ in $v_2 = 0$. Napovej z zgornjima izrazoma: $v_1' = -2\,\mathrm{m/s}$, $v_2' = 1\,\mathrm{m/s}$. Zaženi in preveri, da se izpiše kinetična energija $4{,}5\,\mathrm{J}$ pred trkom in po njem.

**4. Trki v ravnini (posebno znanje, pola 2).** Ko se kovanca razletita na stran, zakon o ohranitvi gibalne količine velja za vektorje. Vektorja sta enaka, kadar sta enaki obe komponenti. Zato izberemo osi $x$ in $y$ in zakon o ohranitvi zapišemo **za vsako komponento posebej**:

$$p_{1x} + p_{2x} = p_{1x}' + p_{2x}'$$

$$p_{1y} + p_{2y} = p_{1y}' + p_{2y}'$$

Komponente dobimo s kotnimi funkcijami kot pri silah ($p_x = p\cos\alpha$, $p_y = p\sin\alpha$). Iz komponent po trku izračunamo velikost s Pitagorovim izrekom in smer s tangensom. Kinetična energija je skalar, zato se pri prožnem trku v ravnini ohranja vsota števil $\frac{m v^2}{2}$, brez komponent.

## Rešeni primeri

### Primer 1: žogica ob ploščice

Žogica za namizni tenis z maso $2{,}7\,\mathrm{g}$ prileti s hitrostjo $10\,\mathrm{m/s}$ pod kotom $30^\circ$ glede na steno s ploščicami in se prožno odbije. Stik traja $1\,\mathrm{ms}$. Kolikšna in kam usmerjena je sprememba gibalne količine? S kolikšno povprečno silo deluje stena na žogico?

**Podatki:** $m = 0{,}0027\,\mathrm{kg}$, $v = v' = 10\,\mathrm{m/s}$, $\alpha = 30^\circ$ (glede na steno), $\Delta t = 0{,}001\,\mathrm{s}$
**Iščemo:** $\Delta\vec p$ in povprečno silo $F$

:::formula
$\Delta\vec p = m\,\vec v' - m\,\vec v$, pravokotno na steno $\Delta p = 2\,m\,v\sin\alpha$; $F = \frac{\Delta p}{\Delta t}$
:::

**Rešitev:**

1. Vzporedna komponenta je pred odbojem in po njem enaka:

$$p_\parallel = 0{,}0027 \cdot 8{,}66 \approx 0{,}0234\,\mathrm{kg\,m/s}$$

2. Pravokotna komponenta pred odbojem kaže proti steni, po odboju enako velika od stene:

$$p_\perp = m\,v\sin 30^\circ$$

$$p_\perp = 0{,}0027 \cdot 5 = 0{,}0135\,\mathrm{kg\,m/s}$$

3. Sprememba: $\Delta p = 2 \cdot 0{,}0135 = 0{,}027\,\mathrm{N\,s}$, usmerjena pravokotno od stene (trikotnik na drugi sliki).
4. Sila: $F = \frac{0{,}027}{0{,}001} = 27\,\mathrm{N}$, prav tako pravokotno od stene.
5. Odgovor: $\Delta\vec p$ je velika $0{,}027\,\mathrm{N\,s}$ in kaže pravokotno od stene; stena deluje na žogico s povprečno silo $27\,\mathrm{N}$, kar je okoli $1000$-krat več od teže žogice ($0{,}026\,\mathrm{N}$).

### Primer 2: drsnika na zračni drči

Drsnik z maso $0{,}30\,\mathrm{kg}$ se giblje v desno s hitrostjo $0{,}50\,\mathrm{m/s}$. Naproti mu pride drsnik z maso $0{,}20\,\mathrm{kg}$ s hitrostjo $0{,}30\,\mathrm{m/s}$. Trk je prožen. Kolikšni sta hitrosti po trku?

**Podatki:** $m_1 = 0{,}30\,\mathrm{kg}$, $v_1 = 0{,}50\,\mathrm{m/s}$, $m_2 = 0{,}20\,\mathrm{kg}$, $v_2 = -0{,}30\,\mathrm{m/s}$ (desno je pozitivno)
**Iščemo:** $v_1'$ in $v_2'$

:::formula
$m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'$ in $v_1 - v_2 = v_2' - v_1'$
:::

**Rešitev:**

1. Gibalni količini pred trkom sta $0{,}30 \cdot 0{,}50 = 0{,}15$ in $0{,}20 \cdot (-0{,}30) = -0{,}06$, v $\mathrm{kg\,m/s}$. Skupaj:

$$p = 0{,}15 - 0{,}06 = 0{,}09\,\mathrm{kg\,m/s}$$

2. Hitrost približevanja: $0{,}50 - (-0{,}30) = 0{,}80\,\mathrm{m/s}$, zato velja $v_2' = v_1' + 0{,}80\,\mathrm{m/s}$.
3. Vstavimo v ohranitev gibalne količine:

$$0{,}30\,v_1' + 0{,}20\,(v_1' + 0{,}80) = 0{,}09$$

Torej $0{,}50\,v_1' = -0{,}07$ in $v_1' = -0{,}14\,\mathrm{m/s}$.
4. Drugi drsnik: $v_2' = -0{,}14 + 0{,}80 = 0{,}66\,\mathrm{m/s}$.
5. Preizkus z energijo. Pred trkom $\frac{0{,}30 \cdot 0{,}25}{2} = 0{,}0375\,\mathrm{J}$ in $\frac{0{,}20 \cdot 0{,}09}{2} = 0{,}009\,\mathrm{J}$, skupaj $0{,}0465\,\mathrm{J}$. Po trku $\frac{0{,}30 \cdot 0{,}0196}{2} = 0{,}00294\,\mathrm{J}$ in $\frac{0{,}20 \cdot 0{,}4356}{2} = 0{,}04356\,\mathrm{J}$, skupaj spet $0{,}0465\,\mathrm{J}$.

6. Odgovor: težji drsnik se odbije v levo s hitrostjo $0{,}14\,\mathrm{m/s}$, lažji odpelje v desno s hitrostjo $0{,}66\,\mathrm{m/s}$.

:::risba skica
opis: Drsnika na zračni drči pred trkom in po njem. Zgoraj pred trkom: drsnik m₁ levo s puščico 0,50 m/s v desno, drsnik m₂ desno s puščico 0,30 m/s v levo. Spodaj po trku: drsnik m₁ s kratko puščico 0,14 m/s v levo, drsnik m₂ z dolgo puščico 0,66 m/s v desno.
območje: 0; 0 .. 10; 6,6
enota: 30
napis: 5; 6,2 | pred trkom | sredina
črta: 0; 3,4 -> 10; 3,4 | siva
pravokotnik: 0,8; 3,4 .. 2,4; 4,4 | modra
napis: 1,6; 3,9 | m_1 | sredina
pravokotnik: 6,8; 3,4 .. 8; 4,4 | oranžna
napis: 7,4; 3,9 | m_2 | sredina
puščica: 1,6; 5 -> 3,6; 5 | 0,50 m/s | nad | modra debelo
puščica: 7,4; 5 -> 6,2; 5 | 0,30 m/s | nad | oranžna debelo
napis: 5; 2,8 | po trku | sredina
črta: 0; 0,2 -> 10; 0,2 | siva
pravokotnik: 2,6; 0,2 .. 4,2; 1,2 | modra
napis: 3,4; 0,7 | m_1 | sredina
pravokotnik: 4,2; 0,2 .. 5,4; 1,2 | oranžna
napis: 4,8; 0,7 | m_2 | sredina
puščica: 3,4; 1,8 -> 2,84; 1,8 | 0,14 m/s | levo | modra debelo
puščica: 5,2; 1,8 -> 7,84; 1,8 | 0,66 m/s | nad | oranžna debelo
podnapis: Približevanje 0,80 m/s, razmikanje 0,66 + 0,14 = 0,80 m/s.
:::

### Primer 3: kovanca na mizi

Kovanec za 1 evro ($7{,}5\,\mathrm{g}$) drsi s hitrostjo $0{,}60\,\mathrm{m/s}$ in po strani zadene mirujoč enak kovanec. Tik po trku se prvi giblje s hitrostjo $0{,}30\,\mathrm{m/s}$ pod kotom $60^\circ$ glede na prvotno smer. Kako hitro in v katero smer se giblje drugi kovanec? Je bil trk prožen? Trenje med kratkim trkom zanemarimo.

**Podatki:** $m_1 = m_2 = 0{,}0075\,\mathrm{kg}$, $v_1 = 0{,}60\,\mathrm{m/s}$, $v_2 = 0$, $v_1' = 0{,}30\,\mathrm{m/s}$ pod $60^\circ$
**Iščemo:** velikost in smer $\vec v_2\,'$

:::formula
$p_{1x} = p_{1x}' + p_{2x}'$ in $0 = p_{1y}' + p_{2y}'$
:::

**Rešitev:**

1. Os $x$ je prvotna smer, os $y$ pravokotno nanjo. Masi sta enaki, zato se v obeh enačbah krajšata in računamo kar s hitrostmi.
2. Komponenti prvega kovanca po trku:

$$v_{1x}' = 0{,}30 \cdot \cos 60^\circ = 0{,}15\,\mathrm{m/s}$$

$$v_{1y}' = 0{,}30 \cdot \sin 60^\circ \approx 0{,}26\,\mathrm{m/s}$$

3. Smer $x$: $0{,}60 = 0{,}15 + v_{2x}'$, torej $v_{2x}' = 0{,}45\,\mathrm{m/s}$. Smer $y$: $0 = 0{,}26 + v_{2y}'$, torej $v_{2y}' \approx -0{,}26\,\mathrm{m/s}$.
4. Velikost:

$$v_2' = \sqrt{0{,}45^2 + 0{,}26^2} \approx 0{,}52\,\mathrm{m/s}$$

Smer: $\tan\beta = \frac{0{,}26}{0{,}45} \approx 0{,}58$, torej $\beta \approx 30^\circ$ na drugo stran osi $x$.
5. Energija: pred trkom je $v_1^2 = 0{,}36\,\mathrm{m^2/s^2}$, po njem $0{,}30^2 + 0{,}52^2 \approx 0{,}36\,\mathrm{m^2/s^2}$ (masa in polovica se krajšata). Kinetična energija se ohrani, trk je prožen.
6. Odgovor: drugi kovanec zdrsi s hitrostjo $0{,}52\,\mathrm{m/s}$ pod kotom $30^\circ$ na drugo stran prvotne smeri. Poti oklepata $60^\circ + 30^\circ = 90^\circ$, kot pri poskusu na mizi.

:::risba skica
opis: Trikotnik gibalnih količin kovancev v enotah 0,001 N s. Modra puščica p₁ dolžine 4,5 kaže vodoravno v desno. Oranžna puščica p₁′ dolžine 2,25 kaže iz iste točke 60 stopinj navzgor. Zelena puščica p₂′ dolžine 3,9 gre od konice p₁′ do konice p₁; ob konici p₁′ je pravi kot. Črtkana zelena puščica p₂′ iz začetne točke kaže 30 stopinj navzdol.
območje: -0,4; -2,5 .. 5,4; 2,6
enota: 52
puščica: 0; 0 -> 4,5; 0 | p_1 | pod | modra debelo
puščica: 0; 0 -> 1,125; 1,949 | p_1′ | levo | oranžna debelo
puščica: 1,125; 1,949 -> 4,5; 0 | p_2′ | nad desno | zelena debelo
puščica: 0; 0 -> 3,375; -1,949 | p_2′ | pod | zelena črtkano
pravikot: 1,125; 1,949 | 0; 0 | 4,5; 0
napis: 0,9; 0,45 | 60° | sredina
napis: 1,1; -0,32 | 30° | sredina
podnapis: p₁′ + p₂′ = p₁ (vektorsko).
:::

Pravi kot ni naključje. Pri enakih masah velja vektorsko $\vec v_1 = \vec v_1\,' + \vec v_2\,'$, iz energije pa $v_1^2 = v_1'^2 + v_2'^2$. Trikotnik iz teh puščic torej izpolnjuje Pitagorov izrek, zato je pravokoten: pravi kot je med $\vec v_1\,'$ in $\vec v_2\,'$. To velja za vsak prožen trk, ki ni čelni, če sta masi enaki in drugo telo miruje. Pri pravih kovancih trenje med njima in vrtenje to malo pokvarita, zato je kot le skoraj pravi.

### Primer 4: zdaj ti

Na križišču osebni avto ($1200\,\mathrm{kg}$), ki vozi proti vzhodu, trči v kombi ($1800\,\mathrm{kg}$), ki vozi proti severu. Vozili se zagozdita. Iz sledi na cesti izračunajo, da se je razbitina tik po trku gibala s hitrostjo $7{,}0\,\mathrm{m/s}$ pod kotom $40^\circ$ severno od vzhoda. Zunanje sile med kratkim trkom zanemarimo. Kolikšni sta bili hitrosti vozil pred trkom?

**Podatki:** $m_A = 1200\,\mathrm{kg}$ (proti vzhodu), $m_B = 1800\,\mathrm{kg}$ (proti severu), $v' = 7{,}0\,\mathrm{m/s}$, $\alpha = 40^\circ$
**Iščemo:** $v_A$ in $v_B$

:::formula
$m_A v_A = (m_A + m_B)\,v'\cos\alpha$ in $m_B v_B = (m_A + m_B)\,v'\sin\alpha$
:::

**Rešitev:**

1. Gibalna količina razbitine: $p' = 3000 \cdot 7 = 21000\,\mathrm{N\,s}$.
2. Komponenti v $\mathrm{N\,s}$: proti vzhodu $21000 \cdot \cos 40^\circ \approx 16087$, proti severu $21000 \cdot \sin 40^\circ \approx 13499$. Pred trkom je imel komponento proti vzhodu le avto, proti severu le kombi.
3. Izračunaj hitrosti sam in ju pretvori v $\mathrm{km/h}$:

:::premisli
Kolikšni sta $v_A$ in $v_B$?
---
$v_A = \frac{16087}{1200} \approx 13{,}4\,\mathrm{m/s}$, to je približno $48\,\mathrm{km/h}$. $v_B = \frac{13499}{1800} \approx 7{,}5\,\mathrm{m/s}$, to je približno $27\,\mathrm{km/h}$.
:::

## Pogoste napake

- **»Pri poševnem odboju je $\Delta p = 0$, ker je hitrost enako velika.«** Velikost ostane, smer ne. Razlika vektorjev je $2\,m\,v_\perp$.
- **»$\Delta\vec p$ kaže v smer gibanja.«** Sprememba gibalne količine ima smer sunka sile. Stena potiska le pravokotno nanjo, zato $\Delta\vec p$ kaže pravokotno od stene.
- **»Pri vsakem trku se ohrani kinetična energija.«** Ohrani se le pri prožnem trku. Pri sprijetih kosih ledu iz lekcije »Gibalna količina« je od $17\,\mathrm{J}$ ostalo $4{,}5\,\mathrm{J}$. Gibalna količina pa se ohrani pri vseh trkih.
- **»Pri prožnem trku telesi zamenjata hitrosti.«** To velja le za enaki masi. Pri $0{,}30$ in $0{,}20\,\mathrm{kg}$ v Primeru 2 sta hitrosti po trku $-0{,}14$ in $0{,}66\,\mathrm{m/s}$.
- **Seštevanje velikosti v ravnini.** Ohranitev zapiši posebej za $x$ in za $y$, šele nato izračunaj velikost.

## Povzetek

- Izrek o gibalni količini je vektorski: $\vec F\,\Delta t = \Delta\vec p = m\,\vec v' - m\,\vec v$.
- Poševni odboj od stene: vzporedna komponenta ostane, pravokotna se obrne; $\Delta p = 2\,m\,v_\perp$, pravokotno od stene.
- **Prožni trk** (posebno znanje, pola 2): ohranita se gibalna količina in kinetična energija.
- Pri prožnem trku je hitrost razmikanja enaka hitrosti približevanja:

$$v_1 - v_2 = v_2' - v_1'$$

- Enaki masi si izmenjata hitrosti; lahko telo se od zelo težkega odbije z nasprotno enako hitrostjo.
- Pri neprožnem trku se del kinetične energije pretvori v notranjo.
- **Trk v ravnini** (posebno znanje, pola 2): gibalna količina se ohrani po komponentah $x$ in $y$; velikost s Pitagorovim izrekom, smer s tangensom.

## Drugače: Korak za korakom s številkami

Recept za prožni trk na premici, na drsnikih iz tabele (vrstica B: $0{,}2\,\mathrm{kg}$ s $0{,}6\,\mathrm{m/s}$ v mirujoči drsnik z maso $0{,}6\,\mathrm{kg}$):

1. **Smer.** Desno je pozitivno: $v_1 = 0{,}6\,\mathrm{m/s}$, $v_2 = 0$.
2. **Gibalna količina.** $0{,}2 \cdot 0{,}6 = 0{,}12\,\mathrm{kg\,m/s}$ mora ostati.
3. **Relativna hitrost.** Približujeta se z $0{,}6\,\mathrm{m/s}$, zato $v_2' = v_1' + 0{,}6$.
4. **Vstavi.** $0{,}2\,v_1' + 0{,}6\,(v_1' + 0{,}6) = 0{,}12$, torej $0{,}8\,v_1' = -0{,}24$ in $v_1' = -0{,}3\,\mathrm{m/s}$.
5. **Drugi.** $v_2' = -0{,}3 + 0{,}6 = 0{,}3\,\mathrm{m/s}$.
6. **Preizkus.** $\frac{0{,}2 \cdot 0{,}36}{2} = 0{,}036\,\mathrm{J}$ pred; $\frac{0{,}2 \cdot 0{,}09}{2} + \frac{0{,}6 \cdot 0{,}09}{2} = 0{,}036\,\mathrm{J}$ po.

Za trk v ravnini ponoviš korake 2–5 dvakrat, enkrat za os $x$ in enkrat za os $y$.

## Drugače: Kot zgodba

Maja je v kuhinji čakala na pico in se igrala s kovanci. Evro, ki ga je švignila v drugi evro, se je ustavil kot vkopan. »Kot da bi si podala štafetno palico,« je pomislila. Vso gibalno količino in vso kinetično energijo je predal drugemu, ker sta enako težka.

Cent pa je od kovanca za 2 evra odskočil nazaj: težji kovanec je bil zanj skoraj kot stena.

Nazadnje je evro zadela po strani. Kovanca sta se razletela skoraj pod pravim kotom. Maja si je narisala puščice: gibalni količini po trku sta se sestavili natanko v puščico pred trkom. Pečica je zapiskala.

## Preveri se

? Razvrsti korake reševanja trka v ravnini.
1. Izberi osi $x$ in $y$.
2. Gibalne količine pred trkom razstavi na komponente.
3. Zapiši ohranitev gibalne količine posebej za $x$ in za $y$.
4. Iz teh enačb izračunaj neznani komponenti po trku.
5. Iz komponent izračunaj velikost (Pitagorov izrek) in smer (tangens).
> Vektorski zakon razpade na dve enačbi s števili, za vsako os eno. Šele ko poznaš obe komponenti, sestaviš velikost in smer.

? Žogica se poševno in prožno odbije od stene. Katera puščica kaže smer spremembe njene gibalne količine $\Delta\vec p$?
:::risba skica
opis: Navpična stena na desni. Puščica v prileti od zgoraj levo proti steni, puščica v′ odleti navzdol levo. Levo so štiri puščice iz iste točke: A kaže v levo (od stene), B navzdol (vzporedno s steno), C v desno (proti steni), D poševno navzdol levo (kot v′).
območje: 0; 0 .. 8; 6
enota: 37
črta: 7,3; 0 -> 7,3; 6 | siva debelo
puščica: 4,4; 5,5 -> 7; 3,5 | v | nad desno | modra
puščica: 7; 3,5 -> 4,4; 1,5 | v′ | pod desno | oranžna
puščica: 2; 3 -> 0,5; 3
puščica: 2; 3 -> 2; 1,2
puščica: 2; 3 -> 3,5; 3
puščica: 2; 3 -> 0,7; 2
napis: 0,5; 3,2 | A | nad
napis: 2,2; 1,1 | B | desno
napis: 3,5; 3,2 | C | nad
napis: 0,6; 1,8 | D | pod
:::
+ A
- B
~ Vzporedna komponenta hitrosti se ne spremeni, zato v tej smeri ni spremembe gibalne količine.
- C
~ Proti steni je kazala pravokotna komponenta pred odbojem. Sprememba kaže od $\vec p$ do $\vec p\,'$, torej od stene.
- D
~ To je smer $\vec v\,'$ oziroma $\vec p\,'$, ne razlike $\vec p\,' - \vec p$.
> Stena deluje le pravokotno nanjo, zato tudi $\Delta\vec p$ kaže pravokotno od stene.

? Kovanec čelno in prožno zadene mirujoč enak kovanec. Zakaj se prvi ustavi?
- Ker drugi kovanec dobi večji sunek kot prvi.
~ Sunka sta po 3. Newtonovem zakonu enako velika in nasprotna.
- Ker ga ustavi trenje z mizo.
~ Trenje deluje ves čas drsenja in ga upočasnjuje počasi. Nenadna ustavitev je posledica trka.
+ Ker se le tako hkrati ohranita gibalna količina in kinetična energija.
- Ker se pri trku vedno ohrani hitrost.
~ Hitrost ni ohranjena količina. Ohranita se gibalna količina in (pri prožnem trku) kinetična energija.
> Pri $m_1 = m_2$, $v_2 = 0$ in $v_1' \ne v_1$ obe enačbi skupaj dasta $v_1' = 0$ in $v_2' = v_1$: kovanca si izmenjata hitrosti.

? Dve enaki kepici testa po $50\,\mathrm{g}$ drsita po naoljenem pekaču pravokotno druga na drugo, vsaka s hitrostjo $2{,}0\,\mathrm{m/s}$. Ob trku se sprimeta. Kolikšna je njuna skupna hitrost tik po trku (v m/s)?
= 1,41 m/s | 0,03
~ 2 | Hitrosti si seštel kot števili in delil z 2. Pravokotni gibalni količini sestaviš s Pitagorovim izrekom.
~ 2,83 | To je velikost vsote hitrosti. Deliti moraš še z dvojno maso, ker se giblje $100\,\mathrm{g}$.
~ 0 | Kepici ne letita druga proti drugi, ampak pravokotno, zato se gibalni količini ne izničita.
> Vsaka smer ima $0{,}05 \cdot 2 = 0{,}1\,\mathrm{kg\,m/s}$. Skupna gibalna količina je $\sqrt{0{,}1^2 + 0{,}1^2} \approx 0{,}141\,\mathrm{kg\,m/s}$, hitrost $\frac{0{,}141}{0{,}1} = 1{,}41\,\mathrm{m/s}$ pod $45^\circ$.

? Drsnik z maso $0{,}20\,\mathrm{kg}$ s hitrostjo $0{,}90\,\mathrm{m/s}$ prožno zadene mirujoč drsnik. Po trku se prvi odbije nazaj s hitrostjo $0{,}30\,\mathrm{m/s}$. Kolikšna je masa drugega drsnika (v kg)?
= 0,40 kg | 0,01
~ 0,2 | Hitrost $0{,}30\,\mathrm{m/s}$ nazaj si vstavil s pozitivnim predznakom. Prvi drsnik ima po trku $-0{,}30\,\mathrm{m/s}$.
~ 0,27 | Privzel si, da drugi odpelje z $0{,}90\,\mathrm{m/s}$. Hitrost razmikanja je $0{,}90\,\mathrm{m/s}$, zato je $v_2' = -0{,}30 + 0{,}90 = 0{,}60\,\mathrm{m/s}$.
> $v_2' = v_1' + (v_1 - v_2) = 0{,}60\,\mathrm{m/s}$. Ohranitev: $0{,}20 \cdot 0{,}90 = 0{,}20 \cdot (-0{,}30) + m_2 \cdot 0{,}60$, torej $m_2 = \frac{0{,}24}{0{,}60} = 0{,}40\,\mathrm{kg}$.

<<RACUN
vrednost: 10*cos(pi/6) | 8.66
vrednost: 10*sin(pi/6) | 5
vrednost: 0.0027*8.66 | 0.0234
vrednost: 0.0027*5 | 0.0135
vrednost: 2*0.0135 | 0.027
vrednost: 0.027/0.001 | 27
vrednost: 2*0.0027*10 | 0.054
vrednost: 0.2*0.6**2/2 | 0.036
vrednost: 0.2*0.3**2/2+0.6*0.3**2/2 | 0.036
vrednost: 0.6*0.6**2/2 | 0.108
vrednost: 0.6*0.3**2/2+0.2*0.9**2/2 | 0.108
vrednost: 2*4**2/2+2*1**2/2 | 17
vrednost: 4*1.5**2/2 | 4.5
vrednost: (2.3-8.5)/10.8 | -0.574
vrednost: (1-5)/(1+5)*3 | -2
vrednost: 2*1/(1+5)*3 | 1
vrednost: 1*3**2/2 | 4.5
vrednost: 1*2**2/2+5*1**2/2 | 4.5
vrednost: 0.30*0.50+0.20*(-0.30) | 0.09
resi: 0.30*v+0.20*(v+0.80)=0.09 | v | -0.14
vrednost: -0.14+0.80 | 0.66
vrednost: 0.30*0.25/2+0.20*0.09/2 | 0.0465
vrednost: 0.30*0.0196/2+0.20*0.4356/2 | 0.0465
vrednost: 0.30*cos(pi/3) | 0.15
vrednost: 0.30*0.25/2 | 0.0375
vrednost: 0.30*0.0196/2 | 0.00294
vrednost: 0.20*0.4356/2 | 0.04356
vrednost: 0.30*sin(pi/3) | 0.2598
vrednost: sqrt(0.45**2+0.2598**2) | 0.5196
vrednost: atan(0.2598/0.45)*180/pi | 30
vrednost: 0.30**2+0.5196**2 | 0.36
vrednost: 3000*7.0 | 21000
vrednost: 21000*cos(40*pi/180) | 16086.9
vrednost: 21000*sin(40*pi/180) | 13498.5
vrednost: 16087/1200 | 13.41
vrednost: 16087/1200*3.6 | 48.3
vrednost: 13499/1800 | 7.50
vrednost: 13499/1800*3.6 | 27.0
resi: 0.2*v+0.6*(v+0.6)=0.12 | v | -0.3
vrednost: sqrt(0.1**2+0.1**2)/0.1 | 1.414
resi: 0.20*0.90=0.20*(-0.30)+m*0.60 | m | 0.4
>>

:::simboli
\vec F, F | povprečna sila stene (rezultanta sil) | F = \frac{\Delta p}{\Delta t} | N |
\Delta t | čas trajanja trka | | s |
\vec p, p | gibalna količina | p = m\,v | kg\,m/s | na prilogi $\vec G$
p' | gibalna količina po trku | p' = m\,v' | kg\,m/s |
\Delta p | sprememba gibalne količine | \Delta p = p' - p | N\,s | enaka sunku sile
m | masa | | kg |
\vec v, v | hitrost pred trkom | | m/s |
v' | hitrost po trku | | m/s |
v_\parallel | komponenta hitrosti vzporedno s steno | v_\parallel = v\cos\alpha | m/s | se pri odboju ne spremeni
v_\perp | komponenta hitrosti pravokotno na steno | v_\perp = v\sin\alpha | m/s | se pri odboju obrne
\alpha | kot med hitrostjo in steno (pri trku v ravnini: kot smeri) | | ° |
\beta | kot smeri drugega kovanca glede na os $x$ | | ° |
m_1, m_2 | masi teles | | kg |
v_1, v_2 | hitrosti teles pred trkom | | m/s | s predznakom
v_1', v_2' | hitrosti teles po trku | | m/s | s predznakom
W_k | kinetična energija | W_k = \frac{m v^2}{2} | J |
p_{1x}, p_{2x} | komponenti gibalnih količin v smeri $x$ pred trkom | p_x = p\cos\alpha | kg\,m/s |
p_{1y}, p_{2y} | komponenti gibalnih količin v smeri $y$ pred trkom | p_y = p\sin\alpha | kg\,m/s |
p_{1x}', p_{2x}' | komponenti v smeri $x$ po trku | | kg\,m/s |
p_{1y}', p_{2y}' | komponenti v smeri $y$ po trku | | kg\,m/s |
p_x, p_y | komponenti gibalne količine | | kg\,m/s |
m_A, m_B | masi avta in kombija | | kg |
v_A, v_B | hitrosti avta in kombija pred trkom | | m/s |
:::
