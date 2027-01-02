---
izvirnik: 7f3aaea12b7f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to start with: silver chromate has a solubility product more than $150$ times smaller than silver chloride. Is it therefore also less soluble? Most people say “yes” and are wrong; you will find out why in section 3. Such small numbers decide what happens on building sites and in workshops: a limestone facade slowly dissolves in acid rain, limescale builds up in a water heater, and ceramicists use precipitation to remove barium from glazes from their waste water. In the laboratory we use the same equilibrium for **gravimetry**: we precipitate an ion and weigh the precipitate. Barium sulfate, which patients drink before an X-ray examination, is safe despite the toxic barium ions precisely because of its extremely low solubility.

By the end you will be able to:

- write the **solubility product** $K_\mathrm{sp}$ and relate it to the **solubility**,
- predict **precipitation** by comparing the ion product with $K_\mathrm{sp}$,
- explain the effect of a **common ion** and of pH on solubility,
- calculate the result of a **gravimetric analysis**.

## Razlaga

**1. Solubility.** **Solubility** is the largest amount (or mass) of a substance that dissolves in a given volume of solution at a given temperature; the solution is then **saturated**. The molar solubility is denoted by $s$ and expressed in $\mathrm{mol/L}$, the mass solubility in $\mathrm{g/L}$. As a guide: a substance with a solubility below approximately $0.01\,\mathrm{mol/L}$ is called **sparingly soluble**.

**2. The solubility product.** In a saturated solution of a sparingly soluble ionic substance there is a heterogeneous equilibrium between the solid and the ions in the solution. For a general salt $\mathrm{A}_m\mathrm{B}_n$:

$$\mathrm{A}_m\mathrm{B}_n\mathrm{(s)} \rightleftharpoons m\,\mathrm{A}^{z_+}\mathrm{(aq)} + n\,\mathrm{B}^{z_-}\mathrm{(aq)}, \qquad K_\mathrm{sp} = [\mathrm{A}^{z_+}]^m\,[\mathrm{B}^{z_-}]^n.$$

**Definition.** Let a solution at temperature $T$ be in equilibrium with the solid salt $\mathrm{A}_m\mathrm{B}_n$ (saturated). Then the **solubility product** $K_\mathrm{sp}$ is the constant of this equilibrium; the form with concentrations (in $\mathrm{mol/L}$, divided by $c^\circ$) is valid if the solution is dilute enough for the activity coefficients to be close to $1$. *Derivation:* the general constant is $K = a(\mathrm{A})^m a(\mathrm{B})^n / a(\mathrm{A}_m\mathrm{B}_n,\mathrm{s})$; a pure solid has activity $1$, and for the ions $a_i \approx [i]$, so $K = K_\mathrm{sp}$. The solid therefore does not appear in the expression, and $K_\mathrm{sp}$ depends only on the temperature, not on the quantity of precipitate or on other ions in the solution. Examples:

- $\mathrm{AgCl(s) \rightleftharpoons Ag^+ + Cl^-}$: $K_\mathrm{sp} = [\mathrm{Ag^+}][\mathrm{Cl^-}] = 1.8 \cdot 10^{-10}$,
- $\mathrm{CaF_2(s) \rightleftharpoons Ca^{2+} + 2\,F^-}$: $K_\mathrm{sp} = [\mathrm{Ca^{2+}}][\mathrm{F^-}]^2 = 3.9 \cdot 10^{-11}$,
- $\mathrm{Ag_2CrO_4(s) \rightleftharpoons 2\,Ag^+ + CrO_4^{2-}}$: $K_\mathrm{sp} = [\mathrm{Ag^+}]^2[\mathrm{CrO_4^{2-}}] = 1.1 \cdot 10^{-12}$,
- $\mathrm{BaSO_4}$: $K_\mathrm{sp} = 1.1 \cdot 10^{-10}$ (all values at $25\,^\circ\mathrm{C}$).

:::premisli
To a saturated solution of AgCl with plenty of precipitate still at the bottom, we add an equal volume of pure water and wait for equilibrium. Predict: does $[\mathrm{Ag^+}]$ decrease? What happens to the precipitate?
---
Immediately after the addition it is halved, but once equilibrium is established it is the same as before. As long as there is precipitate at the bottom, the solution is saturated and $[\mathrm{Ag^+}][\mathrm{Cl^-}] = 1.8 \cdot 10^{-10}$; the quantity of solid does not appear in the expression. Part of the precipitate dissolves to saturate the added water as well.
:::

**3. The link between $K_\mathrm{sp}$ and solubility.** **Theorem.** Let the salt $\mathrm{A}_m\mathrm{B}_n$ dissolve in pure water, let the ions not take part in other equilibria (protolysis, complexes, ion pairs), and let the activity coefficients be close to $1$. Then

$$K_\mathrm{sp} = (ms)^m(ns)^n = m^m n^n\,s^{m+n}, \qquad s = \sqrt[m+n]{\frac{K_\mathrm{sp}}{m^m n^n}}.$$

*Proof.* Each dissolved formula unit gives $m$ cations and $n$ anions, and there are no other sources of these ions, so $[\mathrm{A}] = ms$ and $[\mathrm{B}] = ns$; we substitute into $K_\mathrm{sp}$. $\square$

| type of salt | example | $K_\mathrm{sp}$ | $s$ |
|---|---|---|---|
| $\mathrm{AB}$ | $\mathrm{AgCl}$, $\mathrm{BaSO_4}$ | $s^2$ | $\sqrt{K_\mathrm{sp}}$ |
| $\mathrm{AB_2}$ or $\mathrm{A_2B}$ | $\mathrm{CaF_2}$, $\mathrm{Ag_2CrO_4}$ | $4s^3$ | $\sqrt[3]{K_\mathrm{sp}/4}$ |
| $\mathrm{A_3B_2}$ | $\mathrm{Ca_3(PO_4)_2}$ | $108\,s^5$ | $\sqrt[5]{K_\mathrm{sp}/108}$ |

