---
izvirnik: 1a92d52cde1d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Try to answer this exam question:

> A pharmaceutical plant discards $20\,\mathrm{kW}$ of heat in the form of hot water at $90\,^\circ\mathrm{C}$. The cooling water is at $15\,^\circ\mathrm{C}$. Supplier A promises a device that makes $0.30\,\mathrm{kWh}$ of electricity from every $1.00\,\mathrm{kWh}$ of waste heat. Supplier B promises only $0.12\,\mathrm{kWh}$, and the device costs €$9720$. With whom do you sign the contract?

The first law does not help you: in both offers energy is conserved, and the remainder simply flows away with the cooling water. What is missing is a measure that tells us how much work it is **possible at all** to obtain from heat. That measure is entropy. With it we distinguish a good offer from an impossible one, estimate the losses in a power station and explain why water freezes and why a protein unfolds when heated. We answer the question in Example 3.

## Razlaga

### Two state functions, two different rules

**1. An old experiment, a new question.** One mole of argon in a large water bath at $298\,\mathrm{K}$ expands isothermally from $10.0$ to $1.00\,\mathrm{bar}$. Work and heat depend on the path (by the IUPAC convention they are positive when the system receives them). Now let us divide the heat by the temperature and add the bath as well. In the table $Q$ is the heat received by the gas, in $\mathrm{kJ}$; the last two columns are the entropy changes $\Delta S$ of the bath and of the gas in $\mathrm{J/K}$ (we define this quantity precisely just below the table):

| Path | $Q$ | bath | gas |
|---|---|---|---|
| one step | $2.23$ | $-7.5$ | $19.1$ |
| two steps | $3.34$ | $-11.2$ | $19.1$ |
| reversible | $5.70$ | $-19.1$ | $19.1$ |

The last column is the same everywhere, because we always calculate it along the reversible path between the same two states: $5705\,\mathrm{J}/298\,\mathrm{K} = 19.1\,\mathrm{J/K}$. Heat depends on the path, but **the reversible heat divided by the temperature depends only on the initial and final states**.

**2. The definition of entropy.** **Entropy** $S$ is a state function whose change is

$$\Delta S = \int_1^2 \frac{\delta Q_\mathrm{rev}}{T}$$

We integrate along any **reversible** path from state 1 to state 2. The unit is $\mathrm{J/K}$.

**Proof for an ideal gas.** The first law for a reversible change gives $\delta Q_\mathrm{rev} = nC_V\,\mathrm{d}T + \frac{nRT}{V}\,\mathrm{d}V$. This expression depends on the path, because $T$ also appears next to $\mathrm{d}V$. When we divide by $T$, the variables separate:

$$\Delta S = nC_V\ln\frac{T_2}{T_1} + nR\ln\frac{V_2}{V_1}$$

The result contains only initial and final values, so $S$ is a state function (we have taken $C_V$ to be constant). $\blacksquare$

**3. Where entropy differs from energy.** Add up the last two columns of the table. For the reversible path you get $0$, for two steps $+7.9\,\mathrm{J/K}$, for one step $+11.7\,\mathrm{J/K}$. The total energy of the gas, the bath and the surroundings that receive the work never changes, **but the total entropy can increase**. Let us compare the internal energy $U$ and the entropy $S$; $T$ is the temperature at which the heat is transferred:

| | $U$ | $S$ |
|---|---|---|
| state function | yes | yes |
| transfer with heat | $Q$ | $Q/T$ |
| transfer with work | $W$ | none |
| isolated system | is conserved | does not decrease |

**Theorem (second law).** For every change in a closed system that receives heat at the temperature of the surroundings $T_\mathrm{surr}$, the **Clausius inequality** holds:

$$\mathrm{d}S \ge \frac{\delta Q}{T_\mathrm{surr}}$$

The equality holds for reversible changes, the strict inequality for irreversible ones. In an isolated system $\delta Q = 0$, so $\Delta S \ge 0$. The system and its surroundings together form an isolated system:

$$\Delta S_\mathrm{tot} = \Delta S + \Delta S_\mathrm{surr} \ge 0 \qquad \Delta S_\mathrm{surr} = -\frac{Q}{T_\mathrm{surr}}$$

The expression for the surroundings holds if they are large enough for their temperature not to change. The spontaneous changes are therefore those in which the **total** entropy increases.

**4. Why heat flows to the colder body.** Let heat $q > 0$ pass from a body at $T_\mathrm{H}$ to a body at $T_\mathrm{C}$. The first loses $q/T_\mathrm{H}$ of entropy, the second gains $q/T_\mathrm{C}$. The sum $q\left(\frac{1}{T_\mathrm{C}} - \frac{1}{T_\mathrm{H}}\right)$ is positive exactly when $T_\mathrm{C} < T_\mathrm{H}$. This is the **Clausius statement** of the second law: heat does not pass of its own accord from a colder to a hotter body.

:::premisli
An ideal gas in an insulated vessel expands into a vacuum. There is no heat, so $Q/T = 0$. Does this mean that $\Delta S = 0$?
---
No. The change is irreversible, so $Q/T$ is not the entropy change. We look for a reversible path between the same two states: an isothermal expansion with $\Delta S = nR\ln(V_2/V_1) > 0$. The surroundings do not change, the total entropy increases, and the gas does not return of its own accord.
:::

**5. What entropy counts.** The Boltzmann equation $S = k_\mathrm{B}\ln\Omega$ links entropy to the number of microstates $\Omega$, that is, the arrangements of the particles that give the same macroscopic state. If the volume of a mole of ideal gas doubles at constant temperature, each of the $N_\mathrm{A}$ molecules has twice as many places: $\Omega$ increases by a factor of $2^{N_\mathrm{A}}$. Therefore, per mole, $\Delta S = k_\mathrm{B}N_\mathrm{A}\ln 2 = R\ln 2 \approx 5.76\,\mathrm{J/K}$, the same as from the definition with heat.

