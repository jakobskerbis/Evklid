---
izvirnik: c17bc80a8c03
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An experiment to try at home: pour $10\,\mathrm{mL}$ of vinegar into a glass and add a spoonful of red cabbage juice. The solution turns red. Then add baking soda solution drop by drop from a syringe and count the drops. The solution does fizz ($\mathrm{CO_2}$ is formed), but the colour does not change for a long time. Then, within a few drops, the colour flips to violet and then to bluish. Repeat with half as much vinegar: the number of drops needed for the colour change is halved.

So the number of drops measures how much acid was in the glass. This is a **titration**. In the laboratory we use a burette instead of the syringe, and an indicator or a pH electrode instead of the cabbage. Modern electrodes connect via Bluetooth to a phone or tablet, which draws the graph while the solution is being added. This is how electronics factories continuously check the acidic baths used to etch copper on printed circuit boards for phones. To understand what such a graph tells you, you need to know where the jump is, why it occurs and which dye reveals it.

## Razlaga

**Procedure.** We pipette an accurate volume of an acid solution of unknown concentration, the **analyte**, into a beaker. From the burette we add a solution of a base of accurately known concentration, the **titrant**. We measure the pH throughout. The graph of pH against the added volume of titrant is the **titration curve**.

**Example of a measurement.** A phone recorded the pH during the titration of $25.00\,\mathrm{mL}$ of HCl ($0.1000\,\mathrm{mol/L}$) with NaOH ($0.1000\,\mathrm{mol/L}$). You can check the values yourself: before the jump there is an excess of $\mathrm{H_3O^+}$, after it an excess of $\mathrm{OH^-}$, both in the total volume.

| $V(\mathrm{NaOH})$ [mL] | pH | change in pH |
|---|---|---|
| 0 | 1.00 | |
| 20.00 | 1.95 | $+0.95$ over 20 mL |
| 24.00 | 2.69 | $+0.74$ over 4 mL |
| 24.90 | 3.70 | $+1.01$ over 0.9 mL |
| 25.00 | 7.00 | $+3.30$ over 0.1 mL |
| 25.10 | 10.30 | $+3.30$ over 0.1 mL |
| 26.00 | 11.29 | $+0.99$ over 0.9 mL |
| 30.00 | 11.96 | $+0.67$ over 4 mL |

The last column tells you the essential point. The first $24\,\mathrm{mL}$ raise the pH by less than two units. Around $25\,\mathrm{mL}$, however, $0.2\,\mathrm{mL}$ (about four drops) raises the pH from $3.7$ to $10.3$. The curve is gentle, then almost vertical, then gentle again, like the letter S.

**Calculation for a strong acid.** Let $V_\mathrm{b}$ be the added volume of NaOH. Before the EP we have

$$c(\mathrm{H_3O^+}) = \frac{c_\mathrm{k}V_\mathrm{k} - c_\mathrm{b}V_\mathrm{b}}{V_\mathrm{k} + V_\mathrm{b}},$$

and after the EP $c(\mathrm{OH^-}) = \dfrac{c_\mathrm{b}V_\mathrm{b} - c_\mathrm{k}V_\mathrm{k}}{V_\mathrm{k} + V_\mathrm{b}}$. Both formulas hold if the resulting concentration is much greater than $10^{-7}\,\mathrm{mol/L}$; otherwise we must also take the autoprotolysis of water into account. Exactly at the EP, $\mathrm{H_3O^+}$ and $\mathrm{OH^-}$ are contributed by water alone, so there $\mathrm{pH} = 7$ at $25\,^\circ\mathrm{C}$.

:::premisli
Where would the jump be if we titrated the same acid with NaOH that is twice as concentrated ($0.2000\,\mathrm{mol/L}$)? Predict before you read on.
---
At $12.50\,\mathrm{mL}$. Each millilitre of titrant now brings twice as much $\mathrm{OH^-}$, while the amount of acid is the same, so half the volume is enough. The position of the jump measures the amount of acid, not the volume of base.
:::

**Equivalence point.** The jump lies where exactly as much base has been added as there was acid, according to the reaction equation. For a monoprotic acid with NaOH:

$$n(\text{acid}) = n(\mathrm{NaOH})$$
$$c_\mathrm{k} \cdot V_\mathrm{k} = c_\mathrm{b} \cdot V_\mathrm{b,EP}$$

This is the **equivalence point** (EP). Precisely: let the analyte A and the titrant T react according to the equation $\nu_\mathrm{A}\,\mathrm{A} + \nu_\mathrm{T}\,\mathrm{T} \rightarrow \text{products}$. The equivalence point is the point of the titration at which $\dfrac{n(\mathrm{T})}{\nu_\mathrm{T}} = \dfrac{n(\mathrm{A})}{\nu_\mathrm{A}}$ holds. For a monoprotic acid and NaOH, $\nu_\mathrm{A} = \nu_\mathrm{T} = 1$; for $\mathrm{H_2SO_4}$ with NaOH, however, $n(\mathrm{NaOH}) = 2\,n(\mathrm{H_2SO_4})$. From the volume of titrant at the EP we calculate the unknown concentration. The point at which we observe the colour change or the inflection on the curve is called the **end point**. A good method ensures that the end point coincides with the equivalence point as closely as possible.

