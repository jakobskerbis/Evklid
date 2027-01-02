---
izvirnik: 21436b1a4ca0
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On the day a probe is launched, the Earth is about $150$ million km from the Sun, and Mars $228$ million km. A phone app claims that the distance between the two planets that day is $400$ million km. Is this possible at all? And $50$ million km?

You get the answer without astronomical tables. The Sun, the Earth and Mars are the vertices of a triangle, which may also be flattened into a line segment. So the Earth–Mars distance cannot be greater than $150 + 228 = 378$ million km or smaller than $228 - 150 = 78$ million km. Neither of the two distances is therefore possible.

This simple idea, the **triangle inequality**, is, together with reflection, the main tool for competition problems of the type “find the shortest path” or “prove that this length is at least …”. In such problems we do not calculate derivatives but reshape the path until it is straight.

## Razlaga

**1. An experiment with a rover.** A rover on Mars stands at the base $A$, which is $3$ km from the straight edge of an ice sheet. The lander $B$ is $5$ km from the edge on the same side, and $8$ km further on horizontally. The rover must first go to the edge for an ice sample (point $P$), then to the lander. Let us put the edge on the $x$-axis: $A(0, 3)$, $B(8, 5)$, $P(x, 0)$. We try a few points $P$ (lengths in km, rounded):

| $x$ | to the edge | to the lander | total |
|---|---|---|---|
| $2$ | $3.61$ | $7.81$ | $11.42$ |
| $3$ | $4.24$ | $7.07$ | $11.31$ |
| $4$ | $5.00$ | $6.40$ | $11.40$ |
| $5$ | $5.83$ | $5.83$ | $11.66$ |

Of those we tried, the shortest path is at $x = 3$. Notice something else: there both parts make an angle of $45^\circ$ with the edge. The path “bounces” off the edge like a billiard ball.

:::premisli
Where would the best point $P$ be if $A$ were $5$ km from the edge and $B$ were $3$ km (again $8$ km horizontally)? Predict without calculating.
---
At $x = 5$. The problem is a mirror image of the original one (we swap the roles of $A$ and $B$), so this time $P$ is $3$ km from the foot of the perpendicular from $B$. The point $P$ is always closer to the foot of the point that is closer to the edge: the $8$ horizontal kilometres are divided in the ratio of the distances from the edge, here $5 : 3$.
:::

**2. The rule: the triangle inequality.** For any points $X$, $Y$, $Z$ we have

$$|XZ| \le |XY| + |YZ|$$

Equality holds exactly when $Y$ lies on the line segment $XZ$. A detour through $Y$ never pays. It follows that every broken line between two points is at least as long as the line segment between them. For the sides of a triangle $a$, $b$, $c$ this means

$$|b - c| < a < b + c$$

For three numbers to be the sides of a triangle, it is enough to check that the largest is smaller than the sum of the other two.

**3. Reflection in a line.** Why did the point $x = 3$ win? We reflect $A$ in the edge and get $A'(0, -3)$. For every point $P$ on the edge we have $|AP| = |A'P|$, because the edge is the perpendicular bisector of the line segment $AA'$. So

$$|AP| + |PB| = |A'P| + |PB| \ge |A'B|$$

The right-hand side is one single line segment: $|A'B| = \sqrt{8^2 + 8^2} = \sqrt{128} \approx 11.31$ km. Equality holds when $P$ lies on the line segment $A'B$. The line $A'B$ is $y = x - 3$, and it crosses the edge at $x = 3$. Because a reflection preserves angles, the two angles with the edge are equal for the shortest path: this is the **law of reflection**.

Such a problem is called **Heron's problem**. The strategy is: **reflect a path that bends at a line so that it becomes straight.** In the simulation below (Shortest path by reflection) the line is a river. Turn off “show the reflection” and drag the point $P$ on the river to the shortest path, then turn the reflection on again. The simulation reflects $B$ instead of $A$, which is equivalent: the path is shortest exactly when $A$, $P$ and the mirror image $B'$ lie on a straight line.

:::premisli
What changes if $A$ and $B$ are on opposite sides of the line? Is the reflection still necessary?
---
No. The line segment $AB$ already crosses the line, so the best point $P$ is simply where they intersect, and the shortest path is $|AB|$. We reflect only when the points are on the same side, in order to “move” the path to the other side.
:::

