---
izvirnik: 57dc5c4f608c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Two situations from a journey. The satnav in the car says: “In $800\,\text{m}$, turn right.” A road sign at the same spot shows: “Exit $0.8\,\text{km}$.” Another time, on a hiking map with a scale of $1 : 25\,000$, you measure the path to the mountain hut: $8\,\text{cm}$. In reality that is $200\,000\,\text{cm}$, or $2\,\text{km}$.

Each time there is only one distance, but the numbers are different: $800$ and $0.8$; $200\,000$ and $2$. The number changes because the unit changes. That is why a number on its own tells you nothing. If you say that a table is $2$ long, nobody knows whether you mean $2\,\text{m}$ or $2\,\text{cm}$. Only the number **together with the unit** tells us what we have measured.

Physics describes nature with quantities such as length, mass, time and velocity. So that scientists, engineers and manufacturers all over the world understand each other, they use a common system of units. The Mars Climate Orbiter probe shows what happens without one. In 1999 one team calculated the data on the thruster impulses in US units (with pounds), while the other read them as if they were in SI units. The number was therefore wrong by a factor of about $4.45$, and the probe strayed too close to Mars and was lost. If you can write and convert units correctly, you can check in every physics problem whether the result makes sense.

## Razlaga

**1. Physical quantity.** A physical quantity is a property of a body or phenomenon that we can measure. Its value is the product of a **numerical value** and a **unit**:

$$\text{quantity} = \text{number} \cdot \text{unit}$$

Example: the length $l = 3.5\,\text{m}$. Here $l$ is the symbol of the quantity, $3.5$ is the numerical value and $\text{m}$ is the unit.

**2. The International System of Units (SI).** SI is an agreed system of units used by science all over the world. It has seven **base units**:

| Quantity | Unit | Symbol |
|---|---|---|
| length | metre | $\text{m}$ |
| mass | kilogram | $\text{kg}$ |
| time | second | $\text{s}$ |
| electric current | ampere | $\text{A}$ |
| temperature | kelvin | $\text{K}$ |
| amount of substance | mole | $\text{mol}$ |
| luminous intensity | candela | $\text{cd}$ |

Quantities have agreed symbols too: length $l$, mass $m$, time $t$.

The base unit of mass is already the **kilogram** itself (not the gram), which matters when converting. The reason is historical: a gram was too small for an accurate metal standard, so a cylinder with a mass of one kilogram was made, the prototype kilogram. That is how the kilogram remained the only base unit with a prefix. Since 2019 the kilogram has no longer been defined by the cylinder but by the Planck constant; the name of the base unit, however, has stayed.

**3. Derived units.** We get all other units from the base units. For example:

- velocity: $\dfrac{\text{m}}{\text{s}}$ (length divided by time),
- area: $\text{m}^2$,
- volume: $\text{m}^3$,
- density: $\dfrac{\text{kg}}{\text{m}^3}$.

Some derived units have a special name, e.g. the newton $\text{N} = \dfrac{\text{kg}\cdot\text{m}}{\text{s}^2}$ for force.

**4. Prefixes.** For very large or very small values we put a **prefix** in front of the unit: a letter that stands for a power of $10$. They are easiest to see on a number line where the exponent of that power is written below each point. The unit without a prefix (metre, second, gram) is the point labelled “1” at $0$, since $10^0 = 1$. At $1$ there is deca: in Slovenian shops you come across the decagram, $1\,\text{dag} = 10\,\text{g}$.

:::risba premica
opis: A number line of the exponents of powers of 10 from −6 to 6, with a number at every integer. The marked prefixes: µ (micro) at −6, m (milli) at −3, c (centi) at −2, d (deci) at −1, the unit without a prefix at 0, da (deca) at 1, h (hecto) at 2, k (kilo) at 3, M (mega) at 6. Small units are on the left, large ones on the right.
od: -6
do: 6
korak: 1
oznake: 1
točka: -6 | µ
točka: -3 | m
točka: -2 | c
točka: -1 | d
točka: 0 | 1 | modra
točka: 1 | da
točka: 2 | h
točka: 3 | k
točka: 6 | M
:::

