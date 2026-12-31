---
izvirnik: 47ca4a549dc5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a lab session on water hardness a fellow student declares: “The formation constant of the calcium complex with EDTA is enormous, $10^{10.65}$. The buffer at $\mathrm{pH}\ 10$ is just tradition; you can titrate at any pH you like.” It sounds convincing. By the end of the lesson you will be able to calculate why she is wrong.

Rainwater contains almost no dissolved salts. As it seeps through karst terrain, it dissolves limestone ($\mathrm{CaCO_3}$) and dolomite ($\mathrm{CaMg(CO_3)_2}$). The water that flows from a spring therefore contains $\mathrm{Ca^{2+}}$ and $\mathrm{Mg^{2+}}$ ions. The same water forms stalactites and stalagmites, and limescale in water heaters. How many of these ions there are in a litre is determined by **complexometry**: a titration in which the titrant forms a complex with the metal ion.

## Razlaga

**1. Complex.** A metal ion has empty orbitals and accepts electron pairs. A molecule or ion that donates an electron pair is a **ligand**. A **complex** is formed, for example $\mathrm{Cu^{2+}} + 4\,\mathrm{NH_3} \rightleftharpoons \mathrm{[Cu(NH_3)_4]^{2+}}$ (a deep blue solution). Ammonia binds through a single atom; such a ligand is **monodentate**.

*Preizkus:* which species is the electron-pair donor in $\mathrm{[Cu(NH_3)_4]^{2+}}$? *(The nitrogen in $\mathrm{NH_3}$.)*

**2. Formation constant.** The equilibrium $\mathrm{M} + \mathrm{L} \rightleftharpoons \mathrm{ML}$ is described by the **formation constant**

$$K_f = \frac{[\mathrm{ML}]}{[\mathrm{M}]\,[\mathrm{L}]}$$

The expression contains equilibrium concentrations at constant temperature (in dilute solutions, in place of activities); charges are omitted. A larger $K_f$ means that more of the metal is bound at equilibrium. Because the values are enormous, we quote $\log K_f$. Ligands such as $\mathrm{NH_3}$ bind stepwise: the step $\mathrm{ML}_{i-1} + \mathrm{L} \rightleftharpoons \mathrm{ML}_i$ has the **stepwise constant** $K_i = \dfrac{[\mathrm{ML}_i]}{[\mathrm{ML}_{i-1}][\mathrm{L}]}$, while the whole process $\mathrm{M} + n\,\mathrm{L} \rightleftharpoons \mathrm{ML}_n$ has the **overall constant** $\beta_n = \dfrac{[\mathrm{ML}_n]}{[\mathrm{M}][\mathrm{L}]^n}$.

*Claim:* $\beta_n = K_1 K_2 \cdots K_n$. *Proof:* in the product $\dfrac{[\mathrm{ML}]}{[\mathrm{M}][\mathrm{L}]} \cdot \dfrac{[\mathrm{ML_2}]}{[\mathrm{ML}][\mathrm{L}]} \cdots \dfrac{[\mathrm{ML}_n]}{[\mathrm{ML}_{n-1}][\mathrm{L}]}$ the intermediate species cancel, leaving $\dfrac{[\mathrm{ML}_n]}{[\mathrm{M}][\mathrm{L}]^n} = \beta_n$. Therefore $\log\beta_n = \log K_1 + \cdots + \log K_n$.

*Preizkus:* $K_1 = 10^4$, $K_2 = 10^3$. What is $\log \beta_2$? *(7: the logarithms add up.)*

:::premisli
Copper ions could be titrated with ammonia, since $\beta_4$ for $\mathrm{[Cu(NH_3)_4]^{2+}}$ is around $10^{13}$. Predict what the titration curve would look like and why this does not work in practice.
---
Because the four ligands bind stepwise with similar constants. The solution contains $\mathrm{CuNH_3^{2+}}$, $\mathrm{Cu(NH_3)_2^{2+}}$ … at the same time, and there is no single equivalence point with a sharp jump.
:::

**3. EDTA.** Ethylenediaminetetraacetic acid has six atoms that bind to a metal (two nitrogens and four carboxylate oxygens). It is therefore a **hexadentate** ligand: it grips the ion from all sides like a pair of pincers; such a complex is called a **chelate**. Its fully deprotonated anion is denoted by $\mathrm{Y^{4-}}$. Because the whole ligand binds at once, **EDTA always reacts with a metal ion in the ratio 1 : 1**, regardless of the charge of the ion:

$$\mathrm{Ca^{2+} + Y^{4-} \rightleftharpoons CaY^{2-}} \qquad \mathrm{Al^{3+} + Y^{4-} \rightleftharpoons AlY^{-}}$$

One step means one sharp jump. The titration therefore gives simply: $n(\mathrm{M}) = n(\mathrm{EDTA})$.

*Preizkus:* how many mol of EDTA does $1\ \mathrm{mol}$ of $\mathrm{Fe^{3+}}$ use up? *(1 mol.)*

