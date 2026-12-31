---
izvirnik: 04988fdf8039
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An astronaut on the International Space Station (ISS) inhales half a litre of air. The air in the cabin has a pressure of $1.0 \cdot 10^5\,\mathrm{Pa}$ and a temperature of approximately $300\,\mathrm{K}$, just as on Earth. From the ideal gas equation you get $n = pV/(RT) \approx 2.0 \cdot 10^{-5}\,\mathrm{kmol}$, which is approximately $1.2 \cdot 10^{22}$ molecules.

Is that a lot? The universe is approximately $4.4 \cdot 10^{17}\,\mathrm{s}$ old. If you had been counting one molecule per second since the Big Bang, by today you would have counted less than one ten-thousandth of the molecules from a single breath.

From the motion of these tiny particles we can nevertheless calculate what temperature means, how much internal energy a gas has and why it is harder to heat it at constant pressure than in a closed container.

## Razlaga

**1. How many particles there are in a body.** One kilomole of a substance contains $N_A = 6.02 \cdot 10^{26}$ particles (atoms or molecules); $N_A$ is the **Avogadro constant**. A body with mass $m$ made of a substance with molar mass $M$ has $n = m/M$ kilomoles, so the number of particles is

$$N = \frac{m N_A}{M}$$

We write the molar mass in $\mathrm{kg/kmol}$; the number is the same as in $\mathrm{g/mol}$ (iron $56$, water $18$, helium $4$). A sip with $18\,\mathrm{g} = 0.018\,\mathrm{kg}$ of water contains $0.001\,\mathrm{kmol}$, i.e. $6.02 \cdot 10^{23}$ molecules.

*Kratek preizkus:* how many atoms are there in $12\,\mathrm{g}$ of carbon ($M = 12\,\mathrm{kg/kmol}$)? Answer: $6.02 \cdot 10^{23}$, because this is again a thousandth of a kilomole.

**2. How big an atom is.** In a solid or a liquid the atoms almost touch. One kilomole has a mass of $M$ (in kilograms), so it takes up a volume of $M/\rho$, where $\rho$ is the density. Because it contains $N_A$ atoms, the volume per atom is

$$V_0 = \frac{M}{\rho N_A}$$

Imagine an atom in a cube with side $d$, as the picture shows. Then $V_0 = d^3$, and the diameter of the atom is approximately $d = \sqrt[3]{V_0}$.

:::risba skica
opis: Nine circles of equal size in three rows and three columns, touching each other. One circle is surrounded by a dashed square with side d. Beside it is the label V₀ = d³.
območje: 0; 0 .. 6; 4
enota: 40
krog: 1; 1 | 0,5 | modra
krog: 2; 1 | 0,5 | modra
krog: 3; 1 | 0,5 | modra
krog: 1; 2 | 0,5 | modra
krog: 2; 2 | 0,5 | modra
krog: 3; 2 | 0,5 | modra
krog: 1; 3 | 0,5 | modra
krog: 2; 3 | 0,5 | modra
krog: 3; 3 | 0,5 | modra
pravokotnik: 2,5; 1,5 .. 3,5; 2,5 | oranžna črtkano
puščica: 4; 1,5 -> 4; 2,5 | d | desno
napis: 4,9; 3,3 | V_0 = d^3 | sredina
podnapis: Each atom “occupies” a cube of volume V₀ = d³.
:::

For water ($M = 18\,\mathrm{kg/kmol}$, $\rho = 1000\,\mathrm{kg/m^3}$) we get $V_0 \approx 3.0 \cdot 10^{-29}\,\mathrm{m^3}$ and $d \approx 3 \cdot 10^{-10}\,\mathrm{m}$. Atoms and small molecules are about $10^{-10}\,\mathrm{m}$ in size ($0.1\,\mathrm{nm}$). This is only an order-of-magnitude estimate: atoms are not cubes, and there are gaps between them.

In a gas at room conditions a kilomole takes up about $25\,\mathrm{m^3}$, but water only $0.018\,\mathrm{m^3}$. The volume per molecule is about $1400$ times larger, and the distances about $\sqrt[3]{1400} \approx 11$ times larger. The molecules of a gas are therefore small compared with the distances between them. In the **ideal gas** model they are therefore tiny balls that act on each other only in collisions.

:::premisli
Gold has a considerably higher density than iron ($19\,300$ against $7870\,\mathrm{kg/m^3}$). Are gold atoms therefore smaller? Make a prediction, then check it with $M = 197\,\mathrm{kg/kmol}$ for gold and $56\,\mathrm{kg/kmol}$ for iron.
---
No. For gold

