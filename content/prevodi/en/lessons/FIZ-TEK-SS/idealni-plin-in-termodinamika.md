---
izvirnik: caf527f9afe5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nika is the captain of a youth football team. On the evening before a winter match she pumps up the ball in a heated garage at $20\,°\mathrm{C}$, and the pressure gauge shows $0.90\,\mathrm{bar}$. The match will be in the morning at $-5\,°\mathrm{C}$, and the referee will reject any ball with less than $0.60\,\mathrm{bar}$. Will the ball hold up?

Nika's brother has an answer straight away: “Pressure is proportional to temperature. The temperature goes from $20$ to $-5$, so the new pressure is $0.90 \cdot \frac{-5}{20}$ bar.” He gets a negative pressure, which is nonsense: the ball would have to collapse into something less than nothing.

The idea that “pressure is proportional to temperature” is not wrong; what is wrong are the two numbers he put in. This lesson starts with temptations like this and corrects them. At the end you will be able to calculate the state of a gas, the work done by a gas, and where the heat taken in by a gas goes. This is the core of all competition problems with gases, from balls and gas cylinders to heat engines.

## Razlaga

**1. The first temptation: degrees Celsius.** Degrees Celsius have their zero at the freezing point of water, which for a gas is an arbitrary point. A gas “feels” the **absolute temperature** $T$, which is measured from absolute zero upwards, in kelvins:

$$T = t + 273\,\mathrm{K}$$

Here $t$ is the temperature in degrees Celsius. At $20\,°\mathrm{C}$, $T = 293\,\mathrm{K}$; at $-5\,°\mathrm{C}$, $T = 268\,\mathrm{K}$. The ratio $\frac{268}{293}$ is slightly below $1$, not negative.

**2. The second temptation: what the pressure gauge shows.** A pressure gauge for balls and tyres shows the **gauge pressure** $p_\mathrm{gauge}$: how much greater the pressure in the ball is than the pressure outside. The gas, however, pushes with the **absolute pressure**

$$p = p_\mathrm{gauge} + p_0$$

where $p_0 \approx 1.0\,\mathrm{bar}$ is the air pressure. A flat ball has a gauge pressure of $0$, but there is still air in it at a pressure of $1\,\mathrm{bar}$. Always put the absolute pressure into the gas laws.

:::premisli
You warm a ball from $10\,°\mathrm{C}$ to $20\,°\mathrm{C}$ and its volume stays the same. Does the absolute pressure in it double? Make a prediction, then calculate.
---
No. The absolute temperature rises from $283\,\mathrm{K}$ to $293\,\mathrm{K}$, which is only $3.5\,\%$. The absolute pressure rises by the same amount.
:::

**3. The gas equation.** An ideal gas is a gas in which the molecules are small and do not attract one another; air under ordinary conditions behaves like this very well. It obeys the **ideal gas equation**

$$pV = nRT$$

$V$ is the volume, $n$ is the **amount of substance** in moles, and $R = 8.314\,\mathrm{J/(mol\,K)}$ is the molar gas constant. For the same quantity of enclosed gas, $nR$ is constant, so

$$\frac{p_1 V_1}{T_1} = \frac{p_2 V_2}{T_2}$$

When one of the three quantities does not change, you get special cases:

| process | constant | relation |
|---|---|---|
| isothermal | $T$ | $pV$ constant |
| isobaric | $p$ | $V/T$ constant |
| isochoric | $V$ | $p/T$ constant |

**4. The third temptation: “the work done by a gas is $pV$”.** The gas in a cylinder pushes a piston of area $S$ with a force $F = pS$. If the piston moves by $\Delta s$ at constant pressure, the gas does work $F\,\Delta s = pS\,\Delta s$. Because $S\,\Delta s = \Delta V$, the **work done by the gas** at constant pressure is

$$A_\mathrm{gas} = p\,\Delta V$$

What matters is the *change* in volume, not the volume itself. A gas that does not expand does no work, no matter how high its pressure is. When the pressure changes, the work done by the gas is equal to the **area under the curve in the $p$–$V$ diagram**.