Important: the solubilities of salts of **different types** cannot be compared by $K_\mathrm{sp}$ alone. $\mathrm{Ag_2CrO_4}$ has a smaller $K_\mathrm{sp}$ ($1.1 \cdot 10^{-12}$) than $\mathrm{AgCl}$ ($1.8 \cdot 10^{-10}$), yet it is more soluble ($s = 6.5 \cdot 10^{-5}$ against $1.3 \cdot 10^{-5}\,\mathrm{mol/L}$).

**4. Ion product and precipitation.** The **ion product** $Q$ has the same form as $K_\mathrm{sp}$, but into it we substitute the current concentrations of the ions (e.g. immediately after mixing solutions; these concentrations are already **diluted** by the mixing):

- $Q < K_\mathrm{sp}$: the solution is unsaturated, no precipitate forms (or an existing one dissolves),
- $Q = K_\mathrm{sp}$: a saturated solution, equilibrium,
- $Q > K_\mathrm{sp}$: a supersaturated solution, a **precipitate** forms until $Q = K_\mathrm{sp}$.

*Justification.* For dissolution at constant $T$ and $p$ we have $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$ and $\Delta_\mathrm{r}G^\circ = -RT\ln K_\mathrm{sp}$, so $\Delta_\mathrm{r}G = RT\ln(Q/K_\mathrm{sp})$. The process runs by itself in the direction in which $\Delta G < 0$: for $Q < K_\mathrm{sp}$ dissolution, for $Q > K_\mathrm{sp}$ the reverse reaction, precipitation. (Because of slow nucleation, a supersaturated solution may persist for some time; the criterion gives the direction, not the rate.)

**5. The common ion effect.** If the solution already contains one of the ions of the salt (a “common ion”), the equilibrium shifts to the left by Le Chatelier's principle and the **solubility decreases**. Quantitatively: let the salt $\mathrm{AB}_n$ be in a solution with the anion $\mathrm{B}$ at a concentration $c$ that the salt does not change noticeably ($ns \ll c$). Then $K_\mathrm{sp} = s\,(c + ns)^n \approx s\,c^n$, so $s \approx K_\mathrm{sp}/c^n$; we always check the approximation. In a solution of $\mathrm{NaCl}$, $\mathrm{AgCl}$ is much less soluble than in pure water. That is why in gravimetry we precipitate with an excess of the precipitating reagent and wash precipitates with a dilute solution of a common ion, not with pure water.

**6. The effect of pH and complexes.** If the anion of the salt is a base (e.g. $\mathrm{OH^-}$, $\mathrm{CO_3^{2-}}$, $\mathrm{PO_4^{3-}}$, $\mathrm{F^-}$, oxalate), an acid binds it and removes it from the equilibrium, so the solubility **increases** in acidic solution. This is why metal hydroxides precipitate only above a certain pH. Complex formation also increases solubility: $\mathrm{AgCl}$ dissolves in ammonia because $\mathrm{[Ag(NH_3)_2]^+}$ forms.

:::premisli
Why does a limestone ($\mathrm{CaCO_3}$) facade or stone statue slowly dissolve in acid rain, but hardly at all in pure rainwater?
---
The $\mathrm{H^+}$ ions bind carbonate into $\mathrm{HCO_3^-}$ (and further into $\mathrm{CO_2}$), so $[\mathrm{CO_3^{2-}}]$ falls. The ion product $[\mathrm{Ca^{2+}}][\mathrm{CO_3^{2-}}]$ is then smaller than $K_\mathrm{sp}$ and dissolution continues: carbonate is a basic anion, so the solubility is greater in acidic solution.
:::

**7. Selective precipitation.** If a solution contains several ions that form precipitates with the same reagent, the salt whose ion product reaches $K_\mathrm{sp}$ first is precipitated first. For each ion we calculate the concentration of the reagent at which $Q = K_\mathrm{sp}$; the smallest one tells us which ion precipitates first. By adding the reagent gradually we can separate the ions; the separation is quantitative if less than approximately $0.1\,\%$ of the first ion is left in solution when the second starts to precipitate.

**8. Gravimetry.** Gravimetric analysis is the determination of a substance by weighing. Procedure:

1. we weigh the sample accurately and dissolve it,
2. we **precipitate** the ion of interest **quantitatively** (practically completely, e.g. sulfate as $\mathrm{BaSO_4}$, chloride as $\mathrm{AgCl}$, nickel with dimethylglyoxime) with an excess of reagent,
3. we leave the precipitate to **age** (this gives larger crystals, which are easier to filter, and fewer impurities),
4. we **filter** and **wash** it,
5. we **dry** or **ignite** it to constant mass and weigh the **weighing form**,
6. from the mass of the weighing form we calculate the mass of the analyte with the **gravimetric factor**:

$$m(\text{analyte}) = m(\text{weighing form}) \cdot \frac{a\,M(\text{analyte})}{b\,M(\text{weighing form})},$$

where $a$ and $b$ are numbers that balance the number of atoms of the key element (for sulfate as $\mathrm{BaSO_4}$, $a = b = 1$).

A good precipitate for gravimetry has a very low solubility, is pure and easy to filter, and has a known, constant composition.

## Rešeni primeri

### Example 1 (easier)

Calculate the molar and the mass solubility of silver chloride in pure water at $25\,^\circ\mathrm{C}$. $K_\mathrm{sp}(\mathrm{AgCl}) = 1.8 \cdot 10^{-10}$, $M(\mathrm{AgCl}) = 143.32\,\mathrm{g/mol}$.

**Podatki:** $K_\mathrm{sp} = 1.8 \cdot 10^{-10}$, $M(\mathrm{AgCl}) = 143.32\,\mathrm{g/mol}$, solvent pure water, $T = 25\,^\circ\mathrm{C}$
**Iščemo:** the solubility $s$ in $\mathrm{mol/L}$ and in $\mathrm{g/L}$

