---
izvirnik: 53303dba3f49
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You pump up a football in a warm changing room and it is hard. Half an hour later, on the pitch at $2\,^\circ\mathrm{C}$, it is noticeably softer, although not a bit of air has escaped from it.

After the match you leave a fan's balloon in the car in the sun. When you come back, it is stretched to bursting point, although nobody has blown into it.

These look like two different phenomena: the ball “goes down”, the balloon “blows up”. In fact the same idea is behind both. A gas in a container has no fixed volume or pressure of its own. They depend on **how many particles** there are in it and **how fast they are moving**, that is, on the temperature. Once you can write this as a single equation, you can calculate how much air there is in a ball, how much gas forms in a reaction or how long a diving cylinder lasts.

## Razlaga

**Let us first solve one example.** In a laboratory at $0\,^\circ\mathrm{C}$ and a pressure of $101.3\,\mathrm{kPa}$ we fill four identical balloons. We put one mole of a different gas into each and measure the volume:

| gas | mass of 1 mol | $V$ [L] |
|---|---|---|
| $\mathrm{H_2}$ | $2.0\,\mathrm{g}$ | $22.4$ |
| $\mathrm{He}$ | $4.0\,\mathrm{g}$ | $22.4$ |
| $\mathrm{O_2}$ | $32.0\,\mathrm{g}$ | $22.4$ |
| $\mathrm{CO_2}$ | $44.0\,\mathrm{g}$ | $22.4$ |

The masses are very different: a mole of carbon dioxide is $22$ times as heavy as a mole of hydrogen. But the volume is the same for all of them. So for a gas it does not matter **which** substance it is, but **how many** particles there are.

:::premisli
A $\mathrm{CO_2}$ molecule is considerably larger than an $\mathrm{H_2}$ molecule. Then why does one mole of each take up the same volume?
---
In a gas the particles are very far apart, and the intermolecular forces are negligible. Almost all of the volume is empty space between the particles; their own size hardly counts.
:::

**What the particle picture tells us about gases.** The particles of a gas are far apart, move quickly and randomly all the time and collide with one another and with the walls of the container. Three characteristic properties of gases follow from this:

- **A gas fills all the space.** Nothing holds the particles together, so they fly apart throughout the container. A gas has no shape or volume of its own: it takes the shape and volume of the container.
- **A gas is compressible.** Between the particles there is mostly empty space. When you push the plunger of a syringe, the particles only move closer together; their number and size stay the same. You can hardly compress a liquid or a solid, because the particles are already touching.
- **Gases diffuse.** Because of their random motion, the particles of one gas mix with the particles of another by themselves, until the mixture is the same everywhere. That is why you soon notice the smell of perfume at the other end of a room. At the same temperature lighter particles move faster, so a lighter gas diffuses faster.

**First step towards a general rule: molar volume.** The volume of one mole of a gas is called the **molar volume** $V_m$. We get it by dividing the volume of the gas by its amount:

$$V_m = \frac{V}{n}$$

The unit is $\mathrm{L/mol}$ (a litre is the same as a $\mathrm{dm^3}$). At **normal conditions**, that is at $0\,^\circ\mathrm{C}$ and $101.3\,\mathrm{kPa}$, every gas has $V_m = 22.4\,\mathrm{L/mol}$. It follows that two moles take up $44.8\,\mathrm{L}$ and half a mole $11.2\,\mathrm{L}$.

**Second step: conditions are not always normal.** In a sports hall it is about $25\,^\circ\mathrm{C}$. There one mole of a gas takes up more, about $24.5\,\mathrm{L}$. The molar volume is the same for all gases, but only at the **same** conditions. When the temperature or pressure changes, $V_m$ changes too. This is exactly what happened to the ball and the balloon.

**Third step: one equation for all conditions.** The pressure $p$, volume $V$, amount $n$ and temperature $T$ of a gas are linked by the **ideal gas equation**:

$$pV = nRT$$

Here $R$ is the **molar gas constant**. If you write the pressure in $\mathrm{kPa}$ and the volume in $\mathrm{L}$, then

$$R = 8.314\,\mathrm{\frac{kPa \cdot L}{mol \cdot K}}$$

The temperature must be in **kelvins**. You get it from degrees Celsius $t$ by adding $273$:

$$T = t + 273$$

So at $0\,^\circ\mathrm{C}$ we have $T = 273\,\mathrm{K}$, and at $25\,^\circ\mathrm{C}$ we have $T = 298\,\mathrm{K}$.

Check that the equation really gives the molar volume. For $n = 1\,\mathrm{mol}$, $T = 273\,\mathrm{K}$ and $p = 101.3\,\mathrm{kPa}$ you get $V = \frac{8.314 \cdot 273}{101.3}\,\mathrm{L} \approx 22.4\,\mathrm{L}$.

The equation also contains both phenomena from the introduction. If $T$ falls and $V$ stays the same (the ball), the pressure falls. If $T$ rises and the pressure stays almost the same (a stretchy balloon), the volume increases.

In the simulation below, “Gas in a container: pressure, volume, temperature”, leave the amount alone and double the temperature, for example from $300\,\mathrm{K}$ to $600\,\mathrm{K}$. Watch how the pressure changes and how fast the particles move.

:::premisli
You pump up a ball to a pressure of $180\,\mathrm{kPa}$ at $22\,^\circ\mathrm{C}$ and take it to a pitch at $2\,^\circ\mathrm{C}$. Does the pressure drop to about a tenth ($2$ instead of $22$)? Predict and give your reasons.
---
No. You have to calculate in kelvins: $T$ drops from $295\,\mathrm{K}$ to $275\,\mathrm{K}$, that is to about $93\,\%$. The pressure drops only to about $168\,\mathrm{kPa}$. The ball is softer but far from empty.
:::

## Rešeni primeri

### Example 1: a fan's balloon

Fans fill a balloon with helium. At normal conditions the balloon has a volume of $11.2\,\mathrm{L}$. How much helium does it contain (amount and mass)?

**Podatki:** $V = 11.2\,\mathrm{L}$, normal conditions: $V_m = 22.4\,\mathrm{L/mol}$, $M(\mathrm{He}) = 4.0\,\mathrm{g/mol}$
**Iščemo:** amount $n$ and mass $m$ of helium

:::formula
$n = \dfrac{V}{V_m}$, then $m = n \cdot M$
:::

**Rešitev:**

1. The conditions are normal, so we may use $22.4\,\mathrm{L/mol}$: $n = \dfrac{11.2\,\mathrm{L}}{22.4\,\mathrm{L/mol}} = 0.5\,\mathrm{mol}$.
2. We get the mass from the molar mass: $m = 0.5\,\mathrm{mol} \cdot 4.0\,\mathrm{g/mol} = 2.0\,\mathrm{g}$.
3. Answer: the balloon contains $0.5\,\mathrm{mol}$ of helium, which is only $2\,\mathrm{g}$.

### Example 2: air in a football

A football has a volume of $5.5\,\mathrm{L}$. The air pressure in it is $180\,\mathrm{kPa}$, the temperature $20\,^\circ\mathrm{C}$. How many moles of air are there in the ball and what is the mass of this air? The average molar mass of air is $29\,\mathrm{g/mol}$.

**Podatki:** $V = 5.5\,\mathrm{L}$, $p = 180\,\mathrm{kPa}$, $t = 20\,^\circ\mathrm{C}$, $M = 29\,\mathrm{g/mol}$, $R = 8.314\,\mathrm{kPa \cdot L/(mol \cdot K)}$
**Iščemo:** amount $n$ and mass $m$ of air

:::formula
$n = \dfrac{pV}{RT}$, then $m = n \cdot M$
:::

**Rešitev:**

1. Temperature in kelvins: $T = 20 + 273 = 293\,\mathrm{K}$.
2. The conditions are not normal, so $22.4\,\mathrm{L/mol}$ does not apply. From $pV = nRT$ we express $n$ and substitute (kPa and L match the unit of $R$):
   $$n = \frac{180 \cdot 5.5}{8.314 \cdot 293} \approx 0.406\,\mathrm{mol}$$
3. Mass: $m = 0.406\,\mathrm{mol} \cdot 29\,\mathrm{g/mol} \approx 11.8\,\mathrm{g}$.
4. Answer: the ball contains about $0.41\,\mathrm{mol}$ of air with a mass of about $12\,\mathrm{g}$. So air is not massless: there are a good ten grams of it in the ball.