:::risba graf
opis: A p–V diagram. The horizontal axis is the volume from 0 to 4 litres, the vertical axis is the pressure from 0 to 300 kilopascals. The blue horizontal line at 100 kPa from 1 to 3 L is an isobaric process; the area under it is a rectangle of 100 kPa times 2 L, that is, 200 J. The orange dashed curve from 1 L and 100 kPa to 3 L and 33 kPa is an isotherm; there is less area under it.
x: 0 .. 4 | 1 | V [L]
y: 0 .. 300 | 100 | p [kPa]
pravokotnik: 1; 0 .. 3; 100 | modra ozadje
črta: 1; 100 -> 3; 100 | modra debelo
f: 100/x | oranžna črtkano | 1 .. 3
točka: 1; 100 | 1 | levo
točka: 3; 100 | 2 | nad
napis: 2; 50 | work done by the gas 200 J | sredina
podnapis: The work done by the gas is the area under the curve: the isobar (solid) gives more work than the isotherm (dashed)
:::

In an isothermal process the work is $A_\mathrm{gas} = nRT\ln\frac{V_2}{V_1}$, in an isochoric one it is zero. When we compress a gas, $\Delta V < 0$ and the work done by the gas is negative: then the surroundings do work on the gas.

In the simulation below, “Processes in the p–V diagram”, choose an isobaric process and move the progress to $100\,\%$, then do the same with an isothermal one. Observe the shaded area: the gas reaches the same final volume, but in the isobaric process it does approximately $200\,\mathrm{J}$ of work, in the isothermal one only about $110\,\mathrm{J}$. The readout in the simulation uses the form from the formula sheet, $A + Q = \Delta W_n$, where $A = -A_\mathrm{gas}$ is the work done on the gas, so there you see $A \approx -200\,\mathrm{J}$.

**5. The fourth temptation: “heat warms the gas, and that is that”.** The molecules of a gas move. The sum of their kinetic energies is the **internal energy** $W_n$. For an ideal gas it depends only on the temperature; for a **monatomic** gas (helium, argon),

$$W_n = \frac{3}{2}nRT$$

while for a diatomic gas (air) the factor is $\frac{5}{2}$ instead of $\frac{3}{2}$.

The heat $Q$ taken in by a gas does not necessarily all go into warming. Part of it can go into work when the gas pushes a piston. This is stated by the **first law of thermodynamics**, which is the law of conservation of energy:

$$Q = \Delta W_n + A_\mathrm{gas}$$

Some textbooks write $\Delta W_n = Q + A$, where $A = -A_\mathrm{gas}$ is the work done on the gas by the surroundings. The content is the same, just mind the sign.

:::premisli
A gas expands isothermally. Its temperature does not change. Does the gas take in any heat in the process?
---
Yes. Because $T$ is constant, $\Delta W_n = 0$, so $Q = A_\mathrm{gas} > 0$. All the heat taken in goes into work; “the temperature does not change” does not mean “there is no heat”.
:::

One more special case: in rapid compression the heat has no time to escape, $Q = 0$. Then $\Delta W_n = -A_\mathrm{gas}$. In compression $A_\mathrm{gas} < 0$, so $\Delta W_n > 0$ and the gas warms up. That is why a bicycle pump gets warm when you pump.

## Rešeni primeri

### Example 1 (easier): Nika's ball

At $20\,°\mathrm{C}$ the ball has a gauge pressure of $0.90\,\mathrm{bar}$. What gauge pressure does it have at $-5\,°\mathrm{C}$? The volume of the ball does not change, and the air pressure is $1.00\,\mathrm{bar}$. The referee requires a gauge pressure of at least $0.60\,\mathrm{bar}$.

