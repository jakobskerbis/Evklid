---
izvirnik: 61e46269efc8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

We mix a kilogram of water at $90\,^\circ\mathrm{C}$ and a kilogram of water at $10\,^\circ\mathrm{C}$ in a pan: both end up at $50\,^\circ\mathrm{C}$. Then we send the same two amounts past each other through a long double pipe, each from its own end. The cold water can leave at $80\,^\circ\mathrm{C}$ and the hot water at $20\,^\circ\mathrm{C}$. In the end the cold water is **warmer** than the hot water, and no law of thermodynamics has been broken.

A dairy is built on this seemingly impossible outcome. A pasteuriser has to heat milk from $4\,^\circ\mathrm{C}$ to $72\,^\circ\mathrm{C}$ and cool it again straight away. In the regenerator, the part of the device where hot pasteurised milk heats the incoming cold milk, $95\,\%$ of this heat is recovered. The cold milk leaves it already at $68.6\,^\circ\mathrm{C}$, and the heater adds only the last $3.4\,\mathrm{K}$. The price for this is a large plate area. How large is told by a single quantity: the **logarithmic mean temperature difference**.

## Razlaga

### One example from start to finish: a double pipe in the laboratory

The apparatus for the experiment consists of two coaxial pipes. Hot water flows through the inner one, and cold water flows in the opposite direction through the annulus around it. When the thermometers have settled, we read off:

| Stream | Flow rate | Inlet | Outlet |
|---|---|---|---|
| hot | $0.050\,\mathrm{kg/s}$ | $60\,^\circ\mathrm{C}$ | $40\,^\circ\mathrm{C}$ |
| cold | $0.100\,\mathrm{kg/s}$ | $15\,^\circ\mathrm{C}$ | $25\,^\circ\mathrm{C}$ |

First the balance. The hot water gives off $0.050 \cdot 4180 \cdot 20\,\mathrm{W} = 4180\,\mathrm{W}$, the cold water receives $0.100 \cdot 4180 \cdot 10\,\mathrm{W} = 4180\,\mathrm{W}$. The numbers agree, so the losses to the surroundings are negligible.

From the lesson on convective heat transfer you know $\Phi = UA\,\Delta T$, where $U$ is the overall heat transfer coefficient of the wall including the convective heat transfer on both sides. For this pipe $U = 1100\,\mathrm{W/(m^2\,K)}$. So what is its area? The difficulty is $\Delta T$. At the hot end, where the hot water enters and the cold water leaves, the difference is $60 - 25 = 35\,\mathrm{K}$. At the other end it is $40 - 15 = 25\,\mathrm{K}$. In between it is different everywhere.

So in our minds we cut the pipe into five sections, each of which transfers a fifth of the heat flow, $836\,\mathrm{W}$. In each section the hot water cools by $4\,\mathrm{K}$ and the cold water warms by $2\,\mathrm{K}$, so the difference changes by $2\,\mathrm{K}$ from section to section. In the middle of the sections it is $34$, $32$, $30$, $28$ and $26\,\mathrm{K}$.

| Section | $\Delta T$ in K | $A_i = 836/(1100\,\Delta T)$ in $\mathrm{m^2}$ |
|---|---|---|
| 1 | $34$ | $0.0224$ |
| 2 | $32$ | $0.0238$ |
| 3 | $30$ | $0.0253$ |
| 4 | $28$ | $0.0271$ |
| 5 | $26$ | $0.0292$ |

The sum is approximately $0.128\,\mathrm{m^2}$. The sections are not equal: where the difference is smaller, more area is needed for the same heat flow. If we wanted to get the same area with a single “mean” difference, it would have to be $\Delta T_\mathrm{avg} = 4180/(1100 \cdot 0.128)\,\mathrm{K} \approx 29.7\,\mathrm{K}$. This is slightly **less** than the arithmetic mean $30\,\mathrm{K}$, because the sections with a small difference take up more of the pipe.

:::risba graf
opis: Counterflow. Horizontally the fraction of the area from 0 to 1, vertically the temperature. The hot water cools from left to right from 60 °C to 40 °C. The cold water flows from right to left and warms from 15 °C to 25 °C. The difference is 35 K on the left and 25 K on the right.
x: 0 .. 1 | 0,2 | fraction of the area
y: 0 .. 70 | 10 | T [°C]
f: -10 + 70*exp(-0,33647*x) | oranžna debelo | 0 .. 1
f: -10 + 35*exp(-0,33647*x) | modra debelo | 0 .. 1
puščica: 0,45; 57 -> 0,65; 53,5 | hot | nad | oranžna
puščica: 0,65; 13,5 -> 0,45; 15,5 | cold | pod | modra
črta: 0,02; 25 -> 0,02; 59 | siva črtkano
napis: 0,04; 35 | 35 K | desno
črta: 0,98; 15,5 -> 0,98; 40 | siva črtkano
napis: 0,96; 33 | 25 K | levo
podnapis: Counterflow in the laboratory double pipe
:::

### Types of heat exchangers and flows

The example has already equipped us with the concepts, which we now only need to name more precisely.

**Definition.** A **heat exchanger** (a recuperator in the broader sense) is a device in which heat passes between two fluids through a wall without the fluids mixing. In **parallel flow** the fluids flow along the wall in the same direction, in **counterflow** in opposite directions, in **crossflow** at right angles to each other.

By construction we distinguish three common types. The **double-pipe heat exchanger** is simple and has little area. The **shell-and-tube heat exchanger** is a bundle of tubes in a common shell; it withstands high pressures. The **plate heat exchanger** is a stack of thin corrugated plates; it has a large $U$ and can be taken apart and cleaned, so it is common in the food industry.

We mark the hot fluid with the subscript $\mathrm{t}$, the cold one with $\mathrm{h}$, the inlet with $1$ and the outlet with $2$. The product $C = \dot{m}c_p$ is the **heat capacity rate** in $\mathrm{W/K}$: it tells you how many watts change the temperature of the stream by one kelvin.

$$\Phi = C_\mathrm{t}\,(T_\mathrm{t1} - T_\mathrm{t2})$$

$$\Phi = C_\mathrm{h}\,(T_\mathrm{h2} - T_\mathrm{h1})$$

This is the balance of a heat exchanger without losses in which only the temperature of the fluids changes. If steam condenses, $\Phi = \dot{m}_pq_i$ holds for its side instead, where $\dot{m}_p$ is the flow rate of the steam and $q_i$ the specific latent heat of condensation. The balance says nothing about size. Size enters only with the heat transfer equation.

### From five sections to the logarithm

We replace the five sections with infinitely thin ones. We assume these conditions:

1. the state is steady and there are no losses to the surroundings;
2. the overall coefficient $U$ is constant along the wall;
3. $c_p$ of both fluids is constant (or a fluid condenses or boils at constant temperature);
4. the fluids flow in pure parallel flow or pure counterflow, and conduction along the flow is negligible.

**Theorem.** Under these conditions

$$\Phi = UA\,\Delta T_\mathrm{lm}, \qquad \Delta T_\mathrm{lm} = \frac{\Delta T_1 - \Delta T_2}{\ln(\Delta T_1/\Delta T_2)},$$