**Weak acid.** Let us repeat the same titration, except that the beaker contains acetic acid ($0.1000\,\mathrm{mol/L}$, $\mathrm{p}K_\mathrm{a} = 4.76$):

| $V(\mathrm{NaOH})$ [mL] | pH (HCl) | pH ($\mathrm{CH_3COOH}$) |
|---|---|---|
| 0 | 1.00 | 2.88 |
| 12.50 (half-EP) | 1.48 | 4.76 |
| 24.00 | 2.69 | 6.14 |
| 25.00 (EP) | 7.00 | 8.73 |
| 26.00 | 11.29 | 11.29 |

There are three differences, but the volume at the EP is the same because the amount of acid is the same.

- **The start is higher**, because acetic acid is only partially protolysed. Let $c$ be the concentration of the weak acid and $x = c(\mathrm{H_3O^+})$. From $K_\mathrm{a} = \dfrac{x^2}{c - x}$ it follows that if the protolysed fraction is small ($x \ll c$, in practice $c/K_\mathrm{a} > 100$) and $K_\mathrm{a}c \gg K_\mathrm{w}$, then $c(\mathrm{H_3O^+}) \approx \sqrt{K_\mathrm{a}c}$. For acetic acid: $\sqrt{1.75 \cdot 10^{-5} \cdot 0.1000} \approx 1.32 \cdot 10^{-3}\,\mathrm{mol/L}$, $\mathrm{pH} \approx 2.88$.
- **The jump is shorter**, because before the EP the pH is held by the HA/A⁻ buffer. The Henderson–Hasselbalch equation $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log\dfrac{c(\mathrm{A^-})}{c(\mathrm{HA})}$ applies to it. *Derivation:* we take the logarithm of $K_\mathrm{a} = \dfrac{c(\mathrm{H_3O^+})\,c(\mathrm{A^-})}{c(\mathrm{HA})}$ and multiply by $-1$: $-\log c(\mathrm{H_3O^+}) = -\log K_\mathrm{a} + \log\dfrac{c(\mathrm{A^-})}{c(\mathrm{HA})}$. Here we insert the analytical concentrations, which is allowed only if both are much greater than $c(\mathrm{H_3O^+})$ and $c(\mathrm{OH^-})$: the equation holds in the middle of the curve, not at the start and not at the EP. After adding $V_\mathrm{b}$ we have $n(\mathrm{A^-}) = c_\mathrm{b}V_\mathrm{b}$ and $n(\mathrm{HA}) = c_\mathrm{k}V_\mathrm{k} - c_\mathrm{b}V_\mathrm{b}$; the total volume cancels in the ratio. At the half-equivalence point half of the acid has been converted to acetate, $c(\mathrm{HA}) = c(\mathrm{A^-})$, the logarithm is $0$ and $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$.
- **At the EP the pH is not $7$ but $8.73$**, because the beaker contains only sodium acetate, and acetate is a weak base. Its strength is described by the **base constant** $K_\mathrm{b} = \dfrac{c(\mathrm{HA})\,c(\mathrm{OH^-})}{c(\mathrm{A^-})}$ for the reaction $\mathrm{A^- + H_2O \rightleftharpoons HA + OH^-}$. *Theorem:* for a conjugate pair HA/A⁻, $K_\mathrm{a}K_\mathrm{b} = K_\mathrm{w}$ holds. *Proof:* $K_\mathrm{a}K_\mathrm{b} = \dfrac{c(\mathrm{H_3O^+})\,c(\mathrm{A^-})}{c(\mathrm{HA})} \cdot \dfrac{c(\mathrm{HA})\,c(\mathrm{OH^-})}{c(\mathrm{A^-})} = c(\mathrm{H_3O^+})\,c(\mathrm{OH^-}) = K_\mathrm{w}$. With the same approximation as at the start, $c(\mathrm{OH^-}) = \sqrt{K_\mathrm{b}\,c(\mathrm{A^-})}$; taking logarithms gives $\mathrm{pH} = 7 + \tfrac12\mathrm{p}K_\mathrm{a} + \tfrac12\log c(\mathrm{A^-})$ (at $25\,^\circ\mathrm{C}$). For $c(\mathrm{A^-}) = 0.0500\,\mathrm{mol/L}$: $\mathrm{pH} = 7 + 2.38 - 0.65 = 8.73$.

**Rule.** In the titration of a strong acid with a strong base, $\mathrm{pH} = 7$ at the EP. For a weak acid with a strong base $\mathrm{pH} > 7$, and for a weak base with a strong acid $\mathrm{pH} < 7$. The position of the EP (volume) depends only on the amount of analyte, whereas the height of the jump and its position on the pH scale depend on the strength of the acid or base and on the concentrations.

