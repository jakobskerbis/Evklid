---
izvirnik: ccb9ea61b122
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

While you are playing a game, your phone is heated to about $35\,^\circ\mathrm{C}$ ($308\,\mathrm{K}$), and the air in the room is at $20\,^\circ\mathrm{C}$ ($293\,\mathrm{K}$). Could you turn this waste heat back into electricity for the battery? The first law of thermodynamics does not object, because it only requires energy to be conserved; but it does not say **in which direction** processes run by themselves. The second law says that no **heat engine** converts all the heat it receives into work: between these temperatures even an ideal one would give at most $1 - 293/308 \approx 5\,\%$, and this limit, the **Carnot efficiency**, depends only on the temperatures of the two reservoirs. The same law explains why hot coffee cools in a room and ink spreads in water, but never the reverse, and it measures this **irreversibility** with a new state function, **entropy**. The limit applies to power stations, internal combustion engines, refrigerators and heat pumps, while in chemistry entropy, together with enthalpy, decides whether a reaction takes place by itself.

## Razlaga

The second law is easiest to understand next to the first, which you already know. Both speak about the same amounts of heat and work, but they answer different questions:

| | First law | Second law |
|---|---|---|
| Question | Is energy conserved? | In which direction does the process run by itself? |
| Hot coffee cools in a room | allowed | allowed |
| Coffee heats up by itself at the expense of the colder air | allowed (energy is conserved) | forbidden |
| Heat engine | the work is the heat received minus the heat given out | part of the heat must always go to the cold reservoir, so the efficiency is never $100\,\%$ and does not exceed the Carnot efficiency |
| Key state function | internal energy | entropy $S$ |

The sections below explain the right-hand column step by step.

### The direction of processes

**1. Reversible and irreversible changes.** A change is **reversible** if an infinitesimal change in the conditions can turn it round so that both the system **and** the surroundings return to the initial state. Such changes are an idealisation: they run infinitely slowly, through nothing but equilibrium states, without friction and without heat transfer across a finite temperature difference. All real processes (friction, mixing, conduction of heat, chemical reactions, free expansion of a gas) are **irreversible**.

**2. Two classical forms of the second law.**

- **The Clausius statement:** heat does not pass by itself from a colder body to a hotter one. (A refrigerator can do this only if we supply work to it.)
- **The Kelvin–Planck statement:** it is impossible to build an engine that, in a cyclic change, receives heat from a single reservoir and converts it entirely into work.

The two forms are equivalent: from a violation of one we could build a device that violates the other. *Proof of one direction.* Suppose that engine K violates the Kelvin–Planck statement: it receives heat $Q$ from the hot reservoir and converts it entirely into work $A' = Q$. With this work we drive a refrigerator that takes $Q_2$ from the cold reservoir and gives $Q_2 + Q$ to the hot one. In total the hot reservoir receives $Q_2 + Q - Q = Q_2$, so the combined device transfers heat $Q_2$ from the cold to the hot reservoir without any work supplied, which violates the Clausius statement. You prove the other direction in Problem 2.

### Engines between two reservoirs

**3. The heat engine.** A heat engine works in a cycle. In each cycle it receives heat $Q_1$ from a hot reservoir at temperature $T_1$, gives heat $Q_2$ to a cold reservoir at $T_2$ (here $Q_1$ and $Q_2$ are positive magnitudes) and does work $A' = Q_1 - Q_2$ (the first law for a cycle). The **efficiency** is

