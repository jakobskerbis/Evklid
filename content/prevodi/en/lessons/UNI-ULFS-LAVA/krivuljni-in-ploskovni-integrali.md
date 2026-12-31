---
izvirnik: 18ee326ce298
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

With a **current clamp** an electrician measures the current in a conductor without cutting the conductor or even touching it. The clamp is closed around the wire and the amperes are read off. It is surprising what does *not* affect the result: the wire can be in the middle of the clamp or right at the edge, the jaws can be round or angular, and the reading is the same (for an ideal clamp). If you close the clamp *beside* the wire, it shows zero, although there is a magnetic field there too.

Even more unusual: outside the wire the magnetic field has zero curl everywhere. How can a field that does not swirl anywhere on the loop still “circulate” around the whole loop?

The answer is that the clamp does not measure the field at a point, but its **line integral**. We calculate the work along the path of a robot arm in the same way. How much water flows through a grating in a channel, or how much heat leaves a hot cylinder, is given by a **surface integral**. Two theorems, Gauss's and Stokes', connect such integrals over a boundary with the divergence and the curl in the interior.

## Razlaga

**1. One experiment, two paths.** In a round container oil rotates uniformly and pushes a small ball with the force $\vec F(x, y) = (-y, x)$ (in newtons, coordinates in metres). We slowly move the ball from the point $A(1, 0)$ to the point $B(0, 1)$, first along a quarter of a circle, then in a straight line. How much work does the force of the oil do?

:::risba skica
opis: Two paths connect the points A(1, 0) and B(0, 1): a quarter of a circle of radius 1 (solid line, work 1.57 J) and a line segment (dashed line, work 1 J). The arrows show the force of the oil, which is perpendicular to the line joining the point to the origin.
območje: -0,4; -0,3 .. 2; 1,7
enota: 125
puščica: 0; 0 -> 1,6; 0 | | siva
puščica: 0; 0 -> 0; 1,55 | | siva
napis: 1,6; 0 | x | pod
napis: 0; 1,45 | y | levo
črta: 1; 0 -> 0,966; 0,259 -> 0,866; 0,5 -> 0,707; 0,707 -> 0,5; 0,866 -> 0,259; 0,966 -> 0; 1 | modra debelo
črta: 1; 0 -> 0; 1 | oranžna črtkano debelo
puščica: 0,707; 0,707 -> 0,424; 0,99 | F | nad | zelena
puščica: 1; 0 -> 1; 0,4 | F | desno | zelena
točka: 1; 0 | A | pod
točka: 0; 1 | B | levo
napis: 0,98; 0,75 | arc: 1.57 J | desno
napis: 0,36; 0,2 | segment: 1 J | sredina
podnapis: Same start and end point, different work
:::

We divide the path into short displacements $\Delta\vec r$. On each of them the work is approximately $\vec F \cdot \Delta\vec r$. If we describe the position with a parameter $t$, then $\Delta\vec r \approx \dot{\vec r}(t)\,\Delta t$, and the sum turns into an ordinary integral.

- *Arc:* $\vec r(t) = (\cos t, \sin t)$, $0 \leq t \leq \frac{\pi}{2}$, and $\dot{\vec r} = (-\sin t, \cos t)$. Therefore $\vec F \cdot \dot{\vec r} = \sin^2 t + \cos^2 t = 1$ and the work is $\int_0^{\pi/2} 1\,dt = \frac{\pi}{2} \approx 1.57\,\mathrm{J}$.
- *Segment:* $\vec r(t) = (1 - t, t)$, $0 \leq t \leq 1$, and $\dot{\vec r} = (-1, 1)$. Therefore $\vec F \cdot \dot{\vec r} = t + (1 - t) = 1$ and the work is $\int_0^1 1\,dt = 1\,\mathrm{J}$.

The work depends on the path. With weight this never happens. The reason is in point 3.

**2. The line integral.** The same calculation holds for any path.

**Definition.** A curve $C$ is **smooth** if it has a parametrisation $\vec r\colon [a, b] \to \mathbb R^3$ of class $C^1$ with $\dot{\vec r}(t) \neq \vec 0$. Let $f$ be a continuous scalar field and $\vec F = (P, Q, R)$ a continuous vector field on $C$. The **line integral of a scalar field** is

$$\int_C f\,ds = \int_a^b f(\vec r(t))\,|\dot{\vec r}(t)|\,dt,$$

and the **line integral of a vector field** is

$$\int_C \vec F \cdot d\vec r = \int_a^b \vec F(\vec r(t)) \cdot \dot{\vec r}(t)\,dt.$$

We also write the second as $\int_C P\,dx + Q\,dy + R\,dz$. If $\vec F$ is a force, this is its **work**. For a piecewise smooth curve we add up the integrals over the smooth pieces.

For $f = 1$ the first integral gives the length of the curve, and for a linear density the mass of a wire. They do not depend on the choice of parametrisation, if we traverse the curve once each time and in the same direction. They differ in **orientation**: if we traverse the curve in the opposite direction, the integral of a vector field is multiplied by $-1$, while the integral of a scalar field stays the same (the length of a path has no direction).

We write the integral along a closed curve as $\oint_C \vec F \cdot d\vec r$ and call it the **circulation** of the field. This is exactly what a current clamp measures.

**3. When the path does not matter.** Recall: a field is potential if $\vec F = \nabla\varphi$.

**Theorem (gradient theorem).** Let $\varphi$ be of class $C^1$ on an open set $D$ and let $C$ be a piecewise smooth curve in $D$ from the point $A$ to the point $B$. Then

$$\int_C \nabla\varphi \cdot d\vec r = \varphi(B) - \varphi(A).$$

**Proof.** For a smooth curve, by the chain rule $\nabla\varphi(\vec r(t)) \cdot \dot{\vec r}(t) = \frac{d}{dt}\varphi(\vec r(t))$. The integral of this derivative from $a$ to $b$ is $\varphi(\vec r(b)) - \varphi(\vec r(a))$. For a piecewise smooth curve the intermediate values cancel in pairs. $\square$

