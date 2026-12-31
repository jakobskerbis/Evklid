---
izvirnik: 90fa48d95338
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

There is no flame in your cells and the temperature stays at $37\,^\circ\mathrm{C}$, and yet from a gram of glucose the body gets the same energy as a flame that burns it: about $15.6\,\mathrm{kJ}$. Stranger still: in a cold pack for a sprained ankle, dissolution runs by itself even though it takes in heat, and so the pack cools down. Thermochemistry tells us how much heat is released or absorbed in a reaction, and why the path of the reaction does not matter. It gives us the energy values on food labels, the cooling a chemical reactor needs, and the first step towards the question of whether a reaction can take place at all.

## Razlaga

It is tempting to imagine that a substance “contains” heat and that the heat released depends on how the reaction proceeds: less when it is slow in a cell, more when it is fast in a flame. Both ideas are misleading. A substance has internal energy, whereas heat is only energy on its way between the system and the surroundings. At constant pressure it is equal to the change in enthalpy, and this depends only on the start and the end. The sections below build this up step by step.

**1. System and surroundings.** The **system** is the part of the world that we observe (the reaction mixture), the **surroundings** are everything else. The system can exchange energy with the surroundings as **heat** $q$ or **work** $w$. Sign convention: whatever the system receives is positive.

**2. Internal energy and the first law.** The internal energy $U$ is the sum of all the energies of the particles in the system. We do not know its absolute value, but we do measure changes. A quantity is a **state function** if its value is determined only by the state of the system ($T$, $p$, composition, states of matter); its change then depends only on the initial and the final state. **The first law of thermodynamics** (conservation of energy): let the system be closed (it exchanges energy with the surroundings, but not matter); then

$$\Delta U = q + w,$$

and $U$ is a state function, although $q$ and $w$ individually are not. **Consequence:** if the system does only pressure-volume work $w = -p_\text{ext}\,\Delta V$ and the volume is constant, then $\Delta V = 0$, so $w = 0$ and $\Delta U = q_V$ (the heat measured in a sealed “bomb”).

**3. Enthalpy.** Most reactions in the laboratory and in nature take place at **constant pressure** (an open vessel, a cell). There the suitable function is **enthalpy**, defined as $H = U + pV$. Since $U$, $p$ and $V$ are state functions, $H$ is also a state function.

**Theorem.** Let the system be closed, let it do only pressure-volume work, and let the pressure be constant throughout and equal to the external pressure ($p = p_\text{ext}$). Then

$$\Delta H = q_p.$$

*Proof.* At constant $p$, $\Delta H = \Delta U + \Delta(pV) = \Delta U + p\,\Delta V$. By the first law $\Delta U = q_p + w = q_p - p\,\Delta V$, so $\Delta H = q_p - p\,\Delta V + p\,\Delta V = q_p$. $\square$

The change in enthalpy is therefore the heat exchanged at constant pressure. Since $H$ is a state function, this heat depends only on the initial and the final state, not on the path.

- $\Delta H < 0$: an **exothermic** reaction, the system gives off heat (combustion, neutralisation).
- $\Delta H > 0$: an **endothermic** reaction, the system takes in heat (decomposition of limestone, melting of ice).

:::premisli
Why does an ice cube at $0\,^\circ\mathrm{C}$ cool a sprained ankle more than the same mass of water at $0\,^\circ\mathrm{C}$?
---
The melting of ice is endothermic ($\Delta H \approx +6.0\,\mathrm{kJ/mol}$, about $334\,\mathrm{J}$ per gram). The ice must first take this heat from the skin, and only then does the water formed warm up. Water at $0\,^\circ\mathrm{C}$, by contrast, takes from the skin only the heat needed to warm it.
:::

**4. A thermochemical equation** is a balanced equation with the states of matter and the enthalpy of reaction:

$$\mathrm{CH_4(g) + 2\,O_2(g) \longrightarrow CO_2(g) + 2\,H_2O(l)}, \qquad \Delta_\mathrm{r}H^\circ = -890.3\,\mathrm{kJ/mol}.$$

The unit $\mathrm{kJ/mol}$ means “per mole of reaction as written”: when $1\,\mathrm{mol}$ of methane and $2\,\mathrm{mol}$ of oxygen react. Rules:

- if we multiply the equation by a factor, $\Delta H$ is multiplied by the same factor,
- the reverse reaction has the opposite sign of $\Delta H$,
- the state of matter matters: the values of $\Delta H$ for the formation of $\mathrm{H_2O(l)}$ and $\mathrm{H_2O(g)}$ differ by the enthalpy of vaporisation ($44\,\mathrm{kJ/mol}$ at $25\,^\circ\mathrm{C}$).

Heat for a given amount of substance: $q = n \cdot \dfrac{|\Delta_\mathrm{r}H|}{\nu}$, where $\nu$ is the coefficient of that substance in the equation.

**5. Standard state.** The symbol $^\circ$ means standard conditions: a pure substance at a pressure of $p^\circ = 1\,\mathrm{bar}$ in the stated state of matter, for solutions $c^\circ = 1\,\mathrm{mol/L}$; the temperature is not prescribed (values are usually tabulated at $298.15\,\mathrm{K}$). For elements we take the most stable form at the given temperature.

**6. Hess's law.** Let a reaction be the sum of steps (the algebraic sum of their thermochemical equations is equal to the equation of the reaction), and let all the steps refer to the same conditions ($T$, $p$, states of matter). Then the enthalpy of reaction is equal to the sum of the enthalpies of the steps, regardless of whether the reaction takes place in one step or in several:

$$\Delta H_\text{total} = \Delta H_1 + \Delta H_2 + \dots$$