**4. Reflection in a point.** The median $t_a$ from the vertex $A$ goes to the midpoint $M_a$ of the side $BC$. We reflect $A$ in $M_a$ to the point $D$. The diagonals $AD$ and $BC$ of the quadrilateral $ABDC$ bisect each other at $M_a$, so $ABDC$ is a parallelogram, and $|BD| = |AC| = b$ and $|AD| = 2t_a$. The triangle inequality in the triangle $ABD$ gives

$$2\,t_a < b + c$$

So for $b = 5$ and $c = 7$ the median is shorter than $6$. Doubling the median is a standard trick: put the unknown length into a triangle with known sides.

**5. Unfolding.** On the surface of a solid (a cuboid, cylinder, cone) we unfold the faces into a plane. Every fold over an edge is a reflection, so after unfolding we are again looking for a straight line segment. In doing so we have to try all the sensible nets.

**6. An extremum from an inequality.** When we prove “length $\ge$ number” and show a case where equality holds, we have found the smallest value. The same goes for the largest. The other simulation below (Inequalities between means) shows how $\frac{a + b}{2} \ge \sqrt{ab}$ follows from a semicircle. We divide the diameter of the semicircle into parts $a$ and $b$; the perpendicular to the diameter at the dividing point measures $\sqrt{ab}$ up to the arc and is half of a chord. The radius $\frac{a + b}{2}$ is always at least as long as half of a chord.

## Rešeni primeri

### Example 1 (easier): cables between radio telescopes

Four radio telescopes stand at the vertices of a convex quadrilateral $A(0, 0)$, $B(7, 0)$, $C(8, 6)$ and $D(1, 8)$ (in km). Where should the computer centre $P$ be placed so that the total length of straight cables to all four telescopes is the smallest, and what is this length?

**Podatki:** $A(0, 0)$, $B(7, 0)$, $C(8, 6)$, $D(1, 8)$, unit km, the quadrilateral is convex
**Iščemo:** the position of $P$ and the smallest sum $|PA| + |PB| + |PC| + |PD|$

:::formula
The triangle inequality for each pair of opposite vertices: $|PA| + |PC| \ge |AC|$ and $|PB| + |PD| \ge |BD|$
:::

**Rešitev:**

1. We group the cables into pairs to opposite vertices. For every point $P$ we have $|PA| + |PC| \ge |AC|$, because a detour through $P$ is at least as long as the line segment.
2. The diagonals: $|AC| = \sqrt{8^2 + 6^2} = 10$ km and $|BD| = \sqrt{6^2 + 8^2} = 10$ km.
3. So for every $P$ the sum is at least $10 + 10 = 20$ km.
4. Equality holds in both inequalities at once when $P$ lies on both diagonals, so at the intersection of the diagonals. Because the quadrilateral is convex, the diagonals intersect. They lie on the lines $3x - 4y = 0$ and $4x + 3y = 28$, which intersect at $P(4.48, 3.36)$.
5. For comparison: a centre at $A$ would require $0 + 7 + 10 + \sqrt{65} \approx 25.06$ km of cable.
6. Answer: we place the centre at the intersection of the diagonals, and the total length of the cables is $20$ km.

### Example 2: the triangle with the smallest perimeter in an angle

The point $P$ lies inside an angle with vertex $O$ and size $30^\circ$, $|OP| = 10$. We choose points $X$ and $Y$ on the arms of the angle. What is the smallest possible perimeter of the triangle $PXY$?

**Podatki:** an angle of $30^\circ$ with vertex $O$, $|OP| = 10$, $X$ and $Y$ on different arms
**Iščemo:** the smallest perimeter $|PX| + |XY| + |YP|$

:::formula
Reflection in both arms: $|PX| = |P_1X|$ and $|PY| = |P_2Y|$, so the perimeter is $\ge |P_1P_2|$
:::

**Rešitev:**

