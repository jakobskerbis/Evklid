---
izvirnik: d1f415ef86ad
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

“We sterilise the infusion solution at $121\,^\circ\mathrm{C}$. Water boils at $100\,^\circ\mathrm{C}$, so during sterilisation there is only steam left in the bottle,” a colleague explains before the lab class. Another objects that after the procedure the bottle is still full. Who is right, and what is wrong with the statement?

Both are talking about temperature, but neither mentions **pressure**. It is precisely pressure that decides whether water is liquid at a given temperature. A pharmacist uses it to dry sensitive vaccines at $-40\,^\circ\mathrm{C}$, a chemist uses a rotary evaporator to remove a solvent without destroying the extract, and a metallurgist needs to know why zinc is disappearing from his brass in a vacuum furnace. By the end of the explanation you will refute the claim about the bottle with numbers.

## Razlaga

### What counts as a phase

**Definition.** A phase is a part of a system that is uniform throughout in chemical composition and physical state and is separated from the other parts by a boundary. Ten ice cubes in water are two phases, not eleven: all the cubes are the same phase. At ordinary pressures gases always mix into a single phase.

**Definition.** The number of components $C$ is the smallest number of independent substances with which we can describe the composition of all the phases. For pure water $C = 1$, for a solution of table salt $C = 2$.

### Three experiments with the same substance

Take ice at $-20\,^\circ\mathrm{C}$ and heat it slowly at three different constant pressures.

| Pressure | What happens |
|---|---|
| $101\,\mathrm{kPa}$ | melts at $0\,^\circ\mathrm{C}$, boils at $100\,^\circ\mathrm{C}$ |
| $205\,\mathrm{kPa}$ | melts at $0\,^\circ\mathrm{C}$, boils at $121\,^\circ\mathrm{C}$ |
| $0.1\,\mathrm{kPa}$ | there is no liquid; at $-20\,^\circ\mathrm{C}$ the ice turns directly into vapour |

The melting point hardly moves, the boiling point moves a great deal. Below a certain pressure, moreover, the liquid disappears from the story altogether. We collect all the experiments in one picture, the **phase diagram**: every point is a pair $(T, p)$, and the regions tell us which phase is stable.

:::risba graf
opis: The phase diagram of water. The horizontal axis is temperature from −60 to 160 °C, the vertical axis is pressure in kilopascals on a logarithmic scale from 0.001 to 1000. Ice is at the top left, water at the top right, vapour at the bottom. The sublimation, vaporisation and melting curves meet at the triple point at 0.01 °C and 0.61 kPa. On the vaporisation curve 100 °C at 101 kPa and 121 °C at 205 kPa are marked.
x: -60 .. 160 | 20 | T [°C]
y: -3 .. 3 | 1 | p [kPa]
oznake: ne
oznakax: -40 | −40
oznakax: 0 | 0
oznakax: 40 | 40
oznakax: 100 | 100
oznakay: -2 | 0,01
oznakay: -1 | 0,1
oznakay: 1 | 10
oznakay: 2 | 100
oznakay: 3 | 1000
f: -0,2135 - 2669*(1/(x+273,15) - 1/273,16) | oranžna debelo | -60 .. 0
f: -0,2135 - 2262*(1/(x+273,15) - 1/273,16) | modra debelo | 0 .. 150
črta: 0; -0,2135 -> 0; 3 | siva debelo
točka: 0; -0,2135 | triple point | pod desno
točka: 100; 2,006 | 100 °C | pod desno
točka: 121; 2,312 | 121 °C | nad levo
napis: -30; 1,5 | ICE | sredina
napis: 45; 2 | WATER | sredina
napis: 100; -1,5 | VAPOUR | sredina
podnapis: Water: the pressure is on a logarithmic scale
:::

### How many quantities can you choose

Now see how much freedom you have at different places in the picture.

- In the liquid region you can change $T$ and $p$ a little and it stays liquid: **two** free choices.
- On a curve, where two phases are in contact, choosing $T$ already fixes $p$: **one** choice.
- At the triple point there are three phases at once, and both temperature and pressure are exactly fixed: **no** choice.

Each additional phase takes away one degree of freedom. The pattern has a name.

**Theorem (Gibbs phase rule).** In a system with $C$ components and $P$ phases at equilibrium, with no chemical reactions between the components and with only pressure–volume work, the number of degrees of freedom is

$$F = C - P + 2.$$

**Proof.** We describe the state by $T$, $p$ and the composition of each phase. The composition of one phase is given by $C - 1$ mole fractions, because their sum is $1$. The number of variables is therefore $2 + P(C - 1)$. At equilibrium each component has the same chemical potential in all the phases (we prove this in the next section), which gives $P - 1$ equations per component, $C(P - 1)$ in total. The difference is

$$2 + P(C - 1) - C(P - 1) = C - P + 2.$$

If the pressure is prescribed, e.g. because the vessel is open, we lose one choice and $C - P + 1$ remain. In that case we count the air above the sample neither among the phases nor among the components.

### Why the boundary exists at all

You already know that at constant $T$ and $p$ the Gibbs energy $G$ decreases spontaneously. For a pure substance the chemical potential $\mu$ is simply the Gibbs energy of one mole.

**Theorem.** Phases $\alpha$ and $\beta$ are in equilibrium at given $T$ and $p$ if and only if $\mu^\alpha = \mu^\beta$.

**Proof.** Let $\mathrm{d}n$ moles of the substance pass from $\alpha$ to $\beta$. The change is

$$\mathrm{d}G = (\mu^\beta - \mu^\alpha)\,\mathrm{d}n.$$