where $\Delta T_1$ and $\Delta T_2$ are the differences between the hot and the cold fluid at one and at the other **end of the heat exchanger**. The quantity $\Delta T_\mathrm{lm}$ is the **logarithmic mean temperature difference**. If $\Delta T_1 = \Delta T_2$, then $\Delta T_\mathrm{lm} = \Delta T_1$.

**Derivation.** Let $\varphi$ denote the heat flow transferred from the first end up to a chosen point; over the whole heat exchanger it grows from $0$ to $\Phi$.

1. Because the heat capacity rates are constant, the temperature of each fluid changes linearly with $\varphi$. Their difference $\Delta T$ is therefore also a linear function of $\varphi$ with gradient

$$\frac{\mathrm{d}(\Delta T)}{\mathrm{d}\varphi} = \frac{\Delta T_2 - \Delta T_1}{\Phi}.$$

2. A small piece of area $\mathrm{d}A$ transfers $\mathrm{d}\varphi = U\,\Delta T\,\mathrm{d}A$.
3. We substitute into the first step and separate the variables:

$$\frac{\mathrm{d}(\Delta T)}{\Delta T} = \frac{\Delta T_2 - \Delta T_1}{\Phi}\,U\,\mathrm{d}A.$$

4. We integrate over the whole area: $\ln(\Delta T_2/\Delta T_1) = (\Delta T_2 - \Delta T_1)\,UA/\Phi$.
5. We solve for $\Phi$ and reverse both signs, which gives the theorem. ∎

Nowhere in the derivation did we use the direction of flow. The reason is step 1: in parallel flow and in counterflow $\Delta T$ is linear in $\varphi$. The direction only determines **which temperatures meet at the same end**.

For the laboratory pipe $\Delta T_\mathrm{lm} = (35 - 25)/\ln(35/25) \approx 29.72\,\mathrm{K}$ and $A = 4180/(1100 \cdot 29.72)\,\mathrm{m^2} \approx 0.128\,\mathrm{m^2}$. The five sections gave practically the same.

:::premisli
What does the formula give when the differences at both ends are equal, as in the regenerator from the introduction ($3.4\,\mathrm{K}$ and $3.4\,\mathrm{K}$)? Why is the answer clear all the same?
---
The formula gives $0/0$, so nothing. But the derivation tells us everything: the gradient in step 1 is $0$, so $\Delta T$ is the same everywhere and the mean difference is simply $3.4\,\mathrm{K}$. The limit gives the same. This happens in counterflow with equal heat capacity rates.
:::

### Parallel flow or counterflow

We connect the same pipe so that both streams of water enter at the same end, and we require the same inlet and outlet temperatures. At the inlet the difference is $60 - 15 = 45\,\mathrm{K}$, at the outlet $40 - 25 = 15\,\mathrm{K}$. So $\Delta T_\mathrm{lm} = (45 - 15)/\ln(45/15) \approx 27.31\,\mathrm{K}$ and the required area is $0.139\,\mathrm{m^2}$, nine per cent more.

:::risba graf
opis: Parallel flow at the same temperatures. Both fluids enter on the left. The hot one cools from 60 °C to 40 °C, the cold one warms from 15 °C to 25 °C. The curves approach each other; the difference is 45 K on the left and 15 K on the right. The dashed horizontal line at 30 °C is the temperature that both would reach in an infinitely long pipe.
x: 0 .. 1 | 0,2 | fraction of the area
y: 0 .. 70 | 10 | T [°C]
f: 30 + 30*exp(-1,09861*x) | oranžna debelo | 0 .. 1
f: 30 - 15*exp(-1,09861*x) | modra debelo | 0 .. 1
črta: 0; 30 -> 1; 30 | siva črtkano
puščica: 0,4; 56 -> 0,6; 52 | hot | nad | oranžna
puščica: 0,4; 12,5 -> 0,6; 14,5 | cold | pod | modra
napis: 0,03; 38 | 45 K | desno
napis: 0,97; 34 | 15 K | levo
podnapis: Parallel flow at the same inlet and outlet temperatures
:::

In parallel flow the temperatures approach a common value, so at the outlet the cold fluid **never exceeds** the hot one. In counterflow the outgoing cold fluid meets the hot one at its inlet, so this restriction disappears. Check this on the same pipe, this time with constant flow rates and inlet temperatures: increase the area in both arrangements and watch the outlets. In parallel flow they stop right next to $30\,^\circ\mathrm{C}$, in counterflow the cold water overtakes the hot water at approximately $0.26\,\mathrm{m^2}$.

:::skica prenosnik/smer
opis: Interactive sketch. The laboratory double pipe with an area of 0.128 m² in counterflow: the hot water cools from 60 °C to 40 °C, the cold water warms from 15 °C to 25 °C. The student changes the area and switches between counterflow and parallel flow. In parallel flow the outlet temperatures approach 30 °C, in counterflow at 0.6 m² the cold water leaves at 34.9 °C and the hot water at 20.2 °C.
:::

**Theorem.** For the same inlet and outlet temperatures for which both arrangements are possible, $\Delta T_\mathrm{lm}$ is larger in counterflow than in parallel flow if the temperatures of both fluids change. If one of them does not change (condensation, boiling), they are equal. The proof is in the section “For the exam”.

Even so, parallel flow is not without its uses. In it the wall has the most uniform temperature, and nowhere does the cold fluid come into contact with a very hot wall. This is exploited with substances that burn on or decompose at a hot wall.

:::premisli
On one side of a heat exchanger steam condenses at $120\,^\circ\mathrm{C}$, on the other side water is heated. A colleague wants to swap the water connections to “get counterflow”. By how much will the heat flow increase? Justify your answer with the differences at both ends before and after the swap.
---
Not at all. The steam has the same temperature along the whole area, so the differences at the ends are the same in both cases, only swapped. $\Delta T_\mathrm{lm}$ does not change when $\Delta T_1$ and $\Delta T_2$ are swapped.
:::

### Fouling and the correction for complicated flows

During operation limescale, sediment and microbial films build up on the wall. Every deposit is an additional resistance in series. With the **fouling factor** $R_f$ (unit $\mathrm{m^2\,K/W}$) we write this for a thin wall of thickness $d$ as

$$\frac{1}{U} = \frac{1}{\alpha_\mathrm{t}} + R_{f,\mathrm{t}} + \frac{d}{\lambda_\mathrm{s}} + R_{f,\mathrm{h}} + \frac{1}{\alpha_\mathrm{h}}.$$

In crossflow and in a shell-and-tube heat exchanger with several passes, the flow is neither pure parallel flow nor pure counterflow. In that case we calculate $\Delta T_\mathrm{lm}$ **for counterflow** and multiply it by a correction factor $F \le 1$ from charts: $\Phi = UAF\,\Delta T_\mathrm{lm}$. A well-chosen design has $F$ above $0.8$.

### Procedure

(1) From the balance find $\Phi$ and the missing temperature or flow rate. (2) Sketch both streams and write both temperatures at each end of the heat exchanger. (3) Calculate $\Delta T_1$, $\Delta T_2$ and $\Delta T_\mathrm{lm}$. (4) Find $U$ from the heat transfer coefficients, the wall and the deposits. (5) Calculate $A = \Phi/(U\Delta T_\mathrm{lm})$. (6) Check: $\Delta T_\mathrm{lm}$ must lie between the two end differences and be below their arithmetic mean.