:::formula
$K_\mathrm{sp} = [\mathrm{Ag^+}][\mathrm{Cl^-}] = s^2$, $\quad s = \sqrt{K_\mathrm{sp}}$, $\quad \gamma = s\,M$
:::

**Rešitev:**

1. $s$ mol of AgCl dissolves per litre, so $[\mathrm{Ag^+}] = [\mathrm{Cl^-}] = s$.
2. Since $K_\mathrm{sp} = s \cdot s$: $s^2 = 1.8 \cdot 10^{-10}$, $s = \sqrt{1.8 \cdot 10^{-10}} = 1.34 \cdot 10^{-5}\,\mathrm{mol/L}$.
3. Mass solubility (each mole weighs $M$ grams): $\gamma = 1.34 \cdot 10^{-5}\,\mathrm{mol/L} \cdot 143.32\,\mathrm{g/mol} = 1.92 \cdot 10^{-3}\,\mathrm{g/L}$.
4. Answer: the solubility of AgCl in water is $1.34 \cdot 10^{-5}\,\mathrm{mol/L}$, or approximately $1.9\,\mathrm{mg}$ per litre.

### Example 2

Calculate the solubility of calcium fluoride in pure water and in a solution of sodium fluoride with a concentration of $0.010\,\mathrm{mol/L}$. By what factor does the solubility decrease? $K_\mathrm{sp}(\mathrm{CaF_2}) = 3.9 \cdot 10^{-11}$.

**Podatki:** $K_\mathrm{sp}(\mathrm{CaF_2}) = 3.9 \cdot 10^{-11}$, $c(\mathrm{NaF}) = 0.010\,\mathrm{mol/L}$ (completely dissociated, $[\mathrm{F^-}]_0 = 0.010\,\mathrm{mol/L}$)
**Iščemo:** the solubility $s_1$ in water, the solubility $s_2$ in the NaF solution and the ratio $s_1/s_2$

:::formula
$K_\mathrm{sp} = [\mathrm{Ca^{2+}}][\mathrm{F^-}]^2$; in water $K_\mathrm{sp} = s(2s)^2 = 4s^3$; with a common ion $K_\mathrm{sp} = s\,(0.010 + 2s)^2 \approx s \cdot 0.010^2$
:::

**Rešitev:**

1. In water: $[\mathrm{Ca^{2+}}] = s_1$, $[\mathrm{F^-}] = 2s_1$ (each formula unit gives two fluoride ions), $4s_1^3 = 3.9 \cdot 10^{-11}$.
2. $s_1 = \sqrt[3]{3.9 \cdot 10^{-11}/4} = \sqrt[3]{9.75 \cdot 10^{-12}} = 2.14 \cdot 10^{-4}\,\mathrm{mol/L}$.
3. In the NaF solution: $[\mathrm{Ca^{2+}}] = s_2$, $[\mathrm{F^-}] = 0.010 + 2s_2 \approx 0.010\,\mathrm{mol/L}$ (because $s_2$ will be very small).
4. $s_2 = \dfrac{3.9 \cdot 10^{-11}}{(0.010)^2} = 3.9 \cdot 10^{-7}\,\mathrm{mol/L}$.
5. Check of the approximation: $2s_2 = 7.8 \cdot 10^{-7} \ll 0.010$, the approximation holds.
6. Ratio: $s_1/s_2 = 2.14 \cdot 10^{-4}/3.9 \cdot 10^{-7} \approx 550$.
7. Answer: the solubility is $2.1 \cdot 10^{-4}\,\mathrm{mol/L}$ in pure water and $3.9 \cdot 10^{-7}\,\mathrm{mol/L}$ in the NaF solution; the common ion reduces the solubility by a factor of approximately $550$.

### Example 3 (harder)

We determine the ammonium sulfate content of a fertiliser gravimetrically. We dissolve $0.5000\,\mathrm{g}$ of the sample and precipitate the sulfate with an excess of $\mathrm{BaCl_2}$, so that after precipitation $[\mathrm{Ba^{2+}}] = 0.010\,\mathrm{mol/L}$ in $250\,\mathrm{mL}$ of solution; we filter, wash and ignite the precipitate and weigh $0.8250\,\mathrm{g}$ of $\mathrm{BaSO_4}$. Calculate the mass fractions of sulfate and of ammonium sulfate in the sample. Show by calculation whether the precipitation is quantitative and why the excess of $\mathrm{Ba^{2+}}$ is needed (compare with precipitation without an excess). Also estimate how much precipitate we would lose if we washed it with $200\,\mathrm{mL}$ of pure water that becomes saturated with $\mathrm{BaSO_4}$. $M(\mathrm{BaSO_4}) = 233.39$, $M(\mathrm{SO_4^{2-}}) = 96.06$, $M(\mathrm{(NH_4)_2SO_4}) = 132.14\,\mathrm{g/mol}$, $K_\mathrm{sp}(\mathrm{BaSO_4}) = 1.1 \cdot 10^{-10}$.

**Podatki:** $m(\text{sample}) = 0.5000\,\mathrm{g}$, $m(\mathrm{BaSO_4}) = 0.8250\,\mathrm{g}$, $V(\text{solution}) = 250\,\mathrm{mL}$, $[\mathrm{Ba^{2+}}]_\text{excess} = 0.010\,\mathrm{mol/L}$, $V(\text{wash water}) = 200\,\mathrm{mL}$, $M(\mathrm{BaSO_4}) = 233.39\,\mathrm{g/mol}$, $M(\mathrm{SO_4^{2-}}) = 96.06\,\mathrm{g/mol}$, $M(\mathrm{(NH_4)_2SO_4}) = 132.14\,\mathrm{g/mol}$, $K_\mathrm{sp}(\mathrm{BaSO_4}) = 1.1 \cdot 10^{-10}$
**Iščemo:** $w(\mathrm{SO_4^{2-}})$, $w(\mathrm{(NH_4)_2SO_4})$, the unprecipitated sulfate with and without an excess of $\mathrm{Ba^{2+}}$, and the mass lost in washing

