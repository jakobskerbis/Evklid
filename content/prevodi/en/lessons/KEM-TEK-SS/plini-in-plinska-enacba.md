---
izvirnik: 2933ff4571d3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a muggy summer day runners say that the air is “heavy”. A chemist would give them a surprising answer: a litre of humid air has a **smaller** mass than a litre of dry air at the same temperature and pressure. So water in the air makes it lighter.

It sounds wrong, because we all know water as a heavy liquid. The key lies in how gases behave. In a gas the molecules are far apart, so the space that a gas takes up hardly depends on the size of the molecules, but on their **number**. Once you understand this, you can calculate the pressure in a bicycle tyre, the dangerous depth for a diver, and also why muggy air is lighter. In competitions, gases are almost always part of a stoichiometry problem.

## Razlaga

**1. One mole of any gas takes up the same space.** At $0\,\mathrm{°C}$ and a pressure of $101.3\,\mathrm{kPa}$ we weigh one mole of each of three gases:

| gas | mass of 1 mol | volume |
|---|---|---|
| hydrogen $\mathrm{H_2}$ | $2.0\,\mathrm{g}$ | $22.4\,\mathrm{L}$ |
| nitrogen $\mathrm{N_2}$ | $28.0\,\mathrm{g}$ | $22.4\,\mathrm{L}$ |
| carbon dioxide $\mathrm{CO_2}$ | $44.0\,\mathrm{g}$ | $22.4\,\mathrm{L}$ |

The masses differ by a factor of more than twenty, but the volumes are the same. This is **Avogadro's law**: equal volumes of gases at the same temperature and pressure contain the same number of particles. The volume of one mole is the **molar volume** $V_m$. At $0\,\mathrm{°C}$ and $101.3\,\mathrm{kPa}$ (what Slovenian textbooks call normal conditions) it is $22.4\,\mathrm{L/mol}$, which is roughly the volume of three basketballs. At $25\,\mathrm{°C}$ and the same pressure it is $24.5\,\mathrm{L/mol}$.

$$V_m = \frac{V}{n}$$

**2. Temperature: why kelvins.** The graph shows how, at a constant pressure of $101.3\,\mathrm{kPa}$, the volume of one mole of gas changes with temperature:

:::risba graf
opis: The volume of one mole of gas at a pressure of 101.3 kPa as a function of temperature in degrees Celsius. The line passes through the points 0 °C and 22.4 L, 25 °C and 24.5 L, and 100 °C and 30.6 L. Extended as a dashed line, it crosses the horizontal axis at −273 °C.
x: -300 .. 100 | 50 | t v °C
y: 0 .. 35 | 5 | V v L
črta: -273; 0 -> -150; 10,1 | črtkano
črta: -150; 10,1 -> 100; 30,6 | modra
točka: 0; 22,4 | 22,4 L | levo
točka: 100; 30,6 | 30,6 L | levo
točka: -273; 0 | −273 °C | nad desno
:::

The points lie on a straight line. If we extend it (the dashed part), the volume reaches zero at $-273.15\,\mathrm{°C}$. There is no lower temperature. That is why in the gas laws we measure temperature from this point, in **kelvins**: $T = t + 273.15$. A temperature measured in this way is called the **thermodynamic temperature**. In kelvins the volume is directly proportional to the temperature.

:::premisli
You cool a balloon at constant pressure from $20\,\mathrm{°C}$ to $0\,\mathrm{°C}$. What would you predict for its volume if you used degrees Celsius instead of kelvins? Why is this nonsense?
---
The temperature would fall to zero, so the volume would also have to fall to zero: the balloon would disappear. In reality the volume decreases by only about $7\,\%$, because the thermodynamic temperature changes from $293.15\,\mathrm{K}$ to $273.15\,\mathrm{K}$. The Celsius zero was chosen from the freezing point of water and has no special meaning for gases.
:::

