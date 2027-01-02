---
izvirnik: bd183679fd77
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nika is planning a cycling trip. She has drawn a grid with $1\,\mathrm{km}$ squares on the map, with her home village as the origin. A lookout tower with a transmitter stands at the point $S(3, 2)$, and its signal reaches $5\,\mathrm{km}$. The road she will cycle along lies on the line $y = x - 2$ on the map.

Nika would like to know two things. Will she have a signal on the road at all? And if so, on which part of the road?

The edge of the area with a signal is a **circle**: all the points that are exactly $5\,\mathrm{km}$ from the tower. When you write the circle as an equation, Nika's question becomes a calculation. The same calculation is used by navigation devices, which determine where you are from the distances to transmitters.

## Razlaga

**1. A tempting shortcut.** For a circle with centre $S(3, 2)$ and radius $5$ many people would simply write $(x + 3)^2 + (y + 2)^2 = 5$. This is wrong, twice over. Let us check with a point that certainly lies on the circle: $(8, 2)$ is $5$ units to the right of the centre. We substitute it into the wrong equation: $(8 + 3)^2 + (2 + 2)^2 = 11^2 + 4^2 = 137$, which is not $5$. A point that should satisfy the equation does not.

**2. Correcting it using distance.** The circle with centre $S(p, q)$ and radius $r$ is the set of all points $T(x, y)$ of the plane that are at distance $r$ from $S$. You know distance from vectors: it is the length of the vector $\overrightarrow{ST} = (x - p,\; y - q)$. This length must equal the radius:

$$r = \sqrt{(x - p)^2 + (y - q)^2}$$

We square both sides and get the **equation of a circle in centre form**:

$$(x - p)^2 + (y - q)^2 = r^2$$

Now you can see both mistakes in the shortcut. In the bracket there is **minus** the coordinate of the centre, because we calculate the difference $x - p$. On the right is the **square** of the radius, because we squared the distance. For Nika's tower the correct equation is $(x - 3)^2 + (y - 2)^2 = 25$. The point $(8, 2)$ now satisfies it: $5^2 + 0^2 = 25$.

If the centre is at the origin, $p$ and $q$ are equal to $0$ and we are left with the equation $x^2 + y^2 = r^2$.

:::premisli
What does the equation $x^2 + y^2 = 0$ describe? And the equation $x^2 + y^2 = -4$?
---
The first describes only one point, the origin $(0, 0)$: the sum of two squares is $0$ only if both are $0$. The second does not describe any point, because a sum of squares cannot be negative. It is a circle only when the right-hand side is positive.
:::

**3. General form.** If you expand the brackets in the centre form and move everything to the left, you get the **general form** $x^2 + y^2 + Dx + Ey + F = 0$. You cannot read off the centre from it straight away. You can do this by **completing the square**: to $x^2 + Dx$ you add and subtract the square of half the coefficient. For example, $x^2 - 6x = (x - 3)^2 - 9$. You do the same for $y$.

If you do this with general $D$ and $E$, you find that the centre is at the point $S\!\left(-\frac{D}{2}, -\frac{E}{2}\right)$ and $r^2 = \frac{D^2}{4} + \frac{E^2}{4} - F$. The circle exists only if this value is positive.

The equation of a circle is a second-degree equation in $x$ and $y$, so a circle is called a **second-degree curve**. The ellipse, hyperbola and parabola from the next lesson are also second-degree curves. You recognise a circle by the fact that $x^2$ and $y^2$ have the same coefficient and there is no $xy$ term. You first divide the equation $2x^2 + 2y^2 - 8x = 0$ by $2$: $x^2 + y^2 - 4x = 0$. Completing the square gives $(x - 2)^2 + y^2 = 4$.

**4. Where a point lies.** You substitute the coordinates of the point into the left-hand side of the centre form and compare the result with $r^2$. Less means that the point is inside the circle. Equal means that it lies on the circle. More means that it is outside.

**5. A line and a circle.** A line and a circle can have two, one or no common points. The common points are the solutions of the system of both equations. You express $y$ from the equation of the line and substitute it into the equation of the circle. You get a quadratic equation for $x$. Its discriminant $D$ tells you the position without your having to solve the equation at all. The same is shown by the distance $d$ from the centre to the line, which you compare with the radius $r$:

| $D$ | line | $d$ and $r$ |
|---|---|---|
| $D > 0$ | secant | $d < r$ |
| $D = 0$ | tangent | $d = r$ |
| $D < 0$ | misses the circle | $d > r$ |

A secant has two points in common with the circle, a tangent has one, and a line that misses the circle has none.

You can picture the last column like this: from the centre you drop a perpendicular to the line. If it is shorter than the radius, the line goes through the interior of the circle and crosses it twice. If it equals the radius, the line only touches the circle.

