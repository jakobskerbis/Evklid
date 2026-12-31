---
izvirnik: 174aec0d1f09
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Stand in the corner of a classroom. The floor is a plane, the two walls are planes, and the edge between the walls is a line. The beam of a laser pointer is a line that hits a wall at one point. The questions are concrete: where does the beam hit the wall, at what angle, how far is the ceiling light from the floor, and do two straight cables under the ceiling touch?

In the plane you already know the line $ax + by = c$. In space, however, the same form with one more variable, $ax + by + cz = d$, describes not a line but a **plane**. For a line we need a different description. With vectors, the dot product and the cross product we will solve all these problems by one common recipe. You will meet the same geometry later in systems of linear equations: every equation in three unknowns is one plane.

## Razlaga

**1. The line.** A line is determined by a point $A$ on it and a **direction vector** $\vec e \ne \vec 0$, which points along the line. You reach a point $T$ by starting at $A$ and going $t$ times along $\vec e$. The position vectors of the points on the line are

$$\vec r = \vec r_A + t\,\vec e, \qquad t \in \mathbb{R}.$$

This is the **parametric equation**. In components, with $A(x_0, y_0, z_0)$ and $\vec e = (e_1, e_2, e_3)$:

$$x = x_0 + t e_1,\quad y = y_0 + t e_2,\quad z = z_0 + t e_3.$$

If we express $t$ from all three, we get the **canonical (symmetric) equation** $\dfrac{x - x_0}{e_1} = \dfrac{y - y_0}{e_2} = \dfrac{z - z_0}{e_3}$. If some component is $e_i = 0$, the corresponding coordinate stays constant. Example: the line through $A(1, 2, 3)$ with direction $(2, -1, 4)$ has the canonical equation $\frac{x - 1}{2} = \frac{y - 2}{-1} = \frac{z - 3}{4}$.

**2. The plane.** A plane is determined by a point $A$ and a **normal** $\vec n = (a, b, c) \ne \vec 0$, a vector perpendicular to the plane. A point $T$ lies in the plane if and only if $\overrightarrow{AT}$ is perpendicular to $\vec n$, that is, $\vec n \cdot (\vec r - \vec r_A) = 0$. Written out:

$$ax + by + cz = d, \qquad d = \vec n \cdot \vec r_A.$$

This is the **general equation of a plane**. The coefficients of $x$, $y$, $z$ are the normal, which you can simply read off. You get the plane through three non-collinear points $A$, $B$, $C$ with the normal $\vec n = \overrightarrow{AB} \times \overrightarrow{AC}$, because the cross product is perpendicular to both vectors in the plane. You can also write a plane parametrically, $\vec r = \vec r_A + s\,\vec u + t\,\vec v$, where $\vec u$, $\vec v$ are linearly independent vectors in the plane.

:::premisli
What does the equation $z = 0$ describe in space? And what about the equation $x = 2$? Predict with the help of the corner of the classroom.
---
$z = 0$ is the floor (the $xy$ plane); its normal $(0, 0, 1)$ points vertically. $x = 2$ is a plane with normal $(1, 0, 0)$, parallel to the wall $x = 0$ and at a distance of $2$ from it. In space one linear equation removes only one of three degrees of freedom, so two remain: a plane.
:::

**3. Relative position.** All decisions go through two questions: are the direction vectors (or normals) parallel, and do the objects have a common point?

*Two lines* $\vec r = \vec r_A + t\,\vec e_1$ and $\vec r = \vec r_B + s\,\vec e_2$:

| $\vec e_1 \parallel \vec e_2$? | common point? | position |
|---|---|---|
| yes | yes | coincident |
| yes | no | parallel |
| no | yes | intersecting |
| no | no | skew |

**Skew** lines are not parallel and do not intersect. They do not exist in the plane, but in space they are common: the edge of the floor along one wall and a vertical edge on the opposite side of the room. A quick test: non-parallel lines intersect if and only if $(\vec r_B - \vec r_A) \cdot (\vec e_1 \times \vec e_2) = 0$, that is, when $\overrightarrow{AB}$, $\vec e_1$, $\vec e_2$ lie in the same plane.

