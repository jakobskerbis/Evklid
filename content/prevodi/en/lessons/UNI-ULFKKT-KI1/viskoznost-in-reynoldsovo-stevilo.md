---
izvirnik: 0872b308df5c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A nurse has to press the plunger of a syringe with all her strength when she injects a thick medicine through a thin needle. A doctor with a stethoscope on the chest of an anaemic patient, on the other hand, hears a murmur that a healthy person does not have: thinner blood flows faster in the aorta and forms eddies. In the first scene you are fighting internal friction, in the second eddies are forming. Behind both is the same question: how much is the fluid held back by friction, and how much is it carried along by its inertia?

Bernoulli's equation knows nothing about friction. But in pipes, pumps, reactors and blood vessels, friction determines the pressure losses, the mixing of substances and the transfer of heat. For every flow you therefore first need two numbers: how “thick” the fluid is (**viscosity**) and whether it flows in an orderly way or in eddies (**the Reynolds number**).

## Razlaga

### Picture 1: layers between plates

**Viscosity as internal friction.** Take a thin layer of fluid between two parallel plates. The lower plate is at rest, and we pull the upper one at a constant velocity. The fluid sticks to both plates: at the lower one it is at rest, at the upper one it moves with it. In between, layers of fluid slide over one another, each a little faster than the one below it.

Cross-section (the velocity of a layer is the length of the arrow):

:::risba skica
opis: Cross-section of the layers of fluid between two parallel plates. The lower plate is at rest, the upper one moves to the right with velocity v₀. The arrows show the velocity of the layers: at the lower plate it is zero, then it increases uniformly with height up to v₀ at the upper plate. The distance between the plates is δ.
območje: 0; -1,6 .. 13; 6,4
pravokotnik: 2; -0,3 .. 10; 0 | siva polno
pravokotnik: 2; 4 .. 10; 4,3 | siva polno
črta: 3; 0 -> 3; 4 | siva
puščica: 3; 1 -> 4,5; 1 | | | modra
puščica: 3; 2 -> 6; 2 | | | modra
puščica: 3; 3 -> 7,5; 3 | | | modra
puščica: 3; 4,8 -> 9; 4,8 | | | modra debelo
napis: 9,2; 4,8 | v_0 | desno | modra
črta: 3; 0 -> 9; 4 | črtkano
napis: 6; 5,3 | the upper plate moves | nad
napis: 6; -0,8 | the lower plate is at rest, v = 0 | pod
črta: 11; 0 -> 11; 4 | siva
napis: 11,2; 2 | δ | desno
podnapis: The velocity of the layers (the length of the arrow) increases linearly from 0 at the lower plate to v₀ at the upper one.
:::

To pull the plate we need a force. The force per unit area is the **shear stress** $\tau$ (in Pa). The change of velocity with transverse distance $\dfrac{\mathrm{d}v}{\mathrm{d}y}$ is called the **shear rate** (in $\mathrm{s^{-1}}$).

**Newton's law of viscosity.** Let a fluid flow in parallel layers that do not mix with one another (laminar flow), with velocity $v(y)$, where $y$ is the distance perpendicular to the direction of flow. The fluid is **Newtonian** if the shear stress between the layers is proportional to the shear rate, with a coefficient that at a given temperature and pressure is independent of the shear rate:

$$\tau = \mu \frac{\mathrm{d}v}{\mathrm{d}y}$$

The coefficient of proportionality $\mu$ is the **dynamic viscosity**. The unit is $\mathrm{Pa \cdot s}$. An older unit is the centipoise: $1\,\mathrm{cP} = 1\,\mathrm{mPa \cdot s} = 10^{-3}\,\mathrm{Pa \cdot s}$. Water, air and most simple fluids are Newtonian.

**Linear profile between plates (Couette flow).** Let there be a Newtonian fluid between two parallel plates a distance $\delta$ apart, with steady laminar flow and no pressure drop in the direction of flow. Then the velocity profile is linear, and to pull the upper plate of area $S$ we need a force $F = \mu S \dfrac{v_0}{\delta}$. *Derivation:* the layer between $y$ and $y + \mathrm{d}y$ moves uniformly, so the shear forces on its lower and upper faces are equal and opposite; $\tau$ is therefore the same at all heights. From $\tau = \mu \dfrac{\mathrm{d}v}{\mathrm{d}y}$ it follows that $\dfrac{\mathrm{d}v}{\mathrm{d}y} = \dfrac{\tau}{\mu}$ = const., and with the boundary conditions $v(0) = 0$, $v(\delta) = v_0$ we get $v(y) = v_0\dfrac{y}{\delta}$, $\tau = \mu\dfrac{v_0}{\delta}$ and $F = \tau S$. The rotational viscometer is based on this.

### Table: how “thick” a fluid is

**Kinematic viscosity.** In flow calculations the ratio of viscosity to density often appears:

$$\nu = \frac{\mu}{\rho}$$

This is the **kinematic viscosity**, with the unit $\mathrm{m^2/s}$. It tells you how quickly a disturbance of the velocity “spreads” through the fluid.

| Substance (20 °C) | $\mu$ [Pa·s] | $\nu$ [m²/s] |
|---|---|---|
| air | $1.8 \cdot 10^{-5}$ | $1.5 \cdot 10^{-5}$ |
| water | $1.0 \cdot 10^{-3}$ | $1.0 \cdot 10^{-6}$ |
| olive oil | $\approx 0.08$ | $\approx 8.8 \cdot 10^{-5}$ |
| glycerol | $1.41$ | $1.1 \cdot 10^{-3}$ |

