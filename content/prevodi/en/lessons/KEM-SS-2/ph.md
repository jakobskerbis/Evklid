---
izvirnik: 3fe09f90245b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to start with. On a space station every litre of water is precious. An astronaut has $1\,\text{L}$ of hydrochloric acid solution with a pH of $2$. For an experiment she needs a solution with a pH of $4$. How much water must she add?

Guess before you read on. Many people would say “one more litre”: since $4$ is twice as much as $2$, it seems that the volume has to be doubled. The answer is surprising: she must add $99\,\text{L}$ of water. The reason lies in how pH is defined in the first place.

Space probes encounter acidity too. The droplets in the clouds of Venus are made of concentrated sulfuric acid, so a probe flying through them has to withstand a very acidic environment. For the ocean under the ice of Saturn's moon Enceladus, on the other hand, some estimates show that it is basic, with a pH of about $10.6$. Chemists describe how acidic or basic a solution is with a single number, the pH, which for most aqueous solutions lies between $0$ and $14$. Here you will learn how to calculate this number for solutions of strong acids and bases.

## Razlaga

We will build the scale piece by piece. Each piece is followed by a quick test with the answer.

**Piece 1: oxonium ions from a strong acid.** In the lesson on acids and bases you learned that an acid donates a proton to water. **Oxonium ions** $\mathrm{H_3O^+}$ form (we often write them in short as $\mathrm{H^+}$). A **strong acid**, for example $\mathrm{HCl}$ or $\mathrm{HNO_3}$, donates its proton completely:

$$\mathrm{HCl + H_2O \rightarrow H_3O^+ + Cl^-}$$

Each $\mathrm{HCl}$ molecule gives one oxonium ion. So for a monoprotic strong acid $[\mathrm{H_3O^+}] = c(\text{acid})$, provided the solution is not so dilute that the ions from the water matter too. Square brackets mean the amount concentration in $\text{mol/L}$. For sulfuric acid $\mathrm{H_2SO_4}$ this does not hold: it donates only the first proton completely, so $[\mathrm{H_3O^+}]$ is not $2c$.

*Preizkus:* what is $[\mathrm{H_3O^+}]$ in a $\mathrm{HNO_3}$ solution with $c = 0.01\,\text{mol/L}$? *Odgovor: $0.01\,\text{mol/L} = 10^{-2}\,\text{mol/L}$.*

**Piece 2: from a power to pH.** The concentrations of oxonium ions range from about $1$ to $10^{-14}\,\text{mol/L}$. It is awkward to calculate with so many zeros. So we use the **base-10 logarithm**: $\log 10^{x} = x$. The logarithm tells you to what power you have to raise $10$ to get a given number:

| number | as a power | $\log$ |
|---|---|---|
| $100$ | $10^{2}$ | $2$ |
| $0.001$ | $10^{-3}$ | $-3$ |
| $0.0020$ | $10^{-2.70}$ | $-2.70$ |

The last row comes from a calculator: the “log” key, then $0.0020$. The result makes sense: $0.0020$ lies between $0.001$ and $0.01$, so its logarithm is between $-3$ and $-2$. **pH** is defined as

$$\mathrm{pH} = -\log\,[\mathrm{H_3O^+}]$$

The minus is there so that the values are positive: $-\log 10^{-3} = -(-3) = 3$. You put only the numerical value of the concentration in $\text{mol/L}$ into the logarithm, so pH has no unit.

*Preizkus:* $[\mathrm{H_3O^+}] = 10^{-5}\,\text{mol/L}$. What is the pH? *Odgovor: $5$.*

**Piece 3: the scale and the factor of ten.** Look at what happens along the scale (the concentrations are in $\text{mol/L}$):

| pH | $[\mathrm{H_3O^+}]$ | solution |
|---|---|---|
| $1$ | $10^{-1} = 0.1$ | strongly acidic |
| $2$ | $10^{-2} = 0.01$ | acidic |
| $4$ | $10^{-4} = 0.0001$ | acidic |
| $7$ | $10^{-7}$ | neutral |
| $12$ | $10^{-12}$ | basic |

At $\mathrm{pH} < 7$ the solution is acidic, at $\mathrm{pH} = 7$ neutral, at $\mathrm{pH} > 7$ basic (all at $25\,^\circ\mathrm{C}$). When the pH increases by $1$, there are **ten times fewer** oxonium ions. From pH $2$ to pH $4$ the concentration decreases $10 \cdot 10 = 100$ times. This is exactly why the astronaut in the puzzle has to dilute $1\,\text{L}$ to $100\,\text{L}$, that is, add $99\,\text{L}$ of water.

On the scale this looks like a short hop of two units, although a factor of $100$ is hidden behind it:

:::risba premica
opis: The pH scale from 0 to 14. From 0 to 7 the solution is acidic, at 7 neutral, from 7 to 14 basic. The arc from pH 2 to pH 4 shows the dilution from the puzzle: there are 100 times fewer oxonium ions. The point at 10.6 is an estimate for the ocean of Enceladus.
od: 0
do: 14
interval: 0 .. 7 | | oranžna
interval: 7 .. 14 | | modra
interval: 0 .. 2 | acidic | oranžna
točka: 7 | neutral | siva
točka: 10,6 | Enceladus | modra
podnapis: acidic: 0 to 7, neutral: 7, basic: 7 to 14
skok: 2 -> 4 | 100-krat manj H_3O^+
:::

In the simulation “pH scale” below, set the slider to pH $3$ and write down $[\mathrm{H_3O^+}]$. Before you move it to pH $4$, predict the new concentration. Then check: at pH $3$ it is $10^{-3}\,\text{mol/L}$, and at pH $4$ it is $10^{-4}\,\text{mol/L}$. The exponent decreases by exactly one, and the concentration drops to a tenth. Now make a prediction for pH $3.3$, a little under a third of the way to pH $4$: has the concentration dropped by a third? No: it has already dropped to a half, to about $5 \cdot 10^{-4}\,\text{mol/L}$.

:::premisli
The astronaut dilutes $1\,\text{L}$ of solution with pH $2$ to only $2\,\text{L}$. Predict: will the pH be $4$, $3$ or something between $2$ and $3$?
---
Between $2$ and $3$. The concentration only halves: $[\mathrm{H_3O^+}] = 0.0050\,\text{mol/L}$, $\mathrm{pH} = -\log 0.0050 \approx 2.30$. For one whole step in pH she would have to dilute the solution ten times.
:::

**Piece 4: water and pOH.** To a small extent, water reacts with itself (the **self-ionisation of water**): $\mathrm{2H_2O \rightleftharpoons H_3O^+ + OH^-}$. This is an equilibrium of the kind you know from the chapter on chemical equilibrium. There is so much water that its concentration practically does not change, so we do not write it in the constant. At $25\,^\circ\mathrm{C}$ the **ionic product of water** is

$$K_w = [\mathrm{H_3O^+}] \cdot [\mathrm{OH^-}] = 10^{-14}$$

This holds in every aqueous solution. If there is more of one ion, there is correspondingly less of the other. By analogy with pH we define **pOH** $= -\log[\mathrm{OH^-}]$. When powers are multiplied, the exponents add up, for example $10^{-3} \cdot 10^{-11} = 10^{-14}$. The exponents are precisely $-\mathrm{pH}$ and $-\mathrm{pOH}$, so the ionic product gives us

$$\mathrm{pH} + \mathrm{pOH} = 14$$

The picture shows this link for a solution with pH $3$. The vertical axis shows the exponent of the concentration: $-3$ means $10^{-3}\,\text{mol/L}$. The solid line is for $\mathrm{H_3O^+}$, the dashed one for $\mathrm{OH^-}$. At pH $3$ we have $[\mathrm{H_3O^+}] = 10^{-3}\,\text{mol/L}$ and $[\mathrm{OH^-}] = 10^{-11}\,\text{mol/L}$, and the exponents add up to $-14$.

:::risba graf
opis: Two straight lines above the pH scale from 0 to 14. The vertical axis shows the exponent of the concentration in mol/L. The solid line for oxonium ions falls from 0 to −14, the dashed one for hydroxide ions rises from −14 to 0; they cross at pH 7. In the app, a slider moves the pH from 1 to 13. The chosen value is pH = {p}: the exponent for oxonium ions is {-p}, for hydroxide ions {p-14}, and the pOH is {14-p}.
x: 0 .. 14 | 2 | pH
y: -14 .. 0 | 2 | exponent (log c)
višina: 270
drsnik: p | 1 .. 13 | 1 | 3 | pH of the solution
f: -x | oranžna debelo
f: x - 14 | modra črtkano
napis: 5; -3 | H_3O^+ | nad desno | oranžna
napis: 5; -11 | OH^- | pod desno | modra
črta: p; -p -> p; p - 14 | siva črtkano
točka: p; -p | | | oranžna
točka: p; p - 14 | | | modra
podnapis: pH = {p}, pOH = {14-p}; exponents: {-p} and {p-14}
:::

In the app, move the slider below the picture from pH $3$ towards $7$ and on to $12$. Before you get to pH $12$, predict both exponents. Watch the two dots: when one goes down by one unit, the other goes up by one, while the sum of the exponents stays $-14$. At pH $7$ the dots meet: there are equal amounts of both ions, and the solution is neutral.