1. We reflect $P$ in the first arm to $P_1$ and in the second arm to $P_2$. For every $X$ on the first arm we have $|PX| = |P_1X|$, for every $Y$ on the second $|PY| = |P_2Y|$.
2. So the perimeter is the length of the broken line $P_1XYP_2$, which is at least $|P_1P_2|$.
3. A reflection preserves the distance from $O$: $|OP_1| = |OP_2| = 10$. The angle $\angle P_1OP_2$ is twice the angle between the arms, because each reflection doubles the angle between $OP$ and the arm: $2 \cdot 30^\circ = 60^\circ$.
4. The triangle $OP_1P_2$ is isosceles with an angle of $60^\circ$ between the equal sides, so it is equilateral: $|P_1P_2| = 10$.
5. The line segment $P_1P_2$ crosses both arms, because $60^\circ < 180^\circ$; there we choose $X$ and $Y$ and reach equality.
6. Answer: the smallest perimeter is $10$, no matter where in the angle $P$ lies, as long as $|OP| = 10$.

### Example 3 (harder): a robot on a station module

A repair robot crawls along the outside of a space station module in the shape of a cuboid with edges $6\,\mathrm{m}$, $4\,\mathrm{m}$ and $2\,\mathrm{m}$. From one vertex it has to get to the opposite vertex (the end of the space diagonal). How long is the shortest path along the surface?

**Podatki:** edges of the cuboid $6\,\mathrm{m}$, $4\,\mathrm{m}$, $2\,\mathrm{m}$; the start and the finish are opposite vertices
**Iščemo:** the shortest path $d$ along the surface

:::formula
The path crosses one edge of length $k$; the two unfolded faces form a rectangle $k \times (m + n)$, so $d = \sqrt{k^2 + (m + n)^2}$.
:::

**Rešitev:**

1. The shortest path goes over two adjacent faces and crosses one edge. We unfold the faces into a plane; this gives a rectangle, and the path is its diagonal.

:::risba skica
opis: Two faces of the cuboid unfolded along the edge of length 6. At the bottom is the 6 by 4 face, above it the 6 by 2 face. Together they form a 6 by 6 square, and the robot's path is the diagonal from the bottom left to the top right vertex.
območje: -1; -1 .. 8; 7
enota: 30
pravokotnik: 0; 0 .. 6; 4 | modra
pravokotnik: 0; 4 .. 6; 6 | modra
črta: 0; 0 -> 6; 6 | oranžna debelo
napis: 3; 0 | 6 | pod
napis: 6; 2 | 4 | desno
napis: 6; 5 | 2 | desno
podnapis: Unfolded along the 6 m edge
:::

2. The path crosses the $6\,\mathrm{m}$ edge: $d_1 = \sqrt{6^2 + (4 + 2)^2} = \sqrt{72} \approx 8.49\,\mathrm{m}$.
3. The path crosses the $4\,\mathrm{m}$ edge: $d_2 = \sqrt{4^2 + (6 + 2)^2} = \sqrt{80} \approx 8.94\,\mathrm{m}$.
4. The path over the $2\,\mathrm{m}$ edge remains. Calculate $d_3$ and choose the shortest path.

:::premisli
What is $d_3$, and which path is the shortest?
---
$d_3 = \sqrt{2^2 + (6 + 4)^2} = \sqrt{104} \approx 10.20\,\mathrm{m}$. The shortest is $d_1 \approx 8.49\,\mathrm{m}$: the path should cross the longest edge.
:::

## Pogoste napake

- **The nearest point on the line.** “The rover should go straight to the edge, along the perpendicular.” The first part is indeed the shortest, but the second becomes too long. The sum counts, so reflect and join $A'$ to $B$.
- **The middle between the feet.** The halfway point is correct only if $A$ and $B$ are equally far from the line. Otherwise $P$ is closer to the point that is closer to the line.
- **Reflecting when there is no need.** If the points are on opposite sides of the line, a reflection gives a wrong answer. The shortest path is simply the line segment $AB$.
- **The forgotten lower bound.** The triangle inequality implies not only $c \le a + b$ but also $c \ge |a - b|$. The triple $4$, $9$, $13$ is not a triangle, because $4 = 13 - 9$: with equality the points are on a straight line.
- **Only one net, or a path through the inside.** For a cuboid check all three ways of unfolding. The space diagonal is shorter, but it goes through the inside, where the robot cannot go.

## Povzetek

