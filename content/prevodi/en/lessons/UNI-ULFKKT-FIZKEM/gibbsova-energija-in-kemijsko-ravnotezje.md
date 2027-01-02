---
izvirnik: 16d6ae784abc
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An exam problem: *In glycolysis an enzyme converts glucose-6-phosphate (G6P) to fructose-6-phosphate (F6P). At $37\,^\circ\mathrm{C}$ the standard reaction Gibbs energy is $+1.7\,\mathrm{kJ/mol}$. In a red blood cell we measure $83\,\mathrm{\mu mol/L}$ G6P and $14\,\mathrm{\mu mol/L}$ F6P. In which direction does the reaction go?*

The second law says that the entropy of the universe must increase. But how are you to calculate the direction from this for a mixture in a red blood cell if you have no data about the surroundings? And does the positive sign really mean that the reaction does not go? Many students answer “it does not go” here and lose marks, while the cell calmly carries on breaking down glucose.

You meet the same question in other guises everywhere: an engineer chooses the temperature of a methanol reactor, a metallurgist the protective gas for a furnace, a pharmacist measures how strongly a drug binds to a receptor. They all use one quantity, the **Gibbs energy**. We will build it from small pieces; you check each one straight away with a short question, and at the end you solve the problem about the blood cell.

## Razlaga

### 1. From the entropy of the universe to a property of the system

The second law requires $\mathrm{d}S_\mathrm{sys} + \mathrm{d}S_\mathrm{surr} \ge 0$. Let the surroundings be large and have a constant temperature $T$. At constant pressure and with only pressure–volume work, the heat received by the system equals $\mathrm{d}H$; the surroundings give it out, so $\mathrm{d}S_\mathrm{surr} = -\mathrm{d}H/T$. We have thus expressed the entropy of the surroundings by a property of the system. We substitute and multiply by $-T$ (the inequality sign reverses):

$$\mathrm{d}H - T\,\mathrm{d}S \le 0$$

**Definition.** The Gibbs energy is the state function

$$G = H - TS.$$

At constant temperature $\mathrm{d}G = \mathrm{d}H - T\,\mathrm{d}S$, which is precisely the left-hand side of the inequality.

**Theorem (criterion of spontaneity).** In a closed system at constant temperature and constant pressure that does only pressure–volume work, $\mathrm{d}G \le 0$ holds for every change. In a spontaneous change $G$ decreases; at equilibrium $\mathrm{d}G = 0$ and $G$ is at its minimum.

*Hitro preverjanje:* may the entropy of the system decrease in a spontaneous process? Answer: yes, if the surroundings receive enough heat; this is how water freezes at $-10\,^\circ\mathrm{C}$.

### 2. How much work can we obtain

Besides pressure–volume work there are several other kinds of work: electrical, muscular, osmotic. We denote it by $w'$; it is positive if the system **receives** it.

**Derivation.** First law: $\mathrm{d}U = \mathrm{d}q - p\,\mathrm{d}V + \mathrm{d}w'$. At constant pressure $\mathrm{d}H = \mathrm{d}U + p\,\mathrm{d}V = \mathrm{d}q + \mathrm{d}w'$. At constant temperature, therefore, $\mathrm{d}G = \mathrm{d}q + \mathrm{d}w' - T\,\mathrm{d}S$. Since by Clausius $\mathrm{d}q \le T\,\mathrm{d}S$, it follows that

$$w' \ge \Delta G.$$

If $\Delta G = -30\,\mathrm{kJ}$, then $w'$ is at least $-30\,\mathrm{kJ}$: the system can deliver **at most** $30\,\mathrm{kJ}$ of non-expansion work, and that only when the process is carried out reversibly. This is the origin of the old name “free energy”.

*Hitro preverjanje:* how much such work is delivered by a system in which the same reaction takes place in a beaker without electrodes? Answer: none; all the surplus ends up as heat.

### 3. The competition between enthalpy and entropy

For a change at constant temperature

$$\Delta G = \Delta H - T\,\Delta S.$$

| $\Delta H$ | $\Delta S$ | $\Delta G < 0$ |
|---|---|---|
| $-$ | $+$ | at every $T$ |
| $+$ | $-$ | at no $T$ |
| $-$ | $-$ | at low $T$ |
| $+$ | $+$ | at high $T$ |

In the last two rows the sign changes at the temperature $T = \Delta H/\Delta S$, provided that $\Delta H$ and $\Delta S$ are approximately constant in this range.

Take a protein that unfolds with $\Delta H^\circ = 418\,\mathrm{kJ/mol}$ and $\Delta S^\circ = 1.25\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$; let us assume that both values are constant. At body temperature it stays folded, because

$$\Delta G^\circ = 418 - 310.15 \cdot 1.25 = 30.3\,\mathrm{kJ/mol}.$$

At $418/1.25 = 334.4\,\mathrm{K}$, that is, at $61\,^\circ\mathrm{C}$, there are equal amounts of the unfolded and folded forms. Two large numbers almost cancel, so just a few degrees decide the shape of the molecule. For the same reason the result is sensitive to errors: if you determine the entropy only one per cent wrong, $\Delta G^\circ$ at body temperature changes by almost $4\,\mathrm{kJ/mol}$.

:::premisli
Why does a raised temperature favour the unfolded form in particular, even though many bonds are broken in the process and $\Delta H^\circ$ is strongly positive?
---
Temperature multiplies the entropy term. An unfolded chain has many more possible shapes, so $\Delta S^\circ > 0$ and the term $-T\Delta S^\circ$ becomes more negative with increasing $T$. At $334.4\,\mathrm{K}$ it catches up with the enthalpy term, and above that it prevails.
:::

### 4. Standard reaction Gibbs energy

**Definition.** $\Delta_\mathrm{r}G^\circ$ is the change in $G$ per mole of reaction as written, when **separate** (unmixed) reactants in the standard state are completely converted at the same temperature to **separate** products in the standard state ($p^\circ = 1\,\mathrm{bar}$, for solutes $c^\circ = 1\,\mathrm{mol/L}$, ideal behaviour). We calculate it in two ways:

$$\Delta_\mathrm{r}G^\circ = \sum_i \nu_i\,\Delta_\mathrm{f}G_i^\circ$$

