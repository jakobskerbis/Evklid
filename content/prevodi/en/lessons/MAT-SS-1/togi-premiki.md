---
izvirnik: 20a844625de8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In his *Elements*, the Greek mathematician Euclid proved that two triangles with two equal sides and an equal angle between them are congruent. He used a simple idea: in his mind he lifted one triangle, moved it and placed it on the other. If they cover each other, they are congruent.

Later mathematicians asked: what exactly does it mean “to move a shape without changing it”? In the 19th century Felix Klein proposed a new way of looking at this: geometry studies the properties that do not change under certain motions of the plane. Motions that preserve size and shape are called **rigid motions**.

When a shape in a computer game moves or turns, the program calculates the new coordinates of its vertices. A billiards player, in turn, uses a reflection to find the point on the edge of the table from which the ball bounces into the target.

## Razlaga

**1. A tempting idea.** Cut a scalene triangle out of paper and trace it onto a sheet. Next to it trace the triangle you get when you turn the paper over. It is tempting to think: “I can always cover one congruent triangle with the other just by pushing and turning it on the table.” Try it. It does not work! You can cover the second outline only when you turn the paper triangle over again. So congruent shapes can differ in one more thing. We call it orientation, and we get to it in point 7.

**2. Rigid motion.** A map of the plane assigns to each point $T$ a point $T'$, its **image**. The map is a **rigid motion** if it preserves distances: for any points $A$ and $B$ we have $|A'B'| = |AB|$. Because the lengths do not change, the angles do not change either. The image of a shape is therefore a shape congruent to it.

**3. Translation.** It is determined by a **directed line segment** $\overrightarrow{PQ}$ (we also call it a vector). Every point moves in the direction from $P$ to $Q$ by the length $|PQ|$. All the line segments $TT'$ are therefore parallel, equally long and in the same direction. In a coordinate system this is a shift by $p$ in the direction of the $x$-axis and by $q$ in the direction of the $y$-axis:

$$T(x, y) \mapsto T'(x + p, y + q)$$

:::premisli
Does a translation by a non-zero directed line segment leave any point in place? Why?
---
None. Every point moves by the same length $|PQ| > 0$, so none stays where it was. Rotations and reflections are different: they do have fixed points.
:::

**4. Reflection in a line (line symmetry).** It is determined by a line $s$, the **axis**. The image $T'$ lies on the other side of the axis, equally far from it. More precisely: the axis $s$ is the perpendicular bisector of the line segment $TT'$. Points on the axis stay in place. We reflect in the coordinate axes like this:

- in the $x$-axis: $(x, y) \mapsto (x, -y)$,
- in the $y$-axis: $(x, y) \mapsto (-x, y)$.

In the bisectors of the quadrants the coordinates swap places:

- in the line $y = x$ (the bisector of the first and third quadrants): $(x, y) \mapsto (y, x)$,
- in the line $y = -x$ (the bisector of the second and fourth quadrants): $(x, y) \mapsto (-y, -x)$.

Why? Take a point $P(t, t)$ on the line $y = x$. Its distances to $T(x, y)$ and to $T'(y, x)$ are calculated from the same two differences, $x - t$ and $y - t$, only in the opposite order. So every point of the line $y = x$ is equally far from $T$ and $T'$, which means that the line is the perpendicular bisector of the line segment $TT'$. In $y = -x$ you get the same as in $y = x$ and then also in $O$. Example: $T(4, 1)$ has the image $T_1(1, 4)$ in $y = x$, and the image $T_2(-1, -4)$ in $y = -x$.

:::risba graf
opis: The lines y = x and y = −x are dashed and cross at the origin. The point T(4, 1) has the image T₁(1, 4) under reflection in y = x, and the image T₂(−1, −4) under reflection in y = −x. The grey line segments TT₁ and TT₂ are perpendicular to the line in which we reflect, and this line bisects them.
x: -5 .. 5 | 1 | x
y: -5 .. 5 | 1 | y
enako: da
f: x | oranžna črtkano
f: -x | zelena črtkano
črta: 4; 1 -> 1; 4 | siva
črta: 4; 1 -> -1; -4 | siva
točka: 4; 1 | T | desno
točka: 1; 4 | T_1 | levo
točka: -1; -4 | T_2 | levo
napis: 4; 4,6 | y = x | levo | oranžna
napis: -4; 4,6 | y = −x | desno | zelena
podnapis: Reflection of the point T in the lines y = x and y = −x
:::

