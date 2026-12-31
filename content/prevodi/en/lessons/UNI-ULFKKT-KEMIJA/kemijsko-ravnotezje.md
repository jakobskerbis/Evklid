---
izvirnik: f729294f7548
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tilen plays drums in a band and buys a bottle of sparkling water before every rehearsal. When he opens it, the water fizzes, but after two songs on a warm stage it is already completely “flat”. A closed bottle in the fridge stays fizzy for weeks. Tilen would like to know whether he should close the bottle between songs, keep it cold, or both. The answer lies not in how much gas there is in the water but in the **chemical equilibrium** between dissolved and gaseous $\mathrm{CO_2}$.

At secondary school we often write reactions with an arrow in one direction, as if the reactants were converted completely into products. Many reactions, however, stop earlier: in a closed vessel a mixture of reactants and products forms whose composition no longer changes. How much product there is in the equilibrium mixture is given by the **equilibrium constant**, and how the equilibrium responds to changes by **Le Chatelier's principle**.

This knowledge is needed by anyone who wants to control a reaction: an engineer in ammonia synthesis, a biochemist studying the binding of oxygen to haemoglobin, a pharmacist concerned with the stability of a medicine, an environmental scientist studying the dissolution of $\mathrm{CO_2}$ in the sea. The following chapters are also based on equilibrium: acids and bases, buffers, solubility and electrochemistry.

For this you need four tools:

- writing the expression for the **equilibrium constant** $K_c$ and $K_p$ and relating the two,
- predicting the direction of a reaction with the **reaction quotient** $Q$,
- calculating equilibrium concentrations with an “initial, change, equilibrium” table,
- applying **Le Chatelier's principle** to a change in concentration, pressure and temperature.

## Razlaga

### Dynamic equilibrium

First a picture. Time is on the horizontal axis and the reaction rate on the vertical axis. The curve for the rate to the right starts high and falls, the curve for the rate to the left starts at zero and rises; where they meet, they continue as a single horizontal line.

The reaction $\mathrm{A + B \rightleftharpoons C + D}$ proceeds in both directions. At the start the rate of the reaction to the right is large and to the left small. As the concentrations of the reactants decrease and those of the products increase, the rates become equal. From then on the composition no longer changes, although both reactions continue: the equilibrium is **dynamic**. **Definition:** a closed system is in chemical equilibrium when, at constant temperature, the reaction rates in both directions are equal and the composition does not change with time. The same equilibrium is reached from the reactants or from the products.

:::premisli
To an equilibrium mixture of $\mathrm{H_2}$, $\mathrm{I_2}$ and $\mathrm{HI}$ you add a little $\mathrm{HI}$ containing radioactive iodine. Will the labelled iodine eventually appear in $\mathrm{I_2}$ molecules as well?
---
Yes. Since both reactions continue, $\mathrm{HI}$ is constantly decomposing into $\mathrm{H_2}$ and $\mathrm{I_2}$ and forming again. It is precisely such isotope experiments that prove that the equilibrium is dynamic.
:::

### The law of mass action

Let a reversible reaction take place in a closed system at constant temperature

$$a\,\mathrm{A} + b\,\mathrm{B} \rightleftharpoons c\,\mathrm{C} + d\,\mathrm{D}.$$

If the system is in equilibrium (and the solutions are dilute), then

$$K_c = \frac{[\mathrm{C}]^c\,[\mathrm{D}]^d}{[\mathrm{A}]^a\,[\mathrm{B}]^b},$$

where the square brackets denote the **equilibrium** amount concentrations. The products are in the numerator, the reactants in the denominator, and the coefficients are exponents. $K_c$ depends only on temperature, not on the initial concentrations.

**Thermodynamic justification.** Strictly, $K$ is defined in terms of dimensionless **activities** ($a_i = c_i/c^\circ$ in a dilute solution, $a_i = p_i/p^\circ$ for an ideal gas, $a = 1$ for a pure solid or liquid). The Gibbs energy of reaction at a given composition is $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$, where $Q$ is the **reaction quotient**: an expression of the same form as $K$ but with the current activities (more below). At constant temperature and pressure the reaction proceeds spontaneously in the direction in which $\Delta_\mathrm{r}G < 0$; at equilibrium $\Delta_\mathrm{r}G = 0$ and $Q = K$, so

$$\Delta_\mathrm{r}G^\circ = -RT\ln K.$$

Since $\Delta_\mathrm{r}G^\circ$ depends only on temperature, $K$ also depends only on temperature.

### Heterogeneous equilibria

Pure solids and pure liquids (including water as the solvent in dilute solutions) **do not appear** in the expression for $K$, because their activity is $1$. For $\mathrm{CaCO_3(s) \rightleftharpoons CaO(s) + CO_2(g)}$ we have $K_c = [\mathrm{CO_2}]$.

### Gas equilibria

For gases we often write the constant in terms of partial pressures, $K_p = \dfrac{p_\mathrm{C}^c\,p_\mathrm{D}^d}{p_\mathrm{A}^a\,p_\mathrm{B}^b}$. For an ideal gas $p_i V = n_i RT$, so $p_i = c_i RT$. Substituting this into $K_p$ gives $K_p = \dfrac{[\mathrm{C}]^c[\mathrm{D}]^d}{[\mathrm{A}]^a[\mathrm{B}]^b}\,(RT)^{c + d - a - b}$, that is,

