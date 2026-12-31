---
izvirnik: e00c893521db
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You pay for natural gas by the cubic metre, but a cubic metre is not always the same quantity of gas. A cubic metre of cold gas contains more molecules than a cubic metre of warm gas, and a cubic metre of compressed gas more than one of rarefied gas. The supplier therefore converts the measured cubic metres to an agreed temperature and pressure before billing. With gases, then, we do not weigh but measure **pressure**, **volume** and **temperature**, and from them calculate the **amount** of substance.

Why is this possible? Because dilute gases behave almost identically, whatever molecules they consist of. This is described by the **ideal gas equation**. For mixtures of gases (air, exhaled air, exhaust gases, gases in a bioreactor) we also need the concept of **partial pressure** and **Dalton's law**.

Goals:

- use the ideal gas equation $pV = nRT$ and convert units correctly,
- determine the molar mass of a gas from its density,
- calculate partial pressures and mole fractions in mixtures,
- take water vapour into account for a gas collected over water,
- judge when the ideal gas model is no longer good.

## Razlaga

**First, a calculation.** A meter shows a consumption of $1.00\,\mathrm{m^3}$ of methane at $15\,^\circ\mathrm{C}$ and $101.325\,\mathrm{kPa}$. How many moles is that? We use the equation that we assemble from the gas laws below:

$$n = \frac{pV}{RT} = \frac{101\,325\,\mathrm{Pa} \cdot 1.00\,\mathrm{m^3}}{8.314\,\mathrm{J/(mol\,K)} \cdot 288.15\,\mathrm{K}} \approx 42.3\,\mathrm{mol}.$$

With $M(\mathrm{CH_4}) = 16.04\,\mathrm{g/mol}$ this is about $678\,\mathrm{g}$ of methane. The calculation needs only three measured quantities and one constant; the type of gas comes in only with the mass. Steps 1 to 7 generalise this calculation: where the equation comes from, which units to use, what to do with mixtures and when we can trust it.

**1. The state of a gas.** We describe the state of a given amount of gas with four quantities:

- **pressure** $p$ in pascals ($1\,\mathrm{Pa} = 1\,\mathrm{N/m^2}$; $1\,\mathrm{bar} = 10^5\,\mathrm{Pa}$; $1\,\mathrm{atm} = 101\,325\,\mathrm{Pa}$),
- **volume** $V$ in $\mathrm{m^3}$ ($1\,\mathrm{L} = 1\,\mathrm{dm^3} = 10^{-3}\,\mathrm{m^3}$),
- **absolute temperature** $T$ in kelvins, $T/\mathrm{K} = t/^\circ\mathrm{C} + 273.15$,
- **amount of substance** $n$ in moles.

**2. The gas laws.** Historically they were discovered one by one:

- **Boyle's law:** at constant $T$ and $n$, $pV = \text{const.}$ (if we double the pressure, the volume halves),
- **Gay-Lussac's (Charles's) law:** at constant $p$ and $n$, $V/T = \text{const.}$,
- **Amontons's law:** at constant $V$ and $n$, $p/T = \text{const.}$,
- **Avogadro's law:** at constant $p$ and $T$, $V/n = \text{const.}$ (equal volumes of gases under the same conditions contain equal numbers of molecules).

**3. The ideal gas equation.** All the laws are special cases of the equation

$$pV = nRT, \qquad R = 8.314\,\mathrm{J/(mol\,K)}.$$

*Derivation:* by Boyle $V \propto 1/p$ (at constant $T$, $n$), by Charles $V \propto T$ (at constant $p$, $n$), by Avogadro $V \propto n$ (at constant $p$, $T$). Since each proportionality holds when the other two quantities are constant, $V \propto nT/p$; the proportionality coefficient $R$ is the same for all gases. The equation holds exactly for an **ideal gas**: a model in which the molecules are point-like, do not attract each other and collide elastically. Real gases obey it in the limit $p \to 0$.

Since $1\,\mathrm{J} = 1\,\mathrm{Pa\,m^3}$, we must insert the pressure in $\mathrm{Pa}$ and the volume in $\mathrm{m^3}$. It is also convenient to use $R = 8.314\,\mathrm{kPa\,L/(mol\,K)}$ (pressure in $\mathrm{kPa}$, volume in $\mathrm{L}$). For a constant amount of gas passing from state 1 to state 2,

$$\frac{p_1V_1}{T_1} = \frac{p_2V_2}{T_2}.$$

This follows directly from $pV/T = nR$, which is a constant for constant $n$.

:::premisli
In winter the gas in the meter cools to $5\,^\circ\mathrm{C}$ while the pressure stays at $101.325\,\mathrm{kPa}$. Does $1.00\,\mathrm{m^3}$ now contain more or less methane than at $15\,^\circ\mathrm{C}$, and by how much?
---
More. At constant $p$ and $V$, $n \propto 1/T$, so the amount increases by a factor of $288.15/278.15 \approx 1.036$, to about $43.8\,\mathrm{mol}$ (by approximately $3.6\,\%$). This is why the supplier converts the volume to an agreed temperature.
:::

The **molar volume** of an ideal gas at $0\,^\circ\mathrm{C}$ and $101.325\,\mathrm{kPa}$ is $V_m = RT/p \approx 22.4\,\mathrm{L/mol}$. (At the standard pressure $100\,\mathrm{kPa}$ and $0\,^\circ\mathrm{C}$ it is $22.7\,\mathrm{L/mol}$, and at $25\,^\circ\mathrm{C}$ and $101.325\,\mathrm{kPa}$ it is $24.5\,\mathrm{L/mol}$; always check which conditions the problem states.)

