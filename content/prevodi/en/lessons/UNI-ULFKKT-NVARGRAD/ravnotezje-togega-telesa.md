---
izvirnik: 07ff1b545ec5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At a hydrological station by a river, a steel arm that holds a water-level gauge above the water is fixed to a concrete wall. After every major flood the technician notices the same thing: the upper anchor bolts have worked loose, while the lower ones are undamaged. The arm and the gauge together have a mass of only about $160\,\mathrm{kg}$, yet the bolts are designed for forces of several tens of kilonewtons. How can a relatively light arm tear them out?

The answer comes from the equilibrium of a rigid body. The wall does not act on the arm only with a vertical force that carries the weight, but also with a **fixing moment**: the upper bolts pull, and the lower part of the plate presses. When the arm is also loaded by branches washed up by the flood, this moment grows quickly, and because of the short lever arm between the bolts the force in the upper bolts is much greater than the weight. You need the same calculation for every structure on a building site and in nature: for a footbridge across a stream, a cantilevered canopy under snow, scaffolding, a beam carrying solar panels or the mast of a weather station in the wind. First you determine the **support reactions**; only then can you judge whether the element will hold.

## Razlaga

### A tempting wrong idea

When students first see a beam on two supports, they often conclude: “The load is split in half, each support carries half.” And for a cantilever: “The fixed support carries the weight, so the reaction is simply an upward force.” Both claims come from the old tool, the sum of forces, and both are wrong.

Test the first one on a footbridge of length $5\,\mathrm{m}$ with a person standing $1\,\mathrm{m}$ from the left bank. If each bank carried half, the footbridge could rotate: the forces at the banks would be equal, but the person's weight is closer to the left bank, so the sum of the moments about the midpoint would not be zero. A body that is “balanced” only by the sum of forces can still rotate. Correct reasoning must include moments as well.

### Conditions of equilibrium

**Definition.** A rigid body is in **equilibrium** when it is at rest relative to the chosen (inertial) coordinate system and remains at rest.

**Theorem (conditions of equilibrium).** A rigid body that is at rest remains in equilibrium if and only if

$$\sum\vec{F}_i = 0, \qquad \sum\vec{M}_{O,i} = 0$$

for some point $O$. If both conditions are satisfied, the sum of the moments is zero about **every** point.

**Proof of the second part.** For a point $P$ we have $\sum(\vec{r}_i - \vec{r}_P)\times\vec{F}_i = \sum\vec{r}_i\times\vec{F}_i - \vec{r}_P\times\sum\vec{F}_i$. The first term is the moment about $O$, which is zero, and the second contains $\sum\vec{F}_i = 0$. $\square$

For a system of forces in the $xy$ plane this means **three scalar equations**:

$$\sum F_{ix} = 0, \qquad \sum F_{iy} = 0, \qquad \sum M_{A,i} = 0.$$

There are two other equivalent forms, which are often quicker for beams:

- two moment equations and one projection equation, $\sum M_A = 0$, $\sum M_B = 0$, $\sum F_x = 0$, if the line $AB$ **is not perpendicular** to the $x$-axis;
- three moment equations, $\sum M_A = 0$, $\sum M_B = 0$, $\sum M_C = 0$, if the points $A$, $B$, $C$ **do not lie on the same line**.

These conditions are not decoration: if $AB$ were perpendicular to $x$, a resultant lying on the line $AB$ would satisfy all three equations without being zero.

Since there are exactly three equations in the plane, we can calculate at most three unknown reactions from them.

:::premisli
You are looking for the reactions of a beam at the supports $A$ and $B$. About which point do you write the first moment equation so that it has only one unknown?
---
About $A$ (or $B$). The unknown forces at $A$ have lines of action through $A$, so their moment about $A$ is zero; only the reaction at $B$ remains in the equation. We do the same about $B$ and obtain the reaction at $A$ without solving a system.
:::

### Supports and reactions

A support (constraint) prevents certain displacements of the body. Wherever it prevents a displacement, a **reaction** acts: a force in the direction of the prevented displacement, or a moment where it prevents rotation. A body in the plane has three **degrees of freedom** (displacement in $x$, displacement in $y$, rotation), so it must have at least three independent reactions.

| support | reactions |
|---|---|
| roller | 1 force, perpendicular to the supporting surface |
| pinned | 2 forces, $A_x$ and $A_y$ |
| fixed | 2 forces and a moment $M_A$ |
| link, cable | 1 force along the link |

A roller support prevents only displacement perpendicular to the supporting surface, a pinned support prevents both displacements, and a fixed support prevents rotation as well. A link (a bar pinned at both ends) prevents displacement along its own direction; a cable carries only tension.

In diagrams we draw supports with agreed symbols (below is the beam from Example 3: a pin at $A$ with reactions $A_x$ and $A_y$, a roller at $B$, a free end $C$; beneath it a fixed support with reactions $A_x$, $A_y$ and $M_A$):