### Example 3: a gas stove in the mountains

Mountaineers make tea on a stove that burns butane $\mathrm{C_4H_{10}}$. $58\,\mathrm{g}$ of butane burns:

$$\mathrm{2\,C_4H_{10} + 13\,O_2 \rightarrow 8\,CO_2 + 10\,H_2O}$$

How many litres of carbon dioxide form at $25\,^\circ\mathrm{C}$ and $101.3\,\mathrm{kPa}$?

**Podatki:** $m(\mathrm{C_4H_{10}}) = 58\,\mathrm{g}$, $M(\mathrm{C_4H_{10}}) = 58\,\mathrm{g/mol}$, $t = 25\,^\circ\mathrm{C}$, $p = 101.3\,\mathrm{kPa}$, the balanced equation above
**Iščemo:** volume $V(\mathrm{CO_2})$

:::formula
$n = \dfrac{m}{M}$, ratio of the coefficients $2 : 8$, then $V = \dfrac{nRT}{p}$
:::

**Rešitev:**

1. Amount of butane: $n(\mathrm{C_4H_{10}}) = \dfrac{58\,\mathrm{g}}{58\,\mathrm{g/mol}} = 1\,\mathrm{mol}$.
2. The coefficients $2$ and $8$ tell us that four times as much $\mathrm{CO_2}$ forms as butane burns: $n(\mathrm{CO_2}) = 4 \cdot 1\,\mathrm{mol} = 4\,\mathrm{mol}$.
3. Temperature: $T = 25 + 273 = 298\,\mathrm{K}$.
4. Volume from the gas equation:
   $$V = \frac{4 \cdot 8.314 \cdot 298}{101.3} \approx 97.8\,\mathrm{L}$$
5. Answer: about $98\,\mathrm{L}$ of carbon dioxide forms, which would fill almost ten buckets.

Check: at $25\,^\circ\mathrm{C}$ we have $V_m \approx 24.5\,\mathrm{L/mol}$, and $4 \cdot 24.5 = 98$.

### Example 4: your turn

A diving cylinder has a volume of $12\,\mathrm{L}$. It is filled with air at a pressure of $20\,000\,\mathrm{kPa}$ at $15\,^\circ\mathrm{C}$. How many moles of air does it contain?

**Podatki:** $V = 12\,\mathrm{L}$, $p = 20\,000\,\mathrm{kPa}$, $t = 15\,^\circ\mathrm{C}$, $R = 8.314\,\mathrm{kPa \cdot L/(mol \cdot K)}$
**Iščemo:** amount $n$

:::formula
$n = \dfrac{pV}{RT}$
:::

**Rešitev:**

1. The pressure is in kPa and the volume in L, so no conversion is needed.
2. Convert the temperature to kelvins and substitute in the formula. Calculate it yourself, then check:

:::premisli
What is $n$?
---
$T = 15 + 273 = 288\,\mathrm{K}$, $n = \dfrac{20\,000 \cdot 12}{8.314 \cdot 288} \approx 100\,\mathrm{mol}$. That is as much air as there would be in about $2400\,\mathrm{L}$ at ordinary pressure.
:::

## Pogoste napake

- **Degrees Celsius in the gas equation.** If you substitute $t = 20$ instead of $T = 293\,\mathrm{K}$, you get an amount that is almost $15$ times too large. At $0\,^\circ\mathrm{C}$ you would even be dividing by zero. The equation works only with kelvins, because these are counted from $0\,\mathrm{K}$, where the motion of the particles is at its smallest; $0\,^\circ\mathrm{C}$ is only the melting point of ice. Always do $T = t + 273$ first.
- **$22.4\,\mathrm{L/mol}$ for all conditions.** This value holds only at $0\,^\circ\mathrm{C}$ and $101.3\,\mathrm{kPa}$. In a room $V_m \approx 24.5\,\mathrm{L/mol}$, and in a cylinder under high pressure it is much smaller. If the conditions are not normal, calculate with $pV = nRT$.
- **Molar volume for liquids too.** One mole of water is not $22.4\,\mathrm{L}$ but only about $18\,\mathrm{mL}$. In a liquid and in a solid the particles touch, so the volume depends on the size and type of the particles. $V_m$ is the same for all substances only when they are gases.
- **Heavier gas, larger volume.** A mole of $\mathrm{CO_2}$ is not larger than a mole of $\mathrm{H_2}$. At the same conditions an equal number of particles has an equal volume, whatever the mass.
- **Units that do not match.** If you substitute the pressure in Pa but the volume in L, with $R = 8.314$ you get an amount that is $1000$ times too large. Use pressure in kPa together with volume in L.