$$\Delta_\mathrm{r}G^\circ = \Delta_\mathrm{r}H^\circ - T\,\Delta_\mathrm{r}S^\circ$$

The stoichiometric number $\nu_i$ is positive for products and negative for reactants. The values of formation $\Delta_\mathrm{f}G^\circ$ of the elements in their most stable form are $0$.

Biochemists use the **biochemical standard state** with $\mathrm{pH} = 7$ and the symbol $\Delta_\mathrm{r}G'^\circ$; the concentration of $\mathrm{H^+}$ is already included, so we do not write it in $Q$.

*Hitro preverjanje:* you write a reaction with doubled coefficients. What happens to $\Delta_\mathrm{r}G^\circ$? Answer: it doubles, because the value is tied to the way the equation is written.

### 5. How G depends on composition

Let the composition be constant at first. From $G = U + pV - TS$ and $\mathrm{d}U = T\,\mathrm{d}S - p\,\mathrm{d}V$ we get

$$\mathrm{d}G = V\,\mathrm{d}p - S\,\mathrm{d}T.$$

At constant temperature, for one mole of an ideal gas $V_\mathrm{m} = RT/p$. The integral from $p^\circ$ to $p$ is $RT\ln(p/p^\circ)$: a compressed gas has a larger Gibbs energy.

**Definition.** The chemical potential of substance $i$ is $\mu_i = (\partial G/\partial n_i)$ at constant $T$, $p$ and amounts of all the other substances. It tells us by how much the $G$ of a mixture increases per mole of substance added. It is given by

$$\mu_i = \mu_i^\circ + RT\ln a_i,$$

where $a_i$ is the **activity**: $p_i/p^\circ$ for an ideal gas, $c_i/c^\circ$ for a dilute solute and $1$ for a pure solid or liquid (if the pressure is not very high).

**Derivation ($\Delta_\mathrm{r}G$ and $Q$).** When the reaction advances by $\mathrm{d}\xi$ (the extent of reaction in moles), the amounts change by $\mathrm{d}n_i = \nu_i\,\mathrm{d}\xi$. Therefore $\mathrm{d}G = \sum_i \nu_i\mu_i\,\mathrm{d}\xi$. The gradient of the curve $G(\xi)$ is called the **reaction Gibbs energy**:

$$\Delta_\mathrm{r}G = \sum_i \nu_i\,\mu_i$$

We substitute the expression for $\mu_i$. The sum of the terms $\nu_i\mu_i^\circ$ is $\Delta_\mathrm{r}G^\circ$, and the sum of $\nu_i\ln a_i$ is the logarithm of the product $Q = \prod_i a_i^{\nu_i}$. We get

$$\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q.$$

*Hitro preverjanje:* what is $\Delta_\mathrm{r}G$ if all the activities are $1$? Answer: $\ln 1 = 0$, so in that case it equals $\Delta_\mathrm{r}G^\circ$.

### 6. Equilibrium is the bottom of a valley

The picture shows $G$ of one mole of an ideal mixture in the conversion $\mathrm{A \rightleftharpoons B}$; we take pure A as the starting point.

:::skica gibbsova-dolina/dolina
opis: An interactive sketch. The valley of the Gibbs energy of a mixture from pure A to pure B at 25 °C; the initial standard reaction Gibbs energy is 2 kJ/mol, and the mixture contains 10 per cent B. The student drags a ball along the valley and the end point “pure B” up or down. A tangent shows the gradient, and a scale next to it compares Q and K. The bottom is at a fraction of B of 0.31, where the gradient is zero and Q equals K = 0.45. The other option is the conversion of G6P to F6P at 37 °C.
:::

The dashed line segment would hold if A and B did not mix. Mixing lowers $G$, so the curve hangs below it and has its bottom **in between**. The difference in height between the end points is $\Delta_\mathrm{r}G^\circ$ (just one number for the whole reaction), while the gradient at the chosen point is $\Delta_\mathrm{r}G$ (different for every composition). To the left of the bottom the gradient is negative and the reaction goes to the right; to the right of the bottom it is positive and the reaction goes back. In the app, drag the ball across the bottom: the $\Delta_\mathrm{r}G$ arrow shrinks to zero and reverses, while the $\Delta_\mathrm{r}G^\circ$ arrow does not move.

Then also drag the end point “pure B” from $2$ to $-6$. The bottom moves towards pure B but never reaches it: as long as A and B are in the same solution or gas, there is no complete conversion.

We can also calculate the position of the bottom. At extent $\xi$ the mixture contains $1 - \xi$ moles of A and $\xi$ moles of B, so at equilibrium $K = \dfrac{\xi}{1 - \xi}$. With a standard value of $2\,\mathrm{kJ/mol}$ we have $K = 0.45$ and $\xi = 0.45/1.45 = 0.31$. Almost a third of the substance is therefore converted, even though pure B is higher in energy than pure A.

At the bottom the gradient is $0$ and the composition is the equilibrium one, $Q = K$. From the last equation we get

$$\Delta_\mathrm{r}G^\circ = -RT\ln K$$

and, substituting back, the convenient form

$$\Delta_\mathrm{r}G = RT\ln\frac{Q}{K}.$$

The sign therefore depends only on whether $Q$ is smaller or larger than $K$. At $25\,^\circ\mathrm{C}$ we have $RT = 2.479\,\mathrm{kJ/mol}$:

| $\Delta_\mathrm{r}G^\circ$ [kJ/mol] | $K$ |
|---|---|
| $-20$ | $3.2 \cdot 10^{3}$ |
| $-10$ | $56$ |
| $0$ | $1$ |
| $+10$ | $0.018$ |
| $+20$ | $3.1 \cdot 10^{-4}$ |

Every $5.7\,\mathrm{kJ/mol}$ ($RT\ln 10$) changes $K$ by a factor of $10$.

:::premisli
A reaction in solution has $\Delta_\mathrm{r}G^\circ = +10\,\mathrm{kJ/mol}$, and the vessel contains only reactants. Predict: will anything happen at all?
---
Yes. Without products $Q = 0$, so $\ln Q$ falls towards $-\infty$ and $\Delta_\mathrm{r}G$ is negative. Some dissolved product is therefore always formed, but the equilibrium is close to the reactants, because $K = 0.018$.
:::

### 7. Coupled reactions