*Preizkus:* a solution has a pOH of $3$. What is its pH? *Odgovor: $14 - 3 = 11$, the solution is basic.*

**Piece 5: strong bases.** **Strong bases**, for example $\mathrm{NaOH}$ and $\mathrm{KOH}$, dissociate completely in water: $\mathrm{NaOH \rightarrow Na^+ + OH^-}$. So $[\mathrm{OH^-}] = c(\text{base})$. Barium hydroxide $\mathrm{Ba(OH)_2}$ and calcium hydroxide $\mathrm{Ca(OH)_2}$ have two hydroxide groups, so they give twice as many ions: $[\mathrm{OH^-}] = 2 \cdot c$. For a base the calculation has two steps: first the pOH, then $\mathrm{pH} = 14 - \mathrm{pOH}$.

*Preizkus:* what is the pH of a $\mathrm{KOH}$ solution with $c = 10^{-2}\,\text{mol/L}$? *Odgovor: $\mathrm{pOH} = 2$, $\mathrm{pH} = 12$.*

:::premisli
We dilute an acid with pH $5$ a thousand times, and then a thousand times again. Do we get pH $11$? Why?
---
No. The water we dilute with brings as many $\mathrm{H_3O^+}$ ions as $\mathrm{OH^-}$, so $\mathrm{OH^-}$ never outnumber them. When there is almost no acid left, the ions from the water itself decide, so the pH only approaches $7$ (from below).
:::

**Piece 6: concentrations that are not powers of 10.** For $c = 0.0020\,\text{mol/L}$ you use a calculator: $\mathrm{pH} = -\log 0.0020 \approx 2.70$. An estimate as a check: $0.0020$ lies between $10^{-3}$ and $10^{-2}$, so the pH must be between $2$ and $3$. The way back is the **reverse calculation**: $[\mathrm{H_3O^+}] = 10^{-\mathrm{pH}}\,\text{mol/L}$. For pH $2.70$ you key in $10^{-2.70}$ and get about $0.0020\,\text{mol/L}$.

The curve $\mathrm{pH} = -\log c$ shows how the pH changes with the concentration of a strong monoprotic acid. Two solutions are marked: the one from the puzzle ($c = 0.01\,\text{mol/L}$, pH $2.00$) and one ten times more concentrated, with pH $1.00$.

:::risba graf
opis: The curve pH = −log c for a strong monoprotic acid, c from 0 to 0.1 mol/L. At low concentrations the curve is steep, at higher ones gentle: when c increases from 0.01 to 0.1 mol/L, the pH falls from 2 to 1. In the app, a slider changes the concentration. The chosen value is c = {c} mol/L, and the point on the curve has pH = {-log(c):.2}.
x: 0 .. 0,12 | 0,02 | c (mol/L)
y: 0 .. 4 | 1 | pH
drsnik: c | 0,005 .. 0,1 | 0,005 | 0,01 | concentration of the acid c in mol/L
f: -log(x) | modra | 0,0002 .. 0,1
črta: c; 0 -> c; -log(c) -> 0; -log(c) | oranžna črtkano
točka: 0,1; 1 | pH 1.00 | nad desno | modra
točka: c; -log(c) | | | oranžna
podnapis: c = {c} mol/L, pH = {-log(c):.2}
:::

In the app, use the slider below the picture to halve the concentration to $0.005\,\text{mol/L}$: the pH rises from $2.00$ to $2.30$. Then go to $0.1\,\text{mol/L}$ and halve it to $0.05\,\text{mol/L}$: the pH rises from $1.00$ to $1.30$. Halving means dividing by $2$, and the logarithm turns division into subtraction: $-\log\frac{c}{2} = -\log c + \log 2$. So halving always raises the pH by the same $\log 2 \approx 0.30$.

But taking away the same amount does not mean the same shift: a decrease of $0.005\,\text{mol/L}$ at $0.01\,\text{mol/L}$ raises the pH by $0.30$, but at $0.1\,\text{mol/L}$ by only about $0.02$. That is why the curve is steep on the left and gentle on the right.

## Rešeni primeri

### Example 1 (easier): gastric juice

Cells in the stomach wall secrete hydrochloric acid with a concentration of about $0.16\,\text{mol/L}$. It is diluted in the stomach, so the pH of gastric juice is usually between $1.5$ and $3.5$. A sample has $c(\mathrm{HCl}) = 0.030\,\text{mol/L}$. What is the pH of the sample, and does it lie in the usual range?

**Podatki:** $c(\mathrm{HCl}) = 0.030\,\text{mol/L}$, usual pH range $1.5$ to $3.5$, $\mathrm{HCl}$ is a strong monoprotic acid
**Iščemo:** $\mathrm{pH}$ and whether it lies in the usual range

