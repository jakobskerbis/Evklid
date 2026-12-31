---
izvirnik: d2574670778c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Ana Kos is responsible for health and safety at work in a bus transport company. In January she receives three complaints from drivers on the route over the Korensko sedlo pass. They all say the same: after a few hours of driving their eyes sting and their lips crack, and in the morning the inside of the windscreen fogs up.

On a map of the route Ana marks the stops and temperatures. Outside it is about $0\,^\circ\mathrm{C}$ and foggy and damp, $80\,\%$. In the cabin it is a pleasant $22\,^\circ\mathrm{C}$. How can the air in the cabin be dry if the outside air is almost saturated with water? And if she is to have a humidifier installed: how much water per hour must it add?

For the answer she needs a different map: the **Mollier diagram** of moist air. On it every state of the air becomes a point, and every change becomes a path between two points.

## Razlaga

Start with the table. It tells you how much water vapour air can hold at most at a given temperature before the vapour starts to condense. Such air is called **saturated**. The values apply at normal atmospheric pressure $101.3\,\mathrm{kPa}$.

| $t$ [°C] | $p_s$ [Pa] | $\rho_s$ [g/m³] | $x_s$ [g/kg] |
|---|---|---|---|
| 0 | 611 | 4,85 | 3,77 |
| 5 | 872 | 6,80 | 5,40 |
| 10 | 1228 | 9,40 | 7,63 |
| 20 | 2339 | 17,3 | 14,7 |
| 22 | 2645 | 19,4 | 16,7 |
| 25 | 3169 | 23,0 | 20,1 |
| 30 | 4246 | 30,4 | 27,2 |

Read the columns from top to bottom. For every $10\,^\circ\mathrm{C}$ the maximum amount of vapour approximately doubles. So warm air is like a larger container.

The second column is the **saturation vapour pressure** $p_s$: the partial pressure of water vapour in saturated air. The **absolute humidity** $\rho_v$ is the mass of vapour in one cubic metre of air; the third column is its maximum value $\rho_s$. The fourth column is the maximum **humidity ratio** $x_s$: grams of vapour per kilogram of *dry* air. Both of the last two quantities tell you how much water there is in the air. For calculations with heating, $x$ is more convenient, because air expands when heated and $\rho_v$ changes, while the masses of dry air and vapour do not.

The **relative humidity** $\varphi$ tells you how full the container is: how much vapour there is in the air compared with the maximum possible amount at the same temperature. The outside air on Ana's route has $\varphi = 80\,\%$ at $0\,^\circ\mathrm{C}$. In the table you see $x_s = 3.77\,\mathrm{g/kg}$, so it contains approximately $0.8 \cdot 3.77 \approx 3.0$ grams of vapour per kilogram of dry air.

:::premisli
The fan draws this air into the cabin and the heater warms it to $22\,^\circ\mathrm{C}$. It neither adds nor removes water. Predict: will the relative humidity stay at $80\,\%$, rise or fall? To approximately what value?
---
It falls to approximately $18\,\%$. There is still about $3.0\,\mathrm{g/kg}$ of water, but the container now holds $16.7\,\mathrm{g/kg}$. That is why the drivers feel dry air even though it is damp outside.
:::

Now reverse the direction. You cool the air, the amount of vapour stays the same, but the container gets smaller. At some temperature the container is exactly full and $\varphi = 100\,\%$. This temperature is called the **dew point**. Below the dew point the excess vapour condenses into droplets: on a cold window, in fog or as dew on the grass.

All this is brought together in the **Mollier diagram** ($h$–$x$ diagram). Read it like a map:

- **The horizontal axis** (“longitude”) is the humidity ratio $x$ in $\mathrm{g/kg}$. Further to the right means more water.
- **The vertical axis** (“latitude”) is the temperature $t$. The lines of equal temperature (**isotherms**) are almost horizontal, rising slightly to the right.
- **The curves of constant relative humidity** fan out from the lower left corner. Dry air is at the top left, and the lowest curve is $\varphi = 100\,\%$.
- The curve $\varphi = 100\,\%$ is the **coast**. To the right below it is the **fog region**: there part of the water is in droplets.
- The slanting parallel lines that fall to the right are lines of constant **enthalpy** $h$: the energy of moist air per kilogram of dry air.

Every process is a path on this map:

| process | direction on the diagram | $x$ | $\varphi$ |
|---|---|---|---|
| heating | vertically up | the same | falls |
| cooling above the dew point | vertically down | the same | rises |
| cooling below the dew point | down to the coast, then along it | falls | $100\,\%$ |
| humidifying with steam | almost horizontally right | rises | rises |

The mixing of two air streams is a straight line between their two points. The mixture lies closer to the stream with the larger mass.

:::premisli
In winter you breathe out warm, almost saturated air into the cold outside air. Join the two points on the diagram with a straight line. Why does a small cloud of mist appear in front of your mouth?
---
The coast $\varphi = 100\,\%$ is curved: towards the right it becomes less and less steep. So the straight line between the warm saturated point and the cold point passes below the coast in between, into the fog region. At its temperature the mixture has more water than air can hold, and part of the vapour condenses into tiny droplets.
:::

Only now write down the symbols and the precise definitions. We treat moist air as a mixture of two ideal gases, dry air and water vapour, at total pressure $p$. By Dalton's law $p = p_z + p_v$, where $p_z$ and $p_v$ are the partial pressures of dry air and vapour.

**Definition (relative humidity).** Let moist air have temperature $t$ and partial vapour pressure $p_v$. The relative humidity is

$$\varphi = \frac{p_v}{p_s(t)},$$

where $p_s(t)$ is the saturation vapour pressure of water at the *same* temperature. For unsaturated air $0 \le \varphi < 1$, for saturated air $\varphi = 1$. Since for an ideal gas $\rho_v = p_v M_v/(RT)$ and $\rho_s = p_s M_v/(RT)$, at the same $T$ we also have $\varphi = \rho_v/\rho_s$ (to the accuracy of the ideal gas model).

**Definition (humidity ratio).** $x = m_v/m_z$ is the mass of vapour per mass of dry air in the same volume.

**Proposition.** If dry air and vapour are ideal gases at total pressure $p$, then

$$x = 0.622 \, \frac{p_v}{p - p_v}.$$

*Derivation.* Both gases occupy the same volume $V$ at the same $T$, so $m_v = p_v V M_v/(RT)$ and $m_z = p_z V M_z/(RT)$. You divide, and $V$, $R$, $T$ cancel: $x = \dfrac{M_v}{M_z}\,\dfrac{p_v}{p_z}$. You substitute $p_z = p - p_v$ and $M_v/M_z = 18.02/28.96 \approx 0.622$. For saturated air $x_s = 0.622\,p_s/(p - p_s)$; this is how the fourth column of the table was calculated.

**Definition (dew point).** The dew point $t_r$ is the temperature to which air must be cooled at constant $p$ and $x$ to become saturated: $p_s(t_r) = p_v$. It follows from the proposition that at constant $p$ and $x$, $p_v$ and therefore $t_r$ are also constant: the dew point depends on the amount of water, not on the temperature of the air.

The **enthalpy** of moist air $h$ is the enthalpy of $(1 + x)\,\mathrm{kg}$ of mixture that contains $1\,\mathrm{kg}$ of dry air; as zero we take dry air and liquid water at $0\,^\circ\mathrm{C}$. For unsaturated air, with $t$ in $^\circ\mathrm{C}$ and $x$ in $\mathrm{kg/kg}$, in $\mathrm{kJ/kg}$ of dry air it is

$$h = 1.005\, t + x\,(2501 + 1.86\, t)$$

The first term is the heating of dry air ($c_{p,z} = 1.005\,\mathrm{kJ/(kg\,K)}$), and the second is the latent heat of vaporisation of water at $0\,^\circ\mathrm{C}$ ($2501\,\mathrm{kJ/kg}$) and the heating of the vapour ($c_{p,v} = 1.86\,\mathrm{kJ/(kg\,K)}$). At $22\,^\circ\mathrm{C}$ and $x = 0.00302$ the air in Ana's cabin has an enthalpy of approximately $29.8\,\mathrm{kJ/kg}$.

**Balances for equipment.** In a steady state a constant mass flow rate of dry air $\dot m_z$ passes through a heater, humidifier or cooler. The water balance gives $\dot m_w = \dot m_z\,(x_2 - x_1)$, and the energy balance of a heater without added water gives $\dot Q = \dot m_z\,(h_2 - h_1)$.

