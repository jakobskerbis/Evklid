---
izvirnik: 3c3e48e5e5b7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a squared exercise book and a ruler. Near the bottom left corner draw a horizontal and a vertical axis. For one unit take two squares, which is $1\,\text{cm}$. Mark the points $A(1, 1)$ and $B(5, 4)$ and join them. Before you measure, guess: how long is the line segment $AB$? Then measure it with the ruler.

If you drew accurately, you measured $5\,\text{cm}$. Interestingly, the point $B$ is $4$ units to the right of $A$ and $3$ units up, and the distance is $5$. Carpenters and bricklayers have known these three numbers for centuries. They check the angle between two battens by measuring off $3$ units on one and $4$ units on the other. If the distance between the marks is $5$, the angle is a right angle.

On the plan of a house, a terrace or a wardrobe, points are given by coordinates. From them the craftsman has to calculate lengths, midpoints and areas without drawing in full size. You will learn three such calculations.

## Razlaga

We equip the plane with two perpendicular number lines that intersect at the point $O(0, 0)$, the **origin**. The horizontal one is the **$x$-axis**, the vertical one the **$y$-axis**. Every point has two coordinates, $T(x, y)$: first we say how far we go horizontally, then how far vertically. We call the first coordinate the **x-coordinate** (abscissa), the second the **y-coordinate** (ordinate).

The axes divide the plane into four **quadrants**, numbered anticlockwise: in quadrant I both coordinates are positive, in II $x < 0$ and $y > 0$, in III both are negative, in IV $x > 0$ and $y < 0$.

*Preveri:* in which quadrant does $T(-2, 3)$ lie? (In quadrant II: to the left of the $y$-axis, above the $x$-axis.)

**Distance along an axis.** The points $A(-3, 2)$ and $B(4, 2)$ have the same second coordinate, so they lie on the same horizontal line. We read the distance as on a number line: from $-3$ to $4$ it is $7$ units. In general this is $|x_B - x_A|$. The absolute value makes sure that the distance is positive no matter which point you take first.

*Preveri:* how far apart are $C(1, -5)$ and $D(1, 3)$? (They are on the same vertical line, the distance is $|3 - (-5)| = 8$.)

**Distance in general.** For $A(1, 1)$ and $B(5, 4)$ from the introduction draw a path from $A$ first horizontally to $(5, 1)$, then vertically to $B$. You get a right-angled triangle:

:::risba graf
opis: A coordinate system with the points A(1, 1) and B(5, 4). From A a horizontal side of length 4 leads to the point (5, 1), and from there a vertical side of length 3 leads to B. The line segment AB is the hypotenuse of the right-angled triangle and is labelled d.
x: 0 .. 6
y: 0 .. 5
enako: da
lik: 1; 1 -> 5; 1 -> 5; 4 | modra
črta: 1; 1 -> 5; 4 | debelo modra
pravikot: 5; 1 | 1; 1 | 5; 4
točka: 1; 1 | A(1, 1) | pod
točka: 5; 4 | B(5, 4) | nad
točka: 5; 1 | (5, 1) | pod desno
napis: 3; 1 | 4 | pod | oranžna debelo
napis: 5; 2,5 | 3 | desno | oranžna debelo
napis: 3; 2,5 | d | nad levo | modra debelo
:::

The two shorter sides measure $|x_B - x_A| = 4$ and $|y_B - y_A| = 3$. The distance $d$ we are looking for is the hypotenuse. By Pythagoras' theorem $d^2 = 4^2 + 3^2 = 25$, so $d = 5$. In general

$$d(A, B) = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$$

:::premisli
A classmate calculated $(x_A - x_B)$ and $(y_A - y_B)$, that is, in the opposite order. Does he get a different distance? Why?
---
No. The differences only have opposite signs, for example $1 - 5 = -4$ instead of $5 - 1 = 4$. Since we square them, $(-4)^2 = 4^2 = 16$. The distance from $A$ to $B$ is equal to the distance from $B$ to $A$.
:::

**Midpoint of a line segment.** On the number line the middle between $2$ and $8$ is the number $5$, the arithmetic mean $\dfrac{2 + 8}{2}$. In the plane we do the same for each coordinate separately. The midpoint $S_{AB}$ of the line segment $AB$ is

$$S_{AB}\left(\frac{x_A + x_B}{2},\ \frac{y_A + y_B}{2}\right)$$

*Preveri:* where is the midpoint of the line segment with $A(2, 7)$ and $B(8, -1)$? (At the point $(5, 3)$, because $\dfrac{2 + 8}{2} = 5$ and $\dfrac{7 + (-1)}{2} = 3$.)

