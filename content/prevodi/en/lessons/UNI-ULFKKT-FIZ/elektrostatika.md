---
izvirnik: e84a1bcd6421
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Rub an inflated balloon against dry hair and bring it close to small pieces of paper: they jump towards it even before it touches them. This is electrostatics, the force between charges at rest. The same force holds atoms, molecules and crystals together; the ionic bond, the hydrogen bond and the binding of a drug to a receptor are at heart electrical interactions. In the laboratory, electrophoresis uses it to separate charged molecules such as DNA and proteins, and in the mass spectrometer and the electron microscope a field accelerates charged particles.

All this rests on four concepts that build on one another: **Coulomb's law**, the **electric field**, the **electric potential** and the **capacitor**.

## Razlaga

In many ways electrostatics is the twin of gravitation, which you already know. The quickest way to build it up is to ask at each concept: what is the same as for weight, and what is different?

### Charge and force: like gravitation, but with two signs

**1. Charge.** Charge is a property of particles; it can be positive or negative. Like charges repel, unlike charges attract. Charge is **quantised**: every charge is an integer multiple of the elementary charge $e_0 = 1.602 \cdot 10^{-19}\,\mathrm{C}$ (the electron has $-e_0$, the proton $+e_0$). Charge is **conserved**: in a closed system the sum of the charges is constant. The unit is the **coulomb**, $1\,\mathrm{C} = 1\,\mathrm{A\,s}$.

**2. Coulomb's law.** Let $q_1$ and $q_2$ be point charges at rest (their sizes are negligible compared with the distance $r$ between them) in empty space. Then $q_1$ acts on $q_2$ with the force

$$\vec{F}_{12} = \frac{1}{4\pi\varepsilon_0}\,\frac{q_1q_2}{r^2}\,\vec{e}_{12}, \qquad F = \frac{1}{4\pi\varepsilon_0}\,\frac{|q_1q_2|}{r^2}, \qquad \frac{1}{4\pi\varepsilon_0} \approx 8.99 \cdot 10^9\,\mathrm{\frac{V\,m}{A\,s}},$$

where $\vec{e}_{12}$ is the unit vector from $q_1$ towards $q_2$. If $q_1q_2 > 0$, the force points away from $q_1$ (repulsion); if $q_1q_2 < 0$, towards it (attraction); by Newton's third law the force on $q_1$ is equal and opposite. $\varepsilon_0 = 8.85 \cdot 10^{-12}\,\mathrm{A\,s/(V\,m)}$ is the **electric constant** (the permittivity of free space). If a homogeneous isotropic dielectric with **relative permittivity** $\varepsilon$ (water: $\varepsilon \approx 80$) fills all the space around the charges, the force is $\varepsilon$ times smaller. This is why salts dissolve in water: there the attraction between the ions is about eighty times weaker.

| | Gravitation | Electrostatics |
|---|---|---|
| source of the force | mass (always positive) | charge ($+$ or $-$) |
| direction of the force | always attraction | attraction or repulsion |
| dependence on distance | $1/r^2$ | $1/r^2$ |
| matter between the bodies | has no effect | reduces the force by a factor of $\varepsilon$ |

:::premisli
We double both charges and at the same time double the distance between them. What happens to the force?
---
It stays the same: the product of the charges increases by a factor of four, and so does the square of the distance, $2 \cdot 2/2^2 = 1$.
:::

### The field: a property of the space around a charge

**3. The electric field.** Just as the Earth creates a gravitational field, a charge changes the space around it: at every point there is an **electric field strength**

$$\vec{E} = \frac{\vec{F}}{q},$$

where $\vec{F}$ is the force on a test charge $q$ at rest, which is so small that it does not move the charges creating the field. The unit is $\mathrm{N/C} = \mathrm{V/m}$. We obtain the field of a point charge $Q$ from Coulomb's law with $q_1 = Q$, $q_2 = q$ and divide by $q$: it points radially outwards (for $Q > 0$) or inwards (for $Q < 0$) and has the magnitude

$$E = \frac{1}{4\pi\varepsilon_0}\,\frac{|Q|}{r^2}.$$

For several charges the **principle of superposition** holds: the field is the **vector** sum of the fields of the individual charges. We picture the field with **field lines**, which begin on positive charges and end on negative ones; the density of the field lines shows the magnitude of the field.

**4. Gauss's law and the uniform field.** *Gauss's law:* for every closed surface in empty space the electric flux through it (the sum of the products $\vec{E} \cdot \mathrm{d}\vec{S}$ over all the small pieces of the surface) equals the total charge $Q$ inside the surface divided by $\varepsilon_0$: $\oint\vec{E} \cdot \mathrm{d}\vec{S} = Q/\varepsilon_0$, where $\mathrm{d}\vec{S}$ points outwards. It follows that the field between two large parallel plates with opposite charges $\pm Q$ and area $S$ is **uniform**:

$$E = \frac{\sigma}{\varepsilon_0}, \qquad \sigma = \frac{Q}{S}.$$

*Derivation* (condition: the separation of the plates is small compared with their sides; we neglect the edges). Around part of one plate we place a cylinder with base area $S_0$ that passes through the plate. By symmetry the field is perpendicular to the plate, so there is no flux through the curved surface, while through the two bases it is $2ES_0 = \sigma S_0/\varepsilon_0$, so $E = \sigma/(2\varepsilon_0)$ for one plate. Between plates with $\pm\sigma$ the fields of the two plates point in the same direction and add up to $\sigma/\varepsilon_0$; outside they are opposite and cancel to zero.