**6. Tangent (Higher Level).** A tangent touches the circle at the point $T$ and is perpendicular to the radius $ST$. The vector $\overrightarrow{ST}$ is therefore normal to the tangent: the dot product of $\overrightarrow{ST}$ and any vector along the tangent is $0$.

In the simulation below, “Equation of a circle”, drag the centre $S$ to the origin and watch how the equation becomes simpler. Then switch on the tangent and move the point $T$: the tangent stays perpendicular to the radius.

:::premisli
A line passes through the centre of a circle. How many points does it have in common with the circle? Why do you not need to calculate this?
---
Exactly two. The distance from the centre to the line is $d = 0$, which is less than any radius, so the line is a secant. The intersections are the end points of a diameter.
:::

**7. Intersections with other curves.** You look for the common points of a circle and any other curve in the same way as with a line: you solve the system of both equations. You find the intersections of a line with a parabola $y = ax^2 + bx + c$ or with a hyperbola $y = \frac{k}{x}$ in the same way, and also the intersections of two conics, including the ellipse and hyperbola from the next lesson. Two second-degree curves can have up to four common points.

- For the parabola $y = ax^2$ you express $x^2 = \frac{y}{a}$ and substitute it into the equation of the circle. You get a quadratic equation for $y$.
- For two circles you subtract the equations. The squares cancel out and a line through both intersections is left. Then you continue as in block 5.

Justify every solution. For the parabola, a solution for $y$ that makes $x^2$ negative gives no point. A solution with positive $x^2$ gives two points, symmetric about the $y$-axis, and a solution with $x^2 = 0$ gives just one. Compare with a sketch: the calculation must give as many intersections as you can see.

## Rešeni primeri

### Example 1 (easier): is the village within range

On a map with a grid in kilometres a transmitter stands at the point $S(-2, 3)$; its range is $4\,\mathrm{km}$. Write down the equation of the edge of the area. Is the village $A(1, 6)$ within range?

**Podatki:** centre $S(-2, 3)$, radius $r = 4\,\mathrm{km}$, point $A(1, 6)$
**Iščemo:** the equation of the circle and the position of the point $A$

:::formula
$(x - p)^2 + (y - q)^2 = r^2$; you find the position of the point by comparing the left-hand side with $r^2$.
:::

**Rešitev:**

1. We substitute $p = -2$ and $q = 3$. Minus and minus make plus, so $(x + 2)^2 + (y - 3)^2 = 16$ is the equation of the edge.
2. For the point $A$ we calculate the left-hand side: $(1 + 2)^2 + (6 - 3)^2 = 18$.
3. We compare: $18$ is more than $r^2 = 16$, so $A$ is outside the circle.
4. Answer: the edge of the area is the circle $(x + 2)^2 + (y - 3)^2 = 16$; the village $A$ is not within range, but it is close to the edge ($\sqrt{18} \approx 4.24\,\mathrm{km}$ from the transmitter).

### Example 2: from the general form

Determine the centre and radius of the circle with the equation $x^2 + y^2 - 6x + 4y - 12 = 0$.

**Podatki:** general form $x^2 + y^2 - 6x + 4y - 12 = 0$
**Iščemo:** the centre $S$ and the radius $r$

:::formula
Completing the square: $x^2 + Dx = \left(x + \frac{D}{2}\right)^2 - \frac{D^2}{4}$
:::

**Rešitev:**

1. The terms with $x$: $x^2 - 6x = (x - 3)^2 - 9$, because half of $-6$ is $-3$.
2. The terms with $y$: $y^2 + 4y = (y + 2)^2 - 4$, because half of $4$ is $2$.
3. We substitute into the equation: $(x - 3)^2 - 9 + (y + 2)^2 - 4 - 12 = 0$.
4. We move the numbers to the right; the right-hand side is $9 + 4 + 12 = 25$, so the equation is $(x - 3)^2 + (y + 2)^2 = 25$.
5. Answer: the centre is $S(3, -2)$, the radius is $r = \sqrt{25} = 5$.

### Example 3 (harder): Nika's road

Let us return to Nika. The signal of the tower at $S(3, 2)$ reaches $5\,\mathrm{km}$, and the road lies on the line $y = x - 2$ (grid in kilometres). Where does Nika enter the area with a signal and where does she leave it? How many kilometres of the road have a signal?

**Podatki:** circle $(x - 3)^2 + (y - 2)^2 = 25$, line $y = x - 2$
**Iščemo:** the intersections $P_1$, $P_2$ and the length $s$ of the road between them

:::formula
Substitute $y$ from the line into the equation of the circle; the length of the line segment $P_1 P_2$ is $s = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}$.
:::

**Rešitev:**

