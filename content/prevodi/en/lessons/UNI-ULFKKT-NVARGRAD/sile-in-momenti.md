---
izvirnik: f9af583d47ba
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You are holding a weight with a mass of $5\,\mathrm{kg}$ in your hand, with your forearm horizontal. The weight of the object is about $49\,\mathrm{N}$. Yet biomechanical models of muscles, verified by electromyography, show that the biceps brachii muscle pulls with a force of about $400\,\mathrm{N}$, eight times the weight of the object. If you thought of force only as “a pull that must balance another pull”, you would expect about $49\,\mathrm{N}$. Measurements do not confirm this.

The explanation lies in **where** the force acts. The biceps tendon is attached to the forearm only about $4\,\mathrm{cm}$ from the elbow, whereas the weight is about $33\,\mathrm{cm}$ from the elbow. For rotation about the elbow, what counts is not the force alone, but the force multiplied by the distance from the axis: $F_b \cdot 0.04\,\mathrm{m}$ must be equal to $49\,\mathrm{N} \cdot 0.33\,\mathrm{m}$, hence $F_b \approx 404\,\mathrm{N}$. This product is the **moment of a force**. The same tool determines the force in the bolt that holds a bracket, the overloading of a crane, the forces in the supports of a beam and the force with which an orthodontic wire moves a tooth. All of statics, from the equilibrium of beams to trusses, rests on the two concepts of this lesson: force as a vector with a line of action, and moment.

## Razlaga

### The old tool: force as a vector

From secondary school you know force as a vector: it has a magnitude, a direction and a sense. In the plane we write it with two components, $\vec{F} = (F_x, F_y)$, where for an angle $\alpha$ to the $x$-axis

$$F_x = F\cos\alpha, \qquad F_y = F\sin\alpha.$$

**Definition.** Forces whose lines of action meet at the same point are **concurrent**. Their **resultant** is the vector sum

$$\vec{F}_R = \sum_i \vec{F}_i, \qquad F_{Rx} = \sum_i F_{ix}, \quad F_{Ry} = \sum_i F_{iy}.$$

Its magnitude is $F_R = \sqrt{F_{Rx}^2 + F_{Ry}^2}$, and its direction is given by $\tan\alpha_R = F_{Ry}/F_{Rx}$ (we choose the quadrant from the signs of the components). For a particle, where all the forces are concurrent, this is all we need: a particle at rest remains at rest if and only if $\vec{F}_R = 0$.

### What is different for a rigid body

For a rigid body (a body in which the distances between points do not change) the old tool is not enough. Compare:

| | particle | rigid body |
|---|---|---|
| point of application | common | each force has its own |
| effect of a force | translation | translation and rotation |
| equal forces | same vector | same vector, same line of action |
| rest | $\sum\vec{F} = 0$ | also $\sum\vec{M} = 0$ |

The **line of action** of a force is the line through the point of application in the direction of the force. On a rigid body we can move a force along its line of action without changing its effect (the **principle of transmissibility**): whether a rope pulls a cart from the front or a rod pushes it from behind with the same force makes no difference to the rigid body. A force on a rigid body is therefore a **sliding vector**. But if we move it parallel to itself onto another line of action, its turning effect changes. This effect is measured by the moment.

### Moment of a force about a point

**Definition.** The moment of a force $\vec{F}$ acting at the point $A$, about the point $O$, is

$$\vec{M}_O = \vec{r} \times \vec{F},$$

where $\vec{r} = \overrightarrow{OA}$. Its magnitude is

$$M_O = rF\sin\varphi = F\,d,$$

$\varphi$ is the angle between $\vec{r}$ and $\vec{F}$, and $d = r\sin\varphi$ is the **lever arm**: the perpendicular distance from $O$ to the line of action of the force. The unit is $\mathrm{N\,m}$ (in civil engineering often $\mathrm{kN\,m}$). The vector $\vec{M}_O$ is perpendicular to the plane determined by $\vec{r}$ and $\vec{F}$; its direction is given by the right-hand rule.

Three properties that we constantly use in calculations follow from the definition:

1. The moment depends on the choice of the point $O$. The same force has different moments about different points.
2. A force whose line of action passes through $O$ has zero moment about $O$ ($d = 0$).
3. The moment does not change if we move the force along its line of action: the lever arm stays the same. This is the algebraic form of the principle of transmissibility.

**In the plane** all moments are perpendicular to the plane, so we treat them as signed numbers. The convention in this lesson: a moment is **positive when the force turns anticlockwise**. From the cross product with $\vec{r} = (x, y)$ and $\vec{F} = (F_x, F_y)$ we obtain

$$M_O = xF_y - yF_x.$$

**Varignon's theorem.** The moment of the resultant of concurrent forces about any point is equal to the sum of the moments of the individual forces about the same point.

**Proof.** Let the forces $\vec{F}_1, \dots, \vec{F}_n$ act at the same point with position vector $\vec{r}$. The cross product is distributive, so $\vec{r}\times\vec{F}_1 + \dots + \vec{r}\times\vec{F}_n = \vec{r}\times(\vec{F}_1 + \dots + \vec{F}_n) = \vec{r}\times\vec{F}_R$. $\square$

The most common use: we resolve a force into the components $F_x$ and $F_y$ and add their moments. This is exactly the formula $M_O = xF_y - yF_x$: the component $F_y$ has the lever arm $x$, and the component $F_x$ has the lever arm $y$ and turns the other way. So there is no need to draw the lever arm of an oblique force.

**Moment about an axis.** For problems in space we also need the moment about an axis through $O$ with the unit direction vector $\vec{e}$:

$$M_e = \vec{e}\cdot\left(\vec{r}\times\vec{F}\right).$$

This is the component of $\vec{M}_O$ in the direction of the axis. A force parallel to the axis, or one whose line of action intersects the axis, has zero moment about the axis.

:::premisli
You turn a spanner once with a force perpendicular to the handle, and a second time with an equally large force at an angle of $30^\circ$ to the handle, both times at the end of the handle. By how much does the moment differ, and why does a force along the handle not turn the nut at all?
---
At an angle of $30^\circ$ the lever arm is $r\sin 30^\circ = r/2$, so the moment is half as large. A force along the handle has its line of action through the axis of the bolt ($\varphi = 0$, $d = 0$), so its moment is zero: it only pushes the nut sideways.
:::

### Couple of forces

But what happens if two forces are equal and opposite, yet not on the same line of action? The vector sum is zero, so the body does not move away. And yet it rotates: this is how we turn a steering wheel with both hands, or a cross-shaped wheel brace.

**Definition.** A **couple** consists of two parallel, equal and opposite forces $\vec{F}$ and $-\vec{F}$ with different lines of action. The distance $d$ between the lines of action is the arm of the couple.

**Theorem.** The resultant of a couple is zero, and its moment is the same about every point:

$$\vec{M} = \vec{r}_{BA}\times\vec{F}, \qquad M = F\,d,$$

where the force $\vec{F}$ acts at $A$, the force $-\vec{F}$ at $B$, and $\vec{r}_{BA} = \overrightarrow{BA}$.

**Proof.** For an arbitrary point $O$ the sum of the moments is $\vec{r}_A\times\vec{F} + \vec{r}_B\times(-\vec{F}) = (\vec{r}_A - \vec{r}_B)\times\vec{F} = \overrightarrow{BA}\times\vec{F}$. The result does not contain $O$, so the moment is independent of the choice of point. $\square$

Consequences: a couple is described by its moment alone (magnitude, plane, sense of rotation), so it is a **free vector**: we can move it anywhere in the plane. Two couples with the same moment are equivalent, even if they have different forces and arms: a couple of $10\,\mathrm{N}$ on an arm of $0.2\,\mathrm{m}$ acts like $4\,\mathrm{N}$ on an arm of $0.5\,\mathrm{m}$. A couple cannot be balanced by a single force, only by another couple.

In diagrams we draw a couple as a curved arrow labelled $M$; in the plane we add couples as signed numbers.

### Moving a force and reducing a system of forces

Now we can connect a force and a couple.

**Theorem on the parallel displacement of a force.** A force $\vec{F}$ acting at the point $A$ is equivalent to an equal force $\vec{F}$ at the point $O$ together with a couple with moment $\vec{M} = \overrightarrow{OA}\times\vec{F}$.

**Proof.** At the point $O$ we add the forces $\vec{F}$ and $-\vec{F}$; together they are zero, so the effect does not change. The original force at $A$ and $-\vec{F}$ at $O$ form a couple with moment $\overrightarrow{OA}\times\vec{F}$. What remains is $\vec{F}$ at $O$ and this couple. $\square$

If we do this with every force of the system, we obtain the **reduction of the system of forces to the point $O$**: any system of forces and couples is equivalent to one force and one couple at $O$,

$$\vec{F}_R = \sum_i\vec{F}_i, \qquad \vec{M}_{RO} = \sum_i\vec{r}_i\times\vec{F}_i + \sum_j\vec{M}_j.$$

$\vec{F}_R$ does not depend on the choice of $O$, but $\vec{M}_{RO}$ does: when passing to a point $P$ we have $\vec{M}_{RP} = \vec{M}_{RO} + \overrightarrow{PO}\times\vec{F}_R$.

**Plane system.** For forces in the $xy$ plane, $M_{RO} = \sum(x_iF_{iy} - y_iF_{ix}) + \sum M_j$. There are three possible outcomes:

| $F_R$ | $M_{RO}$ | the system is equivalent to |
|---|---|---|
| $0$ | $0$ | a zero system (equilibrium) |
| $0$ | $\neq 0$ | a single couple |
| $\neq 0$ | arbitrary | a single force (the resultant) on the line of action $xF_{Ry} - yF_{Rx} = M_{RO}$ |

In the third case we move the resultant so that its moment about $O$ replaces the couple: the points $(x, y)$ on the line of action satisfy the equation in the table. The lever arm of the resultant about $O$ is $d_R = |M_{RO}|/F_R$.

**Distributed load.** The self-weight of a slab, snow or earth pressure are not point forces, but a load $q(x)$ in $\mathrm{kN/m}$ along the beam. Its resultant is the area under the diagram, and it acts at the centroid of this area:

$$F_q = \int_a^b q(x)\,\mathrm{d}x, \qquad x_q = \frac{1}{F_q}\int_a^b x\,q(x)\,\mathrm{d}x.$$

For a uniform load $q$ over a length $l$ we have $F_q = ql$ at the middle of the section; for a triangular load (from $0$ to $q_0$) we have $F_q = \tfrac12 q_0l$ at a third of the length from the larger ordinate.

:::premisli
A force $8\,\mathrm{kN}$ and a couple $-12\,\mathrm{kN\,m}$ act on a rigid slab. Is there a single force that loads the slab in the same way? And what if there were no force at all, only the couple?
---
First case: yes. The same force $8\,\mathrm{kN}$, moved parallel to itself by $d = 12/8 = 1.5\,\mathrm{m}$ to the side on which its moment about the original point of application is $-12\,\mathrm{kN\,m}$ (it turns clockwise). Second case: no. A couple has zero resultant, whereas a single force has a non-zero resultant; a couple can be replaced only by another couple.
:::