:::formula
$n(\mathrm{SO_4^{2-}}) = n(\mathrm{BaSO_4}) = \dfrac{m(\mathrm{BaSO_4})}{M(\mathrm{BaSO_4})}$, $\quad w = \dfrac{m(\text{analyte})}{m(\text{sample})}$, $\quad s = \sqrt{K_\mathrm{sp}}$, with a common ion $s \approx K_\mathrm{sp}/[\mathrm{Ba^{2+}}]$
:::

**Rešitev:**

1. $n(\mathrm{BaSO_4}) = 0.8250/233.39 = 3.535 \cdot 10^{-3}\,\mathrm{mol}$; each sulfate ion gives one formula unit of $\mathrm{BaSO_4}$.
2. $m(\mathrm{SO_4^{2-}}) = 3.535 \cdot 10^{-3} \cdot 96.06 = 0.3396\,\mathrm{g}$ (gravimetric factor $96.06/233.39 = 0.4116$).
3. $w(\mathrm{SO_4^{2-}}) = 0.3396/0.5000 = 0.679 = 67.9\,\%$.
4. Ammonium sulfate: $m = 3.535 \cdot 10^{-3} \cdot 132.14 = 0.4671\,\mathrm{g}$, $w = 0.4671/0.5000 = 93.4\,\%$ (assuming that all the sulfate is in the form of ammonium sulfate).
5. Unprecipitated sulfate with an excess: $\mathrm{Ba^{2+}}$ is a common ion, so $[\mathrm{SO_4^{2-}}] = 1.1 \cdot 10^{-10}/0.010 = 1.1 \cdot 10^{-8}\,\mathrm{mol/L}$; in $0.250\,\mathrm{L}$ this is $2.75 \cdot 10^{-9}\,\mathrm{mol}$, or $0.64\,\mathrm{\mu g}$ of $\mathrm{BaSO_4}$, in relative terms less than $10^{-4}\,\%$: the precipitation is quantitative.
6. Without an excess the solution would be merely saturated: $s(\mathrm{BaSO_4}) = \sqrt{1.1 \cdot 10^{-10}} = 1.05 \cdot 10^{-5}\,\mathrm{mol/L}$; $2.62 \cdot 10^{-6}\,\mathrm{mol}$ remains in $0.250\,\mathrm{L}$, which is $0.61\,\mathrm{mg}$, or $0.07\,\%$; the excess reduces the loss by a factor of about a thousand ($1.05 \cdot 10^{-5}/1.1 \cdot 10^{-8} \approx 950$).
7. Loss on washing with pure water (there is no common ion there): in $0.200\,\mathrm{L}$, $1.05 \cdot 10^{-5} \cdot 0.200 = 2.10 \cdot 10^{-6}\,\mathrm{mol}$ dissolves, which is $2.10 \cdot 10^{-6} \cdot 233.39\,\mathrm{g} = 0.49\,\mathrm{mg}$.
8. Relative error: $0.49\,\mathrm{mg}/825\,\mathrm{mg} \approx 0.06\,\%$, which is less than the usual accuracy of gravimetric analysis (about $0.1\,\%$); for more soluble precipitates the error would be larger.
9. Answer: the sample contains $67.9\,\%$ sulfate, or $93.4\,\%$ ammonium sulfate; with an excess of $\mathrm{Ba^{2+}}$ only $0.64\,\mathrm{\mu g}$ remains unprecipitated (without it $0.61\,\mathrm{mg}$), while washing with $200\,\mathrm{mL}$ of water would dissolve at most about $0.5\,\mathrm{mg}$ of the precipitate ($0.06\,\%$).

### Example 4: your turn

A ceramics workshop has waste water with barium ions from glazes, $[\mathrm{Ba^{2+}}] = 0.0020\,\mathrm{mol/L}$. The ceramicist mixes $100\,\mathrm{mL}$ of this water with $100\,\mathrm{mL}$ of a sodium sulfate solution with a concentration of $0.0020\,\mathrm{mol/L}$. Does a precipitate of $\mathrm{BaSO_4}$ form? $K_\mathrm{sp}(\mathrm{BaSO_4}) = 1.1 \cdot 10^{-10}$.

**Podatki:** $[\mathrm{Ba^{2+}}] = 0.0020\,\mathrm{mol/L}$ in $100\,\mathrm{mL}$, $c(\mathrm{Na_2SO_4}) = 0.0020\,\mathrm{mol/L}$ in $100\,\mathrm{mL}$, $K_\mathrm{sp}(\mathrm{BaSO_4}) = 1.1 \cdot 10^{-10}$
**Iščemo:** the ion product $Q$ after mixing and whether a precipitate forms

:::formula
$Q = [\mathrm{Ba^{2+}}][\mathrm{SO_4^{2-}}]$ with the diluted concentrations; a precipitate forms if $Q > K_\mathrm{sp}$.
:::

**Rešitev:**

1. After mixing the volume is $200\,\mathrm{mL}$, so both concentrations are halved: $[\mathrm{Ba^{2+}}] = [\mathrm{SO_4^{2-}}] = 0.0010\,\mathrm{mol/L}$.
2. Ion product: $Q = 0.0010 \cdot 0.0010 = 1.0 \cdot 10^{-6}$.
3. Compare $Q$ with $K_\mathrm{sp}$ and write the answer yourself, then check:

:::premisli
Is $Q$ greater than $K_\mathrm{sp}$, and what does this mean for the waste water?
---
$Q = 1.0 \cdot 10^{-6}$ is approximately $9000$ times greater than $K_\mathrm{sp} = 1.1 \cdot 10^{-10}$, so the solution is supersaturated and a white precipitate of $\mathrm{BaSO_4}$ forms. Most of the barium is precipitated, and the ceramicist filters off the precipitate.
:::

## Pogoste napake