1. We substitute $y = x - 2$, then $y - 2 = x - 4$ and we get the equation $(x - 3)^2 + (x - 4)^2 = 25$.
2. We expand the brackets: $x^2 - 6x + 9 + x^2 - 8x + 16 = 25$, so the equation is $2x^2 - 14x = 0$.
3. We take out the common factor: $2x(x - 7) = 0$, the solutions are $x_1 = 0$ and $x_2 = 7$. Two solutions mean a secant.
4. The corresponding $y$ from the line: $y_1 = 0 - 2 = -2$ and $y_2 = 7 - 2 = 5$. The intersections are $P_1(0, -2)$ and $P_2(7, 5)$.
5. We check $P_2$ in the equation of the circle: $4^2 + 3^2 = 25$. It is correct.
6. Length: $s = \sqrt{7^2 + 7^2} = \sqrt{98} \approx 9.9$, because $x$ and $y$ both change by $7$.
7. Answer: Nika enters the area with a signal at the point $(0, -2)$ and leaves it at $(7, 5)$; approximately $9.9\,\mathrm{km}$ of the road have a signal.

### Example 4: your turn

Near the tower from Example 3 there is also a forest path along the line $4x + 3y = 43$. Does the path have two, one or no points in common with the circle $(x - 3)^2 + (y - 2)^2 = 25$?

**Podatki:** circle $(x - 3)^2 + (y - 2)^2 = 25$, line $4x + 3y = 43$
**Iščemo:** the position of the line relative to the circle

:::formula
Substitute $y$ into the equation of the circle and look at the sign of the discriminant of the quadratic equation.
:::

**Rešitev:**

1. From the line: $y = \frac{43 - 4x}{3}$, so $y - 2 = \frac{37 - 4x}{3}$.
2. We substitute and multiply by $9$ to get rid of the fraction: we get the equation $9(x - 3)^2 + (37 - 4x)^2 = 225$.
3. We expand the brackets and collect the terms: $25x^2 - 350x + 1225 = 0$; we divide by $25$ and get the equation $x^2 - 14x + 49 = 0$.
4. Calculate the discriminant and say what kind of line this is. If there is a common point, find it.

:::premisli
What is the discriminant and what does it tell you?
---
The discriminant is $14^2 - 4 \cdot 49 = 0$, so the line is a tangent. The solution is $x = 7$, and from the line $y = 5$. The path only touches the area with a signal at the point $(7, 5)$. You can check with the dot product: $\overrightarrow{ST} = (4, 3)$ is perpendicular to the direction of the line $(3, -4)$, because $4 \cdot 3 + 3 \cdot (-4) = 0$.
:::

### Example 5: a circle and a parabola

Determine the common points of the circle $x^2 + y^2 = 25$ and the parabola $y = \frac{4}{9}x^2$. Justify why one of the solutions of the calculation does not give a point.

**Podatki:** circle $x^2 + y^2 = 25$, parabola $y = \frac{4}{9}x^2$
**Iščemo:** the common points of the circle and the parabola

:::formula
From the parabola, substitute $x^2 = \frac{9y}{4}$ into the equation of the circle; each $y$ gives points only if $x^2 \ge 0$.
:::

**Rešitev:**

1. From the equation of the parabola: $x^2 = \frac{9y}{4}$.
2. We substitute into the circle and multiply by $4$: $9y + 4y^2 = 100$, so the equation is $4y^2 + 9y - 100 = 0$.
3. Discriminant: $9^2 + 4 \cdot 4 \cdot 100 = 1681 = 41^2$, so $y = \frac{-9 \pm 41}{8}$. The solutions are $y_1 = 4$ and $y_2 = -6.25$.
4. For $y_1 = 4$ we have $x^2 = 9$, so $x = 3$ or $x = -3$.
5. For $y_2 = -6.25$, $x^2$ would be negative. This solution does not give a point: the parabola does not reach below the $x$-axis, and the circle does not reach $y = -6.25$ at all.
6. Check for $(3, 4)$: $3^2 + 4^2 = 25$ and $\frac{4}{9} \cdot 9 = 4$.

:::risba graf
opis: A circle with its centre at the origin and radius 5, and the parabola y = 4x²/9 with its vertex at the origin, opening upwards. They intersect at the points P₁(3, 4) and P₂(−3, 4). At the bottom the circle reaches only to y = −5.
x: -7 .. 7 | 1 | x
y: -6 .. 9 | 1 | y
enako: da
krog: 0; 0 | 5 | modra debelo
f: 4/9*x^2 | oranžna debelo | -4,5 .. 4,5
točka: 3; 4 | P_1 | desno
točka: -3; 4 | P_2 | levo
:::

7. Answer: the circle and the parabola have two common points, $P_1(3, 4)$ and $P_2(-3, 4)$. The solution $y = -6.25$ is not valid, because it would require $x^2 < 0$.