**4. EDTA is an acid.** We write it as $\mathrm{H_4Y}$ with $\mathrm{p}K_a$ values $2.00$; $2.69$; $6.13$; $10.37$. Only the fully deprotonated form $\mathrm{Y^{4-}}$ binds the metal. Its fraction among all the forms of unbound EDTA is

$$\alpha_{\mathrm{Y^{4-}}} = \frac{[\mathrm{Y^{4-}}]}{[\mathrm{EDTA}]'}, \qquad [\mathrm{EDTA}]' = [\mathrm{H_4Y}] + [\mathrm{H_3Y^-}] + [\mathrm{H_2Y^{2-}}] + [\mathrm{HY^{3-}}] + [\mathrm{Y^{4-}}]$$

*Derivation:* the acid constants of EDTA are denoted by $K_1, \ldots, K_4$ (these are not the stepwise formation constants from above; $\mathrm{p}K_4 = 10.37$). They give $[\mathrm{HY^{3-}}] = \dfrac{[\mathrm{H^+}][\mathrm{Y^{4-}}]}{K_4}$, $[\mathrm{H_2Y^{2-}}] = \dfrac{[\mathrm{H^+}]^2[\mathrm{Y^{4-}}]}{K_3K_4}$ and so on. We insert these into the sum, $[\mathrm{Y^{4-}}]$ cancels, and after multiplying by $K_1K_2K_3K_4$ we obtain the expression in the section “In more detail”. The fraction depends only on the pH:

| pH | $\alpha_{\mathrm{Y^{4-}}}$ | $\log \alpha_{\mathrm{Y^{4-}}}$ |
|---|---|---|
| 6 | $1.8 \cdot 10^{-5}$ | $-4.74$ |
| 8 | $4.2 \cdot 10^{-3}$ | $-2.38$ |
| 10 | $0.30$ | $-0.52$ |
| 12 | $0.98$ | $-0.01$ |

Protons compete with the metal for the ligand. The more acidic the solution, the less $\mathrm{Y^{4-}}$ is available.

*Preizkus:* at which pH in the table is almost all the EDTA in the form $\mathrm{Y^{4-}}$? *(At 12.)*

**5. Conditional constant.** At a chosen pH we combine the strength of the complex ($K_f$) and the fraction of free $\mathrm{Y^{4-}}$ ($\alpha_{\mathrm{Y^{4-}}}$) into the **conditional formation constant**

$$K'_f = \alpha_{\mathrm{Y^{4-}}} \cdot K_f \qquad \log K'_f = \log K_f + \log \alpha_{\mathrm{Y^{4-}}}$$

*Derivation:* we insert $[\mathrm{Y^{4-}}] = \alpha_{\mathrm{Y^{4-}}}[\mathrm{EDTA}]'$ into $K_f$ and obtain $\dfrac{[\mathrm{MY}]}{[\mathrm{M}][\mathrm{EDTA}]'} = \alpha_{\mathrm{Y^{4-}}}K_f = K'_f$. The conditional constant is constant only as long as the pH is constant, which is why we titrate in a buffer.

