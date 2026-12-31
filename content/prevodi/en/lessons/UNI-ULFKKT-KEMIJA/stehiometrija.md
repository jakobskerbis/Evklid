---
izvirnik: f602670bf2ee
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On the way to the seaside a car uses about $7\,\mathrm{kg}$ of petrol, yet about $22\,\mathrm{kg}$ of carbon dioxide comes out of the exhaust, three times more than there was fuel. The mass did not come from nothing: every carbon atom from the fuel took two oxygen atoms from the air with it. You cannot do such a calculation with grams, only by counting particles, with moles. Stoichiometry is the bridge between the balance and the equation: from the mass you calculate the amount, from the equation the ratio, and then back to the mass of the product. With it you prepare a reaction mixture, predict which raw material will run out, and find the formula of an unknown compound from combustion analysis, whether you are synthesising a drug or fertilising a field.

## Razlaga

From the equation $\mathrm{2\,H_2 + O_2 \to 2\,H_2O}$ you want to calculate how much oxygen you need for $2\,\mathrm{g}$ of hydrogen. The tempting answer is $1\,\mathrm{g}$, since the coefficient of oxygen is half as large. The correct answer, however, is about $15.9\,\mathrm{g}$, because an oxygen molecule is almost $16$ times heavier than a hydrogen molecule: coefficients count **particles**, not grams. So first we need a quantity that counts particles.

**1. Amount of substance.** The amount of substance $n$ is a base physical quantity with the unit **mole**. One mole contains exactly $N_\mathrm{A} = 6.022\,140\,76 \cdot 10^{23}$ elementary entities (atoms, molecules, ions, formula units). $N_\mathrm{A}$ is the **Avogadro constant** with the unit $\mathrm{mol^{-1}}$. The number of particles is

$$N = n\,N_\mathrm{A}.$$

**2. Molar mass.** The molar mass $M$ is the mass of one mole of a substance, $M = m/n$, unit $\mathrm{g/mol}$. It is numerically equal to the relative molecular mass $M_\mathrm{r}$, which we obtain as the sum of the relative atomic masses from the periodic table. For water: $M(\mathrm{H_2O}) = 2 \cdot 1.008 + 16.00 \approx 18.02\,\mathrm{g/mol}$. The most common conversion is

$$n = \frac{m}{M}.$$

For gases we also have $n = pV/(RT)$, and for solutions $n = c\,V$ (see the lessons on gases and solutions). The amount of substance is the “common language”: we first convert a mass, a gas volume or a solution volume into an amount.

**3. Mass fraction of an element in a compound.** From the formula we calculate what share of the mass belongs to each element:

$$w(\mathrm{X}) = \frac{N(\mathrm{X})\,A_\mathrm{r}(\mathrm{X})}{M_\mathrm{r}(\text{compound})},$$

where $N(\mathrm{X})$ is the number of X atoms in the formula. *Derivation:* $1\,\mathrm{mol}$ of the compound has mass $M$ and contains $N(\mathrm{X})\,\mathrm{mol}$ of X atoms with mass $N(\mathrm{X})\,M(\mathrm{X})$; the ratio of the masses does not depend on the size of the sample. In water $w(\mathrm{H}) = 2.016/18.02 \approx 0.112$.

**4. Stoichiometric coefficients.** A balanced equation has the same number of atoms of each element (and the same charge) on both sides. The coefficients give the ratio of **amounts**, not of masses. From the equation

$$\mathrm{C_6H_{12}O_6 + 6\,O_2 \longrightarrow 6\,CO_2 + 6\,H_2O}$$

it follows that $n(\mathrm{CO_2}) : n(\mathrm{C_6H_{12}O_6}) = 6 : 1$, while the masses are in an entirely different ratio. In general, for a reactant A and a product B with coefficients $\nu_\mathrm{A}$ and $\nu_\mathrm{B}$:

$$\frac{n(\mathrm{A})}{\nu_\mathrm{A}} = \frac{n(\mathrm{B})}{\nu_\mathrm{B}},$$

where $n(\mathrm{A})$ is the amount of the reactant that has reacted and $n(\mathrm{B})$ is the amount of the product formed.

**Justification using the extent of reaction.** Let a single reaction $\sum_i \nu_i \mathrm{B}_i = 0$ take place (the stoichiometric numbers $\nu_i$ are positive for products and negative for reactants). Because each “turn” of the reaction involves all the substances at once, the amount of each substance changes in proportion to its coefficient: $n_i = n_{i,0} + \nu_i\,\xi$, where $\xi$ is the **extent of reaction** (unit mol), the same for all the substances. Hence $\Delta n_i/\nu_i = \xi$ for every $i$, which is the relation above (for a reactant, $-\Delta n_i$ is the amount that has reacted and $|\nu_i|$ is its coefficient). If side reactions take place at the same time, the relation for a single equation no longer holds.

:::premisli
You mix $10\,\mathrm{g}$ of hydrogen and $10\,\mathrm{g}$ of oxygen. Do they react with nothing left over, given that the masses are equal?
---
No. $n(\mathrm{H_2}) = 10/2.016 = 4.96\,\mathrm{mol}$, $n(\mathrm{O_2}) = 10/32.00 = 0.3125\,\mathrm{mol}$. For $0.3125\,\mathrm{mol}$ of oxygen only $0.625\,\mathrm{mol}$ of hydrogen ($1.26\,\mathrm{g}$) is needed, so about $8.74\,\mathrm{g}$ of hydrogen is left over. Equal masses mean very different numbers of particles.
:::

**5. The path of the calculation.** Almost every stoichiometry problem has three steps:

1. **mass of A → amount of A** ($n = m/M$),
2. **amount of A → amount of B** (ratio of the coefficients),
3. **amount of B → mass of B** ($m = n\,M$).