## Povzetek

- At the same pressure and temperature one mole of any gas has the same volume, because the particles are far apart.
- A gas fills all the space, is compressible and diffuses, because its particles are far apart and move randomly.
- Molar volume: $V_m = \dfrac{V}{n}$, unit $\mathrm{L/mol}$. At normal conditions ($0\,^\circ\mathrm{C}$; $101.3\,\mathrm{kPa}$) it is $22.4\,\mathrm{L/mol}$, at $25\,^\circ\mathrm{C}$ about $24.5\,\mathrm{L/mol}$.
- Ideal gas equation: $pV = nRT$, $R = 8.314\,\mathrm{kPa \cdot L/(mol \cdot K)}$ (pressure in kPa, volume in L).
- Temperature always in kelvins: $T = t + 273$.
- At constant volume a lower temperature means a lower pressure; at constant pressure a higher temperature means a larger volume.

## Drugače: Z analogijo

Imagine a gym in which children are running in all directions and bumping into the walls.

- **The number of children** is the amount $n$. More children mean more knocks on the walls.
- **The knocks on the walls** are the pressure $p$. The wall feels how often and how hard it is hit.
- **The running speed** is the temperature $T$. Tired children (cold) run more slowly and hit the wall less often.
- **The size of the gym** is the volume $V$. In a larger hall it takes longer to reach a wall, so there are fewer knocks.

Whether the children are big or small hardly matters, because there is a lot of space between them. That is why a mole of helium is just as “roomy” as a mole of carbon dioxide.

On a cold pitch the children (molecules in the ball) slow down and hit the walls less often and less hard, so the ball is softer. In a hot car the ones in the balloon speed up and push harder on the wall, and because the wall is stretchy, the balloon grows.

## Drugače: Bolj natančno

The equation $pV = nRT$ holds for an **ideal gas**: the particles have no volume of their own and there are no attractive forces between them. Real gases come close to this at ordinary conditions. But not at very high pressure (in a cylinder) or just above the boiling point: the particles are close together, and the intermolecular forces and the particles' own volume become noticeable.

The exact relation is $T = t + 273.15$. For school calculations $273$ is enough.

In SI base units $R = 8.314\,\mathrm{J/(mol \cdot K)}$, with the pressure in Pa and the volume in $\mathrm{m^3}$. Because $1\,\mathrm{kPa \cdot L} = 1\,\mathrm{J}$, it is the same number as with kPa and L.

Watch out for conventions. The older “normal conditions” are $0\,^\circ\mathrm{C}$ and $101.3\,\mathrm{kPa}$ ($V_m = 22.4\,\mathrm{L/mol}$). For **standard conditions** the International Union of Pure and Applied Chemistry (IUPAC) now uses $0\,^\circ\mathrm{C}$ and $100\,\mathrm{kPa}$, which gives $V_m \approx 22.7\,\mathrm{L/mol}$. In a problem always check which conditions are given.

## Preveri se

? A coach says: “In our hall the molar volume of air is $24.5\,\mathrm{L/mol}$.” What does this mean?
- One litre of air in the hall has a mass of $24.5\,\mathrm{g}$.
~ The mass of one mole is the molar mass (in g/mol). Molar volume is about litres, not grams.
+ One mole of air at the conditions in the hall takes up $24.5\,\mathrm{L}$.
- One mole of air takes up $24.5\,\mathrm{L}$ at any temperature and pressure.
~ Molar volume depends on the conditions. In the cold or under a higher pressure it would be smaller.
> $V_m = \dfrac{V}{n}$ is the volume of one mole of a gas at the given conditions. At $25\,^\circ\mathrm{C}$ it is about $24.5\,\mathrm{L/mol}$.