:::risba skica
opis: At the top, a horizontal beam from A through B to the free end C. At A there is a pinned support, drawn as a triangle on a hatched base, with reactions A x (horizontal) and A y (vertically upwards). At B there is a roller support, a triangle on two rollers above a hatched base, with one vertical reaction B. At the bottom, a fixed support: the beam enters a hatched wall, and at the support act the reactions A x and A y and the moment M A, drawn as a curved arrow.
območje: -2,6; -7,2 .. 9,2; 2,2
črta: 0; 0 -> 8; 0 | debelo
lik: 0; 0 -> -0,5; -0,9 -> 0,5; -0,9
črta: -0,9; -0,9 -> 0,9; -0,9 | debelo
črta: -0,6; -0,9 -> -0,9; -1,3 | siva
črta: -0,2; -0,9 -> -0,5; -1,3 | siva
črta: 0,2; -0,9 -> -0,1; -1,3 | siva
črta: 0,6; -0,9 -> 0,3; -1,3 | siva
lik: 6; 0 -> 5,5; -0,7 -> 6,5; -0,7
krog: 5,72; -0,9 | 0,2
krog: 6,28; -0,9 | 0,2
črta: 5,1; -1,1 -> 6,9; -1,1 | debelo
črta: 5,4; -1,1 -> 5,1; -1,5 | siva
črta: 5,8; -1,1 -> 5,5; -1,5 | siva
črta: 6,2; -1,1 -> 5,9; -1,5 | siva
črta: 6,6; -1,1 -> 6,3; -1,5 | siva
puščica: -1,7; 0 -> -0,15; 0 | A_x | nad | oranžna
puščica: 0; 0,2 -> 0; 1,7 | A_y | desno | oranžna
puščica: 6; 0,2 -> 6; 1,7 | B | desno | oranžna
napis: 0; -1,4 | A | pod
napis: 6; -1,6 | B | pod
točka: 8; 0 | C | desno
napis: 3,4; 0,2 | pin and roller | nad
črta: 0; -6,2 -> 0; -4,2 | debelo
črta: -0,8; -6,2 -> 0; -5,7 | siva
črta: -0,8; -5,7 -> 0; -5,2 | siva
črta: -0,8; -5,2 -> 0; -4,7 | siva
črta: -0,8; -4,7 -> 0; -4,2 | siva
črta: 0; -5,2 -> 6; -5,2 | debelo
puščica: -2,4; -5,2 -> -0,95; -5,2 | A_x | nad | oranžna
puščica: 0,4; -5 -> 0,4; -3,5 | A_y | desno | oranžna
črta: 1,65; -5,81 -> 2,12; -5,89 -> 2,54; -5,65 -> 2,7; -5,2 -> 2,54; -4,75 -> 2,12; -4,51 -> 1,65; -4,59 | puščica oranžna
napis: 2,8; -4,6 | M_A | desno | oranžna
napis: 0; -6,3 | A | pod
napis: 4,5; -5,4 | fixed support | pod
:::

A triangle on a hatched base is a pinned support (two reactions), a triangle on rollers is a roller support (one reaction, perpendicular to the supporting surface), and a hatched wall that the beam enters is a fixed support (two forces and a moment).

**Free-body diagram.** We “free” the body: we remove the supports and replace them with reactions. We draw all the external forces (weights, loads, couples) and all the reactions with chosen directions. If a reaction comes out negative, it acts in the direction opposite to the one we drew; we do not correct the calculation.

**Static determinacy.** Let a body in the plane have $n$ unknown reactions.

- $n < 3$: the body is a **mechanism** (unstable); equilibrium is possible only for special loads.
- $n = 3$ and the supports are properly arranged: the body is **statically determinate**; we obtain the reactions from the three equations.
- $n > 3$ (and the supports prevent all displacements): the body is **statically indeterminate**; the equilibrium equations are not enough, and we also need the deformations (in strength of materials).

The condition $n = 3$ is necessary but not sufficient. If the lines of action of the three reactions meet at the same point or all three are parallel, the body is **geometrically unstable**: a rotation about the point of intersection (or a displacement perpendicular to the parallel lines of action) causes no reaction at all.

### Simply supported beam

A **simply supported beam** is a straight beam with a pinned support $A$ at one end and a roller support $B$ at the other; the reactions are $A_x$, $A_y$ and $B$. Let its span be $l$ and let a vertical force $F$ act on it at a distance $a$ from $A$ ($b = l - a$ from $B$).

**Derivation.** From $\sum F_x = 0$ we get $A_x = 0$. The moment equation about $A$ (positive anticlockwise): $B\,l - F\,a = 0$. The moment equation about $B$: $-A_y\,l + F\,b = 0$. Hence

$$A_y = \frac{F\,b}{l}, \qquad B = \frac{F\,a}{l}.$$

Check: $A_y + B = F(a + b)/l = F$, which must hold because $\sum F_y = 0$.

The support closer to the load carries more, which is exactly the opposite of “half each”. Each carries half only if the resultant of the loads passes through the midpoint of the span (for a single load: if the load is in the middle). For several loads the reactions add up (the **principle of superposition**, because the equations are linear). Before the calculation we replace a distributed load with its resultant at the centroid of the load diagram.

### Cantilever

A **cantilever** is a beam that is fixed at one end while the other end is free. For a cantilever of length $l$ with a vertical force $F$ at a distance $a$ from the fixed support $A$ we have

$$A_x = 0, \qquad A_y = F, \qquad M_A = F\,a.$$