:::formula
$[\mathrm{H_3O^+}] = c(\mathrm{HCl})$, $\quad \mathrm{pH} = -\log[\mathrm{H_3O^+}]$
:::

**Rešitev:**

1. $\mathrm{HCl}$ donates its proton completely, so $[\mathrm{H_3O^+}] = 0.030\,\text{mol/L}$.
2. Estimate before calculating: $0.030$ lies between $10^{-2}$ and $10^{-1}$, so the pH will be between $1$ and $2$.
3. $\mathrm{pH} = -\log 0.030 \approx 1.52$.
4. Check: the pH is between $1$ and $2$, as we expect, and just above the lower limit $1.5$.
5. Answer: the sample has a pH of $1.52$, which is still in the usual range for gastric juice. It is almost two pH units from the upper limit $3.5$; since each unit means a factor of $10$, the sample has almost $100$ times more oxonium ions than juice with a pH of $3.5$.

### Example 2: a base with two hydroxide groups

In the school laboratory, a $\mathrm{Ba(OH)_2}$ solution with a concentration of $0.0025\,\text{mol/L}$ is prepared. What is its pH at $25\,^\circ\mathrm{C}$?

**Podatki:** $c(\mathrm{Ba(OH)_2}) = 0.0025\,\text{mol/L}$, strong base, two $\mathrm{OH^-}$ ions per formula unit, $25\,^\circ\mathrm{C}$
**Iščemo:** $\mathrm{pH}$

:::formula
$[\mathrm{OH^-}] = 2 \cdot c$, $\quad \mathrm{pOH} = -\log[\mathrm{OH^-}]$, $\quad \mathrm{pH} = 14 - \mathrm{pOH}$
:::

**Rešitev:**

1. Dissociation: $\mathrm{Ba(OH)_2 \rightarrow Ba^{2+} + 2\,OH^-}$. One formula unit gives two hydroxide ions.
2. $[\mathrm{OH^-}] = 2 \cdot 0.0025\,\text{mol/L} = 0.0050\,\text{mol/L}$.
3. $\mathrm{pOH} = -\log 0.0050 \approx 2.30$. Estimate: $0.0050$ lies between $10^{-3}$ and $10^{-2}$, so the pOH is between $2$ and $3$.
4. $\mathrm{pH} = 14 - 2.30 = 11.70$.
5. Check: a base, pH above $7$. This fits. Let us also check with the ionic product: $[\mathrm{H_3O^+}] = 10^{-11.70} \approx 2.0 \cdot 10^{-12}\,\text{mol/L}$ and $2.0 \cdot 10^{-12} \cdot 0.0050 = 1.0 \cdot 10^{-14}$.
6. Answer: the solution has a pH of $11.70$.

### Example 3 (harder): a model of Enceladus's ocean

Researchers want to imitate the basic ocean of Enceladus in the laboratory. Estimates from the data of the Cassini probe differ: most were around pH $8$ to $9$, one from 2015 around $11$ to $12$, while a 2025 analysis of phosphates gives $10.1$ to $11.6$ (most likely about $10.6$). They need $250\,\text{mL}$ of $\mathrm{NaOH}$ solution with a pH of $11.00$ at $25\,^\circ\mathrm{C}$. How many grams of $\mathrm{NaOH}$ must they dissolve? ($M(\mathrm{NaOH}) = 40.0\,\text{g/mol}$)

**Podatki:** $\mathrm{pH} = 11.00$, $V = 250\,\text{mL} = 0.250\,\text{L}$, $M = 40.0\,\text{g/mol}$, $\mathrm{NaOH}$ is a strong base, $25\,^\circ\mathrm{C}$
**Iščemo:** the mass $m(\mathrm{NaOH})$

:::formula
$\mathrm{pOH} = 14 - \mathrm{pH}$, $\quad [\mathrm{OH^-}] = 10^{-\mathrm{pOH}}$

$n = c \cdot V$, $\quad m = n \cdot M$
:::

**Rešitev:**

1. The question is reversed: from the pH we look for the substance. First the pOH: $\mathrm{pOH} = 14 - 11.00 = 3.00$.
2. $[\mathrm{OH^-}] = 10^{-3}\,\text{mol/L}$. As $\mathrm{NaOH}$ dissociates completely, $c(\mathrm{NaOH}) = 10^{-3}\,\text{mol/L}$ too.
3. Amount of substance: $n = 0.001\,\text{mol/L} \cdot 0.250\,\text{L} = 0.00025\,\text{mol}$. We converted the volume to litres because the concentration is in $\text{mol/L}$.
4. Mass: $m = 0.00025\,\text{mol} \cdot 40.0\,\text{g/mol} = 0.010\,\text{g}$.
5. Answer: they must dissolve $0.010\,\text{g}$ ($10\,\text{mg}$) of $\mathrm{NaOH}$. The chosen pH of $11.00$ lies within the estimate $10.1$ to $11.6$. In practice such a small mass is better measured out from a more concentrated solution.