*Proof.* The steps lead through the intermediate states $Z = S_0 \to S_1 \to \dots \to S_k = K$. Since $H$ is a state function, $\Delta H_i = H(S_i) - H(S_{i-1})$; the sum is telescoping: $\sum_i \Delta H_i = H(K) - H(Z) = \Delta H_\text{total}$. $\square$

So thermochemical equations can be added, subtracted and multiplied like algebraic equations. In this way we calculate the enthalpies of reactions that cannot be measured directly (e.g. the formation of $\mathrm{CO}$ from carbon, because combustion always forms some $\mathrm{CO_2}$ as well).

:::premisli
A cell breaks down glucose in several dozen steps, a flame burns it all at once. Is the overall $\Delta H$ in the cell smaller?
---
No. The start (glucose and oxygen) and the end ($\mathrm{CO_2}$ and liquid water) are the same, so the overall $\Delta H$ is also the same, $-2802.5\,\mathrm{kJ/mol}$. The only difference is that in the cell part of the energy is not released immediately as heat but is stored temporarily in ATP.
:::

**7. The standard enthalpy of formation** $\Delta_\mathrm{f}H^\circ$ is the standard enthalpy of reaction at a given temperature for the formation of $1\,\mathrm{mol}$ of a compound in its standard state from the **elements in their standard states** (in the most stable form at that temperature). For $\mathrm{H_2O(l)}$: $\mathrm{H_2(g) + \tfrac12\,O_2(g) \to H_2O(l)}$, $\Delta_\mathrm{f}H^\circ = -285.8\,\mathrm{kJ/mol}$. For elements in their standard states ($\mathrm{O_2(g)}$, $\mathrm{C}$(graphite), $\mathrm{Fe(s)}$), by definition $\Delta_\mathrm{f}H^\circ = 0$. From Hess's law it follows that

$$\Delta_\mathrm{r}H^\circ = \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{products}) - \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{reactants}).$$

*Derivation.* We carry out the reaction in our minds in two steps: (1) we break the reactants down into the elements in their standard states, which is the reverse of their formation, $\Delta H_1 = -\sum \nu\,\Delta_\mathrm{f}H^\circ(\text{reactants})$; (2) from the same elements we assemble the products, $\Delta H_2 = +\sum \nu\,\Delta_\mathrm{f}H^\circ(\text{products})$. The elements are conserved, so this really is a path from the reactants to the products, and by Hess's law $\Delta_\mathrm{r}H^\circ = \Delta H_1 + \Delta H_2$.

Some values at $298\,\mathrm{K}$ ($\mathrm{kJ/mol}$):

| substance | $\Delta_\mathrm{f}H^\circ$ | substance | $\Delta_\mathrm{f}H^\circ$ |
|---|---|---|---|
| $\mathrm{CO_2(g)}$ | $-393.5$ | $\mathrm{CH_4(g)}$ | $-74.8$ |
| $\mathrm{CO(g)}$ | $-110.5$ | $\mathrm{C_2H_5OH(l)}$ | $-277.7$ |
| $\mathrm{H_2O(l)}$ | $-285.8$ | $\mathrm{C_6H_{12}O_6(s)}$ | $-1273.3$ |
| $\mathrm{H_2O(g)}$ | $-241.8$ | $\mathrm{CaCO_3(s)}$ | $-1206.9$ |
| $\mathrm{NH_3(g)}$ | $-46.1$ | $\mathrm{CaO(s)}$ | $-635.1$ |

**8. Calorimetry.** We measure heat with a **calorimeter**. In a simple calorimeter (an insulated vessel with a solution) the heat received by the solution is

$$q = m\,c_p\,\Delta T,$$

where $c_p$ is the specific heat capacity (for water and dilute solutions $4.18\,\mathrm{J\,g^{-1}\,K^{-1}}$). If the reaction releases heat, the solution warms up, so $\Delta H$ of the reaction is $-q/n$, where $n$ is the amount of the substance that has reacted. In more accurate measurements we also take into account the heat capacity of the calorimeter $C$: $q = (m\,c_p + C)\,\Delta T$; for a bomb calorimeter $C$ is the heat capacity of the whole calorimeter and $q = C\,\Delta T$.

**9. $\Delta H$ and $\Delta U$.** The difference comes from the work of expansion of the gases: $\Delta H = \Delta U + \Delta(pV)$. Let the temperature of the initial and the final state be the same, let the gases behave ideally, and let the volume of solids and liquids be negligible. Then

$$\Delta H = \Delta U + \Delta n_\mathrm{g}\,RT,$$

where $\Delta n_\mathrm{g}$ is the change in the amount of gases. *Derivation:* we neglect $pV$ of the condensed phases, and for gases $pV = n_\mathrm{g}RT$, so at constant $T$ we have $\Delta(pV) = \Delta n_\mathrm{g}\,RT$. At $298\,\mathrm{K}$, $RT = 2.48\,\mathrm{kJ/mol}$, so the difference is small compared with enthalpies of reaction, but it matters in accurate calorimetry (the bomb measures $\Delta U$).

## Rešeni primeri

### Example 1 (easier)

For the combustion of methane $\mathrm{CH_4(g) + 2\,O_2(g) \to CO_2(g) + 2\,H_2O(l)}$, $\Delta_\mathrm{r}H^\circ = -890.3\,\mathrm{kJ/mol}$. How much heat is released when $8.00\,\mathrm{g}$ of methane is burnt? $M(\mathrm{CH_4}) = 16.04\,\mathrm{g/mol}$.

**Podatki:** $m(\mathrm{CH_4}) = 8.00\,\mathrm{g}$, $M(\mathrm{CH_4}) = 16.04\,\mathrm{g/mol}$, $\Delta_\mathrm{r}H^\circ = -890.3\,\mathrm{kJ/mol}$ (per $1\,\mathrm{mol}$ of $\mathrm{CH_4}$)
**Iščemo:** the heat released $q$