The reaction moment grows with the lever arm of the load. The same force on an arm twice as long means a fixing moment twice as large, while the vertical reaction stays the same. It is precisely the fixing moment that tears out the anchor bolts at the hydrological station from the introduction.

:::premisli
Could we support a cantilever with just one pinned support instead of a fixed support? What would happen and why?
---
No. A pin has only two reactions and cannot provide a moment. The weight has a moment about the pin that nothing balances, so the cantilever swings down: it is a mechanism ($n = 2 < 3$).
:::

## Rešeni primeri

### Example 1 (easier)

A wooden footbridge across a stream has a span of $5.0\,\mathrm{m}$ and rests on two abutments: on the left it is pinned, on the right it is free to move (roller). A hydrologist with equipment (total weight $3.0\,\mathrm{kN}$) stands $2.0\,\mathrm{m}$ from the left abutment. What are the reactions of the abutments? Neglect the weight of the footbridge.

**Podatki:** $l = 5.0\,\mathrm{m}$, $F = 3.0\,\mathrm{kN}$, $a = 2.0\,\mathrm{m}$ (from $A$), $b = 3.0\,\mathrm{m}$ (from $B$)
**Iščemo:** the reactions $A_y$ and $B$ (and $A_x$)

:::formula
$\sum M_A = 0$: $B\,l - F\,a = 0$; $\sum M_B = 0$: $-A_y\,l + F\,b = 0$; $\sum F_x = 0$
:::

**Rešitev:**

1. There are no horizontal forces, so $A_x = 0$.
2. The moment equation about $A$ contains only the unknown $B$: $B = F\,a/l = 3.0 \cdot 2.0/5.0\,\mathrm{kN} = 1.2\,\mathrm{kN}$.
3. The moment equation about $B$ contains only $A_y$: $A_y = F\,b/l = 3.0 \cdot 3.0/5.0\,\mathrm{kN} = 1.8\,\mathrm{kN}$.
4. Check with the sum of the vertical forces: $1.8 + 1.2 = 3.0\,\mathrm{kN}$. ✓
5. Answer: the left abutment carries $1.8\,\mathrm{kN}$, the right one $1.2\,\mathrm{kN}$. The closer abutment carries more, not half.

### Example 2

The steel arm of the hydrological station from the introduction is a cantilever of length $2.5\,\mathrm{m}$, fixed horizontally into the wall. The self-weight of the arm is uniform, $0.40\,\mathrm{kN/m}$, the gauge at the end weighs $0.60\,\mathrm{kN}$, and the water acts on it with a horizontal force $0.20\,\mathrm{kN}$ away from the wall (along the axis of the arm). Determine the reactions of the fixed support. The fixing moment is carried by an upper and a lower row of bolts, which are $0.20\,\mathrm{m}$ apart; estimate the force in the upper row if you replace the moment with a couple.

**Podatki:** $l = 2.5\,\mathrm{m}$, $q = 0.40\,\mathrm{kN/m}$, $F = 0.60\,\mathrm{kN}$ at the end, $H = 0.20\,\mathrm{kN}$ horizontally away from the wall, spacing of the bolt rows $e = 0.20\,\mathrm{m}$
**Iščemo:** $A_x$, $A_y$, $M_A$ and the force $T$ in the upper row of bolts

:::formula
$F_q = q\,l$ at $l/2$; $\sum F_x = 0$, $\sum F_y = 0$, $\sum M_A = 0$; couple of the bolts $T\,e = |M_A|$
:::

**Rešitev:**

1. Resultant of the self-weight: $F_q = 0.40 \cdot 2.5\,\mathrm{kN} = 1.0\,\mathrm{kN}$ at the middle of the arm, $1.25\,\mathrm{m}$ from the wall.
2. Horizontally: $A_x + 0.20\,\mathrm{kN} = 0$, so $A_x = -0.20\,\mathrm{kN}$ (the wall pulls the arm towards itself).
3. Vertically: $A_y = 1.0 + 0.60 = 1.6\,\mathrm{kN}$.
4. Moments about $A$ (the force $H$ lies on the axis of the arm and has no moment): $M_A - 1.0 \cdot 1.25 - 0.60 \cdot 2.5 = 0$, so $M_A = 1.25 + 1.5 = 2.75\,\mathrm{kN\,m}$ anticlockwise (the wall “lifts” the arm back up).
5. The fixing moment is provided by the couple of the bolts: the upper row pulls, the lower part of the plate presses against the wall. $T = M_A/e = 2.75/0.20\,\mathrm{kN} = 13.75\,\mathrm{kN}$.
6. Comparison: the vertical reaction is $1.6\,\mathrm{kN}$, while the tensile force in the upper bolts is about $14\,\mathrm{kN}$, almost nine times as much.
7. Answer: $A_x = -0.20\,\mathrm{kN}$, $A_y = 1.6\,\mathrm{kN}$, $M_A = 2.75\,\mathrm{kN\,m}$; the upper row of bolts must carry approximately $14\,\mathrm{kN}$ of tension. That is why, after a flood with debris, it is the upper bolts that work loose.

### Example 3 (harder)