## Rešeni primeri

### Example 1 (easier): a quenching oil cooler

In a hardening shop glowing steel parts are immersed in oil, which heats up in the process. We cool the oil ($1.2\,\mathrm{kg/s}$, $c_p = 2000\,\mathrm{J/(kg\,K)}$) from $90\,^\circ\mathrm{C}$ to $50\,^\circ\mathrm{C}$ with water that warms in counterflow from $20\,^\circ\mathrm{C}$ to $40\,^\circ\mathrm{C}$. The overall coefficient is $350\,\mathrm{W/(m^2\,K)}$. What area is needed?

**Podatki:** $\dot{m}_t = 1.2\,\mathrm{kg/s}$, $c_p = 2000\,\mathrm{J/(kg\,K)}$, $T_\mathrm{t1} = 90\,^\circ\mathrm{C}$, $T_\mathrm{t2} = 50\,^\circ\mathrm{C}$, $T_\mathrm{h1} = 20\,^\circ\mathrm{C}$, $T_\mathrm{h2} = 40\,^\circ\mathrm{C}$, $U = 350\,\mathrm{W/(m^2\,K)}$, counterflow
**Iščemo:** the area $A$

:::formula
$\Phi = \dot{m}_tc_p\,(T_\mathrm{t1} - T_\mathrm{t2})$, $\Delta T_\mathrm{lm} = \dfrac{\Delta T_1 - \Delta T_2}{\ln(\Delta T_1/\Delta T_2)}$, $A = \dfrac{\Phi}{U\Delta T_\mathrm{lm}}$
:::

**Rešitev:**

1. The oil gives off $\Phi = 1.2 \cdot 2000 \cdot 40\,\mathrm{W} = 96\,000\,\mathrm{W}$.
2. In counterflow the incoming oil meets the outgoing water: $\Delta T_1 = 90 - 40 = 50\,\mathrm{K}$. At the other end $\Delta T_2 = 50 - 20 = 30\,\mathrm{K}$.
3. $\Delta T_\mathrm{lm} = (50 - 30)/\ln(50/30) \approx 39.2\,\mathrm{K}$, slightly below the arithmetic mean $40\,\mathrm{K}$.
4. Answer: $A = 96\,000/(350 \cdot 39.15)\,\mathrm{m^2} \approx 7.0\,\mathrm{m^2}$.

### Example 2: heating water with steam

In a boiler house $0.50\,\mathrm{kg/s}$ of water is heated from $20\,^\circ\mathrm{C}$ to $80\,^\circ\mathrm{C}$ in a tube with an outer diameter of $25\,\mathrm{mm}$. On the outside saturated steam condenses at $120\,^\circ\mathrm{C}$, giving off $2.20\,\mathrm{MJ/kg}$ on condensation. The overall coefficient based on the outer area is $1500\,\mathrm{W/(m^2\,K)}$, and $c_p$ of water is $4180\,\mathrm{J/(kg\,K)}$. How long must the tube be, and how much steam do we use per hour?

**Podatki:** $\dot{m}_h = 0.50\,\mathrm{kg/s}$, $c_p = 4180\,\mathrm{J/(kg\,K)}$, $T_\mathrm{h1} = 20\,^\circ\mathrm{C}$, $T_\mathrm{h2} = 80\,^\circ\mathrm{C}$, $T_\mathrm{t} = 120\,^\circ\mathrm{C}$ (constant), $q_i = 2.20 \cdot 10^6\,\mathrm{J/kg}$, $D = 0.025\,\mathrm{m}$, $U = 1500\,\mathrm{W/(m^2\,K)}$
**Iščemo:** the length of the tube $L$ and the steam consumption

:::formula
$\Phi = \dot{m}_hc_p\,(T_\mathrm{h2} - T_\mathrm{h1})$, $A = \dfrac{\Phi}{U\Delta T_\mathrm{lm}}$, $L = \dfrac{A}{\pi D}$, $\dot{m}_p = \dfrac{\Phi}{q_i}$
:::

**Rešitev:**

1. $\Phi = 0.50 \cdot 4180 \cdot 60\,\mathrm{W} = 125\,400\,\mathrm{W}$.
2. The steam is at $120\,^\circ\mathrm{C}$ everywhere, so $\Delta T_1 = 120 - 20 = 100\,\mathrm{K}$ and $\Delta T_2 = 120 - 80 = 40\,\mathrm{K}$. The direction of the water flow does not matter.
3. $\Delta T_\mathrm{lm} = (100 - 40)/\ln(100/40) \approx 65.5\,\mathrm{K}$. The arithmetic mean $70\,\mathrm{K}$ would give a tube that is too short.
4. $A = 125\,400/(1500 \cdot 65.48)\,\mathrm{m^2} \approx 1.277\,\mathrm{m^2}$.
5. $L = 1.277/(\pi \cdot 0.025)\,\mathrm{m} \approx 16.3\,\mathrm{m}$.
6. Steam: $\dot{m}_p = 125\,400/(2.20 \cdot 10^6)\,\mathrm{kg/s} = 0.0570\,\mathrm{kg/s}$, which is approximately $205\,\mathrm{kg}$ per hour.
7. Answer: we need $16.3\,\mathrm{m}$ of tube (bent into several passes) and $205\,\mathrm{kg}$ of steam per hour.

### Example 3 (harder): cooling toluene

Toluene (a flammable organic solvent, $c_p = 1850\,\mathrm{J/(kg\,K)}$) with a flow rate of $2.0\,\mathrm{kg/s}$ is cooled from $95\,^\circ\mathrm{C}$ to $45\,^\circ\mathrm{C}$ in a single-pass shell-and-tube heat exchanger with pure counterflow. The cooling water ($4180\,\mathrm{J/(kg\,K)}$) warms from $18\,^\circ\mathrm{C}$ to $38\,^\circ\mathrm{C}$. The toluene flows through tubes with spiral inserts that mix the flow, and the water flows in the shell between baffles. The measured heat transfer coefficients are $900\,\mathrm{W/(m^2\,K)}$ on the toluene side and $3000\,\mathrm{W/(m^2\,K)}$ on the water side, and the fouling factor on each side is $2.0 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$. The steel wall is $2.0\,\mathrm{mm}$ thick ($50\,\mathrm{W/(m\,K)}$); treat it as plane.
a) Find the flow rate of the water, the overall coefficient, the area and the number of tubes of length $4.0\,\mathrm{m}$ and diameter $25\,\mathrm{mm}$.
b) What area would be enough for a completely clean heat exchanger?
c) What area would parallel flow require?
d) To save water, let it leave at $50\,^\circ\mathrm{C}$. Is this possible in parallel flow? What is the area in counterflow with the same $U$?

