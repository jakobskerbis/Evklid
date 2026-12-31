---
izvirnik: b2d6f1ef28e6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the workshop of a music school, where trumpets and trombones are repaired, there are two plastic bottles of waste cleaner. The first contains hydrochloric acid, the second acetic acid. Both have a concentration of $0.1\,\mathrm{mol/L}$. The pH meter shows $1.00$ for the first and $2.87$ for the second, so the hydrochloric acid contains about $75$ times more oxonium ions.

The technician has to neutralise the cleaner before disposing of it. To $20\,\mathrm{mL}$ of each cleaner he adds sodium hydroxide solution, also with a concentration of $0.1\,\mathrm{mol/L}$. For the weak acetic acid he will surely use much less base. Or will he?

No. For both he uses exactly $20\,\mathrm{mL}$. The base does not count only the oxonium ions that are in the solution at that moment, but all the protons that the acid can donate at all.

This is the basis of **titration**: a procedure in which we add a base to an acid (or the other way round) until we neutralise it, and calculate the unknown concentration from the volume used. This is how laboratories determine the acidity of vinegar, milk and wine, and the acid in car batteries.

## Razlaga

**Apparatus.** With a volumetric pipette we measure an exact volume of the sample, for example $20.0\,\mathrm{mL}$, into a conical flask. This sample of unknown concentration is called the **analyte**. We add two drops of an indicator, a dye whose colour shows the pH (more about it below). Above the conical flask is the **burette**, a long glass tube with marks every $0.1\,\mathrm{mL}$ and a tap at the bottom. It contains the **titrant**, a solution of precisely known concentration. We read the level in the burette at the start and at the end; the difference is the **titre**, the volume of titrant used.

**What happens in the conical flask.** Each hydroxide ion from the burette reacts with one oxonium ion:

$$\mathrm{H_3O^+} + \mathrm{OH^-} \rightarrow 2\,\mathrm{H_2O}$$

This reaction is **neutralisation**. $20\,\mathrm{mL}$ of hydrochloric acid with a concentration of $0.1\,\mathrm{mol/L}$ contains $2\,\mathrm{mmol}$ of oxonium ions. Each millilitre of base removes $0.1\,\mathrm{mmol}$. The table shows what is left in the conical flask:

| NaOH / mL | $\mathrm{H_3O^+}$ left / mmol | excess $\mathrm{OH^-}$ / mmol | pH |
|---|---|---|---|
| $0$ | $2.0$ | $0$ | $1.00$ |
| $10$ | $1.0$ | $0$ | $1.48$ |
| $19$ | $0.10$ | $0$ | $2.59$ |
| $19.9$ | $0.01$ | $0$ | $3.60$ |
| $20$ | $0$ | $0$ | $7.00$ |
| $20.1$ | $0$ | $0.01$ | $10.40$ |
| $21$ | $0$ | $0.10$ | $11.39$ |
| $30$ | $0$ | $1.0$ | $12.30$ |

The first $19\,\mathrm{mL}$ raise the pH by only $1.6$ units. Then between $19.9$ and $20.1\,\mathrm{mL}$, which is just four drops, the pH jumps by almost $7$ units. You know the reason from the lesson on pH: one unit means a tenfold difference. When you remove half of the ions, the concentration only halves, and that is less than one pH unit. But when only $0.01\,\mathrm{mmol}$ of them are left, two drops remove them all: the concentration does not fall by half but several thousand times at once.

The moment when the added base has used up exactly all the acid according to the reaction equation is the **equivalence point** (EP). Here it is at $20.0\,\mathrm{mL}$.

:::premisli
We repeat the same experiment with acetic acid. Predict: why will the equivalence point again be at the same volume, and will the pH there be $7$, less or more? Hint: what is left in the conical flask when all the acid has been neutralised?
---
Again at $20\,\mathrm{mL}$, because the amount of acid is the same. But the pH will be above $7$: a sodium acetate solution is left in the conical flask, and the acetate ion $\mathrm{CH_3COO^-}$ is the conjugate base of a weak acid, so it takes some protons from water.
:::

**The titration curve.** The graph of pH against the volume of added base is the **titration curve**. Below are both curves from the workshop:

:::risba graf
opis: Two titration curves. The horizontal axis is the volume of NaOH added from 0 to 30 mL, the vertical axis the pH from 0 to 14. The curve for hydrochloric acid starts at pH 1, rises slowly to pH 2.6 by 19 mL, jumps vertically from 3.6 to 10.4 at 20 mL, and ends at pH 12.3. The curve for acetic acid starts at pH 2.9, reaches pH 4.7 at 10 mL, then rises gently to 6.0 at 19 mL; at the equivalence point at 20 mL the pH is 8.7, and above 20 mL it coincides with the first curve. The band between pH 8.2 and 10 is the transition range of phenolphthalein.
x: 0 .. 30 | 5 | V(NaOH) / mL
y: 0 .. 14 | 2 | pH
pravokotnik: 0; 8,2 .. 30; 10 | ozadje
črta: 0; 1 -> 5; 1,22 -> 10; 1,48 -> 15; 1,85 -> 19; 2,59 -> 19,9; 3,6 -> 20; 7 -> 20,1; 10,4 -> 21; 11,39 -> 25; 12,05 -> 30; 12,3 | modra
črta: 0; 2,87 -> 5; 4,27 -> 10; 4,74 -> 15; 5,22 -> 19; 6,02 -> 19,9; 7,04 -> 20; 8,72 -> 20,1; 10,4 | oranžna črtkano
točka: 20; 7 | EP, HCl | desno
točka: 20; 8,72 | EP, acetic | desno
točka: 10; 4,74 | pH = pK_a | nad
napis: 1; 0,4 | HCl (solid line) | desno
napis: 5; 6,4 | acetic acid (dashed) | desno
napis: 23; 9,1 | phenolphthalein | desno
podnapis: Solid line: HCl, dashed: acetic acid, both 20 mL with a concentration of 0.1 mol/L.
:::

The curves differ in three ways:

- Acetic acid starts at a higher pH, because only a small fraction of its molecules donate a proton.
- In the middle its curve is almost flat. The conical flask contains acetic acid and acetate, which is a buffer. At $10\,\mathrm{mL}$ half of the acid has been neutralised, the concentrations are equal and $\mathrm{pH} = \mathrm{p}K_\mathrm{a} \approx 4.74$ ($K_\mathrm{a} = 1.8 \cdot 10^{-5}\,\mathrm{mol/L}$).
- The jump is shorter (from about $7$ to $10.4$), and the equivalence point is at pH $8.72$.

So why does it use the same amount of base? A hydroxide ion also reacts with molecules that have not yet donated a proton: $\mathrm{CH_3COOH} + \mathrm{OH^-} \rightarrow \mathrm{CH_3COO^-} + \mathrm{H_2O}$. As the base takes protons away, the equilibrium of the weak acid shifts forward until every molecule has donated its proton. **The volume used depends on the amount of acid, not on its strength.**

**Indicator.** An indicator is a dye that changes colour in a narrow range of pH called the **transition range**. Methyl orange changes between $3.1$ and $4.4$ (from red to yellow), bromothymol blue between $6.0$ and $7.6$ (from yellow to blue), and phenolphthalein between $8.2$ and $10.0$ (from colourless to pink). When the indicator changes colour, we are at the **end point** of the titration. A good indicator has its transition range within the vertical jump of the curve, so the end point is only a fraction of a drop away from the equivalence point.

For hydrochloric acid the jump goes from $3.6$ to $10.4$, so any of the three indicators is suitable. Methyl orange starts to change colour just before the jump, but it becomes completely yellow only at $4.4$, which is already in the jump.

:::premisli
Why would methyl orange not be a good choice for the titration of acetic acid?
---
The acetic acid curve reaches its transition range ($3.1$ to $4.4$) after just a few millilitres, long before the equivalence point: on the graph, the pH at $5\,\mathrm{mL}$ is already $4.27$. The colour would change gradually and too early. The range of phenolphthalein, on the other hand, lies in the jump at $20\,\mathrm{mL}$.
:::

