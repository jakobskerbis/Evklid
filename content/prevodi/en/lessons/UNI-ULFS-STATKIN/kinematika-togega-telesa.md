---
izvirnik: ca4bda0f8f63
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

When steam engines were being built at the end of the 18th century, engineers, James Watt among them, had to use cranks and rods to convert the rocking of a beam into the straight-line motion of a piston. They needed the velocity of every part of the mechanism in every position, but they only knew how to calculate the motion of points. What helped was an idea that Johann Bernoulli had already used for rolling and that Michel Chasles proved in general in the 19th century: at a given instant, every plane motion of a rigid body is either a translation or a **rotation about one single point**. We call this point the **instantaneous centre of rotation**.

Try it out with an experiment you can do at home. Attach a small light to the rim of a wheel, roll the wheel uniformly in the dark and photograph it with a long exposure. The light traces arcs (a cycloid) that stop for an instant at the ground and stretch out at the top. Which point of the wheel is the fastest and which is at rest? The answer given by the instantaneous centre is exact and quick, and this is just what the exam expects of you: the velocities and accelerations of the points of a mechanism in a given position.

## Razlaga

### 1. The tempting wrong picture

At first most students think: “The wheel is travelling at speed $v$, so all its points move at that speed.” Or: “The points of the wheel circle around the axle, so all the points on the rim have the same speed $\omega R$.”

Both pictures are wrong, but each contains half the truth. The photograph of the light shows that the point at the ground stops for an instant, while the point at the top moves twice as fast as the axle. The correct picture adds the two halves: the motion of the wheel is a **displacement together with the axle** and at the same time a **rotation about the axle**. At the ground the velocities $v$ (forwards) and $\omega R$ (backwards) subtract, at the top they add. We will now write this down precisely for any rigid body.

### 2. The rigid body and the types of plane motion

**Definition.** A **rigid body** is a body in which the distance between any two points is the same at all times: $|\vec{r}_B - \vec{r}_A| = \text{const.}$

**Definition.** A motion is **plane motion** if all points of the body move in planes parallel to some fixed plane. It is enough to look at one cross-section of the body in this plane; the rotation is then always about an axis perpendicular to the plane, so the angular velocity is $\vec{\omega} = \omega\,\vec{k}$ and the angular acceleration is $\vec{\alpha} = \alpha\,\vec{k}$ (with $\vec{k}$ perpendicular to the plane).

We distinguish three types of plane motion:

- **translation** ($\omega = 0$ at all times): at a given instant all points have the same velocity and the same acceleration; a line segment in the body stays parallel to itself (even when the points travel along curves, like a swing hung on two parallel rods of equal length, or the cabin of a Ferris wheel);
- **rotation about a fixed axis**: the points move in circles, $v = \omega r$;
- **general plane motion**: a wheel, a connecting rod in an engine, a ladder sliding along a wall.

Angular velocity is a property of the **whole body**, not of a chosen point: every line segment in the body turns through the same angle.

### 3. The theorem on the velocities of two points

**Theorem.** For any two points $A$ and $B$ of a rigid body in plane motion

$$\vec{v}_B = \vec{v}_A + \vec{\omega} \times \vec{r}_{AB},$$

where $\vec{r}_{AB} = \vec{r}_B - \vec{r}_A$. The relative velocity $\vec{\omega} \times \vec{r}_{AB}$ is perpendicular to $AB$ and has magnitude $\omega\,|AB|$.

**Proof.** Since the body is rigid, $\vec{r}_{AB} \cdot \vec{r}_{AB} = \text{const.}$; differentiating gives $2\,\vec{r}_{AB} \cdot \dot{\vec{r}}_{AB} = 0$. The vector $\dot{\vec{r}}_{AB} = \vec{v}_B - \vec{v}_A$ is therefore perpendicular to $\vec{r}_{AB}$, so in the plane it can be written as $\omega\,\vec{k} \times \vec{r}_{AB}$. The number $\omega$ is the same for all pairs of points, because in a rigid body all line segments turn through the same angle $\varphi$, $\omega = \dot{\varphi}$.

**Corollary (theorem on the projections of velocities).** The projections of the velocities of points $A$ and $B$ onto the line $AB$ are equal:

$$\vec{v}_A \cdot \vec{e}_{AB} = \vec{v}_B \cdot \vec{e}_{AB}.$$

Otherwise the distance $AB$ would change. This is the quickest check of any calculation.

:::premisli
A wheel with its axle at $S$ rolls to the right at speed $v_S$. What are the velocity of the relative rotation and the total velocity of the point at the top of the rim?
---
The relative velocity of the rotation is perpendicular to $SB$ and has magnitude $\omega R$; at the top it points forwards, the same way as $\vec{v}_S$. In rolling without slipping $\omega R = v_S$, so the top has speed $2v_S$. At the ground the relative velocity points backwards and cancels with $v_S$ to give zero.
:::

### 4. The instantaneous centre of rotation

**Definition.** The **instantaneous centre of rotation** $P$ is the point of the plane (rigidly attached to the body, possibly outside it) that has zero velocity at the given instant.

**Theorem.** If $\omega \ne 0$, the instantaneous centre exists and is unique. It lies on the line through $A$ perpendicular to $\vec{v}_A$, at a distance

$$r_{AP} = \frac{v_A}{\omega},$$

on the side for which $A$ rotates about $P$ in the sense of $\omega$. The speed of every point $B$ is then $v_B = \omega\,r_{PB}$, and its velocity is perpendicular to $PB$.

