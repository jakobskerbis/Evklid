---
izvirnik: 2bdc65de790d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1783 the French physicist Jacques Charles flew from Paris in a balloon filled with hydrogen. The balloon had a valve through which he let out hydrogen so that the balloon would descend. Later he measured how gases expand when heated.

You meet the same phenomenon on a mountain hike. At the mountain hut on Kredarica you drink your water and close the empty bottle, which has a volume of $0.5\,\mathrm{L}$. The air pressure there is about $75\,\mathrm{kPa}$. When you return to Ljubljana, where the pressure is about $98\,\mathrm{kPa}$, the bottle is crumpled. How much volume has it lost?

## Razlaga

**1. State of a gas.** A gas always fills the whole container. Its molecules move fast and randomly and collide with the walls; all these collisions together give the **pressure** $p$ (in pascals, $1\,\mathrm{bar} = 100\,\mathrm{kPa}$). The state of a gas is described by four quantities: the pressure $p$, the volume $V$ (in $\mathrm{m^3}$, $1\,\mathrm{L} = 10^{-3}\,\mathrm{m^3}$), the temperature $T$ in kelvins (numerically $T = t + 273$, so $0\,^\circ\mathrm{C}$ is equal to $273\,\mathrm{K}$) and the **amount of substance** $n$ in moles, or amount of gas for short (one mole is $6.02 \cdot 10^{23}$ molecules).

**2. Constant temperature (isothermal change).** In a cylinder with a piston there are $2\,\mathrm{L}$ of air at $100\,\mathrm{kPa}$. Push the piston in slowly, so that the temperature stays the same (with fast compression the air would heat up, as in a bicycle pump), until the gas has half its volume left, $1\,\mathrm{L}$. The molecules are as fast as before, but there are twice as many of them in every cubic centimetre, so they hit each piece of the wall twice as often. The pressure doubles to $200\,\mathrm{kPa}$.

:::risba skica
opis: Two cylinders with pistons, the gas is shaded. In the left one the piston is pulled out almost to the end of the cylinder: 8 molecules are spread over a volume of 2 L, the pressure is 100 kPa. In the right cylinder, which is equally long, the piston is pushed in to half the volume: the same 8 molecules are in a volume of 1 L, so they are twice as densely packed, and the pressure is 200 kPa. The part of the cylinder behind the piston is empty in both.
območje: 0; -1,6 .. 10,8; 2,9
pravokotnik: 0,3; 0 .. 4,3; 2 | siva
črta: 4,3; 0 -> 4,3; 2 | debelo
črta: 4,3; 1 -> 5,3; 1 | debelo
črta: 4,3; 0 -> 5; 0
črta: 4,3; 2 -> 5; 2
napis: 4,8; 1,5 | piston
krog: 0,8; 0,5 | 0,08 | polno modra
krog: 1,5; 1,5 | 0,08 | polno modra
krog: 2; 0,7 | 0,08 | polno modra
krog: 2,5; 1,6 | 0,08 | polno modra
krog: 3; 0,4 | 0,08 | polno modra
krog: 3,4; 1,2 | 0,08 | polno modra
krog: 3,9; 1,7 | 0,08 | polno modra
krog: 1; 1,1 | 0,08 | polno modra
napis: 2,3; 2,5 | 2 L
napis: 2,3; -0,6 | 100 kPa
napis: 2,3; -1,2 | 8 molecules
pravokotnik: 5,8; 0 .. 7,8; 2 | siva
črta: 7,8; 0 -> 10,5; 0
črta: 7,8; 2 -> 10,5; 2
črta: 7,8; 0 -> 7,8; 2 | debelo
črta: 7,8; 1 -> 8,8; 1 | debelo
napis: 8,4; 1,5 | piston
krog: 6,05; 0,5 | 0,08 | polno modra
krog: 6,4; 1,5 | 0,08 | polno modra
krog: 6,65; 0,7 | 0,08 | polno modra
krog: 6,9; 1,6 | 0,08 | polno modra
krog: 7,15; 0,4 | 0,08 | polno modra
krog: 7,35; 1,2 | 0,08 | polno modra
krog: 7,6; 1,7 | 0,08 | polno modra
krog: 6,15; 1,1 | 0,08 | polno modra
napis: 6,8; 2,5 | 1 L
napis: 6,8; -0,6 | 200 kPa
napis: 6,8; -1,2 | the same 8, twice as dense
:::

Pressure and volume are inversely proportional; their product is constant. This is **Boyle's law** (the Boyle–Mariotte law):

$$p_1 V_1 = p_2 V_2$$

For the bottle from Kredarica (if the temperature is the same): $V_2 = 0.5\,\mathrm{L} \cdot \dfrac{75\,\mathrm{kPa}}{98\,\mathrm{kPa}} \approx 0.38\,\mathrm{L}$. The air in it is compressed by approximately $0.12\,\mathrm{L}$.