The overhanging beam $ABC$ has a pinned support $A$ at $x = 0$, a roller support $B$ at $x = 6.0\,\mathrm{m}$ and a free end $C$ at $x = 8.0\,\mathrm{m}$. On the section $AB$ there is a triangular load that grows from $0$ at $A$ to $3.0\,\mathrm{kN/m}$ at $B$. At the point $C$ a force $4.0\,\mathrm{kN}$ acts, directed downwards and to the right at an angle of $60^\circ$ to the horizontal, and at $x = 3.0\,\mathrm{m}$ a clockwise couple $5.0\,\mathrm{kN\,m}$ acts. Determine the reactions and check them with an independent equation.

**Podatki:** $l_{AB} = 6.0\,\mathrm{m}$, $x_C = 8.0\,\mathrm{m}$; triangular load $q_0 = 3.0\,\mathrm{kN/m}$ at $B$; $F_C = 4.0\,\mathrm{kN}$ at $60^\circ$ downwards and to the right; $M = -5.0\,\mathrm{kN\,m}$
**Iščemo:** $A_x$, $A_y$, $B$

:::formula
$F_q = \tfrac{1}{2}q_0\,l_{AB}$ at $\tfrac{2}{3}l_{AB}$ from $A$; $\sum M_A = 0$, $\sum M_B = 0$ (check), $\sum F_x = 0$, $\sum F_y = 0$
:::

**Rešitev:**

1. Free-body diagram: at $A$ we draw $A_x$ (to the right) and $A_y$ (upwards), and at $B$ the reaction $B$ upwards (roller support on a horizontal surface).
2. Triangular load: $F_q = \tfrac{1}{2} \cdot 3.0 \cdot 6.0\,\mathrm{kN} = 9.0\,\mathrm{kN}$, at the centroid of the triangle at $x = 4.0\,\mathrm{m}$ (a third of the span from the larger ordinate at $B$).
3. Force at $C$: $F_{Cx} = 4.0\cos 60^\circ\,\mathrm{kN} = 2.0\,\mathrm{kN}$, $F_{Cy} = -4.0\sin 60^\circ\,\mathrm{kN} \approx -3.464\,\mathrm{kN}$.
4. $\sum M_A = 0$ (a couple counts with its own sign regardless of its position): $6.0\,B - 9.0 \cdot 4.0 - 3.464 \cdot 8.0 - 5.0 = 0$.
5. Hence $B = (36 + 27.71 + 5.0)/6.0\,\mathrm{kN} \approx 11.45\,\mathrm{kN}$.
6. $\sum F_y = 0$: $A_y = 9.0 + 3.464 - 11.45 \approx 1.01\,\mathrm{kN}$.
7. $\sum F_x = 0$: $A_x + 2.0 = 0$, so $A_x = -2.0\,\mathrm{kN}$ (it acts to the left).
8. Check with $\sum M_B = 0$: $-1.012 \cdot 6.0 + 9.0 \cdot 2.0 - 3.464 \cdot 2.0 - 5.0 \approx -6.07 + 18 - 6.93 - 5.0 = 0$. ✓
9. Answer: $A_x = -2.0\,\mathrm{kN}$, $A_y \approx 1.01\,\mathrm{kN}$, $B \approx 11.45\,\mathrm{kN}$. The overhang with the force at its end “lifts” the left part of the beam, so $A_y$ is small, while $B$ carries almost the entire vertical load ($11.45$ out of a total of $12.46\,\mathrm{kN}$).

### Example 4: your turn

A flat roof beam carrying solar panels has a span of $4.0\,\mathrm{m}$ and is simply supported ($A$ on the left, $B$ on the right). The wind has blown snow only onto the left part: a uniform load of $1.5\,\mathrm{kN/m}$ acts from $A$ to $x = 3.0\,\mathrm{m}$. What are the reactions?

**Podatki:** $l = 4.0\,\mathrm{m}$, $q = 1.5\,\mathrm{kN/m}$ on the section from $0$ to $3.0\,\mathrm{m}$
**Iščemo:** $A_y$ and $B$

:::formula
$F_q = q\,l_q$ at the middle of the section; $B = F_q\,x_q/l$; $A_y = F_q - B$
:::

**Rešitev:**

1. Resultant of the snow: $F_q = 1.5 \cdot 3.0\,\mathrm{kN} = 4.5\,\mathrm{kN}$, at $x_q = 1.5\,\mathrm{m}$.
2. There are no horizontal forces: $A_x = 0$.
3. Your turn: write the moment equation about $A$, calculate $B$ and then $A_y$.

:::premisli
What are $B$ and $A_y$? Which support carries more, and why?
---
$B\cdot 4.0 - 4.5 \cdot 1.5 = 0$, so $B = 6.75/4.0\,\mathrm{kN} \approx 1.69\,\mathrm{kN}$; $A_y = 4.5 - 1.69 \approx 2.81\,\mathrm{kN}$. $A$ carries more, because the resultant of the snow is closer to it.
:::

## Pogoste napake

