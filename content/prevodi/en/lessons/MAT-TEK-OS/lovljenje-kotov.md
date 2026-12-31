---
izvirnik: 87fa93ece7bc
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Open a music book. The five lines of the stave are parallel, and quavers are often joined by a sloping beam that crosses the lines. The angle between the beam and the first line is exactly equal to the angle between the beam and the fifth line.

Now look at a xylophone. The parallel bars get shorter and shorter, so the frame is slanted. The straight side of the frame crosses every bar at the same angle.

They seem to have nothing in common, but they hide the same idea: **a line that crosses parallel lines makes the same angle with each of them.** So an angle can “travel” from one parallel line to another.

In competitions the picture often shows only a few known angles, and the one you want is far away. We catch it by **angle chasing**: from the known angles we work out the neighbouring ones, step by step. There are three tools: angles at parallel lines, isosceles triangles and angle sums in shapes.

## Razlaga

**Worked example: an accent mark.** Between the parallel lines p (above) and q (below) a composer draws an accent mark, similar to the sign “>”. The tip T lies between the lines and points to the right. The upper arm goes from T to the point A on the line p, the lower one to the point B on the line q. The upper arm makes an angle of $35^\circ$ with the line p (to the right of A, below the line). The lower arm makes an angle of $48^\circ$ with the line q (to the right of B, above the line). How large is the angle ATB at the tip?

The trick: through T we draw an **auxiliary line** r, parallel to p and q. It divides the angle at the tip into two parts.

- The upper part (between TA and r): the arm TA crosses the parallel lines p and r, so the angle at A “travels” from p to r: this part measures $35^\circ$.
- The lower part (between r and TB) is, for the same reason, equal to the angle at B, $48^\circ$.
- The angle at the tip is the sum of the parts: $35^\circ + 48^\circ = 83^\circ$.

:::premisli
We move the tip T closer to the upper line, while the angles at A and B stay $35^\circ$ and $48^\circ$. What happens to the angle at the tip? Predict before you read on.
---
It stays $83^\circ$. We can draw the auxiliary parallel through T anywhere between the lines, and the angles at A and B are carried over to it in the same way. The angle depends only on the directions of the arms.
:::

**Generalisation 1: angles at parallel lines.** Two angles with parallel arms are equal if both are acute or both are obtuse. If one is acute and the other obtuse, they are supplementary: together they make $180^\circ$. If a beam crosses the stave at $35^\circ$, there are two angles of $35^\circ$ and two of $145^\circ$ at each line.

The example gives us the rule of the **bend between parallel lines**: the angle at the tip is the sum of the angles that the arms make with the parallel lines on the side of the tip. The key is the auxiliary parallel through the tip.

In the simulation below (Angles at parallel lines) move the slider and rotate the transversal. Watch which angles are equal all the time and which always add up to $180^\circ$.

**Generalisation 2: the isosceles triangle.** First the numbers. In the triangle ABC we have $|AB| = |AC|$, and the angle at A measures $40^\circ$. The angles at B and C are equal, because they lie opposite equal sides. Together they measure $180^\circ - 40^\circ = 140^\circ$, so each is $70^\circ$.

In general: in an isosceles triangle the equal angles are the ones **at the base**, opposite the equal sides. The converse also holds: equal angles mean equal sides. In competitions equal segments are not always marked; often they are two radii of the same circle or two sides of a regular shape.

Let us extend the side BC beyond C. The exterior angle at C measures $180^\circ - 70^\circ = 110^\circ$, which is exactly $40^\circ + 70^\circ$. It is always like this: **an exterior angle of a triangle is the sum of the two interior angles that are not next to it.** This rule saves you a step: there is no need to work out the interior angle at C.

In the simulation below (Sum of the angles in a triangle) drag the vertices and watch the three angles placed side by side: they always make a straight angle.