The graph shows this relationship for $1\,\mathrm{mol}$ of air at $300\,\mathrm{K}$. At $V = 25\,\mathrm{L}$ the pressure is $99.72\,\mathrm{kPa}$. The shaded rectangle under the point has an area of $pV = 2493\,\mathrm{kPa\,L}$. Predict the pressure at $50\,\mathrm{L}$, then move the volume slider in the app and check. At $10\,\mathrm{L}$ the rectangle is narrower and taller ($249.3\,\mathrm{kPa}$), but the area stays $2493$. Then move the temperature slider to $600\,\mathrm{K}$: the whole curve rises and the area doubles. Section 5 tells you why.

:::risba graf
opis: A graph of the pressure p in kilopascals against the volume V in litres for 1 mol of gas at constant temperature. The curve falls: larger volume, lower pressure. In the app, two sliders change the volume and the temperature. The current choice is V = {V} L and T = {T} K: the pressure is {8,31*T/V} kPa, and the rectangle between the origin and the point on the curve has an area of {8,31*T} kPa·L.
x: 0 .. 60 | 10 | V (L)
y: 0 .. 600 | 100 | p (kPa)
drsnik: V | 10 .. 50 | 5 | 25 | volume V in litres
drsnik: T | 200 .. 600 | 50 | 300 | temperature T in kelvins
pravokotnik: 0; 0 .. V; 8,31*T/V | oranžna
f: 8,31*T/x | modra | 5 .. 52
točka: V; 8,31*T/V
podnapis: {V} L, {T} K: p = {8,31*T/V} kPa, pV = {8,31*T} kPa·L
:::

**3. Constant pressure (isobaric change).** A balloon swells in the sun and shrinks in the cold. Faster molecules hit harder and push the skin outwards until the collisions are so much less frequent that the pressure is again equal to the outside pressure. A school experiment: the air in a thin glass tube is closed off by a drop of mercury that moves freely, so the pressure is constant. We put the tube into a mixture of ice and water, then into boiling water, and measure the length of the air column.

In 1802 Gay-Lussac measured that between $0\,^\circ\mathrm{C}$ and $100\,^\circ\mathrm{C}$ air expands by $37.5\,\%$. More precise measurements by Magnus and Regnault around 1840 gave approximately $36.65\,\%$; here we calculate with $36.6\,\%$. Converted to $1\,\mathrm{mol}$ at $100\,\mathrm{kPa}$, this is an increase from $22.7\,\mathrm{L}$ to $31.0\,\mathrm{L}$. The measurements at temperatures in between also lie on the straight line through these two points.

We extend the line downwards too, below the range of the measurements (extrapolation). The volume would reach zero $\dfrac{100}{0.366} \approx 273$ degrees below the freezing point, at $-273\,^\circ\mathrm{C}$. This temperature is called **absolute zero**. This is an extension of the model: real air liquefies at about $-194\,^\circ\mathrm{C}$ and does not reach zero volume.

If we count temperature from absolute zero, $T = t + 273$, we get for points on the line:

| $t$ [$^\circ\mathrm{C}$] | $T$ [K] | $V$ [L] | $V/T$ [L/K] |
|---|---|---|---|
| $0$ | $273$ | $22.7$ | $0.083$ |
| $50$ | $323$ | $26.8$ | $0.083$ |
| $100$ | $373$ | $31.0$ | $0.083$ |
| $-100$ (extension) | $173$ | $14.4$ | $0.083$ |

The last column is constant precisely because we count $T$ from the point where the line meets the axis: the volume is directly proportional to the absolute temperature. In Slovenia this is **Gay-Lussac's law**; elsewhere it is called Charles's law. The proportionality holds only in kelvins, not in degrees Celsius.

$$\frac{V_1}{T_1} = \frac{V_2}{T_2}$$

The graph shows the points from the table (at $100\,\mathrm{kPa}$). The solid line is the range of the measurements, the dashed line the extension towards the cold; the point at $-100\,^\circ\mathrm{C}$ lies on it. Below the picture are the volumes at $0\,^\circ\mathrm{C}$ and $100\,^\circ\mathrm{C}$: $22.69\,\mathrm{L}$ and $31.00\,\mathrm{L}$. In the app, change the pressure with the slider: at $50\,\mathrm{kPa}$ the line is twice as steep (at $0\,^\circ\mathrm{C}$ the volume is $45.37\,\mathrm{L}$), at $200\,\mathrm{kPa}$ it is less steep ($11.34\,\mathrm{L}$). The ratio of the two volumes below the picture (divide them yourself) stays approximately $1.37$, precisely $373 : 273$, and the line always meets the horizontal axis at $-273\,^\circ\mathrm{C}$.

