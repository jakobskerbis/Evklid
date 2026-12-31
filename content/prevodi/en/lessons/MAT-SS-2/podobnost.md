---
izvirnik: a8239470f27e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At full Moon, stick a $2\,\text{€}$ coin (diameter about $2.5\,\text{cm}$) to a window and move away from it. At about $275\,\text{cm}$ from your eye, the coin covers the Moon exactly. The Moon is $384\,000\,\text{km}$ away from us. How big is it? You cannot reach it with a tape measure, yet you will calculate the answer in three lines.

To do this you use something you already know: ratio and proportion, for example $\dfrac{x}{12} = \dfrac{3}{4}$, the sum of the interior angles of a triangle $180^\circ$, and Pythagoras' theorem.

Similarity extends this knowledge. Two shapes are similar if they have the same shape, while their size can be different. With similarity you can calculate the size of things you cannot measure directly, such as the diameter of the Moon, and it is also how you read a map or a plan. From similar triangles we also derive two theorems about the right-angled triangle, **Euclid's theorem** and the **altitude theorem**. We use them to calculate the segments of the hypotenuse and the height, and we get Pythagoras' theorem as a consequence.

## Razlaga

**1. Similar triangles.** The triangles $ABC$ and $A'B'C'$ are **similar**, which we write as $\triangle ABC \sim \triangle A'B'C'$, if:

- corresponding angles are equal: $\alpha = \alpha'$, $\beta = \beta'$, $\gamma = \gamma'$,
- the ratios of corresponding sides are equal:
$$\frac{a'}{a} = \frac{b'}{b} = \frac{c'}{c} = k$$

The number $k$ is the **similarity ratio**. If $k > 1$, the second triangle is larger; if $k < 1$, it is smaller. When $k = 1$ the triangles are congruent.

Similarity is easiest to understand alongside **congruence**, which you know from primary school. There is just one difference: in congruent triangles the sides are *equal*, while in similar triangles they are only *in the same ratio*.

| | Congruent | Similar |
|---|---|---|
| angles | equal | equal |
| sides | equal | $k$ times as long |
| area | equal | $k^2$ times as large |
| notation | $\cong$ | $\sim$ |

**2. Corresponding sides.** Corresponding sides lie opposite equal angles. The shortest side of the first triangle corresponds to the shortest side of the second.

**3. Theorems on the similarity of triangles.** You do not need to check everything. The SSS, SAS and SSA theorems have the same names as the congruence theorems; only “equal sides” is replaced by “equal ratio of sides”. Instead of ASA, AA is already enough. Two triangles are similar as soon as one of the following holds:

- **AA:** they have two equal angles. The third angle is then automatically equal, since the sum of the angles is $180^\circ$.
- **SSS:** the ratios of all three pairs of corresponding sides are equal.
- **SAS:** the ratios of two pairs of corresponding sides are equal and the angles between them are equal.
- **SSA:** the ratios of two pairs of corresponding sides are equal and the angles opposite the longer of these two sides are equal.

**4. Areas.** If the ratio of lengths is $k$, the ratio of areas is $k^2$.

:::premisli
You print a photo of the Moon so that its diameter is $3$ times as large as on the first print. How many times as much ink do you use for the circle of the Moon? Predict before you read on.
---
About $9$ times as much. The circle is stretched $3$ times in width and $3$ times in height, so its area becomes $k^2 = 3^2 = 9$ times as large.
:::

**5. The right-angled triangle and the height to the hypotenuse.** The triangle $ABC$ has its right angle at $C$. The hypotenuse is $c = |AB|$ and the two shorter sides (legs) are $a = |BC|$ and $b = |AC|$. The height from $C$ meets the hypotenuse at the point $D$ and has length $v_c = |CD|$. The point $D$ divides the hypotenuse into two segments:

- $c_a = |DB|$ is the segment next to the side $a$,
- $c_b = |AD|$ is the segment next to the side $b$,

so $c = c_a + c_b$. The height divides the triangle into two smaller right-angled triangles that are similar to each other and also to the large triangle. The proof is below in the section “More precisely”.

:::risba skica
opis: A right-angled triangle ABC with the right angle at C. The hypotenuse AB is horizontal and 25 long. The height from C falls perpendicularly to the point D on the hypotenuse and is 12 long. The segment AD next to the side b measures 16, and the segment DB next to the side a measures 9. The side a = BC measures 15, and the side b = AC measures 20.
območje: -2; -3 .. 27; 14
enota: 10
lik: 0; 0 -> 25; 0 -> 16; 12 | modra
črta: 16; 12 -> 16; 0 | oranžna črtkano
pravikot: 16; 12 | 0; 0 | 25; 0
pravikot: 16; 0 | 25; 0 | 16; 12
točka: 0; 0 | A | pod levo
točka: 25; 0 | B | pod desno
točka: 16; 12 | C | nad
točka: 16; 0 | D | pod
napis: 8; 0 | c_b = 16 | pod
napis: 20,5; 0 | c_a = 9 | pod
napis: 16; 5 | v_c = 12 | levo
napis: 20,5; 6 | a = 15 | desno
napis: 8; 6 | b = 20 | levo
:::

**6. Euclid's theorem.** Pythagoras' theorem connects *both* shorter sides with the hypotenuse. Euclid's theorem takes each of them separately and connects it with the hypotenuse and one segment. The square of a shorter side equals the product of the hypotenuse and the segment next to that side:

$$a^2 = c \cdot c_a, \qquad b^2 = c \cdot c_b$$

**7. The altitude theorem.** The square of the height to the hypotenuse equals the product of the two segments of the hypotenuse:

$$v_c^2 = c_a \cdot c_b$$

In the drawing above: $15^2 = 25 \cdot 9$, $20^2 = 25 \cdot 16$ and $12^2 = 9 \cdot 16$.

:::premisli
What happens if the height divides the hypotenuse into two equal segments, $c_a = c_b$? How long is the height then compared with a segment, and what kind of triangle is it?
---
From $v_c^2 = c_a \cdot c_a = c_a^2$ it follows that $v_c = c_a$: the height is as long as each segment. The two shorter sides are equal ($a^2 = c \cdot c_a = b^2$), so the triangle is an isosceles right-angled triangle, and the angles at the hypotenuse are $45^\circ$.
:::

**8. Enlargement.** We can get similar shapes with a map. We choose a point $S$, the **centre of enlargement**, and a number $k \ne 0$, the **scale factor**. The **enlargement** assigns to each point $T$ the point $T'$ on the line $ST$ for which

$$|ST'| = |k| \cdot |ST|$$

When $k > 0$, $T'$ lies on the same side of the centre as $T$ (on the ray $ST$), and when $k < 0$ it lies on the opposite side. Only the centre $S$ is mapped to itself. This is how a projector works: the centre is in the lens and the picture on the screen is enlarged. The coin and the Moon in Example 2 are also connected by an enlargement with its centre in the eye.

- A line segment is mapped to a parallel line segment that is $|k|$ times as long: $|A'B'| = |k| \cdot |AB|$.
- Angles are preserved.
- So the image of a shape is similar to the shape with the similarity ratio $|k|$, and the area is multiplied by $k^2$.

When $|k| > 1$ the shape gets larger, when $|k| < 1$ it gets smaller. When $k = 1$ everything stays in place, and when $k = -1$ the enlargement is a reflection in the point $S$.

In the coordinate system, we measure the displacement of the point from the centre and multiply it by $k$. With the centre $S(x_S, y_S)$, the point $T(x, y)$ is mapped to $T'(x', y')$:

$$x' = x_S + k\,(x - x_S), \qquad y' = y_S + k\,(y - y_S)$$

With the centre at the origin it is simply $T'(kx, ky)$. In the drawing the centre is at the origin: the larger triangle is the image of the triangle $ABC$ with $k = 2$, and the smaller one on the other side of the centre is its image with $k = -\frac{1}{2}$.

:::risba graf
opis: An enlargement with the centre at the origin S. The blue triangle ABC has the vertices A(2, 1), B(4, 1), C(3, 3). With k = 2 it is mapped to the orange triangle A'B'C' with the vertices (4, 2), (8, 2), (6, 6), whose sides are twice as long. With k = −1/2 it is mapped to the green triangle with the vertices (−1, −0.5), (−2, −0.5), (−1.5, −1.5) on the other side of the centre. Dashed lines through S connect corresponding vertices.
x: -3 .. 9 | 1 | x
y: -2 .. 7 | 1 | y
enako: da
črta: -1; -0,5 -> 4; 2 | siva črtkano
črta: -2; -0,5 -> 8; 2 | siva črtkano
črta: -1,5; -1,5 -> 6; 6 | siva črtkano
lik: 2; 1 -> 4; 1 -> 3; 3 | modra
lik: 4; 2 -> 8; 2 -> 6; 6 | oranžna
lik: -1; -0,5 -> -2; -0,5 -> -1,5; -1,5 | zelena
točka: 0; 0 | S | nad levo
točka: 2; 1 | A | pod
točka: 4; 1 | B | pod
točka: 3; 3 | C | levo
točka: 4; 2 | A' | nad levo
točka: 8; 2 | B' | pod
točka: 6; 6 | C' | levo
:::

In the simulation below (“Similarity and enlargement”), set k = 2 and then k = 0.5. Observe that the ratio of the sides is $k$, while the ratio of the areas is $4$ or $0.25$ respectively, that is $k^2$. Where does the image lie relative to the centre (O in the simulation) when you set a negative k?

## Rešeni primeri

### Example 1: similarity ratio and unknown sides

The triangle $ABC$ has sides $a = 4\,\text{cm}$, $b = 6\,\text{cm}$, $c = 8\,\text{cm}$. The triangle $A'B'C'$ is similar to it and has the side $a' = 10\,\text{cm}$, which corresponds to the side $a$. Calculate $b'$ and $c'$.

**Podatki:** $a = 4\,\text{cm}$, $b = 6\,\text{cm}$, $c = 8\,\text{cm}$, $a' = 10\,\text{cm}$, $\triangle ABC \sim \triangle A'B'C'$
**Iščemo:** the sides $b'$ and $c'$

:::formula
$k = \dfrac{a'}{a}$, then $b' = k \cdot b$ and $c' = k \cdot c$
:::

**Rešitev:**

1. The corresponding sides are $a$ and $a'$, so $k = \dfrac{a'}{a} = \dfrac{10}{4} = 2.5$.
2. All sides increase by the same factor: $b' = k \cdot b = 2.5 \cdot 6 = 15\,\text{cm}$.
3. Similarly, $c' = 2.5 \cdot 8 = 20\,\text{cm}$.
4. We check: $\dfrac{15}{6} = 2.5$ and $\dfrac{20}{8} = 2.5$. ✓
5. Answer: $b' = 15\,\text{cm}$ and $c' = 20\,\text{cm}$.

### Example 2: how big is the Moon

Let's answer the question from the beginning. A coin with a diameter of $2.5\,\text{cm}$ at a distance of $275\,\text{cm}$ from the eye exactly covers the Moon, which is $384\,000\,\text{km}$ away from us. What is the diameter of the Moon?

**Podatki:** diameter of the coin $p = 2.5\,\text{cm}$, distance of the coin from the eye $r = 275\,\text{cm}$, distance of the Moon $R = 384\,000\,\text{km}$
**Iščemo:** the diameter of the Moon $x$

:::formula
$\dfrac{x}{R} = \dfrac{p}{r}$ (similar triangles with a vertex in the eye)
:::

**Rešitev:**

1. **Sketch.** Two rays lead from the eye to the two edges of the coin and continue to the edges of the Moon. This gives two isosceles triangles with a vertex in the eye: a small one with the coin and a large one with the Moon.
2. **Why are they similar?** The angle at the eye is common. The coin is parallel to the diameter of the Moon, so the angles at the bases are equal too (corresponding angles at parallel lines). By the AA theorem the triangles are similar.
3. **Proportion.** Diameter corresponds to diameter and distance to distance, so $\dfrac{x}{384\,000} = \dfrac{2.5}{275}$. The ratio on the right has no unit, because both lengths are in cm.
4. **Calculation.** $x = \dfrac{2.5 \cdot 384\,000}{275} \approx 3491\,\text{km}$.
5. **Answer.** The diameter of the Moon is about $3500\,\text{km}$. The accurately measured diameter is $3474\,\text{km}$, so our estimate is very good.

### Example 3: Euclid's theorem and the altitude theorem

In a right-angled triangle, the height to the hypotenuse divides the hypotenuse into the segments $c_a = 9\,\text{cm}$ and $c_b = 16\,\text{cm}$. Calculate the height $v_c$ and the two shorter sides $a$ and $b$.

**Podatki:** $c_a = 9\,\text{cm}$, $c_b = 16\,\text{cm}$, right angle at $C$
**Iščemo:** the height $v_c$ and the two shorter sides $a$ and $b$

:::formula
$c = c_a + c_b$, altitude theorem $v_c^2 = c_a \cdot c_b$, Euclid's theorem $a^2 = c \cdot c_a$ and $b^2 = c \cdot c_b$
:::

**Rešitev:**

1. **Hypotenuse.** $c = c_a + c_b = 9 + 16 = 25\,\text{cm}$.
2. **Height.** We use the altitude theorem: $v_c^2 = c_a \cdot c_b = 9 \cdot 16 = 144$, so $v_c = \sqrt{144} = 12\,\text{cm}$.
3. **Side $a$.** The segment $c_a$ lies next to the side $a$, so $a^2 = c \cdot c_a = 25 \cdot 9 = 225$ and $a = 15\,\text{cm}$.
4. **Side $b$.** $b^2 = c \cdot c_b = 25 \cdot 16 = 400$ and $b = 20\,\text{cm}$.
5. **We check with Pythagoras' theorem:** $15^2 + 20^2 = 225 + 400 = 625 = 25^2$. ✓
6. Answer: the height is $12\,\text{cm}$, and the two shorter sides measure $15\,\text{cm}$ and $20\,\text{cm}$. This is the triangle from the drawing in the explanation.

### Example 4: your turn

A right-angled triangle has hypotenuse $c = 50\,\text{cm}$ and one shorter side $a = 30\,\text{cm}$. Calculate the segments of the hypotenuse and the height $v_c$.

**Podatki:** $c = 50\,\text{cm}$, $a = 30\,\text{cm}$
**Iščemo:** the segments $c_a$, $c_b$ and the height $v_c$

:::formula
Euclid's theorem $a^2 = c \cdot c_a$, then $c_b = c - c_a$ and the altitude theorem $v_c^2 = c_a \cdot c_b$
:::

**Rešitev:**

1. The problem is reversed: the square of a shorter side is known and we are looking for a segment. From Euclid's theorem $c_a = \dfrac{a^2}{c} = \dfrac{900}{50} = 18\,\text{cm}$.
2. Now calculate the other segment and the height yourself.

:::premisli
What do $c_b$ and $v_c$ measure?
---
$c_b = 50 - 18 = 32\,\text{cm}$ and $v_c^2 = 18 \cdot 32 = 576$, so $v_c = 24\,\text{cm}$. Check: $b^2 = 50 \cdot 32 = 1600$, $b = 40\,\text{cm}$, and $30 \cdot 40 = 50 \cdot 24$, because both are twice the area.
:::

### Example 5: enlargement in coordinates

The triangle $ABC$ has the vertices $A(2, 2)$, $B(4, 2)$ and $C(2, 3)$. Map it with an enlargement with centre $S(1, 1)$ and scale factor a) $k = 2$, b) $k = -1$. Compare the areas of the images with the area of the triangle $ABC$.