**Generalisation 3: angle sums in shapes.** Again, first the numbers. The two diagonals from one vertex cut a pentagon into $3$ triangles, whose angles together make up the interior angles of the pentagon. The sum is $3 \cdot 180^\circ = 540^\circ$.

In a polygon with $n$ sides, $n - 3$ diagonals start at one vertex (none to itself and none to its neighbours). There are $n - 2$ triangles, so the sum of the interior angles is

$$(n - 2) \cdot 180^\circ$$

In a regular polygon with $n$ sides all the angles are equal, and each measures $\dfrac{(n-2) \cdot 180^\circ}{n}$. The exterior angles (each lies next to its interior angle on a straight line) add up to $360^\circ$ in every convex shape: when you walk round the shape, you turn around exactly once.

| $n$ | sum of interior angles | interior angle of the regular polygon | exterior angle of the regular polygon |
|---|---|---|---|
| $3$ | $180^\circ$ | $60^\circ$ | $120^\circ$ |
| $4$ | $360^\circ$ | $90^\circ$ | $90^\circ$ |
| $5$ | $540^\circ$ | $108^\circ$ | $72^\circ$ |
| $6$ | $720^\circ$ | $120^\circ$ | $60^\circ$ |

:::premisli
We can also cut up the pentagon in another way: from a point inside we draw segments to all five vertices and get $5$ triangles. Why is the sum of the interior angles still not $5 \cdot 180^\circ$?
---
The angles of the five triangles at the inner point are not angles of the pentagon. Together they make a full angle of $360^\circ$, which we must subtract: $5 \cdot 180^\circ - 360^\circ = 540^\circ$, the same as before. In general $n \cdot 180^\circ - 360^\circ = (n-2) \cdot 180^\circ$.
:::

**A recipe for angle chasing.**

1. Label the angle you want $x$, and use the same letter for equal angles.
2. Write every angle you work out straight into the picture.
3. Look for equal segments (isosceles triangles), parallel lines (carrying angles over) and closed shapes (angle sums).
4. When you get stuck, draw an auxiliary parallel, or extend a side and use the exterior angle.
5. Write an equation for $x$ and check all the sums.

## Rešeni primeri

### Example 1 (easier): the circle of fifths

A music teacher draws the circle of fifths: $12$ notes evenly spaced on a circle, with neighbouring ones joined by segments. This gives a regular dodecagon. How large is its interior angle? Work it out in two ways.

**Podatki:** a regular polygon with $n$ sides, $n = 12$; the vertices lie on a circle
**Iščemo:** the interior angle $\alpha$

:::formula
$\alpha = \dfrac{(n-2) \cdot 180^\circ}{n}$
:::

**Rešitev:**

1. The sum of the interior angles: $(12 - 2) \cdot 180^\circ = 1800^\circ$.
2. All the angles are equal: $\alpha = 1800^\circ : 12 = 150^\circ$.
3. The second way: we join the centre S of the circle to two neighbouring vertices. Twelve such angles at S make a full angle, so each measures $360^\circ : 12 = 30^\circ$.
4. The triangle formed by S and two neighbouring vertices is isosceles, because the sides from S are radii. The angles at the base each measure $(180^\circ - 30^\circ) : 2 = 75^\circ$.
5. Two such angles meet at each vertex: $\alpha = 2 \cdot 75^\circ = 150^\circ$.
6. Answer: the interior angle of a regular dodecagon measures $150^\circ$.

### Example 2: a trapezium with two equal sides

In the trapezium ABCD, AB is parallel to CD (AB is the longer base). The sides AD and DC are equally long, and the angle at A measures $70^\circ$. How large are the angles ACD, CAB and ADC?

**Podatki:** AB parallel to CD; $|AD| = |DC|$; $\angle DAB = 70^\circ$
**Iščemo:** $\angle ACD$, $\angle CAB$, $\angle ADC$