### Example 4: your turn

On a space station, $15.0\,\text{mL}$ of $\mathrm{HCl}$ solution with a concentration of $0.10\,\text{mol/L}$ is diluted with water to $500\,\text{mL}$. What is the pH of the new solution?

**Podatki:** $V_1 = 15.0\,\text{mL}$, $c_1 = 0.10\,\text{mol/L}$, $V_2 = 500\,\text{mL}$, $\mathrm{HCl}$ is a strong monoprotic acid
**Iščemo:** $\mathrm{pH}$ of the diluted solution

:::formula
$c_1 \cdot V_1 = c_2 \cdot V_2$, $\quad \mathrm{pH} = -\log c_2$
:::

**Rešitev:**

1. The amount of acid does not change on dilution; only the volume changes.
2. $c_2 = \dfrac{c_1 \cdot V_1}{V_2}$. The two mL units cancel, so no conversion is needed.
3. Calculate $c_2$ and then the pH yourself, then check:

:::premisli
What are $c_2$ and the pH?
---
$c_2 = \dfrac{0.10 \cdot 15.0}{500}\,\text{mol/L} = 0.0030\,\text{mol/L}$ and $\mathrm{pH} = -\log 0.0030 \approx 2.52$. We diluted the solution about $33$ times, so the pH rose from $1.00$ to $2.52$: by $\log 33 \approx 1.52$, which is less than two units.
:::

## Pogoste napake

- **A lost minus.** If you calculate $\log 10^{-3} = -3$ and stop there, you get a negative pH for an ordinary dilute acid. The definition has a minus: $\mathrm{pH} = -\log[\mathrm{H_3O^+}]$, so the pH is $3$.
- **pOH instead of pH.** For a base, $-\log[\mathrm{OH^-}]$ is only the pOH. If you stop here, you get a pH below $7$ for a base, which makes no sense. Correction: $\mathrm{pH} = 14 - \mathrm{pOH}$.
- **The forgotten second $\mathrm{OH^-}$ ion.** For $\mathrm{Ba(OH)_2}$ or $\mathrm{Ca(OH)_2}$ we have $[\mathrm{OH^-}] = 2 \cdot c$, not $c$. Always read the formula of the base to the end.
- **Linear thinking.** “pH $4$ is twice pH $2$, so there is half as much acid.” Wrong: the scale is logarithmic. Each unit means a factor of $10$, two units a factor of $100$.
- **Millilitres in $n = c \cdot V$.** If you use $250$ instead of $0.250\,\text{L}$ in Example 3, you get $10\,\text{g}$ instead of $0.010\,\text{g}$. When the concentration is in $\text{mol/L}$, always convert the volume to litres.

## Povzetek

- $\mathrm{pH} = -\log[\mathrm{H_3O^+}]$ and $\mathrm{pOH} = -\log[\mathrm{OH^-}]$; the other way round $[\mathrm{H_3O^+}] = 10^{-\mathrm{pH}}$.
- At $25\,^\circ\mathrm{C}$: $[\mathrm{H_3O^+}] \cdot [\mathrm{OH^-}] = 10^{-14}$, so $\mathrm{pH} + \mathrm{pOH} = 14$.
- pH below $7$ acidic, $7$ neutral, above $7$ basic.
- If the solution is not very dilute, then for a strong monoprotic acid: $[\mathrm{H_3O^+}] = c$, for a strong base: $[\mathrm{OH^-}] = c$, or $2c$ if there are two $\mathrm{OH}$ groups.
- For a base first the pOH, then $\mathrm{pH} = 14 - \mathrm{pOH}$.
- One pH unit means a tenfold difference in the concentration of oxonium ions.

## Drugače: Na sliki

Imagine the pH scale as a staircase. Each step up means **ten times fewer** oxonium ions. The bars show the concentration in millimoles per litre ($1\,\text{mmol/L} = 0.001\,\text{mol/L}$):

:::risba stolpci
opis: Bar chart of the concentration of oxonium ions in millimoles per litre at five pH values. pH 1: 100 mmol/L, pH 2: 10 mmol/L, pH 3: 1 mmol/L, pH 4: 0.1 mmol/L, pH 7 (neutral): 0.0001 mmol/L. Each next bar is ten times lower, and from pH 3 onwards they can hardly be seen any more.
podnapis: Concentration of oxonium ions at different pH
os: concentration (mmol/L)
korak: 20
stolpec: pH 1 | 100
stolpec: pH 2 | 10
stolpec: pH 3 | 1
stolpec: pH 4 | 0,1
stolpec: pH 7 | 0,0001
:::