- Triangle inequality: $|XZ| \le |XY| + |YZ|$, equality exactly when $Y$ is on the line segment $XZ$; for the sides $|b - c| < a < b + c$.
- A broken line is at least as long as the line segment between its endpoints; we bound a sum of distances by making the path straight.
- Heron's problem: reflect one point in the line; the shortest path goes through the intersection of $A'B$ with the line, and the two angles with it are equal.
- Two lines: reflect twice; in an angle $\theta$ the angle between the mirror images is $2\theta$.
- Reflection in a point (doubling the median) gives $2t_a < b + c$; unfolding a solid turns a path along the surface into one in a plane.
- Extremum: an inequality plus a case where equality holds.

## Drugače: Korak za korakom s številkami

Problem: $A(2, 4)$, $B(10, 2)$, the line is the $x$-axis. Find the shortest path $A \to P \to B$ with $P$ on the $x$-axis.

1. The points are on the same side of the axis, so we reflect: $A'(2, -4)$.
2. Length: $|A'B| = \sqrt{8^2 + 6^2} = 10$.
3. From $A'$ to $B$, $y$ increases by $6$, and up to the $x$-axis by $4$, so by $\frac{4}{6} = \frac{2}{3}$ of the way. The first coordinate of $P$: $2 + \frac{2}{3} \cdot 8 = \frac{22}{3} \approx 7.33$.
4. Check: $|AP| = \sqrt{\left(\frac{16}{3}\right)^2 + 4^2} = \frac{20}{3}$ and $|PB| = \sqrt{\left(\frac{8}{3}\right)^2 + 2^2} = \frac{10}{3}$, the sum is $10$.
5. Answer: $P\left(\frac{22}{3}, 0\right)$, the shortest path measures $10$.

## Drugače: Kot zgodba

Heron of Alexandria was watching rays that bounce off a mirror. Light from a flame bounced off a bronze plate and hit the eye. Heron asked himself: why at exactly that point of the mirror? He drew several possible paths and measured them all. The shortest was the one where the ray arrived and left at the same angle.

Then he did a trick that we still use today. He looked into the mirror and saw the flame “behind” the plate. The path to the mirror image is straight and just as long as the path with the bounce. A straight line is the shortest, so the bounce at equal angles is also the shortest.

Centuries later astronomers built telescopes with mirrors and calculated exactly where the light of a star is reflected. Every time you draw $A'$ and a straight line to $B$, you repeat Heron's look into the mirror.

## Preveri se

? Which triple of numbers can be the lengths of the sides of a triangle?
- $4$, $9$, $13$
~ Here $4 + 9 = 13$: the points lie on a straight line and the triangle is flattened. The inequality must be strict.
- $3$, $4$, $8$
~ The longest side is longer than the sum of the other two: $3 + 4 = 7 < 8$.
+ $5$, $9$, $13$
- $2$, $2$, $5$
~ You have to check the longest side: $2 + 2 = 4 < 5$.
> The largest side $13$ is smaller than $5 + 9 = 14$, so the triangle exists.

? The points $A$ and $B$ are on the same side of a line. Why, when looking for the shortest path $A \to P \to B$ with $P$ on the line, do we reflect $A$ in the line?
- Because the mirror image $A'$ is closer to the point $B$.
~ Being closer is not the point. What matters is that the length of the first part does not change in the reflection.
+ Because $|AP| = |A'P|$ for every $P$ on the line, and the path $A' \to P \to B$ is shortest when it is straight.
- Because $P$ must lie on the perpendicular bisector of the line segment $AB$.
~ The perpendicular bisector of $AB$ has nothing to do with the problem; $P$ lies on the line segment $A'B$.
- Because the shortest path is always perpendicular to the line.
~ The perpendicular to the line shortens only the first part, but the sum is not the smallest.
> The reflection preserves the length of the first part and turns the broken line into a path between $A'$ and $B$, which is shortest when it is straight.

? A laser beam from the point $A$ bounces off a flat mirror (the $x$-axis) and hits the detector $B$. Light takes the shortest path. Read the coordinates from the picture: at which point does the beam bounce?
:::risba skica
opis: The x-axis is the mirror. Above it are the points A(1, 3) and B(7, 1). The points P₁(1, 0), P₂(4, 0), P₃(5.5, 0) and P₄(7, 0) are marked on the mirror.
območje: -0,5; -1 .. 8; 4
enota: 36
mreža: da
črta: -0,5; 0 -> 8; 0 | siva debelo
točka: 1; 3 | A | nad
točka: 7; 1 | B | nad
točka: 1; 0 | P_1 | pod
točka: 4; 0 | P_2 | pod
točka: 5,5; 0 | P_3 | pod
točka: 7; 0 | P_4 | pod
:::
- $P_1$
~ This is the point directly below $A$. The first part is the shortest, but the second is too long.
- $P_2$
~ The middle would be right only if $A$ and $B$ were equally far from the mirror.
+ $P_3$
- $P_4$
~ Here the second part is the shortest, but the sum is not.
> $A'(1, -3)$; from $A'$ to $B$, $y$ increases by $4$, and up to the mirror by $3$, so $x = 1 + \frac{3}{4} \cdot 6 = 5.5$.

