---
izvirnik: d06e68d0bce8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In winter you walk across a carpet in your socks, touch a door handle and get a jolt from a tiny spark. At the same moment something apparently quite different is going on in your nerves: on the inner side of the membrane of a nerve cell there is slightly more negative charge than outside, and between the two sides there is a voltage of about $70\,\mathrm{mV}$. When channels in the membrane open, sodium ions rush into the cell and a signal runs along the nerve.

The spark is a millimetre long, the membrane is a few nanometres thick. But both hide the same idea: **separated charge creates an electric field, the field exerts a force on charges, and energy is stored in the field.** A spark is the moment when the field in the air discharges. The membrane is a tiny capacitor that the cell keeps charging all the time. The same idea is behind the defibrillator, which restarts the heart with energy from a capacitor, and the ECG, which measures the potential on the skin.

Competition problems in electrostatics are almost always solved with three tools: vector addition of fields, symmetry and conservation of energy. You will meet all three here.

## Razlaga

**First, one calculation.** Two small balls each carry a charge of $q = 50\,\mathrm{nC}$, and their centres are $r = 3\,\mathrm{cm}$ apart. Measurements show that the force between them is proportional to both charges and inversely proportional to the square of the distance, just like gravity. The constant of proportionality is $k = 9.0 \cdot 10^9\,\mathrm{N\,m^2/C^2}$:

$$F = 9.0 \cdot 10^{9} \cdot \frac{(50 \cdot 10^{-9})^2}{0.03^2}\,\mathrm{N} = 0.025\,\mathrm{N}$$

A ball with a mass of $2\,\mathrm{g}$ has a weight of only $0.020\,\mathrm{N}$. So the electric force between two tiny specks of charge is greater than the weight. That is why your hair stands up after combing.

**Coulomb's law.** For point charges $q_1$ and $q_2$ at a distance $r$:

$$F = k\,\frac{q_1 q_2}{r^2}$$

The unit of charge is the coulomb ($\mathrm{C}$). We also write the constant as $k = \frac{1}{4\pi\varepsilon_0}$, where $\varepsilon_0 = 8.85 \cdot 10^{-12}\,\mathrm{A\,s/(V\,m)}$ is the permittivity of free space. Like charges repel, unlike charges attract. The force acts along the line joining the charges.

:::premisli
Charges $+q$ and $+4q$ are fixed at a distance $d$. Where between them do you place a third charge so that no force acts on it? Closer to which one, and why?
---
Closer to the smaller one. The forces are equal in size when the equation $\frac{kq}{x^2} = \frac{4kq}{(d-x)^2}$ holds, where $x$ is the distance from $+q$. From it follows the equation $d - x = 2x$, so $x = \frac{d}{3}$. A charge four times as large must be twice as far away, because the force decreases with the square of the distance. The sign of the third charge does not matter.
:::

**Electric field.** Go back to the balls and divide the force on the second ball by its charge: $\frac{0.025\,\mathrm{N}}{50 \cdot 10^{-9}\,\mathrm{C}} = 5.0 \cdot 10^{5}\,\mathrm{N/C}$. This quotient does not depend on the second ball. It tells you how large a force the first ball exerts on each coulomb of charge at this distance. We call it the **electric field strength**:

$$E = \frac{F}{q}$$

For a point charge $Q$ at a distance $r$ it is

$$E = k\,\frac{Q}{r^2}$$

The field is a vector. It points in the direction of the force on a positive charge: away from a positive charge and towards a negative one. If there are several charges, we add their fields as vectors; this is called **superposition**. We draw the field with **field lines**, lines from positive to negative charge. Where they are denser, the field is stronger. In the picture below, the field lines between two charged plates are parallel and equally dense, so the field is the same everywhere; we call such a field **uniform**. The dashed lines and the labels $V$ are explained in the next section.