**Podatki:** $\dot{m}_t = 2.0\,\mathrm{kg/s}$, $c_{p,\mathrm{t}} = 1850\,\mathrm{J/(kg\,K)}$, $c_{p,\mathrm{h}} = 4180\,\mathrm{J/(kg\,K)}$, $T_\mathrm{t1} = 95\,^\circ\mathrm{C}$, $T_\mathrm{t2} = 45\,^\circ\mathrm{C}$, $T_\mathrm{h1} = 18\,^\circ\mathrm{C}$, $T_\mathrm{h2} = 38\,^\circ\mathrm{C}$ (in d) $50\,^\circ\mathrm{C}$), $\alpha_\mathrm{t} = 900\,\mathrm{W/(m^2\,K)}$, $\alpha_\mathrm{h} = 3000\,\mathrm{W/(m^2\,K)}$, $R_f = 2.0 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$ (twice), $d = 0.0020\,\mathrm{m}$, $\lambda_\mathrm{s} = 50\,\mathrm{W/(m\,K)}$, tube $D = 0.025\,\mathrm{m}$, $L = 4.0\,\mathrm{m}$
**Iščemo:** $\dot{m}_h$, $U$, $A$, the number of tubes $N$, the areas for b), c) and d)

:::formula
$\dfrac{1}{U} = \dfrac{1}{\alpha_\mathrm{t}} + 2R_f + \dfrac{d}{\lambda_\mathrm{s}} + \dfrac{1}{\alpha_\mathrm{h}}$, $A = \dfrac{\Phi}{U\Delta T_\mathrm{lm}}$, $N = \dfrac{A}{\pi DL}$
:::

**Rešitev:**

1. a) $\Phi = 2.0 \cdot 1850 \cdot 50\,\mathrm{W} = 185\,000\,\mathrm{W}$. Flow rate of the water: $\dot{m}_h = 185\,000/(4180 \cdot 20)\,\mathrm{kg/s} \approx 2.21\,\mathrm{kg/s}$.
2. Resistances per square metre: $1/900 + 2 \cdot 0.00020 + 0.0020/50 + 1/3000 \approx 0.001884\,\mathrm{m^2\,K/W}$, so $U \approx 531\,\mathrm{W/(m^2\,K)}$.
3. The ends in counterflow: $\Delta T_1 = 95 - 38 = 57\,\mathrm{K}$, $\Delta T_2 = 45 - 18 = 27\,\mathrm{K}$; $\Delta T_\mathrm{lm} = (57 - 27)/\ln(57/27) \approx 40.15\,\mathrm{K}$.
4. $A = 185\,000/(530.7 \cdot 40.15)\,\mathrm{m^2} \approx 8.68\,\mathrm{m^2}$.
5. One tube has $\pi \cdot 0.025 \cdot 4.0 \approx 0.3142\,\mathrm{m^2}$, so $N = 8.68/0.3142 \approx 27.6$. We round up to $28$ tubes.
6. b) Without deposits the remaining resistance is $0.001884 - 0.00040 = 0.001484\,\mathrm{m^2\,K/W}$, the overall coefficient is $674\,\mathrm{W/(m^2\,K)}$ and the area $185\,000 \cdot 0.001484/40.15 \approx 6.84\,\mathrm{m^2}$. Fouling requires $27\,\%$ of additional area.
7. c) In parallel flow: $\Delta T_1 = 95 - 18 = 77\,\mathrm{K}$, $\Delta T_2 = 45 - 38 = 7\,\mathrm{K}$, $\Delta T_\mathrm{lm} = (77 - 7)/\ln(77/7) \approx 29.2\,\mathrm{K}$. The area is $A = 185\,000/(530.7 \cdot 29.19)\,\mathrm{m^2} \approx 11.9\,\mathrm{m^2}$.
8. d) In parallel flow it is not possible: the water would leave at $50\,^\circ\mathrm{C}$, warmer than the toluene at $45\,^\circ\mathrm{C}$. In counterflow the differences are $95 - 50 = 45\,\mathrm{K}$ and $45 - 18 = 27\,\mathrm{K}$.
9. $\Delta T_\mathrm{lm} = (45 - 27)/\ln(45/27) \approx 35.2\,\mathrm{K}$, so $A = 185\,000/(530.7 \cdot 35.24)\,\mathrm{m^2} \approx 9.89\,\mathrm{m^2}$. The flow rate of the water falls to $185\,000/(4180 \cdot 32)\,\mathrm{kg/s} \approx 1.38\,\mathrm{kg/s}$.
10. Answer: we need $2.2\,\mathrm{kg/s}$ of water and $28$ tubes; a clean heat exchanger would have $6.8\,\mathrm{m^2}$, parallel flow $11.9\,\mathrm{m^2}$. For $14\,\%$ more area we save $37.5\,\%$ of the water, but only in counterflow. (With a smaller flow rate of water $U$ would decrease somewhat, so the last area is a lower estimate.)

### Example 4: your turn – a glass condenser in distillation

In a glass condenser used for distillation, ethanol vapour condenses at $78\,^\circ\mathrm{C}$. The flow through the jacket is $0.020\,\mathrm{kg/s}$ of water ($4180\,\mathrm{J/(kg\,K)}$), which warms from $15\,^\circ\mathrm{C}$ to $20\,^\circ\mathrm{C}$. The cooling area is $0.020\,\mathrm{m^2}$. Find the overall coefficient.

**Podatki:** $T_\mathrm{t} = 78\,^\circ\mathrm{C}$ (constant), $\dot{m}_h = 0.020\,\mathrm{kg/s}$, $c_p = 4180\,\mathrm{J/(kg\,K)}$, $T_\mathrm{h1} = 15\,^\circ\mathrm{C}$, $T_\mathrm{h2} = 20\,^\circ\mathrm{C}$, $A = 0.020\,\mathrm{m^2}$
**Iščemo:** the overall coefficient $U$

:::formula
$U = \dfrac{\Phi}{A\,\Delta T_\mathrm{lm}}$
:::

**Rešitev:**

1. $\Phi = 0.020 \cdot 4180 \cdot 5\,\mathrm{W} = 418\,\mathrm{W}$.
2. Differences at the ends: $78 - 15 = 63\,\mathrm{K}$ and $78 - 20 = 58\,\mathrm{K}$.
3. Your turn: calculate $\Delta T_\mathrm{lm}$ and $U$.

:::premisli
What are $\Delta T_\mathrm{lm}$ and $U$? Would you be allowed to take the arithmetic mean here?
---
$\Delta T_\mathrm{lm} = (63 - 58)/\ln(63/58) \approx 60.47\,\mathrm{K}$ and $U = 418/(0.020 \cdot 60.47) \approx 346\,\mathrm{W/(m^2\,K)}$. The arithmetic mean is $60.5\,\mathrm{K}$, and the difference is less than a tenth of a per cent. When the end differences are almost equal, the error is negligible; at a ratio of $2$ it is approximately $4\,\%$, at $10$ already $41\,\%$.
:::

## Pogoste napake

- **Inlet minus outlet of the same fluid.** Anyone who takes $T_\mathrm{t1} - T_\mathrm{t2}$ for $\Delta T_1$ is mixing up the balance and the heat transfer. The balance contains the change of **one** fluid, $\Delta T_\mathrm{lm}$ contains the difference **between the fluids** at the same place.
- **Counterflow calculated as parallel flow.** People usually subtract the inlet temperature of the cold fluid from the inlet temperature of the hot fluid, because they are written next to each other. In counterflow these are at opposite ends. A sketch with arrows helps.
- **The arithmetic mean for every case.** It is always too large or equal, so it gives a heat exchanger that is too small. The error is not on the safe side.
- **“The cold fluid cannot be warmer than the hot one.”** This is true for parallel flow and for mixing. In counterflow it is true only for the fluids at the same place in the pipe, but not for the outlets at opposite ends.
- **Forgotten fouling.** A heat exchanger calculated with a clean $U$ reaches its design power only in the first few weeks. The fouling factor is included at the design stage.