Air has a dynamic viscosity about 55 times smaller than water, but a kinematic viscosity 15 times larger. The reason is the very low density of air.

**Viscosity and temperature.** Friction between layers has a different origin in liquids and in gases. In a liquid the molecules hold tightly to their neighbours and have to break away from them for a layer to slide. In a gas the molecules are far apart; they fly freely between the layers and by colliding carry momentum from the faster layer into the slower one.

:::premisli
We heat motor oil and air from $20\,^\circ\mathrm{C}$ to $80\,^\circ\mathrm{C}$. How does the viscosity of each substance change? Make a prediction before you look.
---
The viscosity of the oil falls sharply (several times), because the molecules of a liquid then move past one another more easily. The viscosity of the air increases (by about $15\,\%$), because in a gas viscosity results from the transfer of momentum in collisions, and this grows with the speed of the molecules.
:::

### Picture 2: a thread of dye in a pipe

:::risba skica
opis: Two horizontal pipes with a thread of dye, the flow runs to the right. In the upper pipe (low velocity) the thread stays straight to the end of the pipe. In the lower pipe (high velocity) the thread starts to waver after a short straight stretch, breaks up, and the dye fills the whole cross-section of the pipe.
območje: 0; 0 .. 14; 7
pravokotnik: 1; 4,5 .. 13; 5,5
črta: 1; 5 -> 13; 5 | modra debelo
napis: 7; 5,7 | low velocity: the thread stays straight | nad
pravokotnik: 7; 1 .. 13; 2 | modra polno
pravokotnik: 1; 1 .. 13; 2
črta: 1; 1,5 -> 4; 1,5 -> 4,25; 1,54 -> 4,5; 1,43 -> 4,75; 1,61 -> 5; 1,35 -> 5,25; 1,69 -> 5,5; 1,27 -> 5,75; 1,76 -> 6; 1,2 -> 6,25; 1,84 -> 6,5; 1,12 -> 6,75; 1,91 -> 7; 1,05 | modra debelo
napis: 7; 2,2 | high velocity: the thread breaks up | nad
puščica: 1; 0,4 -> 3; 0,4 | | | siva
napis: 3,2; 0,4 | direction of flow | desno | siva
podnapis: At high velocity the dye fills the whole cross-section of the pipe after a short distance.
:::

**Reynolds' experiment.** Osborne Reynolds injected a thin thread of dye into a glass pipe with water. At low velocity the thread stayed straight and sharp to the end of the pipe. Such a flow is **laminar**: the layers flow parallel to one another, without mixing. At high velocity the thread broke up after a short distance and the dye coloured the whole cross-section. Such a flow is **turbulent**: at every point the velocity keeps changing in direction and magnitude, and eddies form.

**The Reynolds number.** Reynolds found that the type of flow is decided not by the velocity alone but by a combination of four quantities:

$$\mathrm{Re} = \frac{\rho\, v\, D}{\mu} = \frac{v\, D}{\nu}$$

Here $v$ is the average velocity (the volumetric flow rate divided by the cross-section), $D$ the inner diameter of the pipe, and $\rho$ and $\mu$ the density and the dynamic viscosity of the fluid at the temperature of the flow. Re is **dimensionless**: $\dfrac{\mathrm{kg\,m^{-3}} \cdot \mathrm{m\,s^{-1}} \cdot \mathrm{m}}{\mathrm{kg\,m^{-1}\,s^{-1}}} = 1$. It represents the ratio of inertial forces (which amplify disturbances) to viscous forces (which damp them): the inertial stress is of the order of $\rho v^2$, the viscous one of the order of $\mu v/D$, and their ratio is $\dfrac{\rho v^2}{\mu v/D} = \dfrac{\rho v D}{\mu}$.

For flow in a straight circular pipe, Re divides the number line into three regions:

:::risba premica
opis: Number line of the Reynolds number from 0 to 6000 for flow in a straight circular pipe. From 0 to 2100 the flow is laminar, from 2100 to 4000 transitional (unstable), above 4000 turbulent.
od: 0
do: 6000
korak: 6000
oznake: ne
oznaka: 0 | 0
oznaka: 2100 | 2100
oznaka: 4000 | 4000
oznaka: 6000 | Re
interval: 0 .. 2100 | laminar
interval: 2100 .. 4000 | transitional
interval: 4000 .. 6000 | turbulent
:::

- $\mathrm{Re} < 2100$: laminar flow,
- $2100 < \mathrm{Re} < 4000$: transitional region (the flow is unstable),
- $\mathrm{Re} > 4000$: turbulent flow.

The limit $2100$ is a convention; some sources give $2300$. In very smooth pipes without disturbances, laminar flow can persist up to considerably larger Re.

### Picture 3: velocity profile across the pipe