If the potentials are not equal, a transfer in the right direction can lower $G$ further, so there is no equilibrium. If they are equal, $\mathrm{d}G = 0$ for every $\mathrm{d}n$.

The stable phase is therefore the one with the **lowest** $\mu$. From $\mathrm{d}\mu = -S_\mathrm{m}\,\mathrm{d}T + V_\mathrm{m}\,\mathrm{d}p$ we read that $\mu$ decreases with rising temperature with a gradient of $-S_\mathrm{m}$. Entropy changes only slowly with temperature, so the lines are almost straight. The solid has the smallest molar entropy and the gas the largest; the line of the solid is therefore the least steep and the line of the gas the steepest.

:::skica trojna-tocka/voda
opis: An interactive sketch. At the top are the falling lines of the chemical potential of ice, water and vapour, at the bottom the phase diagram of water with the same temperature axis. The student drags a point across the phase diagram; it starts at 25 °C and 101 kPa, where the line of water is the lowest. When the student lowers the pressure, the vapour line moves down and the boiling point approaches the melting point; at 0.61 kPa all three lines intersect at the triple point. At 0.1 kPa ice sublimes at −20 °C.
:::

In the app, drag the point on the lower diagram downwards, that is, lower the pressure. The vapour line moves down, and its intersection with the line of water approaches the melting point. At $0.61\,\mathrm{kPa}$ all three lines intersect at one point: this is the triple point. Lower still, the line of the liquid is nowhere the lowest, so ice **sublimes**, turning directly into vapour. At $0.1\,\mathrm{kPa}$ this happens at $-20\,^\circ\mathrm{C}$, as in the third experiment.

:::premisli
Ice and water are almost incompressible, so an increase in pressure raises their lines by $V_\mathrm{m}\Delta p$. Ice has a larger molar volume than water. Predict which way the melting point of ice moves under high pressure.
---
The line of ice rises more than the line of water, so the intersection moves to the left: the melting point is **lowered** (for ordinary ice up to approximately $200\,\mathrm{MPa}$). For most substances the solid is denser than the liquid, and the melting point rises with pressure.
:::

### How steep the boundary is

Let the point slide along the boundary between $\alpha$ and $\beta$. Since the potentials stay equal, their changes are equal too.

**Derivation (Clapeyron equation).** From $\mathrm{d}\mu^\alpha = \mathrm{d}\mu^\beta$ it follows that $-S^\alpha\,\mathrm{d}T + V^\alpha\,\mathrm{d}p = -S^\beta\,\mathrm{d}T + V^\beta\,\mathrm{d}p$ (molar quantities). We rearrange to $\mathrm{d}p/\mathrm{d}T = \Delta_\mathrm{trs}S/\Delta_\mathrm{trs}V$. A transition at equilibrium is reversible, so $\Delta_\mathrm{trs}S = \Delta_\mathrm{trs}H/T$ and

$$\frac{\mathrm{d}p}{\mathrm{d}T} = \frac{\Delta_\mathrm{trs}H}{T\,\Delta_\mathrm{trs}V}.$$

The equation is **exact** and holds for every boundary between two phases of a pure substance; the label tr stands for transition. Let us check ice: $\Delta_\mathrm{fus}H = 6010\,\mathrm{J/mol}$, and the volume decreases by $1.63\,\mathrm{cm^3/mol}$ on melting. The gradient is

$$\frac{6010}{273.15 \cdot (-1.63 \cdot 10^{-6})} = -1.35 \cdot 10^{7}\,\mathrm{Pa/K}.$$

To lower the melting point by one kelvin you need as much as $135\,\mathrm{bar}$. That is why the grey line on the diagram looks vertical.

### A pattern in vapour pressures

The **vapour pressure** is the pressure of a vapour in equilibrium with the liquid or solid. For water the measured values are:

| $T$ [°C] | $p$ [kPa] | $\ln(p/\mathrm{kPa})$ |
|---|---|---|
| $20$ | $2.34$ | $0.850$ |
| $40$ | $7.38$ | $1.999$ |
| $60$ | $19.9$ | $2.991$ |
| $80$ | $47.4$ | $3.859$ |
| $100$ | $101.3$ | $4.618$ |

The first $20$ degrees increase the pressure by a factor of $3.2$, the last only by a factor of $2.1$. The growth is therefore neither a straight line nor a pure exponential function of temperature. But try dividing the increment of $\ln p$ by the change in $1/T$: you get $-5272$; $-5174$; $-5106$ and $-5004\,\mathrm{K}$. Almost the same number! $\ln p$ is approximately a linear function of $1/T$.

**Derivation (Clausius–Clapeyron equation).** The reason is hidden in the Clapeyron equation when one phase is a vapour. We need three assumptions:

1. the volume of the liquid (or solid) is negligible compared with the volume of the vapour,
2. the vapour is an ideal gas, $V_\mathrm{m} = RT/p$,
3. $\Delta_\mathrm{vap}H$ is constant in the chosen range.

The first two give $\mathrm{d}p/\mathrm{d}T = p\,\Delta_\mathrm{vap}H/(RT^2)$, or

$$\frac{\mathrm{d}\ln p}{\mathrm{d}T} = \frac{\Delta_\mathrm{vap}H}{RT^2}.$$

With the third we integrate:

$$\ln\frac{p_2}{p_1} = -\frac{\Delta_\mathrm{vap}H}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$$

The gradient of the line is $-\Delta_\mathrm{vap}H/R$. From the measured $-5272$ to $-5004\,\mathrm{K}$ we thus get from $43.8$ to $41.6\,\mathrm{kJ/mol}$: the enthalpy of vaporisation of water falls slightly with temperature, so the points do not lie exactly on a straight line. The form is the same as that of the van 't Hoff equation, and this is no coincidence, because for $\mathrm{H_2O(l) \rightleftharpoons H_2O(g)}$ the equilibrium constant is simply $K = p/p^\circ$. For sublimation we use the same equation with $\Delta_\mathrm{sub}H$.