$$V_0 = \frac{197\,\mathrm{m^3}}{19\,300 \cdot 6.02 \cdot 10^{26}}$$

$$V_0 \approx 1.7 \cdot 10^{-29}\,\mathrm{m^3}$$

and for iron $1.2 \cdot 10^{-29}\,\mathrm{m^3}$. A gold atom is even slightly larger ($d \approx 2.6 \cdot 10^{-10}\,\mathrm{m}$ against $2.3 \cdot 10^{-10}\,\mathrm{m}$). The density is high because a gold atom is very heavy, not because it is small.
:::

**3. Average kinetic energy of the molecules (advanced topic, Matura Paper 2).** The molecules of a gas fly in all directions and collide all the time. Some are fast, others slow, but the average kinetic energy of one molecule depends only on the absolute temperature:

$$\overline{W}_k = \frac{3}{2} k T$$

This equation is on the formula sheet. The constant $k = 1.38 \cdot 10^{-23}\,\mathrm{J/K}$ is the **Boltzmann constant** ($k_B$ in the lesson on the ideal gas equation). It is the gas constant converted to one molecule: $k = R/N_A$. At $300\,\mathrm{K}$ we have $\overline{W}_k \approx 6.2 \cdot 10^{-21}\,\mathrm{J}$, the same for helium, nitrogen and carbon dioxide.

Lighter molecules are therefore faster. From $\overline{W}_k = m_0 v^2/2$, where $m_0 = M/N_A$ is the mass of one molecule, you get the typical speed of a molecule. For nitrogen at $300\,\mathrm{K}$ it is about $520\,\mathrm{m/s}$, faster than sound. Temperature is thus a measure of the average kinetic energy of the molecules; at absolute zero the motion would die out.

In the simulation “Speed of molecules and temperature” below, cool the substance to $-200\,^\circ\mathrm{C}$, then heat it to $200\,^\circ\mathrm{C}$. The absolute temperature rises from $73\,\mathrm{K}$ to $473\,\mathrm{K}$, by a factor of about $6.5$. Calculation shows that the average kinetic energy increases by this factor, but the typical speed only by a factor of about $2.5$ ($\sqrt{6.5}$).

*Kratek preizkus:* by what factor does $\overline{W}_k$ increase when you heat a gas from $27\,^\circ\mathrm{C}$ to $327\,^\circ\mathrm{C}$? Answer: it doubles ($300\,\mathrm{K} \to 600\,\mathrm{K}$), it does not increase twelvefold.

**4. Internal energy of an ideal gas (advanced topic, Matura Paper 2).** Internal energy is the sum of the kinetic and potential energies of the particles. In an ideal gas the molecules are far apart and do not act on each other, so there is no potential energy. In a monatomic gas (helium, neon, argon) the internal energy is just the sum of the kinetic energies of $N$ molecules:

$$W_n = \frac{3}{2} N k T$$

Because $N = n N_A$ and $k = R/N_A$, we have $Nk = nR$; with $n = m/M$ it is also true that

$$W_n = \frac{3}{2}\,\frac{m}{M}\,R T$$

It depends only on the temperature and the amount of gas, not on the pressure or volume. Diatomic molecules (nitrogen, oxygen, and hence air too) also rotate at room temperature. So they have more internal energy:

$$W_n = \frac{5}{2}\,\frac{m}{M}\,R T$$

The average kinetic energy of translational motion is still $3kT/2$.

:::premisli
We compress a gas in a cylinder slowly, so that its temperature stays the same. We have done work on the gas. Has its internal energy increased?
---
No. The internal energy of an ideal gas depends only on the temperature, and this has not changed, so $\Delta W_n = 0$. The energy we gave the gas by doing work has flowed out to the surroundings as heat. This is an isothermal process (section 5).
:::

**5. Isothermal process.** The relationship $p_1 V_1 = p_2 V_2$ and the isotherm in the $p$–$V$ diagram are core Matura content. The use of the first law of thermodynamics in the rest of this section is an advanced topic (Matura Paper 2). You know the first law of thermodynamics from the lesson on thermodynamics: $A + Q = \Delta W_n$, where $A$ is the work and $Q$ the heat that the gas *receives*. At constant pressure $A = -p\,\Delta V$. The same lesson also covers isobaric and isochoric processes. In an **isothermal process** the temperature is constant, so $\Delta W_n = 0$ and

$$Q = -A$$

When a gas expands isothermally, it does work ($A < 0$) and receives exactly the same amount of heat from the surroundings ($Q > 0$). When we compress it isothermally, $A > 0$ and the gas gives off heat ($Q < 0$). The process must be slow and the gas must be in contact with surroundings at constant temperature.