:::risba skica
opis: Velocity profiles in a longitudinal section of a pipe at the same average velocity, the flow runs to the right, at both walls the velocity is zero. Left, laminar flow: the profile is a parabola, the velocity on the axis is twice the average. Right, turbulent flow: the profile is almost flat in the middle of the pipe and falls steeply at the walls, the velocity on the axis is approximately 1.25 times the average (the average is approximately 0.8 of the maximum). The dashed line in both pipes shows the average velocity.
območje: 0; -3,8 .. 14,5; 3,8
črta: 1; -2 -> 6; -2 | debelo
črta: 1; 2 -> 6; 2 | debelo
črta: 1; -2 -> 1; 2 | siva
puščica: 1; -1,6 -> 2,44; -1,6 | | | modra
puščica: 1; -0,8 -> 4,36; -0,8 | | | modra
puščica: 1; 0 -> 5; 0 | | | modra
puščica: 1; 0,8 -> 4,36; 0,8 | | | modra
puščica: 1; 1,6 -> 2,44; 1,6 | | | modra
črta: 1; -2 -> 1,04; -1,99 -> 1,2; -1,95 -> 1,39; -1,9 -> 1,76; -1,8 -> 2,44; -1,6 -> 3,56; -1,2 -> 4,36; -0,8 -> 4,84; -0,4 -> 5; 0 -> 4,84; 0,4 -> 4,36; 0,8 -> 3,56; 1,2 -> 2,44; 1,6 -> 1,76; 1,8 -> 1,39; 1,9 -> 1,2; 1,95 -> 1,04; 1,99 -> 1; 2 | modra
črta: 3; -2 -> 3; 2 | črtkano
napis: 3,5; 3 | laminar | nad
napis: 3; 2,1 | v̄ | nad
napis: 3,5; -2,3 | v_{max} = 2 v̄ | pod
črta: 8,5; -2 -> 13,5; -2 | debelo
črta: 8,5; 2 -> 13,5; 2 | debelo
črta: 8,5; -2 -> 8,5; 2 | siva
puščica: 8,5; -1,6 -> 10,49; -1,6 | | | oranžna
puščica: 8,5; -0,8 -> 10,82; -0,8 | | | oranžna
puščica: 8,5; 0 -> 11; 0 | | | oranžna
puščica: 8,5; 0,8 -> 10,82; 0,8 | | | oranžna
puščica: 8,5; 1,6 -> 10,49; 1,6 | | | oranžna
črta: 8,5; -2 -> 9,67; -1,99 -> 9,98; -1,95 -> 10,13; -1,9 -> 10,3; -1,8 -> 10,49; -1,6 -> 10,69; -1,2 -> 10,82; -0,8 -> 10,92; -0,4 -> 11; 0 -> 10,92; 0,4 -> 10,82; 0,8 -> 10,69; 1,2 -> 10,49; 1,6 -> 10,3; 1,8 -> 10,13; 1,9 -> 9,98; 1,95 -> 9,67; 1,99 -> 8,5; 2 | oranžna
črta: 10,5; -2 -> 10,5; 2 | črtkano
napis: 11; 3 | turbulent | nad
napis: 10,5; 2,1 | v̄ | nad
napis: 11; -2,3 | v_{max} ≈ 1,25 v̄ | pod
podnapis: The length of an arrow is the velocity at that distance from the axis; the dashed line is the average velocity.
:::

**Velocity profile.** At the wall the velocity is always zero. In laminar flow the profile is a parabola, and the maximum velocity on the axis is twice the average. In turbulent flow eddies mix the fluid, so the profile is almost flat in the middle of the pipe and the average velocity is approximately $0.8$ of the maximum.

**The Hagen-Poiseuille law.** Let an incompressible Newtonian fluid flow through a straight circular pipe of radius $R$; let the flow be steady, laminar and fully developed, with no slip at the wall. Then the velocity profile, the average velocity $\bar v$ and the pressure drop $\Delta p$ over a length $L$ (diameter $D = 2R$) are given by
$$v(r) = v_\mathrm{max}\left(1 - \frac{r^2}{R^2}\right),\quad \bar v = \frac{v_\mathrm{max}}{2},$$
$$\Delta p = \frac{32\, \mu\, L\, \bar v}{D^2}.$$
*Derivation:* a coaxial cylinder of fluid with radius $r$ and length $L$ is acted on by the pressure force $\Delta p\, \pi r^2$, while the shear force $\tau\, 2\pi r L$ on its lateral surface holds it back. The cylinder does not accelerate, so the two are equal: $\tau = \dfrac{\Delta p\, r}{2L}$. With $\tau = -\mu \dfrac{\mathrm{d}v}{\mathrm{d}r}$ (the velocity falls towards the wall) we get $\dfrac{\mathrm{d}v}{\mathrm{d}r} = -\dfrac{\Delta p\, r}{2\mu L}$, and by integrating with the condition $v(R) = 0$ we get $v(r) = \dfrac{\Delta p}{4\mu L}(R^2 - r^2)$, so $v_\mathrm{max} = \dfrac{\Delta p R^2}{4\mu L}$. The flow rate is $Q = \int_0^R v\, 2\pi r\, \mathrm{d}r = \dfrac{\pi \Delta p R^4}{8 \mu L}$, so $\bar v = \dfrac{Q}{\pi R^2} = \dfrac{\Delta p R^2}{8\mu L} = \dfrac{v_\mathrm{max}}{2}$. With $R = D/2$ we obtain $\Delta p = \dfrac{8\mu L \bar v}{R^2} = \dfrac{32\mu L \bar v}{D^2}$. The law does not hold for turbulent flow.

:::premisli
A constant volumetric flow rate runs through a pipe. We replace the pipe with one of twice the diameter. Does Re increase, decrease or stay the same?
---
It falls to a half. The cross-section is four times larger, so the velocity is four times smaller. The diameter in the numerator is twice as large. Together: $\mathrm{Re}$ changes by a factor of $\frac{2}{4} = \frac{1}{2}$. At a constant flow rate $\mathrm{Re} = \dfrac{4 \rho Q}{\pi \mu D}$.
:::