Each step to the right means a unit ten times larger. There are six steps between milli and kilo, so a kilometre is $10^6$ times longer than a millimetre. The same number line works for the metre, the gram or the second. Nano ($10^{-9}$) and giga ($10^9$) lie even further to the left and right, so they appear only in the table below.

:::premisli
Find centi and kilo on the number line. How many centimetres are there in one kilometre? Predict it from the distance between them before you calculate.
---
Between $-2$ and $3$ there are five steps, so $1\,\text{km} = 10^5\,\text{cm} = 100\,000\,\text{cm}$. That is why $8\,\text{cm}$ on a $1 : 25\,000$ map equals $200\,000\,\text{cm} = 2\,\text{km}$.
:::

We can also draw the conversion with a map scale as a straight line. The graph below shows how many kilometres in reality each centimetre on the map represents. In the picture the scale is $1 : 25\,000$: at $8\,\text{cm}$ you read off $2\,\text{km}$.

:::risba graf
opis: A graph of the real distance in kilometres against the distance on the map in centimetres. The line passes through the origin. In the app the scale is changed with a slider; the selected scale is 1 : {m} 000. At 8 cm on the map the real distance is {8*m/100} km.
x: 0 .. 10 | 1 | on the map (cm)
y: 0 .. 5 | 1 | in reality (km)
drsnik: m | 20 .. 50 | 5 | 25 | scale in thousands
f: m*x/100 | modra
točka: 8; 8*m/100 | {8*m/100} km | nad levo
podnapis: Scale 1 : {m} 000; 1 cm on the map is {10*m} m in reality
:::

In the app, move the scale slider from $25$ to $50$ (a scale of $1 : 50\,000$). Notice that the line becomes twice as steep: one centimetre now means $500\,\text{m}$ instead of $250\,\text{m}$, so the same $8\,\text{cm}$ means $4\,\text{km}$. A larger second number in the scale means that one centimetre covers more of the landscape. Cartographers call such a scale a “smaller scale”, because everything on the map is smaller.

The same prefixes in a table:

| Prefix | Symbol | Meaning |
|---|---|---|
| giga | $\text{G}$ | $10^9$ |
| mega | $\text{M}$ | $10^6$ |
| kilo | $\text{k}$ | $10^3$ |
| hecto | $\text{h}$ | $10^2$ |
| deca | $\text{da}$ | $10^1$ |
| deci | $\text{d}$ | $10^{-1}$ |
| centi | $\text{c}$ | $10^{-2}$ |
| milli | $\text{m}$ | $10^{-3}$ |
| micro | µ | $10^{-6}$ |
| nano | $\text{n}$ | $10^{-9}$ |

Example: $1\,\text{km} = 10^3\,\text{m} = 1000\,\text{m}$ and $1\,\text{mm} = 10^{-3}\,\text{m} = 0.001\,\text{m}$.

**5. Converting units.** We replace the prefix with the corresponding power of $10$ and calculate. Example: $250\,\text{mm}$ into metres:

$$250\,\text{mm} = 250 \cdot 10^{-3}\,\text{m} = 0.25\,\text{m}$$

For very small or very large results, writing them with a power of ten is shorter: $0.0025\,\text{m} = 2.5 \cdot 10^{-3}\,\text{m}$. You can then replace the power $10^{-3}$ with a prefix: $2.5\,\text{mm}$.

**6. Converting areas and volumes.** Draw a square with side $1\,\text{dm}$ and divide it into small squares with side $1\,\text{cm}$:

:::risba mreža
opis: A square with side 1 dm, divided into 10 rows and 10 columns of small squares with side 1 cm. There are 100 small squares in total, so 1 dm² = 100 cm².
vrstic: 10
stolpcev: 10
spodaj: 1 dm = 10 cm
desno: 1 dm = 10 cm
:::