**Area of a triangle.** Take the triangle with vertices $A(1, 1)$, $B(6, 2)$ and $C(3, 5)$. Around it draw the smallest rectangle with sides parallel to the axes. It extends from $x = 1$ to $x = 6$ and from $y = 1$ to $y = 5$, so its area is $5 \cdot 4 = 20$. From the rectangle we cut off three right-angled triangles along the edge. Each has its right angle at one of the vertices of the rectangle, $(6, 1)$, $(6, 5)$ or $(1, 5)$:

| triangle | shorter sides | area |
|---|---|---|
| below $AB$ | $5$ and $1$ | $2.5$ |
| to the right of $BC$ | $3$ and $3$ | $4.5$ |
| to the left of $CA$ | $2$ and $4$ | $4$ |

What remains is $20 - 2.5 - 4.5 - 4 = 9$. The area of the triangle $ABC$ is $9$ square units.

It is quicker with a formula. From the vertex $A$ we write the displacement to $B$ and the displacement to $C$. A displacement tells us how far we go horizontally and how far vertically:

$$u_1 = x_B - x_A, \quad u_2 = y_B - y_A$$

$$v_1 = x_C - x_A, \quad v_2 = y_C - y_A$$

The area of the triangle is then

$$S = \frac{1}{2}\,\left|u_1 v_2 - u_2 v_1\right|$$

For our triangle $u_1 = 5$, $u_2 = 1$, $v_1 = 2$, $v_2 = 4$, so $S = \dfrac{1}{2} \cdot |5 \cdot 4 - 1 \cdot 2| = \dfrac{1}{2} \cdot 18 = 9$. The same as by cutting off.

:::premisli
What happens if you move the point $C$ until it lies on the line through $A$ and $B$? Predict what the formula will show.
---
The area drops to $0$. The triangle flattens into a line segment. The formula gives $0$ exactly when the points $A$, $B$, $C$ lie on the same line (they are **collinear**). So with the formula we can check whether three points are on a line.
:::

Test your prediction in the simulation “Distance, midpoint and area of a triangle” below: choose “Area of a triangle” and drag the point $C$ until the area becomes $0$. Where is $C$ then in relation to the line segment $AB$?

**Sets of points under conditions.** A quadrant is a set of points that we describe with conditions: quadrant I is all the points $T(x, y)$ for which $x > 0$ and $y > 0$. A condition can also apply to just one coordinate:

- $x = 2$: all the points with first coordinate $2$. This is the vertical line through $(2, 0)$. Similarly $y = c$ is a horizontal line.
- $x \ge 2$: the points on this line and to the right of it. We call such a set a **half-plane**. The condition $x < 2$ gives the half-plane to the left of the line, without the line.
- $|y| < 2$: this is the same as $-2 < y < 2$, so we get the **strip** between the horizontal lines $y = -2$ and $y = 2$, without the lines.
- $|x| \ge 3$: this is $x \le -3$ or $x \ge 3$, that is, two half-planes, to the left and right of the strip $|x| < 3$.

The convention for drawing: we shade the set and draw its boundary with a thick line. A boundary that belongs to the set ($\le$, $\ge$) is solid, and a boundary that does not belong to it ($<$, $>$) is dashed. Where the shading reaches the edge of the picture, the set continues: the thin grey line there is not the boundary of the set.

:::risba graf
opis: The strip |y| < 2: a shaded horizontal strip between the lines y = −2 and y = 2. Both lines are dashed because they do not belong to the set. The strip continues to the left and right beyond the edge of the picture.
x: -4 .. 4
y: -3 .. 3
enako: da
pravokotnik: -4; -2 .. 4; 2 | siva črtkano
črta: -4; 2 -> 4; 2 | modra črtkano debelo
črta: -4; -2 -> 4; -2 | modra črtkano debelo
napis: 3; 2 | y = 2 | nad
napis: 3; -2 | y = −2 | pod
podnapis: The set of points with |y| < 2
:::

We often combine conditions. With “and” a point must satisfy all the conditions at once, so we draw the **intersection** of the regions. With “or” one condition is enough, so we draw the **union**. Let us take $1 \le x < 4$ and $y > -1$. The first condition gives a vertical strip between $x = 1$ (solid line) and $x = 4$ (dashed), the second cuts off everything below the horizontal line $y = -1$ (dashed). What remains is a strip that continues upwards. The corner $(1, -1)$ lies on the solid line but does not belong to the set, because $y > -1$ does not hold for it. So we draw it as an empty circle.

:::risba graf
opis: The set 1 ≤ x < 4 and y > −1: a shaded vertical strip between x = 1 and x = 4 that starts above the line y = −1 and extends upwards beyond the edge of the picture. The left boundary x = 1 is solid, the right boundary x = 4 and the lower boundary y = −1 are dashed. At the corner (1, −1) there is an empty circle.
x: -1 .. 6
y: -2 .. 4
enako: da
pravokotnik: 1; -1 .. 4; 4 | siva črtkano
črta: 1; -1 -> 1; 4 | modra debelo
črta: 4; 4 -> 4; -1 -> 1; -1 | modra črtkano debelo
krog: 1; -1 | 0,12 | ozadje modra
napis: 1; 3 | x = 1 | desno
napis: 4; 3 | x = 4 | desno
napis: 2,5; -1 | y = −1 | pod
:::

