---
izvirnik: 71081e1f9f95
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First a puzzle, with no theory yet. On the table stand two small bottles with the same label: $0.10\,\mathrm{mol/L}$. One contains hydrochloric acid (HCl), the other ethanoic acid (acetic acid). For HCl the pH sensor shows $1.00$, for ethanoic acid $2.87$. Then you dilute each solution 10 times. For HCl the sensor now shows $2.00$.

What does it show for ethanoic acid: $3.87$; $3.37$ or again $2.87$? Write down your prediction. You will find the answer in the explanation.

The same questions are solved in electronics factories. The glass for phone screens is given a matt finish, and the layers of silicon dioxide on chips are etched, with solutions of hydrofluoric acid (HF). The etching rate depends on the pH. It has to stay within a narrow band, even though the acid is being used up during the work. This job is done by a buffer. That is why competitions expect you to be able to calculate the pH of a weak acid, the pH of a buffer and every point of a titration curve.

## Razlaga

**1. A strong acid behaves like a reaction that goes to completion.** In stoichiometry you learned that the limiting reactant is used up completely. A strong acid in water behaves in the same way: $\mathrm{HCl + H_2O \rightarrow H_3O^+ + Cl^-}$. Every molecule gives up a proton, so the concentration of oxonium ions is simply equal to the concentration of the acid.

$$\mathrm{pH} = -\log [\mathrm{H_3O^+}]$$

For HCl with concentration $0.10\,\mathrm{mol/L}$ we have $\mathrm{pH} = 1.00$. HBr, HI, $\mathrm{HNO_3}$, $\mathrm{HClO_4}$ and the first stage of $\mathrm{H_2SO_4}$ are also strong.

**2. A weak acid stops at equilibrium.** In ethanoic acid only a small fraction of the molecules give up a proton: $\mathrm{CH_3COOH + H_2O \rightleftharpoons H_3O^+ + CH_3COO^-}$. In general we denote an acid by HA, and its **conjugate base** (what is left after it gives up the proton) by $\mathrm{A^-}$. The equilibrium constant of this process is called the **acid dissociation constant**:

$$K_\mathrm{a} = \frac{[\mathrm{H_3O^+}][\mathrm{A^-}]}{[\mathrm{HA}]}$$

Water is not in the expression because it is in very large excess. A larger $K_\mathrm{a}$ means a stronger acid. Because the values are very small, we often use $\mathrm{p}K_\mathrm{a}$; a smaller $\mathrm{p}K_\mathrm{a}$ means a stronger acid.

$$\mathrm{p}K_\mathrm{a} = -\log K_\mathrm{a}$$

We calculate with the table you already know. At the start there is $c$ of acid and no ions. Of the acid, $x$ dissociates, forming $x$ of $\mathrm{H_3O^+}$ ions and $x$ of $\mathrm{A^-}$ ions. At equilibrium $K_\mathrm{a} = \dfrac{x^2}{c - x}$ holds. When $x$ is less than $5\,\%$ of $c$, we may write $c - x \approx c$ and get the approximation:

$$[\mathrm{H_3O^+}] \approx \sqrt{K_\mathrm{a} \cdot c}$$

For ethanoic acid ($K_\mathrm{a} = 1.8 \cdot 10^{-5}$, $\mathrm{p}K_\mathrm{a} = 4.74$) with concentration $0.10\,\mathrm{mol/L}$ we have $[\mathrm{H_3O^+}] \approx 1.3 \cdot 10^{-3}\,\mathrm{mol/L}$ and $\mathrm{pH} \approx 2.87$. Only $1.3\,\%$ of the molecules are dissociated. This fraction is called the **degree of dissociation** $\alpha = \dfrac{x}{c}$.

| | HCl | $\mathrm{CH_3COOH}$ |
|---|---|---|
| dissociation | complete | $1.3\,\%$ |
| $[\mathrm{H_3O^+}]$ at $0.10\,\mathrm{mol/L}$ | $0.10\,\mathrm{mol/L}$ | $1.3 \cdot 10^{-3}\,\mathrm{mol/L}$ |
| pH at $0.10\,\mathrm{mol/L}$ | $1.00$ | $2.87$ |
| pH at $0.010\,\mathrm{mol/L}$ | $2.00$ | $3.37$ |