:::risba graf
opis: A graph of the volume V in litres against the temperature t in degrees Celsius for 1 mol of gas at constant pressure. The straight line rises; it is solid between 0 and 100 °C, where there are points at 0, 50 and 100 °C, and the dashed extension with a point at −100 °C crosses the horizontal axis at −273 °C. In the app, a slider changes the pressure. The current choice is p = {p} kPa: at 0 °C the volume is {8,31*273/p} L, at 100 °C {8,31*373/p} L. At every pressure the line meets the axis at the same point, −273 °C.
x: -300 .. 150 | 100 | t (°C)
y: 0 .. 70 | 10 | V (L)
drsnik: p | 50 .. 200 | 25 | 100 | pressure p in kilopascals
f: 8,31*(x + 273)/p | modra črtkano | -273 .. 0
f: 8,31*(x + 273)/p | modra | 0 .. 100
točka: -100; 8,31*173/p
točka: 0; 8,31*273/p
točka: 50; 8,31*323/p
točka: 100; 8,31*373/p
točka: -273; 0 | | | oranžna
puščica: -225; 37 -> -268; 4 | | | oranžna
napis: -215; 43 | −273 °C | | oranžna
podnapis: p = {p} kPa: V = {8,31*273/p:.2} L at 0 °C, {8,31*373/p:.2} L at 100 °C
:::

:::premisli
A classmate says: “I heat a gas from $10\,^\circ\mathrm{C}$ to $20\,^\circ\mathrm{C}$, the temperature doubles, so the volume doubles too.” Predict by how much the volume really increases, and explain why your classmate is wrong.
---
By only about $3.5\,\%$: the absolute temperature rises from $283\,\mathrm{K}$ to $293\,\mathrm{K}$. The Celsius scale has its zero at the freezing point of water, not where a gas would have zero volume, so the ratio of degrees has no physical meaning.
:::

**4. Constant volume (isochoric change).** In a closed steel cylinder or a tyre the volume hardly changes. When we heat the gas, the molecules are faster and hit the walls harder and more often. The air in a rigid flask that has a pressure of $100\,\mathrm{kPa}$ at $0\,^\circ\mathrm{C}$ has approximately $136.6\,\mathrm{kPa}$ at $100\,^\circ\mathrm{C}$: the pressure increases by the same fraction as the volume did before. The ratio $p/T$ is $0.366\,\mathrm{kPa/K}$ both times, and the extended line $p(t)$ again reaches zero at $-273\,^\circ\mathrm{C}$. So two different experiments point to absolute zero. The pressure is directly proportional to the absolute temperature; this is **Amontons's law** (in some textbooks it has no special name):

$$\frac{p_1}{T_1} = \frac{p_2}{T_2}$$

The first graph shows the same: in the app, leave $V = 25\,\mathrm{L}$ and move the temperature from $300\,\mathrm{K}$ to $600\,\mathrm{K}$. The pressure rises from $99.72\,\mathrm{kPa}$ to $199.44\,\mathrm{kPa}$.

**5. Everything at once.** For the bottle from Kredarica the pressure and the temperature change at the same time, because it is colder at the top than in the city. We split such a change into two steps that we already know. First, at constant temperature $T_1$, we change the pressure from $p_1$ to $p_2$. By Boyle's law the gas takes on an intermediate volume $V'$:

$$V' = \frac{p_1 V_1}{p_2}$$

Then, at constant pressure $p_2$, we heat it from $T_1$ to $T_2$. By Gay-Lussac's law:

$$\frac{V'}{T_1} = \frac{V_2}{T_2}$$

We substitute $V'$ and move the pressure $p_2$ to the right-hand side. So for a given amount of gas $\dfrac{pV}{T}$ is constant:

$$\frac{p_1 V_1}{T_1} = \frac{p_2 V_2}{T_2}$$

How large is this constant? We cannot derive this; it has to be measured. Measurements show that for one mole of any gas $\dfrac{pV}{T} = 8.31\,\mathrm{J/K}$ (the unit is the joule, because $1\,\mathrm{Pa \cdot m^3} = 1\,\mathrm{N\,m} = 1\,\mathrm{J}$). This is the **universal gas constant** $R = 8.31\,\mathrm{J/(mol\,K)}$. Check it with a point from the second graph, which is drawn with this value: $\dfrac{100\,000\,\mathrm{Pa} \cdot 0.02269\,\mathrm{m^3}}{273\,\mathrm{K}} \approx 8.31\,\mathrm{J/K}$.

And what about two moles? Join two identical containers with one mole each at the same pressure and temperature: $p$ and $T$ stay the same, the volume doubles. The constant is therefore proportional to the amount of substance $n$. This gives us the **ideal gas equation**:

$$pV = nRT$$

That is why the area of the rectangle in the first graph doubled at $600\,\mathrm{K}$: $pV$ increases in direct proportion to $T$.

We calculate the amount of gas from the mass: $n = \dfrac{m}{M}$, where $M$ is the molar mass (for helium $4\,\mathrm{g/mol}$, for air about $29\,\mathrm{g/mol}$).

**Kilomoles, as on the formula sheet.** The formula sheet works in kilomoles ($1\,\mathrm{kmol} = 1000\,\mathrm{mol}$). It gives $N_A = 6.02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$ and $R = 8.31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$, and the amount of gas is $n = \dfrac{m}{M} = \dfrac{N}{N_A}$, where $N$ is the number of molecules. The molar mass in $\mathrm{kg/kmol}$ has the same number as in $\mathrm{g/mol}$ (helium $4\,\mathrm{kg/kmol}$). In kilomoles $n$ is a thousand times smaller and $R$ a thousand times larger, so $nRT$ is the same. One mole at $300\,\mathrm{K}$, in moles and in kilomoles:

$$nRT = 1 \cdot 8.31 \cdot 300 = 2493\,\mathrm{J}$$

$$nRT = 0.001 \cdot 8310 \cdot 300 = 2493\,\mathrm{J}$$

Just make sure that $n$, $M$ and $R$ are in matching units: all with the mole or all with the kilomole.

:::premisli
One mole of helium has a mass of $4\,\mathrm{g}$, one mole of oxygen $32\,\mathrm{g}$. Which of them has the larger volume at the same pressure and temperature?
---
The volumes are equal. There is no molar mass in the equation $pV = nRT$: only the number of molecules counts, not their mass. The lighter helium molecules hit the wall less hard, but they are faster and so collide more often. The two effects exactly balance, so the pressure is the same as with the heavier oxygen molecules.
:::

**6. Ideal gas.** The equation $pV = nRT$ holds exactly for an **ideal gas**: a model in which the molecules are tiny points that do not attract each other and only collide. Air, helium and other gases behave almost ideally at ordinary pressures and temperatures. The deviations are large at very high pressures and close to liquefaction: in a fire extinguisher (about $60\,\mathrm{bar}$) part of the carbon dioxide is already liquid.

In the simulation below (“Gas in a container: pressure, volume, temperature”) set the temperature to $300\,\mathrm{K}$ and the volume to $20\,\mathrm{dm^3}$ (that is $20\,\mathrm{L}$), then reduce the volume to $10\,\mathrm{dm^3}$. Notice that the pressure doubles, while the molecules are as fast as before.

## Rešeni primeri

### Example 1: a bubble from the bottom of a lake

A gas bubble with a volume of $2\,\mathrm{cm^3}$ breaks away from the mud at the bottom of a lake. At the bottom, $20\,\mathrm{m}$ deep, the pressure is $300\,\mathrm{kPa}$ (every $10\,\mathrm{m}$ of water adds approximately $100\,\mathrm{kPa}$), at the surface $100\,\mathrm{kPa}$. What is the volume of the bubble just below the surface if the water is equally warm everywhere?

**Podatki:** $V_1 = 2\,\mathrm{cm^3}$, $p_1 = 300\,\mathrm{kPa}$, $p_2 = 100\,\mathrm{kPa}$, the temperature is constant
**Iščemo:** volume $V_2$

:::formula
$p_1 V_1 = p_2 V_2$
:::

**Rešitev:**

1. The temperature does not change, so Boyle's law holds. We express $V_2 = V_1 \dfrac{p_1}{p_2}$.
2. Units: both pressures are in kPa, their ratio has no unit, so no conversion is needed.
3. $V_2 = 2\,\mathrm{cm^3} \cdot \dfrac{300\,\mathrm{kPa}}{100\,\mathrm{kPa}} = 6\,\mathrm{cm^3}$.
4. Answer: as it rises, the bubble swells to $6\,\mathrm{cm^3}$, i.e. to three times its volume.

### Example 2: a tyre after a drive

Before a drive, at $10\,^\circ\mathrm{C}$, the gauge on the pump shows $2.2\,\mathrm{bar}$ in a car tyre, and after a long drive $2.5\,\mathrm{bar}$. The gauge shows the gauge pressure, i.e. the difference from the outside pressure of $1.0\,\mathrm{bar}$. What is the temperature of the air in the tyre after the drive? Assume that the volume of the tyre does not change.

**Podatki:** gauge pressures $2.2\,\mathrm{bar}$ and $2.5\,\mathrm{bar}$, outside pressure $1.0\,\mathrm{bar}$, $t_1 = 10\,^\circ\mathrm{C}$, the volume is constant
**Iščemo:** temperature $t_2$

:::formula
$\dfrac{p_1}{T_1} = \dfrac{p_2}{T_2}$
:::

**Rešitev:**

1. The law needs the true pressure, so we add the outside pressure to the gauge pressure: $p_1 = 3.2\,\mathrm{bar}$, $p_2 = 3.5\,\mathrm{bar}$.
2. Temperature in kelvins, because the proportionality holds only for them: $T_1 = 283\,\mathrm{K}$.
3. We express $T_2 = T_1 \dfrac{p_2}{p_1} = 283\,\mathrm{K} \cdot \dfrac{3.5\,\mathrm{bar}}{3.2\,\mathrm{bar}} \approx 309.5\,\mathrm{K}$. The pressures may stay in bars, because they appear as a ratio.
4. Back to degrees Celsius: $309.5\,\mathrm{K}$ is $36.5\,^\circ\mathrm{C}$, so approximately $37\,^\circ\mathrm{C}$.
5. Answer: the air in the tyre has warmed up to approximately $37\,^\circ\mathrm{C}$. A reading accurate to $0.1\,\mathrm{bar}$ means approximately $\pm 9\,^\circ\mathrm{C}$, so this is an estimate. Measure the pressure in tyres before a drive, when they are cold.

### Example 3: a weather balloon

Meteorologists release a balloon with measuring instruments. At ground level they fill it with $2\,\mathrm{m^3}$ of helium at a pressure of $100\,\mathrm{kPa}$ and a temperature of $15\,^\circ\mathrm{C}$. How much helium is there in the balloon (in moles and kilograms)? What is the volume of the balloon at an altitude of $10\,\mathrm{km}$, where the pressure is $26\,\mathrm{kPa}$ and the temperature $-50\,^\circ\mathrm{C}$? Assume that the pressure in the balloon is equal to the outside pressure.

**Podatki:** $V_1 = 2\,\mathrm{m^3}$, $p_1 = 100\,\mathrm{kPa}$, $t_1 = 15\,^\circ\mathrm{C}$, $p_2 = 26\,\mathrm{kPa}$, $t_2 = -50\,^\circ\mathrm{C}$, $M = 4\,\mathrm{g/mol}$, $R = 8.31\,\mathrm{J/(mol\,K)}$
**Iščemo:** amount $n$, mass $m$ and volume $V_2$

:::formula
$pV = nRT$, $m = nM$

$\dfrac{p_1 V_1}{T_1} = \dfrac{p_2 V_2}{T_2}$
:::

**Rešitev:**

1. Temperatures in kelvins: $T_1 = 288\,\mathrm{K}$, $T_2 = 223\,\mathrm{K}$.
2. From the ideal gas equation we express $n = \dfrac{p_1 V_1}{R T_1}$. We substitute in base units, with the pressure in pascals: $n = \dfrac{100\,000 \cdot 2}{8.31 \cdot 288}\,\mathrm{mol} \approx 83.6\,\mathrm{mol}$. A mental estimate: a mole of gas at room conditions takes up about $24\,\mathrm{L}$, $2000 : 24 \approx 83$.
3. Mass: $m = 83.6\,\mathrm{mol} \cdot 0.004\,\mathrm{kg/mol} \approx 0.33\,\mathrm{kg}$ (the molar mass in kg/mol gives the mass in kg).
4. The same with the formula sheet, in kilomoles: $R = 8.31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$ gives $n \approx 0.0836\,\mathrm{kmol}$ (again $83.6\,\mathrm{mol}$), and with $M = 4\,\mathrm{kg/kmol}$ we get $m = nM \approx 0.33\,\mathrm{kg}$.
5. At altitude both the pressure and the temperature change, so we take the combined law and express $V_2 = V_1 \dfrac{p_1}{p_2} \dfrac{T_2}{T_1}$. We substitute: $V_2 = 2\,\mathrm{m^3} \cdot \dfrac{100}{26} \cdot \dfrac{223}{288} \approx 5.96\,\mathrm{m^3}$.
6. We check that the result makes sense: the pressure falls to almost a quarter (the balloon swells), and the cold shrinks it somewhat, so the result is less than four times the volume.
7. Answer: there are approximately $84\,\mathrm{mol}$ or $0.33\,\mathrm{kg}$ of helium in the balloon; at an altitude of $10\,\mathrm{km}$ it has a volume of approximately $6\,\mathrm{m^3}$.

The picture shows the two balloons at the same scale: the volume triples, but the diameter grows only from $1.56\,\mathrm{m}$ to $2.25\,\mathrm{m}$.

:::risba skica
opis: Two balloons drawn as circles at the same scale. The left one, at ground level, has a diameter of 1.56 m: volume 2 m³, pressure 100 kPa, temperature 15 °C. The right one, at an altitude of 10 km, has a diameter of 2.25 m: volume 6 m³, pressure 26 kPa, temperature −50 °C.
območje: 0; -1,2 .. 6; 2,9
krog: 1,3; 1,2 | 0,78 | ozadje
napis: 1,3; 1,2 | 2 m^3
napis: 1,3; 2,35 | at ground level
napis: 1,3; -0,3 | 100 kPa, 15 °C
napis: 1,3; -0,85 | diameter 1.56 m
krog: 4,3; 1,2 | 1,125 | ozadje
napis: 4,3; 1,2 | 6 m^3
napis: 4,3; 2,6 | at 10 km
napis: 4,3; -0,3 | 26 kPa, −50 °C
napis: 4,3; -0,85 | diameter 2.25 m
:::

### Example 4: now it's your turn

Let us return to the bottle from Kredarica. You close it at $75\,\mathrm{kPa}$ and $2\,^\circ\mathrm{C}$; in Ljubljana it is $98\,\mathrm{kPa}$ and $22\,^\circ\mathrm{C}$. What is the volume of the air in the bottle in Ljubljana?

**Podatki:** $V_1 = 0.5\,\mathrm{L}$, $p_1 = 75\,\mathrm{kPa}$, $t_1 = 2\,^\circ\mathrm{C}$, $p_2 = 98\,\mathrm{kPa}$, $t_2 = 22\,^\circ\mathrm{C}$
**Iščemo:** volume $V_2$

:::formula
$\dfrac{p_1 V_1}{T_1} = \dfrac{p_2 V_2}{T_2}$
:::

**Rešitev:**

1. Temperatures in kelvins: $T_1 = 275\,\mathrm{K}$, $T_2 = 295\,\mathrm{K}$.
2. We express $V_2 = V_1 \dfrac{p_1}{p_2} \dfrac{T_2}{T_1}$. Substitute and calculate it yourself.

:::premisli
What is $V_2$? Is it larger or smaller than in the calculation without a change of temperature ($0.38\,\mathrm{L}$)?
---
$V_2 = 0.5\,\mathrm{L} \cdot \dfrac{75}{98} \cdot \dfrac{295}{275} \approx 0.41\,\mathrm{L}$. It is larger, because the warmer air in the city needs more space; the bottle is therefore slightly less crumpled.
:::

A rigid bottle withstands part of the pressure difference, so in reality it is crumpled even less.

## Pogoste napake

- **Temperature in degrees Celsius.** A pupil substitutes $t = 20$ instead of $T = 293\,\mathrm{K}$. But the gas laws hold for absolute temperature; at $0\,^\circ\mathrm{C}$ you would be dividing by zero with Celsius. Always convert the temperature to kelvins first.
- **Litres and kilopascals in $pV = nRT$.** Because $R = 8.31\,\mathrm{J/(mol\,K)}$, the pressure must be in Pa and the volume in $\mathrm{m^3}$. If you substitute only kPa or only litres, you get a result that is wrong by a factor of $1000$. The pair kPa and L works out together, because $1\,\mathrm{kPa \cdot L} = 1\,\mathrm{J}$; this is how the graphs above are drawn. In ratios ($p_1 V_1 = p_2 V_2$) you may keep the units, because they cancel.
- **Kilomoles with $R$ for a mole.** $M$ in kg/kmol together with $R = 8.31\,\mathrm{J/(mol\,K)}$ gives a result that is wrong by a factor of $1000$. With the formula sheet, take $R = 8.31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$.
- **“Higher pressure, larger volume.”** Because both increase in heating, a pupil thinks that pressure and volume always increase together. At constant temperature they are inversely proportional: if the pressure falls to half, the volume doubles.
- **Gauge pressure instead of pressure.** The gauge on a pump shows by how much the pressure in the tyre is greater than the outside pressure. Substitute the true pressure into the gas laws, otherwise the ratios are not correct: in Example 2 you would get $49\,^\circ\mathrm{C}$ with the gauge pressures instead of $37\,^\circ\mathrm{C}$.

## Povzetek

- Ideal gas: molecules as points, no attractive forces, only collisions; air and helium behave like this at ordinary conditions.
- Ideal gas equation: $pV = nRT$, $R = 8.31\,\mathrm{J/(mol\,K)}$, $n = \dfrac{m}{M}$; $p$ in Pa, $V$ in $\mathrm{m^3}$, $T$ in K.
- On the formula sheet, in kilomoles: $R = 8.31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$, $N_A = 6.02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$, $M$ in kg/kmol; $n$, $M$ and $R$ in matching units.
- For a given amount of gas $\dfrac{pV}{T}$ is constant: $\dfrac{p_1 V_1}{T_1} = \dfrac{p_2 V_2}{T_2}$.
- Special cases: isothermal ($pV$ constant, Boyle's law), isobaric ($V/T$ constant, Gay-Lussac's law), isochoric ($p/T$ constant, Amontons's law).
- The gauge on a pump shows the gauge pressure; the laws need the true pressure (gauge pressure plus outside pressure).
- Temperature always in kelvins; absolute zero is at $-273\,^\circ\mathrm{C}$.

## Drugače: Z analogijo

Imagine a squash court with $20$ balls flying around it without stopping. The balls are the molecules, and the pressure tells you how often and how hard they hit the walls.

- **A smaller court.** Move the back wall to halfway. The balls are twice as densely packed, so each piece of the wall gets twice as many hits: half the volume, twice the pressure.
- **Faster balls.** A heated gas means faster balls. They hit harder and come back sooner, so the pressure increases with temperature.
- **More balls.** With $40$ balls there are twice as many hits. This is $n$ in the equation $pV = nRT$.
- **A movable wall.** If the wall can move away, the faster balls push it back until the less frequent but harder hits again press on the wall just as much as before.

The analogy has a limit: real balls eventually stop, but molecules do not lose energy in collisions, so the pressure does not fade away.

## Drugače: Bolj natančno

We can write the ideal gas equation with the number of molecules $N$: $pV = N k_B T$, where $k_B = 1.38 \cdot 10^{-23}\,\mathrm{J/K}$ is the Boltzmann constant. Because there are $N_A = 6.02 \cdot 10^{23}$ molecules in a mole (on the formula sheet $6.02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$), we have $R = N_A k_B$.

The ideal gas assumes two things: the molecules have no volume of their own, and they do not attract each other between collisions. At high pressure the molecules are so close together that their own volume is no longer negligible. At low temperature, close to liquefaction, the attractive forces reduce the pressure on the walls.

## Preveri se

? The graph shows four states of a gas. Three belong to the same amount of gas at the same temperature. Read the coordinates of the points: which one does not belong with the others?
:::risba graf
opis: A graph of the pressure p in kilopascals against the volume V in litres with four points. A is at 1 L and 400 kPa, B at 2 L and 300 kPa, C at 4 L and 100 kPa, D at 8 L and 50 kPa.
x: 0 .. 9 | 1 | V (L)
y: 0 .. 500 | 50 | p (kPa)
točka: 1; 400 | A | nad desno
točka: 2; 300 | B | nad desno
točka: 4; 100 | C | nad desno
točka: 8; 50 | D | nad desno
:::
- A
~ The highest pressure does not mean that the point is the odd one out. The product is $1 \cdot 400 = 400\,\mathrm{kPa\,L}$, the same as for two others.
+ B
- C
~ The volume is four times larger than at A, and the pressure four times lower. This is as it should be: $4 \cdot 100 = 400\,\mathrm{kPa\,L}$.
- D
~ A low pressure at a large volume is expected: $8 \cdot 50 = 400\,\mathrm{kPa\,L}$.
> At constant temperature $pV$ is constant. Points A, C and D give $400\,\mathrm{kPa\,L}$, but point B gives $2 \cdot 300 = 600\,\mathrm{kPa\,L}$. It is not enough that the pressure falls as the volume increases.

? The graph shows the volume of a gas against the absolute temperature at a constant pressure of $100\,\mathrm{kPa}$. Read one point on the line from the graph and calculate how many moles of gas there are in the container. Take $R = 8.31\,\mathrm{J/(mol\,K)}$.
:::risba graf
opis: A graph of the volume V in litres against the absolute temperature T in kelvins. The straight line starts at the origin and rises steadily to the right edge of the grid; the T axis extends to 600 K, the V axis to 50 L. The values have to be read from the grid.
x: 0 .. 600 | 100 | T (K)
y: 0 .. 50 | 10 | V (L)
f: x/15 | modra | 0 .. 600
:::
= 0.80 mol | 0.03
~ 802 | You substituted the volume in litres. With the pressure in Pa it must be in $\mathrm{m^3}$: $20\,\mathrm{L} = 0.020\,\mathrm{m^3}$.
~ 0.0008 | You substituted the pressure in kPa but the volume in $\mathrm{m^3}$. With $R = 8.31\,\mathrm{J/(mol\,K)}$ the pressure must be in Pa.
~ 1.25 | You calculated $\dfrac{RT}{pV}$, the reciprocal. From $pV = nRT$ it follows that $n = \dfrac{pV}{RT}$.
> The line passes through the point $300\,\mathrm{K}$, $20\,\mathrm{L}$ (and also $600\,\mathrm{K}$, $40\,\mathrm{L}$). $n = \dfrac{pV}{RT} = \dfrac{100\,000 \cdot 0.020}{8.31 \cdot 300} \approx 0.80\,\mathrm{mol}$. Because $\dfrac{V}{T}$ is constant, every point on the line gives the same result.

? Why is a bicycle tyre softer in the morning after a cold night than in the afternoon in the sun, although nobody has pumped it up?
- Because some air escapes through the valve at night.
~ If air had escaped, the tyre would not be hard again in the afternoon. The change reverses, so it is caused by the temperature.
- Because the tyre stretches in the cold and the air has more space.
~ If anything, a tyre shrinks slightly on cooling. Its volume hardly changes; it is the pressure that changes.
- Because air shrinks in the cold, and a smaller volume means a lower pressure.
~ This is the mistake “smaller volume, lower pressure”. A gas always fills the whole tyre; in a compressed gas the pressure would be higher, not lower.
+ Because the air in the tyre is colder, and at an almost unchanged volume the pressure is proportional to the absolute temperature.
> In an isochoric change $\dfrac{p}{T}$ is constant. A lower temperature at night means a lower pressure, and in the sun the pressure rises again.

? A gas in a closed steel cylinder has a pressure of $200\,\mathrm{kPa}$ at $27\,^\circ\mathrm{C}$. A classmate calculates the pressure at $327\,^\circ\mathrm{C}$ in three steps: (1) the volume is constant, so $\dfrac{p_1}{T_1} = \dfrac{p_2}{T_2}$ holds; (2) she expresses $p_2 = p_1 \dfrac{T_2}{T_1}$; (3) she substitutes $p_2 = 200\,\mathrm{kPa} \cdot \dfrac{327}{27}$ and gets approximately $2400\,\mathrm{kPa}$. Which step is wrong?
- Step 1
~ The cylinder is rigid; the volume and the amount of gas do not change. The law is chosen correctly.
- Step 2
~ She multiplied the equation by $T_2$, which is correct. The mistake comes only in the substitution.
+ Step 3
- None, the result is correct.
~ The pressure would increase twelvefold, because she substituted degrees Celsius. The proportionality holds only for absolute temperature.
> In step 3 the temperatures must be in kelvins: $T_1 = 300\,\mathrm{K}$, $T_2 = 600\,\mathrm{K}$. The pressure doubles to $400\,\mathrm{kPa}$.

? You inflate a football in the changing room at $22\,^\circ\mathrm{C}$; the gauge shows a gauge pressure of $0.80\,\mathrm{bar}$, the outside pressure is $1.00\,\mathrm{bar}$. On the pitch the air in the ball cools to $2\,^\circ\mathrm{C}$. What does the gauge show now if the volume of the ball does not change?
= 0.68 bar | 0.01
~ 0.75 | You substituted the gauge pressure into the law: $0.80 \cdot \tfrac{275}{295}$. It is the true pressure, $1.80\,\mathrm{bar}$, that is proportional to the temperature.
~ 1.68 | This is the true pressure in the ball. The gauge shows only the difference from the outside pressure, so subtract $1.00\,\mathrm{bar}$.
~ 0.07 | Two mistakes: you substituted the gauge pressure and the temperatures in degrees ($0.80 \cdot \tfrac{2}{22}$). The law needs the true pressure and kelvins.
> True pressure: $p_1 = 1.80\,\mathrm{bar}$. At constant volume $p_2 = 1.80\,\mathrm{bar} \cdot \dfrac{275}{295} \approx 1.68\,\mathrm{bar}$, and the gauge shows $0.68\,\mathrm{bar}$.

? A steel cylinder with a volume of $0.040\,\mathrm{m^3}$ contains oxygen ($M = 32\,\mathrm{kg/kmol}$) at a pressure of $15\,\mathrm{MPa}$ and a temperature of $17\,^\circ\mathrm{C}$. How many kilograms of oxygen are there in the cylinder? Take the constant from the formula sheet $R = 8.31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$.
= 7.97 kg | 0.05
~ 7967 | You took $R$ for a mole but $M$ in kg/kmol. Calculate consistently in kilomoles.
~ 0.00797 | $M = 0.032\,\mathrm{kg/mol}$ does not go with $R$ for a kilomole; take $32\,\mathrm{kg/kmol}$.
~ 136 | You substituted degrees Celsius instead of $T = 290\,\mathrm{K}$.
> $n = \dfrac{pV}{RT} = \dfrac{15 \cdot 10^6 \cdot 0.040}{8.31 \cdot 10^3 \cdot 290}\,\mathrm{kmol} \approx 0.249\,\mathrm{kmol}$, $m = nM \approx 0.249\,\mathrm{kmol} \cdot 32\,\mathrm{kg/kmol} \approx 7.97\,\mathrm{kg}$, $N = n N_A \approx 1.5 \cdot 10^{26}$ molecules.

? Four containers each hold $1\,\mathrm{mol}$ of the same gas. Arrange the containers from the lowest to the highest pressure.
1. $50\,\mathrm{L}$ at $300\,\mathrm{K}$
2. $25\,\mathrm{L}$ at $300\,\mathrm{K}$
3. $25\,\mathrm{L}$ at $450\,\mathrm{K}$
4. $10\,\mathrm{L}$ at $300\,\mathrm{K}$
> For the same amount the pressure is proportional to $\dfrac{T}{V}$: $6$, $12$, $18$ and $30\,\mathrm{K/L}$. A smaller volume and a higher temperature both increase the pressure.

:::simboli
p | pressure | p = \frac{nRT}{V} | Pa
V | volume | V = \frac{nRT}{p} | m^3
T | absolute temperature | T = \frac{pV}{nR} | K
n | amount of substance (amount of gas) | n = \frac{m}{M} | mol
R | universal gas constant | R = \frac{pV}{nT} | J/(mol\,K) | $8.31\,\mathrm{J/(mol\,K)} = 8.31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$
m | mass of the gas | m = nM | kg
M | molar mass | | kg/mol | in the text also g/mol or kg/kmol (the same number): helium $4$, air $29$
p_1, p_2 | pressure in the initial and final state | | Pa | in ratios it may stay in kPa or bar
V_1, V_2 | volume in the initial and final state | | m^3 | in ratios it may stay in L or $\mathrm{cm^3}$
t | temperature in degrees Celsius | t = T - 273 | ^\circ\mathrm{C}
t_1, t_2 | temperature in the initial and final state in degrees Celsius | | ^\circ\mathrm{C}
N | number of molecules | N = n N_A | –
k_B | Boltzmann constant | | J/K | $1.38 \cdot 10^{-23}\,\mathrm{J/K}$
N_A | Avogadro constant | N_A = \frac{N}{n} | 1/mol | $6.02 \cdot 10^{23}\,\mathrm{mol^{-1}} = 6.02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$
V' | intermediate volume after the first step | V' = \frac{p_1 V_1}{p_2} | m^3
T_1, T_2 | absolute temperature in the initial and final state | | K
:::