In the $p$–$V$ diagram an isotherm is the curve $pV = \text{const.}$: twice the volume, half the pressure. At a higher temperature the isotherm lies higher. The size of the work is the area under the curve.

:::risba graf
opis: A p–V diagram with two isotherms. The horizontal axis shows the volume V in litres from 0 to 4, the vertical axis the pressure p in units of 10⁵ Pa from 0 to 5. The lower curve is the isotherm at temperature T₁ and passes through the points A (1 L; 2) and B (2 L; 1). The upper curve is the isotherm at twice the temperature. The area under the lower curve between A and B is shaded.
x: 0 .. 4 | 1 | V [L]
y: 0 .. 5 | 1 | p [10^5 Pa]
lik: 1; 0 -> 1; 2 -> 1,25; 1,6 -> 1,5; 1,333 -> 1,75; 1,143 -> 2; 1 -> 2; 0 | modra
f: 2/x | modra debelo | 0,5 .. 3,7
f: 4/x | rdeča črtkano | 0,8 .. 3,7
točka: 1; 2 | A | desno
točka: 2; 1 | B | nad
napis: 3,3; 0,95 | T_1 | sredina
napis: 2,9; 2 | T_2 = 2T_1 | sredina
podnapis: Isothermal expansion from A to B: the shaded area is the size of the work, Q = −A.
:::

All three processes together (the first column says which quantity is constant: isochoric, isobaric, isothermal; we explain the specific heat capacities $c_v$ and $c_p$ in section 6):

| Constant | $A$ | $Q$ |
|---|---|---|
| $V$ | $0$ | $m c_v \Delta T$ |
| $p$ | $-p\,\Delta V$ | $m c_p \Delta T$ |
| $T$ | $-Q$ | $-A$ |

For all three $\Delta W_n = m c_v \Delta T$ (section 6), so for the isothermal one $0$.

**6. Specific heat capacities of a gas (advanced topic, Matura Paper 2).** For solids and liquids $Q = m c \Delta T$ holds. For a gas, however, the heat needed for the same heating depends on whether the gas expands at the same time.

*Constant volume.* The gas does no work ($A = 0$), and all the heat goes into internal energy. For a monatomic gas

$$Q = \Delta W_n = \frac{3}{2}\,\frac{m}{M}\,R\,\Delta T$$

We write this as $Q = m c_v \Delta T$, where the **specific heat capacity at constant volume** is

$$c_v = \frac{3R}{2M}$$

*Constant pressure.* When heated, the gas expands and does work. From $pV = nRT$ with $n = m/M$ at constant $p$ it follows that $p\,\Delta V = nR\,\Delta T$, so $A = -nR\,\Delta T$. The internal energy depends only on the temperature, so here too $\Delta W_n = m c_v \Delta T$. The heat must also cover the work, $Q = \Delta W_n - A$:

$$Q = m c_v \Delta T + \frac{m}{M} R\,\Delta T$$

We write this as $Q = m c_p \Delta T$, where $c_p$ is the **specific heat capacity at constant pressure**. When you divide the line above by $m\,\Delta T$, it follows that

$$c_p - c_v = \frac{R}{M}$$

For a monatomic gas $c_p = 5R/(2M)$. For helium this gives $c_v \approx 3120\,\mathrm{J/(kg\,K)}$ and $c_p \approx 5190\,\mathrm{J/(kg\,K)}$. For a diatomic gas $c_v = 5R/(2M)$ and $c_p = 7R/(2M)$; for air ($M = 29\,\mathrm{kg/kmol}$) this gives $716$ and $1003\,\mathrm{J/(kg\,K)}$, while the measured values are $718$ and $1005\,\mathrm{J/(kg\,K)}$.

Because the internal energy depends only on the temperature, $\Delta W_n = m c_v \Delta T$ holds for every process of an ideal gas, including an isobaric one.

## Rešeni primeri

### Example 1: a piece of iron meteorite (easier)

A piece of iron meteorite has a mass of $56\,\mathrm{g}$. The density of iron is $7870\,\mathrm{kg/m^3}$, its molar mass $56\,\mathrm{kg/kmol}$. How many atoms are there in the piece and approximately how big is one atom?

**Podatki:** $m = 56\,\mathrm{g}$, $\rho = 7870\,\mathrm{kg/m^3}$, $M = 56\,\mathrm{kg/kmol}$, $N_A = 6.02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$
**Iščemo:** the number of atoms $N$ and the diameter of an atom $d$

