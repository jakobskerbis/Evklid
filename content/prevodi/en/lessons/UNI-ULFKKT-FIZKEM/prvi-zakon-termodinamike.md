---
izvirnik: 3e6e6428c8fb
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

**A fume cupboard.** You drop a small piece of zinc into an open beaker of acid. The beaker warms up, but a little less than the same mixture would in a closed steel vessel. The chemical reaction is the same in both cases. Where does the difference go?

**A gas store.** The valve breaks off a nitrogen cylinder. The gas bursts out, the cylinder flies off like a projectile, and the valve is covered in frost, although nobody has cooled the gas. Where does the energy for the flight come from, and where the cold?

The two stories have the same structure. In both, the gas pushes the surroundings away and uses **its own** energy to do so: in the beaker hydrogen pushes back the air, in the store nitrogen accelerates the cylinder. Anyone who can keep this book of income and expenditure can determine the energy of a reaction from a measurement of heat, assess the danger of a pressure vessel and calculate the cooling of a compressor. The bookkeeping rule is the first law of thermodynamics.

## Razlaga

### A single experiment, three outcomes

**1. The experiment.** A cylinder with a piston contains $1.00\,\mathrm{mol}$ of argon, a gas used for protective atmospheres. The cylinder stands in a large water bath at $T = 298\,\mathrm{K}$; the pressure is $10.0\,\mathrm{bar}$. We treat it as an ideal gas, so $V_1 = nRT/p_1 = 2.48\,\mathrm{L}$. The gas expands to a pressure of $1.00\,\mathrm{bar}$ and a volume of $V_2 = 24.8\,\mathrm{L}$. How much work does it do in the process?

**2. Work at the boundary.** A piston of area $A$ is pushed by the surroundings with a force $p_\mathrm{ex}A$, where $p_\mathrm{ex}$ is the **external pressure**. When the piston moves outwards by $\mathrm{d}x$, it is precisely this force that the gas overcomes. The work **received by the gas** is therefore negative:

$$\delta W = -p_\mathrm{ex}\,A\,\mathrm{d}x = -p_\mathrm{ex}\,\mathrm{d}V$$

**Sign convention (IUPAC).** Work and heat are positive when the system **receives** them and negative when it gives them out. In expansion $W < 0$, in compression $W > 0$.

**3. In one step.** We lower the external pressure suddenly to $1.00\,\mathrm{bar}$ and wait. Since $p_\mathrm{ex}$ is constant throughout:

$$W = -p_\mathrm{ex}(V_2 - V_1) \approx -2.23\,\mathrm{kJ}$$

**4. In two steps.** First we set the external pressure to $4.00\,\mathrm{bar}$ and the gas expands to $6.19\,\mathrm{L}$; only then do we lower the pressure to $1.00\,\mathrm{bar}$. The two amounts of work are $-1.49\,\mathrm{kJ}$ and $-1.86\,\mathrm{kJ}$, in total $-3.34\,\mathrm{kJ}$ (the sum of the unrounded values). The start and the end are the same as before, but the gas does one and a half times as much work.

:::risba graf
opis: A p(V) diagram for one mole of argon at 298 K. The isotherm falls from the point 2.48 L and 10 bar to the point 24.8 L and 1 bar. Below it are two rectangles showing the work of expansion in two steps: the first at an external pressure of {p} bar up to a volume of {24,776/p} L, the second at 1 bar up to 24.8 L. The total work delivered by the gas is {0,1*(49,551-2,4776*p-24,776/p):.2} kJ. In the app the intermediate pressure is changed with a slider.
x: 0 .. 28 | 4 | V [L]
y: 0 .. 12 | 2 | p [bar]
drsnik: p | 1 .. 10 | 0,5 | 4 | intermediate external pressure in bars
pravokotnik: 2,4776; 0 .. 24,776/p; p | oranžna
pravokotnik: 24,776/p; 0 .. 24,776; 1 | zelena
f: 24,776/x | modra debelo | 2,4776 .. 24,776
točka: 2,4776; 10 | start | desno
točka: 24,776; 1 | end | nad
napis: 17; 7,5 | work delivered {0,1*(49,551-2,4776*p-24,776/p):.2} kJ | sredina
podnapis: The area of the rectangles is the work the gas delivers at an intermediate pressure of {p} bar.
:::

In the app, move the slider and find the intermediate pressure at which the area is largest. This is at $\sqrt{10}\,\mathrm{bar} \approx 3.2\,\mathrm{bar}$, that is, when the **ratios** of the pressures in the two steps are equal.

**5. In infinitely many steps.** Let the external pressure always be only infinitesimally smaller than the pressure of the gas. Then we may write $p_\mathrm{ex} = p = nRT/V$, and the steps merge with the isotherm:

$$W_\mathrm{rev} = -\int_{V_1}^{V_2}\frac{nRT}{V}\,\mathrm{d}V = -nRT\ln\frac{V_2}{V_1}$$

For our argon $W_\mathrm{rev} = -5.70\,\mathrm{kJ}$. A **reversible** change proceeds through nothing but equilibrium states and is reversed by an infinitesimal change in the conditions.

In the sketch, also compress the gas back along the same steps. First move the circles to find as much delivered work as possible, then add steps and compare the work for the two directions.