**5. Reflection in a point (point symmetry).** It is determined by a point $S$, the **centre**. The point $S$ is the midpoint of the line segment $TT'$. In the origin $O$ the signs of both coordinates change: $(x, y) \mapsto (-x, -y)$. In a point $S(x_S, y_S)$ you go from $T$ to $S$ and then the same distance again, so $x' = x_S + (x_S - x)$:

$$x' = 2x_S - x \qquad y' = 2y_S - y$$

:::risba graf
opis: Triangle ABC with vertices A(2, 1), B(5, 1) and C(2, 3) is in the first quadrant. Its image under reflection in the y-axis is the dashed triangle A'B'C' with vertices A'(−2, 1), B'(−5, 1), C'(−2, 3). Its image under reflection in the origin O is the triangle A''B''C'' with vertices A''(−2, −1), B''(−5, −1), C''(−2, −3). The dashed line segment CC' is horizontal and is bisected by the y-axis. The dashed line segment AA'' passes through O, which is its midpoint.
x: -6 .. 6 | 1 | x
y: -4 .. 4 | 1 | y
enako: da
lik: 2; 1 -> 5; 1 -> 2; 3 | modra
lik: -2; 1 -> -5; 1 -> -2; 3 | oranžna črtkano
lik: -2; -1 -> -5; -1 -> -2; -3 | zelena
črta: 2; 3 -> -2; 3 | siva črtkano
črta: 2; 1 -> -2; -1 | siva črtkano
točka: 0; 0 | O | pod desno
točka: 2; 1 | A | pod desno
točka: 5; 1 | B | pod
točka: 2; 3 | C | nad
točka: -2; 1 | A' | pod levo
točka: -5; 1 | B' | pod
točka: -2; 3 | C' | nad
točka: -2; -1 | A'' | nad desno
točka: -5; -1 | B'' | nad
točka: -2; -3 | C'' | pod
podnapis: Reflection in the y-axis (dashed) and reflection in the origin O
:::

:::premisli
A classmate claims: “Reflection in the origin is the same as reflection in the $x$-axis, because both go through $O$.” Predict the image of the point $T(2, 1)$ in each case and decide.
---
In $O$ you get $(-2, -1)$, in the $x$-axis you get $(2, -1)$. The images are different, so the motions are not the same. They also differ in orientation: reflection in an axis reverses it, reflection in $O$ does not (point 7).
:::

**6. Rotation.** It is determined by a centre $S$, an angle $\varphi$ and a direction. The **positive direction** is anticlockwise, the **negative** is clockwise. The image $T'$ is as far from $S$ as $T$ is, and the angle $TST'$ measures $\varphi$. The centre stays in place. Rotation by $90^\circ$ about the origin in the positive direction:

$$T(x, y) \mapsto T'(-y, x)$$

Check: $T(3, 1)$ from the first quadrant goes to $T'(-1, 3)$ in the second quadrant, so it really is anticlockwise. Applied twice in a row, this rotation gives $(-x, -y)$: reflection in a point is rotation by $180^\circ$.

**7. Orientation.** Go round the vertices of a triangle in the order $A \to B \to C$. If you go anticlockwise, the triangle has **positive orientation**, otherwise **negative**. In the drawing $ABC$ has positive orientation, $A'B'C'$ negative, $A''B''C''$ positive again.

Pushing on the table is a translation, turning is a rotation. Both **preserve** orientation. Turning the paper over is a reflection in a line, which **reverses** orientation.

- **translation**: determined by $\overrightarrow{PQ}$ or $(p, q)$; the image of a point is $(x + p, y + q)$; it preserves orientation.
- **reflection in a line**: determined by the axis $s$; in the $x$-axis the image is $(x, -y)$; it reverses orientation.
- **reflection in a point**: determined by the centre $S$; in $O$ the image is $(-x, -y)$; it preserves orientation.
- **rotation**: determined by $S$, $\varphi$ and the direction; for $90^\circ$ about $O$ the image is $(-y, x)$; it preserves orientation.

**8. Congruence.** Two shapes are congruent if one can be mapped onto the other by a rigid motion (or several in a row). The theorems SSS, SAS, ASA and SSA tell us when such a motion exists. Congruent triangles with the same orientation can be mapped by a translation or a rotation. With opposite orientation you also need a reflection in a line.