$G$ is a state function, so when reactions are added their $\Delta_\mathrm{r}G^\circ$ values add up and their constants multiply. We drive an unfavourable reaction by **coupling** it to a more favourable one through a shared intermediate or an enzyme. For this the cell uses ATP, a molecule whose hydrolysis to ADP and phosphate has $\Delta_\mathrm{r}G'^\circ = -30.5\,\mathrm{kJ/mol}$.

*Hitro preverjanje:* is it enough for the two reactions to take place in the same vessel, each on its own? Answer: no; without a shared substance each goes to its own equilibrium.

Another way for an unfavourable step to proceed is to remove the product. If the next reaction, a membrane or excretion carries it away as it forms, $Q$ stays below $K$. A living cell is therefore not at equilibrium but in a steady state: the concentrations do not change, yet matter flows through every step all the time. If all the reactions reached $\Delta_\mathrm{r}G = 0$, the cell could no longer do any work.

### 8. The constant and temperature

**Derivation.** We divide $\Delta_\mathrm{r}G^\circ = -RT\ln K$ by $-RT$ and use $\Delta_\mathrm{r}G^\circ = \Delta_\mathrm{r}H^\circ - T\Delta_\mathrm{r}S^\circ$:

$$\ln K = -\frac{\Delta_\mathrm{r}H^\circ}{RT} + \frac{\Delta_\mathrm{r}S^\circ}{R}$$

More generally, without assuming constant values: from $(\partial G/\partial T)_p = -S$ and the quotient rule for derivatives follows the **Gibbs–Helmholtz equation**

$$\left(\frac{\partial (G/T)}{\partial T}\right)_p = -\frac{H}{T^2}.$$

We apply it to the difference between products and reactants, $\Delta_\mathrm{r}G^\circ/T = -R\ln K$, and get the **van 't Hoff equation**:

$$\frac{\mathrm{d}\ln K}{\mathrm{d}T} = \frac{\Delta_\mathrm{r}H^\circ}{RT^2}$$

If $\Delta_\mathrm{r}H^\circ$ is constant between $T_1$ and $T_2$, integration gives

$$\ln\frac{K_2}{K_1} = -\frac{\Delta_\mathrm{r}H^\circ}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right).$$

The sign of the enthalpy determines the direction: for an endothermic reaction $K$ increases with temperature, for an exothermic one it decreases. From the constants at two temperatures we obtain the enthalpy without a calorimeter. In doing so, do not forget the assumption: over a range of a few tens of kelvins it is usually good, over a few hundred kelvins it gives only an estimate.

*Hitro preverjanje:* what does $K$ do for a reaction with $\Delta_\mathrm{r}H^\circ = 0$? Answer: as long as the enthalpy stays zero, it does not depend on temperature.

## Rešeni primeri

### Example 1 (easier): a short DNA in the computer

A program for designing primers (short single strands of DNA) predicts from the sequence that strands A and B join into a double helix with $\Delta_\mathrm{r}H^\circ = -326\,\mathrm{kJ/mol}$ and $\Delta_\mathrm{r}S^\circ = -920\,\mathrm{J\,mol^{-1}\,K^{-1}}$. Calculate $\Delta_\mathrm{r}G^\circ$ and $K$ at $37\,^\circ\mathrm{C}$ and the temperature at which $\Delta_\mathrm{r}G^\circ = 0$.

**Podatki:** $\Delta_\mathrm{r}H^\circ = -326\,\mathrm{kJ/mol}$, $\Delta_\mathrm{r}S^\circ = -920\,\mathrm{J\,mol^{-1}\,K^{-1}}$, $T = 310.15\,\mathrm{K}$, $R = 8.314\,\mathrm{J\,mol^{-1}\,K^{-1}}$
**Iščemo:** $\Delta_\mathrm{r}G^\circ$, $K$ and the temperature $T_0$

:::formula
$\Delta_\mathrm{r}G^\circ = \Delta_\mathrm{r}H^\circ - T\Delta_\mathrm{r}S^\circ$, then $K = e^{-\Delta_\mathrm{r}G^\circ/RT}$ and $T_0 = \Delta_\mathrm{r}H^\circ/\Delta_\mathrm{r}S^\circ$
:::

**Rešitev:**

1. We write the entropy in kilojoules so that the units match: $-0.920\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$.
2. The two minus signs in front of the entropy cancel:

$$\Delta_\mathrm{r}G^\circ = -326 + 310.15 \cdot 0.920 = -40.7\,\mathrm{kJ/mol}$$

3. From $\ln K = 40\,662/2579 = 15.77$ it follows that $K = 7.1 \cdot 10^{6}$ ($2579\,\mathrm{J/mol}$ is $RT$).
4. If the enthalpy and entropy are constant, $T_0 = 326/0.920 = 354\,\mathrm{K}$, that is, $81\,^\circ\mathrm{C}$.
5. Answer: at $37\,^\circ\mathrm{C}$ the helix is stable in the standard state ($\Delta_\mathrm{r}G^\circ = -40.7\,\mathrm{kJ/mol}$). In a test tube it comes apart already below $81\,^\circ\mathrm{C}$, because the strands are much more dilute than $1\,\mathrm{mol/L}$ and $Q$ is not $1$.

### Example 2: how a cell traps glucose

The phosphorylation of glucose, $\mathrm{glucose + P_i \rightleftharpoons G6P + H_2O}$, has $\Delta_\mathrm{r}G'^\circ = +13.8\,\mathrm{kJ/mol}$ ($\mathrm{P_i}$ is phosphate). An enzyme couples it to the hydrolysis of ATP ($-30.5\,\mathrm{kJ/mol}$). In a red blood cell at $37\,^\circ\mathrm{C}$ the concentrations in $\mathrm{mmol/L}$ are: glucose $5.0$; ATP $1.85$; ADP $0.14$; G6P $0.083$. Calculate $K'$ of the coupled reaction and the actual $\Delta_\mathrm{r}G$ in the cell.

**Podatki:** $\Delta_\mathrm{r}G'^\circ_1 = +13.8\,\mathrm{kJ/mol}$, $\Delta_\mathrm{r}G'^\circ_2 = -30.5\,\mathrm{kJ/mol}$, $T = 310.15\,\mathrm{K}$, concentrations $5.0$; $1.85$; $0.14$; $0.083\,\mathrm{mmol/L}$
**Iščemo:** $K'$ and $\Delta_\mathrm{r}G$ of the reaction $\mathrm{glucose + ATP \rightleftharpoons G6P + ADP}$