**Theorem (equivalent conditions).** For a continuous field $\vec F$ on an open set $D$ in which any two points can be joined by a curve, the following are equivalent:

1. $\vec F$ has a potential on $D$;
2. $\int_C \vec F \cdot d\vec r$ depends only on the start and end points of the curve $C$ in $D$;
3. $\oint_C \vec F \cdot d\vec r = 0$ for every closed curve $C$ in $D$.

**Proof.** (1 ⇒ 3) For a closed curve $A = B$, so the difference of the potentials is zero. (3 ⇒ 2) Two paths from $A$ to $B$, the first forwards and the second backwards, form a closed curve; since its integral is zero, the integrals along the two paths are equal. (2 ⇒ 1) We choose $A$ and define $\varphi(\vec r) = \int_A^{\vec r} \vec F \cdot d\vec r$. Let the path to the point $(x + h, y, z)$ go through $(x, y, z)$ and then along a line segment in the direction of the $x$ axis. Then $\frac{\varphi(x + h, y, z) - \varphi(x, y, z)}{h} = \frac1h\int_x^{x+h} P(u, y, z)\,du$, which by continuity tends to $P(x, y, z)$. So $\varphi_x = P$, and likewise for $y$ and $z$. $\square$

For a potential plane field of class $C^1$ we have $Q_x = \varphi_{yx} = \varphi_{xy} = P_y$. The force of the oil has $Q_x - P_y = 1 - (-1) = 2 \neq 0$, so it is not potential. Test it on other paths too, on the graph below.

:::risba graf
opis: A path from the point (1, 0) to the point (−1, 0) along the parabola y = b(1 − x²). The chosen value is b = {b}, and the work of the force F = (−y, x) is {8*b/3:.2} J. In the app a slider changes the height of the arc b; at b = 0 the path is straight and the work is 0.
x: -1,5 .. 1,5 | 0,5 | x
y: -0,5 .. 2,5 | 0,5 | y
drsnik: b | 0 .. 2 | 0,1 | 1 | height of the arc b
f: b*(1-x^2) | modra debelo | -1 .. 1
točka: 1; 0 | start | pod
točka: -1; 0 | end | pod
napis: 0,85; 2,25 | work = {8*b/3:.2} J | sredina
podnapis: A higher arc encloses a larger area, so the work is larger
:::

:::premisli
We continue the path along the arc back to the start along the $x$ axis, so that a closed loop is formed. On the $x$ axis the force of the oil does no work. Why, then, is the work exactly twice the area enclosed by the loop?
---
The curl equals $2$ everywhere: every small piece of area contributes twice its area to the circulation. The area under the parabola is $\frac{4b}{3}$, and the work is $\frac{8b}{3}$.
:::

**4. The surface integral and flux.** Water flows with velocity $\vec v$ through a frame of area $S$. If the frame is perpendicular to the flow, a volume $|\vec v|S$ passes through it every second. If we tilt it, only the component of the velocity in the direction of the normal counts, so $\vec v \cdot \vec n\,S$. We divide a curved surface into small, almost flat pieces and add up the contributions.

**Definition.** A surface $\Sigma$ is **smooth** if it has a parametrisation $\vec r(u, v)$, $(u, v) \in D$, of class $C^1$ with $\vec r_u \times \vec r_v \neq \vec 0$ that describes every point of the surface once (exceptions are allowed on the boundary of $D$, e.g. at the pole of a sphere). The vector $\vec r_u \times \vec r_v$ is perpendicular to the surface, and its length is the factor by which the area increases: $dS = |\vec r_u \times \vec r_v|\,du\,dv$. Hence for a continuous field $f$

$$\iint_\Sigma f\,dS = \iint_D f(\vec r(u, v))\,|\vec r_u \times \vec r_v|\,du\,dv.$$

A surface is **orientable** if a unit normal $\vec n$ can be chosen on it continuously; the choice of one of the two possibilities is an **orientation**. The **flux** of a continuous field $\vec F$ through an oriented surface is

$$\iint_\Sigma \vec F \cdot d\vec S = \iint_\Sigma \vec F \cdot \vec n\,dS,$$

$$\iint_\Sigma \vec F \cdot d\vec S = \iint_D \vec F \cdot (\vec r_u \times \vec r_v)\,du\,dv,$$

if $\vec r_u \times \vec r_v$ points in the direction of $\vec n$; otherwise we change the sign of the result.

The most common case is a graph $z = g(x, y)$. With the parameters $x$, $y$ we get a normal that points upwards:

$$\vec r_x \times \vec r_y = (-g_x, -g_y, 1).$$

| integral | we calculate | meaning |
|---|---|---|
| $\int_C f\,ds$ | with $\lvert\dot{\vec r}\rvert\,dt$ | length, mass |
| $\int_C \vec F \cdot d\vec r$ | with $\dot{\vec r}\,dt$ | work, circulation |
| $\iint_\Sigma f\,dS$ | with $\lvert\vec r_u \times \vec r_v\rvert\,du\,dv$ | surface area, mass |
| $\iint_\Sigma \vec F \cdot d\vec S$ | with $\vec r_u \times \vec r_v\,du\,dv$ | flux |

**5. From the boundary into the interior: Green's and Stokes' formulas.** Take a rectangle $[a, b] \times [c, d]$ and a plane field $(P, Q)$ of class $C^1$. We go around it anticlockwise. The right and left sides together contribute

$$\int_c^d \left(Q(b, y) - Q(a, y)\right)dy = \int_c^d\!\int_a^b Q_x\,dx\,dy,$$

and the bottom and top sides

$$\int_a^b \left(P(x, c) - P(x, d)\right)dx = -\int_a^b\!\int_c^d P_y\,dy\,dx.$$

(The fundamental theorem of calculus.) The circulation along the boundary is therefore the double integral of the function $Q_x - P_y$.

When we join two rectangles, we travel along the common side once up and once down. The contributions cancel and only the outer boundary remains.