*A line and a plane* $ax + by + cz = d$: if $\vec e \cdot \vec n \ne 0$, the line intersects the plane at one point. Substitute $x, y, z$ from the parametric equation into the equation of the plane and solve for $t$. If $\vec e \cdot \vec n = 0$, the line is parallel to the plane. If $A$ lies in the plane, the whole line lies in it.

*Two planes* with normals $\vec n_1$, $\vec n_2$: if $\vec n_1 \parallel \vec n_2$, the planes are parallel or coincident. Otherwise they intersect in a line with direction vector $\vec n_1 \times \vec n_2$.

:::premisli
Can two planes in space intersect at a single point? Why?
---
No. If they have a common point $T$ and are not parallel, the vector $\vec n_1 \times \vec n_2$ is perpendicular to both normals, so it lies in both planes. The whole line through $T$ in this direction is common. The planes therefore intersect in a line or not at all (or they coincide).
:::

**4. Distances.** A distance is always the length of the shortest, perpendicular connection.

- *Point $T(x_1, y_1, z_1)$ to a plane:* substitute $T$ into the left-hand side and divide by the length of the normal:
$$\delta = \frac{|a x_1 + b y_1 + c z_1 - d|}{\sqrt{a^2 + b^2 + c^2}}.$$
- *Point $T$ to a line:* the parallelogram with sides $\overrightarrow{AT}$ and $\vec e$ has area $|\overrightarrow{AT} \times \vec e|$; its height above the base $|\vec e|$ is
$$\delta = \frac{|\overrightarrow{AT} \times \vec e|}{|\vec e|}.$$
- *Skew lines:* the parallelepiped with edges $\overrightarrow{AB}$, $\vec e_1$, $\vec e_2$ has volume $|\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2)|$; its height is
$$\delta = \frac{|\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2)|}{|\vec e_1 \times \vec e_2|}.$$
- *Parallel planes, or a line parallel to a plane:* take one point and calculate its distance from the other object.

**5. Angles.** The angle $\varphi$ is always between $0^\circ$ and $90^\circ$, so we write an absolute value in the numerator.

- Between two lines: $\cos\varphi = \dfrac{|\vec e_1 \cdot \vec e_2|}{|\vec e_1|\,|\vec e_2|}$.
- Between two planes: the same, with the normals $\vec n_1$, $\vec n_2$.
- Between a line and a plane: the normal is perpendicular to the plane, so the angle between $\vec e$ and $\vec n$ and the required angle add up to $90^\circ$. Hence $\sin\varphi = \dfrac{|\vec e \cdot \vec n|}{|\vec e|\,|\vec n|}$.

## Rešeni primeri

### Example 1 (easier): the plane through three points

Write the equation of the plane through the points $A(1, 0, 0)$, $B(0, 2, 0)$ and $C(0, 0, 3)$.

**Podatki:** $A(1, 0, 0)$, $B(0, 2, 0)$, $C(0, 0, 3)$
**Iščemo:** the equation of the plane $ax + by + cz = d$

:::formula
$\vec n = \overrightarrow{AB} \times \overrightarrow{AC}$, then $d = \vec n \cdot \vec r_A$
:::

**Rešitev:**

1. Vectors in the plane: $\overrightarrow{AB} = (-1, 2, 0)$, $\overrightarrow{AC} = (-1, 0, 3)$.
2. Normal: $\vec n = \big(2 \cdot 3 - 0 \cdot 0,\ 0 \cdot (-1) - (-1) \cdot 3,\ (-1) \cdot 0 - 2 \cdot (-1)\big) = (6, 3, 2)$.
3. $d = \vec n \cdot \vec r_A = 6 \cdot 1 + 3 \cdot 0 + 2 \cdot 0 = 6$.
4. Check with $B$ and $C$: $3 \cdot 2 = 6$ and $2 \cdot 3 = 6$, so both points satisfy the equation.
5. Answer: the plane has the equation $6x + 3y + 2z = 6$.

### Example 2: where and at what angle the beam hits the wall

A laser beam starts at the point $P(1, 0, -1)$ in the direction $\vec e = (2, 1, 2)$. The wall lies in the plane $\Sigma\colon x + 2y + 2z = 15$. Where does the beam hit the wall, and at what angle?