:::formula
$N = \dfrac{m N_A}{M}$, $V_0 = \dfrac{M}{\rho N_A}$, $d \approx \sqrt[3]{V_0}$
:::

**Rešitev:**

1. We convert the mass to kilograms, because $M$ is in $\mathrm{kg/kmol}$: $m = 0.056\,\mathrm{kg}$.
2. Number of atoms:

   $$N = \frac{0.056 \cdot 6.02 \cdot 10^{26}}{56}$$

   $$N = 6.02 \cdot 10^{23}$$
3. Volume per atom:

   $$V_0 = \frac{56\,\mathrm{m^3}}{7870 \cdot 6.02 \cdot 10^{26}}$$

   $$V_0 \approx 1.18 \cdot 10^{-29}\,\mathrm{m^3}$$
4. The cube root is easier if you make the exponent divisible by $3$: $1.18 \cdot 10^{-29} = 11.8 \cdot 10^{-30}$, $\sqrt[3]{11.8} \approx 2.28$ and $\sqrt[3]{10^{-30}} = 10^{-10}$.
5. Answer: the piece contains $6.02 \cdot 10^{23}$ atoms, and the diameter of an iron atom is approximately $2.3 \cdot 10^{-10}\,\mathrm{m}$.

### Example 2: molecules in the atmosphere of Mars (advanced topic, Matura Paper 2)

The atmosphere of Mars consists almost entirely of carbon dioxide ($M = 44\,\mathrm{kg/kmol}$). The average temperature at the surface is $210\,\mathrm{K}$. What is the average kinetic energy of one molecule and what is its typical speed?

**Podatki:** $T = 210\,\mathrm{K}$, $M = 44\,\mathrm{kg/kmol}$, $k = 1.38 \cdot 10^{-23}\,\mathrm{J/K}$, $N_A = 6.02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$
**Iščemo:** $\overline{W}_k$ and speed $v$

:::formula
$\overline{W}_k = \dfrac{3}{2} k T$, $m_0 = \dfrac{M}{N_A}$, $v = \sqrt{\dfrac{2 \overline{W}_k}{m_0}}$
:::

**Rešitev:**

1. Average kinetic energy:

   $$\overline{W}_k = 1.5 \cdot 1.38 \cdot 10^{-23} \cdot 210$$

   $$\overline{W}_k \approx 4.35 \cdot 10^{-21}\,\mathrm{J}$$
2. Mass of one molecule:

   $$m_0 = \frac{44\,\mathrm{kg}}{6.02 \cdot 10^{26}}$$

   $$m_0 \approx 7.31 \cdot 10^{-26}\,\mathrm{kg}$$
3. From $\overline{W}_k = \frac{1}{2} m_0 v^2$ we express the speed:

   $$v = \sqrt{\frac{2 \cdot 4.35 \cdot 10^{-21}}{7.31 \cdot 10^{-26}}}\,\mathrm{m/s}$$

   $$v \approx 345\,\mathrm{m/s}$$
4. Answer: on average a molecule has $4.35 \cdot 10^{-21}\,\mathrm{J}$ of kinetic energy and moves at a speed of about $345\,\mathrm{m/s}$.

### Example 3: a helium balloon in the stratosphere (advanced topic, Matura Paper 2, harder)

A research balloon carries $0.40\,\mathrm{kg}$ of helium. The Sun heats the helium by $20\,\mathrm{K}$, while the pressure in the balloon stays constant. By how much does the internal energy of the helium change, how much work does it receive and how much heat does the Sun give it?

**Podatki:** $m = 0.40\,\mathrm{kg}$, $M = 4\,\mathrm{kg/kmol}$ (monatomic gas), $\Delta T = 20\,\mathrm{K}$, $p$ constant, $R = 8.31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$
**Iščemo:** $\Delta W_n$, $A$ and $Q$

:::formula
$\Delta W_n = \dfrac{3}{2}\,\dfrac{m}{M}\,R\,\Delta T$, $A = -\dfrac{m}{M}R\,\Delta T$, $Q = \Delta W_n - A$
:::

**Rešitev:**

1. Amount of helium: $n = m/M = 0.10\,\mathrm{kmol}$.
2. The internal energy depends only on the temperature:

   $$\Delta W_n = 1.5 \cdot 0.10 \cdot 8310 \cdot 20$$

   $$\Delta W_n = 24\,930\,\mathrm{J} \approx 24.9\,\mathrm{kJ}$$
3. The balloon expands, the helium does work on the surroundings:

   $$A = -0.10 \cdot 8310 \cdot 20\,\mathrm{J}$$

   $$A = -16\,620\,\mathrm{J}$$