$$\eta = \frac{A'}{Q_1} = 1 - \frac{Q_2}{Q_1}.$$

By the Kelvin–Planck statement $Q_2 > 0$, and therefore always $\eta < 1$.

**4. The Carnot cycle and the Carnot efficiency.** The Carnot cycle is a reversible cycle of an ideal gas made up of two isotherms and two adiabats: isothermal expansion at $T_1$ (the gas receives $Q_1$), adiabatic expansion to $T_2$, isothermal compression at $T_2$ (the gas gives out $Q_2$) and adiabatic compression back to $T_1$. *Derivation.* The volumes at the corners of the cycle are, in order, $V_1, V_2, V_3, V_4$. On the isotherms the internal energy of an ideal gas does not change, so $Q_1 = nRT_1\ln(V_2/V_1)$ and $Q_2 = nRT_2\ln(V_3/V_4)$. On the adiabats $TV^{\kappa-1} = \text{const.}$: $T_1V_2^{\kappa-1} = T_2V_3^{\kappa-1}$ and $T_1V_1^{\kappa-1} = T_2V_4^{\kappa-1}$. Dividing the equations gives $V_2/V_1 = V_3/V_4$, so $Q_2/Q_1 = T_2/T_1$ and

$$\eta_C = 1 - \frac{T_2}{T_1}.$$

**Carnot's theorem:** let engines X and C work between the same reservoirs at temperatures $T_1 > T_2$. If C is reversible, then $\eta_X \le \eta_C$; if both are reversible, $\eta_X = \eta_C = 1 - T_2/T_1$, whatever the working substance.

*Proof.* Suppose that $\eta_X > \eta_C$. Let the engines do the same work $A'$ in a cycle; X receives heat $Q_{1X} = A'/\eta_X$, and C receives $Q_{1C} = A'/\eta_C > Q_{1X}$. With the work of engine X we drive C in reverse, as a refrigerator. The combined device receives no work but gives heat $Q_{1C} - Q_{1X} > 0$ to the hot reservoir, which by the first law it takes from the cold one. This violates the Clausius statement, so $\eta_X \le \eta_C$. If X is reversible too, we swap the roles and also get $\eta_C \le \eta_X$. Since all reversible engines are equally good, $\eta_C$ calculated for an ideal gas holds for every working substance.

The smaller the ratio $T_2/T_1$, the higher the efficiency. The temperatures must be in kelvins.

:::premisli
An engine works between $600\,\mathrm{K}$ and $300\,\mathrm{K}$. Which increases the Carnot efficiency more: heating the hot reservoir by $100\,\mathrm{K}$ or cooling the cold one by $100\,\mathrm{K}$?
---
Cooling the cold one: $1 - 200/600 \approx 67\,\%$, whereas heating the hot one gives only $1 - 300/700 \approx 57\,\%$. The efficiency depends on the ratio $T_2/T_1$, which changes more if we change the lower temperature. In practice the cold reservoir is the surroundings (a river, the air), which we cannot cool, so power stations raise $T_1$.
:::

**5. The refrigerator and the heat pump.** If we reverse the cycle, the engine uses the supplied work $A$ to pump heat $Q_2$ out of the cold reservoir and gives $Q_1 = Q_2 + A$ to the hot one.

- **Coefficient of performance (cooling)** of a refrigerator: $\varepsilon_h = Q_2/A$, at most $\dfrac{T_2}{T_1 - T_2}$.
- **Coefficient of performance (heating)** of a heat pump: $\varepsilon_g = Q_1/A$, at most $\dfrac{T_1}{T_1 - T_2}$.

The highest values (by the same reasoning as in Carnot's theorem) are given by a reversible (reversed Carnot) cycle, for which $Q_2/Q_1 = T_2/T_1$: $\varepsilon_h = \dfrac{Q_2}{Q_1 - Q_2} = \dfrac{T_2}{T_1 - T_2}$ and $\varepsilon_g = \dfrac{Q_1}{A} = \varepsilon_h + 1$. Both coefficients can be greater than $1$: with $1\,\mathrm{kJ}$ of work we can pump more than $1\,\mathrm{kJ}$ of heat into a house.

### Entropy and its meaning

**6. Entropy.** For the Carnot cycle it follows from $Q_2/Q_1 = T_2/T_1$ that $Q_1/T_1 - Q_2/T_2 = 0$. The quantity “heat received divided by temperature” adds up to zero over a reversible cycle. This is a sign that a state function exists. **Definition:** let a system pass from equilibrium state 1 to equilibrium state 2 along a reversible path on which it receives heat $\delta Q_{\text{rev}}$ at temperature $T$. The change in **entropy** $S$ (unit $\mathrm{J/K}$) is

$$\Delta S = \int_1^2\frac{\delta Q_{\text{rev}}}{T}.$$

That the integral is the same for all reversible paths follows from the Clausius inequality (“More precisely”). Since entropy is a state function, $\Delta S$ depends only on the initial and final states. For an irreversible change we calculate it by imagining **any** reversible path between the same two states. Common examples:

- **an isothermal change** (melting, vaporisation, isothermal expansion): $\Delta S = Q/T$,
- **heating** with a constant specific heat capacity: $\delta Q_{\text{rev}} = mc\,\mathrm{d}T$, so $\Delta S = \int_{T_1}^{T_2}\dfrac{mc\,\mathrm{d}T}{T} = mc\ln\dfrac{T_2}{T_1}$ (or $nC\ln\frac{T_2}{T_1}$),
- **an ideal gas**: by the first law $\delta Q_{\text{rev}} = nC_V\,\mathrm{d}T + p\,\mathrm{d}V$ with $p = nRT/V$; dividing by $T$ and integrating gives $\Delta S = nC_V\ln\dfrac{T_2}{T_1} + nR\ln\dfrac{V_2}{V_1}$.

**7. The second law with entropy (the principle of increase of entropy).** If a system is thermally insulated, then for every change

$$\Delta S_{\text{iso}} \ge 0,$$

with equality exactly for reversible changes. *Proof (sketch).* From Carnot's theorem follows the Clausius inequality $\Delta S \ge \int_1^2\delta Q/T$; in an isolated system $\delta Q = 0$. The entropy of a system can also decrease, but only if the entropy of the surroundings increases by at least as much. The total entropy of the system and the surroundings increases in every real process. When heat $Q$ passes from a body at $T_1$ to a body at $T_2 < T_1$, we have $\Delta S = Q/T_2 - Q/T_1 > 0$, which is the Clausius statement in the language of entropy.

:::premisli
Water in a freezer freezes and its entropy decreases. Does this violate the second law?
---
No. The water is not an isolated system: the heat it gives out on freezing is pumped by the freezer, using the supplied work, into the kitchen, where the temperature is higher. The entropy of the kitchen increases by more than the entropy of the water decreases, so the total entropy increases.
:::

**8. Microscopic meaning.** Boltzmann linked entropy to the number of microstates $\Omega$ that give the same macroscopic state: $S = k_B\ln\Omega$. A disordered state (a gas spread throughout a vessel) can be realised in incomparably more ways than an ordered one (all the gas in one corner), so it is much more probable. In this sense the second law is a statistical law.

## Rešeni primeri

### Example 1 (easier)

On a test stand the engineer Maja is measuring a prototype of a heat engine. In each cycle it receives $2.0\,\mathrm{kJ}$ of heat from a hot reservoir at a temperature of $600\,\mathrm{K}$ and gives $1.4\,\mathrm{kJ}$ of heat to a cold reservoir at a temperature of $300\,\mathrm{K}$. How much work does it do in one cycle, what is its efficiency, and how does it compare with the Carnot efficiency? By how much does the entropy of the two reservoirs together change in one cycle?

**Podatki:** $T_1 = 600\,\mathrm{K}$, $T_2 = 300\,\mathrm{K}$, $Q_1 = 2.0\,\mathrm{kJ}$, $Q_2 = 1.4\,\mathrm{kJ}$
**Iščemo:** the work $A'$, the efficiency $\eta$, the Carnot efficiency $\eta_C$, the entropy change of the reservoirs $\Delta S$

:::formula
$A' = Q_1 - Q_2$, $\eta = \dfrac{A'}{Q_1}$, $\eta_C = 1 - \dfrac{T_2}{T_1}$, $\Delta S = -\dfrac{Q_1}{T_1} + \dfrac{Q_2}{T_2}$
:::

**Rešitev:**

1. After a cycle the working substance returns to its initial state, so by the first law the work is the difference of the two amounts of heat: $A' = 2.0\,\mathrm{kJ} - 1.4\,\mathrm{kJ} = 0.60\,\mathrm{kJ}$.
2. The efficiency is the fraction of the heat received that becomes work: $\eta = 0.60/2.0 = 0.30 = 30\,\%$.
3. $\eta_C = 1 - 300/600 = 0.50 = 50\,\%$. The engine therefore does not violate the second law, but it is irreversible.
4. The hot reservoir loses entropy $2000\,\mathrm{J}/600\,\mathrm{K} \approx 3.33\,\mathrm{J/K}$, the cold one gains $1400\,\mathrm{J}/300\,\mathrm{K} \approx 4.67\,\mathrm{J/K}$. After a cycle the working substance is in its initial state ($\Delta S = 0$).
5. $\Delta S = -3.33\,\mathrm{J/K} + 4.67\,\mathrm{J/K} \approx +1.33\,\mathrm{J/K}$ (calculated with the unrounded values).
6. Answer: in one cycle the engine does $0.60\,\mathrm{kJ}$ of work with an efficiency of $30\,\%$, which is less than the Carnot efficiency of $50\,\%$; in each cycle the entropy of the reservoirs increases by approximately $1.33\,\mathrm{J/K}$.

### Example 2

$0.50\,\mathrm{kg}$ of ice at $0\,^\circ\mathrm{C}$ melts, and the water formed warms to $20\,^\circ\mathrm{C}$. What is the entropy change of the water? The specific latent heat of fusion of ice is $334\,\mathrm{kJ/kg}$, the specific heat capacity of water $4186\,\mathrm{J/(kg\,K)}$.

**Podatki:** $m = 0.50\,\mathrm{kg}$, $T_0 = 273.15\,\mathrm{K}$, $T_2 = 293.15\,\mathrm{K}$, $q_t = 334\,\mathrm{kJ/kg}$, $c = 4186\,\mathrm{J/(kg\,K)}$
**Iščemo:** the entropy change $\Delta S = \Delta S_1 + \Delta S_2$

:::formula
Melting (isothermal): $\Delta S_1 = \dfrac{mq_t}{T_0}$. Heating: $\Delta S_2 = mc\ln\dfrac{T_2}{T_0}$.
:::

**Rešitev:**

1. Heat for melting: $Q_1 = 0.50\,\mathrm{kg} \cdot 334\,\mathrm{kJ/kg} = 167\,\mathrm{kJ}$.
2. Melting takes place at constant temperature, so we simply divide the heat by $T_0$: $\Delta S_1 = 167\,000\,\mathrm{J}/273.15\,\mathrm{K} \approx 611\,\mathrm{J/K}$.
3. During heating the temperature changes, so we integrate: $\Delta S_2 = 0.50 \cdot 4186 \cdot \ln(293.15/273.15)\,\mathrm{J/K} = 2093 \cdot 0.0707\,\mathrm{J/K} \approx 148\,\mathrm{J/K}$.
4. $\Delta S = 611\,\mathrm{J/K} + 148\,\mathrm{J/K} \approx 759\,\mathrm{J/K}$.
5. Answer: the entropy of the water increases by approximately $759\,\mathrm{J/K}$, most of it during melting, when the ordered crystal lattice breaks down.

### Example 3 (harder)

In a thermally insulated vessel we mix $1.0\,\mathrm{kg}$ of water at $80\,^\circ\mathrm{C}$ and $0.20\,\mathrm{kg}$ of ice at $0\,^\circ\mathrm{C}$. What is the final temperature, and by how much does the total entropy change? Neglect the heat capacity of the vessel; $c = 4186\,\mathrm{J/(kg\,K)}$, and the specific latent heat of fusion of ice is $334\,\mathrm{kJ/kg}$.

**Podatki:** $m_1 = 1.0\,\mathrm{kg}$ of water, $T_1 = 353.15\,\mathrm{K}$, $m_2 = 0.20\,\mathrm{kg}$ of ice, $T_0 = 273.15\,\mathrm{K}$, $c = 4186\,\mathrm{J/(kg\,K)}$, $q_t = 334\,\mathrm{kJ/kg}$, the system is isolated
**Iščemo:** the final temperature $T_k$ and the entropy change $\Delta S$

:::formula
$m_1c(T_1 - T_k) = m_2q_t + m_2c(T_k - T_0)$; $\Delta S = m_1c\ln\dfrac{T_k}{T_1} + \dfrac{m_2q_t}{T_0} + m_2c\ln\dfrac{T_k}{T_0}$
:::

**Rešitev:**

1. Does all the ice melt? Melting requires $m_2q_t = 0.20 \cdot 334\,\mathrm{kJ} = 66.8\,\mathrm{kJ}$, while the hot water would give out $1.0 \cdot 4186 \cdot 80\,\mathrm{J} \approx 335\,\mathrm{kJ}$ on cooling to $0\,^\circ\mathrm{C}$. All the ice melts and $T_k > T_0$.
2. The vessel is insulated, so the heat given out by the hot water goes into melting and into heating the melted water. From the heat balance equation we obtain $T_k = \dfrac{m_1cT_1 - m_2q_t + m_2cT_0}{(m_1 + m_2)c}$ and substitute: $T_k = \dfrac{4186 \cdot 353.15 - 66\,800 + 837.2 \cdot 273.15}{1.20 \cdot 4186}\,\mathrm{K} \approx 326.5\,\mathrm{K}$ ($53.4\,^\circ\mathrm{C}$).
3. The process is irreversible, but entropy is a state function, so we calculate each part along an imagined reversible path. The hot water cools: $\Delta S_1 = 4186 \cdot \ln(326.52/353.15)\,\mathrm{J/K} \approx -328.2\,\mathrm{J/K}$.
4. Melting takes place at constant $T_0$: $\Delta S_2 = 66\,800\,\mathrm{J}/273.15\,\mathrm{K} \approx 244.6\,\mathrm{J/K}$.
5. The melted water warms up: $\Delta S_3 = 0.20 \cdot 4186 \cdot \ln(326.52/273.15)\,\mathrm{J/K} \approx 149.4\,\mathrm{J/K}$.
6. Total: $\Delta S = -328.2 + 244.6 + 149.4 \approx +65.8\,\mathrm{J/K}$. The ice receives heat at a lower temperature than that at which the hot water gives it out, so its entropy increases by more than the entropy of the hot water decreases.
7. Answer: the final temperature is approximately $53\,^\circ\mathrm{C}$, and the total entropy increases by approximately $66\,\mathrm{J/K}$. Since $\Delta S > 0$ in an isolated system, the process is irreversible.

### Example 4: your turn

In winter $1.0\,\mathrm{kJ}$ of heat passes through the wall of a house from a room at $20\,^\circ\mathrm{C}$ to the outside air at $-5\,^\circ\mathrm{C}$. By how much does the total entropy of the room and the outside air change? The room and the outside air are so large that their temperatures do not change.

**Podatki:** $Q = 1.0\,\mathrm{kJ} = 1000\,\mathrm{J}$, $T_1 = 293.15\,\mathrm{K}$, $T_2 = 268.15\,\mathrm{K}$, the temperatures of the reservoirs are constant
**Iščemo:** the change in the total entropy $\Delta S$

:::formula
$\Delta S = -\dfrac{Q}{T_1} + \dfrac{Q}{T_2}$
:::

**Rešitev:**

1. We convert the temperatures to kelvins, because $\Delta S = Q/T$ holds only with the absolute temperature.
2. The room gives out heat at constant temperature, so its entropy decreases by $Q/T_1$: $\Delta S_1 = -1000\,\mathrm{J}/293.15\,\mathrm{K} \approx -3.41\,\mathrm{J/K}$.
3. Now you: calculate the entropy change of the outside air, which receives the same heat at $T_2$, and add the two changes.

:::premisli
What is the change in the total entropy, and what does its sign tell you?
---
$\Delta S_2 = 1000\,\mathrm{J}/268.15\,\mathrm{K} \approx 3.73\,\mathrm{J/K}$, in total $\Delta S \approx -3.41 + 3.73 = +0.32\,\mathrm{J/K}$. The total entropy increases, because the outside air receives the heat at a lower temperature; the passage of heat from a hotter to a colder body is irreversible.
:::

## Pogoste napake

- **Temperatures in $^\circ\mathrm{C}$ in the Carnot efficiency.** $\eta_C = 1 - T_2/T_1$ holds only with temperatures in kelvins. Between $100\,^\circ\mathrm{C}$ and $20\,^\circ\mathrm{C}$ we have $\eta_C = 1 - 293/373 \approx 21\,\%$, not $80\,\%$.
- **An efficiency of $100\,\%$.** Even an ideal engine has to give part of the heat to the cold reservoir; $\eta = 1$ would require $T_2 = 0\,\mathrm{K}$.
- **$\Delta S = Q/T$ when the temperature changes.** For heating you have to integrate: $\Delta S = mc\ln(T_2/T_1)$.
- **Entropy never decreases.** The entropy of a system can decrease (water that freezes, a refrigerator, a growing cell); it is the total entropy of the system and the surroundings that increases.
- **A coefficient of performance cannot be greater than 1.** A refrigerator pumps more heat than the work it uses; this does not contradict the first law.
- **Entropy in an irreversible change from the actual heat.** In the free expansion of a gas $Q = 0$, yet the entropy still increases; you calculate $\Delta S$ along an imagined reversible path (isothermal expansion).

## Povzetek

- Second law: by itself heat flows only from a hotter to a colder body; no cyclic engine converts all the heat from one reservoir into work.
- Heat engine: $A' = Q_1 - Q_2$, $\eta = 1 - Q_2/Q_1 \le \eta_C = 1 - T_2/T_1$.
- Refrigerator $\varepsilon_h = Q_2/A \le T_2/(T_1 - T_2)$; heat pump $\varepsilon_g = Q_1/A \le T_1/(T_1 - T_2)$.
- Entropy: $\Delta S = \int\delta Q_{\text{rev}}/T$; isothermal $Q/T$, heating $mc\ln(T_2/T_1)$; a state function.
- In an isolated system $\Delta S \ge 0$; $S = k_B\ln\Omega$.

## Za izpit

You must be able to state:

- the definition of a reversible change, and the Clausius and Kelvin–Planck statements of the second law with the proof that they are equivalent;
- the efficiency of a heat engine and the derivation of the Carnot efficiency for an ideal gas;
- Carnot's theorem with its conditions and proof;
- the highest coefficients of performance for cooling and heating, and their derivation;
- the definition of entropy, the derivation of $\Delta S$ for heating and for an ideal gas, and the principle of increase of entropy with its condition (isolated system).

### Problem 1

A reversible heat engine works between two bodies, $1.0\,\mathrm{kg}$ of water at $80\,^\circ\mathrm{C}$ and $1.0\,\mathrm{kg}$ of water at $20\,^\circ\mathrm{C}$, until their temperatures become equal. Calculate the final temperature and the maximum work the engine can do. Compare with direct mixing of the two amounts of water in an insulated vessel. $c = 4186\,\mathrm{J/(kg\,K)}$; neglect the heat capacity of the engine.

**Rešitev:**

1. We must not use the Carnot efficiency directly, because the temperatures of the bodies change during operation (at the start $\eta_C = 1 - 293.15/353.15 \approx 17\,\%$, at the end zero).
2. The engine is reversible and works in cycles, so the total entropy of the two bodies does not change: $mc\ln\dfrac{T_k}{T_1} + mc\ln\dfrac{T_k}{T_2} = 0$, so $T_k^2 = T_1T_2$.
3. $T_k = \sqrt{353.15 \cdot 293.15}\,\mathrm{K} \approx 321.75\,\mathrm{K}$ ($48.6\,^\circ\mathrm{C}$).
4. The hot body gives out $Q_1 = mc(T_1 - T_k) = 4186 \cdot 31.40\,\mathrm{J} \approx 131.4\,\mathrm{kJ}$, the cold one receives $Q_2 = mc(T_k - T_2) = 4186 \cdot 28.60\,\mathrm{J} \approx 119.7\,\mathrm{kJ}$.
5. By the first law the work is $A' = Q_1 - Q_2 \approx 11.7\,\mathrm{kJ}$, and the overall efficiency $11.7/131.4 \approx 8.9\,\%$.
6. In direct mixing there is no work, the final temperature is $50\,^\circ\mathrm{C}$, and the entropy increases by $4186 \cdot \ln(323.15/353.15) + 4186 \cdot \ln(323.15/293.15) \approx 36.2\,\mathrm{J/K}$. The unused $11.7\,\mathrm{kJ}$ stays in the water as internal energy: $2 \cdot 4186 \cdot (323.15 - 321.75)\,\mathrm{J} \approx 11.7\,\mathrm{kJ}$.
7. Answer: with a reversible engine the final temperature is $48.6\,^\circ\mathrm{C}$ and the maximum work about $11.7\,\mathrm{kJ}$; with mixing the final temperature is $50\,^\circ\mathrm{C}$, there is no work, and the entropy increases by $36\,\mathrm{J/K}$.

### Problem 2

State precisely the Clausius and Kelvin–Planck statements of the second law and prove that a violation of the Clausius statement implies a violation of the Kelvin–Planck statement. Then state Carnot's theorem precisely and justify why the Carnot efficiency, derived for an ideal gas, holds for every working substance.

**Rešitev:**

1. The Clausius statement: by itself, without any work supplied, heat does not pass from a colder body to a hotter one. The Kelvin–Planck statement: there is no engine that, in a cyclic change, receives heat from a single reservoir and converts it entirely into work.
2. Suppose that device D transfers heat $Q_2$ from the cold reservoir to the hot one without work.
3. Alongside it runs an ordinary heat engine that receives $Q_1$ from the hot reservoir, gives exactly $Q_2$ to the cold one and does work $A' = Q_1 - Q_2$.
4. In total the cold reservoir neither loses nor gains anything, the hot one loses $Q_1 - Q_2$, and this heat is converted entirely into work. The combined device takes heat from one reservoir and converts it entirely into work, which violates the Kelvin–Planck statement.
5. Carnot's theorem: between the same two reservoirs at temperatures $T_1 > T_2$ no engine has a higher efficiency than a reversible one, and all reversible engines have the same efficiency. The proof is in point 4 of the explanation: an engine with a higher efficiency, together with a reversed reversible engine, would transfer heat from the cold to the hot reservoir without work.
6. Since all reversible engines between the same two reservoirs have the same efficiency, it is equal to the efficiency of the Carnot cycle with an ideal gas, $1 - T_2/T_1$, whatever the substance.
7. Answer: the two statements are equivalent (a violation of either implies a violation of the other), and $\eta_C = 1 - T_2/T_1$ is a universal upper limit for all engines between the given reservoirs.

## Drugače: Na sliki

A heat engine is like a waterfall: heat “falls” from the hot reservoir $T_1$ to the cold one $T_2$ and on the way gives work $A' = Q_1 - Q_2$, but a part $Q_2$ must always arrive at the lower level. For a refrigerator we reverse the arrows: work $A$ enters, $Q_2$ flows out of the cold reservoir and $Q_1 = Q_2 + A$ into the hot one.

In a $T(S)$ diagram the Carnot cycle is a rectangle: the isotherms are horizontal, the adiabats (the entropy does not change) vertical. The area of the rectangle is the work of the cycle, and the area under the upper side is $Q_1$.

## Drugače: Uporaba v stroki

**A thermal power station.** The steam in the turbine is at about $550\,^\circ\mathrm{C}$ ($823\,\mathrm{K}$), the condenser at about $30\,^\circ\mathrm{C}$ ($303\,\mathrm{K}$). The Carnot efficiency is $1 - 303/823 \approx 63\,\%$; real power stations reach about $40\,\%$. The rest goes into a river, a cooling tower or district heating.

**Spontaneity of chemical reactions.** At constant $p$ and $T$ an increase in the total entropy is equivalent to the condition that the Gibbs free energy decreases, $\Delta G = \Delta H - T\Delta S < 0$, so endothermic reactions with a large increase in entropy take place at higher temperatures.

**Separating air.** The complete separation of $1\,\mathrm{mol}$ of air ($21\,\%$ $\mathrm{O_2}$, $79\,\%$ $\mathrm{N_2}$) at $298\,\mathrm{K}$ requires at least as much work as the entropy produced in mixing multiplied by $T$. Since each gas expands isothermally from $x_iV$ to $V$ during mixing, this is $-RT\sum x_i\ln x_i \approx 1.27\,\mathrm{kJ}$ of work ($x_i$ are the mole fractions; we treat the gases as ideal).

## Drugače: Korak za korakom s številkami

A refrigerator at $5\,^\circ\mathrm{C}$ in a kitchen at $25\,^\circ\mathrm{C}$ removes $150\,\mathrm{W}$ of heat; its coefficient of performance is $3.0$. How much power does it use, how much heat does it give out, and what would the lowest possible power be?

1. **Kelvins:** $T_2 = 278.15\,\mathrm{K}$, $T_1 = 298.15\,\mathrm{K}$.
2. **Power used:** $P = \dot{Q}_2/\varepsilon_h = 150\,\mathrm{W}/3.0 = 50\,\mathrm{W}$.
3. **Heat into the kitchen:** $\dot{Q}_1 = \dot{Q}_2 + P = 150\,\mathrm{W} + 50\,\mathrm{W} = 200\,\mathrm{W}$. The refrigerator heats the kitchen.
4. **Ideal coefficient of performance:** $\varepsilon_{h,C} = 278.15/(298.15 - 278.15) \approx 13.9$.
5. **Lowest power:** $P_{\min} = 150\,\mathrm{W}/13.9 \approx 10.8\,\mathrm{W}$.
6. **Meaning:** because of irreversible processes a real refrigerator uses almost five times as much power as an ideal one.

## Drugače: Bolj natančno

**The Clausius inequality.** For every cycle $\oint\frac{\delta Q}{T} \le 0$, where $T$ is the temperature of the reservoir with which the system exchanges heat; equality holds for reversible cycles. From the equality it follows that $S$ is a state function, and from the inequality for a cycle made up of an irreversible path $1 \to 2$ and a reversible one $2 \to 1$ it follows that

$$\Delta S = S_2 - S_1 \ge \int_1^2\frac{\delta Q}{T},$$

and for an isolated system ($\delta Q = 0$) $\Delta S \ge 0$.

**The entropy of an ideal gas.** In free expansion to twice the volume $\Delta S = nR\ln 2$, even though $Q = 0$. Statistically, each of the $N$ molecules has twice as much space, $\Omega$ increases by a factor of $2^N$ and $\Delta S = Nk_B\ln 2 = nR\ln 2$.

## Preveri se

? What is the Carnot efficiency of an engine working between $400\,\mathrm{K}$ and $300\,\mathrm{K}$?
- $75\,\%$
~ This is the ratio $T_2/T_1$; the efficiency is $1 - T_2/T_1$.
+ $25\,\%$
- $33\,\%$
~ You divided the temperature difference by the lower temperature $T_2$; you have to divide it by the higher one, $T_1$.
> $\eta_C = 1 - 300/400 = 0.25$. $75\,\%$ is the ratio $T_2/T_1$, and you get $33\,\%$ if you divide the temperature difference by the lower temperature.

? What is the highest possible coefficient of performance (heating) of a heat pump that heats to $35\,^\circ\mathrm{C}$ and takes heat from the surroundings at $0\,^\circ\mathrm{C}$?
- $1.0$
~ That is the value for an electric heater, which only converts work to heat; a heat pump also adds the heat pumped from the surroundings.
- $7.8$
~ This is the ideal coefficient of performance for cooling, $T_2/(T_1 - T_2)$; the one for heating has the higher temperature $T_1$ in the numerator.
+ $8.8$
> $\varepsilon_g = T_1/(T_1 - T_2) = 308.15/35 \approx 8.8$. $7.8$ is the ideal coefficient of performance for cooling, $T_2/(T_1 - T_2)$, for the same temperatures.

? By how much does the entropy of $1.0\,\mathrm{mol}$ of an ideal gas increase when it expands to twice its volume at constant temperature?
- $0$
~ The temperature is indeed constant, but in isothermal expansion the gas receives heat $Q = nRT\ln 2$, so $\Delta S = Q/T > 0$.
+ $5.76\,\mathrm{J/K}$
- $8.31\,\mathrm{J/K}$
~ This is only $nR$; you forgot the factor $\ln(V_2/V_1) = \ln 2 \approx 0.693$.
> $\Delta S = nR\ln(V_2/V_1) = 8.314 \cdot \ln 2\,\mathrm{J/K} \approx 5.76\,\mathrm{J/K}$. The same holds for free expansion, because entropy is a state function.

? Which device would violate the second law of thermodynamics?
- A refrigerator that with $1\,\mathrm{kJ}$ of work removes $4\,\mathrm{kJ}$ of heat from its interior.
~ A coefficient of performance of $4$ is allowed: the second law requires only that we supply work to the refrigerator, and the heat pumped can be greater than the work (for an ordinary refrigerator the ideal coefficient of performance is about $14$).
+ A ship's engine that takes heat only from the sea and converts it entirely into work.
- A heat engine with an efficiency of $30\,\%$ between $600\,\mathrm{K}$ and $300\,\mathrm{K}$.
~ The Carnot efficiency between these temperatures is $50\,\%$; an engine with $30\,\%$ is below this limit and therefore possible.
> An engine that converts heat from a single reservoir entirely into work violates the Kelvin–Planck statement. A coefficient of performance of $4$ and an efficiency of $30\,\% < 50\,\%$ are allowed.

? An engine works between $400\,\mathrm{K}$ and $300\,\mathrm{K}$. How does its Carnot efficiency change if we double both temperatures ($800\,\mathrm{K}$ and $600\,\mathrm{K}$)?
- It doubles.
~ The efficiency is not proportional to temperature (and cannot exceed $1$); it depends only on the ratio $T_2/T_1$.
- It increases, because the temperature difference increases from $100\,\mathrm{K}$ to $200\,\mathrm{K}$.
~ A larger difference helps only at the same $T_1$; here $T_1$ doubles too, so $(T_1 - T_2)/T_1 = 200/800 = 100/400$.
+ It stays the same.
> $\eta_C = 1 - 600/800 = 1 - 300/400 = 25\,\%$: the ratio $T_2/T_1$ does not change, so the efficiency does not change either.

:::simboli
\eta | efficiency of a heat engine | \eta = \frac{A'}{Q_1} = 1 - \frac{Q_2}{Q_1} | – | always less than 1
\eta_C | Carnot efficiency | \eta_C = 1 - \frac{T_2}{T_1} | – | the highest possible efficiency between the reservoirs
A' | work delivered by the engine in one cycle | A' = Q_1 - Q_2 | J
A | work supplied to the refrigerator in one cycle | A = Q_1 - Q_2 | J | for a refrigerator and a heat pump
Q_1 | heat received from the hot reservoir | | J | in one cycle
Q_2 | heat given to the cold reservoir | | J | in one cycle
Q_{\text{rev}} | heat exchanged in a reversible change | | J
Q | heat exchanged | | J
T_1 | temperature of the hot reservoir | | K | in the examples also the initial temperature of the hotter body
T_2 | temperature of the cold reservoir | | K | in the examples also the initial or final temperature of the water
T | absolute temperature | | K | in the Clausius inequality the temperature of the reservoir
T_0 | melting point of ice | | K | 273{,}15 K
T_k | final (common) temperature after mixing | | K
S | entropy | | J/K | state function
\Delta S | entropy change | \Delta S = \int_1^2\frac{\delta Q_{\text{rev}}}{T} | J/K | ΔS = S₂ − S₁
\Delta S_{\text{iso}} | entropy change of an isolated system | | J/K | never negative
\Delta S_1 | entropy change on melting of the ice | \Delta S_1 = \frac{m q_t}{T_0} | J/K | in Example 2; in other examples the first part of the process
\Delta S_2 | entropy change on heating of the water | \Delta S_2 = m c \ln\frac{T_2}{T_0} | J/K | in Example 2; in other examples the second part of the process
\delta | infinitesimal quantity (inexact differential) | | | δQ is not the change of a state function
m | mass | | kg
m_1, m_2 | masses of the hot water and the ice | | kg | in Example 3
q_t | specific latent heat of fusion | | J/kg | ice: 334 kJ/kg
c | specific heat capacity | | J/(kg K) | water: 4186 J/(kg K)
:::
