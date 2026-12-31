---
izvirnik: 4a68ccabf3d4
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a pharmaceutical plant a pure steam generator converts $100\,\mathrm{kg}$ of purified water at $20\,^\circ\mathrm{C}$ into saturated steam at $5\,\mathrm{bar}$ every hour; the steam then sterilises vessels and pipework. A colleague calculates the heater power required: “The vessel is rigid and there is no stirrer, so there is no work. By the first law the heat equals the change in internal energy.” From the steam tables the colleague takes $\Delta u = 2476.8\,\mathrm{kJ/kg}$ and obtains $68.8\,\mathrm{kW}$. The carefully insulated generator, however, consumes $74.0\,\mathrm{kW}$.

The meter is not faulty and the first law holds. The colleague used the rule for a **closed** vessel for a device through which matter **flows**. We will find the missing $5.2\,\mathrm{kW}$ and derive the balance with which we calculate heat exchangers, turbines, compressors, dryers and reactors.

## Razlaga

### From a closed to an open system

You already know the first law for a closed system. The sign convention in this lesson: heat $Q$ and work $W$ are positive when the system **receives** them. (In mechanical engineering, work is often counted as positive when the system gives it out; the sign of the work is then reversed.)

**Definition.** A **closed system** exchanges energy with its surroundings but not matter. An **open system** exchanges both.

For a closed system at rest, $Q + W = \Delta U$. For an open one two things change:

1. Matter that enters brings its own energy: internal $u$, kinetic $v^2/2$ and potential $gz$ (all per kilogram).
2. The surroundings must **push** the matter into the system, and the system must **push it out** at the outlet. This is work, even if there is no shaft in the device.

The colleague did not take the second point into account.

:::risba skica
opis: An open system with steady flow. A mass flow with enthalpy h₁, velocity v₁ and height z₁ enters the box from the left, and leaves on the right with the values h₂, v₂, z₂. A heat flow enters the system from below, and technical power enters through a shaft from above. The dashed line is the system boundary.
območje: 0; 0 .. 330; 200
pravokotnik: 118; 65 .. 212; 135 | modra
napis: 165; 108 | open
napis: 165; 90 | system
puščica: 5; 100 -> 118; 100
napis: 50; 114 | ṁ
napis: 50; 84 | h₁, v₁, z₁
puščica: 212; 100 -> 325; 100
napis: 280; 114 | ṁ
napis: 280; 84 | h₂, v₂, z₂
puščica: 165; 8 -> 165; 65
napis: 173; 18 | heat flow | desno
puščica: 165; 192 -> 165; 135
napis: 173; 184 | technical power | desno
črta: 100; 48 -> 230; 48 -> 230; 152 -> 100; 152 -> 100; 48 | siva črtkano
:::

### Flow work and enthalpy

**Derivation.** Through an inlet cross-section of area $A$ at pressure $p$ we push a small element of matter of mass $\delta m$. The force of the surrounding fluid is $pA$. For the element to enter, this force moves it through its own length $\delta l$ and does the work

$$pA\,\delta l = p\,\delta V = p\hat V\,\delta m,$$

where $\hat V$ is the **specific volume** ($\mathrm{m^3/kg}$). Each kilogram of entering matter is therefore accompanied by the **flow work** (pressure work) $p\hat V$. At the outlet, the same expression with the outlet values is the work that the system gives out. Because $u$ and $p\hat V$ travel together with the flow, we combine them.

**Definition.** The **specific enthalpy** is

$$h = u + p\hat V.$$

Its unit is $\mathrm{J/kg}$. Enthalpy is a state function, because $u$, $p$ and $\hat V$ are. In a flow it has a clear meaning: the energy that a kilogram of fluid carries with it (without kinetic and potential energy), together with the work done to push it across the boundary.

Now we can check the colleague's result. For saturated steam at $5\,\mathrm{bar}$ we have $\hat V = 0.3748\,\mathrm{m^3/kg}$ and $p\hat V = 500\,\mathrm{kPa} \cdot 0.3748\,\mathrm{m^3/kg} \approx 187.4\,\mathrm{kJ/kg}$; for water this term is only around $0.5\,\mathrm{kJ/kg}$. At $100\,\mathrm{kg/h}$ the difference amounts to approximately $5.2\,\mathrm{kW}$. This is the power with which the steam at the outlet pushes away the steam in front of it.

In the sketch, pull a kilogram of steam out of the generator and watch how the area under the force grows. Then change the pressure: first predict whether the work at $10\,\mathrm{bar}$ will be twice as large as at $5\,\mathrm{bar}$.

:::skica tlacno-delo/para
opis: Interactive sketch. A kilogram of saturated steam at 5 bar flows out of a generator into a pipe with a cross-section of 100 cm² and pushes away the steam in front of it with a force of 5 kN over a distance of 37.5 m, which is 187 kJ of work. The learner moves the front of the steam and chooses a pressure of 2, 5 or 10 bar. Two bars compare the heat with the flow work included and the colleague's calculation with internal energy only.
:::

At $10\,\mathrm{bar}$ the force is twice as large, but the distance is almost half as long, so the flow work increases only from $187$ to $194\,\mathrm{kJ/kg}$. The colleague's shortfall is therefore not peculiar to the chosen pressure: at 2, 5 and 10 bar approximately $5\,\mathrm{kW}$ is missing.

### Energy balance of an open system

**Theorem.** Let the properties of the flow be uniform across each inlet and outlet cross-section, and let other forms of energy (electrical in a field, nuclear, surface) be negligible. For the energy $E$ of the matter in the system we have

$$\frac{\mathrm{d}E}{\mathrm{d}t} = \dot Q + \dot W_t + \sum_\mathrm{in}\dot m\,e_t - \sum_\mathrm{out}\dot m\,e_t,$$

$$e_t = h + \frac{v^2}{2} + gz.$$

Here $\dot Q$ is the heat flow rate into the system and $\dot W_t$ is the **technical power**: all work other than the flow work of the streams, per unit time, for example shaft power. With a rigid vessel there is no other mechanical work at the boundary.

**Proof.** In a short time $\delta t$ the energy of the system changes because of the heat received $\dot Q\,\delta t$, the technical work $\dot W_t\,\delta t$ and the streams. Each inlet stream brings $\dot m\,\delta t\,(u + v^2/2 + gz)$, and at the same time the surroundings do the flow work $\dot m\,\delta t\,p\hat V$ on the system. The sum is $\dot m\,\delta t\,(h + v^2/2 + gz)$. For the outlet streams everything is the same, only with a minus sign. We add up, divide by $\delta t$ and take the limit $\delta t \to 0$. ∎