$$K_p = K_c\,(RT)^{\Delta n}, \qquad \Delta n = (c + d) - (a + b),$$

where $\Delta n$ counts only the gaseous substances. If the pressures are in bars and the concentrations in $\mathrm{mol/L}$, then $R = 0.083\,14\,\mathrm{L\,bar\,mol^{-1}\,K^{-1}}$.

### The meaning of the size of $K$

If $K \gg 1$ (e.g. $10^{10}$), almost everything is in the form of products at equilibrium and the reaction goes “to completion”. If $K \ll 1$, it hardly takes place at all. For $K$ around $1$ there are significant amounts of both reactants and products at equilibrium.

### Calculating with constants

The constant is tied to the way the equation is written:

- reversed reaction: $K' = 1/K$,
- equation multiplied by $m$: $K' = K^m$ (e.g. with $\tfrac12$ we get $\sqrt K$),
- sum of two reactions: $K = K_1 \cdot K_2$.

Justification: on reversal the numerator and denominator swap places; on multiplication by $m$ every exponent is multiplied by $m$; on addition we multiply the expressions and the concentrations of the intermediate substances cancel. The same follows from $\Delta_\mathrm{r}G^\circ = -RT\ln K$, because Gibbs energies add.

### The reaction quotient

$Q$ has the same form as $K$, except that we insert the **current** concentrations. Imagine a number line with a mark at the value $K$: the current $Q$ lies somewhere on it, and the system always slides towards the mark.

- $Q < K$ (to the left of the mark): there is too little product, the reaction proceeds to the right (products are formed),
- $Q > K$ (to the right of the mark): there is too much product, the reaction proceeds to the left,
- $Q = K$: the system is in equilibrium.

:::premisli
You compress an equilibrium mixture $\mathrm{N_2O_4 \rightleftharpoons 2\,NO_2}$ to half its volume, so both concentrations double. Where on the number line does $Q = [\mathrm{NO_2}]^2/[\mathrm{N_2O_4}]$ move?
---
The numerator increases by a factor of four and the denominator by a factor of two, so $Q$ doubles and lands to the right of $K$. The reaction proceeds to the left, towards fewer gas molecules; this is Le Chatelier's principle derived from $Q$.
:::

### The “initial, change, equilibrium” table

When calculating equilibrium concentrations we write down for each substance the initial concentration, the change (with the unknown $x$ multiplied by the coefficient) and the equilibrium concentration. We insert the equilibrium expressions into $K$ and solve the equation for $x$. At the end we check that no concentration is negative. The **degree of dissociation** $\alpha$ is the ratio of the amount of substance dissociated to the initial amount ($0 \le \alpha \le 1$).

### Le Chatelier's principle

If we disturb a system in equilibrium, the equilibrium shifts in the direction that partly counteracts the disturbance.

| Disturbance | Shift of equilibrium | $K$ |
|---|---|---|
| adding a reactant or removing a product | to the right ($Q$ changes) | stays the same |
| smaller volume (higher pressure) | to the side with **fewer gas molecules**; no effect when $\Delta n = 0$ | stays the same |
| inert gas at constant volume | no shift (the partial pressures stay the same) | stays the same |
| higher temperature, **exothermic** reaction ($\Delta H < 0$) | to the left | decreases |
| higher temperature, **endothermic** reaction | to the right | increases |
| catalyst | no shift, equilibrium is only reached faster (it speeds up both directions equally) | stays the same |

Temperature is therefore the only change that alters $K$. This is described quantitatively by the **van 't Hoff equation**: from $-RT\ln K = \Delta_\mathrm{r}H^\circ - T\Delta_\mathrm{r}S^\circ$ it follows that $\ln K = -\frac{\Delta_\mathrm{r}H^\circ}{RT} + \frac{\Delta_\mathrm{r}S^\circ}{R}$. If $\Delta_\mathrm{r}H^\circ$ and $\Delta_\mathrm{r}S^\circ$ are approximately constant in the interval from $T_1$ to $T_2$, subtracting the equations for the two temperatures gives

$$\ln\frac{K_2}{K_1} = -\frac{\Delta_\mathrm{r}H^\circ}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right).$$

For $\Delta_\mathrm{r}H^\circ < 0$ and $T_2 > T_1$ the right-hand side is negative, so $K_2 < K_1$.

## Rešeni primeri

### Example 1 (easier)

In a closed vessel at constant temperature, $\mathrm{N_2O_4(g) \rightleftharpoons 2\,NO_2(g)}$ is in equilibrium. The equilibrium concentrations are $[\mathrm{N_2O_4}] = 0.0400\,\mathrm{mol/L}$ and $[\mathrm{NO_2}] = 0.0120\,\mathrm{mol/L}$. Calculate $K_c$.

**Podatki:** reaction $\mathrm{N_2O_4 \rightleftharpoons 2\,NO_2}$, $[\mathrm{N_2O_4}] = 0.0400\,\mathrm{mol/L}$, $[\mathrm{NO_2}] = 0.0120\,\mathrm{mol/L}$ (equilibrium values)
**Iščemo:** the constant $K_c$

:::formula
$K_c = \dfrac{[\mathrm{NO_2}]^2}{[\mathrm{N_2O_4}]}$
:::

**Rešitev:**