:::formula
$n = \dfrac{m}{M}$, $\quad q = n \cdot |\Delta_\mathrm{r}H^\circ|$ (the coefficient of methane is $1$)
:::

**Rešitev:**

1. The enthalpy is given per mole, so we convert the mass to an amount: $n(\mathrm{CH_4}) = 8.00\,\mathrm{g} / 16.04\,\mathrm{g/mol} = 0.4988\,\mathrm{mol}$.
2. The coefficient of methane is $1$, so: $\Delta H = 0.4988\,\mathrm{mol} \cdot (-890.3\,\mathrm{kJ/mol}) = -444\,\mathrm{kJ}$.
3. The negative sign means that the system gives off heat to the surroundings.
4. Answer: burning $8.00\,\mathrm{g}$ of methane releases approximately $444\,\mathrm{kJ}$ of heat.

### Example 2

Calculate the enthalpy of reaction for $\mathrm{C(s) + \tfrac12\,O_2(g) \to CO(g)}$ from the enthalpies of the reactions:
(a) $\mathrm{C(s) + O_2(g) \to CO_2(g)}$, $\Delta H_a = -393.5\,\mathrm{kJ/mol}$;
(b) $\mathrm{CO(g) + \tfrac12\,O_2(g) \to CO_2(g)}$, $\Delta H_b = -283.0\,\mathrm{kJ/mol}$.

**Podatki:** $\Delta H_a = -393.5\,\mathrm{kJ/mol}$ for (a), $\Delta H_b = -283.0\,\mathrm{kJ/mol}$ for (b); the reaction sought $\mathrm{C(s) + \tfrac12\,O_2(g) \to CO(g)}$
**Iščemo:** $\Delta H$ of the reaction sought

:::formula
Hess's law: we add and reverse equations like algebraic ones; the reversed reaction has $-\Delta H$.
:::

**Rešitev:**

1. Carbon must be on the left, as in (a): we take reaction (a) unchanged.
2. $\mathrm{CO}$ must be on the right, but in (b) it is on the left: we reverse reaction (b), $\mathrm{CO_2(g) \to CO(g) + \tfrac12\,O_2(g)}$, $\Delta H = +283.0\,\mathrm{kJ/mol}$.
3. We add: $\mathrm{C + O_2 + CO_2 \to CO_2 + CO + \tfrac12\,O_2}$. We cancel $\mathrm{CO_2}$ and $\tfrac12\,\mathrm{O_2}$: $\mathrm{C + \tfrac12\,O_2 \to CO}$.
4. $\Delta H = -393.5 + 283.0 = -110.5\,\mathrm{kJ/mol}$.
5. Answer: the enthalpy of reaction for the formation of $\mathrm{CO}$ from carbon is $-110.5\,\mathrm{kJ/mol}$; this is also the standard enthalpy of formation of $\mathrm{CO(g)}$.

### Example 3 (harder)

In a bomb calorimeter with a heat capacity of $C = 10.00\,\mathrm{kJ/K}$ we burn $1.000\,\mathrm{g}$ of liquid ethanol in excess oxygen, $\mathrm{C_2H_5OH(l) + 3\,O_2(g) \to 2\,CO_2(g) + 3\,H_2O(l)}$; the temperature rises by $2.961\,\mathrm{K}$. Calculate $\Delta_\mathrm{r}U$ and $\Delta_\mathrm{r}H$ of combustion at $298\,\mathrm{K}$, and from them the standard enthalpy of formation of ethanol and the heat released at constant pressure when $10.0\,\mathrm{g}$ of ethanol is burnt (approximately one unit of alcohol; the body metabolises it to the same products). $\Delta_\mathrm{f}H^\circ$: $\mathrm{CO_2(g)}$ $-393.5$, $\mathrm{H_2O(l)}$ $-285.8\,\mathrm{kJ/mol}$; $M(\mathrm{C_2H_5OH}) = 46.07\,\mathrm{g/mol}$; $R = 8.314\,\mathrm{J\,mol^{-1}\,K^{-1}}$. Neglect the difference between the measured and the standard conditions.

**Podatki:** $C = 10.00\,\mathrm{kJ/K}$, $m = 1.000\,\mathrm{g}$, $\Delta T = 2.961\,\mathrm{K}$, $\Delta_\mathrm{f}H^\circ(\mathrm{CO_2, g}) = -393.5\,\mathrm{kJ/mol}$, $\Delta_\mathrm{f}H^\circ(\mathrm{H_2O, l}) = -285.8\,\mathrm{kJ/mol}$, $\Delta_\mathrm{f}H^\circ(\mathrm{O_2, g}) = 0$, $M = 46.07\,\mathrm{g/mol}$, $T = 298\,\mathrm{K}$, $R = 8.314\,\mathrm{J\,mol^{-1}\,K^{-1}}$
**Iščemo:** $\Delta_\mathrm{r}U$, $\Delta_\mathrm{r}H$, $\Delta_\mathrm{f}H^\circ(\mathrm{C_2H_5OH, l})$, the heat $q$ for $10.0\,\mathrm{g}$

:::formula
$q_V = C\,\Delta T$, $\quad \Delta_\mathrm{r}U = -q_V/n$, $\quad \Delta H = \Delta U + \Delta n_\mathrm{g}RT$, $\quad \Delta_\mathrm{r}H^\circ = \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{prod.}) - \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{react.})$
:::

**Rešitev:**