**Corollary (steady state, one inlet and one outlet).** The left-hand side is $0$ and the mass balance gives $\dot m_1 = \dot m_2 = \dot m$, so

$$\dot Q + \dot W_t = \dot m\left[\Delta h + \frac{\Delta(v^2)}{2} + g\,\Delta z\right],$$

where $\Delta$ means outlet minus inlet, $\Delta(v^2) = v_2^2 - v_1^2$.

Compare the old and the new form:

| | Closed | Open |
|---|---|---|
| quantity | $\Delta U$ | $\dot m\,\Delta h$ |
| compares | times | places |
| work | all | technical |

The “Closed” column applies to a system at rest ($Q + W = \Delta U$), the “Open” column to steady flow with negligible changes in kinetic and potential energy ($\dot Q + \dot W_t = \dot m\,\Delta h$). For a closed system $\Delta$ means final minus initial (two moments), for an open one outlet minus inlet (two places).

You have already met enthalpy for a closed system: at constant pressure and with volume work only, $Q = \Delta H$. The symbol is the same, the reason is different. There the pressure must be constant, but in an open system it need not be: enthalpy appears in the balance because of the flow work at the inlet and the outlet, even when $p_1 \neq p_2$.

### When velocity and height may be neglected

We heat water by $1\,\mathrm{K}$ with approximately $4.19\,\mathrm{kJ/kg}$. The same energy accelerates a kilogram of water from rest to a speed of

$$v = \sqrt{2 \cdot 4190}\,\mathrm{m/s} \approx 92\,\mathrm{m/s}$$

or lifts it by

$$\Delta z = \frac{4190}{9.81}\,\mathrm{m} \approx 427\,\mathrm{m}.$$

In a heat exchanger, where the temperature changes by about ten kelvins, ordinary velocities and heights are therefore unimportant. For nozzles, turbines and pumps for large heights we judge this with numbers. Watch the units: you get $v^2/2$ in $\mathrm{J/kg}$, while tables give $h$ in $\mathrm{kJ/kg}$.

### The same balance, different devices

The rows apply to a steady state with negligible changes in kinetic and potential energy:

| Device | Balance |
|---|---|
| heater, cooler | $\dot Q = \dot m\,\Delta h$ |
| compressor, turbine | $\dot W_t = \dot m\,\Delta h$ |
| throttling valve | $h_2 = h_1$ |

In a heater there is no technical work, the compressor and the turbine are assumed to be thermally insulated, and in a throttling valve there is neither heat nor technical work. We treat an insulated mixer in the same way as a valve, except that there are more streams:

$$\sum_\mathrm{in}\dot m\,h = \sum_\mathrm{out}\dot m\,h.$$

In a double-pipe heat exchanger we draw the boundary around *both* streams: if it is insulated from the outside, the hot stream gives out as much as the cold one receives.

:::premisli
Saturated steam at $5\,\mathrm{bar}$ ($h = 2748\,\mathrm{kJ/kg}$) is throttled to $2\,\mathrm{bar}$ in an insulated reducing valve. At $2\,\mathrm{bar}$ saturated steam ($120\,^\circ\mathrm{C}$) has $h = 2706\,\mathrm{kJ/kg}$, and steam at $150\,^\circ\mathrm{C}$ has $2769\,\mathrm{kJ/kg}$. Does part of the steam condense in the valve?
---
No. The enthalpy remains $2748\,\mathrm{kJ/kg}$, which is more than that of saturated steam at $2\,\mathrm{bar}$. The steam after the valve is therefore superheated: linear interpolation gives approximately $140\,^\circ\mathrm{C}$. The temperature falls from $152$ to $140\,^\circ\mathrm{C}$, but it is above the boiling point at the new pressure.
:::

### How to calculate the enthalpy of a stream

We do not know absolute values of $h$; we calculate only the difference from a **reference state**, to which we assign $h = 0$. For a liquid, a solid or an ideal gas without a phase change and with a constant specific heat capacity $c_p$ we have

$$h(T) = c_p\,(T - T_\mathrm{ref}).$$

For an ideal gas this holds at any pressure, for a liquid and a solid it is a good approximation as long as the pressure changes are moderate. If $c_p$ varies noticeably with temperature, we take the integral $\int_{T_\mathrm{ref}}^{T}c_p\,\mathrm{d}T'$ or an average value over the interval.

For a phase change we add the enthalpy of fusion or vaporisation. Because $h$ is a state function, we choose the path from inlet to outlet ourselves: heat the liquid to its boiling point, vaporise it, heat the vapour.

**Theorem.** In a steady state without a chemical reaction, the choice of reference states does not affect $\dot Q + \dot W_t$, provided that the same reference state is used for the same substance in all the streams.

**Proof.** Changing the reference of component $i$ adds the same constant $a_i$ to its enthalpy everywhere. The difference outlet minus inlet changes by $\sum_i a_i(\sum_\mathrm{out}\dot m_i - \sum_\mathrm{in}\dot m_i)$. The mass balance of each component tells us that the bracket is equal to zero. ∎

That is why the mass balance is the first step of the energy balance, and why you must not mix tables with different references for the same substance.

### When a reaction takes place in the flow

Reactants and products are different substances, so the constants do not cancel. Let $\bar h_i$ denote the molar enthalpy of substance $i$ relative to *the same substance* at $25\,^\circ\mathrm{C}$.

We neglect the enthalpy of mixing. To make different substances comparable, we add to each $\bar h_i$ the **enthalpy of formation** $\Delta_\mathrm{tv}H_i$: the change in enthalpy when one mole of the substance at $25\,^\circ\mathrm{C}$ is formed from its elements.

**Derivation.** The mass balance gives $\dot n_{i,\mathrm{izst}} - \dot n_{i,\mathrm{vst}} = \nu_i\dot\xi$, where $\dot\xi$ is the extent of reaction per unit time and $\nu_i$ the stoichiometric coefficient (negative for reactants). In the difference outlet − inlet the enthalpies of formation therefore give $\dot\xi\sum_i\nu_i\Delta_\mathrm{tv}H_i = \dot\xi\,\Delta_\mathrm{r}H$, where $\Delta_\mathrm{r}H$ is the enthalpy of reaction at $25\,^\circ\mathrm{C}$. We obtain