:::risba skica
opis: A parallel-plate capacitor. The left plate has charge +Q, the right plate −Q, and the separation between them is d. Between the plates there are four parallel horizontal field lines with arrows from left to right, so the field E is uniform. Three vertical dashed lines are equipotential surfaces, perpendicular to the field lines. The potential falls from left to right.
območje: 0; -0,8 .. 8; 5,4
enota: 36
črta: 2; 0,5 -> 2; 4,5 | debelo
črta: 6; 0,5 -> 6; 4,5 | debelo
puščica: 2; 1 -> 6; 1 | | | modra
puščica: 2; 2 -> 6; 2 | | | modra
puščica: 2; 3 -> 6; 3 | | | modra
puščica: 2; 4 -> 6; 4 | | | modra
črta: 3; 0,5 -> 3; 4,5 | siva črtkano
črta: 4; 0,5 -> 4; 4,5 | siva črtkano
črta: 5; 0,5 -> 5; 4,5 | siva črtkano
napis: 1,7; 2,5 | +Q | levo
napis: 6,3; 2,5 | −Q | desno
napis: 4,5; 3,5 | E | sredina
napis: 3; 4,6 | higher V | nad
napis: 5; 4,6 | lower V | nad
črta: 2; -0,2 -> 6; -0,2 | siva
napis: 4; -0,2 | d | pod
:::

**Potential and voltage.** When a field moves a charge, it does work, just as weight does when a stone falls. The work done by the field per unit charge between points A and B is the **voltage** $U$. We can assign a **potential** $V$ to each point: the work per unit charge when the field carries a charge from this point far away, where the potential is zero. Voltage is the difference of potentials, $U = V_A - V_B$. For a point charge,

$$V = k\,\frac{Q}{r}$$

Potential is not a vector but a number with a sign. So we simply add the potentials of several charges, which is often quicker than adding fields.

Points with the same potential form **equipotential surfaces**. These are everywhere perpendicular to the field lines, and the field points towards lower potential. Between the plates in the picture the field is uniform and

$$U = E\,d$$

That is why the unit $\mathrm{V/m}$ is equal to $\mathrm{N/C}$. When a charge $q$ crosses a voltage $U$, the field does work $qU$, which is converted into kinetic energy. This is the conservation of energy that you already know from mechanics.

In the simulation “3D: Field lines and equipotential surfaces” below, look at the equipotential surfaces of a dipole: the field lines cross them everywhere at right angles. Then choose two equal charges and find the point where there is no field: it lies in the middle, although the potential there is not zero.

**Capacitor.** Two parallel plates with charges $+Q$ and $-Q$ form a capacitor. The voltage between the plates is proportional to the charge, and we call the ratio the **capacitance**:

$$C = \frac{Q}{U}$$

The unit is the farad, $1\,\mathrm{F} = 1\,\mathrm{C/V}$. For a parallel-plate capacitor with area $S$ and separation $d$,

$$C = \frac{\varepsilon_r \varepsilon_0 S}{d}$$

where $\varepsilon_r$ is the relative permittivity of the material between the plates (for air $1$). A cell membrane with area $1\,\mathrm{cm^2}$, thickness $7\,\mathrm{nm}$ and $\varepsilon_r \approx 8$ has a capacitance of about $1\,\mu\mathrm{F}$.

The energy in a capacitor is

$$W = \frac{1}{2}\,Q U$$

The half comes from the fact that during charging the voltage rises from $0$ to $U$: on average we carry the charge across a voltage of $\frac{U}{2}$. Because $Q = CU$, we can also write $W = \frac{1}{2} C U^2$.

:::premisli
A battery with voltage $U$ charges a capacitor to a charge $Q$. In doing so it gives out energy $QU$, but the capacitor stores only $\frac{1}{2}QU$. Where does the other half go?
---
Into heat in the wires (and some into radiation). The battery pushes charge with voltage $U$ all the time, but at first the voltage across the capacitor is smaller. The difference is released in the resistance of the wires. Interestingly, the share is always one half, regardless of the resistance of the wires.
:::

## Rešeni primeri

### Example 1: the field in a cell membrane