There are $10$ small squares in each row and $10$ rows, which makes $100$ in total. So $1\,\text{dm}^2 = 100\,\text{cm}^2$, even though $1\,\text{dm}$ is only $10\,\text{cm}$. For a cube with side $1\,\text{dm}$ you stack $10$ such layers on top of each other:

| Cube of $1\,\text{dm}^3$ | Small cubes with side $1\,\text{cm}$ |
|---|---|
| $1$ layer ($10 \cdot 10$) | $100$ |
| $10$ layers | $10 \cdot 100 = 1000$ |

So $1\,\text{dm}^3 = 1000\,\text{cm}^3$: each of the three sides contributes a factor of $10$.

:::premisli
How many $\text{cm}^2$ are there in $1\,\text{m}^2$? Why not $100$?
---
$10\,000\,\text{cm}^2$. A side of $1\,\text{m}$ measures $100\,\text{cm}$, the square has $100$ rows of $100$ small squares each, and $100 \cdot 100 = 10\,000$.
:::

In the simulation “Prefixes and SI base units” below, choose the quantity “area” and the value $1$, and convert from $\text{m}^2$ to $\text{cm}^2$. Notice that each step means a factor of $100$, not $10$.

That is why, with $\text{m}^2$ and $\text{m}^3$, the power must be **applied to the prefix as well**:

$$1\,\text{cm}^2 = (10^{-2}\,\text{m})^2 = 10^{-4}\,\text{m}^2$$

$$1\,\text{cm}^3 = (10^{-2}\,\text{m})^3 = 10^{-6}\,\text{m}^3$$

**7. Converting time.** The larger units of time (minute, hour, day) are not decimal: $1\,\text{min} = 60\,\text{s}$, $1\,\text{h} = 3600\,\text{s}$. The prefixes (ms, µs), however, work for the second just as they do for the metre.

**8. Converting speeds.** We have $1\,\dfrac{\text{km}}{\text{h}} = \dfrac{1000\,\text{m}}{3600\,\text{s}} = \dfrac{1}{3.6}\,\dfrac{\text{m}}{\text{s}}$. So to go from $\text{km/h}$ to $\text{m/s}$ we **divide** by $3.6$, and in the opposite direction we **multiply** by $3.6$.

:::risba graf
opis: A graph of speed in metres per second against speed in kilometres per hour: a line through the origin that rises by 1 m/s for every 3.6 km/h. In the app the speed is changed with a slider; the selected value is {h} km/h, which is {h/3.6} m/s.
x: 0 .. 144 | 36 | speed (km/h)
y: 0 .. 40 | 10 | speed (m/s)
drsnik: h | 36 .. 126 | 18 | 72 | speed in km/h
f: x/3.6 | modra
točka: h; h/3.6 | {h/3.6} m/s | nad levo
podnapis: {h} km/h = {h/3.6} m/s, because 1 km = 1000 m and 1 h = 3600 s
:::

In the picture the selected speed is $72\,\text{km/h}$, which corresponds to $20\,\text{m/s}$. In the app, move the speed slider and watch both numbers: the number in $\text{m/s}$ is always $3.6$ times smaller. At $36\,\text{km/h}$ (half of $72\,\text{km/h}$) the speed in $\text{m/s}$ is also halved: $10\,\text{m/s}$, since the conversion is a proportion.

**9. Compound units.** You convert the numerator and the denominator separately. The density of water is $1\,\text{g/cm}^3$. Since $1\,\text{g} = 10^{-3}\,\text{kg}$ and $1\,\text{cm}^3 = 10^{-6}\,\text{m}^3$, we get

$$1\,\frac{\text{g}}{\text{cm}^3} = \frac{10^{-3}\,\text{kg}}{10^{-6}\,\text{m}^3} = 1000\,\frac{\text{kg}}{\text{m}^3}$$