**Indicators.** An indicator is itself a weak acid whose acidic form $\mathrm{HIn}$ has a different colour from its basic form $\mathrm{In^-}$. The colour changes in the range of approximately $\mathrm{p}K_\mathrm{a}(\mathrm{HIn}) \pm 1$. *Justification:* by Henderson–Hasselbalch, $\mathrm{pH} = \mathrm{p}K_\mathrm{a}(\mathrm{HIn}) + \log\dfrac{c(\mathrm{In^-})}{c(\mathrm{HIn})}$; the eye sees the pure colour of one form when that form is in at least tenfold excess, i.e. at $\log\dfrac{c(\mathrm{In^-})}{c(\mathrm{HIn})} \leq -1$ or $\geq 1$. We choose an indicator whose range lies within the vertical part of the curve.

| Indicator | pH range | colour (acidic → basic) |
|---|---|---|
| methyl orange | 3.1–4.4 | red → yellow |
| methyl red | 4.4–6.2 | red → yellow |
| bromothymol blue | 6.0–7.6 | yellow → blue |
| phenolphthalein | 8.2–10.0 | colourless → pink |

For HCl the jump extends from $3.7$ to $10.3$, so all four are suitable (methyl orange only just). For acetic acid the jump does not begin until around $\mathrm{pH} \approx 7$, so only phenolphthalein is suitable. We add only a few drops: an indicator is an acid and it too consumes some titrant.

:::premisli
Why would methyl orange give a wrong result in the titration of acetic acid? Would the measured volume be too small or too large?
---
Too small. Methyl orange changes colour already at $\mathrm{pH} \approx 4$, which is before the half-equivalence point ($\mathrm{pH} = 4.76$ at $12.5\,\mathrm{mL}$). We would stop the titration when less than half of the acid had been neutralised.
:::

We always repeat a titration at least three times and report the result as a mean with a confidence interval, as in every quantitative analysis.

## Rešeni primeri

### Example 1: concentration of the acid in a bath

We take a sample from a fresh etching bath for printed circuit boards, dilute it and pipette out $20.00\,\mathrm{mL}$. We titrate with NaOH ($0.1000\,\mathrm{mol/L}$); at the colour change of phenolphthalein the volume used is $18.40\,\mathrm{mL}$. What is the concentration of HCl in the diluted sample?

**Podatki:** $V(\mathrm{HCl}) = 20.00\,\mathrm{mL}$, $c(\mathrm{NaOH}) = 0.1000\,\mathrm{mol/L}$, $V_\mathrm{EP}(\mathrm{NaOH}) = 18.40\,\mathrm{mL}$
**Iščemo:** $c(\mathrm{HCl})$

:::formula
$n(\mathrm{HCl}) = n(\mathrm{NaOH}) = c(\mathrm{NaOH}) \cdot V_\mathrm{EP}$, $\quad c(\mathrm{HCl}) = \dfrac{n(\mathrm{HCl})}{V(\mathrm{HCl})}$
:::

**Rešitev:**

1. Convert the volumes to litres: $18.40\,\mathrm{mL} = 0.01840\,\mathrm{L}$; $20.00\,\mathrm{mL} = 0.02000\,\mathrm{L}$.
2. Amount of NaOH: $0.1000 \cdot 0.01840 = 0.001840\,\mathrm{mol}$. There is the same amount of HCl, because they react in the ratio $1 : 1$.
3. $c(\mathrm{HCl}) = 0.001840 / 0.02000 = 0.09200\,\mathrm{mol/L}$.
4. Answer: the diluted sample contains $0.09200\,\mathrm{mol/L}$ of HCl (four significant figures, like the data).

### Example 2: pH before the equivalence point

To $25.00\,\mathrm{mL}$ of HCl ($0.1000\,\mathrm{mol/L}$) we add $20.00\,\mathrm{mL}$ of NaOH ($0.1000\,\mathrm{mol/L}$). What is the pH?

**Podatki:** $V(\mathrm{HCl}) = 25.00\,\mathrm{mL}$, $c(\mathrm{HCl}) = 0.1000\,\mathrm{mol/L}$, $V(\mathrm{NaOH}) = 20.00\,\mathrm{mL}$, $c(\mathrm{NaOH}) = 0.1000\,\mathrm{mol/L}$
**Iščemo:** pH of the mixture

:::formula
$c(\mathrm{H_3O^+}) = \dfrac{n(\mathrm{HCl}) - n(\mathrm{NaOH})}{V_\mathrm{total}}$, $\quad \mathrm{pH} = -\log c(\mathrm{H_3O^+})$
:::

**Rešitev:**