:::premisli
The answer to the puzzle is $3.37$. Why does the pH of ethanoic acid rise by only $0.50$ when it is diluted 10 times, while the pH of HCl rises by a full $1$?
---
For a weak acid $[\mathrm{H_3O^+}] \approx \sqrt{K_\mathrm{a} \cdot c}$. If $c$ is 10 times smaller, $[\mathrm{H_3O^+}]$ is only $\sqrt{10} \approx 3.16$ times smaller, and the pH increases by $\log 3.16 \approx 0.50$. On dilution the equilibrium shifts to the right: a larger fraction of the molecules dissociates ($\alpha$ rises from $1.3\,\%$ to $4.2\,\%$) and partly replaces the lost ions.
:::

**3. Bases and conjugate pairs.** A weak base B accepts a proton from water: $\mathrm{B + H_2O \rightleftharpoons BH^+ + OH^-}$; its constant is $K_\mathrm{b}$. For an acid and its conjugate base there is a simple relationship, in which $K_\mathrm{w} = [\mathrm{H_3O^+}][\mathrm{OH^-}]$ is the **ionic product of water**:

$$K_\mathrm{a} \cdot K_\mathrm{b} = K_\mathrm{w}$$

At $25\,\mathrm{°C}$ we have $K_\mathrm{w} = 1.0 \cdot 10^{-14}$. With the notation $\mathrm{pOH} = -\log [\mathrm{OH^-}]$ it follows from this that $\mathrm{pH} + \mathrm{pOH} = 14.00$. The ethanoate (acetate) ion is therefore a weak base with $K_\mathrm{b} = \dfrac{1.0 \cdot 10^{-14}}{1.8 \cdot 10^{-5}} \approx 5.6 \cdot 10^{-10}$. This will matter in titration.

**4. A buffer versus pure water.** To $1.0\,\mathrm{L}$ of water add $0.010\,\mathrm{mol}$ of HCl: the pH drops from $7.00$ to $2.00$. Add the same amount to $1.0\,\mathrm{L}$ of a solution that contains $0.10\,\mathrm{mol}$ of $\mathrm{CH_3COOH}$ and $0.10\,\mathrm{mol}$ of $\mathrm{CH_3COO^-}$. Here the oxonium ions do not stay free. The ethanoate catches them: $\mathrm{CH_3COO^- + H_3O^+ \rightarrow CH_3COOH + H_2O}$. The reaction goes to completion, with HCl as the limiting reactant. What remains is $0.11\,\mathrm{mol}$ of acid and $0.09\,\mathrm{mol}$ of ethanoate.

A mixture of a weak acid and its conjugate base is called a **buffer**. The acid part catches added $\mathrm{OH^-}$, the base part catches added $\mathrm{H_3O^+}$. If we solve the expression for $K_\mathrm{a}$ for $[\mathrm{H_3O^+}]$ and take logarithms, we get the Henderson–Hasselbalch equation:

$$\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log \frac{n(\mathrm{A^-})}{n(\mathrm{HA})}$$

Because both substances are in the same volume, you can use concentrations instead of amounts. For our buffer: before the addition $\mathrm{pH} = 4.74$, and after it $\mathrm{pH} = 4.74 + \log \frac{0.09}{0.11} \approx 4.65$. The change is $0.09$ instead of $5$ units. A buffer works well in the range $\mathrm{p}K_\mathrm{a} \pm 1$. When one of the components is used up, its capacity is exhausted.

:::premisli
You dilute a buffer with $\mathrm{pH} = 4.74$ with water from $1\,\mathrm{L}$ to $10\,\mathrm{L}$. Predict how the pH changes.
---
Almost nothing changes. Both amounts stay the same, the ratio $\frac{n(\mathrm{A^-})}{n(\mathrm{HA})}$ is still $1$, so the pH is again $4.74$. For a weak acid without the base, such a dilution would raise the pH by $0.5$. Only at very large dilutions do the dissociation of the acid and the ions from water begin to matter.
:::

**5. The titration curve: strong acid versus weak acid.** In a titration we add a base of known concentration to the acid drop by drop and measure the pH. The **equivalence point** is the moment when exactly as much base has been added as there was acid. The picture shows the curves for $25.0\,\mathrm{mL}$ of acid with concentration $0.100\,\mathrm{mol/L}$, titrated with NaOH of the same concentration.