:::premisli
Why is the sublimation curve at the triple point always steeper than the vaporisation curve?
---
Enthalpy is a state function: the path solid → gas is equal to the path solid → liquid → gas. At the triple point, therefore, $\Delta_\mathrm{sub}H = \Delta_\mathrm{fus}H + \Delta_\mathrm{vap}H$. The enthalpy of fusion is positive, so the enthalpy of sublimation is larger. Both curves have the same $T$ there and almost the same volume change $RT/p$, so by the Clapeyron equation the gradient is larger too.
:::

### What the boiling point is and who is right

A liquid **evaporates** from its surface at any temperature, as long as the vapour above it is not saturated. It **boils** only when its vapour pressure reaches the external pressure; then bubbles of vapour can survive inside it. The **normal boiling point** is the temperature at which the vapour pressure is $101.325\,\mathrm{kPa}$. A boiling point without a stated pressure is an unfinished sentence.

The colleague's mistake is now obvious: $100\,^\circ\mathrm{C}$ holds only at normal pressure. An autoclave, a pressure vessel for sterilisation, is filled with saturated steam at approximately $205\,\mathrm{kPa}$. This point lies exactly on the vaporisation curve, so water at $121\,^\circ\mathrm{C}$ can stay liquid. In a bottle with a little air the pressure is even higher than the vapour pressure, and the solution does not boil at all.

The vaporisation curve stops at its upper end at the **critical point** (for water $374\,^\circ\mathrm{C}$ and $22.1\,\mathrm{MPa}$). There the densities of the liquid and the vapour become equal and the boundary between them disappears. Above the critical temperature and pressure we speak of a **supercritical fluid**.

## Rešeni primeri

### Example 1 (easier): the pressure in an autoclave

What must the pressure of saturated steam be for sterilisation to take place at $121\,^\circ\mathrm{C}$? The normal boiling point of water is $100\,^\circ\mathrm{C}$, the enthalpy of vaporisation $40.7\,\mathrm{kJ/mol}$. What will a pressure gauge that measures the excess pressure relative to the surroundings ($101.3\,\mathrm{kPa}$) then show?

**Podatki:** $T_1 = 373.15\,\mathrm{K}$, $p_1 = 101.3\,\mathrm{kPa}$, $T_2 = 394.15\,\mathrm{K}$, $\Delta_\mathrm{vap}H = 40\,700\,\mathrm{J/mol}$
**Iščemo:** the pressure $p_2$ and the gauge pressure

:::formula
$\ln\dfrac{p_2}{p_1} = \dfrac{\Delta_\mathrm{vap}H}{R}\left(\dfrac{1}{T_1} - \dfrac{1}{T_2}\right)$
:::

**Rešitev:**

1. Since $T_2 > T_1$, the difference in this order is positive:

$$\frac{1}{373.15} - \frac{1}{394.15} = 1.428 \cdot 10^{-4}\,\mathrm{K^{-1}}$$

2. We multiply by $\Delta_\mathrm{vap}H/R$:

$$\ln\frac{p_2}{p_1} = \frac{40\,700}{8.314} \cdot 1.428 \cdot 10^{-4} = 0.699$$

3. $p_2 = 101.3 \cdot e^{0.699} = 203.8\,\mathrm{kPa}$, and the gauge pressure is $203.8 - 101.3 = 102.5\,\mathrm{kPa}$.
4. Answer: a pressure of $204\,\mathrm{kPa}$ is needed, and the gauge shows approximately $1\,\mathrm{bar}$. Tables give $205\,\mathrm{kPa}$, so the approximation is very good.

### Example 2: the solvent from a plant extract

A chemist has extracted a medicinal substance with ethanol, but above $40\,^\circ\mathrm{C}$ the substance decomposes. In a rotary evaporator, where the flask rotates under reduced pressure, he sets $10.0\,\mathrm{kPa}$. At what temperature does ethanol boil? The normal boiling point is $78.3\,^\circ\mathrm{C}$, $\Delta_\mathrm{vap}H = 38.6\,\mathrm{kJ/mol}$.

**Podatki:** $T_1 = 351.45\,\mathrm{K}$, $p_1 = 101.3\,\mathrm{kPa}$, $p_2 = 10.0\,\mathrm{kPa}$, $\Delta_\mathrm{vap}H = 38\,600\,\mathrm{J/mol}$
**Iščemo:** the boiling point $T_2$

:::formula
$\dfrac{1}{T_2} = \dfrac{1}{T_1} - \dfrac{R}{\Delta_\mathrm{vap}H}\ln\dfrac{p_2}{p_1}$
:::

**Rešitev:**

1. $\ln\dfrac{10.0}{101.3} = -2.316$; negative, because we are lowering the pressure.
2. Correction to the reciprocal temperature:

$$\frac{8.314}{38\,600} \cdot 2.316 = 4.988 \cdot 10^{-4}\,\mathrm{K^{-1}}$$

3. A lower boiling point corresponds to a larger reciprocal value, so we add the correction to $1/T_1$. In units of $10^{-3}\,\mathrm{K^{-1}}$ this is $2.8454 + 0.4988 = 3.3442$.
4. $T_2 = 299\,\mathrm{K}$, that is, $26\,^\circ\mathrm{C}$.
5. Answer: ethanol boils at approximately $26\,^\circ\mathrm{C}$, safely below $40\,^\circ\mathrm{C}$. The measured value is a few degrees higher, because the enthalpy of vaporisation is not constant over such a wide range.