The number increases even though a kilogram is larger than a gram: this is because a cubic metre is larger than a cubic centimetre by a much bigger factor.

## Rešeni primeri

### Example 1 (easier): prefixes

Convert $4.5\,\text{km}$ into metres and $730\,\text{g}$ into kilograms.

**Podatki:** length $4.5\,\text{km}$, mass $730\,\text{g}$
**Iščemo:** the same length in $\text{m}$ and the same mass in $\text{kg}$

:::formula
$1\,\text{km} = 10^3\,\text{m}$, $1\,\text{g} = 10^{-3}\,\text{kg}$
:::

**Rešitev:**

1. The prefix $\text{k}$ means $10^3$: $4.5\,\text{km} = 4.5 \cdot 10^3\,\text{m} = 4500\,\text{m}$.
2. The base unit of mass is the kilogram. Since $1\,\text{g} = 10^{-3}\,\text{kg}$, we have $730\,\text{g} = 730 \cdot 10^{-3}\,\text{kg} = 0.73\,\text{kg}$.
3. Let us check that this makes sense: a kilometre is much more than a metre, so the number in metres must be larger. A gram is less than a kilogram, so the number in kilograms must be smaller. ✓
4. Answer: $4.5\,\text{km} = 4500\,\text{m}$ and $730\,\text{g} = 0.73\,\text{kg}$.

### Example 2: area and volume

Convert $350\,\text{cm}^2$ into $\text{m}^2$ and $2.5\,\text{L}$ into $\text{m}^3$.

**Podatki:** area $350\,\text{cm}^2$, volume $2.5\,\text{L}$
**Iščemo:** the same area in $\text{m}^2$ and the same volume in $\text{m}^3$

:::formula
$1\,\text{cm}^2 = (10^{-2}\,\text{m})^2 = 10^{-4}\,\text{m}^2$, $1\,\text{L} = 1\,\text{dm}^3 = (10^{-1}\,\text{m})^3 = 10^{-3}\,\text{m}^3$
:::

**Rešitev:**

1. For the area: the unit is squared, so the factor $10^{-2}$ applies to each of the two sides: $(10^{-2})^2 = 10^{-4}$. So $350\,\text{cm}^2 = 350 \cdot 10^{-4}\,\text{m}^2 = 0.035\,\text{m}^2$.
2. For the volume we know that $1\,\text{L} = 1\,\text{dm}^3$. Since $1\,\text{dm} = 10^{-1}\,\text{m}$, we have $1\,\text{dm}^3 = (10^{-1}\,\text{m})^3 = 10^{-3}\,\text{m}^3$.
3. So $2.5\,\text{L} = 2.5 \cdot 10^{-3}\,\text{m}^3 = 0.0025\,\text{m}^3$. The form $2.5 \cdot 10^{-3}\,\text{m}^3$ is shorter and there is less chance of leaving out a zero.
4. Answer: $350\,\text{cm}^2 = 0.035\,\text{m}^2$ and $2.5\,\text{L} = 0.0025\,\text{m}^3$.

### Example 3 (harder): two seconds on the motorway

On Slovenian motorways the speed limit is $130\,\text{km/h}$. A driver travelling at this speed looks at a phone for $2\,\text{s}$. How many metres does the car travel without the driver watching the road? How many minutes does it take to drive along a $195\,\text{km}$ motorway at this speed?

**Podatki:** $v = 130\,\dfrac{\text{km}}{\text{h}}$, duration of the glance $t_1 = 2\,\text{s}$, length of the journey $s_2 = 195\,\text{km}$
**Iščemo:** the distance $s_1$ in metres and the driving time $t_2$ in minutes

:::formula
$1\,\dfrac{\text{km}}{\text{h}} = \dfrac{1000\,\text{m}}{3600\,\text{s}}$, $s = v \cdot t$, $t = \dfrac{s}{v}$, $1\,\text{h} = 60\,\text{min}$
:::

**Rešitev:**