The membrane potential of a nerve cell at rest is $70\,\mathrm{mV}$, and the inside is negative. The membrane is $7\,\mathrm{nm}$ thick. What is the field strength in the membrane, what force acts on a $\mathrm{Na^+}$ ion in it, and how much work does the field do when the ion crosses the membrane from the outside to the inside?

**Podatki:** $U = 70\,\mathrm{mV} = 0.070\,\mathrm{V}$, $d = 7\,\mathrm{nm} = 7 \cdot 10^{-9}\,\mathrm{m}$, charge of the ion $e = 1.6 \cdot 10^{-19}\,\mathrm{C}$
**Iščemo:** the field strength $E$, the force $F$, the work $W$

:::formula
$E = \dfrac{U}{d}$, $F = e E$, $W = e U$
:::

**Rešitev:**

1. The membrane is very thin compared with the cell, so we treat it as a parallel-plate capacitor with a uniform field: $E = \dfrac{0.070\,\mathrm{V}}{7 \cdot 10^{-9}\,\mathrm{m}} = 1.0 \cdot 10^{7}\,\mathrm{V/m}$.
2. The force on the ion: $F = 1.6 \cdot 10^{-19}\,\mathrm{C} \cdot 1.0 \cdot 10^{7}\,\mathrm{V/m} = 1.6 \cdot 10^{-12}\,\mathrm{N}$. The weight of the ion (its mass is approximately $3.8 \cdot 10^{-26}\,\mathrm{kg}$) is about $4 \cdot 10^{12}$ times smaller, so we ignore it.
3. The potential is higher outside, so the field points inwards and pulls the positive ion into the cell. The field does positive work: $W = 1.6 \cdot 10^{-19}\,\mathrm{C} \cdot 0.070\,\mathrm{V} = 1.12 \cdot 10^{-20}\,\mathrm{J}$.
4. Answer: the field in the membrane is $1.0 \cdot 10^{7}\,\mathrm{V/m}$, more than three times stronger than the field at which a spark jumps in dry air (about $3 \cdot 10^6\,\mathrm{V/m}$). A force of $1.6 \cdot 10^{-12}\,\mathrm{N}$ acts on the ion, and the field does $1.1 \cdot 10^{-20}\,\mathrm{J}$ of work.

### Example 2: a defibrillator

The capacitor of a defibrillator has a capacitance of $150\,\mu\mathrm{F}$. A shock needs $300\,\mathrm{J}$ of energy. To what voltage must we charge it, and how much charge flows through the chest? How much energy would it store at half the voltage?

**Podatki:** $C = 150\,\mu\mathrm{F} = 1.5 \cdot 10^{-4}\,\mathrm{F}$, $W = 300\,\mathrm{J}$
**Iščemo:** the voltage $U$, the charge $Q$, the energy $W'$ at a voltage $\frac{U}{2}$

:::formula
$W = \dfrac{1}{2} C U^2$, $Q = C U$
:::

**Rešitev:**

1. From the formula for the energy we express the voltage: $U = \sqrt{\dfrac{2W}{C}}$.
2. We substitute: $$U = \sqrt{\frac{2 \cdot 300}{1.5 \cdot 10^{-4}}}\,\mathrm{V} = 2000\,\mathrm{V}$$
3. The charge: $Q = 1.5 \cdot 10^{-4}\,\mathrm{F} \cdot 2000\,\mathrm{V} = 0.30\,\mathrm{C}$.
4. The energy is proportional to the square of the voltage, so at half the voltage it is four times smaller: $W' = \frac{1}{2} \cdot 1.5 \cdot 10^{-4} \cdot 1000^2\,\mathrm{J} = 75\,\mathrm{J}$.
5. Answer: we charge the capacitor to $2000\,\mathrm{V}$, and $0.30\,\mathrm{C}$ flows through the chest. At $1000\,\mathrm{V}$ it would store only $75\,\mathrm{J}$.

### Example 3: two charges and a proton