## Pogoste napake

- **Wrong sign of the centre.** From $(x + 2)^2 + (y - 3)^2 = 16$ some people read $S(2, -3)$. The equation contains the difference $x - p$, so $x + 2$ means $p = -2$. Correct: $S(-2, 3)$.
- **Radius instead of the square of the radius.** From $(x - 1)^2 + y^2 = 9$ some people read $r = 9$. On the right is $r^2$, so $r = 3$. Conversely: for $r = 4$ write $16$ on the right, not $4$.
- **When completing the square you forget to subtract what you added.** If you simply replace $x^2 - 6x$ by $(x - 3)^2$, you have secretly added $9$ to the equation. You must subtract the added term: $(x - 3)^2 - 9$.
- **Wrong sign of the constant term.** When you move $F$ to the right, its sign changes: $r^2 = \frac{D^2}{4} + \frac{E^2}{4} - F$. If you add $F$, you get a radius that is too large or too small.
- **Every equation with $x^2 + y^2$ is a circle.** Not true: if the right-hand side after completing the square is $0$ or negative, you get only a point or nothing.

## Povzetek

A **circle** with centre $S(p, q)$ and radius $r$:

$$(x - p)^2 + (y - q)^2 = r^2$$

- It comes from the condition that the distance of a point from the centre equals $r$.
- In the bracket is minus the coordinate of the centre, on the right the square of the radius.

**General form:**

$$x^2 + y^2 + Dx + Ey + F = 0$$

- You convert it to the centre form by completing the square.
- It is a circle only if the right-hand side is positive.

**Position of a point:** compare the left-hand side of the centre form with $r^2$.

| $< r^2$ | $= r^2$ | $> r^2$ |
|:-:|:-:|:-:|
| inside | on the circle | outside |

**Position of a line:** substitute the line into the circle, or compare the distance $d$ of the centre from the line with the radius.

- Discriminant $> 0$ or $d < r$: **secant**.
- Discriminant $0$ or $d = r$: **tangent**.
- Discriminant $< 0$ or $d > r$: **line misses the circle**.

- A **tangent** is perpendicular to the radius at the point of contact.
- A circle is a second-degree curve.
- You find the intersections with another curve as the solutions of the system; check every solution (for $x^2 < 0$ there is no point).

## Ponovitev

**Formule**
- $(x - p)^2 + (y - q)^2 = r^2$, centre $S(p, q)$ (learn by heart)
- $x^2 + y^2 + Dx + Ey + F = 0$ (learn by heart)
- $r^2 = \frac{D^2}{4} + \frac{E^2}{4} - F$ (learn by heart)
- Position of a point: compare the left-hand side with $r^2$ (learn by heart)
- Position of a line: discriminant $> 0$ secant, $= 0$ tangent, $< 0$ line misses the circle (learn by heart)

**Postopek**
1. Complete the square for the terms with $x$ and with $y$.
2. Subtract the terms you added and move them to the right.
3. Read off $S(p, q)$ with the signs reversed, and $r$ as the square root of the right-hand side.
4. For the position of a line, substitute it into the circle and calculate the discriminant.
5. Calculate the intersections from the system and check each one.

**Pazi na**
- $(x + 2)^2$ means $p = -2$: the centre is $S(-2, 3)$, not $S(2, -3)$.
- On the right is $r^2$: for $9$, $r = 3$.
- When completing the square, subtract what you added: $x^2 - 6x = (x - 3)^2 - 9$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

The line segment $AB$ with end points $A(-1, 4)$ and $B(5, -4)$ is a diameter of a circle. Write down the equation of the circle in centre form.

**Rešitev:**

1. The centre is the midpoint of the diameter: $S\left(\frac{-1 + 5}{2}, \frac{4 + (-4)}{2}\right) = S(2, 0)$.
2. The length of the diameter is $|AB| = \sqrt{6^2 + (-8)^2} = \sqrt{100} = 10$, so the radius is $r = 5$.
3. Answer: the equation of the circle is $(x - 2)^2 + y^2 = 25$.

**Točkovanje:** 1 mark for the centre $S(2, 0)$, 1 mark for the radius $r = 5$, 1 mark for the equation of the circle.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The circle with the equation $x^2 + y^2 + 4x - 2y - 20 = 0$ and the line with the equation $x + y = 4$ are given.

a) Determine the centre $S$ and the radius of the circle. (2 marks)
b) Calculate the intersections $P_1$ and $P_2$ of the circle and the line. (3 marks)
c) Calculate the area of the triangle $S P_1 P_2$. (2 marks)

**Rešitev:**