**Podatki:** $p_\mathrm{gauge,1} = 0.90\,\mathrm{bar}$, $t_1 = 20\,°\mathrm{C}$, $t_2 = -5\,°\mathrm{C}$, $p_0 = 1.00\,\mathrm{bar}$, $V$ constant, lowest permitted gauge pressure $0.60\,\mathrm{bar}$
**Iščemo:** the gauge pressure $p_\mathrm{gauge,2}$

:::formula
$\dfrac{p_1}{T_1} = \dfrac{p_2}{T_2}$ (isochoric process), $p = p_\mathrm{gauge} + p_0$
:::

**Rešitev:**

1. Absolute pressure: $p_1 = 0.90\,\mathrm{bar} + 1.00\,\mathrm{bar} = 1.90\,\mathrm{bar}$.
2. Absolute temperatures: $T_1 = 293\,\mathrm{K}$, $T_2 = 268\,\mathrm{K}$.
3. $p_2 = p_1 \dfrac{T_2}{T_1} = 1.90 \cdot \dfrac{268}{293}\,\mathrm{bar} \approx 1.74\,\mathrm{bar}$.
4. Back to gauge pressure: $p_\mathrm{gauge,2} = 1.74\,\mathrm{bar} - 1.00\,\mathrm{bar} = 0.74\,\mathrm{bar}$.
5. Answer: at $-5\,°\mathrm{C}$ the ball has a gauge pressure of $0.74\,\mathrm{bar}$, which is more than $0.60\,\mathrm{bar}$. The referee will accept it.

### Example 2: where the heat goes

A cylinder with a light movable piston contains $0.10\,\mathrm{mol}$ of helium at a pressure of $100\,\mathrm{kPa}$. We heat the helium from $300\,\mathrm{K}$ to $400\,\mathrm{K}$ while the pressure stays constant. How much work does the gas do, by how much does its internal energy increase, and how much heat does it take in?

**Podatki:** $n = 0.10\,\mathrm{mol}$, $p = 100\,\mathrm{kPa}$, $T_1 = 300\,\mathrm{K}$, $T_2 = 400\,\mathrm{K}$, helium is monatomic, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** $A_\mathrm{gas}$, $\Delta W_n$, $Q$

:::formula
$A_\mathrm{gas} = p\,\Delta V = nR\,\Delta T$ (isobaric), $\Delta W_n = \dfrac{3}{2}nR\,\Delta T$, $Q = \Delta W_n + A_\mathrm{gas}$
:::

**Rešitev:**

1. From the gas equation at constant pressure, $p\,\Delta V = nR\,\Delta T$, so we do not need the volume at all: $A_\mathrm{gas} = 0.10 \cdot 8.314 \cdot 100\,\mathrm{J} = 83.14\,\mathrm{J}$.
2. To get a feeling for it: $\Delta V = \dfrac{83.1\,\mathrm{J}}{100\,000\,\mathrm{Pa}} \approx 8.3 \cdot 10^{-4}\,\mathrm{m^3}$, that is, $0.83\,\mathrm{L}$.
3. Internal energy of a monatomic gas: $\Delta W_n = \dfrac{3}{2}nR\,\Delta T = \dfrac{3}{2} \cdot 83.14\,\mathrm{J} \approx 124.7\,\mathrm{J}$.
4. First law: $Q = 124.7\,\mathrm{J} + 83.1\,\mathrm{J} = 207.8\,\mathrm{J}$.
5. Answer: the gas does $83\,\mathrm{J}$ of work, its internal energy increases by $125\,\mathrm{J}$, and it must take in $208\,\mathrm{J}$ of heat. Only $60\,\%$ of the heat goes into warming.

### Example 3 (harder): how long under water

A diver's cylinder has a volume of $12\,\mathrm{L}$ and is filled to $200\,\mathrm{bar}$. At a depth of $20\,\mathrm{m}$ the pressure of the surroundings is $3.0\,\mathrm{bar}$; the regulator gives the diver air at this pressure. Every minute the diver breathes in $25\,\mathrm{L}$ of air (at the pressure of the surroundings). How many minutes can the diver stay at this depth if $50\,\mathrm{bar}$ must be left in the cylinder as a reserve? The temperature is constant.

