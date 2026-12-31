---
izvirnik: 52a4bc3fe578
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Look at the honeycomb in a beehive: the cells are hexagons that fit tightly together without gaps. Bathroom tiles are often squares or hexagons, and the STOP road sign is an octagon. Why do bees not build pentagonal cells? The answer is hidden in the size of the angles.

You already know the triangle and the quadrilateral: the sum of the interior angles of a triangle is $180^\circ$, of a quadrilateral $360^\circ$. Now you will extend this to any polygon. You will calculate the sum of the angles, the number of diagonals and the size of an angle in a regular polygon.

## Razlaga

**1. The polygon.** A **polygon** is a shape bounded by a closed broken line made of line segments. These segments are the **sides**, and their endpoints are the **vertices**. A polygon with $n$ vertices has $n$ sides and $n$ interior angles; we call it an **$n$-gon** (pentagon, hexagon …). We will deal with **convex** polygons: every interior angle is less than $180^\circ$, and the shape has no “dents”.

**2. Diagonals from one vertex.** A **diagonal** is a line segment that connects two non-adjacent vertices. From a chosen vertex there is no diagonal to the vertex itself or to the two adjacent vertices, since sides lead there. So $n - 3$ diagonals start from each vertex of an $n$-gon.

Draw a hexagon and draw all the diagonals from the vertex $A$. You get $6 - 3 = 3$ diagonals, which cut the hexagon into $4$ triangles, like a fan.

:::premisli
How many diagonals start from one vertex of a decagon, and into how many triangles do they divide it?
---
$10 - 3 = 7$ diagonals, which divide it into $8$ triangles. There is always one more triangle than there are diagonals, so $n - 2$.
:::

**3. The sum of the interior angles.** The angles of all these triangles together exactly fill the interior angles of the polygon. Each triangle contributes $180^\circ$:

| $n$ | diagonals from a vertex | triangles | sum of the angles |
|---|---|---|---|
| $3$ | $0$ | $1$ | $180^\circ$ |
| $4$ | $1$ | $2$ | $360^\circ$ |
| $5$ | $2$ | $3$ | $540^\circ$ |
| $6$ | $3$ | $4$ | $720^\circ$ |
| $8$ | $5$ | $6$ | $1080^\circ$ |

In general, for an $n$-gon:

$$S_n = (n - 2) \cdot 180^\circ$$

When we add one vertex, we get one more triangle, so the sum grows by $180^\circ$.

**4. All the diagonals.** From each of the $n$ vertices $n - 3$ diagonals start, which is $n(n - 3)$ altogether. But in this way we have counted every diagonal twice: the diagonal $AC$ once from $A$ and once from $C$. So the number of all the diagonals is

$$D_n = \frac{n(n - 3)}{2}$$

Pentagon: $D_5 = \dfrac{5 \cdot 2}{2} = 5$. Hexagon: $D_6 = \dfrac{6 \cdot 3}{2} = 9$.

**5. Try it in the simulation.** In the simulation below (“Polygons: angles and diagonals”) change the number of vertices from $3$ to $8$. For each polygon write down the sum of the interior angles and the number of all the diagonals. Notice: the sum of the angles grows by the same amount each time ($180^\circ$), while the number of diagonals grows faster and faster ($0$, $2$, $5$, $9$, $14$, $20$).

**6. The regular polygon.** A polygon is **regular** if all its sides are equally long **and** all its interior angles are equally large. Examples are the equilateral triangle, the square and the regular hexagon (a cell in a honeycomb). A rhombus that is not a square has equal sides, but not all equal angles, so it is not regular.

In a regular $n$-gon all $n$ angles are equal, so we divide the sum into $n$ equal parts:

$$\alpha = \frac{(n - 2) \cdot 180^\circ}{n}$$

Regular hexagon: $\alpha = \dfrac{720^\circ}{6} = 120^\circ$.

**7. The exterior angle.** You get an **exterior angle** if you extend a side beyond a vertex: it is the angle between this extension and the adjacent side. The interior and exterior angles at the same vertex together form a straight angle, so $\alpha + \alpha' = 180^\circ$. The sum of the exterior angles (one at each vertex) is $360^\circ$ for every convex polygon. In a regular $n$-gon they are all equal:

$$\alpha' = \frac{360^\circ}{n}$$

Hexagon: $\alpha' = 60^\circ$, and indeed $120^\circ + 60^\circ = 180^\circ$.