- **“Each support carries half.”** This is true only if the resultant of the load passes through the midpoint of the span, e.g. for a symmetric load. Correction: always write the moment equation about one support; it gives you the reaction of the other.
- **Forgotten fixing moment.** A cantilever has three reactions, one of which is the moment $M_A$. Without it the moment equation has no solution, and the element would be “hanging” on a force alone.
- **A roller support with two reactions.** A roller support cannot carry a force along the supporting surface. If you forget this for an inclined surface, you calculate the horizontal reaction at the pinned support incorrectly.
- **Distributed load in the moment equation.** A student substitutes $q$ instead of $q\,l$, or places the resultant of a triangular load in the middle. Correction: first the resultant (area) and its position (centroid), only then the moment.
- **A negative reaction “corrected” in the middle of the calculation.** If you get $A_x < 0$, the direction in the diagram was wrong. Keep using the value with its sign; do not turn arrows around in the middle of the calculation.

## Povzetek

- Equilibrium: $\sum\vec{F} = 0$ and $\sum\vec{M} = 0$; in the plane three equations, e.g. $\sum F_x = 0$, $\sum F_y = 0$, $\sum M_A = 0$.
- Other forms: two moment equations and one projection equation ($AB$ not perpendicular to the direction of projection) or three moment equations (points not collinear).
- Supports: roller 1 reaction, pinned 2, fixed 3 (2 forces and a moment).
- Statically determinate: $n = 3$ properly arranged reactions; $n < 3$ mechanism, $n > 3$ (and the supports prevent all displacements) indeterminate.
- Simply supported beam: $A_y = F\,b/l$, $B = F\,a/l$.
- Cantilever: $A_y = F$, $M_A = F\,a$; the fixing moment grows with the lever arm.
- Write the moment equation about the point through which as many unknowns as possible pass.

## Za izpit

You must be able to state:

- the conditions of equilibrium of a rigid body and the proof that, when $\sum\vec{F} = 0$, the sum of the moments is independent of the choice of point;
- all three forms of the plane equilibrium equations with their conditions;
- the types of supports, which displacements they prevent and what reactions they provide;
- the terms mechanism, statically determinate, statically indeterminate and geometrically unstable, with an example of each;
- the derivation of the reactions of a simply supported beam and of a cantilever for a point force.

### Task 1

The canopy above the entrance to a weather station is a horizontal beam $AB$ of length $4.0\,\mathrm{m}$, pinned to the wall at the point $A$. The end $B$ is held by a steel cable attached to the wall at the point $C$, $3.0\,\mathrm{m}$ above $A$. The self-weight of the beam is $0.50\,\mathrm{kN/m}$. At a distance $3.0\,\mathrm{m}$ from the wall there also hangs a device weighing $6.0\,\mathrm{kN}$. Calculate the force in the cable and the magnitude and direction of the reaction at the pin $A$.

**Rešitev:**

1. Free-body diagram: at $A$ the unknowns $A_x$, $A_y$; at $B$ the cable force $S$ in the direction from $B$ towards $C$, that is, $(-4.0, 3.0)/5.0$; the weight of the beam $0.50 \cdot 4.0 = 2.0\,\mathrm{kN}$ at $2.0\,\mathrm{m}$, the device $6.0\,\mathrm{kN}$ at $3.0\,\mathrm{m}$. There are three unknowns, so the body is statically determinate.
2. $\sum M_A = 0$: the horizontal component of the cable force lies on the axis of the beam, so what remains is $0.6\,S \cdot 4.0 - 2.0 \cdot 2.0 - 6.0 \cdot 3.0 = 0$.
3. $2.4\,S = 22$, so $S \approx 9.17\,\mathrm{kN}$.
4. $\sum F_x = 0$: $A_x - 0.8 \cdot 9.17 = 0$, so $A_x \approx 7.33\,\mathrm{kN}$ (the wall pushes the beam away from itself).
5. $\sum F_y = 0$: $A_y + 0.6 \cdot 9.17 - 2.0 - 6.0 = 0$, so $A_y = 8.0 - 5.5 = 2.5\,\mathrm{kN}$.
6. Magnitude: $A = \sqrt{7.33^2 + 2.5^2}\,\mathrm{kN} \approx 7.75\,\mathrm{kN}$, angle above the horizontal $\arctan(2.5/7.33) \approx 18.8^\circ$.
7. Answer: the force in the cable is approximately $9.17\,\mathrm{kN}$, and the reaction at the pin approximately $7.75\,\mathrm{kN}$, directed away from the wall and $18.8^\circ$ upwards. The cable carries more than all the weight together ($8.0\,\mathrm{kN}$), because it is inclined at only $37^\circ$, and the pin therefore carries a large horizontal force.

### Task 2

State precisely the conditions of equilibrium of a rigid body in the plane and prove: if $\sum\vec{F} = 0$ and $\sum\vec{M}_O = 0$ are satisfied, the sum of the moments is zero about every point. Then justify why the equations $\sum M_A = 0$, $\sum M_B = 0$, $\sum F_x = 0$ are sufficient only if the line $AB$ is not perpendicular to the $x$-axis. Finally, assess the static determinacy of: (a) a beam with a pinned support at each end, (b) a beam with three roller supports on a horizontal surface.

**Rešitev:**