**Podatki:** $P(1, 0, -1)$, $\vec e = (2, 1, 2)$, $\Sigma\colon x + 2y + 2z = 15$, so $\vec n = (1, 2, 2)$
**Iščemo:** the point of intersection $Q$ and the angle $\varphi$ between the line and the plane

:::formula
Line: $x = 1 + 2t$, $y = t$, $z = -1 + 2t$; substitute into $\Sigma$. Angle: $\sin\varphi = \dfrac{|\vec e \cdot \vec n|}{|\vec e|\,|\vec n|}$.
:::

**Rešitev:**

1. First, $\vec e \cdot \vec n = 2 + 2 + 4 = 8 \ne 0$, so the beam really does intersect the wall.
2. Substitute: $(1 + 2t) + 2t + 2(-1 + 2t) = 15$, so $-1 + 8t = 15$ and $t = 2$.
3. Point of intersection: $Q = (1 + 4,\ 0 + 2,\ -1 + 4) = (5, 2, 3)$. Check: $5 + 4 + 6 = 15$.
4. Lengths: $|\vec e| = \sqrt{4 + 1 + 4} = 3$, $|\vec n| = \sqrt{1 + 4 + 4} = 3$.
5. $\sin\varphi = \dfrac{8}{3 \cdot 3} = \dfrac{8}{9}$, so $\varphi \approx 62.7^\circ$. We use the sine because $\vec n$ is perpendicular to the wall.
6. Answer: the beam hits the wall at the point $Q(5, 2, 3)$ at an angle of approximately $62.7^\circ$.

### Example 3 (harder): do the cables touch?

Two straight cables run under the ceiling of a hall. The first passes through $A(0, 0, 0)$ in the direction $\vec e_1 = (1, 1, 0)$, the second through $B(1, 0, 2)$ in the direction $\vec e_2 = (0, 1, 1)$. The coordinates are in metres. Do the cables touch? What is the shortest distance between them?

**Podatki:** $A(0, 0, 0)$, $\vec e_1 = (1, 1, 0)$, $B(1, 0, 2)$, $\vec e_2 = (0, 1, 1)$, unit $1\,\mathrm{m}$
**Iščemo:** the relative position of the lines and the distance $\delta$

:::formula
$$\delta = \frac{|\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2)|}{|\vec e_1 \times \vec e_2|}$$
:::

**Rešitev:**

1. The direction vectors are not parallel: every multiple of $(1, 1, 0)$ has third component $0$, but $(0, 1, 1)$ does not.
2. Cross product: $\vec e_1 \times \vec e_2 = (1 \cdot 1 - 0 \cdot 1,\ 0 \cdot 0 - 1 \cdot 1,\ 1 \cdot 1 - 1 \cdot 0) = (1, -1, 1)$.
3. $\overrightarrow{AB} = (1, 0, 2)$ and $\overrightarrow{AB} \cdot (1, -1, 1) = 1 - 0 + 2 = 3 \ne 0$. The lines are not in the same plane, so they are skew.
4. $|\vec e_1 \times \vec e_2| = \sqrt{1 + 1 + 1} = \sqrt{3}$.
5. $\delta = \dfrac{3}{\sqrt{3}} = \sqrt{3} \approx 1.73$.
6. Answer: the cables do not touch (they are skew), and the shortest distance between them is $\sqrt{3}\,\mathrm{m} \approx 1.73\,\mathrm{m}$.

### Example 4: your turn

The planes $\Sigma_1\colon 2x - y + 2z = 3$ and $\Sigma_2\colon 2x - y + 2z = 12$ bound a slab. What is the thickness of the slab, that is, the distance between the planes?

**Podatki:** $\Sigma_1\colon 2x - y + 2z = 3$, $\Sigma_2\colon 2x - y + 2z = 12$
**Iščemo:** the distance $\delta$ between the planes

:::formula
Take a point $T \in \Sigma_1$ and calculate $\delta = \dfrac{|2x_1 - y_1 + 2z_1 - 12|}{\sqrt{2^2 + 1^2 + 2^2}}$.
:::

**Rešitev:**