### Example 3 (exam level): zinc in a vacuum furnace

The vapour pressure of zinc is described by the equations (pressure in $\mathrm{Pa}$, $T$ in $\mathrm{K}$):

- above solid zinc $\ln p = 24.86 - 15\,120/T$,
- above liquid zinc $\ln p = 23.59 - 14\,240/T$.

Find the triple point, all three enthalpies of transition, the entropy of fusion and the normal boiling point. Then assess whether solid zinc at $400\,^\circ\mathrm{C}$ survives in a furnace with a pressure of $1\,\mathrm{Pa}$.

**Podatki:** the equations for $\ln p$, $R = 8.314\,\mathrm{J\,mol^{-1}\,K^{-1}}$, normal pressure $101\,300\,\mathrm{Pa}$, furnace $T = 673.15\,\mathrm{K}$ and $1\,\mathrm{Pa}$
**Iščemo:** $T_3$, $p_3$, $\Delta_\mathrm{sub}H$, $\Delta_\mathrm{vap}H$, $\Delta_\mathrm{fus}H$, $\Delta_\mathrm{fus}S$, the normal boiling point, the stable phase in the furnace

:::formula
At the triple point the vapour pressures are equal; the gradient of $\ln p$ against $1/T$ is $-\Delta H/R$; $\Delta_\mathrm{fus}H = \Delta_\mathrm{sub}H - \Delta_\mathrm{vap}H$
:::

**Rešitev:**

1. At the triple point all three phases are in equilibrium, so we set the equations equal. We get $T_3 = 880/1.27 = 692.9\,\mathrm{K}$ ($419.8\,^\circ\mathrm{C}$):

$$24.86 - 23.59 = \frac{15\,120 - 14\,240}{T_3}$$

2. We substitute into the first equation and get $p_3 = 21\,\mathrm{Pa}$:

$$\ln p_3 = 24.86 - \frac{15\,120}{692.9} = 3.039$$

3. We multiply the gradients by $R$. The results are $125.7$ and $118.4\,\mathrm{kJ/mol}$:

$$\Delta_\mathrm{sub}H = 15\,120 \cdot 8.314 = 125\,708\,\mathrm{J/mol}$$

$$\Delta_\mathrm{vap}H = 14\,240 \cdot 8.314 = 118\,391\,\mathrm{J/mol}$$

4. The difference is the enthalpy of fusion, and its quotient with $T_3$ is the entropy of fusion:

$$\Delta_\mathrm{fus}H = 125.7 - 118.4 = 7.3\,\mathrm{kJ/mol}$$

$$\Delta_\mathrm{fus}S = \frac{7316}{692.9} = 10.6\,\mathrm{J\,mol^{-1}\,K^{-1}}$$

5. At the boiling point ($907\,^\circ\mathrm{C}$) $\ln p$ equals $\ln 101\,300 = 11.526$:

$$T = \frac{14\,240}{23.59 - 11.526} = 1180\,\mathrm{K}$$

6. At $673.15\,\mathrm{K}$, below the melting point, we take the equation for the solid: $\ln p = 24.86 - 22.46 = 2.40$ and $p = 11\,\mathrm{Pa}$. The pressure in the furnace is lower, so the vapour is stable.
7. Answer: the triple point is at $692.9\,\mathrm{K}$ and $21\,\mathrm{Pa}$, the boiling point at $1180\,\mathrm{K}$. In the furnace zinc sublimes before it even melts. Brass, an alloy of copper and zinc, therefore loses zinc near the surface in a vacuum; a protective gas helps.

### Example 4: your turn – drying a frozen enzyme

An enzyme that quickly degrades in solution is dried by **lyophilisation (freeze-drying)**: the solution is frozen and the ice is removed by sublimation. The sample is at $-40\,^\circ\mathrm{C}$. What is the highest pressure of water vapour in the chamber at which the ice still sublimes? We assign the ice the properties of pure water.

**Podatki:** triple point $T_1 = 273.16\,\mathrm{K}$, $p_1 = 611.7\,\mathrm{Pa}$; $T_2 = 233.15\,\mathrm{K}$; $\Delta_\mathrm{sub}H = 51.1\,\mathrm{kJ/mol}$
**Iščemo:** the vapour pressure of ice $p_2$ at $-40\,^\circ\mathrm{C}$

:::formula
$\ln\dfrac{p_2}{p_1} = -\dfrac{\Delta_\mathrm{sub}H}{R}\left(\dfrac{1}{T_2} - \dfrac{1}{T_1}\right)$
:::

**Rešitev:**

1. We use the enthalpy of sublimation, because there is no liquid in the process.
2. Difference of the reciprocal temperatures:

$$\frac{1}{233.15} - \frac{1}{273.16} = 6.282 \cdot 10^{-4}\,\mathrm{K^{-1}}$$

3. Calculate the logarithm and the pressure, and explain what happens if the pump fails.

:::premisli
What is $p_2$, and what follows if the pump fails?
---
Since $51\,100/8.314 = 6146$, we get

$$\ln\frac{p_2}{p_1} = -6146 \cdot 6.282 \cdot 10^{-4} = -3.861$$

and $p_2 = 611.7 \cdot e^{-3.861} = 12.9\,\mathrm{Pa}$. When the vapour pressure in the chamber rises to this value, sublimation stops. If the sample then also warms above $0\,^\circ\mathrm{C}$ at a pressure above $612\,\mathrm{Pa}$, it melts and the enzyme is in solution again.
:::

## Pogoste napake