**Proof.** We are looking for $P$ with $\vec{v}_P = \vec{v}_A + \vec{\omega} \times \vec{r}_{AP} = 0$. Take the vector product with $\vec{\omega}$ from the left: $\vec{\omega} \times \vec{v}_A + \vec{\omega} \times (\vec{\omega} \times \vec{r}_{AP}) = 0$. Since $\vec{r}_{AP}$ lies in the plane, $\vec{\omega} \times (\vec{\omega} \times \vec{r}_{AP}) = -\omega^2\vec{r}_{AP}$, so $\vec{r}_{AP} = \dfrac{\vec{\omega} \times \vec{v}_A}{\omega^2}$. There is exactly one solution and its magnitude is $v_A/\omega$. For $P$ the theorem on velocities gives $\vec{v}_B = \vec{\omega} \times \vec{r}_{PB}$, which is perpendicular to $PB$ with magnitude $\omega r_{PB}$.

**Construction.** If you know the directions of the velocities of two points, draw at each of them the perpendicular to its velocity; the intersection is $P$. Special cases:

- the perpendiculars are parallel (the velocities are parallel, $A$ and $B$ are not on a common perpendicular): $P$ is “at infinity”, $\omega = 0$, at this instant the body is in translation and $\vec{v}_A = \vec{v}_B$;
- the velocities are parallel and perpendicular to $AB$: $P$ lies on the line $AB$, where it is cut by the line through the tips of the velocity vectors.

In rolling without slipping the instantaneous centre is at the contact point, so $v_S = \omega R$.

**Important.** The instantaneous centre has zero velocity, **but not zero acceleration**. The contact point of a rolling wheel has an acceleration $\omega^2R$ upwards, which is why the wheel lifts it at the next instant. During the motion the instantaneous centre moves both in the body and in the plane; for accelerations you must not use it as a fixed axis.

### 5. Accelerations

**Theorem.** For points $A$ and $B$ of a rigid body in plane motion

$$\vec{a}_B = \vec{a}_A + \vec{\alpha} \times \vec{r}_{AB} - \omega^2\vec{r}_{AB}.$$

The term $\vec{\alpha} \times \vec{r}_{AB}$ is the tangential acceleration of the relative rotation (perpendicular to $AB$, magnitude $\alpha\,|AB|$), and the term $-\omega^2\vec{r}_{AB}$ is the centripetal one (from $B$ towards $A$, magnitude $\omega^2|AB|$).

**Derivation.** We differentiate the theorem on velocities: $\dot{\vec{\omega}} = \vec{\alpha}$ and $\dot{\vec{r}}_{AB} = \vec{\omega} \times \vec{r}_{AB}$, so $\vec{a}_B = \vec{a}_A + \vec{\alpha} \times \vec{r}_{AB} + \vec{\omega} \times (\vec{\omega} \times \vec{r}_{AB})$; in the plane the last term equals $-\omega^2\vec{r}_{AB}$.

**Procedure for a mechanism.** (1) Draw the position and mark the known velocities. (2) Use the instantaneous centre or the vector equation to find the angular velocities of all links. (3) Write the acceleration equation for each link and resolve it into the $x$ and $y$ components; the unknowns are the angular accelerations and the magnitudes of the accelerations of the sliders. (4) Check with the theorem on projections.

## Rešeni primeri

### Example 1 (easier)

A wheel of radius $0.35\,\mathrm{m}$, with the light from the experiment on its rim, rolls without slipping on horizontal ground. The axle moves at a speed of $5.0\,\mathrm{m/s}$. What is the angular velocity of the wheel, and what are the speeds of the light when it is at the top, at the ground and at axle height at the front?

**Podatki:** $R = 0.35\,\mathrm{m}$, $v_S = 5.0\,\mathrm{m/s}$, rolling without slipping
**Iščemo:** $\omega$, $v_{top}$, $v_{bottom}$, $v_{front}$

:::formula
$\omega = \dfrac{v_S}{R}$, $v_B = \omega\,r_{PB}$ (instantaneous centre $P$ at the contact point)
:::

**Rešitev:**

1. The contact point does not slip, so it is the instantaneous centre: $\omega = 5.0/0.35\,\mathrm{s^{-1}} \approx 14.3\,\mathrm{s^{-1}}$.
2. The top is at a distance $2R$ from the instantaneous centre: $v_{top} = \omega \cdot 2R = 2v_S = 10\,\mathrm{m/s}$, horizontally forwards.
3. At the ground the light is at the instantaneous centre: $v_{bottom} = 0$.
4. The point at axle height at the front is at a distance $R\sqrt{2}$ from the instantaneous centre: $v_{front} = v_S\sqrt{2} \approx 7.07\,\mathrm{m/s}$, at $45^\circ$ downwards and forwards (perpendicular to the line joining it to the instantaneous centre).
5. Answer: $\omega \approx 14.3\,\mathrm{s^{-1}}$; the light has a speed of $10\,\mathrm{m/s}$ at the top, is at rest at the ground, and has a speed of $7.07\,\mathrm{m/s}$ at axle height at the front. That is why the arcs in the photograph bunch together near the ground.

### Example 2

A ladder of length $5.0\,\mathrm{m}$ is sliding: its lower end $A$ moves along the ground away from the wall at a speed of $1.2\,\mathrm{m/s}$, and its upper end $B$ slides down a vertical wall. At the instant when the ladder makes an angle of $40^\circ$ with the ground, find the angular velocity of the ladder and the velocities of its upper end and its midpoint.

**Podatki:** $L = 5.0\,\mathrm{m}$, $v_A = 1.2\,\mathrm{m/s}$ (horizontal), $\vec{v}_B$ vertical, $\varphi = 40^\circ$
**Iščemo:** $\omega$, $v_B$, $v_M$

:::formula
$P$ = intersection of the vertical through $A$ and the horizontal through $B$; $\omega = \dfrac{v_A}{r_{PA}}$, $v = \omega\,r_P$
:::