The bar for pH $2$ is already ten times shorter than the bar for pH $1$, and you can hardly see the bar for pH $3$ at all. On an ordinary scale, everything from pH $3$ onwards would be squashed into zero. The logarithm spaces the steps evenly, so that you can fit gastric juice and the basic water of Enceladus on the same strip.

## Drugače: Bolj natančno

**Where $\mathrm{pH} + \mathrm{pOH} = 14$ comes from.** We take the logarithm of the ionic product of water and use the rule $\log(a \cdot b) = \log a + \log b$:

$$\log[\mathrm{H_3O^+}] + \log[\mathrm{OH^-}] = -14$$

When we multiply by $-1$, we get $\mathrm{pH} + \mathrm{pOH} = 14$. In pure water the two concentrations are equal, $10^{-7}\,\text{mol/L}$, so the pH is $7$.

**Limits of the simple calculation.** In a very dilute acid (below about $10^{-6}\,\text{mol/L}$), the ions from the water are no longer negligible. A $\mathrm{HCl}$ solution with $c = 10^{-8}\,\text{mol/L}$ does not have pH $8$ but about $6.98$. Let $x = [\mathrm{H_3O^+}]$. The acid contributes $10^{-8}\,\text{mol/L}$, and the remaining oxonium ions form from the water, each together with one $\mathrm{OH^-}$. So $[\mathrm{OH^-}] = x - 10^{-8}$, and from the ionic product $x \cdot (x - 10^{-8}) = 10^{-14}$ we get $x \approx 1.05 \cdot 10^{-7}\,\text{mol/L}$.

The picture shows an acid with pH $5$ that we dilute ten times again and again. After three dilutions $c = 10^{-8}\,\text{mol/L}$ and the pH is $6.98$. The simple calculation (dashed line) would give pH $11$ after six dilutions, while the real curve levels off just below $7$.

:::risba graf
opis: We dilute an acid with pH 5 ten times at each step. The horizontal axis shows the number of tenfold dilutions from 0 to 6, the vertical axis the pH from 4 to 12. The dashed line of the simple calculation rises from 5 to 11. A horizontal line marks pH 7. The solid curve of the real pH passes through 6.0 at one dilution, 6.79 at two and 6.98 at three, then levels off just below 7.
x: 0 .. 6 | 1 | dilutions
y: 4 .. 12 | 1 | pH
višina: 230
f: 5 + x | siva črtkano
f: -log((10^(-5-x) + sqrt(10^(-10-2*x) + 4*10^(-14)))/2) | modra debelo
črta: 0; 7 -> 6; 7 | siva
napis: 0,2; 7 | pH 7 | nad desno | siva
točka: 3; 6,98 | 6,98 | pod desno | modra
točka: 6; 11 | simple calculation: 11 | nad levo | siva
točka: 6; 7 | just below 7 | pod levo | modra
podnapis: Solid line: real pH. Dashed line: simple calculation.
:::

At the other end the pH slips below zero: for $c = 2\,\text{mol/L}$ we have $-\log 2 \approx -0.30$. A negative pH is not a mistake; it only means that the scale from $0$ to $14$ holds for most solutions, not for all. Very concentrated acids, like the one in the clouds of Venus, are outside it, and for them the calculation with concentration is only approximate.

$K_w$ also depends on temperature: at a higher temperature it is larger, so the neutral pH there is slightly below $7$. For weak acids and bases, complete dissociation does not hold; the next chapter deals with this.

**Rounding.** For pH, the number of decimal places equals the number of significant figures of the concentration: $c = 2.0 \cdot 10^{-3}\,\text{mol/L}$ (two significant figures) gives pH $2.70$ (two decimal places).

## Preveri se

? Which statement is correct (at $25\,^\circ\mathrm{C}$)?
- A solution with pH $8$ is slightly acidic.
~ The boundary is at $7$: everything above $7$ is basic. Perhaps you swapped the sides of the scale: solutions below $7$ are acidic.
+ A lower pH means a higher concentration of oxonium ions.
- We calculate the pH of a base as $-\log[\mathrm{OH^-}]$.
~ This is the pOH. You only get the pH from $\mathrm{pH} = 14 - \mathrm{pOH}$.
- A $\mathrm{HCl}$ solution with $c = 10^{-8}\,\text{mol/L}$ has pH $8$.
~ An acid cannot be basic. At such a low concentration the ions from the water decide, and the pH is just below $7$.
> Because of the minus in $\mathrm{pH} = -\log[\mathrm{H_3O^+}]$, a higher concentration gives a lower pH.