**Condition for a titration.** At the equivalence point we have added an amount of EDTA equal to that of the metal, and the complex dissociates in the ratio $1 : 1$, so $[\mathrm{M}] = [\mathrm{EDTA}]'$; almost all the metal, however, is bound, $[\mathrm{MY}] \approx c$. We insert this into $K'_f$: $K'_f = c/[\mathrm{M}]^2$, i.e. $[\mathrm{M}] = \sqrt{c/K'_f}$. If we require that at most $0.1\ \%$ of the metal remains free, we must have $\dfrac{[\mathrm{M}]}{c} = \dfrac{1}{\sqrt{c\,K'_f}} \leq 10^{-3}$, i.e.
$$\log(c\,K'_f) \geq 6.$$
For solutions with $c \approx 0.01\ \mathrm{mol/L}$ this means approximately $\log K'_f \geq 8$.

:::premisli
For $\mathrm{MgY^{2-}}$, $\log K_f = 8.79$. Predict whether the titration of magnesium at $\mathrm{pH}\ 8$ is still usable.
---
It is not: $\log K'_f = 8.79 - 2.38 = 6.41$, which is below the limit of 8. At $\mathrm{pH}\ 10$ we have $8.79 - 0.52 = 8.27$ and the titration succeeds. A weaker complex needs a more basic solution.
:::

*Preizkus:* why do we not simply titrate at $\mathrm{pH}\ 13$? *(From the chapter on solubility: $\mathrm{Mg(OH)_2}$ precipitates, and EDTA cannot reach it.)*

**6. Indicator.** The end point is shown by a **metal indicator**, a dye that forms a coloured complex with the metal. At $\mathrm{pH}\ 10$ eriochrome black T (EBT) is blue when free and wine red when bound to magnesium. At the start the solution is red. EDTA first binds the free ions, and just before the equivalence point it also tears the metal out of its complex with the indicator. The solution turns blue. This works only if the complex of the metal with the indicator is **weaker** than its complex with EDTA.

**7. Water hardness.** At $\mathrm{pH}\ 10$ ($\mathrm{NH_3/NH_4Cl}$ buffer, EBT indicator) EDTA titrates **Ca and Mg together**: we obtain the total hardness. At a $\mathrm{pH}$ of around 12.5, $\mathrm{Mg^{2+}}$ precipitates as the hydroxide, and with an indicator for calcium (e.g. murexide) we titrate **only Ca**. Magnesium is obtained by difference.

## Rešeni primeri

### Example 1: total hardness of a karst spring

A sample of spring water with a volume of $50.00\ \mathrm{mL}$ is buffered to $\mathrm{pH}\ 10$, EBT is added and it is titrated with an EDTA solution of concentration $0.01000\ \mathrm{mol/L}$. The colour changes from red to blue at $14.60\ \mathrm{mL}$. What is the total concentration of $\mathrm{Ca^{2+}}$ and $\mathrm{Mg^{2+}}$?

**Podatki:** $V(\text{sample}) = 50.00\ \mathrm{mL}$, $c(\mathrm{EDTA}) = 0.01000\ \mathrm{mol/L}$, $V(\mathrm{EDTA}) = 14.60\ \mathrm{mL}$, $\mathrm{pH}\ 10$
**Iščemo:** $c(\mathrm{Ca^{2+}} + \mathrm{Mg^{2+}})$

:::formula
$n(\mathrm{M}) = n(\mathrm{EDTA}) = c(\mathrm{EDTA}) \cdot V(\mathrm{EDTA})$, $\quad c(\mathrm{M}) = \dfrac{n(\mathrm{M})}{V(\text{sample})}$
:::

**Rešitev:**

1. Amount of EDTA: $0.01000 \cdot 14.60 = 0.1460$, i.e. $0.1460\ \mathrm{mmol}$ (mol/L times mL gives mmol).
2. The ratio is 1 : 1, so the sample contains $0.1460\ \mathrm{mmol}$ of Ca and Mg ions together.
3. Concentration: $\dfrac{0.1460}{50.00} = 0.002920$, i.e. $0.002920\ \mathrm{mol/L}$.
4. Answer: the total concentration of calcium and magnesium is $2.920\ \mathrm{mmol/L}$; water this hard is typical of karst springs.

### Example 2: was the fellow student right?

Is the titration of calcium with EDTA usable at $\mathrm{pH}\ 6$ and at $\mathrm{pH}\ 10$? Take $\log K'_f \geq 8$ as the limit.

**Podatki:** $\log K_f(\mathrm{CaY^{2-}}) = 10.65$, $\log \alpha_{\mathrm{Y^{4-}}}(\mathrm{pH}\ 6) = -4.74$, $\log \alpha_{\mathrm{Y^{4-}}}(\mathrm{pH}\ 10) = -0.52$, limit $\log K'_f \geq 8$
**Iščemo:** $\log K'_f$ at both pH values and a decision

:::formula
$\log K'_f = \log K_f + \log \alpha_{\mathrm{Y^{4-}}}$
:::

**Rešitev:**

1. At $\mathrm{pH}\ 10$: $10.65 - 0.52 = 10.13$. This is above the limit, because almost a third of the EDTA is free $\mathrm{Y^{4-}}$.
2. At $\mathrm{pH}\ 6$: $10.65 - 4.74 = 5.91$. Protons occupy almost all the ligand, so the effective constant is more than ten thousand times smaller.
3. Comparison: $10.13 - 5.91 = 4.22$, so the conditional constants differ by more than four orders of magnitude.
4. Answer: at $\mathrm{pH}\ 10$ the titration is sharp, at $\mathrm{pH}\ 6$ it is not. The fellow student was wrong because she looked at $K_f$ instead of $K'_f$.

### Example 3: calcium and magnesium from two titrations

After a long dry spell we take a sample from a spring below a dolomite plateau. Two samples of $100.0\ \mathrm{mL}$ each are titrated with EDTA of concentration $0.01000\ \mathrm{mol/L}$. At $\mathrm{pH}\ 10$ (EBT) we use $18.40\ \mathrm{mL}$, and at $\mathrm{pH}\ 12.5$ (murexide) $13.10\ \mathrm{mL}$. What are the mass concentrations of calcium and magnesium in mg/L? Use the solubility product to check whether at $\mathrm{pH}\ 12.5$ less than $0.1\ \%$ of the magnesium really remained in solution, so that the second titration does not include it.

**Podatki:** $V(\text{sample}) = 100.0\ \mathrm{mL}$, $c(\mathrm{EDTA}) = 0.01000\ \mathrm{mol/L}$, $V_{10} = 18.40\ \mathrm{mL}$, $V_{12.5} = 13.10\ \mathrm{mL}$, $M(\mathrm{Ca}) = 40.08\ \mathrm{g/mol}$, $M(\mathrm{Mg}) = 24.31\ \mathrm{g/mol}$, $K_{sp}(\mathrm{Mg(OH)_2}) = 5.6 \cdot 10^{-12}$, $\mathrm{p}K_w = 14.00$
**Iščemo:** $\gamma(\mathrm{Ca})$, $\gamma(\mathrm{Mg})$ and the fraction of unprecipitated Mg at $\mathrm{pH}\ 12.5$

:::formula
$c(\mathrm{Ca}+\mathrm{Mg}) = \dfrac{c(\mathrm{EDTA})\, V_{10}}{V(\text{sample})}$, $\quad c(\mathrm{Ca}) = \dfrac{c(\mathrm{EDTA})\, V_{12.5}}{V(\text{sample})}$, $\quad c(\mathrm{Mg}) = c(\mathrm{Ca}+\mathrm{Mg}) - c(\mathrm{Ca})$, $\quad \gamma = c \cdot M$, $\quad [\mathrm{Mg^{2+}}] = \dfrac{K_{sp}}{[\mathrm{OH^-}]^2}$
:::

**Rešitev:**

1. Together: $0.01000 \cdot 18.40 = 0.1840$, i.e. $0.1840\ \mathrm{mmol}$ in $0.1000\ \mathrm{L}$, which is $1.840\ \mathrm{mmol/L}$.
2. At $\mathrm{pH}\ 12.5$ magnesium has precipitated, so the second titration includes only calcium: $0.01000 \cdot 13.10 = 0.1310$, i.e. $1.310\ \mathrm{mmol/L}$.
3. Calcium in mg/L: $1.310 \cdot 40.08 \approx 52.50$, i.e. $\gamma(\mathrm{Ca}) \approx 52.50\ \mathrm{mg/L}$.
4. Magnesium by difference: $1.840 - 1.310 = 0.530$, i.e. $0.530\ \mathrm{mmol/L}$.
5. $\gamma(\mathrm{Mg}) = 0.530 \cdot 24.31 \approx 12.9$, i.e. $12.9\ \mathrm{mg/L}$. The difference has only three significant figures because we subtracted.
6. At $\mathrm{pH}\ 12.5$, $\mathrm{pOH} = 14.00 - 12.5 = 1.5$ and $[\mathrm{OH^-}]^2 = 10^{-3.0} = 1.0 \cdot 10^{-3}$. At most $[\mathrm{Mg^{2+}}] = 5.6 \cdot 10^{-12} / 1.0 \cdot 10^{-3} = 5.6 \cdot 10^{-9}\ \mathrm{mol/L}$ can remain in solution.
7. Fraction of unprecipitated magnesium: $5.6 \cdot 10^{-9} / 5.30 \cdot 10^{-4} \approx 1.1 \cdot 10^{-5}$, i.e. $0.001\ \%$, which is far below $0.1\ \%$.
8. Answer: the water contains $52.50\ \mathrm{mg/L}$ of calcium and $12.9\ \mathrm{mg/L}$ of magnesium; at $\mathrm{pH}\ 12.5$ only about $0.001\ \%$ of the magnesium is in solution, so the second titration really does include only calcium.

## Pogoste napake

- **Ratio according to charge.** “$\mathrm{Al^{3+}}$ has a triple charge, so it uses up three EDTA.” Wrong, because one EDTA ion wraps around one metal ion regardless of the charge. Correction: with EDTA always $n(\mathrm{M}) = n(\mathrm{EDTA})$.
- **Large $K_f$, so the pH does not matter.** This is how the fellow student reasoned. $K_f$ applies only to $\mathrm{Y^{4-}}$, of which there is very little in acidic solution. Correction: always calculate $\log K'_f = \log K_f + \log \alpha_{\mathrm{Y^{4-}}}$.
- **Dividing by $\alpha$.** “$K'_f = K_f / \alpha$”, which would mean that the complex forms more easily in acidic solution. Because $\alpha < 1$, the conditional constant must be smaller than $K_f$. Correction: multiply by $\alpha_{\mathrm{Y^{4-}}}$.
- **The indicator must bind as strongly as possible.** If the indicator holds the metal more strongly than EDTA does, the titrant does not tear it away and the colour does not change. Correction: the complex with the indicator must be weaker than the complex with EDTA.
- **At pH 10 only calcium is titrated.** At $\mathrm{pH}\ 10$ EBT and EDTA include both ions. Correction: pH 10 gives the total hardness, pH around 12.5 only calcium.

## Povzetek

- A complex is formed when a ligand donates electron pairs to a metal ion; $K_f = \dfrac{[\mathrm{ML}]}{[\mathrm{M}][\mathrm{L}]}$, and for stepwise binding $\beta_n = K_1 K_2 \cdots K_n$.
- EDTA is a hexadentate (chelating) ligand; it always reacts with a metal 1 : 1 in one step: $n(\mathrm{M}) = n(\mathrm{EDTA})$.
- Only $\mathrm{Y^{4-}}$ binds the metal; the conditional constant $\log K'_f = \log K_f + \log \alpha_{\mathrm{Y^{4-}}}$ must be approximately at least 8.
- A metal indicator (EBT) must bind the metal more weakly than EDTA; at $\mathrm{pH}\ 10$ it changes from wine red to blue.
- Water hardness: at $\mathrm{pH}\ 10$ Ca + Mg, at $\mathrm{pH} \approx 12.5$ only Ca (Mg precipitates); Mg by difference.

## Za izpit

You must be able to state:

- the definitions of the formation constant, the stepwise constants and the overall constant, and the proof that $\beta_n = K_1K_2\cdots K_n$;
- why EDTA reacts with a metal ion $1 : 1$ in one step and what a chelate is;
- the definitions of $\alpha_{\mathrm{Y^{4-}}}$ and of the conditional constant, and the derivation of $K'_f = \alpha_{\mathrm{Y^{4-}}}K_f$;
- the derivation of $[\mathrm{M}] = \sqrt{c/K'_f}$ at the equivalence point and of the condition $\log(c\,K'_f) \geq 6$;
- the condition for a metal indicator and the procedure for Ca and Mg from two titrations.

### Task 1

$50.00\ \mathrm{mL}$ of a $\mathrm{Ca^{2+}}$ solution ($0.01000\ \mathrm{mol/L}$) is titrated with EDTA ($0.01000\ \mathrm{mol/L}$) in a buffer. Given: $\log K_f(\mathrm{CaY^{2-}}) = 10.65$, $\mathrm{p}K_a$ of EDTA $2.00$; $2.69$; $6.13$; $10.37$. (a) Show that in the range of about $\mathrm{pH}\ 8$ to $9$, $\log\alpha_{\mathrm{Y^{4-}}} \approx \mathrm{pH} - \mathrm{p}K_4$. (b) Calculate the lowest pH at which at most $0.1\ \%$ of the calcium remains free at the equivalence point. (c) Calculate pCa at the equivalence point at this pH and compare it with that at $\mathrm{pH}\ 10$ ($\log\alpha_{\mathrm{Y^{4-}}} = -0.52$).

**Rešitev:**

1. We divide the numerator and denominator of the expression for $\alpha_{\mathrm{Y^{4-}}}$ by $K_1K_2K_3$: $\alpha = \dfrac{K_4}{\frac{[\mathrm{H^+}]^4}{K_1K_2K_3} + \frac{[\mathrm{H^+}]^3}{K_2K_3} + \frac{[\mathrm{H^+}]^2}{K_3} + [\mathrm{H^+}] + K_4}$.
2. At $\mathrm{pH}\ 8$, $[\mathrm{H^+}]/K_3 = 10^{-8}/10^{-6.13} \approx 0.013$ and $K_4/[\mathrm{H^+}] = 10^{-10.37}/10^{-8} \approx 0.004$; the first three terms and $K_4$ are negligible compared with $[\mathrm{H^+}]$. At $\mathrm{pH}\ 9$, $K_4/[\mathrm{H^+}] \approx 0.04$ and $[\mathrm{H^+}]/K_3 \approx 0.001$, so the approximation holds over the whole range. Therefore $\alpha \approx K_4/[\mathrm{H^+}]$ and $\log\alpha \approx \mathrm{pH} - \mathrm{p}K_4$.
3. At the equivalence point there is $0.01000 \cdot 50.00 = 0.5000\ \mathrm{mmol}$ of $\mathrm{CaY^{2-}}$ in $100.0\ \mathrm{mL}$: $c = 0.005000\ \mathrm{mol/L}$.
4. The condition $\log(c\,K'_f) \geq 6$ gives $\log K'_f \geq 6 - \log 0.005000 = 6 + 2.30 = 8.30$.
5. $\log\alpha \geq 8.30 - 10.65 = -2.35$, i.e. $\mathrm{pH} - 10.37 \geq -2.35$ and $\mathrm{pH} \geq 8.02$. This pH lies in the range where the approximation from step 2 holds.
6. At $\mathrm{pH}\ 8.02$ we have exactly $[\mathrm{Ca^{2+}}] = 10^{-3} \cdot 0.005000 = 5.0 \cdot 10^{-6}\ \mathrm{mol/L}$, $\mathrm{pCa} = 5.30$.
7. At $\mathrm{pH}\ 10$: $\log K'_f = 10.13$, $\mathrm{pCa} = \tfrac12(\log K'_f - \log c) = \tfrac12(10.13 + 2.30) \approx 6.2$.
8. Answer: calcium can be titrated from approximately $\mathrm{pH}\ 8.0$ upwards; there pCa at the equivalence point is $5.30$, while at $\mathrm{pH}\ 10$ it is about $6.2$, so at $\mathrm{pH}\ 10$ the jump is higher and the end point sharper.

### Task 2

Define the conditional formation constant precisely and derive $K'_f = \alpha_{\mathrm{Y^{4-}}}K_f$. Derive the concentration of free metal at the equivalence point and prove that at most $0.1\ \%$ of the metal remains free if and only if $\log(c\,K'_f) \geq 6$. Explain whether magnesium at $\mathrm{pH}\ 10$ ($\log K_f = 8.79$, $\log\alpha_{\mathrm{Y^{4-}}} = -0.52$, $c(\mathrm{MgY^{2-}}) = 0.00500\ \mathrm{mol/L}$ at the equivalence point) is still titrated adequately.

**Rešitev:**

1. Let the pH be constant (buffer) and let only $\mathrm{Y^{4-}}$ bind the metal. The conditional constant is $K'_f = \dfrac{[\mathrm{MY}]}{[\mathrm{M}][\mathrm{EDTA}]'}$, where $[\mathrm{EDTA}]'$ is the concentration of all unbound EDTA in all its protonated forms.
2. By the definition of the fraction, $[\mathrm{Y^{4-}}] = \alpha_{\mathrm{Y^{4-}}}[\mathrm{EDTA}]'$. We insert this into $K_f = \dfrac{[\mathrm{MY}]}{[\mathrm{M}][\mathrm{Y^{4-}}]}$ and rearrange: $\dfrac{[\mathrm{MY}]}{[\mathrm{M}][\mathrm{EDTA}]'} = \alpha_{\mathrm{Y^{4-}}}K_f$.
3. At the equivalence point we have added $n(\mathrm{EDTA}) = n(\mathrm{M})$; because MY dissociates into M and EDTA in the ratio $1 : 1$, $[\mathrm{M}] = [\mathrm{EDTA}]'$, and because almost everything is bound, $[\mathrm{MY}] \approx c$.
4. From step 1: $K'_f = c/[\mathrm{M}]^2$, i.e. $[\mathrm{M}] = \sqrt{c/K'_f}$.
5. The fraction of free metal is $\dfrac{[\mathrm{M}]}{c} = \dfrac{1}{\sqrt{c\,K'_f}}$. The inequality $\dfrac{1}{\sqrt{c\,K'_f}} \leq 10^{-3}$ is equivalent to $c\,K'_f \geq 10^6$, i.e. $\log(c\,K'_f) \geq 6$.
6. Magnesium: $\log K'_f = 8.79 - 0.52 = 8.27$, $\log(c\,K'_f) = 8.27 + \log 0.00500 = 8.27 - 2.30 = 5.97$.
7. Fraction of free Mg: $10^{-5.97/2} \approx 1.0 \cdot 10^{-3}$, i.e. $0.10\ \%$.
8. Answer: at $\mathrm{pH}\ 10$ the titration of magnesium is right at the limit ($0.10\ \%$ free metal), so it is still usable, but the pH must not fall below $10$; at $\mathrm{pH}\ 8$ we would have $\log(c\,K'_f) = 6.41 - 2.30 = 4.11$ and about $0.9\ \%$ free magnesium.

## Drugače: Na sliki

A complexometric titration curve is like an acid–base titration curve, except that the vertical axis shows $\mathrm{pCa} = -\log[\mathrm{Ca^{2+}}]$ instead of pH. For $50.00\ \mathrm{mL}$ of $0.0100\ \mathrm{mol/L}$ $\mathrm{Ca^{2+}}$ with $0.0100\ \mathrm{mol/L}$ EDTA at $\mathrm{pH}\ 10$:

| $V(\mathrm{EDTA})$ [mL] | pCa | what determines $[\mathrm{Ca^{2+}}]$ |
|---|---|---|
| 0 | 2.00 | all the calcium is free |
| 25 | 2.48 | the remaining untitrated Ca |
| 50 | 6.21 | slight dissociation of $\mathrm{CaY^{2-}}$ |
| 60 | 9.43 | excess EDTA shifts the equilibrium |

Up to 25 mL pCa rises by only half a unit, whereas around 50 mL it jumps by almost four units. At $\mathrm{pH}\ 6$, pCa after the equivalence point would stop at approximately 5.2 instead of 9.4: the jump would flatten into a gentle step.

Picture the limit for $\log K'_f$ on a number line:

:::risba skica
opis: A number line for log K′ from 5 to 11. From 5 to 8 is the region “too weak”, from 8 to 11 the region “usable”. Points: 5.91 for calcium at pH 6 (too weak), 8.27 for magnesium at pH 10 and 10.13 for calcium at pH 10 (both usable).
območje: 4,7; -1 .. 12,8; 2,3
puščica: 4,8; 0 -> 11,45; 0
črta: 5; 0 -> 8; 0 | rdeča debelo
črta: 8; 0 -> 11; 0 | zelena debelo
črta: 5; -0,12 -> 5; 0,12
črta: 6; -0,12 -> 6; 0,12
črta: 7; -0,12 -> 7; 0,12
črta: 8; -0,12 -> 8; 0,12
črta: 9; -0,12 -> 9; 0,12
črta: 10; -0,12 -> 10; 0,12
črta: 11; -0,12 -> 11; 0,12
napis: 5; -0,2 | 5 | pod
napis: 6; -0,2 | 6 | pod
napis: 7; -0,2 | 7 | pod
napis: 8; -0,2 | 8 | pod
napis: 9; -0,2 | 9 | pod
napis: 10; -0,2 | 10 | pod
napis: 11; -0,2 | 11 | pod
napis: 11,5; 0 | log K′ | desno
napis: 6,5; 1,9 | too weak | sredina | rdeča
napis: 9,5; 1,9 | usable | sredina | zelena
točka: 5,91; 0 | | | modra
točka: 8,27; 0 | | | modra
točka: 10,13; 0 | | | modra
napis: 5,91; 0,3 | 5,91 | nad | modra
napis: 8,27; 0,3 | 8,27 | nad | modra
napis: 10,13; 0,3 | 10,13 | nad | modra
napis: 5,91; 1,1 | Ca, pH 6 | sredina | modra
napis: 8,27; 1,1 | Mg, pH 10 | sredina | modra
napis: 10,13; 1,1 | Ca, pH 10 | sredina | modra
podnapis: log K′ for three examples; the limit for a usable titration is 8.
:::

## Drugače: Bolj natančno

**Fraction of $\mathrm{Y^{4-}}$.** The four acid constants give

$$\alpha_{\mathrm{Y^{4-}}} = \frac{K_1K_2K_3K_4}{[\mathrm{H^+}]^4 + K_1[\mathrm{H^+}]^3 + K_1K_2[\mathrm{H^+}]^2 + K_1K_2K_3[\mathrm{H^+}] + K_1K_2K_3K_4}$$

At $\mathrm{pH}\ 10$ the last two terms dominate, so $\alpha \approx \dfrac{K_4}{[\mathrm{H^+}] + K_4} = 0.30$.

**Derivation of $K'_f$.** We denote all unbound EDTA by $[\mathrm{EDTA}]'$, i.e. $[\mathrm{Y^{4-}}] = \alpha_{\mathrm{Y^{4-}}} [\mathrm{EDTA}]'$. We insert this into $K_f$:

$$K_f = \frac{[\mathrm{CaY^{2-}}]}{[\mathrm{Ca^{2+}}]\,\alpha_{\mathrm{Y^{4-}}}[\mathrm{EDTA}]'} \;\Rightarrow\; \frac{[\mathrm{CaY^{2-}}]}{[\mathrm{Ca^{2+}}][\mathrm{EDTA}]'} = \alpha_{\mathrm{Y^{4-}}} K_f = K'_f$$

**Equivalence point.** There $[\mathrm{Ca^{2+}}] = [\mathrm{EDTA}]'$, so $[\mathrm{Ca^{2+}}] = \sqrt{c(\mathrm{CaY^{2-}})/K'_f}$. For $c = 0.00500\ \mathrm{mol/L}$ and $K'_f = 1.3 \cdot 10^{10}$ we obtain $[\mathrm{Ca^{2+}}] = 6.2 \cdot 10^{-7}\ \mathrm{mol/L}$ and $\mathrm{pCa} = 6.21$.