**Proposition (adiabatic mixing).** If we mix streams $1$ and $2$ with dry air mass flow rates $\dot m_1$ and $\dot m_2$ without exchanging heat with the surroundings, then

$$x_M = \frac{\dot m_1 x_1 + \dot m_2 x_2}{\dot m_1 + \dot m_2}, \qquad h_M = \frac{\dot m_1 h_1 + \dot m_2 h_2}{\dot m_1 + \dot m_2}.$$

*Proof.* The balances of dry air, water and energy are $\dot m_M = \dot m_1 + \dot m_2$, $\dot m_M x_M = \dot m_1 x_1 + \dot m_2 x_2$ and $\dot m_M h_M = \dot m_1 h_1 + \dot m_2 h_2$; you divide by $\dot m_M$. From both equations it follows that $\dot m_1 (x_M - x_1) = \dot m_2 (x_2 - x_M)$, and likewise for $h$, so the line segment from $1$ to $M$ has the same gradient as the one from $M$ to $2$ (if $x_1 = x_2$, then also $x_M = x_1$ and all three points lie on the same vertical line). The point $M$ lies on the line segment $12$ in the $h$–$x$ diagram and divides it in the ratio $\overline{1M} : \overline{M2} = \dot m_2 : \dot m_1$ (the lever rule).

## Rešeni primeri

### Example 1: a hotel room at a stop

At a stop in Tarvisio Ana checks the drivers' room. The meter shows $20\,^\circ\mathrm{C}$ and an absolute humidity of $8.65\,\mathrm{g/m^3}$. What is the relative humidity?

**Podatki:** $t = 20\,^\circ\mathrm{C}$, $\rho_v = 8.65\,\mathrm{g/m^3}$, from the table $\rho_s(20\,^\circ\mathrm{C}) = 17.3\,\mathrm{g/m^3}$
**Iščemo:** the relative humidity $\varphi$

:::formula
$\varphi \approx \dfrac{\rho_v}{\rho_s}$
:::

**Rešitev:**

1. From the table you take the maximum absolute humidity at $20\,^\circ\mathrm{C}$, because relative humidity always compares with saturated air at the *same* temperature.
2. $\varphi = \dfrac{8.65}{17.3} = 0.5$.
3. Answer: the relative humidity is $50\,\%$, which is within the range that people find pleasant (approximately $40$ to $60\,\%$).

### Example 2: air from a mountain road in the cabin

The outside air is at $0\,^\circ\mathrm{C}$ and $\varphi_1 = 80\,\%$. The heater warms it to $22\,^\circ\mathrm{C}$. What are the humidity ratio and the new relative humidity? Describe the path on the Mollier diagram.

**Podatki:** $t_1 = 0\,^\circ\mathrm{C}$, $\varphi_1 = 0.80$, $t_2 = 22\,^\circ\mathrm{C}$, $p = 101\,325\,\mathrm{Pa}$, from the table $p_s(0\,^\circ\mathrm{C}) = 611\,\mathrm{Pa}$, $p_s(22\,^\circ\mathrm{C}) = 2645\,\mathrm{Pa}$
**Iščemo:** the humidity ratio $x$ and the relative humidity $\varphi_2$

:::formula
$p_v = \varphi_1 \, p_s(t_1)$, $\quad x = 0.622\,\dfrac{p_v}{p - p_v}$, $\quad \varphi_2 = \dfrac{p_v}{p_s(t_2)}$
:::

**Rešitev:**

1. Partial vapour pressure outside: $p_v = 0.80 \cdot 611 = 488.8$ pascals.
2. Humidity ratio: $x = 0.622 \cdot \dfrac{488.8}{101\,325 - 488.8} \approx 0.00302$, that is, $3.02\,\mathrm{g/kg}$.
3. The heater adds no water, so $x$ and $p_v$ stay the same. On the diagram the point moves vertically upwards.
4. $\varphi_2 = \dfrac{488.8}{2645} \approx 0.185$.
5. Answer: the humidity ratio stays at $3.0\,\mathrm{g/kg}$, and the relative humidity falls to approximately $18\,\%$. On the diagram the point moves vertically from near the coast across the fan of curves almost to $\varphi = 20\,\%$.

### Example 3: a humidifier and a heater for the cabin