:::skica razsirjanje-argona/stopnice
opis: An interactive sketch. One mole of argon at 298 K expands isothermally from 10 to 1 bar, and then we compress it back along the same steps. At the start there are two steps and the intermediate pressure is 4 bar: the gas delivers 3.34 kJ and receives 11.15 kJ for the return. The student moves the intermediate pressures and adds steps. With a thousand steps both amounts of work are approximately 5.7 kJ.
:::

**Theorem.** Of all the isothermal expansions of an ideal gas from $V_1$ to $V_2$, the gas delivers the most work in the reversible one. **Proof.** Let the piston be so light that we do not count its kinetic energy. Then it moves outwards only if $p_\mathrm{ex} \le p$. For $\mathrm{d}V > 0$, therefore, $p_\mathrm{ex}\,\mathrm{d}V \le p\,\mathrm{d}V$; we add up along the path and get $-W \le nRT\ln(V_2/V_1)$. Equality holds only when $p_\mathrm{ex} = p$. $\blacksquare$

:::premisli
We let a gas into an evacuated vessel (a vacuum); everything is thermally insulated. The pressure of the gas falls to half. How much work does an ideal gas deliver, and what happens to its temperature?
---
No work, because $p_\mathrm{ex} = 0$. There is no heat either, so the energy of the gas does not change and an ideal gas keeps its temperature. A fall in pressure by itself therefore does not yet mean cooling; for that the gas has to deliver work.
:::

### From experiment to law

**6. System and state.** The **system** is the part of the world we are observing; everything else is the **surroundings**. A closed system exchanges energy with the surroundings but not matter; an isolated one exchanges nothing. A **state function** is a quantity whose change depends only on the initial and final states. Our three paths connect the same two states, yet the amounts of work are $-2.23$; $-3.34$ and $-5.70\,\mathrm{kJ}$: **work is not a state function**.

**7. The first law.** The **internal energy** $U$ is all the energy of the particles in the system: motion, intermolecular forces and chemical bonds.

**Theorem (first law).** For a closed system that is at rest as a whole there exists a state function $U$ for which in every change

$$\Delta U = Q + W$$

Here $Q$ is the **heat** received (energy transferred because of a temperature difference), and $W$ all the work received. In an isolated system $\Delta U = 0$. The law holds for reversible and irreversible changes. In older sources you will find $\Delta U = Q - W$; there $W$ is the work delivered by the system.

**8. The internal energy of an ideal gas.** There are no forces between the particles of an ideal gas, so $U$ depends only on temperature. The **molar heat capacity at constant volume** is $C_V = \frac{1}{n}\left(\frac{\partial U}{\partial T}\right)_V$. If $C_V$ is constant, then for **every** change of an ideal gas, not only at constant volume:

$$\Delta U = nC_V\,\Delta T$$

Monatomic gases have $C_V = \frac{3}{2}R$, diatomic ones at room temperature approximately $\frac{5}{2}R$. In an isothermal change, therefore, $\Delta U = 0$ and $Q = -W$: the argon paid for the work with heat from the bath.

### Enthalpy: accounts for an open beaker

Most reactions are carried out at constant air pressure. Part of the energy is then always taken by pushing back the surroundings, so we introduce a new state function.

**Definition.** **Enthalpy** is $H = U + pV$.

**Theorem.** For a closed system at constant pressure ($p = p_\mathrm{ex}$) in which the only work is pressure–volume work, $\Delta H = Q_p$. **Proof.** At constant pressure $\Delta H = \Delta U + p\Delta V$. We substitute $\Delta U = Q_p - p\Delta V$ and are left with $\Delta H = Q_p$. $\blacksquare$

At constant volume $W = 0$, so $\Delta U = Q_V$. A closed vessel measures $\Delta U$, an open beaker $\Delta H$. They are linked by the change in the amount of gas in the reaction. For the same initial and final temperatures (the gases are ideal, and we neglect the volume of solids and liquids):

$$\Delta H = \Delta U + \Delta n_\mathrm{g}RT$$

The **molar heat capacity at constant pressure** is $C_p = \frac{1}{n}\left(\frac{\partial H}{\partial T}\right)_p$. For an ideal gas $H = U + nRT$. We differentiate with respect to $T$, divide by $n$ and get **Mayer's relation** $C_p - C_V = R$.

### Adiabatic change

An **adiabatic** change is one without exchange of heat, $Q = 0$. All the work therefore shows up in the internal energy: $\Delta U = W$. A gas that expands adiabatically and delivers work cools down. This explains the frost on the valve.

**Theorem.** For a **reversible adiabatic** change of an **ideal** gas with **constant** $C_V$ we have, with $\gamma = C_p/C_V$,

$$TV^{\gamma-1} = \text{const.} \qquad pV^{\gamma} = \text{const.}$$

**Derivation.** From $\mathrm{d}U = \delta W$ it follows that $nC_V\,\mathrm{d}T = -\frac{nRT}{V}\,\mathrm{d}V$. We separate the variables: $\frac{\mathrm{d}T}{T} = -\frac{R}{C_V}\frac{\mathrm{d}V}{V}$. Since $R/C_V = \gamma - 1$, the integral gives $\ln T + (\gamma-1)\ln V = \text{const.}$ We get the second relation with $T = pV/(nR)$. If we substitute $nRT/p$ for $V$, then

$$T_2 = T_1\left(\frac{p_2}{p_1}\right)^{R/C_p}$$