**Auxiliary ligands.** If another ligand in the solution also binds the metal (e.g. $\mathrm{NH_3}$ from the buffer), we additionally introduce the fraction of free metal $\alpha_{\mathrm{M}}$ and $K''_f = \alpha_{\mathrm{M}}\,\alpha_{\mathrm{Y^{4-}}}\,K_f$. An auxiliary ligand prevents precipitation of the hydroxide, but at the same time it reduces the jump.

**Types of titration.** In a *back* titration we add a known excess of EDTA and titrate it with $\mathrm{Mg^{2+}}$ (for slow ions such as $\mathrm{Al^{3+}}$). In a *displacement* titration the analyte displaces $\mathrm{Mg^{2+}}$ from $\mathrm{MgY^{2-}}$, and the released magnesium is titrated.

## Drugače: Uporaba v stroki

- **Water supply and power generation.** Total hardness and calcium in drinking, boiler and cooling water are determined by titration with EDTA at $\mathrm{pH}\ 10$ and $12.5$, often with an automatic titrator and a photometric or ion-selective end point. The result is used to set the softening with ion exchangers, so that scale does not build up in boilers and heat exchangers.
- **Pharmaceutical control.** The pharmacopoeia prescribes the assay of calcium, magnesium and zinc salts in active ingredients and tablets as a complexometric titration with sodium edetate.
- **Back titration.** Aluminium in antacids reacts slowly with EDTA, so we add a known excess of EDTA, heat the mixture and titrate the excess with a zinc salt.
- **EDTA as a masking agent.** In detergents, foods (additive E 385) and cosmetics it binds traces of metals that would otherwise catalyse oxidation or form precipitates.