**Podatki:** $V_\mathrm{j} = 12\,\mathrm{L}$, $p_\mathrm{z} = 200\,\mathrm{bar}$, $p_\mathrm{r} = 50\,\mathrm{bar}$, $p_\mathrm{g} = 3.0\,\mathrm{bar}$, consumption $25\,\mathrm{L}$ per minute, $T$ constant
**Iščemo:** the dive time $t_\mathrm{p}$

:::formula
isothermal: $p_1 V_1 = p_2 V_2$
:::

**Rešitev:**

1. At constant temperature the quantity of air is proportional to the product $pV$. At the start the cylinder contains $200 \cdot 12 = 2400\,\mathrm{bar\,L}$, at the reserve $50 \cdot 12 = 600\,\mathrm{bar\,L}$. The difference may be used, $2400 - 600 = 1800\,\mathrm{bar\,L}$.
2. At the pressure at that depth, this air has a volume of $V = \dfrac{1800\,\mathrm{bar\,L}}{3.0\,\mathrm{bar}} = 600\,\mathrm{L}$.
3. Time: $t_\mathrm{p} = \dfrac{600}{25}\,\mathrm{min} = 24\,\mathrm{min}$.
4. Answer: the diver can stay at $20\,\mathrm{m}$ for $24$ minutes. At the surface (at $1\,\mathrm{bar}$) the same air would last three times as long.

Strategy: in isothermal problems, calculate directly with $pV$ in $\mathrm{bar\,L}$. There is no need to convert to pascals and cubic metres, because the units cancel.

### Example 4: now you – one cycle of a heat engine

The gas in an engine goes through a cyclic process that is a rectangle in the $p$–$V$ diagram: it expands isobarically from $1.0\,\mathrm{L}$ to $3.0\,\mathrm{L}$ at $300\,\mathrm{kPa}$, cools isochorically to $100\,\mathrm{kPa}$, is compressed isobarically back to $1.0\,\mathrm{L}$ and is heated isochorically to the initial state. How much work does the gas do in one cycle, and how much heat does it take in net?

:::risba graf
opis: A cyclic process in the p–V diagram in the shape of a rectangle with vertices at 1 L and 300 kPa, 3 L and 300 kPa, 3 L and 100 kPa, and 1 L and 100 kPa. The arrows show the direction: right along the top, down on the right, left along the bottom, up on the left.
x: 0 .. 4 | 1 | V [L]
y: 0 .. 400 | 100 | p [kPa]
pravokotnik: 1; 100 .. 3; 300 | modra ozadje
puščica: 1; 300 -> 3; 300 | | | modra
puščica: 3; 300 -> 3; 100 | | | modra
puščica: 3; 100 -> 1; 100 | | | modra
puščica: 1; 100 -> 1; 300 | | | modra
:::

**Podatki:** $p_\mathrm{up} = 300\,\mathrm{kPa}$, $p_\mathrm{low} = 100\,\mathrm{kPa}$, $V_1 = 1.0\,\mathrm{L}$, $V_2 = 3.0\,\mathrm{L}$
**Iščemo:** the work done by the gas in one cycle $A_\mathrm{gas}$ and the heat $Q$

:::formula
$A_\mathrm{gas} = p\,\Delta V$ for each isobar; over the whole cycle $\Delta W_n = 0$, so $Q = A_\mathrm{gas}$
:::

**Rešitev:**

1. Upper isobar: $A_1 = 300\,\mathrm{kPa} \cdot 2.0\,\mathrm{L} = 600\,\mathrm{J}$ (kPa times L is exactly J).
2. The isochores: $\Delta V = 0$, the work is $0$.
3. Lower isobar: $A_3 = 100\,\mathrm{kPa} \cdot (-2.0\,\mathrm{L}) = -200\,\mathrm{J}$, because the gas is being compressed.
4. Calculate it yourself, then check:

:::premisli
What is the work over the whole cycle, and how much heat does the gas take in net?
---
$A_\mathrm{gas} = 600\,\mathrm{J} + 0 - 200\,\mathrm{J} = 400\,\mathrm{J}$, which is the area of the rectangle $200\,\mathrm{kPa} \cdot 2.0\,\mathrm{L}$. The gas returns to its initial state, so $\Delta W_n = 0$ and $Q = 400\,\mathrm{J}$.
:::

## Pogoste napake

- **Degrees Celsius in the gas equation.** If you divide $\frac{-5}{20}$ or $\frac{5}{25}$, you get nonsensical pressures. First convert every temperature to kelvins.
- **Gauge pressure instead of absolute pressure.** The pressure gauge shows how much greater the pressure is than the outside pressure. Add $p_0$, calculate, and at the end subtract it again if necessary.
- **“In an isothermal process the gas takes in no heat.”** Heat and temperature are not the same thing. At constant $T$, $\Delta W_n = 0$, but the heat is equal to the work done by the gas.
- **“The work done by a gas is $pV$” or “in an isochoric process the gas does work because the pressure rises”.** Work is linked to the *change* in volume: the area under the curve. Without $\Delta V$ there is no work.
- **The sign of the work.** In compression the work done by the gas is negative. If you count it as positive, in a cyclic process you add the areas instead of subtracting them.

## Povzetek

- Always the absolute temperature $T = t + 273\,\mathrm{K}$ and the absolute pressure $p = p_\mathrm{gauge} + p_0$.
- The gas equation $pV = nRT$, $R = 8.314\,\mathrm{J/(mol\,K)}$; for an enclosed gas $\frac{p_1V_1}{T_1} = \frac{p_2V_2}{T_2}$.
- The work done by a gas is the area under the curve in the $p$–$V$ diagram; isobaric $A_\mathrm{gas} = p\,\Delta V = nR\,\Delta T$, isochoric $0$, isothermal $nRT\ln\frac{V_2}{V_1}$.
- The internal energy of an ideal gas depends only on $T$: monatomic $\frac{3}{2}nRT$, diatomic $\frac{5}{2}nRT$.
- First law: $Q = \Delta W_n + A_\mathrm{gas}$. Isothermal $Q = A_\mathrm{gas}$; isochoric $Q = \Delta W_n$; without exchange of heat $\Delta W_n = -A_\mathrm{gas}$.
- In a cyclic process $\Delta W_n = 0$, and the work is the area enclosed by the curve.

## Drugače: Kot zgodba

After the match Nika has one more question: why was the pump she used to inflate the ball the evening before hot at its lower end?

Imagine the air molecules in the pump as tennis balls in a box. With the piston, Nika pushes a wall of the box towards them. When the wall is moving towards a ball, the ball bounces off faster than it arrived, just like a ball you hit with a racket. Faster molecules mean a higher temperature.

Nika pushes quickly, so the heat has no time to escape through the walls: $Q \approx 0$. The work that Nika does on the air stays in the air as internal energy. The air warms up, and the pump with it.

In the cold morning the story is reversed. The molecules in the ball slow down because the ball gives out heat to the cold air. The impacts on the wall are weaker, so the pressure falls, but only by as much as the absolute temperature falls: from $293\,\mathrm{K}$ to $268\,\mathrm{K}$, about $9\,\%$.

## Drugače: Korak za korakom s številkami

The procedure for every problem with the first law, shown on an example: we heat $2.0\,\mathrm{mol}$ of air (a diatomic gas) isobarically by $10\,\mathrm{K}$.

1. **Which process?** Isobaric: $p$ constant, the gas expands.
2. **Work done by the gas:** $A_\mathrm{gas} = nR\,\Delta T = 2.0 \cdot 8.314 \cdot 10\,\mathrm{J} \approx 166.3\,\mathrm{J}$.
3. **Change in internal energy** (diatomic, factor $\frac{5}{2}$): $\Delta W_n = \frac{5}{2} \cdot 166.28\,\mathrm{J} = 415.7\,\mathrm{J}$.
4. **Heat:** $Q = 415.7\,\mathrm{J} + 166.3\,\mathrm{J} = 582.0\,\mathrm{J}$.
5. **Check that it makes sense:** $Q$ is greater than $\Delta W_n$, because the gas expands and gives out part of the energy as work. For isochoric heating by the same $10\,\mathrm{K}$, $415.7\,\mathrm{J}$ would be enough.