? Put the gas samples in order of volume from smallest to largest (all at the same conditions): $2\,\mathrm{g}$ $\mathrm{H_2}$, $16\,\mathrm{g}$ $\mathrm{O_2}$, $44\,\mathrm{g}$ $\mathrm{CO_2}$, $8\,\mathrm{g}$ $\mathrm{He}$.
- $\mathrm{H_2} < \mathrm{He} < \mathrm{O_2} < \mathrm{CO_2}$
~ This is the order by mass. The volume of a gas depends on the amount, not the mass.
- $\mathrm{He} < \mathrm{H_2} < \mathrm{O_2} < \mathrm{CO_2}$
~ This is the order by particle size. In a gas the size of the particles has almost no effect on the volume.
+ $\mathrm{O_2} < \mathrm{H_2} = \mathrm{CO_2} < \mathrm{He}$
> The amounts are $0.5\,\mathrm{mol}$ $\mathrm{O_2}$, $1\,\mathrm{mol}$ $\mathrm{H_2}$, $1\,\mathrm{mol}$ $\mathrm{CO_2}$ and $2\,\mathrm{mol}$ $\mathrm{He}$. The larger the amount, the larger the volume.

? We heat a closed gas cylinder from $27\,^\circ\mathrm{C}$ to $327\,^\circ\mathrm{C}$. The volume does not change. What happens to the pressure?
- It becomes about $12$ times as large.
~ This is the ratio of the degrees Celsius ($327 : 27$). Pressure is proportional to the temperature in kelvins.
- It stays the same, because the cylinder is closed and the gas cannot escape.
~ The amount does stay the same, but faster particles hit the walls harder and more often.
+ It doubles.
> $T$ rises from $300\,\mathrm{K}$ to $600\,\mathrm{K}$, that is, to twice the value. At constant $n$ and $V$ the pressure is proportional to $T$.

? How many litres does $0.25\,\mathrm{mol}$ of oxygen take up at normal conditions?
- $89.6\,\mathrm{L}$
~ This is $22.4 : 0.25$. You have to multiply the amount by the molar volume, not divide.
- $8\,\mathrm{L}$
~ This is the mass in grams ($0.25 \cdot 32$), not the volume.
- $6.1\,\mathrm{L}$
~ This uses the molar volume at $25\,^\circ\mathrm{C}$. At normal conditions it is $22.4\,\mathrm{L/mol}$.
+ $5.6\,\mathrm{L}$
> $V = n \cdot V_m = 0.25\,\mathrm{mol} \cdot 22.4\,\mathrm{L/mol} = 5.6\,\mathrm{L}$.

? A water polo ball has a volume of $3.0\,\mathrm{L}$ at $20\,^\circ\mathrm{C}$ and $101.3\,\mathrm{kPa}$. How many moles of air does it contain?
- $1.83\,\mathrm{mol}$
~ Here the temperature has been substituted in degrees Celsius ($20$). You need $T = 293\,\mathrm{K}$.
- $125\,\mathrm{mol}$
~ The pressure has been substituted in Pa. With $R = 8.314$ and the volume in L, the pressure must be in kPa.
- $0.134\,\mathrm{mol}$
~ This is $3.0 : 22.4$, but $22.4\,\mathrm{L/mol}$ is for $0\,^\circ\mathrm{C}$, not for $20\,^\circ\mathrm{C}$.
+ $0.125\,\mathrm{mol}$
> $n = \dfrac{pV}{RT} = \dfrac{101.3 \cdot 3.0}{8.314 \cdot 293} \approx 0.125\,\mathrm{mol}$.

? What is the mass of $2.24\,\mathrm{L}$ of carbon dioxide at normal conditions? ($M(\mathrm{CO_2}) = 44\,\mathrm{g/mol}$)
= 4.4 g | 0.05
~ 98.6 | You do not multiply the volume by the molar mass. First calculate the amount $n = \dfrac{V}{V_m}$.
~ 0.1 | This is the amount in moles. You still have to multiply it by the molar mass.
> $n = \dfrac{V}{V_m} = \dfrac{2.24\,\mathrm{L}}{22.4\,\mathrm{L/mol}} = 0.100\,\mathrm{mol}$, $m = n \cdot M = 0.100\,\mathrm{mol} \cdot 44\,\mathrm{g/mol} = 4.4\,\mathrm{g}$.