**Podatki:** $A(2, 2)$, $B(4, 2)$, $C(2, 3)$, centre $S(1, 1)$, scale factors $k = 2$ and $k = -1$
**Iščemo:** the vertices of the images and their areas

:::formula
$x' = x_S + k\,(x - x_S)$, $\;y' = y_S + k\,(y - y_S)$; the area of the image is $k^2$ times the area of the shape
:::

**Rešitev:**

1. Displacements from the centre: $A$ is $1$ to the right of and $1$ up from $S$, $B$ is $3$ to the right and $1$ up, $C$ is $1$ to the right and $2$ up.
2. a) With $k = 2$ we double the displacements: $A'(1 + 2, 1 + 2) = A'(3, 3)$, $B'(1 + 6, 1 + 2) = B'(7, 3)$, $C'(1 + 2, 1 + 4) = C'(3, 5)$.
3. b) With $k = -1$ we reverse the displacements: $A''(1 - 1, 1 - 1) = A''(0, 0)$, $B''(1 - 3, 1 - 1) = B''(-2, 0)$, $C''(1 - 1, 1 - 2) = C''(0, -1)$.
4. The triangle $ABC$ has its right angle at $A$, the two shorter sides measure $|AB| = 2$ and $|AC| = 1$, so $P = \dfrac{2 \cdot 1}{2} = 1$.
5. The image with $k = 2$ has shorter sides $4$ and $2$: $P' = \dfrac{4 \cdot 2}{2} = 4 = 2^2 \cdot 1$. The image with $k = -1$ has shorter sides $2$ and $1$: $P'' = 1 = (-1)^2 \cdot 1$.
6. Answer: a) $A'(3, 3)$, $B'(7, 3)$, $C'(3, 5)$, the area is $4$ times as large; b) $A''(0, 0)$, $B''(-2, 0)$, $C''(0, -1)$, the triangle is congruent to $ABC$ (reflected in $S$), the area is the same.