**Calculation.** From the volume of titrant used we get its amount, $n = c \cdot V$. The reaction equation tells us in what ratio the acid and the base react. For $\mathrm{HCl} + \mathrm{NaOH} \rightarrow \mathrm{NaCl} + \mathrm{H_2O}$ the ratio is $1 : 1$. For $\mathrm{H_2SO_4} + 2\,\mathrm{NaOH} \rightarrow \mathrm{Na_2SO_4} + 2\,\mathrm{H_2O}$ there is twice as much base as acid, because sulfuric acid has two protons.

With the subscript k for the acid (from Slovenian *kislina*) and b for the base, we calculate in three steps: the amount of base from the volume used, the amount of acid from the ratio in the equation, then the concentration of the acid:

$$n_\mathrm{b} = c_\mathrm{b} \cdot V_\mathrm{b}$$

$$c_\mathrm{k} = \frac{n_\mathrm{k}}{V_\mathrm{k}}$$

Here $V_\mathrm{k}$ is the volume of the sample that was pipetted, not the contents of the conical flask at the end.

## Rešeni primeri

### Example 1: hydrochloric acid

We titrate $10.0\,\mathrm{mL}$ of dilute hydrochloric acid with NaOH solution with a concentration of $0.100\,\mathrm{mol/L}$. The burette shows $0.50\,\mathrm{mL}$ at the start, and $15.50\,\mathrm{mL}$ when bromothymol blue changes colour. What is the concentration of the acid?

**Podatki:** $V_\mathrm{k} = 10.0\,\mathrm{mL}$, $c_\mathrm{b} = 0.100\,\mathrm{mol/L}$, initial reading $0.50\,\mathrm{mL}$, final reading $15.50\,\mathrm{mL}$
**Iščemo:** the concentration of the acid $c_\mathrm{k}$

:::formula
$n_\mathrm{b} = c_\mathrm{b} \cdot V_\mathrm{b}$; the ratio $1 : 1$ gives $n_\mathrm{k} = n_\mathrm{b}$; $c_\mathrm{k} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}}$
:::

**Rešitev:**

1. The volume used is the difference between the readings: $V_\mathrm{b} = 15.50\,\mathrm{mL} - 0.50\,\mathrm{mL} = 15.00\,\mathrm{mL}$, that is $0.01500\,\mathrm{L}$.
2. Amount of base: $n_\mathrm{b} = 0.100\,\mathrm{mol/L} \cdot 0.01500\,\mathrm{L} = 0.00150\,\mathrm{mol}$.
3. HCl and NaOH react $1 : 1$, so $n_\mathrm{k} = 0.00150\,\mathrm{mol}$.
4. Concentration: $c_\mathrm{k} = \dfrac{0.00150\,\mathrm{mol}}{0.0100\,\mathrm{L}} = 0.150\,\mathrm{mol/L}$.
5. Answer: the concentration of the hydrochloric acid is $0.150\,\mathrm{mol/L}$.

### Example 2: a diprotic acid

We titrate $25.0\,\mathrm{mL}$ of sulfuric acid with NaOH with a concentration of $0.200\,\mathrm{mol/L}$. Until phenolphthalein changes colour we use $18.5\,\mathrm{mL}$. What is the concentration of the sulfuric acid?

**Podatki:** $V_\mathrm{k} = 25.0\,\mathrm{mL}$, $c_\mathrm{b} = 0.200\,\mathrm{mol/L}$, $V_\mathrm{b} = 18.5\,\mathrm{mL}$
**Iščemo:** the concentration $c_\mathrm{k}$ of the sulfuric acid

:::formula
$\mathrm{H_2SO_4} + 2\,\mathrm{NaOH} \rightarrow \mathrm{Na_2SO_4} + 2\,\mathrm{H_2O}$, so $n_\mathrm{k} = \dfrac{n_\mathrm{b}}{2}$ and $c_\mathrm{k} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}}$
:::

**Rešitev:**

1. Amount of base: $n_\mathrm{b} = 0.200\,\mathrm{mol/L} \cdot 0.0185\,\mathrm{L} = 0.00370\,\mathrm{mol}$.
2. Each $\mathrm{H_2SO_4}$ molecule donates two protons and uses up two $\mathrm{OH^-}$, so there is half as much acid: $n_\mathrm{k} = \dfrac{0.00370\,\mathrm{mol}}{2} = 0.00185\,\mathrm{mol}$.
3. Concentration: $c_\mathrm{k} = \dfrac{0.00185\,\mathrm{mol}}{0.0250\,\mathrm{L}} = 0.0740\,\mathrm{mol/L}$.
4. Answer: the concentration of the sulfuric acid is $0.0740\,\mathrm{mol/L}$.