1. The bomb has a constant volume, so the measured heat gives $\Delta U$: $q_V = 10.00\,\mathrm{kJ/K} \cdot 2.961\,\mathrm{K} = 29.61\,\mathrm{kJ}$, received by the calorimeter.
2. Amount of ethanol: $n = 1.000/46.07 = 0.021\,706\,\mathrm{mol}$.
3. The system gives off heat, so $\Delta_\mathrm{r}U = -29.61\,\mathrm{kJ}/0.021\,706\,\mathrm{mol} = -1364.1\,\mathrm{kJ/mol}$.
4. Gases: $3\,\mathrm{mol}$ of $\mathrm{O_2}$ on the left, $2\,\mathrm{mol}$ of $\mathrm{CO_2}$ on the right (the water is liquid), $\Delta n_\mathrm{g} = 2 - 3 = -1$.
5. $\Delta_\mathrm{r}H = -1364.1 + (-1) \cdot 8.314 \cdot 10^{-3} \cdot 298\,\mathrm{kJ/mol} = -1364.1 - 2.5 = -1366.6\,\mathrm{kJ/mol}$.
6. We solve the formula with the enthalpies of formation for the only unknown, ethanol ($\mathrm{O_2}$ has $0$): products $2 \cdot (-393.5) + 3 \cdot (-285.8) = -1644.4\,\mathrm{kJ/mol}$, so $\Delta_\mathrm{f}H^\circ(\mathrm{C_2H_5OH}) = -1644.4 - \Delta_\mathrm{r}H = -1644.4 + 1366.6 = -277.8\,\mathrm{kJ/mol}$.
7. At constant pressure the heat is $|\Delta_\mathrm{r}H|$ per mole: $n = 10.0/46.07 = 0.2171\,\mathrm{mol}$, $q = 0.2171 \cdot 1366.6\,\mathrm{kJ} \approx 297\,\mathrm{kJ}$.
8. Answer: $\Delta_\mathrm{r}U \approx -1364.1\,\mathrm{kJ/mol}$, $\Delta_\mathrm{r}H \approx -1366.6\,\mathrm{kJ/mol}$, $\Delta_\mathrm{f}H^\circ(\mathrm{C_2H_5OH, l}) \approx -277.8\,\mathrm{kJ/mol}$ (tabulated $-277.7$, the difference is due to rounding); the combustion of $10.0\,\mathrm{g}$ of ethanol releases about $297\,\mathrm{kJ}$.

### Example 4: your turn

A patient receives an infusion of $500\,\mathrm{mL}$ of a $5\,\%$ glucose solution, which is $25.0\,\mathrm{g}$ of glucose. How much energy does the body get when it oxidises it completely, $\mathrm{C_6H_{12}O_6(s) + 6\,O_2(g) \to 6\,CO_2(g) + 6\,H_2O(l)}$? $\Delta_\mathrm{f}H^\circ$: $\mathrm{C_6H_{12}O_6(s)}$ $-1273.3$, $\mathrm{CO_2(g)}$ $-393.5$, $\mathrm{H_2O(l)}$ $-285.8\,\mathrm{kJ/mol}$; $M(\mathrm{C_6H_{12}O_6}) = 180.16\,\mathrm{g/mol}$.

**Podatki:** $V = 500\,\mathrm{mL}$, $5\,\%$ solution, $m(\mathrm{C_6H_{12}O_6}) = 25.0\,\mathrm{g}$, $\Delta_\mathrm{f}H^\circ(\mathrm{C_6H_{12}O_6, s}) = -1273.3\,\mathrm{kJ/mol}$, $\Delta_\mathrm{f}H^\circ(\mathrm{CO_2, g}) = -393.5\,\mathrm{kJ/mol}$, $\Delta_\mathrm{f}H^\circ(\mathrm{H_2O, l}) = -285.8\,\mathrm{kJ/mol}$, $\Delta_\mathrm{f}H^\circ(\mathrm{O_2, g}) = 0$, $M = 180.16\,\mathrm{g/mol}$
**Iščemo:** $\Delta_\mathrm{r}H^\circ$ and the heat $q$ for $25.0\,\mathrm{g}$ of glucose

:::formula
$\Delta_\mathrm{r}H^\circ = \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{prod.}) - \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{react.})$, $\quad q = n\,|\Delta_\mathrm{r}H^\circ|$
:::

**Rešitev:**

1. Products (enthalpies of formation are per mole, so we multiply by the coefficients): $6 \cdot (-393.5) + 6 \cdot (-285.8) = -2361.0 - 1714.8 = -4075.8\,\mathrm{kJ/mol}$.
2. Reactants ($\mathrm{O_2}$ is an element, so $0$): $-1273.3 + 6 \cdot 0 = -1273.3\,\mathrm{kJ/mol}$.
3. $\Delta_\mathrm{r}H^\circ = -4075.8 - (-1273.3) = -2802.5\,\mathrm{kJ/mol}$.
4. Amount of glucose, because $\Delta_\mathrm{r}H^\circ$ is per mole: $n = 25.0/180.16 = 0.1388\,\mathrm{mol}$.
5. Calculate the heat yourself.

:::premisli
How much energy does the body get from the infusion? Would the heat released be larger or smaller if the water in the oxidation were formed as vapour?
---
$q = 0.1388 \cdot 2802.5\,\mathrm{kJ} \approx 389\,\mathrm{kJ}$. With vapour it would be smaller: the final state would be different, and part of the energy would remain in the vapour as the enthalpy of vaporisation ($44\,\mathrm{kJ}$ per mole of water, and $6\,\mathrm{mol}$ is formed per mole of glucose).
:::

## Pogoste napake

