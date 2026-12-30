---
izvirnik: 1c55299e87b6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Before a hike in the Julian Alps you open a hiking map. Where the contour lines are close together, the path will be steep. Where they are sparse, it will be gentle. The map tells you this even before you set foot on the path: the steepness is in the slope, whether or not anyone is walking on it.

A glider pilot looks at a wind map before a flight. The arrows on it show where the wind is blowing and how strongly. This map too describes every point of the sky, even though there is no aircraft there. When an aircraft arrives, the wind acts on it as the arrow shows.

At first sight these are two different things. But they hide the same idea: **we assign to every point in space a quantity** that tells us what a body will experience when it gets there. In physics we call such a “map” a **field**. Around every charge there is an electric field. With it you can explain why your hair stands on end on a ridge under a storm cloud, how a camera flash stores charge and why voltage makes sense only between two points.

## Razlaga

**1. A tempting idea.** From Coulomb's law you know that a larger force acts on a larger charge. So it seems: “If I put a larger charge at a point, the field there is stronger.” Let's check. At the same point near a charged sphere we place, one after another, small positive **test charges**. They are so small that they do not disturb the sphere. We measure the force on them:

| $e$ [nAs] | $F$ [mN] | $F/e$ [N/As] |
|---|---|---|
| 2 | 0,1 | $5 \cdot 10^4$ |
| 4 | 0,2 | $5 \cdot 10^4$ |
| 8 | 0,4 | $5 \cdot 10^4$ |

The force does increase. But the quotient $F/e$ stays the same. This quotient is a property of the **point**, not of the test charge. A slope is no steeper either if a heavier hiker walks on it.

**2. Electric field strength.** The field strength $E$ at a point is the force on a test charge divided by that charge:

$$E = \frac{F}{e}$$

The unit is $\mathrm{N/As}$. Field strength is a vector. Its direction is the direction of the force on a **positive** charge; the force on a negative charge acts in the opposite direction. Once you know $E$, you get the force on any charge without a new measurement: $F = eE$.

:::risba skica
opis: A horizontal field line with an arrow to the right, labelled E. Above it a positive test charge with a force arrow to the right, in the direction of the field. Below it a negative test charge with a force arrow to the left, opposite to the field.
območje: 0; -1,6 .. 8; 1,8
enota: 36
puščica: 0,3; 0 -> 6,9; 0 | | | modra
napis: 7,1; 0 | E | desno
napis: 3; 1 | + | sredina
puščica: 3,4; 1 -> 5,4; 1 | F | nad
napis: 5; -1 | − | sredina
puščica: 4,6; -1 -> 2,6; -1 | F | pod
podnapis: The force on a positive charge points in the direction of the field, the force on a negative charge in the opposite direction.
:::

**3. Field of a point charge.** Now let $e$ be the charge that *creates* the field. We divide the Coulomb force on a test charge at distance $r$ by the test charge. Because the test charge appears in the force as a factor, it cancels out:

$$E = \frac{e}{4\pi\varepsilon_0 r^2}$$

As in Coulomb's law, $\dfrac{1}{4\pi\varepsilon_0} \approx 9.0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$. The field strength falls with the square of the distance.

:::premisli
A small ball has a charge of $1\,\mathrm{nAs}$. At a distance of $1\,\mathrm{cm}$ its field strength is $90\,\mathrm{kN/As}$. Predict the field strength at a distance of $3\,\mathrm{cm}$ before you look at the graph below.
---
$10\,\mathrm{kN/As}$. The distance is three times larger, and the field strength falls with the square, i.e. by a factor of $9$: $90 : 9 = 10$.
:::

:::risba graf
opis: Graph of the field strength of a small ball with a charge of 1 nAs against the distance r in centimetres. The curve falls steeply: at 1 cm it is 90 kN/As, at 2 cm 22.5 kN/As, at 3 cm 10 kN/As. Point A is at a distance of {a} cm with a field strength of {90/(a*a):.1} kN/As, point B at twice the distance {2*a} cm with a field strength of {22.5/(a*a):.1} kN/As, which is a quarter.
x: 0 .. 10 | 1 | r [cm]
y: 0 .. 100 | 20 | E [kN/As]
drsnik: a | 1 .. 4 | 0,5 | 1 | distance of point A in cm
f: 90/x^2 | modra | 0,95 .. 10
točka: a; 90/a^2 | A | nad desno
točka: 2*a; 22.5/a^2 | B | nad desno
napis: 7; 88 | A: {90/a^2:.1} kN/As | sredina
napis: 7; 74 | B: {22.5/a^2:.1} kN/As | sredina
podnapis: B is twice as far from the ball as A; the field strength at B is a quarter of the field strength at A.
:::

