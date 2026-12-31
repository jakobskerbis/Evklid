---
izvirnik: e460d7ee4269
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A steel weight lies at the bottom of a lake, under several metres of water and mud. A boat above it tows a magnetometer, which shows a deviation of a few tens of nanoteslas. This is about a thousandth of the Earth's field, but enough for the divers to know where to look.

A few hundred kilometres higher a satellite flies with a similar instrument. It measures a field that comes mainly from the Earth's liquid core, thousands of kilometres deep. Exactly how the currents flow there, nobody knows.

The two instruments look at what seem to be completely different sources. Yet the two records have a common structure: to a first approximation each field is determined by **a single vector** and falls with the third power of the distance. We will show why the details of the current disappear from far away. We will also see why the deviation above the weight depends mainly on its size and shape and only slightly on the type of steel.

## Razlaga

You already know the magnetic field of a straight wire, a circular loop and a long solenoid. Now we look for the field of an **arbitrary** steady current distribution, in empty space and in matter.

### Picture: a loop from close up and from far away

The drawing shows the field lines of a loop in a plane that contains its axis. At the cross the current flows into the plane of the drawing, at the dot out of it.

:::risba skica
opis: Cross-section of a circular loop of radius 1. The left-hand point of the loop is a dot (current out of the plane of the drawing), the right-hand one is a cross (current into the plane). Through the middle of the loop the field lines go upwards, outside the loop downwards. Around each cross-section of the wire there is a closed field line in the shape of a slightly squashed circle, while the wider field lines spread out from the loop as for a dipole.
območje: -3,3; -2,3 .. 3,3; 2,3
enota: 44
črta: 0; -2,2 -> 0; 2,2 | modra
črta: 0,81; -2,21 -> 0,67; -1,91 -> 0,55; -1,60 -> 0,43; -1,29 -> 0,34; -0,98 -> 0,26; -0,66 -> 0,22; -0,33 -> 0,20; 0 -> 0,22; 0,33 -> 0,26; 0,66 -> 0,34; 0,98 -> 0,43; 1,29 -> 0,55; 1,60 -> 0,67; 1,91 -> 0,81; 2,21 | modra
črta: -0,81; -2,21 -> -0,67; -1,91 -> -0,55; -1,60 -> -0,43; -1,29 -> -0,34; -0,98 -> -0,26; -0,66 -> -0,22; -0,33 -> -0,20; 0 -> -0,22; 0,33 -> -0,26; 0,66 -> -0,34; 0,98 -> -0,43; 1,29 -> -0,55; 1,60 -> -0,67; 1,91 -> -0,81; 2,21 | modra
črta: 3,21; -1,63 -> 2,95; -1,68 -> 2,69; -1,70 -> 2,43; -1,69 -> 2,19; -1,66 -> 1,93; -1,60 -> 1,69; -1,52 -> 1,45; -1,41 -> 1,23; -1,27 -> 1,02; -1,11 -> 0,84; -0,93 -> 0,69; -0,73 -> 0,56; -0,50 -> 0,48; -0,26 -> 0,45; 0 -> 0,48; 0,26 -> 0,56; 0,50 -> 0,69; 0,73 -> 0,84; 0,93 -> 1,02; 1,11 -> 1,23; 1,27 -> 1,45; 1,41 -> 1,69; 1,52 -> 1,93; 1,60 -> 2,19; 1,66 -> 2,43; 1,69 -> 2,69; 1,70 -> 2,95; 1,68 -> 3,21; 1,63 | modra
črta: -3,21; -1,63 -> -2,95; -1,68 -> -2,69; -1,70 -> -2,43; -1,69 -> -2,19; -1,66 -> -1,93; -1,60 -> -1,69; -1,52 -> -1,45; -1,41 -> -1,23; -1,27 -> -1,02; -1,11 -> -0,84; -0,93 -> -0,69; -0,73 -> -0,56; -0,50 -> -0,48; -0,26 -> -0,45; 0 -> -0,48; 0,26 -> -0,56; 0,50 -> -0,69; 0,73 -> -0,84; 0,93 -> -1,02; 1,11 -> -1,23; 1,27 -> -1,45; 1,41 -> -1,69; 1,52 -> -1,93; 1,60 -> -2,19; 1,66 -> -2,43; 1,69 -> -2,69; 1,70 -> -2,95; 1,68 -> -3,21; 1,63 | modra
črta: 0,70; 0 -> 0,71; 0,09 -> 0,74; 0,18 -> 0,78; 0,26 -> 0,85; 0,34 -> 0,92; 0,40 -> 0,99; 0,44 -> 1,09; 0,48 -> 1,17; 0,50 -> 1,26; 0,51 -> 1,36; 0,50 -> 1,45; 0,48 -> 1,54; 0,44 -> 1,62; 0,39 -> 1,69; 0,34 -> 1,75; 0,26 -> 1,79; 0,18 -> 1,82; 0,08 -> 1,83; 0 -> 1,82; -0,08 -> 1,79; -0,18 -> 1,75; -0,26 -> 1,69; -0,34 -> 1,62; -0,39 -> 1,54; -0,44 -> 1,45; -0,48 -> 1,36; -0,50 -> 1,26; -0,51 -> 1,17; -0,50 -> 1,09; -0,48 -> 0,99; -0,44 -> 0,92; -0,40 -> 0,85; -0,34 -> 0,78; -0,26 -> 0,74; -0,18 -> 0,71; -0,09 -> 0,70; 0 | modra
črta: -0,70; 0 -> -0,71; 0,09 -> -0,74; 0,18 -> -0,78; 0,26 -> -0,85; 0,34 -> -0,92; 0,40 -> -0,99; 0,44 -> -1,09; 0,48 -> -1,17; 0,50 -> -1,26; 0,51 -> -1,36; 0,50 -> -1,45; 0,48 -> -1,54; 0,44 -> -1,62; 0,39 -> -1,69; 0,34 -> -1,75; 0,26 -> -1,79; 0,18 -> -1,82; 0,08 -> -1,83; 0 -> -1,82; -0,08 -> -1,79; -0,18 -> -1,75; -0,26 -> -1,69; -0,34 -> -1,62; -0,39 -> -1,54; -0,44 -> -1,45; -0,48 -> -1,36; -0,50 -> -1,26; -0,51 -> -1,17; -0,50 -> -1,09; -0,48 -> -0,99; -0,44 -> -0,92; -0,40 -> -0,85; -0,34 -> -0,78; -0,26 -> -0,74; -0,18 -> -0,71; -0,09 -> -0,70; 0 | modra
puščica: 0; 1,2 -> 0; 1,75 |  | desno | modra
puščica: 1,83; 0,1 -> 1,83; -0,2 |  | desno | modra
puščica: -1,83; 0,1 -> -1,83; -0,2 |  | levo | modra
krog: 1; 0 | 0,13 | oranžna
krog: -1; 0 | 0,13 | oranžna
črta: 0,91; -0,09 -> 1,09; 0,09 | oranžna
črta: 0,91; 0,09 -> 1,09; -0,09 | oranžna
točka: -1; 0 |  | nad | oranžna
napis: 2,55; 0 | current I | sredina
podnapis: Field lines of a circular loop in a plane through its axis
:::

We see two properties at once. The field lines do not begin or end anywhere, but they do swirl around the places where current flows. These are the contents of the two basic equations.

### The equations and the condition for them