1. The normals are equal, $\vec n = (2, -1, 2)$, and the right-hand sides are different: the planes are parallel.
2. A point on $\Sigma_1$: set $x = z = 0$ to get $-y = 3$, so $T(0, -3, 0)$.
3. Length of the normal: $|\vec n| = \sqrt{4 + 1 + 4} = 3$.
4. Calculate the distance of the point $T$ from $\Sigma_2$ yourself.

:::premisli
What is the distance?
---
$\delta = \dfrac{|0 + 3 + 0 - 12|}{3} = \dfrac{9}{3} = 3$. The slab is $3$ units thick. A quicker way: when the normals are equal, $\delta = \frac{|d_2 - d_1|}{|\vec n|}$.
:::

## Pogoste napake

- **“$ax + by + cz = d$ is a line.”** A habit from the plane. In space one equation determines a plane. Correction: write a line parametrically or as the intersection of two planes (two equations).
- **“The direction vectors are not parallel, so the lines intersect.”** You conclude this because in the plane there is no other possibility. In space the lines can be skew. Correction: also check $\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$.
- **The angle between a line and a plane with the cosine.** The cosine between $\vec e$ and $\vec n$ gives the angle between the line and the **normal**, that is, $90^\circ - \varphi$. Correction: use $\sin\varphi$. For two lines or two planes, however, use the cosine.
- **A distance without dividing by $|\vec n|$.** You substitute the point into the equation, get $-3$ and think that the distance is $3$ or even $-3$. The value $ax_1 + by_1 + cz_1 - d$ is (up to sign) the distance for every point only if $|\vec n| = 1$. Correction: take the absolute value and divide by $\sqrt{a^2 + b^2 + c^2}$.
- **The same parameter for two lines.** When looking for the point of intersection, you write $\vec r_A + t\,\vec e_1 = \vec r_B + t\,\vec e_2$. This requires both to “arrive” at the point at the same $t$, which is not necessary. Correction: take different parameters $t$ and $s$.

## Povzetek

- Line: $\vec r = \vec r_A + t\,\vec e$ (parametric), canonical $\frac{x - x_0}{e_1} = \frac{y - y_0}{e_2} = \frac{z - z_0}{e_3}$.
- Plane: $ax + by + cz = d$ with normal $\vec n = (a, b, c)$; through three points $\vec n = \overrightarrow{AB} \times \overrightarrow{AC}$.
- Two lines: coincident, parallel, intersecting or skew; non-parallel lines intersect $\iff \overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$.
- A line and a plane: $\vec e \cdot \vec n \ne 0$ means they intersect (substitute and solve for $t$), otherwise the line is parallel to the plane or lies in it. Two planes: parallel, or a line of intersection with direction $\vec n_1 \times \vec n_2$.
- Distances: point to plane $\frac{|ax_1 + by_1 + cz_1 - d|}{|\vec n|}$, point to line $\frac{|\overrightarrow{AT} \times \vec e|}{|\vec e|}$, skew lines $\frac{|\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2)|}{|\vec e_1 \times \vec e_2|}$.
- Angles in $[0^\circ, 90^\circ]$: between two lines and between two planes $\cos$, between a line and a plane $\sin$.

## Za izpit

You must be able to state:
- the parametric and canonical equations of a line and the general equation of a plane $ax + by + cz = d$ with the meaning of the normal $\vec n = (a, b, c)$;
- all the relative positions of two lines, of a line and a plane, and of two planes, with the conditions on direction vectors, normals and common points;
- the criterion that non-parallel lines intersect if and only if $\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$, with justification;
- the formulas for the distance from a point to a plane, from a point to a line and between skew lines, with derivations via projection, the area of a parallelogram and the volume of a parallelepiped;
- the formulas for angles, and why the sine appears in the angle between a line and a plane.

### Task 1

The line $p$ passes through $A(1, 1, 0)$ in the direction $\vec e_1 = (1, 2, 3)$, and the line $q$ through $B(6, 3, -2)$ in the direction $\vec e_2 = (-1, 3, 2)$. (a) Determine the relative position of the lines. (b) Calculate the distance between them. (c) Find the points $P \in p$ and $Q \in q$ at which this distance is attained. (d) Write the equation of the plane that contains $p$ and is parallel to $q$.

**Rešitev:**