$$\dot Q + \dot W_t = \sum_\mathrm{out}\dot n_i\bar h_i - \sum_\mathrm{in}\dot n_i\bar h_i + \dot\xi\,\Delta_\mathrm{r}H.$$

An exothermic reaction has $\Delta_\mathrm{r}H < 0$: if the outlet stream is to stay at the same temperature as the inlet stream, $\dot Q$ (without work) is negative and we cool the reactor.

:::premisli
Into an insulated vessel with a stirrer that delivers $2\,\mathrm{kW}$ to the water, $1\,\mathrm{kg/s}$ of water flows in and the same amount flows out. Does the water warm up noticeably? And if we stop the flow?
---
With the flow it warms by $\Delta T = 2/(1 \cdot 4.19) \approx 0.5\,\mathrm{K}$, because the stream continuously carries the energy away. Without the flow there is no steady state in an insulated vessel: the accumulation is $2\,\mathrm{kW}$ and the temperature rises all the time. The same power, a different term of the balance.
:::

### Procedure

(1) Draw a diagram and the boundary; solve the mass balance. (2) Decide: open or closed, steady or not. (3) Cross out the terms that are zero or negligible, and say why. (4) Choose the reference states and determine $h$ of each stream (table, or $c_p$ and phase changes). (5) Calculate the unknown term in consistent units. (6) Check the sign: does the thing that receives energy really warm up?

## Rešeni primeri

### Example 1 (easier)

Water for injections is stored at $80\,^\circ\mathrm{C}$, but on the filling line it is needed at $25\,^\circ\mathrm{C}$. In an insulated heat exchanger $1200\,\mathrm{kg/h}$ of this water is cooled with cooling water, which warms from $6$ to $12\,^\circ\mathrm{C}$. What heat flow rate is transferred, and how much cooling water is needed?

**Podatki:** $\dot m_1 = 1200\,\mathrm{kg/h}$, $T_1 = 80\,^\circ\mathrm{C}$, $T_2 = 25\,^\circ\mathrm{C}$, cooling water from $6$ to $12\,^\circ\mathrm{C}$, $c_p = 4.19\,\mathrm{kJ/(kg\,K)}$ for both streams
**Iščemo:** the heat flow rate transferred $\Phi$ and the cooling water flow rate $\dot m_h$

:::formula
$\Phi = \dot m_1c_p(T_1 - T_2) = \dot m_hc_p\,\Delta T_h$
:::

**Rešitev:**

1. Boundary around the hot water: there is no work, velocity and height are negligible, so the heat flow rate given out is
   $$\Phi = \frac{1200}{3600} \cdot 4.19 \cdot 55\,\mathrm{kW} \approx 76.8\,\mathrm{kW}$$
2. Boundary around the whole exchanger: it is insulated from the outside, so the cooling water receives exactly the same amount.
3. Because $c_p$ is the same for both streams, it cancels:
   $$\dot m_h = 1200 \cdot \frac{55}{6}\,\mathrm{kg/h} = 11\,000\,\mathrm{kg/h}$$
4. Answer: approximately $77\,\mathrm{kW}$ is transferred, and $11\,000\,\mathrm{kg/h}$ of cooling water is needed. The flow rate is large because the water may warm by only $6\,\mathrm{K}$.

### Example 2

In a food plant tomato pulp is heated by direct steam injection. The feed is $2000\,\mathrm{kg/h}$ of pulp at $20\,^\circ\mathrm{C}$ with $6.0\,\%$ dry matter; the steam is saturated at $3\,\mathrm{bar}$ ($h_p = 2724.9\,\mathrm{kJ/kg}$) and all of it condenses in the pulp. The outlet should be at $85\,^\circ\mathrm{C}$. The mixer is insulated; neglect the enthalpy of mixing. How much steam is needed, and what is the final fraction of dry matter?

**Podatki:** $\dot m_k = 2000\,\mathrm{kg/h}$, $w_k = 0.060$, $c_{p,k} = 4.0\,\mathrm{kJ/(kg\,K)}$, $T_1 = 20\,^\circ\mathrm{C}$, $T_2 = 85\,^\circ\mathrm{C}$, $h_p = 2724.9\,\mathrm{kJ/kg}$, water at $85\,^\circ\mathrm{C}$: $h_v = 356.0\,\mathrm{kJ/kg}$ (steam tables)
**Iščemo:** the steam flow rate $\dot m_p$, the final fraction $w$

:::formula
$\dot m_kc_{p,k}(T_2 - T_1) = \dot m_p(h_p - h_v)$, $w = \dfrac{\dot m_kw_k}{\dot m_k + \dot m_p}$
:::

**Rešitev:**

1. Adiabatic mixing: what the pulp receives, the steam gives out. The steam condenses and cools to $85\,^\circ\mathrm{C}$, so each kilogram gives out $2724.9 - 356.0 = 2368.9\,\mathrm{kJ}$. Both enthalpies are from the same tables, so they have the same reference.
2. The pulp needs $2000 \cdot 4.0 \cdot 65 = 520\,000\,\mathrm{kJ/h}$.
3. Steam:
   $$\dot m_p = \frac{520\,000}{2368.9}\,\mathrm{kg/h} \approx 220\,\mathrm{kg/h}$$
4. Mass balance of the dry matter: $w = 120/2220 \approx 0.054$.
5. Answer: approximately $220\,\mathrm{kg/h}$ of steam is needed, and the pulp is diluted from $6.0\,\%$ to $5.4\,\%$ dry matter. This water must later be evaporated or allowed for in the recipe.

### Example 3 (harder)

A steam turbine is fed with $12.0\,\mathrm{kg/s}$ of steam at $40\,\mathrm{bar}$ and $400\,^\circ\mathrm{C}$ ($h_1 = 3214.4\,\mathrm{kJ/kg}$) with a velocity of $50\,\mathrm{m/s}$. Wet steam leaves at $0.10\,\mathrm{bar}$ with a dryness fraction of $0.90$ (the mass fraction of saturated steam) and a velocity of $150\,\mathrm{m/s}$. At this pressure saturated water has $h' = 191.8\,\mathrm{kJ/kg}$, and the enthalpy of vaporisation is $\Delta h_\mathrm{vap} = 2392.1\,\mathrm{kJ/kg}$. The casing gives out $120\,\mathrm{kW}$ of heat to the surroundings. Neglect the height difference. a) What power does the shaft deliver? b) In the condenser all the steam condenses at the same pressure to saturated water. How much cooling water do we need if it may warm by $10\,\mathrm{K}$? Neglect the kinetic energy in b).