:::risba graf
opis: Two titration curves: 25.0 mL of acid with concentration 0.100 mol/L is titrated with NaOH with concentration 0.100 mol/L. Horizontal axis: volume of NaOH added from 0 to 50 mL. Vertical axis: pH from 0 to 14. The dashed curve for HCl starts at pH 1.00, rises slowly and at 25 mL jumps vertically through pH 7. The thick solid curve for ethanoic acid starts at a pH of about 2.9, has pH 4.74 at 12.5 mL and pH 8.72 at 25 mL. From about 26 mL onwards the curves overlap and approach pH 12.5.
x: 0 .. 50 | 5 | V(NaOH) / mL
y: 0 .. 14 | 2 | pH
črta: 0; 1,00 -> 2; 1,07 -> 4; 1,14 -> 6; 1,21 -> 8; 1,29 -> 10; 1,37 -> 12,5; 1,48 -> 15; 1,60 -> 18; 1,79 -> 20; 1,95 -> 22; 2,19 -> 23; 2,38 -> 24; 2,69 -> 24,5; 3,00 -> 24,9; 3,70 -> 25; 7,00 -> 25,1; 10,30 -> 25,5; 11,00 -> 26; 11,29 -> 27; 11,59 -> 28; 11,75 -> 30; 11,96 -> 35; 12,22 -> 40; 12,36 -> 45; 12,46 -> 50; 12,52 | oranžna črtkano
črta: 0; 2,88 -> 2; 3,70 -> 4; 4,03 -> 6; 4,25 -> 8; 4,42 -> 10; 4,57 -> 12,5; 4,74 -> 15; 4,92 -> 18; 5,16 -> 20; 5,35 -> 22; 5,61 -> 23; 5,81 -> 24; 6,13 -> 24,5; 6,44 -> 24,9; 7,14 -> 25; 8,72 -> 25,1; 10,30 -> 25,5; 11,00 -> 26; 11,29 -> 27; 11,59 -> 28; 11,75 -> 30; 11,96 -> 35; 12,22 -> 40; 12,36 -> 45; 12,46 -> 50; 12,52 | modra debelo
točka: 12,5; 4,74 | pH = pK_a | nad levo
točka: 25; 8,72 | 8,72 | levo
točka: 25; 7 | 7,00 | desno
napis: 7; 6,2 | ethanoic acid | sredina
napis: 9; 0,5 | HCl | sredina
:::

You can explain the differences between the curves with everything above:

- **Start.** HCl has $\mathrm{pH} = 1.00$, ethanoic acid about $2.9$, because it is weak.
- **Buffer region.** With ethanoic acid, NaOH converts the acid into ethanoate, so a buffer forms and the curve is gently sloping. At half-neutralisation ($12.5\,\mathrm{mL}$) $n(\mathrm{A^-})$ and $n(\mathrm{HA})$ are equal, so $\mathrm{pH} = \mathrm{p}K_\mathrm{a} = 4.74$. This means that you can read $\mathrm{p}K_\mathrm{a}$ from the curve.
- **Equivalence point.** With HCl only NaCl remains, $\mathrm{pH} = 7.00$. With ethanoic acid what remains is ethanoate with concentration $0.0500\,\mathrm{mol/L}$ (the volume has doubled). Ethanoate is a weak base: $[\mathrm{OH^-}] = \sqrt{5.6 \cdot 10^{-10} \cdot 0.0500} \approx 5.3 \cdot 10^{-6}\,\mathrm{mol/L}$, $\mathrm{pOH} \approx 5.28$ and $\mathrm{pH} \approx 8.72$. That is why for this titration we choose an indicator that changes colour above pH 8 (phenolphthalein).
- **After the equivalence point.** The pH is determined by the excess NaOH, so the curves overlap.

## Rešeni primeri

### Example 1 (easier): the pH of an HF solution

Matt glass for screens is etched with dilute hydrofluoric acid. Calculate the pH of an HF solution with concentration $0.10\,\mathrm{mol/L}$ and compare it with HCl of the same concentration. $K_\mathrm{a}(\mathrm{HF}) = 6.8 \cdot 10^{-4}$.

**Podatki:** $c(\mathrm{HF}) = 0.10\,\mathrm{mol/L}$, $K_\mathrm{a} = 6.8 \cdot 10^{-4}$, for comparison $c(\mathrm{HCl}) = 0.10\,\mathrm{mol/L}$
**Iščemo:** the pH of the HF solution