For an **irreversible** adiabatic change with constant $p_\mathrm{ex}$ we must not use these relations. What remains is the balance $nC_V(T_2 - T_1) = -p_\mathrm{ex}(V_2 - V_1)$.

:::risba graf
opis: A p(V) diagram for one mole of argon. Two curves fall from the common point 2.48 L and 10 bar to a pressure of 1 bar. The isotherm at 298 K reaches 1 bar at 24.8 L, the reversible adiabat already at 9.86 L, where the temperature is 119 K. The adiabat is steeper and lies below the isotherm.
x: 0 .. 28 | 4 | V [L]
y: 0 .. 12 | 2 | p [bar]
f: 24,776/x | modra | 2,4776 .. 24,776
f: 45,364/x^1,66667 | oranžna debelo | 2,4776 .. 9,863
točka: 2,4776; 10 | 298 K | desno
točka: 24,776; 1 | 298 K | nad
točka: 9,863; 1 | 119 K | desno
napis: 9; 4 | isotherm | desno | modra
napis: 4,3; 1,6 | adiabat | sredina | oranžna
podnapis: Isothermal and reversible adiabatic expansion of argon from 10 bar to 1 bar
:::

:::premisli
Why does the adiabat reach $1\,\mathrm{bar}$ at a smaller volume than the isotherm, even though the gas expands from the same starting point in both cases?
---
On the isotherm the bath continually returns the energy that the gas gives out as work. On the adiabat there is no such heat, the gas cools to $119\,\mathrm{K}$, and a colder gas has a smaller volume at the same pressure ($V = nRT/p$).
:::

**Overview for an ideal gas with constant $C_V$:**

| Change | $W$ | $Q$ |
|---|---|---|
| isochoric | $0$ | $nC_V\Delta T$ |
| isobaric | $-p\Delta V$ | $nC_p\Delta T$ |
| isothermal | $-nRT\ln\frac{V_2}{V_1}$ | $nRT\ln\frac{V_2}{V_1}$ |
| adiabatic | $nC_V\Delta T$ | $0$ |

An isochoric change takes place at constant volume, an isobaric one at constant pressure. The expressions for the isothermal change hold if it is reversible. In all four rows $\Delta U = nC_V\Delta T$ and $\Delta H = nC_p\Delta T$.

### How to tackle a problem

1. Define the system and write down which state is the initial one and which the final one.
2. Read what is constant: volume, pressure, temperature, or none of these because the vessel is insulated.
3. Ask yourself whether the change is reversible. If the text mentions a constant external pressure or a sudden change, calculate the work with $p_\mathrm{ex}$.
4. First write down the term that is zero ($W$, $Q$ or $\Delta U$). The first law then gives the relation between the remaining two.
5. Finally, check the signs: a heated gas has $\Delta U > 0$, and a gas that pushes back the surroundings $W < 0$.

## Rešeni primeri

### Example 1: fermentation in a bioreactor

Yeast in a closed expandable bag converts glucose to ethanol and $\mathrm{CO_2}$. During an experiment at $37\,^\circ\mathrm{C}$ and a constant external pressure of $1.00\,\mathrm{bar}$ the bag swells by $1.20\,\mathrm{L}$, and the culture gives $2.30\,\mathrm{kJ}$ of heat to the thermostat. By how much do the internal energy and the enthalpy of the contents of the bag change?

**Podatki:** $p_\mathrm{ex} = 1.00\cdot10^5\,\mathrm{Pa}$, $\Delta V = 1.20\cdot10^{-3}\,\mathrm{m^3}$, $Q = -2300\,\mathrm{J}$ (heat given out), temperature $37\,^\circ\mathrm{C}$ constant
**Iščemo:** $\Delta U$, $\Delta H$

:::formula
$W = -p_\mathrm{ex}\Delta V$, $\quad\Delta U = Q + W$
:::

**Rešitev:**

1. The bag pushes back the air, so the work is negative: $W = -1.00\cdot10^5 \cdot 1.20\cdot10^{-3}\,\mathrm{J} = -120\,\mathrm{J}$.
2. First law: $\Delta U = -2300\,\mathrm{J} - 120\,\mathrm{J} = -2420\,\mathrm{J}$.
3. The pressure is constant, so $\Delta H = Q = -2300\,\mathrm{J}$.
4. Answer: the internal energy decreases by $2.42\,\mathrm{kJ}$, the enthalpy by $2.30\,\mathrm{kJ}$. The difference went into inflating the bag.

### Example 2: zinc in an open and a closed vessel

In an open beaker at $298\,\mathrm{K}$ we dissolve $5.00\,\mathrm{g}$ of zinc ($M = 65.38\,\mathrm{g/mol}$) in excess hydrochloric acid: $\mathrm{Zn + 2\,HCl \to ZnCl_2 + H_2}$. By the time the mixture has returned to its initial temperature it has given out $11.77\,\mathrm{kJ}$ of heat. How much heat would it give out in a closed steel vessel?

**Podatki:** $m = 5.00\,\mathrm{g}$, $M = 65.38\,\mathrm{g/mol}$, $T = 298\,\mathrm{K}$, $Q_p = -11.77\,\mathrm{kJ}$, per mole of zinc $1\,\mathrm{mol}$ of $\mathrm{H_2}$ gas forms
**Iščemo:** $Q_V$