### Example 3: vinegar for cleaning a trumpet

A trumpeter makes his mouthpiece cleaner from vinegar and wants to know how much acetic acid there is in the vinegar. In the school laboratory, $10.0\,\mathrm{mL}$ of vinegar is diluted with water in a volumetric flask to $100.0\,\mathrm{mL}$. Then $20.0\,\mathrm{mL}$ of the diluted solution is titrated with NaOH with a concentration of $0.100\,\mathrm{mol/L}$ in the presence of phenolphthalein, and $16.6\,\mathrm{mL}$ is used. What is the amount concentration of acetic acid in the vinegar, and how many grams of it are there in a litre? The molar mass of acetic acid is $60.05\,\mathrm{g/mol}$.

**Podatki:** $V_\mathrm{acid} = 10.0\,\mathrm{mL}$ (vinegar), diluted to $100.0\,\mathrm{mL}$, $V_\mathrm{k} = 20.0\,\mathrm{mL}$, $c_\mathrm{b} = 0.100\,\mathrm{mol/L}$, $V_\mathrm{b} = 16.6\,\mathrm{mL}$, $M = 60.05\,\mathrm{g/mol}$
**Iščemo:** the concentration $c_\mathrm{acid}$ in the vinegar and the mass concentration $\gamma$

:::formula
$n_\mathrm{k} = n_\mathrm{b} = c_\mathrm{b} \cdot V_\mathrm{b}$; $c_\mathrm{r} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}}$; $c_\mathrm{acid} = 10 \cdot c_\mathrm{r}$; $\gamma = c_\mathrm{acid} \cdot M$
:::

**Rešitev:**

1. Amount of base: $n_\mathrm{b} = 0.100\,\mathrm{mol/L} \cdot 0.0166\,\mathrm{L} = 0.00166\,\mathrm{mol}$. Acetic acid reacts with NaOH $1 : 1$, so $n_\mathrm{k} = 0.00166\,\mathrm{mol}$.
2. Concentration of the diluted solution: $c_\mathrm{r} = \dfrac{0.00166\,\mathrm{mol}}{0.0200\,\mathrm{L}} = 0.0830\,\mathrm{mol/L}$.
3. We diluted the vinegar from $10\,\mathrm{mL}$ to $100\,\mathrm{mL}$, that is ten times. The concentration in the vinegar is ten times greater: $c_\mathrm{acid} = 10 \cdot 0.0830\,\mathrm{mol/L} = 0.830\,\mathrm{mol/L}$.
4. Mass concentration: $\gamma = 0.830\,\mathrm{mol/L} \cdot 60.05\,\mathrm{g/mol} \approx 49.8\,\mathrm{g/L}$.
5. Answer: the vinegar contains acetic acid with a concentration of $0.830\,\mathrm{mol/L}$, which is $49.8\,\mathrm{g}$ per litre or about $5\,\mathrm{g}$ in $100\,\mathrm{mL}$, as in ordinary vinegar.

Phenolphthalein was the right choice: acetic acid is weak, so the equivalence point is in the basic range.

### Example 4: your turn

How many millilitres of hydrochloric acid with a concentration of $0.0500\,\mathrm{mol/L}$ do we use to titrate $20.0\,\mathrm{mL}$ of limewater, a solution of $\mathrm{Ca(OH)_2}$ with a concentration of $0.0200\,\mathrm{mol/L}$?

**Podatki:** $V_\mathrm{b} = 20.0\,\mathrm{mL}$, $c_\mathrm{b} = 0.0200\,\mathrm{mol/L}$, $c_\mathrm{k} = 0.0500\,\mathrm{mol/L}$
**Iščemo:** the volume of acid $V_\mathrm{k}$