Charges of $+2\,\mathrm{nC}$ each are fixed at the points $A$ and $B$, which are $8\,\mathrm{cm}$ apart. The point $P$ lies on the perpendicular bisector of the line segment $AB$, $3\,\mathrm{cm}$ from its midpoint. Determine the field and the potential at the point $P$. Then we release a proton from rest at $P$. What is its speed when it is far from the charges?

:::risba skica
opis: Charges +q at the points A (left) and B (right), 8 cm apart. The point P is 3 cm above the midpoint of the line segment AB. Dashed line segments of length 5 cm run from P to A and B. The arrows of the fields of both charges start at P, one pointing up and to the right, the other up and to the left, and their sum E points vertically upwards.
območje: -5; -1 .. 5; 6
enota: 30
črta: -4; 0 -> 4; 0 | siva
črta: -4; 0 -> 0; 3 | siva črtkano
črta: 4; 0 -> 0; 3 | siva črtkano
črta: 0; 0 -> 0; 3 | siva
točka: -4; 0 | A (+q) | pod
točka: 4; 0 | B (+q) | pod
točka: 0; 3 | P | levo
puščica: 0; 3 -> 1,6; 4,2 | E_A | desno | oranžna
puščica: 0; 3 -> -1,6; 4,2 | E_B | levo | oranžna
puščica: 0; 3 -> 0; 5,4 | E | nad | modra debelo
napis: -2; 0 | 4 cm | pod
napis: 0; 1,5 | 3 cm | desno
:::

**Podatki:** $q = 2\,\mathrm{nC} = 2 \cdot 10^{-9}\,\mathrm{C}$, $AB = 8\,\mathrm{cm}$, $h = 3\,\mathrm{cm}$, $e = 1.6 \cdot 10^{-19}\,\mathrm{C}$, $m_p = 1.67 \cdot 10^{-27}\,\mathrm{kg}$, $k = 9.0 \cdot 10^9\,\mathrm{N\,m^2/C^2}$
**Iščemo:** the field $E$ and the potential $V$ at the point $P$, the final speed of the proton $v$

:::formula
$E_1 = k\dfrac{q}{r^2}$, $V = k\dfrac{q}{r_A} + k\dfrac{q}{r_B}$, $e V = \dfrac{1}{2} m_p v^2$
:::

**Rešitev:**

