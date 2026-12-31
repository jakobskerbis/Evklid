---
izvirnik: a06ea7e1e762
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A retail chain has three shops in a town. It wants to place a new warehouse so that the delivery van has the same distance to drive to each shop, since every kilometre driven costs the same. At the other end of the town a popcorn seller is looking for a place for a stall on a triangular square surrounded by three streets. He would like to stand equally close to all three pavements so that customers from every street can see him equally well.

The problems look different: the first time we measure the distance to three points, the second time to three lines. But they hide the same idea. All the points that are equally far from two things lie on a line. Two conditions determine the intersection of two lines, and the third condition is then satisfied by itself. That is why the three lines meet at one point, although three random lines would almost always enclose a small triangle.

Such points are called the **special points of a triangle**. In competitions they are in the background of almost every problem in triangle geometry. Anyone who knows their positions and ratios often solves a problem in two lines instead of two pages.

## Razlaga

**1. One example to the end.** We place the shops in a coordinate system with a unit of one kilometre: $A(0, 0)$, $B(8, 0)$ and $C(2, 6)$.

*The warehouse.* We are looking for a point $O(x, y)$. The points equally far from $A$ and $B$ lie on the **perpendicular bisector of the side** $AB$. This is the line through the midpoint of $AB$ perpendicular to $AB$, here $x = 4$. We write the condition $|OA| = |OC|$ with the squares of the distances: $x^2 + y^2 = (x - 2)^2 + (y - 6)^2$. After cancelling, the equation $x + 3y = 10$ remains. For $x = 4$ we get $y = 2$. The warehouse stands at $O(4, 2)$, and it is $\sqrt{4^2 + 2^2} = \sqrt{20} \approx 4.47$ km to each shop.

:::premisli
The point $O$ was determined by just the conditions $|OA| = |OB|$ and $|OA| = |OC|$. Why do we not need to check separately whether $O$ also lies on the perpendicular bisector of the side $BC$?
---
From the two conditions it follows that $|OB| = |OA| = |OC|$, so $|OB| = |OC|$. And this means exactly that $O$ lies on the perpendicular bisector of $BC$. The third line goes through the intersection of the first two by itself.
:::

*The centroid.* A **median** is the line segment from a vertex to the midpoint of the opposite side. The intersection of the medians, the **centroid** $T$, has as its coordinates the averages of the coordinates of the vertices: $T\left(\frac{10}{3}, 2\right)$, since $\frac{0 + 8 + 2}{3} = \frac{10}{3}$ and $\frac{0 + 0 + 6}{3} = 2$.

*The orthocentre.* The **altitude** from a vertex is the perpendicular to the opposite side. The altitude from $C$ is the vertical line $x = 2$. The side $BC$ has the direction $(-6, 6)$, and the direction perpendicular to it is $(1, 1)$, so the altitude from $A$ is the line $y = x$. They meet at the **orthocentre** $V(2, 2)$.

And now a surprise: all three points have the second coordinate $2$, so they lie on the same line. What is more, $|VT| = \frac{10}{3} - 2 = \frac{4}{3}$ and $|TO| = 4 - \frac{10}{3} = \frac{2}{3}$, so $T$ is between $V$ and $O$, and $|VT| = 2\,|TO|$.

:::risba skica
opis: The triangle A(0, 0), B(8, 0), C(2, 6) with its circumcircle with centre O(4, 2). The three altitudes, which meet at V(2, 2), are drawn dashed. The centroid T is at x = 10/3. The points V, T and O lie on the horizontal line y = 2, which is the Euler line.
območje: -1; -3 .. 9; 7
enota: 30
krog: 4; 2 | 4,47 | siva
lik: 0; 0 -> 8; 0 -> 2; 6 | modra
črta: 2; 6 -> 2; 0 | oranžna črtkano
črta: 0; 0 -> 4; 4 | oranžna črtkano
črta: 8; 0 -> 0,8; 2,4 | oranžna črtkano
črta: -0,5; 2 -> 8,5; 2 | zelena debelo
pravikot: 2; 0 | 2; 6 | 8; 0
točka: 0; 0 | A | levo
točka: 8; 0 | B | desno
točka: 2; 6 | C | nad
točka: 2; 2 | V | nad levo
točka: 3,33; 2 | T | pod
točka: 4; 2 | O | nad desno
podnapis: Altitudes (dashed) and the Euler line y = 2 (thick)
:::