- **Forgotten coefficients in $K_\mathrm{sp}$.** For $\mathrm{CaF_2}$, $K_\mathrm{sp} = s \cdot (2s)^2 = 4s^3$, not $s \cdot 2s = 2s^2$ and not $s^3$.
- **Comparing solubilities by $K_\mathrm{sp}$ alone.** For salts of different types ($\mathrm{AB}$ and $\mathrm{AB_2}$) calculate $s$; a smaller $K_\mathrm{sp}$ does not necessarily mean a lower solubility.
- **Mixing solutions without allowing for dilution.** When we mix $100\,\mathrm{mL}$ and $100\,\mathrm{mL}$, the concentrations of both solutions are halved. We calculate $Q$ with the diluted concentrations.
- **$K_\mathrm{sp}$ does not change with a common ion.** The solubility changes, $K_\mathrm{sp}$ stays the same (it depends only on the temperature).
- **Washing with water.** In gravimetry we do not wash precipitates with too much pure water; we use a small amount of liquid with an electrolyte or a common ion, otherwise we lose part of the precipitate, or it passes into the colloidal state and goes through the filter.
- **Gravimetric factor.** To calculate the mass of the analyte we multiply the mass of the precipitate by the ratio of the molar masses, taking the number of atoms into account (e.g. $\mathrm{Fe_2O_3}$ contains two Fe atoms: $m(\mathrm{Fe}) = m(\mathrm{Fe_2O_3}) \cdot 2M(\mathrm{Fe})/M(\mathrm{Fe_2O_3})$).

## Povzetek

- The solubility $s$ is the concentration of the saturated solution; for sparingly soluble salts the equilibrium is $\mathrm{A}_m\mathrm{B}_n\mathrm{(s)} \rightleftharpoons m\,\mathrm{A} + n\,\mathrm{B}$.
- $K_\mathrm{sp} = [\mathrm{A}]^m[\mathrm{B}]^n$; for $\mathrm{AB}$, $K_\mathrm{sp} = s^2$, for $\mathrm{AB_2}$ it is $4s^3$, for $\mathrm{A_3B_2}$ it is $108\,s^5$.
- $Q > K_\mathrm{sp}$: precipitation; $Q < K_\mathrm{sp}$: no precipitate; $Q$ is calculated after the dilution caused by mixing.
- A common ion lowers the solubility; an acid increases the solubility of salts of basic anions; complexes increase solubility.
- With several ions, the salt that reaches $K_\mathrm{sp}$ first is precipitated first (selective precipitation).
- Gravimetry: quantitative precipitation, filtration, washing, drying or ignition, weighing; $m(\text{substance}) = m(\text{precipitate}) \cdot$ gravimetric factor.

## Za izpit

You must be able to state:

- the definitions of solubility and of the solubility product with their conditions (equilibrium with the solid phase, a given temperature, concentrations instead of activities only in dilute solutions), and the derivation from the general equilibrium constant;
- the theorem $K_\mathrm{sp} = m^m n^n s^{m+n}$ with its conditions and proof, and why we do not compare the solubilities of salts of different types by $K_\mathrm{sp}$;
- the precipitation criterion $Q$ against $K_\mathrm{sp}$ and its justification with $\Delta_\mathrm{r}G = RT\ln(Q/K_\mathrm{sp})$;
- the derivation of $s \approx K_\mathrm{sp}/c^n$ for a common ion and the check of the approximation;
- the steps of gravimetry, the properties of a good precipitate and the gravimetric factor.

### Task 1

A solution contains $0.010\,\mathrm{mol/L}$ of $\mathrm{Fe^{3+}}$ and $0.010\,\mathrm{mol/L}$ of $\mathrm{Mg^{2+}}$. We want to separate the ions by hydroxide precipitation at a controlled pH. (a) At what pH does $\mathrm{Fe(OH)_3}$ start to precipitate, and at what pH is $99.9\,\%$ of the iron precipitated? (b) At what pH does $\mathrm{Mg(OH)_2}$ start to precipitate? (c) Discuss, with reasons, whether separation with a buffer at $\mathrm{pH} = 4.0$ is quantitative. $K_\mathrm{sp}(\mathrm{Fe(OH)_3}) = 2.8 \cdot 10^{-39}$, $K_\mathrm{sp}(\mathrm{Mg(OH)_2}) = 5.6 \cdot 10^{-12}$, $K_\mathrm{w} = 1.0 \cdot 10^{-14}$; neglect the change in volume.

**Rešitev:**

1. For $\mathrm{Fe(OH)_3}$, $K_\mathrm{sp} = [\mathrm{Fe^{3+}}][\mathrm{OH^-}]^3$; precipitation starts when $Q = K_\mathrm{sp}$: $[\mathrm{OH^-}] = \sqrt[3]{2.8 \cdot 10^{-39}/0.010} = 6.5 \cdot 10^{-13}\,\mathrm{mol/L}$.
2. $\mathrm{pOH} = -\log[\mathrm{OH^-}] = 12.18$, so $\mathrm{pH} = 14.00 - 12.18 = 1.82$.
3. When $99.9\,\%$ of the iron is precipitated, $[\mathrm{Fe^{3+}}] = 1.0 \cdot 10^{-5}\,\mathrm{mol/L}$ remains: $[\mathrm{OH^-}] = \sqrt[3]{2.8 \cdot 10^{-39}/1.0 \cdot 10^{-5}} = 6.5 \cdot 10^{-12}\,\mathrm{mol/L}$, $\mathrm{pH} = 2.82$ (for a hydroxide with three $\mathrm{OH^-}$, a metal concentration a thousand times smaller shifts the pH by only $1/3 \cdot \log 1000 = 1$).
4. For $\mathrm{Mg(OH)_2}$: $[\mathrm{OH^-}] = \sqrt{5.6 \cdot 10^{-12}/0.010} = 2.4 \cdot 10^{-5}\,\mathrm{mol/L}$, $\mathrm{pOH} = 4.63$, $\mathrm{pH} = 9.37$.
5. At $\mathrm{pH} = 4.0$, $[\mathrm{OH^-}] = 1.0 \cdot 10^{-10}\,\mathrm{mol/L}$. The iron remaining is $[\mathrm{Fe^{3+}}] = 2.8 \cdot 10^{-39}/(1.0 \cdot 10^{-10})^3 = 2.8 \cdot 10^{-9}\,\mathrm{mol/L}$, which is $2.8 \cdot 10^{-5}\,\%$ of the initial iron.
6. For magnesium $Q = 0.010 \cdot (1.0 \cdot 10^{-10})^2 = 1.0 \cdot 10^{-22} \ll 5.6 \cdot 10^{-12}$, so none of it precipitates.
7. Answer: $\mathrm{Fe(OH)_3}$ starts to precipitate at $\mathrm{pH} \approx 1.8$ and is $99.9\,\%$ precipitated at $\mathrm{pH} \approx 2.8$, $\mathrm{Mg(OH)_2}$ only at $\mathrm{pH} \approx 9.4$; at $\mathrm{pH} = 4.0$ the separation is quantitative (practically all the iron in the precipitate, all the magnesium in the solution).