Inside a conductor in electrostatic equilibrium the field is zero: otherwise the force would move the free electrons and there would be no equilibrium. By Gauss's law for an arbitrary surface in the interior the charge there is also zero, so all the excess charge is on the surface. If we place a conductor in an external field, the free electrons in it move until their field in the interior cancels the external one (**electrostatic induction**). This is the basis of the Faraday cage: a metal housing protects sensitive measuring instruments from external electrical interference, and a car protects its passengers in a lightning strike.

### Potential: electrical “height”

**5. Potential energy and potential.** The electric force of charges at rest is conservative, like weight: the work done in moving a charge does not depend on the path. We can therefore introduce the **electric potential** $\varphi$: the potential at a point is the potential energy of a test charge there divided by the charge: $W_p = q\varphi$. We choose the point of zero potential ourselves; for a bounded distribution of charges we put it at infinity. The **voltage** between two points is the potential difference, $U_{AB} = \varphi_A - \varphi_B$; the unit is the volt, $1\,\mathrm{V} = 1\,\mathrm{J/C}$. When a charge $q$ moves from $A$ to $B$, the electric force does the work

$$A = qU_{AB}.$$

*Proof:* the work of a conservative force equals the decrease in potential energy, $A = q\varphi_A - q\varphi_B = qU_{AB}$.

Comparison with weight: the potential plays the role of the product $gh$, the voltage the role of the difference $g\,\Delta h$ between two heights. The difference lies in the sign: a stone always falls downwards, whereas a charge “falls” towards lower or higher potential, depending on its sign.

The potential of a point charge $Q$ (with zero at infinity) is

$$\varphi = \frac{1}{4\pi\varepsilon_0}\,\frac{Q}{r}.$$