:::formula
the angles at a leg of a trapezium: $\angle DAB + \angle ADC = 180^\circ$; in an isosceles triangle the angles at the base are equal
:::

**Rešitev:**

1. The leg AD crosses the parallel lines AB and CD, so the angles at A and D are supplementary: $\angle ADC = 180^\circ - 70^\circ = 110^\circ$.
2. The triangle ACD is isosceles with apex D, because $|AD| = |DC|$. The angles at the base AC are equal: $\angle DAC = \angle ACD$.
3. Together they measure $180^\circ - 110^\circ = 70^\circ$, so each is $35^\circ$. So $\angle ACD = 35^\circ$.
4. The diagonal AC crosses the parallel lines AB and CD. The angles CAB and ACD are therefore equal (they lie on different sides of the diagonal): $\angle CAB = 35^\circ$.
5. Check: $\angle DAC + \angle CAB = 35^\circ + 35^\circ = 70^\circ$, which is exactly the angle at A.
6. Answer: $\angle ACD = 35^\circ$, $\angle CAB = 35^\circ$, $\angle ADC = 110^\circ$; the diagonal AC bisects the angle at A.

### Example 3 (harder): three equal segments

In the triangle ABC we have $|AB| = |AC|$. On the side AC there is a point D such that $|AD| = |DB| = |BC|$. How large is the angle at A?

**Podatki:** $|AB| = |AC|$; D on AC; $|AD| = |DB| = |BC|$
**Iščemo:** $\angle BAC = x$

:::formula
isosceles triangle: equal angles at the base; exterior angle of a triangle $=$ sum of the two opposite interior angles; angle sum of a triangle $180^\circ$
:::

**Rešitev:**

1. Let $\angle BAC = x$.
2. The triangle ABD is isosceles, because $|AD| = |DB|$. The equal angles are opposite the equal sides, so they are at A and B: $\angle ABD = x$.
3. The angle BDC is the exterior angle of the triangle ABD at D: $\angle BDC = x + x = 2x$.
4. The triangle BCD is isosceles, because $|DB| = |BC|$. The equal angles are at D and C: $\angle BCA = 2x$.
5. The triangle ABC is isosceles, because $|AB| = |AC|$: so also $\angle ABC = 2x$.
6. The sum of the angles in the triangle ABC: $x + 2x + 2x = 180^\circ$, so $5x = 180^\circ$ and $x = 36^\circ$.
7. Check: $\angle ABC = 72^\circ$, made up of $\angle ABD = 36^\circ$ and $\angle DBC = 36^\circ$. In the triangle BCD: $36^\circ + 72^\circ + 72^\circ = 180^\circ$.
8. Answer: the angle at A measures $36^\circ$.

### Example 4: your turn – the question in reverse

A stage for a chamber orchestra has the shape of a regular polygon. Its interior angle is $100^\circ$ larger than its exterior angle. How many vertices does the stage have?

**Podatki:** a regular polygon with $n$ sides; interior angle $=$ exterior angle $+ 100^\circ$
**Iščemo:** the number of vertices $n$

:::formula
interior angle $+$ exterior angle $= 180^\circ$; exterior angle of a regular polygon with $n$ sides $= \dfrac{360^\circ}{n}$
:::

**Rešitev:**

1. Let the exterior angle be $y$. The interior angle is $y + 100^\circ$.
2. The interior and exterior angles lie next to each other on a straight line: $(y + 100^\circ) + y = 180^\circ$.
3. Work out $y$, and then $n$ from $y = \dfrac{360^\circ}{n}$.

:::premisli
How large is the exterior angle and how many vertices does the stage have?
---
$2y = 80^\circ$, so $y = 40^\circ$ and $n = 360^\circ : 40^\circ = 9$. Check: the interior angle is $\dfrac{7 \cdot 180^\circ}{9} = 140^\circ$, which is indeed $40^\circ + 100^\circ$. The stage is a regular nonagon.
:::

## Pogoste napake