We describe the current by the **current density** $\vec j(\vec r)$: the current through a surface $\Sigma$ is $I = \int_\Sigma\vec j\cdot\mathrm d\vec a$. We denote the surface element by $\mathrm d\vec a$, because the letter $\vec A$ belongs to the potential.

The **basic laws of magnetostatics** for empty space with currents are

$$\nabla\cdot\vec B = 0$$

$$\nabla\times\vec B = \mu_0\vec j$$

The second is **Ampère's law in differential form**. The divergence of a curl is zero, so the law requires

$$\nabla\cdot\vec j = 0$$

This is the **condition of steady current**: charge does not accumulate anywhere. Where it is not satisfied, Ampère's law in this form does not hold.

### Vector potential

A field with no divergence in all of space can be written as the curl of another field:

$$\vec B = \nabla\times\vec A$$

**Definition.** $\vec A$ is the **vector potential** of the magnetic field (unit $\mathrm{T\,m}$).

The potential is not unique. The curl of a gradient is zero, so $\vec A' = \vec A + \nabla\chi$ with any twice continuously differentiable function $\chi$ gives the same field $\vec B$. This replacement is called a **gauge transformation**. We use the freedom to choose the **Coulomb gauge**

$$\nabla\cdot\vec A = 0$$

This is possible: if the original $\vec A$ does not satisfy the condition, we find a $\chi$ that solves Poisson's equation $\nabla^2\chi = -\nabla\cdot\vec A$.

We substitute the potential into Ampère's law. Since $\nabla\times(\nabla\times\vec A) = \nabla(\nabla\cdot\vec A) - \nabla^2\vec A$, what remains is

$$\nabla^2\vec A = -\mu_0\vec j$$

In Cartesian components these are three Poisson equations, as in electrostatics. The solution is the same too.

**Theorem.** Let $\vec j$ be smooth, non-zero only in a bounded region, and $\nabla\cdot\vec j = 0$. Then