When **reading off** conditions we go in the opposite direction. Vertical boundaries give conditions for $x$, horizontal ones for $y$. A solid line means $\le$ or $\ge$, a dashed one $<$ or $>$.

:::premisli
What does the set of points with $|x| < 1$ and $|y| < 1$ look like? And what if you replace “and” with “or”?
---
With “and” it is a square with side $2$ and its centre at the origin, without its boundary: the intersection of a vertical and a horizontal strip. With “or” it is the union of the two strips, that is, a cross that extends in all four directions.
:::

## Rešeni primeri

### Example 1: the distance between two posts

On the plan of a pergola one unit is $1\,\text{m}$. One post stands at the point $A(-2, 1)$, the other at the point $B(4, 9)$. How far apart are the posts?

**Podatki:** $A(-2, 1)$, $B(4, 9)$, $1$ unit $= 1\,\text{m}$
**Iščemo:** the distance $d(A, B)$ in metres

:::formula
$d(A, B) = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$
:::

**Rešitev:**

1. The horizontal difference: $x_B - x_A = 4 - (-2) = 6$. Be careful when subtracting a negative number.
2. The vertical difference: $y_B - y_A = 9 - 1 = 8$.
3. We substitute into the formula:

$$d = \sqrt{36 + 64} = \sqrt{100} = 10$$

4. Answer: the posts are $10\,\text{m}$ apart.

### Example 2: where does the support go

A carpenter has to support a beam exactly in the middle. On a plan where one unit is $1\,\text{dm}$, the ends of the beam are $A(-4, 3)$ and $B(6, -1)$. Where is the support and how long is the beam? Check whether the support really is equally far from both ends.

**Podatki:** $A(-4, 3)$, $B(6, -1)$, $1$ unit $= 1\,\text{dm}$
**Iščemo:** the midpoint $S_{AB}$, the length $d(A, B)$ and the distances $d(A, S_{AB})$, $d(S_{AB}, B)$

:::formula
$S_{AB}\left(\dfrac{x_A + x_B}{2}, \dfrac{y_A + y_B}{2}\right)$ and $d(A, B) = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$
:::

**Rešitev:**

1. The first coordinate of the midpoint: $\dfrac{-4 + 6}{2} = \dfrac{2}{2} = 1$.
2. The second coordinate: $\dfrac{3 + (-1)}{2} = \dfrac{2}{2} = 1$. The support is at the point $S_{AB}(1, 1)$.
3. The length of the beam: the differences are $6 - (-4) = 10$ and $-1 - 3 = -4$, so

$$d(A, B) = \sqrt{100 + 16} = \sqrt{116} \approx 10.77$$

4. We check the middle. From $A$ to $S_{AB}$ the differences are $5$ and $-2$, and from $S_{AB}$ to $B$ they are $5$ and $-2$. Both distances are

$$d = \sqrt{25 + 4} = \sqrt{29} \approx 5.39$$

which is half of $10.77$.
5. Answer: the support is at the point $S_{AB}(1, 1)$, the beam is approximately $10.8\,\text{dm}$ long, and the support is approximately $5.4\,\text{dm}$ from each end.

### Example 3: wood stain for a triangular terrace

A wooden terrace has the shape of a triangle. On a plan where one unit is $1\,\text{m}$, the vertices are $A(-2, -1)$, $B(4, 1)$ and $C(1, 5)$. One litre of wood stain is enough for $6\,\text{m}^2$. How many litres of stain do you need for one coat?

**Podatki:** $A(-2, -1)$, $B(4, 1)$, $C(1, 5)$, $1$ unit $= 1\,\text{m}$, consumption $1\,\text{L}$ per $6\,\text{m}^2$
**Iščemo:** the area $S$ of the terrace and the amount of stain $V$

:::formula
$S = \dfrac{1}{2}\,\left|u_1 v_2 - u_2 v_1\right|$, where $(u_1, u_2)$ is the displacement from $A$ to $B$ and $(v_1, v_2)$ the displacement from $A$ to $C$; then $V = \dfrac{S}{6\,\text{m}^2} \cdot 1\,\text{L}$
:::

**Rešitev:**

1. The displacement from $A$ to $B$: $u_1 = 4 - (-2) = 6$, $u_2 = 1 - (-1) = 2$.
2. The displacement from $A$ to $C$: $v_1 = 1 - (-2) = 3$, $v_2 = 5 - (-1) = 6$.
3. We substitute:

$$S = \frac{1}{2} \cdot |6 \cdot 6 - 2 \cdot 3| = \frac{1}{2} \cdot 30 = 15$$