1. The duration of the glance is in seconds, so we convert the speed into $\text{m/s}$ (we divide by $3.6$): $v = 130 : 3.6\,\dfrac{\text{m}}{\text{s}} \approx 36.1\,\dfrac{\text{m}}{\text{s}}$.
2. Distance is speed times time (from primary school): $s_1 = v \cdot t_1 = 130 \cdot 2 : 3.6\,\text{m} \approx 72.2\,\text{m}$. We calculate with the unrounded quotient and round the result to a whole metre: approximately $72\,\text{m}$.
3. The units cancel: $\dfrac{\text{m}}{\text{s}} \cdot \text{s} = \text{m}$. That is almost three lengths of a $25$-metre swimming pool. ✓
4. For the long journey we stay with $\text{km}$ and $\text{h}$, because the data are already in these units: $t_2 = \dfrac{s_2}{v} = \dfrac{195\,\text{km}}{130\,\text{km/h}} = 1.5\,\text{h}$.
5. An hour has $60$ minutes, not $100$: $1.5\,\text{h} = 1.5 \cdot 60\,\text{min} = 90\,\text{min}$.
6. Answer: in two seconds the car travels approximately $72\,\text{m}$ blind, and the drive of $195\,\text{km}$ takes $90\,\text{min}$.

### Example 4 – now you: a map

On a hiking map with a scale of $1 : 50\,000$ the distance between two mountain huts is $6.4\,\text{cm}$. What is the real distance in kilometres?

**Podatki:** distance on the map $s_z = 6.4\,\text{cm}$, scale $1 : 50\,000$
**Iščemo:** the distance in reality $s_n$ in $\text{km}$

:::formula
$s_n = 50\,000 \cdot s_z$, then $1\,\text{cm} = 10^{-2}\,\text{m}$ and $1\,\text{m} = 10^{-3}\,\text{km}$
:::

**Rešitev:**

1. The scale tells us that everything in reality is $50\,000$ times larger: $s_n = 50\,000 \cdot 6.4\,\text{cm} = 320\,000\,\text{cm}$.
2. Such a large number in centimetres is hard to grasp, so convert it first into metres and then into kilometres.

:::premisli
How many metres and how many kilometres is $320\,000\,\text{cm}$?
---
$320\,000 \cdot 10^{-2}\,\text{m} = 3200\,\text{m}$ and $3200 \cdot 10^{-3}\,\text{km} = 3.2\,\text{km}$. The huts are $3.2\,\text{km}$ apart.
:::

## Pogoste napake

- **Gram instead of kilogram.** “Kilo is a prefix, so the base unit is the gram.” Mass is an exception: the SI base unit is already the kilogram. Correct: put the mass into formulas in $\text{kg}$, e.g. $730\,\text{g} = 0.73\,\text{kg}$.
- **Wrong direction of conversion.** “Kilo is $1000$, so $500\,\text{m}$ times $1000$ gives kilometres.” That way you get $500\,000\,\text{km}$, which is absurd. A larger unit means fewer units, so the number must be smaller: $500\,\text{m} = 0.5\,\text{km}$. The same goes for speed: from $\text{km/h}$ to $\text{m/s}$ we divide by $3.6$, we do not multiply.
- **Areas and volumes treated like lengths.** “Centi is $10^{-2}$, so $1\,\text{cm}^2 = 10^{-2}\,\text{m}^2$.” A square has two sides and you must convert both, as the grid above shows. Correct: $(10^{-2})^2 = 10^{-4}$, so $1\,\text{cm}^2 = 10^{-4}\,\text{m}^2$.
- **Converting time with $100$.** “$1.5\,\text{h}$ is $150\,\text{min}$.” An hour does not have $100$ minutes but $60$; minutes and hours are not decimal. Correct: $1.5 \cdot 60 = 90\,\text{min}$.
- **Mixing up $\text{m}$ and $\text{M}$.** “$5\,\text{Mm}$ is five millimetres.” The capital letter $\text{M}$ means mega ($10^6$), the small letter $\text{m}$ means milli ($10^{-3}$). So with prefixes always pay attention to capital and small letters.