**Podatki:** $\dot m = 12.0\,\mathrm{kg/s}$, $h_1 = 3214.4\,\mathrm{kJ/kg}$, $v_1 = 50\,\mathrm{m/s}$, $v_2 = 150\,\mathrm{m/s}$, $x = 0.90$, $h' = 191.8\,\mathrm{kJ/kg}$, $\Delta h_\mathrm{vap} = 2392.1\,\mathrm{kJ/kg}$, $\dot Q = -120\,\mathrm{kW}$, $\Delta T_h = 10\,\mathrm{K}$, $c_p = 4.19\,\mathrm{kJ/(kg\,K)}$
**Iščemo:** the technical power $\dot W_t$, the cooling water flow rate $\dot m_h$

:::formula
$\dot Q + \dot W_t = \dot m\left[h_2 - h_1 + \dfrac{v_2^2 - v_1^2}{2}\right]$, $h_2 = h' + x\,\Delta h_\mathrm{vap}$
:::

**Rešitev:**

1. The outlet enthalpy is weighted by the masses of the two phases:
   $$h_2 = 191.8 + 0.90 \cdot 2392.1 \approx 2344.7\,\mathrm{kJ/kg}$$
2. Change in enthalpy: $2344.7 - 3214.4 = -869.7\,\mathrm{kJ/kg}$.
3. Change in kinetic energy: $(150^2 - 50^2)/2 = 10\,000\,\mathrm{J/kg}$, that is $+10.0\,\mathrm{kJ/kg}$.
4. Right-hand side of the balance:
   $$12.0 \cdot (-869.7 + 10.0)\,\mathrm{kW} \approx -10\,316\,\mathrm{kW}$$
5. Technical power: $\dot W_t = -10\,316 + 120 = -10\,196\,\mathrm{kW}$. The negative sign means that the turbine *gives out* power.
6. b) Condenser, boundary around the steam: $\dot Q = 12.0 \cdot (191.8 - 2344.7) \approx -25\,835\,\mathrm{kW}$.
7. Cooling water:
   $$\dot m_h = \frac{25\,835}{4.19 \cdot 10}\,\mathrm{kg/s} \approx 617\,\mathrm{kg/s}$$
8. Answer: a) the shaft delivers approximately $10.2\,\mathrm{MW}$; the change in kinetic energy and the heat losses each reduce it by approximately $1\,\%$. b) Approximately $617\,\mathrm{kg/s}$ of cooling water is needed: two and a half times as much energy flows away in the condenser as the shaft delivers.

### Example 4: your turn

In the semi-continuous casting of aluminium, $0.50\,\mathrm{kg/s}$ of melt flows in at $700\,^\circ\mathrm{C}$ and the billet leaves the cooled zone at $100\,^\circ\mathrm{C}$. Aluminium solidifies at $660\,^\circ\mathrm{C}$. The cooling water warms by $20\,\mathrm{K}$ and does not evaporate; neglect other losses. Consider casting in the steady state. How much water do we need?

**Podatki:** $\dot m = 0.50\,\mathrm{kg/s}$, $c_{p,l} = 1.18\,\mathrm{kJ/(kg\,K)}$ (melt), $c_{p,s} = 1.07\,\mathrm{kJ/(kg\,K)}$ (average for the solid), $\Delta h_\mathrm{fus} = 397\,\mathrm{kJ/kg}$, water $c_p = 4.19\,\mathrm{kJ/(kg\,K)}$, $\Delta T_h = 20\,\mathrm{K}$
**Iščemo:** the cooling water flow rate $\dot m_h$

:::formula
$-\Delta h = c_{p,l}(T_1 - T_t) + \Delta h_\mathrm{fus} + c_{p,s}(T_t - T_2)$, $\dot m_hc_p\,\Delta T_h = -\dot m\,\Delta h$
:::

**Rešitev:**

1. We choose a path through the melting point. Cooling of the melt: $1.18 \cdot 40 = 47.2\,\mathrm{kJ/kg}$.
2. Solidification gives out $397\,\mathrm{kJ/kg}$.
3. Cooling of the solid: $1.07 \cdot 560 = 599.2\,\mathrm{kJ/kg}$.
4. Your turn: calculate the heat flow rate given out and the water flow rate.

:::premisli
What is $\dot m_h$? What fraction of the heat would you leave out if you forgot the solidification?
---
In total $47.2 + 397 + 599.2 \approx 1043\,\mathrm{kJ/kg}$, heat flow rate $0.50 \cdot 1043.4 = 521.7\,\mathrm{kW}$. The water flow rate is $521.7/(4.19 \cdot 20) \approx 6.2\,\mathrm{kg/s}$. Solidification contributes $397/1043 \approx 38\,\%$; without it the cooling would be severely undersized.
:::

## Pogoste napake

- **Internal energy instead of enthalpy.** “There is no shaft in the vessel, so there is no work” overlooks the flow work at the inlet and the outlet. For steady flow use $\Delta h$. For liquids with a small pressure change the difference is tiny, but for vaporisation and gases it is not.
- **Kilojoules and joules.** $h$ from tables is in $\mathrm{kJ/kg}$, $v^2/2$ and $gz$ are in $\mathrm{J/kg}$. Without dividing by $1000$, the kinetic term in Example 3 would be $10\,000$ instead of $10$ and would “eat up” all the power.
- **Forgotten phase change.** Anyone who cools steam with $c_p\Delta T$ alone leaves out the enthalpy of vaporisation, which for water is around $2000\,\mathrm{kJ/kg}$. Let the path to the outlet pass through the boiling point or the melting point.
- **Different references.** The enthalpy of steam from tables (reference: water at $0\,^\circ\mathrm{C}$) and the enthalpy of water calculated from $25\,^\circ\mathrm{C}$ must not be subtracted from each other. Use one reference for the same substance.
- **Average of temperatures in mixing.** The temperature of a mixture is the average weighted by the product $\dot mc_p$, and only without phase changes, reactions and losses.

## Povzetek