## Pogoste napake

- **Sides matched incorrectly.** The ratio must connect *corresponding* sides, that is, those that lie opposite equal angles. Before you write down the proportion, mark the equal angles.
- **The ratio reversed on one side.** Whatever you divide on the left in a certain order (for example, diameter by distance), you must also divide in the same order on the right. For the Moon, writing $\dfrac{x}{384\,000} = \dfrac{275}{2.5}$ is wrong: on the left the diameter is divided by the distance, on the right the distance by the diameter.
- **The area grows by $k$ instead of $k^2$.** Anyone who thinks “twice as long, twice as large” forgets that the shape is stretched in two directions. If the lengths are twice as large, the area is four times as large. You get $k$ from the ratio of the areas by taking the square root.
- **The segments swapped in Euclid's theorem.** The square of the side $a$ equals $c \cdot c_a$, where $c_a$ is the segment *next to* the side $a$ (between $B$ and the foot of the height). Do not use the segment next to the other side.
- **The forgotten root.** We have $v_c^2 = c_a \cdot c_b$ and $a^2 = c \cdot c_a$. If you write the product as the final result, then for the segments $4$ and $25$ you get a height of $100$, which is longer than the hypotenuse. Take the square root at the end.

## Povzetek

- Two triangles are **similar** if their corresponding angles are equal and the ratios of corresponding sides are equal.
- This ratio is the **similarity ratio** $k$.
- Two equal angles (AA) or one of the theorems SSS, SAS, SSA is enough.
- The ratio of lengths is $k$, the ratio of areas is $k^2$.
- In a right-angled triangle, the height to the hypotenuse divides the hypotenuse into the segments $c_a$ and $c_b$, and the triangle into two similar triangles.

**Euclid's theorem:**

$$a^2 = c \cdot c_a, \quad b^2 = c \cdot c_b$$

**Altitude theorem:**

$$v_c^2 = c_a \cdot c_b$$

**Enlargement** with centre $S$ and scale factor $k \ne 0$:

$$|ST'| = |k| \cdot |ST|$$

- When $k < 0$, $T'$ is on the other side of $S$.
- The image is similar to the shape with the ratio $|k|$; the area is multiplied by $k^2$.
- In exercises, first draw a sketch and mark the equal angles, and only then write down the proportion.

## Ponovitev