1. Conditions: $\sum F_x = 0$, $\sum F_y = 0$, $\sum M_O = 0$ for some point $O$.
2. Proof: $\sum\vec{M}_P = \sum(\vec{r}_i - \vec{r}_P)\times\vec{F}_i = \sum\vec{M}_O - \vec{r}_P\times\sum\vec{F}_i = 0 - 0 = 0$, where $\vec{r}_i$ and $\vec{r}_P$ are measured from $O$.
3. Second form: from $\sum M_A = 0$ it follows that the system is either a zero system or equivalent to a resultant with its line of action through $A$ (a couple would have a moment). From $\sum M_B = 0$ the line of action must also pass through $B$, so it lies on the line $AB$.
4. If $AB$ is not perpendicular to the $x$-axis, a non-zero force on this line has an $x$-component, so $\sum F_x = 0$ requires $F_R = 0$. But if $AB$ is perpendicular to $x$, a force on the line $AB$ has no $x$-component and would satisfy all three equations without being zero, so equilibrium would not be guaranteed.
5. (a) Two pinned supports give $n = 4 > 3$ reactions: the beam is statically indeterminate to the first degree (we cannot separate the horizontal reactions without the deformations).
6. (b) Three roller supports: $n = 3$, but all the reactions are vertical and parallel. None of them prevents horizontal displacement, so the beam is geometrically unstable even though there are three reactions.

### Task 3

The inclined beam $AB$ (a staircase frame) has a pinned support at $A(0, 0)$, and at $B(4, 3)$ (in metres) it leans with a roller against a vertical wall, so the reaction at $B$ is horizontal and points in the $-x$ direction. The snow load $q = 2.0\,\mathrm{kN/m}$ acts vertically and is given per unit of **horizontal projection**, whose length is $4\,\mathrm{m}$. At the point $(3, 2.25)$ a point force $3.0\,\mathrm{kN}$ acts downwards. The wind load $0.50\,\mathrm{kN/m}$ acts horizontally in the $+x$ direction and is given per unit of **vertical projection**, whose height is $3\,\mathrm{m}$. Determine the reactions and the magnitude and direction of the reaction at $A$, and check the result with $\sum M_B = 0$.

**Rešitev:**

1. Resultants of the distributed loads: snow $F_s = 2.0 \cdot 4 = 8.0\,\mathrm{kN}$ downwards, wind $F_w = 0.50 \cdot 3 = 1.5\,\mathrm{kN}$ in $+x$. Both are uniform along the beam, so they act at its midpoint, at the point $(2, 1.5)$.
2. Unknowns: $A_x$, $A_y$ and $B$ (horizontal, in $-x$). Three unknowns, three equations.
3. $\sum M_A = 0$ with $M = xF_y - yF_x$: the reaction $B$ at $(4, 3)$ gives $-3 \cdot (-B) = 3B$; the snow $2 \cdot (-8.0) = -16$; the force $3 \cdot (-3.0) = -9.0$; the wind $-1.5 \cdot 1.5 = -2.25$ (in $\mathrm{kN\,m}$).
4. $3B - 16 - 9.0 - 2.25 = 0$, so $B = 27.25/3\,\mathrm{kN} \approx 9.08\,\mathrm{kN}$.
5. $\sum F_x = 0$: $A_x - 9.08 + 1.5 = 0$, so $A_x \approx 7.58\,\mathrm{kN}$ (in $+x$, towards the wall).
6. $\sum F_y = 0$: $A_y - 8.0 - 3.0 = 0$, so $A_y = 11.0\,\mathrm{kN}$.
7. Magnitude: $A = \sqrt{7.58^2 + 11.0^2}\,\mathrm{kN} \approx 13.36\,\mathrm{kN}$, angle above the horizontal $\arctan(11.0/7.58) \approx 55.4^\circ$.
8. Check $\sum M_B = 0$ (positions relative to $B$): $A$ at $(-4, -3)$ gives $(-4)(11.0) - (-3)(7.58) \approx -44 + 22.75 = -21.25$; the snow at $(-2, -1.5)$ gives $16$; the force at $(-1, -0.75)$ gives $3.0$; the wind gives $-(-1.5)(1.5) = 2.25$. Sum: $-21.25 + 16 + 3.0 + 2.25 = 0$. ✓
9. Answer: $B \approx 9.08\,\mathrm{kN}$ (the wall pushes the frame away from itself), $A_x \approx 7.58\,\mathrm{kN}$, $A_y = 11.0\,\mathrm{kN}$, $|A| \approx 13.4\,\mathrm{kN}$ at $55.4^\circ$. The inclined frame pushes against the wall even though almost all of the load is vertical: you would never get this with “each support carries half”.

### Task 4

A simply supported beam of length $5.0\,\mathrm{m}$ has a pinned support at $A$, and at $B$ a roller support on a surface inclined at $30^\circ$, so that the reaction at $B$ points upwards and to the left at an angle of $30^\circ$ to the vertical. A vertical force $10\,\mathrm{kN}$ acts on the beam at $x = 2.0\,\mathrm{m}$, and at $B$ there is also a horizontal force $3.0\,\mathrm{kN}$ to the right. Determine all the reactions.

**Rešitev:**