1. Expression: the product $\mathrm{NO_2}$ has the coefficient $2$, so it is squared in the numerator.
2. Substitute: $K_c = \dfrac{(0.0120)^2}{0.0400} = \dfrac{1.44 \cdot 10^{-4}}{0.0400} = 3.6 \cdot 10^{-3}$.
3. Answer: $K_c = 3.6 \cdot 10^{-3}$ (expressed in $\mathrm{mol/L}$, see “More precisely”); since $K_c \ll 1$, the equilibrium mixture at this temperature is mostly $\mathrm{N_2O_4}$.

### Example 2

We put $1.00\,\mathrm{mol}$ of hydrogen and $1.00\,\mathrm{mol}$ of iodine into a vessel of volume $2.00\,\mathrm{L}$. At the temperature of the experiment the constant for the reaction $\mathrm{H_2(g) + I_2(g) \rightleftharpoons 2\,HI(g)}$ is $K_c = 49.0$. Calculate the equilibrium concentrations.

**Podatki:** $V = 2.00\,\mathrm{L}$, $n_0(\mathrm{H_2}) = 1.00\,\mathrm{mol}$, $n_0(\mathrm{I_2}) = 1.00\,\mathrm{mol}$, $n_0(\mathrm{HI}) = 0$, $K_c = 49.0$
**Iščemo:** $[\mathrm{H_2}]$, $[\mathrm{I_2}]$, $[\mathrm{HI}]$ at equilibrium

:::formula
$K_c = \dfrac{[\mathrm{HI}]^2}{[\mathrm{H_2}][\mathrm{I_2}]}$; table: initial, change ($-x$, $-x$, $+2x$), equilibrium
:::

**Rešitev:**

1. Initial concentrations (concentrations, not amounts, go into $K_c$): $c_0(\mathrm{H_2}) = c_0(\mathrm{I_2}) = 1.00/2.00 = 0.500\,\mathrm{mol/L}$.
2. Table ($\mathrm{mol/L}$):

| | $\mathrm{H_2}$ | $\mathrm{I_2}$ | $\mathrm{HI}$ |
|---|---|---|---|
| initial | $0.500$ | $0.500$ | $0$ |
| change | $-x$ | $-x$ | $+2x$ |
| equilibrium | $0.500 - x$ | $0.500 - x$ | $2x$ |

3. Substitute: $49.0 = \dfrac{(2x)^2}{(0.500 - x)^2}$. Both sides are squares, so we take the square root: $7.00 = \dfrac{2x}{0.500 - x}$.
4. $3.50 - 7.00x = 2x$, $9.00x = 3.50$, $x = 0.389\,\mathrm{mol/L}$.
5. Equilibrium: $[\mathrm{H_2}] = [\mathrm{I_2}] = 0.500 - 0.389 = 0.111\,\mathrm{mol/L}$, $[\mathrm{HI}] = 2 \cdot 0.389 = 0.778\,\mathrm{mol/L}$.
6. Check: $0.778^2/0.111^2 \approx 49.0$.
7. Answer: at equilibrium $[\mathrm{H_2}] = [\mathrm{I_2}] = 0.111\,\mathrm{mol/L}$ and $[\mathrm{HI}] = 0.778\,\mathrm{mol/L}$; $78\,\%$ of the hydrogen has reacted.

### Example 3 (harder)

For the decomposition $\mathrm{PCl_5(g) \rightleftharpoons PCl_3(g) + Cl_2(g)}$ at $250\,^\circ\mathrm{C}$ the constant is $K_c = 0.0420$. The vessel currently contains $[\mathrm{PCl_5}] = 0.100\,\mathrm{mol/L}$, $[\mathrm{PCl_3}] = 0.0500\,\mathrm{mol/L}$ and $[\mathrm{Cl_2}] = 0.0500\,\mathrm{mol/L}$. In which direction will the reaction proceed? Calculate the equilibrium concentrations, the degree of dissociation of $\mathrm{PCl_5}$ relative to the current state, and $K_p$. What would the current concentration of $\mathrm{Cl_2}$ have to be (with the other two unchanged) for the system to be in equilibrium already? Which way does the equilibrium shift if we increase the volume of the vessel?

**Podatki:** $K_c = 0.0420$, $T = 250\,^\circ\mathrm{C} = 523.15\,\mathrm{K}$, $[\mathrm{PCl_5}]_0 = 0.100\,\mathrm{mol/L}$, $[\mathrm{PCl_3}]_0 = 0.0500\,\mathrm{mol/L}$, $[\mathrm{Cl_2}]_0 = 0.0500\,\mathrm{mol/L}$, $R = 0.083\,14\,\mathrm{L\,bar\,mol^{-1}\,K^{-1}}$
**Iščemo:** the direction of the reaction, the equilibrium concentrations, $\alpha$, $K_p$, $[\mathrm{Cl_2}]$ for $Q = K_c$, the effect of increasing the volume

:::formula
$Q = \dfrac{[\mathrm{PCl_3}][\mathrm{Cl_2}]}{[\mathrm{PCl_5}]}$, comparison of $Q$ with $K$; $\quad K_p = K_c\,(RT)^{\Delta n}$
:::

**Rešitev:**