## Povzetek

- **Balance** without losses and without phase changes, $C = \dot{m}c_p$: $\Phi = C_\mathrm{t}(T_\mathrm{t1} - T_\mathrm{t2}) = C_\mathrm{h}(T_\mathrm{h2} - T_\mathrm{h1})$.
- **The heat transfer equation** with the logarithmic mean temperature difference:

$$\Phi = UA\,\Delta T_\mathrm{lm}$$

$$\Delta T_\mathrm{lm} = \frac{\Delta T_1 - \Delta T_2}{\ln(\Delta T_1/\Delta T_2)}$$

- $\Delta T_1$ and $\Delta T_2$ are the differences **between the fluids** at the two ends of the heat exchanger; if they are equal, $\Delta T_\mathrm{lm}$ is simply this value.
- Conditions: steady state, no losses, constant $U$ and $c_p$, pure parallel flow or counterflow.
- $\Delta T_\mathrm{lm}$ is never larger than the arithmetic mean.
- For the same temperatures **counterflow** has a larger $\Delta T_\mathrm{lm}$ if both temperatures change. In it the cold fluid can leave warmer than the outgoing hot fluid, in parallel flow never.
- **Fouling** adds resistances $R_f$ in series and reduces $U$; complicated flows are corrected by the factor $F \le 1$.

## Za izpit

You must be able to state:

- the definitions of a heat exchanger, parallel flow, counterflow and crossflow, and the temperature profiles in the first two;
- the balance equations and the heat transfer equation, and the difference between them;
- the derivation of the logarithmic mean temperature difference with all four conditions;
- the value of $\Delta T_\mathrm{lm}$ for equal end differences, with justification;
- why counterflow is more favourable at the same temperatures and when the two arrangements are equivalent;
- the meaning of the fouling factor $R_f$ and the correction factor $F$.

### Task 1: heat recovery from a washing line

From a washing line in a factory, $0.50\,\mathrm{kg/s}$ of waste water flows out at $80\,^\circ\mathrm{C}$. In a counterflow heat exchanger with an area of $2.0\,\mathrm{m^2}$ we use it to heat $0.80\,\mathrm{kg/s}$ of fresh water at $12\,^\circ\mathrm{C}$. The overall coefficient of the clean heat exchanger is $1250\,\mathrm{W/(m^2\,K)}$, and for both streams of water $c_p = 4180\,\mathrm{J/(kg\,K)}$.
a) Find the heat flow transferred and both outlet temperatures. Check the result with $\Delta T_\mathrm{lm}$.
b) Because of fouling $U$ falls to $900\,\mathrm{W/(m^2\,K)}$. What are the heat flow and the fouling factor?
c) The line operates $4000$ hours a year, and heat costs $0.08\,€$ per kilowatt-hour. How much does the fouling cost per year?

**Rešitev:**

1. a) Heat capacity rates: $C_\mathrm{t} = 0.50 \cdot 4180 = 2090\,\mathrm{W/K}$, $C_\mathrm{h} = 0.80 \cdot 4180 = 3344\,\mathrm{W/K}$. We do not know the outlet temperatures, so we express them with $\Phi$.
2. At the inlet of the hot water $\Delta T_1 = T_\mathrm{t1} - T_\mathrm{h2} = 68 - \Phi/C_\mathrm{h}$, at its outlet $\Delta T_2 = T_\mathrm{t2} - T_\mathrm{h1} = 68 - \Phi/C_\mathrm{t}$ (in kelvins).
3. We subtract: $\Delta T_1 - \Delta T_2 = \Phi\,(1/C_\mathrm{t} - 1/C_\mathrm{h})$. We substitute into $\Phi = UA\Delta T_\mathrm{lm}$; the heat flow $\Phi$ cancels and $\ln(\Delta T_1/\Delta T_2) = UA\,(1/C_\mathrm{t} - 1/C_\mathrm{h})$ remains.
4. $UA = 1250 \cdot 2.0 = 2500\,\mathrm{W/K}$. The right-hand side is $2500 \cdot (1/2090 - 1/3344) \approx 0.4486$, so $\Delta T_2/\Delta T_1 = \mathrm{e}^{-0.4486} \approx 0.6385$; we denote the ratio by $E$.
5. From $68 - \Phi/C_\mathrm{t} = E\,(68 - \Phi/C_\mathrm{h})$ it follows that $\Phi = \dfrac{68\,(1 - E)}{1/C_\mathrm{t} - E/C_\mathrm{h}}$. Numerically $\Phi \approx 85.5\,\mathrm{kW}$.
6. Outlets: $T_\mathrm{t2} = 80 - 85\,490/2090 \approx 39.1\,^\circ\mathrm{C}$ and $T_\mathrm{h2} = 12 + 85\,490/3344 \approx 37.6\,^\circ\mathrm{C}$.
7. Check: the differences are $42.4\,\mathrm{K}$ and $27.1\,\mathrm{K}$, $\Delta T_\mathrm{lm} \approx 34.2\,\mathrm{K}$, and the product $2500 \cdot 34.2 = 85\,500\,\mathrm{W}$ agrees.
8. b) $UA = 900 \cdot 2.0 = 1800\,\mathrm{W/K}$, $E = \mathrm{e}^{-0.3230} \approx 0.7240$ and by the same formula $\Phi \approx 71.6\,\mathrm{kW}$.
9. Fouling factor (both sides together): $R_f = 1/900 - 1/1250 \approx 3.1 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$.
10. c) We calculate the lost heat flow from less heavily rounded values: $85.487 - 71.644 = 13.843\,\mathrm{kW}$. Per year this is approximately $13.843 \cdot 4000 \approx 55\,370\,\mathrm{kWh}$, which costs about $4400\,€$.
11. Answer: the clean heat exchanger recovers $85.5\,\mathrm{kW}$, and the water leaves at $37.6\,^\circ\mathrm{C}$. Because of fouling the overall coefficient has fallen by $28\,\%$ but the heat flow by only $16\,\%$, because $\Delta T_\mathrm{lm}$ has increased at the same time. Cleaning pays off if it costs less than $4400\,€$ a year.

### Task 2: derivation

State the conditions precisely and derive $\Phi = UA\,\Delta T_\mathrm{lm}$ for parallel flow, starting from the balances for both fluids on an area $\mathrm{d}A$. Show that for parallel flow in an infinitely large heat exchanger the outlet temperature of both fluids is equal to the temperature of the mixture.

**Rešitev:**