**Formule**
- $\dfrac{a'}{a} = \dfrac{b'}{b} = \dfrac{c'}{c} = k$ (learn by heart)
- the ratio of areas is $k^2$ (learn by heart)
- $a^2 = c \cdot c_a$, $\;b^2 = c \cdot c_b$ (formula sheet)
- $v_c^2 = c_a \cdot c_b$ (formula sheet)
- enlargement: $|ST'| = |k| \cdot |ST|$ (learn by heart)

**Postopek**
1. Draw a sketch and mark the equal angles.
2. Justify the similarity with AA, SSS, SAS or SSA.
3. Match the corresponding sides and calculate $k$.
4. Write down the proportion in the same order on both sides.
5. Calculate the unknown length; for areas, use $k^2$.

**Pazi na**
- Match the sides opposite equal angles.
- The area is multiplied by $k^2$, not by $k$.
- With Euclid's theorem and the altitude theorem, take the square root at the end.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

In the triangle $ABC$, a line parallel to the side $AB$ meets the side $AC$ at the point $M$ and the side $BC$ at the point $N$. We have $|CM| = 4\,\text{cm}$ and $|MA| = 2\,\text{cm}$, and the area of the triangle $MNC$ is $12\,\text{cm}^2$. Calculate the area of the trapezium $ABNM$.

**Rešitev:**

1. Since $MN \parallel AB$, the angles at $M$ and $A$ are corresponding angles at parallel lines and therefore equal; the angle at $C$ is common. By the AA theorem the triangles $ABC$ and $MNC$ are similar.
2. The corresponding sides are $|CA| = 4\,\text{cm} + 2\,\text{cm} = 6\,\text{cm}$ and $|CM| = 4\,\text{cm}$, so the similarity ratio is $k = \dfrac{|CA|}{|CM|} = \dfrac{6}{4} = \dfrac{3}{2}$.
3. The ratio of the areas is $k^2 = \dfrac{9}{4}$, so the area of the triangle $ABC$ is $\dfrac{9}{4} \cdot 12\,\text{cm}^2 = 27\,\text{cm}^2$.
4. The trapezium $ABNM$ is the triangle $ABC$ without the triangle $MNC$: $27\,\text{cm}^2 - 12\,\text{cm}^2 = 15\,\text{cm}^2$.
5. Answer: the area of the trapezium $ABNM$ is $15\,\text{cm}^2$.

**Točkovanje:** 1 mark for the similarity of the triangles and $k = \dfrac{3}{2}$, 1 mark for the area of the triangle $ABC$ ($27\,\text{cm}^2$), 1 mark for the area of the trapezium ($15\,\text{cm}^2$).

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

In the right-angled triangle $ABC$ with the right angle at $C$, $D$ is the foot of the height from the vertex $C$ to the hypotenuse. The height measures $|CD| = 6\,\text{cm}$ and a segment of the hypotenuse measures $|DB| = 3\,\text{cm}$.

a) Calculate the length of the segment $|AD|$ and the length of the hypotenuse $|AB|$. (2 marks)
b) Calculate the lengths of the two shorter sides $a = |BC|$ and $b = |AC|$. Write the results with simplified roots. (2 marks)
c) Justify that the triangles $ACD$ and $CBD$ are similar. Calculate the similarity ratio $k = \dfrac{|AC|}{|CB|}$ and the ratio of the areas of the triangles $ACD$ and $CBD$. (3 marks)

**Rešitev:**

1. a) The segment $|DB|$ lies next to the side $a$, so $c_a = 3\,\text{cm}$, and the segment we are looking for is $c_b = |AD|$. By the altitude theorem $v_c^2 = c_a \cdot c_b$, so $c_b = \dfrac{v_c^2}{c_a} = \dfrac{36}{3} = 12\,\text{cm}$.
2. a) Hypotenuse: $c = c_a + c_b = 3 + 12 = 15\,\text{cm}$.
3. b) By Euclid's theorem $a^2 = c \cdot c_a = 15 \cdot 3 = 45$, so $a = \sqrt{45} = 3\sqrt{5}\,\text{cm}$.
4. b) Likewise $b^2 = c \cdot c_b = 15 \cdot 12 = 180$, so $b = \sqrt{180} = 6\sqrt{5}\,\text{cm}$. We check: $45 + 180 = 225 = 15^2$. ✓
5. c) Both triangles have their right angle at $D$. The angle of the triangle $ACD$ at $A$ is the angle $\alpha$ of the triangle $ABC$. In the triangle $CBD$ the angle at $C$ equals $90^\circ - \beta = \alpha$. The triangles have two equal angles, so they are similar by the AA theorem.
6. c) The corresponding sides are the hypotenuses of the two triangles, $|AC|$ and $|CB|$: $k = \dfrac{6\sqrt{5}}{3\sqrt{5}} = 2$. We also check with another pair of corresponding sides: $\dfrac{|AD|}{|CD|} = \dfrac{12}{6} = 2$. ✓
7. c) The ratio of the areas is $k^2 = 4$. We check: the area of the triangle $ACD$ is $\dfrac{12 \cdot 6}{2} = 36\,\text{cm}^2$, the area of the triangle $CBD$ is $\dfrac{3 \cdot 6}{2} = 9\,\text{cm}^2$, and $36 : 9 = 4$. ✓
8. Answer: a) $|AD| = 12\,\text{cm}$, $|AB| = 15\,\text{cm}$; b) $a = 3\sqrt{5}\,\text{cm}$, $b = 6\sqrt{5}\,\text{cm}$; c) the triangles are similar by the AA theorem, $k = 2$, the ratio of the areas is $4 : 1$.