### Task 2

State precisely, with its conditions, the relation between the solubility product and the solubility of a salt $\mathrm{A}_m\mathrm{B}_n$ in pure water, and prove it. Discuss, with reasons, whether a salt with a smaller $K_\mathrm{sp}$ always has a lower solubility, and say when a comparison by $K_\mathrm{sp}$ is valid.

**Rešitev:**

1. Theorem: if a salt dissolves in pure water, the ions do not take part in other equilibria and the activity coefficients are close to $1$, then $K_\mathrm{sp} = m^m n^n s^{m+n}$.
2. Proof: $s$ mol of dissolved salt per litre gives $ms$ mol of cations and $ns$ mol of anions, and there are no other sources; we substitute $[\mathrm{A}] = ms$, $[\mathrm{B}] = ns$ into $K_\mathrm{sp} = [\mathrm{A}]^m[\mathrm{B}]^n$.
3. The statement does not hold in general. Counterexample: $K_\mathrm{sp}(\mathrm{Ag_2CrO_4}) = 1.1 \cdot 10^{-12} < K_\mathrm{sp}(\mathrm{AgCl}) = 1.8 \cdot 10^{-10}$, yet $s(\mathrm{Ag_2CrO_4}) = \sqrt[3]{1.1 \cdot 10^{-12}/4} = 6.5 \cdot 10^{-5}\,\mathrm{mol/L}$ is greater than $s(\mathrm{AgCl}) = \sqrt{1.8 \cdot 10^{-10}} = 1.3 \cdot 10^{-5}\,\mathrm{mol/L}$.
4. The reason: $s$ depends on $K_\mathrm{sp}$ through a root of degree $m + n$ and the factor $m^m n^n$, which are different for different types of salt.
5. For salts of the same type (the same $m$ and $n$), $s = (K_\mathrm{sp}/m^m n^n)^{1/(m+n)}$ is a strictly increasing function of $K_\mathrm{sp}$, so there a smaller $K_\mathrm{sp}$ really does mean a lower solubility.
6. Answer: the relation holds under the conditions stated; a smaller $K_\mathrm{sp}$ means a lower solubility only for salts of the same type, otherwise $s$ must be calculated.

## Drugače: Na sliki

Picture a saturated solution as a crystal at the bottom of a beaker from which ions constantly leave for the solution, while ions from the solution return to it just as fast:

:::risba skica
opis: A beaker with a saturated solution. At the bottom lies a crystal of AgCl(s). In the solution above it are three Ag⁺ ions and three Cl⁻ ions. The arrow pointing up from the crystal is labelled dissolution, the arrow pointing down to the crystal is labelled precipitation; at equilibrium both processes are equally fast.
območje: 0; 0 .. 12; 6,4
črta: 1; 6 -> 1; 0,5 -> 11; 0,5 -> 11; 6 | debelo
črta: 1; 5,3 -> 11; 5,3 | modra črtkano
pravokotnik: 4; 0,5 .. 8; 1,4 | siva
napis: 6; 0,95 | AgCl(s) | sredina
puščica: 5; 1,5 -> 5; 2,7 | dissolution | levo | oranžna
puščica: 7; 2,7 -> 7; 1,5 | precipitation | desno | modra
napis: 2,4; 4,5 | Ag⁺ | sredina
napis: 4; 3,7 | Cl⁻ | sredina
napis: 5,6; 4,6 | Ag⁺ | sredina
napis: 6,4; 3,5 | Cl⁻ | sredina
napis: 8,2; 4,4 | Cl⁻ | sredina
napis: 9,7; 3,6 | Ag⁺ | sredina
podnapis: A saturated solution: dissolution and precipitation are equally fast
:::

For $Q < K_\mathrm{sp}$ the “leaving” is faster and the crystal shrinks. For $Q > K_\mathrm{sp}$ the “returning” is faster and the crystal grows (a precipitate forms).

The common ion effect: if you add many $\mathrm{Cl^-}$ ions (table salt) to the beaker, the $\mathrm{Ag^+}$ ions meet chloride much more often and return to the crystal. Less silver remains in the solution.

## Drugače: Uporaba v stroki

**Water analysis.** Sulfate in drinking water and waste water is determined as standard by gravimetry as $\mathrm{BaSO_4}$, and chloride by the Mohr titration with a chromate indicator (section below).

**Waste water treatment.** Municipal treatment plants remove phosphate by dosing iron or aluminium salts, which form insoluble phosphates. Electroplating plants precipitate heavy metals as hydroxides: they set the pH to a value at which the remaining metal concentration is below the discharge limit; too high a pH is not good, because amphoteric hydroxides ($\mathrm{Zn(OH)_2}$, $\mathrm{Al(OH)_3}$) dissolve again.

**Water softening and limescale.** In boiler rooms and cooling systems $\mathrm{CaCO_3}$ is deposited when $\mathrm{CO_2}$ escapes on heating and $[\mathrm{CO_3^{2-}}]$ rises. In lime-soda softening, hardness is deliberately precipitated as $\mathrm{CaCO_3}$ and $\mathrm{Mg(OH)_2}$.