| quantity | value |
|---|---|
| $A_\mathrm{gas}$ | $166.3\,\mathrm{J}$ |
| $\Delta W_n$ | $415.7\,\mathrm{J}$ |
| $Q$ | $582.0\,\mathrm{J}$ |

## Preveri se

? Three of these units are units of work or energy. Which is the odd one out?
- $\mathrm{Pa \cdot m^3}$
~ $\mathrm{Pa \cdot m^3} = \frac{\mathrm{N}}{\mathrm{m^2}} \cdot \mathrm{m^3} = \mathrm{N\,m} = \mathrm{J}$. This is a unit of work, because work is $p\,\Delta V$.
- $\mathrm{kPa \cdot L}$
~ $1\,\mathrm{kPa} \cdot 1\,\mathrm{L} = 10^3\,\mathrm{Pa} \cdot 10^{-3}\,\mathrm{m^3} = 1\,\mathrm{J}$. This is exactly why calculating with kPa and L is so convenient.
+ $\mathrm{N/m^2}$
- $\mathrm{J}$
~ The joule is the SI unit of work and energy.
> $\mathrm{N/m^2}$ is the pascal, a unit of pressure. You get work only when you multiply the pressure by the change in volume.

? You quickly compress a bicycle pump with its outlet closed, so that the heat has no time to escape. What happens to the temperature of the air in it, and why?
- It stays the same, because the air takes in no heat.
~ Heat and temperature are not the same thing. The air takes in no heat, but work is done on it.
+ It rises, because the work you do on the air increases its internal energy.
- It falls, because the volume decreases.
~ A smaller volume by itself does not mean a lower temperature. In compression the gas receives energy.
> $Q = 0$, so $\Delta W_n = -A_\mathrm{gas}$. In compression $A_\mathrm{gas} < 0$, so $\Delta W_n > 0$ and the temperature rises.

? At $25\,°\mathrm{C}$ a tennis ball has an absolute pressure of $1.8\,\mathrm{bar}$. Jure calculates the pressure at $5\,°\mathrm{C}$:
(1) The volume is constant, so $p/T$ is constant.
(2) $p_2 = p_1 \cdot T_2 / T_1$.
(3) $p_2 = 1.8\,\mathrm{bar} \cdot 5/25 = 0.36\,\mathrm{bar}$.
(4) At $5\,°\mathrm{C}$ the ball is almost empty.
In which step is the mistake?
- in step (1)
~ Step (1) is correct: at constant volume the pressure is proportional to the absolute temperature.
- in step (2)
~ The formula in step (2) is correct; the problem is what you put into it.
+ in step (3)
- in step (4)
~ Conclusion (4) is only a consequence of the wrong calculation before it. By itself it follows logically from the number $0.36$.
> The temperatures must be in kelvins: $p_2 = 1.8 \cdot \frac{278}{298}\,\mathrm{bar} \approx 1.68\,\mathrm{bar}$. The ball loses only about $7\,\%$ of its pressure.