1. Initial amount of acid: $0.1000 \cdot 25.00 = 2.5\,\mathrm{mmol}$ (mol/L times mL gives mmol).
2. Base added: $0.1000 \cdot 20.00 = 2\,\mathrm{mmol}$; this much acid is neutralised.
3. What remains is $2.5 - 2 = 0.5\,\mathrm{mmol}$ of $\mathrm{H_3O^+}$ in $25.00 + 20.00 = 45\,\mathrm{mL}$.
4. $c(\mathrm{H_3O^+}) = 0.5 / 45 \approx 0.0111\,\mathrm{mol/L}$.
5. $\mathrm{pH} = -\log 0.0111 \approx 1.95$.
6. Answer: the pH is $1.95$. Although $80\,\%$ of the acid has already been neutralised, the solution is still strongly acidic, so the curve is gentle here.

### Example 3: vinegar, a phone and the choice of indicator

Vinegar for cleaning charging contacts is diluted, and $10.00\,\mathrm{mL}$ is titrated with NaOH ($0.1000\,\mathrm{mol/L}$). The curve on the phone shows the EP at $16.80\,\mathrm{mL}$. Calculate the concentration of acetic acid, the pH at the EP, and the pH $0.10\,\mathrm{mL}$ before the EP and $0.10\,\mathrm{mL}$ after it. On this basis choose an indicator for a repeat without the electrode and explain why methyl red ($4.4$–$6.2$) is not suitable. $K_\mathrm{a}(\mathrm{CH_3COOH}) = 1.75 \cdot 10^{-5}$, $K_\mathrm{w} = 1.0 \cdot 10^{-14}$.

**Podatki:** $V(\mathrm{vinegar}) = 10.00\,\mathrm{mL}$, $c(\mathrm{NaOH}) = 0.1000\,\mathrm{mol/L}$, $V_\mathrm{EP} = 16.80\,\mathrm{mL}$, $K_\mathrm{a} = 1.75 \cdot 10^{-5}$, $K_\mathrm{w} = 1.0 \cdot 10^{-14}$
**Iščemo:** $c(\mathrm{CH_3COOH})$, pH at the EP, pH at $16.70\,\mathrm{mL}$ and $16.90\,\mathrm{mL}$, indicator

:::formula
$c_\mathrm{k} = \dfrac{c_\mathrm{b} V_\mathrm{EP}}{V_\mathrm{k}}$; at the EP: $K_\mathrm{b} = \dfrac{K_\mathrm{w}}{K_\mathrm{a}}$, $c(\mathrm{OH^-}) = \sqrt{K_\mathrm{b} \cdot c(\mathrm{A^-})}$; before the EP: $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log\dfrac{n(\mathrm{A^-})}{n(\mathrm{HA})}$; after the EP: $c(\mathrm{OH^-}) = \dfrac{n_\text{excess}}{V_\mathrm{total}}$
:::

**Rešitev:**

1. Amount of acid: $0.1000 \cdot 16.80 = 1.68\,\mathrm{mmol}$, so $c = 1.68 / 10.00 = 0.1680\,\mathrm{mol/L}$.
2. At the EP all the acid has been converted to acetate: $1.68\,\mathrm{mmol}$ in $10.00 + 16.80 = 26.8\,\mathrm{mL}$, i.e. $c(\mathrm{A^-}) \approx 0.0627\,\mathrm{mol/L}$.
3. Acetate is a weak base: $K_\mathrm{b} = 1.0 \cdot 10^{-14} / 1.75 \cdot 10^{-5} \approx 5.71 \cdot 10^{-10}$.
4. $c(\mathrm{OH^-}) = \sqrt{5.71 \cdot 10^{-10} \cdot 0.0627} \approx 5.98 \cdot 10^{-6}\,\mathrm{mol/L}$, $\mathrm{pOH} \approx 5.22$.
5. $\mathrm{pH} = 14.00 - 5.22 = 8.78$.
6. At $16.70\,\mathrm{mL}$, $1.670\,\mathrm{mmol}$ of $\mathrm{OH^-}$ has been added: $1.670\,\mathrm{mmol}$ of $\mathrm{A^-}$ is formed and $0.010\,\mathrm{mmol}$ of HA remains. Both amounts are still much greater than that of $\mathrm{H_3O^+}$, so Henderson–Hasselbalch holds: $\mathrm{p}K_\mathrm{a} = -\log(1.75 \cdot 10^{-5}) \approx 4.76$, $\mathrm{pH} = 4.76 + \log\dfrac{1.670}{0.010} \approx 4.76 + 2.22 = 6.98$.
7. At $16.90\,\mathrm{mL}$ there is an excess of $0.010\,\mathrm{mmol}$ of $\mathrm{OH^-}$ in $26.90\,\mathrm{mL}$: $c(\mathrm{OH^-}) \approx 3.72 \cdot 10^{-4}\,\mathrm{mol/L}$, $\mathrm{pOH} \approx 3.43$, $\mathrm{pH} \approx 10.57$. The contribution of acetate to $\mathrm{OH^-}$ is negligible here (see step 4).
8. Answer: the diluted vinegar contains $0.1680\,\mathrm{mol/L}$ of acetic acid, the pH at the EP is $8.78$, and the jump extends from $6.98$ to $10.57$. The range of phenolphthalein ($8.2$–$10.0$) lies within the jump, so we choose phenolphthalein. Methyl red would change colour before $16.70\,\mathrm{mL}$, and the measured volume would be too small.