:::formula
$\mathrm{Ca(OH)_2} + 2\,\mathrm{HCl} \rightarrow \mathrm{CaCl_2} + 2\,\mathrm{H_2O}$, so $n_\mathrm{k} = 2 \cdot n_\mathrm{b}$ and $V_\mathrm{k} = \dfrac{n_\mathrm{k}}{c_\mathrm{k}}$
:::

**Rešitev:**

1. Amount of base: $n_\mathrm{b} = 0.0200\,\mathrm{mol/L} \cdot 0.0200\,\mathrm{L} = 0.000400\,\mathrm{mol}$.
2. Each formula unit of $\mathrm{Ca(OH)_2}$ has two hydroxide ions, so it needs two HCl molecules.
3. Calculate $n_\mathrm{k}$ and then $V_\mathrm{k}$, then check:

:::premisli
How much HCl do you need, and what volume is used?
---
$n_\mathrm{k} = 2 \cdot 0.000400\,\mathrm{mol} = 0.000800\,\mathrm{mol}$, $V_\mathrm{k} = \dfrac{0.000800\,\mathrm{mol}}{0.0500\,\mathrm{mol/L}} = 0.0160\,\mathrm{L}$, so $16.0\,\mathrm{mL}$.
:::

## Pogoste napake

- **“A weak acid uses less base.”** The student draws this conclusion from the low concentration of oxonium ions. But the base also reacts with the molecules that have not yet donated a proton, and the equilibrium shifts until every one of them has. The volume used depends on the amount of acid, not on its strength.
- **“The pH at the equivalence point is always 7.”** This holds only for a strong acid with a strong base. For a weak acid with a strong base, the conjugate base is left (pH above $7$); for a weak base with a strong acid, the conjugate acid is left, for example $\mathrm{NH_4^+}$ (pH below $7$).
- **Leaving out the ratio from the equation.** For sulfuric acid some people simply set $n_\mathrm{k} = n_\mathrm{b}$ and get twice the correct concentration. First write the reaction equation and read the coefficients.
- **Dividing by the total volume.** At the end the conical flask contains the sample and the titrant together, but the acid came only with the sample. Only the volume of the sample belongs in $c_\mathrm{k} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}}$.
- **“Added water changes the volume used.”** If we pour water into the conical flask, the amount of acid does not change, so the volume used stays the same. Only the initial pH changes.

## Povzetek

- Titration: from a burette we add a titrant of known concentration to the sample (analyte) until we reach the equivalence point.
- Neutralisation: $\mathrm{H_3O^+} + \mathrm{OH^-} \rightarrow 2\,\mathrm{H_2O}$; at the equivalence point the amounts of acid and base are in the ratio given by the reaction equation.
- The titration curve has a vertical jump in pH at the equivalence point. Strong acid with strong base: EP at pH $7$; weak acid with strong base: EP above $7$; weak base with strong acid: EP below $7$.
- We choose an indicator whose transition range lies within the jump (phenolphthalein for acetic acid).
- Calculation: $n_\mathrm{b} = c_\mathrm{b} \cdot V_\mathrm{b}$, the ratio from the equation, $c_\mathrm{k} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}}$ with the volume of the sample.
- The volume used depends on the amount of acid, not on its strength and not on added water.

## Drugače: Z analogijo

Imagine a hall in which $2000$ violinists are playing. Each violinist is one oxonium ion. The ear does not perceive loudness proportionally but logarithmically, just as pH is the logarithm of the concentration.

Each drop of base sends a few violinists home. When half of them have left, you barely notice that it is quieter. Even when only $100$ are left, you can still hear an orchestra. But when the last few leave, the music suddenly turns into silence. This is the equivalence point: neutral.

Then the trumpeters start to arrive, the hydroxide ions in excess. Even the first trumpeter in a silent hall is very clearly heard. The change from the last violin to the first trumpet is the vertical jump on the titration curve.

With a weak acid, most of the violinists are sitting with their bows lowered (the molecules that have not yet donated a proton). When someone leaves, one of them starts to play. So with a weak acid it is quieter at the start, but by the end you have sent home exactly the same number of musicians.

The analogy has a limit: violinists and trumpeters do not merge, whereas $\mathrm{H_3O^+}$ and $\mathrm{OH^-}$ ions really do combine to form water.