In the app, move the slider to shift point A from $1\,\mathrm{cm}$ to $4\,\mathrm{cm}$. Point B is always twice as far away. Notice that the field strength at B is always exactly a quarter of the field strength at A: at $1\,\mathrm{cm}$ it is $90\,\mathrm{kN/As}$ against $22.5\,\mathrm{kN/As}$, and at $4\,\mathrm{cm}$ it is $5.6\,\mathrm{kN/As}$ against $1.4\,\mathrm{kN/As}$.

**4. Field lines.** We draw a field like a wind map, with **field lines**. At every point a field line shows the direction of the field. It starts on a positive charge and ends on a negative one, or goes off into the distance if there is no negative charge nearby. Where the field lines are dense, the field is strong.

:::risba skica
opis: A positive point charge in the middle. Eight arrows go straight outwards from it like rays: the field lines. Around the charge there are two circles with radii r and 2r; both radii are drawn with a dashed line and labelled. On the outer circle the arrows are twice as far apart as on the inner one.
območje: -3; -3 .. 3; 3
enota: 40
krog: 0; 0 | 1,2 | črtkano
krog: 0; 0 | 2,4 | črtkano
puščica: 0,45; 0 -> 2,7; 0 | | | modra
puščica: 0,32; 0,32 -> 1,91; 1,91 | | | modra
puščica: 0; 0,45 -> 0; 2,7 | | | modra
puščica: -0,32; 0,32 -> -1,91; 1,91 | | | modra
puščica: -0,45; 0 -> -2,7; 0 | | | modra
puščica: -0,32; -0,32 -> -1,91; -1,91 | | | modra
puščica: 0; -0,45 -> 0; -2,7 | | | modra
puščica: 0,32; -0,32 -> 1,91; -1,91 | | | modra
napis: 0; 0 | + | sredina
črta: 0; 0 -> 1,11; 0,46 | črtkano
črta: 0; 0 -> 2,22; -0,92 | črtkano
napis: 1,11; 0,46 | r | nad desno
napis: 2,22; -0,92 | 2r | pod desno
podnapis: The picture shows only a cross-section. In space the same field lines at distance 2r are spread over a spherical surface 4 times larger.
:::

The picture explains where the square in the formula comes from. The field strength is proportional to the number of field lines that pierce one square metre. The number of field lines coming out of the charge is always the same. In space they spread over a sphere around the charge. A sphere of radius $2r$ has four times the surface area of a sphere of radius $r$, because surface area grows with the square of the radius. In the flat picture the arrows on the circle $2r$ are only twice as far apart. In space, however, they move apart in two directions, so there are four times fewer field lines per square metre and the field is four times weaker.

In the simulation “Electric field of point charges” below, place one positive and one negative charge. Watch how the field lines run from plus to minus and become denser near both charges. A field line is not the path of a charge: it shows only the direction of the force at each point.

**5. A second tempting idea: the voltage at a point.** We say “this wire is at $230\,\mathrm{V}$”, so it seems that a single point has a voltage. In fact voltage is always **between two points**, like the height difference between a mountain hut and a summit. When a field moves a charge $e$ from point A to point B, it does the **work of the electric force** $A_e$. The **voltage** between A and B is this work per unit of charge:

$$U = \frac{A_e}{e}$$

The unit is the volt, $1\,\mathrm{V} = 1\,\mathrm{J/As}$.

**6. Uniform field.** Between two parallel plates with opposite charges the field is the same almost everywhere. The field lines are parallel and equally dense. We call such a field **uniform**. When the field moves a charge $e$ from one plate to the other, over a distance $d$, the force on it is always the same, $F = eE$. So the work is $A_e = F d = eEd$. We divide by $e$:

$$U = E d$$

Hence $E = \dfrac{U}{d}$, so we also write field strength in $\mathrm{V/m}$; $1\,\mathrm{V/m} = 1\,\mathrm{N/As}$.