### Example 4: your turn

A phone recorded the titration curve of an unknown weak monoprotic acid with NaOH. The EP is at $22.0\,\mathrm{mL}$, and at $11.0\,\mathrm{mL}$ the pH is $4.20$. What is the acid constant $K_\mathrm{a}$?

**Podatki:** $V_\mathrm{EP} = 22.0\,\mathrm{mL}$, pH at $11.0\,\mathrm{mL}$ is $4.20$
**Iščemo:** $K_\mathrm{a}$

:::formula
at the half-equivalence point: $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$, $\quad K_\mathrm{a} = 10^{-\mathrm{p}K_\mathrm{a}}$
:::

**Rešitev:**

1. $11.0\,\mathrm{mL}$ is exactly half of $22.0\,\mathrm{mL}$, so we are at the half-equivalence point.
2. There $c(\mathrm{HA}) = c(\mathrm{A^-})$, so $\mathrm{p}K_\mathrm{a} = 4.20$.
3. Calculate $K_\mathrm{a}$ yourself, then check:

:::premisli
What is $K_\mathrm{a}$?
---
$K_\mathrm{a} = 10^{-4.20} \approx 6.3 \cdot 10^{-5}$. Benzoic acid has this value.
:::

## Pogoste napake

- **“At the equivalence point the pH is always 7.”** This is true only for a strong acid with a strong base. At the EP the beaker contains a salt; if its anion is a weak base (acetate), the pH is above $7$. Correction: think about what is in the beaker at the EP and calculate its pH.
- **“A weak acid uses up less base.”** A weak acid is indeed protolysed less, but the base keeps removing protons until all of it has reacted. For the same amount of acid the volume at the EP is the same. Only the shape of the curve differs.
- **The equivalence point and the end point are the same thing.** The EP is a calculated point (stoichiometry); the end point is what we observe. The wrong indicator separates the two and causes a systematic error. Correction: the indicator range must lie within the jump.
- **“More indicator, nicer colour.”** An indicator is an acid and consumes titrant. Correction: only two or three drops.
- **The pH at the half-equivalence point is half the pH at the EP.** At the half-equivalence point $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$ holds; this has nothing to do with the pH at the EP.

## Povzetek

- Titration curve: pH against the volume of titrant; S-shaped, with a jump at the EP.
- Equivalence point: $n(\text{acid}) = n(\text{base})$ according to the reaction equation; for $1:1$, $c_\mathrm{k} V_\mathrm{k} = c_\mathrm{b} V_\mathrm{b,EP}$ holds.
- pH at the EP: strong–strong $= 7$; weak acid with strong base $> 7$; weak base with strong acid $< 7$.
- At the half-equivalence point of a weak acid, $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$.
- Indicator: the transition range ($\approx \mathrm{p}K_\mathrm{a}(\mathrm{HIn}) \pm 1$) must lie within the jump of the curve; phenolphthalein for acetic acid, methyl red for ammonia.
- The end point is observed, the EP is calculated; a good method brings them close together.

## Za izpit

You must be able to state:

- the precise definition of the equivalence point ($n(\mathrm{T})/\nu_\mathrm{T} = n(\mathrm{A})/\nu_\mathrm{A}$) and how it differs from the end point;
- the derivation of $c(\mathrm{H_3O^+}) \approx \sqrt{K_\mathrm{a}c}$ with its conditions ($x \ll c$, $K_\mathrm{a}c \gg K_\mathrm{w}$);
- the derivation of the Henderson–Hasselbalch equation, when it holds, and the proof that $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$ at the half-equivalence point;
- the proof of $K_\mathrm{a}K_\mathrm{b} = K_\mathrm{w}$ and the derivation of the pH at the EP for a weak acid with a strong base;
- why an indicator changes colour in the range $\mathrm{p}K_\mathrm{a}(\mathrm{HIn}) \pm 1$ and how to choose it according to the jump.

### Task 1

$0.3050\,\mathrm{g}$ of an unknown monoprotic weak acid is dissolved in a little ethanol, made up with water to $50.00\,\mathrm{mL}$ and titrated with NaOH ($0.1000\,\mathrm{mol/L}$). The EP is at $25.00\,\mathrm{mL}$, and after the addition of $10.00\,\mathrm{mL}$ the pH electrode shows $4.02$. Calculate the molar mass of the acid, $K_\mathrm{a}$ and the pH at the EP, and choose an indicator. $K_\mathrm{w} = 1.0 \cdot 10^{-14}$.