## Povzetek

- A physical quantity is the product of a numerical value and a unit.
- SI is the International System of Units; the base units are the metre, kilogram, second, ampere, kelvin, mole and candela.
- We build derived units from the base units (e.g. $\dfrac{\text{m}}{\text{s}}$, $\text{m}^3$, $\dfrac{\text{kg}}{\text{m}^3}$).
- Prefixes stand for powers of $10$: $\text{k} = 10^3$, $\text{c} = 10^{-2}$, $\text{m} = 10^{-3}$, µ $= 10^{-6}$ etc.
- For areas and volumes we raise the power of the prefix to the corresponding power ($\text{cm}^2 \to 10^{-4}$, $\text{cm}^3 \to 10^{-6}$).
- From $\text{km/h}$ to $\text{m/s}$ we divide by $3.6$.
- Before calculating, convert the quantities into consistent units; SI base units are the safest choice.

## Drugače: Z analogijo

Converting units is like changing money on a trip. For $1$ euro you get $100$ cents. You have the same amount of money but a hundred times more coins, because a cent is a smaller unit. When you change the cents back into euros, you get fewer pieces, but the value stays the same.

It is the same with length: you exchange $1\,\text{km}$ for $1000\,\text{m}$. The prefix is the “exchange rate”: $\text{k}$ means a rate of $1000$, $\text{c}$ a rate of $\dfrac{1}{100}$. The distance does not change; only the number of “coins” (units) that make it up changes.

With area, however, you exchange twice in a row, once for each side. That is why the rate between $\text{m}^2$ and $\text{cm}^2$ is $100 \cdot 100 = 10\,000$.

The analogy has a limit: between the euro and the cent the rate is constant, but with foreign currencies (euro to Swiss franc) it changes every day. Prefixes are always constant, like the euro and the cent, and the same everywhere.

## Drugače: Iz vsakdanjega življenja

You meet units all day long:

- Milk in a shop: $1\,\text{L}$ is $1\,\text{dm}^3$, that is $0.001\,\text{m}^3$.
- The world record in the $100\,\text{m}$ sprint: Usain Bolt ran it in $9.58\,\text{s}$ in Berlin in 2009. His average speed is $100 : 9.58 \approx 10.44\,\dfrac{\text{m}}{\text{s}}$, which is $10.44 \cdot 3.6 \approx 37.6\,\dfrac{\text{km}}{\text{h}}$. Faster than a cyclist in town.
- A memory card is labelled $64\,\text{GB}$. The prefix $\text{G}$ (giga) means $10^9$, so $64 \cdot 10^9$ bytes.

An example from the kitchen: a recipe calls for $250\,\text{g}$ of flour. In SI this is $0.25\,\text{kg}$. Kitchen scales show grams because they are handier for everyday use, but in physics formulas we use the kilogram.

## Drugače: Bolj natančno

**Why does writing “number times unit” make sense?** A unit behaves like an algebraic factor. That is why we can calculate with it as with a variable. For example, conversion by multiplying by “one”: since $1\,\text{km} = 1000\,\text{m}$, we have

$$\frac{1000\,\text{m}}{1\,\text{km}} = 1.$$

Multiplying by one does not change the value, but it does change the unit:

$$4.5\,\text{km} \cdot \frac{1000\,\text{m}}{1\,\text{km}} = 4500\,\text{m}.$$

The unit $\text{km}$ cancels and $\text{m}$ remains.

**Dimensional analysis.** Both sides of an equation must have the same unit. If $s = v \cdot t$, the right-hand side is $\dfrac{\text{m}}{\text{s}} \cdot \text{s} = \text{m}$, which matches the left. If in a derivation you get different units on the two sides, you have made a mistake. In this way you can check a formula even before you put in the numbers.