:::formula
$\Delta_\mathrm{r}G = \Delta_\mathrm{r}G'^\circ + RT\ln Q$, where $Q = \dfrac{[\mathrm{G6P}][\mathrm{ADP}]}{[\mathrm{glucose}][\mathrm{ATP}]}$
:::

**Rešitev:**

1. Phosphate and water cancel in the addition:

$$\Delta_\mathrm{r}G'^\circ = 13.8 - 30.5 = -16.7\,\mathrm{kJ/mol}$$

2. At $37\,^\circ\mathrm{C}$ we have $RT = 2579\,\mathrm{J/mol}$, so $\ln K' = 16\,700/2579 = 6.48$ and $K' \approx 650$. Without coupling it would be only $0.0047$.
3. The millimoles cancel, because there are two factors each in the numerator and the denominator:

$$Q = \frac{0.083 \cdot 0.14}{5.0 \cdot 1.85} = 1.26 \cdot 10^{-3}$$

4. The contribution of the composition:

$$RT\ln Q = 2.579 \cdot (-6.68) = -17.2\,\mathrm{kJ/mol}$$

5. Together with the standard value:

$$\Delta_\mathrm{r}G = -16.7 - 17.2 = -33.9\,\mathrm{kJ/mol}$$

6. Answer: $K' \approx 650$, and in the cell $\Delta_\mathrm{r}G = -33.9\,\mathrm{kJ/mol}$. Because $Q$ is far below $K'$, the step goes practically in one direction only. The glucose stays trapped in the cell, because the glucose transporter does not carry G6P across the membrane.

### Example 3 (exam level): a methanol reactor

Methanol is produced by the reaction $\mathrm{CO(g) + 2\,H_2(g) \rightleftharpoons CH_3OH(g)}$. At $298.15\,\mathrm{K}$ we have $\Delta_\mathrm{r}H^\circ = -90.5\,\mathrm{kJ/mol}$ and $\Delta_\mathrm{r}G^\circ = -25.1\,\mathrm{kJ/mol}$. In a reactor at $500\,\mathrm{K}$ the partial pressures are $12\,\mathrm{bar}$ CO, $30\,\mathrm{bar}$ $\mathrm{H_2}$ and $8.0\,\mathrm{bar}$ $\mathrm{CH_3OH}$. Calculate $K$ at both temperatures, determine the direction of the reaction in the reactor from $\Delta_\mathrm{r}G$ and find the highest temperature at which methanol still forms from this mixture. Assume ideal gases and constant $\Delta_\mathrm{r}H^\circ$.

**Podatki:** $T_1 = 298.15\,\mathrm{K}$, $\Delta_\mathrm{r}H^\circ = -90.5\,\mathrm{kJ/mol}$, $\Delta_\mathrm{r}G^\circ(T_1) = -25.1\,\mathrm{kJ/mol}$, $T_2 = 500\,\mathrm{K}$, pressures $12$, $30$ and $8.0\,\mathrm{bar}$, $p^\circ = 1\,\mathrm{bar}$
**Iščemo:** $K_1$, $K_2$, $\Delta_\mathrm{r}G$ at $500\,\mathrm{K}$, the limiting temperature

:::formula
$\ln K_1 = -\dfrac{\Delta_\mathrm{r}G^\circ}{RT_1}$; the van 't Hoff equation for $K_2$; $\Delta_\mathrm{r}G = RT\ln\dfrac{Q}{K}$; at the limit $K = Q$
:::

**Rešitev:**

1. At $298.15\,\mathrm{K}$ we have $RT_1 = 2479\,\mathrm{J/mol}$, so $\ln K_1 = 25\,100/2479 = 10.13$ and $K_1 = 2.5 \cdot 10^{4}$.
2. Difference of the reciprocal temperatures:

$$\frac{1}{500} - \frac{1}{298.15} = -1.354 \cdot 10^{-3}\,\mathrm{K^{-1}}$$

3. Since $90\,500/8.314 = 10\,885$, $-\Delta_\mathrm{r}H^\circ/R$ equals $10\,885\,\mathrm{K}$. Hence $K_2 = 9.9 \cdot 10^{-3}$, because

$$\ln K_2 = 10.126 - 10\,885 \cdot 1.354 \cdot 10^{-3} = -4.61$$

4. $Q = \dfrac{8.0}{12 \cdot 30^2} = 7.4 \cdot 10^{-4}$. Hydrogen is squared because of the coefficient $2$.
5. The reaction goes to the right, because

$$\Delta_\mathrm{r}G = 4.157 \cdot (-7.208 + 4.613) = -10.8\,\mathrm{kJ/mol}$$

6. At the limit $K = Q$, so $\ln K = -7.208$. From the van 't Hoff equation we get $T = 568\,\mathrm{K}$:

$$\frac{1}{T} = \frac{1}{298.15} + \frac{-7.208 - 10.126}{10\,885} = 1.762 \cdot 10^{-3}\,\mathrm{K^{-1}}$$

7. Answer: $K$ falls from $2.5 \cdot 10^{4}$ to $9.9 \cdot 10^{-3}$, but at $500\,\mathrm{K}$ methanol is still being formed ($\Delta_\mathrm{r}G = -10.8\,\mathrm{kJ/mol}$). Above approximately $568\,\mathrm{K}$ ($295\,^\circ\mathrm{C}$) it would start to decompose. High pressure helps because it reduces $Q$, while heating only speeds up the reaction.

### Example 4: your turn – the problem about the blood cell

Go back to the introduction: $\mathrm{G6P \rightleftharpoons F6P}$ in a red blood cell.

**Podatki:** $\Delta_\mathrm{r}G'^\circ = +1.7\,\mathrm{kJ/mol}$, $T = 310.15\,\mathrm{K}$, $[\mathrm{G6P}] = 83\,\mathrm{\mu mol/L}$, $[\mathrm{F6P}] = 14\,\mathrm{\mu mol/L}$
**Iščemo:** $K'$, $Q$, $\Delta_\mathrm{r}G$ and the direction of the reaction

:::formula
$K' = e^{-\Delta_\mathrm{r}G'^\circ/RT}$, $\quad \Delta_\mathrm{r}G = \Delta_\mathrm{r}G'^\circ + RT\ln Q$
:::