**6. How we calculate.** Choose a reversible path, even if the actual change is irreversible:

| Change | $\Delta S$ of the system |
|---|---|
| heating | $nC_p\ln\frac{T_2}{T_1}$ |
| phase transition | $\frac{\Delta H}{T}$ |
| ideal gas | $nC_p\ln\frac{T_2}{T_1} - nR\ln\frac{p_2}{p_1}$ |
| rev. adiabatic | $0$ |

Let the heat capacity $C_p$ be constant. The expression for heating holds at constant pressure, and the expression for a phase transition at the equilibrium temperature $T$. For an ideal gas the temperature and the pressure can change at the same time.

By the **third law**, the entropy of a perfect crystal at $0\,\mathrm{K}$ is zero. This is why tables contain absolute values $S^\circ$, from which we calculate the entropy of reaction as the sum over the products minus the sum over the reactants, each with its stoichiometric coefficient.

**Mixing and separating.** When ideal gases at the same $T$ and $p$ mix, each expands into the whole volume. Before mixing, a component with amount $x_in$ had the volume $x_iV$, so it contributes $x_inR\ln\frac{V}{x_iV} = -nR\,x_i\ln x_i$. The sum of all the contributions is

$$\Delta S_\mathrm{mix} = -nR\sum_i x_i\ln x_i$$

Here $x_i$ is the mole fraction of component $i$, and $n$ the total amount of substance. The fractions are smaller than $1$, so the sum is always positive and mixing takes place by itself. For air ($21\,\%$ oxygen, the rest treated as nitrogen) we get $4.27\,\mathrm{J/K}$ per mole. Complete separation at $298\,\mathrm{K}$ must transfer this entropy to the surroundings, which costs at least $298 \cdot 4.27\,\mathrm{J} \approx 1.27\,\mathrm{kJ}$ of work per mole of air. No device, however sophisticated, will use less for complete separation.

**Order of work in problems.** When the question is “does this happen by itself”, proceed as follows:

1. Write down the initial and final states of the system and the temperature of the surroundings.
2. Build a reversible path between the states from the steps in the table above and add up $\Delta S$.
3. From the first law determine the **actual** heat $Q$; at constant pressure this is $\Delta H$.
4. Calculate $\Delta S_\mathrm{surr} = -Q/T_\mathrm{surr}$ and add. A positive sum means a spontaneous change, zero means equilibrium, and a negative sum means that the reverse change is spontaneous.

### The heat engine: how much work we may expect

**7. The balance of the engine.** A **heat engine** repeats the same change cyclically: it receives heat $Q_\mathrm{H} > 0$ from a hot reservoir, gives $Q_\mathrm{C} < 0$ to a cold one and does work ($W < 0$). After one cycle $\Delta U = 0$, so $-W = Q_\mathrm{H} + Q_\mathrm{C}$. The **efficiency** is the work delivered per unit of heat paid for:

$$\eta = \frac{-W}{Q_\mathrm{H}} = 1 + \frac{Q_\mathrm{C}}{Q_\mathrm{H}}$$

**Theorem (Carnot).** Every engine operating between reservoirs at temperatures $T_\mathrm{H} > T_\mathrm{C}$ has

$$\eta \le 1 - \frac{T_\mathrm{C}}{T_\mathrm{H}}$$

Equality holds for all reversible engines, whatever the working substance.

**Proof.** After a whole cycle $\Delta S$ of the engine is zero, because $S$ is a state function. Only the reservoirs change: $\Delta S_\mathrm{tot} = -\frac{Q_\mathrm{H}}{T_\mathrm{H}} - \frac{Q_\mathrm{C}}{T_\mathrm{C}} \ge 0$. It follows that $\frac{Q_\mathrm{C}}{Q_\mathrm{H}} \le -\frac{T_\mathrm{C}}{T_\mathrm{H}}$. Substituting into the expression for $\eta$ gives the theorem. $\blacksquare$

If there were no cold reservoir, the total change would be $-Q_\mathrm{H}/T_\mathrm{H} < 0$. An engine that converted the heat of a single reservoir into work in a cycle is therefore impossible (the **Kelvin statement** of the second law).

**8. The Carnot cycle.** The upper limit is reached by a cycle of four reversible steps: isothermal expansion at $T_\mathrm{H}$ (A → B), adiabatic expansion (B → C), isothermal compression at $T_\mathrm{C}$ (C → D) and adiabatic compression (D → A).

:::risba graf
opis: The Carnot cycle in a p(V) diagram for one mole of a monatomic ideal gas between 600 K and 300 K. Point A is at 10 L and 4.99 bar, B at 20 L and 2.49 bar, C at 56.6 L and 0.44 bar, D at 28.3 L and 0.88 bar. Isotherms run from A to B and from C to D, steeper adiabats from B to C and from D to A. The cycle runs clockwise.
x: 0 .. 64 | 8 | V [L]
y: 0 .. 6 | 1 | p [bar]
f: 49,884/x | rdeča debelo | 10 .. 20
f: 367,55/x^1,66667 | siva debelo | 20 .. 56,569
f: 24,942/x | modra debelo | 28,284 .. 56,569
f: 231,54/x^1,66667 | siva debelo | 10 .. 28,284
točka: 10; 4,988 | A | nad
točka: 20; 2,494 | B | desno
točka: 56,569; 0,441 | C | nad
točka: 28,284; 0,882 | D | pod
napis: 17; 4 | isotherm 600 K | desno
napis: 35; 1,5 | adiabat | desno
podnapis: The Carnot cycle between 600 K and 300 K; the area of the cycle is the work delivered
:::