:::formula
$Q_V = \Delta U = \Delta H - \Delta n_\mathrm{g}RT$, $\quad\Delta H = Q_p$
:::

**Rešitev:**

1. The amount of hydrogen equals the amount of zinc: $\Delta n_\mathrm{g} = \frac{5.00}{65.38}\,\mathrm{mol} \approx 0.0765\,\mathrm{mol}$.
2. The work in pushing back the air:

$$W = -\Delta n_\mathrm{g}RT = -0.0765 \cdot 8.314 \cdot 298\,\mathrm{J} \approx -190\,\mathrm{J}$$

3. Internal energy:

$$\Delta U = Q_p + W = -11.77\,\mathrm{kJ} - 0.19\,\mathrm{kJ} = -11.96\,\mathrm{kJ}$$

4. In the closed vessel there is no work, so $Q_V = \Delta U = -11.96\,\mathrm{kJ}$.
5. Answer: the closed vessel would give out $11.96\,\mathrm{kJ}$. The missing $0.19\,\mathrm{kJ}$ from the beaker in the introduction was used by the hydrogen to push back the air.

### Example 3: pressure test of a vessel (exam level)

A vessel with a volume of $0.200\,\mathrm{m^3}$ is tested with nitrogen at $5.00\,\mathrm{bar}$ and $300\,\mathrm{K}$. A safety engineer estimates the energy released if the vessel bursts and the gas expands adiabatically to $1.00\,\mathrm{bar}$. Calculate the final temperature and the work for (a) a reversible expansion, which gives the upper limit, and (b) an expansion against a constant pressure of $1.00\,\mathrm{bar}$.

**Podatki:** $V_1 = 0.200\,\mathrm{m^3}$, $p_1 = 5.00\cdot10^5\,\mathrm{Pa}$, $T_1 = 300\,\mathrm{K}$, $p_2 = p_\mathrm{ex} = 1.00\cdot10^5\,\mathrm{Pa}$, ideal gas, $C_V = \frac{5}{2}R$, $C_p = \frac{7}{2}R$
**Iščemo:** $T_2$ and $W$ in both cases

:::formula
In both cases: $Q = 0$, $W = \Delta U = nC_V(T_2 - T_1)$

(a) $T_2 = T_1\left(\dfrac{p_2}{p_1}\right)^{R/C_p}$

(b) $nC_V(T_2 - T_1) = -p_\mathrm{ex}(V_2 - V_1)$
:::

**Rešitev:**

1. Instead of $n$ we calculate the product $nR = \frac{p_1V_1}{T_1}$:

$$nR = \frac{5.00\cdot10^5 \cdot 0.200}{300}\,\mathrm{J/K} \approx 333.3\,\mathrm{J/K}$$

2. (a) The exponent is $\frac{R}{C_p} = \frac{2}{7}$: $T_2 = 300\,\mathrm{K}\cdot 0.200^{2/7} \approx 189.4\,\mathrm{K}$.
3. The work equals the change in internal energy:

$$W_a = \frac{5}{2} \cdot 333.3 \cdot (189.4 - 300)\,\mathrm{J} \approx -92.2\,\mathrm{kJ}$$

4. (b) We substitute $V = nRT/p$ into the balance and cancel $nR$:

$$\frac{5}{2}(T_2 - T_1) = -\left(T_2 - T_1\frac{p_2}{p_1}\right)$$

5. We collect the terms in $T_2$: $\frac{7}{2}T_2 = \left(\frac{5}{2} + 0.200\right)T_1$, so $T_2 = \frac{2.7}{3.5}\cdot 300\,\mathrm{K} \approx 231.43\,\mathrm{K}$.
6. We calculate the work from the same relation:

$$W_b = \frac{5}{2} \cdot 333.3 \cdot (231.43 - 300)\,\mathrm{J} \approx -57.1\,\mathrm{kJ}$$

7. Answer: (a) $189\,\mathrm{K}$ and at most $92\,\mathrm{kJ}$ of work delivered, (b) $231\,\mathrm{K}$ and $57\,\mathrm{kJ}$. The upper limit corresponds to approximately $20\,\mathrm{g}$ of TNT, so vessels are preferably tested with water: it hardly compresses and does very little work on bursting.

### Example 4: your turn – air for coating tablets

A compressor in a pharmaceutical plant supplies air for spraying the coating onto tablets. For every $10.0\,\mathrm{mol}$ of air it compresses it isothermally and reversibly at $295\,\mathrm{K}$ from $1.00$ to $7.00\,\mathrm{bar}$. How much heat must the cooling water remove?

**Podatki:** $n = 10.0\,\mathrm{mol}$, $T = 295\,\mathrm{K}$, $p_1 = 1.00\,\mathrm{bar}$, $p_2 = 7.00\,\mathrm{bar}$, ideal gas, we consider only the compression
**Iščemo:** $Q$

:::formula
$W = -nRT\ln\dfrac{V_2}{V_1} = nRT\ln\dfrac{p_2}{p_1}$, $\quad\Delta U = 0$
:::

**Rešitev:**

1. At constant temperature $V_2/V_1 = p_1/p_2$, so the fraction in the logarithm is inverted.
2. $nRT = 10.0 \cdot 8.314 \cdot 295\,\mathrm{J} \approx 24.53\,\mathrm{kJ}$.
3. Calculate the work and, from the first law, the heat.