**2. Generalising, step by step.** Is this a coincidence of the chosen numbers? No. Every observation from the example holds in every triangle.

- **Perpendicular bisectors of the sides.** The reasoning from the first “Think” holds for every triangle: the bisectors meet at the point $O$, which is equally far from all the vertices. The circle with centre $O$ through the vertices is the **circumcircle**, and its radius is $R$:

$$|OA| = |OB| = |OC| = R$$

- **Angle bisectors.** A point on the bisector of an angle is equally far from both arms. The same reasoning as above gives the intersection $S$, equally far from all the sides: this is the centre of the **incircle** with the radius $r$. We cut the triangle into the triangles $SBC$, $SCA$ and $SAB$, which all have the height $r$. We add up the areas and get the link with the **semi-perimeter** $s$:

$$P = r \cdot s, \quad s = \frac{a + b + c}{2}$$

- **Medians.** Let $M_a$, $M_b$ and $M_c$ be the midpoints of the sides $BC$, $CA$ and $AB$, and the point $T$ the intersection of the medians $AM_a$ and $BM_b$. The midline $M_aM_b$ is parallel to $AB$ and half as long. So the triangles $TAB$ and $TM_aM_b$ are similar in the ratio $2 : 1$, and therefore $|AT| = 2\,|TM_a|$. The same reasoning for $AM_a$ and $CM_c$ gives an intersection that also divides $AM_a$ in the ratio $2 : 1$, so it is the same point $T$. In coordinates:

$$T = \left(\frac{x_A + x_B + x_C}{3},\ \frac{y_A + y_B + y_C}{3}\right)$$

- **Altitudes.** Through each vertex we draw a parallel to the opposite side. This gives a triangle twice as large, in which each vertex of $ABC$ is the midpoint of a side (this comes from the parallelograms). So the altitudes of the triangle $ABC$ are the perpendicular bisectors of the sides of the larger triangle, and these meet at one point.

- **The Euler line.** Because $T$ divides each median in the ratio $2 : 1$, the **enlargement** with centre $T$ and scale factor $-\frac{1}{2}$ maps $A$ to $M_a$, $B$ to $M_b$ and $C$ to $M_c$: it sends every point $X$ to the other side of $T$, to half the distance from $T$. An enlargement preserves the directions of lines. The altitude through $A$ (perpendicular to $BC$) is mapped to the line through $M_a$ perpendicular to $BC$, which is the perpendicular bisector of the side $BC$. All the altitudes go to the perpendicular bisectors, so $V$ goes to $O$. The points $V$, $T$ and $O$ lie on the **Euler line**, $T$ is between them and we have

$$|VT| = 2\,|TO|$$

The same enlargement maps the line segment $AV$ to the line segment $M_aO$, which is half as long. This is a very useful tool:

$$|AV| = 2\,|OM_a|$$

:::premisli
In an isosceles triangle $|CA| = |CB|$. Predict where the Euler line lies and whether the centre of the incircle $S$ is on it too.
---
On the axis of symmetry through $C$. The axis is at once the perpendicular bisector of the side $AB$, an altitude, a median and the bisector of the angle at $C$, so $O$, $V$, $T$ and also $S$ are on it. In a scalene triangle $S$ does not lie on the Euler line.
:::

**3. Where the points lie.** The position depends on the largest angle:

| Point | acute | right-angled | obtuse |
|---|---|---|---|
| $O$ | inside | midpoint of the hypotenuse | outside |
| $V$ | inside | vertex of the right angle | outside |
| $T$, $S$ | inside | inside | inside |

For a right-angled triangle this is Thales' theorem: the hypotenuse is a diameter of the circumcircle. In the simulation below (Special points of a triangle) turn on all four points and drag the vertex $C$ so that the angle at it is obtuse. Watch which points leave the triangle and that $O$, $T$ and $V$ stay on one line.

## Rešeni primeri