In step A → B the gas receives all of the heat $Q_\mathrm{H}$, and from C to D it gives out $Q_\mathrm{C}$. The adiabats exchange no heat; their job is to bring the gas to the temperature of the next reservoir. In this way heat is never transferred across a finite temperature difference and entropy is not produced anywhere.

At these temperatures $\eta = 1 - 300/600 = 0.50$. Of the $3.46\,\mathrm{kJ}$ of heat received, the cycle delivers $1.73\,\mathrm{kJ}$ of work.

**9. The price of entropy.** Compare a real engine with the best possible one for the same $Q_\mathrm{H}$. From the first law $Q_\mathrm{C} = -W - Q_\mathrm{H}$. We substitute this into $\Delta S_\mathrm{tot}$ from the proof, multiply by $T_\mathrm{C}$ and rearrange:

$$W_\mathrm{loss} = T_\mathrm{C}\,\Delta S_\mathrm{tot}$$

Here $W_\mathrm{loss}$ is the **lost work**, the difference between the maximum possible work and the work actually delivered. Every $\mathrm{J/K}$ produced costs $T_\mathrm{C}$ joules of work. Optimising a process therefore means looking for the places where entropy is produced: friction, throttling in valves, mixing and heat transfer across a large temperature difference. An engine with no losses at all, however, would run infinitely slowly, so an engineer always weighs energy against the price of the device.

In the sketch, increase the work until the total entropy change falls to zero, and watch the lost work decrease. Then press the buttons “Offer A” and “Offer B”: these are the offers from the opening question. For which one does the total entropy decrease? In Example 3 you will also check them by calculation.

:::skica toplotni-stroj/stroj
opis: An interactive sketch. An engine between water at 90 °C and cooling water at 15 °C receives 1 kWh of heat. At the start it delivers 0.12 kWh of work: 1.08 kJ/K of entropy is produced and the lost work is 0.087 kWh. The student changes the work and both temperatures. At 0.207 kWh the total entropy change is zero; above this limit it is negative, and the sketch shows that the engine is impossible.
:::

:::premisli
A power station can raise the steam temperature by $20\,\mathrm{K}$ or lower the cooling water temperature by $20\,\mathrm{K}$. Which increases the Carnot limit more?
---
Lowering $T_\mathrm{C}$. What matters is the ratio $T_\mathrm{C}/T_\mathrm{H}$, and the same $20\,\mathrm{K}$ is a larger fraction of the smaller number. At $300$ and $800\,\mathrm{K}$ the limit is $62.5\,\%$; the first measure gives $63.4\,\%$, the second $65.0\,\%$. In practice the cold temperature is set by the environment, so engineers mostly raise $T_\mathrm{H}$.
:::

**10. The reversed cycle.** A sample refrigerator uses work $W > 0$ to pump heat $Q_\mathrm{C} > 0$ out of the cold chamber. By the same proof its **coefficient of performance** $\varepsilon = Q_\mathrm{C}/W$ does not exceed $\frac{T_\mathrm{C}}{T_\mathrm{H} - T_\mathrm{C}}$. Between $253\,\mathrm{K}$ and $293\,\mathrm{K}$ this is $253/40 \approx 6.3$; since we are comparing the heat pumped with the work, a value above $1$ does not contradict the first law.

## Rešeni primeri

### Example 1: a cooling pack for blood samples

In a transport box for samples $500\,\mathrm{g}$ of ice melts at $273.15\,\mathrm{K}$. The heat comes from a room at $293.15\,\mathrm{K}$. The specific latent heat of fusion of ice is $334\,\mathrm{J/g}$. By how much do the entropies of the ice, of the room and of both together change?

**Podatki:** $m = 500\,\mathrm{g}$, $q_\mathrm{t} = 334\,\mathrm{J/g}$, $T = 273.15\,\mathrm{K}$, $T_\mathrm{surr} = 293.15\,\mathrm{K}$
**Iščemo:** $\Delta S$, $\Delta S_\mathrm{surr}$, $\Delta S_\mathrm{tot}$

:::formula
$\Delta S = \dfrac{Q}{T}$, $\quad\Delta S_\mathrm{surr} = -\dfrac{Q}{T_\mathrm{surr}}$, $\quad Q = m\,q_\mathrm{t}$
:::

**Rešitev:**

1. Heat received: $Q = 500 \cdot 334\,\mathrm{J} = 167\,000\,\mathrm{J}$.
2. The ice melts at the equilibrium temperature, so $\Delta S = \frac{167\,000}{273.15}\,\mathrm{J/K} \approx 611.4\,\mathrm{J/K}$.
3. The room gives out the same heat at a higher temperature:

$$\Delta S_\mathrm{surr} = -\frac{167\,000}{293.15}\,\mathrm{J/K} \approx -569.7\,\mathrm{J/K}$$

4. Total: $611.4\,\mathrm{J/K} - 569.7\,\mathrm{J/K} = 41.7\,\mathrm{J/K}$.
5. Answer: the entropy of the ice increases by $611\,\mathrm{J/K}$, that of the room decreases by $570\,\mathrm{J/K}$, and the total increases by $42\,\mathrm{J/K}$. Melting in a warm room is spontaneous.

### Example 2: a better alloy for a turbine