- **Reversed order.** $\Delta_\mathrm{r}H^\circ$ is “products minus reactants”, not the other way round. With the order reversed you get the right value with the wrong sign.
- **Forgotten coefficients.** Enthalpies of formation apply to $1\,\mathrm{mol}$ of a substance; in Example 3, $\Delta_\mathrm{f}H^\circ(\mathrm{H_2O})$ must be multiplied by $3$.
- **Enthalpy of formation of an element.** $\Delta_\mathrm{f}H^\circ(\mathrm{O_2, g}) = 0$, but not $\Delta_\mathrm{f}H^\circ(\mathrm{O_3, g})$ or $\Delta_\mathrm{f}H^\circ(\mathrm{H, g})$; zero applies only to the most stable form of an element.
- **State of the water.** With $\mathrm{H_2O(g)}$ instead of $\mathrm{H_2O(l)}$ you get $-802\,\mathrm{kJ/mol}$ for the combustion of methane instead of $-890\,\mathrm{kJ/mol}$.
- **Sign in calorimetry.** If the solution warms up, $q$ of the solution is positive, while $\Delta H$ of the reaction is negative.
- **Units of $R$.** $R = 8.314\,\mathrm{J\,mol^{-1}\,K^{-1}}$; when adding it to $\mathrm{kJ/mol}$, convert it to $0.008\,314\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$.
- **Hess's law without changing the sign.** When you reverse a reaction, also reverse the sign of $\Delta H$; when you multiply it, also multiply $\Delta H$.

## Povzetek

- $\Delta U = q + w$; at constant pressure $\Delta H = q_p$; $H$ and $U$ are state functions.
- $\Delta H < 0$ exothermic, $\Delta H > 0$ endothermic; reversed reaction: $-\Delta H$, multiplied: $k\,\Delta H$.
- **Hess's law:** the enthalpies of consecutive reactions add up.
- **Enthalpy of formation:** formation of $1\,\mathrm{mol}$ of a compound from the elements; for elements in their standard states it is $0$.
- $\Delta_\mathrm{r}H^\circ = \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{prod.}) - \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{react.})$.
- Calorimetry: $q = mc_p\Delta T$ or $C\Delta T$, $\Delta H = -q/n$; $\Delta H = \Delta U + \Delta n_\mathrm{g}RT$.

## Za izpit

You must be able to state:

- the first law of thermodynamics for a closed system, the sign convention and the definition of a state function;
- the definition of enthalpy and the theorem $\Delta H = q_p$ with its conditions (closed system, only pressure-volume work, constant pressure) and proof, and why $\Delta U = q_V$;
- Hess's law with its conditions and the proof with a telescoping sum;
- the definitions of the standard state and the standard enthalpy of formation, and the derivation of $\Delta_\mathrm{r}H^\circ = \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{prod.}) - \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{react.})$;
- the derivation of $\Delta H = \Delta U + \Delta n_\mathrm{g}RT$ with all its assumptions.

### Task 1

The standard enthalpies of combustion at $298\,\mathrm{K}$ are: graphite $-393.5$, $\mathrm{H_2(g)}$ $-285.8$ and $\mathrm{CH_4(g)}$ $-890.3\,\mathrm{kJ/mol}$ (water always as $\mathrm{H_2O(l)}$). (a) Use Hess's law to calculate $\Delta_\mathrm{f}H^\circ(\mathrm{CH_4, g})$. (b) In a gas water heater we heat $200\,\mathrm{L}$ of water from $15.0$ to $55.0\,^\circ\mathrm{C}$; the flue gases leave with the water as vapour, and $80.0\,\%$ of the heat released in this way passes into the water. How many cubic metres of methane at $25\,^\circ\mathrm{C}$ and $101.3\,\mathrm{kPa}$ do we use? The enthalpy of vaporisation of water is $44.0\,\mathrm{kJ/mol}$, $c_p = 4.18\,\mathrm{J\,g^{-1}\,K^{-1}}$, density of water $1.00\,\mathrm{kg/L}$, $R = 8.314\,\mathrm{J\,mol^{-1}\,K^{-1}}$.

**Rešitev:**

1. The reaction sought is $\mathrm{C(s) + 2\,H_2(g) \to CH_4(g)}$. We build it from the combustion of graphite, twice the combustion of hydrogen and the reversed combustion of methane; $\mathrm{O_2}$, $\mathrm{CO_2}$ and water cancel.
2. $\Delta_\mathrm{f}H^\circ(\mathrm{CH_4}) = -393.5 + 2 \cdot (-285.8) - (-890.3) = -74.8\,\mathrm{kJ/mol}$.
3. The water in the flue gases is vapour, so to the combustion of methane to $\mathrm{H_2O(l)}$ we add the vaporisation of $2\,\mathrm{mol}$ of water: $\Delta H = -890.3 + 2 \cdot 44.0 = -802.3\,\mathrm{kJ/mol}$.
4. Heat for the water: $q = 200\,000\,\mathrm{g} \cdot 4.18\,\mathrm{J\,g^{-1}\,K^{-1}} \cdot 40.0\,\mathrm{K} = 3.344 \cdot 10^7\,\mathrm{J} = 33\,440\,\mathrm{kJ}$.
5. The efficiency is $80.0\,\%$, so the methane must release $33\,440/0.800 = 41\,800\,\mathrm{kJ}$.
6. Amount of methane: $n = 41\,800/802.3 = 52.10\,\mathrm{mol}$.
7. Volume from the ideal gas equation: $V = nRT/p = 52.10 \cdot 8.314 \cdot 298.15/101\,300\,\mathrm{m^3} = 1.27\,\mathrm{m^3}$.
8. Answer: $\Delta_\mathrm{f}H^\circ(\mathrm{CH_4}) = -74.8\,\mathrm{kJ/mol}$; we use about $1.27\,\mathrm{m^3}$ of methane.

### Task 2