:::risba skica
opis: Two vertical plates a distance d apart; the separation is shown by a double arrow below the plates. The left one is positive, with a voltage of 12 V relative to the right one; the right one is negative, 0 V. Between them four parallel horizontal arrows from the left to the right plate: the field lines of a uniform field. Three vertical dashed lines between the plates, equally spaced, are equipotential surfaces with voltages of 9 V, 6 V and 3 V.
območje: 0; -0,6 .. 8; 5,6
enota: 36
črta: 1; 0,6 -> 1; 0 | siva
črta: 7; 0,6 -> 7; 0 | siva
puščica: 4; 0,3 -> 1; 0,3
puščica: 4; 0,3 -> 7; 0,3
črta: 1; 0,6 -> 1; 4,6 | debelo
črta: 7; 0,6 -> 7; 4,6 | debelo
črta: 2,5; 0,6 -> 2,5; 4,6 | siva črtkano
črta: 4; 0,6 -> 4; 4,6 | siva črtkano
črta: 5,5; 0,6 -> 5,5; 4,6 | siva črtkano
puščica: 1,1; 1,1 -> 6,9; 1,1 | | | modra
puščica: 1,1; 2,1 -> 6,9; 2,1 | | | modra
puščica: 1,1; 3,1 -> 6,9; 3,1 | | | modra
puščica: 1,1; 4,1 -> 6,9; 4,1 | | | modra
napis: 1; 5,1 | (+) 12 V | sredina
napis: 2,5; 5,1 | 9 V | sredina
napis: 4; 5,1 | 6 V | sredina
napis: 5,5; 5,1 | 3 V | sredina
napis: 7; 5,1 | (−) 0 V | sredina
napis: 4; 0,2 | separation d | pod
podnapis: The horizontal arrows are field lines, the dashed lines equipotential surfaces, the double arrow at the bottom is the separation d.
:::

The dashed lines are **equipotential surfaces**: all their points have the same voltage relative to the negative plate. They are like contour lines on a map. Field lines are like the direction of steepest descent, so they are perpendicular to the “contour lines”. If you move a charge along an equipotential surface, the field does no work, just as walking along a contour line does not change your height. The field strength $E = U/d$ is the electrical steepness: how many volts drop for each metre.

In the simulation “3D: Field lines and equipotential surfaces” look at the edge of two charged plates. The field lines there curve outwards, so the field is uniform only in the middle.

:::premisli
The plates are connected to a $12\,\mathrm{V}$ battery and are $4\,\mathrm{mm}$ apart. What happens to the field strength if you move them together to $2\,\mathrm{mm}$ while the battery stays connected?
---
The field strength doubles, from $3000\,\mathrm{V/m}$ to $6000\,\mathrm{V/m}$. The battery maintains $12\,\mathrm{V}$, which now drops over half the distance. The same height difference over a shorter path means a steeper slope.
:::

:::risba graf
opis: Voltage relative to the negative plate against position x. The positive plate is at x = 1 mm and is at {U} V; the negative one is {d} mm to the right of it, at x = {1+d} mm, and is at 0 V. The voltage drops uniformly, and the graph is a straight line. The steepness of the line (how many volts drop per millimetre) is the field strength E = {U/d:.2} kV/m.
x: 0 .. 11 | 1 | x [mm]
y: 0 .. 16 | 4 | U [V]
drsnik: U | 3 .. 12 | 3 | 12 | battery voltage in V
drsnik: d | 2 .. 8 | 1 | 4 | plate separation in mm
črta: 1; 0 -> 1; 13 | debelo
črta: 1+d; 0 -> 1+d; 13 | debelo
črta: 1; U -> 1+d; 0 | modra debelo
točka: 1; U | {U} V | nad desno
napis: 6; 14,8 | E = {U/d:.2} kV/m | sredina
podnapis: The thick vertical lines are the plates: the positive one at x = 1 mm, the negative one a distance d to the right of it. A steeper line means a stronger field.
:::

In the app, set the separation to $2\,\mathrm{mm}$ and check your prediction: the field strength jumps from $3.00\,\mathrm{kV/m}$ to $6.00\,\mathrm{kV/m}$, and the line becomes twice as steep. Then change the voltage at constant separation. Notice that the field strength is always the voltage divided by the separation: $1\,\mathrm{V/mm} = 1\,\mathrm{kV/m}$.

**7. The capacitor.** Two plates separated by an insulator (for example air) form a **capacitor**. A battery transfers electrons from one plate to the other. One plate gets a charge $+e$, the other $-e$, and a uniform field and a voltage $U$ arise between them.

A third tempting idea: “How much charge it takes up is a property of the capacitor.” Look at the measurements on one capacitor:

| $U$ [V] | $e$ [nAs] | $e/U$ [nAs/V] |
|---|---|---|
| 3 | 6 | 2 |
| 6 | 12 | 2 |
| 9 | 18 | 2 |

At twice the voltage it takes up twice as much charge, like the force in section 1. What stays constant is the ratio, which we call the **capacitance**:

$$C = \frac{e}{U}$$