- **“Water cannot be liquid above $100\,^\circ\mathrm{C}$.”** The boiling point is not a fixed property of a substance but is tied to the pressure. At $205\,\mathrm{kPa}$ it is $121\,^\circ\mathrm{C}$.
- **Degrees Celsius in $1/T$.** The equation is derived from $V_\mathrm{m} = RT/p$, where $T$ is absolute. With degrees Celsius you get pressures that are wrong by several orders of magnitude.
- **Temperatures in the wrong order.** There is a minus sign in front of the bracket, and inside it $1/T_2$ comes first. Check: at the higher temperature the vapour pressure must be larger. If it is not, you have lost a sign.
- **The Clausius–Clapeyron equation for melting.** There is no vapour in melting, so assumptions 1 and 2 do not hold. For the boundary between solid and liquid use the Clapeyron equation.
- **“Every substance first melts when heated.”** If the external pressure is below the pressure of the triple point, there is no liquid region. Dry ice, solid $\mathrm{CO_2}$, has its triple point at $5.2\,\mathrm{bar}$, so it sublimes in air.

## Povzetek

- **Phase equilibrium:** $\mu^\alpha = \mu^\beta$; the stable phase is the one with the lowest $\mu$.
- **The phase rule** counts the degrees of freedom:

$$F = C - P + 2$$

- **Pure substance:** region $F = 2$, boundary $F = 1$, triple point $F = 0$.
- **The Clapeyron equation** is exact for every boundary:

$$\frac{\mathrm{d}p}{\mathrm{d}T} = \frac{\Delta_\mathrm{trs}H}{T\,\Delta_\mathrm{trs}V}$$

- **The Clausius–Clapeyron equation** holds for a transition to vapour (ideal vapour, volume of the liquid neglected, constant enthalpy):

$$\ln\frac{p_2}{p_1} = -\frac{\Delta_\mathrm{vap}H}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$$

- **The boiling point** is the temperature at which the vapour pressure equals the external pressure.
- **At the triple point** $\Delta_\mathrm{sub}H = \Delta_\mathrm{fus}H + \Delta_\mathrm{vap}H$.

## Za izpit

You must be able to state:

- the definitions of a phase, a component, vapour pressure, the normal boiling point, and the triple and critical points;
- the condition $\mu^\alpha = \mu^\beta$ with its proof;
- the Gibbs phase rule with its conditions and proof (variables minus equations);
- the derivation of the Clapeyron equation and the three assumptions that lead to the Clausius–Clapeyron equation;
- why the ice–water boundary slopes to the left for water.

### Task 1

Nitrogen saturated with acetone vapour at $20\,^\circ\mathrm{C}$ flows out of a dryer. Every hour $1000\,\mathrm{mol}$ of nitrogen flows out; the total pressure is $101.3\,\mathrm{kPa}$. The vapour pressure of acetone is $24.6\,\mathrm{kPa}$ at $20\,^\circ\mathrm{C}$ and $56.2\,\mathrm{kPa}$ at $40\,^\circ\mathrm{C}$. (a) Determine $\Delta_\mathrm{vap}H$ and the normal boiling point. (b) What fraction of the acetone condenses in a condenser at $-20\,^\circ\mathrm{C}$ if the gas leaves saturated and at the same total pressure? (c) How many kilograms per hour is this ($M = 58.08\,\mathrm{g/mol}$), and how much heat does the condensation alone give out? Treat the vapour as an ideal gas and $\Delta_\mathrm{vap}H$ as constant.

**Rešitev:**

1. (a) The difference of the reciprocal temperatures is $2.179 \cdot 10^{-4}\,\mathrm{K^{-1}}$, and $\ln(56.2/24.6)$ is $0.8262$. Therefore

$$\Delta_\mathrm{vap}H = \frac{8.314 \cdot 0.8262}{2.179 \cdot 10^{-4}} = 3.15 \cdot 10^{4}\,\mathrm{J/mol}$$

2. The boiling point is at $329\,\mathrm{K}$ ($56\,^\circ\mathrm{C}$):

$$\frac{1}{T} = \frac{1}{293.15} - \frac{8.314}{31\,500}\ln\frac{101.3}{24.6} = 3.038 \cdot 10^{-3}\,\mathrm{K^{-1}}$$

3. (b) Between $-20$ and $20\,^\circ\mathrm{C}$ the difference of the reciprocal temperatures is $5.390 \cdot 10^{-4}\,\mathrm{K^{-1}}$. Therefore $\ln(p/24.6) = -2.042$ and $p = 3.19\,\mathrm{kPa}$.
4. The nitrogen does not condense, so it is a suitable basis. The ratio of the amounts equals the ratio of the partial pressures. For every $1000\,\mathrm{mol}$ of nitrogen, $n_1$ moles of acetone enter and $n_2$ leave:

$$n_1 = 1000 \cdot \frac{24.6}{101.3 - 24.6} = 321\,\mathrm{mol}$$

$$n_2 = 1000 \cdot \frac{3.19}{101.3 - 3.19} = 32.5\,\mathrm{mol}$$

5. The amount condensed is $288\,\mathrm{mol}$, that is, $288/321 = 0.90$.
6. (c) The mass is $288 \cdot 0.058\,08 = 16.7\,\mathrm{kg}$. The heat received by the system is $-288 \cdot 31.5 = -9.1 \cdot 10^{3}\,\mathrm{kJ}$.
7. Answer: $\Delta_\mathrm{vap}H = 31.5\,\mathrm{kJ/mol}$, boiling point $56\,^\circ\mathrm{C}$; the condenser recovers $90\,\%$ of the acetone, $16.7\,\mathrm{kg}$ per hour, and must remove $9.1\,\mathrm{MJ}$ per hour for the condensation alone.