**Rešitev:**

1. First $-1700/2579 = -0.659$. This is $\ln K'$, so $K' = 0.52$.
2. $Q = 14/83 = 0.169$.
3. Compare $Q$ with $K'$, calculate $\Delta_\mathrm{r}G$ and answer the question from the introduction.

:::premisli
What is $\Delta_\mathrm{r}G$ in the cell, and which way does the reaction go?
---
Since $\ln 0.169 = -1.78$, we get

$$\Delta_\mathrm{r}G = 1.7 + 2.579 \cdot (-1.78) = -2.9\,\mathrm{kJ/mol}.$$

Because $Q < K'$, the reaction goes to the right, towards F6P. The positive standard value tells us only that there is more G6P at equilibrium. The next step of glycolysis uses up F6P as it forms and keeps $Q$ small.
:::

Check the result in the sketch in Section 6: choose $\mathrm{G6P \rightleftharpoons F6P}$ and set the slider to $\xi = 0.145$; this is the position closest to the measured fraction $14/(83 + 14) \approx 0.144$.

## Pogoste napake

- **“If $\Delta_\mathrm{r}G^\circ > 0$, the reaction does not go.”** This confuses the gradient with the difference in height. The direction is determined by $\Delta_\mathrm{r}G$ at the actual composition; $\Delta_\mathrm{r}G^\circ$ tells us only where the equilibrium is. Always compare $Q$ and $K$.
- **“At equilibrium $\Delta_\mathrm{r}G^\circ = 0$.”** It is $\Delta_\mathrm{r}G$ that is zero. The standard value is zero only if $K = 1$.
- **Mixing J and kJ.** In tables entropy is in joules and enthalpy in kilojoules. If you put kilojoules in the exponent with $R$ in joules, you get $K \approx 1$ for almost every reaction. Such a result is a warning sign.
- **Degrees Celsius in $RT$ or $1/T$.** All the equations require the absolute temperature. Also, $\dfrac{1}{T_2} - \dfrac{1}{T_1}$ is not equal to $\dfrac{1}{T_2 - T_1}$.
- **“A negative $\Delta_\mathrm{r}G$ means a fast reaction.”** Thermodynamics tells us the direction and the limit; it knows nothing about the rate. In neutral water without an enzyme ATP breaks down very slowly, even though its hydrolysis is strongly favourable.

## Povzetek

- **The Gibbs energy** at constant $T$ and $p$ shows the direction: it decreases spontaneously and is at its minimum at equilibrium.

$$\Delta G = \Delta H - T\,\Delta S$$

- **The reaction Gibbs energy** depends on the composition:

$$\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$$

- **At equilibrium** $\Delta_\mathrm{r}G = 0$ and $Q = K$, so

$$\Delta_\mathrm{r}G^\circ = -RT\ln K$$

- **Direction:** to the right when $Q < K$, to the left when $Q > K$.
- **Coupling:** the $\Delta_\mathrm{r}G^\circ$ values add up, the constants multiply.
- **The integrated van 't Hoff equation** holds for constant $\Delta_\mathrm{r}H^\circ$; $K$ of an endothermic reaction increases with $T$, that of an exothermic one decreases:

$$\ln\frac{K_2}{K_1} = -\frac{\Delta_\mathrm{r}H^\circ}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$$

## Za izpit

You must be able to state:

- the definition of $G$ and the criterion of spontaneity with all its conditions (closed system, constant $T$ and $p$, only pressure–volume work);
- the proof that $w' \ge \Delta G$, and what it means for the maximum work the system delivers;
- the difference between $\Delta_\mathrm{r}G$ (the gradient at a given composition) and $\Delta_\mathrm{r}G^\circ$ (the difference between separate substances in the standard state);
- the derivation of $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$ from chemical potentials;
- the Gibbs–Helmholtz and van 't Hoff equations with their assumptions.

### Task 1

In drug development the constant for the **binding** of a drug L to a receptor R, $\mathrm{R + L \rightleftharpoons RL}$, is measured: $4.2 \cdot 10^{6}$ at $15\,^\circ\mathrm{C}$ and $1.0 \cdot 10^{6}$ at $35\,^\circ\mathrm{C}$ ($c^\circ = 1\,\mathrm{mol/L}$). Determine $\Delta_\mathrm{r}H^\circ$ and assume that it is constant. Calculate $K$, $\Delta_\mathrm{r}G^\circ$ and $\Delta_\mathrm{r}S^\circ$ at $37\,^\circ\mathrm{C}$. What fraction of the receptors is occupied at this temperature if the concentration of free drug is $5.0\,\mathrm{\mu mol/L}$? What drives the binding, enthalpy or entropy?

**Rešitev:**

1. The logarithm of the ratio is $\ln(1.0/4.2) = -1.435$, and the difference of the reciprocal temperatures is

$$\frac{1}{308.15} - \frac{1}{288.15} = -2.252 \cdot 10^{-4}\,\mathrm{K^{-1}}$$

2. We solve the van 't Hoff equation for the enthalpy; the result is $-53.0\,\mathrm{kJ/mol}$:

$$\Delta_\mathrm{r}H^\circ = -8.314 \cdot \frac{-1.435}{-2.252 \cdot 10^{-4}} = -5.30 \cdot 10^{4}\,\mathrm{J/mol}$$

3. We calculate from the first measurement to $310.15\,\mathrm{K}$; the difference of the reciprocal temperatures is now $-2.462 \cdot 10^{-4}\,\mathrm{K^{-1}}$. From $\ln K_1 = 15.251$ we subtract $1.568$: $\ln K = 13.68$ and $K = 8.8 \cdot 10^{5}$.
4. The standard Gibbs energy:

$$\Delta_\mathrm{r}G^\circ = -2.579 \cdot 13.68 = -35.3\,\mathrm{kJ/mol}$$

5. The entropy is $(\Delta_\mathrm{r}H^\circ - \Delta_\mathrm{r}G^\circ)/T$, that is, $-57\,\mathrm{J\,mol^{-1}\,K^{-1}}$:

$$\Delta_\mathrm{r}S^\circ = \frac{-53.0 + 35.3}{310.15} = -0.057\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$$