The unit is the farad, $1\,\mathrm{F} = 1\,\mathrm{As/V}$. The farad is a large unit, so $\mu\mathrm{F}$, $\mathrm{nF}$ and $\mathrm{pF}$ are common.

What does capacitance depend on? The same number of field lines comes out of every bit of charge on a plate. The field strength between the plates is therefore proportional to the charge per square metre of plate. We get the constant from the point charge: the field strength multiplied by the surface area of the sphere is $E \cdot 4\pi r^2 = e/\varepsilon_0$, regardless of $r$. This is the “number of field lines” from the charge $e$. If these field lines are spread evenly over an area $S$, then:

$$E = \frac{e}{\varepsilon_0 S}$$

Here $\varepsilon_0 = 8.85 \cdot 10^{-12}\,\mathrm{As/(V\,m)}$ is the permittivity of free space, the same as in Coulomb's law (the unit $\mathrm{(As)^2/(N\,m^2)}$ is equal to $\mathrm{As/(V\,m)}$). The voltage is $U = Ed = \dfrac{e\,d}{\varepsilon_0 S}$. When we substitute this into $C = e/U$, the charge cancels out:

$$C = \frac{\varepsilon_0 S}{d}$$

In words: on a larger plate the same charge is spread more thinly, the field and the voltage are smaller, so at the same voltage the plate takes up more charge. At a larger separation the same charge gives a larger voltage $U = Ed$, and the capacitance is smaller.

A capacitor stores separated charge, $+e$ on one plate and $-e$ on the other, zero in total. In doing so it also stores energy. During charging the voltage rises uniformly from $0$ to $U$, on average it is $U/2$. The work needed to transfer the charge $e$ is therefore $W = e \cdot \tfrac{U}{2} = \tfrac12 CU^2$, which is the area of the triangle under the graph $U(e)$. The capacitor in a camera flash has, say, $100\,\mu\mathrm{F}$ and charges up to approximately $300\,\mathrm{V}$. It thus stores $\tfrac12 \cdot 10^{-4}\,\mathrm{F} \cdot (300\,\mathrm{V})^2 = 4.5\,\mathrm{J}$, which in the flash tube (a xenon lamp) turns into a flash of light in approximately a thousandth of a second.

## Rešeni primeri

### Example 1: field strength from a measured force

An electric force of $1.2\,\mathrm{mN}$ acts on a small ball with a charge of $4\,\mathrm{nAs}$ at some point. What is the field strength at this point? What force would act on an electron there?

**Podatki:** $e = 4\,\mathrm{nAs} = 4 \cdot 10^{-9}\,\mathrm{As}$, $F = 1.2\,\mathrm{mN} = 1.2 \cdot 10^{-3}\,\mathrm{N}$, $e_0 = 1.6 \cdot 10^{-19}\,\mathrm{As}$
**Iščemo:** field strength $E$ and force $F_0$ on the electron

:::formula
$E = \dfrac{F}{e}$, then $F_0 = e_0 E$
:::

**Rešitev:**

1. We converted the units to $\mathrm{N}$ and $\mathrm{As}$ in order to get $E$ in $\mathrm{N/As}$.
2. $E = \dfrac{1.2 \cdot 10^{-3}\,\mathrm{N}}{4 \cdot 10^{-9}\,\mathrm{As}} = 3 \cdot 10^5\,\mathrm{N/As}$.
3. The field is a property of the point, so we use it for the electron too: $F_0 = 1.6 \cdot 10^{-19}\,\mathrm{As} \cdot 3 \cdot 10^5\,\mathrm{N/As} = 4.8 \cdot 10^{-14}\,\mathrm{N}$.
4. The electron is negative, so the force on it points opposite to the direction of the field.
5. Answer: the field strength is $3 \cdot 10^5\,\mathrm{N/As}$; a force of $4.8 \cdot 10^{-14}\,\mathrm{N}$ would act on an electron in the direction opposite to the field.

### Example 2: a thunderstorm on a mountain path

The weather map for the afternoon forecasts thunderstorms over the ridge along which your path runs. The lower edge of the storm cloud is $1.5\,\mathrm{km}$ above the ridge. The voltage between the cloud and the ground is of the order of $10^7\,\mathrm{V}$ to $10^8\,\mathrm{V}$, and even more in strong storms. Take $3 \cdot 10^7\,\mathrm{V}$ and assume that the field between the cloud and the ground is uniform. What is the field strength? How many times smaller is it than the field strength of approximately $3 \cdot 10^6\,\mathrm{V/m}$ at which dry air near the ground breaks down?

