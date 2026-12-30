---
izvirnik: 65b115c823e5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Ana's family heat their home with a wood-burning stove. In an online shop Ana finds a device for $79$ €: a small heat engine that you place on the hot plate of the stove and that drives a generator for charging phones. The advert promises: “Turns $500\,\mathrm{W}$ of heat into $200\,\mathrm{W}$ of electric power!”

The plate of the stove is at about $127\,^\circ\mathrm{C}$, the room is at $27\,^\circ\mathrm{C}$. Ana wonders whether the promise is possible at all or whether she would be throwing her money away.

The answer does not require testing the device. Two laws about energy, which you will meet in this lesson, are enough: how heat is divided between work and internal energy, and how much heat any machine can turn into work at all. The same rules tell you how much of the money spent on petrol really drives a car and why power stations need cooling towers.

## Razlaga

**1. One example from start to finish.** There is air in a cylinder with a movable piston. The piston is light and moves without friction, so the pressure of the gas is equal to the outside pressure all the time, $p = 1.0 \cdot 10^5\,\mathrm{Pa}$. We heat the cylinder slowly with a burner and supply heat $Q = 350\,\mathrm{J}$ to the gas. The gas expands from $1.0\,\mathrm{L}$ to $2.0\,\mathrm{L}$, pushing the piston outwards.

When the gas pushes the piston, it **does work** on the piston. The force of the gas on the piston is $F = pS$, where $S$ is the area of the piston. The piston moves by $s$, so the gas does work $F s = p S s$. The product $S s$ is exactly the increase in volume $\Delta V$, so at constant pressure the gas does work $p\,\Delta V$.

The convention, however, is different: $A$ stands for the work that the gas **receives** from the surroundings, just as with heat we count how much the gas receives. This is also how the Matura formula sheet writes it. When the gas pushes the piston, it gives out work, so the work it receives is negative:

$$A = -p\,\Delta V$$

In our example $\Delta V = 1.0\,\mathrm{L} = 1.0 \cdot 10^{-3}\,\mathrm{m^3}$, so

$$A = -1.0 \cdot 10^5 \cdot 1.0 \cdot 10^{-3} = -100\,\mathrm{J}$$

The gas gave out $100\,\mathrm{J}$ of work to the piston. So of the $350\,\mathrm{J}$ of heat supplied, only $100\,\mathrm{J}$ went into work. The remaining $250\,\mathrm{J}$ did not disappear: it stayed in the gas as greater **internal energy** $W_n$. The molecules move faster; the temperature of the gas has risen.

**2. First law of thermodynamics.** From one example we can write a general rule. The internal energy of a gas is changed by the work that the gas receives and by the heat that the gas receives:

$$A + Q = \Delta W_n$$

This is the **first law of thermodynamics**, the law of conservation of energy for heat and work. On the formula sheet it is written as $A + Q = \Delta W$, where $\Delta W$ means the change of internal energy. For our cylinder:

$$\Delta W_n = -100\,\mathrm{J} + 350\,\mathrm{J} = 250\,\mathrm{J}$$

You have to be careful with the signs. We count both quantities on the left from the point of view of the gas: what the gas receives is positive, what it gives out is negative.

| Quantity | positive when … | negative when … |
|---|---|---|
| $Q$ | the gas receives heat | the gas gives off heat |
| $A$ | we compress the gas | the gas expands |
| $\Delta W_n$ | the temperature rises | the temperature falls |

:::premisli
We heat the gas in the cylinder with the same heat $350\,\mathrm{J}$, but this time we fix the piston firmly in place. Will the temperature of the gas rise more or less than before? Why?
---
More. The gas cannot expand, so it neither gives out nor receives work ($A = 0$). All $350\,\mathrm{J}$ go into internal energy, whereas before only $250\,\mathrm{J}$ did.
:::

From the lesson on internal energy you know $\Delta W_n = Q$. This is exactly the case with the piston fixed: the volume does not change and $A = 0$.

**3. Work in the $p$–$V$ diagram.** We can draw the state of a gas as a point in a diagram with the volume on the horizontal axis and the pressure on the vertical axis. Our expansion at constant pressure is a horizontal line segment. The area under it is a rectangle with sides $p$ and $\Delta V$, so it is exactly the work that the gas gives out to the piston. Because the gas expands, the work it receives is $A = -100\,\mathrm{J}$.