### Example 1 (easier): the plot of a shopping centre

A shopping centre stands on a plot in the shape of a right-angled triangle with the two shorter sides $60\,\mathrm{m}$ and $80\,\mathrm{m}$ and the hypotenuse $100\,\mathrm{m}$. On the plot they want the largest possible round paved area that does not go over the edge; paving costs €$30$ per $\mathrm{m}^2$. An advertising column should be equally far from all three corners. What is the radius of the paved area, how much does the paving cost and how far is the column from the corners?

**Podatki:** $a = 60\,\mathrm{m}$, $b = 80\,\mathrm{m}$, $c = 100\,\mathrm{m}$, $\gamma = 90^\circ$, price €$30$/$\mathrm{m}^2$
**Iščemo:** the radius of the paved area $r$, the cost of the paving, the distance $R$ from the column to the corners

:::formula
$r = \dfrac{P}{s}$, where $P = \dfrac{a \cdot b}{2}$ and $s = \dfrac{a + b + c}{2}$; for a right-angled triangle $R = \dfrac{c}{2}$
:::

**Rešitev:**

1. The largest circle in a triangle is the inscribed circle: it touches all three sides, so it cannot be made any larger.
2. The area of the plot: $P = \frac{60 \cdot 80}{2} = 2400\,\mathrm{m}^2$, because each of the two shorter sides is the height for the other.
3. Semi-perimeter: $s = \frac{60 + 80 + 100}{2} = 120\,\mathrm{m}$.
4. Radius: $r = \frac{2400}{120} = 20\,\mathrm{m}$.
5. The area of the paved part is $\pi \cdot 20^2 \approx 1256.64\,\mathrm{m}^2$, and the paving costs $1256.64 \cdot 30 \approx 37\,699$ euros.
6. By Thales' theorem $O$ is the midpoint of the hypotenuse, so $R = \frac{100}{2} = 50\,\mathrm{m}$.
7. Answer: the paved area has the radius $20\,\mathrm{m}$, the paving costs about €$37\,700$, and the column is $50\,\mathrm{m}$ from each corner.

### Example 2: the orthocentre without intersecting altitudes

A triangle has the vertices $A(0, 0)$, $B(10, 0)$ and $C(4, 8)$. Determine the orthocentre $V$ with the help of the Euler line and check the result with one altitude.

**Podatki:** $A(0, 0)$, $B(10, 0)$, $C(4, 8)$
**Iščemo:** the coordinates of the orthocentre $V$

:::formula
From $|VT| = 2\,|TO|$ and the position of $T$ between $V$ and $O$ it follows that $T - V = 2(O - T)$, so $V = 3T - 2O$ (coordinate by coordinate).
:::

**Rešitev:**

1. Centroid: $x_T = \frac{0 + 10 + 4}{3} = \frac{14}{3}$, $y_T = \frac{0 + 0 + 8}{3} = \frac{8}{3}$.
2. The perpendicular bisector of $AB$ is $x = 5$. The condition $|OA| = |OC|$ gives $x^2 + y^2 = (x - 4)^2 + (y - 8)^2$, and after cancelling $x + 2y = 10$. For $x = 5$ we have $y = 2.5$, so $O(5, 2.5)$.
3. By the Euler line: $x_V = 3 \cdot \frac{14}{3} - 2 \cdot 5 = 4$ and $y_V = 3 \cdot \frac{8}{3} - 2 \cdot 2.5 = 3$.
4. Check: the altitude from $C$ is the vertical line $x = 4$, because $AB$ lies on the $x$ axis; $V$ is on it. The vector $\overrightarrow{AV} = (4, 3)$ is perpendicular to $\overrightarrow{BC} = (-6, 8)$, since $4 \cdot (-6) + 3 \cdot 8 = 0$.
5. Answer: the orthocentre is $V(4, 3)$.

### Example 3 (harder): the distance from a vertex to the orthocentre

An acute triangle $ABC$ has a circumcircle with the radius $5$, and the side $BC$ measures $8$. How far is the orthocentre $V$ from the vertex $A$? Show also that the answer does not depend on where on the circle $A$ lies.