**Podatki:** $d = 1.5\,\mathrm{km} = 1500\,\mathrm{m}$, $U = 3 \cdot 10^7\,\mathrm{V}$, $E_\mathrm{p} = 3 \cdot 10^6\,\mathrm{V/m}$
**Iščemo:** field strength $E$ and the ratio $E_\mathrm{p} : E$

:::formula
$E = \dfrac{U}{d}$
:::

**Rešitev:**

1. The field is uniform, so we get the field strength as voltage per metre: $E = \dfrac{3 \cdot 10^7\,\mathrm{V}}{1500\,\mathrm{m}} = 2 \cdot 10^4\,\mathrm{V/m}$.
2. We compare it with the breakdown field strength: $\dfrac{3 \cdot 10^6}{2 \cdot 10^4} = 150$.
3. The average field is therefore $150$ times too weak for a breakdown. But near sharp points, peaks and protruding bodies the field lines become denser and the field there is much stronger. That is where air breaks down most easily. In such a field hair too becomes charged with the same charge, so the hairs repel each other and stand on end, and their tips make the field even denser.
4. Answer: the field strength is $2 \cdot 10^4\,\mathrm{V/m}$, which is $150$ times less than the breakdown one. That is why in a thunderstorm you move away from the ridge, where you would be the “sharp point”.

### Example 3: a capacitor made of foil-covered boards

For a school project you make a parallel-plate capacitor from two rigid boards covered with aluminium foil. Each foil plate has an area of $0.5\,\mathrm{m^2}$, there is air between them, and plastic spacers maintain the separation. What must the separation between the plates be for the capacitance to be $1\,\mathrm{nF}$? What charge collects on each plate when you connect the capacitor to a $9\,\mathrm{V}$ battery? Then you replace the spacers with ones half as long while the battery stays connected. What happens to the charge and to the field strength?

**Podatki:** $S = 0.5\,\mathrm{m^2}$, $C = 1\,\mathrm{nF} = 1 \cdot 10^{-9}\,\mathrm{F}$, $U = 9\,\mathrm{V}$, $\varepsilon_0 = 8.85 \cdot 10^{-12}\,\mathrm{As/(V\,m)}$
**Iščemo:** separation $d$, charge $e$, and the charge and field strength after the separation is reduced

:::formula
$C = \dfrac{\varepsilon_0 S}{d}$, rearranged $d = \dfrac{\varepsilon_0 S}{C}$; then $e = C U$ and $E = \dfrac{U}{d}$
:::

**Rešitev:**

1. We are looking for the separation, so we rearrange the equation for capacitance: $d = \dfrac{\varepsilon_0 S}{C}$.
2. $d = \dfrac{8.85 \cdot 10^{-12} \cdot 0.5}{1 \cdot 10^{-9}}\,\mathrm{m} \approx 4.4 \cdot 10^{-3}\,\mathrm{m}$, so approximately $4.4\,\mathrm{mm}$.
3. The charge follows from the definition of capacitance: $e = 1 \cdot 10^{-9}\,\mathrm{F} \cdot 9\,\mathrm{V} = 9 \cdot 10^{-9}\,\mathrm{As}$.
4. The field before the change: $E = \dfrac{9\,\mathrm{V}}{4.4 \cdot 10^{-3}\,\mathrm{m}} \approx 2 \cdot 10^3\,\mathrm{V/m}$.
5. At half the separation the capacitance doubles to $2\,\mathrm{nF}$, while the voltage stays $9\,\mathrm{V}$, because the battery maintains it. So $e = 2 \cdot 10^{-9}\,\mathrm{F} \cdot 9\,\mathrm{V} = 18 \cdot 10^{-9}\,\mathrm{As}$; the battery supplies another $9\,\mathrm{nAs}$.
6. The same voltage over half the distance: the field strength doubles to approximately $4 \cdot 10^3\,\mathrm{V/m}$.
7. Answer: the separation is approximately $4.4\,\mathrm{mm}$, the charge on each plate $9\,\mathrm{nAs}$ (of opposite signs). At half the separation the charge and the field strength double.

### Example 4 – now it's your turn

At what distance from a small ball with a charge of $8\,\mathrm{nAs}$ is the field strength $800\,\mathrm{N/As}$?

**Podatki:** $e = 8\,\mathrm{nAs} = 8 \cdot 10^{-9}\,\mathrm{As}$, $E = 800\,\mathrm{N/As}$, $\dfrac{1}{4\pi\varepsilon_0} \approx 9.0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$
**Iščemo:** distance $r$