**Rešitev:**

1. The velocity of $A$ is horizontal, so the instantaneous centre lies on the vertical through $A$; the velocity of $B$ is vertical, so the instantaneous centre lies on the horizontal through $B$. The intersection is a vertex of the rectangle with sides $L\cos\varphi$ and $L\sin\varphi$.
2. $r_{PA} = L\sin\varphi = 5.0 \cdot 0.643\,\mathrm{m} \approx 3.21\,\mathrm{m}$, $r_{PB} = L\cos\varphi \approx 3.83\,\mathrm{m}$.
3. $\omega = v_A/r_{PA} = 1.2/3.214\,\mathrm{s^{-1}} \approx 0.373\,\mathrm{s^{-1}}$.
4. $v_B = \omega\,r_{PB} = 0.373 \cdot 3.83\,\mathrm{m/s} \approx 1.43\,\mathrm{m/s}$, downwards. The same follows from $v_A\cot\varphi = 1.2 \cdot 1.192\,\mathrm{m/s}$.
5. The midpoint $M$ is half a diagonal of the rectangle away from the instantaneous centre, that is $L/2$: $v_M = 0.373 \cdot 2.5\,\mathrm{m/s} \approx 0.93\,\mathrm{m/s}$.
6. Check with the projections onto $AB$: $v_A\cos\varphi = 1.2 \cdot 0.766 \approx 0.919\,\mathrm{m/s}$ and $v_B\sin\varphi = 1.43 \cdot 0.643 \approx 0.919\,\mathrm{m/s}$. ✓
7. Answer: the ladder rotates at $0.373\,\mathrm{s^{-1}}$, the upper end moves down at $1.43\,\mathrm{m/s}$ and the midpoint moves at $0.93\,\mathrm{m/s}$.

### Example 3 (harder)

A slider-crank mechanism: the crank $OA$ of length $r = 0.10\,\mathrm{m}$ rotates about $O$ in the positive sense with a constant angular velocity of $20\,\mathrm{s^{-1}}$. The connecting rod $AB$ of length $l = 0.40\,\mathrm{m}$ is pinned at $B$ to a slider (the piston), which slides along a horizontal line through $O$. In the position in which the crank makes an angle of $60^\circ$ with the horizontal (A is above the line), use the instantaneous centre to find the angular velocity of the connecting rod and the velocity of the piston, and then find the angular acceleration of the connecting rod and the acceleration of the piston.

**Podatki:** $r = 0.10\,\mathrm{m}$, $\omega_1 = 20\,\mathrm{s^{-1}}$ (constant), $l = 0.40\,\mathrm{m}$, $\theta = 60^\circ$, $B$ on the line through $O$
**Iščemo:** $\omega_2$, $v_B$, $\alpha_2$, $a_B$

:::formula
$v_A = \omega_1 r$, $\omega_2 = \dfrac{v_A}{r_{PA}}$, $v_B = \omega_2 r_{PB}$; $\vec{a}_B = \vec{a}_A + \vec{\alpha}_2 \times \vec{r}_{AB} - \omega_2^2\vec{r}_{AB}$
:::

**Rešitev:**

1. **Position.** The origin is at $O$, the $x$ axis runs along the line of the slider. $A = (0.050,\ 0.0866)\,\mathrm{m}$. For $B$ we have $(x_B - 0.050)^2 + 0.0866^2 = 0.40^2$, so $x_B = 0.050 + \sqrt{0.1525}\,\mathrm{m} \approx 0.4405\,\mathrm{m}$. The connecting rod is inclined at $\arcsin(0.0866/0.40) \approx 12.5^\circ$; $\vec{r}_{AB} = (0.3905,\ -0.0866)\,\mathrm{m}$.
2. **Instantaneous centre of the connecting rod.** $\vec{v}_A$ is perpendicular to $OA$, so the instantaneous centre lies on the line $OA$; $\vec{v}_B$ is horizontal, so the instantaneous centre lies on the vertical through $B$. On the line $OA$ we have $x = x_B$ at a distance $x_B/\cos 60^\circ \approx 0.881\,\mathrm{m}$ from $O$, so $P = (0.4405,\ 0.7630)\,\mathrm{m}$, $r_{PA} \approx 0.881 - 0.100 = 0.781\,\mathrm{m}$, $r_{PB} \approx 0.763\,\mathrm{m}$.
3. **Velocities.** $v_A = 20 \cdot 0.10\,\mathrm{m/s} = 2.0\,\mathrm{m/s}$. $\omega_2 = 2.0/0.781\,\mathrm{s^{-1}} \approx 2.56\,\mathrm{s^{-1}}$ clockwise (A lies between $O$ and $P$, $\vec{v}_A$ points up and to the left). $v_B = 2.56 \cdot 0.763\,\mathrm{m/s} \approx 1.95\,\mathrm{m/s}$, towards $O$.
4. **Check with the projections** onto $AB$ ($\vec{e}_{AB} \approx (0.976,\ -0.217)$): $\vec{v}_A = (-1.732,\ 1.0)\,\mathrm{m/s}$ gives $-1.69 - 0.22 \approx -1.91\,\mathrm{m/s}$; $\vec{v}_B = (-1.954,\ 0)$ gives $-1.954 \cdot 0.976 \approx -1.91\,\mathrm{m/s}$. ✓
5. **Acceleration of $A$.** The crank rotates uniformly, so $A$ has only a centripetal acceleration towards $O$: $\omega_1^2 r = 400 \cdot 0.10\,\mathrm{m/s^2} = 40\,\mathrm{m/s^2}$, $\vec{a}_A = (-20,\ -34.64)\,\mathrm{m/s^2}$.
6. **Acceleration equation.** With $\vec{\alpha}_2 = \alpha_2\vec{k}$ we get $\vec{\alpha}_2 \times \vec{r}_{AB} = (0.0866\,\alpha_2,\ 0.3905\,\alpha_2)$, $\omega_2^2 \approx 6.557\,\mathrm{s^{-2}}$ and $\omega_2^2\vec{r}_{AB} \approx (2.561,\ -0.568)\,\mathrm{m/s^2}$. The acceleration of the piston is horizontal, $\vec{a}_B = (a_B,\ 0)$.
7. The $y$ component: $0 = -34.64 + 0.3905\,\alpha_2 + 0.568$, so $\alpha_2 = 34.073/0.39051\,\mathrm{s^{-2}} \approx 87.3\,\mathrm{s^{-2}}$ (positive sense).
8. The $x$ component: $a_B = -20 + 0.0866 \cdot 87.25 - 2.561\,\mathrm{m/s^2} \approx -20 + 7.56 - 2.56 = -15.0\,\mathrm{m/s^2}$.
9. Answer: the connecting rod rotates at $2.56\,\mathrm{s^{-1}}$ clockwise and the piston moves at $1.95\,\mathrm{m/s}$ towards $O$; the angular acceleration of the connecting rod is $87.3\,\mathrm{s^{-2}}$ in the positive sense (anticlockwise, so the connecting rod is rotating more and more slowly), and the acceleration of the piston is $15.0\,\mathrm{m/s^2}$ towards $O$. Although the crank rotates uniformly, the piston does not move uniformly.