1. a) We complete the squares: $x^2 + 4x = (x + 2)^2 - 4$ and $y^2 - 2y = (y - 1)^2 - 1$.
2. a) The equation becomes $(x + 2)^2 - 4 + (y - 1)^2 - 1 - 20 = 0$, that is, $(x + 2)^2 + (y - 1)^2 = 25$. The centre is $S(-2, 1)$, the radius $r = 5$.
3. b) From the equation of the line we express $y = 4 - x$, so $y - 1 = 3 - x$. We substitute into the equation of the circle: $(x + 2)^2 + (3 - x)^2 = 25$.
4. b) We expand the brackets: $x^2 + 4x + 4 + 9 - 6x + x^2 = 25$, so $2x^2 - 2x - 12 = 0$, that is, $x^2 - x - 6 = 0$.
5. b) We factorise: $(x - 3)(x + 2) = 0$, so $x_1 = 3$ and $x_2 = -2$. From the line $y_1 = 1$ and $y_2 = 6$. The intersections are $P_1(3, 1)$ and $P_2(-2, 6)$.
6. c) The points $S$ and $P_1$ have the same y-coordinate, so $SP_1$ is parallel to the $x$-axis; the points $S$ and $P_2$ have the same x-coordinate, so $SP_2$ is parallel to the $y$-axis. The angle at $S$ is a right angle, and the two shorter sides are radii of length $5$.
7. c) Area: $\frac{5 \cdot 5}{2} = \frac{25}{2}$.
8. Answer: a) $S(-2, 1)$, $r = 5$; b) $P_1(3, 1)$ and $P_2(-2, 6)$; c) the area of the triangle is $\frac{25}{2}$ square units.

**Točkovanje:** a) 1 mark for completing the squares, 1 mark for the centre and radius; b) 1 mark for the quadratic equation after substitution, 1 mark for both x-coordinates, 1 mark for both intersections; c) 1 mark for justifying the right angle at $S$ (or another correct method for the area), 1 mark for the area $\frac{25}{2}$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The circle with the equation $x^2 + y^2 - 2x + 4y - 20 = 0$ and the point $A(8, -1)$ are given.

a) Determine the centre $S$ and the radius of the circle, and show that the point $A$ lies outside the circle. (2 marks)
b) Show that the point $T(4, 2)$ lies on the circle. Write down the equation of the tangent to the circle at the point $T$ and check that it passes through the point $A$. (3 marks)
c) There is another tangent to the circle from the point $A$. Write down its equation and calculate its point of contact $B$. (3 marks)
d) Justify that the tangents from the point $A$ are perpendicular, and calculate the area of the quadrilateral $ATSB$. (2 marks)

**Rešitev:**

1. a) We complete the squares: $x^2 - 2x = (x - 1)^2 - 1$ and $y^2 + 4y = (y + 2)^2 - 4$, so the equation is $(x - 1)^2 + (y + 2)^2 = 25$. The centre is $S(1, -2)$, the radius $r = 5$.
2. a) For the point $A$: $(8 - 1)^2 + (-1 + 2)^2 = 49 + 1 = 50$. Because $50 > 25$, the point $A$ lies outside the circle.
3. b) For the point $T$: $(4 - 1)^2 + (2 + 2)^2 = 9 + 16 = 25$, so $T$ lies on the circle.
4. b) The tangent is perpendicular to the radius $ST$, so $\overrightarrow{ST} = (3, 4)$ is its normal vector. Equation of the tangent: $3(x - 4) + 4(y - 2) = 0$, that is, $3x + 4y = 20$.
5. b) Check for $A$: $3 \cdot 8 + 4 \cdot (-1) = 24 - 4 = 20$. The tangent passes through $A$.
6. c) The vertical line $x = 8$ is at distance $8 - 1 = 7 > 5$ from the centre, so it is not a tangent. We are looking for a line $y + 1 = k(x - 8)$, that is, $kx - y - 8k - 1 = 0$.
7. c) On the line $y + 2 = kx - 8k + 1$. We substitute into the equation of the circle: $(x - 1)^2 + (kx - 8k + 1)^2 = 25$, and after collecting terms $(k^2 + 1)x^2 - 2(8k^2 - k + 1)x + 64k^2 - 16k - 23 = 0$.
8. c) The line is a tangent exactly when the discriminant of this quadratic equation equals $0$. A quarter of it is $(8k^2 - k + 1)^2 - (k^2 + 1)(64k^2 - 16k - 23) = -24k^2 + 14k + 24$, so $12k^2 - 7k - 12 = 0$. The solutions are $k = \frac{7 \pm 25}{24}$, so $k = \frac43$ and $k = -\frac34$. (The condition that the distance of the centre from the line equals the radius gives the same equation: $(1 - 7k)^2 = 25(k^2 + 1)$.)
9. c) The tangent from b) has the gradient $-\frac34$. The other tangent is $y + 1 = \frac43(x - 8)$, that is, $4x - 3y = 35$.
10. c) Point of contact: from $y = \frac{4x - 35}{3}$ we get $y + 2 = \frac{4x - 29}{3}$. We substitute into the equation of the circle and multiply by $9$: $9(x - 1)^2 + (4x - 29)^2 = 225$, so $25x^2 - 250x + 625 = 0$, that is, $(x - 5)^2 = 0$. The double solution $x = 5$ gives $y = \frac{20 - 35}{3} = -5$, so $B(5, -5)$.
11. d) The product of the gradients is $\frac43 \cdot \left(-\frac34\right) = -1$, so the tangents are perpendicular.
12. d) The quadrilateral $ATSB$ has a right angle at $A$ and right angles at $T$ and $B$, because a tangent is perpendicular to the radius. So it is a rectangle. Because $|ST| = |SB| = 5$, it is a square with side $5$. The area is $25$.
13. Answer: a) $S(1, -2)$, $r = 5$, $A$ is outside; b) tangent $3x + 4y = 20$; c) tangent $4x - 3y = 35$ with point of contact $B(5, -5)$; d) the area of the quadrilateral $ATSB$ is $25$ square units.