1. The direction vectors are not parallel: from the first component we would need $\vec e_2 = -\vec e_1 = (-1, -2, -3)$, which is not true.
2. Cross product: $\vec e_1 \times \vec e_2 = (2 \cdot 2 - 3 \cdot 3,\ 3 \cdot (-1) - 1 \cdot 2,\ 1 \cdot 3 - 2 \cdot (-1)) = (-5, -5, 5)$.
3. $\overrightarrow{AB} = (5, 2, -2)$ and $\overrightarrow{AB} \cdot (-5, -5, 5) = -25 - 10 - 10 = -45 \ne 0$. The lines are skew.
4. $|\vec e_1 \times \vec e_2| = \sqrt{25 + 25 + 25} = 5\sqrt{3}$, so $\delta = \dfrac{45}{5\sqrt{3}} = 3\sqrt{3} \approx 5.20$.
5. Points: $P = (1 + t,\ 1 + 2t,\ 3t)$, $Q = (6 - s,\ 3 + 3s,\ -2 + 2s)$. The vector $\overrightarrow{PQ} = (5 - s - t,\ 2 + 3s - 2t,\ -2 + 2s - 3t)$ must be perpendicular to $\vec e_1$ and to $\vec e_2$.
6. $\overrightarrow{PQ} \cdot \vec e_1 = 0$ gives $3 + 11s - 14t = 0$, and $\overrightarrow{PQ} \cdot \vec e_2 = 0$ gives $-3 + 14s - 11t = 0$.
7. The sum of the equations is $25s - 25t = 0$, so $s = t$. The first equation gives $3 - 3t = 0$, so $t = 1$ and $s = 1$.
8. $P = (2, 3, 3)$, $Q = (5, 6, 0)$. Check: $\overrightarrow{PQ} = (3, 3, -3)$ and $|\overrightarrow{PQ}| = \sqrt{9 + 9 + 9} = 3\sqrt{3}$, the same as in step 4.
9. The required plane contains the directions $\vec e_1$ and $\vec e_2$, so its normal is $\vec e_1 \times \vec e_2 = (-5, -5, 5)$ or, more simply, $\vec n = (1, 1, -1)$. Through $A$: $d = 1 + 1 - 0 = 2$.
10. Answer: the lines are skew, $\delta = 3\sqrt{3}$, attained between $P(2, 3, 3)$ and $Q(5, 6, 0)$; the plane is $x + y - z = 2$. Check: the distance of the point $B$ from this plane is $\dfrac{|6 + 3 + 2 - 2|}{\sqrt{3}} = \dfrac{9}{\sqrt{3}} = 3\sqrt{3}$.

### Task 2

We are given the planes $\Sigma_1\colon x + y + z = 6$ and $\Sigma_2\colon x - y + 2z = 4$ and the point $T(1, 1, 1)$. (a) Write the parametric equation of the line of intersection of the planes. (b) Calculate the angle between the planes. (c) Calculate the distance of the point $T$ from the line of intersection. (d) Write the equation of the plane that contains the line of intersection and the point $T$.

**Rešitev:**

1. The normals $\vec n_1 = (1, 1, 1)$ and $\vec n_2 = (1, -1, 2)$ are not parallel, so the planes intersect in a line.
2. Direction of the line of intersection: $\vec e = \vec n_1 \times \vec n_2 = (1 \cdot 2 - 1 \cdot (-1),\ 1 \cdot 1 - 1 \cdot 2,\ 1 \cdot (-1) - 1 \cdot 1) = (3, -1, -2)$.
3. A point on the line of intersection: for $z = 0$ we have $x + y = 6$ and $x - y = 4$, so $x = 5$, $y = 1$. The point is $A(5, 1, 0)$.
4. Line of intersection: $x = 5 + 3t$, $y = 1 - t$, $z = -2t$.
5. Angle: $\vec n_1 \cdot \vec n_2 = 1 - 1 + 2 = 2$, $|\vec n_1| = \sqrt{3}$, $|\vec n_2| = \sqrt{6}$. $\cos\varphi = \dfrac{2}{\sqrt{3}\,\sqrt{6}} = \dfrac{\sqrt{2}}{3}$, so $\varphi \approx 61.9^\circ$.
6. $\overrightarrow{AT} = (-4, 0, 1)$ and $\overrightarrow{AT} \times \vec e = (0 \cdot (-2) - 1 \cdot (-1),\ 1 \cdot 3 - (-4) \cdot (-2),\ (-4) \cdot (-1) - 0 \cdot 3) = (1, -5, 4)$.
7. $|\overrightarrow{AT} \times \vec e| = \sqrt{1 + 25 + 16} = \sqrt{42}$, $|\vec e| = \sqrt{9 + 1 + 4} = \sqrt{14}$, so $\delta = \dfrac{\sqrt{42}}{\sqrt{14}} = \sqrt{3} \approx 1.73$.
8. The plane through the line of intersection and $T$ contains the vectors $\overrightarrow{AT}$ and $\vec e$, so its normal is $(1, -5, 4)$. Through $A$: $d = 5 - 5 + 0 = 0$.
9. Check with $T$: $1 - 5 + 4 = 0$. The point satisfies the equation.
10. Answer: the line of intersection is $\vec r = (5, 1, 0) + t\,(3, -1, -2)$, the angle between the planes is approximately $61.9^\circ$, the distance of $T$ from the line of intersection is $\sqrt{3}$, and the required plane is $x - 5y + 4z = 0$.