- **Parallel “by eye”.** Two lines that look parallel in the picture may not be; competition pictures are not exact. Carry angles over only if the lines are given or proved to be parallel.
- **The wrong pair of equal angles.** With $|AD| = |DB|$ many people take the angle at D to be equal to another angle. The equal angles are opposite the equal sides, so they are at A and B.
- **Treating the bend as a triangle.** The angle at the tip of the sign “>” is not $180^\circ - (35^\circ + 48^\circ) = 97^\circ$, and it is not the difference $48^\circ - 35^\circ = 13^\circ$. There is no triangle here. The auxiliary parallel shows that the angle is a sum: $83^\circ$.
- **The sum $n \cdot 180^\circ$.** Anyone who thinks that a polygon with $n$ sides has $n$ triangles gets $1440^\circ$ for an octagon. From one vertex there are only $n - 2$ triangles, so the sum is $(8 - 2) \cdot 180^\circ = 1080^\circ$.
- **Exterior instead of interior.** $\dfrac{360^\circ}{n}$ is the exterior angle of a regular polygon with $n$ sides. For a pentagon this is $72^\circ$, while the interior angle is $180^\circ - 72^\circ = 108^\circ$.

## Povzetek

- A line that crosses parallel lines makes equal angles with each of them: two angles with parallel arms are equal (both acute or both obtuse) or supplementary.
- A bend between parallel lines: the angle at the tip is the sum of the angles that the arms make with the parallel lines. The trick: an auxiliary parallel through the tip.
- Isosceles triangle: the equal angles are opposite the equal sides (at the base). Equal segments are often radii or sides of a regular shape.
- An exterior angle of a triangle is the sum of the two opposite interior angles.
- The sum of the interior angles of a polygon with $n$ sides is $(n - 2) \cdot 180^\circ$; the exterior angles of a convex shape add up to $360^\circ$.
- The recipe: label the angle you want $x$, write the angles into the picture, look for parallel lines, equal segments and shapes, solve the equation.

## Drugače: Z analogijo

An angle at parallel lines is like a musical interval. A melody played an octave higher keeps all the intervals between its notes; only the place on the keyboard changes. In the same way, an angle at a transversal is carried from one parallel line to another unchanged. Angle chasing is therefore like transposing a melody to another register: you move the known “interval” to where you need it.

For exterior angles, imagine a brass band marching round a square in a town. At each corner it turns through the exterior angle. When it gets back to the start, it faces the same way as before, so it has turned through $360^\circ$, whatever the shape of the town square. For a regular hexagon each turn is $360^\circ : 6 = 60^\circ$.

## Drugače: Bolj natančno

**Why the exterior angle rule holds.** In the triangle ABC we extend BC beyond C and draw a line through C parallel to AB. It divides the exterior angle at C into two parts: the first is equal to the angle at A (transversal AC), the second to the angle at B (transversal BC). So the exterior angle is $\alpha + \beta$. Since the exterior angle and the interior angle $\gamma$ lie on a straight line, it also follows that $\alpha + \beta + \gamma = 180^\circ$.

**A competition challenge: the tips of a star.** Draw a pentagon ABCDE and all five of its diagonals; you get a star with the tips A, B, C, D, E. The pentagon is convex but not necessarily regular. The sum of the angles at the five tips is always $180^\circ$. Sketch of the proof: the diagonal BE crosses AC at the point P and AD at the point Q. The angle at P in the triangle APQ is an exterior angle of the triangle PCE, so it is equal to the sum of the angles at the tips C and E. In the same way, the angle at Q in the triangle APQ is equal to the sum of the angles at the tips B and D. The sum of the angles of the triangle APQ is $180^\circ$, so the sum of all five tips is also $180^\circ$. In a regular star each tip measures $36^\circ$.

## Preveri se