**3. The ideal gas equation.** From experiments we know: more gas means a larger volume, a higher temperature a larger volume, a higher pressure a smaller one. All of this is combined in the **ideal gas equation**

$$pV = nRT$$

where $R = 8.314\,\mathrm{\dfrac{kPa \cdot L}{mol \cdot K}}$ is the gas constant. If you substitute the pressure in kilopascals and the volume in litres, the units match. The molar volume also follows from it: at $273.15\,\mathrm{K}$ and $101.3\,\mathrm{kPa}$ it is $\frac{RT}{p} \approx 22.4\,\mathrm{L/mol}$.

When the amount of gas does not change (a closed ball, a tyre), $\frac{pV}{T}$ is constant, since it is equal to $nR$. For the initial (1) and final (2) state,

$$\frac{p_1 V_1}{T_1} = \frac{p_2 V_2}{T_2}$$

In the simulation below (“Gas equation”), keep the volume constant and double the temperature in kelvins (the volume there is in $\mathrm{dm^3}$, which is the same as a litre). Watch the number of times the particles hit the wall, and the pressure: both increase, the pressure exactly to double.

**4. The density of a gas.** If you substitute $n = \frac{m}{M}$ into $pV = nRT$ and solve for $\frac{m}{V}$, you get the density:

$$\rho = \frac{pM}{RT}$$

At the same temperature and pressure, a litre of gas is heavier the greater the molar mass of its molecules. That is why a helium balloon floats, while a balloon with $\mathrm{CO_2}$ falls to the ground.