In the simulation below (“Reflection in a line and in a point, orientation”) choose “Vertical mirror line” and drag the point $A$ onto the axis. Notice that $A'$ then coincides with $A$. Then switch to “Point symmetry” and compare the directions in which you go round $ABC$ and $A'B'C'$.

## Rešeni primeri

### Example 1 (easier): moving a piece in a game

In a game on a grid there is a triangular ship with vertices $A(-4, 1)$, $B(-1, 1)$ and $C(-3, 3)$. The player gives the command “6 squares right and 2 squares down”. Where are the vertices after the move? Has the side $AB$ kept the same length?

**Podatki:** $A(-4, 1)$, $B(-1, 1)$, $C(-3, 3)$, shift by $p = 6$, $q = -2$
**Iščemo:** vertices $A'$, $B'$, $C'$ and the length $|A'B'|$

:::formula
$T(x, y) \mapsto T'(x + p, y + q)$
:::

**Rešitev:**

1. We add $6$ to the x-coordinate and $-2$ to the y-coordinate, because it goes right and down: $x_{A'} = -4 + 6 = 2$, $y_{A'} = 1 + (-2) = -1$, so $A'(2, -1)$.
2. The same for $B$: $-1 + 6 = 5$ and $1 - 2 = -1$, so $B'(5, -1)$.
3. For $C$: $-3 + 6 = 3$ and $3 - 2 = 1$, so $C'(3, 1)$.
4. The sides are horizontal, so we read the length from the x-coordinates: $|AB| = -1 - (-4) = 3$ and $|A'B'| = 5 - 2 = 3$.
5. Answer: the ship has vertices $A'(2, -1)$, $B'(5, -1)$, $C'(3, 1)$. The side is still $3$ units long, as it must be for a rigid motion.

### Example 2: rotating a tile

In a puzzle game the triangular tile $A(1, 1)$, $B(4, 1)$, $C(4, 3)$ rotates about the origin by $90^\circ$ in the positive direction when you press a key. Determine the vertices of the rotated tile and check whether the orientation has stayed the same.

**Podatki:** $A(1, 1)$, $B(4, 1)$, $C(4, 3)$, centre $O(0, 0)$, $\varphi = 90^\circ$, positive direction
**Iščemo:** $A'$, $B'$, $C'$ and the orientation of the triangle $A'B'C'$

:::formula
$T(x, y) \mapsto T'(-y, x)$
:::

**Rešitev:**

1. The new x-coordinate is the opposite of the old y-coordinate, the new y-coordinate is the old x-coordinate: $A(1, 1) \mapsto A'(-1, 1)$.
2. $B(4, 1) \mapsto B'(-1, 4)$ and $C(4, 3) \mapsto C'(-3, 4)$.
3. Checking the right angle: at $B$ the side $AB$ is horizontal and $BC$ is vertical. At $B'$, $A'B'$ is vertical and $B'C'$ is horizontal, so the angle is still a right angle.
4. Orientation: for $ABC$ we go right, then up, so anticlockwise. For $A'B'C'$ we go up, then left, again anticlockwise.
5. Answer: $A'(-1, 1)$, $B'(-1, 4)$, $C'(-3, 4)$. The orientation has stayed positive, as in every rotation.

:::risba graf
opis: Triangle ABC with vertices A(1, 1), B(4, 1), C(4, 3) and its image A'B'C' with vertices A'(−1, 1), B'(−1, 4), C'(−3, 4) after a rotation by 90 degrees about the origin O. The dashed line segments OB and OB' are equally long and form a right angle.
x: -4 .. 5 | 1 | x
y: -1 .. 5 | 1 | y
enako: da
lik: 1; 1 -> 4; 1 -> 4; 3 | modra
lik: -1; 1 -> -1; 4 -> -3; 4 | oranžna črtkano
črta: 0; 0 -> 4; 1 | siva črtkano
črta: 0; 0 -> -1; 4 | siva črtkano
pravikot: 0; 0 | 4; 1 | -1; 4
točka: 1; 1 | A | nad
točka: 4; 1 | B | pod
točka: 4; 3 | C | nad
točka: -1; 1 | A' | pod levo
točka: -1; 4 | B' | nad desno
točka: -3; 4 | C' | nad levo
točka: 0; 0 | O | pod levo
:::

### Example 3 (harder): a bounce in billiards

The bottom edge of a billiard table lies on the $x$-axis; the unit is $1\,\mathrm{dm}$. The white ball is at $A(2, 3)$, the red ball at $B(8, 1)$. The player wants the white ball to bounce off the bottom edge and hit the red ball. In a bounce the angle of incidence equals the angle of reflection. At which point $R$ must the ball hit the edge, and how long is its path to the red ball?