4. First law, $Q = \Delta W_n - A$:

   $$Q = 24\,930\,\mathrm{J} + 16\,620\,\mathrm{J}$$

   $$Q = 41\,550\,\mathrm{J} \approx 41.6\,\mathrm{kJ}$$
5. Check: $c_p = 5R/(2M)$ is approximately $5194\,\mathrm{J/(kg\,K)}$, so $Q = m c_p \Delta T \approx 41.6\,\mathrm{kJ}$.
6. Answer: the internal energy increases by $24.9\,\mathrm{kJ}$, the helium receives work $A \approx -16.6\,\mathrm{kJ}$ (which means that it gives out $16.6\,\mathrm{kJ}$ of work), and the Sun gives it $41.6\,\mathrm{kJ}$ of heat. In a rigid steel cylinder $24.9\,\mathrm{kJ}$ would be enough for the same heating.

### Example 4 – now it's your turn: an air pump on the station (advanced topic, Matura Paper 2)

In the cylinder of a pump on the station there are $2.0\,\mathrm{L}$ of air at a pressure of $1.0 \cdot 10^5\,\mathrm{Pa}$. We slowly push the piston in so that the air has only $1.0\,\mathrm{L}$ left, while the temperature stays $300\,\mathrm{K}$. In doing so the air receives $139\,\mathrm{J}$ of work. What is the final pressure and how much heat does the air exchange with its surroundings?

**Podatki:** $V_1 = 2.0\,\mathrm{L}$, $p_1 = 1.0 \cdot 10^5\,\mathrm{Pa}$, $V_2 = 1.0\,\mathrm{L}$, $T = 300\,\mathrm{K}$ constant, $A = 139\,\mathrm{J}$
**Iščemo:** pressure $p_2$ and heat $Q$

:::formula
$p_1 V_1 = p_2 V_2$, $A + Q = \Delta W_n$ with $\Delta W_n = 0$
:::

**Rešitev:**

1. Isothermal process, $p_2 = p_1 V_1/V_2$:

   $$p_2 = \frac{1.0 \cdot 10^5 \cdot 2.0}{1.0}\,\mathrm{Pa}$$

   $$p_2 = 2.0 \cdot 10^5\,\mathrm{Pa}$$
2. The temperature is constant, so $\Delta W_n = 0$.
3. Calculate $Q$ from the first law yourself and say whether the air receives or gives off heat.

:::premisli
What is $Q$?
---
$Q = -A = -139\,\mathrm{J}$. The air gives off $139\,\mathrm{J}$ of heat to its surroundings, exactly as much as the work it received; that is why it does not heat up.
:::

## Pogoste napake

- **“Heavier molecules have more kinetic energy.”** At the same temperature all molecules have the same average kinetic energy $3kT/2$. A heavier molecule has the same energy at a lower speed.
- **Temperature in degrees Celsius.** In $\overline{W}_k = 3kT/2$ and $W_n = 3mRT/(2M)$, $T$ is the absolute temperature. With $27\,^\circ\mathrm{C}$ instead of $300\,\mathrm{K}$ you get a result eleven times too small.
- **“Isothermal means without heat.”** A process without heat exchange is adiabatic ($Q = 0$). In an isothermal one the internal energy does not change, but heat does flow: $Q = -A$.
- **Kilomoles and moles together.** $M$ in $\mathrm{kg/kmol}$ requires $N_A = 6.02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$ and $R = 8.31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$. Mixing them gives a result that is wrong by a factor of a thousand.
- **$\Delta W_n = m c_p \Delta T$ at constant pressure.** With $c_p$ you calculate the heat. In every process the internal energy changes by $m c_v \Delta T$; the difference is the work.

## Povzetek

- **Number of particles** in a mass $m$: $N = m N_A/M$, where $N_A = 6.02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$, $M$ in $\mathrm{kg/kmol}$.
- You estimate the **size of an atom** from $V_0 = M/(\rho N_A)$ and $d \approx \sqrt[3]{V_0}$; atoms measure about $10^{-10}\,\mathrm{m}$.
- **Average kinetic energy** of a molecule: $\overline{W}_k = 3kT/2$, where $k = 1.38 \cdot 10^{-23}\,\mathrm{J/K}$, $T$ in kelvins.
- **Internal energy** of a monatomic ideal gas: $W_n = 3NkT/2$ or $W_n = 3mRT/(2M)$; it depends only on the temperature.
- **Isothermal process:** $\Delta W_n = 0$, so $Q = -A$.
- **Specific heat capacities:** $c_p - c_v = R/M$; monatomic gas $c_v = 3R/(2M)$, diatomic $5R/(2M)$.
- In every process: $\Delta W_n = m c_v \Delta T$.