:::formula
$K_\mathrm{a} = \dfrac{x^2}{c - x}$ and $\mathrm{pH} = -\log x$, where $x = [\mathrm{H_3O^+}]$
:::

**Rešitev:**

1. First we try the approximation: $x \approx \sqrt{6.8 \cdot 10^{-4} \cdot 0.10} \approx 8.2 \cdot 10^{-3}$, that is, $8.2 \cdot 10^{-3}\,\mathrm{mol/L}$. This is $8.2\,\%$ of $c$, more than $5\,\%$, so here the approximation is not accurate enough.
2. We multiply the equation by $c - x$ and rearrange it into a quadratic: $x^2 + 6.8 \cdot 10^{-4}\,x - 6.8 \cdot 10^{-5} = 0$.
3. The discriminant is $D = (6.8 \cdot 10^{-4})^2 + 4 \cdot 6.8 \cdot 10^{-5} \approx 2.72 \cdot 10^{-4}$.
4. The positive solution (a negative concentration makes no sense):

$$x = \frac{-6.8 \cdot 10^{-4} + \sqrt{2.72 \cdot 10^{-4}}}{2} \approx 7.9 \cdot 10^{-3}$$

5. $\mathrm{pH} = -\log (7.9 \cdot 10^{-3}) \approx 2.10$, because $[\mathrm{H_3O^+}] \approx 7.9 \cdot 10^{-3}\,\mathrm{mol/L}$.
6. Answer: the HF solution has $\mathrm{pH} = 2.10$, while HCl of the same concentration has $1.00$. In HF there are about 13 times fewer oxonium ions, and $7.9\,\%$ of the molecules are dissociated.

### Example 2: a buffer in an etching bath

A buffered etching solution for chips contains, in $1.00\,\mathrm{L}$ of solution, $0.50\,\mathrm{mol}$ of HF and $1.00\,\mathrm{mol}$ of ammonium fluoride $\mathrm{NH_4F}$ (the source of $\mathrm{F^-}$ ions). $\mathrm{p}K_\mathrm{a}(\mathrm{HF}) = 3.17$. What is the pH of the solution? What is the pH when $0.10\,\mathrm{mol}$ of HCl gets into it (the volume does not change)? What would the same amount of HCl do in $1.00\,\mathrm{L}$ of water?

**Podatki:** $V = 1.00\,\mathrm{L}$, $n(\mathrm{HF}) = 0.50\,\mathrm{mol}$, $n(\mathrm{F^-}) = 1.00\,\mathrm{mol}$, $\mathrm{p}K_\mathrm{a} = 3.17$, $n(\mathrm{HCl}) = 0.10\,\mathrm{mol}$
**Iščemo:** the pH before and after the addition of HCl; the pH of water with the same addition

:::formula
$\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log \dfrac{n(\mathrm{F^-})}{n(\mathrm{HF})}$
:::

**Rešitev:**

1. Before the addition: $\mathrm{pH} = 3.17 + \log \frac{1.00}{0.50} \approx 3.47$.
2. HCl first reacts with the base part of the buffer, to completion: $\mathrm{F^- + H_3O^+ \rightarrow HF + H_2O}$. HCl is the limiting reactant.
3. The new amounts: $n(\mathrm{F^-}) = 1.00 - 0.10 = 0.90$ and $n(\mathrm{HF}) = 0.50 + 0.10 = 0.60$, both in moles.
4. After the addition: $\mathrm{pH} = 3.17 + \log \frac{0.90}{0.60} \approx 3.35$.
5. In water all the HCl remains: $[\mathrm{H_3O^+}] = 0.10\,\mathrm{mol/L}$, $\mathrm{pH} = 1.00$.
6. Answer: the bath has $\mathrm{pH} = 3.47$, and after the addition of HCl $3.35$; the pH changes by only $0.12$. In water the same addition would lower the pH from $7.00$ to $1.00$.

### Example 3 (harder): a bath with a chosen pH

To deposit nickel on the contacts of a charging port, an ethanoate (acetate) buffer with $\mathrm{pH} = 4.50$ is needed. You have $1.00\,\mathrm{L}$ of ethanoic acid with concentration $0.200\,\mathrm{mol/L}$ and solid NaOH. How many grams of NaOH must you dissolve in the acid? The volume does not change.