**Točkovanje:** a) 1 mark for the altitude theorem with the data substituted and $|AD| = 12\,\text{cm}$, 1 mark for $|AB| = 15\,\text{cm}$; b) 1 mark for $a = 3\sqrt{5}\,\text{cm}$, 1 mark for $b = 6\sqrt{5}\,\text{cm}$ (the correct segments in Euclid's theorem); c) 1 mark for justifying the similarity with two equal angles, 1 mark for $k = 2$, 1 mark for the ratio of the areas $4$.

### Oral question 1

:::premisli
List the theorems on the similarity of triangles and explain why two pairs of equal angles are enough in the AA theorem.
---
By the AA theorem, two triangles are similar if they have two equal angles. Two angles are enough because the sum of the interior angles of a triangle is $180^\circ$, so the third angles are equal too. By the SSS theorem, two triangles are similar if the ratios of all three pairs of corresponding sides are equal. By the SAS theorem, they are similar if the ratios of two pairs of corresponding sides are equal and the angles between these sides are equal. By the SSA theorem, they are similar if the ratios of two pairs of corresponding sides are equal and the angles opposite the longer of these two sides are equal.
:::

### Oral question 2

:::premisli
Prove Euclid's theorem in a right-angled triangle and derive Pythagoras' theorem from it.
---
In the right-angled triangle $ABC$ with the right angle at $C$, the height from $C$ meets the hypotenuse at the point $D$ and divides it into the segments $c_a = |DB|$ and $c_b = |AD|$. The triangles $ABC$ and $CBD$ have a right angle and a common angle at $B$, so they are similar by the AA theorem. From the ratio of corresponding sides $\dfrac{c}{a} = \dfrac{a}{c_a}$ it follows that $a^2 = c \cdot c_a$; in the same way, from the similarity of the triangles $ABC$ and $ACD$ it follows that $b^2 = c \cdot c_b$. When we add the two equalities, we get $a^2 + b^2 = c\,(c_a + c_b) = c^2$, which is Pythagoras' theorem.
:::

### Oral question 3

:::premisli
What is the ratio of the areas of two similar triangles? Justify your answer.
---
If two triangles are similar with the similarity ratio $k$, the ratio of their areas is $k^2$. All the lengths of the second triangle are $k$ times as long, so this is also true of a chosen side and the height to it. The area is half the product of a side and the height, so it is multiplied by $k \cdot k = k^2$. For example, with sides twice as long, the area is four times as large.
:::

## Drugače: Na sliki

Imagine a photo that you enlarge on a photocopier. Every piece of the picture is enlarged by the same factor, but the machine does not change the angles. The enlarged triangle is similar to the original one, and the enlargement factor is $k$.

In a right-angled triangle, draw the height to the hypotenuse. You get three right-angled triangles:

- the large triangle $ABC$ with hypotenuse $c$,
- the triangle $CBD$ with hypotenuse $a$ (the segment $c_a$ lies in it),
- the triangle $ACD$ with hypotenuse $b$ (the segment $c_b$ lies in it).

All three have the same angles $\alpha$, $\beta$ and $90^\circ$, only different sizes. If you imagine the two smaller triangles rotated and enlarged, they fit the large one. All the ratios in Euclid's theorem and the altitude theorem come from this.

## Drugače: Iz vsakdanjega življenja

**A map.** On a map with a scale of $1 : 50\,000$, the distance between two places is $6\,\text{cm}$. In reality this is $6 \cdot 50\,000 = 300\,000\,\text{cm} = 3\,\text{km}$. The map is similar to the terrain with the ratio $k = \dfrac{1}{50\,000}$. The map does not change the angles between paths.

**A long shadow, a tall tower.** When the sun is setting, shadows are long. But the ratio between the height of an object and the length of its shadow at the same moment is the same for all objects. So you can calculate the height of a tower with a stick and a tape measure.

**The plan of a house.** An architect draws a plan at a scale of $1 : 100$. A length of $5\,\text{cm}$ on the plan is $5\,\text{m}$ in reality, while an area of $1\,\text{cm}^2$ on the plan is $10\,000\,\text{cm}^2 = 1\,\text{m}^2$ in reality. So areas are multiplied by $k^2$ and lengths by $k$.

## Drugače: Korak za korakom s številkami

Take a right-angled triangle with shorter sides $a = 6\,\text{cm}$ and $b = 8\,\text{cm}$. The hypotenuse is $c = 10\,\text{cm}$, since $36 + 64 = 100$. Let's calculate everything with similarity.

| Step | Calculation | Result |
|---|---|---|
| Segment next to $a$ from Euclid: $a^2 = c \cdot c_a$ | $c_a = \dfrac{36}{10}$ | $c_a = 3.6\,\text{cm}$ |
| Segment next to $b$ from Euclid: $b^2 = c \cdot c_b$ | $c_b = \dfrac{64}{10}$ | $c_b = 6.4\,\text{cm}$ |
| We check the sum | $3.6 + 6.4$ | $10 = c$ ✓ |
| Height from the altitude theorem | $v_c^2 = 3.6 \cdot 6.4 = 23.04$ | $v_c = 4.8\,\text{cm}$ |

We also check the height with the area. The area is $\dfrac{a \cdot b}{2} = \dfrac{6 \cdot 8}{2} = 24\,\text{cm}^2$ and also $\dfrac{c \cdot v_c}{2} = \dfrac{10 \cdot 4.8}{2} = 24\,\text{cm}^2$. ✓

## Drugače: More precisely (proof)

**Similarity of the triangles.** In the right-angled triangle $ABC$ (right angle at $C$), let $D$ be the foot of the height from $C$. Let the angles be $\alpha$ at $A$ and $\beta$ at $B$, where $\alpha + \beta = 90^\circ$.

- $\triangle ABC$ and $\triangle CBD$: both have a right angle (at $C$ and at $D$ respectively) and the common angle $\beta$ at $B$. By the AA theorem they are similar.
- $\triangle ABC$ and $\triangle ACD$: both have a right angle and the common angle $\alpha$ at $A$. By the AA theorem they are similar.
- $\triangle ACD$ and $\triangle CBD$: in the first, the angle at $C$ equals $90^\circ - \alpha = \beta$; in the second, the angle at $C$ equals $90^\circ - \beta = \alpha$. Both have a right angle at $D$, so they are similar by AA. The corresponding vertices are $A \leftrightarrow C$, $C \leftrightarrow B$, $D \leftrightarrow D$.

**Euclid's theorem.** From $\triangle ABC \sim \triangle CBD$ it follows that
$$\frac{|AB|}{|CB|} = \frac{|CB|}{|DB|} \;\Rightarrow\; \frac{c}{a} = \frac{a}{c_a} \;\Rightarrow\; a^2 = c \cdot c_a.$$
From $\triangle ABC \sim \triangle ACD$ it follows similarly that $\dfrac{c}{b} = \dfrac{b}{c_b}$, so $b^2 = c \cdot c_b$.

**Altitude theorem.** From $\triangle ACD \sim \triangle CBD$ it follows that
$$\frac{|AD|}{|CD|} = \frac{|CD|}{|DB|} \;\Rightarrow\; \frac{c_b}{v_c} = \frac{v_c}{c_a} \;\Rightarrow\; v_c^2 = c_a \cdot c_b.$$

**Pythagoras' theorem as a consequence.** We add the two forms of Euclid's theorem:
$$a^2 + b^2 = c \cdot c_a + c \cdot c_b = c\,(c_a + c_b) = c \cdot c = c^2.$$

**Areas.** If two triangles are similar with the ratio $k$, the base of the larger one is $k$ times as long, and so is the height to it. The area is therefore $\dfrac{k z \cdot k v}{2} = k^2 \cdot \dfrac{z v}{2}$, that is, $k^2$ times as large.

## Preveri se

? Look at the drawing of the right-angled triangle with the height $v_c$ in the explanation. Which relation holds for the side $a = |BC|$?
- $a^2 = c \cdot c_b$
~ $c_b$ lies next to the side $b$ (between $A$ and $D$). For the side $a$ you take the segment next to it, $c_a = |DB|$.
+ $a^2 = c \cdot c_a$
- $a^2 = c_a \cdot c_b$
~ The product of the two segments gives the square of the height (the altitude theorem), not the square of a shorter side.
> Euclid's theorem: the square of a shorter side is the product of the hypotenuse and the segment next to that side. In the drawing $15^2 = 25 \cdot 9$.

? Why are the eye–coin triangle and the eye–Moon triangle in Example 2 similar?
- Because they have sides of equal length.
~ Congruent triangles have sides of equal length. Similar ones have only the same ratio of sides.
+ Because they have a common angle at the eye and equal angles at the base (AA).
- Because both round objects are equally far from the eye.
~ The distances are very different ($275\,\text{cm}$ and $384\,000\,\text{km}$). The similarity comes from the equal angles.
> The common angle at the eye and the parallel bases give two pairs of equal angles. By the AA theorem the triangles are similar.

? We enlarge a triangle so that its area is $9$ times as large. What is the similarity ratio $k$?
- $9$
~ This is the ratio of the areas, $k^2$. The lengths increase by a factor of $k = \sqrt{9}$.
- $4.5$
~ Half of $9$ has nothing to do with the area. The area grows with the square of $k$, so you take the square root.
+ $3$
> The ratio of the areas is $k^2 = 9$, so $k = 3$.

? In a photo the diameter of the Moon measures $3.5\,\text{cm}$, and a crater on it $0.2\,\text{cm}$. The diameter of the Moon is about $3500\,\text{km}$. Estimate the diameter of the crater.
- $20\,\text{km}$
~ The photo is reduced by $3500\,\text{km} : 3.5\,\text{cm}$, so $1\,\text{cm}$ means $1000\,\text{km}$; $0.2\,\text{cm}$ is $200\,\text{km}$, not $20$.
+ $200\,\text{km}$
- $700\,\text{km}$
~ This is $0.2 \cdot 3500$: you forgot to divide by $3.5$. The ratio is $\dfrac{0.2}{3.5}$, not $0.2$.
> In the picture, the crater and the Moon are reduced by the same factor: $1\,\text{cm}$ in the picture is $1000\,\text{km}$, so $0.2\,\text{cm}$ means $200\,\text{km}$.

? The height to the hypotenuse divides the hypotenuse into segments of $4\,\text{cm}$ and $21\,\text{cm}$. How long is the shorter side next to the segment of $4\,\text{cm}$?
- $100\,\text{cm}$
~ This is $a^2$. At the end you still have to take the square root.
- $\sqrt{84}\,\text{cm}$
~ $\sqrt{4 \cdot 21}$ is the height $v_c$ (the altitude theorem), not a shorter side.
+ $10\,\text{cm}$
- $\sqrt{525}\,\text{cm}$
~ $25 \cdot 21$ uses the segment next to the other side. The side next to the segment of $4\,\text{cm}$ needs exactly that segment.
> First the hypotenuse $c = 4 + 21 = 25\,\text{cm}$, then Euclid's theorem $a^2 = 25 \cdot 4 = 100$, so $a = 10\,\text{cm}$.

? (no calculator) An enlargement with centre $S(1, 2)$ and scale factor $k = -2$ maps the point $T(3, 5)$ to the point $T'$. What is the first coordinate (x-coordinate) of the point $T'$?
= -3 | 0
~ 5 | You took $k = 2$. With a negative $k$, $T'$ lies on the other side of the centre.
~ -6 | You enlarged from the origin, $-2 \cdot 3$. You measure the displacement from the centre $S$.
~ -4 | If you calculated $-2 \cdot (3 - 1)$, this is only the multiplied displacement; you still have to add $x_S = 1$ to it. If you calculated the second coordinate $y' = -4$: we are asking for the first, $x'$.
> $x' = 1 + (-2) \cdot (3 - 1) = 1 - 4 = -3$. (The second coordinate: $y' = 2 + (-2) \cdot (5 - 2) = -4$, so $T'(-3, -4)$.)

? We map a shape with an area of $5\,\text{cm}^2$ with an enlargement with scale factor $k = -3$. What is the area of the image?
= 45 cm² | 0
~ -45 | An area is not negative. The ratio of the areas is $k^2 = (-3)^2 = 9$.
~ 15 | The lengths are multiplied by $|k| = 3$, and the area by $k^2 = 9$.
> The image is similar to the shape with the ratio $|k| = 3$, so its area is $9 \cdot 5\,\text{cm}^2 = 45\,\text{cm}^2$.

:::simboli
a, b, c | sides of the triangle | | | with the height to the hypotenuse: a, b the two shorter sides, c hypotenuse
a', b', c' | corresponding sides of the similar triangle | | |
k | similarity ratio; for an enlargement, the scale factor | k = \frac{a'}{a} | | k > 1: larger triangle, k < 1: smaller; the scale factor of an enlargement can also be negative
S | centre of enlargement | | |
T, T' | a point and its image under an enlargement | | |
y | second coordinate of the point $T$ (for an enlargement) | | |
x_S, y_S | coordinates of the centre of enlargement | | |
x', y' | coordinates of the image $T'$ | x' = x_S + k\,(x - x_S) | |
P, P', P'' | area of the triangle and of its images | | |
c_a | segment of the hypotenuse next to the side a | | | a² = c · c_a
c_b | segment of the hypotenuse next to the side b | | | b² = c · c_b
v_c | height to the hypotenuse | v_c^2 = c_a \cdot c_b | |
x | diameter of the Moon | x = \frac{p \cdot R}{r} | km | for an enlargement, the first coordinate of the point $T$
p | diameter of the coin | | cm
r | distance of the coin from the eye | | cm
R | distance from the Earth to the Moon | | km
A, B, C | vertices of the triangle | | | the right angle is at C; for an enlargement, any triangle; in Example 5 the right angle is at A
D | foot of the height to the hypotenuse | | |
M, N | intersections of the line parallel to AB with the sides AC and BC (Matura question 1) | | |
:::

<<RACUN
vrednost: (4+2)/4 | 3/2
vrednost: (3/2)^2*12 | 27
vrednost: 27-12 | 15
vrednost: 6^2/3 | 12
vrednost: 3+12 | 15
vrednost: sqrt(15*3) | 3*sqrt(5)
vrednost: sqrt(15*12) | 6*sqrt(5)
vrednost: (6*sqrt(5))/(3*sqrt(5)) | 2
vrednost: (12*6/2)/(3*6/2) | 4
vrednost: 12*6/2 | 36
vrednost: 3*6/2 | 9
vrednost: 1+2*(2-1) | 3
vrednost: 1+2*(4-1) | 7
vrednost: 1+2*(3-1) | 5
vrednost: 1-1*(4-1) | -2
vrednost: 1-1*(3-1) | -1
vrednost: 4*2/2 | 4
vrednost: 1+(-2)*(3-1) | -3
vrednost: 2+(-2)*(5-2) | -4
vrednost: (-3)^2*5 | 45
>>