1. The reaction at $B$ has a known direction: $B_x = -B\sin 30^\circ$, $B_y = B\cos 30^\circ$. The unknowns are $A_x$, $A_y$, $B$.
2. $\sum M_A = 0$: the horizontal forces lie on the axis of the beam, so $B_y \cdot 5.0 - 10 \cdot 2.0 = 0$ and $B_y = 4.0\,\mathrm{kN}$.
3. $B = B_y/\cos 30^\circ \approx 4.62\,\mathrm{kN}$, $B_x = -4.62\sin 30^\circ\,\mathrm{kN} \approx -2.31\,\mathrm{kN}$.
4. $\sum F_y = 0$: $A_y = 10 - 4.0 = 6.0\,\mathrm{kN}$.
5. $\sum F_x = 0$: $A_x + 3.0 - 2.31 = 0$, so $A_x \approx -0.69\,\mathrm{kN}$ (to the left).
6. Answer: $A_x \approx -0.69\,\mathrm{kN}$, $A_y = 6.0\,\mathrm{kN}$, $B \approx 4.62\,\mathrm{kN}$ at $30^\circ$ to the vertical. The inclined surface at $B$ carries part of the horizontal force, so $A_x$ is not equal to $-3.0\,\mathrm{kN}$.

## Drugače: Uporaba v stroki

**Safety on the building site.** For scaffolding, formwork and the propping of excavations, the reactions determine how much force is carried by the base plates, the anchors and the ground. A cantilevered guard rail or a safety net must carry a fixing moment that grows with the lever arm of the impact. A mobile crane is in equilibrium as long as the resultant of its weight and the load falls within the outriggers; as the load moves outwards, the reaction at the outriggers on the side opposite the load decreases towards zero, and that is the tipping limit.

**Hydraulic engineering and the environment.** Footbridges and measuring bridges across watercourses are often simply supported, because a roller support on one bank allows for thermal expansion; otherwise large forces would arise in the beam (statically indeterminate support). Measuring arms and canopies are cantilevers or beams with a cable, and the fixing moment is what governs the design of their anchors.

**Climate and loads.** Following the standards for actions on structures, the designer also considers snow and wind acting asymmetrically: a snowdrift on one side of the roof (as in Example 4) gives a larger reaction at one support than a uniform load would. As the climate changes, the characteristic snow and wind loads change too, so support reactions are checked again during renovations.

## Drugače: Korak za korakom s številkami

A simply supported beam with a span of $8.0\,\mathrm{m}$ carries two forces: $12\,\mathrm{kN}$ at $x = 2.0\,\mathrm{m}$ and $6.0\,\mathrm{kN}$ at $x = 6.0\,\mathrm{m}$.

1. **Diagram:** $A$ at $x = 0$ (pin), $B$ at $x = 8.0\,\mathrm{m}$ (roller), both forces downwards.
2. **Horizontally:** there are no horizontal forces, $A_x = 0$.
3. **Moments about $A$:** $8.0\,B = 12 \cdot 2.0 + 6.0 \cdot 6.0 = 24 + 36 = 60$, so $B = 7.5\,\mathrm{kN}$.
4. **Moments about $B$:** $8.0\,A_y = 12 \cdot 6.0 + 6.0 \cdot 2.0 = 72 + 12 = 84$, so $A_y = 10.5\,\mathrm{kN}$.
5. **Preizkus:** $10.5 + 7.5 = 18 = 12 + 6.0$. ✓
6. **Superposition:** the force $12\,\mathrm{kN}$ alone would give $A_y = 9.0\,\mathrm{kN}$, $B = 3.0\,\mathrm{kN}$; the force $6.0\,\mathrm{kN}$ alone would give $A_y = 1.5\,\mathrm{kN}$, $B = 4.5\,\mathrm{kN}$. The sums are the same as above.

## Drugače: Bolj natančno

**Equilibrium in space.** A rigid body in space has six degrees of freedom (three displacements and three rotations), so there are six equilibrium equations:

$$\sum F_x = 0, \quad \sum F_y = 0, \quad \sum F_z = 0, \quad \sum M_x = 0, \quad \sum M_y = 0, \quad \sum M_z = 0.$$

We calculate moments with the cross product $\vec{M} = \vec{r}\times\vec{F}$ about the chosen point, and we can also write the moment equations about arbitrary axes (not necessarily the coordinate axes), as long as they are independent. Supports in space: a ball-and-socket joint (3 forces), a cylindrical bearing (2 forces perpendicular to the axis, possibly also 2 moments), a fixed support (3 forces and 3 moments), a cable or a link (1 force along its own direction). The body is statically determinate with six properly arranged reactions. Example: a slab on three vertical legs under a vertical load is determinate (three equations $\sum F_z$, $\sum M_x$, $\sum M_y$), whereas a table with four legs is indeterminate to the first degree, which is why a four-legged table wobbles on an uneven floor.

**Equilibrium and stability.** Equilibrium can be **stable** (after a small displacement the body returns), **unstable** (the displacement grows) or **neutral**. For a body on a surface the criterion is the position of the centre of gravity: tipping occurs when the line of action of the resultant of the weight and the external forces falls outside the base of support. We express the safety against overturning as the ratio of the stabilising moment to the overturning moment about the tipping edge.

## Preveri se