**Točkovanje:** a) 1 mark for the centre and radius, 1 mark for justifying that $A$ is outside; b) 1 mark for checking that $T$ lies on the circle, 1 mark for the normal $\overrightarrow{ST}$ (or the gradient of the tangent $-\frac34$), 1 mark for the equation of the tangent with the check for $A$; c) 1 mark for the tangency condition (discriminant equal to $0$ or distance of the centre from the line equal to the radius), 1 mark for $k = \frac43$ and the equation of the other tangent, 1 mark for the point of contact $B(5, -5)$; d) 1 mark for justifying perpendicularity, 1 mark for the area $25$.

### Oral question 1

:::premisli
Derive the equation of the circle with centre $S(p, q)$ and radius $r$.
---
A circle is the set of all points of the plane that are at distance $r$ from the centre $S(p, q)$. For a point $T(x, y)$ this distance is the length of the vector $\overrightarrow{ST} = (x - p, y - q)$, that is, $\sqrt{(x - p)^2 + (y - q)^2}$. From the condition $\sqrt{(x - p)^2 + (y - q)^2} = r$ we get $(x - p)^2 + (y - q)^2 = r^2$ by squaring. Squaring does not add new solutions, because both sides are non-negative. If the centre is at the origin, the equation is $x^2 + y^2 = r^2$.
:::

### Oral question 2

:::premisli
Give an example of an equation of the form $x^2 + y^2 + Dx + Ey + F = 0$ that does not describe a circle, and explain how you find this out.
---
An example is the equation $x^2 + y^2 - 2x + 5 = 0$. By completing the square we rewrite it as $(x - 1)^2 + y^2 = -4$. A sum of squares cannot be negative, so no point satisfies this equation. In general, the equation describes a circle only if $\frac{D^2}{4} + \frac{E^2}{4} - F > 0$; if this value is $0$, it describes a single point.
:::

### Oral question 3

:::premisli
(Higher Level) How do you write down the equation of the tangent to a circle at a given point of the circle, and why does the method work?
---
A tangent to a circle is perpendicular to the radius at the point of contact $T$. So the vector $\overrightarrow{ST}$ from the centre to the point of contact is a normal vector of the tangent. For the centre $S(p, q)$ and the point of contact $T(x_0, y_0)$ the equation of the tangent is therefore $(x_0 - p)(x - x_0) + (y_0 - q)(y - y_0) = 0$, since the dot product of the vector $\overrightarrow{ST}$ and the vector from $T$ to any point $(x, y)$ of the tangent equals $0$. Equivalently, a tangent is a line at distance exactly $r$ from the centre, or a line for which the quadratic equation of the system with the circle has a double solution.
:::

## Drugače: Kot zgodba

Old Meta the forester drove a stake into the ground in the forest and tied a goat to it with a rope $5\,\mathrm{m}$ long. The goat ate all the grass it could reach. When Meta looked in the morning, there was a grazed disc in the grass, and its edge was exactly a circle: every point of the edge was $5\,\mathrm{m}$ from the stake.

Meta marked the stake on her map as $S(3, 2)$. For every point of the edge, the horizontal and vertical distances from the stake were the two shorter sides of a right-angled triangle with hypotenuse $5$. So by Pythagoras' theorem $(x - 3)^2 + (y - 2)^2 = 25$.

A straight path led across the meadow. Meta wanted to know whether the goat would reach the path. If the path was closer to the stake than $5\,\mathrm{m}$, the goat crossed it in two places. If it was exactly $5\,\mathrm{m}$ away, the goat could only just touch it. If it was further away, the goat did not reach it at all. These are the secant, the tangent and the line that misses the circle.