6. With concentrations in $\mathrm{mol/L}$ we have $K = [\mathrm{RL}]/([\mathrm{R}][\mathrm{L}])$, and the product $K[\mathrm{L}]$ is $4.38$. The occupied fraction is

$$\theta = \frac{[\mathrm{RL}]}{[\mathrm{R}] + [\mathrm{RL}]} = \frac{K[\mathrm{L}]}{1 + K[\mathrm{L}]} = \frac{4.38}{5.38} = 0.81$$

7. Answer: the binding is driven by enthalpy; entropy opposes it. At $37\,^\circ\mathrm{C}$ we have $K = 8.8 \cdot 10^{5}$, $\Delta_\mathrm{r}G^\circ = -35.3\,\mathrm{kJ/mol}$, and $81\,\%$ of the receptors are occupied.

### Task 2

Copper parts are annealed at $1000\,^\circ\mathrm{C}$ in argon at a pressure of $1.00\,\mathrm{bar}$ that contains $5.0\,\mathrm{ppm}$ of oxygen (mole fraction $5.0 \cdot 10^{-6}$). For $\mathrm{4\,Cu(s) + O_2(g) \rightleftharpoons 2\,Cu_2O(s)}$ we have $\Delta_\mathrm{r}H^\circ = -337.2\,\mathrm{kJ/mol}$; the standard entropies in $\mathrm{J\,mol^{-1}\,K^{-1}}$ are $33.15$ (Cu), $205.15$ ($\mathrm{O_2}$) and $93.14$ ($\mathrm{Cu_2O}$). Does the surface oxidise? Down to what oxygen pressure would the argon have to be purified? Above what temperature would the present gas already be good enough? Assume that the enthalpy and entropy of reaction are constant.

**Rešitev:**

1. Gas disappears, so the entropy decreases. In $\mathrm{J\,mol^{-1}\,K^{-1}}$ it is

$$\Delta_\mathrm{r}S^\circ = 2 \cdot 93.14 - 4 \cdot 33.15 - 205.15 = -151.5$$

2. At $1273.15\,\mathrm{K}$ we have

$$\Delta_\mathrm{r}G^\circ = -337.2 + 1273.15 \cdot 0.1515 = -144.3\,\mathrm{kJ/mol}$$

3. The solids have activity $1$, so $K = p^\circ/p_\mathrm{O_2}$. Since $RT = 10\,585\,\mathrm{J/mol}$, the equilibrium oxygen pressure is $1.2 \cdot 10^{-6}\,\mathrm{bar}$:

$$\ln\frac{p_\mathrm{O_2}}{p^\circ} = \frac{\Delta_\mathrm{r}G^\circ}{RT} = \frac{-144\,300}{10\,585} = -13.63$$

4. In the argon the oxygen pressure is $5.0 \cdot 10^{-6}\,\mathrm{bar}$, which is more than the equilibrium value. Therefore $Q < K$ and $\ln Q = 12.21$:

$$\Delta_\mathrm{r}G = -144.3 + 10.585 \cdot 12.21 = -15.1\,\mathrm{kJ/mol}$$

5. The limit for the present gas is at $\Delta_\mathrm{r}G = 0$, that is, $\Delta_\mathrm{r}H^\circ = T(\Delta_\mathrm{r}S^\circ - R\ln Q)$. The term $R\ln Q$ is $101.5\,\mathrm{J\,mol^{-1}\,K^{-1}}$. This gives $1060\,^\circ\mathrm{C}$:

$$T = \frac{337\,200}{151.5 + 101.5} = 1333\,\mathrm{K}$$

6. Answer: the copper oxidises. The oxygen pressure must be below $1.2 \cdot 10^{-6}\,\mathrm{bar}$, while the present gas would be good enough only above $1060\,^\circ\mathrm{C}$, just below the melting point of copper ($1085\,^\circ\mathrm{C}$).

### Task 3

(a) State the conditions precisely and derive the relation $\Delta_\mathrm{r}G^\circ = -RT\ln K$ from chemical potentials. (b) Derive the van 't Hoff equation in differential form. (c) A laboratory technician claims: “The enzyme in the diagnostic test increases $K$, so we get more dye.” Justify whether the technician is right.

**Rešitev:**

1. (a) Conditions: closed system, constant $T$ and $p$, only pressure–volume work. For an advance of $\mathrm{d}\xi$ we have $\mathrm{d}G = \sum_i \nu_i\mu_i\,\mathrm{d}\xi$; we denote $\Delta_\mathrm{r}G = \sum_i \nu_i\mu_i$.
2. We substitute $\mu_i = \mu_i^\circ + RT\ln a_i$ and use $\sum_i \nu_i\ln a_i = \ln\prod_i a_i^{\nu_i} = \ln Q$. We get $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$.
3. At equilibrium $G$ is at its minimum, so $\Delta_\mathrm{r}G = 0$, the activities are the equilibrium ones and $Q = K$. It follows that $\Delta_\mathrm{r}G^\circ = -RT\ln K$.
4. (b) The logarithm is $\ln K = -\Delta_\mathrm{r}G^\circ/(RT)$. We differentiate the quotient:

$$\frac{\mathrm{d}}{\mathrm{d}T}\left(\frac{\Delta_\mathrm{r}G^\circ}{T}\right) = \frac{1}{T}\frac{\mathrm{d}\Delta_\mathrm{r}G^\circ}{\mathrm{d}T} - \frac{\Delta_\mathrm{r}G^\circ}{T^2}$$

5. Since $\mathrm{d}\Delta_\mathrm{r}G^\circ/\mathrm{d}T = -\Delta_\mathrm{r}S^\circ$, the right-hand side equals

$$-\frac{T\Delta_\mathrm{r}S^\circ + \Delta_\mathrm{r}G^\circ}{T^2} = -\frac{\Delta_\mathrm{r}H^\circ}{T^2}$$

6. We divide by $-R$. We did not need the assumption that $\Delta_\mathrm{r}H^\circ$ is constant here:

$$\frac{\mathrm{d}\ln K}{\mathrm{d}T} = \frac{\Delta_\mathrm{r}H^\circ}{RT^2}$$

7. (c) The technician is wrong. $\Delta_\mathrm{r}G^\circ$ is the difference between products and reactants, whereas the enzyme is regenerated after the reaction and does not appear in it. $K$ does not change. More dye is obtained in a given time because the enzyme speeds up the path to the same equilibrium.