## Preveri se

? Which statement about EDTA is correct?
- It reacts with the $\mathrm{Fe^{3+}}$ ion in the ratio 3 : 1, because iron has a triple charge.
~ The ratio does not depend on the charge: the hexadentate ligand grips one ion.
+ It reacts with almost all metal ions in the ratio 1 : 1 in one step.
- It binds the metal most strongly in acidic solution, when it is fully protonated.
~ In protonated EDTA the donor atoms are occupied by protons; only $\mathrm{Y^{4-}}$ binds the metal.
- It binds stepwise like ammonia, so it has four equivalence points.
~ This is precisely why we use EDTA: it binds all at once, and there is a single jump.
> EDTA is a chelating ligand, one molecule of which occupies all the binding sites of the metal, so $n(\mathrm{M}) = n(\mathrm{EDTA})$.

? $25.00\ \mathrm{mL}$ of a sample uses up $9.80\ \mathrm{mL}$ of EDTA with a concentration of $0.02000\ \mathrm{mol/L}$. What is the concentration of $\mathrm{Ca^{2+}}$?
- $3.92\ \mathrm{mmol/L}$
~ You get this if you divide by 2 because you think that $\mathrm{Ca^{2+}}$ binds half an EDTA. The ratio is 1 : 1.
- $51.0\ \mathrm{mmol/L}$
~ You swapped the volumes: you calculated $c \cdot V(\text{sample})/V(\mathrm{EDTA})$.
+ $7.84\ \mathrm{mmol/L}$
- $15.7\ \mathrm{mmol/L}$
~ You multiplied by 2 because of the charge $2+$. The charge does not affect the ratio with EDTA.
> $n = 0.02000 \cdot 9.80 = 0.196\ \mathrm{mmol}$, $c = 0.196\ \mathrm{mmol} / 0.02500\ \mathrm{L} = 7.84\ \mathrm{mmol/L}$.