### Example 4: your turn

A cylinder of radius $0.20\,\mathrm{m}$ lies between two horizontal boards and does not slip on either of them. The lower board moves to the right at $3.0\,\mathrm{m/s}$, the upper one to the left at $1.0\,\mathrm{m/s}$. Where is the instantaneous centre of the cylinder, what is its angular velocity and what is the velocity of its axis?

**Podatki:** $R = 0.20\,\mathrm{m}$, $v_{low} = 3.0\,\mathrm{m/s}$ (to the right), $v_{up} = 1.0\,\mathrm{m/s}$ (to the left), no slipping
**Iščemo:** the position of the instantaneous centre, $\omega$, $v_S$

:::formula
The velocities of the contact points are parallel and perpendicular to the diameter: $\omega = \dfrac{v_{low} + v_{up}}{2R}$; the instantaneous centre is where the velocity is zero.
:::

**Rešitev:**

1. The contact points have the velocities of the boards: the lower one $3.0\,\mathrm{m/s}$ to the right, the upper one $1.0\,\mathrm{m/s}$ to the left. Both are perpendicular to the vertical diameter, so the instantaneous centre lies on it.
2. Along the diameter the velocity changes linearly, from $+3.0$ to $-1.0\,\mathrm{m/s}$ over the distance $2R = 0.40\,\mathrm{m}$: $\omega = 4.0/0.40\,\mathrm{s^{-1}} = 10\,\mathrm{s^{-1}}$.
3. Your turn: find how high above the lower board the instantaneous centre is, and the velocity of the axis of the cylinder.

:::premisli
Where is the instantaneous centre and how fast does the axis move?
---
The instantaneous centre is at a distance $v_{low}/\omega = 3.0/10\,\mathrm{m} = 0.30\,\mathrm{m}$ above the lower board, so $0.10\,\mathrm{m}$ above the axis and $0.10\,\mathrm{m}$ below the upper board. The axis is $0.10\,\mathrm{m}$ from the instantaneous centre and lies below it, so it moves to the right at $v_S = 10 \cdot 0.10\,\mathrm{m/s} = 1.0\,\mathrm{m/s}$. Check: the mean of the velocities of the boards is $(3.0 - 1.0)/2 = 1.0\,\mathrm{m/s}$. ✓
:::

## Pogoste napake

- **All points of the wheel have the velocity of the axle.** That would hold only for translation. In rolling, the point at the ground is at rest and the top has $2v_S$; the speed of a point is always $\omega\,r_P$ with respect to the instantaneous centre.
- **The instantaneous centre also has zero acceleration.** The instantaneous centre is a point with zero velocity only at this instant. The contact point of a wheel has an acceleration $\omega^2R$ upwards. Do not calculate accelerations from “rotation about the instantaneous centre”; use the acceleration equation.
- **Each link has a different angular velocity for each point.** The angular velocity is one and the same for the whole link. The connecting rod has a single $\omega_2$, whether you look at $A$, $B$ or the midpoint.
- **The instantaneous centre from the directions, not from the perpendiculars.** The instantaneous centre lies on the perpendicular to the velocity, not on the line of action of the velocity. For the ladder the instantaneous centre is not in the corner at the wall but at the opposite vertex of the rectangle.
- **Forgotten centripetal term.** In $\vec{a}_B = \vec{a}_A + \vec{\alpha} \times \vec{r}_{AB} - \omega^2\vec{r}_{AB}$ the last term is not zero when $\alpha = 0$. In the slider-crank mechanism you get the wrong acceleration of the piston without it.

## Povzetek

- Plane motion of a rigid body = translation + rotation; $\omega$ and $\alpha$ are common to the whole body.
- Velocities: $\vec{v}_B = \vec{v}_A + \vec{\omega} \times \vec{r}_{AB}$; the projections of the velocities onto $AB$ are equal.
- Instantaneous centre $P$: $\vec{v}_P = 0$, $r_{AP} = v_A/\omega$; it lies at the intersection of the perpendiculars to the velocities; $v_B = \omega\,r_{PB}$, perpendicular to $PB$.
- Parallel velocities that are not perpendicular to $AB$: instantaneous translation, $\omega = 0$. Rolling: instantaneous centre at the contact point, $v_S = \omega R$.
- Accelerations: $\vec{a}_B = \vec{a}_A + \vec{\alpha} \times \vec{r}_{AB} - \omega^2\vec{r}_{AB}$; in general the instantaneous centre has a non-zero acceleration.
- Mechanism: position → angular velocities (instantaneous centre) → acceleration equations by components → check.