**6. The limiting reactant.** When the reactants are not mixed in the stoichiometric ratio (the ratio of the coefficients), one of them will run out first. This is the **limiting reactant**: it determines how much product can form. The other reactants are in **excess**. We find the limiting reactant by calculating the ratio $n/\nu$ for each reactant; the smallest ratio belongs to the limiting reactant. Equivalently: we calculate how much product each reactant would give on its own and take the smaller value.

*Proof:* for a reactant $\nu_i < 0$, so $n_i = n_{i,0} - |\nu_i|\,\xi \ge 0$ holds only for $\xi \le n_{i,0}/|\nu_i|$. This must be true for all the reactants at once, so the maximum possible extent is

$$\xi_\text{max} = \min_{i\ \text{reactants}} \frac{n_{i,0}}{|\nu_i|},$$

and the reactant for which the minimum is reached is used up first. The theoretical amount of the product P is $\nu_\mathrm{P}\,\xi_\text{max}$.

**7. Yield.** The **theoretical yield** is the mass (or amount) of product calculated from the limiting reactant, assuming that the reaction goes to completion and without losses. In practice we get less: the reaction may reach equilibrium, side reactions take place, and part of the product is lost during filtration and recrystallisation. The **percentage yield** of a reaction is

$$\eta = \frac{m_\text{actual}}{m_\text{theoretical}} \cdot 100\,\%.$$

In a multi-step synthesis the yields of the individual steps multiply: three steps of $80\,\%$ each give only $0.8^3 \approx 51\,\%$ overall. *Proof* (for yields expressed in amounts, and steps in which the product of the previous step is the limiting reactant of the next): step $k$ gives $n_k = \eta_k \cdot \nu_k n_{k-1}$, where $\nu_k$ is the stoichiometric ratio of that step. After $s$ steps we have $n_s = (\eta_1\eta_2\cdots\eta_s)(\nu_1\cdots\nu_s)\,n_0$, and in theory $(\nu_1\cdots\nu_s)\,n_0$; their ratio is $\eta_1\eta_2\cdots\eta_s$.

:::premisli
In a practical class, a fellow student calculates a yield of $108\,\%$ and is proud of a very good reaction. What do you tell them?
---
No more product can form than the limiting reactant allows, so a yield above $100\,\%$ means there is an error. Most often the product is still damp or impure (solvent and by-products increase the mass), but there may also be an error in the calculation of the theoretical mass.
:::

**8. Empirical and molecular formula.** The **empirical formula** gives the smallest whole-number ratio of atoms in a compound (for glucose $\mathrm{CH_2O}$). The **molecular formula** gives the actual number of atoms in a molecule ($\mathrm{C_6H_{12}O_6}$) and is a whole-number multiple of the empirical one. Procedure:

1. from the mass fractions (or masses) calculate the **amounts** of the elements, e.g. per $100\,\mathrm{g}$ of compound,
2. divide all the amounts by the smallest one,
3. if the ratios are not whole numbers, multiply them by a small whole number ($1.5 \to \cdot 2$; $1.33 \to \cdot 3$),
4. obtain the molecular formula from the molar mass: $k = M(\text{compound})/M(\text{empirical formula})$.

In the **combustion analysis** of an organic compound, all the carbon ends up in $\mathrm{CO_2}$ and all the hydrogen in $\mathrm{H_2O}$. From the masses of these products we calculate the masses of C and H, and obtain the oxygen as the difference from the mass of the sample. Conditions: combustion is complete, the sample is pure and contains only C, H and O (otherwise the other elements must be determined separately); because some of the oxygen in the products came from the air, we do not calculate the oxygen from the products. Combustion analysis alone gives only the empirical formula; for the molecular formula we also need an independently measured molar mass, e.g. from the vapour density ($M = mRT/(pV)$) or mass spectrometry.

## Rešeni primeri

### Example 1 (easier)

On the way up Triglav a hiker eats an energy bar with $45.0\,\mathrm{g}$ of glucose $\mathrm{C_6H_{12}O_6}$, which the cells oxidise completely (just as in combustion). How many grams of carbon dioxide are formed? Use $A_\mathrm{r}(\mathrm{C}) = 12.01$, $A_\mathrm{r}(\mathrm{H}) = 1.008$, $A_\mathrm{r}(\mathrm{O}) = 16.00$.

**Podatki:** $m(\mathrm{C_6H_{12}O_6}) = 45.0\,\mathrm{g}$, $A_\mathrm{r}(\mathrm{C}) = 12.01$, $A_\mathrm{r}(\mathrm{H}) = 1.008$, $A_\mathrm{r}(\mathrm{O}) = 16.00$, reaction: $\mathrm{C_6H_{12}O_6 + 6\,O_2 \to 6\,CO_2 + 6\,H_2O}$
**Iščemo:** the mass $m(\mathrm{CO_2})$

:::formula
$n = \dfrac{m}{M}$, $\quad n(\mathrm{CO_2}) = 6\,n(\mathrm{C_6H_{12}O_6})$, $\quad m = n\,M$
:::

**Rešitev:**

1. Molar masses: $M(\mathrm{C_6H_{12}O_6}) = 6 \cdot 12.01 + 12 \cdot 1.008 + 6 \cdot 16.00 \approx 180.16\,\mathrm{g/mol}$, $M(\mathrm{CO_2}) = 12.01 + 2 \cdot 16.00 = 44.01\,\mathrm{g/mol}$.
2. Amount of glucose (the equation relates amounts, not masses): $n = 45.0\,\mathrm{g} / 180.16\,\mathrm{g/mol} = 0.2498\,\mathrm{mol}$.
3. From the equation (coefficient $6$ for $\mathrm{CO_2}$ to $1$ for glucose): $n(\mathrm{CO_2}) = 6 \cdot 0.2498\,\mathrm{mol} = 1.499\,\mathrm{mol}$.
4. Mass: $m(\mathrm{CO_2}) = 1.499\,\mathrm{mol} \cdot 44.01\,\mathrm{g/mol} \approx 66.0\,\mathrm{g}$.
5. Answer: the combustion produces approximately $66.0\,\mathrm{g}$ of carbon dioxide, which is more than the mass of the glucose, because the carbon combines with oxygen from the air.