**Podatki:** $V = 1.00\,\mathrm{L}$, $c(\mathrm{CH_3COOH}) = 0.200\,\mathrm{mol/L}$, desired $\mathrm{pH} = 4.50$, $\mathrm{p}K_\mathrm{a} = 4.74$, $M(\mathrm{NaOH}) = 40.00\,\mathrm{g/mol}$
**Iščemo:** the mass $m(\mathrm{NaOH})$

:::formula
$\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log \dfrac{n(\mathrm{A^-})}{n(\mathrm{HA})}$, then $m = n \cdot M$
:::

**Rešitev:**

1. The question is reversed: we know the pH and are looking for the ratio. $\log \frac{n(\mathrm{A^-})}{n(\mathrm{HA})} = 4.50 - 4.74 = -0.24$.
2. The ratio is $10^{-0.24} \approx 0.575$.
3. We make the buffer by partial neutralisation. Each mole of NaOH converts a mole of acid into ethanoate: $\mathrm{CH_3COOH + OH^- \rightarrow CH_3COO^- + H_2O}$. If we add $y$ moles of NaOH, then $n(\mathrm{A^-}) = y$ and $n(\mathrm{HA}) = 0.200 - y$.
4. So $\dfrac{y}{0.200 - y} = 0.575$. Calculate $y$ and the mass of NaOH yourself, then check.

:::premisli
What is $y$ and how many grams of NaOH do you need?
---
$y = 0.575 \cdot (0.200 - y)$, so $1.575\,y = 0.115$ and $y \approx 0.0730\,\mathrm{mol}$. The mass: $m = 0.0730 \cdot 40.00 = 2.92$, that is, $2.92\,\mathrm{g}$ of NaOH. Check: $4.74 + \log \frac{0.0730}{0.127} \approx 4.50$.
:::

## Pogoste napake

- **“A weak acid has $[\mathrm{H_3O^+}] = c$.”** You conclude this if you treat a weak acid as a strong one. Only a small fraction of the molecules dissociates, so you need $K_\mathrm{a}$. Ethanoic acid $0.10\,\mathrm{mol/L}$ does not have pH $1.00$, but $2.87$.
- **The approximation without a check.** $\sqrt{K_\mathrm{a} \cdot c}$ holds only if $x$ is less than $5\,\%$ of $c$. For HF $0.10\,\mathrm{mol/L}$ this is not true, so you solve the quadratic equation.
- **Added acid straight into the Henderson–Hasselbalch equation.** You must not simply add the HCl to the acid or substitute it as $[\mathrm{H_3O^+}]$. First carry out the reaction with the conjugate base (as with a limiting reactant), and only then substitute the new amounts.
- **“At the equivalence point the pH is always 7.”** This holds only for a strong acid and a strong base. With a weak acid, its conjugate base remains at the equivalence point, so the pH is above 7. pH = $\mathrm{p}K_\mathrm{a}$ marks half-neutralisation, not the equivalence point.
- **“A buffer is neutral” or “a buffer can take anything”.** The pH of a buffer is close to $\mathrm{p}K_\mathrm{a}$ and can be acidic or basic. When one component is used up, the buffer no longer works.

## Povzetek

- A strong acid dissociates completely: $[\mathrm{H_3O^+}] = c$, $\mathrm{pH} = -\log c$.
- A weak acid is at equilibrium with the constant $K_\mathrm{a}$; $[\mathrm{H_3O^+}] \approx \sqrt{K_\mathrm{a} \cdot c}$ if less than $5\,\%$ is dissociated, otherwise the quadratic equation. On 10-fold dilution the pH rises by only $0.5$.
- For a conjugate pair, $K_\mathrm{a} \cdot K_\mathrm{b} = K_\mathrm{w} = 1.0 \cdot 10^{-14}$.
- A buffer is a mixture of a weak acid and its conjugate base: $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log \frac{n(\mathrm{A^-})}{n(\mathrm{HA})}$. First add or subtract the added strong acid or base stoichiometrically.
- Titration of a weak acid with NaOH: at half-neutralisation $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$, at the equivalence point the pH is above 7 (you calculate it with $K_\mathrm{b}$ of the conjugate base).

## Drugače: Na sliki

The bars show the buffer from the explanation before and after the addition of $0.010\,\mathrm{mol}$ of HCl.