Ana wants $22\,^\circ\mathrm{C}$ and $\varphi = 40\,\%$ in the cabin. The fan supplies the cabin with $300\,\mathrm{m^3/h}$ of the outside air from Example 2 ($0\,^\circ\mathrm{C}$, $80\,\%$); the flow rate is measured after the heater at $22\,^\circ\mathrm{C}$, where the density of dry air is approximately $1.2\,\mathrm{kg/m^3}$. The heater first warms the air to $22\,^\circ\mathrm{C}$, then a steam humidifier adds water; the temperature hardly changes during humidification. How much water per hour must the humidifier add, and what must the power of the heater be?

**Podatki:** $t_1 = 0\,^\circ\mathrm{C}$, $t_2 = 22\,^\circ\mathrm{C}$, $\varphi_3 = 0.40$, $p_s(22\,^\circ\mathrm{C}) = 2645\,\mathrm{Pa}$, $x_1 = 3.02\,\mathrm{g/kg}$, $V = 300\,\mathrm{m^3/h}$, $\rho = 1.2\,\mathrm{kg/m^3}$, $p = 101\,325\,\mathrm{Pa}$
**Iščemo:** the mass flow rate of water $m_w$ in $\mathrm{kg/h}$ and the power of the heater $\dot Q$ in $\mathrm{kW}$

:::formula
$x_3 = 0.622\,\dfrac{\varphi_3 p_s}{p - \varphi_3 p_s}$, $\quad m_w = \rho V \,(x_3 - x_1)$
$h = 1.005\,t + x\,(2501 + 1.86\,t)$, $\quad \dot Q = \rho V\,(h_2 - h_1)$
:::

**Rešitev:**

1. Target partial vapour pressure: $0.40 \cdot 2645 = 1058$ pascals.
2. Target humidity ratio: $x_3 = 0.622 \cdot \dfrac{1058}{101\,325 - 1058} \approx 0.00656$, that is, $6.56\,\mathrm{g/kg}$.
3. Every kilogram of dry air needs $6.56 - 3.02 = 3.54$ grams of water. On the diagram this is a path almost horizontally to the right from the point in Example 2.
4. Mass flow rate of dry air: $1.2 \cdot 300 = 360$ kilograms per hour.
5. $m_w = 360 \cdot 3.54 = 1274.4$ grams per hour.
6. The heater adds no water, so for it $\dot Q = \rho V\,(h_2 - h_1)$ at $x = x_1 = 0.00302$. Before the heater: $h_1 = 1.005 \cdot 0 + 0.00302 \cdot 2501 \approx 7.55\,\mathrm{kJ/kg}$.
7. After the heater: $h_2 = 1.005 \cdot 22 + 0.00302 \cdot (2501 + 1.86 \cdot 22) \approx 22.11 + 7.68 = 29.79\,\mathrm{kJ/kg}$.
8. $\dot Q = 360 \cdot (29.79 - 7.55) = 360 \cdot 22.24 \approx 8006\,\mathrm{kJ/h}$; you divide by $3600\,\mathrm{s/h}$ and get $2.22\,\mathrm{kW}$.
9. Answer: the humidifier must add approximately $1.3\,\mathrm{kg}$ of water per hour, which is more than a litre per hour of driving, and the heater must have a power of approximately $2.2\,\mathrm{kW}$.

### Example 4: your turn

When the air in the cabin is at $22\,^\circ\mathrm{C}$ and $40\,\%$, the edge of the windscreen is cooled to $5\,^\circ\mathrm{C}$. Will it fog up?

**Podatki:** $p_v = 1058\,\mathrm{Pa}$ (from Example 3), temperature of the glass $5\,^\circ\mathrm{C}$, from the table $p_s(5\,^\circ\mathrm{C}) = 872\,\mathrm{Pa}$
**Iščemo:** whether the glass is below the dew point

:::formula
The glass fogs up if $p_v > p_s(t_{\text{glass}})$.
:::

**Rešitev:**

1. Next to the glass the air cools, but $p_v$ stays the same, because it loses no water until it reaches the dew point.
2. Compare $p_v$ with $p_s$ at $5\,^\circ\mathrm{C}$ and decide.

:::premisli
What do you get? Between which temperatures in the table is the dew point?
---
$1058\,\mathrm{Pa} > 872\,\mathrm{Pa}$, so the glass fogs up. The dew point is between $5$ and $10\,^\circ\mathrm{C}$ (at $10\,^\circ\mathrm{C}$ we have $p_s = 1228\,\mathrm{Pa}$), approximately $8\,^\circ\mathrm{C}$. That is why the glass must be heated or have dry air blown onto it.
:::