**Podatki:** $A(2, 3)$, $B(8, 1)$, the edge is the $x$-axis, unit $1\,\mathrm{dm}$, the angle of incidence equals the angle of reflection
**Iščemo:** the point $R(x_R, 0)$ and the length of the path $|AR| + |RB|$

:::formula
Reflection in the $x$-axis: $B(x_B, y_B) \mapsto B'(x_B, -y_B)$; the point $R$ lies on the line segment $AB'$.
:::

**Rešitev:**

1. We reflect the red ball in the edge: $B'(8, -1)$. Reflection preserves distances, so $|RB'| = |RB|$ for every point $R$ on the edge.
2. Reflection also preserves angles: the angle between $RB'$ and the edge equals the angle of reflection, and so also the angle of incidence. The equal angles on opposite sides of the edge are vertically opposite angles, so $A$, $R$ and $B'$ lie on one line.
3. From $A$ to $B'$, $x$ increases by $6$, while $y$ decreases by $4$. On the way to the edge $y$ decreases by $3$, which is three quarters of the total drop. So $x$ increases by $\frac{3}{4} \cdot 6 = 4.5$ and $x_R = 2 + 4.5 = 6.5$.
4. Path: $|AR| + |RB| = |AR| + |RB'| = |AB'|$. By Pythagoras' theorem with shorter sides $6$ and $4$ we have $|AB'| = \sqrt{6^2 + 4^2} = \sqrt{52} \approx 7.21$.
5. Answer: the ball must hit the edge at the point $R(6.5, 0)$, and it travels about $7.2\,\mathrm{dm}$ to the red ball.

:::risba skica
opis: A billiard table from x = 0 to x = 10 and from y = 0 to y = 4. The white ball A(2, 3) and the red ball B(8, 1). The path goes from A to the point R(6.5, 0) on the bottom edge and from there to B. Below the edge is the mirror image B'(8, −1); the dashed continuation of the path from R goes straight to B', so A, R and B' lie on one line.
območje: -0,5; -2 .. 10,5; 4,5
enota: 28
mreža: da
pravokotnik: 0; 0 .. 10; 4 | siva
črta: 2; 3 -> 6,5; 0 -> 8; 1 | modra debelo
črta: 6,5; 0 -> 8; -1 | modra črtkano
črta: 8; 1 -> 8; -1 | siva črtkano
točka: 2; 3 | A | nad
točka: 8; 1 | B | nad desno
točka: 8; -1 | B' | desno
točka: 6,5; 0 | R | pod levo
napis: 0,2; -0,6 | bottom edge (x-axis) | desno | siva
:::

### Example 4: your turn

On a game map there is treasure at the point $Z(3, -5)$. A riddle says: “Reflect it in the $y$-axis, then also in the $x$-axis.” Where is the treasure? With which single rigid motion would you get it directly?

**Podatki:** $Z(3, -5)$, first reflection in the $y$-axis, then in the $x$-axis
**Iščemo:** the final position $Z_2$ and one motion that maps $Z$ to $Z_2$

:::formula
In the $y$-axis: $(x, y) \mapsto (-x, y)$; in the $x$-axis: $(x, y) \mapsto (x, -y)$
:::

**Rešitev:**

1. In the $y$-axis the sign of the x-coordinate changes: $Z_1(-3, -5)$.
2. In the $x$-axis the sign of the y-coordinate of the point $Z_1$ changes.
3. Calculate it yourself and compare $Z_2$ with $Z$, then check:

:::premisli
Where is $Z_2$ and which single motion gives the same result?
---
$Z_2(-3, 5)$. Compared with $Z(3, -5)$ both coordinates are opposite: $(x, y) \mapsto (-x, -y)$. This is a reflection in the origin (a rotation by $180^\circ$). It agrees with the orientation too: reversed twice, it is preserved again.
:::

## Pogoste napake