## Za izpit

You must be able to state:

- the definitions of a rigid body and of plane motion, and the three types of plane motion;
- the theorem $\vec{v}_B = \vec{v}_A + \vec{\omega} \times \vec{r}_{AB}$ with its proof from rigidity, and the theorem on the projections of velocities;
- the definition of the instantaneous centre, the proof of its existence and uniqueness for $\omega \ne 0$, and its construction from two velocity directions (with the special cases);
- the acceleration equation with its derivation, and why the instantaneous centre is in general not a point with zero acceleration.

### Task 1

A four-bar linkage: the fixed pivot $O_1$ is at the origin and the fixed pivot $O_2$ at the point $(0.80,\ 0.20)\,\mathrm{m}$. The crank $O_1A$ ($0.20\,\mathrm{m}$) rotates with a constant angular velocity of $10\,\mathrm{s^{-1}}$ in the positive sense; in the position considered it is vertical, $A = (0,\ 0.20)\,\mathrm{m}$. The coupler $AB$ has length $0.50\,\mathrm{m}$, the rocker $O_2B$ also $0.50\,\mathrm{m}$, and $B = (0.40,\ 0.50)\,\mathrm{m}$. Find the angular velocities of the coupler and the rocker, the velocities of point $B$ and of the midpoint $M$ of the coupler, and the angular accelerations of the coupler and the rocker.

**Rešitev:**

1. Check of the position: $|AB| = \sqrt{0.40^2 + 0.30^2} = 0.50\,\mathrm{m}$, $|O_2B| = \sqrt{0.40^2 + 0.30^2} = 0.50\,\mathrm{m}$. ✓ $\vec{r}_{AB} = (0.40,\ 0.30)$, $\vec{r}_{O_2B} = (-0.40,\ 0.30)$.
2. $v_A = 10 \cdot 0.20\,\mathrm{m/s} = 2.0\,\mathrm{m/s}$, horizontally to the left. The instantaneous centre of the coupler is the intersection of the lines $O_1A$ (the $y$ axis) and $O_2B$: $O_2 + t(-0.40,\ 0.30)$ has $x = 0$ at $t = 2$, so $P = (0,\ 0.80)\,\mathrm{m}$.
3. $r_{PA} = 0.60\,\mathrm{m}$, so $\omega_2 = 2.0/0.60\,\mathrm{s^{-1}} \approx 3.33\,\mathrm{s^{-1}}$; $A$ is below the instantaneous centre and moves to the left, so the coupler rotates clockwise.
4. $r_{PB} = \sqrt{0.40^2 + 0.30^2} = 0.50\,\mathrm{m}$, $v_B = 3.33 \cdot 0.50\,\mathrm{m/s} \approx 1.67\,\mathrm{m/s}$; the rocker: $\omega_3 = v_B/|O_2B| \approx 3.33\,\mathrm{s^{-1}}$ in the positive sense. As a vector, $\vec{v}_B = (-1.0,\ -1.33)\,\mathrm{m/s}$.
5. The midpoint $M = (0.20,\ 0.35)\,\mathrm{m}$: $r_{PM} = \sqrt{0.20^2 + 0.45^2} \approx 0.492\,\mathrm{m}$, $v_M \approx 3.33 \cdot 0.492\,\mathrm{m/s} \approx 1.64\,\mathrm{m/s}$.
6. Accelerations: $\vec{a}_A = (0,\ -20)\,\mathrm{m/s^2}$ (uniform crank); $\omega_2^2 = \omega_3^2 \approx 11.11\,\mathrm{s^{-2}}$, so $\omega_2^2\vec{r}_{AB} = (4.44,\ 3.33)$ and $\omega_3^2\vec{r}_{O_2B} = (-4.44,\ 3.33)\,\mathrm{m/s^2}$.
7. We express the acceleration of $B$ in two ways: $\vec{a}_A + \alpha_2\vec{k} \times \vec{r}_{AB} - \omega_2^2\vec{r}_{AB} = \alpha_3\vec{k} \times \vec{r}_{O_2B} - \omega_3^2\vec{r}_{O_2B}$, with $\vec{k} \times \vec{r}_{AB} = (-0.30,\ 0.40)$ and $\vec{k} \times \vec{r}_{O_2B} = (-0.30,\ -0.40)$.
8. The $x$ component: $-0.30\,\alpha_2 - 4.44 = -0.30\,\alpha_3 + 4.44$, so $\alpha_3 - \alpha_2 \approx 29.6\,\mathrm{s^{-2}}$. The $y$ component: $-20 + 0.40\,\alpha_2 - 3.33 = -0.40\,\alpha_3 - 3.33$, so $\alpha_2 + \alpha_3 = 50\,\mathrm{s^{-2}}$.
9. $\alpha_3 \approx 39.8\,\mathrm{s^{-2}}$, $\alpha_2 \approx 10.2\,\mathrm{s^{-2}}$, both in the positive sense. As a check, $\vec{a}_B = (-0.30 \cdot 39.8 + 4.44,\ -0.40 \cdot 39.8 - 3.33) \approx (-7.50,\ -19.3)\,\mathrm{m/s^2}$ from both sides.
10. Answer: $\omega_2 \approx 3.33\,\mathrm{s^{-1}}$ (clockwise), $\omega_3 \approx 3.33\,\mathrm{s^{-1}}$ (the opposite sense), $v_B \approx 1.67\,\mathrm{m/s}$, $v_M \approx 1.64\,\mathrm{m/s}$, $\alpha_2 \approx 10.2\,\mathrm{s^{-2}}$, $\alpha_3 \approx 39.8\,\mathrm{s^{-2}}$.