? A monatomic gas expands along the isobar in the drawing. Read off the pressure and the volumes from the drawing and calculate how much heat the gas must take in (in joules).
:::risba graf
opis: A p–V diagram. The horizontal axis is the volume from 0 to 6 litres, the vertical axis is the pressure from 0 to 200 kilopascals. A horizontal arrow at 150 kPa runs from 2 L to 5 L. The area under it is shaded.
x: 0 .. 6 | 1 | V [L]
y: 0 .. 200 | 50 | p [kPa]
pravokotnik: 2; 0 .. 5; 150 | modra ozadje
puščica: 2; 150 -> 5; 150 | | | modra debelo
točka: 2; 150 | 1 | nad
točka: 5; 150 | 2 | nad
:::
= 1125 J | 10
~ 450 | This is only the work done by the gas. The gas also warms up, so it needs $\Delta W_n$ as well.
~ 675 | This is only the change in internal energy. You forgot the work the gas does when it pushes the piston.
~ 750 | This is $p V_2$. Work is linked to the change in volume, $p\,\Delta V$.
> $A_\mathrm{gas} = 150\,\mathrm{kPa} \cdot 3.0\,\mathrm{L} = 450\,\mathrm{J}$, $\Delta W_n = \frac{3}{2} p\,\Delta V = 675\,\mathrm{J}$, $Q = 675\,\mathrm{J} + 450\,\mathrm{J} = 1125\,\mathrm{J}$.

? Put in order the steps for solving the problem about a ball that cools down (we are looking for the gauge pressure).
1. Write down the data for the initial and final state.
2. Convert the temperatures to kelvins and the gauge pressure to absolute pressure.
3. With the converted quantities write $\frac{p_1}{T_1} = \frac{p_2}{T_2}$ and express $p_2$.
4. Put in the numbers and calculate the absolute pressure $p_2$.
5. Subtract the air pressure from $p_2$ to get the gauge pressure.
> First the data, then the conversions to absolute quantities, and only then the equation and the calculation. You get the gauge pressure at the end, when you subtract $p_0$.

<<RACUN
vrednost: 0.90*(-5)/20 | -0.225
vrednost: 293/283 | 1.035
vrednost: 0.90+1.00 | 1.90
vrednost: 1.90*268/293 | 1.74
vrednost: 1.74-1.00 | 0.74
vrednost: 0.10*8.314*100 | 83.14
vrednost: 83.1/100000 | 8.3*10^-4
vrednost: 1.5*83.14 | 124.7
vrednost: 124.7+83.1 | 207.8
vrednost: 200*12-50*12 | 1800
vrednost: 1800/3.0 | 600
vrednost: 600/25 | 24
vrednost: 300*2.0-100*2.0 | 400
vrednost: 2.0*8.314*10 | 166.3
vrednost: 2.5*166.28 | 415.7
vrednost: 415.7+166.3 | 582.0
vrednost: 150*3.0*2.5 | 1125
vrednost: 1.8*278/298 | 1.68
>>

:::simboli
T | absolute temperature | T = t + 273\,\mathrm{K} | K
t | temperature in degrees Celsius | | °C
T_1, T_2 | absolute temperature in the initial and final state | | K
p | absolute pressure of the gas | p = p_\mathrm{gauge} + p_0 | Pa
p_\mathrm{gauge} | gauge pressure (shown by the pressure gauge) | p_\mathrm{gauge} = p - p_0 | Pa
p_0 | outside air pressure | | Pa
p_1, p_2 | absolute pressure in the initial and final state | | Pa
V | volume of the gas | | m^3
V_1, V_2 | volume in the initial and final state | | m^3
\Delta V | change in volume | \Delta V = V_2 - V_1 | m^3
n | amount of substance | | mol
R | molar gas constant | | J/(mol\,K) | $8.314\,\mathrm{J/(mol\,K)}$
A_\mathrm{gas} | work done by the gas | A_\mathrm{gas} = p\,\Delta V | J | at constant pressure
A | work done on the gas by the surroundings | A = -A_\mathrm{gas} | J
F | force of the gas on the piston | F = pS | N
S | area of the piston | | m^2
\Delta s | displacement of the piston | | m
W_n | internal energy | W_n = \frac{3}{2}nRT | J | monatomic gas
\Delta W_n | change in internal energy | \Delta W_n = Q - A_\mathrm{gas} | J
Q | heat taken in | Q = \Delta W_n + A_\mathrm{gas} | J
\Delta T | change in temperature | \Delta T = T_2 - T_1 | K
:::