## Drugače: Iz vsakdanjega življenja

- **Milk.** Dairies constantly check whether milk is fresh. As it turns sour, lactic acid forms in it. A sample is titrated with NaOH in the presence of phenolphthalein: a larger volume used means more acidic milk.
- **Vinegar and wine.** The “$9\,\%$” mark on a bottle of vinegar and the total acidity of wine on the label are measured by titration, in the same way as in example 3.
- **Heartburn tablets.** The leaflet says how much stomach acid one tablet neutralises. This was measured by dissolving a tablet in a known amount of hydrochloric acid and titrating the acid that was left with NaOH.

In all these cases the question is the same as in the music school workshop: not how acidic it is, but how much acid there is.

## Preveri se

? In the titration of vinegar with NaOH we have reached the equivalence point. What does this mean?
- The pH of the solution is exactly $7$.
~ pH $7$ at the equivalence point holds only for a strong acid with a strong base. Here acetate is left, which is a base, so the pH is above $7$.
+ The amount of NaOH added exactly matches the amount of acetic acid according to the reaction equation.
- The indicator has changed colour.
~ That is the end point. With a good indicator it is very close to the equivalence point, but it is not the same concept: with a poor indicator it can be far from it.
- There are no ions left in the conical flask.
~ Ions remain: sodium and acetate ions are in the solution, and only the protons of the acid and the hydroxide ions have been used up.
> The equivalence point is defined by the amounts: $n(\mathrm{NaOH}) = n(\mathrm{CH_3COOH})$, because they react $1 : 1$.

? All the solutions have a concentration of $0.1\,\mathrm{mol/L}$. Arrange the titrations by the pH at the equivalence point from the lowest to the highest: A – HCl with NaOH, B – acetic acid with NaOH, C – ammonia with HCl.
- A = B = C
~ You choose this if you think that the pH at the equivalence point is always $7$. But different ions are left: acetate is a base, the ammonium ion an acid.
- B, A, C
~ The order is reversed: a weak acid does not leave an acidic solution but its conjugate base, which raises the pH above $7$.
+ C, A, B
- A, B, C
~ A has pH $7$, and C has less: the ammonium ion $\mathrm{NH_4^+}$ that is left is a weak acid.
> C: $\mathrm{NH_4^+}$ is left, pH about $5.3$. A: NaCl is left, pH $7$. B: acetate is left, pH about $8.7$ (calculated with $K_\mathrm{a}$ of acetic acid and $K_\mathrm{b}$ of ammonia equal to $1.8 \cdot 10^{-5}\,\mathrm{mol/L}$).

? What happens to the volume of NaOH used if, before the titration, we pour another $50\,\mathrm{mL}$ of water into the conical flask with $20\,\mathrm{mL}$ of acid?
- It increases, because there is more solution in the conical flask.
~ The base does not react with water but with the acid. There is as much acid as before.
- It decreases, because the acid is more dilute.
~ A diluted acid has a lower concentration but the same amount. The volume used depends on the amount.
+ It stays the same.
> Water neither brings nor removes any acid. Only the initial pH and the shape of the curve change, while the equivalence point stays at the same volume.

? We titrate $25.0\,\mathrm{mL}$ of hydrochloric acid with NaOH with a concentration of $0.100\,\mathrm{mol/L}$ and use $20.0\,\mathrm{mL}$. What is the concentration of the acid?
- $0.125\,\mathrm{mol/L}$
~ The volumes are swapped: $0.100 \cdot \dfrac{25.0}{20.0}$. We use less base than there is sample, so the concentration of the acid is lower than $0.100\,\mathrm{mol/L}$.
+ $0.0800\,\mathrm{mol/L}$
- $0.0444\,\mathrm{mol/L}$
~ This was divided by the total volume $45.0\,\mathrm{mL}$. The acid came only with the sample of $25.0\,\mathrm{mL}$.
> $n_\mathrm{b} = 0.100\,\mathrm{mol/L} \cdot 0.0200\,\mathrm{L} = 0.00200\,\mathrm{mol} = n_\mathrm{k}$, $c_\mathrm{k} = \dfrac{0.00200\,\mathrm{mol}}{0.0250\,\mathrm{L}} = 0.0800\,\mathrm{mol/L}$.