*Derivation:* $\varphi(r)$ is the work done by the field per unit charge in a displacement from $r$ to infinity, $\varphi(r) = \int_r^\infty \frac{Q}{4\pi\varepsilon_0r'^2}\,\mathrm{d}r' = \frac{Q}{4\pi\varepsilon_0r}$.

Potential is a **scalar**, so we simply add the potentials of several charges, with their signs. The field and the potential are related by

$$E_x = -\frac{\mathrm{d}\varphi}{\mathrm{d}x},$$

or in a uniform field simply $E = U/d$: over a displacement $d$ along the field the force does work $qEd$, which by point 5 equals $qU$. The field points in the direction in which the potential falls fastest; surfaces of equal potential (**equipotential surfaces**) are perpendicular to the field lines.

:::premisli
We release an electron from rest in an electric field. Does it start to move towards higher or towards lower potential? Why?
---
Towards higher potential. The force always pulls a charge to where its potential energy $W_p = q\varphi$ is smaller. Since $q = -e_0$ is negative, $W_p$ is smaller where $\varphi$ is larger. A positive charge would move towards lower potential.
:::

**6. The electronvolt.** In atomic and molecular physics we often measure energy in **electronvolts**: $1\,\mathrm{eV}$ is the energy that an elementary charge gains when it passes through a voltage of $1\,\mathrm{V}$, so $1\,\mathrm{eV} = 1.602 \cdot 10^{-19}\,\mathrm{J}$.

### The capacitor: a store of charge and energy

**7. The capacitor.** A capacitor consists of two conductors (plates) carrying opposite charges $\pm Q$. Between them there is a voltage $U$, proportional to the charge. The **capacitance** is

$$C = \frac{Q}{U}, \qquad [C] = \mathrm{F} = \mathrm{A\,s/V},$$

it depends only on the shape and position of the conductors and on the substance between them, not on $Q$. For a parallel-plate capacitor with plate area $S$ and separation $d$, with a substance of relative permittivity $\varepsilon$ between the plates,

$$C = \frac{\varepsilon\varepsilon_0S}{d}.$$

*Derivation* (conditions as in point 4): in the dielectric the field is $E = \sigma/(\varepsilon\varepsilon_0)$ and the voltage $U = Ed = Qd/(\varepsilon\varepsilon_0S)$, so $C = Q/U = \varepsilon\varepsilon_0S/d$. The dielectric increases the capacitance by a factor of $\varepsilon$ because its molecules become polarised and partly cancel the field of the plates.

**8. Connecting capacitors.** In a **parallel** connection the voltage across all of them is the same and the charges add up: $C = C_1 + C_2 + \dots$ In a **series** connection all of them have the same charge and the voltages add up: $1/C = 1/C_1 + 1/C_2 + \dots$ *Proof:* in parallel, $Q = Q_1 + Q_2 + \dots = (C_1 + C_2 + \dots)U$. In series, the inner plates of neighbouring capacitors are connected and together neutral, so induction gives all of them the same charge $Q$ and $U = U_1 + U_2 + \dots = Q(1/C_1 + 1/C_2 + \dots)$. The rules are exactly the opposite of those for resistors:

| connection | common to all | capacitors | resistors |
|---|---|---|---|
| parallel | voltage | $C = C_1 + C_2 + \dots$ | $1/R = 1/R_1 + 1/R_2 + \dots$ |
| series | charge (for resistors, current) | $1/C = 1/C_1 + 1/C_2 + \dots$ | $R = R_1 + R_2 + \dots$ |

**9. The energy of a capacitor.** To charge a capacitor we must do work against the electric force. The stored energy is

$$W = \frac{1}{2}QU = \frac{1}{2}CU^2 = \frac{Q^2}{2C}.$$

*Derivation:* when the charge on the capacitor is $q$, the voltage is $q/C$; to transfer an additional $\mathrm{d}q$ we need work $(q/C)\,\mathrm{d}q$, so $W = \int_0^Q \frac{q}{C}\,\mathrm{d}q = \frac{Q^2}{2C}$. The energy is stored in the electric field: for a parallel-plate capacitor $W = \frac{1}{2}\varepsilon\varepsilon_0\frac{S}{d}(Ed)^2 = \frac{1}{2}\varepsilon\varepsilon_0E^2 \cdot Sd$, so the energy density (energy per volume $Sd$) is $w = \tfrac{1}{2}\varepsilon\varepsilon_0E^2$.

## Rešeni primeri

### Example 1 (easier)

In a crystal of table salt the distance between neighbouring $\mathrm{Na^+}$ and $\mathrm{Cl^-}$ ions is $0.282\,\mathrm{nm}$. What is the electric force between the ions if we treat them as point charges in empty space? What would the force be at the same distance in water with a relative permittivity of $80$? What is the potential energy of the pair in empty space, expressed in electronvolts?

**Podatki:** $q_1 = +e_0$, $q_2 = -e_0$, $e_0 = 1.602 \cdot 10^{-19}\,\mathrm{C}$, $r = 0.282\,\mathrm{nm} = 2.82 \cdot 10^{-10}\,\mathrm{m}$, $\varepsilon = 80$ (water), $1/(4\pi\varepsilon_0) = 8.99 \cdot 10^9\,\mathrm{V\,m/(A\,s)}$
**Iščemo:** the force $F$ in empty space, the force $F_\mathrm{v}$ in water, the potential energy $W_p$ in $\mathrm{eV}$

:::formula
$F = \dfrac{1}{4\pi\varepsilon\varepsilon_0}\dfrac{|q_1q_2|}{r^2}$, $W_p = \dfrac{1}{4\pi\varepsilon_0}\dfrac{q_1q_2}{r}$
:::

**Rešitev:**

1. $F = 8.99 \cdot 10^9 \cdot (1.602 \cdot 10^{-19})^2/(2.82 \cdot 10^{-10})^2\,\mathrm{N} \approx 2.90 \cdot 10^{-9}\,\mathrm{N}$; the force is attractive because the charges are unlike.
2. In water: $F_\mathrm{v} = F/80 \approx 3.6 \cdot 10^{-11}\,\mathrm{N}$, because in a substance of relative permittivity $\varepsilon$ the force is $\varepsilon$ times smaller.
3. $W_p = -8.99 \cdot 10^9 \cdot (1.602 \cdot 10^{-19})^2/2.82 \cdot 10^{-10}\,\mathrm{J} \approx -8.18 \cdot 10^{-19}\,\mathrm{J}$. Here we keep the signs of the charges, because energy is a scalar with a sign, not a magnitude as with the force.
4. In electronvolts: $W_p = -8.18 \cdot 10^{-19}/1.602 \cdot 10^{-19}\,\mathrm{eV} \approx -5.1\,\mathrm{eV}$. A negative energy means a bound state.
5. Answer: each ion acts on the other with an attractive force of approximately $2.9\,\mathrm{nN}$, but in water only about $0.036\,\mathrm{nN}$; the potential energy of the pair is about $-5.1\,\mathrm{eV}$.

### Example 2

A charge of $+4.0\,\mathrm{nC}$ is at the point $(-3.0\,\mathrm{cm}, 0)$ and a charge of $-4.0\,\mathrm{nC}$ at the point $(3.0\,\mathrm{cm}, 0)$. What are the electric field strength (magnitude and direction) and the potential at the point $P = (0, 4.0\,\mathrm{cm})$?

**Podatki:** $Q_1 = +4.0\,\mathrm{nC}$ at $(-0.030\,\mathrm{m}, 0)$; $Q_2 = -4.0\,\mathrm{nC}$ at $(0.030\,\mathrm{m}, 0)$; point $P = (0, 0.040\,\mathrm{m})$; $1/(4\pi\varepsilon_0) = 8.99 \cdot 10^9\,\mathrm{V\,m/(A\,s)}$
**Iščemo:** the vector $\vec{E}$ at the point $P$ and the potential $\varphi_P$

:::formula
$E_k = \dfrac{1}{4\pi\varepsilon_0}\dfrac{|Q_k|}{r_k^2}$, $\vec{E} = \vec{E}_1 + \vec{E}_2$, $\varphi = \dfrac{1}{4\pi\varepsilon_0}\sum_k\dfrac{Q_k}{r_k}$
:::

**Rešitev:**

1. The distance from each charge to $P$: $r = \sqrt{0.030^2 + 0.040^2}\,\mathrm{m} = 0.050\,\mathrm{m}$ (Pythagoras' theorem, because each charge, the origin and $P$ form a right-angled triangle).
2. The magnitude of each field: $E_1 = E_2 = 8.99 \cdot 10^9 \cdot 4.0 \cdot 10^{-9}/0.050^2\,\mathrm{V/m} \approx 1.44 \cdot 10^4\,\mathrm{V/m}$; the magnitudes are equal because the charges are equally large and equally distant.
3. Directions: $\vec{E}_1$ points from $Q_1$ towards $P$, unit vector $(0.6,\,0.8)$. $\vec{E}_2$ points from $P$ towards $Q_2$, unit vector $(0.6,\,-0.8)$, because the field points away from a positive charge and towards a negative one.
4. The sum: $\vec{E} = 1.44 \cdot 10^4\,\mathrm{V/m} \cdot (1.2,\,0) \approx (1.73 \cdot 10^4\,\mathrm{V/m},\,0)$. The vertical components cancel.
5. The potential: $\varphi_P = 8.99 \cdot 10^9\,(4.0 \cdot 10^{-9} - 4.0 \cdot 10^{-9})/0.050\,\mathrm{V} = 0$; potential is a scalar, so the contributions of opposite signs cancel.
6. Answer: the field at the point $P$ has a magnitude of approximately $1.7 \cdot 10^4\,\mathrm{V/m}$ and points parallel to the line joining the charges, from the positive towards the negative one; the potential at $P$ is zero. Zero potential does not mean zero field.

### Example 3 (harder)

In a workshop we build a parallel-plate capacitor from two aluminium plates of area $0.020\,\mathrm{m^2}$, held at a separation of $1.0\,\mathrm{mm}$ by spacers; there is air in between. We charge it to a voltage of $100\,\mathrm{V}$ and disconnect it from the source. Then, parallel to the plates, we push in an insulating slab of relative permittivity $4.0$ and thickness $0.50\,\mathrm{mm}$, so that $0.50\,\mathrm{mm}$ of air remains beside it. What are the capacitance, charge, field strength and energy before the insertion? After the insertion, what are the capacitance, the voltage, the field in the air and in the dielectric, and the energy? How much work has the field done?

**Podatki:** $S = 0.020\,\mathrm{m^2}$, $d = 1.0\,\mathrm{mm} = 1.0 \cdot 10^{-3}\,\mathrm{m}$, $U = 100\,\mathrm{V}$, $\varepsilon = 4.0$, air layer $d_\mathrm{z} = 0.50 \cdot 10^{-3}\,\mathrm{m}$, dielectric layer $d_\mathrm{d} = 0.50 \cdot 10^{-3}\,\mathrm{m}$, $\varepsilon_0 = 8.85 \cdot 10^{-12}\,\mathrm{A\,s/(V\,m)}$, the charge is constant after disconnection
**Iščemo:** $C$, $Q$, $E$, $W$ before the insertion; $C'$, $U'$, the fields $E_\mathrm{z}$ and $E_\mathrm{d}$, $W'$ after the insertion; the work of the field $A$

:::formula
$C = \dfrac{\varepsilon\varepsilon_0S}{d}$, $Q = CU$, $E = U/d$, in series $C' = \dfrac{C_\mathrm{z}C_\mathrm{d}}{C_\mathrm{z} + C_\mathrm{d}}$, $W = \tfrac{1}{2}CU^2 = \dfrac{Q^2}{2C}$
:::

**Rešitev:**

1. $C = 8.85 \cdot 10^{-12} \cdot 0.020/1.0 \cdot 10^{-3}\,\mathrm{F} \approx 1.77 \cdot 10^{-10}\,\mathrm{F} = 177\,\mathrm{pF}$; the factor $\varepsilon$ is $1.0$ because there is air in between.
2. $Q = 1.77 \cdot 10^{-10}\,\mathrm{F} \cdot 100\,\mathrm{V} \approx 1.77 \cdot 10^{-8}\,\mathrm{C}$.
3. $E = 100\,\mathrm{V}/1.0 \cdot 10^{-3}\,\mathrm{m} = 1.0 \cdot 10^5\,\mathrm{V/m}$, because the field between the plates is uniform.
4. $W = \tfrac{1}{2} \cdot 1.77 \cdot 10^{-10}\,\mathrm{F} \cdot (100\,\mathrm{V})^2 \approx 8.85 \cdot 10^{-7}\,\mathrm{J}$.
5. After the insertion the air layer and the dielectric layer are two capacitors connected in series, because the boundary between the layers is an equipotential surface and both layers have the same $\sigma$: $C_\mathrm{z} = 8.85 \cdot 10^{-12} \cdot 0.020/0.50 \cdot 10^{-3}\,\mathrm{F} = 354\,\mathrm{pF}$, $C_\mathrm{d} = 4.0 \cdot 354\,\mathrm{pF} = 1416\,\mathrm{pF}$.
6. $C' = 354 \cdot 1416/(354 + 1416)\,\mathrm{pF} \approx 283\,\mathrm{pF}$.
7. The charge of a disconnected capacitor is constant: $U' = Q/C' = 1.77 \cdot 10^{-8}/2.832 \cdot 10^{-10}\,\mathrm{V} \approx 62.5\,\mathrm{V}$.
8. The fields: $E_\mathrm{z} = \sigma/\varepsilon_0 = 1.77 \cdot 10^{-8}/(8.85 \cdot 10^{-12} \cdot 0.020)\,\mathrm{V/m} = 1.0 \cdot 10^5\,\mathrm{V/m}$ (as before, because $\sigma$ has not changed), $E_\mathrm{d} = E_\mathrm{z}/4.0 = 2.5 \cdot 10^4\,\mathrm{V/m}$. Check: $E_\mathrm{z}d_\mathrm{z} + E_\mathrm{d}d_\mathrm{d} = 50\,\mathrm{V} + 12.5\,\mathrm{V} = 62.5\,\mathrm{V}$ ✓.
9. The energy: $W' = \tfrac{1}{2}QU' = 0.5 \cdot 1.77 \cdot 10^{-8} \cdot 62.5\,\mathrm{J} \approx 5.53 \cdot 10^{-7}\,\mathrm{J}$; we choose the form with $Q$ because the charge is constant.
10. The work of the field: $A = W - W' = 8.85 \cdot 10^{-7} - 5.53 \cdot 10^{-7}\,\mathrm{J} \approx 3.3 \cdot 10^{-7}\,\mathrm{J}$; the energy decreases because the field pulls the polarised slab in between the plates.
11. Answer: before the insertion the capacitance is $177\,\mathrm{pF}$, the charge $17.7\,\mathrm{nC}$, the field strength $1.0 \cdot 10^5\,\mathrm{V/m}$ and the energy $0.89\,\mu\mathrm{J}$. After the insertion the capacitance is $283\,\mathrm{pF}$, the voltage $62.5\,\mathrm{V}$, the field $1.0 \cdot 10^5\,\mathrm{V/m}$ in the air and $2.5 \cdot 10^4\,\mathrm{V/m}$ in the dielectric, and the energy $0.55\,\mu\mathrm{J}$; the field has done about $0.33\,\mu\mathrm{J}$ of work. If the dielectric filled all the space, the voltage would drop to $25\,\mathrm{V}$.

### Example 4: your turn

The cell membrane acts as a capacitor with a specific capacitance of $1.0\,\mu\mathrm{F/cm^2}$. At a resting voltage of $70\,\mathrm{mV}$ there is an excess of charge on each side of the membrane. How many excess singly charged ions are there on each square micrometre of the membrane?

**Podatki:** $C_s = 1.0\,\mu\mathrm{F/cm^2}$ (capacitance per unit area), $U = 70\,\mathrm{mV} = 0.070\,\mathrm{V}$, $S = 1.0\,\mu\mathrm{m^2} = 1.0 \cdot 10^{-12}\,\mathrm{m^2}$, charge of an ion $e_0 = 1.602 \cdot 10^{-19}\,\mathrm{C}$
**Iščemo:** the number of ions $N$ on $1\,\mu\mathrm{m^2}$

:::formula
$Q = CU$, for part of the membrane $C = C_sS$; $N = Q/e_0$
:::

**Rešitev:**

1. Conversion to SI units: $C_s = 1.0 \cdot 10^{-6}\,\mathrm{F}/10^{-4}\,\mathrm{m^2} = 1.0 \cdot 10^{-2}\,\mathrm{F/m^2}$, because $1\,\mathrm{cm^2} = 10^{-4}\,\mathrm{m^2}$.
2. Charge per unit area: $\sigma = C_sU = 1.0 \cdot 10^{-2} \cdot 0.070\,\mathrm{C/m^2} = 7.0 \cdot 10^{-4}\,\mathrm{C/m^2}$, because the relation $Q = CU$ holds for each piece of the membrane separately.
3. Now calculate the charge on $1\,\mu\mathrm{m^2}$ yourself, and from it the number of ions.

:::premisli
How many excess ions are there on a square micrometre?
---
$Q = \sigma S = 7.0 \cdot 10^{-4} \cdot 1.0 \cdot 10^{-12}\,\mathrm{C} = 7.0 \cdot 10^{-16}\,\mathrm{C}$, so $N = Q/e_0 = 7.0 \cdot 10^{-16}/1.602 \cdot 10^{-19} \approx 4.4 \cdot 10^3$ ions. This is a tiny fraction of all the ions in the cell, so the concentration hardly changes when the voltage is established.
:::

## Pogoste napake

- **Adding the magnitudes of fields.** Fields are vectors. In Example 2 adding the magnitudes would give $2.9 \cdot 10^4\,\mathrm{V/m}$ instead of $1.7 \cdot 10^4\,\mathrm{V/m}$.
- **Potential as a vector.** Potential is a scalar with a sign. Zero potential does not mean that the field is zero, and vice versa.
- **Squaring the distance in the potential.** The force and field of a point charge fall off as $1/r^2$, but the potential and potential energy as $1/r$.
- **Units of capacitance.** Ordinary capacitances range from $\mathrm{pF}$ to $\mu\mathrm{F}$; watch the prefixes and give the separation in metres.
- **Connecting capacitors like resistors.** The rules are the opposite of those for resistors.
- **A disconnected or a connected capacitor.** A disconnected capacitor keeps its charge, a connected one its voltage.

## Povzetek

- Coulomb's law: $F = \dfrac{|q_1q_2|}{4\pi\varepsilon\varepsilon_0r^2}$; in a substance of relative permittivity $\varepsilon$ the force is $\varepsilon$ times smaller.
- Field strength $\vec{E} = \vec{F}/q$; point charge $E = |Q|/(4\pi\varepsilon_0r^2)$; we add fields as vectors.
- The potential $\varphi = Q/(4\pi\varepsilon_0r)$ is a scalar; voltage $U = \varphi_A - \varphi_B$, work $A = qU$; $E_x = -\mathrm{d}\varphi/\mathrm{d}x$, uniform field $E = U/d$.
- Capacitor: $C = Q/U$, parallel-plate $C = \varepsilon\varepsilon_0S/d$; in parallel $C = \sum C_k$, in series $1/C = \sum 1/C_k$.
- Energy $W = \tfrac{1}{2}CU^2 = Q^2/(2C)$, energy density $w = \tfrac{1}{2}\varepsilon\varepsilon_0E^2$.

## Za izpit

You must be able to state:

- Coulomb's law in vector form with all its conditions (point charges at rest, empty space or a homogeneous dielectric everywhere around them) and the definition of field strength using a test charge;
- Gauss's law and, using it, the derivation of the field of a large plate and of a parallel-plate capacitor, and the proof that the field in a conductor in equilibrium is zero;
- the definition of potential and voltage, the proof of $A = qU_{AB}$, the derivation of $\varphi = Q/(4\pi\varepsilon_0r)$ and $E = U/d$;
- the definition of capacitance, the derivation of $C = \varepsilon\varepsilon_0S/d$ and of the rules for parallel and series connections;
- the derivation of $W = Q^2/(2C)$ and of the energy density $w = \tfrac{1}{2}\varepsilon\varepsilon_0E^2$.

### Problem 1

We accelerate an electron from rest through a voltage $U_a = 1000\,\mathrm{V}$ and direct it parallel to the plates into the middle of a parallel-plate capacitor with plate length $l = 4.0\,\mathrm{cm}$ and separation $d = 1.0\,\mathrm{cm}$, across which the voltage is $U_p = 50\,\mathrm{V}$. What are the transverse displacement of the electron as it leaves the capacitor and the angle $\vartheta$ through which its path is deflected? Show that the result does not depend on the mass and the magnitude of the charge of the particle. Neglect the edges of the field and the weight; $m_e = 9.11 \cdot 10^{-31}\,\mathrm{kg}$, $e_0 = 1.602 \cdot 10^{-19}\,\mathrm{C}$.

**Rešitev:**

1. The speed after acceleration, from $\tfrac{1}{2}m_ev_0^2 = e_0U_a$: $v_0 = \sqrt{2 \cdot 1.602 \cdot 10^{-19} \cdot 1000/9.11 \cdot 10^{-31}}\,\mathrm{m/s} \approx 1.875 \cdot 10^7\,\mathrm{m/s}$.
2. The field in the capacitor is uniform, $E = U_p/d = 50/0.010\,\mathrm{V/m} = 5.0 \cdot 10^3\,\mathrm{V/m}$, and perpendicular to $v_0$, so the longitudinal velocity does not change.
3. Transverse acceleration: $a = e_0E/m_e = 1.602 \cdot 10^{-19} \cdot 5.0 \cdot 10^3/9.11 \cdot 10^{-31}\,\mathrm{m/s^2} \approx 8.79 \cdot 10^{14}\,\mathrm{m/s^2}$.
4. Time of flight: $t = l/v_0 = 0.040/1.875 \cdot 10^7\,\mathrm{s} \approx 2.13 \cdot 10^{-9}\,\mathrm{s}$.
5. Displacement: $y = \tfrac{1}{2}at^2 = 0.5 \cdot 8.79 \cdot 10^{14} \cdot (2.13 \cdot 10^{-9})^2\,\mathrm{m} \approx 2.0 \cdot 10^{-3}\,\mathrm{m}$; this is less than $d/2 = 5.0\,\mathrm{mm}$, so the electron does not hit the plate.
6. Angle: $\tan\vartheta = at/v_0 = 8.79 \cdot 10^{14} \cdot 2.13 \cdot 10^{-9}/1.875 \cdot 10^7 \approx 0.10$, so $\vartheta \approx 5.7^\circ$.
7. In general, for a particle of charge $q$ and mass $m$: $v_0^2 = 2qU_a/m$ and $a = qU_p/(md)$, so $y = \dfrac{a}{2}\,\dfrac{l^2}{v_0^2} = \dfrac{U_pl^2}{4U_ad}$ and $\tan\vartheta = \dfrac{U_pl}{2U_ad}$; $q$ and $m$ cancel. Check: $50 \cdot 0.040^2/(4 \cdot 1000 \cdot 0.010)\,\mathrm{m} = 2.0 \cdot 10^{-3}\,\mathrm{m}$ ✓.
8. Answer: the electron is displaced by $2.0\,\mathrm{mm}$ and leaves at an angle of about $5.7^\circ$ to the direction of incidence; every particle with a charge of the same sign, accelerated through the same voltage, would have the same path.

### Problem 2

State Gauss's law precisely. Use it to derive the field strength and the capacitance of a parallel-plate capacitor with a dielectric, and prove that the energy of the capacitor is stored in the field with density $w = \tfrac{1}{2}\varepsilon\varepsilon_0E^2$. Say where you use which assumption.

**Rešitev:**

1. Gauss's law: for every closed surface the electric flux through it equals the total charge inside it divided by $\varepsilon_0$; $\mathrm{d}\vec{S}$ points outwards. If a homogeneous dielectric fills all the space containing the field, we write $\varepsilon\varepsilon_0$ instead of $\varepsilon_0$ and count only the free charge on the conductors.
2. Assumption: the plates are large compared with the separation $d$, so far from the edges the field is, by symmetry, perpendicular to the plates.
3. A cylinder with base area $S_0$ around part of one plate: there is no flux through the curved surface (the field is parallel to it), through the two bases it is $2ES_0$, and the charge in the cylinder is $\sigma S_0$; so the field of one plate is $E = \sigma/(2\varepsilon\varepsilon_0)$.
4. Superposition: between plates with $\pm\sigma$ the fields of both plates point from $+$ towards $-$, $E = \sigma/(\varepsilon\varepsilon_0)$; outside they are opposite, $E = 0$.
5. The field is uniform, so $U = Ed = Qd/(\varepsilon\varepsilon_0S)$ and $C = Q/U = \varepsilon\varepsilon_0S/d$.
6. Energy: at charge $q$ the voltage is $q/C$, and transferring $\mathrm{d}q$ requires work $(q/C)\,\mathrm{d}q$, so $W = \int_0^Q (q/C)\,\mathrm{d}q = Q^2/(2C) = \tfrac{1}{2}CU^2$.
7. With $U = Ed$ and the expression for $C$: $W = \tfrac{1}{2}\varepsilon\varepsilon_0\tfrac{S}{d}E^2d^2 = \tfrac{1}{2}\varepsilon\varepsilon_0E^2 \cdot Sd$. The whole field is in the volume $Sd$ between the plates (point 4), so the energy density is $w = W/(Sd) = \tfrac{1}{2}\varepsilon\varepsilon_0E^2$.
8. Answer: $E = \sigma/(\varepsilon\varepsilon_0)$, $C = \varepsilon\varepsilon_0S/d$, $w = \tfrac{1}{2}\varepsilon\varepsilon_0E^2$; we use symmetry (large plates) for the direction of the field and for the zero field outside, and the homogeneous dielectric for the factor $\varepsilon$.

## Drugače: Na sliki

The field of the dipole from Example 2 ($+$ on the left, $-$ on the right, the point $P$ at the top on the perpendicular bisector):

:::risba skica
opis: The dipole from Example 2 in coordinates in centimetres. The charge +4.0 nC is at the point (−3; 0), the charge −4.0 nC at the point (3; 0), and point P is on the perpendicular bisector at (0; 4), 5 cm from each charge. At P the field E₁ of the positive charge points obliquely up and to the right, away from the charge; the field E₂ of the negative charge points obliquely down and to the right, towards the charge. The two arrows are equally long. Their sum E points horizontally to the right and is 1.2 times as long as each of them.
območje: -5,5; -1,6 .. 5,5; 6
enota: 28
črta: -4,5; 0 -> 4,5; 0 | siva
črta: 0; -0,6 -> 0; 5,6 | siva črtkano
črta: -3; 0 -> 0; 4 | črtkano
črta: 3; 0 -> 0; 4 | črtkano
točka: -3; 0 | +4.0 nC | pod | rdeča
točka: 3; 0 | −4.0 nC | pod | modra
napis: -3; -1,2 | −3 cm
napis: 3; -1,2 | 3 cm
napis: 0; -1,2 | 0
napis: -1,7; 2,2 | 5 cm | levo
puščica: 0; 4 -> 0,9; 5,2 | | | rdeča
puščica: 0; 4 -> 0,9; 2,8 | | | modra
puščica: 0; 4 -> 1,8; 4 | | | debelo
napis: 1; 5,2 | E_1 | desno | rdeča
napis: 1; 2,8 | E_2 | desno | modra
napis: 1,9; 4 | E | desno
točka: 0; 4 | P | levo
:::

The field of $+$ points away from it, the field of $-$ towards it; the vertical components cancel, so at $P$ the field points horizontally to the right. The perpendicular bisector of the dipole is an equipotential surface with zero potential. In a parallel-plate capacitor the field lines are parallel and evenly spaced, and the equipotential surfaces are planes parallel to the plates.

## Drugače: Uporaba v stroki

**Gel electrophoresis.** A voltage of $100\,\mathrm{V}$ across a gel $10\,\mathrm{cm}$ long gives a field of $1000\,\mathrm{V/m}$. Negatively charged DNA travels towards the anode, and the gel separates it by size like a sieve.

**Electrophysiology.** A membrane with a thickness of about $5\,\mathrm{nm}$ and a voltage of $70\,\mathrm{mV}$ has a field of $E = U/d \approx 0.070/5 \cdot 10^{-9}\,\mathrm{V/m} = 1.4 \cdot 10^7\,\mathrm{V/m}$ inside it. The specific capacitance is about $1\,\mu\mathrm{F/cm^2}$, so we can estimate the area of the membrane from the capacitance of the cell.

**Electrostatic discharge.** In dry air a spark jumps at about $3 \cdot 10^6\,\mathrm{V/m}$ and can destroy a chip, which is why we wear earthed wrist straps when working with electronics.

## Drugače: Bolj natančno

**Potential from the field.** Since $\oint\vec{E} \cdot \mathrm{d}\vec{s} = 0$, the potential is well defined:

$$\varphi(\vec{r}) = -\int_{\infty}^{\vec{r}}\vec{E} \cdot \mathrm{d}\vec{s}, \qquad \vec{E} = -\nabla\varphi.$$

**The dipole.** A pair of charges $\pm q$ at a distance $l$ has a **dipole moment** $\vec{p} = q\vec{l}$ (from $-$ towards $+$). Far from the dipole the potential falls off as $1/r^2$ and the field as $1/r^3$. In an external uniform field a torque $\vec{M} = \vec{p} \times \vec{E}$ acts on the dipole, and it has the energy $W = -\vec{p} \cdot \vec{E}$. Polar molecules (water: $p \approx 6.2 \cdot 10^{-30}\,\mathrm{A\,s\,m}$) therefore align in a field; this is the microscopic origin of the relative permittivity.

## Preveri se

? We double the distance between two point charges. How does the force between them change?
- It is halved.
~ You are assuming that the force falls linearly with distance; the Coulomb force falls with the square of the distance.
+ It decreases to a quarter.
- It stays the same.
~ The charges have indeed not changed, but the force also depends on the distance between them.
> $F \propto 1/r^2$, so at twice the distance the force is $1/2^2 = 1/4$ of the original one.

? The voltage between plates at a separation of $4.0\,\mathrm{mm}$ is $200\,\mathrm{V}$. What is the field strength?
+ $5.0 \cdot 10^4\,\mathrm{V/m}$
- $800\,\mathrm{V/m}$
~ This is $U \cdot d$ with the separation in millimetres: you multiplied the voltage by the separation instead of dividing by it.
- $50\,\mathrm{V/m}$
~ You left the separation in millimetres; in $E = U/d$ the separation $d$ must be in metres.
> $E = U/d = 200\,\mathrm{V}/0.0040\,\mathrm{m} = 5.0 \cdot 10^4\,\mathrm{V/m}$. You get $50\,\mathrm{V/m}$ if you do not convert the separation to metres.

? How much energy does a capacitor of capacitance $10\,\mu\mathrm{F}$ store at a voltage of $12\,\mathrm{V}$?
- $1.44\,\mathrm{mJ}$
~ You left out the factor $\tfrac{1}{2}$: the voltage rises from zero during charging, so the work is only half of $CU^2$.
+ $0.72\,\mathrm{mJ}$
- $0.06\,\mathrm{mJ}$
~ This is $\tfrac{1}{2}CU$; in the formula for the energy the voltage is squared.
> $W = \tfrac{1}{2}CU^2 = \tfrac{1}{2} \cdot 10 \cdot 10^{-6} \cdot 144\,\mathrm{J} = 0.72\,\mathrm{mJ}$. $1.44\,\mathrm{mJ}$ is $CU^2$ without the factor $\tfrac{1}{2}$.

? We connect capacitors of capacitance $2.0\,\mu\mathrm{F}$ and $3.0\,\mu\mathrm{F}$ in series. What is the equivalent capacitance?
- $5.0\,\mu\mathrm{F}$
~ You added the capacitances as for resistors in series; for capacitors this holds for a parallel connection.
- $6.0\,\mu\mathrm{F}$
~ This is only the numerator $C_1C_2$ of the formula $C = C_1C_2/(C_1 + C_2)$; you forgot to divide by the sum.
+ $1.2\,\mu\mathrm{F}$
> $1/C = 1/2.0 + 1/3.0 = 5/6\,\mu\mathrm{F}^{-1}$, so $C = 1.2\,\mu\mathrm{F}$. $5.0\,\mu\mathrm{F}$ holds for a parallel connection.

? We disconnect a charged capacitor from the source and move the plates apart to twice the separation. What happens to the voltage between the plates?
- It stays the same.
~ The voltage stays the same only if the capacitor is connected to the source; a disconnected one keeps its charge.
+ It doubles.
- It is halved.
~ It is the capacitance that is halved, not the voltage; at constant charge $U = Q/C$, so a smaller capacitance means a larger voltage.
> $C = \varepsilon\varepsilon_0S/d$ is halved when the separation is doubled. The charge of a disconnected capacitor is constant, so $U = Q/C$ doubles; the field $E = U/d$ stays the same.

:::simboli
\vec{F} | vector of the electric force | | N
\vec{e}_{12} | unit vector from q₁ towards q₂ | | –
F | electric force between the charges | F = \frac{1}{4\pi\varepsilon_0}\,\frac{\lvert q_1q_2\rvert}{r^2} | N
\varepsilon_0 | electric constant (permittivity of free space) | | A\,s/(V\,m) | 8{,}85 · 10⁻¹² A s/(V m)
\varepsilon | relative permittivity of the substance | | – | water: approximately 80
q_1, q_2 | point charges | | C
q | test charge | | C
Q | charge that creates the field | | C | for a capacitor, the charge on a plate
Q_k | charge of the k-th point charge | | C
r | distance from the charge | | m
\vec{r} | position vector of the point | | m
r_k | distance from the k-th charge | | m
k | number of the charge | | – | index in the sum
\vec{E} | vector of the electric field strength | \vec{E} = \frac{\vec{F}}{q} | V/m
\vec{E}_1, \vec{E}_2 | field strengths of the individual charges | | V/m | the total field is their vector sum
E | electric field strength | E = \frac{1}{4\pi\varepsilon_0}\,\frac{\lvert Q\rvert}{r^2} | V/m | uniform field: E = U/d
E_x | component of the field in the x direction | E_x = -\frac{\mathrm{d}\varphi}{\mathrm{d}x} | V/m
E_k | field strength of the k-th charge | E_k = \frac{1}{4\pi\varepsilon_0}\frac{\lvert Q_k\rvert}{r_k^2} | V/m | not kinetic energy
x | coordinate along the x-axis | | m
\sigma | surface charge density | \sigma = \frac{Q}{S} | C/m^2
S | area of a plate | | m^2
A | work done by the electric force | A = qU_{AB} | J
U_{AB} | voltage between points A and B | U_{AB} = \varphi_A - \varphi_B | V
U | voltage between the plates of the capacitor | | V
\varphi | electric potential | \varphi = \frac{1}{4\pi\varepsilon_0}\,\frac{Q}{r} | V | potential energy per unit charge
C | capacitance of the capacitor | C = \frac{Q}{U} | F
C_s | capacitance per unit area of the membrane | | F/m^2 | in the problem 1.0 µF/cm²
d | separation of the plates | | m
W | energy of the charged capacitor | W = \frac{1}{2}QU = \frac{1}{2}CU^2 = \frac{Q^2}{2C} | J
W_p | potential energy of the charge | W_p = q\varphi | J
\vec{s} | displacement (path element) | | m
N | number of ions | N = \frac{Q}{e_0} | –
e_0 | elementary charge | | C | 1{,}602 · 10⁻¹⁹ C
:::