## Rešeni primeri

### Example 1 (easier): water in a pipe

Water at $20\,^\circ\mathrm{C}$ flows at an average velocity of $0.8\,\mathrm{m/s}$ through a pipe with an inner diameter of $2.5\,\mathrm{cm}$. The density of water is $998\,\mathrm{kg/m^3}$, its viscosity $1.0\,\mathrm{mPa \cdot s}$. Is the flow laminar or turbulent?

**Podatki:** $v = 0.8\,\mathrm{m/s}$, $D = 2.5\,\mathrm{cm}$, $\rho = 998\,\mathrm{kg/m^3}$, $\mu = 1.0\,\mathrm{mPa \cdot s}$
**Iščemo:** $\mathrm{Re}$ and the type of flow

:::formula
$\mathrm{Re} = \dfrac{\rho\, v\, D}{\mu}$
:::

**Rešitev:**

1. We convert to SI base units: $D = 0.025\,\mathrm{m}$, $\mu = 1.0 \cdot 10^{-3}\,\mathrm{Pa \cdot s}$.
2. We substitute: $\mathrm{Re} = \dfrac{998 \cdot 0.8 \cdot 0.025}{0.001} = 19960$.
3. We compare with the limit: $19960 > 4000$, so we are far into the turbulent region.
4. Answer: $\mathrm{Re} \approx 2.0 \cdot 10^4$, the flow is turbulent.

### Example 2: oil, the flow rate is given

We pump oil ($\rho = 880\,\mathrm{kg/m^3}$, $\mu = 0.10\,\mathrm{Pa \cdot s}$) at a volumetric flow rate of $2.0\,\mathrm{L/s}$ through a pipe with a diameter of $5.0\,\mathrm{cm}$. What is the flow like?

**Podatki:** $\rho = 880\,\mathrm{kg/m^3}$, $\mu = 0.10\,\mathrm{Pa \cdot s}$, $Q = 2.0\,\mathrm{L/s}$, $D = 5.0\,\mathrm{cm}$
**Iščemo:** the average velocity $v$, $\mathrm{Re}$ and the type of flow

:::formula
$v = \dfrac{Q}{A}$, $A = \dfrac{\pi D^2}{4}$, then $\mathrm{Re} = \dfrac{\rho\, v\, D}{\mu}$
:::

**Rešitev:**

1. Units: $Q = 0.0020\,\mathrm{m^3/s}$, $D = 0.050\,\mathrm{m}$.
2. Cross-section: $A = \dfrac{\pi \cdot (0.050\,\mathrm{m})^2}{4} \approx 1.96 \cdot 10^{-3}\,\mathrm{m^2}$.
3. Velocity from the continuity equation: $v = \dfrac{0.0020\,\mathrm{m^3/s}}{1.96 \cdot 10^{-3}\,\mathrm{m^2}} \approx 1.02\,\mathrm{m/s}$.
4. $\mathrm{Re} = \dfrac{880 \cdot 1.02 \cdot 0.050}{0.10} \approx 448$.
5. $448 < 2100$, so the flow is laminar, although the velocity is higher than for the water in Example 1. The high viscosity decides.
6. Answer: $\mathrm{Re} \approx 450$, the oil flow is laminar.

### Example 3 (harder): the largest flow rate for laminar flow

In the laboratory we want to demonstrate laminar flow with water ($\rho = 998\,\mathrm{kg/m^3}$, $\mu = 1.0 \cdot 10^{-3}\,\mathrm{Pa \cdot s}$) in a horizontal tube with a diameter of $1.0\,\mathrm{cm}$ and a length of $2.0\,\mathrm{m}$. The water is supplied from a vessel with a constant water level. (a) What is the largest volumetric flow rate in litres per minute for which $\mathrm{Re} \le 2100$? (b) What is the pressure drop due to friction at this flow rate, and how much higher than the outlet must the water level in the vessel be to overcome it (neglect the entrance losses and the kinetic energy of the jet)? (c) What is the velocity on the axis of the tube?

**Podatki:** $\rho = 998\,\mathrm{kg/m^3}$, $\mu = 1.0 \cdot 10^{-3}\,\mathrm{Pa \cdot s}$, $D = 1.0\,\mathrm{cm}$, $L = 2.0\,\mathrm{m}$, $\mathrm{Re}_\mathrm{crit} = 2100$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the largest flow rate $Q_\mathrm{max}$ in $\mathrm{L/min}$, the pressure drop $\Delta p$, the height of the water level $h$, the velocity $v_\mathrm{max}$

:::formula
$v = \dfrac{\mathrm{Re}\, \mu}{\rho\, D}$, $Q = v \cdot \dfrac{\pi D^2}{4}$, $\Delta p = \dfrac{32\,\mu\,L\,\bar v}{D^2}$, $\Delta p = \rho g h$
:::

**Rešitev:**