? At $\mathrm{pH}\ 6$ a fellow student calculated: “$\log K'_f = 10.65 - (-4.74) = 15.39$, so the titration is even better in acidic solution.” Where is the mistake?
- There is no mistake; complexes are more stable in acidic solution.
~ Protons compete with the metal for EDTA, so the complex is less stable in acidic solution.
+ The logarithm of $\alpha$ is not subtracted but added: $\log K'_f = 10.65 - 4.74 = 5.91$.
- Instead of $\log K_f$ he should have used $K_f$ without the logarithm; the result would then be correct.
~ Taking logarithms is not the problem. What is wrong is the sign, which corresponds to dividing by $\alpha$.
> $K'_f = \alpha K_f$ and $\alpha < 1$, so $K'_f$ must be smaller than $K_f$. The result 15.39 would mean dividing by $\alpha$.

? At $\mathrm{pH}\ 10$, $\log K'_f$ is $10.13$ for $\mathrm{CaY^{2-}}$ and $8.27$ for $\mathrm{MgY^{2-}}$. Which statement is true?
- At $\mathrm{pH}\ 10$ only calcium is titrated; magnesium remains free.
~ $8.27$ is also above the limit of 8, so magnesium is titrated too; that is why we obtain the total hardness.
- Magnesium has the larger jump because its ion is smaller.
~ The size of the jump is determined by $K'_f$, which is smaller for magnesium.
+ Both are titrated; the jump for magnesium on its own would be smaller.
> Both values exceed 8, so at $\mathrm{pH}\ 10$ EDTA includes Ca and Mg. A smaller $K'_f$ means a lower jump.