:::formula
$E = \dfrac{e}{4\pi\varepsilon_0 r^2}$, rearranged $r = \sqrt{\dfrac{e}{4\pi\varepsilon_0 E}}$
:::

**Rešitev:**

1. The unknown is the distance, so we multiply the equation by $r^2$ and divide by $E$: $r^2 = \dfrac{e}{4\pi\varepsilon_0 E}$.
2. Substitute the numbers, calculate $r^2$ and then take the square root.

:::premisli
What is $r$?
---
$r^2 = \dfrac{9.0 \cdot 10^9 \cdot 8 \cdot 10^{-9}}{800}\,\mathrm{m^2} = 0.09\,\mathrm{m^2}$, so $r = 0.3\,\mathrm{m} = 30\,\mathrm{cm}$.
:::

## Pogoste napake

- **“A larger test charge, a stronger field.”** Because a larger force acts on a larger charge, it seems that the field there is stronger too. But in $E = F/e$ the force increases by exactly the same factor as the charge, so the quotient stays the same. The field is determined by the charges that create it and the distance to them; the test charge only measures it.
- **Forgotten square.** “Twice as far, half the field.” For a point charge $r$ is squared in the denominator, so twice as far away the field is four times weaker. Convert the distance to metres and square it.
- **$E = U \cdot d$.** Because $U = Ed$, some people multiply the voltage and the separation, since “more distance means more field”. Wrong: the same voltage over a longer distance gives a weaker field, just as the same height difference over a longer path gives a gentler slope. The correct formula is $E = U/d$; check with the unit $\mathrm{V/m}$.
- **Voltage at one point.** “This point has $6\,\mathrm{V}$” has no meaning unless we say relative to what. Voltage is always between two points, like a height difference. When we speak of the voltage of a point, we mean the voltage relative to a chosen zero, for example the negative plate or the ground.
- **Capacitance increases with voltage.** “At a higher voltage the capacitor has more charge, so a larger capacitance.” The charge and the voltage increase by the same factor, so $C = e/U$ stays the same. You change the capacitance only with a different area or separation of the plates.

## Povzetek

- Electric field strength is force per unit of charge: $E = \dfrac{F}{e}$, unit $\mathrm{N/As} = \mathrm{V/m}$. Its direction is the direction of the force on a positive charge. It does not depend on the test charge.
- Point charge: $E = \dfrac{e}{4\pi\varepsilon_0 r^2}$; twice as far away the field is four times weaker.
- Field lines go from positive to negative charge; denser field lines mean a stronger field.
- The voltage between two points is the work of the electric force per unit of charge: $U = \dfrac{A_e}{e}$, unit $\mathrm{V}$.
- Uniform field between plates: $U = E d$. Equipotential surfaces are perpendicular to the field lines.
- Capacitance $C = \dfrac{e}{U}$, unit $\mathrm{F}$; parallel-plate capacitor $C = \dfrac{\varepsilon_0 S}{d}$, $\varepsilon_0 = 8.85 \cdot 10^{-12}\,\mathrm{As/(V\,m)}$. Capacitance does not depend on voltage.

## Drugače: Kot zgodba

Plusek (“Little Plus”) is a tiny positive charge, $1\,\mathrm{nAs}$. He is standing at the positive plate of a capacitor with a voltage of $12\,\mathrm{V}$; the other plate is $6\,\mathrm{cm}$ away.

In his hands he has a map. On it are “contour lines”: surfaces at $12\,\mathrm{V}$, $9\,\mathrm{V}$, $6\,\mathrm{V}$, $3\,\mathrm{V}$ and $0\,\mathrm{V}$. They are equally spaced between the plates, because the field is uniform. The field strength is $E = \dfrac{12\,\mathrm{V}}{0.06\,\mathrm{m}} = 200\,\mathrm{V/m}$ everywhere.

First Plusek walks along his contour line. The field pushes him towards the negative plate, but he does not move “downhill”, so the field does no work. Then he lets go and the field carries him to the negative plate. In doing so the field does work $A_e = 1 \cdot 10^{-9}\,\mathrm{As} \cdot 12\,\mathrm{V} = 1.2 \cdot 10^{-8}\,\mathrm{J}$.

After him comes his twin with twice the charge. Twice the force acts on him and the field does twice the work. But for him the map is exactly the same: the same field strength $200\,\mathrm{V/m}$, the same voltage $12\,\mathrm{V}$. The map belongs to the landscape, not to the traveller.

## Drugače: Korak za korakom s številkami

A parallel-plate capacitor: plate area $0.01\,\mathrm{m^2}$, separation $2\,\mathrm{mm}$, connected to $100\,\mathrm{V}$.