A steam turbine receives $1000\,\mathrm{MJ}$ of heat at $823\,\mathrm{K}$ and delivers $400\,\mathrm{MJ}$ of work; it is cooled at $303\,\mathrm{K}$. The temperature is limited by the creep of steel (slow stretching of a loaded metal at high temperature). How much work is being lost? How much would we gain with an alloy that withstands $873\,\mathrm{K}$, if the turbine reaches the same fraction of the Carnot limit?

**Podatki:** $Q_\mathrm{H} = 1000\,\mathrm{MJ}$, $W = -400\,\mathrm{MJ}$, $T_\mathrm{H} = 823\,\mathrm{K}$, $T_\mathrm{H}' = 873\,\mathrm{K}$, $T_\mathrm{C} = 303\,\mathrm{K}$
**Iščemo:** $W_\mathrm{loss}$, $\Delta S_\mathrm{tot}$ and the additional work with the new alloy

:::formula
$\eta_\mathrm{max} = 1 - \dfrac{T_\mathrm{C}}{T_\mathrm{H}}$, $\quad W_\mathrm{loss} = T_\mathrm{C}\,\Delta S_\mathrm{tot}$
:::

**Rešitev:**

1. Limit: $\eta_\mathrm{max} = 1 - \frac{303}{823} \approx 0.632$, so at most $632\,\mathrm{MJ}$ of work.
2. Lost work: $W_\mathrm{loss} = 632\,\mathrm{MJ} - 400\,\mathrm{MJ} = 232\,\mathrm{MJ}$.
3. A check with entropy. The heat given out is $Q_\mathrm{C} = -600\,\mathrm{MJ}$, and the product $303 \cdot 0.765\,\mathrm{MJ} \approx 232\,\mathrm{MJ}$ agrees:

$$\Delta S_\mathrm{tot} = -\frac{1000}{823}\,\mathrm{MJ/K} + \frac{600}{303}\,\mathrm{MJ/K} \approx 0.765\,\mathrm{MJ/K}$$

4. The new limit is $1 - \frac{303}{873} \approx 0.653$. The fraction of the limit stays $\frac{400}{632} \approx 0.633$, so the turbine delivers

$$0.653 \cdot 0.633 \cdot 1000\,\mathrm{MJ} \approx 413\,\mathrm{MJ}$$

5. Answer: $232\,\mathrm{MJ}$ of work is being lost; the new alloy brings about $13\,\mathrm{MJ}$ more for every $1000\,\mathrm{MJ}$ of heat, that is, a good $3\,\%$ more electricity from the same fuel.

### Example 3: which offer to sign (exam level)

Let us return to the opening question. The device would run for $6000\,\mathrm{h}$ per year, and electricity costs €$0.15$/kWh. Assume that the heat always arrives at $90\,^\circ\mathrm{C}$. Check both offers with the second law, and for the feasible one calculate the payback time and the lost work per kilowatt-hour of heat.

**Podatki:** heat flow rate $20\,\mathrm{kW}$, $T_\mathrm{H} = 363.15\,\mathrm{K}$, $T_\mathrm{C} = 288.15\,\mathrm{K}$, $\eta_A = 0.30$, $\eta_B = 0.12$, price of device B €$9720$, $6000\,\mathrm{h}$ per year, €$0.15$/kWh
**Iščemo:** the feasibility of both offers, the payback time and $W_\mathrm{loss}$

:::formula
$\Delta S_\mathrm{tot} = -\dfrac{Q_\mathrm{H}}{T_\mathrm{H}} - \dfrac{Q_\mathrm{C}}{T_\mathrm{C}} \ge 0$, $\quad Q_\mathrm{C} = -(1 - \eta)\,Q_\mathrm{H}$
:::

**Rešitev:**

1. Carnot limit: $\eta_\mathrm{max} = 1 - \frac{288.15}{363.15} \approx 0.207$. Offer A exceeds it.
2. Confirmation for A. With $Q_\mathrm{H} = 3600\,\mathrm{kJ}$ we have $Q_\mathrm{C} = -2520\,\mathrm{kJ}$. The total entropy would decrease, so the device cannot work:

$$\Delta S_\mathrm{tot} = -\frac{3600}{363.15}\,\mathrm{kJ/K} + \frac{2520}{288.15}\,\mathrm{kJ/K} \approx -1.17\,\mathrm{kJ/K}$$

3. For B $Q_\mathrm{C} = -3168\,\mathrm{kJ}$. The total entropy increases, so the second law allows it:

$$\Delta S_\mathrm{tot} = -\frac{3600}{363.15}\,\mathrm{kJ/K} + \frac{3168}{288.15}\,\mathrm{kJ/K} \approx 1.08\,\mathrm{kJ/K}$$

4. Lost work: $W_\mathrm{loss} = 288.15 \cdot 1.081\,\mathrm{kJ} \approx 311\,\mathrm{kJ}$, which is approximately $0.087\,\mathrm{kWh}$ per kilowatt-hour of heat.
5. Annual output of B: $20 \cdot 6000 \cdot 0.12 = 14\,400$ kWh, worth €$14\,400 \cdot 0.15 = 2160$.
6. Payback time: $\frac{9720}{2160} = 4.5$ years.
7. Answer: offer A violates the second law and we do not sign it, whatever the price. B is feasible, reaches $58\,\%$ of the Carnot limit and pays for itself in $4.5$ years (without maintenance and interest).

Before you sign, check a third option as well. If the plant is also buying heat for heating at €$0.08$/kWh, a kilowatt-hour of hot water is worth €$0.08$ as heat, but only €$0.12 \cdot 0.15 = 0.018$ as electricity from device B. Low-temperature heat is often best used as heat.

### Example 4: your turn – does lysozyme unfold at 25 °C?