## Pogoste napake

- **Heating does not preserve relative humidity.** Anyone who thinks that $\varphi = 80\,\%$ stays the same because we added no water is confusing the amount of water with how full the container is. What stays the same is $x$; $\varphi$ falls because $p_s$ increases rapidly with temperature.
- **“Warm air is drier because it has less water.”** Warm air often has the same amount of water or more, but a larger capacity. The dryness you feel is a low $\varphi$, not a small $x$.
- **Comparing with the wrong temperature.** When calculating $\varphi$ you divide by the saturation value at the temperature of *this* air, not of the outside air or any other.
- **Confusing $\rho_v$ and $x$.** The first is in $\mathrm{g/m^3}$, the second in $\mathrm{g/kg}$ of dry air. The numbers are similar, but do not mix them in the same equation; the Mollier diagram uses $x$.
- **Heating as a horizontal path.** On the Mollier diagram temperature is the vertical axis, so heating without adding water runs vertically; you move horizontally when you change $x$.

## Povzetek

- The absolute humidity $\rho_v$ (g of vapour per m³ of air) and the humidity ratio $x$ (g of vapour per kg of dry air) tell you how much water there is in the air.
- The relative humidity $\varphi = p_v/p_s$ tells you how close to saturation the air is; $p_s$ approximately doubles for every $10\,^\circ\mathrm{C}$.
- Heating preserves $x$ but $\varphi$ falls; cooling to the dew point raises $\varphi$ to $100\,\%$, and below it the vapour condenses.
- $x = 0.622\,p_v/(p - p_v)$; $h = 1.005\,t + x(2501 + 1.86\,t)$.
- Mollier ($h$–$x$) diagram: $x$ horizontal, $t$ vertical, curves of $\varphi$ and slanting lines of $h$; heating is a vertical path, humidifying with steam almost horizontal, mixing a straight line.
- For comfort at the workplace a relative humidity of approximately $40$ to $60\,\%$ is suitable.

## Za izpit

You should be able to state:

- the precise definitions of relative humidity ($\varphi = p_v/p_s(t)$ at the *same* temperature), humidity ratio ($x = m_v/m_z$), absolute humidity and dew point ($p_s(t_r) = p_v$ at constant $p$ and $x$);
- the derivation of $x = 0.622\,p_v/(p - p_v)$ from Dalton's law and the ideal gas equation, and the conditions under which it holds (ideal gases, total pressure $p$);
- the enthalpy $h = 1.005\,t + x(2501 + 1.86\,t)$: the meaning of each term and the reference state;
- the water and energy balances for a heater and a humidifier, and the proof that the mixture lies on the line segment between the points of the two streams (the lever rule);
- how heating, cooling below the dew point, humidifying and mixing run on the Mollier diagram.

### Task 1

A laboratory's air-conditioning unit mixes outside air ($0\,^\circ\mathrm{C}$, $80\,\%$, $x_1 = 3.02\,\mathrm{g/kg}$, $h_1 = 7.55\,\mathrm{kJ/kg}$; mass flow rate of dry air $2000\,\mathrm{kg/h}$) with recirculated air from the laboratory ($22\,^\circ\mathrm{C}$, $50\,\%$; mass flow rate of dry air $6000\,\mathrm{kg/h}$). A heater then warms the mixture to $22\,^\circ\mathrm{C}$. The pressure is $101\,325\,\mathrm{Pa}$; take the saturation pressures from the table in the explanation. (a) Calculate $x$, $h$ and the temperature of the mixture. (b) Does fog appear in the mixing chamber? (c) What is the power of the heater, and what is the relative humidity of the air that goes into the laboratory?

**Rešitev:**