:::risba stolpci
opis: Four bars, amounts in moles. Before the addition of HCl: CH₃COOH 0.10 mol and CH₃COO⁻ 0.10 mol. After the addition of 0.010 mol of HCl: CH₃COOH 0.11 mol and CH₃COO⁻ 0.09 mol.
os: n / mol
korak: 0,02
stolpec: HA before | 0,10
stolpec: A⁻ before | 0,10
stolpec: HA after | 0,11
stolpec: A⁻ after | 0,09
:::

The added oxonium ions do not stay in the solution. Each converts one ethanoate ion into a molecule of acid. So one bar grows a little and the other shrinks a little. The pH depends only on the ratio of the bars, $\frac{0.09}{0.11} \approx 0.82$, and this is still close to $1$. The buffer “breaks down” only when one of the bars is almost empty.

You can also read the titration curve as a picture of these bars. At the start there is only the HA bar, at $12.5\,\mathrm{mL}$ the bars are equal ($\mathrm{pH} = \mathrm{p}K_\mathrm{a}$), and at the equivalence point only the $\mathrm{A^-}$ bar is left.

## Drugače: Iz vsakdanjega življenja

Your blood is a buffer. Carbonic acid and hydrogencarbonate ions keep the pH of blood at $7.4$. When your muscles release acids during a run, hydrogencarbonate catches them, and you breathe out the $\mathrm{CO_2}$ that forms. That is why the pH of blood hardly changes even though quite a lot of acid is produced.

A pH sensor in a laboratory or in a smart aquarium works in a similar way: it is calibrated with buffers of pH $4.01$ and $7.00$. If a drop of the previous solution, for example a base, stays on the sensor, the pH of the buffer hardly changes. With the same drop, dilute HCl of the same pH would show a noticeably different value.

Vinegar contains a weak acid. That is why you can eat it in a salad, but not hydrochloric acid of the same concentration.

## Preveri se

? Which statement is correct?
- A weak acid always has a higher pH than a strong acid, regardless of concentration.
~ The pH also depends on the concentration. Ethanoic acid $0.10\,\mathrm{mol/L}$ has pH $2.87$, but HCl $1.0 \cdot 10^{-4}\,\mathrm{mol/L}$ has pH $4.00$.
+ $K_\mathrm{a}$ is constant at constant temperature, while the degree of dissociation increases with dilution.
- A larger $K_\mathrm{a}$ means a weaker acid.
~ The other way round: a larger $K_\mathrm{a}$ means more ions at equilibrium, so a stronger acid. A weaker acid has a larger $\mathrm{p}K_\mathrm{a}$.
- In a solution of a strong acid there is an equilibrium in which about half of the molecules are dissociated.
~ A strong acid dissociates completely, so $[\mathrm{H_3O^+}] = c$. An equilibrium with partial dissociation is typical of weak acids.
> $K_\mathrm{a}$ is an equilibrium constant and does not change on dilution. The fraction of dissociated molecules $\alpha$, however, increases: for ethanoic acid from $1.3\,\%$ ($0.10\,\mathrm{mol/L}$) to $4.2\,\%$ ($0.010\,\mathrm{mol/L}$).

? Find the mistake in the solution. Problem: $1.0\,\mathrm{L}$ of a buffer contains $0.10\,\mathrm{mol}$ of $\mathrm{CH_3COOH}$ and $0.10\,\mathrm{mol}$ of $\mathrm{CH_3COO^-}$ ($\mathrm{p}K_\mathrm{a} = 4.74$). We add $0.020\,\mathrm{mol}$ of NaOH. What is the pH?
Solution: (1) Before the addition $\mathrm{pH} = 4.74 + \log 1 = 4.74$. (2) NaOH is a strong base, so $[\mathrm{OH^-}] = 0.020\,\mathrm{mol/L}$. (3) $\mathrm{pOH} = 1.70$, so $\mathrm{pH} = 12.30$.
- The mistake is in step (1): before the addition the pH is not equal to $\mathrm{p}K_\mathrm{a}$.
~ Step (1) is correct: with equal amounts of acid and base $\log 1 = 0$ and $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$.
+ The mistake is in step (2): NaOH first reacts with the acid in the buffer, so $\mathrm{OH^-}$ does not stay free.
- The mistake is in step (3): from $\mathrm{pOH} = 1.70$ it follows that $\mathrm{pH} = 1.70$.
~ Step (3) is written correctly, $\mathrm{pH} = 14.00 - \mathrm{pOH}$. What is wrong is the input value from step (2).
> $\mathrm{CH_3COOH + OH^- \rightarrow CH_3COO^- + H_2O}$: what remains is $0.08\,\mathrm{mol}$ of acid and $0.12\,\mathrm{mol}$ of ethanoate, $\mathrm{pH} = 4.74 + \log \frac{0.12}{0.08} \approx 4.92$. The buffer has caught almost all of the change.