:::premisli
What are $W$ and $Q$, and what are their signs?
---
$W = 24.53\,\mathrm{kJ} \cdot \ln 7.00 \approx +47.7\,\mathrm{kJ}$ (the gas receives work). Since $\Delta U = 0$, we have $Q = -47.7\,\mathrm{kJ}$: the cooling water must remove $47.7\,\mathrm{kJ}$, exactly as much as the compressor put in.
:::

## Pogoste napake

- **The pressure of the gas instead of the external pressure.** For a sudden expansion some people calculate $W = -\int p\,\mathrm{d}V$ with the pressure of the gas, because “that is the pressure in the cylinder”. Work at the boundary is determined by the force of the surroundings, that is, by $p_\mathrm{ex}$. You may swap the two pressures only for a reversible change.
- **Adiabatic means the same as isothermal.** The conclusion “no heat, so the temperature does not change” is wrong: work changes the temperature too. On an adiabat $Q = 0$, on an isotherm of an ideal gas $\Delta U = 0$.
- **$pV^\gamma$ for every adiabatic change.** The relation is derived with $p_\mathrm{ex} = p$. For expansion against a constant pressure use the energy balance (Example 3b), otherwise you get too low a temperature.
- **The wrong sign of work.** Anyone who writes $W = +p_\mathrm{ex}\Delta V$ and adds it to $Q$ is mixing two conventions. Check with the question: did the system receive energy? Expansion gives it out, hence the minus.
- **$\Delta U = nC_V\Delta T$ only at constant volume.** For an ideal gas the relation always holds, because $U$ depends only on $T$. It is $Q = nC_V\Delta T$ that is tied to constant volume.

## Povzetek

- **First law:** the change in the internal energy of a closed system is the sum of the heat received and the work received.

$$\Delta U = Q + W$$

- **Work** in expansion is determined by the external pressure: $\delta W = -p_\mathrm{ex}\,\mathrm{d}V$. Of the isothermal expansions between the same two states, an ideal gas delivers the most work in the reversible one.
- $U$ and $H$ are **state functions**; $Q$ and $W$ depend on the path.
- **A closed vessel** measures $Q_V = \Delta U$, **an open beaker** $Q_p = \Delta H$.

$$\Delta H = \Delta U + \Delta n_\mathrm{g}RT$$

- **Ideal gas:** $\Delta U = nC_V\Delta T$ and $\Delta H = nC_p\Delta T$ for every change; $C_p - C_V = R$.
- **Isothermal:** $\Delta U = 0$, $Q = -W$.
- **Adiabatic:** $Q = 0$, $\Delta U = W$; $pV^\gamma$ is constant only in a reversible change.

## Za izpit

You must be able to state:

- the first law with the sign convention, and the difference between a state function and a quantity that depends on the path;
- the definition of a reversible change and the proof that the isothermal work delivered is then greatest;
- the definition of enthalpy, the proof of $\Delta H = Q_p$ and its conditions;
- the derivations of Mayer's relation and of the equation of a reversible adiabat;
- why the equations of the adiabat do not hold for an irreversible expansion.

### Problem 1

One mole of a monatomic ideal gas ($C_V = \frac{3}{2}R$) goes through a reversible cycle. From state A ($300\,\mathrm{K}$; $1.00\,\mathrm{bar}$) we heat it isochorically to B ($600\,\mathrm{K}$), then expand it isothermally to C ($1.00\,\mathrm{bar}$) and cool it isobarically back to A. For each stage determine $Q$, $W$, $\Delta U$ and $\Delta H$. How much work does the gas deliver in one cycle?

**Rešitev:**

1. **A → B.** $W = 0$. $\Delta U = Q = \frac{3}{2} \cdot 8.314 \cdot 300\,\mathrm{J} \approx 3741\,\mathrm{J}$, $\Delta H = \frac{5}{2} \cdot 8.314 \cdot 300\,\mathrm{J} \approx 6236\,\mathrm{J}$. The pressure doubles to $2.00\,\mathrm{bar}$.
2. **B → C.** $\Delta U = \Delta H = 0$. The pressure falls to half, the volume doubles: $W = -8.314 \cdot 600 \cdot \ln 2\,\mathrm{J} \approx -3458\,\mathrm{J}$, $Q = +3458\,\mathrm{J}$.
3. **C → A.** $Q = \Delta H = -6236\,\mathrm{J}$, $\Delta U = -3741\,\mathrm{J}$. We compress the gas, so it receives work:

$$W = -p\Delta V = -nR\Delta T = 8.314 \cdot 300\,\mathrm{J} \approx 2494\,\mathrm{J}$$

4. **Check.** The sum of the $\Delta U$ values and the sum of the $\Delta H$ values are zero, as they must be for state functions. We also add up all the work and all the heat; because of rounding their magnitudes differ by $1\,\mathrm{J}$:

$$W = -3458\,\mathrm{J} + 2494\,\mathrm{J} = -964\,\mathrm{J}$$

$$Q = 3741\,\mathrm{J} + 3458\,\mathrm{J} - 6236\,\mathrm{J} = 963\,\mathrm{J}$$

5. Answer: in one cycle the gas delivers approximately $964\,\mathrm{J}$ of work and receives the same net amount of heat.