1. $Q = \dfrac{0.0500 \cdot 0.0500}{0.100} = 0.0250$. Since $Q < K_c$, the reaction proceeds to the right ($\mathrm{PCl_5}$ decomposes).
2. Equilibrium: $[\mathrm{PCl_5}] = 0.100 - x$, $[\mathrm{PCl_3}] = [\mathrm{Cl_2}] = 0.0500 + x$ (since the reaction proceeds to the right, $\mathrm{PCl_5}$ is consumed and the two products are formed).
3. Equation: $\dfrac{(0.0500 + x)^2}{0.100 - x} = 0.0420$, which we rearrange to $x^2 + 0.142\,x - 0.001\,70 = 0$.
4. $x = \dfrac{-0.142 + \sqrt{0.142^2 + 4 \cdot 0.001\,70}}{2} = \dfrac{-0.142 + 0.1642}{2} = 0.0111\,\mathrm{mol/L}$ (the negative solution has no meaning).
5. Equilibrium: $[\mathrm{PCl_5}] = 0.0889\,\mathrm{mol/L}$, $[\mathrm{PCl_3}] = [\mathrm{Cl_2}] = 0.0611\,\mathrm{mol/L}$. Check: $0.0611^2/0.0889 \approx 0.0420$.
6. Degree of dissociation relative to the current state: $\alpha = \dfrac{0.0111}{0.100} = 0.111$, so a further $11.1\,\%$ of the $\mathrm{PCl_5}$ decomposes.
7. $\Delta n = 2 - 1 = 1$, $K_p = 0.0420 \cdot 0.083\,14 \cdot 523.15 \approx 1.83$.
8. The reverse question: there is equilibrium when $Q = K_c$, so $[\mathrm{Cl_2}] = \dfrac{K_c[\mathrm{PCl_5}]}{[\mathrm{PCl_3}]} = \dfrac{0.0420 \cdot 0.100}{0.0500} = 0.0840\,\mathrm{mol/L}$.
9. Increasing the volume lowers the pressure; the equilibrium shifts to the side with more gas molecules, that is, to the right.
10. Answer: the reaction proceeds to the right until $[\mathrm{PCl_5}] = 0.0889\,\mathrm{mol/L}$ and $[\mathrm{PCl_3}] = [\mathrm{Cl_2}] = 0.0611\,\mathrm{mol/L}$ ($\alpha = 11.1\,\%$); $K_p \approx 1.83$; at $[\mathrm{Cl_2}] = 0.0840\,\mathrm{mol/L}$ the system would already be in equilibrium; a larger volume increases the decomposition of $\mathrm{PCl_5}$ further.

### Example 4: your turn

Tilen's bottle of sparkling water is closed and, at $25\,^\circ\mathrm{C}$, in equilibrium $\mathrm{CO_2(g) \rightleftharpoons CO_2(aq)}$ at a pressure of $\mathrm{CO_2}$ above the water of $3.0\,\mathrm{bar}$. In terms of activities (see “More precisely”) the constant is $K = \dfrac{[\mathrm{CO_2(aq)}]/c^\circ}{p_{\mathrm{CO_2}}/p^\circ} = 0.034$. When he opens the bottle, the air above the water has $p_{\mathrm{CO_2}} = 4.0 \cdot 10^{-4}\,\mathrm{bar}$. The dissolution of $\mathrm{CO_2}$ in water is exothermic. In which direction does the process proceed, and what is the concentration of dissolved $\mathrm{CO_2}$ once the new equilibrium is established?

**Podatki:** $K = 0.034$ (at $25\,^\circ\mathrm{C}$), $p_{\mathrm{CO_2}} = 3.0\,\mathrm{bar}$ (closed), $p_{\mathrm{CO_2}} = 4.0 \cdot 10^{-4}\,\mathrm{bar}$ (open), $c^\circ = 1\,\mathrm{mol/L}$, $p^\circ = 1\,\mathrm{bar}$, dissolution exothermic ($\Delta H < 0$)
**Iščemo:** $[\mathrm{CO_2(aq)}]$ in the closed bottle, the direction of the process after opening, the new equilibrium $[\mathrm{CO_2(aq)}]$

:::formula
$K = \dfrac{[\mathrm{CO_2(aq)}]/c^\circ}{p_{\mathrm{CO_2}}/p^\circ}$; $\quad Q > K$: to the left
:::

**Rešitev:**

1. The closed bottle is in equilibrium, so $[\mathrm{CO_2(aq)}] = K \cdot p_{\mathrm{CO_2}} = 0.034 \cdot 3.0 = 0.102\,\mathrm{mol/L}$.
2. Immediately after opening, the amount of dissolved $\mathrm{CO_2}$ is still the same but the pressure drops, so $Q = \dfrac{0.102}{4.0 \cdot 10^{-4}} = 255$. Since $Q \gg K$, the process proceeds to the left: $\mathrm{CO_2}$ escapes from the water.
3. Calculate the new equilibrium $[\mathrm{CO_2(aq)}]$ yourself and think about why the fridge helps Tilen, then check:

:::premisli
What is $[\mathrm{CO_2(aq)}]$ in the open bottle once equilibrium has been established? Why does cold water stay fizzy for longer?
---
$[\mathrm{CO_2(aq)}] = 0.034 \cdot 4.0 \cdot 10^{-4} = 1.36 \cdot 10^{-5}\,\mathrm{mol/L}$, practically nothing: an open bottle sooner or later loses all its gas, so it needs to be closed. The dissolution of $\mathrm{CO_2}$ is exothermic, so at a lower temperature $K$ is larger and the water retains more gas; in addition, the gas escapes more slowly at a low temperature.
:::

