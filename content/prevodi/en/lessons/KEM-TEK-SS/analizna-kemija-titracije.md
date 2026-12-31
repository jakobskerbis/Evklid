---
izvirnik: 4e6ac966565b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Ema is tracing the route to Everest base camp on a map. The highest point of the trek will be above $5000\,\mathrm{m}$, so her doctor advised her to take iron for a few weeks before leaving. She bought the tablets while changing planes at an airport, but the instructions are in a script she cannot read. How much iron is there really in one tablet?

In the school laboratory she has a burette, a solution of potassium permanganate and a few hours. A balance does not help her, because the tablet also contains starch and fillers. What does help is a **titration**: a procedure in which you use the volume consumed of a solution of known concentration to calculate how much substance there is in a sample. In competitions this is one of the most common calculation problems in analytical chemistry.

## Razlaga

**Tempting idea 1: “A weak acid uses up less base.”** Ethanoic acid (acetic acid) in a $0.10\,\mathrm{mol/L}$ solution is only about $1\,\%$ dissociated. It therefore seems that less $\mathrm{NaOH}$ will be enough to neutralise it than for $\mathrm{HCl}$ of the same concentration.

:::premisli
One conical flask contains $20.0\,\mathrm{mL}$ of $\mathrm{HCl}$, another $20.0\,\mathrm{mL}$ of $\mathrm{CH_3COOH}$, both $0.10\,\mathrm{mol/L}$. How many mL of $\mathrm{NaOH}$ with concentration $0.10\,\mathrm{mol/L}$ do you use for each? Predict.
---
For both $20.0\,\mathrm{mL}$. When $\mathrm{OH^-}$ removes $\mathrm{H_3O^+}$, the dissociation equilibrium shifts to the right and new acid molecules give up a proton. In the end they all react.
:::

**The correction: a titration counts molecules, not ions.** When the titrant uses up the free $\mathrm{H_3O^+}$, the equilibrium immediately supplies more, so the reaction goes to completion. What matters is therefore not how far the acid is dissociated, but how much of it there is in total. The solution of known concentration in the burette is the **titrant** (T), the substance in the sample is the **analyte** (A). You get the amount of titrant from the volume used:

$$n_\mathrm{T} = c_\mathrm{T} \cdot V_\mathrm{T}$$

The **equivalence point** is the moment when exactly the stoichiometric amount of titrant has been added. If, according to the balanced equation, $a$ particles of A react with $t$ particles of T, then:

$$n_\mathrm{A} = \frac{a}{t} \cdot n_\mathrm{T}$$

$$c_\mathrm{A} = \frac{n_\mathrm{A}}{V_\mathrm{A}}$$

**Tempting idea 2: “At the equivalence point the solution is neutral.”** Equivalence means *stoichiometric*, not *pH 7*. In the titration of ethanoic acid, what is left at equivalence is a solution of $\mathrm{CH_3COONa}$. The ethanoate (acetate) ion is a weak base, so the pH is above 7.

| titration | pH at equivalence | indicator |
|---|---|---|
| strong acid, strong base | $7$ | phenolphthalein or methyl orange |
| weak acid, strong base | above 7 (about $8.7$) | phenolphthalein |
| weak base, strong acid | below 7 (about $5.3$) | methyl orange |
| $\mathrm{Fe^{2+}}$ with $\mathrm{KMnO_4}$ | (redox) | $\mathrm{KMnO_4}$ itself |

A **titration curve** shows the pH as a function of the volume of titrant added; near equivalence the pH jumps almost vertically. An **indicator** changes colour over a narrow pH range. You choose one whose range lies on the vertical part of the curve, otherwise the colour changes too early or too late. The moment when the indicator changes colour is the **end point**; a good indicator puts it almost exactly at the equivalence point.

In the simulation below, “Titration curve”, first choose “HCl (strong acid) with NaOH”, then “CH₃COOH (weak acid) with NaOH”. Notice that the jump occurs at the same volume for both, but for ethanoic acid it is shorter and higher up. Then try methyl orange with ethanoic acid: the colour changes while the acid is not yet neutralised.