**4. Density and molar mass.** With $n = m/M$ and $\rho = m/V$ we obtain

$$pM = \rho RT \quad\Rightarrow\quad M = \frac{\rho RT}{p}, \qquad \rho = \frac{pM}{RT}.$$

The density of a gas is proportional to its molar mass: under the same conditions $\mathrm{CO_2}$ ($44\,\mathrm{g/mol}$) is denser than air (on average $29\,\mathrm{g/mol}$), while helium ($4\,\mathrm{g/mol}$) is less dense.

**5. Mixtures of gases and Dalton's law.** The **partial pressure** $p_i$ of component $i$ is the pressure that this component would have if it alone occupied the entire volume of the mixture at the same temperature:

$$p_i = \frac{n_iRT}{V}.$$

**Dalton's law:** let a volume $V$ at temperature $T$ contain a mixture of ideal gases that do not react with each other. Then the total pressure is the sum of the partial pressures,

$$p = p_1 + p_2 + \dots = \sum_i p_i.$$

*Proof:* $\sum_i p_i = \sum_i n_iRT/V = (\sum_i n_i)RT/V = nRT/V$, which is the pressure of the total amount $n$. From this follows the relation with the **mole fraction** $x_i = n_i/n_{\text{total}}$: dividing $p_i = n_iRT/V$ by $p = nRT/V$ gives

$$p_i = x_i\,p, \qquad \sum_i x_i = 1.$$

:::premisli
We add oxygen to a closed vessel containing nitrogen at $100\,\mathrm{kPa}$ until the total pressure rises to $150\,\mathrm{kPa}$; the temperature is the same throughout. What happens to the partial pressure of the nitrogen?
---
It stays at $100\,\mathrm{kPa}$. The partial pressure $p_i = n_iRT/V$ depends only on the amount of nitrogen, the volume and the temperature, which have not changed. The mole fraction of nitrogen has fallen to $2/3$, but the total pressure has increased: $\tfrac23 \cdot 150\,\mathrm{kPa} = 100\,\mathrm{kPa}$.
:::

For ideal gases the mole fraction equals the volume fraction: air contains about $21\,\%$ oxygen by volume, so $x(\mathrm{O_2}) \approx 0.21$.

**6. A gas collected over water.** When we collect a gas (e.g. $\mathrm{H_2}$ or $\mathrm{O_2}$) by displacing water, the vessel contains saturated water vapour as well as the gas. The measured pressure is the sum: $p = p(\text{gas}) + p(\mathrm{H_2O})$. The saturated vapour pressure of water depends only on temperature (at $25\,^\circ\mathrm{C}$ approximately $3.17\,\mathrm{kPa}$) and is read from tables.

**7. The limits of the ideal gas.** The model assumes that the molecules have no volume of their own and do not attract each other. It is good at low pressures and high temperatures. From the same assumptions the **kinetic theory** (derivation in Problem 2) calculates the pressure from the collisions of the molecules with the wall. For $N$ molecules of mass $m$ and mean square speed $\langle v^2 \rangle$ it gives $pV = \tfrac13 Nm\langle v^2 \rangle$. Comparison with $pV = nRT$ gives the average kinetic energy of a molecule $\tfrac12 m\langle v^2 \rangle = \tfrac32 k_BT$ (Boltzmann constant $k_B = R/N_A$, $N_A$ is the Avogadro constant) and the root-mean-square speed $v_\mathrm{rms} = \sqrt{3RT/M}$. Temperature is therefore a measure of the kinetic energy of the molecules. At high pressures and low temperatures (close to liquefaction) we use models of real gases, e.g. the van der Waals equation (see “More precisely”).

## Rešeni primeri

### Example 1 (easier)

A gas cylinder of volume $5.00\,\mathrm{L}$ contains nitrogen at a pressure of $200\,\mathrm{kPa}$ and a temperature of $25\,^\circ\mathrm{C}$. What are the amount and the mass of the nitrogen? The molar mass of $\mathrm{N_2}$ is $28.02\,\mathrm{g/mol}$.

**Podatki:** $V = 5.00\,\mathrm{L}$, $p = 200\,\mathrm{kPa}$, $t = 25\,^\circ\mathrm{C}$, $M(\mathrm{N_2}) = 28.02\,\mathrm{g/mol}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** the amount $n$ and the mass $m$ of the nitrogen

:::formula
$n = \dfrac{pV}{RT}$, $T = t + 273.15\,\mathrm{K}$, $m = nM$
:::

**Rešitev:**

1. Conversions, because $R$ in $\mathrm{J/(mol\,K)}$ requires pascals, cubic metres and kelvins: $p = 2.00 \cdot 10^5\,\mathrm{Pa}$, $V = 5.00 \cdot 10^{-3}\,\mathrm{m^3}$, $T = 298.15\,\mathrm{K}$.
2. $n = \dfrac{2.00 \cdot 10^5\,\mathrm{Pa} \cdot 5.00 \cdot 10^{-3}\,\mathrm{m^3}}{8.314\,\mathrm{J/(mol\,K)} \cdot 298.15\,\mathrm{K}} = \dfrac{1000\,\mathrm{J}}{2479\,\mathrm{J/mol}} \approx 0.403\,\mathrm{mol}$.
3. $m = 0.403\,\mathrm{mol} \cdot 28.02\,\mathrm{g/mol} \approx 11.3\,\mathrm{g}$.
4. Answer: the cylinder contains approximately $0.403\,\mathrm{mol}$ or $11.3\,\mathrm{g}$ of nitrogen.