## Drugače: Korak za korakom s številkami

The problem: the position of the line $y = x + 1$ and the circle $x^2 + y^2 = 13$.

1. In the line, $y$ is already expressed: $y = x + 1$.
2. We substitute into the circle and get the equation $x^2 + (x + 1)^2 = 13$.
3. We square: $x^2 + x^2 + 2x + 1 = 13$, that is, the equation $2x^2 + 2x - 12 = 0$.
4. We divide by $2$: the equation $x^2 + x - 6 = 0$.
5. Discriminant: $1^2 - 4 \cdot (-6) = 25$, positive, so a secant.
6. Solutions: $x_1 = 2$ and $x_2 = -3$ (check: $2 \cdot (-3) = -6$, $2 + (-3) = -1$).
7. From the line: $y_1 = 3$, $y_2 = -2$. The intersections are $(2, 3)$ and $(-3, -2)$.
8. Check: $2^2 + 3^2 = 13$ and $(-3)^2 + (-2)^2 = 13$. Both points lie on the circle.

## Preveri se

? Which equation stands out because it does not describe a circle?
- $(x - 2)^2 + y^2 = 9$
~ This is a circle with centre $(2, 0)$ and radius $3$; the missing $q$ means $q = 0$.
- $x^2 + y^2 - 4x = 0$
~ Completing the square gives $(x - 2)^2 + y^2 = 4$, which is a circle with radius $2$. A constant term of $0$ does not mean that there is no circle.
+ $(x + 1)^2 + (y - 3)^2 = -4$
- $x^2 + y^2 + 2y = 3$
~ Completing the square gives $x^2 + (y + 1)^2 = 4$, a circle with centre $(0, -1)$.
> A sum of squares cannot be negative, so no point satisfies the equation $(x + 1)^2 + (y - 3)^2 = -4$.

? Determine the centre and radius of the circle $x^2 + y^2 + 8x - 2y + 8 = 0$.
- $S(4, -1)$, $r = 3$
~ The signs of the centre are reversed: $x^2 + 8x = (x + 4)^2 - 16$ means $p = -4$.
- $S(-4, 1)$, $r = 9$
~ $9$ is $r^2$, not $r$. The radius is the square root of the right-hand side.
+ $S(-4, 1)$, $r = 3$
- $S(-4, 1)$, $r = 5$
~ Here $8$ was added on the right instead of subtracted. When you move $+8$ to the right, you get $-8$.
> $(x + 4)^2 - 16 + (y - 1)^2 - 1 + 8 = 0$, so $(x + 4)^2 + (y - 1)^2 = 9$ and $r = 3$.

? When you substitute a line into the equation of a circle, you get a quadratic equation with a negative discriminant. What does this mean?
- The line is a tangent.
~ A tangent gives the discriminant $0$ (one double solution), not a negative one.
- The line passes through the centre of the circle.
~ A line through the centre is always a secant, and then the discriminant is positive.
+ The line and the circle have no common points.
- A mistake in the calculation, because a line always crosses a circle.
~ A line can also miss a circle; then a negative discriminant is the correct result.
> Without real solutions of the system there are no common points: the line misses the circle, and the distance of the centre from the line is greater than the radius.

? Luka is looking for the centre and radius of the circle $x^2 + y^2 - 10x + 6y + 9 = 0$. Step 1: $x^2 - 10x = (x - 5)^2 - 25$. Step 2: $y^2 + 6y = (y + 3)^2 - 9$. Step 3: $(x - 5)^2 + (y + 3)^2 = 25 + 9 + 9 = 43$. Step 4: $S(5, -3)$, $r = \sqrt{43}$. Which step is wrong?
- Step 1
~ Half of $-10$ is $-5$, and its square $25$ is correctly subtracted.
- Step 2
~ Half of $6$ is $3$, and the square $9$ is correctly subtracted.
+ Step 3
- Step 4
~ The centre $S(5, -3)$ is read off correctly; only the radius, which comes from step 3, is wrong.
> When the constant term $+9$ is moved to the right, it changes to $-9$: the right-hand side is $25 + 9 - 9 = 25$, so $r = 5$.

? A drone has a range of $3\,\mathrm{km}$ from its take-off point at the origin of the map (grid in km). Can it reach the farm at the point $(2, 2)$?
- No, because $2 + 2 = 4$ is more than $3$.
~ Distance is not the sum of the coordinates. You add the squares and compare with $r^2$.
+ Yes, because $2^2 + 2^2 = 8$ is less than $3^2 = 9$.
- The farm lies exactly on the edge of the range.
~ It would be on the edge if $x^2 + y^2 = 9$; here it is $8$.
> The farm is $\sqrt{8} \approx 2.83\,\mathrm{km}$ from the take-off point, so it is inside the circle whose edge has the equation $x^2 + y^2 = 9$.