**Tempting idea 3: “The ratio is always $1 : 1$.”** For $\mathrm{H_2SO_4}$ with $\mathrm{NaOH}$ the ratio is $1 : 2$. In redox titrations we count electrons. In acidic solution $\mathrm{MnO_4^-}$ accepts five electrons and $\mathrm{Fe^{2+}}$ gives up one:

$$\mathrm{MnO_4^-} + 5\,\mathrm{Fe^{2+}} + 8\,\mathrm{H^+} \rightarrow \mathrm{Mn^{2+}} + 5\,\mathrm{Fe^{3+}} + 4\,\mathrm{H_2O}$$

The purple permanganate is decolourised as it is added, forming almost colourless $\mathrm{Mn^{2+}}$. When the $\mathrm{Fe^{2+}}$ runs out, the first excess drop colours the solution pink. The titrant is its own indicator.

:::premisli
Why do we acidify the iron solution with sulfuric acid, and not with hydrochloric acid, before titrating with permanganate?
---
$\mathrm{MnO_4^-}$ is a strong enough oxidising agent to oxidise $\mathrm{Cl^-}$ to $\mathrm{Cl_2}$ as well. Some of the permanganate would be used up on the chloride, the volume used would be too large and the calculated amount of iron too high. Sulfate is not oxidised.
:::

**Aliquot.** Often you dissolve the sample in a volumetric flask, e.g. $100.0\,\mathrm{mL}$, and take only part of it with a pipette, e.g. $25.00\,\mathrm{mL}$ (an **aliquot**). The titration result applies to the aliquot; for the whole sample you multiply it by a factor ($V_\mathrm{b}$ is the volume of the flask, $V_\mathrm{p}$ the volume of the aliquot):

$$f = \frac{V_\mathrm{b}}{V_\mathrm{p}}$$

## Rešeni primeri

### Example 1 (easier): vinegar from the market

At a Greek market Ema bought vinegar with a smudged label. She diluted it tenfold. With phenolphthalein as the indicator, $20.00\,\mathrm{mL}$ of the diluted vinegar used up $16.40\,\mathrm{mL}$ of $\mathrm{NaOH}$ with concentration $0.1000\,\mathrm{mol/L}$. What is the concentration of ethanoic acid in the vinegar?

**Podatki:** $V_\mathrm{A} = 20.00\,\mathrm{mL}$, $c_\mathrm{T} = 0.1000\,\mathrm{mol/L}$, $V_\mathrm{T} = 16.40\,\mathrm{mL}$, $10$-fold dilution, $M(\mathrm{CH_3COOH}) = 60.05\,\mathrm{g/mol}$
**Iščemo:** $c$ of ethanoic acid in the undiluted vinegar

:::formula
$\mathrm{CH_3COOH} + \mathrm{NaOH} \rightarrow \mathrm{CH_3COONa} + \mathrm{H_2O}$, ratio $1 : 1$, so $c_\mathrm{A} = \dfrac{c_\mathrm{T} \cdot V_\mathrm{T}}{V_\mathrm{A}}$
:::

**Rešitev:**

1. The ratio is $1 : 1$ and the volumes are in the same units, so the mL cancel.
2. $c_\mathrm{A} = \dfrac{0.1000 \cdot 16.40}{20.00} = 0.08200\,\mathrm{mol/L}$ in the diluted vinegar.
3. Before dilution it was ten times greater: $0.8200\,\mathrm{mol/L}$.
4. Mass concentration: $0.8200 \cdot 60.05 \approx 49.24\,\mathrm{g/L}$, that is, about $4.9\,\mathrm{g}$ of acid in $100\,\mathrm{mL}$.

Answer: the vinegar contains $0.8200\,\mathrm{mol/L}$ of ethanoic acid, which is ordinary table vinegar.

### Example 2: what is the pH at the equivalence point

In the titration from Example 1, the conical flask contains $36.40\,\mathrm{mL}$ of solution at equivalence ($20.00\,\mathrm{mL}$ of sample and $16.40\,\mathrm{mL}$ of base). What is the pH there and why is phenolphthalein (range $8.2$ to $10$) the right choice? $K_\mathrm{a}(\mathrm{CH_3COOH}) = 1.8 \cdot 10^{-5}$.