1. Recirculated air: $p_{v2} = 0.50 \cdot 2645 = 1322.5\,\mathrm{Pa}$ and $x_2 = 0.622 \cdot \dfrac{1322.5}{101\,325 - 1322.5} \approx 0.00823$, that is, $8.23\,\mathrm{g/kg}$.
2. $h_2 = 1.005 \cdot 22 + 0.00823 \cdot (2501 + 1.86 \cdot 22) \approx 22.11 + 20.92 = 43.03\,\mathrm{kJ/kg}$.
3. Mixing (water balance): $x_M = \dfrac{2000 \cdot 3.02 + 6000 \cdot 8.23}{8000} = \dfrac{55\,420}{8000} \approx 6.93\,\mathrm{g/kg}$.
4. Mixing (energy balance): $h_M = \dfrac{2000 \cdot 7.55 + 6000 \cdot 43.03}{8000} = \dfrac{273\,280}{8000} = 34.16\,\mathrm{kJ/kg}$.
5. You get the temperature by solving the equation for $h$ for $t$ and substituting $x_M = 0.00693\,\mathrm{kg/kg}$: $t_M = \dfrac{h_M - 2501\,x_M}{1.005 + 1.86\,x_M} = \dfrac{34.16 - 17.33}{1.0179} \approx 16.5\,^\circ\mathrm{C}$.
6. Partial vapour pressure in the mixture: from $x = 0.622\,p_v/(p - p_v)$ it follows that $p_v = \dfrac{x\,p}{0.622 + x} = \dfrac{0.00693 \cdot 101\,325}{0.62893} \approx 1116\,\mathrm{Pa}$.
7. Since $p_s(10\,^\circ\mathrm{C}) = 1228\,\mathrm{Pa} > 1116\,\mathrm{Pa}$ and $p_s$ increases with temperature, the dew point is below $10\,^\circ\mathrm{C}$ (between $5$ and $10\,^\circ\mathrm{C}$), while the mixture is at $16.5\,^\circ\mathrm{C}$. There is no fog.
8. After the heater: $h_4 = 1.005 \cdot 22 + 0.00693 \cdot (2501 + 1.86 \cdot 22) \approx 22.11 + 17.62 = 39.73\,\mathrm{kJ/kg}$.
9. $\dot Q = 8000 \cdot (39.73 - 34.16) = 44\,560\,\mathrm{kJ/h}$, which is $44\,560/3600 \approx 12.4\,\mathrm{kW}$.
10. $\varphi_4 = \dfrac{1116}{2645} \approx 0.42$.
11. Answer: the mixture has $x \approx 6.93\,\mathrm{g/kg}$, $h \approx 34.2\,\mathrm{kJ/kg}$ and $t \approx 16.5\,^\circ\mathrm{C}$; there is no fog, because the dew point is below $10\,^\circ\mathrm{C}$. The heater needs approximately $12.4\,\mathrm{kW}$, and the air entering the laboratory is at $22\,^\circ\mathrm{C}$ and $\varphi \approx 42\,\%$.

### Task 2

Define relative humidity and humidity ratio precisely and state the conditions under which $x = 0.622\,p_v/(p - p_v)$ holds. Derive this relationship. Then decide, with justification, whether $x$, the dew point and $\varphi$ change when moist air is heated at constant pressure without adding water.

**Rešitev:**