- **Flow work** $p\hat V$ pushes a kilogram of matter across the boundary.
- **Enthalpy** combines it with the internal energy:

$$h = u + p\hat V$$

- **Steady-state balance** with one inlet and one outlet:

$$\dot Q + \dot W_t = \dot m\left[\Delta h + \frac{\Delta(v^2)}{2} + g\,\Delta z\right]$$

- $\dot Q$ and $\dot W_t$ are positive when the system **receives** them.
- **Throttling** without heat and with a negligible change in velocity conserves $h$, not necessarily $T$.
- **Enthalpy of a stream** without a phase change and with constant $c_p$:

$$h = c_p(T - T_\mathrm{ref})$$

- A **phase change** adds the enthalpy of fusion or vaporisation.
- A **reaction** adds the term $\dot\xi\,\Delta_\mathrm{r}H$ on the outlet side.
- Solve the mass balance before the energy balance.

## Za izpit

You must be able to state:

- the difference between a closed and an open system, and between flow work and technical work;
- the derivation of the flow work $p\hat V$ and the definition of specific enthalpy;
- the energy balance of an open system with all its terms, signs and derivation;
- how to obtain from it the balances of a heater, a turbine, a throttling valve and a mixer, and with which assumptions;
- why the choice of reference does not affect the result when there is no reaction (proof), and how we include the enthalpy of reaction.

### Exercise 1

A continuous fermenter is fed with $1000\,\mathrm{kg/h}$ of glucose solution at $20\,^\circ\mathrm{C}$. At $32\,^\circ\mathrm{C}$, $135\,\mathrm{kg/h}$ of glucose ($M = 180.16\,\mathrm{g/mol}$) reacts according to the equation $\mathrm{C_6H_{12}O_6} \to 2\,\mathrm{C_2H_5OH} + 2\,\mathrm{CO_2}$. The enthalpies of formation at $25\,^\circ\mathrm{C}$ in $\mathrm{kJ/mol}$ are: glucose(aq) $-1262.2$; ethanol(aq) $-288.3$; $\mathrm{CO_2}$(g) $-393.5$. The stirrer delivers $2.0\,\mathrm{kW}$ to the contents. The specific heat capacity of the feed is $3.8\,\mathrm{kJ/(kg\,K)}$, and all the outlet streams are at $32\,^\circ\mathrm{C}$. Neglect biomass growth, evaporation, losses through the walls and the temperature dependence of the enthalpy of reaction. What cooling power does the fermenter need? What would it be at the same reaction rate in a batch fermenter at a constant $32\,^\circ\mathrm{C}$? To what temperature would the continuous feed warm in the steady state without cooling, if the yeast worked in the same way?

**Rešitev:**

1. Enthalpy of reaction:
   $$\Delta_\mathrm{r}H = 2 \cdot (-288.3) + 2 \cdot (-393.5) + 1262.2 = -101.4\,\mathrm{kJ/mol}$$
2. Extent: $\dot\xi = 135/180.16 \approx 0.7493\,\mathrm{kmol/h}$. The reaction releases $0.7493 \cdot 101\,400/3600 \approx 21.11\,\mathrm{kW}$.
3. We choose a path: the feed is first heated to $32\,^\circ\mathrm{C}$, then it reacts at this temperature. The heating consumes $1000 \cdot 3.8 \cdot 12/3600 \approx 12.67\,\mathrm{kW}$.
4. The balance $\dot Q + \dot W_t = 12.67 - 21.11$ with $\dot W_t = 2.0\,\mathrm{kW}$ gives
   $$\dot Q = 12.67 - 21.11 - 2.0 \approx -10.4\,\mathrm{kW}$$
5. In the batch process there is no cold feed to take up heat. The heat of reaction and the power of the stirrer must be removed: $21.11 + 2.0 \approx 23.1\,\mathrm{kW}$. (At constant pressure the $\mathrm{CO_2}$ formed pushes back the surroundings, so here too we calculate with enthalpy.)
6. Without cooling, all the excess is used to heat the feed: $\Delta T = 23.11 \cdot 3600/(1000 \cdot 3.8) \approx 21.9\,\mathrm{K}$, so up to approximately $41.9\,^\circ\mathrm{C}$. Here the heat capacity of the products is estimated by the capacity of the feed.
7. Answer: the continuous fermenter needs approximately $10\,\mathrm{kW}$ of cooling, the batch one approximately $23\,\mathrm{kW}$ at the same reaction rate. In the continuous fermenter the cold feed takes up more than half of the energy released; cooling is still needed to keep the temperature at $32\,^\circ\mathrm{C}$.

### Exercise 2

a) Derive the energy balance of an open system from the first law; explain where the enthalpy comes from. b) Prove that enthalpy is conserved in throttling, and list the assumptions. c) Give reasons whether this is true: “In throttling there is neither heat nor technical work, so the internal energy and the temperature are conserved.”

**Rešitev:**

1. a) In a time $\delta t$ the system receives $\dot Q\,\delta t$ and $\dot W_t\,\delta t$. An element $\delta m$ entering brings $\delta m(u + v^2/2 + gz)$. For it to enter, the surroundings do the work $pA\,\delta l = p\hat V\delta m$ with the force $pA$ over the distance $\delta l$. The sum contains $u + p\hat V = h$. The outlet streams contribute the same expression with a minus sign.
2. After division by $\delta t$ we have $\mathrm{d}E/\mathrm{d}t = \dot Q + \dot W_t + \sum_\mathrm{in}\dot m(h + v^2/2 + gz) - \sum_\mathrm{out}\dot m(h + v^2/2 + gz)$.
3. b) Assumptions: steady state, one inlet and one outlet, $\dot Q = 0$, $\dot W_t = 0$, negligible changes in $v^2/2$ and $gz$. This leaves $0 = \dot m(h_1 - h_2)$ and $h_2 = h_1$.
4. c) In general it is not true. From $h_1 = h_2$ it follows that $u_2 - u_1 = p_1\hat V_1 - p_2\hat V_2$; the internal energy stays the same only if the product $p\hat V$ is equal before and after the valve.
5. For an ideal gas $p\hat V = RT/M$ and $h$ depends only on $T$, so $h$, $T$ and $u$ are all unchanged. For a real gas the temperature can change: $\mathrm{CO_2}$ cools when throttled from room temperature, while hydrogen warms slightly at moderate pressures (the Joule–Thomson effect).