The terrace measures $15\,\text{m}^2$.
4. We check by cutting off. The rectangle around the terrace measures $6 \cdot 6 = 36$, and the triangles cut off $6$, $6$ and $9$. What remains is $36 - 6 - 6 - 9 = 15$, which agrees.
5. The stain: each litre covers $6\,\text{m}^2$, so we need $\dfrac{15}{6} = 2.5$ litres.
6. Answer: the terrace has an area of $15\,\text{m}^2$, and for one coat you need $2.5\,\text{L}$ of stain.

### Example 4: your turn

On a plan a joiner marked one end of a batten at $A(-1, 2)$ and its middle, where there will be a screw, at $S_{AB}(3, 0)$. The other end got rubbed out. Where is the point $B$?

**Podatki:** $A(-1, 2)$, the midpoint $S_{AB}(3, 0)$
**Iščemo:** the endpoint $B(x_B, y_B)$

:::formula
$x_{S} = \dfrac{x_A + x_B}{2}$, so $x_B = 2 x_{S} - x_A$; the same for $y$.
:::

**Rešitev:**

1. We substitute the known values into the formula for the first coordinate of the midpoint: $3 = \dfrac{-1 + x_B}{2}$. From this equation we express $x_B$.
2. We multiply by $2$: $-1 + x_B = 6$, so $x_B = 7$.
3. In the same way calculate $y_B$ from the equation $0 = \dfrac{2 + y_B}{2}$ and write down the point $B$.

:::premisli
What is $y_B$? Also check whether the midpoint of the new endpoints really is $(3, 0)$.
---
From $2 + y_B = 0$ we get $y_B = -2$, so $B(7, -2)$. Check: $\dfrac{-1 + 7}{2} = 3$ and $\dfrac{2 + (-2)}{2} = 0$. It is correct.
:::

### Example 5: a set of points under conditions

Draw the set $M$ of all points $T(x, y)$ for which $-1 \le x < 3$ and $|y| \le 2$. Find out whether the points $A(3, 0)$, $B(-1, -2)$ and $C(1, 3)$ lie in $M$, and calculate the area of the set $M$.

**Podatki:** the conditions $-1 \le x < 3$ and $|y| \le 2$; the points $A(3, 0)$, $B(-1, -2)$, $C(1, 3)$
**Iščemo:** a picture of the set $M$, whether $A$, $B$, $C$ lie in $M$, the area of $M$

:::formula
$|y| \le b$ means $-b \le y \le b$. With “and” we take the intersection. A boundary with $\le$ or $\ge$ is solid, a boundary with $<$ or $>$ dashed.
:::

**Rešitev:**

1. We write the second condition without the absolute value: $-2 \le y \le 2$.
2. The first condition gives a vertical strip between $x = -1$ and $x = 3$, the second a horizontal strip between $y = -2$ and $y = 2$. The intersection is a rectangle.
3. The boundaries: $x = -1$, $y = -2$ and $y = 2$ belong to the set (solid line), $x = 3$ does not (dashed). So the corners $(3, 2)$ and $(3, -2)$ are not in $M$.

:::risba graf
opis: The set M is a shaded rectangle from x = −1 to x = 3 and from y = −2 to y = 2. The left, upper and lower boundaries are solid, the right boundary x = 3 is dashed, and at the corners (3, 2) and (3, −2) there are empty circles. The point A(3, 0) lies on the dashed boundary, the point B(−1, −2) at the filled lower left corner, and the point C(1, 3) above the rectangle.
x: -2 .. 5
y: -3 .. 4
enako: da
pravokotnik: -1; -2 .. 3; 2 | siva črtkano
črta: 3; 2 -> -1; 2 -> -1; -2 -> 3; -2 | modra debelo
črta: 3; -2 -> 3; 2 | modra črtkano debelo
krog: 3; 2 | 0,12 | ozadje modra
krog: 3; -2 | 0,12 | ozadje modra
točka: 3; 0 | A(3, 0) | nad desno | rdeča
točka: -1; -2 | B(−1, −2) | pod levo | zelena
točka: 1; 3 | C(1, 3) | desno | rdeča
:::

4. The point $A(3, 0)$: $3 < 3$ does not hold, so $A \notin M$, although it lies on the boundary of the rectangle.
5. The point $B(-1, -2)$: $-1 \le -1 < 3$ and $|-2| = 2 \le 2$, both conditions hold, so $B \in M$.
6. The point $C(1, 3)$: $|3| = 3 > 2$, so $C \notin M$.
7. The area: the rectangle is $3 - (-1) = 4$ wide and $2 - (-2) = 4$ high, so the area is $4 \cdot 4 = 16$. The boundaries are lines without width, so they do not affect the area.
8. Answer: $M$ is the rectangle in the picture without its right boundary; $B \in M$, $A \notin M$, $C \notin M$; the area is $16$ square units.

## Pogoste napake

Most mistakes are not in the formulas but in the signs and the order.