### Task 2

State precisely the condition for equilibrium between two phases of a pure substance and derive the Clapeyron equation from it. Then derive the Clausius–Clapeyron equation in integrated form and say at each step which assumption you use. How would you determine the enthalpy of sublimation of a drug from measurements of its vapour pressure at five temperatures?

**Rešitev:**

1. Condition: at the same $T$ and $p$, $\mu^\alpha(T, p) = \mu^\beta(T, p)$. Along the boundary it holds at every point, so $\mathrm{d}\mu^\alpha = \mathrm{d}\mu^\beta$.
2. For a pure substance $\mathrm{d}\mu = -S_\mathrm{m}\,\mathrm{d}T + V_\mathrm{m}\,\mathrm{d}p$. We substitute for both phases and get $\Delta_\mathrm{trs}V\,\mathrm{d}p = \Delta_\mathrm{trs}S\,\mathrm{d}T$.
3. At equilibrium $\Delta_\mathrm{trs}G = 0$, so $\Delta_\mathrm{trs}S = \Delta_\mathrm{trs}H/T$. It follows that $\dfrac{\mathrm{d}p}{\mathrm{d}T} = \dfrac{\Delta_\mathrm{trs}H}{T\,\Delta_\mathrm{trs}V}$, with no approximations.
4. For a transition to vapour we neglect the volume of the condensed phase: $\Delta_\mathrm{trs}V \approx V_\mathrm{m}(\mathrm{g})$.
5. The vapour is ideal, $V_\mathrm{m}(\mathrm{g}) = RT/p$. We get $\dfrac{1}{p}\dfrac{\mathrm{d}p}{\mathrm{d}T} = \dfrac{\Delta_\mathrm{trs}H}{RT^2}$; the left-hand side is $\mathrm{d}\ln p/\mathrm{d}T$.
6. The enthalpy is constant, so we integrate $\int T^{-2}\,\mathrm{d}T = -1/T$: $\ln\dfrac{p_2}{p_1} = -\dfrac{\Delta_\mathrm{trs}H}{R}\left(\dfrac{1}{T_2} - \dfrac{1}{T_1}\right)$.
7. Measurements: we plot $\ln p$ against $1/T$ and draw a straight line through all five points. The enthalpy of sublimation is $-R$ times the gradient. If the points deviate systematically from the line, the enthalpy is not constant or another crystal form has appeared in between.

### Task 3

(a) Prove the Gibbs phase rule. (b) A cell for calibrating thermometers contains pure water, ice and vapour. Justify why its temperature is reproducible. (c) In the laboratory you prepare a cooling bath from ice and table salt at constant pressure. Justify whether the temperature changes as long as it contains only ice and solution, and what happens when the solid hydrate of the salt is present as well.

**Rešitev:**

1. (a) Variables: $T$, $p$ and $C - 1$ mole fractions in each of the $P$ phases, $2 + P(C - 1)$ in total.
2. Equations: equal $\mu$ of each component in all the phases gives $C(P - 1)$ independent conditions. The difference is $F = C - P + 2$. Conditions: equilibrium, no reactions, only pressure–volume work.
3. (b) $C = 1$ and $P = 3$, so $F = 1 - 3 + 2 = 0$. As long as all three phases are present, the temperature is $0.01\,^\circ\mathrm{C}$ regardless of the amount of each phase.
4. (c) $C = 2$. At constant pressure the number of degrees of freedom is $C - P + 1$. Ice and solution are two phases: $2 - 2 + 1 = 1$. The temperature therefore depends on the composition of the solution and changes while the ice melts.
5. With the solid hydrate there are three phases: $2 - 3 + 1 = 0$. The temperature is constant, for this salt approximately $-21\,^\circ\mathrm{C}$, until one of the phases disappears.

## Drugače: Korak za korakom s številkami

In a mountain first-aid station at $2860\,\mathrm{m}$ the air pressure is approximately $72\,\mathrm{kPa}$. At what temperature does the water boil there, in which they would like to disinfect instruments?

1. **Choose a known point:** $373.15\,\mathrm{K}$ and $101.3\,\mathrm{kPa}$.
2. **Estimate in advance:** the pressure is lower, so the answer must be below $100\,^\circ\mathrm{C}$. In the table you see $47.4\,\mathrm{kPa}$ at $80\,^\circ\mathrm{C}$, so it is somewhere in between.
3. **Logarithm of the ratio:** $\ln\dfrac{101.3}{72} = 0.341$.
4. **Multiply by $R/\Delta_\mathrm{vap}H$:**

$$\frac{8.314}{40\,700} \cdot 0.341 = 6.97 \cdot 10^{-5}\,\mathrm{K^{-1}}$$

5. **Add to $1/T_1$** (everything in $10^{-3}\,\mathrm{K^{-1}}$): $2.6799 + 0.0697 = 2.7496$.
6. **Invert:** $T = 363.7\,\mathrm{K}$, which is $90.5\,^\circ\mathrm{C}$.
7. **Compare with the estimate:** between $80$ and $100\,^\circ\mathrm{C}$. Boiling is therefore less effective than in the valley; you get water hotter than this only in a pressure vessel.

## Drugače: Bolj natančno

**The effect of another gas.** If the liquid is also under the pressure of air, which hardly dissolves in it, its $\mu$ increases by $V_\mathrm{m}\Delta p$, so the vapour pressure $p$ (ideal vapour) also increases slightly compared with its value $p_0$ without the additional pressure:

$$\ln\frac{p}{p_0} = \frac{V_\mathrm{m}\,\Delta p}{RT}$$

For water and an additional $9\,\mathrm{bar}$ this is less than $1\,\%$.