:::risba graf
opis: A p–V diagram. The horizontal axis shows the volume V in litres from 0 to 3, the vertical axis the pressure p in units of 10⁵ Pa from 0 to 1.5. A horizontal line segment at p = 1 goes from V = 1 L to V = 2 L, with an arrow pointing towards larger volume. The rectangle under the segment is shaded and labelled with an area of 100 J.
x: 0 .. 3 | 1 | V [L]
y: 0 .. 1,5 | 0,5 | p [10^5 Pa]
pravokotnik: 1; 0 .. 2; 1 | modra ozadje
črta: 1; 1 -> 2; 1 | modra debelo
puščica: 1,2; 1,2 -> 1,8; 1,2 | expansion | nad
napis: 1,5; 0,5 | area 100 J | sredina
podnapis: The area under the line in a p–V diagram is the size of the work. In expansion A = −100 J.
:::

This also holds when the pressure is not constant: the size of the work is always the area under the line in the $p$–$V$ diagram; the sign of $A$ is negative in expansion and positive in compression. In the simulation “Gas in a cylinder: p–V diagram” below, the gas expands once at constant pressure and once at constant temperature, between the same two volumes. Notice in which process the area under the line is larger, and so where the gas does more work.

**4. Heat engine.** A piston that is pushed out just once does not drive a car. An engine must work in a cycle: the gas heats up and expands, then we cool it and compress it back to its initial state. Because the gas returns to the same state, at the end of the cycle its internal energy is the same as at the beginning. All the energy that comes into it must also go out.