1. We rearrange the definition of Re, because now we know Re and are looking for the velocity: $v = \dfrac{\mathrm{Re}\,\mu}{\rho\,D}$.
2. $v = \dfrac{2100 \cdot 0.001}{998 \cdot 0.010} \approx 0.210\,\mathrm{m/s}$.
3. Cross-section: $A = \dfrac{\pi \cdot (0.010\,\mathrm{m})^2}{4} \approx 7.85 \cdot 10^{-5}\,\mathrm{m^2}$.
4. $Q = v A \approx 0.210\,\mathrm{m/s} \cdot 7.85 \cdot 10^{-5}\,\mathrm{m^2} \approx 1.65 \cdot 10^{-5}\,\mathrm{m^3/s}$.
5. We convert: $1.65 \cdot 10^{-5}\,\mathrm{m^3/s} = 0.0165\,\mathrm{L/s}$, multiply by $60\,\mathrm{s/min}$ and get $\approx 0.99\,\mathrm{L/min}$.
6. The flow is laminar, so we may use the Hagen-Poiseuille law: $\Delta p = \dfrac{32 \cdot 0.001 \cdot 2.0 \cdot 0.2104}{0.010^2}\,\mathrm{Pa} \approx 135\,\mathrm{Pa}$.
7. This drop must be supplied by the hydrostatic pressure of the water column: $h = \dfrac{\Delta p}{\rho g} = \dfrac{134.7}{998 \cdot 9.81}\,\mathrm{m} \approx 0.0138\,\mathrm{m}$.
8. In laminar flow the velocity on the axis is twice the average: $v_\mathrm{max} = 2 \cdot 0.2104\,\mathrm{m/s} \approx 0.421\,\mathrm{m/s}$.
9. Answer: we get laminar flow only at a flow rate below approximately $1\,\mathrm{L/min}$; the pressure drop is then about $135\,\mathrm{Pa}$, for which a water level only $1.4\,\mathrm{cm}$ above the outlet is enough, and the water on the axis flows at $0.42\,\mathrm{m/s}$. (The neglected kinetic energy of the jet, $\rho \bar v^2$ for a parabolic profile, would add about another $44\,\mathrm{Pa}$, or a good $4\,\mathrm{mm}$ of height.) This is why water in pipes almost always flows turbulently.

### Example 4: your turn

Air with a kinematic viscosity of $1.5 \cdot 10^{-5}\,\mathrm{m^2/s}$ flows at an average velocity of $3.0\,\mathrm{m/s}$ through a ventilation duct of a hospital operating theatre with a circular cross-section of diameter $20\,\mathrm{cm}$. What is the flow like?

**Podatki:** $\nu = 1.5 \cdot 10^{-5}\,\mathrm{m^2/s}$, $v = 3.0\,\mathrm{m/s}$, $D = 20\,\mathrm{cm}$
**Iščemo:** $\mathrm{Re}$ and the type of flow

:::formula
$\mathrm{Re} = \dfrac{v\, D}{\nu}$
:::

**Rešitev:**

1. The kinematic viscosity is given, so we do not need the density: it is already contained in $\nu$.
2. The diameter in metres: $D = 0.20\,\mathrm{m}$.
3. Calculate Re and decide for yourself, then check:

:::premisli
What is $\mathrm{Re}$ and what is the flow like?
---
$\mathrm{Re} = \dfrac{3.0 \cdot 0.20}{1.5 \cdot 10^{-5}} = 40\,000$. This is more than $4000$, so the flow is turbulent.
:::

## Pogoste napake

- **“A higher velocity always means turbulence.”** Velocity is only one of four quantities. The oil in Example 2 flows faster than $1\,\mathrm{m/s}$ and is laminar, because it has a high viscosity. What decides is always $\mathrm{Re}$, not velocity alone.
- **Mixing up $\mu$ and $\nu$.** Anyone who puts the kinematic viscosity into $\mathrm{Re} = \dfrac{\rho v D}{\mu}$ gets a result that is too large by a factor of $\rho$ (for water $1000$ times). Check the units: $\mu$ has $\mathrm{Pa \cdot s}$, $\nu$ has $\mathrm{m^2/s}$. With $\nu$ use the form $\dfrac{vD}{\nu}$.
- **Unconverted units.** A diameter in centimetres or a viscosity in cP ($\mathrm{mPa \cdot s}$) gives the wrong order of magnitude. Before calculating, convert everything to m, kg, s and $\mathrm{Pa \cdot s}$; at the end Re must be left without a unit.
- **Radius instead of diameter.** The definition for a pipe contains the diameter $D$. With the radius you get half the correct value and may wrongly conclude that the flow is laminar.
- **“When heated, every fluid becomes less viscous.”** This is true for liquids. The viscosity of gases increases with temperature.

## Povzetek

- Viscosity is the internal friction of a fluid. Newton's law: $\tau = \mu \dfrac{\mathrm{d}v}{\mathrm{d}y}$.
- Dynamic viscosity $\mu$ in $\mathrm{Pa \cdot s}$ ($1\,\mathrm{cP} = 1\,\mathrm{mPa \cdot s}$); kinematic viscosity $\nu = \mu/\rho$ in $\mathrm{m^2/s}$.
- The viscosity of liquids falls with temperature, that of gases rises.
- $\mathrm{Re} = \dfrac{\rho v D}{\mu} = \dfrac{vD}{\nu}$ is the dimensionless ratio of inertial to viscous forces.
- In a circular pipe: $\mathrm{Re} < 2100$ laminar, $2100$ to $4000$ transitional, $\mathrm{Re} > 4000$ turbulent.
- The laminar profile is a parabola ($v_\mathrm{max} = 2\bar v$), the turbulent one is almost flat in the middle of the pipe.
- Hagen-Poiseuille (laminar, fully developed): $\Delta p = \dfrac{32\mu L \bar v}{D^2}$.