:::risba skica
opis: Two adjacent rectangles, each traversed anticlockwise. On the common side the arrows point in opposite directions, so the contributions cancel. Only the circuit along the outer boundary remains.
območje: -0,1; -0,1 .. 6,1; 3,1
enota: 48
pravokotnik: 0; 0 .. 3; 3 | siva
pravokotnik: 3; 0 .. 6; 3 | siva
puščica: 0,5; 0,25 -> 2,4; 0,25 | | modra
puščica: 2,7; 0,5 -> 2,7; 2,5 | | modra debelo
puščica: 2,4; 2,75 -> 0,5; 2,75 | | modra
puščica: 0,3; 2,5 -> 0,3; 0,5 | | modra
puščica: 3,6; 0,25 -> 5,5; 0,25 | | oranžna
puščica: 5,7; 0,5 -> 5,7; 2,5 | | oranžna
puščica: 5,5; 2,75 -> 3,6; 2,75 | | oranžna
puščica: 3,3; 2,5 -> 3,3; 0,5 | | oranžna debelo
napis: 1,5; 1,5 | rot F · n | sredina
napis: 4,5; 1,5 | rot F · n | sredina
podnapis: On the common side the contributions cancel
:::

**Theorem (Green's formula).** Let $D \subset \mathbb R^2$ be a bounded region with a piecewise smooth boundary $\partial D$, oriented so that $D$ is on the left, and let $P$, $Q$ be of class $C^1$ on an open set containing $D$ and the boundary. Then

$$\oint_{\partial D} P\,dx + Q\,dy = \iint_D (Q_x - P_y)\,dx\,dy.$$

The same assembling of small pieces works on a curved surface in space; the role of $Q_x - P_y$ is taken over by the component of the curl in the direction of the normal.

**Theorem (Stokes).** Let $\Sigma$ be a bounded piecewise smooth oriented surface with a piecewise smooth closed boundary $\partial\Sigma$, and let $\vec F$ be of class $C^1$ on an open set containing $\Sigma$ and the boundary. If the orientations are consistent by the right-hand rule (the thumb points in the direction of $\vec n$, the fingers in the direction in which the boundary is traversed), then

$$\oint_{\partial\Sigma} \vec F \cdot d\vec r = \iint_\Sigma \operatorname{curl}\vec F \cdot d\vec S.$$

**Consequence 1.** Two surfaces with the same, equally oriented boundary have the same flux of the curl, if $\vec F$ is of class $C^1$ in a neighbourhood of both. You choose the one that is easier to calculate with.

**Consequence 2.** A region $D$ is **simply connected** if it is connected and every closed curve in it can be continuously shrunk to a point without leaving $D$. On such a region a field of class $C^1$ with $\operatorname{curl}\vec F = \vec 0$ is potential: as it shrinks, the curve sweeps out a surface in $D$, by Stokes the circulation is zero, and then we use condition 3 from point 3.

Now we can explain the clamp. A loop around the wire cannot be shrunk while staying outside the wire, so space without the wire is *not* simply connected. Every surface stretched across the loop cuts the wire, and a current flows there. The clamp therefore measures the current through the loop, regardless of its shape.

Try it: drag the wire towards the edge of the loop, distort the loop, then pull the wire out. Watch when the sum changes and what happens to the negative contributions at that point.

:::skica tokovne-klesce/zanka
opis: Interactive sketch. A round loop of radius 6 mm encircles a wire with a current of 25.1 A that lies 2 mm from the centre. The student moves the wire and five points on the loop. The circulation stays 25.1 A for every shape of the loop that encircles the wire once; when the wire is outside, the positive and negative contributions cancel and the circulation is 0.
:::

**6. Gauss's theorem.** For the flux out of a solid something similar holds: what flows from one small piece into its neighbour cancels on the common wall. What remains is the flux through the outer surface.

**Theorem (Gauss).** Let $V \subset \mathbb R^3$ be a bounded solid with a piecewise smooth boundary $\partial V$, oriented by the **outward** normal, and let $\vec F$ be of class $C^1$ on an open set containing $V$ and the boundary. Then

$$\iint_{\partial V} \vec F \cdot d\vec S = \iiint_V \operatorname{div}\vec F\,dV.$$

**Proof for the term with $R$.** Let the solid lie between the graphs:

$$V = \{(x, y) \in D,\; g_1(x, y) \leq z \leq g_2(x, y)\}.$$

Then

$$\iiint_V R_z\,dV = \iint_D \left(R(x, y, g_2) - R(x, y, g_1)\right)dx\,dy.$$

On the upper surface the outward normal is $(-g_{2x}, -g_{2y}, 1)$, on the lower one the opposite, $(g_{1x}, g_{1y}, -1)$, while on the vertical lateral surface it has no $z$ component. The right-hand side is therefore exactly the flux of the field $(0, 0, R)$ through $\partial V$. We treat $P$ and $Q$ in the same way and, if necessary, cut the solid into pieces. $\square$

We apply the theorem to a small ball, divide by its volume and let the radius tend to zero. This gives the meaning of the divergence at a point: the outward flux per unit volume.

:::premisli
Water flows freely through a closed mesh cage in a river, $\operatorname{div}\vec v = 0$. We replace the cage with one twice as large and also rotate it. What happens to the total flux through its surface, and why?
---
It stays zero. By Gauss's theorem the total flux is $\iiint_V 0\,dV = 0$ for every shape and position. Exactly as much water flows in through one side as flows out through the others.
:::

## Rešeni primeri

### Example 1: work done in the movement of a robot arm (easier)

The gripper of a robot carries a load of mass $2.0\,\mathrm{kg}$. A spring mechanism pulls it towards the vertical axis of the robot with the force $-k(x, y, 0)$, where $k = 200\,\mathrm{N/m}$. The gripper goes straight from the point $A(0.1,\,0,\,0)$ to the point $B(0.3,\,0.4,\,0.5)$ (metres, the $z$ axis vertically upwards). How much work do the weight and the spring do together? Take $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $m = 2.0\,\mathrm{kg}$, $k = 200\,\mathrm{N/m}$, $A(0.1,\,0,\,0)$, $B(0.3,\,0.4,\,0.5)$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the work $W$ of the force $\vec F = (-kx, -ky, -mg)$

:::formula
$W = \int_a^b \vec F(\vec r(t)) \cdot \dot{\vec r}(t)\,dt$; as a check $W = \varphi(B) - \varphi(A)$
:::

**Rešitev:**

1. We parametrise the line segment by

   $$\begin{aligned}\vec r(t) &= A + t(B - A) \\ &= (0.1 + 0.2t,\; 0.4t,\; 0.5t),\end{aligned}$$

   $0 \leq t \leq 1$. The derivative is $\dot{\vec r} = (0.2,\; 0.4,\; 0.5)$.
2. The spring:

   $$\begin{aligned}&-200\left((0.1 + 0.2t) \cdot 0.2 + 0.4t \cdot 0.4\right) \\ &= -200(0.02 + 0.2t) \\ &= -4 - 40t.\end{aligned}$$

3. The weight: $mg = 2 \cdot 9.81 = 19.62\,\mathrm{N}$, the dot product is $-19.62 \cdot 0.5 = -9.81$.
4. We integrate with respect to $t$ from $0$ to $1$: the spring gives $-4 - 20 = -24\,\mathrm{J}$, the weight $-9.81\,\mathrm{J}$.
5. Check: the field has the potential $\varphi = -\frac{k}{2}(x^2 + y^2) - mgz$. At $A$ it is $-100 \cdot 0.01 = -1\,\mathrm{J}$, at $B$ it is $-100 \cdot 0.25 - 9.81 = -34.81\,\mathrm{J}$. The difference is $-33.81\,\mathrm{J}$, which agrees.
6. Answer: the forces do $W = -33.8\,\mathrm{J}$ of work. In a slow movement the motors must supply $33.8\,\mathrm{J}$, and this along any path from $A$ to $B$.

### Example 2: the flux through a slanted grating in a channel

A channel of rectangular cross-section is $4\,\mathrm{m}$ wide and the water is $1.5\,\mathrm{m}$ deep. Measurements of the velocity (in $\mathrm{m/s}$) are described by the field

$$\vec v = \left(1.2\left(1 - \frac{y^2}{4}\right)\sqrt{\frac{z}{1.5}},\, 0,\, 0\right),$$

where $y \in [-2, 2]$ is the distance from the middle and $z \in [0,\,1.5]$ the height above the bottom. A grating that catches floating debris is tilted at $45^\circ$ and lies in the plane $x = z$. What is the flux $\Phi$ through the grating (hydrologists call it the discharge of the watercourse, in $\mathrm{m^3/s}$), and what is the average velocity in the cross-section?

**Podatki:** width $4\,\mathrm{m}$, depth $1.5\,\mathrm{m}$, $\vec v = (v_x, 0, 0)$ as above, grating $x = z$
**Iščemo:** the flux $\Phi$ and the average velocity $\bar v$

:::formula
$\Phi = \iint_D \vec v \cdot (\vec r_y \times \vec r_z)\,dy\,dz$, $\bar v = \frac{\Phi}{S}$, where $S$ is the area of the cross-section
:::

**Rešitev:**

1. The grating: $\vec r(y, z) = (z, y, z)$. The derivatives are $\vec r_y = (0, 1, 0)$ and $\vec r_z = (1, 0, 1)$.
2. The normal: $\vec r_y \times \vec r_z = (1, 0, -1)$. The first component is positive, so it points in the direction of the flow.
3. The dot product is $\vec v \cdot (1, 0, -1) = v_x$. The grating is $\sqrt 2$ times as large as the cross-section, but the flow hits it at an angle.
4. The integral splits into a product. Across the width:

   $$\int_{-2}^{2}\left(1 - \frac{y^2}{4}\right)dy = 4 - \frac{4}{3} = \frac{8}{3},$$

   over the depth:

   $$\int_0^{1.5}\sqrt{\frac{z}{1.5}}\,dz = \frac23 \cdot 1.5 = 1.$$
5. The flux: $\Phi = 1.2 \cdot \frac83 \cdot 1 = 3.2\,\mathrm{m^3/s}$.
6. The cross-section has the area $S = 4 \cdot 1.5 = 6\,\mathrm{m^2}$, so $\bar v = \frac{3.2}{6} = 0.53\,\mathrm{m/s}$.
7. Answer: $3.2\,\mathrm{m^3/s}$ flows through the grating, the same as through a vertical cross-section; the average velocity is $0.53\,\mathrm{m/s}$.

### Example 3: the current in a conductor from the magnetic field (exam level)

In a long cylindrical conductor of radius $2\,\mathrm{mm}$ the magnetic field strength (in $\mathrm{A/mm}$, coordinates in $\mathrm{mm}$) is

$$\vec H = 2\left(1 - \frac{x^2 + y^2}{8}\right)(-y,\, x,\, 0).$$

By Ampère's law the current density is $\vec J = \operatorname{curl}\vec H$. The curve $C$ is the intersection of the cylinder $x^2 + y^2 = 1$ with the plane $z = x$, oriented anticlockwise when viewed from the positive end of the $z$ axis. Calculate $\vec J$, then the circulation of $\vec H$ along $C$ using Stokes' theorem and also directly. What current flows through the whole conductor?

**Podatki:** $\vec H$ as above, radius of the conductor $2\,\mathrm{mm}$, $C$: $x^2 + y^2 = 1$, $z = x$
**Iščemo:** $\vec J$, $\oint_C \vec H \cdot d\vec r$ in two ways, the total current $I$

:::formula
$$\operatorname{curl}\vec H = (R_y - Q_z,\; P_z - R_x,\; Q_x - P_y)$$

$$\oint_{\partial\Sigma}\vec H \cdot d\vec r = \iint_\Sigma \operatorname{curl}\vec H \cdot d\vec S$$
:::

**Rešitev:**

1. The components are $P = -2y + \frac{y(x^2 + y^2)}{4}$ and $Q = 2x - \frac{x(x^2 + y^2)}{4}$. They do not depend on $z$ and $R = 0$, so the curl has only a third component.
2. $Q_x = 2 - \frac{3x^2 + y^2}{4}$ and $P_y = -2 + \frac{x^2 + 3y^2}{4}$. So $J_z = Q_x - P_y = 4 - (x^2 + y^2)$ in $\mathrm{A/mm^2}$.
3. For $\Sigma$ we take the piece of the plane $z = x$ above the disc $x^2 + y^2 \leq 1$. The upward normal is $(-1, 0, 1)$ and by the right-hand rule it is consistent with $C$. Therefore $\vec J \cdot (-1, 0, 1) = 4 - (x^2 + y^2)$.
4. In polar coordinates:

   $$\begin{aligned}\oint_C \vec H \cdot d\vec r &= \int_0^{2\pi}\!\int_0^1 (4 - \rho^2)\rho\,d\rho\,d\alpha \\ &= 2\pi\left(2 - \frac14\right) \\ &= \frac{7\pi}{2} \approx 11.0\,\mathrm{A}.\end{aligned}$$

5. Directly: $\vec r(t) = (\cos t, \sin t, \cos t)$, $0 \leq t \leq 2\pi$. On $C$ we have $\vec H = 2 \cdot \frac78(-\sin t, \cos t, 0)$ and $\vec H \cdot \dot{\vec r} = \frac74$. The integral is $\frac74 \cdot 2\pi = \frac{7\pi}{2}$, as before.
6. We get the total current by integrating up to the radius $2$:

   $$I = 2\pi\left(2 \cdot 4 - \frac{16}{4}\right) = 8\pi \approx 25.1\,\mathrm{A}.$$

7. Answer: $\vec J = (0, 0, 4 - x^2 - y^2)\,\mathrm{A/mm^2}$, the loop encloses $11.0\,\mathrm{A}$, and $25.1\,\mathrm{A}$ flows through the conductor.

### Example 4: your turn – heat from a hot cylinder

A steel cylinder of radius $0.10\,\mathrm{m}$ and height $0.20\,\mathrm{m}$ is heated by an electric current. The heat flux density in it is $\vec q = (20x,\, 20y,\, 10z)$ (in $\mathrm{kW/m^2}$, coordinates in metres, the bottom face lies in the plane $z = 0$, the axis of the cylinder is the $z$ axis). How much heat per second leaves the cylinder, and how much of it through the lateral surface?

**Podatki:** radius $0.10\,\mathrm{m}$, height $0.20\,\mathrm{m}$, $\vec q = (20x,\, 20y,\, 10z)$
**Iščemo:** the total heat flow $\Phi_{\mathrm{all}}$ and the flow through the lateral surface $\Phi_{\mathrm{LSA}}$

:::formula
$\iint_{\partial V}\vec q \cdot d\vec S = \iiint_V \operatorname{div}\vec q\,dV$
:::

**Rešitev:**

1. The divergence is constant:

   $$\operatorname{div}\vec q = 20 + 20 + 10 = 50\,\mathrm{kW/m^3}.$$

2. The volume of the cylinder is

   $$\pi \cdot 0.10^2 \cdot 0.20 = 0.002\pi\,\mathrm{m^3},$$

   so

   $$\Phi_{\mathrm{all}} = 50 \cdot 0.002\pi = 0.1\pi\,\mathrm{kW} \approx 314\,\mathrm{W}.$$

3. Nothing flows through the bottom face ($z = 0$), because $q_z = 0$ there.
4. Find the flux through the top face and through the lateral surface yourself:

:::premisli
What is the flux through the top face, and how much is left for the lateral surface?
---
At the top the flux density is $10 \cdot 0.20 = 2\,\mathrm{kW/m^2}$, the area $0.01\pi\,\mathrm{m^2}$, the flux $0.02\pi\,\mathrm{kW} \approx 63\,\mathrm{W}$. What is left for the lateral surface is

$$\Phi_{\mathrm{LSA}} = 0.1\pi - 0.02\pi = 0.08\pi\,\mathrm{kW} \approx 251\,\mathrm{W}.$$

Check: on the lateral surface $\vec q \cdot \vec n = 20 \cdot 0.10 = 2\,\mathrm{kW/m^2}$, its area is $0.04\pi\,\mathrm{m^2}$, and the product is $0.08\pi\,\mathrm{kW}$.
:::

## Pogoste napake

- **“The curl is zero, so the circulation is zero.”** This follows only if you can stretch across the curve a surface on which the field is of class $C^1$ everywhere and has zero curl *everywhere*. For a loop around a wire there is no such surface: every one cuts the wire.
- **Gauss's theorem on an open surface.** A hemispherical shell or the lateral surface of a cylinder is not the boundary of a solid. First close the surface with a lid, calculate the total flux and then subtract the flux through the lid.
- **The lost magnitude of the normal.** Anyone who takes the unit normal and $du\,dv$ for the flux forgets the area factor. In $\vec r_u \times \vec r_v$ the direction and the factor are already combined; do not normalise the vector.
- **Inconsistent orientation.** The opposite direction of traversal changes the sign of the result. For Stokes always use the right-hand rule, for Gauss the outward normal.
- **Work from the start and end points for a non-potential force.** The difference of potentials is valid only if a potential exists. Otherwise integrate along the actual path.

## Povzetek

- **Line integral** (work): we substitute the parametrisation into the field and take the dot product with the derivative,
$$\int_C \vec F \cdot d\vec r = \int_a^b \vec F(\vec r(t)) \cdot \dot{\vec r}(t)\,dt.$$
- **Potential field:** the work is $\varphi(B) - \varphi(A)$, along a closed curve zero.
- **The flux** through a surface is calculated with the normal $\vec r_u \times \vec r_v$, for a graph $(-g_x, -g_y, 1)$.
- **Stokes:** the circulation along the boundary is the flux of the curl through the surface (right-hand rule); in the plane this is Green's formula.
- **Gauss:** the outward flux through a *closed* surface is the triple integral of the divergence.
- **Condition:** the field must be of class $C^1$ on the whole surface or in the whole solid.

## Za izpit

You must be able to state:

- the definitions of the line integral of a scalar and of a vector field and the effect of orientation,
- the gradient theorem with proof and the three equivalent conditions for a field to be potential,
- the definition of flux and the normal of the graph of a function,
- Green's formula with proof for a rectangle and Stokes' theorem with all its conditions,
- Gauss's theorem with all its conditions and the proof for the term with $R$,
- why $\operatorname{curl}\vec F = \vec 0$ is sufficient for a potential on a simply connected region, but not necessarily elsewhere.

### Task 1: the force of water on an underwater dome

A concrete dome in the shape of a hemisphere of radius $2\,\mathrm{m}$ stands on the bottom of a lake $10\,\mathrm{m}$ deep and is sealed to the bottom, so that there is no water beneath it. The pressure of the water (without atmospheric pressure) is $p = \rho g(10 - z)$, where $z$ is the height above the bottom, $\rho = 1000\,\mathrm{kg/m^3}$ and $g = 9.81\,\mathrm{m/s^2}$. The force of the water on a small piece of the surface is $-p\,\vec n\,dS$ ($\vec n$ is the outward normal). (a) Use Gauss's theorem to show that a body of volume $V$ that is *completely* surrounded by water is acted on by an upward force $\rho g V$. (b) Calculate the vertical force on the dome. (c) Check it with a direct surface integral.

**Rešitev:**

1. (a) The vertical component of the force is $F_z = -\iint_{\partial V} p\,n_z\,dS$, that is, the negative flux of the field $(0, 0, p)$. Its divergence is $p_z = -\rho g$.
2. By Gauss $F_z = -\iiint_V (-\rho g)\,dV = \rho g V$. The horizontal components are zero, because $p_x = p_y = 0$ (Archimedes' principle).
3. (b) The dome by itself is not a closed surface. We close it with the disc $z = 0$; we get a half-ball of volume $V = \frac23\pi \cdot 2^3 = \frac{16\pi}{3} = 16.76\,\mathrm{m^3}$.
4. With water all around, the force would be $\rho g V$ upwards. From this we subtract the contribution of the bottom disc (the pressure at the bottom times the area), $\rho g \cdot 10 \cdot 4\pi = 40\pi\rho g$, because there is no water there.
5. Therefore $F_z = \rho g\left(\frac{16\pi}{3} - 40\pi\right) = -\frac{104\pi}{3}\rho g$.
6. With numbers: $\rho g = 9810\,\mathrm{N/m^3}$ and $\frac{104\pi}{3} = 108.9\,\mathrm{m^3}$, so $F_z \approx -1.07 \cdot 10^6\,\mathrm{N}$.
7. (c) With the angle $\vartheta$ from the vertical we have $z = 2\cos\vartheta$, $n_z = \cos\vartheta$ and $dS = 4\sin\vartheta\,d\vartheta\,d\alpha$. So

   $$F_z = -8\pi\rho g\,K,$$

   $$K = \int_0^{\pi/2}(10 - 2\cos\vartheta)\cos\vartheta\sin\vartheta\,d\vartheta.$$

8. The value of the integral is $K = 10 \cdot \frac12 - 2 \cdot \frac13 = \frac{13}{3}$, so $F_z = -\frac{104\pi}{3}\rho g$, the same as in step 5.
9. Answer: the water presses the dome against the bottom with a force of approximately $1.07\,\mathrm{MN}$.

### Task 2: the area of a plot of land from coordinates

(a) State Green's formula precisely and derive $S = \frac12\oint_{\partial D} x\,dy - y\,dx$ from it. (b) Derive a formula for the area of a polygon whose sides do not cross, with vertices $(x_i, y_i)$ listed anticlockwise. (c) A surveyor has measured the corner points of a plot of land (in metres): $(0, 0)$, $(40, 0)$, $(50, 30)$, $(20, 45)$, $(-5, 25)$. Calculate the area.

**Rešitev:**

1. (a) Let $D$ be a bounded region with a piecewise smooth boundary, traversed so that $D$ is on the left, and let $P$, $Q$ be of class $C^1$ on a neighbourhood of $D$ and its boundary. Then

   $$\oint_{\partial D} P\,dx + Q\,dy = \iint_D (Q_x - P_y)\,dx\,dy.$$

2. We take $P = -\frac{y}{2}$ and $Q = \frac{x}{2}$. Then $Q_x - P_y = \frac12 + \frac12 = 1$, and the double integral is the area $S$.
3. (b) We parametrise the side from $(x_i, y_i)$ to $(x_{i+1}, y_{i+1})$ linearly: $x = x_i + t\,\Delta x$, $y = y_i + t\,\Delta y$, $0 \leq t \leq 1$.
4. On it $x\,\Delta y - y\,\Delta x = x_i\,\Delta y - y_i\,\Delta x$, because the terms with $t$ cancel. When we substitute the differences of the coordinates, what remains is $x_i y_{i+1} - x_{i+1} y_i$.
5. We add up over all the sides: $S = \frac12\sum_i (x_i y_{i+1} - x_{i+1} y_i)$, where the last vertex is followed by the first.
6. (c) The contributions in order are: $0$; $40 \cdot 30 - 50 \cdot 0 = 1200$; $50 \cdot 45 - 20 \cdot 30 = 1650$; $20 \cdot 25 - (-5) \cdot 45 = 725$; $0$.
7. The sum is $1200 + 1650 + 725 = 3575$, the area $S = \frac{3575}{2} = 1787.5\,\mathrm{m^2}$.
8. Answer: the plot measures $1787.5\,\mathrm{m^2}$. Measurements on the boundary were enough.

### Task 3: a charge in a closed surface

A point charge $e = 5.0\,\mathrm{nC}$ at the origin creates the electric field $\vec E = \frac{e}{4\pi\varepsilon_0}\frac{\vec r}{r^3}$, where $\varepsilon_0 = 8.854 \cdot 10^{-12}\,\mathrm{As/(Vm)}$. Away from the origin $\operatorname{div}\vec E = 0$. (a) Calculate the flux of $\vec E$ through a sphere of radius $a$ centred at the origin. (b) Justify whether this contradicts Gauss's theorem. (c) Prove that the outward flux is the same through every closed piecewise smooth surface that encloses the charge. (d) What is the flux through one face of a cube with the charge at its centre?

**Rešitev:**

1. (a) On the sphere $\vec n = \frac{\vec r}{a}$, so $\vec E \cdot \vec n = \frac{e}{4\pi\varepsilon_0 a^2}$ is constant. We multiply by the surface area $4\pi a^2$ and get $\Phi = \frac{e}{\varepsilon_0}$, independent of $a$.
2. $\Phi = \frac{5.0 \cdot 10^{-9}}{8.854 \cdot 10^{-12}} = 565\,\mathrm{Vm}$.
3. (b) There is no contradiction. The theorem requires the field to be of class $C^1$ in the *whole* solid, but $\vec E$ is not defined at the origin.
4. (c) Let the surface $\Sigma$ enclose the charge. We choose a small sphere $\Sigma_a$ around the origin that lies entirely inside $\Sigma$. In the solid between them the field is of class $C^1$ and $\operatorname{div}\vec E = 0$, so the total flux through the boundary of this solid is zero.
5. The boundary consists of $\Sigma$ with the outward normal and $\Sigma_a$ with a normal pointing towards the origin. The flux through $\Sigma$ minus the outward flux through $\Sigma_a$ is therefore zero, so they are equal: $\frac{e}{\varepsilon_0}$.
6. (d) A cube is a closed surface. By symmetry its six faces have equal fluxes, so the flux through one is $\frac{565}{6} = 94\,\mathrm{Vm}$.
7. Answer: the flux is $565\,\mathrm{Vm}$ through every surface around the charge and $94\,\mathrm{Vm}$ through one face of the cube.

## Drugače: Z analogijo

Imagine a department store with many rooms.

- **Gauss.** How many people leave the store in one minute? At the outer doors you count exits minus entrances, or you add up the same difference over all the rooms. The passages between rooms cancel: whoever leaves one room enters the next.
- **Stokes.** On a table lie many smooth wheels, all turning anticlockwise and sliding against one another. Where two touch, their rims move in opposite directions. But all of them pull a belt around the whole group anticlockwise. The belt is the boundary, the wheels are the curl.
- **Potential.** The height difference between two mountain huts is the same along all paths, but the number of steps is not.

## Drugače: Uporaba v stroki

- **Electrical engineering.** A current clamp and a Rogowski coil measure the circulation of the magnetic field and thereby the current.
- **Water management.** The discharge of a river is determined by dividing the cross-section into vertical strips, measuring the velocity at a few depths in each and adding up the products of velocity and area. This is an approximation of a surface integral.
- **Surveying.** A planimeter measures the area of a figure on a plan just by tracing its boundary. This too is Green's formula.
- **Civil engineering.** The force of water on a curved dam or an underwater tunnel is a surface integral of the pressure; we often obtain it by closing the surface.
- **Mechanical and power engineering.** The finite volume method divides a fluid into cells and writes down Gauss's theorem for each. What leaves one cell enters the next, so mass and energy are conserved.

## Drugače: Bolj natančno

**A single theorem.** The fundamental theorem of calculus, the gradient theorem, Green's formula, and Stokes' and Gauss's theorems have the same structure: the integral of a derivative over a region equals an integral over the boundary. With differential forms: $\int_M d\omega = \int_{\partial M}\omega$.

**How many currents does a loop enclose?** Let $\vec F = \left(\frac{-y}{x^2 + y^2}, \frac{x}{x^2 + y^2}, 0\right)$. Locally this is the gradient of the polar angle. Along a closed curve that does not cross the $z$ axis, the circulation is therefore the total change of the angle, $2\pi N$, where $N$ is the **winding number**: how many times the curve goes around the axis. That is why the reading of a clamp with a wire wound $N$ times through it increases $N$ times.

## Preveri se

? A meter in a ventilation duct determines the air velocity $\vec v$ at the points of a mesh $\Sigma$. What does $\iint_\Sigma \vec v \cdot d\vec S$ tell us?
- The average velocity of the air through the mesh.
~ You get the average only when you divide the integral by the area. The unit of the integral is $\mathrm{m^3/s}$, not $\mathrm{m/s}$.
+ The volume of air that passes through the mesh per unit time in the direction of the chosen normal.
- The work done by the air in passing through the mesh.
~ Work is a line integral of a force along a path. Here we integrate a velocity over a surface.
> The flux adds up $\vec v \cdot \vec n\,dS$: the normal component of the velocity times the area. The unit is $\mathrm{m/s} \cdot \mathrm{m^2} = \mathrm{m^3/s}$.

? Order the closed paths in rotating oil with the force $\vec F = (-y, x)$ by the work of this force, from the smallest (including negative) to the largest.
1. a circle of radius $1$, clockwise
2. the boundary of a square of side $1$, anticlockwise
3. a circle of radius $1$, anticlockwise
4. the boundary of a square of side $2$, anticlockwise
> By Green the work is twice the area, with the sign of the orientation: $-2\pi \approx -6.28$; $2$; $2\pi \approx 6.28$; $8$. The position of the centre is not important, because the curl is $2$ everywhere.

? The flux of $\operatorname{curl}\vec F$ through a flat disc is $5$. We replace the disc with a hemispherical cap that has the same boundary and a consistent orientation; $\vec F$ is of class $C^1$ everywhere. What happens to the flux of the curl?
- It doubles, because a hemisphere has twice the surface area of the disc.
~ The surface area does indeed become twice as large, but the normal points in different directions. The flux is determined by the boundary, not by the surface area.
+ It stays $5$.
- It becomes $0$, because the hemisphere encloses space.
~ The flux through a *closed* surface, that is, through the cap and the disc together, would be zero. The cap by itself has a boundary.
> By Stokes' theorem both fluxes equal the circulation of $\vec F$ along the common boundary.

? The wind pushes a drone with a constant force $\vec F = (3, 2)\,\mathrm{N}$. The drone flies the path in the figure from $A$ to $B$ (coordinates in metres). How much work does the wind do?
:::risba graf
opis: The broken-line path of the drone from A(1, 1) up to (1, 4), then right to (6, 4) and down to B(6, 3).
x: 0 .. 7 | 1 | x
y: 0 .. 5 | 1 | y
črta: 1; 1 -> 1; 4 -> 6; 4 -> 6; 3 | modra debelo
točka: 1; 1 | A | pod
točka: 6; 3 | B | pod
:::
= 19 J | 0.1
~ 23 | The last part of the path goes down, so the work there is $2 \cdot (-1) = -2$, not $+2$.
~ 32.4 | You multiplied the magnitude of the force by the length of the path. You must take the direction into account: the dot product.
~ 24 | You used the coordinates of the end point instead of the displacement from $A$ to $B$.
> A constant force has the potential $3x + 2y$, so the work depends only on the displacement $(5, 2)$: $3 \cdot 5 + 2 \cdot 2 = 19\,\mathrm{J}$.

? In a reactor in the shape of a cuboid with sides $1\,\mathrm{m}$, $2\,\mathrm{m}$ and $3\,\mathrm{m}$ (with edges along the coordinate axes) the molar flux density is $\vec j = (2x + y,\; 3y - z,\; z + x^2)$ in $\mathrm{mol/(m^2\,s)}$. How many moles per second flow outwards through the whole surface?
= 36 mol/s | 0.1
~ 6 | This is the divergence, that is, the flow out of one cubic metre. Multiply it by the volume as well.
~ 132 | You multiplied the divergence by the surface area of the cuboid ($22\,\mathrm{m^2}$) instead of by its volume.
> $\operatorname{div}\vec j = 2 + 3 + 1 = 6$, the volume is $6\,\mathrm{m^3}$, and by Gauss the flux is $6 \cdot 6 = 36\,\mathrm{mol/s}$.

:::simboli
\vec F | vector field (e.g. a force) | \vec F = (P, Q, R) |
P, Q, R | components of the vector field | |
f | scalar field | |
C | oriented curve | |
\vec r | position vector; parametrisation of a curve or a surface | | m
t | parameter of the curve | |
a, b | initial and final values of the parameter | | | for the rectangle the limits for $x$
c, d | limits of the rectangle for $y$ | |
s | length of the curve | ds = \lvert\dot{\vec r}\rvert\,dt | m
\varphi | potential of the field | \nabla\varphi = \vec F |
A, B | start and end points of the path | |
x, y, z | coordinates | | m
\Sigma | oriented surface | |
D | region in the plane | |
V | solid or its volume | | m^3
\vec S | oriented surface element | d\vec S = \vec n\,dS | m^2
S | area or surface area | | m^2
\vec n | unit normal | | – | length 1
u, v | parameters of the surface | |
g | function whose graph is the surface | z = g(x, y) | | in the tasks with a force the gravitational acceleration
W | work | W = \int_C \vec F \cdot d\vec r | J
\Phi | flux through a surface | \Phi = \iint_\Sigma \vec v \cdot d\vec S | | for water in $\mathrm{m^3/s}$
I | electric current | I = \iint_\Sigma \vec J \cdot d\vec S | A
\rho | distance from the axis (polar coordinate) | \rho = \sqrt{x^2 + y^2} | mm | in the task with the dome the density of water
\alpha | polar angle | | rad
\vartheta | angle from the vertical | | rad
F_z | vertical component of the force of the water | | N
K | value of the integral over the angle | | m | only in the task with the dome
\vec v | velocity of the fluid | | m/s
\bar v | average velocity in the cross-section | \bar v = \frac{\Phi}{S} | m/s
\vec H | magnetic field strength | | A/mm
\vec J | electric current density | \vec J = \operatorname{curl}\vec H | A/mm^2
\vec E | electric field strength | | V/m
e | electric charge | | As
p | pressure of the water | p = \rho g(10 - z) | Pa | only in the task with the dome
\vec q | heat flux density | | kW/m^2
:::

<<RACUN
integral: 1 | t | 0 | pi/2 | pi/2
integral: 2*b*x^2+b*(1-x^2) | x | -1 | 1 | 8*b/3
integral: -4-40*t | t | 0 | 1 | -24
vrednost: -24-2*9.81*0.5 | -33.81
integral: 1-y^2/4 | y | -2 | 2 | 8/3
integral: sqrt(z/1.5) | z | 0 | 1.5 | 1
vrednost: 1.2*8/3 | 3.2
vrednost: 3.2/6 | 0.53
odvod: 2*x-x*(x^2+y^2)/4 | x | 2-(3*x^2+y^2)/4
odvod: -2*y+y*(x^2+y^2)/4 | y | -2+(x^2+3*y^2)/4
integral: 2*pi*(4-r^2)*r | r | 0 | 1 | 7*pi/2
integral: 2*pi*(4-r^2)*r | r | 0 | 2 | 8*pi
vrednost: 50*3.14159*0.1^2*0.2*1000 | 314
vrednost: 0.08*3.14159*1000 | 251
integral: (10-2*cos(t))*cos(t)*sin(t) | t | 0 | pi/2 | 13/3
vrednost: 9810*(16*pi/3-40*pi) | -1.07*10^6
vrednost: (40*30-50*0+50*45-20*30+20*25+5*45)/2 | 1787.5
vrednost: 5*10^-9/(8.854*10^-12) | 565
vrednost: 564.7/6 | 94.1
vrednost: 3*5+2*2 | 19
vrednost: (2+3+1)*1*2*3 | 36
>>