**Rešitev:**

1. Amount of acid: $n = 0.1000 \cdot 25.00 = 2.500\,\mathrm{mmol}$, so $M = 305.0\,\mathrm{mg} / 2.500\,\mathrm{mmol} = 122.0\,\mathrm{g/mol}$.
2. At $10.00\,\mathrm{mL}$: $n(\mathrm{A^-}) = 0.1000 \cdot 10.00 = 1.000\,\mathrm{mmol}$, $n(\mathrm{HA}) = 2.500 - 1.000 = 1.500\,\mathrm{mmol}$.
3. Condition for Henderson–Hasselbalch: $c(\mathrm{HA}) = 1.500/60.00 = 0.0250\,\mathrm{mol/L}$, which is much more than $c(\mathrm{H_3O^+}) = 10^{-4.02} \approx 9.5 \cdot 10^{-5}\,\mathrm{mol/L}$, so the equation holds.
4. $\mathrm{p}K_\mathrm{a} = \mathrm{pH} - \log\dfrac{1.000}{1.500} = 4.02 + 0.18 = 4.20$, $K_\mathrm{a} = 10^{-4.20} \approx 6.3 \cdot 10^{-5}$.
5. At the EP there is $2.500\,\mathrm{mmol}$ of $\mathrm{A^-}$ in $50.00 + 25.00 = 75.00\,\mathrm{mL}$: $c(\mathrm{A^-}) = 0.03333\,\mathrm{mol/L}$.
6. $\mathrm{pH} = 7 + \tfrac12 \cdot 4.20 + \tfrac12\log 0.03333 = 7 + 2.10 - 0.74 = 8.36$.
7. Answer: $M = 122.0\,\mathrm{g/mol}$ (consistent with benzoic acid), $K_\mathrm{a} \approx 6.3 \cdot 10^{-5}$, the pH at the EP is $8.36$; phenolphthalein falls within the jump above $\mathrm{pH}\ 8$, so we choose it.

### Task 2

State the Henderson–Hasselbalch equation precisely, with its conditions of validity, and derive it. Prove that $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$ at the half-equivalence point of the titration of a weak acid with a strong base. Also derive $\mathrm{pH} = 7 + \tfrac12\mathrm{p}K_\mathrm{a} + \tfrac12\log c(\mathrm{A^-})$ for the EP and explain whether the Henderson–Hasselbalch equation holds at the start of the titration and at the EP.

**Rešitev:**

1. Let HA be a weak acid with constant $K_\mathrm{a}$: $\mathrm{HA + H_2O \rightleftharpoons H_3O^+ + A^-}$, $K_\mathrm{a} = \dfrac{c(\mathrm{H_3O^+})\,c(\mathrm{A^-})}{c(\mathrm{HA})}$ (equilibrium concentrations, dilute solution, constant temperature).
2. We express $c(\mathrm{H_3O^+}) = K_\mathrm{a}\dfrac{c(\mathrm{HA})}{c(\mathrm{A^-})}$, take logarithms and multiply by $-1$: $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log\dfrac{c(\mathrm{A^-})}{c(\mathrm{HA})}$.
3. Condition: we replace the equilibrium concentrations by the analytical ones (how much HA and A⁻ we prepared). This is allowed only if both are much greater than $c(\mathrm{H_3O^+})$ and $c(\mathrm{OH^-})$; otherwise the protolysis of HA or A⁻ changes the ratio appreciably.
4. Half-equivalence point: we have added $n(\mathrm{OH^-}) = \tfrac12 n_0(\mathrm{HA})$, so $n(\mathrm{A^-}) = n(\mathrm{HA}) = \tfrac12 n_0$. The ratio is $1$, $\log 1 = 0$ and $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$, provided the condition from step 3 is satisfied.
5. EP: the beaker contains only $\mathrm{A^-}$ with concentration $c$. $\mathrm{A^- + H_2O \rightleftharpoons HA + OH^-}$, $K_\mathrm{b} = K_\mathrm{w}/K_\mathrm{a}$ (because $K_\mathrm{a}K_\mathrm{b} = c(\mathrm{H_3O^+})\,c(\mathrm{OH^-})$). $c(\mathrm{HA}) \approx c(\mathrm{OH^-}) = y$ is formed, and if $y \ll c$ and $K_\mathrm{b}c \gg K_\mathrm{w}$ (so that $\mathrm{OH^-}$ from water is negligible), then $K_\mathrm{b} \approx y^2/c$, i.e. $y = \sqrt{K_\mathrm{w}c/K_\mathrm{a}}$.
6. $\mathrm{pOH} = \tfrac12(\mathrm{p}K_\mathrm{w} - \mathrm{p}K_\mathrm{a} - \log c) = 7 - \tfrac12\mathrm{p}K_\mathrm{a} - \tfrac12\log c$ at $\mathrm{p}K_\mathrm{w} = 14$, so $\mathrm{pH} = 14 - \mathrm{pOH} = 7 + \tfrac12\mathrm{p}K_\mathrm{a} + \tfrac12\log c$.
7. At the start $c(\mathrm{A^-}) = 0$ (the logarithm tends to $-\infty$), and at the EP $c(\mathrm{HA}) = 0$ (it tends to $+\infty$). At both points the condition from step 3 is violated.
8. Answer: the Henderson–Hasselbalch equation holds only in the buffer region between the start and the EP. At the start we calculate $\sqrt{K_\mathrm{a}c}$, and at the EP $\mathrm{pH} = 7 + \tfrac12\mathrm{p}K_\mathrm{a} + \tfrac12\log c(\mathrm{A^-})$.