## Za izpit

You must be able to state:

- Newton's law of viscosity with its conditions (laminar flow in layers, $\mu$ independent of the shear rate) and the definition of a Newtonian fluid; the derivation of the linear profile between plates.
- The definitions of $\mu$ and $\nu = \mu/\rho$ with units, and how both depend on temperature in liquids and gases, with an explanation.
- The definition of $\mathrm{Re}$ (what $v$ and $D$ are), the proof that it is dimensionless, its interpretation as a ratio of forces, and the form $\mathrm{Re} = \dfrac{4\rho Q}{\pi\mu D}$.
- The limits of the regimes in a circular pipe and why the limit $2100$ is a convention.
- The derivation of the Hagen-Poiseuille law: the parabolic profile, $\bar v = v_\mathrm{max}/2$ and $\Delta p = \dfrac{32\mu L\bar v}{D^2}$, with the conditions for its validity.

### Problem 1

We measure the viscosity of an oil with a density of $880\,\mathrm{kg/m^3}$ by pumping it through a horizontal straight pipe with an inner diameter of $12\,\mathrm{mm}$. Over a distance of $3.0\,\mathrm{m}$ between the pressure gauge connections, the pressure drop at a flow rate of $0.30\,\mathrm{L/min}$ is $1.2\,\mathrm{kPa}$. (a) Assuming laminar flow, find the dynamic and the kinematic viscosity of the oil. (b) Check the assumption. (c) At what flow rate would Re reach $2100$, and what would the pressure drop over the same distance then be?

**Rešitev:**

1. Units: $Q = \dfrac{0.30 \cdot 10^{-3}}{60}\,\mathrm{m^3/s} = 5.0 \cdot 10^{-6}\,\mathrm{m^3/s}$, $D = 0.012\,\mathrm{m}$, $\Delta p = 1200\,\mathrm{Pa}$.
2. Cross-section $A = \dfrac{\pi \cdot 0.012^2}{4} \approx 1.131 \cdot 10^{-4}\,\mathrm{m^2}$, average velocity $\bar v = \dfrac{Q}{A} \approx 0.0442\,\mathrm{m/s}$.
3. We solve the Hagen-Poiseuille law for the viscosity: $\mu = \dfrac{\Delta p\, D^2}{32\, L\, \bar v} = \dfrac{1200 \cdot 0.012^2}{32 \cdot 3.0 \cdot 0.04421}\,\mathrm{Pa\cdot s} \approx 0.0407\,\mathrm{Pa \cdot s}$.
4. $\nu = \dfrac{\mu}{\rho} = \dfrac{0.04072}{880}\,\mathrm{m^2/s} \approx 4.63 \cdot 10^{-5}\,\mathrm{m^2/s}$.
5. Check: $\mathrm{Re} = \dfrac{\bar v D}{\nu} = \dfrac{0.04421 \cdot 0.012}{4.627 \cdot 10^{-5}} \approx 11.5 < 2100$, the flow is laminar and the use of the law is justified.
6. Limiting velocity: $\bar v_\mathrm{crit} = \dfrac{2100\, \nu}{D} = \dfrac{2100 \cdot 4.627 \cdot 10^{-5}}{0.012}\,\mathrm{m/s} \approx 8.10\,\mathrm{m/s}$.
7. Flow rate: $Q = \bar v_\mathrm{crit} A \approx 8.097 \cdot 1.131 \cdot 10^{-4}\,\mathrm{m^3/s} \approx 9.16 \cdot 10^{-4}\,\mathrm{m^3/s} \approx 55\,\mathrm{L/min}$.
8. In laminar flow $\Delta p$ is proportional to $\bar v$, so $\Delta p = 1200\,\mathrm{Pa} \cdot \dfrac{8.097}{0.04421} \approx 2.2 \cdot 10^5\,\mathrm{Pa}$.
9. Answer: $\mu \approx 0.041\,\mathrm{Pa \cdot s}$, $\nu \approx 4.6 \cdot 10^{-5}\,\mathrm{m^2/s}$; the flow during the measurement is laminar ($\mathrm{Re} \approx 11$); the laminar limit is at about $55\,\mathrm{L/min}$, when the pressure drop is about $220\,\mathrm{kPa}$.

### Problem 2

State the conditions precisely and derive the velocity profile of laminar flow in a straight circular pipe. Prove that the average velocity is half the maximum, and derive $\Delta p = \dfrac{32\mu L\bar v}{D^2}$. Justify whether we may use the law for water ($\rho = 998\,\mathrm{kg/m^3}$, $\mu = 1.0\,\mathrm{mPa\cdot s}$) with a flow rate of $10\,\mathrm{L/min}$ in a pipe with a diameter of $2.0\,\mathrm{cm}$.

**Rešitev:**