### Exercise 3

A gas boiler is to deliver $30.0\,\mathrm{kW}$ to the heating water. Methane burns completely; per mole of methane the flue gases contain $1.00\,\mathrm{mol}$ of $\mathrm{CO_2}$; $2.00\,\mathrm{mol}$ of water vapour; $0.56\,\mathrm{mol}$ of $\mathrm{O_2}$ and $9.63\,\mathrm{mol}$ of $\mathrm{N_2}$. The gas and the air enter at $25\,^\circ\mathrm{C}$, the flue gases leave at $180\,^\circ\mathrm{C}$, and the water does not condense. The enthalpy of reaction at $25\,^\circ\mathrm{C}$ with water in the gaseous state is $-802.3\,\mathrm{kJ/mol}$. The average molar heat capacities in $\mathrm{J/(mol\,K)}$ are: $\mathrm{CO_2}$ $40$; $\mathrm{H_2O}$ $34$; $\mathrm{O_2}$ $30$; $\mathrm{N_2}$ $29$. Neglect losses through the casing. Calculate the methane consumption and the efficiency of the boiler relative to $802.3\,\mathrm{kJ/mol}$. Why can a condensing boiler exceed $100\,\%$ by this definition?

**Rešitev:**

1. The reference is $25\,^\circ\mathrm{C}$, so the gas and the air have $\bar h = 0$ at the inlet. We calculate per $1\,\mathrm{mol}$ of $\mathrm{CH_4}$.
2. Heat capacity of the flue gases: $1 \cdot 40 + 2 \cdot 34 + 0.56 \cdot 30 + 9.63 \cdot 29 \approx 404\,\mathrm{J/K}$.
3. The gases carry away $0.404 \cdot 155 \approx 62.6\,\mathrm{kJ}$.
4. Balance (there is no work): $Q = 62.6 - 802.3 = -739.7\,\mathrm{kJ}$ per mole of methane; the boiler gives this out to the water.
5. Consumption:
   $$\dot n(\mathrm{CH_4}) = \frac{30.0}{739.7}\,\mathrm{mol/s} \approx 0.0406\,\mathrm{mol/s}$$
   This is approximately $0.65\,\mathrm{g/s}$.
6. Efficiency: $739.7/802.3 \approx 0.922$.
7. Answer: the boiler consumes approximately $0.041\,\mathrm{mol/s}$ of methane, and its efficiency is approximately $92\,\%$. The value $802.3\,\mathrm{kJ/mol}$ assumes that the water leaves as vapour. If part of the vapour condenses in the boiler, the enthalpy of vaporisation is also released, and this is not included in the denominator. The efficiency can therefore exceed $100\,\%$ without violating the conservation of energy.

## Drugače: Na sliki

The path of the water in the pure steam generator from the introduction, at a constant pressure of $5\,\mathrm{bar}$:

:::risba graf
opis: Temperature of water as a function of specific enthalpy at 5 bar. From the point 84 kJ/kg and 20 °C the line rises almost straight to 640 kJ/kg and 152 °C, where the water starts to boil. After that it is horizontal at 152 °C up to 2748 kJ/kg: the water is vaporising.
x: 0 .. 3000 | 500 | h [kJ/kg]
y: 0 .. 200 | 50 | T [°C]
črta: 84; 20 -> 640; 152 -> 2748; 152 | modra debelo
točka: 84; 20 | inlet | desno
točka: 640; 152 | saturated water | nad
točka: 2748; 152 | steam | nad
napis: 760; 85 | heating: 556 kJ/kg | desno
napis: 1000; 135 | vaporisation: 2108 kJ/kg | desno
podnapis: The horizontal distance is the energy supplied to a kilogram of water
:::

Multiply the horizontal distance between the inlet and the outlet by the mass flow rate and you get the power: $2664 \cdot 100/3600 \approx 74\,\mathrm{kW}$. Almost four fifths of the path is vaporisation, during which the thermometer does not move. The colleague's path would end earlier, at $u$ instead of at $h$; the missing part $187\,\mathrm{kJ/kg}$ is the flow work.

## Drugače: Uporaba v stroki

**Medical technology.** An infusion warmer heats the fluid as it flows into the vein. The steady-state balance $P = \dot mc_p(T_2 - T_1)$ tells us that with limited power the outlet temperature falls as the flow rate increases. Meanwhile, the controller prevents the temperature from exceeding the set $37\,^\circ\mathrm{C}$ at a low flow rate.

:::risba graf
opis: Outlet temperature of the infusion as a function of the flow rate in millilitres per minute at a maximum heater power of {p} W and an inlet temperature of 10 °C. At low flow rates the controller holds 37 °C; when the power is no longer sufficient, the temperature falls as the flow rate increases. In the app the power is changed with a slider.
x: 0 .. 250 | 50 | flow rate [mL/min]
y: 0 .. 45 | 10 | outlet [°C]
drsnik: p | 50 .. 300 | 25 | 150 | maximum heater power in W
f: min(37; 10+60*p/(4.19*x)) | modra debelo | 5 .. 250
črta: 0; 37 -> 250; 37 | siva črtkano
podnapis: Outlet temperature of the infusion at a maximum power of {p} W
:::

At $150\,\mathrm{W}$ the knee appears at approximately $80\,\mathrm{mL/min}$. In rapid fluid replacement the maximum power of the device is therefore important, not just the set temperature.

**Biotechnology and food processing.** In the pasteurisation of milk, hot pasteurised milk heats cold raw milk in a heat exchanger. At the boundary of the whole plant the regenerated heat does not appear, just like a recycle stream in a mass balance. The external heater covers only the difference.

**Process safety.** For an exothermic reaction in a flow reactor the balance is a safety equation. If the cooling fails, the energy stays in the accumulation term and the temperature rises, and with it usually the reaction rate too. A safety analysis therefore estimates the maximum adiabatic temperature rise: it divides the total heat of reaction by the heat capacity of the contents.

**Mechanical engineering.** The compressor power, the cooling effect of the evaporator in a heat pump and the heat given out by the condenser are differences of enthalpies between points of the cycle. On a pressure–enthalpy diagram the expansion valve is a vertical line, because $h_2 = h_1$.

## Drugače: Bolj natančno