### Example 2

For the aluminothermic reaction $\mathrm{Fe_2O_3 + 2\,Al \to Al_2O_3 + 2\,Fe}$ we mix $20.0\,\mathrm{g}$ of aluminium and $50.0\,\mathrm{g}$ of iron(III) oxide. We obtain $30.5\,\mathrm{g}$ of iron. Which reactant is limiting, how much iron could form, what is the yield, and how much of the excess reactant is left? $M(\mathrm{Al}) = 26.98\,\mathrm{g/mol}$, $M(\mathrm{Fe}) = 55.85\,\mathrm{g/mol}$, $M(\mathrm{Fe_2O_3}) = 159.70\,\mathrm{g/mol}$.

**Podatki:** $m(\mathrm{Al}) = 20.0\,\mathrm{g}$, $m(\mathrm{Fe_2O_3}) = 50.0\,\mathrm{g}$, $m_\text{actual}(\mathrm{Fe}) = 30.5\,\mathrm{g}$, $M(\mathrm{Al}) = 26.98\,\mathrm{g/mol}$, $M(\mathrm{Fe}) = 55.85\,\mathrm{g/mol}$, $M(\mathrm{Fe_2O_3}) = 159.70\,\mathrm{g/mol}$, equation $\mathrm{Fe_2O_3 + 2\,Al \to Al_2O_3 + 2\,Fe}$
**Iščemo:** the limiting reactant, the theoretical mass of iron, the yield $\eta$ and the mass of the reactant left over

:::formula
The limiting reactant has the smallest ratio $n/\nu$. $\quad \eta = \dfrac{m_\text{actual}}{m_\text{theoretical}} \cdot 100\,\%$
:::

**Rešitev:**

1. Amounts (we may compare only amounts, not masses): $n(\mathrm{Al}) = 20.0 / 26.98 = 0.7413\,\mathrm{mol}$, $n(\mathrm{Fe_2O_3}) = 50.0 / 159.70 = 0.3131\,\mathrm{mol}$.
2. The ratios $n/\nu$: for $\mathrm{Al}$ $0.7413/2 = 0.3706\,\mathrm{mol}$, for $\mathrm{Fe_2O_3}$ $0.3131/1 = 0.3131\,\mathrm{mol}$. It is smaller for $\mathrm{Fe_2O_3}$, so **iron(III) oxide is the limiting reactant**. (Check: for $0.3131\,\mathrm{mol}$ of $\mathrm{Fe_2O_3}$ we need $0.6262\,\mathrm{mol}$ of Al, and we have $0.7413\,\mathrm{mol}$.)
3. The theoretical value comes from the limiting reactant, because it runs out first: $n(\mathrm{Fe}) = 2 \cdot 0.3131 = 0.6262\,\mathrm{mol}$, $m(\mathrm{Fe}) = 0.6262 \cdot 55.85 \approx 34.97\,\mathrm{g}$.
4. Yield: $\eta = 30.5 / 34.97 \cdot 100\,\% \approx 87.2\,\%$.
5. Excess: $0.6262\,\mathrm{mol}$ of Al is used up, $0.7413 - 0.6262 = 0.1151\,\mathrm{mol}$ is left, which is $0.1151 \cdot 26.98 \approx 3.11\,\mathrm{g}$ of aluminium.
6. Answer: the limiting reactant is $\mathrm{Fe_2O_3}$; at most $35.0\,\mathrm{g}$ of iron can form, the yield is $87.2\,\%$, and approximately $3.11\,\mathrm{g}$ of aluminium is left unused.

### Example 3 (harder)

Combustion of $0.2000\,\mathrm{g}$ of a volatile liquid that contains only carbon, hydrogen and oxygen gives $0.3565\,\mathrm{g}$ of $\mathrm{CO_2}$ and $0.1460\,\mathrm{g}$ of $\mathrm{H_2O}$. When $0.250\,\mathrm{g}$ of the same substance is completely vaporised at $100.0\,^\circ\mathrm{C}$ and $101.3\,\mathrm{kPa}$, the vapour occupies $103.4\,\mathrm{mL}$. Determine the empirical and the molecular formula. $M(\mathrm{CO_2}) = 44.01\,\mathrm{g/mol}$, $M(\mathrm{H_2O}) = 18.02\,\mathrm{g/mol}$, $A_\mathrm{r}$: C $12.01$, H $1.008$, O $16.00$, $R = 8.314\,\mathrm{J/(mol\,K)}$.

**Podatki:** $m(\text{sample}) = 0.2000\,\mathrm{g}$, $m(\mathrm{CO_2}) = 0.3565\,\mathrm{g}$, $m(\mathrm{H_2O}) = 0.1460\,\mathrm{g}$, vapour: $m = 0.250\,\mathrm{g}$, $T = 373.15\,\mathrm{K}$, $p = 101.3\,\mathrm{kPa}$, $V = 103.4\,\mathrm{mL}$, $M(\mathrm{CO_2}) = 44.01\,\mathrm{g/mol}$, $M(\mathrm{H_2O}) = 18.02\,\mathrm{g/mol}$, $A_\mathrm{r}(\mathrm{C}) = 12.01$, $A_\mathrm{r}(\mathrm{H}) = 1.008$, $A_\mathrm{r}(\mathrm{O}) = 16.00$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** the empirical and the molecular formula