State Hess's law precisely and prove it from the first law of thermodynamics. Discuss, with reasons, whether the same statement also holds for the heat exchanged at constant volume, and whether it holds for the heat of a reaction in a galvanic cell that does electrical work at constant pressure.

**Rešitev:**

1. Theorem: let a reaction at given $T$ and $p$ be the algebraic sum of steps; then $\Delta_\mathrm{r}H = \sum_i \Delta H_i$.
2. By the first law $U$ is a state function; $p$ and $V$ are too, so $H = U + pV$ is a state function.
3. The steps lead through the states $S_0, S_1, \dots, S_k$, where $S_0$ is the initial and $S_k$ the final state. For each step $\Delta H_i = H(S_i) - H(S_{i-1})$; the sum is telescoping and equal to $H(S_k) - H(S_0) = \Delta_\mathrm{r}H$.
4. At constant volume and with only pressure-volume work $q_V = \Delta U$, and $U$ is a state function; the same proof with $U$ instead of $H$ shows that the heats $q_V$ are also additive.
5. In a galvanic cell the system also does electrical work $w_\mathrm{el} < 0$, so $\Delta U = q + w_\mathrm{vol} + w_\mathrm{el}$. At constant pressure $w_\mathrm{vol} = -p\,\Delta V$ and $\Delta H = \Delta U + p\,\Delta V$, so $q = \Delta H - w_\mathrm{el} \ne \Delta H$. The heat exchanged depends on how much work we obtain, that is, on the path.
6. Answer: Hess's law holds for $\Delta H$ (and therefore for $q_p$ when there is only pressure-volume work) and for $q_V = \Delta U$; it does not hold for heat in general, because heat is not a state function: a cell that does electrical work gives off less heat than the same reaction in a beaker.

## Drugače: Na sliki

Picture Hess's law from Example 2 as an enthalpy diagram with two paths from the same start to the same end:

:::risba skica
opis: Enthalpy diagram for Example 2 with a vertical axis H. The highest level is C(s) + O₂(g). The left path has two steps: a downward arrow for −110.5 kJ to the level CO(g) + ½ O₂(g) and then a downward arrow for −283.0 kJ to the lowest level CO₂(g). The right, direct arrow leads from the highest level straight to the level CO₂(g) and measures −393.5 kJ. Both paths end at the same level.
območje: 0; -4,9 .. 12; 1
puščica: 0,6; -4,6 -> 0,6; 0,8 | H | desno
črta: 1,5; 0 -> 11,5; 0 | debelo
napis: 6,25; 0 | C(s) + O_2(g) | nad
črta: 1,5; -1,105 -> 5; -1,105 | debelo
napis: 5,1; -1,105 | CO(g) + ½ O_2(g) | desno
črta: 1,5; -3,935 -> 11,5; -3,935 | debelo
napis: 6,25; -3,935 | CO_2(g) | pod
puščica: 3; 0 -> 3; -1,105 | −110.5 kJ | desno | modra
puščica: 3; -1,105 -> 3; -3,935 | −283.0 kJ | desno | modra
puščica: 10,5; 0 -> 10,5; -3,935 | −393.5 kJ | levo | oranžna
podnapis: Two paths from C(s) + O₂(g) to CO₂(g): via CO (blue) and direct (orange)
:::

The path via $\mathrm{CO}$ and the direct path end at the same height: $-110.5 + (-283.0) = -393.5\,\mathrm{kJ/mol}$. It is just like climbing a mountain: the height difference between the starting point and the summit does not depend on the path.

Picture enthalpies of formation as the “altitudes” of compounds, measured from a common zero (the elements). The enthalpy of reaction is the difference in altitude between the products and the reactants.

## Drugače: Uporaba v stroki

**Calorific value of fuels.** Laboratories measure the calorific value of coal, biomass and fuels in a bomb calorimeter, which they calibrate by burning benzoic acid with a known $\Delta_\mathrm{c}U$ (about $-26.4\,\mathrm{kJ/g}$). The bomb gives the higher calorific value (liquid water), for methane $890.3/16.04 \approx 55.5\,\mathrm{MJ/kg}$; the lower value (water as vapour) is $802.3/16.04 \approx 50.0\,\mathrm{MJ/kg}$. Condensing boilers make use of precisely this difference, the enthalpy of vaporisation of the water in the flue gases.

**Process safety.** Before scaling up a synthesis from the laboratory to the plant, chemists measure $\Delta_\mathrm{r}H$ in a reaction calorimeter and estimate the adiabatic temperature rise if the cooling fails: $\Delta T_\mathrm{ad} = c\,|\Delta_\mathrm{r}H|/(\rho\,c_p)$. For a $1\,\mathrm{mol/L}$ reaction with $-100\,\mathrm{kJ/mol}$ in aqueous solution this is $100\,000\,\mathrm{J}/(1000\,\mathrm{g} \cdot 4.18\,\mathrm{J\,g^{-1}\,K^{-1}}) \approx 24\,\mathrm{K}$; if the temperature then reaches the boiling point of the solvent or the range in which the product decomposes, they change the procedure (slower addition, dilution).

**Lime burning.** The decomposition of $\mathrm{CaCO_3}$ has $\Delta_\mathrm{r}H^\circ = +178.3\,\mathrm{kJ/mol}$, that is about $1.78\,\mathrm{MJ}$ per kilogram of limestone. From this engineers calculate the minimum fuel consumption of a lime kiln; the actual consumption is higher because of heat losses.

**Pharmacy and materials.** Differential scanning calorimetry (DSC) measures the enthalpy of melting and of phase transitions in small samples; it is used to distinguish polymorphs of active pharmaceutical ingredients and to determine purity.

## Drugače: Korak za korakom s številkami