### Problem 2

Compressed $\mathrm{CO_2}$ is used in the extraction of active substances from plants. One mole of $\mathrm{CO_2}$ at $310\,\mathrm{K}$ expands isothermally and reversibly from $0.500\,\mathrm{L}$ to $10.0\,\mathrm{L}$. The van der Waals equation applies with $a = 0.364\,\mathrm{Pa\,m^6\,mol^{-2}}$ and $b = 4.27\cdot10^{-5}\,\mathrm{m^3/mol}$, and for it $\left(\frac{\partial U}{\partial V}\right)_T = \frac{n^2a}{V^2}$. Derive an expression for the work and calculate $W$, $\Delta U$ and $Q$. Compare with an ideal gas.

**Rešitev:**

1. The pressure is $p = \frac{nRT}{V - nb} - \frac{n^2a}{V^2}$. We integrate $W = -\int p\,\mathrm{d}V$ term by term:

$$W = -nRT\ln\frac{V_2 - nb}{V_1 - nb} - n^2a\left(\frac{1}{V_2} - \frac{1}{V_1}\right)$$

2. First term: $\ln\frac{10.0 - 0.0427}{0.500 - 0.0427} \approx 3.081$, so $-8.314 \cdot 310 \cdot 3.081\,\mathrm{J} \approx -7941\,\mathrm{J}$.
3. Second term: $-0.364 \cdot (100 - 2000)\,\mathrm{J} \approx 692\,\mathrm{J}$.
4. Work: $W = -7941\,\mathrm{J} + 692\,\mathrm{J} = -7249\,\mathrm{J}$.
5. The internal energy changes by exactly the second term of the work:

$$\Delta U = \int \frac{n^2a}{V^2}\,\mathrm{d}V = -n^2a\left(\frac{1}{V_2} - \frac{1}{V_1}\right) \approx 692\,\mathrm{J}$$

6. Heat: $Q = \Delta U - W = 692\,\mathrm{J} + 7249\,\mathrm{J} = 7941\,\mathrm{J}$.
7. An ideal gas would have $\Delta U = 0$ and $W = -8.314 \cdot 310 \cdot \ln 20.0\,\mathrm{J} \approx -7721\,\mathrm{J}$.
8. Answer: $W \approx -7.25\,\mathrm{kJ}$, $\Delta U \approx 0.69\,\mathrm{kJ}$, $Q \approx 7.94\,\mathrm{kJ}$. The real gas delivers less work, because it uses part of the heat to move apart molecules that attract each other. For a real gas “isothermal” does not mean $\Delta U = 0$.

### Problem 3

A biochemist burns glucose in a bomb calorimeter (a closed steel vessel with oxygen):

$$\mathrm{C_6H_{12}O_6(s) + 6\,O_2(g) \to 6\,CO_2(g) + 6\,H_2O(l)}$$

(a) State precisely which state function the bomb measures, and prove it. (b) Derive the relation between $\Delta H$ and $\Delta U$ for a reaction involving gases. (c) Justify whether the measured value for glucose has to be corrected to obtain $\Delta H$.

**Rešitev:**

1. (a) The bomb measures $\Delta U$. The volume is constant, so the pressure–volume work is $W = -\int p_\mathrm{ex}\,\mathrm{d}V = 0$. If there is no other work, the first law gives $\Delta U = Q_V$.
2. (b) From the definition $H = U + pV$ it follows that $\Delta H = \Delta U + \Delta(pV)$. We neglect the volume of solids and liquids, and for gases we take $pV = n_\mathrm{g}RT$. For equal initial and final temperatures $\Delta H = \Delta U + \Delta n_\mathrm{g}RT$.
3. (c) Only gas counts: $\Delta n_\mathrm{g} = 6 - 6 = 0$. The water is liquid, so we do not count it.
4. Answer: for glucose $\Delta H = \Delta U$ in this approximation and no correction is needed. For fats, which use more oxygen than the $\mathrm{CO_2}$ they produce, $\Delta n_\mathrm{g} < 0$ and a correction is needed.

## Drugače: Z analogijo

Imagine a reservoir. The **water level** is the internal energy. Water flows in by **river** (heat) or falls as **rain** (work); by the same two routes it also flows out or evaporates.

- Once the water is in the reservoir, you cannot ask how much of it came from rain. In the same way there is no “stored heat” or “stored work” in a gas; only energy is stored.
- You can achieve the same change in level with a lot of rain and little river, or the other way round. That is why $\Delta U$ is determined by the start and the end, but $Q$ and $W$ by the path.
- A closed gate on the river is an adiabatic wall: the level still changes because of the rain.
- Isothermal expansion of an ideal gas is a reservoir with a constant level: as much water evaporates as flows in by river.

The comparison breaks down for temperature: you can see the level of a reservoir directly, but you cannot read the internal energy from temperature alone, because for real substances it also depends on the volume and the state of matter. Ice and water at $0\,^\circ\mathrm{C}$ have the same temperature and different internal energies.

## Drugače: Bolj natančno

**Exact and inexact differentials.** Internal energy has an exact differential, so its integral over every closed path is zero: $\oint \mathrm{d}U = 0$. This is not true of work and heat; in Problem 1 $\oint \delta W = -964\,\mathrm{J}$. That is why we write $\delta$ instead of $\mathrm{d}$ and never $\Delta Q$ or $\Delta W$.