:::formula
$n(\mathrm{C}) = n(\mathrm{CO_2})$, $\quad n(\mathrm{H}) = 2\,n(\mathrm{H_2O})$, $\quad m(\mathrm{O}) = m(\text{sample}) - m(\mathrm{C}) - m(\mathrm{H})$, $\quad M = \dfrac{mRT}{pV}$, $\quad k = \dfrac{M(\text{compound})}{M(\text{empirical formula})}$
:::

**Rešitev:**

1. Carbon (all the carbon of the sample is in $\mathrm{CO_2}$, one C atom per molecule): $n(\mathrm{C}) = 0.3565 / 44.01 = 0.008\,100\,\mathrm{mol}$, $m(\mathrm{C}) = 0.008\,100 \cdot 12.01 = 0.097\,29\,\mathrm{g}$.
2. Hydrogen (two H atoms per water molecule): $n(\mathrm{H}) = 2 \cdot 0.1460 / 18.02 = 0.016\,20\,\mathrm{mol}$, $m(\mathrm{H}) = 0.016\,20 \cdot 1.008 = 0.016\,33\,\mathrm{g}$.
3. Oxygen as the difference, because some of the oxygen in the products came from the air: $m(\mathrm{O}) = 0.2000 - 0.097\,29 - 0.016\,33 = 0.086\,38\,\mathrm{g}$, $n(\mathrm{O}) = 0.086\,38/16.00 = 0.005\,399\,\mathrm{mol}$.
4. We divide by the smallest amount ($0.005\,399$): $\mathrm{C} : \mathrm{H} : \mathrm{O} = 1.500 : 3.001 : 1.000$. The ratio $1.5$ is not a rounding error, so we multiply everything by $2$: $3 : 6 : 2$. The empirical formula is $\mathrm{C_3H_6O_2}$.
5. Molar mass from the ideal gas equation (under these conditions the vapour behaves approximately ideally): $M = \dfrac{0.250\,\mathrm{g} \cdot 8.314\,\mathrm{J/(mol\,K)} \cdot 373.15\,\mathrm{K}}{101.3 \cdot 10^3\,\mathrm{Pa} \cdot 1.034 \cdot 10^{-4}\,\mathrm{m^3}} \approx 74.0\,\mathrm{g/mol}$.
6. $M(\mathrm{C_3H_6O_2}) = 3 \cdot 12.01 + 6 \cdot 1.008 + 2 \cdot 16.00 \approx 74.08\,\mathrm{g/mol}$, $k = 74.0/74.08 \approx 1$.
7. Answer: the empirical and molecular formulas are the same, $\mathrm{C_3H_6O_2}$ (e.g. methyl acetate or ethyl formate; the formula alone does not distinguish between isomers).

### Example 4: your turn

On a camping trip you cook on a stove that uses up a whole cartridge with $220\,\mathrm{g}$ of propane $\mathrm{C_3H_8}$. How many grams of carbon dioxide are formed? Reaction: $\mathrm{C_3H_8 + 5\,O_2 \to 3\,CO_2 + 4\,H_2O}$; $A_\mathrm{r}(\mathrm{C}) = 12.01$, $A_\mathrm{r}(\mathrm{H}) = 1.008$, $M(\mathrm{CO_2}) = 44.01\,\mathrm{g/mol}$.

**Podatki:** $m(\mathrm{C_3H_8}) = 220\,\mathrm{g}$, $A_\mathrm{r}(\mathrm{C}) = 12.01$, $A_\mathrm{r}(\mathrm{H}) = 1.008$, $M(\mathrm{CO_2}) = 44.01\,\mathrm{g/mol}$, equation $\mathrm{C_3H_8 + 5\,O_2 \to 3\,CO_2 + 4\,H_2O}$
**Iščemo:** the mass $m(\mathrm{CO_2})$

:::formula
$n = \dfrac{m}{M}$, $\quad n(\mathrm{CO_2}) = 3\,n(\mathrm{C_3H_8})$, $\quad m = n\,M$
:::

**Rešitev:**

1. Molar mass (the sum of the atomic masses according to the formula): $M(\mathrm{C_3H_8}) = 3 \cdot 12.01 + 8 \cdot 1.008 \approx 44.09\,\mathrm{g/mol}$.
2. Amount of propane, because the equation relates amounts: $n = 220\,\mathrm{g} / 44.09\,\mathrm{g/mol} \approx 4.990\,\mathrm{mol}$.
3. From the equation (three C atoms give three $\mathrm{CO_2}$ molecules): $n(\mathrm{CO_2}) = 3 \cdot 4.990\,\mathrm{mol} = 14.97\,\mathrm{mol}$.
4. Calculate the mass of $\mathrm{CO_2}$ yourself.

:::premisli
How much $\mathrm{CO_2}$ is formed, and why is this more than the mass of propane in the cartridge?
---
$m(\mathrm{CO_2}) = 14.97\,\mathrm{mol} \cdot 44.01\,\mathrm{g/mol} \approx 659\,\mathrm{g}$, three times more than the $220\,\mathrm{g}$ of propane. Each carbon atom combines with two oxygen atoms from the air, just as with the car in the introduction.
:::

## Pogoste napake