? A cylinder with a volume of $10\,\mathrm{L}$ contains $2.0\,\mathrm{mol}$ of nitrogen at $27\,^\circ\mathrm{C}$. What is the pressure in the cylinder? Enter the result in kPa, rounded to a whole number.
= 499 kPa | 1
~ 44.9 | The temperature must be in kelvins: $T = 27 + 273 = 300\,\mathrm{K}$.
> $p = \dfrac{nRT}{V} = \dfrac{2.0\,\mathrm{mol} \cdot 8.314\,\mathrm{kPa \cdot L/(mol \cdot K)} \cdot 300\,\mathrm{K}}{10\,\mathrm{L}} \approx 499\,\mathrm{kPa}$, about five times atmospheric pressure.

? The drawing shows the same gas in a closed syringe before the plunger is pushed in (A) and after (B), at the same temperature. Which statement correctly explains what the drawing shows?
:::risba skica
opis: Two containers with a piston at the top. In the left container A there are eight identical circles, the gas particles, spread throughout the container. The right container B is just as wide but half as high, because the piston has been pushed down; the previous height is drawn with a dashed line. It again contains eight circles of the same size, spread throughout the smaller container, with smaller gaps.
območje: 0; -0,8 .. 12; 5,6
enota: 25
pravokotnik: 0,5; 0,5 .. 5,5; 4,5
črta: 0,5; 4,5 -> 5,5; 4,5 | debelo
črta: 3; 4,5 -> 3; 5,4 | debelo
krog: 1,2; 1,1 | 0,25 | modra
krog: 3; 1 | 0,25 | modra
krog: 4,7; 1,3 | 0,25 | modra
krog: 2; 2,4 | 0,25 | modra
krog: 3,9; 2,6 | 0,25 | modra
krog: 1,1; 3,8 | 0,25 | modra
krog: 2,9; 3,7 | 0,25 | modra
krog: 4,8; 3,9 | 0,25 | modra
pravokotnik: 6,5; 0,5 .. 11,5; 2,5
črta: 6,5; 2,5 -> 11,5; 2,5 | debelo
črta: 9; 2,5 -> 9; 5,4 | debelo
črta: 6,5; 2,5 -> 6,5; 4,5 | črtkano
črta: 11,5; 2,5 -> 11,5; 4,5 | črtkano
črta: 6,5; 4,5 -> 11,5; 4,5 | črtkano
krog: 7,1; 1 | 0,25 | modra
krog: 8,3; 1,1 | 0,25 | modra
krog: 9,6; 0,9 | 0,25 | modra
krog: 10,9; 1,1 | 0,25 | modra
krog: 7,4; 2 | 0,25 | modra
krog: 8,7; 1,9 | 0,25 | modra
krog: 10; 1,9 | 0,25 | modra
krog: 11; 2 | 0,25 | modra
napis: 3; -0,4 | A | sredina
napis: 9; -0,4 | B | sredina
:::
- The particles shrank on compression, so the gas fits into a smaller volume.
~ The circles in A and B are the same size. The particles do not shrink; only the empty space between them gets smaller.
- Some of the particles escaped from the syringe, so there is less gas.
~ Count the circles: there are eight in A and eight in B. The syringe is closed, and the number of particles stays the same.
- The particles gathered in one part of the container, and the rest of the space is empty.
~ In B the particles are again spread throughout the container. A gas always fills all the space available to it.
+ The gaps between the particles have become smaller; the number and size of the particles have stayed the same.
> A gas is compressible because there is mostly empty space between its particles. Compression reduces only the gaps, and the particles still fill all of the (smaller) space.

:::simboli
V_m | molar volume | V_m = \frac{V}{n} | L/mol | at normal conditions $22.4\,\mathrm{L/mol}$
V | volume of the gas | V = \frac{nRT}{p} | L
n | amount of gas | n = \frac{pV}{RT} | mol
p | pressure of the gas | p = \frac{nRT}{V} | kPa
T | temperature in kelvins | T = t + 273 | K
t | temperature in degrees Celsius | | °C
R | molar gas constant | | kPa \cdot L/(mol \cdot K) | $8.314$, the same for all gases
m | mass | m = n \cdot M | g
M | molar mass | M = \frac{m}{n} | g/mol
:::