**Podatki:** $R = 5$, $a = |BC| = 8$, the triangle is acute
**Iščemo:** the distance $|AV|$ and a justification that it does not depend on the position of $A$

:::formula
$|AV| = 2\,|OM_a|$, and we get the distance $|OM_a|$ with Pythagoras' theorem in the triangle $OM_aB$.
:::

**Rešitev:**

1. The midpoint $M_a$ of the side $BC$: $|BM_a| = \frac{8}{2} = 4$.
2. The point $O$ lies on the perpendicular bisector of $BC$, so $OM_a \perp BC$. In the right-angled triangle $OM_aB$ the hypotenuse is $|OB| = R$: $|OM_a| = \sqrt{5^2 - 4^2} = 3$.
3. From Euler's enlargement: $|AV| = 2 \cdot 3 = 6$.
4. Independence of $A$: the points $O$ and $M_a$ are already determined by the circle and the chord $BC$, and we did not use the vertex $A$ in the calculation at all. When $A$ moves along the circle, $V$ moves too, but the distance stays the same: all acute triangles with this circumcircle and this side $BC$ have $|AV| = 6$.
5. Answer: the orthocentre is $6$ units from the vertex $A$.

### Example 4 – your turn

An acute triangle has a circumcircle with the radius $13$, and the side $BC$ measures $24$. Calculate $|AV|$.

**Podatki:** $R = 13$, $a = |BC| = 24$, the triangle is acute
**Iščemo:** the distance $|AV|$

:::formula
$|OM_a| = \sqrt{R^2 - \left(\dfrac{a}{2}\right)^2}$, then $|AV| = 2\,|OM_a|$
:::

**Rešitev:**

1. Half of the side: $|BM_a| = \frac{24}{2} = 12$.
2. Calculate $|OM_a|$ and then $|AV|$, then check:

:::premisli
What are $|OM_a|$ and $|AV|$?
---
$|OM_a| = \sqrt{13^2 - 12^2} = \sqrt{25} = 5$ and $|AV| = 2 \cdot 5 = 10$.
:::

## Pogoste napake

- **Perpendicular bisectors instead of angle bisectors.** “I get the centre of the incircle from the perpendicular bisectors of the sides.” The perpendicular bisectors of the sides give the point equally far from the *vertices* ($O$). Being equally far from the *sides* requires the angle bisectors ($S$).
- **The centroid in the middle of a median.** The centroid is not the midpoint of a median. It divides it in the ratio $2 : 1$, with the longer part at the vertex. The same on the Euler line: $T$ is twice as far from $V$ as from $O$, not the other way round.
- **“The altitudes always meet inside the triangle.”** In an obtuse triangle only the lines of the altitudes meet, and they do so outside, beyond the obtuse angle. So when drawing, always extend the altitudes to lines.
- **All four points on the Euler line.** $O$, $T$ and $V$ lie on it. The centre of the incircle $S$ lies on it only in an isosceles triangle.
- **The perimeter instead of the semi-perimeter.** The relationship is $P = r \cdot s$ with the semi-perimeter $s$. Anyone who substitutes the whole perimeter gets half of the correct radius.

## Povzetek

- The perpendicular bisectors of the sides meet at $O$, the centre of the circumcircle ($|OA| = |OB| = |OC| = R$); the angle bisectors at $S$, the centre of the incircle, $P = r \cdot s$.
- The medians meet at the centroid $T$, which divides each one in the ratio $2 : 1$ from the vertex; the coordinates of $T$ are the averages of the coordinates of the vertices.
- The lines of the altitudes meet at the orthocentre $V$; in an obtuse triangle $V$ and $O$ are outside.
- The idea of the proof: the third line goes through the intersection of the first two, because the third equality follows from two; the altitudes are the perpendicular bisectors of the sides of a triangle twice as large.
- The Euler line: $V$, $T$, $O$ are collinear, $|VT| = 2\,|TO|$, $V = 3T - 2O$; in addition $|AV| = 2\,|OM_a|$ (the enlargement with centre $T$ and scale factor $-\frac{1}{2}$).

## Drugače: Z analogijo