- **Mass ratio instead of amount ratio.** The coefficients in an equation apply to moles. It does not follow from $\mathrm{2\,H_2 + O_2 \to 2\,H_2O}$ that $2\,\mathrm{g}$ of hydrogen reacts with $1\,\mathrm{g}$ of oxygen; the correct ratio is $4.03\,\mathrm{g}$ of $\mathrm{H_2}$ to $32.00\,\mathrm{g}$ of $\mathrm{O_2}$.
- **Unbalanced equation.** Before every calculation, check that the equation is balanced. A wrong coefficient spoils all the steps that follow.
- **Limiting reactant chosen by the smaller mass.** The reactant with the smaller mass is not necessarily limiting. In Example 2 there is less aluminium by mass ($20\,\mathrm{g}$ against $50\,\mathrm{g}$), yet it is in excess. Compare $n/\nu$.
- **Yield from the reactant in excess.** The theoretical yield is always calculated from the limiting reactant. A yield above $100\,\%$ means an error (or a damp, impure product).
- **Rounding in intermediate steps.** For an empirical formula, round the ratio only at the end. A ratio of $1.5$ is not $2$; it means that you must multiply everything by $2$.
- **Atoms and molecules.** $1\,\mathrm{mol}$ of $\mathrm{O_2}$ contains $2\,\mathrm{mol}$ of oxygen atoms. With $M$ and $N_\mathrm{A}$, always write down which particles you mean.
- **Oxygen in combustion analysis.** Oxygen cannot be calculated from the masses of $\mathrm{CO_2}$ and $\mathrm{H_2O}$, because some of the oxygen came from the air; we obtain it as the difference from the mass of the sample.

## Povzetek

- $n = m/M = N/N_\mathrm{A}$, $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$; for gases $n = pV/(RT)$, for solutions $n = cV$.
- The coefficients of a balanced equation are ratios of amounts: $n(\mathrm{A})/\nu_\mathrm{A} = n(\mathrm{B})/\nu_\mathrm{B}$.
- Path: mass → amount → ratio from the equation → amount → mass.
- The **limiting reactant** has the smallest $n/\nu$ and determines the theoretical yield; the others are in excess.
- **Percentage yield** $\eta = m_\text{actual}/m_\text{theoretical} \cdot 100\,\%$; for several steps the yields multiply.
- **Empirical formula**: amounts of the elements, divide by the smallest, multiply up to whole numbers; the **molecular formula** is $k$ times the empirical one, $k = M/M_\text{emp}$.

## Za izpit

You must be able to state:

- the definitions of the mole (SI 2019), the Avogadro constant and the molar mass, and the relation $n = m/M = N/N_\mathrm{A}$;
- the definition of the extent of reaction $n_i = n_{i,0} + \nu_i\xi$ and, derived from it, the fact that the coefficients are ratios of amounts;
- the definition of the limiting reactant and the proof that it has the smallest $n_{i,0}/|\nu_i|$ ($\xi_\text{max}$);
- the definitions of theoretical yield and percentage yield, and the proof that the yields of consecutive steps multiply;
- the definitions of the empirical and molecular formula, and the conditions of combustion analysis.

### Task 1

Acetylsalicylic acid ($\mathrm{C_9H_8O_4}$, $M = 180.16\,\mathrm{g/mol}$) is prepared from salicylic acid ($\mathrm{C_7H_6O_3}$, $M = 138.12\,\mathrm{g/mol}$) and acetic anhydride ($\mathrm{C_4H_6O_3}$, $M = 102.09\,\mathrm{g/mol}$, $\rho = 1.08\,\mathrm{g/mL}$): $\mathrm{C_7H_6O_3 + C_4H_6O_3 \to C_9H_8O_4 + CH_3COOH}$. We mix $5.00\,\mathrm{g}$ of salicylic acid and $7.00\,\mathrm{mL}$ of acetic anhydride and obtain $5.20\,\mathrm{g}$ of crude product, in which the mass fraction of acetylsalicylic acid is $95.0\,\%$. a) Which reactant is limiting, and how much of the excess reactant is left? b) What is the yield? c) How much salicylic acid do we need for $100\,\mathrm{g}$ of pure acetylsalicylic acid at the same yield?

**Rešitev:**

1. Amounts: $n(\text{salicylic acid}) = 5.00/138.12\,\mathrm{mol} = 0.036\,20\,\mathrm{mol}$; the acetic anhydride has a mass of $7.00\,\mathrm{mL} \cdot 1.08\,\mathrm{g/mL} = 7.56\,\mathrm{g}$, so $n = 7.56/102.09\,\mathrm{mol} = 0.074\,05\,\mathrm{mol}$.
2. Both coefficients are $1$, so $n/\nu$ is smaller for salicylic acid: it is the **limiting reactant**, $\xi_\text{max} = 0.036\,20\,\mathrm{mol}$.
3. Excess: $0.074\,05 - 0.036\,20 = 0.037\,85\,\mathrm{mol}$ of acetic anhydride, which is $0.037\,85 \cdot 102.09\,\mathrm{g} \approx 3.86\,\mathrm{g}$.
4. Theoretical mass: $m_\text{theoretical} = 0.036\,20 \cdot 180.16\,\mathrm{g} = 6.522\,\mathrm{g}$.
5. Actual mass of pure product (we do not count the impurities): $5.20 \cdot 0.950\,\mathrm{g} = 4.94\,\mathrm{g}$; $\eta = 4.94/6.522 \cdot 100\,\% \approx 75.7\,\%$.
6. c) For $100\,\mathrm{g}$ of product we need $100/180.16\,\mathrm{mol} = 0.5551\,\mathrm{mol}$ in theory; at a yield of $\eta = 0.7574$ we must take $0.5551/0.7574\,\mathrm{mol} = 0.7329\,\mathrm{mol}$ of salicylic acid, which is $0.7329 \cdot 138.12\,\mathrm{g} \approx 101\,\mathrm{g}$.
7. Answer: salicylic acid is limiting, about $3.86\,\mathrm{g}$ of acetic anhydride is left, the yield is about $75.7\,\%$, and for $100\,\mathrm{g}$ of product we need about $101\,\mathrm{g}$ of salicylic acid.

### Task 2

Let a single reaction $\sum_i \nu_i \mathrm{B}_i = 0$ take place. a) Define the extent of reaction precisely and prove that the mass of the system stays constant during the reaction if the equation is balanced. b) Define the limiting reactant precisely and prove that it is the reactant with the smallest $n_{i,0}/|\nu_i|$. c) Discuss, with reasons, whether the reactant with the smallest amount is necessarily the limiting one.