### Example 2

An unknown gas has a density of $1.25\,\mathrm{g/L}$ at $0\,^\circ\mathrm{C}$ and $101.325\,\mathrm{kPa}$. Calculate its molar mass and suggest which gas it could be.

**Podatki:** $\rho = 1.25\,\mathrm{g/L}$, $t = 0\,^\circ\mathrm{C}$, $p = 101.325\,\mathrm{kPa}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** the molar mass $M$ and a possible gas

:::formula
$M = \dfrac{\rho RT}{p}$
:::

**Rešitev:**

1. Conversions to base units so that the units of $R$ work out: $\rho = 1.25\,\mathrm{g/L} = 1.25\,\mathrm{kg/m^3}$, $T = 273.15\,\mathrm{K}$, $p = 101\,325\,\mathrm{Pa}$.
2. $M = \dfrac{1.25\,\mathrm{kg/m^3} \cdot 8.314\,\mathrm{J/(mol\,K)} \cdot 273.15\,\mathrm{K}}{101\,325\,\mathrm{Pa}} \approx 0.0280\,\mathrm{kg/mol} = 28.0\,\mathrm{g/mol}$.
3. Check using the molar volume, because the conditions are exactly $0\,^\circ\mathrm{C}$ and $101.325\,\mathrm{kPa}$: $1.25\,\mathrm{g/L} \cdot 22.4\,\mathrm{L/mol} = 28.0\,\mathrm{g/mol}$.
4. $\mathrm{N_2}$, $\mathrm{CO}$ and $\mathrm{C_2H_4}$ have a molar mass of $28\,\mathrm{g/mol}$; to decide, we would also need a chemical test.
5. Answer: the molar mass of the gas is approximately $28.0\,\mathrm{g/mol}$; it could be nitrogen, carbon monoxide or ethene.

### Example 3 (harder)

We introduce $4.00\,\mathrm{g}$ of helium and $16.0\,\mathrm{g}$ of oxygen into a vessel of volume $10.0\,\mathrm{L}$ at $27\,^\circ\mathrm{C}$. Calculate the mole fractions, the partial pressures and the total pressure. How many grams of nitrogen must we then add so that the total pressure rises to $500\,\mathrm{kPa}$ at the same temperature, and what is the partial pressure of oxygen then? Molar masses: $M(\mathrm{He}) = 4.003\,\mathrm{g/mol}$, $M(\mathrm{O_2}) = 32.00\,\mathrm{g/mol}$, $M(\mathrm{N_2}) = 28.02\,\mathrm{g/mol}$.

**Podatki:** $V = 10.0\,\mathrm{L}$, $t = 27\,^\circ\mathrm{C}$, $m(\mathrm{He}) = 4.00\,\mathrm{g}$, $m(\mathrm{O_2}) = 16.0\,\mathrm{g}$, $M(\mathrm{He}) = 4.003\,\mathrm{g/mol}$, $M(\mathrm{O_2}) = 32.00\,\mathrm{g/mol}$, $M(\mathrm{N_2}) = 28.02\,\mathrm{g/mol}$, final pressure $500\,\mathrm{kPa}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** $x(\mathrm{He})$, $x(\mathrm{O_2})$, $p(\mathrm{He})$, $p(\mathrm{O_2})$, the total pressure $p$, the mass of nitrogen added and the new $p(\mathrm{O_2})$