? (no calculator) How many common points do the circle $x^2 + y^2 = 25$ and the hyperbola $y = \frac{12}{x}$ have? Enter a number.
= 4 | 0
~ 2 | You only considered positive $x$. For $x = -3$ and $x = -4$ you get points on the other branch of the hyperbola.
~ 0 | The quadratic equation for $x^2$ has the solutions $9$ and $16$, both positive.
> We substitute $y = \frac{12}{x}$ and multiply by $x^2$: $x^4 - 25x^2 + 144 = 0$, so $x^2 = 9$ or $x^2 = 16$. The points are $(3, 4)$, $(4, 3)$, $(-3, -4)$ and $(-4, -3)$.

? (no calculator) A circle with centre $S(2, -1)$ passes through the point $T(-4, 7)$. What is its radius?
= 10 | 0
~ 100 | That is $r^2 = 6^2 + 8^2$. The radius is the square root of this sum.
~ 14 | Distance is not the sum of the differences of the coordinates $6 + 8$. You square the differences, add them and take the square root.
~ 6.32 | You added the coordinates of the centre instead of subtracting them: $(-4 + 2)^2 + (7 - 1)^2 = 40$. The correct expression is $(-4 - 2)^2 + (7 - (-1))^2$.
> The radius is the distance $|ST|$: $r = \sqrt{(-4 - 2)^2 + (7 + 1)^2} = \sqrt{36 + 64} = \sqrt{100} = 10$.

<<RACUN
vrednost: sqrt((5+1)^2 + (-4-4)^2) | 10
enako: (x-2)^2 + y^2 - 25 | x^2 - 4*x + y^2 - 21
enako: (x+2)^2 + (y-1)^2 - 25 | x^2 + y^2 + 4*x - 2*y - 20
enako: (x+2)^2 + (3-x)^2 - 25 | 2*x^2 - 2*x - 12
resi: x^2 - x - 6 = 0 | x | -2, 3
vrednost: 5*5/2 | 25/2
enako: (x-1)^2 + (y+2)^2 - 25 | x^2 + y^2 - 2*x + 4*y - 20
vrednost: (8-1)^2 + (-1+2)^2 | 50
vrednost: (4-1)^2 + (2+2)^2 | 25
enako: 3*(x-4) + 4*(y-2) | 3*x + 4*y - 20
vrednost: 3*8 + 4*(-1) | 20
enako: (x-1)^2 + (k*x-8*k+1)^2 - 25 | (k^2+1)*x^2 - 2*(8*k^2-k+1)*x + 64*k^2 - 16*k - 23
enako: (8*k^2-k+1)^2 - (k^2+1)*(64*k^2-16*k-23) | -24*k^2 + 14*k + 24
resi: 12*k^2 - 7*k - 12 = 0 | k | -3/4, 4/3
resi: (1-7*k)^2 = 25*(k^2+1) | k | -3/4, 4/3
enako: 9*(x-1)^2 + (4*x-29)^2 - 225 | 25*(x-5)^2
vrednost: (5-1)^2 + (-5+2)^2 | 25
enako: 3*(y+1) - 4*(x-8) | 3*y - 4*x + 35
vrednost: (4/3)*(-3/4) | -1
enako: (x-1)^2 + y^2 + 4 | x^2 + y^2 - 2*x + 5
enako: (2*x^2 + 2*y^2 - 8*x)/2 | (x-2)^2 + y^2 - 4
enako: 4*(9*y/4 + y^2 - 25) | 4*y^2 + 9*y - 100
vrednost: 9^2 + 4*4*100 | 1681
resi: 4*y^2 + 9*y - 100 = 0 | y | -25/4, 4
vrednost: 9*4/4 | 9
vrednost: 3^2 + 4^2 | 25
vrednost: 4/9*9 | 4
enako: x^2*(x^2 + (12/x)^2 - 25) | x^4 - 25*x^2 + 144
resi: z^2 - 25*z + 144 = 0 | z | 9, 16
>>

:::simboli
x, y | coordinates of a point on the circle | | | in the examples in km
p, q | coordinates of the centre $S$ | | | $S(p, q)$
r | radius of the circle | r = \sqrt{(x - p)^2 + (y - q)^2} | | distance of a point of the circle from the centre
D, E, F | coefficients of the general form | | | $x^2 + y^2 + Dx + Ey + F = 0$; for the position of a line, $D$ is the discriminant
P_1, P_2 | intersections of the line and the circle | | |
x_1, x_2 | x-coordinates of the intersections | | |
y_1, y_2 | y-coordinates of the intersections | | |
s | length of the road between the intersections | s = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2} | km | length of the chord
:::