- **The minus in front of a negative coordinate.** For $A(-2, 1)$ and $B(4, 9)$ someone calculates $4 - 2 = 2$. Correct is $4 - (-2) = 6$. Always write a negative coordinate in brackets.
- **Distance as the sum of the two shorter sides.** If you add $|x_B - x_A| + |y_B - y_A|$, you get the path “along the squares”, not the straight-line distance. For the differences $4$ and $3$ you would get $7$ instead of $5$. The two shorter sides are perpendicular, so Pythagoras' theorem applies.
- **The midpoint as half the difference.** $\dfrac{x_B - x_A}{2}$ is half the length in the $x$ direction, not the coordinate of the midpoint. The midpoint is an average: **add** the endpoints and divide by $2$.
- **Area without the half or with a negative sign.** The expression $u_1 v_2 - u_2 v_1$ is the signed area of a parallelogram, so it can be negative. The area of the triangle is **half** of its **absolute value**.
- **Swapped coordinates.** $T(3, -2)$ means first $3$ in the $x$ direction, then $-2$ in the $y$ direction. The point $(-2, 3)$ is a completely different point.
- **A condition for $x$ drawn horizontally.** The condition $x \ge 2$ bounds the set from the left (the points lie on the line $x = 2$ and to the right of it), so its boundary is the vertical line $x = 2$, not a horizontal one. With $|y| < 2$ do not forget the lower limit $y > -2$.

## Povzetek

- A **point** $T(x, y)$: first the **x-coordinate**, then the **y-coordinate**.
- The axes divide the plane into four **quadrants**.
- Write negative coordinates in brackets.

**Distance** $d = d(A, B)$ (Pythagoras' theorem for the shorter sides $|x_B - x_A|$ and $|y_B - y_A|$):

$$d = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$$

- The order of the points does not matter.

The **midpoint** is the average of the coordinates of the endpoints:

$$S_{AB}\left(\dfrac{x_A + x_B}{2}, \dfrac{y_A + y_B}{2}\right)$$

- From $A$ and $S_{AB}$ you get $B$: $x_B = 2x_S - x_A$, $y_B = 2y_S - y_A$.

**Area of a triangle** ($u_1, u_2$ and $v_1, v_2$ are the displacements from $A$ to $B$ and to $C$):

$$S = \frac{1}{2}|u_1 v_2 - u_2 v_1|$$

- Check: the surrounding rectangle minus the three triangles at the edges.
- An area of $0$ means that the points are **collinear**.

**Sets of points:**

- $x \ge a$ is a half-plane, $|y| < b$ is the strip $-b < y < b$.
- With “and” we take the intersection, with “or” the union.
- A boundary with $\le$, $\ge$ is solid, with $<$, $>$ dashed.

## Ponovitev

**Formule**
- $d(A, B) = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$ (learn by heart)
- $S_{AB}\left(\frac{x_A + x_B}{2}, \frac{y_A + y_B}{2}\right)$ (learn by heart)
- $x_B = 2x_S - x_A$, $y_B = 2y_S - y_A$ (learn by heart)
- $S = \frac{1}{2}|u_1 v_2 - u_2 v_1|$; $u$, $v$ are the displacements from $A$ to $B$ and to $C$; the formula sheet writes it with the coordinates of the vertices (formula sheet)
- $S = 0$: the points are collinear (learn by heart)

**Postopek**
1. Draw the points; write negative coordinates in brackets.
2. Calculate the differences of the coordinates, e.g. $x_B - x_A$ and $y_B - y_A$.
3. Substitute into the formula for the distance, midpoint or area.
4. Check the area: the surrounding rectangle minus the three triangles at the edges.

**Pazi na**
- Subtracting a negative coordinate: $4 - (-2) = 6$, not $2$.
- The distance is not the sum of the two shorter sides: use Pythagoras' theorem.
- The area of a triangle is half the absolute value of $u_1 v_2 - u_2 v_1$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

The points $A(2, -1)$ and $B(x_B, 5)$ are $10$ units apart. Calculate all possible values of $x_B$.

**Rešitev:**

1. By the distance formula: $\sqrt{(x_B - 2)^2 + (5 - (-1))^2} = 10$.
2. We square: $(x_B - 2)^2 + 36 = 100$, so $(x_B - 2)^2 = 64$.
3. $x_B - 2 = 8$ or $x_B - 2 = -8$, so $x_B = 10$ or $x_B = -6$.
4. Answer: $x_B = 10$ or $x_B = -6$, so $B(10, 5)$ or $B(-6, 5)$.

**Točkovanje:** 1 mark for the equation with the distance, 1 mark for $(x_B - 2)^2 = 64$, 1 mark for both solutions $x_B = 10$ and $x_B = -6$.

### Question 2: shorter structured question, 6 marks, Paper 1 (no calculator)

The points $A(-1, -3)$, $B(7, 3)$ and $C(-3, 8)$ are given.

a) Calculate the length of the line segment $AB$ and the coordinates of its midpoint $S_{AB}$. (2 marks)
b) Show that the triangle $ABC$ is isosceles with base $AB$. (2 marks)
c) Calculate the area of the triangle $ABC$ and from it the length of the altitude to the side $AB$. (2 marks)