### Task 3

The lines $\vec r = \vec r_A + t\,\vec e_1$ and $\vec r = \vec r_B + s\,\vec e_2$ are not parallel. (a) State precisely the condition under which they intersect, and justify it in both directions. (b) Derive the formula for the distance between the lines when they are skew.

**Rešitev:**

1. Claim: the lines intersect if and only if $\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$. Let $\vec m = \vec e_1 \times \vec e_2$. Since $\vec e_1$ and $\vec e_2$ are not parallel, $\vec m \ne \vec 0$.
2. Direction ($\Rightarrow$): if the lines have a common point, then $\vec r_A + t\,\vec e_1 = \vec r_B + s\,\vec e_2$ for some $t$, $s$. Then $\overrightarrow{AB} = \vec r_B - \vec r_A = t\,\vec e_1 - s\,\vec e_2$.
3. The vector $\vec m$ is perpendicular to $\vec e_1$ and to $\vec e_2$, so $\overrightarrow{AB} \cdot \vec m = t\,(\vec e_1 \cdot \vec m) - s\,(\vec e_2 \cdot \vec m) = 0$.
4. Direction ($\Leftarrow$): let $\overrightarrow{AB} \cdot \vec m = 0$. The vectors perpendicular to $\vec m$ form a two-dimensional subspace. The vectors $\vec e_1$, $\vec e_2$ lie in it and are linearly independent, so they are a basis of it.
5. Hence there exist $t$, $s$ with $\overrightarrow{AB} = t\,\vec e_1 - s\,\vec e_2$, which means $\vec r_A + t\,\vec e_1 = \vec r_B + s\,\vec e_2$. This is a common point of the lines.
6. Distance: the plane through $A$ with normal $\vec m$ contains the first line, and the plane through $B$ with the same normal contains the second. The planes are parallel.
7. For any points $P$ on the first line and $Q$ on the second line we have $\overrightarrow{PQ} = \overrightarrow{AB} + s\,\vec e_2 - t\,\vec e_1$, so $\overrightarrow{PQ} \cdot \vec m = \overrightarrow{AB} \cdot \vec m$. The projection of $\overrightarrow{PQ}$ onto $\vec m$ therefore always has length $\dfrac{|\overrightarrow{AB} \cdot \vec m|}{|\vec m|}$, and $|\overrightarrow{PQ}|$ is never smaller than this.
8. Equality holds when $\overrightarrow{PQ}$ is parallel to $\vec m$. Such $P$, $Q$ exist: $\vec e_1$, $\vec e_2$, $\vec m$ are a basis of the space, so we can write $\overrightarrow{AB} = t\,\vec e_1 - s\,\vec e_2 + \lambda\,\vec m$, and for these $t$, $s$ we have $\overrightarrow{PQ} = \lambda\,\vec m$.
9. Answer: $\delta = \dfrac{|\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2)|}{|\vec e_1 \times \vec e_2|}$. Geometrically, this is the height of the parallelepiped with edges $\overrightarrow{AB}$, $\vec e_1$, $\vec e_2$ above the base with area $|\vec e_1 \times \vec e_2|$.