**Rešitev:**

1. a) The extent of reaction $\xi$ is a quantity with the unit mol for which $n_i = n_{i,0} + \nu_i\xi$ holds for all the substances; at $\xi = 1\,\mathrm{mol}$ the reaction has taken place once on the molar scale, as written.
2. Mass of the system: $m = \sum_i n_i M_i = \sum_i n_{i,0}M_i + \xi\sum_i \nu_i M_i$.
3. A balanced equation has the same number of atoms of each element on both sides; since $M_i$ is the sum of the molar masses of the atoms, $\sum_i \nu_i M_i = 0$. So $m = \sum_i n_{i,0}M_i$ for every $\xi$: mass is conserved.
4. b) The limiting reactant is the reactant that is used up first when the reaction goes to completion, and which therefore determines the maximum extent. For a reactant $\nu_i < 0$, and the condition $n_i \ge 0$ gives $\xi \le n_{i,0}/|\nu_i|$. All the conditions together give $\xi_\text{max} = \min_i n_{i,0}/|\nu_i|$; at this $\xi$ the amount of the reactant for which the minimum is reached is $0$, while the amounts of the others are still non-negative.
5. c) No. For $\mathrm{2\,H_2 + O_2 \to 2\,H_2O}$ with $1.0\,\mathrm{mol}$ of $\mathrm{H_2}$ and $0.60\,\mathrm{mol}$ of $\mathrm{O_2}$ there is less oxygen, but $n/|\nu|$ is $0.50\,\mathrm{mol}$ for hydrogen and $0.60\,\mathrm{mol}$ for oxygen: hydrogen is limiting, and $0.10\,\mathrm{mol}$ of oxygen is left.
6. Answer: mass is conserved because $\sum_i \nu_i M_i = 0$; the limiting reactant is determined by the smallest $n_{i,0}/|\nu_i|$, not by the smallest amount or mass.

## Drugače: Na sliki

Every stoichiometric calculation is a path on this map:

:::risba skica
opis: A map of a stoichiometric calculation. At the top left is the mass of substance A in grams; a downward arrow labelled “divide by M(A)” leads to the amount of A in moles. From the amount of A, a horizontal arrow labelled “times the ratio of coefficients ν(B)/ν(A)” leads to the amount of B in moles. From the amount of B, an upward arrow labelled “times M(B)” leads to the mass of B in grams. Below the amount of A are two other inputs: gas, n = pV/(RT), and solution, n = cV. Below the amount of B are two other outputs: gas, V = nRT/p, and solution, c = n/V. No direct arrow connects the masses of A and B.
območje: 0; 0 .. 12; 8
napis: 2,5; 7,4 | mass of A (g) | sredina | debelo
puščica: 2,5; 6,9 -> 2,5; 5,6 | : M(A) | desno
pravokotnik: 0,8; 3,5 .. 4,2; 5,5 | modra
napis: 2,5; 4,9 | amount of A | sredina | debelo
napis: 2,5; 4,1 | (mol) | sredina
puščica: 4,3; 4,5 -> 7,7; 4,5 | · ν_B/ν_A | nad
pravokotnik: 7,8; 3,5 .. 11,2; 5,5 | modra
napis: 9,5; 4,9 | amount of B | sredina | debelo
napis: 9,5; 4,1 | (mol) | sredina
puščica: 9,5; 5,6 -> 9,5; 6,9 | · M(B) | desno
napis: 9,5; 7,4 | mass of B (g) | sredina | debelo
puščica: 2,5; 2,2 -> 2,5; 3,4 | | | siva
napis: 2,5; 1,6 | gas: n = pV/(RT) | sredina
napis: 2,5; 0,6 | solution: n = cV | sredina
puščica: 9,5; 3,4 -> 9,5; 2,2 | | | siva
napis: 9,5; 1,6 | gas: V = nRT/p | sredina
napis: 9,5; 0,6 | solution: c = n/V | sredina
:::

The horizontal path always goes through the **amount of substance**. We never connect the masses of two different substances directly.

Picture the limiting reactant as assembling bicycles: each bicycle needs $1$ frame and $2$ wheels. From $10$ frames and $14$ wheels you can assemble only $7$ bicycles (the wheels are limiting, ratio $14/2 = 7 < 10/1$), and $3$ frames are left. In the reaction in Example 2 the “frames” are $\mathrm{Fe_2O_3}$ units and the “wheels” are Al atoms, except that there it is the $\mathrm{Fe_2O_3}$ that is limiting.

## Drugače: Uporaba v stroki

**Pharmaceutical industry.** The synthesis of an active pharmaceutical ingredient often has ten or more steps. If each has a yield of $90\,\%$, the overall yield is $0.9^{10} \approx 35\,\%$. That is why process chemists look for shorter routes, deliberately make the more expensive reactant the limiting one, and add the cheaper one in excess (like the acetic anhydride in Task 1).

**Analytical laboratory: elemental analysis.** An automatic CHN analyser burns a sample of a few milligrams in oxygen, then separates and measures the $\mathrm{CO_2}$, $\mathrm{H_2O}$ and $\mathrm{N_2}$ formed. When a new compound is published, the measured mass fractions must not differ from those calculated from the formula by more than about $0.4$ percentage points, which serves as a criterion of purity.

**Engineering: the airbag.** In a collision sodium azide decomposes: $\mathrm{2\,NaN_3 \to 2\,Na + 3\,N_2}$. From $65.0\,\mathrm{g}$ of $\mathrm{NaN_3}$ ($M = 65.02\,\mathrm{g/mol}$, so $1.000\,\mathrm{mol}$) we get $1.500\,\mathrm{mol}$ of nitrogen, which at $25\,^\circ\mathrm{C}$ and $100\,\mathrm{kPa}$ is about $37.2\,\mathrm{L}$. Too little azide means a soft airbag, too much a dangerously hard one.