## Rešeni primeri

### Example 1 (easier)

During an exercise for the knee extensors a patient has a weight of $30\,\mathrm{N}$ on the ankle, at a distance of $0.40\,\mathrm{m}$ from the knee joint. What is the moment of this weight about the knee when the lower leg is horizontal, when it is $30^\circ$ below the horizontal, and when it hangs vertically?

**Podatki:** $F = 30\,\mathrm{N}$ (vertically downwards), $r = 0.40\,\mathrm{m}$, angle of the lower leg to the horizontal $\beta = 0^\circ$, $30^\circ$, $90^\circ$
**Iščemo:** the moment $M$ about the knee in all three positions

:::formula
$M = F\,d$, lever arm $d = r\cos\beta$ (the horizontal distance from the knee to the vertical line of action of the weight)
:::

**Rešitev:**

1. The force is vertical, so the lever arm is the horizontal distance from the knee to the weight, not the distance along the lower leg.
2. Horizontal lower leg: $d = 0.40\,\mathrm{m}$, $M = 30 \cdot 0.40\,\mathrm{N\,m} = 12\,\mathrm{N\,m}$.
3. At $30^\circ$: $d = 0.40\,\mathrm{m}\cdot\cos 30^\circ \approx 0.346\,\mathrm{m}$, $M \approx 30\,\mathrm{N}\cdot 0.346\,\mathrm{m} \approx 10.4\,\mathrm{N\,m}$.
4. Vertical lower leg: the line of action of the weight passes through the knee, $d = 0$, so $M = 0$.
5. Direction: the weight pulls the lower leg downwards, that is, in the direction of knee flexion; the knee extensors must provide an equal and opposite moment.
6. Answer: the moment is $12\,\mathrm{N\,m}$ with the lower leg horizontal, approximately $10.4\,\mathrm{N\,m}$ at $30^\circ$, and zero with it vertical. The force is the same all the time, but the moment changes with the lever arm, which is why the exercise is hardest with the leg straight.

### Example 2

Three forces with a common point of application act on a sheet-metal gusset plate: $F_1 = 400\,\mathrm{N}$ in the direction of the $x$-axis, $F_2 = 300\,\mathrm{N}$ at an angle of $60^\circ$ and $F_3 = 250\,\mathrm{N}$ at an angle of $210^\circ$ (the angles are measured anticlockwise from the positive $x$-axis). Determine the magnitude and direction of the resultant.

**Podatki:** $F_1 = 400\,\mathrm{N}$, $\alpha_1 = 0^\circ$; $F_2 = 300\,\mathrm{N}$, $\alpha_2 = 60^\circ$; $F_3 = 250\,\mathrm{N}$, $\alpha_3 = 210^\circ$; the forces are concurrent
**Iščemo:** $F_R$ and the angle $\alpha_R$

:::formula
$F_{Rx} = \sum F_i\cos\alpha_i$, $F_{Ry} = \sum F_i\sin\alpha_i$, $F_R = \sqrt{F_{Rx}^2 + F_{Ry}^2}$, $\tan\alpha_R = F_{Ry}/F_{Rx}$
:::

**Rešitev:**

1. We put the components in a table, because this is the easiest way to avoid a sign error:

| force | $F_x$ / N | $F_y$ / N |
|---|---|---|
| $F_1$ | $400.0$ | $0$ |
| $F_2$ | $150.0$ | $259.8$ |
| $F_3$ | $-216.5$ | $-125.0$ |
| sum | $333.5$ | $134.8$ |

2. For $F_3$ both components are negative, because $210^\circ$ is in the third quadrant: $\cos 210^\circ \approx -0.866$, $\sin 210^\circ = -0.5$.
3. Magnitude: $F_R = \sqrt{333.5^2 + 134.8^2}\,\mathrm{N} \approx 359.7\,\mathrm{N}$.
4. Direction: both components are positive, so the resultant is in the first quadrant; $\alpha_R = \arctan(134.8/333.5) \approx 22.0^\circ$.
5. Answer: the resultant has a magnitude of approximately $360\,\mathrm{N}$ and makes an angle of approximately $22^\circ$ with the $x$-axis. Since the forces are concurrent, it acts at the same point and there is no couple.

### Example 3 (harder)

The horizontal beam $AB$ of length $6.0\,\mathrm{m}$ lies on the $x$-axis, with the point $A$ at the origin. It is loaded by a point force $10\,\mathrm{kN}$ vertically downwards at $x = 2.0\,\mathrm{m}$, a uniform load $q = 4.0\,\mathrm{kN/m}$ downwards on the section from $x = 3.0\,\mathrm{m}$ to $x = 6.0\,\mathrm{m}$, a force $5.0\,\mathrm{kN}$ at the point $B$ pointing downwards and to the left at an angle of $30^\circ$ below the horizontal, and an anticlockwise couple $6.0\,\mathrm{kN\,m}$. Reduce the system to the point $A$, then replace it with a single force and determine where its line of action intersects the axis of the beam.

**Podatki:** $l = 6.0\,\mathrm{m}$; $F_1 = 10\,\mathrm{kN}$ at $x_1 = 2.0\,\mathrm{m}$ (downwards); $q = 4.0\,\mathrm{kN/m}$ on $[3.0, 6.0]\,\mathrm{m}$; $F_3 = 5.0\,\mathrm{kN}$ at $B$ ($x = 6.0\,\mathrm{m}$), $30^\circ$ below the horizontal, to the left; $M = +6.0\,\mathrm{kN\,m}$
**Iščemo:** $F_{Rx}$, $F_{Ry}$, $M_{RA}$, the magnitude and direction of the resultant, the intersection $x_R$ of the line of action with the axis of the beam