## Pogoste napake

- **Initial instead of equilibrium concentrations.** Only equilibrium values are inserted into $K$. Initial concentrations are inserted into $Q$.
- **Solids and water in the expression.** We do not write $[\mathrm{CaCO_3(s)}]$ or $[\mathrm{H_2O(l)}]$ in $K$.
- **Forgotten coefficients.** For $\mathrm{2\,NO_2}$ the expression contains $[\mathrm{NO_2}]^2$, and the change in the table is $+2x$, not $+x$.
- **“Adding a reactant changes $K$.”** No. $K$ changes only with temperature. Adding a substance changes $Q$, and the system returns to the same $K$.
- **“A higher temperature always increases $K$.”** Only for endothermic reactions. For exothermic ones $K$ decreases, although the reaction is faster.
- **A catalyst shifts the equilibrium.** No, it only makes the system reach equilibrium faster.
- **Pressure and substances in different phases.** In $\Delta n$ we count only gases. In the reaction $\mathrm{C(s) + CO_2(g) \rightleftharpoons 2\,CO(g)}$, $\Delta n = 2 - 1 = 1$.
- **The wrong solution of the quadratic equation.** Reject a solution that gives a negative concentration or consumes more of a substance than is available.

## Povzetek

- Equilibrium is dynamic: the rates in both directions are equal and the composition does not change.
- $K_c = \prod[\text{products}]^{\nu} / \prod[\text{reactants}]^{\nu}$ with equilibrium concentrations; solids and pure liquids are not written.
- $K_p = K_c\,(RT)^{\Delta n}$; reversed reaction $1/K$, multiplied by $m$: $K^m$, sum of reactions: $K_1K_2$.
- $Q < K$: to the right, $Q > K$: to the left, $Q = K$: equilibrium.
- Equilibrium concentrations from the “initial, change, equilibrium” table.
- Le Chatelier: the system partly counteracts the disturbance; a smaller volume shifts it towards fewer gas molecules; a higher temperature shifts it in the endothermic direction and is the only change that alters $K$.
- $\Delta_\mathrm{r}G^\circ = -RT\ln K$; van 't Hoff: $\ln\frac{K_2}{K_1} = -\frac{\Delta_\mathrm{r}H^\circ}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$.

## Za izpit

You must be able to state:

- the definition of dynamic equilibrium and the law of mass action with its conditions (closed system, constant temperature; solids and the solvent are not written);
- the derivation of $K_p = K_c(RT)^{\Delta n}$ from the ideal gas equation;
- the relation $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$, the derivation of $\Delta_\mathrm{r}G^\circ = -RT\ln K$ and, from it, the rule for the direction of a reaction;
- the rules for the constant of a reversed, a multiplied and a summed reaction, with justification;
- Le Chatelier's principle and the derivation of the van 't Hoff equation with the assumption of constant $\Delta_\mathrm{r}H^\circ$.

### Problem 1

For the reaction $\mathrm{N_2O_4(g) \rightleftharpoons 2\,NO_2(g)}$ at $298\,\mathrm{K}$ the constant is $K_p = 0.148$ (pressures in bars), and $\Delta_\mathrm{r}H^\circ = +57.2\,\mathrm{kJ/mol}$. We put $0.0200\,\mathrm{mol}$ of $\mathrm{N_2O_4}$ into an empty vessel of volume $1.00\,\mathrm{L}$ and heat it to $350\,\mathrm{K}$. Calculate the degree of dissociation of $\mathrm{N_2O_4}$ and the total pressure at equilibrium. $\Delta_\mathrm{r}H^\circ$ is constant in this interval, $R = 8.314\,\mathrm{J\,mol^{-1}\,K^{-1}} = 0.083\,14\,\mathrm{L\,bar\,mol^{-1}\,K^{-1}}$.

**Rešitev:**

1. Van 't Hoff: $\ln\dfrac{K_2}{K_1} = -\dfrac{57\,200}{8.314}\left(\dfrac{1}{350} - \dfrac{1}{298}\right) = 3.430$, so $\dfrac{K_2}{K_1} = 30.9$ and $K_p(350\,\mathrm{K}) = 0.148 \cdot 30.9 \approx 4.57$. The reaction is endothermic, so $K$ increases with temperature.
2. Conversion to $K_c$ ($\Delta n = 1$): $RT = 0.083\,14 \cdot 350 = 29.10$, $K_c = \dfrac{4.57}{29.10} = 0.157$.
3. Table: $c_0(\mathrm{N_2O_4}) = 0.0200\,\mathrm{mol/L}$; at equilibrium $[\mathrm{N_2O_4}] = 0.0200 - x$, $[\mathrm{NO_2}] = 2x$.
4. Equation: $\dfrac{4x^2}{0.0200 - x} = 0.157$, rearranged $4x^2 + 0.157\,x - 0.003\,14 = 0$.
5. $x = \dfrac{-0.157 + \sqrt{0.157^2 + 16 \cdot 0.003\,14}}{8} = \dfrac{-0.157 + 0.273\,66}{8} = 0.014\,58\,\mathrm{mol/L}$; the negative solution has no meaning.
6. Degree of dissociation: $\alpha = \dfrac{0.014\,58}{0.0200} = 0.729$.
7. Total gas concentration: $0.0200 - x + 2x = 0.0346\,\mathrm{mol/L}$, total pressure $p = cRT = 0.0346 \cdot 29.10 = 1.01\,\mathrm{bar}$.
8. Check with partial pressures: $p(\mathrm{NO_2}) = 0.029\,16 \cdot 29.10 = 0.849\,\mathrm{bar}$; $p(\mathrm{N_2O_4}) = 0.005\,42 \cdot 29.10 = 0.158\,\mathrm{bar}$; $0.849^2/0.158 \approx 4.56 \approx K_p$.
9. Answer: at $350\,\mathrm{K}$, $72.9\,\%$ of the $\mathrm{N_2O_4}$ dissociates, and the total pressure at equilibrium is approximately $1.01\,\mathrm{bar}$.