? What is the pH of a $\mathrm{Ca(OH)_2}$ solution with $c = 0.0020\,\text{mol/L}$ at $25\,^\circ\mathrm{C}$? Round to two decimal places.
= 11.60 | 0.01
~ 2.40 | This is the pOH. For a base you still have to subtract: $\mathrm{pH} = 14 - \mathrm{pOH}$.
~ 11.30 | You forgot the second $\mathrm{OH^-}$ ion: $[\mathrm{OH^-}] = 2 \cdot c$.
~ 2.70 | This is $-\log c$. The second $\mathrm{OH^-}$ ion and the step $14 - \mathrm{pOH}$ are missing.
> $[\mathrm{OH^-}] = 2 \cdot 0.0020 = 0.0040\,\text{mol/L}$, $\mathrm{pOH} = -\log 0.0040 \approx 2.40$, $\mathrm{pH} = 14 - 2.40 = 11.60$. Check: a base, pH above $7$.

? A $\mathrm{HNO_3}$ solution has a pH of $2.70$. What is the concentration of the acid? Enter it as a decimal number, e.g. $0.015$.
= 0.0020 mol/L | 0.0001
~ 0.0027 | You cannot copy the decimals of the pH into the concentration. Calculate $10^{-2.70}$.
~ 501 | You lost the minus in the exponent: $10^{+2.70} \approx 501$ instead of $10^{-2.70}$.
> Reverse calculation: $[\mathrm{H_3O^+}] = 10^{-2.70} \approx 0.0020\,\text{mol/L}$. $\mathrm{HNO_3}$ is a strong monoprotic acid, so $c = [\mathrm{H_3O^+}]$. Estimate: the pH is between $2$ and $3$, so $c$ is between $10^{-3}$ and $10^{-2}$.

? Tina calculated the mass of $\mathrm{NaOH}$ ($M = 40.0\,\text{g/mol}$) for $250\,\text{mL}$ of solution with pH $12.00$ at $25\,^\circ\mathrm{C}$: $\mathrm{pOH} = 2.00$, $c = 0.010\,\text{mol/L}$, $n = 0.010 \cdot 250 = 2.5\,\text{mol}$, $m = 100\,\text{g}$. Where is the mistake?
- $c$ should be $10^{-12}\,\text{mol/L}$.
~ $10^{-12}\,\text{mol/L}$ is $[\mathrm{H_3O^+}]$. The concentration of the base is given by $[\mathrm{OH^-}] = 10^{-\mathrm{pOH}}$.
- $c$ should be $0.020\,\text{mol/L}$, because we have to multiply by $2$.
~ $\mathrm{NaOH}$ has one $\mathrm{OH}$ group. You multiply by $2$ for $\mathrm{Ba(OH)_2}$, and you multiply $c$ to get $[\mathrm{OH^-}]$.
+ The volume must be in litres: $n = 0.010 \cdot 0.250 = 0.0025\,\text{mol}$, $m = 0.10\,\text{g}$.
- There is no mistake.
~ Estimate the result: $100\,\text{g}$ of solid in a quarter of a litre cannot give such a dilute solution.
> In $n = c \cdot V$, $c$ is in $\text{mol/L}$, so $V$ must be in litres. Correct: $0.0025\,\text{mol} \cdot 40.0\,\text{g/mol} = 0.10\,\text{g}$.

? Arrange the solutions (all at $25\,^\circ\mathrm{C}$) from the lowest to the highest pH.
1. $\mathrm{HCl}$, $0.10\,\text{mol/L}$
2. $\mathrm{HCl}$, $0.0010\,\text{mol/L}$
3. pure water
4. $\mathrm{NaOH}$, $0.0080\,\text{mol/L}$
5. $\mathrm{Ba(OH)_2}$, $0.0050\,\text{mol/L}$
> The pH values in order: $1.00$; $3.00$; $7$; $11.90$; $12.00$. A more concentrated acid has a lower pH. $\mathrm{Ba(OH)_2}$ gives $[\mathrm{OH^-}] = 2 \cdot 0.0050 = 0.010\,\text{mol/L}$, more than $\mathrm{NaOH}$ with $0.0080\,\text{mol/L}$. If you forget the second $\mathrm{OH^-}$ ion, you swap the last two.