**Podatki:** $c_\mathrm{T} = 0.1000\,\mathrm{mol/L}$, $V_\mathrm{T} = 16.40\,\mathrm{mL}$, $V = 36.40\,\mathrm{mL}$, $K_\mathrm{a} = 1.8 \cdot 10^{-5}$, $K_\mathrm{w} = 1.0 \cdot 10^{-14}$
**Iščemo:** the pH at the equivalence point

:::formula
$K_\mathrm{b} = \dfrac{K_\mathrm{w}}{K_\mathrm{a}}$; $[\mathrm{OH^-}] \approx \sqrt{K_\mathrm{b} \cdot c}$; $\mathrm{pH} = 14 - \mathrm{pOH}$
:::

**Rešitev:**

1. All the acid has become ethanoate: $n = 0.1000 \cdot 0.01640 = 1.640 \cdot 10^{-3}\,\mathrm{mol}$.
2. $c = \dfrac{1.640 \cdot 10^{-3}\,\mathrm{mol}}{0.03640\,\mathrm{L}} \approx 0.04505\,\mathrm{mol/L}$; the volume increased during the titration.
3. $K_\mathrm{b} = \dfrac{1.0 \cdot 10^{-14}}{1.8 \cdot 10^{-5}} \approx 5.56 \cdot 10^{-10}$.
4. $[\mathrm{OH^-}] = \sqrt{5.56 \cdot 10^{-10} \cdot 0.04505} \approx 5.00 \cdot 10^{-6}\,\mathrm{mol/L}$, $\mathrm{pOH} \approx 5.30$, $\mathrm{pH} \approx 8.70$.

Answer: the pH is $8.70$, which lies in the range of phenolphthalein. Methyl orange would already turn yellow at pH $4.4$, when only about a third of the acid has been neutralised.

### Example 3 (harder): iron for high altitude

Ema dissolves one tablet in dilute $\mathrm{H_2SO_4}$ and makes the solution up to $100.0\,\mathrm{mL}$ in a volumetric flask. For $25.00\,\mathrm{mL}$ of this solution she uses $8.95\,\mathrm{mL}$ of $\mathrm{KMnO_4}$ with concentration $0.01000\,\mathrm{mol/L}$. How many mg of iron ($\mathrm{Fe^{2+}}$) are there in the tablet?

**Podatki:** $V_\mathrm{b} = 100.0\,\mathrm{mL}$, $V_\mathrm{p} = 25.00\,\mathrm{mL}$, $c_\mathrm{T} = 0.01000\,\mathrm{mol/L}$, $V_\mathrm{T} = 8.95\,\mathrm{mL}$, $M(\mathrm{Fe}) = 55.85\,\mathrm{g/mol}$
**Iščemo:** the mass of iron in the tablet

:::formula
$n_\mathrm{T} = c_\mathrm{T} \cdot V_\mathrm{T}$; $n_\mathrm{A} = 5 \cdot n_\mathrm{T}$; whole tablet $f \cdot n_\mathrm{A}$; $m = n \cdot M$
:::

**Rešitev:**

1. $n_\mathrm{T} = 0.01000\,\mathrm{mol/L} \cdot 0.00895\,\mathrm{L} = 8.95 \cdot 10^{-5}\,\mathrm{mol}$ of permanganate.
2. Each $\mathrm{MnO_4^-}$ oxidises five $\mathrm{Fe^{2+}}$: $n_\mathrm{A} = 5 \cdot 8.95 \cdot 10^{-5} = 4.475 \cdot 10^{-4}\,\mathrm{mol}$ in the aliquot.
3. The aliquot factor is $f = \dfrac{100.0}{25.00} = 4$. Finish it yourself: the amount of iron in the whole tablet and its mass in mg.

:::premisli
How many mg of iron are there in the tablet?
---
$n = 4 \cdot 4.475 \cdot 10^{-4} = 1.790 \cdot 10^{-3}\,\mathrm{mol}$, $m = 1.790 \cdot 10^{-3}\,\mathrm{mol} \cdot 55.85\,\mathrm{g/mol} \approx 0.100\,\mathrm{g} = 100\,\mathrm{mg}$ (three significant figures, as in the volume used, $8.95\,\mathrm{mL}$).
:::

## Pogoste napake