### Task 2

State precisely and prove the theorem on the velocities of two points of a rigid body in plane motion. From it derive the theorem on the projections of velocities and the existence and uniqueness of the instantaneous centre for $\omega \ne 0$. Explain whether the velocities of two points of a rigid body can be parallel and of different magnitudes if the line joining the points is perpendicular to the velocities, and whether this is possible if it is not.

**Rešitev:**

1. Theorem and proof: from $|\vec{r}_{AB}| = \text{const.}$ it follows that $\vec{r}_{AB} \cdot (\vec{v}_B - \vec{v}_A) = 0$, so $\vec{v}_B - \vec{v}_A = \omega\vec{k} \times \vec{r}_{AB}$, with the same $\omega$ for all pairs (all line segments turn through the same angle).
2. Projections: take the dot product of the theorem with $\vec{e}_{AB}$; since $\vec{\omega} \times \vec{r}_{AB} \perp \vec{e}_{AB}$, we get $\vec{v}_B \cdot \vec{e}_{AB} = \vec{v}_A \cdot \vec{e}_{AB}$.
3. Instantaneous centre: from $\vec{v}_A + \vec{\omega} \times \vec{r}_{AP} = 0$, taking the vector product with $\vec{\omega}$, we get the only solution $\vec{r}_{AP} = \vec{\omega} \times \vec{v}_A/\omega^2$.
4. The case of a perpendicular joining line: $\vec{v}_B - \vec{v}_A = \vec{\omega} \times \vec{r}_{AB}$ is parallel to the velocities, so they can have different magnitudes; $\omega = |v_B - v_A|/|AB|$, and the instantaneous centre lies on the line $AB$ (as for the cylinder between the boards).
5. If the joining line is not perpendicular to the parallel velocities, the theorem on projections requires $v_A\cos\beta = v_B\cos\beta$ with $\cos\beta \ne 0$, so $v_A = v_B$. The velocities must be equal: this is an instantaneous translation, $\omega = 0$.
6. Answer: parallel velocities of different magnitudes are possible only if the line joining the points is perpendicular to them.

### Task 3

A wheel of radius $0.50\,\mathrm{m}$ rolls to the right without slipping; at the instant considered the axle has a velocity of $2.0\,\mathrm{m/s}$ and an acceleration of $1.0\,\mathrm{m/s^2}$ to the right. Calculate the accelerations of the contact point and of the highest point of the rim, and explain why the acceleration of the contact point is not zero although its velocity is zero.

**Rešitev:**

1. $\omega = v_S/R = 4.0\,\mathrm{s^{-1}}$ clockwise; since $v_S = \omega R$ holds at all times, $\alpha = a_S/R = 2.0\,\mathrm{s^{-2}}$, also clockwise.
2. Contact point, $\vec{r}_{SB} = (0,\ -0.50)$: the tangential term $\alpha R = 1.0\,\mathrm{m/s^2}$ points to the left and cancels $a_S$; the centripetal term $\omega^2R = 16 \cdot 0.50\,\mathrm{m/s^2} = 8.0\,\mathrm{m/s^2}$ points towards the axle, upwards. Together $\vec{a} = (0,\ 8.0)\,\mathrm{m/s^2}$.
3. Top, $\vec{r}_{SB} = (0,\ 0.50)$: the tangential term is $1.0\,\mathrm{m/s^2}$ to the right, the centripetal term $8.0\,\mathrm{m/s^2}$ downwards: $\vec{a} = (2.0,\ -8.0)\,\mathrm{m/s^2}$, magnitude $\sqrt{4 + 64} \approx 8.25\,\mathrm{m/s^2}$.
4. Explanation: the contact point is the instantaneous centre only at this instant. At every moment the instantaneous centre is a different point of the rim; the point that was at the ground is at a cusp of the cycloid and leaves it vertically upwards, so it has an upward acceleration although its velocity is zero.
5. Answer: the contact point has an acceleration of $8.0\,\mathrm{m/s^2}$ upwards, the top $(2.0,\ -8.0)\,\mathrm{m/s^2}$, that is $8.25\,\mathrm{m/s^2}$ in magnitude.

## Drugače: Na sliki

A ladder against a wall; $P$ is the instantaneous centre, where the perpendiculars to the velocities intersect:

:::risba skica
opis: A ladder AB leaning against a vertical wall. The lower end A is on the ground 3.83 m from the wall, the upper end B is on the wall 3.21 m above the ground. The velocity of A points horizontally away from the wall, the velocity of B vertically downwards. The dashed horizontal through B and the dashed vertical through A intersect at the instantaneous centre P, which is the vertex of the rectangle opposite the corner.
območje: -1,2; -0,9 .. 6; 4,4
črta: 0; 0 -> 0; 4,2 | debelo
črta: 0; 0 -> 5,8; 0 | debelo
napis: 0; 4,2 | wall | levo
napis: 5,5; 0 | ground | nad
črta: 3,83; 0 -> 0; 3,21 | modra debelo
napis: 1,915; 1,605 | ladder | levo | modra
črta: 0; 3,21 -> 3,83; 3,21 | črtkano
črta: 3,83; 0 -> 3,83; 3,21 | črtkano
puščica: 3,83; 0 -> 5,03; 0 | v_A | pod | oranžna
puščica: 0; 3,21 -> 0; 1,78 | v_B | levo | oranžna
točka: 3,83; 0 | A | pod
točka: 0; 3,21 | B | levo
točka: 3,83; 3,21 | P | desno | rdeča
:::