### Problem 2

From the relation $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$ derive the connection between $\Delta_\mathrm{r}G^\circ$ and $K$ and use it to justify the rule for the direction of a reaction and the rule $K = K_1 K_2$ for the sum of two reactions. Then derive the van 't Hoff equation and justify whether a higher temperature always increases the equilibrium yield.

**Rešitev:**

1. At equilibrium $\Delta_\mathrm{r}G = 0$ and $Q = K$: $0 = \Delta_\mathrm{r}G^\circ + RT\ln K$, so $\Delta_\mathrm{r}G^\circ = -RT\ln K$.
2. Substitute back: $\Delta_\mathrm{r}G = RT\ln Q - RT\ln K = RT\ln\dfrac{Q}{K}$. For $Q < K$, $\Delta_\mathrm{r}G < 0$ and the reaction proceeds spontaneously to the right; for $Q > K$, $\Delta_\mathrm{r}G > 0$ and the reverse reaction proceeds spontaneously, that is, to the left.
3. Sum of reactions: $G$ is a state function, so $\Delta_\mathrm{r}G^\circ_3 = \Delta_\mathrm{r}G^\circ_1 + \Delta_\mathrm{r}G^\circ_2$. With $\Delta_\mathrm{r}G^\circ = -RT\ln K$ we get $\ln K_3 = \ln K_1 + \ln K_2$, so $K_3 = K_1 K_2$.
4. Van 't Hoff: $-RT\ln K = \Delta_\mathrm{r}H^\circ - T\Delta_\mathrm{r}S^\circ$ gives $\ln K = -\dfrac{\Delta_\mathrm{r}H^\circ}{RT} + \dfrac{\Delta_\mathrm{r}S^\circ}{R}$. We write this for $T_1$ and $T_2$ and subtract; for constant $\Delta_\mathrm{r}H^\circ$ and $\Delta_\mathrm{r}S^\circ$ the entropy term cancels: $\ln\dfrac{K_2}{K_1} = -\dfrac{\Delta_\mathrm{r}H^\circ}{R}\left(\dfrac{1}{T_2} - \dfrac{1}{T_1}\right)$.
5. For $T_2 > T_1$, $\frac{1}{T_2} - \frac{1}{T_1} < 0$. For $\Delta_\mathrm{r}H^\circ > 0$ the right-hand side is positive and $K_2 > K_1$; for $\Delta_\mathrm{r}H^\circ < 0$ it is negative and $K_2 < K_1$.
6. Answer: $\Delta_\mathrm{r}G^\circ = -RT\ln K$; a higher temperature increases the equilibrium yield only for endothermic reactions and decreases it for exothermic ones (while the rate increases in both cases).

## Drugače: Na sliki

Picture a graph of the concentrations against time for Example 2:

:::risba graf
opis: A schematic graph of the concentrations against time for Example 2. The concentration of H₂ and I₂ (the same curve) falls from 0.500 mol/L and levels off at 0.111 mol/L. The concentration of HI rises from 0 and levels off at 0.778 mol/L. From the vertical dashed line onwards the curves are horizontal: equilibrium.
x: 0 .. 6 | 1 | time
y: 0 .. 0,9 | 0,1 | c [mol/L]
f: 0.1111 + 0.3889*exp(-1*x) | modra
f: 0.7778*(1 - exp(-1*x)) | oranžna debelo
črta: 4; 0 -> 4; 0,9 | črtkano siva
točka: 0; 0,5 | 0,500 | nad desno
napis: 5; 0,82 | HI (0.778) | sredina
napis: 3,9; 0,24 | H_2 = I_2 (0,111) | levo
napis: 4; 0,45 | equilibrium | desno
podnapis: After a certain time the concentrations no longer change (the time course is schematic)
:::

After a certain time the curves level off. This does not mean that the reaction stops, but that the rates in both directions are equal.

Picture Le Chatelier's principle as a balance with a spring: if you add a weight (a reactant) to one side, the balance tilts and the system “moves” part of the weight to the other side (some product is formed). It does not return completely to its original position, because the new equilibrium mixture is different, but the ratio in the expression for $K$ is the same again.

## Drugače: Uporaba v stroki

**Ammonia synthesis.** The reaction $\mathrm{N_2 + 3\,H_2 \rightleftharpoons 2\,NH_3}$ is exothermic and reduces the number of gas molecules ($\Delta n = -2$). According to Le Chatelier, a low temperature and a high pressure would be favourable, but at a low temperature the reaction is too slow. Industry therefore works at around $450\,^\circ\mathrm{C}$ with an iron-based catalyst and at $150$ to $300\,\mathrm{bar}$, while the ammonia is continuously liquefied and removed, which pulls the equilibrium to the right.