**Rešitev:**

1. a) $d(A, B) = \sqrt{(7 - (-1))^2 + (3 - (-3))^2} = \sqrt{64 + 36} = \sqrt{100} = 10$.
2. a) $S_{AB}\left(\dfrac{-1 + 7}{2}, \dfrac{-3 + 3}{2}\right) = S_{AB}(3, 0)$.
3. b) $d(A, C) = \sqrt{(-3 - (-1))^2 + (8 - (-3))^2} = \sqrt{4 + 121} = \sqrt{125} = 5\sqrt{5}$.
4. b) $d(B, C) = \sqrt{(-3 - 7)^2 + (8 - 3)^2} = \sqrt{100 + 25} = \sqrt{125} = 5\sqrt{5}$. The sides $AC$ and $BC$ are equally long, so the triangle is isosceles with base $AB$.
5. c) The displacement from $A$ to $B$: $u_1 = 8$, $u_2 = 6$; the displacement from $A$ to $C$: $v_1 = -2$, $v_2 = 11$. The area is $S = \dfrac{1}{2}\,|8 \cdot 11 - 6 \cdot (-2)| = \dfrac{1}{2} \cdot |88 + 12| = 50$.
6. c) The area is half the product of the base and the height, so the altitude to $AB$ is equal to $\dfrac{2S}{d(A, B)} = \dfrac{100}{10} = 10$.
7. Check: in an isosceles triangle the altitude to the base meets it at its midpoint, and indeed $d(C, S_{AB}) = \sqrt{(3 - (-3))^2 + (0 - 8)^2} = \sqrt{36 + 64} = 10$.
8. Answer: $d(A, B) = 10$, $S_{AB}(3, 0)$; $d(A, C) = d(B, C) = 5\sqrt{5}$; the area is $50$ square units, and the altitude to $AB$ measures $10$ units.

**Točkovanje:** a) 1 mark for $d(A, B) = 10$, 1 mark for $S_{AB}(3, 0)$; b) 1 mark for $d(A, C) = 5\sqrt{5}$, 1 mark for $d(B, C) = 5\sqrt{5}$ with the conclusion that the triangle is isosceles; c) 1 mark for the area $50$, 1 mark for the altitude $10$.

### Oral question 1

:::premisli
Derive the formula for the distance between the points $A(x_A, y_A)$ and $B(x_B, y_B)$ in a rectangular coordinate system.
---
From the point $A$ we go horizontally to the point $(x_B, y_A)$ and then vertically to $B$, which gives a right-angled triangle with hypotenuse $AB$. Its shorter sides measure $|x_B - x_A|$ and $|y_B - y_A|$. By Pythagoras' theorem $d(A, B)^2 = |x_B - x_A|^2 + |y_B - y_A|^2$, and the square of an absolute value is equal to the square of the difference. So $d(A, B) = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$.
:::

### Oral question 2

:::premisli
How do we use the signs of the coordinates to find out in which quadrant the point $T(x, y)$ lies?
---
The coordinate axes divide the plane into four quadrants, which we count anticlockwise. In the first quadrant both coordinates are positive, in the second $x < 0$ and $y > 0$. In the third quadrant both coordinates are negative, in the fourth $x > 0$ and $y < 0$. Points on the coordinate axes do not lie in any quadrant.
:::

### Oral question 3

:::premisli
How do we use the formula for the area of a triangle to check whether three points lie on the same line, and why does this work?
---
For the points $A$, $B$, $C$ we calculate the displacements $u_1, u_2$ from $A$ to $B$ and $v_1, v_2$ from $A$ to $C$, and the area $S = \frac{1}{2}|u_1 v_2 - u_2 v_1|$. If the points lie on the same line, the triangle flattens into a line segment and has the area $0$. The converse also holds: the area is $0$ exactly when the points are collinear. So the points are on the same line exactly when $u_1 v_2 - u_2 v_1 = 0$.
:::

## Drugače: Na sliki

On squared paper draw the points $A$ and $B$, and from $A$ go along the lines of the exercise book: first horizontally, then vertically to $B$. The squares you count give the two shorter sides, and the slanted line $AB$ is the hypotenuse. The distance is always shorter than the path along the squares, unless the points lie on the same horizontal or vertical line.

For the midpoint imagine shining a light on the line segment $AB$ from above. Its shadow on the $x$-axis extends from $x_A$ to $x_B$, and the middle of the shadow is exactly below the middle of the line segment. The same holds for the shadow on the $y$-axis. That is why we look for the middle on each axis separately.