**5. Mixtures of gases.** Air is a mixture. Each gas in the mixture behaves as if it were alone in the container: it hits the walls and contributes its **partial pressure** $p_i$. The partial pressures add up to the total pressure (Dalton's law). For air at a pressure of $100\,\mathrm{kPa}$:

:::risba stolpci
opis: Partial pressures in air at a total pressure of 100 kPa. Nitrogen 78 kPa, oxygen 21 kPa, argon 1 kPa.
stolpec: N_2 | 78
stolpec: O_2 | 21
stolpec: Ar | 1
os: partial pressure in kPa
korak: 10
:::

The partial pressure is proportional to the number of molecules, that is, to the **mole fraction** $x_i = \frac{n_i}{n}$:

$$p_i = x_i \, p$$

A mixture has an **average molar mass** $\bar{M} = x_1 M_1 + x_2 M_2 + \ldots$. For air it is approximately $29\,\mathrm{g/mol}$.

:::premisli
In a litre of dry air we replace some of the nitrogen and oxygen molecules with water molecules, while the temperature and pressure stay the same. What happens to the number of molecules in the litre, and what happens to the mass of the litre?
---
The number of molecules stays the same (Avogadro's law). Water has a molar mass of $18\,\mathrm{g/mol}$, nitrogen $28\,\mathrm{g/mol}$ and oxygen $32\,\mathrm{g/mol}$. Lighter molecules replace heavier ones, so the average molar mass and the mass of the litre fall. This is the answer to the puzzle from the beginning.
:::

**6. In competitions: units and volume ratios.** Convert the temperature to kelvins straight away. Write the pressure and volume in kPa and L. For mixtures, calculate with mole fractions, not mass fractions. Because under the same conditions the volume of a gas is proportional to its amount (Avogadro's law), in reactions between gases the ratio of the volumes is equal to the ratio of the coefficients: $1\,\mathrm{L}$ of nitrogen and $3\,\mathrm{L}$ of hydrogen give $2\,\mathrm{L}$ of ammonia. This lets you find the limiting reactant directly from the volumes.

## Rešeni primeri

### Example 1: a cartridge for a tyre

In a race cyclists carry a cartridge with $16.0\,\mathrm{g}$ of carbon dioxide. What volume would this gas take up at $25\,\mathrm{°C}$ and $101.3\,\mathrm{kPa}$?

**Podatki:** $m = 16.0\,\mathrm{g}$; $M(\mathrm{CO_2}) = 44.01\,\mathrm{g/mol}$; $t = 25\,\mathrm{°C}$; $p = 101.3\,\mathrm{kPa}$, so $V_m = 24.5\,\mathrm{L/mol}$
**Iščemo:** the volume $V$

:::formula
$n = \dfrac{m}{M}$, then $V = n \cdot V_m$
:::

**Rešitev:**

1. Amount of substance: $\dfrac{16.0}{44.01} \approx 0.3636$, so $n \approx 0.3636\,\mathrm{mol}$.
2. At $25\,\mathrm{°C}$ we have $V_m = 24.5\,\mathrm{L/mol}$, not $22.4\,\mathrm{L/mol}$: $0.3636 \cdot 24.5 \approx 8.91$.
3. Answer: the gas would take up $8.91\,\mathrm{L}$, more than the volume of a basketball.

### Example 2: the pressure in a tyre

A cyclist releases all the gas from the cartridge in Example 1 into an empty inner tube with a volume of $1.10\,\mathrm{L}$. The temperature is $15\,\mathrm{°C}$. There was no air in the inner tube. What is the pressure in it?

**Podatki:** $n = 0.3636\,\mathrm{mol}$; $V = 1.10\,\mathrm{L}$; $t = 15\,\mathrm{°C}$; $R = 8.314\,\mathrm{kPa \cdot L/(mol \cdot K)}$
**Iščemo:** the pressure $p$

:::formula
$p = \dfrac{nRT}{V}$
:::

**Rešitev:**

1. The temperature in kelvins: $15 + 273.15 = 288.15$, so $T = 288.15\,\mathrm{K}$.
2. We substitute: $\dfrac{0.3636 \cdot 8.314 \cdot 288.15}{1.10} \approx 792$.
3. Units: $\mathrm{mol} \cdot \frac{\mathrm{kPa \cdot L}}{\mathrm{mol \cdot K}} \cdot \mathrm{K} / \mathrm{L}$ gives kPa.
4. Answer: the pressure in the inner tube is $792\,\mathrm{kPa}$, which is about eight times the outside air pressure and suits a road bike.

### Example 3: diving with nitrox (from pressure back to depth)

A diver breathes nitrox, a mixture of oxygen and nitrogen with a mole fraction of oxygen of $0.32$. The partial pressure of oxygen must not exceed $140\,\mathrm{kPa}$, because oxygen then becomes toxic. The pressure in the sea is $p = 100\,\mathrm{kPa} + h \cdot 10\,\mathrm{kPa/m}$, where $h$ is the depth. What is the partial pressure of oxygen at a depth of $30\,\mathrm{m}$, and how deep may the diver go?

**Podatki:** $x(\mathrm{O_2}) = 0.32$; $p_\mathrm{max}(\mathrm{O_2}) = 140\,\mathrm{kPa}$; $p = 100\,\mathrm{kPa} + h \cdot 10\,\mathrm{kPa/m}$; first depth $30\,\mathrm{m}$
**Iščemo:** the partial pressure of oxygen at $30\,\mathrm{m}$ and the greatest depth $h$

:::formula
$p_i = x_i \, p$
:::

**Rešitev:**

1. At $30\,\mathrm{m}$ the total pressure is $100 + 30 \cdot 10 = 400$, so $400\,\mathrm{kPa}$.
2. The partial pressure of oxygen: $0.32 \cdot 400 = 128$, so $128\,\mathrm{kPa}$. This is still below the limit.
3. We work backwards: the total pressure at which oxygen reaches the limit is $\dfrac{140}{0.32} = 437.5$, so $437.5\,\mathrm{kPa}$.
4. Depth: $\dfrac{437.5 - 100}{10} = 33.75$, so $33.75\,\mathrm{m}$.
5. Answer: at $30\,\mathrm{m}$ the partial pressure of oxygen is $128\,\mathrm{kPa}$; the diver must not go deeper than about $33\,\mathrm{m}$ (we round down because this is a safety limit).

### Example 4: your turn – is muggy air really lighter?

On a hot day the temperature is $30\,\mathrm{°C}$ and the pressure $101.3\,\mathrm{kPa}$. In the humid air the mole fraction of water is $0.030$, the rest is dry air. Compare the densities of dry and humid air.

**Podatki:** $t = 30\,\mathrm{°C}$; $p = 101.3\,\mathrm{kPa}$; $x(\mathrm{H_2O}) = 0.030$; $M(\text{dry air}) = 28.96\,\mathrm{g/mol}$; $M(\mathrm{H_2O}) = 18.02\,\mathrm{g/mol}$; $R = 8.314\,\mathrm{kPa \cdot L/(mol \cdot K)}$
**Iščemo:** the densities of dry and humid air

:::formula
$\bar{M} = x_1 M_1 + x_2 M_2$, then $\rho = \dfrac{pM}{RT}$
:::

**Rešitev:**

1. $T = 30 + 273.15 = 303.15$, so $T = 303.15\,\mathrm{K}$.
2. The mole fraction of dry air is $1 - 0.030 = 0.970$. The average molar mass of humid air: $0.970 \cdot 28.96 + 0.030 \cdot 18.02 \approx 28.63$, so $\bar{M} \approx 28.63\,\mathrm{g/mol}$.
3. Calculate both densities yourself, then check:

:::premisli
What are the densities of dry and humid air in $\mathrm{g/L}$?
---
Dry air: $\rho = \dfrac{101.3 \cdot 28.96}{8.314 \cdot 303.15} \approx 1.164$, so $1.164\,\mathrm{g/L}$. Humid air: $\rho = \dfrac{101.3 \cdot 28.63}{8.314 \cdot 303.15} \approx 1.151$, so $1.151\,\mathrm{g/L}$. Humid air is about $1\,\%$ lighter, because lighter water molecules replace heavier nitrogen and oxygen molecules.
:::

## Pogoste napake

- **Degrees Celsius in the equation.** Anyone who substitutes $20$ instead of $293.15$ gets an amount of substance that is almost fifteen times too large. Correct: in the gas laws $T$ is always in kelvins.
- **$22.4\,\mathrm{L/mol}$ everywhere.** This value holds at $0\,\mathrm{°C}$ and $101.3\,\mathrm{kPa}$ and only for gases, not for liquid water. Under other conditions use $pV = nRT$ or $V_m = \frac{RT}{p}$.
- **Gauge pressure instead of pressure.** The gauge on a pump shows how much greater the pressure is than the outside pressure. The equation needs the absolute pressure: add the gauge pressure to the outside pressure.
- **Mixed units.** With $R = 8.314$ and kPa the volume must be in litres, with pascals in cubic metres. Pa and L together give a result that is wrong by a factor of a thousand.
- **Mass fraction instead of mole fraction.** The partial pressure is proportional to the number of molecules, not to the mass. In a mixture with equal masses of hydrogen and oxygen, hydrogen has a partial pressure sixteen times greater.

## Povzetek

- At equal $T$ and $p$, equal volumes of gases contain equal numbers of particles. The molar volume is $22.4\,\mathrm{L/mol}$ at $0\,\mathrm{°C}$ and $101.3\,\mathrm{kPa}$, and $24.5\,\mathrm{L/mol}$ at $25\,\mathrm{°C}$.
- The ideal gas equation $pV = nRT$, $R = 8.314\,\mathrm{kPa \cdot L/(mol \cdot K)}$; $T$ in kelvins, $p$ absolute.
- For a constant amount of gas, $\frac{p_1 V_1}{T_1} = \frac{p_2 V_2}{T_2}$.
- The density of a gas $\rho = \frac{pM}{RT}$ increases with molar mass.
- In a mixture the partial pressure is $p_i = x_i\,p$, and the partial pressures add up to the total pressure; the average molar mass is $\bar{M} = \sum x_i M_i$.

## Drugače: Z analogijo

Imagine a sports hall in which players keep throwing balls at the walls. Pressure is how often and how hard the balls hit the walls.

- More players in the same sports hall means more hits: larger $n$, larger $p$.
- Players who have warmed up throw faster: higher $T$, larger $p$.
- If you move the same players to a smaller hall, they hit the walls more often: smaller $V$, larger $p$.

There are two teams in the hall. Each team contributes its own hits regardless of the other: this is its partial pressure. A team with twice as many players contributes twice as many hits, no matter how heavy its players are.

## Drugače: Iz vsakdanjega življenja

- You inflate a football in a warm hall and take it out to a winter pitch. When it cools, it is softer, although not a single particle has escaped from it: at a smaller $T$, $p$ is smaller.
- A bag of crisps sealed in the valley swells up at a mountain hut. The outside pressure is lower, but the gas in the bag still has the same amount of substance.
- A diving cylinder contains air or nitrox at high pressure. At depth the partial pressure of oxygen is greater than at the surface, so each mixture has its own maximum depth.

## Preveri se

? A diver reads on the screen of a dive computer: “partial pressure of oxygen $128\,\mathrm{kPa}$”. What does this mean?
- The pressure of the pure oxygen in the cylinder before it was mixed with nitrogen.
~ Partial pressure describes the oxygen in the mixture that the diver is breathing right now, not the oxygen before mixing.
+ The pressure that the oxygen from the mixture would have if, at the same temperature, it were alone in the whole volume.
- The mass fraction of oxygen in the mixture, expressed in kilopascals.
~ A fraction does not have a unit of pressure. The partial pressure is proportional to the mole fraction, not the mass fraction.
> Each gas in a mixture contributes its share to the total pressure: $p(\mathrm{O_2}) = x(\mathrm{O_2}) \cdot p$, here $0.32 \cdot 400\,\mathrm{kPa}$.

? We fill balloons with $10\,\mathrm{g}$ of gas each at the same temperature and pressure. Put them in order from the largest to the smallest volume. Molar masses: $\mathrm{H_2}$ 2, $\mathrm{He}$ 4, $\mathrm{CH_4}$ 16, $\mathrm{N_2}$ 28, $\mathrm{CO_2}$ $44\,\mathrm{g/mol}$.
1. hydrogen $\mathrm{H_2}$
2. helium $\mathrm{He}$
3. methane $\mathrm{CH_4}$
4. nitrogen $\mathrm{N_2}$
5. carbon dioxide $\mathrm{CO_2}$
> The volume is proportional to the amount of substance $n = \frac{m}{M}$. For equal masses, the gas with the smallest molar mass has the most moles: $10\,\mathrm{g}$ of hydrogen is $5\,\mathrm{mol}$, while $10\,\mathrm{g}$ of $\mathrm{CO_2}$ is only $0.23\,\mathrm{mol}$.

? What happens to the pressure in a closed cylinder if we heat it from $10\,\mathrm{°C}$ to $20\,\mathrm{°C}$?
- It doubles, because the temperature has doubled.
~ Only the number in degrees Celsius has doubled. The thermodynamic temperature has increased from $283.15\,\mathrm{K}$ to $293.15\,\mathrm{K}$.
+ It increases by about $3.5\,\%$.
- It stays the same, because the volume of the cylinder does not change.
~ At constant volume the pressure is proportional to the temperature in kelvins, so it increases with it.
> At constant $n$ and $V$, $\frac{p_2}{p_1} = \frac{T_2}{T_1} = \frac{293.15}{283.15} \approx 1.035$.

? The bars show the partial pressures of the gases in a cylinder. What is the mole fraction of oxygen?
:::risba stolpci
opis: Partial pressures in a cylinder. Oxygen 60 kPa, nitrogen 150 kPa, helium 90 kPa.
stolpec: O_2 | 60
stolpec: N_2 | 150
stolpec: He | 90
os: partial pressure in kPa
korak: 30
:::
= 0.20 | 0.005
~ 0.40 | You divided the partial pressure of oxygen only by that of nitrogen. You have to divide by the total pressure of all three gases.
~ 0.25 | You divided oxygen by the sum of the other two gases. Oxygen itself is also part of the total pressure.
> The total pressure is $60 + 150 + 90 = 300\,\mathrm{kPa}$, so $x(\mathrm{O_2}) = \frac{60}{300} = 0.20$.

? A football has a volume of $5.6\,\mathrm{L}$, the absolute pressure in it is $180\,\mathrm{kPa}$ and the temperature is $20\,\mathrm{°C}$. How many moles of air are there in the ball?
= 0.414 mol | 0.005
~ 6.06 | You substituted the temperature in degrees Celsius. In the gas equation $T = 293.15\,\mathrm{K}$.
~ 0.181 | You used the gauge pressure ($180 - 101.3$). The given value is already the absolute pressure.
~ 0.25 | You divided the volume by $22.4\,\mathrm{L/mol}$, which holds only at $0\,\mathrm{°C}$ and $101.3\,\mathrm{kPa}$.
> $n = \frac{pV}{RT} = \frac{180 \cdot 5.6}{8.314 \cdot 293.15} \approx 0.414\,\mathrm{mol}$.

<<RACUN
vrednost: 8.314*273.15/101.3 | 22.4
vrednost: 8.314*298.15/101.3 | 24.5
vrednost: 22.4*373.15/273.15 | 30.6
vrednost: 4/3*pi*12^3/1000 | 7.24
vrednost: 16.0/44.01 | 0.3636
vrednost: 16.0/44.01*24.5 | 8.91
vrednost: 16.0/44.01*8.314*288.15/1.10 | ≈792
vrednost: 0.32*400 | 128
vrednost: (140/0.32-100)/10 | 33.75
vrednost: 0.97*28.96+0.03*18.02 | 28.63
vrednost: 101.3*28.96/(8.314*303.15) | 1.164
vrednost: 101.3*28.63/(8.314*303.15) | 1.151
vrednost: 293.15/283.15 | 1.035
vrednost: 60/(60+150+90) | 0.20
vrednost: 180*5.6/(8.314*293.15) | 0.414
vrednost: 1-273.15/293.15 | 0.068
>>

:::simboli
V_m | molar volume | V_m = \dfrac{V}{n} | L/mol | $22.4\,\mathrm{L/mol}$ at $0\,\mathrm{°C}$ and $101.3\,\mathrm{kPa}$
V | volume of the gas | V = n \cdot V_m | L
n | amount of gas | n = \dfrac{m}{M} | mol
m | mass of the gas | | g
p | pressure (absolute) | p = \dfrac{nRT}{V} | kPa
T | thermodynamic temperature | T = t + 273.15 | K
t | temperature in degrees Celsius | | °C
R | gas constant | | kPa\,L\,mol^{-1}\,K^{-1} | $8.314$
p_1, V_1, T_1 | pressure, volume and temperature in the initial state | | 
p_2, V_2, T_2 | pressure, volume and temperature in the final state | | 
\rho | density of the gas | \rho = \dfrac{pM}{RT} | g/L
M | molar mass | | g/mol
p_i | partial pressure of gas $i$ in the mixture | p_i = x_i \, p | kPa
x_i | mole fraction of gas $i$ | x_i = \dfrac{n_i}{n} | – | between 0 and 1
n_i | amount of gas $i$ in the mixture | | mol
\bar{M} | average molar mass of the mixture | \bar{M} = x_1 M_1 + x_2 M_2 | g/mol
x_1, x_2 | mole fractions of gases 1 and 2 | | –
M_1, M_2 | molar masses of gases 1 and 2 | | g/mol
:::