Imagine that customers always go to the nearest of the three shops. The perpendicular bisector of the side $AB$ is then the **border** between the “territory” of shop $A$ and that of shop $B$: a customer on it does not mind which one they go to. Three shops have three borders. Where two borders meet, the customer does not mind which of all three they choose, so the third border goes through the same point too. This is the point $O$.

Imagine the centroid as a balance point: cut a triangle out of cardboard and place it on the tip of a pencil. You find the balance exactly at $T$, as with the average of the prices in a shopping basket, where each price counts equally.

Euler's enlargement is like photocopying with a reduction to $50\,\%$ and a turn of $180^\circ$ about $T$. The copy of the triangle is the triangle of the midpoints, the copies of the altitudes are the perpendicular bisectors of the sides, and the copy of the point $V$ is the point $O$. Because the copy lies on the opposite side of $T$ and is half the size, we get $|VT| = 2\,|TO|$.

## Drugače: Bolj natančno

**A proof with vectors.** We place the origin at $O$ and write the vertices as the vectors $\vec{a}$, $\vec{b}$, $\vec{c}$ with $|\vec{a}| = |\vec{b}| = |\vec{c}| = R$. Let $\vec{v} = \vec{a} + \vec{b} + \vec{c}$. Then $(\vec{v} - \vec{a}) \cdot (\vec{b} - \vec{c}) = (\vec{b} + \vec{c}) \cdot (\vec{b} - \vec{c}) = R^2 - R^2 = 0$. So the point $\vec{v}$ lies on the altitude from $A$ and likewise on the other two: this is $V$. Because $\vec{t} = \frac{\vec{a} + \vec{b} + \vec{c}}{3}$, we have $\vec{v} = 3\vec{t}$, which is exactly the Euler line with the ratio $2 : 1$.

**Additional facts for competitions.**

- The reflection of $V$ in the side $BC$ lies on the circumcircle; in an acute triangle $\angle BVC = 180^\circ - \alpha$.
- The midpoint of the line segment $VO$ is the centre of the nine-point circle with the radius $\frac{R}{2}$: it goes through the midpoints of the sides, the feet of the altitudes and the midpoints of the line segments $AV$, $BV$, $CV$.
- Euler's formula $|OS|^2 = R^2 - 2Rr$ gives the inequality $R \ge 2r$; equality holds only in an equilateral triangle, where all the special points coincide.
- From the sine rule and $P = \frac{1}{2} b c \sin\alpha$ it follows that $R = \frac{abc}{4P}$.

## Preveri se

? A seller would like to set up a stall on a triangular square between three streets so that it is equally far from all three streets. Which point of the triangle is he looking for?
- The centre of the circumcircle $O$
~ The point $O$ is equally far from the vertices (the corners of the square), not from the sides (the streets).
+ The centre of the incircle $S$
- The centroid $T$
~ The centroid is the balance point; it is equally far from the sides only in an equilateral triangle.
- The orthocentre $V$
~ The orthocentre can even be outside the square, and in general it is not equally far from the sides.
> A point on the bisector of an angle is equally far from both arms, so the intersection of the angle bisectors $S$ is equally far from all three sides.

? A triangle is acute. We move the vertex $C$ towards the side $AB$ until the angle $\gamma$ becomes obtuse. What happens to the orthocentre $V$?
- It stays in the triangle, since it is the intersection of the altitudes.
~ With an obtuse angle only the lines of the altitudes meet, and they do so outside the triangle.
- It comes to the side $AB$.
~ $V$ would be on the side $AB$ only at the vertex $A$ or $B$, so with a right angle there, not at $C$.
+ When $\gamma = 90^\circ$ it is at the vertex $C$, then it leaves the triangle beyond $C$.
- It does not move, since the side $AB$ does not move.
~ $V$ depends on all three altitudes, and the altitudes from $A$ and $B$ turn as $C$ moves.
> With a right angle at $C$ the two shorter sides are altitudes, so $V = C$. When the angle becomes obtuse, the lines of the altitudes meet outside, beyond the vertex $C$.