? A pH sensor in a laboratory is calibrated with a buffer of pH $4.01$, not with an HCl solution of concentration $1.0 \cdot 10^{-4}\,\mathrm{mol/L}$, which has pH $4.00$. Why?
- Because HCl, as a strong acid, always shows pH 0.
~ The pH of a strong acid is $-\log c$. At $1.0 \cdot 10^{-4}\,\mathrm{mol/L}$ this is $4.00$, not $0$.
+ Because the pH of the buffer hardly changes with traces of acid or base left on the sensor or in the container, while the pH of such dilute HCl changes noticeably.
- Because the buffer is neutral and therefore does not damage the sensor.
~ A buffer is not necessarily neutral: this one has pH $4.01$. Its pH is close to the $\mathrm{p}K_\mathrm{a}$ of the chosen acid.
> An HCl solution of pH $4.00$ contains very few $\mathrm{H_3O^+}$ ions, so any impurity shifts it. A buffer has an acid part and a base part in reserve, which catch the added ions, so its pH is stable.

? We titrate $25.0\,\mathrm{mL}$ of ethanoic acid with concentration $0.100\,\mathrm{mol/L}$ ($\mathrm{p}K_\mathrm{a} = 4.74$) with NaOH with concentration $0.100\,\mathrm{mol/L}$. What is the pH when we have added $15.0\,\mathrm{mL}$ of NaOH?
= 4.92 | 0.02
~ 4.56 | You turned the ratio upside down. The base is in the numerator: $\log \frac{n(\mathrm{A^-})}{n(\mathrm{HA})} = \log \frac{1.5}{1.0}$.
~ 4.74 | This is the pH at half-neutralisation ($12.5\,\mathrm{mL}$). At $15.0\,\mathrm{mL}$ there is more ethanoate than acid.
~ 12.57 | The NaOH did not stay free: it reacted with ethanoic acid and a buffer formed.
> $n(\mathrm{HA})_0 = 2.50\,\mathrm{mmol}$, $n(\mathrm{OH^-}) = 1.50\,\mathrm{mmol}$. What remains is $1.00\,\mathrm{mmol}$ of acid, and $1.50\,\mathrm{mmol}$ of ethanoate forms. $\mathrm{pH} = 4.74 + \log 1.5 \approx 4.92$.

? The picture shows the titration curves of two weak acids A and B. Both have a concentration of $0.100\,\mathrm{mol/L}$ and a volume of $25.0\,\mathrm{mL}$, and we titrate them with NaOH with concentration $0.100\,\mathrm{mol/L}$. Compare the acids. Which statement is correct?
:::risba graf
opis: Titration curves of two weak acids, horizontal axis volume of NaOH from 0 to 50 mL, vertical axis pH from 0 to 14. The solid curve A starts at pH 2.5, has pH 4.0 at 12.5 mL and pH 8.35 at 25 mL. The dashed curve B starts at pH 4.0, has pH 7.0 at 12.5 mL and pH 9.85 at 25 mL. After 26 mL the curves overlap.
x: 0 .. 50 | 5 | V(NaOH) / mL
y: 0 .. 14 | 2 | pH
črta: 0; 2,51 -> 2; 3,00 -> 5; 3,41 -> 8; 3,68 -> 12,5; 4,00 -> 17; 4,33 -> 20; 4,60 -> 22; 4,87 -> 24; 5,38 -> 24,5; 5,69 -> 25; 8,35 -> 25,5; 11,00 -> 26; 11,29 -> 28; 11,75 -> 30; 11,96 -> 35; 12,22 -> 40; 12,36 -> 45; 12,46 -> 50; 12,52 | modra debelo
črta: 0; 4,00 -> 2; 5,94 -> 5; 6,40 -> 8; 6,67 -> 12,5; 7,00 -> 17; 7,33 -> 20; 7,60 -> 22; 7,87 -> 24; 8,38 -> 24,5; 8,69 -> 25; 9,85 -> 25,5; 11,00 -> 26; 11,29 -> 28; 11,75 -> 30; 11,96 -> 35; 12,22 -> 40; 12,36 -> 45; 12,46 -> 50; 12,52 | oranžna črtkano
točka: 12,5; 4 | A | pod
točka: 12,5; 7 | B | nad
:::
- Acid B is stronger because its curve has higher pH values.
~ A higher pH at the start means fewer $\mathrm{H_3O^+}$ ions, so a weaker acid.
+ $K_\mathrm{a}$ of acid B is approximately $1 \cdot 10^{-7}$, because at $12.5\,\mathrm{mL}$ its pH is $7.0$.
- At the equivalence point both acids have pH 7, because they used up the same amount of NaOH.
~ Only the volume of NaOH at the equivalence point is the same ($25\,\mathrm{mL}$). The pH is above 7 and is higher for the weaker acid B ($9.85$ versus $8.35$).
- Acid A has $\mathrm{p}K_\mathrm{a} = 2.5$, because its curve starts at pH $2.5$.
~ The initial pH is not $\mathrm{p}K_\mathrm{a}$. You read $\mathrm{p}K_\mathrm{a}$ at half-neutralisation: for A this is $4.0$.
> At half-neutralisation $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$. For B $\mathrm{p}K_\mathrm{a} = 7.0$, so $K_\mathrm{a} = 10^{-7}$; for A $K_\mathrm{a} = 10^{-4}$. A is stronger and B is weaker, so B has a higher initial pH and a higher pH at the equivalence point.