Lysozyme is an enzyme from egg white. At $348\,\mathrm{K}$ the folded and unfolded forms are in equilibrium, and the enthalpy of unfolding there is $509\,\mathrm{kJ/mol}$. The heat capacity of the unfolded form is $6.3\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$ larger. Calculate the total entropy change for unfolding at $298\,\mathrm{K}$.

**Podatki:** $T_\mathrm{m} = 348\,\mathrm{K}$, $\Delta H(T_\mathrm{m}) = 509\,\mathrm{kJ/mol}$, $\Delta C_p = 6.3\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$ (constant), $T = 298\,\mathrm{K}$
**Iščemo:** $\Delta S_\mathrm{tot}$ per mole at $298\,\mathrm{K}$

:::formula
$\Delta S(T) = \dfrac{\Delta H(T_\mathrm{m})}{T_\mathrm{m}} + \Delta C_p\ln\dfrac{T}{T_\mathrm{m}}$

$\Delta H(T) = \Delta H(T_\mathrm{m}) + \Delta C_p(T - T_\mathrm{m})$
:::

**Rešitev:**

1. At $T_\mathrm{m}$ the transition is reversible, so

$$\Delta S(T_\mathrm{m}) = \frac{509}{348} \approx 1.4626\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$$

2. Correction to $298\,\mathrm{K}$: $6.3 \cdot \ln\frac{298}{348} \approx -0.9772$, so

$$\Delta S = 1.4626 - 0.9772 \approx 0.485\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$$

3. Enthalpy:

$$\Delta H = 509 + 6.3 \cdot (298 - 348) = 194\,\mathrm{kJ/mol}$$

4. Add the surroundings as well and decide.

:::premisli
What are $\Delta S_\mathrm{surr}$ and $\Delta S_\mathrm{tot}$? Does lysozyme unfold by itself?
---
$\Delta S_\mathrm{surr} = -\frac{194}{298} \approx -0.651\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$, in total $0.485 - 0.651 = -0.166\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$. The sum is negative, so unfolding at $25\,^\circ\mathrm{C}$ is not spontaneous, even though the entropy of the protein with its water increases.
:::

## Pogoste napake

- **“Entropy cannot decrease.”** This holds for an isolated system. Water in a freezer loses entropy because it gives it out to the surroundings at the same time. Always check the sum of the system and the surroundings.
- **$\Delta S = Q/T$ with the actual heat.** For an irreversible change the actual $Q/T_\mathrm{surr}$ tells you what happens to the surroundings, but it is too small for the system. For the system, find a substitute reversible path.
- **Degrees Celsius in the Carnot formula.** The expression $1 - 15/90 = 0.83$ is wrong, because a ratio of temperatures makes no sense on a scale with an arbitrary zero. Convert to kelvins: $0.207$.
- **Attributing an efficiency below $100\,\%$ only to friction.** Even a completely reversible engine has to give out heat, otherwise it does not get rid of the entropy it has received. Friction only moves it further from the limit.
- **Adiabatic means $\Delta S = 0$.** This is true only for a reversible adiabatic change. In a sudden adiabatic expansion the entropy of the gas increases.

## Povzetek

- **Entropy** is a state function; we calculate it along a reversible path.

$$\Delta S = \int \frac{\delta Q_\mathrm{rev}}{T}$$

- **Second law:** the entropy of an isolated system does not decrease. In a spontaneous change the total entropy increases, in a reversible one it stays the same.

$$\Delta S_\mathrm{tot} = \Delta S - \frac{Q}{T_\mathrm{surr}} \ge 0$$

- **Ideal gas:** $\Delta S = nC_V\ln\frac{T_2}{T_1} + nR\ln\frac{V_2}{V_1}$.
- **Phase transition** at the equilibrium temperature: $\Delta S = \Delta H/T$.
- **The Carnot limit** holds for every engine between two reservoirs; the temperatures are in kelvins.

$$\eta \le 1 - \frac{T_\mathrm{C}}{T_\mathrm{H}}$$

- **The lost work** of an engine is $W_\mathrm{loss} = T_\mathrm{C}\,\Delta S_\mathrm{tot}$.

## Za izpit

You must be able to state:

- the definition of entropy and the proof that it is a state function for an ideal gas;
- the second law in the Clausius, Kelvin and entropy forms;
- the Clausius inequality and when the equality holds;
- Carnot's theorem with its proof, and a description of the four steps of the Carnot cycle;
- why we calculate an irreversible change along a substitute path.

### Task 1

When a vaccine is freeze-dried, the water in the vial supercools and freezes only at $-10\,^\circ\mathrm{C}$. For $1.00\,\mathrm{mol}$ of water calculate $\Delta S$, $\Delta S_\mathrm{surr}$ and $\Delta S_\mathrm{tot}$ if the shelf is at $263.15\,\mathrm{K}$. Data: $\Delta H_\mathrm{fus}(273.15\,\mathrm{K}) = 6010\,\mathrm{J/mol}$, $C_p(\mathrm{l}) = 75.3$ and $C_p(\mathrm{s}) = 37.7\,\mathrm{J\,mol^{-1}\,K^{-1}}$.

**Rešitev:**

1. The freezing of supercooled water is irreversible. Substitute path: we heat the water to $273.15\,\mathrm{K}$, freeze it there and cool the ice.
2. Heating: $75.3 \cdot \ln\frac{273.15}{263.15}\,\mathrm{J/K} \approx 2.81\,\mathrm{J/K}$.
3. Freezing: $-\frac{6010}{273.15}\,\mathrm{J/K} \approx -22.00\,\mathrm{J/K}$.
4. Cooling the ice: $37.7 \cdot \ln\frac{263.15}{273.15}\,\mathrm{J/K} \approx -1.41\,\mathrm{J/K}$.
5. Water:

$$\Delta S = 2.81 - 22.00 - 1.41 = -20.60\,\mathrm{J/K}$$

6. Enthalpy along the same path:

$$\Delta H = 75.3 \cdot 10 - 6010 - 37.7 \cdot 10 = -5634\,\mathrm{J}$$

7. The shelf receives this heat: $\Delta S_\mathrm{surr} = \frac{5634}{263.15}\,\mathrm{J/K} \approx 21.41\,\mathrm{J/K}$.
8. We add:

$$\Delta S_\mathrm{tot} = 21.41\,\mathrm{J/K} - 20.60\,\mathrm{J/K} = 0.81\,\mathrm{J/K}$$

9. Answer: the total entropy increases by $0.81\,\mathrm{J/K}$. The freezing is spontaneous, even though the entropy of the water decreases.

### Task 2

After a batch reaction (we fill the reactor, empty it and start again) $1000\,\mathrm{kg}$ of water at $90\,^\circ\mathrm{C}$ is left; the surroundings are at $15\,^\circ\mathrm{C}$. The specific heat capacity of water is $c = 4180\,\mathrm{J\,kg^{-1}\,K^{-1}}$. Derive an expression for the maximum work obtainable from cooling the water to the temperature of the surroundings, calculate it, and explain why the Carnot formula with $T_\mathrm{H} = 363.15\,\mathrm{K}$ gives too much.

**Rešitev:**

1. We obtain the most work when $\Delta S_\mathrm{tot} = 0$. The water cools from $T_1 = 363.15\,\mathrm{K}$ to $T_0 = 288.15\,\mathrm{K}$, and its entropy changes by $-mc\ln\frac{T_1}{T_0}$.
2. The surroundings must therefore receive exactly $T_0\,mc\ln\frac{T_1}{T_0}$ of heat. The rest is work:

$$W_\mathrm{max} = mc\left[(T_1 - T_0) - T_0\ln\frac{T_1}{T_0}\right]$$

3. Heat given out by the water: $1000 \cdot 4180 \cdot 75\,\mathrm{J} = 313.5\,\mathrm{MJ}$.
4. The share for the surroundings:

$$288.15 \cdot 1000 \cdot 4180 \cdot \ln\frac{363.15}{288.15}\,\mathrm{J} \approx 278.6\,\mathrm{MJ}$$

5. What remains is work, approximately $9.7\,\mathrm{kWh}$:

$$W_\mathrm{max} = 313.5\,\mathrm{MJ} - 278.6\,\mathrm{MJ} = 34.9\,\mathrm{MJ}$$

6. Answer: we obtain at most $34.9\,\mathrm{MJ}$, that is, $11.1\,\%$ of the heat. The Carnot limit of $20.7\,\%$ holds only for the first joule; as the water cools, the hot temperature falls and every further joule is worth less.

### Task 3

(a) State Carnot's theorem precisely. (b) With an ideal gas as the working substance, derive the efficiency of the Carnot cycle without using entropy. (c) Justify whether the folding of a protein into an ordered form violates the second law.

**Rešitev:**

1. (a) No engine between reservoirs $T_\mathrm{H} > T_\mathrm{C}$ has an efficiency greater than $1 - T_\mathrm{C}/T_\mathrm{H}$. All reversible engines between the same two reservoirs reach this value, independently of the working substance.
2. (b) On the isotherms $\Delta U = 0$, so $Q_\mathrm{H} = nRT_\mathrm{H}\ln\frac{V_B}{V_A}$ and $Q_\mathrm{C} = nRT_\mathrm{C}\ln\frac{V_D}{V_C}$.
3. For the adiabats $T_\mathrm{H}V_B^{\gamma-1} = T_\mathrm{C}V_C^{\gamma-1}$ and $T_\mathrm{H}V_A^{\gamma-1} = T_\mathrm{C}V_D^{\gamma-1}$. We divide the equations and get $\frac{V_B}{V_A} = \frac{V_C}{V_D}$.
4. Therefore $\ln\frac{V_D}{V_C} = -\ln\frac{V_B}{V_A}$ and $\frac{Q_\mathrm{C}}{Q_\mathrm{H}} = -\frac{T_\mathrm{C}}{T_\mathrm{H}}$. The efficiency is $\eta = 1 + \frac{Q_\mathrm{C}}{Q_\mathrm{H}} = 1 - \frac{T_\mathrm{C}}{T_\mathrm{H}}$.
5. (c) It does not. A protein is not an isolated system. When it folds it gives out heat and so increases the entropy of the surroundings, while the water molecules near the nonpolar parts become more mobile. The only condition is $\Delta S_\mathrm{tot} > 0$.

## Drugače: Na sliki

In a $T(S)$ diagram the Carnot cycle is simply a rectangle: the isotherms are horizontal and the reversible adiabats vertical, because there $\Delta S = 0$. The reversible heat is $\int T\,\mathrm{d}S$, that is, the area under the line.

:::risba graf
opis: The Carnot cycle in a T(S) diagram is a rectangle between the entropies 1 and 6.76 J/K. The upper side is at 600 K, the lower at {c} K. The area of the rectangle is the work delivered, {5,763*(600-c):.0} J, and the area below it down to the axis is the heat that the engine gives to the cold reservoir. The efficiency is {1-c/600:.2}. In the app the cold temperature is changed with a slider.
x: 0 .. 8 | 1 | S [J/K]
y: 0 .. 800 | 100 | T [K]
drsnik: c | 50 .. 550 | 50 | 300 | cold temperature in kelvins
pravokotnik: 1; c .. 6,763; 600 | oranžna debelo
pravokotnik: 1; 0 .. 6,763; c | siva črtkano
napis: 3,9; 650 | efficiency {1-c/600:.2} | sredina
napis: 3,9; c/2 + 300 | work {5,763*(600-c):.0} J | sredina
napis: 3,9; c/2 | heat given out | sredina
podnapis: The hot temperature is 600 K, the cold one {c} K; the two areas together are the heat received.
:::