The velocity of $B$ is vertical, so the perpendicular to it is horizontal (the dashed line through $B$). The velocity of $A$ is horizontal, so the perpendicular is vertical (through $A$). The velocity of every point of the ladder is perpendicular to the line joining it to $P$ and proportional to its distance from $P$. The midpoint is the intersection of the diagonals of the rectangle, so it is $L/2$ away from both $P$ and the corner. Since its distance from the corner is $L/2$ at all times, the midpoint of the ladder describes a quarter of a circle around the corner; its velocity is perpendicular to the line joining it to $P$.

A wheel: the velocities of the points on the vertical diameter grow linearly upwards from the instantaneous centre:

:::risba skica
opis: A wheel of radius R on horizontal ground. Horizontal velocities are drawn on the vertical diameter: at the point of contact with the ground (the instantaneous centre) the velocity is 0, at the axle v, at the top 2v. The dashed line from the instantaneous centre through the tips of both arrows shows that the velocity grows linearly with the height above the instantaneous centre.
območje: -1,8; -0,6 .. 3,2; 2,5
črta: -1,6; 0 -> 3; 0 | debelo
krog: 0; 1 | 1
črta: 0; 0 -> 0; 2 | siva
puščica: 0; 2 -> 2; 2 | 2v | nad | oranžna
puščica: 0; 1 -> 1; 1 | v | nad | oranžna
črta: 0; 0 -> 2; 2 | črtkano
točka: 0; 2 | top | nad levo
točka: 0; 1 | axle | levo
točka: 0; 0 | centre, 0 | pod | rdeča
napis: 2,6; 0 | ground | nad
:::

## Drugače: Uporaba v stroki

**Steering a car.** When a car takes a bend slowly, its wheels must not slide sideways, so the velocity of each wheel must be perpendicular to its axle. The axes of all four wheels must intersect at the same point, the instantaneous centre of the car body. That is why the Ackermann steering mechanism turns the inner wheel more than the outer one.

**Designing mechanisms.** In four-bar linkages (windscreen wipers, door mechanisms, suspension assemblies) designers use instantaneous centres to find the ratio of the angular velocities in every position. Where the instantaneous centre moves off to infinity, the coupler is momentarily in translation. Where it falls on the joint between the coupler and the rocker, that joint has zero velocity: the rocker is in its extreme position and reverses its direction. If the mechanism were driven by the rocker, this would be a dead point, from which a force on the rocker cannot move it.

**Robotics and biomechanics.** The knee joint has no fixed axis: the femur rolls and slides on the tibia, so the instantaneous centre moves as the knee bends. Orthopaedic surgeons designing knee implants and makers of braces imitate the path of this centre; in robotics the velocities of the links of planar robot arms are calculated by the same principle.

## Drugače: Korak za korakom s številkami

The ladder from Example 2 once more, without the instantaneous centre, using only the vector equation. The origin is in the corner, $A = (3.83,\ 0)$, $B = (0,\ 3.21)$ (in metres), $\vec{v}_A = (1.2,\ 0)\,\mathrm{m/s}$, $\vec{v}_B = (0,\ v_{By})$.

1. $\vec{r}_{AB} = (-3.83,\ 3.21)\,\mathrm{m}$.
2. $\vec{\omega} \times \vec{r}_{AB} = (-3.21\,\omega,\ -3.83\,\omega)$.
3. The $x$ component of the equation $\vec{v}_B = \vec{v}_A + \vec{\omega} \times \vec{r}_{AB}$: $0 = 1.2 - 3.214\,\omega$, so $\omega \approx 0.373\,\mathrm{s^{-1}}$ (positive sense).
4. The $y$ component: $v_{By} = -3.83 \cdot 0.373\,\mathrm{m/s} \approx -1.43\,\mathrm{m/s}$, downwards.
5. The same result as with the instantaneous centre: the instantaneous centre is only a geometric shortcut to the same equation.

## Drugače: Bolj natančno

**Centrodes.** The instantaneous centre moves during the motion. Its path in the fixed plane is the **fixed centrode**, and its path in the plane that moves with the body is the **moving centrode**. Plane motion is exactly the rolling of the moving centrode on the fixed one without slipping. For a wheel these are the rim and the ground, for the ladder a circle of radius $L$ about the corner and a circle of diameter $L$ with the ladder as its diameter.

**Instantaneous centre of acceleration.** For $\omega \ne 0$ there is also a point $Q$ with zero acceleration, at a distance $a_A/\sqrt{\alpha^2 + \omega^4}$ from $A$. For the wheel in Task 3 it is $1.0/\sqrt{4 + 256}\,\mathrm{m} \approx 0.062\,\mathrm{m}$ from the axle, not at the contact point.

**Motion in space.** Chasles' theorem in space: every instantaneous displacement of a rigid body is a screw motion, a rotation about an instantaneous axis together with a displacement along it. Plane motion is the special case without a displacement along the axis.

## Preveri se

? Which case is NOT a plane motion of a rigid body?
- A connecting rod in an internal combustion engine.
~ All points of the connecting rod move in parallel planes perpendicular to the shaft: this is plane motion.
- A ladder sliding along a wall.
~ The ladder moves in a vertical plane and rotates about an axis perpendicular to it: plane motion.
+ A spinning top whose axis slowly moves around a cone (precession).
- A wheel rolling straight along a road.
~ A wheel going straight is the classic example of plane motion: translation plus rotation about an axis perpendicular to the plane of the wheel.
> In precession the axis of rotation changes its direction in space, so the motion is not plane; in the other three cases the axis of rotation is always perpendicular to the same plane.