1. Conditions: an incompressible Newtonian fluid, steady, laminar, fully developed flow, a straight circular pipe of radius $R$, at the wall $v = 0$.
2. Balance of forces on a cylinder of radius $r$ and length $L$: $\Delta p\,\pi r^2 = \tau\, 2\pi r L$, hence $\tau = \dfrac{\Delta p\, r}{2L}$.
3. With $\tau = -\mu\dfrac{\mathrm{d}v}{\mathrm{d}r}$: $\dfrac{\mathrm{d}v}{\mathrm{d}r} = -\dfrac{\Delta p\, r}{2\mu L}$; integration with $v(R) = 0$ gives $v(r) = \dfrac{\Delta p}{4\mu L}(R^2 - r^2)$, a parabola with $v_\mathrm{max} = \dfrac{\Delta p R^2}{4\mu L}$ on the axis.
4. $Q = \int_0^R v(r)\,2\pi r\,\mathrm{d}r = \dfrac{2\pi \Delta p}{4\mu L}\left(\dfrac{R^4}{2} - \dfrac{R^4}{4}\right) = \dfrac{\pi\Delta p R^4}{8\mu L}$.
5. $\bar v = \dfrac{Q}{\pi R^2} = \dfrac{\Delta p R^2}{8\mu L} = \dfrac{v_\mathrm{max}}{2}$.
6. From step 5: $\Delta p = \dfrac{8\mu L\bar v}{R^2}$, and with $R = D/2$ we get $\Delta p = \dfrac{32\mu L\bar v}{D^2}$.
7. Check for water: $Q = 1.667 \cdot 10^{-4}\,\mathrm{m^3/s}$, $\bar v = \dfrac{4Q}{\pi D^2} \approx 0.531\,\mathrm{m/s}$, $\mathrm{Re} = \dfrac{998 \cdot 0.5305 \cdot 0.020}{0.001} \approx 1.06 \cdot 10^4$.
8. Answer: the profile is a parabola, $\bar v = v_\mathrm{max}/2$ and $\Delta p = 32\mu L\bar v/D^2$; for this water we may not use the law, because $\mathrm{Re} \approx 10\,600 > 4000$ and the flow is turbulent.

## Drugače: Uporaba v stroki

- **Capillary viscometer.** In an Ubbelohde or Ostwald viscometer a measured volume of liquid drains through a capillary in laminar flow under its own weight. By Hagen-Poiseuille the efflux time is proportional to the kinematic viscosity, $\nu = K t$, and the constant $K$ is calibrated with a standard of known viscosity. This is how the viscosity of oils and polymer solutions is measured.
- **Rotational viscometer and rheometer.** They measure the torque at a known shear rate (two cylinders or a cone and plate, Couette flow). From the curve of $\tau$ against $\mathrm{d}v/\mathrm{d}y$ we find out whether the sample is Newtonian; paints, creams and polymer melts are tested in this way.
- **Pipelines and pumps.** An engineer first calculates Re, because the friction factor depends on it and with it the pressure drop and the pump power. Viscous oils are pumped warm so that $\mu$ is reduced.
- **Heat exchangers.** We design them for turbulent flow (usually $\mathrm{Re} > 10^4$), because eddies carry heat to the wall much better than laminar layers do.
- **Microfluidics and chromatography.** In channels about $100\,\mu\mathrm{m}$ wide, Re is usually below $1$, so two parallel streams mix only by diffusion, which lab-on-a-chip devices make use of. The mobile phase also flows through the packing of a chromatography column in the laminar regime, so the pressure drop increases in proportion to the flow rate.

## Drugače: Korak za korakom s številkami

A procedure for every calculation of Re in a pipe:

1. Write out $\rho$, $\mu$ (or $\nu$), $D$ and $v$ (or $Q$).
2. Convert to SI: cm to m, L/s to $\mathrm{m^3/s}$, cP to $\mathrm{Pa \cdot s}$ (divide by $1000$).
3. If the flow rate is given, calculate $v = \dfrac{4Q}{\pi D^2}$.
4. Calculate $\mathrm{Re}$ with $\mu$ or with $\nu$, never with both at once.
5. Check the units: nothing may be left over.
6. Compare with $2100$ and $4000$.

An example to get a feel for water ($\nu \approx 10^{-6}\,\mathrm{m^2/s}$): $\mathrm{Re} \approx 10^6 \cdot v \cdot D$ (with $v$ in m/s and $D$ in m). For a pipe with $D = 0.02\,\mathrm{m}$ and $v = 1\,\mathrm{m/s}$ this gives $\mathrm{Re} \approx 20\,000$.

## Drugače: Bolj natančno

**Dimensional analysis.** Re is one of the dimensionless numbers that the Buckingham $\pi$ theorem gives for flow in a pipe: from the list of all the quantities on which the flow depends, it builds independent combinations without units.

**Friction factor.** We write the pressure losses in a pipe with the Darcy-Weisbach equation $\Delta p = f\,\dfrac{L}{D}\,\dfrac{\rho \bar v^2}{2}$. Comparison with the Hagen-Poiseuille law gives $f = \dfrac{64\mu}{\rho \bar v D} = \dfrac{64}{\mathrm{Re}}$ for laminar flow. For turbulent flow we read $f$ from the Moody chart; it also depends on the roughness of the wall.

**Turbulent profile.** It is approximately described by the power law $v(r) = v_\mathrm{max}\left(1 - \dfrac{r}{R}\right)^{1/7}$. Right at the wall there remains a thin viscous sublayer in which the flow is laminar.

**Non-circular cross-sections.** Instead of $D$ we take the hydraulic diameter $D_h = \dfrac{4A}{O}$ ($A$ cross-section, $O$ wetted perimeter). For a circle it gives $D_h = D$.

**Non-Newtonian fluids.** For these $\mu$ is not constant. Pseudoplastic fluids (paints, blood, ketchup) become thinner at a higher shear rate, Bingham fluids (toothpaste) flow only above a yield stress. For them Re is defined with an adapted viscosity.

## Preveri se