**The contact process for sulfuric acid.** The oxidation $\mathrm{2\,SO_2 + O_2 \rightleftharpoons 2\,SO_3}$ ($\Delta_\mathrm{r}H^\circ \approx -198\,\mathrm{kJ/mol}$) takes place over a $\mathrm{V_2O_5}$ catalyst in several successive beds. The gas is cooled between the beds because $K$ increases at a lower temperature, excess air is used (more $\mathrm{O_2}$), and intermediate absorption of $\mathrm{SO_3}$ removes the product; in this way a conversion of more than $99\,\%$ is achieved.

**Gravimetry.** A precipitate of calcium oxalate $\mathrm{CaC_2O_4}$ is washed with a dilute solution of ammonium oxalate, not with pure water: the oxalate ion $\mathrm{C_2O_4^{2-}}$ is common to the precipitate and the solution, so it increases $Q$ for the dissolution $\mathrm{CaC_2O_4(s) \rightleftharpoons Ca^{2+} + C_2O_4^{2-}}$ and shifts the equilibrium to the left, which reduces losses, while the ammonium oxalate decomposes on ignition.

## Drugače: Korak za korakom s številkami

We compress the equilibrium mixture from Example 1 ($[\mathrm{N_2O_4}] = 0.0400\,\mathrm{mol/L}$, $[\mathrm{NO_2}] = 0.0120\,\mathrm{mol/L}$, $K_c = 3.6 \cdot 10^{-3}$) to half its volume at constant temperature. What happens?

1. **Immediately after compression** the concentrations double: $[\mathrm{N_2O_4}] = 0.0800\,\mathrm{mol/L}$, $[\mathrm{NO_2}] = 0.0240\,\mathrm{mol/L}$.
2. **Quotient:** $Q = 0.0240^2/0.0800 = 7.2 \cdot 10^{-3} = 2K_c$. Since $Q > K_c$, the reaction proceeds to the left (towards fewer gas molecules), as Le Chatelier predicts.
3. **Table:** $[\mathrm{NO_2}] = 0.0240 - 2z$, $[\mathrm{N_2O_4}] = 0.0800 + z$.
4. **Equation:** $(0.0240 - 2z)^2 = 3.6 \cdot 10^{-3}\,(0.0800 + z)$ or $4z^2 - 0.0996\,z + 2.88 \cdot 10^{-4} = 0$.
5. **Rešitev:** $z = 0.003\,34\,\mathrm{mol/L}$ (the other solution, $z \approx 0.0216$, would give a negative $[\mathrm{NO_2}]$).
6. **New equilibrium:** $[\mathrm{NO_2}] = 0.0173\,\mathrm{mol/L}$, $[\mathrm{N_2O_4}] = 0.0833\,\mathrm{mol/L}$. Check: $0.0173^2/0.0833 \approx 3.6 \cdot 10^{-3}$.
7. **Degree of dissociation** of $\mathrm{N_2O_4}$: before compression $0.0120/2 = 0.006\,\mathrm{mol/L}$ out of a total of $0.0400 + 0.006 = 0.046\,\mathrm{mol/L}$ had dissociated, after compression both values are doubled ($0.0120$ out of $0.092\,\mathrm{mol/L}$), and in the new equilibrium only $0.0120 - 0.003\,34 = 0.008\,66\,\mathrm{mol/L}$ is still dissociated. The degree falls from $0.006/0.046 = 13.0\,\%$ to approximately $9.4\,\%$. The concentration of $\mathrm{NO_2}$ is admittedly higher than before compression ($0.0173 > 0.0120$) but lower than immediately after it ($0.0240$): the disturbance is only partly counteracted.

## Drugače: Bolj natančno

**The thermodynamic constant.** With stoichiometric numbers $\nu_i$ (positive for products, negative for reactants), $K = \prod_i a_i^{\nu_i}$ has no unit; $K_c$ from Example 1 is numerically equal to the constant with concentrations divided by $c^\circ = 1\,\mathrm{mol/L}$. At higher concentrations, instead of $c_i/c^\circ$ we write $\gamma_i c_i/c^\circ$ with the activity coefficient $\gamma_i$, which tends to $1$ in dilute solutions.

**The graph of $\ln K$ against $1/T$.** From $\ln K = -\frac{\Delta_\mathrm{r}H^\circ}{RT} + \frac{\Delta_\mathrm{r}S^\circ}{R}$ it follows that the graph is a straight line with gradient $-\Delta_\mathrm{r}H^\circ/R$ and intercept $\Delta_\mathrm{r}S^\circ/R$. In this way, from measurements of $K$ at several temperatures, we determine the enthalpy and entropy of reaction in the laboratory.

**The kinetic view.** For a reaction that is elementary in both directions, $v_\to = k_\to[\mathrm{A}][\mathrm{B}]$ and $v_\leftarrow = k_\leftarrow[\mathrm{C}][\mathrm{D}]$. At equilibrium $v_\to = v_\leftarrow$, so $K_c = k_\to/k_\leftarrow$. A catalyst lowers the activation energy equally in both directions, so the ratio $k_\to/k_\leftarrow$ does not change.

## Preveri se