In a calorimeter we mix $50.0\,\mathrm{mL}$ of hydrochloric acid with a concentration of $1.00\,\mathrm{mol/L}$ and $50.0\,\mathrm{mL}$ of $\mathrm{NaOH}$ solution with a concentration of $1.00\,\mathrm{mol/L}$. The temperature rises by $6.80\,\mathrm{K}$. Calculate the enthalpy of neutralisation. The density of the solution is $1.00\,\mathrm{g/mL}$, $c_p = 4.18\,\mathrm{J\,g^{-1}\,K^{-1}}$, and we neglect the heat capacity of the calorimeter.

1. **Mass of the solution:** $V = 100.0\,\mathrm{mL}$, $m = 100.0\,\mathrm{g}$.
2. **Heat received by the solution:** $q = 100.0\,\mathrm{g} \cdot 4.18\,\mathrm{J\,g^{-1}\,K^{-1}} \cdot 6.80\,\mathrm{K} \approx 2842\,\mathrm{J}$.
3. **Amount of reaction:** $n(\mathrm{H^+}) = n(\mathrm{OH^-}) = 1.00\,\mathrm{mol/L} \cdot 0.0500\,\mathrm{L} = 0.0500\,\mathrm{mol}$; the reagents are in the stoichiometric ratio.
4. **Enthalpy:** $\Delta H = -q/n = -2842\,\mathrm{J}/0.0500\,\mathrm{mol} = -56\,840\,\mathrm{J/mol} \approx -56.8\,\mathrm{kJ/mol}$.
5. **Sign:** the solution warmed up, so the reaction is exothermic and $\Delta H < 0$.
6. **Comparison:** the tabulated value for $\mathrm{H^+(aq) + OH^-(aq) \to H_2O(l)}$ is $-55.8\,\mathrm{kJ/mol}$. Since the measured value is actually larger in absolute value, it is not explained by the heat received by the vessel (neglecting that would give too small a $|\Delta H|$), but above all by the error in measuring $\Delta T$ and by the fact that the $\mathrm{NaCl}$ solution formed has a somewhat smaller specific heat capacity than water.

## Drugače: Bolj natančno

**Heat is not a state function.** Heat depends on the path; only at constant pressure and with only pressure-volume work is it equal to the change in a state function, so Hess's law holds for $\Delta H$, not for just any heat exchanged.

**Kirchhoff's law.** The enthalpy of reaction depends on temperature:

$$\Delta_\mathrm{r}H^\circ(T_2) = \Delta_\mathrm{r}H^\circ(T_1) + \int_{T_1}^{T_2} \Delta_\mathrm{r}C_p^\circ\,\mathrm{d}T, \qquad \Delta_\mathrm{r}C_p^\circ = \sum \nu\,C_{p,\mathrm{m}}^\circ(\text{prod.}) - \sum \nu\,C_{p,\mathrm{m}}^\circ(\text{react.}).$$

If $\Delta_\mathrm{r}C_p^\circ$ is approximately constant, the correction is $\Delta_\mathrm{r}C_p^\circ\,(T_2 - T_1)$; for a change of a few tens of kelvins it is usually only a few $\mathrm{kJ/mol}$.

**Bond enthalpies.** The enthalpy of a gas-phase reaction can be estimated from average bond enthalpies: $\Delta_\mathrm{r}H \approx \sum D(\text{bonds broken}) - \sum D(\text{bonds formed})$. For $\mathrm{CH_4(g) + 2\,O_2(g) \to CO_2(g) + 2\,H_2O(g)}$ with $D(\mathrm{C{-}H}) = 413$, $D(\mathrm{O{=}O}) = 498$, $D(\mathrm{C{=}O}) = 799$ and $D(\mathrm{O{-}H}) = 463\,\mathrm{kJ/mol}$:

$$\Delta_\mathrm{r}H \approx (4 \cdot 413 + 2 \cdot 498) - (2 \cdot 799 + 4 \cdot 463) = 2648 - 3450 = -802\,\mathrm{kJ/mol},$$

which here agrees well with the value from the enthalpies of formation ($-393.5 + 2 \cdot (-241.8) + 74.8 = -802.3\,\mathrm{kJ/mol}$). In general, estimates from bond enthalpies are only approximate (an error of a few tens of $\mathrm{kJ/mol}$), because the strength of a bond depends on its surroundings in the molecule, and they apply only to gases.

**Enthalpy is not everything.** Endothermic processes, such as the dissolution of $\mathrm{NH_4NO_3}$, take place spontaneously. Spontaneity is decided by the Gibbs energy $\Delta G = \Delta H - T\Delta S$, which also takes the change in entropy into account. Thermochemistry gives the first term of this equation.

## Preveri se

? What is the standard enthalpy of formation of $\mathrm{O_2(g)}$?
- $-249\,\mathrm{kJ/mol}$
~ That is the enthalpy of formation of atomic oxygen $\mathrm{O(g)}$, and with the wrong sign at that ($+249\,\mathrm{kJ/mol}$). O atoms are not the standard state; the most stable form is $\mathrm{O_2(g)}$.
+ $0\,\mathrm{kJ/mol}$
- $+498\,\mathrm{kJ/mol}$
~ That is the bond enthalpy of $\mathrm{O{=}O}$, the energy for breaking the bond, not for forming $\mathrm{O_2}$ from the element. An element in its standard state has $\Delta_\mathrm{f}H^\circ = 0$.
> Oxygen $\mathrm{O_2(g)}$ is an element in its standard state, so its enthalpy of formation is zero by definition. $498\,\mathrm{kJ/mol}$ is the bond enthalpy of $\mathrm{O{=}O}$.