:::formula
$n_i = m_i/M_i$, $x_i = n_i/n$, $p = \dfrac{nRT}{V}$, $p_i = x_i\,p = \dfrac{n_iRT}{V}$ (Dalton's law $p = \sum p_i$)
:::

**Rešitev:**

1. Amounts: $n(\mathrm{He}) = 4.00 / 4.003\,\mathrm{mol} \approx 0.999\,\mathrm{mol}$, $n(\mathrm{O_2}) = 16.0 / 32.00\,\mathrm{mol} = 0.500\,\mathrm{mol}$; in total $n \approx 1.499\,\mathrm{mol}$.
2. Mole fractions: $x(\mathrm{He}) = 0.9993 / 1.4993 \approx 0.667$, $x(\mathrm{O_2}) \approx 0.333$. Although there is four times as much oxygen by mass, there is twice as much helium by amount.
3. Total pressure: $T = 300.15\,\mathrm{K}$, $V = 1.00 \cdot 10^{-2}\,\mathrm{m^3}$, $p = \dfrac{1.499 \cdot 8.314 \cdot 300.15}{1.00 \cdot 10^{-2}}\,\mathrm{Pa} \approx 3.74 \cdot 10^5\,\mathrm{Pa} = 374\,\mathrm{kPa}$.
4. Partial pressures (by Dalton each is proportional to the mole fraction): $p(\mathrm{He}) = 0.667 \cdot 374\,\mathrm{kPa} \approx 249\,\mathrm{kPa}$, $p(\mathrm{O_2}) = 0.333 \cdot 374\,\mathrm{kPa} \approx 125\,\mathrm{kPa}$.
5. Check: $p(\mathrm{O_2}) = \dfrac{0.500 \cdot 8.314 \cdot 300.15}{1.00 \cdot 10^{-2}}\,\mathrm{Pa} \approx 125\,\mathrm{kPa}$ and $249 + 125 = 374\,\mathrm{kPa}$.
6. The reverse calculation: for $500\,\mathrm{kPa}$ we need a total amount of $n' = \dfrac{5.00 \cdot 10^5 \cdot 1.00 \cdot 10^{-2}}{8.314 \cdot 300.15}\,\mathrm{mol} \approx 2.00365\,\mathrm{mol}$.
7. We must add $n(\mathrm{N_2}) = 2.00365 - 1.49925 \approx 0.5044\,\mathrm{mol}$ (the amounts of helium and oxygen do not change), that is, $m = 0.5044 \cdot 28.02\,\mathrm{g} \approx 14.1\,\mathrm{g}$.
8. The partial pressure of oxygen stays at $125\,\mathrm{kPa}$, because $n(\mathrm{O_2})$, $V$ and $T$ are the same; the fraction of oxygen, however, falls to $0.500/2.0036 \approx 0.250$, and indeed $0.250 \cdot 500\,\mathrm{kPa} = 125\,\mathrm{kPa}$.
9. Answer: $x(\mathrm{He}) \approx 0.667$ and $x(\mathrm{O_2}) \approx 0.333$, the partial pressures are approximately $249\,\mathrm{kPa}$ and $125\,\mathrm{kPa}$, and the total pressure is $374\,\mathrm{kPa}$. We must add about $14.1\,\mathrm{g}$ of nitrogen; the partial pressure of oxygen stays at $125\,\mathrm{kPa}$.

### Example 4: your turn

In a party shop a cylinder of helium for balloons costs $60\,€$. The cylinder has a volume of $10.0\,\mathrm{L}$ and a pressure of $2.00 \cdot 10^4\,\mathrm{kPa}$ at $20\,^\circ\mathrm{C}$. How many balloons of $5.00\,\mathrm{L}$ each can we fill at $101\,\mathrm{kPa}$ and $25\,^\circ\mathrm{C}$ if $10.0\,\mathrm{L}$ of helium (under these conditions) remains in the cylinder? How much does the helium in one balloon cost?

**Podatki:** $V_1 = 10.0\,\mathrm{L}$, $p_1 = 2.00 \cdot 10^4\,\mathrm{kPa}$, $t_1 = 20\,^\circ\mathrm{C}$, $p_2 = 101\,\mathrm{kPa}$, $t_2 = 25\,^\circ\mathrm{C}$, balloon volume $5.00\,\mathrm{L}$, $10.0\,\mathrm{L}$ remains in the cylinder, price $60\,€$
**Iščemo:** the number of balloons and the price of helium per balloon

:::formula
$\dfrac{p_1V_1}{T_1} = \dfrac{p_2V_2}{T_2} \Rightarrow V_2 = V_1 \cdot \dfrac{p_1}{p_2} \cdot \dfrac{T_2}{T_1}$
:::

**Rešitev:**

1. Temperatures in kelvins, because the gas laws hold for absolute temperature: $T_1 = 293.15\,\mathrm{K}$, $T_2 = 298.15\,\mathrm{K}$.
2. The amount of helium does not change, so $V_2 = 10.0\,\mathrm{L} \cdot \dfrac{2.00 \cdot 10^4\,\mathrm{kPa}}{101\,\mathrm{kPa}} \cdot \dfrac{298.15\,\mathrm{K}}{293.15\,\mathrm{K}} \approx 2014\,\mathrm{L}$.
3. Subtract the helium that remains in the cylinder and calculate the number of balloons and the price per balloon yourself.

:::premisli
How many balloons do we fill, and how much does the helium in one of them cost?
---
The usable helium is $2014\,\mathrm{L} - 10\,\mathrm{L} = 2004\,\mathrm{L}$, which gives $2004 / 5.00 \approx 400.8$, that is, $400$ full balloons (we round down, because the last one would not be full). The helium in one balloon costs $60\,€ / 400 = 0.15\,€$.
:::

## Pogoste napake

- **Temperature in degrees Celsius.** In $pV = nRT$ and $p_1V_1/T_1 = p_2V_2/T_2$ we always insert kelvins. At $0\,^\circ\mathrm{C}$ we would otherwise be dividing by zero.
- **Mixing units.** $R = 8.314\,\mathrm{J/(mol\,K)}$ requires $\mathrm{Pa}$ and $\mathrm{m^3}$. If you insert $\mathrm{kPa}$ and $\mathrm{L}$, the result is correct (the factors $10^3$ and $10^{-3}$ cancel), but with $\mathrm{kPa}$ and $\mathrm{m^3}$ you are wrong by a factor of $1000$.
- **Partial pressure from the mass fraction.** $p_i = x_i\,p$ holds for the **mole** fraction, not the mass fraction. In Example 3 oxygen makes up $80\,\%$ by mass, but its partial pressure is only a third of the total.
- **22.4 L/mol under all conditions.** This value holds only at $0\,^\circ\mathrm{C}$ and $101.325\,\mathrm{kPa}$.
- **Forgotten water vapour.** For a gas collected over water, the pressure of the dry gas is smaller than the measured pressure by the vapour pressure of water.
- **An ideal gas at high pressure.** At several tens of bars or close to the boiling point, real gases can differ noticeably from $pV = nRT$.

## Povzetek

- $pV = nRT$, $R = 8.314\,\mathrm{J/(mol\,K)}$; pressure in $\mathrm{Pa}$, volume in $\mathrm{m^3}$, temperature in $\mathrm{K}$.
- For a constant amount: $p_1V_1/T_1 = p_2V_2/T_2$ (Boyle, Gay-Lussac, Amontons as special cases).
- $V_m \approx 22.4\,\mathrm{L/mol}$ at $0\,^\circ\mathrm{C}$ and $101.325\,\mathrm{kPa}$; $M = \rho RT/p$.
- Dalton's law: $p = \sum p_i$, $p_i = x_i\,p = n_iRT/V$.
- Gas over water: $p(\text{gas}) = p - p(\mathrm{H_2O})$.
- The ideal gas model holds at low pressures and high temperatures.

## Za izpit

You must be able to state:

- the gas laws (Boyle, Charles, Amontons, Avogadro) with the conditions, what is constant, and the derivation of $pV = nRT$ from them;
- the definition of an ideal gas and when a real gas approaches it;
- the definition of partial pressure, Dalton's law with its conditions and the proof of the relation $p_i = x_i\,p$;
- the derivation of $M = \rho RT/p$;
- the derivation of the kinetic theory results $pV = \tfrac13 Nm\langle v^2 \rangle$, $\tfrac12 m\langle v^2 \rangle = \tfrac32 k_BT$ and $v_\mathrm{rms} = \sqrt{3RT/M}$.

### Problem 1

A steel vessel of volume $2.00\,\mathrm{L}$ at $25\,^\circ\mathrm{C}$ contains a mixture of $0.0500\,\mathrm{mol}$ of $\mathrm{H_2}$ and $0.0200\,\mathrm{mol}$ of $\mathrm{O_2}$. We ignite the mixture, water is formed, and we cool the vessel back to $25\,^\circ\mathrm{C}$. Calculate the pressure before the reaction, the composition of the gas phase after the reaction and the final pressure. The saturated vapour pressure of water at $25\,^\circ\mathrm{C}$ is $3.17\,\mathrm{kPa}$, $R = 8.314\,\mathrm{J/(mol\,K)}$; neglect the volume of the liquid water.

**Rešitev:**

1. Before the reaction: $n = 0.0700\,\mathrm{mol}$, $T = 298.15\,\mathrm{K}$, $V = 2.00 \cdot 10^{-3}\,\mathrm{m^3}$, so $p = \dfrac{0.0700 \cdot 8.314 \cdot 298.15}{2.00 \cdot 10^{-3}}\,\mathrm{Pa} \approx 8.68 \cdot 10^4\,\mathrm{Pa} = 86.8\,\mathrm{kPa}$.
2. Reaction $\mathrm{2\,H_2 + O_2 \to 2\,H_2O}$: for $0.0500\,\mathrm{mol}$ of $\mathrm{H_2}$ we would need $0.0250\,\mathrm{mol}$ of $\mathrm{O_2}$, but we have only $0.0200\,\mathrm{mol}$, so oxygen is the limiting reactant.
3. $2 \cdot 0.0200 = 0.0400\,\mathrm{mol}$ of $\mathrm{H_2}$ is consumed; $0.0100\,\mathrm{mol}$ of $\mathrm{H_2}$ remains and $0.0400\,\mathrm{mol}$ of water is formed.
4. Does the water stay gaseous? At $25\,^\circ\mathrm{C}$, $2.00\,\mathrm{L}$ can hold at most $n = \dfrac{3170 \cdot 2.00 \cdot 10^{-3}}{8.314 \cdot 298.15}\,\mathrm{mol} \approx 2.56 \cdot 10^{-3}\,\mathrm{mol}$ of vapour. This is less than $0.0400\,\mathrm{mol}$, so most of the water condenses and the vapour is saturated: $p(\mathrm{H_2O}) = 3.17\,\mathrm{kPa}$.
5. Partial pressure of the remaining hydrogen: $p(\mathrm{H_2}) = \dfrac{0.0100 \cdot 8.314 \cdot 298.15}{2.00 \cdot 10^{-3}}\,\mathrm{Pa} \approx 1.24 \cdot 10^4\,\mathrm{Pa} = 12.4\,\mathrm{kPa}$.
6. By Dalton: $p = 12.4\,\mathrm{kPa} + 3.17\,\mathrm{kPa} \approx 15.6\,\mathrm{kPa}$.
7. Answer: before the reaction the pressure is $86.8\,\mathrm{kPa}$; after the reaction the gas phase contains $0.0100\,\mathrm{mol}$ of $\mathrm{H_2}$ and saturated water vapour, and the final pressure is about $15.6\,\mathrm{kPa}$.

### Problem 2

State the assumptions of the kinetic theory of an ideal gas and derive $pV = \tfrac13 Nm\langle v^2 \rangle$ from them. By comparison with the ideal gas equation derive the average kinetic energy of a molecule and $v_\mathrm{rms} = \sqrt{3RT/M}$. Justify whether the helium and oxygen molecules in Example 3 ($27\,^\circ\mathrm{C}$) have the same average kinetic energy and the same $v_\mathrm{rms}$; calculate both speeds ($M(\mathrm{He}) = 4.003\,\mathrm{g/mol}$, $M(\mathrm{O_2}) = 32.00\,\mathrm{g/mol}$).

**Rešitev:**

1. Assumptions: $N$ identical molecules of mass $m$ in a cube of side $L$ ($V = L^3$); the molecules are point-like and do not attract each other, collisions with the walls are elastic, collisions between molecules do not change the velocity distribution, and the directions of motion are random.
2. A molecule with velocity component $v_x$ rebounds from the wall with $-v_x$, so its momentum changes by $2mv_x$.
3. It returns to the same wall after a time $2L/v_x$, so the average force of one molecule on the wall is $\dfrac{2mv_x}{2L/v_x} = \dfrac{mv_x^2}{L}$.
4. For all the molecules the force is $Nm\langle v_x^2 \rangle/L$, and the pressure is the force per area $L^2$: $p = Nm\langle v_x^2 \rangle/V$.
5. No direction is preferred, so $\langle v_x^2 \rangle = \langle v_y^2 \rangle = \langle v_z^2 \rangle = \tfrac13\langle v^2 \rangle$ and $pV = \tfrac13 Nm\langle v^2 \rangle$.
6. With $n = N/N_A$ and $k_B = R/N_A$ the ideal gas equation reads $pV = Nk_BT$. Comparison gives $\tfrac13 m\langle v^2 \rangle = k_BT$, so $\tfrac12 m\langle v^2 \rangle = \tfrac32 k_BT$.
7. Since $mN_A = M$ and $k_BN_A = R$, $\langle v^2 \rangle = 3RT/M$ and $v_\mathrm{rms} = \sqrt{3RT/M}$.
8. The average kinetic energy depends only on $T$, so at $300.15\,\mathrm{K}$ it is the same for He and $\mathrm{O_2}$. The speeds, however, are not: $v_\mathrm{rms}(\mathrm{He}) = \sqrt{3 \cdot 8.314 \cdot 300.15/0.004003}\,\mathrm{m/s} \approx 1368\,\mathrm{m/s}$, $v_\mathrm{rms}(\mathrm{O_2}) = \sqrt{3 \cdot 8.314 \cdot 300.15/0.03200}\,\mathrm{m/s} \approx 484\,\mathrm{m/s}$; the ratio is $\sqrt{32.00/4.003} \approx 2.83$.
9. Answer: $pV = \tfrac13 Nm\langle v^2 \rangle$, $\tfrac12 m\langle v^2 \rangle = \tfrac32 k_BT$, $v_\mathrm{rms} = \sqrt{3RT/M}$; helium and oxygen have the same average kinetic energy, but the helium molecules are about $2.83$ times faster.

## Drugače: Na sliki

Picture the vessel from Example 3 as a box with two kinds of balls:

:::risba skica
opis: The closed vessel from Example 3 with 18 balls: 12 small empty circles are helium (0.999 mol, two thirds of the molecules), 6 larger filled circles are oxygen (0.500 mol, one third of the molecules). The pressures are given below the vessel: partial pressure of helium 249 kPa, partial pressure of oxygen 125 kPa, total pressure 374 kPa.
območje: 0; -16 .. 320; 154
pravokotnik: 40; 58 .. 280; 150 | ozadje
krog: 61,6; 108,6 | 3 | modra
krog: 265; 101,1 | 3 | modra
krog: 105,5; 70 | 5,5 | oranžna polno
krog: 55,1; 126,6 | 3 | modra
krog: 143,6; 110,3 | 3 | modra
krog: 182,6; 130,2 | 5,5 | oranžna polno
krog: 59,2; 71,1 | 3 | modra
krog: 219,1; 125,9 | 3 | modra
krog: 141,5; 74,1 | 5,5 | oranžna polno
krog: 169,1; 76,1 | 3 | modra
krog: 207,3; 75,1 | 3 | modra
krog: 246,7; 70,3 | 5,5 | oranžna polno
krog: 133,3; 133,1 | 3 | modra
krog: 181,1; 102,6 | 3 | modra
krog: 93,3; 100,1 | 5,5 | oranžna polno
krog: 229; 97,7 | 3 | modra
krog: 97,6; 136,4 | 3 | modra
krog: 246,4; 127,9 | 5,5 | oranžna polno
krog: 62; 42 | 3 | modra
napis: 72; 42 | helium: 0.999 mol, 2/3 of the molecules | desno
krog: 62; 26 | 5,5 | oranžna polno
napis: 72; 26 | oxygen: 0.500 mol, 1/3 of the molecules | desno
napis: 160; 8 | p(He) = 249 kPa, p(O_2) = 125 kPa
napis: 160; -8 | p = 374 kPa
:::

Pressure is caused by the collisions of the molecules with the walls. Since in an ideal gas the molecules take no notice of each other, each kind “hammers” on the walls as if it were alone. There are twice as many helium molecules, so they contribute two thirds of the pressure, although each is eight times lighter than an oxygen molecule. At the same temperature all molecules have the same average kinetic energy: the lighter ones are correspondingly faster, so on average each hammers on the wall equally hard.

## Drugače: Uporaba v stroki

**Normal cubic metres.** In industry gas flow rates are given in $\mathrm{Nm^3}$ (at $0\,^\circ\mathrm{C}$ and $101.325\,\mathrm{kPa}$); $1\,\mathrm{Nm^3}$ of an ideal gas is approximately $44.6\,\mathrm{mol}$ regardless of the type of gas, so from the measured volume flow rate we immediately obtain the molar flow rate.

**Safety of gas cylinders.** At constant volume $p \propto T$: a cylinder filled to $200\,\mathrm{bar}$ at $20\,^\circ\mathrm{C}$ has a pressure of about $200 \cdot 323/293 \approx 220\,\mathrm{bar}$ at $50\,^\circ\mathrm{C}$. Cylinders are therefore stored in the shade and far from heaters.

**Bioprocess engineering.** In a bioreactor we use the partial pressures of $\mathrm{O_2}$ and $\mathrm{CO_2}$ in the inlet and outlet gas to calculate the consumption of oxygen and the production of $\mathrm{CO_2}$; their ratio (the respiratory quotient) tells us what the cells are metabolising. In the fermentation of must we estimate from the volume of $\mathrm{CO_2}$ released how much sugar has already been converted.

**High-pressure processes and diving technology.** Ammonia synthesis takes place at $150$ to $300\,\mathrm{bar}$, where $pV = nRT$ is not sufficient and reactors are calculated with real equations of state. Mixtures for deep dives are composed so that $p(\mathrm{O_2})$ stays below about $140\,\mathrm{kPa}$; at $40\,\mathrm{m}$ (about $500\,\mathrm{kPa}$) this is $0.21 \cdot 500 = 105\,\mathrm{kPa}$ for air, but the partial pressure of nitrogen already causes narcosis, so some of the nitrogen is replaced by helium.

## Drugače: Korak za korakom s številkami

In the reaction of zinc with hydrochloric acid we collect hydrogen over water. At $25\,^\circ\mathrm{C}$ and an external pressure of $101.0\,\mathrm{kPa}$ the volume of gas collected is $250\,\mathrm{mL}$. The saturated vapour pressure of water at $25\,^\circ\mathrm{C}$ is $3.17\,\mathrm{kPa}$. How much hydrogen have we collected?

1. **Pressure of the dry hydrogen:** $p(\mathrm{H_2}) = 101.0\,\mathrm{kPa} - 3.17\,\mathrm{kPa} = 97.83\,\mathrm{kPa}$.
2. **Units:** $p = 9.783 \cdot 10^4\,\mathrm{Pa}$, $V = 2.50 \cdot 10^{-4}\,\mathrm{m^3}$, $T = 298.15\,\mathrm{K}$.
3. **The product $pV$:** $9.783 \cdot 10^4 \cdot 2.50 \cdot 10^{-4} \approx 24.46\,\mathrm{J}$.
4. **The product $RT$:** $8.314 \cdot 298.15 \approx 2479\,\mathrm{J/mol}$.
5. **Amount:** $n = 24.46 / 2479\,\mathrm{mol} \approx 9.87 \cdot 10^{-3}\,\mathrm{mol}$.
6. **Mass:** $m = 9.87 \cdot 10^{-3}\,\mathrm{mol} \cdot 2.016\,\mathrm{g/mol} \approx 0.0199\,\mathrm{g}$.
7. **Comparison:** if we did not take the water vapour into account, we would get $1.019 \cdot 10^{-2}\,\mathrm{mol}$, which is approximately $3\,\%$ too much.

## Drugače: Bolj natančno

**The kinetic theory of gases.** From the collisions of molecules with a wall (change in momentum $2mv_x$ at each collision) it follows that

$$pV = \tfrac{1}{3}Nm\langle v^2 \rangle,$$

where $N$ is the number of molecules and $\langle v^2 \rangle$ the mean square speed. Comparison with $pV = nRT = Nk_BT$ gives the average kinetic energy of a molecule $\frac{1}{2}m\langle v^2 \rangle = \frac{3}{2}k_BT$: temperature is a measure of the kinetic energy of the molecules. The root-mean-square speed is $v_{\mathrm{rms}} = \sqrt{3RT/M}$; for nitrogen at $25\,^\circ\mathrm{C}$ it is $\sqrt{3 \cdot 8.314 \cdot 298.15 / 0.02802}\,\mathrm{m/s} \approx 515\,\mathrm{m/s}$. Dalton's law follows directly: the contributions of the different kinds of molecules to the force on the wall add up.

**The van der Waals equation.** For real gases

$$\left(p + \frac{an^2}{V^2}\right)(V - nb) = nRT.$$

The term $an^2/V^2$ corrects the pressure for the attraction between molecules (it “pulls” the molecules at the wall back), and the term $nb$ subtracts the molecules' own volume. For $\mathrm{CO_2}$, $a \approx 0.364\,\mathrm{Pa\,m^6/mol^2}$ and $b \approx 4.27 \cdot 10^{-5}\,\mathrm{m^3/mol}$. For $1.00\,\mathrm{mol}$ of $\mathrm{CO_2}$ in $1.00\,\mathrm{L}$ at $300\,\mathrm{K}$ the ideal gas gives $p = 2.49\,\mathrm{MPa}$, while the van der Waals equation gives

$$p = \frac{nRT}{V - nb} - \frac{an^2}{V^2} \approx 2.61\,\mathrm{MPa} - 0.36\,\mathrm{MPa} \approx 2.24\,\mathrm{MPa},$$

which is about $10\,\%$ less.

**The compressibility factor.** We describe the deviation from ideality with $Z = pV_m/(RT)$. For an ideal gas $Z = 1$; $Z < 1$ means that attractive forces dominate, $Z > 1$ that repulsive ones do (the molecules' own volume). At very low pressure $Z \to 1$ for all gases, which is the precise meaning of the statement that “all gases behave ideally in the limit”.

## Preveri se

? How many kelvins is $25\,^\circ\mathrm{C}$?
- $248.15\,\mathrm{K}$
~ You subtracted $25$ from $273.15$ instead of adding it; a temperature above the freezing point is more than $273.15\,\mathrm{K}$.
+ $298.15\,\mathrm{K}$
- $25\,\mathrm{K}$
~ The kelvin and the degree Celsius are the same size, but their zeros are different: you have to add $273.15$.
> $T/\mathrm{K} = t/^\circ\mathrm{C} + 273.15 = 298.15$.

? At constant temperature and amount of gas we double the pressure. What happens to the volume?
- It doubles.
~ At constant temperature pressure and volume are inversely proportional; direct proportionality would hold for $p$ and $T$ at constant volume.
+ It halves.
- It stays the same.
~ The volume would stay the same only in a rigid vessel; at a higher pressure the gas is compressed, because $pV$ is constant.
> By Boyle's law $pV$ is constant, so when the pressure is doubled the volume halves.

? A mixture contains $0.30\,\mathrm{mol}$ of $\mathrm{N_2}$ and $0.10\,\mathrm{mol}$ of $\mathrm{O_2}$, and the total pressure is $200\,\mathrm{kPa}$. What is the partial pressure of oxygen?
- $100\,\mathrm{kPa}$
~ Oxygen would get half the pressure only if there were equal amounts of the two gases; oxygen makes up only a quarter of all the moles.
- $66.7\,\mathrm{kPa}$
~ You divided by the amount of nitrogen ($0.10/0.30$) instead of by the total amount $0.40\,\mathrm{mol}$.
+ $50\,\mathrm{kPa}$
> $x(\mathrm{O_2}) = 0.10/0.40 = 0.25$, $p(\mathrm{O_2}) = 0.25 \cdot 200\,\mathrm{kPa} = 50\,\mathrm{kPa}$. You get $66.7\,\mathrm{kPa}$ if you divide by the amount of nitrogen instead of by the total amount.

? What is the molar volume of an ideal gas at $0\,^\circ\mathrm{C}$ and $101.325\,\mathrm{kPa}$?
+ $22.4\,\mathrm{L/mol}$
- $24.5\,\mathrm{L/mol}$
~ This is the molar volume at $25\,^\circ\mathrm{C}$; at $0\,^\circ\mathrm{C}$ the gas is denser and takes up less space.
- $8.31\,\mathrm{L/mol}$
~ This is the numerical value of the gas constant $R$, not the molar volume; $T/p$ is still missing.
> $V_m = RT/p = 8.314 \cdot 273.15 / 101\,325\,\mathrm{m^3/mol} \approx 0.0224\,\mathrm{m^3/mol}$. $24.5\,\mathrm{L/mol}$ holds at $25\,^\circ\mathrm{C}$.

? Three identical balloons from the shop contain helium, nitrogen and carbon dioxide at the same pressure and temperature. Rank the balloons by the mass of the gas, starting with the lightest.
+ helium < nitrogen < carbon dioxide
- all three contain the same mass of gas
~ It is the amount that is equal (Avogadro's law), not the mass: the mass is $m = nM$, and the molar masses are $4$, $28$ and $44\,\mathrm{g/mol}$.
- carbon dioxide < nitrogen < helium
~ Larger molecules do not take up more space in a gas, because there is mostly empty space between the molecules; each balloon contains the same number of molecules.
> At equal $p$, $V$ and $T$ all the balloons contain the same amount of gas, $n = pV/(RT)$. The mass $m = nM$ therefore increases with molar mass: $\mathrm{He}$ ($4\,\mathrm{g/mol}$) < $\mathrm{N_2}$ ($28\,\mathrm{g/mol}$) < $\mathrm{CO_2}$ ($44\,\mathrm{g/mol}$).

:::simboli
p | gas pressure | p = \frac{nRT}{V} | Pa | 1 bar = 10⁵ Pa
V | volume of the gas | | m^3 | 1 L = 10⁻³ m³
n | amount of gas | n = \frac{pV}{RT} | mol
R | gas constant | | J/(mol K) | 8.314 J/(mol K)
T | absolute temperature | T = t + 273.15\,\mathrm{K} | K
t | temperature in degrees Celsius | | °C
p_1 | pressure in the initial state | | Pa
V_1 | volume in the initial state | | m^3
T_1 | temperature in the initial state | | K
p_2 | pressure in the final state | | Pa
V_2 | volume in the final state | | m^3
T_2 | temperature in the final state | | K
M | molar mass of the gas | M = \frac{m}{n} | g/mol | from the density of the gas: M = ρRT/p
\rho | density of the gas | \rho = \frac{m}{V} | g/L | ideal gas: ρ = pM/(RT); 1 g/L = 1 kg/m³
m | mass of the gas | m = nM | g | in kinetic theory the mass of one molecule
p_i | partial pressure of component i | p_i = x_i\,p | Pa
n_i | amount of component i | n_i = \frac{m_i}{M_i} | mol
m_i | mass of component i | | g
M_i | molar mass of component i | | g/mol
x_i | mole fraction of component i | x_i = \frac{n_i}{n} | – | the fractions add up to 1
i | label of a component of the mixture | | | runs over all the gases in the mixture
N | number of molecules | | –
v | speed of a molecule | | m/s | ⟨v²⟩ is the mean square speed
a | van der Waals constant for attraction | | Pa\,m^6/mol^2 | for CO₂ approximately 0.364
b | van der Waals constant for the molecules' own volume | | m^3/mol | for CO₂ approximately 4.27 · 10⁻⁵
:::