- **You confuse reflection in a point with reflection in a line.** A student reflects $T(2, 1)$ in $O$ and gets $(2, -1)$. That is a reflection in the $x$-axis. In a point *both* coordinates change: $(-2, -1)$.
- **Wrong direction of rotation.** The rule $(x, y) \mapsto (y, -x)$ rotates by $90^\circ$ clockwise, which is the negative direction. The positive direction is the opposite: $(x, y) \mapsto (-y, x)$. Check it on the point $(1, 0)$, which must go to $(0, 1)$.
- **“Point symmetry reverses orientation, because it is a reflection.”** Reflection in a point is a rotation by $180^\circ$, so it preserves orientation. Only reflection in a line reverses it.
- **The sign when reflecting in a point $S \ne O$.** Put a negative $y$ into $y' = 2y_S - y$ with brackets, otherwise you get the wrong sign.
- **“After two reflections the orientation is reversed.”** Each reflection in a line reverses it once, and reversed twice it is the original again.

## Povzetek

- A **rigid motion** preserves distances and angles; the image of a shape is a shape congruent to it.

**Translation** by $(p, q)$:

$$(x, y) \mapsto (x + p, y + q)$$

- In a non-zero translation ($p$ and $q$ are not both $0$) no point stays in place.

- **Reflection in a line**: the axis is the perpendicular bisector of the line segment $TT'$.
- **Reflection in a point** $S$: $S$ is the midpoint of $TT'$; it is a rotation by $180^\circ$.
- **Rotation** about $S$ by an angle $\varphi$; the positive direction is anticlockwise.

| reflection in | image of $(x, y)$ |
|:-:|:-:|
| the $x$-axis | $(x, -y)$ |
| the $y$-axis | $(-x, y)$ |
| $y = x$ | $(y, x)$ |
| $y = -x$ | $(-y, -x)$ |
| the point $O$ | $(-x, -y)$ |

- **Rotation** by $90^\circ$ about $O$: $(x, y) \mapsto (-y, x)$.

- Reflection in a line reverses the orientation of a triangle; translation, rotation and reflection in a point preserve it.
- Two shapes are **congruent** if one can be mapped onto the other by rigid motions.

## Ponovitev

**Formule**
- translation by $(p, q)$: $(x, y) \mapsto (x + p, y + q)$ (learn by heart)
- in the $x$-axis: $(x, -y)$; in the $y$-axis: $(-x, y)$ (learn by heart)
- in $O$: $(-x, -y)$, which is a rotation by $180^\circ$ (learn by heart)
- in the point $S$: $x' = 2x_S - x$, $y' = 2y_S - y$ (learn by heart)
- rotation by $90^\circ$ about $O$: $(x, y) \mapsto (-y, x)$ (learn by heart)

**Postopek**
1. Identify the type of motion: translation, reflection in a line or a point, rotation.
2. Choose the rule for the coordinates.
3. Map each vertex separately.
4. Check on a point: in a rotation by $90^\circ$, $(1, 0)$ goes to $(0, 1)$.
5. For orientation count the reflections in a line: each one reverses it.

**Pazi na**
- In a point both coordinates change: $T(2, 1) \mapsto (-2, -1)$.
- The positive direction of rotation is anticlockwise: $(x, y) \mapsto (-y, x)$.
- Reflection in a point is a rotation by $180^\circ$, so it preserves orientation.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

Under reflection in the point $S$ the point $A(-3, 5)$ is mapped to the point $A'(7, -1)$. Determine the centre $S$ and the image of the point $B(2, 4)$ under the same reflection.

**Rešitev:**

1. The centre $S$ is the midpoint of the line segment $AA'$: $x_S = \dfrac{-3 + 7}{2} = 2$, $y_S = \dfrac{5 + (-1)}{2} = 2$, so $S(2, 2)$.
2. For the image of the point $B$ we have $x' = 2x_S - x$ and $y' = 2y_S - y$.
3. $x' = 2 \cdot 2 - 2 = 2$ and $y' = 2 \cdot 2 - 4 = 0$.
4. Answer: $S(2, 2)$, the image of the point $B$ is $B'(2, 0)$.

**Točkovanje:** 1 mark for the centre $S(2, 2)$, 1 mark for the rule $x' = 2x_S - x$, $y' = 2y_S - y$ (or equivalent reasoning), 1 mark for $B'(2, 0)$.

### Task 2: shorter structured question, 6 marks, Paper 1 (no calculator)

Triangle $ABC$ has vertices $A(2, 1)$, $B(5, 2)$ and $C(3, 4)$.

a) Rotate the triangle $ABC$ about the origin by $90^\circ$ in the positive direction. Write down the vertices of the image $A'B'C'$. (2 marks)
b) Reflect the triangle $A'B'C'$ in the $y$-axis. Write down the vertices of the image $A''B''C''$. (2 marks)
c) Write down the rule that maps a point $T(x, y)$ directly to its final image $T''$. Explain whether the triangle $A''B''C''$ could be obtained from the triangle $ABC$ by translations and rotations alone. (2 marks)