1. The distance from each charge to $P$ (Pythagoras' theorem): $r = \sqrt{4^2 + 3^2}\,\mathrm{cm} = 5\,\mathrm{cm}$.
2. The field of one charge: $$E_1 = 9.0 \cdot 10^{9} \cdot \frac{2 \cdot 10^{-9}}{0.05^2}\,\mathrm{V/m} = 7.2 \cdot 10^{3}\,\mathrm{V/m}$$
3. Because of symmetry the horizontal components cancel and the vertical ones add up. The vertical fraction is $\frac{h}{r} = \frac{3}{5}$: $$E = 2 \cdot 7.2 \cdot 10^{3} \cdot \frac{3}{5}\,\mathrm{V/m} = 8.64 \cdot 10^{3}\,\mathrm{V/m}$$ The field points along the bisector, away from the line segment $AB$.
4. The potential is a number, so we add it without angles: $$V = 2 \cdot 9.0 \cdot 10^{9} \cdot \frac{2 \cdot 10^{-9}}{0.05}\,\mathrm{V} = 720\,\mathrm{V}$$
5. Far away the potential is zero, so all the electric potential energy of the proton is converted into kinetic energy: $W = 1.6 \cdot 10^{-19} \cdot 720\,\mathrm{J} \approx 1.15 \cdot 10^{-16}\,\mathrm{J}$.
6. Your turn: from $\frac{1}{2} m_p v^2 = W$ calculate the speed.

:::premisli
What is the speed of the proton far from the charges?
---
$v = \sqrt{\dfrac{2W}{m_p}} = \sqrt{\dfrac{2 \cdot 1.15 \cdot 10^{-16}}{1.67 \cdot 10^{-27}}}\,\mathrm{m/s} \approx 3.7 \cdot 10^{5}\,\mathrm{m/s}$. The path of the proton does not matter: the energy depends only on the initial and final potential.
:::

## Pogoste napake

- **Adding fields as numbers.** In Example 3 this would give you $1.44 \cdot 10^{4}\,\mathrm{V/m}$ instead of $8.64 \cdot 10^{3}\,\mathrm{V/m}$. The field is a vector: resolve it into components and use symmetry. The potential, on the other hand, is a number, and you add it with signs.
- **“Where the potential is zero, there is no field.”** Midway between $+q$ and $-q$, $V = 0$, but the field points towards $-q$ and is not zero. Midway between two equal charges it is the other way round: $E = 0$, $V \neq 0$. The field tells you how quickly the potential changes, not how large it is.
- **The energy of a capacitor is $QU$.** No: a capacitor stores $\frac{1}{2}QU$, because the voltage rose from zero during charging. A charge that crosses a constant voltage $U$, however, gets the whole energy $qU$, without the half.
- **The voltage of a capacitor is always constant.** This is true only while it is connected to a source. A disconnected capacitor keeps its charge: if you move the plates apart, $C$ decreases and $U$ increases.
- **Sharing charge without signs.** On contact, identical metal balls share the **sum** of the charges with their signs: $+6\,\mathrm{nC}$ and $-2\,\mathrm{nC}$ give each ball $+2\,\mathrm{nC}$, not $+4\,\mathrm{nC}$.

## Povzetek

- Coulomb's law: $F = k\frac{q_1 q_2}{r^2}$, $k = 9.0 \cdot 10^9\,\mathrm{N\,m^2/C^2}$; like charges repel.
- Field strength $E = \frac{F}{q}$, for a point charge $E = k\frac{Q}{r^2}$. We add fields as vectors; use symmetry to help.
- The potential of a point charge $V = k\frac{Q}{r}$ is a number with a sign; voltage is the difference of potentials. In a uniform field, $U = Ed$.
- Equipotential surfaces are perpendicular to field lines; the field points towards lower potential.
- A charge that crosses a voltage $U$ gains energy $qU$ (conservation of energy, the path does not matter).
- Capacitor: $C = \frac{Q}{U}$, parallel-plate $C = \frac{\varepsilon_r \varepsilon_0 S}{d}$, energy $W = \frac{1}{2} Q U = \frac{1}{2} C U^2$.
- A disconnected capacitor keeps its charge; one connected to a source keeps its voltage.

## Drugače: Z analogijo

Electrostatics is almost a copy of gravity, which you already know. The electric field strength $E$ corresponds to the gravitational acceleration $g$:

| gravity | electrostatics |
|---|---|
| $F = G\frac{m_1 m_2}{r^2}$ | $F = k\frac{q_1 q_2}{r^2}$ |
| $g = \frac{F}{m}$ | $E = \frac{F}{q}$ |
| energy $mgh$ | energy $qV$ |
| uniform near the ground | uniform in a capacitor |

A stone that falls from a height gains kinetic energy regardless of the path. So does a proton that “falls” from a higher to a lower potential. Equipotential surfaces are like contour lines on a map, and field lines are like the direction of steepest descent.

The analogy has two limits. Mass is always positive, while charge has two signs, so charges also repel. And the electric force is enormously stronger: between two protons it is about $10^{36}$ times greater than the gravitational force.

## Drugače: Bolj natančno

In competitions, three more precise results often help.

- **The field of a large plate.** A plate with charge $Q$ on an area $S$ creates a field $\frac{Q}{2\varepsilon_0 S}$ on each side. Between the plates of a capacitor the fields of the two plates add up to $\frac{Q}{\varepsilon_0 S}$, and outside they cancel to zero. From $U = Ed$ it then follows that $C = \frac{\varepsilon_0 S}{d}$.
- **A conductor in equilibrium.** Inside a metal the field is zero, otherwise the electrons would still be moving. All the excess charge is on the surface, and the whole conductor has the same potential. A metal sphere of radius $R$ has the potential $k\frac{Q}{R}$, as if all the charge were at its centre.
- **Combinations of capacitors.** In a parallel connection the capacitors have the same voltage, so the total capacitance is the sum $C_1 + C_2$. In a series connection they have the same charge and the voltages add up, so the reciprocals add up: $\frac{1}{C} = \frac{1}{C_1} + \frac{1}{C_2}$.

## Preveri se

? A doctor says that there is $70\,\mathrm{mV}$ between the inside and the outside of a nerve cell. What does this information tell us?
- How large a force acts on an ion in the membrane.
~ The force also depends on the thickness of the membrane and the charge of the ion ($F = eU/d$). Voltage by itself is not a force.
+ How much work the field does on each coulomb of charge that crosses the membrane.
- How much charge has built up on the membrane.
~ Charge is measured in coulombs. Charge and voltage are related by the capacitance: $Q = CU$.
> Voltage is the difference of potentials, that is, the work of the electric force per unit charge: $U = \frac{W}{q}$.

? In the picture there is a point charge $+Q$ at the origin, and the side of a grid square is $1\,\mathrm{cm}$. Put the points in order from the largest to the smallest field strength.
:::risba skica
opis: A square grid with squares of side 1 cm. The charge +Q is at the origin. Point C is 1 cm to the left of the charge, point A 2 cm to the right, point B 3 cm above the charge, and point D 3 cm to the right of and 3 cm above the charge.
območje: -2; -1 .. 4; 4
enota: 36
mreža: da
točka: 0; 0 | +Q | pod | rdeča
točka: -1; 0 | C | nad
točka: 2; 0 | A | nad
točka: 0; 3 | B | desno
točka: 3; 3 | D | desno
:::
1. point C
2. point A
3. point B
4. point D
> The field decreases with the square of the distance, $E = k\frac{Q}{r^2}$. The distances are $1\,\mathrm{cm}$ (C), $2\,\mathrm{cm}$ (A), $3\,\mathrm{cm}$ (B) and $\sqrt{3^2 + 3^2} \approx 4.2\,\mathrm{cm}$ (D). The direction from the charge does not matter.

? We charge a parallel-plate capacitor and disconnect it from the source. What happens to the voltage between the plates if we double the plate separation?
- It stays the same.
~ The voltage stays constant only while the capacitor is connected to the source. A disconnected one keeps its charge.
- It halves.
~ It is the capacitance that halves, not the voltage. Because $U = \frac{Q}{C}$, a smaller capacitance means a larger voltage.
+ It doubles.
> The charge stays the same and $C = \frac{\varepsilon_0 S}{d}$ halves, so $U = \frac{Q}{C}$ doubles. The field $E = \frac{U}{d}$ stays the same.

? Identical metal balls with charges $+6\,\mathrm{nC}$ and $-2\,\mathrm{nC}$ are $3\,\mathrm{cm}$ apart. We bring them into contact and return them to the same distance. What is the force between them now, in micronewtons?
= 40 µN | 1
~ 120 | This is the force before contact: $k \cdot 6 \cdot 2 \cdot 10^{-18}/0.03^2$. After contact the charges are different.
~ 160 | They share the charge with its signs: $(+6 - 2)/2 = +2\,\mathrm{nC}$, not $(6 + 2)/2 = 4\,\mathrm{nC}$.
> Each has $+2\,\mathrm{nC}$, so they repel: $F = 9.0 \cdot 10^9 \cdot \frac{(2 \cdot 10^{-9})^2}{0.03^2}\,\mathrm{N} = 4.0 \cdot 10^{-5}\,\mathrm{N} = 40\,\mu\mathrm{N}$. Before, they attracted each other with $120\,\mu\mathrm{N}$.

? In an X-ray tube an electron is accelerated by a voltage of $30\,\mathrm{kV}$. How much kinetic energy does it gain?
- $4.8 \cdot 10^{-18}\,\mathrm{J}$
~ You put the voltage in in kilovolts. $30\,\mathrm{kV} = 30\,000\,\mathrm{V}$.
- $2.4 \cdot 10^{-15}\,\mathrm{J}$
~ The half applies to the energy of a capacitor. The electron crosses the same voltage all the time, so it gets the whole of $eU$.
+ $4.8 \cdot 10^{-15}\,\mathrm{J}$
> $W = eU = 1.6 \cdot 10^{-19}\,\mathrm{C} \cdot 30\,000\,\mathrm{V} = 4.8 \cdot 10^{-15}\,\mathrm{J}$.

<<RACUN
vrednost: 9*10^9*(50*10^-9)^2/0.03^2 | 0.025
vrednost: 9*10^9*50*10^-9/0.03^2 | 500000
resi: 1-x=2*x | x | 1/3
vrednost: 8*8.85*10^-12*10^-4/(7*10^-9) | 1.01*10^-6
vrednost: 70/7*10^6 | 1.0*10^7
vrednost: 1.6*10^-19*10^7 | 1.6*10^-12
vrednost: 1.6*10^-19*0.07 | 1.12*10^-20
vrednost: sqrt(2*300/(1.5*10^-4)) | 2000
vrednost: 1.5*10^-4*2000 | 0.3
vrednost: 0.5*1.5*10^-4*1000^2 | 75
vrednost: 9*10^9*2*10^-9/0.05^2 | 7200
vrednost: 2*7200*3/5 | 8640
vrednost: 2*9*10^9*2*10^-9/0.05 | 720
vrednost: 1.6*10^-19*720 | 1.152*10^-16
vrednost: sqrt(2*1.152*10^-16/(1.67*10^-27)) | 3.71*10^5
vrednost: 9*10^9*(2*10^-9)^2/0.03^2 | 4*10^-5
vrednost: 9*10^9*6*2*10^-18/0.03^2 | 1.2*10^-4
vrednost: 9*10^9*(4*10^-9)^2/0.03^2 | 1.6*10^-4
vrednost: 2*7200 | 14400
vrednost: 1.6*10^-19*30 | 4.8*10^-18
vrednost: 1.6*10^-19*30000 | 4.8*10^-15
>>

:::simboli
F | electric force | F = k\frac{q_1 q_2}{r^2} | N
k | constant in Coulomb's law | k = \frac{1}{4\pi\varepsilon_0} | N\,m^2/C^2 | $9.0 \cdot 10^9$
q_1, q_2 | charges | | C
q | charge (test charge, charge of a ball) | | C
r | distance between the charges or from a charge | | m
E | electric field strength | E = \frac{F}{q} | V/m | the same as N/C
E_1 | field strength of one charge | E_1 = k\frac{q}{r^2} | V/m
Q | charge (source of the field, charge on a plate) | Q = C U | C
V | electric potential | V = k\frac{Q}{r} | V | zero far from the charges
U | voltage (difference of potentials) | U = E d | V | $U = Ed$ holds in a uniform field
d | plate separation, membrane thickness; in the first thinking question, the distance between the fixed charges | | m
W | energy of a capacitor or work of the field on a charge | W = \frac{1}{2} Q U | J | the half applies only to a capacitor; a charge that crosses a voltage $U$ gets $qU$
C | capacitance | C = \frac{Q}{U} | F
\varepsilon_0 | permittivity of free space | | A\,s/(V\,m) | $8.85 \cdot 10^{-12}$
\varepsilon_r | relative permittivity | | – | for air 1
S | area of a plate | | m^2
e | elementary charge (charge of the ion, of the proton) | | C | $1.6 \cdot 10^{-19}$
r_A, r_B | distances of the point from the charges at A and B | | m
m_p | mass of the proton | | kg | $1.67 \cdot 10^{-27}$
v | speed of the proton | v = \sqrt{\frac{2W}{m_p}} | m/s
:::