:::premisli
What happens to the interior angle of a regular $n$-gon as $n$ grows? Can it reach $180^\circ$?
---
The interior angle grows ($60^\circ$, $90^\circ$, $108^\circ$, $120^\circ$ …), because the exterior angle $\dfrac{360^\circ}{n}$ gets smaller. It never reaches $180^\circ$, since the exterior angle is always greater than $0^\circ$. A regular polygon with a very large number of vertices looks more and more like a circle.
:::

**8. The characteristic triangle.** The vertices of a regular polygon lie on a circle with centre $S$. If we join $S$ to all the vertices, we get $n$ congruent isosceles triangles. We call them **characteristic triangles**. The angle at $S$ is the **central angle** $\varphi = \dfrac{360^\circ}{n}$, which is as large as the exterior angle. The angles at the base are each half of the interior angle.

## Rešeni primeri

### Example 1 (easier)

What is the sum of the interior angles of a heptagon?

**Podatki:** heptagon, $n = 7$
**Iščemo:** the sum of the interior angles $S_7$

:::formula
$S_n = (n - 2) \cdot 180^\circ$
:::

**Rešitev:**

1. The diagonals from one vertex divide the heptagon into $7 - 2 = 5$ triangles. Why: there are always $2$ fewer triangles than vertices.
2. Each triangle contributes $180^\circ$: $S_7 = 5 \cdot 180^\circ = 900^\circ$.
3. Answer: the sum of the interior angles of a heptagon is $900^\circ$.

### Example 2 (medium)

Calculate the size of the interior angle of a regular dodecagon and the number of all its diagonals.

**Podatki:** regular dodecagon, $n = 12$
**Iščemo:** the interior angle $\alpha$ and the number of diagonals $D_{12}$

:::formula
$\alpha = \dfrac{(n - 2) \cdot 180^\circ}{n}$ and $D_n = \dfrac{n(n - 3)}{2}$
:::

**Rešitev:**

1. The sum of the angles: $S_{12} = 10 \cdot 180^\circ = 1800^\circ$. Why: a dodecagon splits into $10$ triangles.
2. The angles are equal, so $\alpha = \dfrac{1800^\circ}{12} = 150^\circ$.
3. A check with the exterior angle: $\alpha' = \dfrac{360^\circ}{12} = 30^\circ$ and $180^\circ - 30^\circ = 150^\circ$. It is right.
4. $12 - 3 = 9$ diagonals start from each vertex. Since we count each one twice: $D_{12} = \dfrac{12 \cdot 9}{2} = 54$.
5. Answer: the interior angle measures $150^\circ$, and a dodecagon has $54$ diagonals.

### Example 3 (harder)

The interior angle of a regular polygon measures $140^\circ$. How many vertices does this polygon have, and how many diagonals?

**Podatki:** the polygon is regular, $\alpha = 140^\circ$
**Iščemo:** the number of vertices $n$ and the number of diagonals $D_n$

:::formula
$\alpha + \alpha' = 180^\circ$, $\;\alpha' = \dfrac{360^\circ}{n}$, $\;D_n = \dfrac{n(n - 3)}{2}$
:::

**Rešitev:**

1. The exterior angle: $\alpha' = 180^\circ - 140^\circ = 40^\circ$. Why: the interior and exterior angles form a straight angle.
2. All the exterior angles together measure $360^\circ$, so $n = \dfrac{360^\circ}{40^\circ} = 9$.
3. A check with the equation from the sum of the angles: $(n - 2) \cdot 180 = 140n$, so $180n - 360 = 140n$, $40n = 360$, $n = 9$. Why: two different routes give the same result.
4. The diagonals: $D_9 = \dfrac{9 \cdot 6}{2} = 27$.
5. Answer: this is a regular nonagon, which has $27$ diagonals.

### Example 4: your turn

The sum of the interior angles of a polygon is $1440^\circ$. How many vertices does it have?

**Podatki:** $S_n = 1440^\circ$
**Iščemo:** the number of vertices $n$

:::formula
$(n - 2) \cdot 180^\circ = S_n$
:::

**Rešitev:**

1. We write the equation: $(n - 2) \cdot 180^\circ = 1440^\circ$. Why: we know the sum, and the unknown is the number of vertices.
2. We divide by $180^\circ$: $n - 2 = 8$.
3. Finish it yourself and name the polygon.

:::premisli
What is $n$ and what is the polygon called?
---
$n = 10$, this is a decagon. Check: $8 \cdot 180^\circ = 1440^\circ$.
:::