## Drugače: Na sliki

:::risba skica
opis: Two identical containers with the same number of molecules. In the left, cold container at temperature T the velocity arrows are short. In the right, warm container at temperature 4T the arrows are twice as long.
območje: 0; 0 .. 10; 5
enota: 30
pravokotnik: 0,5; 0,5 .. 4,5; 4 | siva
pravokotnik: 5,5; 0,5 .. 9,5; 4 | siva
krog: 1,5; 1,5 | 0,2 | modra polno
krog: 3,2; 1,2 | 0,2 | modra polno
krog: 2,2; 3 | 0,2 | modra polno
krog: 3,6; 2,8 | 0,2 | modra polno
puščica: 1,5; 1,5 -> 2,1; 1,8 | | | modra
puščica: 3,2; 1,2 -> 2,8; 1,6 | | | modra
puščica: 2,2; 3 -> 2,1; 2,4 | | | modra
puščica: 3,6; 2,8 -> 4,1; 3,2 | | | modra
krog: 6,5; 1,5 | 0,2 | rdeča polno
krog: 8,2; 1,2 | 0,2 | rdeča polno
krog: 7,2; 3 | 0,2 | rdeča polno
krog: 8,6; 2,8 | 0,2 | rdeča polno
puščica: 6,5; 1,5 -> 7,7; 2,1 | | | rdeča
puščica: 8,2; 1,2 -> 7,4; 2 | | | rdeča
puščica: 7,2; 3 -> 7,0; 1,8 | | | rdeča
puščica: 8,6; 2,8 -> 9,4; 3,6 | | | rdeča
napis: 2,5; 4,5 | cold gas, T | sredina
napis: 7,5; 4,5 | warm gas, 4T | sredina
podnapis: At four times the absolute temperature the average kinetic energy is four times larger, but the speed only twice as large.
:::

An arrow represents the velocity of a molecule. When the arrows are twice as long, the kinetic energy ($\propto v^2$) is four times larger, so the absolute temperature is also four times higher. The internal energy, the sum of the energies of all the molecules, is four times larger in the right container.

Faster molecules hit the walls harder, so the pressure is higher. If the container expands at constant pressure, the molecules push the wall and give out part of their energy as work. That is why $c_p > c_v$.

## Drugače: Bolj natančno

**Where $3kT/2$ comes from.** When we add up the impulses of the molecules bouncing off the walls of the container, we get $pV = 2N\overline{W}_k/3$. The ideal gas equation in the form $pV = NkT$ says the same thing with the measurable temperature. Comparing the two gives $\overline{W}_k = 3kT/2$.

**Degrees of freedom.** Every independent way in which a molecule can move has an average energy of $kT/2$. Translational motion in three directions gives $3kT/2$. A diatomic molecule can also rotate about two axes, so it has $5kT/2$. The vibration of the atoms in the molecule comes into play only at high temperatures. The ratio $\kappa = c_p/c_v$ is $5/3$ for a monatomic gas and $7/5$ for a diatomic one.

**Work in an isothermal process.** The curve $pV = \text{const.}$ is not straight, so you cannot calculate the area under it with a rectangle. With higher mathematics we get $A = p_1 V_1 \ln(V_1/V_2)$: in compression ($V_2 < V_1$) $A > 0$, in expansion $A < 0$. In Example 4, $A = 200\,\mathrm{J} \cdot \ln 2 \approx 139\,\mathrm{J}$. At the Matura the work along an isotherm is usually given, or you estimate it from the area on the graph.

## Preveri se

? A container holds $3.01 \cdot 10^{26}$ helium atoms ($M = 4\,\mathrm{kg/kmol}$). What is the mass of the helium?
= 2 kg | 0.01
~ 2000 | You divided by $N_A$ for a mole ($6.02 \cdot 10^{23}$) but took $M$ in $\mathrm{kg/kmol}$. With kilomoles: $N_A = 6.02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$.
~ 0.125 | You divided the amount $n = 0.5\,\mathrm{kmol}$ by $M$. The mass is $m = nM$.
> $n = N/N_A = 0.5\,\mathrm{kmol}$, $m = nM = 0.5 \cdot 4\,\mathrm{kg} = 2\,\mathrm{kg}$.