1. Conditions: steady state, no losses, constant $U$ and constant $c_p$ (constant $C_\mathrm{t}$, $C_\mathrm{h}$), negligible conduction along the flow, both fluids flow in the same direction.
2. Balances on $\mathrm{d}A$: the hot fluid cools, $\mathrm{d}T_\mathrm{t} = -\mathrm{d}\Phi/C_\mathrm{t}$, the cold one warms, $\mathrm{d}T_\mathrm{h} = \mathrm{d}\Phi/C_\mathrm{h}$.
3. For $\Delta T = T_\mathrm{t} - T_\mathrm{h}$ we have $\mathrm{d}(\Delta T) = -K\,\mathrm{d}\Phi$, where $K = 1/C_\mathrm{t} + 1/C_\mathrm{h}$.
4. With $\mathrm{d}\Phi = U\Delta T\,\mathrm{d}A$ we get $\mathrm{d}(\Delta T)/\Delta T = -KU\,\mathrm{d}A$, and after integration $\ln(\Delta T_2/\Delta T_1) = -KUA$.
5. The overall balances give $\Delta T_1 - \Delta T_2 = K\Phi$. We express $K = (\Delta T_1 - \Delta T_2)/\Phi$, substitute and obtain $\Phi = UA\,(\Delta T_1 - \Delta T_2)/\ln(\Delta T_1/\Delta T_2)$.
6. Infinite heat exchanger: $\Delta T_2 = \Delta T_1\,\mathrm{e}^{-KUA} \to 0$, so $T_\mathrm{t2} = T_\mathrm{h2} = T_\mathrm{m}$.
7. The balance $C_\mathrm{t}(T_\mathrm{t1} - T_\mathrm{m}) = C_\mathrm{h}(T_\mathrm{m} - T_\mathrm{h1})$ gives $T_\mathrm{m} = \dfrac{C_\mathrm{t}T_\mathrm{t1} + C_\mathrm{h}T_\mathrm{h1}}{C_\mathrm{t} + C_\mathrm{h}}$, which is exactly the temperature of the mixture. So parallel flow cannot transfer more than mixing.

### Task 3: a safety inspection of a cooler

A reaction gives off heat, so the mixture circulates through an external cooler. In parallel flow it cools from $80\,^\circ\mathrm{C}$ to $45\,^\circ\mathrm{C}$, and the water warms from $10\,^\circ\mathrm{C}$ to $35\,^\circ\mathrm{C}$. The designer determined the area with the arithmetic mean of the differences.
a) Prove that $\Delta T_\mathrm{lm}$ is always smaller than the arithmetic mean if the end differences are different and positive.
b) What fraction of the required area does the cooler have? Is the estimate on the safe side?
c) Prove that for the same four temperatures $\Delta T_\mathrm{lm}$ would be larger in counterflow, and calculate it.

**Rešitev:**

1. a) Let $a > b > 0$ and $r = a/b > 1$. We are proving $\dfrac{a - b}{\ln(a/b)} < \dfrac{a + b}{2}$, which is equivalent to $\ln r > \dfrac{2(r - 1)}{r + 1}$.
2. Take $f(r) = \ln r - \dfrac{2(r - 1)}{r + 1}$. Then $f(1) = 0$ and $f'(r) = \dfrac{1}{r} - \dfrac{4}{(r + 1)^2} = \dfrac{(r - 1)^2}{r(r + 1)^2}$.
3. The derivative is positive for $r > 1$, so $f$ is increasing and $f(r) > 0$. ∎
4. b) In parallel flow the differences are $80 - 10 = 70\,\mathrm{K}$ and $45 - 35 = 10\,\mathrm{K}$. The arithmetic mean is $40\,\mathrm{K}$, $\Delta T_\mathrm{lm} = (70 - 10)/\ln(70/10) \approx 30.8\,\mathrm{K}$.
5. The area is inversely proportional to the mean difference, so the cooler has only $30.8/40 \approx 77\,\%$ of the required area. The estimate is not on the safe side: the cooler could not remove the heat and the temperature of the mixture would rise.
6. c) In parallel flow the differences are $a = T_\mathrm{t1} - T_\mathrm{h1}$ and $b = T_\mathrm{t2} - T_\mathrm{h2}$, in counterflow $a' = T_\mathrm{t1} - T_\mathrm{h2}$ and $b' = T_\mathrm{t2} - T_\mathrm{h1}$. The sums are equal: $a + b = a' + b'$.
7. We denote the changes by $x = T_\mathrm{t1} - T_\mathrm{t2} > 0$ and $y = T_\mathrm{h2} - T_\mathrm{h1} > 0$. Then $a - b = x + y$ and $a' - b' = x - y$, so $|a' - b'| < a - b$. In counterflow the differences are less far apart.
8. For a constant sum $S$ we write $a = S(1 + s)/2$, $b = S(1 - s)/2$, where $0 < s < 1$ (at $s = 0$ we have $\Delta T_\mathrm{lm} = S/2$, the largest possible). Then $\Delta T_\mathrm{lm} = \dfrac{Ss}{\ln\frac{1 + s}{1 - s}}$. Since $\dfrac{1}{s}\ln\dfrac{1 + s}{1 - s} = 2\left(1 + \dfrac{s^2}{3} + \dfrac{s^4}{5} + \dots\right)$ is an increasing function of $s$, $\Delta T_\mathrm{lm}$ decreases with the spread $s$. Counterflow has a smaller $s$ and therefore a larger $\Delta T_\mathrm{lm}$. ∎
9. Numerically: $a' = 80 - 35 = 45\,\mathrm{K}$, $b' = 45 - 10 = 35\,\mathrm{K}$, $\Delta T_\mathrm{lm} = (45 - 35)/\ln(45/35) \approx 39.8\,\mathrm{K}$.
10. Answer: the cooler is almost a quarter too small. The cheapest correction is to swap the water connections to counterflow; with the same $U$ the same area would then be only half a per cent short.

## Drugače: Z analogijo

Imagine two lines of people passing bricks to each other. Everyone in the hot line starts with a full pile, everyone in the cold line with none. Two people meet and even out their piles as far as they can, then move on.

**Parallel flow** is as if the two lines walked side by side. The same pair is together all the time. At first they pass bricks quickly, because the difference is large, then more and more slowly. At best, both have half at the end.

**Counterflow** is as if the lines walked past each other. Someone in the cold line who has already received a lot meets someone who still has a full pile, and receives even more. Someone in the hot line who is almost empty meets someone with no bricks at all and gives away the last ones too. Nowhere is there a large difference, but everywhere there is some difference. That is why the cold line can leave with almost full piles.

The logarithmic mean also has a meaning in this picture. The rate of passing is proportional to the difference. Pairs with a small difference pass bricks slowly and need a longer path for the same number of bricks, so they carry more weight in the average along the path. The average shifts towards the smaller value.

The limit of the analogy: bricks are counted, whereas heat flows because of a difference in **temperature**. For fluids with different heat capacity rates, half the heat does not mean half the temperature.

## Drugače: Bolj natančno

**Why logarithmic, of all things.** The required area is $A = \dfrac{1}{U}\displaystyle\int_0^\Phi \dfrac{\mathrm{d}\varphi}{\Delta T}$. The mean difference is therefore $\Phi$ divided by this integral, that is, the **harmonic mean** of the difference over the heat flow transferred. The five sections in the explanation were a numerical approximation of precisely this integral. If $U$ or $c_p$ is not constant, the closed formula no longer applies. The integral remains, except that the variable $U$ stands under it, $A = \displaystyle\int_0^\Phi \dfrac{\mathrm{d}\varphi}{U\,\Delta T}$, and a computer adds it up section by section.