## Drugače: Korak za korakom s številkami

How to calculate the pH at any point of the titration of a weak acid HA with NaOH ($25.00\,\mathrm{mL}$, both $0.1000\,\mathrm{mol/L}$, $\mathrm{p}K_\mathrm{a} = 4.76$):

1. **Start** ($0\,\mathrm{mL}$): only the weak acid, $c(\mathrm{H_3O^+}) = \sqrt{K_\mathrm{a} c}$, $\mathrm{pH} \approx 2.88$.
2. **Before the EP** (e.g. $20.00\,\mathrm{mL}$): the buffer HA/A⁻. $2\,\mathrm{mmol}$ of A⁻ has formed and $0.5\,\mathrm{mmol}$ of HA remains. $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log\dfrac{2}{0.5} \approx 4.76 + 0.60 = 5.36$.
3. **Half-equivalence point** ($12.50\,\mathrm{mL}$): ratio $1$, $\log 1 = 0$, $\mathrm{pH} = 4.76$.
4. **EP** ($25.00\,\mathrm{mL}$): only A⁻ ($0.05\,\mathrm{mol/L}$), you calculate as for a weak base, $\mathrm{pH} \approx 8.73$.
5. **After the EP** ($26.00\,\mathrm{mL}$): the excess OH⁻ decides, $0.1\,\mathrm{mmol}$ in $51\,\mathrm{mL}$, $\mathrm{pH} \approx 11.29$, the same as for HCl.

In every region you first ask: what is in the beaker? Only then do you choose the formula.

## Drugače: Kot zgodba

Imagine that the beaker is a hall full of protons that would like to leave. Hydroxide ions arrive from the burette; each takes one proton away and becomes water with it.

As long as there are many protons, nobody notices a few hundred leaving: the pH barely moves. But when only a handful are left, every new hydroxide takes away a large part of those remaining. When the last one has gone, the new hydroxides have nobody to leave with and stay in the hall. In an instant the atmosphere turns from acidic to basic. That is the jump.

In acetic acid the protons are shy: most of them stay bound to molecules, so the hall is less acidic at the start. The hydroxides have to tear them off the molecules, but they take away exactly as many as before. When the last one has gone, acetate ions remain in the hall; they themselves borrow a few protons from water and leave some OH⁻ behind. That is why at the EP the hall already smells faintly of base, and the pH is around $8.7$.

The indicator is a guard at the door who changes uniform at a particular acidity. If you put him in the wrong place, he will announce the end too early or too late.

## Drugače: Uporaba v stroki

- **Standardisation.** NaOH is not a primary standard: it is hygroscopic and binds $\mathrm{CO_2}$ from the air. Its concentration is therefore determined by titrating accurately weighed potassium hydrogen phthalate, which is stable, pure and has a large molar mass.
- **Automatic titrators** in control laboratories add titrant in portions and find the EP as the maximum of the derivative $\Delta\mathrm{pH}/\Delta V$, i.e. the inflection of the curve, without an indicator.
- **The Kjeldahl method** for proteins in food: nitrogen is converted to $\mathrm{NH_4^+}$, $\mathrm{NH_3}$ is liberated with a base, distilled into boric acid and titrated with HCl. At the EP there is ammonium ion, so the indicator lies in the acidic range.
- **The acid value** of oils and biodiesel (mg of KOH per gram of sample) is determined by titration with KOH in alcohol.
- **Weak bases in medicines** (amines) are titrated in anhydrous acetic acid with perchloric acid, because in water the jump is not high enough.

## Preveri se

? Which sequence of pH values (at $0$, half-EP, EP and shortly after the EP) corresponds to the titration of acetic acid with NaOH?
- $1.0 \to 1.5 \to 7.0 \to 11.3$
~ This is the curve of a strong acid: a low start and pH $7$ at the EP.
+ $2.9 \to 4.8 \to 8.7 \to 11.3$
- $2.9 \to 4.8 \to 7.0 \to 11.3$
~ At the EP the beaker contains acetate, which is a weak base, so the pH is not $7$.
- $11.3 \to 8.7 \to 4.8 \to 2.9$
~ This would be the titration of a base with an acid; when NaOH is added, the pH rises.
> A weak acid starts higher (partial protolysis), at the half-equivalence point $\mathrm{pH} = \mathrm{p}K_\mathrm{a} = 4.76$, at the EP the pH is above $7$, and after the EP the excess OH⁻ decides.