1. Field strength: $E = \dfrac{100\,\mathrm{V}}{0.002\,\mathrm{m}} = 5 \cdot 10^4\,\mathrm{V/m}$.
2. Capacitance: $C = \dfrac{8.85 \cdot 10^{-12} \cdot 0.01}{0.002}\,\mathrm{F} = 4.425 \cdot 10^{-11}\,\mathrm{F}$, that is approximately $44\,\mathrm{pF}$.
3. Charge on a plate: $e = 4.425 \cdot 10^{-11}\,\mathrm{F} \cdot 100\,\mathrm{V} \approx 4.4 \cdot 10^{-9}\,\mathrm{As}$.
4. Force on a test charge of $1\,\mathrm{nAs}$ between the plates: $F = 1 \cdot 10^{-9}\,\mathrm{As} \cdot 5 \cdot 10^4\,\mathrm{V/m} = 5 \cdot 10^{-5}\,\mathrm{N}$, the same everywhere, because the field is uniform.
5. Check: if you double the separation at the same voltage, the field strength, the capacitance and the charge all halve.

## Preveri se

? A meter above a ridge shows an electric field strength of $2 \cdot 10^4\,\mathrm{N/As}$. What does this reading tell us?
- A force of $2 \cdot 10^4\,\mathrm{N}$ acts on every body at this point.
~ The force depends on the charge of the body, $F = eE$. On a body without charge ($e = 0$) no force $eE$ acts.
+ A force of $2 \cdot 10^4\,\mathrm{N}$ would act on every $1\,\mathrm{As}$ of charge placed at this point.
- The voltage between this point and the ground is $2 \cdot 10^4\,\mathrm{V}$.
~ Voltage is between two points and also depends on the distance, $U = Ed$. Field strength is voltage per metre.
- The field is this strong only while the meter is there.
~ The field exists without the meter too; a test charge only measures it, it does not create it.
> Field strength is force per unit of charge, $E = F/e$. It is a property of the point: any charge $e$ would feel a force $eE$ there.

? Four parallel-plate capacitors have air between their plates. Order them by capacitance from the largest to the smallest.
1. area $2S$, separation $d$
2. area $4S$, separation $3d$
3. area $S$, separation $d$
4. area $S$, separation $2d$
> $C = \dfrac{\varepsilon_0 S}{d}$, so you compare the quotient of area and separation: $2$; $1.33$; $1$ and $0.5$ (in units of $\varepsilon_0 S/d$). A larger area increases the capacitance, a larger separation decreases it.

? A capacitor stays connected to a battery while you move the plates apart to twice the distance. What happens to the field strength between the plates?
- It doubles.
~ This would be true for $E = U \cdot d$. The correct formula is $E = U/d$: the same voltage over a longer distance gives a weaker field.
- It stays the same, because the battery is the same.
~ The battery maintains a constant voltage, not the field strength. Field strength is voltage per metre of separation.
+ It halves.
> The voltage stays the same and the separation doubles, so $E = U/d$ halves. At the same time the capacitance and the charge on the plates halve.

? What is the field strength $3\,\mathrm{cm}$ from a small ball with a charge of $2\,\mathrm{nAs}$? Enter the result in $\mathrm{kN/As}$.
= 20 kN/As | 0.5
~ 0.002 | You put in the distance in centimetres ($3$ instead of $0.03\,\mathrm{m}$), so you got $2\,\mathrm{N/As}$.
~ 0.6 | The square of the distance is missing: you have to divide by $r^2$, not by $r$. This way you get $600\,\mathrm{N/As}$.
~ 20000 | This is the correct field strength in $\mathrm{N/As}$; now convert it to $\mathrm{kN/As}$.
> $E = \dfrac{9.0 \cdot 10^9 \cdot 2 \cdot 10^{-9}}{0.03^2}\,\mathrm{N/As}$, that is $\dfrac{18}{9 \cdot 10^{-4}}\,\mathrm{N/As} = 2 \cdot 10^4\,\mathrm{N/As} = 20\,\mathrm{kN/As}$.