## Drugače: Na sliki

We plot $\ln K$ on the vertical axis and $1000/T$ on the horizontal axis. The van 't Hoff equation is now a straight line. Against $1/T$ it would have the gradient $-\Delta_\mathrm{r}H^\circ/R$, while on the $1000/T$ axis the gradient is a thousand times smaller: $10.885$ instead of $10\,885\,\mathrm{K}$.

:::risba graf
opis: A van 't Hoff plot: ln K against 1000/T. The solid rising line is the formation of methanol (exothermic reaction), the dashed falling line its decomposition (endothermic). They intersect at 1000/T = 2.42 and ln K = 0, that is, at 413 K.
x: 1,4 .. 3,4 | 0,4 | 1000/T [1/K]
y: -12 .. 12 | 4 | ln K
f: 10,126 + 10,885*(x - 3,354) | modra debelo
f: -10,126 - 10,885*(x - 3,354) | oranžna črtkano
točka: 2,424; 0 | T = 413 K | nad | zelena
napis: 2,95; 9 | formation | levo | modra
napis: 2,95; -9 | decomposition | levo | oranžna
podnapis: The temperature falls to the right
:::

It is hot on the **left** and cold on the right. For the exothermic formation of methanol the line rises to the right: cooling increases $K$. The reverse reaction has a mirror-image line, because its $\ln K$ has the opposite sign. At the intersection $K = 1$; there $T = \Delta_\mathrm{r}H^\circ/\Delta_\mathrm{r}S^\circ$. A steeper line means a reaction enthalpy of larger absolute value and a stronger effect of temperature.

## Drugače: Bolj natančno

**Heat capacity.** The enthalpy of reaction changes with temperature according to Kirchhoff's law, $\Delta_\mathrm{r}H^\circ(T) = \Delta_\mathrm{r}H^\circ(T_1) + \Delta_\mathrm{r}C_p(T - T_1)$. If we substitute this into the differential van 't Hoff equation and integrate at constant $\Delta_\mathrm{r}C_p$, the integrated form gains the correction

$$\delta = \frac{\Delta_\mathrm{r}C_p}{R}\left(\ln\frac{T_2}{T_1} + \frac{T_1}{T_2} - 1\right).$$

The van 't Hoff plot is then curved. In the unfolding of proteins $\Delta_\mathrm{r}C_p$ is large and positive, so some of them also unfold on strong cooling.

**Activity and fugacity.** $K$ contains activities without units. In blood or at $50\,\mathrm{bar}$ the particles feel their neighbours, so $a_i = \gamma_i c_i/c^\circ$, or we take the fugacity instead of the pressure. Biochemical $\Delta_\mathrm{r}G'^\circ$ values partly hide this in the agreed $\mathrm{pH}$ and ionic strength.

## Drugače: Uporaba v stroki

- **Laboratory diagnostics:** in enzyme assays an unfavourable reaction is coupled to another one that removes the product as it forms. $Q$ stays small and almost all of the substance in the sample reacts.
- **Dentistry:** at low $\mathrm{pH}$ the $\mathrm{H^+}$ ions use up phosphate and $\mathrm{OH^-}$ from the solution next to the enamel. $Q$ of the dissolution falls below $K$ and the mineral dissolves.
- **Materials:** a diagram of the lines $\Delta_\mathrm{r}G^\circ(T)$ for oxides shows what can be used to reduce an ore at a given temperature.

## Preveri se

? The graph shows the Gibbs energy of the mixture in the reaction $\mathrm{A \rightleftharpoons B}$. The composition corresponds to point P. What is true?
:::risba graf
opis: A graph of the Gibbs energy against the extent of reaction ξ. The curve falls from pure A at ξ = 0 to the lowest point M at ξ = 0.69 and then rises to pure B at ξ = 1, which lies lower than pure A. Point N is at ξ = 0.2 on the falling part, point P at ξ = 0.95 on the rising part.
x: 0 .. 1 | 0,2 | ξ
y: -4 .. 2 | 1 | G [kJ]
f: -2*x + 2,48*((1-x)*ln(1-x) + x*ln(x)) | modra debelo | 0,0005 .. 0,9995
točka: 0,2; -1,641 | N | nad desno | siva
točka: 0,691; -2,915 | M | pod | oranžna
točka: 0,95; -2,392 | P | levo | zelena
:::
- The reaction goes to the right, because pure B has a lower $G$ than pure A.
~ You compared the end points, which is $\Delta_\mathrm{r}G^\circ$. The direction is given by the gradient at point P.
+ $\Delta_\mathrm{r}G > 0$ and A is being formed.
- $\Delta_\mathrm{r}G < 0$ and B is being formed.
~ That is true for point N, to the left of the bottom. At P the curve rises.
- The reaction is at equilibrium, because almost all of A has already been used up.
~ Equilibrium is at the lowest point M, not where the reactant runs out.
> At point P the gradient is positive, so $G$ falls towards the left: some of B converts back to A until the composition reaches M.

? In a biochemical assay the cleavage of a bond has $\Delta_\mathrm{r}G'^\circ = -11.4\,\mathrm{kJ/mol}$ at $25\,^\circ\mathrm{C}$. Estimate the equilibrium constant (two correct digits are enough).
= 99 | 4
~ 0.01 | You lost the minus sign: from $\ln K = -\Delta_\mathrm{r}G'^\circ/RT$ a negative value gives $K > 1$.
~ 1.00 | In the exponent you divided kilojoules by joules. Convert $11.4\,\mathrm{kJ/mol}$ to $11\,400\,\mathrm{J/mol}$.
~ 4.6 | This is $\ln K$. You still need the exponential function.
> $11.4$ is twice $5.7\,\mathrm{kJ/mol}$, and every $5.7$ means a factor of $10$: $K \approx 10^2$. More precisely $e^{4.60} = 99$.

? Why does the constant $K$ of an exothermic reaction decrease on heating?
- Because a higher temperature slows down the reaction to the right.
~ Heating speeds up both directions. The rate alone does not tell us where the equilibrium is.
- Because $\Delta_\mathrm{r}S^\circ$ of an exothermic reaction is always negative.
~ Not necessarily: in combustion it can be positive. $K$ still decreases, because the direction is decided by $\Delta_\mathrm{r}H^\circ$.
+ Because at a higher $T$ the heat given out increases the entropy of the surroundings less.
- Because $\Delta_\mathrm{r}H^\circ$ approaches zero on heating.
~ In the van 't Hoff equation it can be constant and $K$ still decreases because of $1/T$.
> The contribution of the surroundings to $\ln K$ is $-\Delta_\mathrm{r}H^\circ/(RT)$. The same heat divided by a larger $T$ contributes less, so $K$ decreases.