? You have $10\,\mathrm{mL}$ of an acid with a concentration of approximately $0.5\,\mathrm{mol/L}$ and NaOH with a concentration of $0.1\,\mathrm{mol/L}$. Approximately how much titrant will you use?
- about $2\,\mathrm{mL}$
~ You inverted the ratio of the concentrations; the titrant is more dilute, so you need more of it, not less.
- about $10\,\mathrm{mL}$
~ Equal volumes apply only if the concentrations are equal.
+ about $50\,\mathrm{mL}$
> $V_\mathrm{b} = c_\mathrm{k} V_\mathrm{k} / c_\mathrm{b} = 0.5 \cdot 10 / 0.1 = 50\,\mathrm{mL}$. It makes sense to dilute the sample so that no more than one burette is used.

? Why is the pH at the equivalence point higher than $7$ in the titration of a weak acid with a strong base?
- Because at the EP there is still some NaOH in excess.
~ There is no excess at the EP; we have added exactly the equivalent amount of base.
+ Because the conjugate base of the weak acid remains in the beaker and forms OH⁻ with water.
- Because a weak acid uses up more base than a strong one.
~ For the same amount of acid the consumption of base is the same; only the shape of the curve differs.
> For example, acetate reacts with water: $\mathrm{CH_3COO^-} + \mathrm{H_2O} \rightleftharpoons \mathrm{CH_3COOH} + \mathrm{OH^-}$, so the solution is slightly basic.

? At the half-equivalence point of the titration of an unknown weak acid the phone shows $\mathrm{pH} = 3.75$. What is $K_\mathrm{a}$?
- $K_\mathrm{a} = 3.75$
~ $3.75$ is $\mathrm{p}K_\mathrm{a}$, a logarithmic value, not the constant itself.
- $K_\mathrm{a} = 10^{-7.5}$
~ You doubled the pH at the half-equivalence point; at the half-equivalence point simply $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$.
+ $K_\mathrm{a} \approx 1.8 \cdot 10^{-4}$
> At the half-equivalence point $c(\mathrm{HA}) = c(\mathrm{A^-})$, so $\mathrm{p}K_\mathrm{a} = 3.75$ and $K_\mathrm{a} = 10^{-3.75} \approx 1.8 \cdot 10^{-4}$ (formic acid).

? A cleaner for glass and screens contains ammonia (a weak base). You titrate it with HCl; at the EP $\mathrm{pH} \approx 5.3$. Which indicator do you choose?
- phenolphthalein ($8.2$–$10.0$)
~ Phenolphthalein suits a weak acid with a strong base; here the solution at the EP is one of $\mathrm{NH_4^+}$, which is acidic.
+ methyl red ($4.4$–$6.2$)
- bromothymol blue ($6.0$–$7.6$)
~ This choice rests on the assumption that the pH at the EP is $7$; for a weak base the pH at the EP is below $7$.
> At the EP there is ammonium ion, a weak acid, so the pH is around $5.3$. This lies within the range of methyl red.

:::simboli
\mathrm{pH} | pH of the solution | \mathrm{pH} = -\log c(\mathrm{H_3O^+}) | – | at the half-equivalence point of a weak acid pH = pKₐ
n | amount of substance | | mol | at the EP: n(acid) = n(base) according to the reaction equation
c | amount concentration | | mol/L
V | volume | | mL
c_\mathrm{k} | concentration of the acid | c_\mathrm{k} = \dfrac{c_\mathrm{b} V_\mathrm{EP}}{V_\mathrm{k}} | mol/L
V_\mathrm{k} | volume of the acid titrated | | mL
c_\mathrm{b} | concentration of the base (titrant) | | mol/L
V_\mathrm{b,EP} | volume of base up to the equivalence point | | mL
V_\mathrm{EP} | volume of titrant at the equivalence point | | mL
V_\mathrm{total} | total volume of the solution in the beaker | | mL | volume of the acid + titrant added
K_\mathrm{a} | acid constant | K_\mathrm{a} = 10^{-\mathrm{p}K_\mathrm{a}} | mol/L | acetic acid: 1.75 · 10⁻⁵
\mathrm{p}K_\mathrm{a} | negative logarithm of the acid constant | \mathrm{p}K_\mathrm{a} = -\log K_\mathrm{a} | – | acetic acid: 4.76
K_\mathrm{b} | base constant | K_\mathrm{b} = \dfrac{K_\mathrm{w}}{K_\mathrm{a}} | mol/L | for the conjugate base, e.g. acetate
K_\mathrm{w} | ionic product of water | | mol^2/L^2 | 1.0 · 10⁻¹⁴ at 25 °C
:::