? The same stream sample uses up $15.2\ \mathrm{mL}$ of EDTA at $\mathrm{pH}\ 10$, but only $11.0\ \mathrm{mL}$ at $\mathrm{pH}\ 12.5$. Why?
- At $\mathrm{pH}\ 12.5$ EDTA reacts with calcium in the ratio 1 : 2.
~ The ratio is 1 : 1 at every pH; all that changes is which ions are in solution.
- At $\mathrm{pH}\ 12.5$ there is less free $\mathrm{Y^{4-}}$, so we use less of it.
~ At a higher pH there is more $\mathrm{Y^{4-}}$, not less; the volume used depends on the amount of metal.
+ At $\mathrm{pH}\ 12.5$ magnesium precipitates as $\mathrm{Mg(OH)_2}$, so we titrate only calcium.
> The difference $15.2 - 11.0 = 4.2\ \mathrm{mL}$ corresponds to the magnesium in the sample.

:::simboli
K_f | formation constant of the complex | K_f = \frac{[\mathrm{ML}]}{[\mathrm{M}]\,[\mathrm{L}]} | L/mol | we quote log K_f
K'_f | conditional formation constant | K'_f = \alpha_{\mathrm{Y^{4-}}} \cdot K_f | L/mol | for a titration log K'_f ≥ 8 is required
\alpha_{\mathrm{Y^{4-}}} | fraction of EDTA in the form Y⁴⁻ | \alpha_{\mathrm{Y^{4-}}} = \frac{K_1K_2K_3K_4}{[\mathrm{H^+}]^4 + K_1[\mathrm{H^+}]^3 + K_1K_2[\mathrm{H^+}]^2 + K_1K_2K_3[\mathrm{H^+}] + K_1K_2K_3K_4} | – | increases with increasing pH
K_1, K_2, K_3, K_4 | acid constants of EDTA | | mol/L | elsewhere: stepwise formation constants of a complex
n | amount of substance | | mol | at the equivalence point: n(M) = n(EDTA)
c | amount concentration | | mol/L
V | volume | | mL
V_{10} | volume of EDTA in the titration at pH 10 | | mL | determines Ca and Mg together
V_{12{,}5} | volume of EDTA in the titration at pH 12.5 | | mL | determines Ca only
\gamma | mass concentration | \gamma = c \cdot M | mg/L
M | molar mass | | g/mol
K_{sp} | solubility product | K_{sp} = [\mathrm{Mg^{2+}}][\mathrm{OH^-}]^2 | mol^3/L^3 | Mg(OH)₂: 5.6 · 10⁻¹²
:::