**The difference between the heat capacities.** For any substance

$$C_p - C_V = \left[p + \left(\frac{\partial U_\mathrm{m}}{\partial V_\mathrm{m}}\right)_T\right]\left(\frac{\partial V_\mathrm{m}}{\partial T}\right)_p$$

For an ideal gas the first derivative is zero and the second $R/p$, which leaves Mayer's relation. For solids and for water near room temperature the difference is small, but for organic liquids it is not: for benzene it is about $30\,\%$ of the value of $C_p$. The expansion is small, but the first derivative is very large for liquids.

**How do we know that $U$ of an ideal gas depends only on $T$?** Joule let a gas into an evacuated vessel immersed in water and detected no change in temperature. Since $Q = 0$ and $W = 0$, he concluded that $U$ does not change with volume. More precise experiments with real gases show slight cooling: the molecules move apart and overcome attraction as they do so, which in Problem 2 is described by the term with $a$.

**Other work.** The first law includes every kind of work, including electrical work in a galvanic cell or the work of surface tension. The theorem $\Delta H = Q_p$ then no longer holds: at constant pressure $\Delta H = Q_p + W_\mathrm{other}$.

## Drugače: Uporaba v stroki

**Stability of proteins and drugs.** A differential calorimeter compares the heat received during heating by a sample and by a blank sample at constant pressure. The area of a peak in the curve is therefore the enthalpy of unfolding of a protein or of melting of a drug.

**Metal powders.** In gas atomisation a jet of argon breaks up a melt into droplets for 3D printing. In the nozzle the gas expands almost adiabatically, cools and accelerates: its internal energy and the work of pressure are converted to the kinetic energy of the jet.

**Blood analysers.** Sensitive reactions are run at $37\,^\circ\mathrm{C}$. The thermostat has to remove exactly as much heat as the reaction gives out, otherwise the temperature changes and with it the rate of the enzyme reaction.

## Preveri se

? We dissolve the same amount of a drug at constant pressure. The first time it dissolves by itself, the second time a small motor stirs the solution throughout. The initial and final states are the same. Which quantity is certainly the same in both experiments?
- the heat given out $Q$
~ Heat depends on the path: the motor supplies work to the system, so the system has to give out more heat.
- the work received $W$
~ Work depends on the path; this is precisely where the experiments differ.
+ the change in internal energy $\Delta U$
- none, because the paths are different
~ The state functions $U$ and $H$ do not depend on the path. Different paths change only $Q$ and $W$.
> $U$ is a state function. The sum $Q + W$ is the same in both experiments, although the individual terms are different.

? A gas expands isothermally from the same start to the same end in four ways. Arrange them from the least to the most work **delivered** by the gas.
1. expansion into a vacuum
2. one step against the constant final pressure
3. two steps: first against an intermediate pressure, then against the final one
4. reversible expansion
> The higher the external pressure along the path, the more work the gas delivers. In a vacuum $p_\mathrm{ex} = 0$, while in a reversible change the external pressure is always the highest possible, almost equal to the pressure of the gas.

? Nitrogen in an insulated vessel expands to $1\,\mathrm{bar}$. What happens to the final temperature if, instead of reversibly, it expands suddenly against a constant pressure of $1\,\mathrm{bar}$?
- It is the same, because in both cases $Q = 0$.
~ $Q = 0$ only tells us that $\Delta U = W$. The work is different in the two cases, so the temperature is too.
- It is lower, because a sudden expansion is faster.
~ The temperature is decided not by the speed but by the work delivered. A sudden expansion delivers less.
+ It is higher, because the gas delivers less work.
- It stays equal to the initial one, because without heat there is no change in temperature.
~ This is true only for expansion into a vacuum. Here the gas pushes back the surroundings and pays for the work with internal energy.
> In an adiabatic change $nC_V\Delta T = W$. Against a constant low pressure the gas delivers less work, so it cools less (in Example 3 to $231\,\mathrm{K}$ instead of $189\,\mathrm{K}$).

? The diagram shows the path of the gas in the piston of a dosing device: A → B → C. How much work does the gas **receive** along the whole path? Enter the answer in joules, with its sign.
:::risba graf
opis: A p(V) diagram. Point A is at 2 L and 4 bar, point B at 6 L and 4 bar, point C at 6 L and 1 bar. The path goes horizontally from A to B and then vertically down from B to C.
x: 0 .. 8 | 1 | V [L]
y: 0 .. 5 | 1 | p [bar]
puščica: 2; 4 -> 6; 4 | | nad | modra debelo
puščica: 6; 4 -> 6; 1 | | desno | modra debelo
točka: 2; 4 | A | nad
točka: 6; 4 | B | nad
točka: 6; 1 | C | desno
:::
= -1600 J | 10
~ 1600 J | The magnitude is right but the sign is not: the gas expands, so it delivers work and the work received is negative.
~ -400 J | You took the final pressure, 1 bar. During the expansion from A to B the pressure is 4 bar.
~ -1000 J | This is the area under the line segment from A to C. The path goes through B, and work depends on the path.
~ -16 J | You multiplied bars and litres without converting: 1 bar · 1 L = 100 J.
> From A to B $W = -4\cdot10^5 \cdot 4\cdot10^{-3}\,\mathrm{J} = -1600\,\mathrm{J}$; from B to C the volume does not change and there is no work.