## Pogoste napake

- **The sum is $n \cdot 180^\circ$.** For a pentagon you would then get $900^\circ$. This is wrong, because the diagonals from one vertex give only $n - 2$ triangles; for a triangle the formula would give $540^\circ$, which is clearly not true. Correction: $S_n = (n - 2) \cdot 180^\circ$, for a pentagon $540^\circ$.
- **Diagonals without dividing by $2$.** For an octagon you calculate $8 \cdot 5 = 40$. In this way you count every diagonal from both endpoints. Correction: $D_8 = \dfrac{8 \cdot 5}{2} = 20$. Note also that $n - 3$ is not the number of all the diagonals, but only of those from one vertex.
- **The interior angle is $\dfrac{360^\circ}{n}$.** For a regular hexagon you get $60^\circ$. This is the exterior (and central) angle. Correction: $\alpha = 180^\circ - \dfrac{360^\circ}{n}$, for a hexagon $120^\circ$.
- **Regular means only equal sides.** A rhombus that is not a square has equal sides, but it is not regular, because its angles are not all equal. Correction: a regular polygon has equal sides **and** equal angles.
- **Every angle is the sum divided by $n$.** “In every pentagon an angle measures $108^\circ$” is true only for a regular pentagon. Correction: the sum $(n - 2) \cdot 180^\circ$ holds for all polygons, but dividing by $n$ only for regular ones.

## Povzetek

- An $n$-gon has $n$ vertices, $n$ sides and $n$ interior angles.
- $n - 3$ diagonals start from one vertex and divide the shape into $n - 2$ triangles.
- The sum of the interior angles: $S_n = (n - 2) \cdot 180^\circ$.
- The number of all the diagonals: $D_n = \dfrac{n(n - 3)}{2}$.
- A regular polygon has equal sides and equal angles.
- The interior angle of a regular $n$-gon: $\alpha = \dfrac{(n - 2) \cdot 180^\circ}{n}$.
- The exterior and the central angle: $\dfrac{360^\circ}{n}$; $\alpha + \alpha' = 180^\circ$.

## Drugače: Na sliki

Draw a pentagon $ABCDE$ and from the vertex $A$ draw the diagonals $AC$ and $AD$. The pentagon splits into three triangles:

| triangle | angles it contributes |
|---|---|
| $ABC$ | the angle at $B$, part of the angles at $A$ and $C$ |
| $ACD$ | part of the angles at $A$, $C$ and $D$ |
| $ADE$ | the angle at $E$, part of the angles at $A$ and $D$ |

The angle at $A$ is divided into three parts, and the angles at $C$ and $D$ into two parts each. When we add all these parts, we get exactly all the interior angles of the pentagon; nothing is missing and nothing is left over. So the sum is $3 \cdot 180^\circ = 540^\circ$. For a hexagon the fan would have four triangles, for a heptagon five.

## Drugače: Iz vsakdanjega življenja

**A walk around a playground.** Imagine walking along the edge of a playground in the shape of a pentagon. At each vertex you turn through the exterior angle. When you get back to the start, you are facing the same direction as at the beginning, so you have turned through a full circle, $360^\circ$. That is why the sum of the exterior angles of a convex polygon is always $360^\circ$, whatever the number of vertices.

**Tiling.** Tiles meet around one point without gaps if their angles add up to $360^\circ$. A square ($90^\circ$) fits four times, an equilateral triangle ($60^\circ$) six times, a regular hexagon ($120^\circ$) three times. A regular pentagon has an angle of $108^\circ$, and $360 : 108$ is not a whole number, so gaps are left. With hexagons bees fill the surface without holes and use little wax.

## Drugače: Korak za korakom s številkami

Let us calculate all the data for a regular pentagon, step by step:

1. Number of vertices: $n = 5$.
2. Triangles from one vertex: $5 - 2 = 3$.
3. Sum of the angles: $3 \cdot 180^\circ = 540^\circ$.
4. One interior angle: $540^\circ : 5 = 108^\circ$.
5. Exterior angle: $360^\circ : 5 = 72^\circ$; check $108^\circ + 72^\circ = 180^\circ$.
6. Diagonals from a vertex: $5 - 3 = 2$; all the diagonals $\dfrac{5 \cdot 2}{2} = 5$.

In the same way you get the table of regular polygons:

| $n$ | $\alpha$ | $\alpha'$ |
|---|---|---|
| $3$ | $60^\circ$ | $120^\circ$ |
| $4$ | $90^\circ$ | $90^\circ$ |
| $6$ | $120^\circ$ | $60^\circ$ |
| $8$ | $135^\circ$ | $45^\circ$ |
| $10$ | $144^\circ$ | $36^\circ$ |

Notice that in each row the two angles add up to $180^\circ$.

## Drugače: Bolj natančno

**The sum of the exterior angles.** At each vertex $\alpha + \alpha' = 180^\circ$. We add over all $n$ vertices: the sum of the interior and exterior angles is $n \cdot 180^\circ$. From this we subtract the sum of the interior angles:

$$n \cdot 180^\circ - (n - 2) \cdot 180^\circ = 2 \cdot 180^\circ = 360^\circ$$

Here we used the multiplication of expressions; the variable $n$ cancels out and what is left is a number that does not depend on $n$.

**Diagonals in another way.** Every two vertices are connected by a line segment. There are $\dfrac{n(n - 1)}{2}$ pairs of vertices, since we connect each vertex to $n - 1$ others and count each pair twice. Among these segments $n$ are sides, and the rest are diagonals:

$$\frac{n(n - 1)}{2} - n = \frac{n^2 - 3n}{2} = \frac{n(n - 3)}{2}$$

The formula for the sum of the interior angles also holds for non-convex polygons, only there we cannot always draw the fan from one vertex.

## Preveri se

? What is the sum of the interior angles of an $n$-gon?
- $n \cdot 180^\circ$
~ This would be so if the shape split into $n$ triangles. The diagonals from one vertex give only $n - 2$ triangles.
+ $(n - 2) \cdot 180^\circ$
- $360^\circ$
~ This is the sum of the interior angles only for a quadrilateral, but for every convex polygon it is the sum of the exterior angles.
> The diagonals from one vertex divide an $n$-gon into $n - 2$ triangles, and each contributes $180^\circ$.

? A rhombus has all its sides $5\,\text{cm}$ long and one angle of $70^\circ$. Is it a regular polygon?
- Yes, because all its sides are equally long.
~ Equal sides are not enough. A regular polygon must also have all its angles equal.
- Yes, because its opposite angles are equal.
~ Opposite angles are equal in every parallelogram. A regular quadrilateral must have all four angles equal.
+ No, because its angles are not all equal.
> A rhombus with an angle of $70^\circ$ has angles of $70^\circ$ and $110^\circ$. The only regular quadrilateral is the square.

? Why do we divide by $2$ when counting all the diagonals?
- Because a diagonal divides the polygon into two parts.
~ A diagonal does cut the shape, but this has nothing to do with the counting. Dividing removes the double counting.
+ Because we count every diagonal from both its endpoints.
- Because every vertex has two adjacent vertices.
~ The adjacent vertices (and the vertex itself) are the reason for $n - 3$, not for dividing by $2$.
> We count the diagonal $AC$ at $A$ and at $C$, so the product $n(n - 3)$ is twice too large.

? What is the interior angle of a regular octagon?
- $45^\circ$
~ This is the exterior (and central) angle $\dfrac{360^\circ}{8}$. The interior angle is $180^\circ - 45^\circ$.
- $1080^\circ$
~ This is the sum of all the interior angles. Since they are equal, divide it by $8$.
- $180^\circ$
~ You calculated $\dfrac{8 \cdot 180^\circ}{8}$ and forgot the $-2$. An angle in a convex polygon is less than $180^\circ$.
+ $135^\circ$
> $\alpha = \dfrac{6 \cdot 180^\circ}{8} = \dfrac{1080^\circ}{8} = 135^\circ$.

? How many diagonals does a heptagon have?
- $28$
~ This is $7 \cdot 4$ without dividing by $2$. In this way you count every diagonal twice.
- $4$
~ This is the number of diagonals from one vertex, not of all of them.
+ $14$
> $D_7 = \dfrac{7 \cdot 4}{2} = 14$.

:::simboli
n | number of vertices (and sides) of a polygon | | | n ≥ 3
S_n | sum of the interior angles of an n-gon | S_n = (n - 2) \cdot 180^\circ | °
D_n | number of diagonals of an n-gon | D_n = \frac{n(n - 3)}{2} |
\alpha | interior angle of a regular n-gon | \alpha = \frac{(n - 2) \cdot 180^\circ}{n} | ° | α + α' = 180°
\alpha' | exterior angle of a regular n-gon | \alpha' = \dfrac{360^\circ}{n} | °
:::