:::formula
$F_q = q\,l_q$ at the middle of the section; $F_{Rx} = \sum F_{ix}$, $F_{Ry} = \sum F_{iy}$; $M_{RA} = \sum(x_iF_{iy} - y_iF_{ix}) + \sum M_j$; line of action: $x_R F_{Ry} = M_{RA}$ at $y = 0$
:::

**Rešitev:**

1. We replace the distributed load with its resultant: $F_q = 4.0 \cdot 3.0\,\mathrm{kN} = 12\,\mathrm{kN}$ downwards at $x_q = 4.5\,\mathrm{m}$ (the middle of the section).
2. The force at $B$ in components: $F_{3x} = -5.0\cos 30^\circ\,\mathrm{kN} \approx -4.33\,\mathrm{kN}$, $F_{3y} = -5.0\sin 30^\circ\,\mathrm{kN} = -2.5\,\mathrm{kN}$.
3. Resultant: $F_{Rx} \approx -4.33\,\mathrm{kN}$, $F_{Ry} = -10 - 12 - 2.5 = -24.5\,\mathrm{kN}$.
4. Moments about $A$ (all the points of application have $y = 0$, so the horizontal components have no moment, by Varignon's theorem): $M_{RA} = 2.0 \cdot (-10) + 4.5 \cdot (-12) + 6.0 \cdot (-2.5) + 6.0 = -83\,\mathrm{kN\,m}$.
5. Reduction to $A$: a force $(-4.33, -24.5)\,\mathrm{kN}$ and a couple $-83\,\mathrm{kN\,m}$ (clockwise).
6. Magnitude of the resultant: $F_R = \sqrt{4.33^2 + 24.5^2}\,\mathrm{kN} \approx 24.9\,\mathrm{kN}$; it makes an angle $\arctan(24.5/4.33) \approx 80.0^\circ$ with the horizontal and points downwards and to the left.
7. Since $F_R \neq 0$, the system can be replaced by a single force. Its line of action intersects the axis of the beam at the point $(x_R, 0)$, for which the moment of the resultant about $A$ must be equal to $M_{RA}$: $x_R F_{Ry} = M_{RA}$, so $x_R = -83/(-24.5)\,\mathrm{m} \approx 3.39\,\mathrm{m}$.
8. Sanity check: most of the load is to the right of the middle of the beam ($12\,\mathrm{kN}$ at $4.5\,\mathrm{m}$), while the anticlockwise couple shifts the resultant slightly towards $A$. A value between $2$ and $4.5\,\mathrm{m}$ makes sense.
9. Answer: the system is equivalent to a force of approximately $24.9\,\mathrm{kN}$ pointing downwards and to the left at an angle of $80^\circ$ to the horizontal; its line of action intersects the axis of the beam $3.39\,\mathrm{m}$ from $A$. Reduction to $A$ gives the same force and a couple $-83\,\mathrm{kN\,m}$.

### Example 4: your turn

An orthodontist attaches a bracket to a tooth and acts on it with a horizontal force $1.2\,\mathrm{N}$. The tooth rotates about a point called the centre of resistance, because the bracket is $9.0\,\mathrm{mm}$ above this point. For the tooth to move parallel to itself (without tipping), the wire must add a couple at the bracket that exactly cancels the moment of the force. The couple is provided by two opposite forces a distance $4.0\,\mathrm{mm}$ apart. How large must each of them be?

**Podatki:** $F = 1.2\,\mathrm{N}$, lever arm of the force about the centre of resistance $d = 9.0\,\mathrm{mm}$, arm of the couple $d_D = 4.0\,\mathrm{mm}$
**Iščemo:** the forces of the couple $F_D$

:::formula
$M_F = F\,d$; couple: $M_D = F_D\,d_D$; without tipping: $M_D = -M_F$
:::

**Rešitev:**

1. Moment of the force about the centre of resistance: $M_F = 1.2 \cdot 9.0\,\mathrm{N\,mm} = 10.8\,\mathrm{N\,mm}$. This moment tips the tooth.
2. The moment of the couple is independent of the point, so we can compare it directly with $M_F$: we need a couple with $|M_D| = 10.8\,\mathrm{N\,mm}$ in the opposite direction.
3. Your turn: calculate $F_D$ and consider whether the couple changes the force that moves the tooth sideways.

:::premisli
What is $F_D$ and what remains of the load on the tooth?
---
$F_D = M_D/d_D = 10.8\,\mathrm{N\,mm}/4.0\,\mathrm{mm} = 2.7\,\mathrm{N}$. The couple has zero resultant, so only the force $1.2\,\mathrm{N}$ remains, now with no moment about the centre of resistance: the tooth moves parallel to itself. Orthodontists describe this with the moment-to-force ratio $10.8/1.2 = 9.0\,\mathrm{mm}$.
:::

## Pogoste napake

- **Distance to the point of application instead of the lever arm.** For an oblique force $r$ is the distance to the point of application, whereas the lever arm is $d = r\sin\varphi$. Correction: draw the line of action and the perpendicular to it, or use $M = xF_y - yF_x$, where you do not draw the lever arm at all.
- **“The resultant is zero, so the body is at rest.”** For a couple $\vec{F}_R = 0$, and yet the body rotates. For a rigid body the moments must be checked as well.
- **The moment of a couple about the “right” point.** A student wonders about which point to calculate the moment of a couple. The moment of a couple is equal to $F\,d$ about all points; the moment of a single force is not.
- **Wrong sign for the component $F_x$.** In $M_O = xF_y - yF_x$ the term $yF_x$ has a minus sign: a horizontal force in the $+x$ direction above the point $O$ turns clockwise. Correction: for each term check the sense of rotation in the diagram.
- **A distributed load in the wrong place.** The resultant of a triangular load is not in the middle, but at the centroid of the triangle, a third of the way from the larger ordinate. Before calculating the moment you must multiply a uniform load $q$ by the length of the section.

## Povzetek

- A force on a rigid body is a sliding vector: moving it along its line of action does not change the effect, but a parallel displacement does.
- Resultant: $\vec{F}_R = \sum\vec{F}_i$, in components $F_{Rx} = \sum F_{ix}$, $F_{Ry} = \sum F_{iy}$.
- Moment about a point: $\vec{M}_O = \vec{r}\times\vec{F}$, $M_O = F\,d$; in the plane $M_O = xF_y - yF_x$, positive anticlockwise.
- Varignon's theorem: the moment of the resultant is the sum of the moments of the components.
- Couple: zero resultant, moment $F\,d$ the same about every point (a free vector).
- A parallel displacement of a force gives a force and a couple $\overrightarrow{OA}\times\vec{F}$; every system reduces to $\vec{F}_R$ and $\vec{M}_{RO}$.
- Distributed load: the resultant is the area of the diagram, at the centroid of that area.

## Za izpit

You must be able to state:

- the definition of the moment of a force about a point and about an axis, and the meaning of the lever arm and the line of action;
- Varignon's theorem with its proof;
- the definition of a couple and the proof that its moment is independent of the choice of point;
- the theorem on the parallel displacement of a force with its proof, and the procedure for reducing a system of forces to a point;
- when a plane system is equivalent to a zero system, a couple or a single force, and how you determine the line of action of the resultant;
- the resultant and point of application of a distributed load (uniform and triangular).

### Task 1

A vertical mast is fixed at the point $O$ at the origin of the coordinate system, with the $z$-axis pointing upwards. A steel cable is stretched from the top of the mast $A(0, 0, 7)\,\mathrm{m}$ to the anchor $B(4, -4, 0)\,\mathrm{m}$, and the force in the cable is $18\,\mathrm{kN}$. Determine the vector of the cable force on the mast, the moment of this force about $O$, the perpendicular distance from $O$ to the line of action of the cable, and the moment about the axis through $O$ in the direction of the point $C(3, 4, 0)\,\mathrm{m}$.

**Rešitev:**

1. Direction of the cable from $A$ towards $B$: $\overrightarrow{AB} = (4, -4, -7)\,\mathrm{m}$, length $\sqrt{16 + 16 + 49}\,\mathrm{m} = 9\,\mathrm{m}$.
2. The cable force on the mast points from $A$ towards the anchor: $\vec{F} = 18\,\mathrm{kN}\cdot\tfrac{1}{9}(4, -4, -7) = (8, -8, -14)\,\mathrm{kN}$.
3. Moment about $O$ with $\vec{r} = \overrightarrow{OA} = (0, 0, 7)\,\mathrm{m}$: $\vec{M}_O = \vec{r}\times\vec{F} = (0\cdot(-14) - 7\cdot(-8),\ 7\cdot 8 - 0\cdot(-14),\ 0\cdot(-8) - 0\cdot 8)\,\mathrm{kN\,m} = (56, 56, 0)\,\mathrm{kN\,m}$.
4. Magnitude: $M_O = \sqrt{56^2 + 56^2}\,\mathrm{kN\,m} \approx 79.2\,\mathrm{kN\,m}$. The $z$-component is zero, because the line of action intersects the axis of the mast (at $A$).
5. Distance to the line of action: $d = M_O/F \approx 79.2/18\,\mathrm{m} \approx 4.40\,\mathrm{m}$.
6. The $OC$ axis: unit vector $\vec{e} = (3, 4, 0)/5 = (0.6, 0.8, 0)$; $M_e = \vec{e}\cdot\vec{M}_O = 0.6 \cdot 56 + 0.8 \cdot 56 = 78.4\,\mathrm{kN\,m}$.
7. Answer: $\vec{F} = (8, -8, -14)\,\mathrm{kN}$, $\vec{M}_O = (56, 56, 0)\,\mathrm{kN\,m}$ with magnitude $79.2\,\mathrm{kN\,m}$, the line of action is $4.40\,\mathrm{m}$ from $O$, and the moment about the $OC$ axis is $78.4\,\mathrm{kN\,m}$.

### Task 2

Define a couple precisely and prove that its moment is independent of the choice of point. Then prove the theorem on the parallel displacement of a force and justify whether the system “a force $\vec{F} \neq 0$ and a couple $M$” in the plane can always be replaced by a single force. Where does its line of action lie?

**Rešitev:**

1. Definition: a couple consists of the forces $\vec{F}$ at $A$ and $-\vec{F}$ at $B$ with parallel, different lines of action; the resultant is $\vec{F} + (-\vec{F}) = 0$.
2. For an arbitrary point $O$: $\vec{r}_A\times\vec{F} - \vec{r}_B\times\vec{F} = (\vec{r}_A - \vec{r}_B)\times\vec{F} = \overrightarrow{BA}\times\vec{F}$; the expression does not contain $O$, and the magnitude is $F\,d$.
3. Parallel displacement: at $O$ we add $\vec{F}$ and $-\vec{F}$ (sum zero). The force at $A$ and $-\vec{F}$ at $O$ are a couple with moment $\overrightarrow{OA}\times\vec{F}$, and the force $\vec{F}$ at $O$ remains.
4. Conversely: a force $\vec{F}$ at $O$ and a couple $M$ in the plane. We move $\vec{F}$ parallel to itself to a point $P$ for which $\overrightarrow{OP}\times\vec{F} = M\vec{k}$ ($\vec{k}$ is the unit vector perpendicular to the plane); then the couple from step 3 and $M$ are equal and opposite and cancel.
5. Such a point always exists when $F \neq 0$: we take $P$ on the perpendicular to $\vec{F}$ through $O$ at a distance $d = |M|/F$, on the side that gives the correct sign of the moment.
6. The line of action is parallel to $\vec{F}$ and at a distance $|M|/F$ from $O$; in coordinates it is the line $xF_y - yF_x = M$. If $F = 0$, a single force is not enough: the system is a couple.

### Task 3

A rectangular slab has vertices $O(0, 0)$, $A(4, 0)$, $B(4, 3)$ and $C(0, 3)$, in metres. A force $6\,\mathrm{kN}$ acts at $A$ in the $+y$ direction, a force $8\,\mathrm{kN}$ at $B$ in the $-x$ direction, a force $\vec{F}_C = (3, -4)\,\mathrm{kN}$ at $C$, and in addition a clockwise couple $10\,\mathrm{kN\,m}$. Reduce the system to $O$, determine the magnitude of the resultant and write the equation of its line of action. Where does the line of action intersect the $x$-axis and the $y$-axis?

**Rešitev:**

1. Resultant: $F_{Rx} = -8 + 3 = -5\,\mathrm{kN}$, $F_{Ry} = 6 - 4 = 2\,\mathrm{kN}$; $F_R = \sqrt{5^2 + 2^2}\,\mathrm{kN} \approx 5.39\,\mathrm{kN}$.
2. Moments about $O$ using $M = xF_y - yF_x$: force at $A$: $4 \cdot 6 = 24\,\mathrm{kN\,m}$; force at $B$: $4 \cdot 0 - 3 \cdot (-8) = 24\,\mathrm{kN\,m}$; force at $C$: $0 \cdot (-4) - 3 \cdot 3 = -9\,\mathrm{kN\,m}$; couple $-10\,\mathrm{kN\,m}$.
3. Total: $M_{RO} = 24 + 24 - 9 - 10 = 29\,\mathrm{kN\,m}$.
4. Line of action: $xF_{Ry} - yF_{Rx} = M_{RO}$, so $2x + 5y = 29$ (in metres).
5. Intersections: at $y = 0$ we have $x = 14.5\,\mathrm{m}$, at $x = 0$ we have $y = 5.8\,\mathrm{m}$. The line of action runs outside the slab, which is allowed: the resultant is a computational substitute, not a force that would have to act on the slab.
6. Distance of the line of action from $O$: $d = M_{RO}/F_R = 29/\sqrt{29}\,\mathrm{m} \approx 5.39\,\mathrm{m}$.
7. Answer: reduction to $O$ gives a force $(-5, 2)\,\mathrm{kN}$ and a couple $29\,\mathrm{kN\,m}$; the resultant $5.39\,\mathrm{kN}$ lies on the line $2x + 5y = 29$, which intersects the $x$-axis at $14.5\,\mathrm{m}$ and the $y$-axis at $5.8\,\mathrm{m}$.

## Drugače: Na sliki

The beam from Example 3 seen from the side (the arrows are forces, $q$ is the uniform load, the force $5\,\mathrm{kN}$ at $B$ points obliquely downwards and to the left, the couple $+6\,\mathrm{kN\,m}$ is not drawn):

:::risba skica
opis: A horizontal beam from A at 0 to B at 6.0 m. At 2.0 m a force of 10 kN acts vertically downwards. From 3.0 m to 6.0 m a uniform load q = 4 kN/m acts downwards, drawn as a row of equal arrows under a common line. At B a force of 5 kN acts, pointing obliquely downwards and to the left at an angle of 30° below the horizontal.
območje: -0,9; -1,1 .. 8,3; 2,5
črta: 0; 0 -> 6; 0 | debelo
puščica: 2; 1,7 -> 2; 0 | 10 kN | levo | oranžna
črta: 3; 1 -> 6; 1 | modra
puščica: 3; 1 -> 3; 0 | | | modra
puščica: 3,75; 1 -> 3,75; 0 | | | modra
puščica: 4,5; 1 -> 4,5; 0 | | | modra
puščica: 5,25; 1 -> 5,25; 0 | | | modra
puščica: 6; 1 -> 6; 0 | | | modra
napis: 4,5; 1,1 | q = 4 kN/m | nad | modra
puščica: 7,39; 0,8 -> 6; 0 | | | oranžna
napis: 7,39; 0,85 | 5 kN | nad | oranžna
črta: 0; -0,12 -> 0; 0,12
črta: 2; 0 -> 2; -0,12
črta: 3; 0 -> 3; -0,12
črta: 6; -0,12 -> 6; 0,12
napis: 0; 0 | A | levo
napis: 6,3; -0,05 | B | desno
napis: 0; -0,2 | 0 | pod
napis: 2; -0,2 | 2,0 | pod
napis: 3; -0,2 | 3,0 | pod
napis: 6; -0,2 | 6,0 m | pod
:::

The same system after reduction to $A$: one force $24.9\,\mathrm{kN}$ at the point $A$ and a couple $-83\,\mathrm{kN\,m}$. After the resultant is moved, only a single arrow remains, at an angle of $80^\circ$ to the horizontal, intersecting the axis at $3.39\,\mathrm{m}$; there is no longer a couple:

:::risba skica
opis: The same beam from A at 0 to B at 6.0 m with a single force of 24.9 kN. The force points downwards and slightly to the left at an angle of 80° to the horizontal, and its line of action intersects the axis of the beam 3.39 m from A. There is no couple.
območje: -0,9; -1,1 .. 8,3; 2,5
črta: 0; 0 -> 6; 0 | debelo
puščica: 3,737; 1,97 -> 3,39; 0 | 24.9 kN | desno | oranžna
črta: 0; -0,12 -> 0; 0,12
črta: 3,39; 0 -> 3,39; -0,12
črta: 6; -0,12 -> 6; 0,12
napis: 0; 0 | A | levo
napis: 6; 0 | B | desno
napis: 0; -0,2 | 0 | pod
napis: 3,39; -0,2 | 3,39 | pod
napis: 6; -0,2 | 6,0 m | pod
:::

The original system, the reduction to $A$ and the single force describe **the same load on the rigid body**. For the internal forces in the beam (later: bending moments), however, they are not the same: reduction is valid only for the effect on the body as a whole.

## Drugače: Uporaba v stroki

**Building site.** A mobile crane has a load moment limiter: the permitted load is not given as a force, but as a moment about the tipping point, so it is smaller when the boom is extended further. A torque wrench for the bolts of steel connections ensures the prescribed tightening torque in $\mathrm{N\,m}$, which determines the preload force of the bolt. Following the standards for actions on structures (self-weight, snow, wind), the designer first writes the loads as distributed loads and then replaces them with resultants for the equilibrium calculations.

**Guard rails and anchorages.** A horizontal force on the top rail of a temporary guard rail or on a safety line has a lever arm about the anchorage in the slab equal to the height of the rail. The anchor therefore carries not only a force but also the moment “force times height” (the parallel displacement of a force), and it is precisely this moment that tears badly fixed posts out of the edge of the slab.

**Ergonomics of manual work.** The joints are axes, while the muscles and the weight of the load are forces with very different lever arms. Because the lever arms of the muscles are short (biceps about $4\,\mathrm{cm}$), the forces in the tendons and in the spine are a multiple of the weight of the load. That is why safety instructions for manual handling require us to lift a load close to the body: the same mass at half the lever arm means half the moment in the lumbar part of the spine.

## Drugače: Z analogijo

**Seesaw.** Picture the moment with a seesaw in a playground. The heavier child sits closer to the axis, the lighter one further away, and the seesaw is at rest when the products “weight times distance from the axis” are equal. What counts is not who is heavier, but who has the larger moment. This is the same equation as for the biceps in the introduction, except that in the arm the muscle is a “child” on a very short lever arm, which is why it has to pull with a large force.

**The steering wheel as a couple.** When you turn a steering wheel with both hands, one hand pushes up and the other down. The car does not move sideways because of this (the resultant is zero), but the wheel turns. If you bring your hands closer together, you need a larger force for the same turn: the moment of a couple is $F\,d$. And wherever your hands are on the wheel (at the top, at the sides or at the bottom), the effect is the same if the spacing and the force are the same. This is the independence of the moment of a couple from the point.

**Moving a force is like carrying a shopping bag.** You can carry a bag with your arm by your side or with your arm stretched out. The force on the shoulder is the same in both cases, but with the arm stretched out you also feel a twist in the shoulder. This is the theorem on parallel displacement: a force moved away from the shoulder is equal to a force at the shoulder **and** a couple with the moment “force times offset”.

**Where the analogy breaks down.** A seesaw and a steering wheel rotate about a fixed axis. But we define the moment of a force about a point for any point, even one about which the body cannot rotate at all: it is a computational tool, not just a description of rotation.

## Preveri se

? Three equally large forces act at the same point of a cantilever in different directions. Which row of the table has the largest moment about the fixed support $O$? The point of application is $1.0\,\mathrm{m}$ to the right of $O$ at the same height.

| force | direction |
|---|---|
| a | vertically downwards |
| b | $45^\circ$ downwards |
| c | horizontally towards $O$ |

- b, because an oblique force acts “in two directions at once”.
~ You can resolve the oblique force, but only the vertical component has a lever arm; it is smaller than the whole force, so the moment is smaller.
+ a
- c, because the force pushes straight towards the fixed support.
~ The line of action of the horizontal force passes through $O$, so the lever arm is zero and the moment is zero.
> The moment is $F\,d$. For a the lever arm is the full $1.0\,\mathrm{m}$, for b only $1.0 \cdot \sin 45^\circ \approx 0.71\,\mathrm{m}$, and for c the line of action passes through $O$ and the moment is zero.

? Make a rough estimate: a man holds $10\,\mathrm{kg}$ in his hand with his forearm horizontal ($0.35\,\mathrm{m}$ from the elbow), and the biceps is attached $4\,\mathrm{cm}$ from the elbow. What is the approximate force of the biceps (neglect the weight of the forearm)?
- about $100\,\mathrm{N}$
~ That is only the weight of the load. For a rigid body the moments balance, not the forces, and the lever arm of the muscle is much shorter.
- about $34\,\mathrm{N}$
~ That is the moment of the weight in $\mathrm{N\,m}$, not a force. You must still divide the moment by the lever arm of the muscle, $0.04\,\mathrm{m}$.
+ about $900\,\mathrm{N}$
> The moment of the weight is approximately $98\,\mathrm{N}\cdot 0.35\,\mathrm{m} \approx 34\,\mathrm{N\,m}$; divided by the lever arm $0.04\,\mathrm{m}$ it gives approximately $860\,\mathrm{N}$, that is, of the order of $900\,\mathrm{N}$.

? Why is the moment of a couple the same about all points, while the moment of a single force is not?
- Because the forces of a couple are parallel, and parallel forces have no moment.
~ Each force of the couple has its own moment, which depends on the point. Only the sum is independent of the point.
+ Because in the sum $\vec{r}_A\times\vec{F} - \vec{r}_B\times\vec{F}$ the position of the point cancels out and only $\overrightarrow{BA}\times\vec{F}$ remains.
- Because the resultant of a couple is zero, so the moment is also zero about all points.
~ The resultant is indeed zero, but the moment is not: it is $F\,d$. That is exactly why a couple rotates a body but does not move it away.
> If we move the point, the moments of the two forces change by equal and opposite amounts, because the forces are equal and opposite. What remains is $\overrightarrow{BA}\times\vec{F}$ with magnitude $F\,d$.

? A torque wrench is set to $60\,\mathrm{N\,m}$. At what distance from the axis of the bolt must you push perpendicularly with a force of $150\,\mathrm{N}$ for the wrench to “click”?
- $9000\,\mathrm{m}$
~ You multiplied the force and the moment. The lever arm is the quotient of the moment and the force.
+ $0.40\,\mathrm{m}$
- $2.5\,\mathrm{m}$
~ You divided the force by the moment ($150/60$). From $M = F\,d$ we get $d = M/F$.
> From $M = F\,d$ we get $d = 60\,\mathrm{N\,m}/150\,\mathrm{N} = 0.40\,\mathrm{m}$.

? Wind blows on the roof of a warehouse, and the designer describes it as a uniform load of $1.5\,\mathrm{kN/m}$ along a roof beam $8.0\,\mathrm{m}$ long. How do they replace it with a single force for the equilibrium calculation?
- $1.5\,\mathrm{kN}$ at the middle of the beam
~ A load in $\mathrm{kN/m}$ is a force per metre; you obtain the resultant only by multiplying by the length.
- $12\,\mathrm{kN}$ at the end of the beam, where the danger is greatest
~ The resultant of a uniform load does not lie at the end, but at the centroid of the diagram, that is, in the middle.
+ $12\,\mathrm{kN}$ at the middle of the beam, perpendicular to the roof
> The resultant is the area of the diagram, $1.5 \cdot 8.0 = 12\,\mathrm{kN}$, and it acts at the centroid of the rectangle, at the middle of the length. Its direction is the direction of the load.

:::simboli
\vec{F} | the force vector | | N
F | the magnitude of the force | | N
F_x, F_y | the components of the force | F_x = F\cos\alpha | N
\alpha | the angle of the force to the $x$-axis | | °
\vec{F}_i | the i-th force of the system | | N
\vec{F}_R | the resultant | \vec{F}_R = \sum_i \vec{F}_i | N | independent of the choice of point
F_R | the magnitude of the resultant | F_R = \sqrt{F_{Rx}^2 + F_{Ry}^2} | N
F_{Rx}, F_{Ry} | the components of the resultant | F_{Rx} = \sum_i F_{ix} | N
F_{ix}, F_{iy} | the components of the i-th force | | N
F_i | the magnitude of the i-th force | | N
\alpha_i | the angle of the i-th force to the $x$-axis | | °
\alpha_R | the angle of the resultant to the $x$-axis | | °
\vec{M}_O | the moment of the force about the point O | \vec{M}_O = \vec{r} \times \vec{F} | N\,m
M_O | the moment about the point O (signed, in the plane) | M_O = xF_y - yF_x | N\,m | positive anticlockwise
\vec{r} | the position vector of the point of application relative to O | | m
r | the distance from O to the point of application | | m
\varphi | the angle between $\vec{r}$ and $\vec{F}$ | | °
d | the lever arm | d = r\sin\varphi | m | perpendicular distance to the line of action
x, y | the coordinates of the point of application of the force | | m
x_i, y_i | the coordinates of the point of application of the i-th force | | m
M_e | the moment about an axis | M_e = \vec{e}\cdot(\vec{r}\times\vec{F}) | N\,m
\vec{e} | the unit vector of the axis | | –
\vec{M} | the moment of a couple | \vec{M} = \vec{r}_{BA}\times\vec{F} | N\,m | a free vector
M | the moment of a couple (signed, in the plane) | M = F\,d | N\,m
\vec{r}_{BA} | the vector from B to A | | m
\vec{M}_{RO} | the resultant moment of the reduction to O | | N\,m
M_{RO} | the resultant moment about O | | N\,m
M_{RA} | the resultant moment about A | | N\,m
\vec{M}_j, M_j | the j-th couple of the system | | N\,m
\vec{M}_{RP} | the resultant moment about P | \vec{M}_{RP} = \vec{M}_{RO} + \overrightarrow{PO}\times\vec{F}_R | N\,m
d_R | the lever arm of the resultant about O | d_R = \frac{M_{RO}}{F_R} | m | take the absolute value
q | distributed load | | kN/m
q_0 | the largest ordinate of the triangular load | | kN/m
F_q | the resultant of the distributed load | F_q = \int_a^b q(x)\,\mathrm{d}x | kN
x_q | the position of the resultant of the load | | m | centroid of the area of the diagram
a, b | the limits of the loaded section | | m
l | the length (of the beam or section) | | m
l_q | the length of the loaded section | | m
x_R | the intersection of the line of action of the resultant with the axis of the beam | x_R = \frac{M_{RA}}{F_{Ry}} | m
F_b | the force of the biceps | | N
i | the index of the force | | –
j | the index of the couple | | –
\beta | the angle of the lower leg to the horizontal | | °
M_F | the moment of the force on the tooth | M_F = F\,d | N\,mm
M_D | the moment of the couple of the wire | M_D = F_D\,d_D | N\,mm
F_D | the force of the couple | | N
d_D | the arm of the couple | | mm
:::