For the area draw a rectangle around the triangle, as if you were cutting a triangular panel out of a rectangular board. The offcuts are three right-angled triangles along the edges. The area of the panel is the area of the board minus the offcuts.

## Drugače: Bolj natančno

The distance formula is Pythagoras' theorem written with coordinates. Since we square, the sign of the difference does not matter, and so $(x_B - x_A)^2 = |x_B - x_A|^2$. A special case is the distance of a point $T(x, y)$ from the origin, $\sqrt{x^2 + y^2}$.

We prove that $S_{AB}$ really is the middle by using displacements. The displacement from $A$ to $S_{AB}$ is $\left(\dfrac{x_B - x_A}{2}, \dfrac{y_B - y_A}{2}\right)$, the same as the displacement from $S_{AB}$ to $B$. Both are exactly half of the displacement from $A$ to $B$, so the point $S_{AB}$ lies on the line segment and is equally far from both endpoints.

In the area formula the expression $u_1 v_2 - u_2 v_1$ is the area of the parallelogram spanned by the displacements from $A$ to $B$ and from $A$ to $C$, together with a sign. The triangle is half of this parallelogram. The sign tells us the direction of travel: if the vertices $A$, $B$, $C$ follow one another anticlockwise, the expression is positive, and clockwise it is negative. That is why we take the absolute value. The formula works no matter which vertex you take as the starting point of the displacements.

## Preveri se

? A line segment has the endpoints $A(-2, 3)$ and $B(4, 3)$. Which description of the picture matches it?
- A vertical line segment of length $6$.
~ It is the second coordinates that are equal, not the first. The points are at the same height, so the line segment is horizontal.
+ A horizontal line segment of length $6$, above the $x$-axis.
- A horizontal line segment of length $2$, above the $x$-axis.
~ This is $4 + (-2)$. The length is the difference: $4 - (-2) = 6$.
- A horizontal line segment of length $6$, below the $x$-axis.
~ The second coordinate is $3 > 0$, so the line segment is above the $x$-axis.
> Both points have $y = 3$, so they lie on a horizontal line above the $x$-axis. The length is $|4 - (-2)| = 6$.

? (no calculator) Estimate the distance between $O(0, 0)$ and $T(7, 7)$. Enter the whole number closest to it.
= 10 | 0
~ 7 | This is only one shorter side. The hypotenuse is longer than either of them.
~ 14 | This is the sum of the two shorter sides, the path along the squares. The slanted path is shorter.
~ 49 | This is $7^2$, the square of one difference. The other square and the root are missing.
> $d = \sqrt{49 + 49} = \sqrt{98} \approx 9.9$, which is almost $10$. Since $\sqrt{100} = 10$, the distance is slightly less than $10$.

? Why does it not matter in the distance formula which point you take first?
- Because negative coordinates do not count in a distance.
~ Negative coordinates do count: $4 - (-2) = 6$, not $2$. Ignoring them is a common mistake.
+ Because we square the differences, and opposite numbers have equal squares.
- Because we always subtract the smaller coordinate from the larger one.
~ The formula does not require this. You can get a negative difference, but squaring makes it positive.
> $(x_A - x_B)^2 = (x_B - x_A)^2$, because they differ only in sign. So $d(A, B) = d(B, A)$.

? The midpoint of the line segment $AB$ is $S_{AB}(1, -2)$, and one endpoint is $A(-3, 4)$. Where is the endpoint $B$?
- $B(-1, 1)$
~ This is the midpoint of the line segment $AS_{AB}$. The point $S_{AB}$ is the middle, and $B$ is the same distance further on.
+ $B(5, -8)$
- $B(4, -6)$
~ This is only the displacement from $A$ to $S_{AB}$. You have to add it to the point $S_{AB}$, not take it as a point.
- $B(-1, 0)$
~ You calculated $2x_S + x_A$ and $2y_S + y_A$. From $x_A + x_B = 2x_S$ it follows that $x_B = 2x_S - x_A$: you subtract the point $A$.
> $x_B = 2 \cdot 1 - (-3) = 5$ and $y_B = 2 \cdot (-2) - 4 = -8$. Check: $\dfrac{-3 + 5}{2} = 1$ and $\dfrac{4 + (-8)}{2} = -2$.

? A joiner hammered three nails into the points $A(-1, -1)$, $B(1, 2)$ and $C(5, 8)$. Can he stretch a straight string that passes through all three?
- No, because the area of the triangle $ABC$ is equal to $9$.
~ You get this if you calculate only $\frac{1}{2} u_1 v_2 = \frac{1}{2} \cdot 2 \cdot 9$ and forget to subtract $u_2 v_1 = 3 \cdot 6$.
- No, because the distances $AB$ and $BC$ are different.
~ Points on a line can be spaced in any way. Different distances do not mean that they are not on a line.
+ Yes, because the area of the triangle $ABC$ is equal to $0$.
- Yes, because all three points are in quadrant I.
~ The point $A(-1, -1)$ is in quadrant III. In any case the quadrant does not tell us whether points are on a line.
> $u_1 = 2$, $u_2 = 3$, $v_1 = 6$, $v_2 = 9$; $S = \frac{1}{2}|2 \cdot 9 - 3 \cdot 6| = 0$. The points are collinear, and the string passes through all three.