**Why does area involve a square?** If we multiply each side of a square by $k$, the area is multiplied by $k^2$. So from $1\,\text{cm} = 10^{-2}\,\text{m}$ it follows that $1\,\text{cm}^2 = (10^{-2})^2\,\text{m}^2 = 10^{-4}\,\text{m}^2$.

## Preveri se

? A road sign says $50\,\text{km/h}$. What is the unit in this expression?
- $50$
~ That is the numerical value. Without a unit it does not tell you whether it means kilometres per hour or metres per second.
- speed
~ Speed is the name of the quantity, not a unit.
- $\text{km}$
~ The kilometre is a unit of length. Speed needs length per time, so kilometres per hour.
+ $\text{km/h}$
> $v = 50\,\text{km/h} = 50 \cdot \text{km/h}$: the numerical value is $50$, the unit is the kilometre per hour.

? The GPS satellites that show you the way on your phone orbit approximately $20\,\text{Mm}$ above the Earth. How much is that in kilometres?
- $0.00002\,\text{km}$
~ You read $\text{Mm}$ as millimetres. The capital letter $\text{M}$ is mega ($10^6$); a small $\text{m}$ would be milli.
- $20\,\text{km}$
~ You mixed up mega and kilo. Mega is $10^6$, kilo only $10^3$.
+ $20\,000\,\text{km}$
- $20\,000\,000\,\text{km}$
~ That is the number of metres: $20 \cdot 10^6\,\text{m}$. To get kilometres you still have to divide by $1000$.
> $20\,\text{Mm} = 20 \cdot 10^6\,\text{m} = 20\,000\,000\,\text{m} = 20\,000\,\text{km}$. On the number line there are three steps between M ($6$) and k ($3$), so the factor is $10^3$.

? A hiking rucksack has a mass of $6500\,\text{g}$. What mass do you put into a physics formula, in the SI base unit?
= 6.5 kg | 0.01
~ 6500 | That is the mass in grams. The SI base unit of mass is the kilogram, not the gram.
~ 6500000 | Wrong direction: the kilogram is a larger unit, so the number must be smaller, not larger.
~ 65 | You used the factor $10^{-2}$ (centi). Kilo means $10^3$, so you divide by $1000$.
> $6500\,\text{g} = 6500 \cdot 10^{-3}\,\text{kg} = 6.5\,\text{kg}$.

? Four hikers say how far they still are from the hut: Ana $0.2\,\text{km}$, Bor $1500\,\text{cm}$, Cene $30\,\text{m}$, Dana $4000\,\text{mm}$. Put them in order from the nearest to the furthest.
1. Dana ($4000\,\text{mm}$)
2. Bor ($1500\,\text{cm}$)
3. Cene ($30\,\text{m}$)
4. Ana ($0.2\,\text{km}$)
> In metres: Dana $4000 \cdot 10^{-3} = 4\,\text{m}$, Bor $1500 \cdot 10^{-2} = 15\,\text{m}$, Cene $30\,\text{m}$, Ana $0.2 \cdot 1000 = 200\,\text{m}$. Anyone who compares only the numbers without units gets exactly the reverse order.

? A bus ride on a school trip takes $2.25\,\text{h}$. How many minutes is that?
= 135 min | 0.5
~ 225 | You converted with $100$, as if an hour had $100$ minutes. An hour has $60$ minutes.
~ 8100 | That is the number of seconds: $2.25 \cdot 3600$. The question asks for minutes.
~ 0.0375 | You divided by $60$. A minute is a smaller unit than an hour, so the number must be larger.
> $2.25\,\text{h} = 2.25 \cdot 60\,\text{min} = 135\,\text{min}$, that is $2\,\text{h}$ and $15\,\text{min}$.