? Which is the correct expression for the equilibrium constant of the reaction $\mathrm{CaCO_3(s) \rightleftharpoons CaO(s) + CO_2(g)}$?
- $K_c = \dfrac{[\mathrm{CaO}][\mathrm{CO_2}]}{[\mathrm{CaCO_3}]}$
~ You wrote down all the substances as for a homogeneous reaction; the two solids have activity $1$ and do not appear in the expression.
+ $K_c = [\mathrm{CO_2}]$
- $K_c = \dfrac{1}{[\mathrm{CO_2}]}$
~ You inverted the fraction: $\mathrm{CO_2}$ is a product, so it is in the numerator.
> The solids $\mathrm{CaCO_3}$ and $\mathrm{CaO}$ have activity $1$ and are not written. Only the product $\mathrm{CO_2}$ remains, in the numerator.

? For a reaction the quotient $Q$ is greater than the constant $K$. What happens?
- the reaction proceeds to the right, products are formed
~ You reversed the rule: it proceeds to the right when $Q < K$, when there is too little product.
+ the reaction proceeds to the left, reactants are formed
- the system is already in equilibrium
~ There is equilibrium only when $Q = K$; $Q > K$ means that there is too much product.
> When $Q > K$ there is too much product relative to equilibrium, so some of the products are converted back into reactants until $Q = K$.

? A reaction is exothermic. What happens to the equilibrium constant if we raise the temperature?
- it increases
~ A higher temperature does speed up the reaction, but the position of an exothermic equilibrium shifts to the left, towards the reactants.
+ it decreases
- it stays the same
~ You are confusing temperature with concentration or a catalyst, which do not change $K$; temperature is the only change that alters $K$.
> In an exothermic reaction heat is released; a higher temperature shifts the equilibrium in the endothermic direction (to the left) and $K$ decreases. Temperature is the only change that alters $K$.

? For the reaction $\mathrm{A \rightleftharpoons B}$, $K = 4.0 \cdot 10^2$. What is the constant for the reaction $\mathrm{B \rightleftharpoons A}$?
- $-4.0 \cdot 10^2$
~ You treated the reversed reaction like $\Delta H$, which changes sign; the constant turns into its reciprocal and is always positive.
- $4.0 \cdot 10^{-2}$
~ You only made the exponent negative but did not invert the mantissa; $4.0 \cdot 10^{-2}$ is $1/25$, not $1/400$.
+ $2.5 \cdot 10^{-3}$
> For the reversed reaction $K' = 1/K = 1/400 = 2.5 \cdot 10^{-3}$. An equilibrium constant is never negative.

? For $\mathrm{N_2O_4 \rightleftharpoons 2\,NO_2}$ with $[\mathrm{N_2O_4}] = 0.0400\,\mathrm{mol/L}$ and $[\mathrm{NO_2}] = 0.0120\,\mathrm{mol/L}$ a student writes: $K_c = 0.0120/0.0400 = 0.300$. Which step is wrong?
- the fraction is inverted, $\mathrm{N_2O_4}$ belongs in the numerator
~ $\mathrm{N_2O_4}$ is a reactant and belongs in the denominator, as she wrote it; the fraction is the right way up.
+ she did not square $[\mathrm{NO_2}]$, the coefficient $2$ is an exponent
- she should have inserted the initial concentrations
~ It is the equilibrium concentrations that go into $K$; the initial ones would be inserted into $Q$.
> The correct result is $K_c = 0.0120^2/0.0400 = 3.6 \cdot 10^{-3}$ (Example 1). Without the square she gets a value more than eighty times too large.

:::simboli
a, b | stoichiometric coefficients of the reactants A and B | | – | elsewhere a with an index (aᵢ) is the activity of a substance
c, d | stoichiometric coefficients of the products C and D | | – | elsewhere c is also the amount concentration
K_c | equilibrium constant in terms of concentrations | K_c = \frac{[\mathrm{C}]^c\,[\mathrm{D}]^d}{[\mathrm{A}]^a\,[\mathrm{B}]^b} | | depends only on temperature
K_p | equilibrium constant in terms of partial pressures | K_p = K_c\,(RT)^{\Delta n} | | pressures in bars
K | equilibrium constant (thermodynamic) | \Delta_\mathrm{r}G^\circ = -RT\ln K | – | has no unit when written with activities
K_1 | equilibrium constant at temperature T₁ | | –
K_2 | equilibrium constant at temperature T₂ | | –
Q | reaction quotient | | – | same form as K but with the current concentrations
R | gas constant | | J/(mol K) | with pressures in bars 0.083 14 L bar/(mol K)
T | absolute temperature | | K
T_1, T_2 | temperatures at which we compare the constants | | K
\Delta n | difference between the sums of the coefficients of the gaseous products and reactants | \Delta n = (c + d) - (a + b) | – | counts only gaseous substances
\Delta_\mathrm{r} | change in a reaction (reaction quantity) | | | ΔᵣG: Gibbs energy of reaction, ΔᵣH°: enthalpy of reaction
G | Gibbs energy | | kJ/mol | ΔᵣG: Gibbs energy of reaction; spontaneous when negative
H | enthalpy | | kJ/mol | ΔᵣH°: standard enthalpy of reaction
x | change in concentration in the equilibrium table | | mol/L | unknown, multiplied by the coefficient of the substance
p | partial pressure of a gas | p = cRT | bar
:::