**Pharmacy.** Barium sulfate for X-ray imaging must have a very low content of soluble barium salts, because $\mathrm{Ba^{2+}}$ ions are toxic, whereas $\mathrm{BaSO_4}$ itself is safe because $s \approx 10^{-5}\,\mathrm{mol/L}$. In drug development the salt of the active ingredient is chosen for its solubility, which for weakly basic or acidic active ingredients depends strongly on the pH in the digestive tract.

## Drugače: Korak za korakom s številkami

A solution contains $0.010\,\mathrm{mol/L}$ of $\mathrm{Cl^-}$ and $0.010\,\mathrm{mol/L}$ of $\mathrm{CrO_4^{2-}}$. We slowly add $\mathrm{AgNO_3}$ (neglecting its volume). Which precipitate forms first, and how much chloride is still in solution when the second one starts to precipitate? $K_\mathrm{sp}(\mathrm{AgCl}) = 1.8 \cdot 10^{-10}$, $K_\mathrm{sp}(\mathrm{Ag_2CrO_4}) = 1.1 \cdot 10^{-12}$.

1. **AgCl starts to precipitate:** $[\mathrm{Ag^+}] = K_\mathrm{sp}/[\mathrm{Cl^-}] = 1.8 \cdot 10^{-10}/0.010 = 1.8 \cdot 10^{-8}\,\mathrm{mol/L}$.
2. **$\mathrm{Ag_2CrO_4}$ starts to precipitate:** $[\mathrm{Ag^+}] = \sqrt{K_\mathrm{sp}/[\mathrm{CrO_4^{2-}}]} = \sqrt{1.1 \cdot 10^{-12}/0.010} = 1.05 \cdot 10^{-5}\,\mathrm{mol/L}$.
3. **Comparison:** a much smaller silver concentration is enough for AgCl, so **AgCl** precipitates first, even though $\mathrm{Ag_2CrO_4}$ has a smaller $K_\mathrm{sp}$.
4. **Chloride when chromate starts to precipitate:** $[\mathrm{Cl^-}] = 1.8 \cdot 10^{-10}/1.05 \cdot 10^{-5} = 1.7 \cdot 10^{-5}\,\mathrm{mol/L}$.
5. **Fraction of chloride precipitated:** $1 - 1.7 \cdot 10^{-5}/0.010 = 0.9983$, that is $99.83\,\%$.
6. **Use:** this is the basis of the **Mohr titration** of chloride with silver nitrate. Chromate is the indicator: when practically all the chloride has precipitated, a reddish-brown precipitate of $\mathrm{Ag_2CrO_4}$ appears and marks the end point. The remainder of $0.17\,\%$ is above the limit of $0.1\,\%$ from section 7, so in practice less chromate is used and the result is corrected with a blank titration.

## Drugače: Bolj natančno

**Activities and ionic strength.** Strictly, $K_\mathrm{sp} = a(\mathrm{A})^m\,a(\mathrm{B})^n$, where the activity is $a_i = \gamma_i\,c_i/c^\circ$. In solutions with many ions (a larger ionic strength $I = \tfrac12\sum c_i z_i^2$) the activity coefficients are $\gamma_i < 1$, so the concentrations must be larger for the product of the activities to equal $K_\mathrm{sp}$. The solubility of a sparingly soluble salt therefore **increases** somewhat in a solution of an inert electrolyte (e.g. $\mathrm{KNO_3}$): this is the **salt effect**, opposite to the common ion effect. For dilute solutions we estimate $\gamma_i$ with the Debye-Hückel limiting law $\log\gamma_i = -0.509\,z_i^2\sqrt{I}$ (water, $25\,^\circ\mathrm{C}$).

**The dependence of solubility on pH, quantitatively.** For hydroxides: from $K_\mathrm{sp}(\mathrm{Mg(OH)_2}) = 5.6 \cdot 10^{-12}$ and $[\mathrm{Mg^{2+}}] = 0.010\,\mathrm{mol/L}$, the precipitate starts to form at $[\mathrm{OH^-}] = \sqrt{5.6 \cdot 10^{-12}/0.010} = 2.4 \cdot 10^{-5}\,\mathrm{mol/L}$, that is at $\mathrm{pH} \approx 9.4$. For a salt $\mathrm{MA}$ of a weak acid, with the constant $K_\mathrm{a}$ of the acid $\mathrm{HA}$, the total solubility is

$$s = \sqrt{K_\mathrm{sp}\left(1 + \frac{[\mathrm{H^+}]}{K_\mathrm{a}}\right)},$$

because only part of the dissolved anion is in the form $\mathrm{A^-}$. For $[\mathrm{H^+}] \gg K_\mathrm{a}$ the solubility increases with the square root of the concentration of $\mathrm{H^+}$.

**Thermodynamics of dissolution.** $K_\mathrm{sp}$ is related to the standard Gibbs energy of dissolution, $\Delta G^\circ = -RT\ln K_\mathrm{sp}$. For $\mathrm{AgCl}$, $\Delta G^\circ = -8.314 \cdot 298 \cdot \ln(1.8 \cdot 10^{-10})\,\mathrm{J/mol} \approx +55.6\,\mathrm{kJ/mol}$. The temperature dependence is described by the van 't Hoff equation; most salts are more soluble at a higher temperature, because their dissolution is endothermic.

**Quality of a gravimetric precipitate.** The particle size depends on the **relative supersaturation** $(Q - S)/S$ (von Weimarn), where $Q$ here is the current concentration of the dissolved substance and $S$ the equilibrium solubility. A large supersaturation gives many tiny crystal nuclei (a colloidal precipitate, hard to filter), a small one gives fewer but larger crystals. That is why we precipitate from dilute, hot solutions, adding the reagent slowly with stirring, and leave the precipitate to age (Ostwald ripening: small crystals dissolve, large ones grow). Impurities in the precipitate (**coprecipitation**, occlusion, adsorption) are the main source of systematic errors in gravimetry.