? Put in order the steps of the proof that the lines of the altitudes of the triangle $ABC$ meet at one point.
1. Draw a parallel to the opposite side through each vertex.
2. The parallels enclose a larger triangle $A_1B_1C_1$.
3. From the parallelograms it follows that $A$ is the midpoint of $B_1C_1$ (and similarly for $B$ and $C$).
4. The altitude from $A$ is perpendicular to $B_1C_1$, so it is the perpendicular bisector of the side $B_1C_1$.
5. The perpendicular bisectors of the sides of the triangle $A_1B_1C_1$ meet at one point, so the altitudes of $ABC$ do too.
> The altitudes of the triangle $ABC$ are the perpendicular bisectors of the sides of a triangle twice as large, and for perpendicular bisectors we already know that they are concurrent.

? The picture shows the Euler line of a triangle as a number line. The orthocentre $V$ is at $1$, the centroid $T$ at $4$. At which number is the centre of the circumcircle $O$?
:::risba premica
opis: A number line from 0 to 10. The orthocentre V is marked at 1, the centroid T at 4.
od: 0
do: 10
točka: 1 | V
točka: 4 | T
:::
= 5.5 | 0.01
~ 7 | The centroid is not the midpoint of the line segment $VO$: $|VT| = 2\,|TO|$, not $|VT| = |TO|$.
~ 10 | You turned the ratio round. $T$ is closer to $O$: $|TO|$ is half of $|VT|$, not twice as much.
> $|VT| = 3$, so $|TO| = \frac{3}{2}$ and $O$ lies at $4 + 1.5 = 5.5$.

? A triangular plot has the sides $13\,\mathrm{m}$, $14\,\mathrm{m}$ and $15\,\mathrm{m}$, and the altitude to the side $14\,\mathrm{m}$ measures $12\,\mathrm{m}$. What is the radius of the largest round table that we can place on the plot?
= 4 m | 0.01
~ 2 | You divided by the whole perimeter $42\,\mathrm{m}$. In $P = r \cdot s$, $s$ is the semi-perimeter.
~ 8 | You doubled the area. $P = \frac{14 \cdot 12}{2} = 84\,\mathrm{m}^2$, then $r = \frac{84}{21}$.
> The largest circle is the inscribed one: $P = \frac{14 \cdot 12}{2} = 84\,\mathrm{m}^2$, $s = 21\,\mathrm{m}$, $r = \frac{84}{21} = 4\,\mathrm{m}$.

<<RACUN
vrednost: sqrt(4^2+2^2) | 4.47
vrednost: (0+8+2)/3 | 10/3
vrednost: 10/3-2 | 4/3
vrednost: 4-10/3 | 2/3
resi: x+3*y=10, x=4 | x, y | x=4, y=2
vrednost: 60*80/2 | 2400
vrednost: 2400/120 | 20
vrednost: pi*20^2*30 | 37699.11
resi: x+2*y=10, x=5 | x, y | x=5, y=2.5
vrednost: 3*14/3-2*5 | 4
vrednost: 3*8/3-2*2.5 | 3
vrednost: 4*(-6)+3*8 | 0
vrednost: sqrt(5^2-4^2) | 3
vrednost: 2*sqrt(13^2-12^2) | 10
vrednost: 4+3/2 | 5.5
vrednost: (14*12/2)/21 | 4
>>

:::simboli
O | centre of the circumcircle | | | intersection of the perpendicular bisectors of the sides
R | radius of the circumcircle | | | distance from $O$ to the vertices
A, B, C | vertices of the triangle | | |
S | centre of the incircle | | | intersection of the angle bisectors
r | radius of the incircle | r = \frac{P}{s} | |
P | area of the triangle | P = r \cdot s | |
s | semi-perimeter | s = \frac{a + b + c}{2} | |
a, b, c | lengths of the sides $BC$, $CA$, $AB$ | | |
T | centroid | | | divides a median in the ratio $2 : 1$
x_A, x_B, x_C | first coordinates of the vertices | | |
y_A, y_B, y_C | second coordinates of the vertices | | |
V | orthocentre | | | intersection of the lines of the altitudes
M_a, M_b, M_c | midpoints of the sides $BC$, $CA$, $AB$ | | |
\alpha | interior angle at the vertex $A$ | | ^\circ |
\gamma | interior angle at the vertex $C$ | | ^\circ |
:::