? Which condition describes the shaded set of points in the picture?
:::risba graf
opis: A shaded vertical strip between the lines x = −2 and x = 1 that continues upwards and downwards beyond the edge of the picture. The left boundary x = −2 is dashed, the right boundary x = 1 is solid.
x: -4 .. 3
y: -3 .. 3
enako: da
pravokotnik: -2; -3 .. 1; 3 | siva črtkano
črta: -2; -3 -> -2; 3 | modra črtkano debelo
črta: 1; -3 -> 1; 3 | modra debelo
napis: -2; 2 | x = −2 | levo
napis: 1; 2 | x = 1 | desno
:::
- $-2 \le x < 1$
~ You swapped the boundaries. The right boundary $x = 1$ is solid, so $\le$ holds there; the left boundary is dashed, so $x > -2$.
+ $-2 < x \le 1$
- $-2 < y \le 1$
~ The boundaries are vertical lines, which limit $x$, not $y$. A condition for $y$ would give a horizontal strip.
- $x > -2$ or $x \le 1$
~ With “or” one condition is enough, and every point of the plane satisfies at least one. For a strip you need “and”.
> The strip lies between vertical lines, so the condition is for $x$. The left boundary is dashed ($x > -2$), the right one solid ($x \le 1$).

? (no calculator) How many points with integer coordinates lie in the set of points with $-1 \le x < 3$ and $|y| < 2$?
= 12 | 0
~ 25 | You counted all the boundaries: $x = 3$ does not belong to the set ($x < 3$), and neither does $y = \pm 2$ ($|y| < 2$).
~ 20 | You also counted $y = -2$ and $y = 2$. With $|y| < 2$ only $y = -1, 0, 1$ are allowed.
~ 15 | You also counted $x = 3$, but the condition is $x < 3$. The first coordinate can be $-1$, $0$, $1$ or $2$.
> For $x$ the possible values are $-1$, $0$, $1$, $2$ (four values), and for $y$ they are $-1$, $0$, $1$ (three values). Altogether there are $4 \cdot 3 = 12$ points.

<<RACUN
resi: (x-2)^2+(5-(-1))^2=100 | x | -6, 10
vrednost: 100-36 | 64
vrednost: sqrt((7-(-1))^2+(3-(-3))^2) | 10
vrednost: (-1+7)/2 | 3
vrednost: (-3+3)/2 | 0
enako: sqrt((-3-(-1))^2+(8-(-3))^2) | 5*sqrt(5)
enako: sqrt((-3-7)^2+(8-3)^2) | 5*sqrt(5)
vrednost: abs(8*11-6*(-2))/2 | 50
vrednost: 2*50/10 | 10
vrednost: sqrt((3-(-3))^2+(0-8)^2) | 10
neenacba: abs(y)<2 | y | (-2, 2)
vrednost: (3-(-1))*(2-(-2)) | 16
vrednost: 4*3 | 12
>>

:::simboli
A, B, C | points (vertices, endpoints) | | | 
T | any point | | | 
O | origin | | | $O(0, 0)$
x, y | coordinates of a point (x-coordinate, y-coordinate) | | | 
x_A, y_A | coordinates of the point $A$ | | | 
x_B, y_B | coordinates of the point $B$ | | | 
x_C, y_C | coordinates of the point $C$ | | | 
d | distance between two points | d(A, B) = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2} | | 
S_{AB} | midpoint of the line segment $AB$ | | | the coordinates are the averages of the coordinates of the endpoints
x_S | first coordinate of the midpoint | x_S = \frac{x_A + x_B}{2} | | 
y_S | second coordinate of the midpoint | y_S = \frac{y_A + y_B}{2} | | 
u_1, u_2 | displacement from $A$ to $B$ | u_1 = x_B - x_A | | $u_2 = y_B - y_A$
v_1, v_2 | displacement from $A$ to $C$ | v_1 = x_C - x_A | | $v_2 = y_C - y_A$
S | area of the triangle | S = \frac{1}{2}\left\lvert u_1 v_2 - u_2 v_1 \right\rvert | | square units; $0$ for collinear points
V | amount of wood stain | V = \frac{S}{6\,\text{m}^2} \cdot 1\,\text{L} | L |
b | limit in the condition $\lvert y \rvert \le b$ or $\lvert y \rvert < b$ | | | $\lvert y \rvert \le b$ means $-b \le y \le b$
M | set of points given by conditions | | | 
:::