**Effectiveness and number of transfer units.** When we do not know the outlet temperatures, it is more convenient to compare the actual heat flow with the largest possible one. The largest change $T_\mathrm{t1} - T_\mathrm{h1}$ can be experienced only by the stream with the smaller heat capacity rate $C_\mathrm{min}$, so the **effectiveness** is $\varepsilon = \Phi/(C_\mathrm{min}(T_\mathrm{t1} - T_\mathrm{h1}))$. It depends on the **number of transfer units** $\mathrm{NTU} = UA/C_\mathrm{min}$ and the ratio $C_r = C_\mathrm{min}/C_\mathrm{max}$. For counterflow

$$\varepsilon = \frac{1 - \mathrm{e}^{-\mathrm{NTU}(1 - C_r)}}{1 - C_r\,\mathrm{e}^{-\mathrm{NTU}(1 - C_r)}}.$$

For $C_r = 1$ the expression simplifies to $\varepsilon = \mathrm{NTU}/(1 + \mathrm{NTU})$. A regenerator with $95\,\%$ recovery has $\varepsilon = 0.95$, so it needs $\mathrm{NTU} = 0.95/0.05 = 19$. For $90\,\%$, $9$ would be enough: the last five per cent more than double the area.

**Phase change inside the heat exchanger.** In an evaporator the liquid first heats up to its boiling point, then boils, and finally the vapour is superheated. The temperature profile has three different parts, so a single $\Delta T_\mathrm{lm}$ for the whole heat exchanger does not hold. We calculate each part separately. In this way we also discover the **smallest temperature difference** (the *pinch*), which likes to hide in the middle of the device.

## Drugače: Uporaba v stroki

**Pasteurisation.** For $10\,000\,\mathrm{kg}$ of milk per hour ($c_p = 3900\,\mathrm{J/(kg\,K)}$), heating from $4\,^\circ\mathrm{C}$ to $72\,^\circ\mathrm{C}$ would require about $737\,\mathrm{kW}$. With regeneration the heater supplies only $37\,\mathrm{kW}$. The regenerator transfers $700\,\mathrm{kW}$ at a difference of $3.4\,\mathrm{K}$, which at $U = 3500\,\mathrm{W/(m^2\,K)}$ means $59\,\mathrm{m^2}$ of plates. The pasteurised side is at a higher pressure, so that raw milk cannot get into it if a crack forms.

**Ventilation and power engineering.** In the heat recovery unit of a building the exhaust air heats the fresh air. In a thermal power station the water flows through a chain of heaters fed with steam from the turbine before it reaches the boiler; every kelvin less of difference saves fuel.

**Safety.** If a tube in a cooler bursts, the fluids mix in the direction of the pressure drop. So it is decided at the design stage which side has the higher pressure, and a solvent detector is fitted at the cooling water outlet. A side of the heat exchanger that can be shut off needs a safety valve, because a trapped fluid that is heated raises the pressure very quickly.

**Costs.** A larger area raises the price of the device but reduces energy consumption. The sum of the annual share of the purchase cost and the energy costs has a minimum, which determines the economical $\Delta T$ at the end of the heat exchanger; it is often between $5$ and $20\,\mathrm{K}$.

## Preveri se

? A report on the inspection of a plate heat exchanger says: “$\Delta T_\mathrm{lm}$ has fallen from $12\,\mathrm{K}$ to $8\,\mathrm{K}$.” What does this quantity mean?
- That the hot fluid cooled by that many degrees less.
~ The cooling of one fluid appears in the balance. $\Delta T_\mathrm{lm}$ compares the two fluids with each other.
- The difference between the inlet temperature of the hot fluid and the inlet temperature of the cold fluid.
~ That is the largest available difference. In counterflow the inlet temperatures do not even meet at the same end.
+ The mean difference between the hot and the cold fluid along the heat exchanger, which together with $U$ and $A$ gives the heat flow transferred.
- The arithmetic mean of all four measured temperatures.
~ The mean of four temperatures is a temperature, not a difference, and does not tell you how much heat is transferred.
> By definition $\Delta T_\mathrm{lm} = \Phi/(UA)$, and it is calculated from the differences between the fluids at the two ends.

? Four heat exchangers have the differences between the fluids at their ends as given. Put them in order from the smallest to the largest $\Delta T_\mathrm{lm}$.
1. $40\,\mathrm{K}$ and $10\,\mathrm{K}$
2. $70\,\mathrm{K}$ and $10\,\mathrm{K}$
3. $60\,\mathrm{K}$ and $20\,\mathrm{K}$
4. $40\,\mathrm{K}$ and $40\,\mathrm{K}$
> The values are $21.6$; $30.8$; $36.4$ and $40\,\mathrm{K}$. The last three have the same arithmetic mean $40\,\mathrm{K}$, but the further apart the differences are, the smaller $\Delta T_\mathrm{lm}$ is.

? In a counterflow cooler we always cool oil from $90\,^\circ\mathrm{C}$ to $50\,^\circ\mathrm{C}$; water enters at $20\,^\circ\mathrm{C}$ and leaves at $40\,^\circ\mathrm{C}$. What happens if we double the flow rate of the water and still cool the oil in the same way?
- The water still leaves at $40\,^\circ\mathrm{C}$, so the required area does not change.
~ The heat flow is the same, but there is twice as much water. By the balance it warms by only half as much, so by $10\,\mathrm{K}$.
+ The water leaves at $30\,^\circ\mathrm{C}$, $\Delta T_\mathrm{lm}$ increases, the required area decreases.
- The water leaves at $30\,^\circ\mathrm{C}$, so $\Delta T_\mathrm{lm}$ falls and a larger area is needed.
~ Colder water means a larger difference from the oil at the hot end, not a smaller one: $90 - 30 = 60\,\mathrm{K}$ instead of $50\,\mathrm{K}$.
- The required area is exactly halved, because there is twice as much water.
~ The area is not inversely proportional to the flow rate. The flow rate has its effect through $\Delta T_\mathrm{lm}$ and $U$, and both change considerably less.
> The differences at the ends are now $60$ and $30\,\mathrm{K}$, $\Delta T_\mathrm{lm} \approx 43.3\,\mathrm{K}$ instead of $39.2\,\mathrm{K}$. In addition, $U$ increases because the water flows faster.

? Read the end temperatures from the graph and calculate the logarithmic mean temperature difference in kelvins to one decimal place.
:::risba graf
opis: Parallel flow. Horizontally the fraction of the area from 0 to 1. The hot fluid cools from 80 °C on the left to 50 °C on the right. The cold fluid warms from 20 °C on the left to 40 °C on the right. The arrows of both streams point to the right.
x: 0 .. 1 | 0,2 | fraction of the area
y: 0 .. 90 | 10 | T [°C]
f: 44 + 36*exp(-1,791759*x) | oranžna debelo | 0 .. 1
f: 44 - 24*exp(-1,791759*x) | modra debelo | 0 .. 1
puščica: 0,4; 70 -> 0,6; 64 | hot | nad | oranžna
puščica: 0,4; 25 -> 0,6; 29 | cold | pod | modra
:::
= 27.9 K | 0.2
~ 35.0 | You took the arithmetic mean of the differences 60 K and 10 K. It gives too small an area.
~ 34.8 | You calculated it as counterflow (differences 40 K and 30 K). The arrows point in the same direction.
~ 24.7 | You took the changes of each fluid separately (30 K and 20 K). You need the differences between the fluids at each end.
> On the left $80 - 20 = 60\,\mathrm{K}$, on the right $50 - 40 = 10\,\mathrm{K}$. $\Delta T_\mathrm{lm} = 50/\ln 6 \approx 27.9\,\mathrm{K}$.