? The reverse question: the binding constant of an antibody doubles between $25\,^\circ\mathrm{C}$ and $35\,^\circ\mathrm{C}$. What is $\Delta_\mathrm{r}H^\circ$ in $\mathrm{kJ/mol}$?
= 52.9 kJ/mol | 0.5
~ -52.9 | Sign: if $K$ increases with temperature, the reaction is endothermic.
~ 0.058 | You divided by $1/(10\,\mathrm{K})$, that is, by the reciprocal of the difference. You need the difference of the reciprocals of the temperatures.
~ 0.50 | You put degrees Celsius in $1/T$; use $298.15\,\mathrm{K}$ and $308.15\,\mathrm{K}$.
> $\Delta_\mathrm{r}H^\circ = \dfrac{8.314 \cdot \ln 2}{1/298.15 - 1/308.15} = \dfrac{5.763}{1.088 \cdot 10^{-4}} = 5.29 \cdot 10^{4}\,\mathrm{J/mol}$.

? In tooth enamel fluoride can replace hydroxide: $\mathrm{Ca_5(PO_4)_3OH(s) + F^-(aq) \rightleftharpoons Ca_5(PO_4)_3F(s) + OH^-(aq)}$. Take $K = 7$. In saliva $[\mathrm{OH^-}] = 1 \cdot 10^{-7}\,\mathrm{mol/L}$, and after brushing the teeth $[\mathrm{F^-}] = 2 \cdot 10^{-5}\,\mathrm{mol/L}$. What follows?
- The replacement hardly takes place, because $K$ is barely larger than $1$.
~ $K$ alone does not tell you the direction. You must compare it with $Q$, which is very small here.
- The direction cannot be predicted, because we do not know the concentrations of the two solids.
~ Pure solids have activity $1$ and do not appear in $Q$.
+ The replacement goes to the right, because $Q = 0.005$ is much smaller than $K$.
- The replacement goes to the left, because $Q = 200$ is larger than $K$.
~ You inverted the fraction. $\mathrm{OH^-}$ is a product and belongs in the numerator.
> $Q = [\mathrm{OH^-}]/[\mathrm{F^-}] = 1 \cdot 10^{-7}/(2 \cdot 10^{-5}) = 0.005 < 7$, so $\Delta_\mathrm{r}G = RT\ln(Q/K)$ is negative.

:::simboli
G | Gibbs energy | G = H - TS | kJ
H | enthalpy | H = U + pV | kJ
S | entropy | | J/K
T | absolute temperature | | K
U | internal energy | | kJ
p | pressure | | bar
V | volume | | L
w' | non-expansion work received by the system | w' \ge \Delta G | kJ | negative if the system delivers work
\Delta | change (final minus initial state) | |
\Delta_\mathrm{r} | change per mole of the reaction as written | | | $\Delta_\mathrm{r}G$: gradient of $G(\xi)$; the sign $^\circ$ means the standard state
\Delta_\mathrm{f} | change in the formation of a substance from its elements | | | 0 for elements in their most stable form
C_p | heat capacity at constant pressure | | J\,mol^{-1}\,K^{-1} | $\Delta_\mathrm{r}C_p$: difference, products minus reactants
e | base of the natural logarithm | | –
\nu_i | stoichiometric number of substance $i$ | | – | products plus, reactants minus
\mu_i | chemical potential of substance $i$ | \mu_i = \mu_i^\circ + RT\ln a_i | kJ/mol
a_i | activity of substance $i$ | | – | pure solid or liquid: 1
i | index of a substance | | –
R | universal gas constant | | J\,mol^{-1}\,K^{-1} | $8.314$
Q | reaction quotient | Q = \prod_i a_i^{\nu_i} | – | with the current activities
K | equilibrium constant | K = e^{-\Delta_\mathrm{r}G^\circ/RT} | – | depends only on temperature
\theta | fraction of occupied receptors | | – | between 0 and 1
K_1, K_2 | equilibrium constants at temperatures $T_1$ and $T_2$ | | –
T_1, T_2 | temperatures being compared | | K
\delta | correction to $\ln(K_2/K_1)$ due to the heat capacity | | –
:::

<<RACUN
vrednost: 418-310.15*1.25 | 30.3
vrednost: 418/1.25 | 334.4
vrednost: -326+310.15*0.920 | -40.7
vrednost: 40662/(8.314*310.15) | 15.77
vrednost: 326/0.920 | 354.3
vrednost: exp(16700/(8.314*310.15)) | 650
vrednost: exp(-13800/(8.314*310.15)) | 0.0047
vrednost: -16.7+8.314*0.31015*ln(0.083*0.14/(5.0*1.85)) | -33.9
vrednost: exp(-1700/(8.314*310.15)) | 0.52
vrednost: 1.7+8.314*0.31015*ln(14/83) | -2.9
vrednost: 25100/(8.314*298.15) | 10.13
vrednost: exp(10.126+10885*(1/500-1/298.15)) | 0.0099
vrednost: 4.157*(ln(8.0/(12*30^2))+4.613) | -10.8
resi: 10.126+10885*(1/x-1/298.15)=-7.208 | x | 567.7
vrednost: -8.314*ln(1.0/4.2)/(1/308.15-1/288.15)/1000 | -53.0
vrednost: 0.875*5.0/(1+0.875*5.0) | 0.81
vrednost: 2*93.14-4*33.15-205.15 | -151.5
vrednost: -337.2+1273.15*0.1515 | -144.3
vrednost: 337200/(151.5-8.314*ln(5.0e-6)) | 1333
vrednost: exp(11400/(8.314*298.15)) | 99
vrednost: 8.314*ln(2)/(1/298.15-1/308.15)/1000 | 52.9
odvod: -a/(R*T)+b/R | T | a/(R*T^2)
kemija: CO + 2 H2 -> CH3OH
kemija: 4 Cu + O2 -> 2 Cu2O
>>