Every **heat engine** (a petrol engine, a steam turbine, Ana's little engine) works like this:

- in one cycle it receives heat $Q_1$ from a hotter body (combustion, hot steam, the plate of the stove),
- it gives out part of this energy as work $A$,
- it gives off the rest $Q_2$ to a colder body (the surroundings, the exhaust, a river).

:::risba skica
opis: The energy flow through a heat engine. At the top is a rectangle “hotter body, T₁”, at the bottom a rectangle “colder body, T₂”, and in the middle a circle “engine”. The arrow Q₁ goes from the hotter body into the engine, the arrow Q₂ from the engine into the colder body, and the arrow A goes out of the engine horizontally to the right.
območje: 0; 0 .. 8; 6
enota: 38
pravokotnik: 1; 4,8 .. 7; 5,8 | oranžna ozadje
napis: 4; 5,3 | hotter body, T_1 | sredina
krog: 4; 3 | 0,8 | modra
napis: 4; 3 | engine | sredina
pravokotnik: 1; 0,2 .. 7; 1,2 | modra ozadje
napis: 4; 0,7 | colder body, T_2 | sredina
puščica: 4; 4,8 -> 4; 3,8 | Q_1 | desno
puščica: 4; 2,2 -> 4; 1,2 | Q_2 | desno
puščica: 4,8; 3 -> 7,2; 3 | A | nad
:::

For an engine we calculate with the sizes of the energies, so all three are positive. Careful: here $A$ is not the work that the gas receives but the work that the engine gives out in one cycle. Conservation of energy for one cycle says

$$Q_1 = A + Q_2$$

**5. Efficiency.** We pay for the heat $Q_1$ (fuel, firewood), but only the work $A$ is useful. The ratio is the **efficiency**:

$$\eta = \frac{A}{Q_1}$$

Efficiency has no unit. We often write it as a percentage: $\eta = 0.30$ means $30\,\%$. A car engine has about $25$ to $35\,\%$, a modern thermal power station about $40\,\%$.

**6. A limit that no engine exceeds.** Why not build an engine with $Q_2 = 0$ that would turn all the heat into work? Because we cannot return the gas to its initial state without cooling it. Part of the heat must always go to a colder body. This is the content of the **second law of thermodynamics**. The French engineer Sadi Carnot calculated the greatest possible efficiency of an engine between bodies with temperatures $T_1$ and $T_2$:

$$\eta_{\max} = 1 - \frac{T_2}{T_1}$$

The temperatures must be in **kelvins**. Because of friction and heat losses, real engines achieve less than this limit.

:::premisli
Suppose Ana put the little engine on a hotter part of the stove, at $327\,^\circ\mathrm{C}$, while the room stays at $27\,^\circ\mathrm{C}$. Predict whether the maximum efficiency increases or decreases, then calculate it.
---
It increases: $T_1 = 600\,\mathrm{K}$, $T_2 = 300\,\mathrm{K}$, $\eta_{\max} = 1 - \dfrac{300}{600} = 0.50$. For the same lower temperature, a larger temperature difference means a greater maximum efficiency.
:::

## Rešeni primeri

### Example 1: compression in a pump

Matic is inflating a ball with a hand pump. With one push of the handle he does $60\,\mathrm{J}$ of work on the air in the pump, while the air gives off $15\,\mathrm{J}$ of heat through the walls. By how much does the internal energy of the air change?

**Podatki:** the work Matic does on the air is $60\,\mathrm{J}$, so the air receives work $A = 60\,\mathrm{J}$; heat given off $15\,\mathrm{J}$, so $Q = -15\,\mathrm{J}$
**Iščemo:** change of internal energy $\Delta W_n$

:::formula
$A + Q = \Delta W_n$
:::

**Rešitev:**

1. We determine the signs. The air is compressed and receives work, so $A = +60\,\mathrm{J}$. It gives off heat, so $Q = -15\,\mathrm{J}$.
2. We substitute: $\Delta W_n = (60 - 15)\,\mathrm{J} = 45\,\mathrm{J}$.
3. The result is positive, so the air heats up, and the pump with it.
4. Answer: the internal energy of the air increases by $45\,\mathrm{J}$.

### Example 2: expansion at constant pressure

A gas in a cylinder with a piston is at a constant pressure of $2.0 \cdot 10^5\,\mathrm{Pa}$. We heat it with $750\,\mathrm{J}$ of heat and its volume increases from $3.0\,\mathrm{L}$ to $4.5\,\mathrm{L}$. What is the work that the gas receives, and by how much does its internal energy increase?

**Podatki:** $p = 2.0 \cdot 10^5\,\mathrm{Pa}$, $Q = 750\,\mathrm{J}$, $V_1 = 3.0\,\mathrm{L}$, $V_2 = 4.5\,\mathrm{L}$
**Iščemo:** the work $A$ that the gas receives and the change of internal energy $\Delta W_n$

:::formula
$A = -p\,\Delta V$, then $\Delta W_n = A + Q$
:::

**Rešitev:**

1. Change of volume: $\Delta V = 4.5\,\mathrm{L} - 3.0\,\mathrm{L} = 1.5\,\mathrm{L} = 1.5 \cdot 10^{-3}\,\mathrm{m^3}$. We convert the litres, because the pressure is in pascals.
2. Work: $A = -2.0 \cdot 10^5 \cdot 1.5 \cdot 10^{-3}\,\mathrm{J} = -300\,\mathrm{J}$. The gas expands and gives out work, so $A$ is negative.
3. First law: $\Delta W_n = (-300 + 750)\,\mathrm{J} = 450\,\mathrm{J}$.
4. Answer: the gas receives work $A = -300\,\mathrm{J}$ (it gives out $300\,\mathrm{J}$ of work to the piston), and its internal energy increases by $450\,\mathrm{J}$.

### Example 3: is the advert honest?

Let us return to Ana. The plate of the stove is at $127\,^\circ\mathrm{C}$, the room at $27\,^\circ\mathrm{C}$. The advert claims that the little engine turns a heat flow of $500\,\mathrm{W}$ into $200\,\mathrm{W}$ of power. Is this possible? What is the greatest power that the little engine can give at all?

**Podatki:** $t_1 = 127\,^\circ\mathrm{C}$, $t_2 = 27\,^\circ\mathrm{C}$, rate of heat flow received $P_1 = 500\,\mathrm{W}$, promised power $P = 200\,\mathrm{W}$
**Iščemo:** the promised efficiency $\eta$, the maximum efficiency $\eta_{\max}$ and the maximum power $P_{\max}$

:::formula
$\eta = \dfrac{P}{P_1}$, $\eta_{\max} = 1 - \dfrac{T_2}{T_1}$, $P_{\max} = \eta_{\max} P_1$
:::

**Rešitev:**

1. The rate of heat flow $P_1$ is the heat that the engine receives in one second, and the power $P$ is the work it does in one second. So the efficiency is also a ratio of powers. The advert promises $\eta = \dfrac{200}{500} = 0.40$, i.e. $40\,\%$.
2. We convert the temperatures to kelvins: $T_1 = 127 + 273 = 400\,\mathrm{K}$, $T_2 = 27 + 273 = 300\,\mathrm{K}$.
3. Greatest possible efficiency: $\eta_{\max} = 1 - \dfrac{300}{400} = 0.25$, i.e. $25\,\%$.
4. Maximum power: $P_{\max} = 0.25 \cdot 500\,\mathrm{W} = 125\,\mathrm{W}$. A real little engine with a generator gives considerably less.
5. Answer: the advert promises $40\,\%$, but the second law allows at most $25\,\%$, or $125\,\mathrm{W}$. The promise is impossible, so the advert is not to be trusted and Ana will do better to save her money.

### Example 4: now it's your turn

During one hour of driving, a car engine receives $180\,\mathrm{MJ}$ of heat from burnt petrol and gives off $126\,\mathrm{MJ}$ to the surroundings (exhaust, radiator). The petrol for this hour costs $9$ €. What is the efficiency of the engine, and how many euros of this $9$ € are really turned into work?

**Podatki:** $Q_1 = 180\,\mathrm{MJ}$, $Q_2 = 126\,\mathrm{MJ}$, price of the petrol $9$ €
**Iščemo:** the efficiency $\eta$ and the part of the price that goes into work

:::formula
$A = Q_1 - Q_2$, $\eta = \dfrac{A}{Q_1}$
:::

**Rešitev:**

1. Work of the engine: $A = 180\,\mathrm{MJ} - 126\,\mathrm{MJ} = 54\,\mathrm{MJ}$.
2. Now calculate the efficiency $\eta$.
3. The part of the price that goes into work is the efficiency multiplied by the price. Calculate this too.

:::premisli
What are $\eta$ and the part of the price that drives the car?
---
$\eta = \dfrac{54\,\mathrm{MJ}}{180\,\mathrm{MJ}} = 0.30$, i.e. $30\,\%$. The part that goes into work is $0.30 \cdot 9 = 2.70$ €, and the remaining $6.30$ € leaves as heat through the exhaust and the radiator.
:::

## Pogoste napake

- **Degrees Celsius in Carnot's formula.** With $1 - \dfrac{27}{127}$ you get about $0.79$ and think that Ana's advert is honest. A ratio of temperatures has meaning only for absolute temperature. Always add $273$ first.
- **Wrong sign of the work.** If you substitute $A = +p\,\Delta V$ into $A + Q = \Delta W_n$ for expansion, you get too much internal energy. When the gas pushes the piston, it gives out energy, so $A = -p\,\Delta V$ is negative. In compression $A$ is positive, and the internal energy increases if the gas gives off less heat than the work it receives.
- **Efficiency relative to the heat given off.** $\dfrac{A}{Q_2}$ is not the efficiency. You compare with what you pay for, i.e. with the heat received $Q_1$. $\dfrac{Q_2}{Q_1}$ is not the efficiency either, but the fraction that is lost.
- **“A good engine can have $100\,\%$.”** Even without friction an engine must give off part of the heat to a colder body. Better technology can only get closer to the limit $1 - \dfrac{T_2}{T_1}$.
- **“Without heat the temperature does not change.”** In fast compression the heat has no time to escape ($Q = 0$), but the work we do on the gas increases its internal energy. That is why a pump heats up.

## Povzetek

- $A$ is the work that the gas receives. At constant pressure $A = -p\,\Delta V$, in expansion $A < 0$; the size of the work is the area under the line in the $p$–$V$ diagram.
- First law of thermodynamics: $A + Q = \Delta W_n$ (on the formula sheet $A + Q = \Delta W$). $Q > 0$ when the gas receives heat, $A > 0$ when we compress the gas.
- In one cycle a heat engine receives $Q_1$ from a hotter body, does work $A$ and gives off $Q_2$ to a colder one: $Q_1 = A + Q_2$.
- Efficiency $\eta = \dfrac{A}{Q_1}$, without a unit, often as a percentage.
- Maximum efficiency (Carnot): $\eta_{\max} = 1 - \dfrac{T_2}{T_1}$, temperatures in kelvins. An efficiency of $100\,\%$ is not possible (second law of thermodynamics).

## Drugače: Z analogijo

Think of a heat engine as a water mill. Water flows in from a height $h_1$, turns the wheel and flows away at a lower height $h_2$. The wheel does not “use up” the water: all the water that flows in also flows out. It only makes use of its fall.

- The heat $Q_1$ that flows in from the hot body is like the water that flows in from above.
- The heat $Q_2$ that flows out into the cold body is like the water that flows away below.
- The work $A$ is what the wheel does during the fall.

A mill without a lower channel does not work, because the water has nowhere to flow away. In the same way an engine does not work without a colder body. A larger fall gives more work. In an engine the role of “height” is played by the absolute temperature, so the greater the difference between $T_1$ and $T_2$ compared with $T_1$, the greater the efficiency. Carnot himself thought about engines using exactly this comparison.

The analogy has a limit: in a mill the water stays water, but in a heat engine part of the energy really is turned into work, so $Q_2$ is smaller than $Q_1$.

## Drugače: Bolj natančno

**Signs in other books.** Some textbooks write the work that the gas *does* as $A'$ (or simply as $A$) and use $\Delta W_n = Q - A'$. Because $A' = -A$, this is the same equation as $A + Q = \Delta W_n$: the physics is the same, only the sign of the work is swapped. Before you use a formula, check what the work in it means; at the Matura, calculate with the form on the formula sheet.

**A cyclic process in the $p$–$V$ diagram.** In an engine the gas traces out a closed curve. In expansion (the upper part of the curve, higher pressure) the gas does more work than it receives in compression (the lower part, lower pressure). The area inside the loop is the work that the engine gives out in one cycle.

**The Carnot cycle.** The greatest efficiency is reached by an ideal engine that receives and gives off heat only at constant temperature (two isotherms), while in between the gas expands and is compressed without exchanging heat. Every real engine between the same two temperatures has a lower efficiency.

**A reversed engine.** A refrigerator and a heat pump work the other way round: with work (electricity) they pump heat from a colder to a warmer body. By itself heat always flows only from a warmer to a colder body; this is another form of the second law.

## Preveri se

? Three statements hold for every heat engine; one does not belong. Which one?
- It receives heat from a hotter body.
~ This is true of every heat engine: without a source of heat there is no work.
- It gives off part of the heat to a colder body.
~ This is always true and is exactly the content of the second law of thermodynamics.
+ It turns all the heat it receives into work.
- It does work in repeating cycles.
~ The engine must return the gas to its initial state, so it works in cycles.
> No engine can turn all the heat into work: part of it must go to a colder body, so $\eta < 1$.

? In one cycle an engine receives $2000\,\mathrm{J}$ of heat and gives off $1400\,\mathrm{J}$ of heat. What is its efficiency?
- $0.70$
~ This is $\dfrac{Q_2}{Q_1}$, the fraction that is lost, not the fraction that goes into work.
- $0.43$
~ This is $\dfrac{A}{Q_2}$. For efficiency we compare with the heat received $Q_1$.
+ $0.30$
- $1.43$
~ This is $\dfrac{Q_1}{Q_2}$. Efficiency cannot be greater than $1$.
> $A = 2000\,\mathrm{J} - 1400\,\mathrm{J} = 600\,\mathrm{J}$, $\eta = \dfrac{600\,\mathrm{J}}{2000\,\mathrm{J}} = 0.30$.

? We compress the air in a pump very quickly, so that the heat has no time to escape. What happens to the temperature of the air?
- It stays the same, because the air has not received any heat.
~ Internal energy is also changed by work. $Q = 0$ does not mean $\Delta W_n = 0$.
+ It rises, because the work we do on the air increases its internal energy.
- It falls, because the volume has decreased.
~ A smaller volume does not mean a lower temperature. In compression $A > 0$, so $\Delta W_n = A > 0$.
> With $Q = 0$ we have $\Delta W_n = A$. In compression the air receives work, $A$ is positive, so the internal energy and the temperature increase.

? Jure is calculating the maximum efficiency of an engine between $227\,^\circ\mathrm{C}$ and $27\,^\circ\mathrm{C}$. Step 1: $\eta_{\max} = 1 - \dfrac{T_2}{T_1}$. Step 2: $\eta_{\max} = 1 - \dfrac{27}{227} \approx 0.88$. Step 3: this is $88\,\%$. Which step is wrong?
- Step 1
~ The formula is Carnot's and is correct.
+ Step 2
- Step 3
~ The conversion to a percentage is correct; the mistake is made earlier.
- None, the result is correct.
~ $88\,\%$ is far too high for such an engine; the temperature must be in kelvins.
> The temperatures must be in kelvins: $\eta_{\max} = 1 - \dfrac{300}{500} = 0.40$, i.e. $40\,\%$.

? You pay $50$ € for petrol for a month of driving, and the engine has an efficiency of $25\,\%$. How many euros' worth of petrol are turned into the work of the engine?
- $37.50$ €
~ This is the part that leaves as heat: $0.75 \cdot 50$ €.
- $50$ €
~ This would mean an efficiency of $100\,\%$, which is not possible.
+ $12.50$ €
- $25$ €
~ $25\,\%$ is not $25$ €; the efficiency is a fraction of the price.
> The part that goes into work is $\eta \cdot 50$ € $= 0.25 \cdot 50$ € $= 12.50$ €; the rest leaves as heat.

? A gas in a cylinder expands from $2.0\,\mathrm{L}$ to $5.0\,\mathrm{L}$ at a constant pressure of $1.0 \cdot 10^5\,\mathrm{Pa}$ and receives $800\,\mathrm{J}$ of heat in the process. What is the change of its internal energy?
= 500 J | 1
~ 1100 | The work has the wrong sign. The gas expands, so $A = -p\,\Delta V < 0$.
~ 300 | This is the size of the work $p\,\Delta V$, not the change of internal energy.
~ -300 | This is the work $A$ that the gas receives, not the change of internal energy.
> $A = -p\,\Delta V = -1.0 \cdot 10^5\,\mathrm{Pa} \cdot 3.0 \cdot 10^{-3}\,\mathrm{m^3} = -300\,\mathrm{J}$, $\Delta W_n = A + Q = -300\,\mathrm{J} + 800\,\mathrm{J} = 500\,\mathrm{J}$.

? A gas in a cylinder expands and gives out $200\,\mathrm{J}$ of work to the piston. What is the work $A$ in the form used on the formula sheet, $A + Q = \Delta W$?
= -200 J | 1
~ 200 | This is the work that the gas does. On the formula sheet $A$ is the work that the gas receives, so in expansion it is negative.
> The gas gives out work, so the work it receives is $A = -200\,\mathrm{J}$.

? A steam turbine works between the temperatures $527\,^\circ\mathrm{C}$ and $27\,^\circ\mathrm{C}$. What is its greatest possible efficiency as a percentage?
= 62.5 % | 0.2
~ 94.9 | The temperatures must be in kelvins: $T_1 = 800\,\mathrm{K}$, $T_2 = 300\,\mathrm{K}$.
~ 37.5 | This is $\dfrac{T_2}{T_1}$, the fraction of the heat that goes to the colder body. The efficiency is $1 - \dfrac{T_2}{T_1}$.
> $\eta_{\max} = 1 - \dfrac{T_2}{T_1} = 1 - \dfrac{300\,\mathrm{K}}{800\,\mathrm{K}} = 0.625 = 62.5\,\%$. A real turbine achieves less.

:::simboli
\Delta W_n | change of internal energy | \Delta W_n = A + Q | J | on the formula sheet $\Delta W$; positive when the temperature rises
W_n | internal energy | | J
Q | heat that the gas receives | | J | negative when given off
A | work that the gas receives from the surroundings | A = -p\,\Delta V | J | negative in expansion; for an engine, the size of the work given out
p | pressure | | Pa
\Delta V | change of volume | \Delta V = V_2 - V_1 | m^3
V | volume | | m^3
V_1 | initial volume | | m^3
V_2 | final volume | | m^3
Q_1 | heat that the engine receives from the hotter body | Q_1 = A + Q_2 | J
Q_2 | heat that the engine gives off to the colder body | Q_2 = Q_1 - A | J
\eta | efficiency | \eta = \dfrac{A}{Q_1} | – | often as a percentage
\eta_{\max} | maximum (Carnot) efficiency | \eta_{\max} = 1 - \dfrac{T_2}{T_1} | –
T_1 | temperature of the hotter body | T_1 = t_1 + 273\,\mathrm{K} | K
T_2 | temperature of the colder body | T_2 = t_2 + 273\,\mathrm{K} | K
t_1, t_2 | temperatures in degrees Celsius | | ^\circ C
P_1 | rate of heat flow received by the engine | | W
P | power (work per second) | P = \eta P_1 | W
P_{\max} | greatest possible power | P_{\max} = \eta_{\max} P_1 | W
:::