Move the lower side. The upper area grows and the lower one shrinks, but it never disappears: you would reach $\eta = 1$ only at $T_\mathrm{C} = 0\,\mathrm{K}$. The picture also shows why the working substance does not matter. Only the two heights appear in the ratio of the areas; the width $\Delta S$ cancels.

Real cycles have rounded corners. Each is inscribed in the rectangle between its highest and lowest temperatures, so its efficiency is lower.

## Drugače: Uporaba v stroki

**Power or efficiency.** A reversible engine has the highest efficiency and zero power, because without a temperature difference heat flows infinitely slowly. A simplified model of an engine with resistances to heat transfer gives, at **maximum power**, the efficiency $1 - \sqrt{T_\mathrm{C}/T_\mathrm{H}}$. For a power station between $838\,\mathrm{K}$ and $298\,\mathrm{K}$ this is $40\,\%$ instead of Carnot's $64\,\%$, which is close to actual values. The designer chooses the point where the sum of the costs of fuel and equipment is lowest.

**DNA sequences.** Bioinformaticians use the same mathematical form to measure uncertainty: $-\sum p_i\log_2 p_i$ bits per position in the sequence. If all four bases are equally frequent, we get $2$ bits; if the base is always the same, $0$. Positions with a low value are conserved and often important for protein binding.

**High-entropy alloys.** If we mix five metals in equal proportions, the entropy of mixing in the ideal approximation is $R\ln 5 \approx 13.4\,\mathrm{J\,mol^{-1}\,K^{-1}}$. At high temperature this contribution helps a single solid solution to form instead of several brittle compounds. Such alloys are also being tested for parts that work at high temperatures.

**Drug design.** When a drug occupies a binding site it loses mobility, while the water it displaces gains it. Chemists therefore make the molecule rigid in advance with rings: the less entropy it has to lose, the more strongly it can bind.

## Preveri se

? The diagram shows the reversible cycle of a smaller device for using waste heat. How much work does the device **deliver** in one cycle? Enter the answer in kJ.
:::risba graf
opis: A T(S) diagram. The rectangle has corners at entropies 2 and 5 kJ/K and at temperatures 300 and 450 K. The cycle runs clockwise.
x: 0 .. 6 | 1 | S [kJ/K]
y: 0 .. 600 | 150 | T [K]
puščica: 2; 450 -> 5; 450 | | nad | modra debelo
puščica: 5; 450 -> 5; 300 | | desno | modra debelo
puščica: 5; 300 -> 2; 300 | | pod | modra debelo
puščica: 2; 300 -> 2; 450 | | levo | modra debelo
:::
= 450 kJ | 5
~ 1350 kJ | This is all the heat received, the area under the upper side down to the axis. The device gave part of it to the cold reservoir.
~ 900 kJ | This is the heat given out, under the lower side, not the work.
~ 750 kJ | You multiplied the height by the final entropy, 5 kJ/K. What counts is the change in entropy, which is 3 kJ/K.
> The work is the area of the cycle: $(450 - 300)\,\mathrm{K} \cdot (5 - 2)\,\mathrm{kJ/K} = 450\,\mathrm{kJ}$.

? A waste incineration plant produces steam at $500\,^\circ\mathrm{C}$ and is cooled by a river at $20\,^\circ\mathrm{C}$. Estimate the maximum possible efficiency in per cent.
= 62 % | 2
~ 96 % | You used degrees Celsius. The temperatures in the ratio must be absolute.
~ 38 % | This is the ratio $T_\mathrm{C}/T_\mathrm{H}$, the fraction of the heat that the engine gives out. The efficiency is $1$ minus this ratio.
> $1 - \frac{293}{773} \approx 0.62$. The actual efficiency is noticeably lower because of irreversibility.

? Why does even an engine entirely without friction not convert all the heat it receives into work?
- Because part of the energy is lost during the cycle.
~ Energy is conserved. Part of it simply leaves the engine as heat, not as work.
- Because an engine cannot work in a cycle without friction.
~ Friction makes operation worse but is not necessary for it. A reversible cycle is frictionless.
+ Because it has to give the entropy it received with the heat to the cold reservoir.
- Because the working substance is not an ideal gas.
~ The Carnot limit holds for every working substance, including an ideal gas.
> After a cycle the entropy of the engine must be the same again. Work does not carry entropy, so the engine can only give it out with heat.

? A reversible engine gives out heat at $300\,\mathrm{K}$ and has an efficiency of $40\,\%$. At what temperature does it receive heat? Enter the answer in kelvins.
= 500 K | 1
~ 750 K | You divided $300\,\mathrm{K}$ by $0.40$. The ratio $T_\mathrm{C}/T_\mathrm{H}$ is $1 - 0.40 = 0.60$.
~ 420 K | You increased the temperature by $40\,\%$. The efficiency is a fraction of the hot temperature, not of the cold one.
> $\frac{T_\mathrm{C}}{T_\mathrm{H}} = 0.60$, so $T_\mathrm{H} = \frac{300\,\mathrm{K}}{0.60} = 500\,\mathrm{K}$.