? In a kiln at $1100\,\mathrm{K}$ we burn limestone for ceramics: $\mathrm{CaCO_3(s) \to CaO(s) + CO_2(g)}$, $\Delta H = 170.0\,\mathrm{kJ}$ per mole. What is $\Delta U$ per mole? Enter the answer in kJ to one decimal place.
= 160.9 kJ | 0.1
~ 179.1 kJ | You added the term $\Delta n_\mathrm{g}RT$. Since $\Delta H = \Delta U + \Delta n_\mathrm{g}RT$, you have to subtract it.
~ 170.0 kJ | A gas forms that pushes back the surroundings, so $\Delta U$ and $\Delta H$ are not equal.
> $\Delta n_\mathrm{g} = 1$, so $\Delta U = 170.0\,\mathrm{kJ} - 8.314\cdot10^{-3} \cdot 1100\,\mathrm{kJ} \approx 160.9\,\mathrm{kJ}$. The difference is used by $\mathrm{CO_2}$ to push back the surroundings.

:::simboli
U | internal energy | \Delta U = Q + W | J | state function
H | enthalpy | H = U + pV | J | state function
\delta | small contribution that depends on the path | | | $\delta W$, $\delta Q$; not an exact differential
\Delta U | change in internal energy | \Delta U = Q + W | J
\Delta H | change in enthalpy | \Delta H = \Delta U + \Delta(pV) | J | equal to $Q_p$ at constant pressure
Q | heat received | Q = \Delta U - W | J | negative if the system gives it out
Q_p | heat at constant pressure | Q_p = \Delta H | J
Q_V | heat at constant volume | Q_V = \Delta U | J
W | work received | \delta W = -p_\mathrm{ex}\,\mathrm{d}V | J | negative in expansion
W_\mathrm{rev} | work in a reversible isothermal change | W_\mathrm{rev} = -nRT\ln\frac{V_2}{V_1} | J
W_\mathrm{other} | work that is not pressure–volume work | | J | e.g. electrical
p | pressure of the gas | p = \frac{nRT}{V} | Pa
p_\mathrm{ex} | external pressure | | Pa | pressure of the surroundings on the piston
p_1, p_2 | initial and final pressure | | Pa
V | volume | V = \frac{nRT}{p} | m^3
V_1, V_2 | initial and final volume | | m^3
T | absolute temperature | | K
T_1, T_2 | initial and final temperature | | K
n | amount of substance | | mol
\Delta n_\mathrm{g} | change in the amount of gas in the reaction | | mol | solids and liquids are not counted
R | universal gas constant | | J\,mol^{-1}\,K^{-1} | $8.314$
C_V | molar heat capacity at constant volume | C_V = \frac{1}{n}\left(\frac{\partial U}{\partial T}\right)_V | J\,mol^{-1}\,K^{-1}
C_p | molar heat capacity at constant pressure | C_p = C_V + R | J\,mol^{-1}\,K^{-1} | relation for an ideal gas
\gamma | ratio of the heat capacities | \gamma = \frac{C_p}{C_V} | –
A | area of the piston | | m^2 | in Problem 1 the label of a state
x | displacement of the piston | | m
a | van der Waals attraction constant | | Pa\,m^6\,mol^{-2}
b | van der Waals excluded volume | | m^3/mol
U_\mathrm{m} | molar internal energy | U_\mathrm{m} = \frac{U}{n} | J/mol
V_\mathrm{m} | molar volume | V_\mathrm{m} = \frac{V}{n} | m^3/mol
:::

<<RACUN
vrednost: 8.314*298/(10*10^5)*1000 | 2.48
vrednost: -10^5*8.314*298*(1/10^5-1/10^6) | -2230
vrednost: -4*10^5*8.314*298*(1/(4*10^5)-1/10^6)-10^5*8.314*298*(1/10^5-1/(4*10^5)) | -3345
vrednost: -8.314*298*ln(10) | -5705
vrednost: 298*0.1^0.4 | 118.6
vrednost: -2300-120 | -2420
vrednost: 5.00/65.38 | 0.0765
vrednost: -5.00/65.38*8.314*298 | -189
vrednost: 300*0.2^(2/7) | 189.4
vrednost: 2.5*10^5/300*(300*0.2^(2/7)-300)/1000 | -92.2
resi: 2.5*(x-300)=-(x-300*0.2) | x | 1620/7
vrednost: 2.5*10^5/300*(1620/7-300)/1000 | -57.1
vrednost: 10*8.314*295*ln(7)/1000 | 47.7
vrednost: 1.5*8.314*300 | 3741
vrednost: 2.5*8.314*300 | 6236
vrednost: -8.314*600*ln(2)+8.314*300 | -963
vrednost: -8.314*310*ln(9.9573/0.4573)-0.364*(100-2000) | -7248
vrednost: -8.314*310*ln(20) | -7721
integral: n*R*T/(V-n*b)-n^2*a/V^2 | V | n*R*T*ln(V-n*b)+n^2*a/V
vrednost: 170-0.008314*1100 | 160.9
kemija: Zn + 2 HCl -> ZnCl2 + H2
kemija: C6H12O6 + 6 O2 -> 6 CO2 + 6 H2O
kemija: CaCO3 -> CaO + CO2
>>