? A sloping beam crosses the first and fifth lines of the stave. The angle between the beam and the first line (above and to the right of the crossing point) is equal to the angle in the same position at the fifth line. What do we call such a pair of angles?
+ angles with parallel arms
- vertically opposite angles
~ Vertically opposite angles lie at the same crossing point of two lines. Here the angles are at two different lines.
- adjacent angles on a straight line
~ Adjacent angles on a straight line share an arm and add up to $180^\circ$. These two angles are equal and lie at different lines.
- complementary angles
~ Complementary angles add up to $90^\circ$. Here the angles are equal; they do not complete each other.
> The arms are parallel (the two lines) or lie on the same line (the beam), and both angles are acute, so they are equal.

? Put the regular shapes in order of the size of their interior angle, from the smallest to the largest.
- hexagon, pentagon, square, triangle
~ More vertices do not mean smaller angles. With each new vertex the sum grows by a whole $180^\circ$, so the angles get larger and larger.
+ triangle, square, pentagon, hexagon
- triangle, square, hexagon, pentagon
~ Perhaps you compared exterior angles ($60^\circ$ for a hexagon, $72^\circ$ for a pentagon). The interior angle and the exterior angle add up to a straight angle, so the order is reversed.
> The interior angles are $60^\circ$, $90^\circ$, $108^\circ$ and $120^\circ$: with more vertices the interior angle grows and gets closer to $180^\circ$.

? In the sign “>” between two parallel lines the upper arm makes an angle $\alpha$ with its line and the lower arm an angle $\beta$ with the lower line. What happens to the angle at the tip if we turn the upper arm so that $\alpha$ increases by $10^\circ$ while $\beta$ stays the same?
- The angle at the tip decreases by $10^\circ$.
~ This would be true if the angle at the tip were $180^\circ - (\alpha + \beta)$, as in a triangle. There is no triangle here.
- The angle at the tip stays the same.
~ The angle at the tip is not constant; it is the sum $\alpha + \beta$ and changes with them.
+ The angle at the tip increases by $10^\circ$.
- The angle at the tip increases by $20^\circ$.
~ Only one part of the sum has changed, so the angle increases only by as much as $\alpha$ has increased.
> The angle at the tip is $\alpha + \beta$. If $\alpha$ increases by $10^\circ$, the sum increases by the same amount.

? An instrument maker bends a metal rod into an isosceles triangle. The angle at the apex, between the equal sides, measures $50^\circ$. How large is an angle at the base?
- $50^\circ$
~ The angle at the apex is not equal to the angles at the base. Only the angles opposite the equal sides are equal.
- $130^\circ$
~ This is $180^\circ - 50^\circ$, the sum of the two angles at the base. You must divide it into two equal parts.
- $25^\circ$
~ This is half the angle at the apex. You must halve what is left up to $180^\circ$, not the angle at the apex.
+ $65^\circ$
> The angles at the base are equal: $(180^\circ - 50^\circ) : 2 = 65^\circ$.

? What is the sum of the interior angles of an octagon?
- $1440^\circ$
~ This is $8 \cdot 180^\circ$, as if there were as many triangles as vertices. From one vertex you get only $6$.
- $360^\circ$
~ $360^\circ$ is the sum of the exterior angles of a convex shape, not of the interior ones.
- $1260^\circ$
~ This is $7 \cdot 180^\circ$. The number of triangles from one vertex is $n - 2$, not $n - 1$.
+ $1080^\circ$
> From one vertex there are $5$ diagonals, which cut the octagon into $6$ triangles: $(8 - 2) \cdot 180^\circ = 1080^\circ$.

:::simboli
n | the number of vertices of the polygon | | | the sum of the interior angles is (n − 2) · 180°
\alpha | the interior angle of a regular polygon with n sides | \alpha = \frac{(n-2) \cdot 180^\circ}{n} | ° | in example 1; elsewhere α denotes any angle
A, B, C, D | the vertices of the shape | | | in the trapezium example AB ∥ CD
:::