**Rešitev:**

1. a) For a rotation by $90^\circ$ in the positive direction we have $(x, y) \mapsto (-y, x)$.
2. a) $A'(-1, 2)$, $B'(-2, 5)$, $C'(-4, 3)$.
3. b) For a reflection in the $y$-axis we have $(x, y) \mapsto (-x, y)$, so $A''(1, 2)$, $B''(2, 5)$, $C''(4, 3)$.
4. c) One after the other: $(x, y) \mapsto (-y, x) \mapsto (y, x)$. The rule is $T(x, y) \mapsto T''(y, x)$: the coordinates swap places.
5. c) Going round $A \to B \to C$ is anticlockwise, so $ABC$ is positively oriented. Going round $A'' \to B'' \to C''$ is clockwise, so $A''B''C''$ is negatively oriented. (From $A$ to $B$ we go right and slightly up, and at $B$ we turn left and up towards $C$; from $A''$ to $B''$ we go up, and at $B''$ we turn right and down towards $C''$.)
6. c) Translations and rotations preserve orientation, so with them alone we cannot obtain the triangle $A''B''C''$ from $ABC$. The reflection in the $y$-axis reversed the orientation; such an image requires a reflection in a line.
7. Answer: $A'(-1, 2)$, $B'(-2, 5)$, $C'(-4, 3)$; $A''(1, 2)$, $B''(2, 5)$, $C''(4, 3)$; the rule $(x, y) \mapsto (y, x)$; with translations and rotations alone we cannot obtain the triangle $A''B''C''$, because it has the opposite orientation to $ABC$.

**Točkovanje:** a) 1 mark for the rule $(x, y) \mapsto (-y, x)$, 1 mark for all three vertices $A'$, $B'$, $C'$; b) 1 mark for the rule $(x, y) \mapsto (-x, y)$, 1 mark for all three vertices $A''$, $B''$, $C''$; c) 1 mark for the rule $(x, y) \mapsto (y, x)$, 1 mark for the explanation using orientation.

### Oral question 1

:::premisli
What is a rigid motion and which properties of shapes does it preserve?
---
A rigid motion is a map of the plane that preserves distances: for any points $A$ and $B$ we have $|A'B'| = |AB|$. Because lengths are preserved, angles are preserved too, so the image of a shape is a shape congruent to it. The basic rigid motions are translation, reflection in a line, reflection in a point and rotation, and any sequence of them is also a rigid motion. Of the basic motions, only reflection in a line reverses the orientation of a triangle; the others preserve it.
:::

### Oral question 2