- **“A weak acid uses up less titrant.”** Dissociation does not affect the volume used: the equilibrium keeps supplying new protons. You calculate with the total concentration of the acid, not with $[\mathrm{H_3O^+}]$.
- **“At equivalence the pH is 7.”** Only for a strong acid and a strong base. Anyone who uses methyl orange for ethanoic acid stops too early and gets too low a concentration.
- **A ratio of $1 : 1$ without the equation.** For $\mathrm{H_2SO_4}$ you get a concentration twice as large as it should be, for $\mathrm{Fe^{2+}}$ with permanganate an amount of iron that is five times too small. Balance the equation first, then read off the ratio.
- **Forgetting the aliquot or the dilution.** You titrated only a quarter of the solution, but the answer is for the whole sample. At the end, ask yourself: “For which volume does my $n$ apply?”
- **Mixing mL and L.** In $c_\mathrm{A} = \dfrac{c_\mathrm{T} V_\mathrm{T}}{V_\mathrm{A}}$ the volume units cancel only if both are in mL or both in L. In $n = c \cdot V$, however, $V$ must be in litres.

## Povzetek

- A titration measures the volume of titrant; from it you get $n_\mathrm{T} = c_\mathrm{T} \cdot V_\mathrm{T}$ and, using the reaction equation, $n_\mathrm{A} = \dfrac{a}{t} n_\mathrm{T}$.
- A weak acid and a strong acid with the same amount of substance use up the same amount of base.
- The equivalence point is stoichiometric; the pH there is 7 only for a strong acid with a strong base. You choose the indicator from the vertical part of the curve.
- Permanganate titration: $\mathrm{MnO_4^-} : \mathrm{Fe^{2+}} = 1 : 5$, we acidify with $\mathrm{H_2SO_4}$, the titrant is its own indicator.
- With an aliquot, you multiply the result by $f = \dfrac{V_\mathrm{b}}{V_\mathrm{p}}$.

## Drugače: Kot zgodba

Ema drew the titration curve of ethanoic acid like the elevation profile of the route on her map. At the start the path climbs quickly from pH $2.9$, then comes a long, almost level plateau: this is the buffer, where the added base only changes the ratio between the acid and the ethanoate. Halfway along the plateau the height is practically $\mathrm{p}K_\mathrm{a}$.

Then comes a cliff. Within a few tenths of a millilitre the pH jumps by several units. In the middle of the cliff is the equivalence point. The indicator is like a signpost: it has to stand on the cliff. If you put it on the plateau (methyl orange with ethanoic acid), it shows you the finish before you have even reached the cliff.

With permanganate Ema needs no signpost. Each drop loses its colour as long as there is still $\mathrm{Fe^{2+}}$ in the flask. When it runs out, the pink colour stays, and the journey is over.

## Drugače: Korak za korakom s številkami

Example: $10.00\,\mathrm{mL}$ of $\mathrm{H_2SO_4}$ uses up $15.00\,\mathrm{mL}$ of $\mathrm{NaOH}$ with concentration $0.1200\,\mathrm{mol/L}$.

1. Balance the equation: $\mathrm{H_2SO_4} + 2\,\mathrm{NaOH} \rightarrow \mathrm{Na_2SO_4} + 2\,\mathrm{H_2O}$. The ratio is $a : t = 1 : 2$.
2. Amount of titrant: $n_\mathrm{T} = 0.1200 \cdot 0.01500 = 1.800 \cdot 10^{-3}\,\mathrm{mol}$.
3. Amount of analyte: $n_\mathrm{A} = \dfrac{1}{2} \cdot 1.800 \cdot 10^{-3} = 9.000 \cdot 10^{-4}\,\mathrm{mol}$.
4. Concentration: $c_\mathrm{A} = \dfrac{9.000 \cdot 10^{-4}\,\mathrm{mol}}{0.01000\,\mathrm{L}} = 0.09000\,\mathrm{mol/L}$.
5. Check: without the factor $\dfrac{1}{2}$ you would get $0.1800\,\mathrm{mol/L}$, which is twice as much as it should be.

## Preveri se