? How many $\text{m}^2$ is $500\,\text{cm}^2$?
= 0.05 m² | 0.001
~ 5 | You used the factor $10^{-2}$ as for length. For area both sides are converted: $10^{-4}$.
~ 5000000 | Wrong direction: $\text{m}^2$ is a larger unit, so the number must be smaller than $500$.
~ 0.5 | That is the factor $10^{-3}$, which applies to milli for length. For $\text{cm}^2$ the factor is $10^{-4}$.
> $1\,\text{cm}^2 = 10^{-4}\,\text{m}^2$, so $500 \cdot 10^{-4} = 0.05\,\text{m}^2$.

? The graph shows the conversion of speed from $\text{km/h}$ to $\text{m/s}$. Read from the graph how many $\text{m/s}$ correspond to the speed $54\,\text{km/h}$, at which a bus travels between two villages.
:::risba graf
opis: A line through the origin: on the horizontal axis the speed in km/h from 0 to 90 with marks every 18, on the vertical axis the speed in m/s from 0 to 25 with marks every 5. Point A is on the line.
x: 0 .. 90 | 18 | speed (km/h)
y: 0 .. 25 | 5 | speed (m/s)
f: x/3.6 | modra
točka: 54; 15 | A | nad levo
:::
= 15 m/s | 0.5
~ 194 | You multiplied by $3.6$. On the graph the number at $54\,\text{km/h}$ is much smaller: $\text{m/s}$ is a larger unit.
~ 5.4 | You divided by $10$. An hour has $3600\,\text{s}$, a kilometre $1000\,\text{m}$, so the factor is $3.6$.
> Point A lies at $54\,\text{km/h}$ and $15\,\text{m/s}$. The calculation confirms it: $54 : 3.6 = 15$.

? On a hiking map with a scale of $1 : 25\,000$ the path to the hut is $12\,\text{cm}$ long. What happens if you measure the same path on a map with a scale of $1 : 50\,000$?
+ On the map it measures $6\,\text{cm}$; the path in reality is still $3\,\text{km}$.
- On the map it measures $24\,\text{cm}$, because the scale is larger.
~ The scale $1 : 50\,000$ is actually smaller: only the second number is larger. One centimetre covers more of the landscape, so the same path is shorter on the map.
- On the map it measures $12\,\text{cm}$, and the path in reality $6\,\text{km}$.
~ The path in reality does not change when you switch maps. Only the number of centimetres that represent it changes.
- On the map it measures $6\,\text{cm}$; the path in reality is $30\,\text{km}$.
~ You divided $300\,000\,\text{cm}$ by $10^4$. To get kilometres you need $10^5$: $1\,\text{km} = 100\,000\,\text{cm}$.
> In reality the path is $12 \cdot 25\,000 = 300\,000\,\text{cm} = 3\,\text{km}$. On the $1 : 50\,000$ map it is $300\,000 : 50\,000 = 6\,\text{cm}$.

<<RACUN
enote: 4.5*km | 4500*m
enote: 730*g | 0.73*kg
enote: 350*cm^2 | 0.035*m^2
enote: 2.5*L | 0.0025*m^3
vrednost: 195/130 | 1.5
vrednost: 1.5*60 | 90
enote: 20000000*m | 20000*km
enote: 6500*g | 6.5*kg
enote: 320000*cm | 3.2*km
enote: 500*cm^2 | 0.05*m^2
enote: 54*km/h | 15*m/s
enote: 72*km/h | 20*m/s
enote: 300000*cm | 3*km
vrednost: 300000/50000 | 6
vrednost: 8*50000/100000 | 4
enote: 1*g/cm^3 | 1000*kg/m^3
enote: 0.0025*m | 2.5*mm
vrednost: 130*2/3.6 | 72.22
vrednost: 2.25*60 | 135
vrednost: 2.25*3600 | 8100
>>

:::simboli
l | length | | m |
m | mass | | kg |
s | distance | s = v \cdot t | m
v | speed | | m/s | $1\,\mathrm{m/s} = 3.6\,\mathrm{km/h}$
t | time | t = \dfrac{s}{v} | s
s_n | distance in reality | | km | the second number of the scale times $s_z$
s_z | distance on the map | | cm |
:::