:::premisli
Derive the coordinates of the image of a point $T(x, y)$ under reflection in a point $S(x_S, y_S)$.
---
Under reflection in the point $S$, $S$ is the midpoint of the line segment $TT'$. By the midpoint formula we have $x_S = \dfrac{x + x'}{2}$ and $y_S = \dfrac{y + y'}{2}$. We multiply the equations by $2$ and express $x' = 2x_S - x$ and $y' = 2y_S - y$. For a centre at the origin we get the image $T'(-x, -y)$.
:::

### Oral question 3

:::premisli
Explain why reflection in a point is the same as rotation by $180^\circ$ and why it therefore preserves orientation.
---
In a rotation about $S$ by $180^\circ$ the image $T'$ is as far from $S$ as $T$ is, and the angle $TST'$ is a straight angle. So the points $T$, $S$ and $T'$ lie on the same line, and $S$ is the midpoint of the line segment $TT'$. This is exactly the description of reflection in the point $S$, so the maps are the same. A rotation preserves orientation, so reflection in a point preserves it too.
:::

## Drugače: Kot zgodba

After winter training Tjaša ran home across a snow-covered playground. In the morning she noticed her footprints: left print, right, left, right.

All the left prints are alike. Each one is just the previous one *moved* forwards, so she could push one onto another. The left and right prints are congruent, because the shoes are the same size. And yet she cannot cover the left print with the right one if she only pushes and turns it on the snow. A left shoe does not fit the right foot, however she turns it.

The right print is the left one reflected in the line along which she ran, and also moved forwards. Reflection reverses orientation; translation and rotation cannot.

## Drugače: Korak za korakom s številkami

Take the point $T(3, 1)$ and map it in several ways:

| Motion | Rule | Image of $T(3, 1)$ |
|---|---|---|
| translation by $(-4, 2)$ | $(x - 4, y + 2)$ | $(-1, 3)$ |
| reflection in the $x$-axis | $(x, -y)$ | $(3, -1)$ |
| reflection in the $y$-axis | $(-x, y)$ | $(-3, 1)$ |
| reflection in $O$ | $(-x, -y)$ | $(-3, -1)$ |
| rotation by $90^\circ$ about $O$ | $(-y, x)$ | $(-1, 3)$ |
| reflection in $S(1, 2)$ | $(2 - x, 4 - y)$ | $(-1, 3)$ |

1. Notice: three different motions send $T$ to the same point $(-1, 3)$. One point and its image do not determine a motion.
2. So take the point $U(5, 1)$ as well. For the translation by $(-4, 2)$ we have $U' = (1, 3)$, for the rotation $U' = (-1, 5)$, for the reflection in $S$ we have $U' = (-3, 3)$. Now the images are different.
3. Check that distance is preserved: $|TU| = 5 - 3 = 2$. For the rotation $|T'U'| = 5 - 3 = 2$, for the translation $1 - (-1) = 2$, for the reflection in $S$ we have $-1 - (-3) = 2$.

## Preveri se

? Triangles 1, 2 and 3 are the images of triangle $ABC$ under three rigid motions. Which one can you not get by pushing and turning?
:::risba graf
opis: Triangle ABC with vertices A(1, 2), B(4, 2), C(1, 4). Triangle 1 has vertices A₁(−2, 1), B₁(−2, 4), C₁(−4, 1). Triangle 2 has vertices A₂(1, −2), B₂(4, −2), C₂(1, −4). Triangle 3 has vertices A₃(−1, −2), B₃(−4, −2), C₃(−1, −4).
x: -5 .. 5 | 1 | x
y: -5 .. 5 | 1 | y
enako: da
lik: 1; 2 -> 4; 2 -> 1; 4 | modra
lik: -2; 1 -> -2; 4 -> -4; 1 | siva
lik: 1; -2 -> 4; -2 -> 1; -4 | siva
lik: -1; -2 -> -4; -2 -> -1; -4 | siva
točka: 1; 2 | A | pod
točka: 4; 2 | B | pod
točka: 1; 4 | C | nad
točka: -2; 1 | A_1 | pod desno
točka: -2; 4 | B_1 | nad
točka: -4; 1 | C_1 | pod
točka: 1; -2 | A_2 | nad
točka: 4; -2 | B_2 | nad
točka: 1; -4 | C_2 | pod
točka: -1; -2 | A_3 | nad
točka: -4; -2 | B_3 | nad
točka: -1; -4 | C_3 | pod
:::
- Triangle 1, because it is rotated and therefore not congruent to $ABC$.
~ A rotation is a rigid motion: sides and angles stay the same. Going round $A_1 \to B_1 \to C_1$ is anticlockwise, as for $ABC$.
+ Triangle 2, because it has reversed orientation.
- Triangle 3, because the reflection in a point reversed the orientation.
~ Reflection in a point is a rotation by $180^\circ$ and preserves orientation. Going round $A_3 \to B_3 \to C_3$ is anticlockwise.
- None, because all three are congruent to $ABC$.
~ They are indeed all congruent, but they differ in orientation: there is exactly one that you cannot get by pushing and turning.
> Going round $A_2 \to B_2 \to C_2$ is clockwise, whereas for $ABC$, triangle 1 and triangle 3 it is anticlockwise. Triangle 2 is the mirror image in the $x$-axis.

? We reflect a triangle in the line $p$, then reflect the resulting image in the line $q$. What is true of the orientation of the final image, and why?
- It is reversed, because we reflected the triangle.
~ You forgot to count: we reflected twice, and each reflection reverses the orientation.
+ It is the same as for the original triangle, because each reflection reversed it once.
- It cannot be said until we know the positions of the lines $p$ and $q$.
~ The position of the lines affects where the image is, but not its orientation: two reversals always give the original.
- It is reversed, because $p$ and $q$ are different lines.
~ It does not matter that the lines are different. Only the number of times we reverse the orientation counts.
> Each reflection in a line reverses the orientation; reversed twice, it is the original again. So you could also get the final image by a translation or a rotation.

? (no calculator) We rotate the point $T(-3, 4)$ about the origin by $90^\circ$ in the positive direction. What is the x-coordinate of the image $T'$?
= -4 | 0
~ 4 | This is a clockwise rotation: $(y, -x) = (4, 3)$. The positive direction is the opposite.
~ 3 | This is a reflection in the origin $(3, -4)$, a rotation by $180^\circ$, not by $90^\circ$.
~ -3 | The x-coordinate is not preserved in a rotation: the new x-coordinate is the opposite of the old y-coordinate.
> $(x, y) \mapsto (-y, x)$ gives $T'(-4, -3)$. We moved from the second quadrant to the third, so anticlockwise.

? (no calculator) We reflect the point $T(2, -5)$ in the line $y = -x$. What is the y-coordinate of the image $T'$?
= -2 | 0
~ 2 | This is a reflection in the line $y = x$: $(y, x) = (-5, 2)$. In $y = -x$ the coordinates swap places and both change sign.
~ 5 | This is a reflection in the origin: $(-x, -y) = (-2, 5)$. The coordinates must also swap places.
~ -5 | The y-coordinate is not preserved; you would get $(-2, -5)$ by reflecting in the $y$-axis.
> $(x, y) \mapsto (-y, -x)$ gives $T'(5, -2)$. Check: the midpoint of the line segment $TT'$ is $(3.5, -3.5)$, and it lies on the line $y = -x$.

? Nina reflects the point $A(3, -2)$ in the point $S(1, 1)$. She wrote:
| Step | Nina's working |
|---|---|
| 1 | $S$ is the midpoint of $AA'$. |
| 2 | $x' = 2 \cdot 1 - 3 = -1$ |
| 3 | $y' = 2 \cdot 1 - 2 = 0$ |
| 4 | $A'(-1, 0)$ |
Find the wrong step, correct it and enter only the correct y-coordinate $y'$.
= 4 | 0
~ 0 | This is Nina's result. In step 3 she lost the brackets: she must subtract $-2$, not $2$.
~ -4 | The subtraction is in the wrong order: $y - 2y_S = -2 - 2 = -4$. Correct is $y' = 2y_S - y = 2 \cdot 1 - (-2) = 4$.
~ 2 | This is only the opposite y-coordinate, as in a reflection in the $x$-axis. The centre is not $O$, so $y' = 2y_S - y$ applies.
> The mistake is in step 3: $y' = 2y_S - y = 2 \cdot 1 - (-2) = 4$. The correct image is $A'(-1, 4)$.

? Put in order the steps for rotating a point $T$ about a centre $S$ by an angle $\varphi$ in the positive direction with a ruler, protractor and compasses.
1. Draw the ray from $S$ through $T$.
2. At $S$, measure off the angle $\varphi$ anticlockwise from the ray $ST$.
3. With the point of the compasses at $S$, transfer the distance $|ST|$ to the other arm of the angle.
4. Label the intersection of the arc and the arm $T'$.
> First you need the ray $ST$, then the angle next to it. You transfer the distance to the other arm because rotation preserves the distance from the centre.

<<RACUN
vrednost: -4+6 | 2
vrednost: 1+(-2) | -1
vrednost: -1+6 | 5
vrednost: -3+6 | 3
vrednost: 3-2 | 1
vrednost: -1-(-4) | 3
vrednost: 3/4*6 | 4.5
vrednost: 2+4.5 | 6.5
vrednost: sqrt(6^2+4^2) | 7.21
vrednost: 2*1-3 | -1
vrednost: 2*1-(-2) | 4
vrednost: 2*2-1 | 3
vrednost: -1-(-3) | 2
vrednost: (-3+7)/2 | 2
vrednost: (5+(-1))/2 | 2
vrednost: 2*2-2 | 2
vrednost: 2*2-4 | 0
vrednost: (2+5)/2 | 3.5
vrednost: (-5-2)/2 | -3.5
>>

:::simboli
T | point (original) | | 
T' | image of the point $T$ | | 
x, y | coordinates of the point $T$ | | 
x', y' | coordinates of the image $T'$ | | 
T'' | image of the point $T$ after two successive motions | | 
p | shift in the direction of the $x$-axis | | 
q | shift in the direction of the $y$-axis | | 
x_S, y_S | coordinates of the centre $S$ | | 
B' | image of the point $B$ (in Example 3 the red ball reflected in the edge) | | 
x_B, y_B | coordinates of the point $B$ | | 
A, B | points, vertices of a triangle (in Example 3 the white and red balls) | | 
R | point of the bounce on the edge of the table | | 
\varphi | angle of rotation | | 
:::