**Physiology and clinical nutrition.** In the complete oxidation of glucose (Example 1), each mole uses up $6\,\mathrm{mol}$ of $\mathrm{O_2}$ and forms $6\,\mathrm{mol}$ of $\mathrm{CO_2}$. The ratio $n(\mathrm{CO_2})/n(\mathrm{O_2})$, the **respiratory quotient**, is $1$ for carbohydrates and about $0.7$ for fats; by measuring it in exhaled air (indirect calorimetry), clinicians estimate what the body is using as fuel.

**Agronomy.** For $120\,\mathrm{kg}$ of nitrogen per hectare, with a mass fraction of nitrogen in $\mathrm{NH_4NO_3}$ of $2 \cdot 14.01 / 80.05 \approx 0.35$, approximately $343\,\mathrm{kg}$ of fertiliser must be spread.

## Drugače: Korak za korakom s številkami

How many grams of water are formed if we mix $3.00\,\mathrm{g}$ of hydrogen and $16.0\,\mathrm{g}$ of oxygen? Reaction: $\mathrm{2\,H_2 + O_2 \to 2\,H_2O}$; $M(\mathrm{H_2}) = 2.016\,\mathrm{g/mol}$, $M(\mathrm{O_2}) = 32.00\,\mathrm{g/mol}$, $M(\mathrm{H_2O}) = 18.02\,\mathrm{g/mol}$.

1. **Amounts:** $n(\mathrm{H_2}) = 3.00/2.016 = 1.488\,\mathrm{mol}$, $n(\mathrm{O_2}) = 16.0/32.00 = 0.500\,\mathrm{mol}$.
2. **The ratios $n/\nu$:** hydrogen $1.488/2 = 0.744$, oxygen $0.500/1 = 0.500$. It is smaller for oxygen, so **oxygen is limiting**.
3. **Product:** $n(\mathrm{H_2O}) = 2 \cdot 0.500 = 1.000\,\mathrm{mol}$, $m(\mathrm{H_2O}) \approx 18.02\,\mathrm{g}$.
4. **Excess:** $2 \cdot 0.500 = 1.000\,\mathrm{mol}$ of $\mathrm{H_2}$ is used up, $0.488\,\mathrm{mol}$ is left, which is $0.488 \cdot 2.016 \approx 0.98\,\mathrm{g}$.
5. **Check with the law of conservation of mass:** before the reaction $3.00 + 16.0 = 19.0\,\mathrm{g}$, after the reaction $18.02 + 0.98 = 19.0\,\mathrm{g}$. They agree.

## Drugače: Bolj natančno

**Definition of the mole (SI, 2019).** The mole is defined by the agreed value of the Avogadro constant: $N_\mathrm{A} = 6.022\,140\,76 \cdot 10^{23}\,\mathrm{mol^{-1}}$ exactly. The molar mass of carbon-12 is therefore no longer exactly $12\,\mathrm{g/mol}$ but a measured quantity, which differs from this value only at about the tenth significant figure; for all practical calculations the difference is negligible. The relative atomic masses in the periodic table are averages over the natural isotopic composition and are therefore given as intervals in some cases.

**Extent of reaction and yield.** With the extent of reaction $\xi$ from the Explanation, the yield is simply $\eta = \xi_\text{actual}/\xi_\text{max}$, regardless of whether we measure it by the mass or by the amount of the product. In Example 2 $\xi_\text{max} = 0.3131\,\mathrm{mol}$. In equilibrium reactions $\xi_\text{max}$ is not reached even in theory; there the maximum extent is determined by the equilibrium constant.

**Atom economy.** In green chemistry, besides the yield, we also calculate the **atom economy**: the share of the mass of all the reactants that ends up in the desired product, $\mathrm{AE} = \nu_\mathrm{P}M_\mathrm{P} / \sum |\nu_i| M_i$ (summed over the reactants). For the aluminothermic reaction with iron as the desired product $\mathrm{AE} = 2 \cdot 55.85/(159.70 + 2 \cdot 26.98) \approx 0.52$; almost half of the mass ends up in $\mathrm{Al_2O_3}$.

**Accuracy and significant figures.** A result cannot be more accurate than the least accurate piece of data. In Example 3 the masses are given to four significant figures, so we get the ratio $1.500 : 3.001 : 1.000$; in real measurements (errors of about $0.3\,\%$) we get, for example, $1.00 : 1.98 : 1.02$ and round. A ratio of $2.5$ or $1.33$, however, is never rounded, because it means an empirical formula with multiples ($\cdot 2$ or $\cdot 3$).

## Preveri se

? How many moles are there in $4.0\,\mathrm{g}$ of sodium hydroxide ($M = 40.0\,\mathrm{g/mol}$)?
- $10\,\mathrm{mol}$
~ You divided the wrong way round, $M/m = 40.0/4.0$. The units give the mistake away: $\mathrm{g/mol}$ divided by $\mathrm{g}$ gives $\mathrm{mol^{-1}}$, not mol.
+ $0.10\,\mathrm{mol}$
- $160\,\mathrm{mol}$
~ You multiplied the mass by the molar mass and got $\mathrm{g^2/mol}$. The amount is the mass divided by $M$.
> $n = m/M = 4.0\,\mathrm{g} / 40.0\,\mathrm{g/mol} = 0.10\,\mathrm{mol}$. You get $10$ if you divide the wrong way round, and $160$ if you multiply.