? Water for cleaning a food production line is heated from $20\,^\circ\mathrm{C}$ to $60\,^\circ\mathrm{C}$; the flow rate is $0.35\,\mathrm{kg/s}$, $c_p = 4180\,\mathrm{J/(kg\,K)}$. It is heated by steam that condenses at $100\,^\circ\mathrm{C}$, and the overall coefficient is $2000\,\mathrm{W/(m^2\,K)}$. What is the required area in $\mathrm{m^2}$ to two decimal places?
= 0.51 m² | 0.01
~ 0.49 | You used the arithmetic mean 60 K instead of the logarithmic one.
~ 0.73 | You took the warming of the water (40 K) as the temperature difference. The heat transfer equation contains the difference between the steam and the water.
~ 0.37 | You took only the difference at the water inlet (80 K), but it falls along the pipe.
> $\Phi = 0.35 \cdot 4180 \cdot 40\,\mathrm{W} = 58\,520\,\mathrm{W}$, $\Delta T_\mathrm{lm} = (80 - 40)/\ln 2 \approx 57.7\,\mathrm{K}$, $A = 58\,520/(2000 \cdot 57.7) \approx 0.51\,\mathrm{m^2}$.

:::simboli
\Phi | heat flow in the heat exchanger | \Phi = UA\,\Delta T_\mathrm{lm} | W
\varphi | heat flow transferred from the first end to the chosen point | | W | from 0 to $\Phi$
U | overall heat transfer coefficient | | W/(m^2\,K)
A | heat transfer area | A = \frac{\Phi}{U\Delta T_\mathrm{lm}} | m^2
\Delta T | difference between the hot and the cold fluid | \Delta T = T_\mathrm{t} - T_\mathrm{h} | K | at the same place in the heat exchanger
\Delta T_1, \Delta T_2 | differences between the fluids at the ends of the heat exchanger | | K
\Delta T_\mathrm{lm} | logarithmic mean temperature difference | \Delta T_\mathrm{lm} = \frac{\Delta T_1 - \Delta T_2}{\ln(\Delta T_1/\Delta T_2)} | K
T | temperature | | K
T_\mathrm{t}, T_\mathrm{h} | temperatures of the hot and the cold fluid | | K | also in °C
T_\mathrm{t1}, T_\mathrm{t2} | inlet and outlet temperature of the hot fluid | | K | also in °C
T_\mathrm{h1}, T_\mathrm{h2} | inlet and outlet temperature of the cold fluid | | K | also in °C
C_\mathrm{t}, C_\mathrm{h} | heat capacity rate of the hot and the cold stream | C = \dot{m}c_p | W/K
\dot{m}_t, \dot{m}_h | mass flow rate of the hot and the cold fluid | | kg/s
\dot{m}_p | mass flow rate of the steam | \dot{m}_p = \frac{\Phi}{q_i} | kg/s
c_p | specific heat capacity at constant pressure | | J/(kg\,K)
q_i | specific latent heat of condensation | | J/kg
\alpha_\mathrm{t}, \alpha_\mathrm{h} | heat transfer coefficients on the hot and the cold side | | W/(m^2\,K)
R_f, R_{f,\mathrm{t}}, R_{f,\mathrm{h}} | fouling factor (resistance of the deposit) | | m^2\,K/W
d | thickness of the wall | | m
\lambda_\mathrm{s} | thermal conductivity of the wall | | W/(m\,K)
F | correction factor for complicated flows | | – | at most 1
D | diameter of the tube | | m
L | length of the tube | L = \frac{A}{\pi D} | m
N | number of tubes | N = \frac{A}{\pi DL} | –
\varepsilon | effectiveness of the heat exchanger | \varepsilon = \frac{\Phi}{C_\mathrm{min}(T_\mathrm{t1} - T_\mathrm{h1})} | –
\mathrm{NTU} | number of transfer units | \mathrm{NTU} = \frac{UA}{C_\mathrm{min}} | –
C_r | ratio of the heat capacity rates | C_r = \frac{C_\mathrm{min}}{C_\mathrm{max}} | – | between 0 and 1
:::

<<RACUN
vrednost: 0.05*4180*20 | 4180
vrednost: 836/1100*(1/34+1/32+1/30+1/28+1/26) | 0.1278
vrednost: 10/ln(35/25) | 29.72
vrednost: 30/ln(3) | 27.31
vrednost: 4180/(1100*27.31) | 0.139
limita: (x-1)/ln(x) | x | 1 | 1
vrednost: 20/ln(5/3) | 39.15
vrednost: 96000/(350*39.15) | 7.0
vrednost: 60/ln(2.5) | 65.48
vrednost: 125400/(1500*65.48*pi*0.025) | 16.3
vrednost: 125400*3600/2200000 | 205.2
vrednost: 1/900+0.0004+0.002/50+1/3000 | 0.001884
vrednost: 30/ln(57/27) | 40.15
vrednost: 185000/(530.7*40.15) | 8.68
vrednost: 185000*0.001484/40.15 | 6.84
vrednost: 185000/(530.7*70/ln(11)) | 11.9
vrednost: 185000/(530.7*18/ln(45/27)) | 9.89
vrednost: 418/(0.02*5/ln(63/58)) | 345.7
vrednost: 2500*(1/2090-1/3344) | 0.4486
vrednost: 68*(1-exp(-0.4486))/(1/2090-exp(-0.4486)/3344)/1000 | 85.5
vrednost: 68*(1-exp(-0.3230))/(1/2090-exp(-0.3230)/3344)/1000 | 71.6
vrednost: 68*(1-exp(-2500*(1/2090-1/3344)))/(1/2090-exp(-2500*(1/2090-1/3344))/3344)/1000 | 85.487
vrednost: 68*(1-exp(-1800*(1/2090-1/3344)))/(1/2090-exp(-1800*(1/2090-1/3344))/3344)/1000 | 71.644
vrednost: (85.487-71.644)*4000 | 55372
vrednost: 55370*0.08 | 4429.6
vrednost: 1/900-1/1250 | 0.00031
enako: 1/r-4/(r+1)^2 | (r-1)^2/(r*(r+1)^2)
vrednost: 60/ln(7) | 30.8
vrednost: 10/ln(45/35) | 39.8
vrednost: 40/ln(3) | 36.4
vrednost: 30/ln(4) | 21.6
vrednost: 30/ln(2) | 43.3
vrednost: 50/ln(6) | 27.9
vrednost: 58520*ln(2)/(2000*40) | 0.51
resi: x/(1+x)=0.95 | x | 19
>>