1. Let moist air have temperature $t$ and partial vapour pressure $p_v$. The relative humidity is $\varphi = p_v/p_s(t)$, where $p_s(t)$ is the saturation vapour pressure at the same temperature. The humidity ratio is $x = m_v/m_z$, the mass of vapour per mass of dry air.
2. Conditions: dry air and vapour are ideal gases that occupy the same volume at the same temperature, and the total pressure is $p = p_z + p_v$ (Dalton's law).
3. For each gas $m_i = p_i V M_i/(RT)$, so $x = \dfrac{M_v}{M_z} \cdot \dfrac{p_v}{p_z} = \dfrac{18.02}{28.96} \cdot \dfrac{p_v}{p - p_v} \approx 0.622\,\dfrac{p_v}{p - p_v}$.
4. On heating without adding water, $m_v$ and $m_z$ do not change, so $x$ is constant.
5. From the relationship in step 3, solved for $p_v = x\,p/(0.622 + x)$, it follows that at constant $x$ and $p$, $p_v$ is also constant. The dew point is determined by $p_s(t_r) = p_v$, so it does not change.
6. $p_s(t)$ is strictly increasing with temperature, while $p_v$ is constant, so $\varphi = p_v/p_s(t)$ decreases.
7. Answer: $x$ and the dew point stay the same, $\varphi$ falls; on the Mollier diagram this is a vertical path upwards.

## Drugače: Z analogijo

The air is a bus, the water vapour molecules are passengers.

- The number of passengers is the humidity ratio $x$.
- The number of seats is $x_s$ and depends on the temperature: warm air is a long articulated bus, cold air is a minibus.
- The percentage of seats occupied is the relative humidity $\varphi$.

When you heat the outside air, you move the passengers from the minibus to the articulated bus. The number of passengers is the same but there are many more seats, so the bus is almost empty: $\varphi$ falls from $80$ to $18\,\%$. When you cool the air, the bus gets smaller. The dew point is the moment when all the seats are taken. If the bus gets even smaller, some passengers have to get off: these are the droplets on the window.

The analogy has its limits: the “seats” in the air are not real places. Vapour and air are a mixture of gases, and $p_s$ is a property of water at that temperature.

## Drugače: Uporaba v stroki

- **Air conditioning of laboratories and cleanrooms.** In winter an air-conditioning unit heats and humidifies the air; in summer it cools it below the dew point to remove water and then reheats it. The designer reads the power of the heater and the cooler and the water consumption as differences in $h$ and $x$ on the Mollier diagram.
- **Dryers in the chemical and food industries.** The air is heated in a heater, $\varphi$ falls and the air can take up moisture from the product. Since it takes up the water almost adiabatically, $h$ stays approximately constant, and from the difference in $x$ you calculate how much air you need per kilogram of evaporated water.
- **Insulation of cold pipes and equipment.** A cooling-water pipe that is colder than the dew point of the air in the hall gets wet with condensation and corrodes; the outer surface of the insulation must be above the dew point.
- **Conditioning of samples.** Hygroscopic substances, paper and polymers are kept in a standard atmosphere before weighing or mechanical testing, for example $23\,^\circ\mathrm{C}$ and $50\,\%$ (ISO 554), because their mass and properties change with moisture.
- **Psychrometer.** We measure humidity with a dry-bulb and a wet-bulb thermometer; the temperature difference is larger when $\varphi$ is lower.

## Preveri se

? Three of these values tell you how much water there is in the air, one does not. Which is the odd one out?
- $7.8\,\mathrm{g/m^3}$
~ This is the absolute humidity: the mass of vapour in a cubic metre of air.
- $6.6\,\mathrm{g/kg}$ of dry air
~ This is the humidity ratio $x$, the axis of the Mollier diagram. It tells you the mass of vapour.
- dew point $8\,^\circ\mathrm{C}$
~ The dew point is determined only by the amount of vapour: more vapour means a higher dew point.
+ relative humidity $40\,\%$
> Relative humidity tells you only how close to saturation the air is. The same $40\,\%$ at $0\,^\circ\mathrm{C}$ and at $30\,^\circ\mathrm{C}$ means very different amounts of water.

? Air is at $25\,^\circ\mathrm{C}$ and has an absolute humidity of $6.9\,\mathrm{g/m^3}$. What is the relative humidity? Use the table from the explanation.
- $6.9\,\%$
~ Absolute humidity in $\mathrm{g/m^3}$ is not a percentage. You must divide it by the saturation value.
- $40\,\%$
~ You divided by the saturation value at $20\,^\circ\mathrm{C}$ ($17.3\,\mathrm{g/m^3}$). You must take the temperature of this air.
+ $30\,\%$
- $70\,\%$
~ $70\,\%$ is missing before saturation; the relative humidity is the filled part, not the missing one.
> $\varphi \approx \dfrac{\rho_v}{\rho_s} = \dfrac{6.9}{23.0} = 0.30$, that is, $30\,\%$.

? In winter the relative humidity in a heated office falls to $20\,\%$, even though it is foggy outside. What is the cause?
- Radiators use up water from the air.
~ A heater does not remove water; the humidity ratio $x$ stays the same.
+ Heating preserves the amount of water, but the saturation vapour pressure increases greatly with temperature.
- Warm air contains less water than cold air.
~ Warm air can contain more water. Here the amount of water is the same, only the capacity is larger.
> On heating, the point on the Mollier diagram moves vertically upwards: $x$ stays the same, $p_s$ increases, $\varphi = p_v/p_s$ falls.

? Solution of a problem: air at $0\,^\circ\mathrm{C}$ and $80\,\%$ is heated to $22\,^\circ\mathrm{C}$. (1) $x = 0.8 \cdot 3.77 \approx 3.0\,\mathrm{g/kg}$. (2) The heater adds no water, so $\varphi = 80\,\%$ stays the same. (3) On the diagram the point moves vertically up. Which step is wrong?
- Step (1)
~ The step is correct: at $80\,\%$ the air contains $80\,\%$ of the maximum humidity ratio $x_s = 3.77\,\mathrm{g/kg}$.
+ Step (2)
- Step (3)
~ The step is correct: temperature is the vertical axis, and $x$ does not change.
> Without added water it is $x$ that stays the same, not $\varphi$. At $22\,^\circ\mathrm{C}$ we have $x_s = 16.7\,\mathrm{g/kg}$, so $\varphi \approx 3.0/16.7 \approx 18\,\%$.

? You step out of an air-conditioned hotel in Singapore ($22\,^\circ\mathrm{C}$) onto the street: $31\,^\circ\mathrm{C}$ and $75\,\%$ ($p_s(31\,^\circ\mathrm{C}) \approx 4495\,\mathrm{Pa}$). Your glasses fog up instantly. Why?
- Because in the heat the glass warms up above the temperature of the air.
~ The glass is colder than the air, not warmer. It is a cold surface that fogs up.
+ Because $p_v = 0.75 \cdot 4495 \approx 3371\,\mathrm{Pa}$ is greater than $p_s(22\,^\circ\mathrm{C}) = 2645\,\mathrm{Pa}$: the lenses are below the dew point (about $26\,^\circ\mathrm{C}$).
- Because the outside air is at $75\,\%$, which is already above the condensation limit.
~ Condensation starts only at $\varphi = 100\,\%$ next to a cold surface, not at $75\,\%$.
> The air next to the cold glass cools to $22\,^\circ\mathrm{C}$, where it can have a partial vapour pressure of at most $2645\,\mathrm{Pa}$. Since it has $3371\,\mathrm{Pa}$, the excess vapour condenses.

:::simboli
\varphi | relative humidity | \varphi = \dfrac{p_v}{p_s} | – | between 0 and 1 or in %
p_v | partial pressure of water vapour | p_v = \varphi \, p_s | Pa
p_s | saturation vapour pressure | | Pa | depends only on temperature
p | total air pressure | | Pa | normal $101\,325\,\mathrm{Pa}$
x | humidity ratio | x = 0.622 \, \dfrac{p_v}{p - p_v} | kg/kg | in g/kg in tables and the diagram
h | enthalpy of moist air | h = 1.005\, t + x\,(2501 + 1.86\, t) | kJ/kg | per kg of dry air
t | temperature | | °C
\rho_v | absolute humidity | | g/m^3 | mass of vapour in $1\,\mathrm{m^3}$ of air
\rho_s | maximum absolute humidity | | g/m^3 | saturated air at the same $t$
t_1 | outside temperature | | °C
t_2 | temperature in the cabin | | °C
\varphi_1 | outside relative humidity | | –
\varphi_2 | relative humidity after heating | \varphi_2 = \dfrac{p_v}{p_s(t_2)} | –
\varphi_3 | desired relative humidity | | –
x_1 | humidity ratio of the outside air | | g/kg
x_3 | desired humidity ratio | x_3 = 0.622\,\dfrac{\varphi_3 p_s}{p - \varphi_3 p_s} | g/kg
m_w | mass flow rate of water from the humidifier | m_w = \rho V (x_3 - x_1) | kg/h
\rho | density of dry air | | kg/m^3
V | volumetric flow rate of air | | m^3/h
t_{\text{glass}} | temperature of the glass | | °C
p_z | partial pressure of dry air | p_z = p - p_v | Pa
t_r | dew point | p_s(t_r) = p_v | °C
\dot Q | heat flow rate (power of the heater) | \dot Q = \dot m_z (h_2 - h_1) | kW
\dot m_z | mass flow rate of dry air | | kg/h
x_M | humidity ratio of the mixture | x_M = \dfrac{\dot m_1 x_1 + \dot m_2 x_2}{\dot m_1 + \dot m_2} | g/kg
\dot m_1 | mass flow rate of dry air in stream 1 | | kg/h
\dot m_2 | mass flow rate of dry air in stream 2 | | kg/h
h_M | enthalpy of the mixture | h_M = \dfrac{\dot m_1 h_1 + \dot m_2 h_2}{\dot m_1 + \dot m_2} | kJ/kg
:::