**Filling a vessel.** The balance with accumulation explains why a gas cylinder heats up when it is filled quickly. An ideal gas at temperature $T_v$ flows from a pipeline at constant pressure into a rigid, insulated and initially evacuated vessel. There is no heat, no technical work and no outflow, and we neglect the kinetic energy in the pipeline:

$$\frac{\mathrm{d}(mu)}{\mathrm{d}t} = \dot m\,h_v.$$

Because $h_v$ is constant, integration gives $m\,u_k = m\,h_v$, so $u_k = h_v$. With constant heat capacities and the reference $u = 0$ at absolute zero we have $c_VT_k = c_pT_v$ and

$$T_k = \frac{c_p}{c_V}\,T_v.$$

For air ($c_p/c_V \approx 1.4$) at $293\,\mathrm{K}$ we obtain approximately $410\,\mathrm{K}$, around $137\,^\circ\mathrm{C}$. A real cylinder heats up less, because its wall takes up part of the energy; the model is an upper estimate for an evacuated vessel. The temperature rise is a consequence of the flow work with which the gas in the pipeline pushes the charge into the vessel.

**Heating a stirred vessel.** A vessel with a constant mass $m$ and flow rate $\dot m$ has the balance $mc_p\,\mathrm{d}T/\mathrm{d}t = \dot mc_p(T_v - T) + \dot Q$ (liquid, perfect mixing). The temperature approaches the value $T_v + \dot Q/(\dot mc_p)$ exponentially with the time constant $m/\dot m$, just like the concentration in a stirred space.

**Bernoulli's equation.** For steady flow of an incompressible fluid without friction, heat and technical work, $u$ remains unchanged, so the balance becomes $p/\rho + v^2/2 + gz = $ const. Friction converts part of the mechanical energy into internal energy; the energy balance still holds, but Bernoulli's equation in this form does not.

## Preveri se

? Air (an ideal gas) flows through an insulated throttling valve, the pressure falls from $6$ to $1\,\mathrm{bar}$, and the change in kinetic energy is negligible. Which statement is true?
- The air cools because it expands and does shaft work in the process.
~ There is no shaft in the valve and the technical work is zero. An expansion in which no technical work is given out does not cool an ideal gas.
- The enthalpy decreases in proportion to the pressure.
~ The enthalpy of an ideal gas depends only on temperature, and the balance gives $h_2 = h_1$.
+ The enthalpy and the temperature stay the same, and the specific volume increases sixfold.
> The balance gives $h_2 = h_1$, which for an ideal gas means $T_2 = T_1$. At constant temperature $p\hat V$ is constant, so at a pressure six times smaller the volume is six times larger.

? The diagram shows an insulated mixer of two streams of water. What is the outlet temperature (calculate with constant $c_p$)?
:::risba skica
opis: A mixer. A stream of water of 2 kg/s at 80 °C enters at the upper left, and 3 kg/s at 20 °C at the lower left. The mixture leaves on the right; its temperature is unknown.
območje: 0; 0 .. 330; 150
pravokotnik: 130; 30 .. 210; 120 | modra
napis: 170; 75 | mixer
puščica: 5; 100 -> 130; 100
napis: 66; 114 | 2 kg/s, 80 °C
puščica: 5; 48 -> 130; 48
napis: 66; 62 | 3 kg/s, 20 °C
puščica: 210; 75 -> 325; 75
napis: 268; 89 | T = ?
:::
= 44 °C | 0.5
~ 50 | This is the simple average. There is more of the cold stream, so the mixture is closer to $20\,^\circ\mathrm{C}$.
~ 56 | You swapped the weights: the $2\,\mathrm{kg/s}$ stream is at $80\,^\circ\mathrm{C}$ and the $3\,\mathrm{kg/s}$ stream at $20\,^\circ\mathrm{C}$.
~ 100 | Temperatures are not added. The outlet lies between the two inlets.
> $T = (2 \cdot 80 + 3 \cdot 20)/5 = 44\,^\circ\mathrm{C}$. $c_p$ cancels.

? A compressor compresses $0.50\,\mathrm{kg/s}$ of air ($c_p = 1.005$, $c_V = 0.718\,\mathrm{kJ/(kg\,K)}$); the air warms from $20$ to $110\,^\circ\mathrm{C}$, and $5\,\mathrm{kW}$ of heat is given out to the surroundings. Where is the mistake in the solution?
- Step 1: the state is steady, so the accumulation is zero.
~ This step is correct. In steady operation a compressor does not accumulate energy.
- Step 2: $\dot Q = -5\,\mathrm{kW}$, because the system gives out heat.
~ The sign is correct: by our convention $\dot Q$ is positive when the system receives it.
+ Step 3: the energy of the air increases by $0.50 \cdot 0.718 \cdot 90 \approx 32.3\,\mathrm{kW}$.
- Step 4: the shaft power is the increase in the energy of the stream plus $5\,\mathrm{kW}$.
~ The relation $\dot W_t = \dot m\,\Delta h - \dot Q$ is correct; what is wrong is the number that enters it from the previous step.
> For a flow we need $\Delta h = c_p\Delta T$, not $\Delta u = c_V\Delta T$. Correct: $0.50 \cdot 1.005 \cdot 90 \approx 45.2\,\mathrm{kW}$ and $\dot W_t \approx 50.2\,\mathrm{kW}$.

? Compare how much energy $1\,\mathrm{kg}$ of water needs for the following changes. Arrange them from the smallest to the largest.
1. lifting by $10\,\mathrm{m}$
2. acceleration from rest to $20\,\mathrm{m/s}$
3. heating by $1\,\mathrm{K}$
4. vaporisation at $100\,^\circ\mathrm{C}$
> In order: approximately $0.1$; $0.2$; $4.2$ and $2256\,\mathrm{kJ}$. That is why we usually neglect velocity and height in heat exchangers, but not phase changes.

? Paramedics give a patient with severe blood loss a rapid infusion, $120\,\mathrm{mL/min}$ ($2.0\,\mathrm{g/s}$, $c_p \approx 4.19\,\mathrm{J/(g\,K)}$) with an initial temperature of $10\,^\circ\mathrm{C}$. The warmer has a maximum power of $200\,\mathrm{W}$ and is set to $37\,^\circ\mathrm{C}$; losses are negligible. At what temperature does the fluid leave in the steady state?
- $37\,^\circ\mathrm{C}$, because that is how the controller is set
~ The controller can demand only the maximum power. For $37\,^\circ\mathrm{C}$ at this flow rate it would need $2.0 \cdot 4.19 \cdot 27 \approx 226\,\mathrm{W}$.
+ approximately $34\,^\circ\mathrm{C}$
- approximately $24\,^\circ\mathrm{C}$
~ You calculated only the temperature rise $\Delta T \approx 24\,\mathrm{K}$; you must add the initial $10\,^\circ\mathrm{C}$.
> $\Delta T = 200/(2.0 \cdot 4.19) \approx 23.9\,\mathrm{K}$, so $T_2 \approx 33.9\,^\circ\mathrm{C}$. At a higher flow rate the outlet temperature would be even lower.