? Estimate the diameter of an aluminium atom. The density of aluminium is $2700\,\mathrm{kg/m^3}$, its molar mass $27\,\mathrm{kg/kmol}$. Enter the result in nanometres.
= 0.26 nm | 0.02
~ 0.026 | You took $M$ in $\mathrm{kg/mol}$ ($0.027$) but $N_A$ per kilomole. The volume is therefore a thousand times too small.
~ 0.017 | This is the volume per atom in $\mathrm{nm^3}$. The diameter is the cube root of this volume.
> $V_0 = M/(\rho N_A) = 27/(2700 \cdot 6.02 \cdot 10^{26})\,\mathrm{m^3} \approx 1.66 \cdot 10^{-29}\,\mathrm{m^3}$, $d \approx \sqrt[3]{V_0} \approx 2.6 \cdot 10^{-10}\,\mathrm{m} = 0.26\,\mathrm{nm}$.

? Helium and nitrogen are mixed in a container at the same temperature. What is true of the average kinetic energies of their molecules?
- Nitrogen molecules have more, because they are heavier.
~ A larger mass at the same energy means a lower speed. Only the temperature determines the energy.
+ They are equal; helium molecules are therefore faster.
- Helium molecules have more, because they are faster.
~ Helium is indeed faster, but its molecules are lighter. At the same temperature $m_0 v^2/2$ is the same.
> $\overline{W}_k = 3kT/2$ depends only on the temperature. At the same energy a lighter molecule has a higher speed.

? What is the internal energy of $1.0\,\mathrm{kg}$ of helium ($M = 4\,\mathrm{kg/kmol}$) at $300\,\mathrm{K}$? Enter it in kilojoules.
= 935 kJ | 5
~ 623 | This is $nRT$. The kinetic energy of a monatomic gas is $3nRT/2$.
~ 1558 | You used $5/2$, which applies to diatomic molecules. Helium is monatomic.
~ 0.935 | You took $R$ for a mole but $M$ in $\mathrm{kg/kmol}$. Take $R = 8.31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$.
> $W_n = 1.5\,(m/M)\,RT = 1.5 \cdot 0.25 \cdot 8.31 \cdot 10^3 \cdot 300\,\mathrm{J} \approx 935\,\mathrm{kJ}$.

? The $p$–$V$ diagram shows three processes of a gas from the same initial state Z. For which one does $\Delta W_n = 0$ hold, and therefore $Q = -A$?
:::risba graf
opis: A p–V diagram. The horizontal axis shows the volume V in litres from 0 to 4, the vertical axis the pressure p in units of 10⁵ Pa from 0 to 4. Three lines lead from the point Z (1 L; 3): line 1 is horizontal to (3 L; 3), line 2 is vertical down to (1 L; 1), line 3 is the falling curve pV = const. to (3 L; 1).
x: 0 .. 4 | 1 | V [L]
y: 0 .. 4 | 1 | p [10^5 Pa]
črta: 1; 3 -> 3; 3 | modra debelo
črta: 1; 3 -> 1; 1 | oranžna debelo
f: 3/x | zelena debelo | 1 .. 3
točka: 1; 3 | Z | levo
napis: 2; 3,3 | 1 | sredina
napis: 0,7; 2 | 2 | sredina
napis: 2,3; 1,6 | 3 | sredina
:::
- For line 1.
~ At constant pressure the volume increases, so the gas heats up: $\Delta W_n > 0$.
- For line 2.
~ At constant volume the pressure drops because the gas cools: $\Delta W_n < 0$ and $A = 0$.
+ For line 3.
> On curve 3 $pV$ is constant ($3 \cdot 1 = 1 \cdot 3$), and so is the temperature. The internal energy does not change, so $Q = -A$: the gas receives as much heat as the work it gives out.

? For a certain gas we measure $c_p = 5190\,\mathrm{J/(kg\,K)}$ and $c_v = 3120\,\mathrm{J/(kg\,K)}$. What is its molar mass in $\mathrm{kg/kmol}$?
= 4.0 kg/kmol | 0.1
~ 1.6 | You divided $R$ by $c_p$. It is the difference that gives the molar mass: $M = R/(c_p - c_v)$.
~ 2.7 | You divided $R$ by $c_v$. Use the difference of the two specific heat capacities.
~ 0.004 | You took $R$ for a mole. With $R = 8.31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$ you get $M$ in $\mathrm{kg/kmol}$.
> $M = R/(c_p - c_v) = (8.31 \cdot 10^3 / 2070)\,\mathrm{kg/kmol} \approx 4.0\,\mathrm{kg/kmol}$. This is helium.