## Drugače: In a picture (the corner of a classroom)

Place the origin in the corner of the room: the $x$-axis runs along one wall, the $y$-axis along the other, and the $z$-axis vertically.

- Floor: $z = 0$, normal $(0, 0, 1)$ points towards the ceiling.
- The wall behind you: $x = 0$, normal $(1, 0, 0)$.
- The edge between the walls is the intersection of the planes $x = 0$ and $y = 0$: the $z$-axis, direction $(1, 0, 0) \times (0, 1, 0) = (0, 0, 1)$.
- The edge of the floor along the wall $x = 0$ (the $y$-axis) and the vertical edge in the opposite corner of the room are skew: they are not parallel and never meet.
- A ceiling light at height $3$ is at a distance of $3$ from the floor: you substitute into $z = 0$ and divide by $|\vec n| = 1$.

Imagine the angle between a line and a plane as a stick leaning on the floor. The normal stands upright. The angle of the stick with the floor and the angle of the stick with the normal add up to $90^\circ$.

## Drugače: Korak za korakom s številkami

A recipe for every problem:

1. From each line write down a point and the direction vector, from each plane the normal (the coefficients) and the right-hand side.
2. Compare the vectors: they are parallel if one is a multiple of the other (the cross product is $\vec 0$).
3. For a common point: substitute the line into the plane (one parameter) or equate the two lines (parameters $t$, $s$).
4. For a distance choose the formula according to the type of objects; always take the absolute value and divide by a length.
5. For an angle choose $\cos$ (two lines, two planes) or $\sin$ (a line and a plane).

Example: the angle between the planes $x + y = 1$ and $y + z = 2$. Normals $(1, 1, 0)$ and $(0, 1, 1)$, dot product $1$, lengths $\sqrt{2}$. $\cos\varphi = \frac{1}{2}$, so $\varphi = 60^\circ$.

## Drugače: Bolj natančno

A line is the set $\{\vec r_A + t\,\vec e ,\ t \in \mathbb{R}\}$, that is, a translated one-dimensional subspace $\mathrm{Lin}\{\vec e\}$. A plane is a translated two-dimensional subspace $\mathrm{Lin}\{\vec u, \vec v\}$. The description is not unique: the point can be chosen arbitrarily, and the direction vector can be multiplied by any $\lambda \ne 0$.

**Deriving the distance from a point to a plane.** Let $A$ be in the plane. The distance is the length of the orthogonal projection of $\overrightarrow{AT}$ onto the normal: $\delta = \frac{|\overrightarrow{AT} \cdot \vec n|}{|\vec n|}$. Since $\vec n \cdot \vec r_A = d$, we have $\overrightarrow{AT} \cdot \vec n = ax_1 + by_1 + cz_1 - d$.

**Hesse normal form.** If we divide the equation by $|\vec n|$, we get $\vec n_0 \cdot \vec r = p$ with the unit normal $\vec n_0$. For $p \ge 0$, $p$ is the distance of the plane from the origin, and the value $\vec n_0 \cdot \vec r_T - p$ is the signed distance: the sign tells us on which side of the plane $T$ lies.

**The link with systems.** The position of three planes corresponds to the solvability of a system of three linear equations in three unknowns. One solution means one common point, a line of solutions means a pencil of planes through a line, and no solution means at least two parallel planes or a “prism”. The condition $\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$ is the scalar triple product, which equals the determinant of the matrix made of the three vectors. This will be explained in the topic on determinants.

## Preveri se

? What does the vector $(a, b, c)$ tell us in the equation of a plane $ax + by + cz = d$?
- The direction in which the plane lies.
~ The vector $(a, b, c)$ does not lie in the plane but is perpendicular to it. The direction vectors of the plane are perpendicular to it.
+ The normal, a vector perpendicular to the plane.
- A point through which the plane passes.
~ In general the point $(a, b, c)$ does not satisfy the equation. You get a point by choosing coordinates that satisfy the equation.
> It follows from $\vec n \cdot (\vec r - \vec r_A) = 0$ that the coefficients of $x$, $y$, $z$ are the components of the normal.