$$\vec A(\vec r) = \frac{\mu_0}{4\pi}\int\frac{\vec j(\vec r\,')}{\lvert\vec r - \vec r\,'\rvert}\,\mathrm dV'$$

is the potential in the Coulomb gauge, and its field is

$$\vec B(\vec r) = \frac{\mu_0}{4\pi}\int\frac{\vec j(\vec r\,')\times(\vec r - \vec r\,')}{\lvert\vec r - \vec r\,'\rvert^3}\,\mathrm dV'$$

The second formula is the **Biot–Savart law**. This is the only solution of both laws that decays to zero at infinity.

**Proof.** Let $\vec R = \vec r - \vec r\,'$. Each component of $\vec A$ solves Poisson's equation. We have to check the gauge:

- $\nabla\cdot\dfrac{\vec j(\vec r\,')}{R} = \vec j\cdot\nabla\dfrac{1}{R} = -\vec j\cdot\nabla'\dfrac{1}{R}$, because $R$ depends only on the difference.
- Because of $\nabla'\cdot\vec j = 0$ this equals $-\nabla'\cdot\dfrac{\vec j}{R}$.
- Using Gauss's theorem, we convert the volume integral to one over a surface outside the currents, where $\vec j = 0$. So $\nabla\cdot\vec A = 0$.

We obtain the field with the curl: $\nabla\times\dfrac{\vec j(\vec r\,')}{R} = \nabla\dfrac{1}{R}\times\vec j = -\dfrac{\vec R}{R^3}\times\vec j = \dfrac{\vec j\times\vec R}{R^3}$.

The difference of two solutions has zero divergence and zero curl, so each of its components is harmonic. A harmonic function that decays to zero at infinity is zero everywhere. $\blacksquare$

For a thin wire we replace $\vec j\,\mathrm dV'$ by $I\,\mathrm d\vec l\,'$ and obtain the form you know.

### When Ampère's law determines the field

We integrate the differential form over a surface $\Sigma$ with boundary $C$ and use Stokes' theorem:

$$\oint_C\vec B\cdot\mathrm d\vec l = \mu_0\int_\Sigma\vec j\cdot\mathrm d\vec a$$

The law holds for every closed path. Because of $\nabla\cdot\vec j = 0$ it does not matter which surface we stretch over it. But to obtain the field from one number, $B$ must be known on the path up to a single unknown. This is ensured by symmetry.

**Mirror rule.** If the current distribution does not change under reflection in a plane, then at the points of that plane $\vec B$ is perpendicular to it. The reason is the vector product: a reflection that preserves the current reverses the in-plane components of $\vec B$ and preserves the perpendicular one.

- **Long straight cylinder** with an axially symmetric current along the axis: the path is a circle of radius $s$, $B = \dfrac{\mu_0I_{\mathrm{enc}}}{2\pi s}$.
- **Long solenoid** with $n$ turns per metre: outside the field is negligible, the path is a rectangle across the wall, inside $B = \mu_0nI$.
- **Large plane** with current $K$ per unit width: the path is a rectangle across the plane, $B = \tfrac{1}{2}\mu_0K$.

Here $s$ is the distance from the axis, $I_{\mathrm{enc}}$ the enclosed current and $K$ the **surface current density** in $\mathrm{A/m}$. For a long straight wire the integral for $\vec A$ diverges, because the current is not bounded. The potential exists nevertheless: $A_z = -\dfrac{\mu_0I}{2\pi}\ln\dfrac{s}{s_0}$ with an arbitrary distance $s_0$.

:::premisli
A straight wire of finite length carries a current $I$. On the perpendicular bisector of the wire the field given by the Biot–Savart law is smaller than $\mu_0I/(2\pi s)$, although a circle around the wire encloses the whole current $I$. Why does Ampère's law fail here?
---
A piece of wire on its own is not a steady current distribution: charge accumulates at its ends, so $\nabla\cdot\vec j \neq 0$. We can stretch a surface that goes past the end of the wire and is not pierced by the current, so the “enclosed current” is not even defined. For a piece, the Biot–Savart formula gives only a contribution to the field. When we close the circuit, the two routes agree.
:::

### From far away every loop becomes a dipole

Let the point of observation be far from a bounded current, $r \gg r'$. We expand $\dfrac{1}{\lvert\vec r - \vec r\,'\rvert} \approx \dfrac{1}{r} + \dfrac{\vec r\cdot\vec r\,'}{r^3}$.

The first term gives $\int\vec j\,\mathrm dV'$. Since $j_i = \nabla'\cdot(x_i'\,\vec j)$, this integral is zero by Gauss's theorem: there is no magnetic “charge”. Similarly, from $\nabla'\cdot(x_i'x_l'\,\vec j) = x_l'j_i + x_i'j_l$ it follows that $\int(x_l'j_i + x_i'j_l)\,\mathrm dV' = 0$. In the second term the symmetric part therefore drops out. The antisymmetric part remains, which because of $(\vec r\,'\times\vec j)\times\vec r = (\vec r\cdot\vec r\,')\,\vec j - (\vec r\cdot\vec j)\,\vec r\,'$ we write with a vector product:

$$\int(\vec r\cdot\vec r\,')\,\vec j\,\mathrm dV' = \vec m\times\vec r$$

**Definition.** The **magnetic dipole moment** of a current is

$$\vec m = \frac{1}{2}\int\vec r\,'\times\vec j\,\mathrm dV'$$

For a plane loop of area $S$ we have $m = IS$, and the direction is given by the right-hand rule. The potential and field of a dipole are

$$\vec A = \frac{\mu_0}{4\pi}\frac{\vec m\times\vec r}{r^3}$$

$$\vec B = \frac{\mu_0}{4\pi}\frac{3(\vec m\cdot\hat r)\hat r - \vec m}{r^3}$$

where $\hat r = \vec r/r$. On the axis of the dipole the field is twice as strong as at the same distance in the equatorial plane. When $\vec m = 0$, the next non-zero term dominates, and it falls even faster.

### Force and torque

The force on a current in an external field is $\vec F = \int\vec j\times\vec B\,\mathrm dV$. In a uniform field, because of $\int\vec j\,\mathrm dV = 0$, the total force on a closed current is zero. What remains is the **torque**

$$\vec\tau = \vec m\times\vec B$$

In a non-uniform field a force acts on a small dipole; in the derivative $\vec m$ is held constant:

$$\vec F = \nabla(\vec m\cdot\vec B)$$

The torque and the force follow from the potential energy $W_p = -\vec m\cdot\vec B$ of a dipole with a constant moment. Such a dipole tries to turn into the direction of the field and, once aligned, to slide to where the field is stronger.

### Matter: $\vec B$, $\vec H$ and $\vec M$

**Magnetisation** $\vec M$ is the magnetic moment per unit volume (unit $\mathrm{A/m}$). We divide a piece of matter into dipoles $\vec M\,\mathrm dV'$ and add up their potentials. Integrating by parts, we obtain the potential of two current distributions, the **bound currents**:

$$\vec j_{\mathrm{bound}} = \nabla\times\vec M$$

$$\vec K_{\mathrm{bound}} = \vec M\times\hat n$$

The second flows along the surface, and $\hat n$ is the outward normal. The picture is simple: inside a uniformly magnetised piece the small current loops of neighbours cancel, while at the edge an uncancelled circulating current remains.

We write Ampère's law with all the currents, $\nabla\times\vec B = \mu_0(\vec j_{\mathrm{free}} + \nabla\times\vec M)$, where $\vec j_{\mathrm{free}}$ are the **free currents**, which we drive through conductors.

**Definition.** The **magnetic field strength** is

$$\vec H = \frac{\vec B}{\mu_0} - \vec M$$

It satisfies $\nabla\times\vec H = \vec j_{\mathrm{free}}$, or $\oint\vec H\cdot\mathrm d\vec l = I_{\mathrm{pr}}$. The curl of $\vec H$ is therefore determined by the free currents alone. The divergence, however, is not necessarily zero: $\nabla\cdot\vec H = -\nabla\cdot\vec M$.

In a **linear isotropic** substance $\vec M = \chi\vec H$ and $\vec B = \mu_0\mu_r\vec H$ with $\mu_r = 1 + \chi$.

- A **diamagnetic** substance is magnetised against the field, usually very weakly: water has $\chi = -9.0 \cdot 10^{-6}$.
- A **paramagnetic** substance is weakly magnetised in the direction of the field; $\chi$ is positive and usually small.
- A **ferromagnetic** substance is strongly magnetised; $\chi$ is not constant, and saturation and hysteresis appear.

The value for water holds at $20\,^\circ\mathrm C$. For a ferromagnetic substance $\chi$ is only an approximation in a weak field. A permanent magnet has $\vec M$ even without an external field, so the relation $\vec M = \chi\vec H$ does not hold for it.

### At the boundary of two substances

Let the normal $\hat n$ point from substance 1 into substance 2. We apply the laws to a shallow box and to a narrow loop that extend across the boundary:

$$\hat n\cdot(\vec B_2 - \vec B_1) = 0$$

$$\hat n\times(\vec H_2 - \vec H_1) = \vec K_{\mathrm{pr}}$$

The perpendicular component of $\vec B$ is continuous. The tangential component of $\vec H$ is continuous if no free surface current flows along the boundary.

### Demagnetisation

A sphere of radius $R$ is uniformly magnetised with $\vec M$ in the $z$ direction. There are no free currents, so $\nabla\times\vec H = 0$ and $\vec H = -\nabla\psi$, where the **magnetic scalar potential** $\psi$ solves Laplace's equation inside and outside the sphere.

**Derivation.** We try the simplest form: inside $\psi = Cz$, outside a dipole $\psi = CR^3z/r^3$. At the surface the two potentials are equal, so the tangential $\vec H$ is continuous. The normal component of $\vec B$ is $\mu_0(M - C)\cos\vartheta$ inside and $2\mu_0C\cos\vartheta$ outside; $\vartheta$ is the angle from the axis. They are equal when $C = M/3$. We have found a solution that satisfies all the conditions and decays at infinity; there is no other. Therefore inside the sphere

$$\vec H = -\frac{1}{3}\vec M$$

$$\vec B = \frac{2}{3}\mu_0\vec M$$

and outside the field is exactly that of a dipole with $m = \frac{4\pi}{3}R^3M$, right from the surface outwards. $\blacksquare$

The field $\vec H$ in the sphere points **against** the magnetisation. We call it the **demagnetising field**. In an ellipsoid with uniform magnetisation along one of its principal axes it is uniform, and in an external field $H_0$

$$H = H_0 - NM$$

The **demagnetising factor** $N$ depends on the shape; the sum over the three principal axes is $1$.

| Shape | Direction of $\vec M$ | $N$ |
|---|---|---|
| sphere | any | $\frac{1}{3}$ |
| long rod | lengthwise, crosswise | $0$, $\frac{1}{2}$ |
| thin plate | perpendicular | $1$ |

In a linear substance it follows from $M = \chi H$ that

$$M = \frac{\chi H_0}{1 + N\chi}$$

When $N\chi \gg 1$, we have $M \approx H_0/N$: the magnetisation is determined by the shape, not by the substance.

:::premisli
In a steel sphere with $\mu_r = 300$ and no permanent magnetisation we replace the steel by another with $\mu_r = 3000$. By how much does the deviation that the sphere causes above itself in the Earth's field increase?
---
By less than one per cent. For a sphere $M = 3\frac{\mu_r - 1}{\mu_r + 2}H_0$. The fraction is $0.990$ in the first case and $0.999$ in the second. A substance ten times more susceptible has approximately ten times smaller $H$ inside, while $M$ remains almost $3H_0$.
:::

And what about the shape? In your mind reshape the sphere made of steel with $\mu_r = 300$ into an elongated ellipsoid with an axis ratio of $5 : 1$ and the same volume, with the field along its axis. First predict the deviation $2.00\,\mathrm m$ above the centre and drive the boat over the body. Then vary $\mu_r$ for the same shape, and after that vary the shape for the same $\mu_r$. Notice for which shape replacing the substance makes the greatest difference, and explain this with the product $N\chi$.

:::skica oblika-in-jeklo/odklon
opis: Interactive sketch. On the left is a steel body in the Earth's field of 48.3 microteslas with field lines passing through the body, on the right a graph of the deviation measured by a magnetometer on a boat 2 m above the centre of the body. The student chooses a shape, from a 1 : 5 plate through a sphere to a 5 : 1 rod of the same volume, and a relative permeability from 30 to 3000, predicts the deviation and drives the boat. The sphere gives a deviation of 40.3 nT at 300 and 40.7 nT at 3000; the 5 : 1 rod gives 243 and 256 nT, the 1 : 5 plate approximately 18 nT both times.
:::

### Energy of the magnetic field

When the current is increased, an electric field $\vec E$ is induced, and the source must do work against it (in addition to Joule losses) with a power of $-\int\vec j_{\mathrm{free}}\cdot\vec E\,\mathrm dV$. We substitute $\vec j_{\mathrm{free}} = \nabla\times\vec H$, integrate by parts and use the law of induction $\nabla\times\vec E = -\partial\vec B/\partial t$. For slow changes and a bounded source the work is

$$\delta W = \int\vec H\cdot\delta\vec B\,\mathrm dV$$

In a linear substance we add up the contributions from zero to the final field:

$$W = \frac{1}{2}\int\vec H\cdot\vec B\,\mathrm dV = \frac{1}{2}\int\vec j_{\mathrm{free}}\cdot\vec A\,\mathrm dV$$

The energy density in empty space is $w = \dfrac{B^2}{2\mu_0}$. For a single loop $W = \frac{1}{2}LI^2$, which is a convenient route to the inductance $L$. We obtain the force on a movable part from a small displacement: at **constant flux** the source does no work and $F_x = -\partial W/\partial x$; at **constant current** in a linear system the source does twice the work and $F_x = +\partial W/\partial x$. The force is the same in both cases.

## Rešeni primeri

Throughout we use $\mu_0 = 1.25664 \cdot 10^{-6}\,\mathrm{V\,s/(A\,m)}$, so $\mu_0/(4\pi) = 1.00000 \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$.

### Example 1 (easier): the Earth as a dipole

The dipole part of the Earth's field (IGRF-14 model, epoch 2025) has a flux density of $B_e = 29.73\,\mathrm{\mu T}$ on the magnetic equator at the surface; the radius of the Earth in the model is $6371.2\,\mathrm{km}$. (a) What is the dipole moment? (b) What is the dipole field above the equator at a height of $450\,\mathrm{km}$? (c) What field and what angle below the horizontal does the dipole predict in Ljubljana, at magnetic latitude $\lambda = 45.72^\circ$?

**Podatki:** $B_e = 29.73\,\mathrm{\mu T}$, $a = 6371.2\,\mathrm{km}$, height $h = 450\,\mathrm{km}$, $\lambda = 45.72^\circ$
**Iščemo:** $m$, $B(h)$, $B(\lambda)$, inclination $\beta$

:::formula
$B_e = \dfrac{\mu_0m}{4\pi a^3}$, $\quad B = B_e\sqrt{1 + 3\sin^2\lambda}$, $\quad \tan\beta = 2\tan\lambda$
:::

**Rešitev:**

1. (a) In the equatorial plane $\vec m\cdot\hat r = 0$, so $m = B_ea^3/10^{-7}$. With $a^3 \approx 2.5862 \cdot 10^{20}$ (in $\mathrm{m^3}$) we have $m \approx 7.69 \cdot 10^{22}\,\mathrm{A\,m^2}$.
2. (b) The field falls as $r^{-3}$: $29.73 \cdot (6371.2/6821.2)^3 \approx 24.2$ (in $\mathrm{\mu T}$).
3. (c) The components of the dipole are the radial $2B_e\sin\lambda$ and the horizontal $B_e\cos\lambda$. The square root of the sum of their squares gives the second formula, and their ratio the third.
4. Magnitude: $29.73 \cdot \sqrt{1 + 3 \cdot 0.7159^2} \approx 47.4$ (in $\mathrm{\mu T}$). Inclination: $\beta \approx 64.0^\circ$.
5. Answer: the moment is $7.69 \cdot 10^{22}\,\mathrm{A\,m^2}$, and at the height of the satellite the field is $24.2\,\mathrm{\mu T}$. In Ljubljana the dipole predicts $47.4\,\mathrm{\mu T}$ and $64.0^\circ$, the full IGRF model $48.3\,\mathrm{\mu T}$ and $62.7^\circ$. So here one vector describes the field to within a few per cent. Elsewhere it can be considerably worse: in southern Brazil the dipole predicts $34\,\mathrm{\mu T}$, but the IGRF model only $22\,\mathrm{\mu T}$.

### Example 2: a weight at the bottom of a lake

A solid steel sphere of radius $15.0\,\mathrm{cm}$ lies in the Earth's field of $48.3\,\mathrm{\mu T}$. Take a linear substance with $\mu_r = 300$ and no permanent magnetisation (made-up value). (a) What moment does it acquire? (b) What additional field does it cause $2.00\,\mathrm m$ from its centre in the direction of the Earth's field? (c) Up to what distance is it detected by a magnetometer that can resolve $1.0\,\mathrm{nT}$ in this direction?

**Podatki:** $R = 0.150\,\mathrm m$, $B_0 = 48.3\,\mathrm{\mu T}$, $\mu_r = 300$, $r = 2.00\,\mathrm m$, threshold $1.0\,\mathrm{nT}$
**Iščemo:** $m$, $\Delta B$, $r_{\mathrm{max}}$

:::formula
$M = \dfrac{\chi H_0}{1 + \chi/3} = 3\,\dfrac{\mu_r - 1}{\mu_r + 2}\,H_0$, $\quad \Delta B = \dfrac{\mu_0m}{2\pi r^3}$ on the axis
:::

**Rešitev:**

1. (a) The external field is $H_0 = B_0/\mu_0 = 48.3 \cdot 10^{-6}/(1.25664 \cdot 10^{-6}) \approx 38.4$ (in $\mathrm{A/m}$).
2. The sphere is an ellipsoid with $N = 1/3$, so $M = 3 \cdot \frac{299}{302} \cdot 38.44 \approx 114.2$ (in $\mathrm{A/m}$).
3. The volume is $0.01414\,\mathrm{m^3}$, the moment $m = 114.2 \cdot 0.01414 \approx 1.61$ (in $\mathrm{A\,m^2}$).
4. (b) Outside the sphere the field is exactly a dipole field. On the axis $\Delta B = 2 \cdot 10^{-7} \cdot 1.614/2.00^3 \approx 4.035 \cdot 10^{-8}$ (in $\mathrm T$), that is $40.35\,\mathrm{nT}$.
5. (c) The deviation may fall by a factor of $40.35$, to $1.0\,\mathrm{nT}$. From $\Delta B \propto r^{-3}$ it follows that $r_{\mathrm{max}} = 2.00 \cdot 40.35^{1/3} \approx 6.9$ (in metres).
6. Answer: the moment is $1.61\,\mathrm{A\,m^2}$, the deviation at $2\,\mathrm m$ is $40\,\mathrm{nT}$, the range $6.9\,\mathrm m$. For twice the range we would need an instrument eight times as sensitive. The deviation depends only slightly on $\mu_r$, but is proportional to the volume.

### Example 3 (exam level): the steel armour of a submarine cable

A current $I = 800\,\mathrm A$ flows along the long straight core of a direct-current submarine cable; the return conductor is far away. The core has radius $20\,\mathrm{mm}$, around it is insulation, and from radius $b_1 = 45\,\mathrm{mm}$ to $b_2 = 50\,\mathrm{mm}$ there is steel armour with $\mu_r = 300$, which carries no free current. The data are made up. (a) Calculate $H$, $B$ and $M$ at the inner and outer edges of the armour. (b) Find the bound currents. (c) Does the armour reduce the field on the seabed $1.0\,\mathrm m$ from the axis? (d) How much energy per metre is there in the armour and how much in the insulation?

**Podatki:** $I = 800\,\mathrm A$, radius of the core $20\,\mathrm{mm}$, $b_1 = 45\,\mathrm{mm}$, $b_2 = 50\,\mathrm{mm}$, $\mu_r = 300$
**Iščemo:** $H$, $B$, $M$, the bound currents, $B(1.0\,\mathrm m)$, the energies per unit length

:::formula
$H = \dfrac{I}{2\pi s}$, $\quad B = \mu_0\mu_rH$, $\quad \dfrac{W}{l} = \dfrac{\mu_0\mu_rI^2}{4\pi}\ln\dfrac{b_2}{b_1}$
:::

**Rešitev:**

1. (a) The symmetry is axial, and the only free current is in the core. Ampère's law for $\vec H$ gives $H = I/(2\pi s)$ everywhere outside the core, regardless of the substance.
2. At $b_1$: $H = 800/(2\pi \cdot 0.045) \approx 2829$ (in $\mathrm{A/m}$), $B = 1.07\,\mathrm T$. At $b_2$: $H \approx 2546\,\mathrm{A/m}$, $B = 0.96\,\mathrm T$.
3. The magnetisation $M = 299H$ falls from $8.46 \cdot 10^5$ to $7.61 \cdot 10^5\,\mathrm{A/m}$ and points in the direction of circulation around the axis.
4. (b) $\vec M$ is proportional to $1/s$ and circles the axis, so $\nabla\times\vec M = 0$ and there is no bound current in the interior of the armour.
5. Along the inner surface flows a bound current $2\pi b_1M(b_1) = 299I \approx 2.39 \cdot 10^5$ (in $\mathrm A$) in the direction of the current in the core. Along the outer surface flows an equal current $2\pi b_2M(b_2) = 299I$ in the opposite direction.
6. (c) The sum of the bound currents is zero, so outside the armour $B = 2 \cdot 10^{-7} \cdot 800/1.0 = 1.6 \cdot 10^{-4}$ (in $\mathrm T$), as if the armour were not there. This is a good three times the Earth's field.
7. (d) We integrate the density $\frac{1}{2}HB$ over the annulus. Armour: $10^{-7} \cdot 300 \cdot 800^2 \cdot \ln(50/45) \approx 2.02$ (in $\mathrm{J/m}$).
8. Insulation: $10^{-7} \cdot 800^2 \cdot \ln(45/20) \approx 0.052$ (in $\mathrm{J/m}$).
9. Answer: steel around a **single** core does not reduce the field outside, although it itself contains $39$ times more energy than the insulation. We reduce the field outside by placing the return conductor right next to the core. This matters where we are concerned about the effect of the cable on marine animals that sense a magnetic field.

### Example 4: your turn – an electromagnet at a scrapyard

A horseshoe electromagnet with two poles of $0.050\,\mathrm{m^2}$ each lifts a steel plate. In the narrow gap between the poles and the plate the field is uniform, $B = 0.60\,\mathrm T$ (made-up value), $\mu_r$ of the steel is very large; neglect the fringing field at the edge. Derive the force on one pole and calculate the largest mass of a plate that the magnet can still hold; $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $B = 0.60\,\mathrm T$, area of one pole $S = 0.050\,\mathrm{m^2}$, two poles, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the force per pole $F$, the largest mass of the plate

:::formula
$w = \dfrac{B^2}{2\mu_0}$, $\quad F = -\dfrac{\partial W}{\partial x}$ at constant flux
:::

**Rešitev:**

1. The result holds whether or not the coil is supplied by a constant-current source. We therefore choose the calculation at constant flux: $B$ in the gap does not change during the displacement.
2. In the steel $H = B/(\mu_0\mu_r)$ is very small, so only the energy in the gap matters. If we widen the gap by $\mathrm dx$, it increases by $\mathrm dW = \frac{B^2}{2\mu_0}S\,\mathrm dx$ per pole.
3. Continue on your own: write down the force, substitute the numbers and compare it with the weight.

:::premisli
An electromagnet with two poles of $0.050\,\mathrm{m^2}$ each holds a steel plate; in the narrow gap $B = 0.60\,\mathrm T$. What are the force and the largest mass of the plate ($g = 9.81\,\mathrm{m/s^2}$)?
---
The energy increases with the separation, so the force attracts the plate: $F = \dfrac{B^2S}{2\mu_0}$ per pole. With numbers this is $\dfrac{0.36 \cdot 0.050}{2 \cdot 1.25664 \cdot 10^{-6}} \approx 7.16 \cdot 10^3\,\mathrm N$, and for both poles $14.3\,\mathrm{kN}$. The largest mass is approximately $1.46\,\mathrm t$. An uneven surface widens the gap, the field weakens and the force falls with the square of $B$, so in practice a large safety margin is used.
:::

## Pogoste napake

- **“Ampère's law holds only with symmetry.”** It holds for every steady current. Without symmetry we simply cannot *extract* $B$ from it, because we do not know it on the path.
- **“$B = 0$ wherever the loop encloses no current.”** What is zero is the circulation, not the field. A path next to a wire that does not enclose it has zero circulation, but the field on it is not zero.
- **“In a permanent magnet $\vec H$ points in the direction of $\vec B$.”** In a uniformly magnetised sphere $\vec H = -\vec M/3$ points opposite to $\vec B = \frac{2}{3}\mu_0\vec M$. The same direction is guaranteed by the relation $\vec B = \mu_0\mu_r\vec H$, but this does not hold for a permanent magnet.
- **“Since there are no free currents, $\vec H = 0$.”** From $\nabla\times\vec H = 0$ it follows only that $\vec H$ is a gradient. It is created by the sources $-\nabla\cdot\vec M$ on the surface of the magnet.
- **“A large $\mu_r$ means a large $M$.”** In an open piece it is limited by the demagnetising field: $M \approx H_0/N$. Proportionality to $\chi$ holds when $N\chi \ll 1$, for example in a closed ring.

## Povzetek

- **The basic laws** for a steady current, $\nabla\cdot\vec j = 0$:

$$\nabla\cdot\vec B = 0$$

$$\nabla\times\vec B = \mu_0\vec j$$

- **Vector potential:** $\vec B = \nabla\times\vec A$; in the Coulomb gauge $\nabla\cdot\vec A = 0$ we have $\nabla^2\vec A = -\mu_0\vec j$. The curl of the solution is the Biot–Savart law.
- **Ampère's law** determines the field when, because of symmetry, $B$ on the path is known up to a single unknown.
- **The dipole** is the first term of the field of a bounded current, and falls as $1/r^3$; $\vec\tau = \vec m\times\vec B$, $\vec F = \nabla(\vec m\cdot\vec B)$.
- **Matter:** bound current $\nabla\times\vec M$, on the surface $\vec M\times\hat n$;

$$\vec H = \frac{\vec B}{\mu_0} - \vec M$$

- **Boundary:** the normal $\vec B$ is continuous and so, without a free surface current, is the tangential $\vec H$.
- **Demagnetisation:** $H = H_0 - NM$; for a sphere $N = \frac{1}{3}$.
- **Energy** in a linear substance: $W = \frac{1}{2}\int\vec H\cdot\vec B\,\mathrm dV$.

## Za izpit

You must be able to state:

- the basic laws in differential and integral form and the condition of steady current;
- the definition of the vector potential, the gauge transformation and the derivation of the Biot–Savart law;
- when and why we can calculate the field with Ampère's law;
- the expansion of the potential up to the dipole term, and the force and torque on a dipole;
- the definitions of $\vec M$, $\vec H$ and the bound currents, and the two boundary conditions with their derivation;
- the field of a uniformly magnetised sphere, the demagnetising factor and the energy of the field.

### Task 1

A thin spherical shell of radius $R$ with a uniformly distributed charge $Q$ rotates about its axis with constant angular velocity $\omega$. (a) Show that its magnetic field equals the field of a uniformly magnetised sphere, and find $\vec B$ inside and the dipole moment. (b) Calculate the magnetic energy inside and outside. (c) Compare the magnetic energy with the electric energy for $R = 10\,\mathrm{cm}$, $Q = 1.0\,\mathrm{\mu C}$, $\omega = 1000\,\mathrm{s^{-1}}$; $c = 2.998 \cdot 10^8\,\mathrm{m/s}$.

**Rešitev:**

1. (a) The charge density is $\sigma_q = Q/(4\pi R^2)$, the speed of a point on the shell $\omega R\sin\vartheta$. The surface current $\sigma_q\omega R\sin\vartheta$ flows around the axis.
2. A sphere with magnetisation $\vec M$ along the axis has a bound current $\vec M\times\hat n$ of magnitude $M\sin\vartheta$ in the same direction. The currents are equal when $M = \sigma_q\omega R$. The same distribution of **all** currents means the same $\vec B$.
3. Inside $B = \dfrac{2}{3}\mu_0\sigma_q\omega R = \dfrac{\mu_0Q\omega}{6\pi R}$, and the moment is $m = \dfrac{4\pi}{3}R^3M = \dfrac{Q\omega R^2}{3}$.
4. (b) There is no matter here, so the energy density is $B^2/(2\mu_0)$ everywhere. Inside $W_1 = \dfrac{1}{2\mu_0}\cdot\dfrac{4}{9}\mu_0^2M^2\cdot\dfrac{4\pi}{3}R^3 = \dfrac{8\pi}{27}\mu_0M^2R^3$.
5. Outside $B^2 = \left(\dfrac{\mu_0m}{4\pi r^3}\right)^2(1 + 3\cos^2\vartheta)$. The average of $\cos^2\vartheta$ over all directions is $\frac{1}{3}$, so the average of the bracket is $2$.
6. $W_2 = \dfrac{1}{2\mu_0}\left(\dfrac{\mu_0m}{4\pi}\right)^2\cdot 2\displaystyle\int_R^\infty\dfrac{4\pi r^2}{r^6}\,\mathrm dr = \dfrac{\mu_0m^2}{12\pi R^3} = \dfrac{4\pi}{27}\mu_0M^2R^3$, half of the energy inside.
7. In total $W = \dfrac{4\pi}{9}\mu_0M^2R^3 = \dfrac{\mu_0m^2}{4\pi R^3} = \dfrac{\mu_0Q^2\omega^2R}{36\pi}$.
8. (c) The electric energy of the charged shell is $W_e = \dfrac{Q^2}{8\pi\varepsilon_0R}$. With $\mu_0\varepsilon_0 = 1/c^2$ we have $\dfrac{W}{W_e} = \dfrac{2}{9}\left(\dfrac{\omega R}{c}\right)^2$.
9. For the given data $\omega R = 100\,\mathrm{m/s}$ and the ratio is $\frac{2}{9} \cdot (100/(2.998 \cdot 10^8))^2 \approx 2.5 \cdot 10^{-14}$.
10. Answer: inside the field is uniform, $\mu_0Q\omega/(6\pi R)$, and two thirds of the magnetic energy are inside the sphere. It is negligible compared with the electric energy as long as the speed at the circumference is small compared with the speed of light.

### Task 2

A cylindrical permanent magnet of radius $5.0\,\mathrm{mm}$ and length $L = 10.0\,\mathrm{mm}$ is uniformly magnetised along its axis, $\mu_0M = 1.30\,\mathrm T$ (made-up value). (a) Derive $B(z)$ on the axis; $z$ is measured from the centre. (b) Calculate $B$ and $H$ at the centre and on the axis just below and just above the end face. (c) What is the error of the dipole approximation $20\,\mathrm{mm}$ above the end face?

**Rešitev:**

1. (a) $\nabla\times\vec M = 0$, and on the end faces $\vec M\times\hat n = 0$. What remains is a current along the lateral surface with density $K = M$, just as for a solenoid with $nI = M$.
2. A loop of radius $a$ with current $M\,\mathrm dz'$ gives $\mathrm dB = \dfrac{\mu_0Ma^2\,\mathrm dz'}{2\left(a^2 + (z - z')^2\right)^{3/2}}$ on the axis. We write the integral from $-L/2$ to $L/2$ in terms of the distances from the end faces, $z_1 = z + \frac{L}{2}$ and $z_2 = z - \frac{L}{2}$:
   $$\frac{2B}{\mu_0M} = \frac{z_1}{\sqrt{a^2 + z_1^2}} - \frac{z_2}{\sqrt{a^2 + z_2^2}}$$
3. (b) At the centre: $B = 1.30 \cdot 5/\sqrt{50} \approx 0.919$ (in $\mathrm T$), $H = (0.919 - 1.30)/\mu_0 \approx -3.03 \cdot 10^5$ (in $\mathrm{A/m}$).
4. On the end face, $z = L/2$: $B = 0.65 \cdot 10/\sqrt{125} \approx 0.581$ (in $\mathrm T$). The value is the same on both sides, because the normal component of $\vec B$ is continuous.
5. Just below the face $H = (0.5814 - 1.30)/\mu_0 \approx -5.72 \cdot 10^5\,\mathrm{A/m}$, just above it $0.5814/\mu_0 \approx 4.63 \cdot 10^5\,\mathrm{A/m}$. The jump is $M \approx 1.03 \cdot 10^6\,\mathrm{A/m}$.
6. (c) At $z = 25\,\mathrm{mm}$ we have $B = 0.65\left(\dfrac{30}{\sqrt{925}} - \dfrac{20}{\sqrt{425}}\right) \approx 0.01056$ (in $\mathrm T$).
7. A dipole with $m = M\pi a^2L$ at the centre gives $\dfrac{\mu_0Ma^2L}{2z^3} = \dfrac{1.30 \cdot 25 \cdot 10}{2 \cdot 25^3} \approx 0.0104$ (in $\mathrm T$).
8. Answer: $0.919\,\mathrm T$ at the centre, $0.581\,\mathrm T$ on the face; in the magnet $H$ points against $\vec M$ and jumps by $M$ at the face. At $20\,\mathrm{mm}$ above the face the dipole approximation is too small by only about $1.5\,\%$.

### Task 3

a) Derive the Biot–Savart law from the basic laws of magnetostatics and say where you need $\nabla\cdot\vec j = 0$. b) Prove that no total force acts on a bounded closed current in a uniform field. c) Justify whether this is true: “Since $\nabla\cdot\vec B = 0$, $\vec H$ also has no sources, in matter and outside it.”

**Rešitev:**

1. a) From $\nabla\cdot\vec B = 0$ it follows that $\vec B = \nabla\times\vec A$. In the Coulomb gauge Ampère's law becomes $\nabla^2\vec A = -\mu_0\vec j$, and the solution is $\vec A = \frac{\mu_0}{4\pi}\int\frac{\vec j}{R}\,\mathrm dV'$.
2. We need a steady current twice: without it Ampère's law is not self-consistent, and the solution does not satisfy the condition $\nabla\cdot\vec A = 0$.
3. With $\nabla\frac{1}{R} = -\frac{\vec R}{R^3}$ we have $\nabla\times\frac{\vec j}{R} = \frac{\vec j\times\vec R}{R^3}$. The integral is the Biot–Savart law.
4. b) $\vec F = \left(\int\vec j\,\mathrm dV\right)\times\vec B$, because $\vec B$ is constant. A component of the integral is $\int j_i\,\mathrm dV = \int\nabla\cdot(x_i\vec j)\,\mathrm dV$, which by Gauss's theorem is the flux of $x_i\vec j$ through a surface outside the current, so zero.
5. c) The statement is not true. $\nabla\cdot\vec H = -\nabla\cdot\vec M$. A counterexample is a magnetised sphere: $\vec H$ is $-\vec M/3$ inside, and its normal component jumps at the surface. The statement is true in a homogeneous linear substance, where $\vec H = \vec B/(\mu_0\mu_r)$, but not at its boundary.

## Drugače: Z analogijo

Electrostatics and magnetostatics have related equations, except that source and vortex have swapped roles.

| | Electric | Magnetic |
|---|---|---|
| source | charge | current |
| potential | $\varphi$ | $\vec A$ |
| from far away | $1/r^2$ | $1/r^3$ |

The third row holds for a bounded source. The leading term of the electric field is given by the total charge (when it is not zero), the leading term of the magnetic field by the dipole.

**River and whirlpools.** An electric field is like water that flows in from springs and disappears down sinkholes. A magnetic field is like water stirred by rotating rods: no more of it is created anywhere, but it circulates around each rod. The rod is the wire, the speed of stirring the current. Ampère's law counts the rods inside the path.

**Where the analogy fails.** From far away an electric dipole and a current dipole have fields of the same shape, but not inside. Between the charges of an electric dipole the field points *opposite* to the dipole moment, but in the middle of a current loop it points *in the direction* of the moment. That is why in a uniformly polarised sphere its own field $\vec E$ points opposite to the polarisation, while in a magnetised sphere $\vec B$ points in the direction of the magnetisation.

## Drugače: Uporaba v stroki

**Geophysics and the environment.** Magnetometers on boats, aircraft and drones are used to search for buried barrels, pipes and unexploded ordnance. Example 2 tells us why they fly low: twice the distance from the object means a deviation eight times weaker.

**Radio engineering.** The ferrite rod in a radio receiver collects the magnetic field of the wave. For an elongated ellipsoid with an axis ratio of $10 : 1$ we have $N \approx 0.0203$. A ferrite with $\mu_r = 125$ therefore increases the field inside itself by a factor of $\dfrac{\mu_r}{1 + N(\mu_r - 1)} \approx 36$, not $125$. Using a better ferrite soon stops helping, but a longer rod does help.

**Magnetic resonance.** A superconducting coil creates a uniform field. The sample slightly distorts it through its shape and susceptibility, which is why spectrometers have correction coils and images are distorted near air cavities.

**Measuring substances.** Anyone measuring an $M(H)$ curve on a short sample must subtract $NM$ from the external field. Otherwise they measure the shape of the sample instead of a property of the substance. A closed ring avoids this problem.

## Drugače: Bolj natančno

**The field of a dipole at the origin.** A point dipole is the limit of ever smaller loops with the same moment. The formula for $\vec B$ holds for $r > 0$; for the integral of the field over a sphere around the dipole to agree with the magnetised sphere, we have to add the term

$$\vec B_{\mathrm{core}} = \frac{2\mu_0}{3}\vec m\,\delta^3(\vec r)$$

where $\delta^3$ is the Dirac delta function. This term is not a computational detail: in the hydrogen atom it couples the moments of the electron and the proton in the $1s$ state and contributes to the splitting that gives rise to radiation with a wavelength of $21\,\mathrm{cm}$.

**Scalar potential and holes.** In a region without free currents $\nabla\times\vec H = 0$, but $\vec H = -\nabla\psi$ with a single-valued $\psi$ does not follow if the region is not simply connected. Around a long wire $\psi = -\dfrac{I\varphi}{2\pi}$, which changes by $-I$ after one circuit.

**Is $\vec A$ real?** In classical physics the magnetic force on a charge is determined by $\vec B$. The integral $\oint\vec A\cdot\mathrm d\vec l$, however, is independent of the gauge, since it equals the magnetic flux. In quantum mechanics this flux shifts the interference fringes of electrons, even though they pass only through a region with $\vec B = 0$ (the Aharonov–Bohm effect).

## Preveri se

? We describe a uniform field $B$ in the direction of the $z$ axis by the potential $\vec A = (0, Bx, 0)$. Which potential describes the same field?
- $(By, 0, 0)$
~ The $z$ component of the curl is $\partial_xA_y - \partial_yA_x = -B$: the field is reversed.
+ $(-By, 0, 0)$
- $(-By, Bx, 0)$
~ Both terms contribute $B$ each, so the field is twice as strong as it should be. A factor of one half in front of the potential is also needed.
- $(By, Bx, 0)$
~ The contributions cancel; this is the gradient of the function $Bxy$ and gives no field.
> The potentials differ by the gradient of the function $\chi = -Bxy$, and the curl is $(0, 0, B)$ for both.

? Arrange the sources by how the field falls with distance, from the slowest to the fastest decrease. The distances are large compared with the transverse dimensions of the sources and small compared with the length of the wires and the width of the plate.
1. a large flat plate with a uniform surface current
2. a long straight wire
3. two long parallel wires with opposite currents
4. a current loop
5. two identical nearby loops with opposite moments
> In order: does not fall, $1/r$, $1/r^2$, $1/r^3$ and $1/r^4$. Each time the leading contributions cancel, the exponent increases by one.

? We replace a permanently magnetised sphere by a long thin rod with the same magnetisation $\vec M$, directed along the axis of the rod. What happens to $\vec B$ in the middle?
- It stays the same, because $\vec M$ is the same.
~ $\vec B$ also depends on the demagnetising field, and that depends on the shape.
+ It increases from $\frac{2}{3}\mu_0M$ to approximately $\mu_0M$.
- It falls almost to zero, because there are no free currents.
~ The bound current along the lateral surface of the rod acts like the current in a long solenoid. What is almost zero is $\vec H$, not $\vec B$.
- It increases from $\frac{1}{3}\mu_0M$ to $\frac{1}{2}\mu_0M$.
~ The numbers $\frac{1}{3}$ and $\frac{1}{2}$ are the demagnetising factors of a sphere and of a transversely magnetised rod, not fields.
> $\vec B = \mu_0(1 - N)\vec M$: for a sphere $N = \frac{1}{3}$, for a long rod along the axis $N \approx 0$.

? A long straight wire is surrounded by a tube of a linear magnetic substance. The graph shows $B$ as a function of the distance $s$ from the axis. Read off the field just before the inner wall of the tube and just after it, and find the relative permeability $\mu_r$ of the tube.
:::risba graf
opis: Magnetic flux density as a function of the distance from the axis of the wire. The field falls to the value 0.5 at a distance of 2, there it jumps to 2, in the tube it falls to 1.33 at a distance of 3, then it jumps to 0.33 and keeps falling.
x: 0 .. 6 | 1 | s (cm)
y: 0 .. 2,5 | 0,5 | B (mT)
f: 1/x | modra debelo | 0,5 .. 2
f: 4/x | modra debelo | 2 .. 3
f: 1/x | modra debelo | 3 .. 5,2
črta: 2; 0,5 -> 2; 2 | siva črtkano
črta: 3; 0,3333 -> 3; 1,3333 | siva črtkano
:::
= 4.0 | 0.2
~ 1.5 | This is the difference of the two values in milliteslas; the permeability is given by their ratio.
~ 0.25 | You inverted the ratio. In the substance the field is larger.
~ 3 | This is the susceptibility $\chi = \mu_r - 1$.
> The field is parallel to the wall, so the tangential $H$ is continuous. The ratio is $\mu_r = 2.0/0.5 = 4.0$.

? A sphere of a magnetically hard substance is uniformly magnetised, $\mu_0M = 1.20\,\mathrm T$. There is no external field. What is the magnetic flux density at its centre, in teslas?
= 0.80 T | 0.01
~ 1.20 | This is $\mu_0M$ and holds in a long rod. In a sphere you must subtract the demagnetising field.
~ 0.40 | This is the magnitude of $\mu_0H$, not $B$.
~ 1.60 | You added the demagnetising field; it points opposite to the magnetisation.
> $B = \mu_0(H + M) = \mu_0\left(-\frac{M}{3} + M\right) = \frac{2}{3} \cdot 1.20 = 0.80$ (in $\mathrm T$).

:::simboli
\vec B | magnetic flux density | \vec B = \nabla\times\vec A | T
B | magnitude of the magnetic flux density | | T
\vec B_1, \vec B_2 | magnetic flux densities on the two sides of the boundary | | T
B_e | dipole field on the magnetic equator at the surface | B_e = \frac{\mu_0m}{4\pi a^3} | T
\Delta B | additional field of the sphere | | T
\vec B_{\mathrm{core}} | contribution to the field at the point of the dipole | | T
\vec A | vector potential | \vec B = \nabla\times\vec A | T\,m
A_z | component of the vector potential along the wire | | T\,m
\chi | susceptibility | \chi = \mu_r - 1 | – | in the gauge transformation $\chi$ is the function that changes the potential
\mu_0 | magnetic constant (vacuum permeability) | | V\,s/(A\,m)
\mu_r | relative permeability | \mu_r = 1 + \chi | –
\vec j | current density | I = \int_\Sigma\vec j\cdot\mathrm d\vec a | A/m^2
\vec j_{\mathrm{bound}} | bound current density | \vec j_{\mathrm{bound}} = \nabla\times\vec M | A/m^2
\vec j_{\mathrm{free}} | free current density | | A/m^2
\vec K_{\mathrm{bound}} | bound surface current density | \vec K_{\mathrm{bound}} = \vec M\times\hat n | A/m
\vec K_{\mathrm{pr}} | free surface current density | | A/m
I | current | | A
\Sigma | surface stretched over a closed path | |
C | closed path, boundary of the surface | | | for the magnetised sphere the constant in $\psi$
\vec a | surface element $\mathrm d\vec a$ | | m^2
\vec l | path element $\mathrm d\vec l$ | | m
l | length of the cable | | m
\vec r | position vector of the point where we observe the field | | m | with a prime: the point where current flows
r | distance from the dipole | | m
\hat r | unit vector towards the observer | \hat r = \frac{\vec r}{r} | –
\hat n | unit normal to the surface | | –
s | distance from the axis of the wire | | m
V' | volume of the region with current | | m^3
V | volume | | m^3
\vec m | magnetic dipole moment | \vec m = \frac{1}{2}\int\vec r\,'\times\vec j\,\mathrm dV' | A\,m^2
m | magnitude of the dipole moment | m = IS | A\,m^2
\vec\tau | torque | \vec\tau = \vec m\times\vec B | N\,m
\vec F | force | | N
F | force on one pole | F = \frac{B^2S}{2\mu_0} | N
\vec M | magnetisation | | A/m
M | magnitude of the magnetisation | | A/m
\vec H | magnetic field strength | \vec H = \frac{\vec B}{\mu_0} - \vec M | A/m
H | magnitude of the magnetic field strength | | A/m
\vec H_1, \vec H_2 | magnetic field strengths on the two sides of the boundary | | A/m
H_0 | external magnetic field strength | H_0 = \frac{B_0}{\mu_0} | A/m
N | demagnetising factor | | –
W | energy of the magnetic field | W = \frac{1}{2}\int\vec H\cdot\vec B\,\mathrm dV | J
w | energy density | w = \frac{B^2}{2\mu_0} | J/m^3
x | width of the gap | | m
\lambda | magnetic latitude | | °
\beta | inclination of the field below the horizontal | \tan\beta = 2\tan\lambda | °
a | radius | | m | of the Earth or of the magnet
b_1, b_2 | inner and outer radius of the armour | | m
z | position on the axis of the magnet, measured from the centre | | m
z_1, z_2 | positions relative to the end faces | | m
L | length of the magnet | | m
\delta | Dirac delta function | | m^{-3} | $\delta W$ means a small amount of work
d | symbol for a differential | |
:::

<<RACUN
vrednost: sqrt(29350.0^2+1410.3^2+4545.5^2)/1000 | 29.733
vrednost: 29.733*10^(-6)*(6371200)^3/10^(-7)/10^22 | 7.69
vrednost: 29.733*(6371.2/6821.2)^3 | 24.23
vrednost: 29.733*sqrt(1+3*sin(45.72*pi/180)^2) | 47.37
vrednost: 29.733*sqrt(1+3*sin(18.40*pi/180)^2) | 33.89
vrednost: atan(2*tan(45.72*pi/180))*180/pi | 64.0
vrednost: 48.3/1.25664 | 38.44
vrednost: 3*299/302*38.436 | 114.16
vrednost: 4*pi/3*0.15^3 | 0.014137
vrednost: 114.16*0.014137 | 1.614
vrednost: 2*1.614/8*100 | 40.35
vrednost: 2*40.35^(1/3) | 6.86
vrednost: 800/(2*pi*0.045) | 2829.4
vrednost: 800/(2*pi*0.05) | 2546.5
vrednost: 1.25664*10^(-6)*300*2829.4 | 1.0667
vrednost: 1.25664*10^(-6)*300*2546.5 | 0.9600
vrednost: 299*2829.4/10^5 | 8.460
vrednost: 299*2546.5/10^5 | 7.614
vrednost: 299*800 | 239200
vrednost: 300*0.064*ln(50/45) | 2.0229
vrednost: 0.064*ln(45/20) | 0.0519
vrednost: 2.0229/0.0519 | 38.98
vrednost: 0.36*0.05/(2*1.25664*10^(-6)) | 7162
vrednost: 2*7162/9.81 | 1460.1
enako: 1/2*4/9*4/3 | 8/27
integral: 1/r^4 | r | 1 | oo | 1/3
enako: 8/27+4/27 | 4/9
vrednost: 2/9*(100/(2.998*10^8))^2*10^14 | 2.472
vrednost: 1.3*5/sqrt(50) | 0.91924
vrednost: (0.91924-1.3)/1.25664*10 | -3.030
vrednost: 0.65*10/sqrt(125) | 0.58138
vrednost: (0.58138-1.3)/1.25664*10 | -5.7186
vrednost: 0.58138/1.25664*10 | 4.6265
vrednost: 0.65*(30/sqrt(925)-20/sqrt(425)) | 0.010563
vrednost: 1.3*25*10/(2*25^3) | 0.0104
vrednost: (10*ln(10+sqrt(99))/sqrt(99)-1)/99 | 0.020286
vrednost: 125/(1+0.0203*124) | 35.54
enako: 2/0.5 | 4
vrednost: 2/3*1.2 | 0.8
>>