## Preveri se

? Which is the correct expression for the solubility product of silver chromate $\mathrm{Ag_2CrO_4}$?
- $K_\mathrm{sp} = [\mathrm{Ag^+}][\mathrm{CrO_4^{2-}}]$
~ The formula has two silver ions, so the coefficient $2$ becomes an exponent; without it the expression applies to a salt of type AB.
+ $K_\mathrm{sp} = [\mathrm{Ag^+}]^2[\mathrm{CrO_4^{2-}}]$
- $K_\mathrm{sp} = \dfrac{[\mathrm{Ag^+}]^2[\mathrm{CrO_4^{2-}}]}{[\mathrm{Ag_2CrO_4}]}$
~ This is written as for a homogeneous equilibrium; a solid has activity $1$ and does not appear in the expression.
> From $\mathrm{Ag_2CrO_4(s) \rightleftharpoons 2\,Ag^+ + CrO_4^{2-}}$ we get the coefficient $2$ as an exponent. We do not write the solid in the expression.

? The solubility of a salt of type $\mathrm{AB}$ in water is $2.0 \cdot 10^{-4}\,\mathrm{mol/L}$. What is its $K_\mathrm{sp}$?
- $2.0 \cdot 10^{-4}$
~ That is simply the solubility $s$; for a salt AB there are two concentrations in the expression, so $K_\mathrm{sp} = s \cdot s$.
- $1.4 \cdot 10^{-2}$
~ The square root of the solubility was taken instead of its square; $K_\mathrm{sp}$ is smaller than $s$, not larger.
+ $4.0 \cdot 10^{-8}$
> For a salt $\mathrm{AB}$, $K_\mathrm{sp} = s^2 = (2.0 \cdot 10^{-4})^2 = 4.0 \cdot 10^{-8}$. $1.4 \cdot 10^{-2}$ is the square root of the solubility, not its square.

? The ion product in a solution is greater than $K_\mathrm{sp}$. What happens?
+ a precipitate forms
- the salt dissolves
~ Dissolution takes place when $Q < K_\mathrm{sp}$; here there are too many ions, not too few.
- nothing, the solution is saturated
~ It is saturated when $Q = K_\mathrm{sp}$; with a larger $Q$ it is supersaturated and equilibrium is only just being established.
> When $Q > K_\mathrm{sp}$ the solution is supersaturated; ions separate out as a precipitate until $Q = K_\mathrm{sp}$.

? What happens to the solubility of silver chloride if we add table salt to a saturated solution?
- it increases
~ It seems that more salt in the solution “helps” dissolution, but $\mathrm{Cl^-}$ is a common ion and pushes the equilibrium to the left.
+ it decreases
- it stays the same
~ It is $K_\mathrm{sp}$ that stays the same, not the solubility: with a larger $[\mathrm{Cl^-}]$, $[\mathrm{Ag^+}]$ must be smaller.
> The added $\mathrm{Cl^-}$ is a common ion; the equilibrium $\mathrm{AgCl(s) \rightleftharpoons Ag^+ + Cl^-}$ shifts to the left, part of the AgCl precipitates and the solubility decreases.

? A student calculates the solubility of $\mathrm{CaF_2}$ in pure water like this: $K_\mathrm{sp} = s^2$, $s = \sqrt{3.9 \cdot 10^{-11}} = 6.2 \cdot 10^{-6}\,\mathrm{mol/L}$. Where is the mistake?
+ Since $[\mathrm{F^-}] = 2s$, we have $K_\mathrm{sp} = 4s^3$ and $s = 2.1 \cdot 10^{-4}\,\mathrm{mol/L}$.
- The square root is calculated wrongly, the correct value is $6.2 \cdot 10^{-5}\,\mathrm{mol/L}$.
~ The square root is correct; the mistake is already in the expression for $K_\mathrm{sp}$, which does not take the two fluoride ions into account.
- The correct result is $s = \sqrt[3]{K_\mathrm{sp}} = 3.4 \cdot 10^{-4}\,\mathrm{mol/L}$.
~ The exponent $3$ is right, but the coefficient is missing: $(2s)^2 = 4s^2$, so $K_\mathrm{sp} = 4s^3$, not $s^3$.
- There is no mistake, $\mathrm{CaF_2}$ is a salt of type AB.
~ One formula unit gives one $\mathrm{Ca^{2+}}$ ion and two $\mathrm{F^-}$ ions, so it is a salt of type $\mathrm{AB_2}$.
> For a salt $\mathrm{AB_2}$, $K_\mathrm{sp} = s(2s)^2 = 4s^3$, so $s = \sqrt[3]{3.9 \cdot 10^{-11}/4} = 2.1 \cdot 10^{-4}\,\mathrm{mol/L}$, as in Example 2.

:::simboli
m | number of cations in the formula unit | | – | m(…) means the mass of a substance in g
n | number of anions in the formula unit | | – | n(…) means the amount of a substance in mol
z | charge of an ion | | – | z₊ of the cation, z₋ of the anion
K_\mathrm{sp} | solubility product | K_\mathrm{sp} = (ms)^m(ns)^n | – | concentrations in mol/L without the unit
Q | ion product | Q = [\mathrm{A}]^m[\mathrm{B}]^n | – | current concentrations after mixing
s | molar solubility | | mol/L
\gamma | mass solubility | \gamma = s\,M | g/L
\gamma_i | activity coefficient of an ion | | –
a_i | activity of an ion | | –
M | molar mass | | g/mol
a, b | numbers that balance the atoms of the key element | | – | gravimetric factor; for BaSO₄ a = b = 1; a(…) means activity
K_\mathrm{a} | acid dissociation constant of the weak acid HA | | –
w | mass fraction of the analyte in the sample | w = \frac{m(\text{analyte})}{m(\text{sample})} | –
:::