? What does the Reynolds number tell us physically?
- The ratio of the pressure to the density of the fluid.
~ Pressure does not appear in Re. Re compares the forces that maintain motion with the forces of friction.
+ The ratio of inertial to viscous forces in the flow.
- The velocity of the fluid, converted to a dimensionless form.
~ Velocity is only one part of Re. The same velocity gives completely different Re for honey and water.
- How much energy is lost to friction per unit length of pipe.
~ Those are the pressure losses, which depend on Re but are not Re itself.
> $\mathrm{Re} = \dfrac{\rho v D}{\mu}$ compares inertia ($\rho v^2$) with viscous friction ($\mu v/D$). At large Re friction cannot damp out the disturbances and the flow becomes turbulent.

? Oil flows through a pipe in laminar flow at $\mathrm{Re} = 1800$. We heat the oil, the flow rate stays the same. What happens?
- Re falls, the flow becomes even more laminar.
~ That would be the case if viscosity increased with temperature. In liquids it falls.
+ Re rises, the flow may pass into the transitional or turbulent region.
- Re stays the same, because the velocity does not change.
~ The velocity does stay the same, but $\mu$ in the denominator decreases, so Re grows.
> The viscosity of oil falls sharply with temperature. Since $\mu$ is in the denominator, Re grows and may exceed $2100$.

? Why does the viscosity of air increase on heating?
- Because air becomes denser when heated.
~ At constant pressure heated air becomes less dense, not denser.
- Because the attractive forces between the molecules get stronger.
~ Attractive forces are important in liquids. In gases viscosity comes from collisions and the transfer of momentum.
+ Because faster molecules carry more momentum between the layers.
> In gases the molecules fly between faster and slower layers and even out their velocities. At a higher temperature this transfer is faster, so the friction is greater.

? A liquid with $\rho = 1000\,\mathrm{kg/m^3}$ and $\mu = 2\,\mathrm{cP}$ flows at a velocity of $0.5\,\mathrm{m/s}$ through a pipe with a diameter of $4\,\mathrm{cm}$. What is Re?
- $10$
~ You get this if you put in cP as $\mathrm{Pa \cdot s}$. $2\,\mathrm{cP} = 0.002\,\mathrm{Pa \cdot s}$.
- $5000$
~ This is half the correct result: you put in the radius $2\,\mathrm{cm}$ instead of the diameter.
+ $10\,000$
- $1000$
~ You get this if you put in the diameter in cm and the viscosity in cP. You must convert both units to SI.
> $\mathrm{Re} = \dfrac{1000 \cdot 0.5 \cdot 0.04}{0.002} = 10\,000$. The flow is turbulent.

? Oil with a kinematic viscosity of $1.0 \cdot 10^{-4}\,\mathrm{m^2/s}$ and a density of $900\,\mathrm{kg/m^3}$ flows at a velocity of $1.0\,\mathrm{m/s}$ through a pipe with a diameter of $10\,\mathrm{cm}$. What is the flow like?
- Turbulent, $\mathrm{Re} = 900\,000$.
~ You put in the density a second time. It is already contained in $\nu$: $\mathrm{Re} = \dfrac{vD}{\nu}$.
+ Laminar, $\mathrm{Re} = 1000$.
- Turbulent, because the velocity $1\,\mathrm{m/s}$ is high.
~ The type of flow is not decided by velocity alone. Calculate Re.
> $\mathrm{Re} = \dfrac{1.0 \cdot 0.10}{1.0 \cdot 10^{-4}} = 1000 < 2100$, the flow is laminar.

:::simboli
\tau | shear stress | \tau = \mu \frac{\mathrm{d}v}{\mathrm{d}y} | Pa
\mu | dynamic viscosity | | Pa s | water at 20 °C approximately 1.0 mPa s
\nu | kinematic viscosity | \nu = \frac{\mu}{\rho} | m^2/s
\rho | density of the fluid | | kg/m^3
v | average velocity of flow in the pipe | v = \frac{Q}{A} | m/s | in τ = μ dv/dy the velocity of a layer of fluid
y | transverse distance, perpendicular to the direction of flow | | m
\delta | distance between the plates | | m
v_0 | velocity of the upper plate | | m/s
S | area of the plate | | m^2
F | force needed to pull the plate | F = \mu S \frac{v_0}{\delta} | N
\mathrm{Re} | Reynolds number | \mathrm{Re} = \frac{\rho\, v\, D}{\mu} | – | in a pipe laminar below 2100, turbulent above 4000
D | inner diameter of the pipe | | m
r | distance from the axis of the pipe | | m
R | radius of the pipe | | m
v_\mathrm{max} | maximum velocity (on the axis of the pipe) | | m/s | in laminar flow v_max = 2 v̄
\bar v | average velocity over the cross-section | \bar v = \frac{v_\mathrm{max}}{2} | m/s | holds for laminar flow
\Delta p | pressure drop over the length of the pipe | \Delta p = \frac{32\, \mu\, L\, \bar v}{D^2} | Pa | Hagen-Poiseuille law, laminar flow
L | length of the pipe | | m
h | height of the water level above the outlet | h = \frac{\Delta p}{\rho g} | m | hydrostatic pressure Δp = ρgh
g | gravitational acceleration | | m/s^2 | 9{,}81 m/s²
Q | volumetric flow rate | Q = v\,A | m^3/s | circular pipe: Q = v πD²/4
A | area of the pipe cross-section | A = \frac{\pi D^2}{4} | m^2
:::