? We heat the helium in a balloon at constant pressure. What fraction of the heat supplied does the helium give out as work in expanding?
- None, because the pressure does not change.
~ The work does not depend on the change of pressure but on the change of volume: $A = -p\,\Delta V$.
- $60\,\%$
~ This is the fraction that stays in the internal energy: $c_v/c_p = 3/5$.
+ $40\,\%$
- $100\,\%$
~ All the heat goes into work only in an isothermal process. Here the helium heats up, so its internal energy increases.
> $Q = 5nR\,\Delta T/2$, the work the gas gives out is $nR\,\Delta T$, so $2/5 = 40\,\%$ of the heat. The other $60\,\%$ increases the internal energy (Example 3: $16.6$ out of $41.6\,\mathrm{kJ}$).

:::simboli
N | number of particles | N = \frac{m N_A}{M} | –
m | mass of the body or gas | | kg
M | molar mass | | kg/kmol | the same number as in g/mol
N_A | Avogadro constant | | kmol^{-1} | $6.02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$
V_0 | volume per atom | V_0 = \frac{M}{\rho N_A} | m^3
\rho | density of the substance | | kg/m^3
d | diameter of an atom (estimate) | d = \sqrt[3]{V_0} | m | about $10^{-10}\,\mathrm{m}$
\overline{W}_k | average kinetic energy of a molecule | \overline{W}_k = \frac{3}{2} k T | J
k | Boltzmann constant | k = \frac{R}{N_A} | J/K | $1.38 \cdot 10^{-23}\,\mathrm{J/K}$
T | absolute temperature | | K
m_0 | mass of one molecule | m_0 = \frac{M}{N_A} | kg
v | typical speed of a molecule | v = \sqrt{\frac{2 \overline{W}_k}{m_0}} | m/s
W_n | internal energy | W_n = \frac{3}{2} N k T | J | for a monatomic ideal gas
\Delta W_n | change of internal energy | \Delta W_n = A + Q | J | $\Delta W$ on the formula sheet
R | universal gas constant | | J/(kmol\,K) | $8.31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$
n | amount of gas | n = \frac{m}{M} | kmol
A | work the gas receives | A = -p\,\Delta V | J | at constant pressure
Q | heat the gas receives | | J
\Delta T | change of temperature | | K
c_v | specific heat capacity at constant volume | c_v = \frac{3R}{2M} | J/(kg\,K) | for a monatomic gas
c_p | specific heat capacity at constant pressure | c_p = c_v + \frac{R}{M} | J/(kg\,K)
p, p_1, p_2 | pressure of the gas | | Pa
V, V_1, V_2 | volume of the gas | | m^3 | in Example 4 in litres
\Delta V | change of volume | | m^3
:::

<<RACUN
vrednost: 1.0*10^(5)*0.5*10^(-3)/(8.31*10^(3)*300) | 2.006*10^(-5)
vrednost: 2.006*10^(-5)*6.02*10^(26) | 1.208*10^(22)
vrednost: 0.056*6.02*10^(26)/56 | 6.02*10^(23)
vrednost: 56/(7870*6.02*10^(26)) | 1.182*10^(-29)
vrednost: (1.182*10^(-29))^(1/3) | 2.278*10^(-10)
vrednost: 18/(1000*6.02*10^(26)) | 2.99*10^(-29)
vrednost: 197/(19300*6.02*10^(26)) | 1.696*10^(-29)
vrednost: 8310/(6.02*10^(26)) | 1.38*10^(-23)
vrednost: 1.5*1.38*10^(-23)*300 | 6.21*10^(-21)
vrednost: 1.5*1.38*10^(-23)*210 | 4.347*10^(-21)
vrednost: 44/(6.02*10^(26)) | 7.309*10^(-26)
vrednost: sqrt(2*4.347*10^(-21)/(7.309*10^(-26))) | 344.9
vrednost: 3*8310*20/(2*10) | 24930
vrednost: -8310*20/10 | -16620
vrednost: 24930+16620 | 41550
vrednost: 0.40*2.5*8.31*10^(3)/4*20 | 41550
vrednost: 1.5*8.31*10^(3)/4 | 3116.25
vrednost: 2.5*8.31*10^(3)/4 | 5193.75
vrednost: 2.5*8.31*10^(3)/29 | 716.4
vrednost: 3.5*8.31*10^(3)/29 | 1002.9
vrednost: 1.0*10^(5)*2.0/1.0 | 2.0*10^(5)
vrednost: 3.01*10^(26)/(6.02*10^(26))*4 | 2
vrednost: (27/(2700*6.02*10^(26)))^(1/3) | 2.5515*10^(-10)
vrednost: 1.5*0.25*8.31*10^(3)*300 | 934875
vrednost: 8.31*10^(3)/(5190-3120) | 4.0145
>>