? Which of the following is not an acid–base indicator?
- phenolphthalein
~ Phenolphthalein is an acid–base indicator (range pH $8.2$ to $10$); its pink colour may remind you of permanganate.
- methyl orange
~ Methyl orange changes colour between pH $3.1$ and $4.4$, so it is an acid–base indicator.
+ potassium permanganate
- bromothymol blue
~ Bromothymol blue changes colour around pH 7; it is used for a strong acid with a strong base.
> $\mathrm{KMnO_4}$ is a redox titrant that is its own indicator. The other three change colour depending on the pH.

? The curve shows the titration of $20.00\,\mathrm{mL}$ of a weak acid with $\mathrm{NaOH}$ of concentration $0.100\,\mathrm{mol/L}$. Read the volume at the equivalence point from the graph and calculate the concentration of the acid (in mol/L).
:::risba graf
opis: Titration curve of a weak acid. The horizontal axis is the volume of NaOH added from 0 to 26 mL, the vertical axis is pH from 0 to 14. The curve starts at pH 3.0, at 6 mL the pH is 4.74, then it rises gently to pH 6.5 at 11.8 mL. At 12 mL the pH is 8.7 and the curve jumps vertically to 10.8 at 12.2 mL, then it levels off and reaches pH 12.5 at 25 mL.
x: 0 .. 26 | 2 | V(NaOH) / mL
y: 0 .. 14 | 2 | pH
črta: 0; 2,99 -> 1; 3,7 -> 2; 4,05 -> 4; 4,44 -> 6; 4,74 -> 8; 5,05 -> 10; 5,44 -> 11; 5,79 -> 11,8; 6,52 -> 12; 8,66 -> 12,2; 10,79 -> 13; 11,48 -> 15; 11,93 -> 20; 12,3 -> 25; 12,46 | modra debelo
točka: 6; 4,74 | A | nad levo
točka: 12; 8,66 | B | desno
:::
= 0.0600 | 0.0010
~ 0.0300 | You read off point A at $6\,\mathrm{mL}$; that is half-neutralisation ($\mathrm{pH} = \mathrm{p}K_\mathrm{a}$), not equivalence.
~ 0.167 | You swapped the volumes: $c_\mathrm{A} = \dfrac{c_\mathrm{T} V_\mathrm{T}}{V_\mathrm{A}}$, the sample is in the denominator.
> Equivalence is in the middle of the jump (point B) at $12.0\,\mathrm{mL}$: $c = \dfrac{0.100 \cdot 12.0}{20.00} = 0.0600\,\mathrm{mol/L}$.

? Before filling the burette you rinsed it only with distilled water, not with titrant. How does this affect the calculated concentration of the analyte?
- Not at all, water does not react.
~ Water indeed does not react, but it dilutes the titrant. What counts is the amount of titrant in the volume used.
+ The calculated concentration will be too high.
- The calculated concentration will be too low.
~ The diluted titrant contains less substance in every mL, so you use more of it, not less.
> Drops of water dilute the titrant. You use a larger volume of it for the same amount of substance, but in the calculation you use the old concentration, so $n_\mathrm{T}$, and with it $c_\mathrm{A}$, is too high.

? Luka is calculating iron: $25.00\,\mathrm{mL}$ of $\mathrm{Fe^{2+}}$ solution uses up $10.00\,\mathrm{mL}$ of $\mathrm{KMnO_4}$ with $c = 0.0200\,\mathrm{mol/L}$. In which step did Luka make a mistake?
(1) $n(\mathrm{MnO_4^-}) = 0.0200 \cdot 0.01000 = 2.00 \cdot 10^{-4}\,\mathrm{mol}$. (2) $n(\mathrm{Fe^{2+}}) = n(\mathrm{MnO_4^-}) = 2.00 \cdot 10^{-4}\,\mathrm{mol}$. (3) $c = \dfrac{n}{0.02500\,\mathrm{L}}$.
- step (1)
~ The amount of titrant is correct: $c \cdot V$ with the volume in litres.
+ step (2)
- step (3)
~ Dividing by the volume of the sample in litres is correct; what is wrong is the amount being divided.
> One $\mathrm{MnO_4^-}$ accepts $5$ electrons, one $\mathrm{Fe^{2+}}$ gives up $1$, so $n(\mathrm{Fe^{2+}}) = 5 \cdot 2.00 \cdot 10^{-4} = 1.00 \cdot 10^{-3}\,\mathrm{mol}$.