? Which support does not belong in the group, given what it can carry?
- roller support
~ It carries only one force, like a link; a pinned support does not carry a moment either. It does not stand out.
- pinned support
~ It does have two reactions, but like the others it cannot carry a moment.
+ fixed support
- link
~ A link transmits only a force along its own direction, not a moment. It does not stand out in this respect.
> Only a fixed support prevents rotation and therefore provides a reaction moment. All the other supports provide only forces.

? A simply supported beam with a span of $8.0\,\mathrm{m}$ carries a force $12\,\mathrm{kN}$ at a distance $2.0\,\mathrm{m}$ from the support $A$. What is the reaction at $A$?
- $3.0\,\mathrm{kN}$
~ That is the reaction at $B$. The closer support carries more: $A_y = F\,b/l$ with $b = 6.0\,\mathrm{m}$.
- $6.0\,\mathrm{kN}$
~ Half of the load is correct only when the force is in the middle.
+ $9.0\,\mathrm{kN}$
> $A_y = F\,b/l = 12 \cdot 6.0/8.0\,\mathrm{kN} = 9.0\,\mathrm{kN}$, $B = 3.0\,\mathrm{kN}$; together $12\,\mathrm{kN}$.

? You hang a load from the middle of a cantilever, then move it to the free end, twice as far from the wall. What happens to the reactions of the fixed support?
+ The vertical reaction stays the same, the fixing moment doubles.
- Both reactions double.
~ The vertical reaction balances the weight, which has not changed. Only the lever arm doubles, and the moment with it.
- The vertical reaction halves, the moment stays the same.
~ The moment is $F\,a$; it grows with a larger lever arm. The sum of the vertical forces requires $A_y = F$ regardless of the position.
> From $\sum F_y = 0$ we get $A_y = F$ independently of the position, and from $\sum M_A = 0$ we get $M_A = F\,a$, which doubles when the lever arm is doubled.

? A solution for a simply supported beam ($l = 6.0\,\mathrm{m}$, force $9.0\,\mathrm{kN}$ at $x = 2.0\,\mathrm{m}$ from $A$). Which step is wrong? (1) $A_x = 0$. (2) $\sum M_A = 0$: $6.0\,B = 9.0 \cdot 2.0$, $B = 3.0\,\mathrm{kN}$. (3) $\sum M_B = 0$: $6.0\,A_y = 9.0 \cdot 2.0$, $A_y = 3.0\,\mathrm{kN}$.
- step 1
~ There are no horizontal forces, so $A_x = 0$ is correct.
- step 2
~ The lever arm of the force about $A$ is indeed $2.0\,\mathrm{m}$, so $B = 3.0\,\mathrm{kN}$ is correct.
+ step 3
> About $B$ the lever arm of the force is $6.0 - 2.0 = 4.0\,\mathrm{m}$, not $2.0\,\mathrm{m}$. Correct: $A_y = 9.0 \cdot 4.0/6.0 = 6.0\,\mathrm{kN}$; the check $6.0 + 3.0 = 9.0\,\mathrm{kN}$ would have revealed the mistake immediately.

? A plank $3.0\,\mathrm{m}$ long is laid across a drainage ditch and rests freely on both edges. A worker with a weight of $800\,\mathrm{N}$ stands $1.0\,\mathrm{m}$ from the left edge. With what force does the plank press on the left edge (neglect the weight of the plank)?
- $400\,\mathrm{N}$
~ Half is correct only if the worker stands in the middle.
- $267\,\mathrm{N}$
~ That is the force on the right edge, which is further away: $800 \cdot 1.0/3.0$.
+ approximately $533\,\mathrm{N}$
> Moments about the right edge: $3.0\,A = 800 \cdot 2.0$, so $A \approx 533\,\mathrm{N}$. This leaves $267\,\mathrm{N}$ on the right edge.

:::simboli
\vec{F}_i | the i-th external force | | N
\vec{M}_{O,i} | the moment of the i-th force about O | | N\,m
F_{ix} | the $x$-component of the i-th force | | N
F_{iy} | the $y$-component of the i-th force | | N
M_{A,i} | the moment of the i-th force about A | | N\,m
A_x, A_y | the reactions at the support A | | kN
A | the magnitude of the reaction at A | A = \sqrt{A_x^2 + A_y^2} | kN
B | the reaction at the support B | B = \frac{F\,a}{l} | kN | for a roller support a single force
M_A | the fixing moment | M_A = F\,a | kN\,m | cantilever
F | force (load) | | kN
l | the span of the beam (length of the cantilever) | | m
a | the distance of the load from A | | m
b | the distance of the load from B | b = l - a | m
q | uniformly distributed load | | kN/m
q_0 | the largest ordinate of the triangular load | | kN/m
F_q | the resultant of the distributed load | F_q = q\,l | kN
l_q | the length of the loaded section | | m
x_q | the position of the resultant of the load | | m
l_{AB} | the distance between the supports | | m
x_C | the position of the free end C | | m
F_C | the force at the point C | | kN
M | the couple on the beam | | kN\,m
H | the horizontal force of the water | | kN
e | the spacing of the bolt rows | | m
T | the tensile force in the upper row of bolts | T = \frac{M_A}{e} | kN
:::