<<RACUN
vrednost: (2560.7-83.9)*100/3600 | 68.8
vrednost: (2748.1-84.4)*100/3600 | 73.99
vrednost: 500*0.3748 | 187.4
vrednost: sqrt(2*4190) | 91.5
vrednost: 4190/9.81 | 427.1
vrednost: 120.2+(2748.1-2706.2)/(2769.1-2706.2)*(150-120.2) | 140.1
vrednost: 1200/3600*4.19*55 | 76.8
vrednost: 1200*55/6 | 11000
vrednost: 2000*4.0*65/2368.9 | 219.5
vrednost: 120/2220 | 0.0541
vrednost: 191.8+0.9*2392.1 | 2344.7
vrednost: 12*(2344.69-3214.4+10)+120 | -10196.5
vrednost: 12*(2344.69-191.8)/41.9 | 616.6
vrednost: 1.18*40+397+1.07*560 | 1043.4
vrednost: 521.7/(4.19*20) | 6.23
kemija: C6H12O6 -> 2 C2H5OH + 2 CO2
vrednost: 2*(-288.3)+2*(-393.5)+1262.2 | -101.4
vrednost: 135/180.16*101400/3600 | 21.11
vrednost: 3800*12/3600-21.11-2 | -10.44
vrednost: 23.11*3600/3800 | 21.9
kemija: CH4 + 2 O2 -> CO2 + 2 H2O
vrednost: (40+2*34+0.56*30+9.63*29)*0.155 | 62.6
vrednost: 30/739.7 | 0.0406
vrednost: 739.7/802.3 | 0.922
vrednost: 1.4*293 | 410.2
vrednost: 150*60/(4.19*27) | 79.6
vrednost: (2*80+3*20)/5 | 44
vrednost: 0.5*1.005*90+5 | 50.2
vrednost: 10+200/(2*4.19) | 33.9
>>

:::simboli
Q | heat received by the system | | J | negative if the system gives it out
W | work received by the system | | J | negative if the system gives it out
U | internal energy | | J
\Delta U | change in internal energy | \Delta U = Q + W | J | closed system at rest
\Delta H | change in enthalpy of a closed system | | J
E | total energy of the matter in the system | | J
t | time | | s
\dot Q | heat flow rate into the system | | W
\dot W_t | technical power received by the system | | W | without the flow work of the streams
\dot m | mass flow rate | | kg/s
m | mass of matter in the vessel | | kg
e_t | specific energy of a stream including flow work | e_t = h + \frac{v^2}{2} + gz | J/kg
h, h_1, h_2 | specific enthalpy | h = u + p\hat V | J/kg | tables: kJ/kg
u | specific internal energy | | J/kg
p | pressure | | Pa
\hat V | specific volume | \hat V = \frac{1}{\rho} | m^3/kg
A | cross-sectional area | | m^2
\delta | a very small quantity (of an element or of time) | | | $\delta m$: mass of the element, $\delta l$: its length
l | length | | m
V | volume | | m^3
v, v_1, v_2 | flow velocity | | m/s
g | gravitational acceleration | | m/s^2
z | height | | m
\Delta z | height difference | | m
\Delta h | change in specific enthalpy (outlet − inlet) | \Delta h = h_2 - h_1 | J/kg
c_p | specific heat capacity at constant pressure | | J/(kg\,K)
c_V | specific heat capacity at constant volume | | J/(kg\,K)
T, T_1, T_2 | temperature | | K | also in °C
T_\mathrm{ref} | reference temperature | | K
T_t | melting temperature | | K
\Phi | heat flow rate transferred | | W
\dot m_1, \dot m_2 | mass flow rate at the inlet and the outlet | | kg/s | Example 1: $\dot m_1$ is the hot water flow rate
\dot m_h | cooling water flow rate | | kg/s
\Delta T_h | temperature rise of the cooling water | | K
\dot m_k | pulp flow rate | | kg/h
\dot m_p | steam flow rate | | kg/h
c_{p,k} | specific heat capacity of the pulp | | kJ/(kg\,K)
c_{p,l}, c_{p,s} | specific heat capacity of the melt and of solid aluminium | | kJ/(kg\,K)
h_p | specific enthalpy of steam | | kJ/kg
h_v | specific enthalpy at the inlet or of water | | kJ/kg | Example 2: water; filling a vessel: gas in the pipeline
w | mass fraction of dry matter in the mixture | | –
w_k | mass fraction of dry matter in the pulp | | –
x | dryness fraction of steam | | – | mass fraction of saturated steam
h' | specific enthalpy of saturated water | | kJ/kg
\Delta h_\mathrm{vap} | specific enthalpy of vaporisation | | kJ/kg
\Delta h_\mathrm{fus} | specific enthalpy of fusion | | kJ/kg
\bar h_i | molar enthalpy of substance $i$ relative to 25 °C | | kJ/mol
\dot n_i | molar flow rate of substance $i$ | | mol/s
\dot n | molar flow rate | | mol/s
\dot\xi | extent of reaction per unit time | | mol/s
\Delta_\mathrm{r} | change in a reaction | | | $\Delta_\mathrm{r}H$: enthalpy of reaction in kJ/mol
H | enthalpy | | J | in $\Delta_\mathrm{r}H$ and $\Delta_\mathrm{tv}H$ molar, kJ/mol
\Delta_\mathrm{tv} | change when a substance is formed from its elements | | | $\Delta_\mathrm{tv}H$: enthalpy of formation in kJ/mol
\nu_i | stoichiometric coefficient | | –
T_v | temperature of the inlet gas or liquid | | K
T_k | final temperature in the vessel | T_k = \frac{c_p}{c_V}T_v | K
\rho | density | | kg/m^3
P | heater power | P = \dot mc_p(T_2 - T_1) | W
:::