? Put the steps of a titration in the correct order.
1. Rinse the burette with a little titrant.
2. Fill the burette with titrant.
3. Read the initial volume on the burette.
4. While mixing, add titrant to the sample with the indicator until the colour change is permanent.
5. Read the final volume and calculate the volume used.
> Rinsing with titrant must come before filling, otherwise leftover water dilutes the titrant. You read the initial volume only once the burette is full. You titrate until the colour change is permanent; the volume used is the difference between the final and the initial reading.

<<RACUN
vrednost: 0.1000*16.40/20.00 | 0.08200
vrednost: 0.08200*10 | 0.8200
vrednost: 0.8200*60.05 | 49.24
molska: CH3COOH | 60.05
kemija: CH3COOH + NaOH -> CH3COONa + H2O
vrednost: 0.1000*0.01640 | 1.640e-3
vrednost: 1.640e-3/0.03640 | 0.04505
vrednost: 1.0e-14/1.8e-5 | 5.56e-10
vrednost: sqrt(5.56e-10*0.04505) | 5.00e-6
vrednost: 14+log(sqrt(5.56e-10*0.04505), 10) | 8.70
kemija: MnO4- + 5 Fe2+ + 8 H+ -> Mn2+ + 5 Fe3+ + 4 H2O
vrednost: 0.01000*0.00895 | 8.95e-5
vrednost: 5*8.95e-5 | 4.475e-4
vrednost: 4*4.475e-4 | 1.790e-3
vrednost: 1.790e-3*55.85 | 0.100
kemija: H2SO4 + 2 NaOH -> Na2SO4 + 2 H2O
vrednost: 0.1200*0.01500 | 1.800e-3
vrednost: 1.800e-3/2/0.01000 | 0.09000
vrednost: 0.100*12.0/20.00 | 0.0600
vrednost: 5*0.0200*0.01000 | 1.00e-3
kemija: 2 MnO4- + 10 Cl- + 16 H+ -> 2 Mn2+ + 5 Cl2 + 8 H2O
>>

:::simboli
n_\mathrm{T} | amount of titrant | n_\mathrm{T} = c_\mathrm{T} \cdot V_\mathrm{T} | mol
c_\mathrm{T} | concentration of titrant | | mol/L
V_\mathrm{T} | volume of titrant used | | L
n_\mathrm{A} | amount of analyte | n_\mathrm{A} = \dfrac{a}{t} \cdot n_\mathrm{T} | mol
a | coefficient of the analyte in the reaction equation | | –
t | coefficient of the titrant in the reaction equation | | –
c_\mathrm{A} | concentration of analyte | c_\mathrm{A} = \dfrac{n_\mathrm{A}}{V_\mathrm{A}} | mol/L
V_\mathrm{A} | volume of the sample (analyte) | | L
f | aliquot factor | f = \dfrac{V_\mathrm{b}}{V_\mathrm{p}} | –
V_\mathrm{b} | volume of the volumetric flask | | mL
V_\mathrm{p} | volume of the pipette (aliquot) | | mL
K_\mathrm{a} | acid dissociation constant | | – | ethanoic acid $1.8 \cdot 10^{-5}$
K_\mathrm{b} | base dissociation constant (ethanoate) | K_\mathrm{b} = \dfrac{K_\mathrm{w}}{K_\mathrm{a}} | –
K_\mathrm{w} | ionic product of water | | – | $1.0 \cdot 10^{-14}$ at $25\,\mathrm{°C}$
\mathrm{OH^-} | hydroxide ion | | – | $[\mathrm{OH^-}] \approx \sqrt{K_\mathrm{b} \cdot c}$ in mol/L
c | concentration of ethanoate at the equivalence point | | mol/L
\mathrm{pH} | pH | \mathrm{pH} = 14 - \mathrm{pOH} | –
\mathrm{pOH} | pOH | \mathrm{pOH} = -\log [\mathrm{OH^-}] | –
n | amount of substance | n = c \cdot V | mol | in Example 3, the iron in the whole tablet: $n = f \cdot n_\mathrm{A}$
m | mass | m = n \cdot M | g
M | molar mass | | g/mol
:::