**The order of a transition.** In melting and boiling $S$ and $V$ change abruptly; these are **first-order** transitions, and only for them does the Clapeyron equation hold in this form. In continuous transitions, e.g. when a ferromagnet loses its magnetisation above the Curie temperature, there is no jump in entropy and we get $0/0$.

**Metastable states.** A phase diagram shows the stable phase, not the rate. Water can cool well below $0\,^\circ\mathrm{C}$ before the first crystal nucleus forms.

## Drugače: Uporaba v stroki

- **Pharmacy:** the same drug can crystallise in several forms (polymorphs). Each is a phase of its own with its own $\mu$; the form with the higher $\mu$ dissolves faster but can convert to the stable one over time.
- **Process engineering:** supercritical $\mathrm{CO_2}$ (above $31\,^\circ\mathrm{C}$ and $74\,\mathrm{bar}$) extracts caffeine; when you release the pressure, the solvent leaves as a gas.
- **Bioinformatics:** protein simulations predict at what concentration and temperature a solution separates into two liquid phases. We read the result from a phase diagram, just as here.

## Preveri se

? Dry ice (solid $\mathrm{CO_2}$) is used for transporting frozen samples. Use the diagram to work out which statement is true.
:::risba graf
opis: The phase diagram of carbon dioxide. The horizontal axis is temperature from −100 to 60 °C, the vertical axis is pressure in bars on a logarithmic scale from 0.1 to 1000. The triple point is at −57 °C and 5.2 bar, the critical point at 31 °C and 74 bar. The solid is on the left, the liquid at the top right, the gas at the bottom. Point A is at −40 °C and approximately 30 bar, in the liquid region.
x: -100 .. 60 | 20 | T [°C]
y: -1 .. 3 | 1 | p [bar]
oznake: ne
oznakax: -80 | −80
oznakax: -40 | −40
oznakax: 0 | 0
oznakax: 40 | 40
oznakay: 0 | 1
oznakay: 1 | 10
oznakay: 2 | 100
oznakay: 3 | 1000
f: 0,7143 - 1364*(1/(x+273,15) - 1/216,55) | oranžna debelo | -100 .. -56,6
f: 0,7143 - 867,5*(1/(x+273,15) - 1/216,55) | modra debelo | -56,6 .. 31
črta: -56,6; 0,7143 -> -54,7; 2 -> -50,7; 2,477 -> -36,7; 3 | siva debelo
točka: -56,6; 0,7143 | triple point | pod desno
točka: 31; 1,868 | critical point | nad
točka: -40; 1,5 | A | desno | zelena
napis: -80; 1,6 | SOLID | sredina
napis: -24; 2,3 | LIQUID | sredina
napis: 20; 0,3 | GAS | sredina
:::
- At a pressure of $1\,\mathrm{bar}$ dry ice first melts when heated.
~ The horizontal line at $1\,\mathrm{bar}$ does not cross the liquid region, because it lies below the triple point.
+ At a pressure of $1\,\mathrm{bar}$ dry ice sublimes; a liquid is possible only above $5.2\,\mathrm{bar}$.
- At point A the liquid and the gas are in equilibrium.
~ A lies inside a region, not on a boundary. Only the liquid is stable there, and $F = 2$.
- If we lower the pressure from point A at constant temperature, a solid forms.
~ The vertical line down from A crosses the boundary with the gas, not with the solid.
> The triple point of $\mathrm{CO_2}$ is at $5.2\,\mathrm{bar}$. At atmospheric pressure, therefore, only the solid and the gas exist, and the packaging of the samples stays dry.

? In an incubator for cell cultures the air at $37\,^\circ\mathrm{C}$ is saturated with water vapour. What is its partial pressure in $\mathrm{kPa}$? At $20\,^\circ\mathrm{C}$ the vapour pressure of water is $2.34\,\mathrm{kPa}$, $\Delta_\mathrm{vap}H = 44.0\,\mathrm{kJ/mol}$.
= 6.29 kPa | 0.05
~ 0.87 | Sign: at the higher temperature the vapour pressure must be larger, not smaller.
~ 4.33 | You used direct proportion in degrees Celsius. The vapour pressure grows exponentially with $-1/T$.
~ 2.34 | You substituted the enthalpy in kilojoules, so the exponent is almost zero. Convert it to $44\,000\,\mathrm{J/mol}$.
> $\ln\dfrac{p}{2.34} = \dfrac{44\,000}{8.314}\left(\dfrac{1}{293.15} - \dfrac{1}{310.15}\right) = 0.990$, so $p = 2.34 \cdot 2.69 = 6.29\,\mathrm{kPa}$.

? A student calculates the vapour pressure of ethanol at $25\,^\circ\mathrm{C}$ (normal boiling point $78.3\,^\circ\mathrm{C}$, $\Delta_\mathrm{vap}H = 38.6\,\mathrm{kJ/mol}$). (1) $T_1 = 351.45\,\mathrm{K}$, $T_2 = 298.15\,\mathrm{K}$. (2) $\ln(p_2/p_1) = \frac{38\,600}{8.314}\left(\frac{1}{T_2} - \frac{1}{T_1}\right) = 2.36$. (3) $p_2 = 101.3 \cdot e^{2.36} = 1.07 \cdot 10^{3}\,\mathrm{kPa}$. Where is the mistake?
- In step (1), because she should have left the temperatures in degrees Celsius.
~ The conversion is correct: $1/T$ requires the absolute temperature.
+ In step (2), where the minus sign in front of the fraction is missing.
- In step (2), where she should have used the logarithm to base ten.
~ The integral of $\mathrm{d}p/p$ gives the natural logarithm, so $\ln$ is correct.
- In step (3), because she should have divided $101.3$ by the power.
~ If the exponent is correct, you multiply. The mistake was made earlier.
> The correct results are $\ln(p_2/p_1) = -2.36$ and $p_2 = 9.5\,\mathrm{kPa}$. A warning sign: below the boiling point the vapour pressure cannot exceed normal pressure.