? A capacitor was charged at different voltages and each time the charge on a plate was measured. Read the capacitance of the capacitor in $\mu\mathrm{F}$ from the graph.
:::risba graf
opis: Graph of the charge on a plate in microampere seconds against the voltage in volts. The measured points are 0 at 0 V, 2 at 4 V, 4 at 8 V and 6 microampere seconds at 12 V. A straight line from the origin passes through the points.
x: 0 .. 14 | 2 | U [V]
y: 0 .. 8 | 1 | e [µAs]
črta: 0; 0 -> 13; 6,5 | modra
točka: 0; 0
točka: 4; 2
točka: 8; 4
točka: 12; 6
:::
= 0.5 µF | 0.02
~ 2 | This is $U/e$, the ratio the wrong way round. Capacitance is $C = e/U$: you divide the charge by the voltage.
~ 6 | This is the charge at $12\,\mathrm{V}$, not the capacitance. You still have to divide it by the voltage.
> At $12\,\mathrm{V}$ the charge is $6\,\mu\mathrm{As}$, so $C = \dfrac{6\,\mu\mathrm{As}}{12\,\mathrm{V}} = 0.5\,\mu\mathrm{F}$. The quotient is the same at every point, so the graph is a straight line through the origin.

? The capacitor in a camera flash has a capacitance of $100\,\mu\mathrm{F}$. In an experiment we charge it to only $150\,\mathrm{V}$ instead of $300\,\mathrm{V}$. What is true?
+ The capacitance stays $100\,\mu\mathrm{F}$, the charge on a plate is $1.5 \cdot 10^{-2}\,\mathrm{As}$.
- The capacitance halves to $50\,\mu\mathrm{F}$, the charge on a plate is $7.5 \cdot 10^{-3}\,\mathrm{As}$.
~ Capacitance does not depend on voltage; it is determined by the area and the separation of the plates. At half the voltage only the charge halves.
- The capacitance stays $100\,\mu\mathrm{F}$, the charge on a plate is $6.7 \cdot 10^{-7}\,\mathrm{As}$.
~ This is $C/U$. From $C = e/U$ it follows that $e = CU$, so you multiply.
- The capacitance stays $100\,\mu\mathrm{F}$, the charge on a plate is $1.5 \cdot 10^{6}\,\mathrm{As}$.
~ This is $U/C$, the ratio the wrong way round. Such a charge would be absurdly large.
> Capacitance is a property of the plates, so it stays the same. The charge is $e = CU = 100 \cdot 10^{-6}\,\mathrm{F} \cdot 150\,\mathrm{V} = 1.5 \cdot 10^{-2}\,\mathrm{As}$, half of that at $300\,\mathrm{V}$.

:::simboli
E | electric field strength | E = \frac{F}{e} | N/As | the same as V/m
F | electric force | F = e E | N
e | charge | | As | test charge, source charge or, for a capacitor, the charge on one plate
r | distance from the point charge | | m
\varepsilon_0 | permittivity of free space (electric constant) | | As/(V\,m) | $8.85 \cdot 10^{-12}$
U | voltage | U = \frac{A_e}{e} | V | always between two points
A_e | work of the electric force | A_e = e U | J
d | separation of the plates | | m
C | capacitance | C = \frac{e}{U} | F
W | energy of the capacitor | W = \frac{1}{2} C U^2 | J
S | area of a plate | | m^2
e_0 | elementary charge | | As | $1.6 \cdot 10^{-19}$
F_0 | force on the electron | F_0 = e_0 E | N
E_\mathrm{p} | breakdown field strength of air | | V/m | at this field strength air breaks down
:::

<<RACUN
vrednost: 9*10^9*1*10^-9/0.01^2 | 90000
vrednost: 90/3^2 | 10
vrednost: 1.2*10^-3/4/10^-9 | 3*10^5
vrednost: 1.6*10^-19*3*10^5 | 4.8*10^-14
vrednost: 12/0.004 | 3000
vrednost: 3*10^7/1500 | 20000
vrednost: 3*10^6/(2*10^4) | 150
vrednost: 8.85*10^-12*0.5/(1*10^-9) | 0.004425
vrednost: 1*10^-9*9 | 9*10^-9
vrednost: sqrt(9*10^9*8*10^-9/800) | 0.3
vrednost: 12/0.06 | 200
vrednost: 8.85*10^-12*0.01/0.002 | 4.425*10^-11
vrednost: 9*10^9*2*10^-9/0.03^2 | 20000
vrednost: 9/0.004425 | 2033.9
vrednost: 2*10^-9*9 | 18*10^-9
vrednost: 9/0.0022125 | 4067.8
vrednost: 0.5*100*10^-6*300^2 | 4.5
vrednost: 4/3 | 1.333
vrednost: 6/12 | 0.5
vrednost: 100*10^-6*150 | 0.015
vrednost: 50*10^-6*150 | 0.0075
vrednost: 100*10^-6/150 | 6.67*10^-7
vrednost: 150/(100*10^-6) | 1.5*10^6
>>