? A wheel of radius $0.30\,\mathrm{m}$ rolls without slipping, and its axle has a speed of $6.0\,\mathrm{m/s}$. What is the speed of a point of the rim that is at axle height?
- $6.0\,\mathrm{m/s}$
~ That is the speed of the axle. A point of the rim also has the relative velocity of the rotation, perpendicular to the velocity of the axle.
- $12\,\mathrm{m/s}$
~ That is the speed of the top, which is at a distance $2R$ from the instantaneous centre. The point at axle height is at a distance $R\sqrt{2}$ from the instantaneous centre.
+ approximately $8.5\,\mathrm{m/s}$
> The instantaneous centre is at the contact point, $\omega = 20\,\mathrm{s^{-1}}$, the distance to the instantaneous centre is $0.30\sqrt{2}\,\mathrm{m}$, so $v = 6.0\sqrt{2}\,\mathrm{m/s} \approx 8.5\,\mathrm{m/s}$.

? Why is the velocity of any point $B$ of the body perpendicular to the line $PB$ joining it to the instantaneous centre?
- Because the body rotates about the instantaneous centre all the time, as about a fixed axis.
~ The instantaneous centre moves; the body rotates about it only at this instant. The perpendicularity follows from the theorem on velocities, not from a fixed axis.
+ Because $\vec{v}_P = 0$ and, by the theorem on velocities, $\vec{v}_B = \vec{\omega} \times \vec{r}_{PB}$, which is perpendicular to $\vec{r}_{PB}$.
- Because the acceleration of the instantaneous centre is zero.
~ The acceleration of the instantaneous centre is in general not zero (the contact point of a wheel), and it has no effect on the direction of the velocity either.
> The theorem on velocities for points $P$ and $B$: $\vec{v}_B = \vec{v}_P + \vec{\omega} \times \vec{r}_{PB} = \vec{\omega} \times \vec{r}_{PB}$; the vector product with $\vec{\omega} \perp$ the plane is perpendicular to $\vec{r}_{PB}$.

? A student calculates the acceleration of the contact point of a rolling wheel: “1. The contact point is the instantaneous centre. 2. At this instant the body rotates about the instantaneous centre. 3. A point on the axis of rotation has zero acceleration. 4. The acceleration of the contact point is zero.” Which step is wrong?
- Step 1.
~ In rolling without slipping the contact point has zero velocity, so it really is the instantaneous centre.
- Step 2.
~ For velocities this statement is correct: at this instant all velocities are as in a rotation about the instantaneous centre.
+ Step 3.
- Step 4.
~ Step 4 is only a consequence of the previous one; the error happens earlier.
> Step 3 holds only for a fixed axis. The instantaneous centre moves, so the acceleration equation applies to it: the contact point has an acceleration $\omega^2R$ towards the axle (upwards).

? In a photograph of a moving cyclist the spokes at the top are blurred, while those near the ground are sharp. Why?
+ Because the instantaneous centre is at the contact point: the upper part of the wheel is furthest from the instantaneous centre and moves fastest, while the lower part is almost at rest.
- Because the camera is better lit at the bottom.
~ At a fixed exposure the sharpness depends on the speed of the points; this is almost zero near the ground and greatest at the top.
- Because the upper part of the wheel rotates faster than the lower part.
~ The wheel is a rigid body with a single angular velocity; what differs is the speeds of the points about the instantaneous centre, not the angular velocities of the parts.
> The speed of a point is $\omega\,r_P$; near the ground $r_P \approx 0$, at the top $2R$. During the exposure the upper spokes move a long way, the lower ones hardly at all.

:::simboli
\vec{v}_A, \vec{v}_B | velocities of points $A$ and $B$ | | m/s
v_A, v_B | speeds of points $A$ and $B$ | | m/s
\vec{\omega} | angular velocity vector of the body | \vec{\omega} = \omega\,\vec{k} | s^{-1} | perpendicular to the plane of motion
\omega | angular velocity of the body | \omega = \dot{\varphi} | s^{-1} | the same for the whole link
\vec{k} | unit vector perpendicular to the plane of motion | | –
\vec{r}_{AB} | vector from $A$ to $B$ | \vec{r}_{AB} = \vec{r}_B - \vec{r}_A | m
\vec{r}_{AP} | vector from $A$ to the instantaneous centre | \vec{r}_{AP} = \frac{\vec{\omega} \times \vec{v}_A}{\omega^2} | m
\vec{e}_{AB} | unit vector in the direction of $AB$ | | –
r_{AP} | distance of point $A$ from the instantaneous centre | r_{AP} = \frac{v_A}{\omega} | m
r_{PA}, r_{PB} | distances of points $A$ and $B$ from the instantaneous centre | | m
r_P | distance of a point from the instantaneous centre | | m
P | instantaneous centre of rotation | | | the point with zero velocity
A, B | points of a rigid body (in a mechanism, the joint of the crank and the connecting rod, and the slider) | | |
\vec{a}_A, \vec{a}_B | accelerations of points $A$ and $B$ | | m/s^2
a_B | acceleration of the piston (slider) | | m/s^2
\vec{\alpha} | angular acceleration vector | \vec{\alpha} = \alpha\,\vec{k} | s^{-2}
\vec{\alpha}_2 | angular acceleration of the connecting rod | | s^{-2}
\alpha_2 | angular acceleration of the connecting rod | | s^{-2}
v_S | speed of the axle (centre) of the wheel | v_S = \omega R | m/s | rolling without slipping
R | radius of the wheel or cylinder | | m
v | speed of a point | v = \omega\,r_P | m/s
r | length of the crank | | m
\omega_1 | angular velocity of the crank | | s^{-1}
\omega_2 | angular velocity of the connecting rod | | s^{-1}
v_{low}, v_{up} | speeds of the lower and upper boards | | m/s
:::