? Compare the systems at equilibrium and arrange them from the smallest to the largest number of degrees of freedom $F$ (the pressure is not prescribed).
1. pure water at the triple point
2. liquid ethanol in contact with its vapour
3. pure water vapour
4. a homogeneous liquid mixture of ethanol and water
> From $F = C - P + 2$ we get, in order, $1 - 3 + 2 = 0$, $1 - 2 + 2 = 1$, $1 - 1 + 2 = 2$ and $2 - 1 + 2 = 3$. For a mixture you choose the composition as well as $T$ and $p$.

? When a frozen antibiotic is being dried, the pressure of water vapour in the chamber is $1\,\mathrm{kPa}$. During slow heating the contents of the vials melt and then foam. What needs to be changed? (Treat the ice as pure water.)
- Raise the pressure so that the water does not boil.
~ This prevents foaming, but the ice will still melt. The aim is to have no liquid at all.
- Heat even more slowly at the same pressure.
~ At $1\,\mathrm{kPa}$ the path leads through the liquid region at any rate of heating; what matters is its position, not the rate.
+ Lower the pressure below $0.61\,\mathrm{kPa}$ so that the ice sublimes.
- Freeze the sample at a lower temperature but keep the pressure.
~ The starting point moves to the left, but the horizontal line at $1\,\mathrm{kPa}$ still crosses the liquid region.
> The triple point of water is at $0.61\,\mathrm{kPa}$. Below this pressure there is no liquid region, so on heating ice turns directly into vapour and the structure of the powder is preserved.

:::simboli
F | number of degrees of freedom | F = C - P + 2 | – | how many intensive quantities you can choose freely
C | number of components | | –
P | number of phases | | –
T | absolute temperature | | K
T_1, T_2 | temperatures of two points on the same curve | | K
p | pressure or vapour pressure | | kPa
p_1, p_2 | vapour pressures at temperatures $T_1$ and $T_2$ | | kPa
p_0 | vapour pressure without additional external pressure | | kPa
G | Gibbs energy | | kJ
\mu | chemical potential | | kJ/mol | pure substance: Gibbs energy of one mole
\alpha, \beta | labels of two phases in contact | | –
n | amount of substance | | mol
\Delta_\mathrm{trs} | change in a phase transition (per mole) | | | $\Delta_\mathrm{trs}H$: enthalpy, $\Delta_\mathrm{trs}V$: volume of transition
\Delta_\mathrm{vap} | change in vaporisation (per mole) | | | $\Delta_\mathrm{vap}H$: enthalpy of vaporisation
\Delta_\mathrm{sub} | change in sublimation (per mole) | | | at the triple point the sum of those for fusion and vaporisation
\Delta_\mathrm{fus} | change in melting (per mole) | | | $\Delta_\mathrm{fus}H$: enthalpy of fusion
\Delta | change or difference | | | $\Delta p$: additional external pressure
H | enthalpy | | kJ/mol
S | entropy (per mole) | | J\,mol^{-1}\,K^{-1}
V | volume | | m^3 | $V^\alpha$ and $\Delta_\mathrm{trs}V$: per mole
V_\mathrm{m} | molar volume | V_\mathrm{m} = \frac{V}{n} | m^3/mol
R | universal gas constant | | J\,mol^{-1}\,K^{-1} | $8.314$
:::

<<RACUN
enako: 2+P*(C-1)-C*(P-1) | C-P+2
vrednost: 6010/(273.15*(-1.63e-6)) | -1.35e7
vrednost: 8.314*ln(7.38/2.34)/(1/293.15-1/313.15)/1000 | 43.8
vrednost: 8.314*ln(101.3/47.4)/(1/353.15-1/373.15)/1000 | 41.6
vrednost: 101.3*exp(40700/8.314*(1/373.15-1/394.15)) | 203.8
vrednost: 203.8-101.3 | 102.5
vrednost: 1/(1/351.45+8.314/38600*ln(101.3/10.0)) | 299
resi: 24.86-15120/x=23.59-14240/x | x | 692.9
vrednost: exp(24.86-15120/692.9) | 20.9
vrednost: 15120*8.314/1000 | 125.7
vrednost: 14240*8.314/1000 | 118.4
vrednost: 880*8.314/692.9 | 10.6
vrednost: 14240/(23.59-ln(101300)) | 1180
vrednost: exp(24.86-15120/673.15) | 11.0
vrednost: 611.7*exp(-51100/8.314*(1/233.15-1/273.16)) | 12.9
vrednost: 8.314*ln(56.2/24.6)/(1/293.15-1/313.15)/1000 | 31.5
vrednost: 1/(1/293.15-8.314/31500*ln(101.3/24.6)) | 329
vrednost: 24.6*exp(-31500/8.314*(1/253.15-1/293.15)) | 3.19
vrednost: 1000*24.6/(101.3-24.6)-1000*3.19/(101.3-3.19) | 288
vrednost: 1/(1/373.15+8.314/40700*ln(101.3/72))-273.15 | 90.5
vrednost: 2.34*exp(44000/8.314*(1/293.15-1/310.15)) | 6.29
vrednost: 101.3*exp(-38600/8.314*(1/298.15-1/351.45)) | 9.5
odvod: -H/(R*T) | T | H/(R*T^2)
>>