? The graph shows the exponents of the concentrations of both ions in a $\mathrm{NaOH}$ solution at $25\,^\circ\mathrm{C}$. Read what you need from the graph and calculate the concentration of $\mathrm{NaOH}$. Enter it as a decimal number, e.g. $0.015$.
:::risba graf
opis: Graph of the exponents of the concentrations against pH. The solid line for oxonium ions falls from 0 at pH 0 to −14 at pH 14, the dashed one for hydroxide ions rises from −14 to 0. The solution is marked with two dots at pH 10: on the solid line at the exponent −10, on the dashed line at the exponent −4.
x: 0 .. 14 | 2 | pH
y: -14 .. 0 | 2 | exponent (log c)
višina: 230
f: -x | oranžna debelo
f: x - 14 | modra črtkano
napis: 5; -3 | H_3O^+ | nad desno | oranžna
napis: 5; -11 | OH^- | pod desno | modra
črta: 10; -10 -> 10; -4 | siva črtkano
točka: 10; -10 | | | oranžna
točka: 10; -4 | | | modra
podnapis: Solid line: H₃O⁺, dashed line: OH⁻. An exponent of −3 means 10⁻³ mol/L.
:::
= 0.0001 mol/L | 0.000001
~ 0.00001 | One zero too many: $10^{-4} = 0.0001$.
~ 0.001 | One zero too few: $10^{-4} = 0.0001$.
~ 1·10^-10 | This is $[\mathrm{H_3O^+}]$ (the solid line). The concentration of the base is given by $[\mathrm{OH^-}]$ on the dashed line.
~ 4 | This is the pOH. The concentration is $10^{-\mathrm{pOH}}\,\text{mol/L}$.
~ 10 | This is the pH of the solution. You are looking for the concentration: read the exponent on the dashed line.
> The dot on the dashed line is at the exponent $-4$, so $[\mathrm{OH^-}] = 10^{-4}\,\text{mol/L}$. $\mathrm{NaOH}$ dissociates completely, so $c(\mathrm{NaOH}) = 0.0001\,\text{mol/L}$. Check: the exponents $-10$ and $-4$ add up to $-14$.

? Gastric juice has a pH of about $2.0$. You drink enough water to triple its volume. What is the pH immediately afterwards (we ignore other effects)?
- $6.0$
~ You tripled the pH. It is the volume that triples, while the concentration drops to a third.
- about $0.67$
~ You divided the pH by $3$. It is the concentration that drops to a third, while the pH changes only by $\log 3 \approx 0.48$.
- about $1.5$
~ The shift is the right size but in the wrong direction: dilution decreases $[\mathrm{H_3O^+}]$, so the pH rises.
+ about $2.5$
> $[\mathrm{H_3O^+}]$ drops from $0.010$ to about $0.0033\,\text{mol/L}$, $\mathrm{pH} = -\log 0.0033 \approx 2.48$. For a whole pH unit you would have to make the volume ten times larger.

<<RACUN
vrednost: -log(0.030, 10) | 1.52
vrednost: 2*0.0025 | 0.0050
vrednost: -log(0.0050, 10) | 2.30
vrednost: 14-2.30 | 11.70
vrednost: 10^(-11.70) | 2.0*10^(-12)
vrednost: 0.001*0.250 | 0.00025
vrednost: 0.00025*40.0 | 0.010
molska: NaOH | 40.0
vrednost: 0.10*15.0/500 | 0.0030
vrednost: -log(0.0030, 10) | 2.52
vrednost: -log((10^(-8)+sqrt(10^(-16)+4*10^(-14)))/2, 10) | 6.98
vrednost: 14+log(2*0.0020, 10) | 11.60
vrednost: 10^(-2.70) | 0.0020
vrednost: 0.010*0.250*40.0 | 0.10
vrednost: 14+log(0.0080, 10) | 11.90
vrednost: 14+log(2*0.0050, 10) | 12.00
vrednost: -log(0.010/3, 10) | 2.48
>>

:::simboli
\mathrm{pH} | pH value | \mathrm{pH} = -\log\,[\mathrm{H_3O^+}] | – | at 25 °C, pH + pOH = 14
\mathrm{pOH} | pOH value | \mathrm{pOH} = -\log[\mathrm{OH^-}] | –
K_w | ionic product of water | K_w = [\mathrm{H_3O^+}] \cdot [\mathrm{OH^-}] | – | at 25 °C 10⁻¹⁴; depends on temperature; written without a unit
c | amount concentration of the acid or base | | mol/L | square brackets [ ] mean the concentration of an ion
n | amount of substance | n = c \cdot V | mol
V | volume of the solution | | L
m | mass of the dissolved substance | m = n \cdot M | g
M | molar mass | | g/mol
c_1 | concentration before dilution | | mol/L
c_2 | concentration after dilution | c_2 = \dfrac{c_1 \cdot V_1}{V_2} | mol/L
V_1 | volume of the solution before dilution | | L | $V_1$ and $V_2$ in the same unit, mL is fine too
V_2 | volume of the solution after dilution | | L | $V_1$ and $V_2$ in the same unit, mL is fine too
:::