? For the reaction $\mathrm{A \to B}$, $\Delta H = -50\,\mathrm{kJ/mol}$. What is $\Delta H$ for the reaction $\mathrm{2\,B \to 2\,A}$?
- $-100\,\mathrm{kJ/mol}$
~ You doubled the value but did not reverse the sign. The reverse reaction has the opposite sign of $\Delta H$.
- $+50\,\mathrm{kJ/mol}$
~ You reversed the sign correctly, but you forgot that the coefficients are $2$; a multiplied equation has a multiplied $\Delta H$.
+ $+100\,\mathrm{kJ/mol}$
> Reversing the reaction changes the sign ($+50$), multiplying by $2$ doubles the value: $+100\,\mathrm{kJ/mol}$.

? Calculate $\Delta_\mathrm{r}H^\circ$ for $\mathrm{CaCO_3(s) \to CaO(s) + CO_2(g)}$. ($\Delta_\mathrm{f}H^\circ$: $\mathrm{CaCO_3}$ $-1206.9$, $\mathrm{CaO}$ $-635.1$, $\mathrm{CO_2}$ $-393.5\,\mathrm{kJ/mol}$)
- $-178.3\,\mathrm{kJ/mol}$
~ You calculated reactants minus products. The rule is products minus reactants; the reversed order gives the wrong sign.
+ $+178.3\,\mathrm{kJ/mol}$
- $-2235.5\,\mathrm{kJ/mol}$
~ You added all three enthalpies of formation. The enthalpies of formation of the reactants are subtracted, because in our minds we first break the reactants down into the elements.
> $\Delta_\mathrm{r}H^\circ = (-635.1 - 393.5) - (-1206.9) = +178.3\,\mathrm{kJ/mol}$. The decomposition of limestone is endothermic, so lime kilns need a lot of heat. You get $-178.3$ by subtracting the wrong way round, and $-2235.5$ by adding all the values.

? What does Hess's law say?
- Every exothermic reaction takes place spontaneously.
~ That is not Hess's law, and it is not true either: spontaneity is decided by $\Delta G$, which also takes entropy into account. The synthesis of ammonia, for example, is exothermic, but under standard conditions above approximately $460\,\mathrm{K}$ it does not proceed by itself.
+ The enthalpy of reaction depends only on the initial and the final state, not on the path.
- At constant volume the heat is equal to the change in enthalpy.
~ You mixed up $\Delta H$ and $\Delta U$: at constant volume the heat is equal to $\Delta U$, at constant pressure to $\Delta H$. Hess's law, however, is about independence of the path.
> Because enthalpy is a state function, the overall $\Delta H$ of a multi-step reaction is equal to the sum of the $\Delta H$ of the individual steps. At constant volume the heat is equal to $\Delta U$, not $\Delta H$.

? A cold pack contains $40.0\,\mathrm{g}$ of ammonium nitrate ($M = 80.04\,\mathrm{g/mol}$), which dissolves in water when the pack is squeezed; $\Delta H = +25.7\,\mathrm{kJ/mol}$. What does the pack do to the ankle?
- It takes approximately $1028\,\mathrm{kJ}$ of heat from it.
~ You multiplied the mass by the molar enthalpy. $\Delta H$ is per mole, so first convert the mass to an amount.
+ It takes approximately $12.8\,\mathrm{kJ}$ of heat from it.
- It gives it approximately $12.8\,\mathrm{kJ}$ of heat and warms it.
~ A positive $\Delta H$ means that the system takes in heat. The pack takes it from its surroundings, so it cools them.
> $n = 40.0/80.04 = 0.4998\,\mathrm{mol}$, $q = 0.4998 \cdot 25.7\,\mathrm{kJ} \approx 12.8\,\mathrm{kJ}$. The dissolution is endothermic, so the solution takes heat from the ankle.

:::simboli
\Delta U | change in internal energy | \Delta U = q + w | kJ | at constant volume ΔU = q_V
q | heat | | J | positive when received; on heating q = m c_p ΔT
w | work | | J | on expansion w = −p ΔV
\Delta H | enthalpy of reaction | \Delta H = q_p | kJ/mol | negative: exothermic reaction
q_p | heat at constant pressure | | J
\Delta_\mathrm{r} | change in a reaction (reaction quantity) | | | ΔᵣH°: standard enthalpy of reaction
\Delta_\mathrm{f} | change in the formation of a compound from the elements | | | ΔfH°: standard enthalpy of formation
H | enthalpy | H = U + pV | J | ΔᵣH°: of reaction, ΔfH°: standard enthalpy of formation (kJ/mol)
U | internal energy | | J | state function
\Delta H_\text{total} | enthalpy of the overall reaction | \Delta H_\text{total} = \Delta H_1 + \Delta H_2 + \dots | kJ/mol | Hess's law
\Delta H_1, \Delta H_2 | enthalpies of the individual steps | | kJ/mol
\nu | stoichiometric coefficient of a substance | | –
m | mass of the substance (solution) | | g
c_p | specific heat capacity | | J/(g K) | for water 4.18 J/(g K)
C | heat capacity of the calorimeter | q = C ΔT | kJ/K
T | absolute temperature | | K
T_1, T_2 | temperatures between which we convert ΔᵣH° | | K
\Delta n_\mathrm{g} | change in the amount of gases | | mol
R | universal gas constant | | J/(mol K) | RT = 2.48 kJ/mol at 298 K
C_p | heat capacity at constant pressure | | J/K | ΔᵣCp°: difference between the heat capacities of products and reactants
C_{p,\mathrm{m}} | molar heat capacity at constant pressure | | J/(mol K)
n | amount of substance | n = \frac{m}{M} | mol
c | amount concentration | | mol/L
\rho | density of the solution | | g/L
M | molar mass | | g/mol
:::