<<RACUN
vrednost: sqrt(1.8e-5*0.10) | 0.00134
vrednost: -log(0.00134, 10) | 2.87
vrednost: -log(sqrt(1.8e-5*0.010), 10) | 3.37
vrednost: sqrt(6.8e-4*0.10) | 0.0082
vrednost: (6.8e-4)^2+4*6.8e-5 | 2.72e-4
resi: x^2+6.8e-4*x-6.8e-5=0 | x | 0.00791, -0.00859
vrednost: -log(0.0079, 10) | 2.10
vrednost: 3.17+log(1.00/0.50, 10) | 3.47
vrednost: 3.17+log(0.90/0.60, 10) | 3.35
vrednost: 4.74+log(0.09/0.11, 10) | 4.65
vrednost: 10^(4.50-4.74) | 0.575
resi: y/(0.200-y)=0.575 | y | 0.0730
vrednost: 0.0730*40.00 | 2.92
vrednost: 1.0e-14/1.8e-5 | 5.6e-10
vrednost: sqrt(5.6e-10*0.0500) | 5.3e-6
vrednost: 14+log(sqrt(5.56e-10*0.0500), 10) | 8.72
vrednost: sqrt(1.8e-5*0.010)/0.010 | 0.042
vrednost: 4.74+log(1.00/1.50, 10) | 4.56
vrednost: 4.74+log(1.50/1.00, 10) | 4.92
kemija: CH3COOH + OH- -> CH3COO- + H2O
kemija: F- + H3O+ -> HF + H2O
>>

:::simboli
\mathrm{pH} | pH | \mathrm{pH} = -\log [\mathrm{H_3O^+}] | – |
K_\mathrm{a} | acid dissociation constant | K_\mathrm{a} = \frac{[\mathrm{H_3O^+}][\mathrm{A^-}]}{[\mathrm{HA}]} | – | a larger $K_\mathrm{a}$ means a stronger acid
\mathrm{p}K_\mathrm{a} | negative logarithm of the acid dissociation constant | \mathrm{p}K_\mathrm{a} = -\log K_\mathrm{a} | – | a smaller $\mathrm{p}K_\mathrm{a}$ means a stronger acid
c | initial concentration of the acid | | mol/L |
K_\mathrm{b} | base dissociation constant | K_\mathrm{b} = \frac{K_\mathrm{w}}{K_\mathrm{a}} | – |
K_\mathrm{w} | ionic product of water | | – | $1.0 \cdot 10^{-14}$ at $25\,\mathrm{°C}$
x | equilibrium concentration of oxonium ions | x = [\mathrm{H_3O^+}] | mol/L |
m | mass of NaOH | m = n \cdot M | g |
n | amount of substance | | mol |
\alpha | degree of dissociation | \alpha = \frac{x}{c} | – | the fraction of acid molecules that give up a proton
M | molar mass | | g/mol |
:::