? We titrate $10.0\,\mathrm{mL}$ of sulfuric acid with NaOH with a concentration of $0.200\,\mathrm{mol/L}$ and use $15.0\,\mathrm{mL}$. What is the concentration of the sulfuric acid?
- $0.300\,\mathrm{mol/L}$
~ The ratio from the equation is missing: $\mathrm{H_2SO_4}$ uses up two NaOH, so there is half as much acid as base.
- $0.600\,\mathrm{mol/L}$
~ The ratio has been used in the wrong direction: the amount of base must be divided by $2$, not multiplied.
+ $0.150\,\mathrm{mol/L}$
> $n_\mathrm{b} = 0.200\,\mathrm{mol/L} \cdot 0.0150\,\mathrm{L} = 0.00300\,\mathrm{mol}$, $n_\mathrm{k} = \dfrac{0.00300\,\mathrm{mol}}{2} = 0.00150\,\mathrm{mol}$, $c_\mathrm{k} = \dfrac{0.00150\,\mathrm{mol}}{0.0100\,\mathrm{L}} = 0.150\,\mathrm{mol/L}$.

? To titrate $20.0\,\mathrm{mL}$ of NaOH solution we use $12.5\,\mathrm{mL}$ of hydrochloric acid with a concentration of $0.160\,\mathrm{mol/L}$. What is the concentration of the NaOH?
= 0.100 mol/L | 0.001
~ 0.256 | You swapped the volumes. Calculate the amount of acid with the volume of acid used, $12.5\,\mathrm{mL}$.
~ 0.002 | This is the amount of NaOH in moles. You still have to divide it by the volume of the sample in litres.
> $n(\mathrm{HCl}) = 0.160\,\mathrm{mol/L} \cdot 0.0125\,\mathrm{L} = 0.00200\,\mathrm{mol} = n(\mathrm{NaOH})$, $c = \dfrac{0.00200\,\mathrm{mol}}{0.0200\,\mathrm{L}} = 0.100\,\mathrm{mol/L}$.

? How many millilitres of NaOH solution with a concentration of $0.100\,\mathrm{mol/L}$ do we use to titrate $20.0\,\mathrm{mL}$ of sulfuric acid with a concentration of $0.0500\,\mathrm{mol/L}$?
= 20.0 mL | 0.1
~ 10.0 | Sulfuric acid donates two protons: one mole of acid needs two moles of NaOH.
> $n(\mathrm{H_2SO_4}) = 0.0500\,\mathrm{mol/L} \cdot 0.0200\,\mathrm{L} = 0.00100\,\mathrm{mol}$, $n(\mathrm{NaOH}) = 2 \cdot 0.00100\,\mathrm{mol} = 0.00200\,\mathrm{mol}$, $V = \dfrac{0.00200\,\mathrm{mol}}{0.100\,\mathrm{mol/L}} = 0.0200\,\mathrm{L} = 20.0\,\mathrm{mL}$.

:::simboli
n_\mathrm{b} | amount of base | n_\mathrm{b} = c_\mathrm{b} \cdot V_\mathrm{b} | mol
c_\mathrm{b} | concentration of the base | | mol/L
V_\mathrm{b} | volume of base (volume used or sample) | | L
n_\mathrm{k} | amount of acid | | mol | by the ratio from the reaction equation
c_\mathrm{k} | concentration of the acid | c_\mathrm{k} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}} | mol/L
V_\mathrm{k} | volume of acid (sample or volume used) | V_\mathrm{k} = \dfrac{n_\mathrm{k}}{c_\mathrm{k}} | L
c_\mathrm{r} | concentration of the diluted vinegar | c_\mathrm{r} = \dfrac{n_\mathrm{k}}{V_\mathrm{k}} | mol/L
c_\mathrm{acid} | concentration of acetic acid in the vinegar | c_\mathrm{acid} = 10 \cdot c_\mathrm{r} | mol/L | the vinegar was diluted ten times
\gamma | mass concentration | \gamma = c_\mathrm{acid} \cdot M | g/L
M | molar mass of acetic acid | | g/mol
V_\mathrm{acid} | volume of vinegar before dilution | | L
:::