? The Earth is $150$ million km from the Sun, and the Moon $384\,000$ km from the Earth. Estimate the smallest possible distance between the Moon and the Sun in millions of km (to one decimal place).
= 149.6 | 0.05
~ 150.4 | This is the largest possible distance (the sum). The smallest is the difference, when the Moon is between the Earth and the Sun.
~ 150.0 | The Moon is not negligible: $0.384$ million km shows in the first decimal place.
> By the triangle inequality the distance is at least $150 - 0.384 = 149.616 \approx 149.6$ million km; equality holds when the bodies are on a straight line, as in a solar eclipse.

? The shortest path from $A$ to a straight edge and then to $B$ measures $13$ km. The point $A$ is $2$ km from the edge and $B$ is $3$ km, both on the same side. How far apart on the edge are the feet of the perpendiculars from $A$ and $B$?
= 12 km | 0.01
~ 12.96 | You subtracted the distances ($3 - 2 = 1$), as if the line segment $AB$ measured $13$ km. In a reflection the distances add up: $2 + 3 = 5$.
~ 8 | You cannot simply subtract the lengths; use Pythagoras' theorem in the triangle with $A'$ and $B$.
> After the reflection the shortest path $|A'B|$ is the hypotenuse of a triangle whose two shorter sides are $2 + 3 = 5$ km and the required distance between the feet, which is $\sqrt{13^2 - 5^2} = 12$ km.

<<RACUN
vrednost: 150+228 | 378
vrednost: 228-150 | 78
vrednost: sqrt(2^2+3^2)+sqrt(6^2+5^2) | 11.42
vrednost: sqrt(3^2+3^2)+sqrt(5^2+5^2) | 11.31
vrednost: 5+sqrt(4^2+5^2) | 11.40
vrednost: 2*sqrt(5^2+3^2) | 11.66
vrednost: sqrt(8^2+8^2) | 11.31
vrednost: sqrt(8^2+6^2) | 10
resi: 3*x-4*y=0, 4*x+3*y=28 | x, y | x=4.48, y=3.36
vrednost: 7+10+sqrt(65) | 25.06
vrednost: 2*10*sin(30°) | 10
vrednost: sqrt(6^2+(4+2)^2) | 8.49
vrednost: sqrt(4^2+(6+2)^2) | 8.94
vrednost: sqrt(2^2+(6+4)^2) | 10.20
vrednost: 2+2/3*8 | 22/3
vrednost: sqrt((16/3)^2+4^2) | 20/3
vrednost: sqrt((8/3)^2+2^2) | 10/3
vrednost: 1+3/4*6 | 5.5
vrednost: 150-0.384 | 149.616
vrednost: sqrt(13^2-5^2) | 12
>>

:::simboli
X, Y, Z | any points | | |
a, b, c | lengths of the sides of the triangle | | |
A | starting point of the path (the base in the explanation); in Example 1 a vertex of the quadrilateral | | |
B | end point of the path (the lander in the explanation); in Example 1 a vertex of the quadrilateral | | |
P | the point we are looking for or moving; in the explanation the point on the line where the path bends | | |
A' | mirror image of the point $A$ in the line | | |
t_a | length of the median from the vertex $A$ | | |
M_a | midpoint of the side $BC$ | | |
O | vertex of the angle (Example 2) | | |
P_1, P_2 | mirror images of the point $P$ in the arms of the angle | | |
\theta | angle between the lines in which we reflect | | ^\circ |
C, D | vertices of the quadrilateral (telescopes) | | |
d | length of the path along the surface of the cuboid over the edge $k$ | d = \sqrt{k^2 + (m + n)^2} | m |
k | the edge that the path crosses | | m |
m, n | the other edges of the cuboid | | m |
:::