? For the reaction $\mathrm{2\,H_2 + O_2 \to 2\,H_2O}$ we mix $4\,\mathrm{mol}$ of $\mathrm{H_2}$ and $3\,\mathrm{mol}$ of $\mathrm{O_2}$. Which reactant is limiting?
+ hydrogen
- oxygen
~ There is less oxygen ($3\,\mathrm{mol}$ against $4\,\mathrm{mol}$), so it seems that it will run out first. But for each $\mathrm{O_2}$ molecule you need two $\mathrm{H_2}$ molecules, so compare $n/\nu$.
- neither, the mixture is stoichiometric
~ The stoichiometric ratio is $2 : 1$, but here it is $4 : 3$. For $3\,\mathrm{mol}$ of oxygen we would need $6\,\mathrm{mol}$ of hydrogen.
> The ratios $n/\nu$: hydrogen $4/2 = 2$, oxygen $3/1 = 3$. It is smaller for hydrogen. For $4\,\mathrm{mol}$ of $\mathrm{H_2}$ we need only $2\,\mathrm{mol}$ of $\mathrm{O_2}$, so $1\,\mathrm{mol}$ of oxygen is left.

? The theoretical yield of a synthesis is $50.0\,\mathrm{g}$ of product, and we obtained $40.0\,\mathrm{g}$. What is the percentage yield?
- $125\,\%$
~ You swapped the numerator and the denominator. A yield above $100\,\%$ would mean more product than can form at all.
- $20\,\%$
~ That is the fraction lost ($10.0\,\mathrm{g}$ out of $50.0\,\mathrm{g}$), not the yield.
+ $80\,\%$
> $\eta = 40.0/50.0 \cdot 100\,\% = 80\,\%$. You get $125\,\%$ if you swap the numerator and the denominator, while $20\,\%$ is the fraction lost.

? A compound contains $85.6\,\%$ carbon and $14.4\,\%$ hydrogen (mass fractions). What is its empirical formula?
- $\mathrm{CH}$
~ For hydrogen you took the molar mass of the $\mathrm{H_2}$ molecule ($2.016$) and got $7.14\,\mathrm{mol}$ and the ratio $1 : 1$. We are counting atoms in the compound, so use $1.008$.
+ $\mathrm{CH_2}$
- $\mathrm{CH_3}$
~ Perhaps you are thinking of ethane. $\mathrm{CH_3}$ would have a mass fraction of hydrogen of about $20\,\%$ ($3.024/15.03$), but this compound has only $14.4\,\%$.
> Per $100\,\mathrm{g}$: $n(\mathrm{C}) = 85.6/12.01 = 7.13\,\mathrm{mol}$, $n(\mathrm{H}) = 14.4/1.008 = 14.3\,\mathrm{mol}$. The ratio is $\mathrm{H}:\mathrm{C} = 2.00$, so $\mathrm{CH_2}$ (e.g. ethene $\mathrm{C_2H_4}$ or cyclohexane $\mathrm{C_6H_{12}}$).

? What happens to the theoretical mass of iron in Example 2 if you add $40.0\,\mathrm{g}$ of aluminium instead of $20.0\,\mathrm{g}$, while $\mathrm{Fe_2O_3}$ stays at $50.0\,\mathrm{g}$?
- It doubles.
~ You think that more of any reactant gives more product. The quantity of product is determined by the limiting reactant, here $\mathrm{Fe_2O_3}$, and there is as much of it as before.
+ It stays the same.
- It decreases, because the excess aluminium interferes with the reaction.
~ An excess of a reactant does not reduce the product; there is just more unused aluminium left.
> For $\mathrm{Fe_2O_3}$, $n/\nu = 0.3131\,\mathrm{mol}$, and for $40.0\,\mathrm{g}$ of Al it is $0.7413\,\mathrm{mol}$. $\mathrm{Fe_2O_3}$ remains limiting, so in theory $34.97\,\mathrm{g}$ of iron still forms.

:::simboli
N | number of particles | N = n\,N_\mathrm{A} | – | N(X): number of X atoms in the formula
n | amount of substance | n = \frac{m}{M} | mol
N_\mathrm{A} | Avogadro constant | | mol^{-1} | 6.022 · 10²³ mol⁻¹
m | mass of the substance | m = n\,M | g
M | molar mass | M = \frac{m}{n} | g/mol
w | mass fraction of an element in a compound | w(\mathrm{X}) = \frac{N(\mathrm{X})\,A_\mathrm{r}(\mathrm{X})}{M_\mathrm{r}(\text{compound})} | –
A_\mathrm{r} | relative atomic mass | | –
M_\mathrm{r} | relative molecular mass | | – | numerically equal to the molar mass in g/mol
\nu_\mathrm{A}, \nu_\mathrm{B} | stoichiometric coefficients of substances A and B | | –
\nu | stoichiometric coefficient of a substance | | – | the limiting reactant has the smallest ratio n/ν
\eta | percentage yield of the reaction | \eta = \frac{m_\text{actual}}{m_\text{theoretical}} \cdot 100\,\% | \%
m_\text{actual} | mass of product actually obtained | | g
m_\text{theoretical} | theoretical mass of the product | | g | calculated from the limiting reactant
\nu_i | stoichiometric number of substance i | | – | positive for products, negative for reactants
n_i | amount of substance i during the reaction | n_i = n_{i,0} + \nu_i\,\xi | mol
n_{i,0} | initial amount of substance i | | mol
\xi | extent of reaction | | mol | the same for all substances in the reaction
\xi_\text{max} | maximum extent of reaction | \xi_\text{max} = \min_{i\ \text{reactants}} \frac{n_{i,0}}{\lvert\nu_i\rvert} | mol | determined by the limiting reactant
i | label of a substance in the reaction | |
R | universal gas constant | | J/(mol K) | 8.314 J/(mol K)
T | absolute temperature | | K
p | gas pressure | | Pa
V | gas volume | V = \frac{nRT}{p} | m^3
k | ratio of the molecular to the empirical formula | k = M(\text{compound})/M(\text{empirical formula}) | – | a whole number
:::