? A drug crystallises from solution by itself. In the process the entropy of the system (solution and crystals) decreases. What follows from this?
- The second law does not hold for crystallisation.
~ It always holds, but it speaks about the total entropy of the system and the surroundings.
- Crystallisation must take in heat from the surroundings.
~ Then the entropy of the surroundings would fall and the sum would be negative too; the change would not be spontaneous.
+ Crystallisation gives out heat, and the entropy of the surroundings increases by more than the entropy of the system decreases.
- The change is reversible, because the two entropies cancel out.
~ In a spontaneous change they do not cancel: the sum is greater than zero.
> Spontaneity requires $\Delta S - Q/T_\mathrm{surr} > 0$. With $\Delta S < 0$ we must have $Q < 0$, so in that case crystallisation is exothermic.

:::simboli
S | entropy | \Delta S = \int \frac{\delta Q_\mathrm{rev}}{T} | J/K | state function
\Delta S | entropy change of the system | \Delta S = \int \frac{\delta Q_\mathrm{rev}}{T} | J/K
\Delta S_\mathrm{surr} | entropy change of the surroundings | \Delta S_\mathrm{surr} = -\frac{Q}{T_\mathrm{surr}} | J/K
\Delta S_\mathrm{tot} | total entropy change | \Delta S_\mathrm{tot} = \Delta S + \Delta S_\mathrm{surr} | J/K | never negative
\delta | small contribution that depends on the path | | | $\delta Q$ is not an exact differential
Q | heat received | | J | negative if the system gives it out
Q_\mathrm{rev} | heat received in a reversible change | | J
q | heat transferred between the bodies | | J | a positive number
q_\mathrm{t} | specific latent heat of fusion | | J/g
Q_\mathrm{H} | heat from the hot reservoir | | J | positive for an engine
Q_\mathrm{C} | heat exchanged with the cold reservoir | Q_\mathrm{C} = -W - Q_\mathrm{H} | J | negative for an engine
W | work received | | J | negative for an engine
W_\mathrm{max} | maximum possible work delivered | | J | a positive number
W_\mathrm{loss} | lost work | W_\mathrm{loss} = T_\mathrm{C}\,\Delta S_\mathrm{tot} | J
\eta, \eta_A, \eta_B | efficiency | \eta = \frac{-W}{Q_\mathrm{H}} | –
\eta_\mathrm{max} | Carnot limit of efficiency | \eta_\mathrm{max} = 1 - \frac{T_\mathrm{C}}{T_\mathrm{H}} | –
\varepsilon | coefficient of performance (refrigerator) | \varepsilon = \frac{Q_\mathrm{C}}{W} | –
T | absolute temperature | | K
T_1, T_2 | initial and final temperature | | K
T_0 | temperature of the surroundings | | K
T_\mathrm{surr} | temperature of the surroundings | | K
T_\mathrm{H}, T_\mathrm{H}' | temperature of the hot reservoir | | K
T_\mathrm{C} | temperature of the cold reservoir | | K
T_\mathrm{m} | equilibrium temperature of the folded and unfolded forms | | K
\Delta H | enthalpy change | | J | per mole in Example 4
\Delta C_p | difference between the heat capacities of the unfolded and folded forms | | kJ\,mol^{-1}\,K^{-1}
C_V, C_p | molar heat capacities | | J\,mol^{-1}\,K^{-1} | at constant volume and at constant pressure respectively
n | amount of substance | | mol
R | universal gas constant | R = k_\mathrm{B}N_\mathrm{A} | J\,mol^{-1}\,K^{-1} | $8.314$
V_1, V_2 | initial and final volume | | m^3
V | volume | | m^3
p_1, p_2 | initial and final pressure | | Pa
\Delta S_\mathrm{mix} | entropy of mixing | | J/K
x_i | mole fraction of a component | | –
i | index of the component | | –
k_\mathrm{B} | Boltzmann constant | | J/K
N_\mathrm{A} | Avogadro constant | | mol^{-1}
\Omega | number of microstates | | –
m | mass | | kg
c | specific heat capacity | | J\,kg^{-1}\,K^{-1}
p_i | fraction of a base at the chosen position | | – | only in “Use in practice”
:::

<<RACUN
vrednost: 8.314*ln(10) | 19.1
vrednost: 8.314*ln(10)-8.314*(1-0.1) | 11.7
vrednost: 8.314*ln(2) | 5.76
vrednost: 500*334/273.15 | 611.4
vrednost: 500*334/273.15-500*334/293.15 | 41.7
vrednost: 1-303/823 | 0.632
vrednost: -1000/823+600/303 | 0.765
vrednost: 400*(1-303/873)/(1-303/823) | 413.35
vrednost: 1-288.15/363.15 | 0.207
vrednost: -3600/363.15+2520/288.15 | -1.17
vrednost: -3600/363.15+3168/288.15 | 1.08
vrednost: 9720/(20*6000*0.12*0.15) | 4.5
vrednost: 509/348+6.3*ln(298/348) | 0.485
vrednost: 509/348+6.3*ln(298/348)-194/298 | -0.166
vrednost: 75.3*ln(273.15/263.15)-6010/273.15+37.7*ln(263.15/273.15) | -20.60
vrednost: 5634/263.15-20.60 | 0.81
vrednost: 4.18*(75-288.15*ln(363.15/288.15)) | 34.9
vrednost: -8.314*(0.21*ln(0.21)+0.79*ln(0.79)) | 4.27
vrednost: 8.314*ln(5) | 13.4
vrednost: 1-sqrt(298/838) | 0.40
vrednost: 1-293/773 | 0.62
resi: 1-300/x=0.4 | x | 500
>>