? The direction vectors of two lines in space are not parallel. What can we say for certain?
- The lines intersect.
~ This is true in the plane. In space they can be skew, so you must also check for a common point.
+ The lines either intersect or are skew.
- The lines are perpendicular.
~ Not parallel does not mean perpendicular. Perpendicularity requires $\vec e_1 \cdot \vec e_2 = 0$.
> Non-parallel lines intersect if and only if $\overrightarrow{AB} \cdot (\vec e_1 \times \vec e_2) = 0$; otherwise they are skew.

? For a line with direction vector $\vec e$ and a plane with normal $\vec n$ we have $\vec e \cdot \vec n = 0$. What does this mean?
- The line is perpendicular to the plane.
~ $\vec e \perp \vec n$ means that the line is perpendicular to the normal, so it runs along the plane. It would be perpendicular to the plane if $\vec e \parallel \vec n$.
+ The line is parallel to the plane or lies in it.
- The line intersects the plane at one point.
~ When we substitute into the equation of the plane, the coefficient of $t$ vanishes, so there is no unique solution for $t$.
> Since $\vec e$ is perpendicular to the normal, the line runs along the plane. It lies in the plane if the point $A$ satisfies the equation of the plane.

? What is the distance of the point $T(1, 2, 3)$ from the plane $2x + y - 2z = 1$?
- $-3$
~ This is the value $2 + 2 - 6 - 1$. A distance is not negative, and this has not been divided by the length of the normal.
- $3$
~ You took the absolute value but did not divide by $|\vec n| = 3$.
+ $1$
- $\frac{1}{3}$
~ You must divide by $|\vec n| = \sqrt{4 + 1 + 4} = 3$, not by its square $|\vec n|^2 = 9$.
> $\delta = \dfrac{|2 + 2 - 6 - 1|}{\sqrt{4 + 1 + 4}} = \dfrac{3}{3} = 1$.

? What is the angle between the planes $x + y = 1$ and $y + z = 2$?
- $0^\circ$
~ The dot product of the normals is $1$, but you must divide it by the product of the lengths $\sqrt{2} \cdot \sqrt{2} = 2$. This gives $\cos\varphi = \frac{1}{2}$, not $1$.
- $30^\circ$
~ This would come from the sine, which we use for the angle between a line and a plane. Between two planes we use the cosine of the normals.
+ $60^\circ$
> Normals $(1, 1, 0)$ and $(0, 1, 1)$: $\cos\varphi = \dfrac{1}{\sqrt{2}\,\sqrt{2}} = \dfrac{1}{2}$, so $\varphi = 60^\circ$.

:::simboli
\vec r | position vector of a point on the line (plane) | \vec r = \vec r_A + t\,\vec e
\vec r_A | position vector of the given point A | | | for the second line r_B (point B)
t | parameter | | | t ∈ ℝ; for a plane also s
\vec e | direction vector of the line | | | e ≠ 0
\vec e_1, \vec e_2 | direction vectors of two lines
e_1, e_2, e_3 | components of the direction vector e
x, y, z | coordinates of a point
x_0, y_0, z_0 | coordinates of the point A
x_1, y_1, z_1 | coordinates of the point T
a, b, c | components of the normal (coefficients in the equation of the plane)
d | constant term in the equation of the plane | d = \vec n \cdot \vec r_A
\vec n | normal of the plane | \vec n = (a, b, c) | | perpendicular to the plane
\delta | distance (from a point to a plane or a line; between two lines) | \delta = \frac{\lvert a x_1 + b y_1 + c z_1 - d \rvert}{\sqrt{a^2 + b^2 + c^2}} | | the relation holds for the distance of the point T from a plane
\varphi | angle between two lines, between two planes or between a line and a plane | \cos\varphi = \frac{\lvert \vec e_1 \cdot \vec e_2 \rvert}{\lvert \vec e_1 \rvert\,\lvert \vec e_2 \rvert} | | 0° ≤ φ ≤ 90°; for a line and a plane sin φ
\Sigma, \Sigma_1, \Sigma_2 | plane (name of the plane) | | | Σ₁, Σ₂ two different planes
A | given point on the line (plane)
B | point on the second line | | | for a plane through three points, the second point
C | third point of the plane
T | any point (on a line, in a plane or outside it)
:::
