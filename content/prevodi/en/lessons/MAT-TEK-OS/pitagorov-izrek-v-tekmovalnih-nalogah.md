---
izvirnik: e848ca3f5a8b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a baking tray from the kitchen and a tape measure. Measure both sides of the tray and also the diagonal, from one corner to the opposite corner. For a large $30\,\text{cm} \times 40\,\text{cm}$ tray you get a diagonal of exactly $50\,\text{cm}$, not $70\,\text{cm}$.

So the diagonal is shorter than the sum of the sides but longer than each of them. How can we work it out without measuring? The answer is Pythagoras' theorem, which you know from school. In competitions, though, it is hidden: in a grid, in squares standing on the sides, or in a shape where you first have to find the right-angled triangle.

## Razlaga

**1. Measurements that do not give the pattern away.** Three baking trays from the cupboard:

| side $a$ | side $b$ | diagonal $d$ |
|---|---|---|
| $30\,\text{cm}$ | $40\,\text{cm}$ | $50\,\text{cm}$ |
| $12\,\text{cm}$ | $16\,\text{cm}$ | $20\,\text{cm}$ |
| $20\,\text{cm}$ | $21\,\text{cm}$ | $29\,\text{cm}$ |

The sum $a + b$ is not $d$, and neither is the difference. The rule shows more clearly on a grid.

**2. Tilted squares on squared paper.** On a grid, draw a square in which every side goes $a$ grid squares horizontally and $b$ grid squares vertically; the pair $(a, b)$ is the **step** of the side. You find the area by completing the shape, as in the previous lesson: the frame is a square with side $a + b$, and in its corners there are four right-angled triangles whose two shorter sides are $a$ and $b$.

| step $(a, b)$ | frame $(a + b)^2$ | 4 corner triangles | area of the square |
|---|---|---|---|
| $(1, 1)$ | $4$ | $2$ | $2$ |
| $(2, 1)$ | $9$ | $4$ | $5$ |
| $(3, 1)$ | $16$ | $6$ | $10$ |
| $(3, 2)$ | $25$ | $12$ | $13$ |

Compare the last column with the steps: $1 + 1 = 2$, $4 + 1 = 5$, $9 + 1 = 10$, $9 + 4 = 13$.

:::premisli
Predict the area of the tilted square with the step $(4, 3)$ before you use the frame. How long is its side?
---
By the pattern $4^2 + 3^2 = 16 + 9 = 25$. With the frame: $49 - 24 = 25$. The side is $5$, because $5 \cdot 5 = 25$. This is the same $3$–$4$–$5$ triangle as in the $30 \times 40$ baking tray.
:::

**3. The name of the rule.** The side of the tilted square is the **hypotenuse** of the right-angled corner triangle with the **two shorter sides** $a$ and $b$ (the two shorter sides form the right angle; the hypotenuse lies opposite it and is the longest side). If we call the hypotenuse $c$, the pattern says:

$$c^2 = a^2 + b^2$$

This is **Pythagoras' theorem**. In terms of areas: the square on the hypotenuse has the same area as the two squares on the shorter sides together. Competition problems often simply give the areas of the squares; then you do not need a square root at all.

**4. Distances in a grid.** For two points on a grid, count how many grid squares they are apart horizontally ($\Delta x$) and vertically ($\Delta y$). The straight-line distance is $d = \sqrt{\Delta x^2 + \Delta y^2}$. The path along the grid lines is $\Delta x + \Delta y$ and is longer, except when the points lie on the same grid line.

**5. Pythagorean triples.** Triples of whole numbers that satisfy the theorem are worth learning by heart: $3$–$4$–$5$, $5$–$12$–$13$, $8$–$15$–$17$, $7$–$24$–$25$, $20$–$21$–$29$ and their multiples ($6$–$8$–$10$, $30$–$40$–$50$). They save time and are a good hint that you are on the right track. The converse also holds: if $c^2 = a^2 + b^2$, the angle opposite $c$ is a right angle. A kitchen fitter checks the corner of a worktop in this way: he marks $60\,\text{cm}$ on one wall and $80\,\text{cm}$ on the other; if the marks are $100\,\text{cm}$ apart, the corner is a right angle.

:::premisli
Is the triangle with sides $7$, $8$ and $9$ right-angled? Predict, then justify it with the theorem.
---
We have $7^2 + 8^2 = 113$, but $9^2 = 81$. They are not equal, so the triangle is not right-angled (the angle opposite $9$ is acute). The theorem holds only for right-angled triangles.
:::

**6. Hidden right-angled triangles.** You find them in shapes by drawing a line that creates a right angle: the height of an isosceles triangle (it bisects the base), the diagonal of a rectangle, the diagonal of the base of a cuboid. In the simulation below, “Pythagoras' theorem in shapes”, choose *Diagonal of a cuboid*: notice that you need the theorem twice, first for the bottom, then with the height. In the simulation “Shortest path” move the point on the line and find the shortest path. The reflection trick (Example 4) turns a bent path into a straight line, and you work out its length with Pythagoras' theorem.

## Rešeni primeri

### Example 1 (easier): a fly on the kitchen tiles

A kitchen floor is made of square tiles with side $25\,\text{cm}$. A fly sits at a corner of a tile and flies straight to the corner that is $6$ tiles further right and $8$ tiles further up. How many centimetres does it fly?

**Podatki:** side of a tile $25\,\text{cm}$; $\Delta x = 6$ tiles, $\Delta y = 8$ tiles
**Iščemo:** the distance $d$

:::formula
$d = \sqrt{\Delta x^2 + \Delta y^2}$
:::

**Rešitev:**

1. The horizontal and vertical displacements are the two shorter sides, and the flight is the hypotenuse.
2. $d^2 = 6^2 + 8^2 = 36 + 64 = 100$, so $d = 10$ tiles (the triple $6$–$8$–$10$).
3. We convert to centimetres: $10 \cdot 25 = 250$.
4. Answer: the fly flies $250\,\text{cm} = 2.5\,\text{m}$.

### Example 2: biscuits next to a slice of cake

A slice of cake in the shape of a right-angled triangle lies on a tray. Along each side the pastry cook places a square biscuit whose side is exactly equal to that side of the triangle. The largest biscuit has an area of $169\,\text{cm}^2$, the smallest $25\,\text{cm}^2$. What is the area of the middle biscuit, and what is the area of the cake?

**Podatki:** $p_{\text{largest}} = 169\,\text{cm}^2$, $p_{\text{smallest}} = 25\,\text{cm}^2$; the triangle is right-angled
**Iščemo:** $p_{\text{middle}}$ and the area of the triangle $p$

:::formula
Squares on the sides: $p_c = p_a + p_b$; triangle: $p = \dfrac{a \cdot b}{2}$
:::

**Rešitev:**

1. The largest biscuit lies along the hypotenuse, because that is the longest side.
2. The middle biscuit: $169 - 25 = 144$, because the square on the hypotenuse is the sum of the other two.
3. The two shorter sides: $a = 5\,\text{cm}$ (because $5 \cdot 5 = 25$) and $b = 12\,\text{cm}$ (because $12 \cdot 12 = 144$).
4. The cake: $p = \dfrac{5 \cdot 12}{2} = 30$.
5. Answer: the middle biscuit has an area of $144\,\text{cm}^2$ and the cake $30\,\text{cm}^2$.

### Example 3 (harder): a wooden spoon in a box

A wooden spoon is $30\,\text{cm}$ long. Does it fit into a closed box with inside measurements $12\,\text{cm} \times 16\,\text{cm} \times 21\,\text{cm}$ if we may also place it at a slant?

**Podatki:** length of the spoon $l = 30\,\text{cm}$; box $12\,\text{cm} \times 16\,\text{cm} \times 21\,\text{cm}$
**Iščemo:** the longest segment in the box (the space diagonal $D$) and a comparison with $l$

:::formula
Pythagoras twice: $d^2 = a^2 + b^2$, then $D^2 = d^2 + c^2$
:::

**Rešitev:**

1. The longest segment in the box joins opposite vertices: this is the space diagonal.
2. The diagonal of the bottom: $d^2 = 12^2 + 16^2 = 144 + 256 = 400$, so $d = 20\,\text{cm}$.
3. The diagonal of the bottom and the vertical edge of $21\,\text{cm}$ form a right angle, so $D^2 = 20^2 + 21^2 = 400 + 441 = 841$, and hence $D = 29\,\text{cm}$.
4. We compare: $29\,\text{cm} < 30\,\text{cm}$.
5. Answer: the spoon does not fit into the box, not even at a slant; it is $1\,\text{cm}$ too long.

### Example 4: your turn – the shortest path past the worktop

A cook is standing at the point $A$, which is $3\,\text{m}$ from the straight edge of the worktop. She has to put a plate on the worktop and then go to the point $B$, which is $5\,\text{m}$ from the same edge. The perpendicular projections of the points $A$ and $B$ onto the edge of the worktop are $6\,\text{m}$ apart. How long is the shortest path $A \to$ worktop $\to B$?

**Podatki:** distance of $A$ from the edge $3\,\text{m}$; of $B$ from the edge $5\,\text{m}$; the projections are $6\,\text{m}$ apart
**Iščemo:** the shortest length of the path

:::formula
Reflection: we reflect $B$ in the edge to get $B'$; the shortest path is $|AB'| = \sqrt{6^2 + (3 + 5)^2}$
:::

**Rešitev:**

1. For every point $P$ on the edge $PB = PB'$, so the path $A \to P \to B$ is as long as $A \to P \to B'$.
2. This is shortest when it is straight. $B'$ is $5\,\text{m}$ on the other side of the edge, so the vertical difference is $3 + 5 = 8$ and the horizontal one $6$.
3. Work out $|AB'|$ yourself.

:::premisli
How long is the shortest path?
---
$|AB'|^2 = 6^2 + 8^2 = 36 + 64 = 100$, so $10\,\text{m}$. Again the triple $6$–$8$–$10$.
:::

## Pogoste napake

**Adding the sides instead of the squares.** “The two shorter sides are $3$ and $4$, so the hypotenuse is $7$.” This gives you the path along the edges, not the straight path. Correction: square, add, and only then take the root: $\sqrt{9 + 16} = 5$.

**Adding in the reverse problem.** You know the hypotenuse $25$ and a shorter side $7$, but you work out $25^2 + 7^2$. The hypotenuse is the longest side, so the side you are looking for must be shorter. Correction: $b^2 = c^2 - a^2$.

**A root forgotten or taken too early.** From $d^2 = 100$ you write $d = 100$, or you round a root along the way and end up with the wrong triple. Correction: work with squares all the way and take the root only once, at the end.

**The equal side instead of the height.** In an isosceles triangle with equal sides $13$ and base $10$ you take $13$ as the height. The equal side is the hypotenuse of the hidden triangle; the height is one of its shorter sides: $\sqrt{13^2 - 5^2} = 12$.

**The theorem in a triangle that is not right-angled.** Pythagoras' theorem holds only when there is a right angle. If there is none, create one with an auxiliary line.

## Povzetek

In a right-angled triangle $c^2 = a^2 + b^2$; $c$ is the hypotenuse, opposite the right angle.

- The square on the hypotenuse has an area equal to the sum of the areas of the squares on the two shorter sides; often the areas are enough, without roots.
- Distance in a grid: $d = \sqrt{\Delta x^2 + \Delta y^2}$; the path along the lines $\Delta x + \Delta y$ is longer (except on the same grid line).
- The reverse problem: $b^2 = c^2 - a^2$.
- Triples: $3$–$4$–$5$, $5$–$12$–$13$, $8$–$15$–$17$, $7$–$24$–$25$, $20$–$21$–$29$ and their multiples.
- Hidden right-angled triangles: the height of an isosceles triangle, the diagonal of a rectangle, the space diagonal of a cuboid (the theorem twice), the shortest path by reflection.

## Drugače: Korak za korakom s številkami

An isosceles triangle has equal sides of $17\,\text{cm}$ and a base of $16\,\text{cm}$. What is its area?

1. Draw the height to the base. It bisects the base: $16 : 2 = 8$.
2. The hidden right-angled triangle has the hypotenuse $17$ (the equal side) and a shorter side $8$.
3. Square: $17^2 = 289$, $8^2 = 64$.
4. Subtract, because you are looking for a shorter side: $289 - 64 = 225$.
5. Take the root: $15 \cdot 15 = 225$, so the height is $15\,\text{cm}$ (the triple $8$–$15$–$17$).
6. The area: $\dfrac{16 \cdot 15}{2} = 120$, so $120\,\text{cm}^2$.

## Drugače: Kot zgodba

Luka is helping his grandmother with the baking. She says: “This long spatula won't go into the $30$ by $40$ tray.” The spatula measures $45\,\text{cm}$. Luka wants to lay it lengthways, but the tray is only $40\,\text{cm}$ long.

“What about slantwise?” he thinks. He measures the diagonal of the tray with a tape measure: $50\,\text{cm}$. The spatula fits in.

In the evening he draws a triangle on squared paper with the two shorter sides $3$ and $4$ grid squares and puts a square on each side. He counts: $9$ and $16$, and on the hypotenuse, by completing the shape, $25$. “Aha,” he says, “$9 + 16 = 25$, and half of the $30 \times 40$ tray is just a $3$–$4$–$5$ triangle ten times larger.” The next day he shows his grandmother that he could have worked out the diagonal before he even picked up the tape measure.

## Preveri se

? Which triple of sides $a$, $b$, $c$ describes a right-angled triangle?
- $2$, $3$, $5$
~ It is true that $2 + 3 = 5$, but the theorem is about squares. Such a “triangle” is even completely flat.
- $7$, $8$, $9$
~ Consecutive numbers such as $3$, $4$, $5$ are not enough: $49 + 64 = 113 \ne 81$.
+ $6$, $8$, $10$
- $5$, $12$, $17$
~ $5 + 12 = 17$, which again adds the sides; the correct triple is $5$–$12$–$13$.
> $36 + 64 = 100 = 10^2$; this is the triple $3$–$4$–$5$ multiplied by $2$.

? Estimate by eye: a square chopping board has a side of $10\,\text{cm}$. Roughly how long is its diagonal?
- $20\,\text{cm}$
~ This is the sum of the sides, the path round the corner. The diagonal is a short cut, so it is shorter.
+ about $14\,\text{cm}$
- $10\,\text{cm}$
~ The diagonal is the hypotenuse and is longer than either of the two shorter sides.
- $200\,\text{cm}$
~ This is $d^2 = 100 + 100$; you forgot to take the root.
> $d^2 = 200$; since $14^2 = 196$, we get $d \approx 14.1\,\text{cm}$.

? On a grid a path goes from $(0, 0)$ to $(3, 4)$. Why is the straight-line distance $5$, although you have to take $3 + 4 = 7$ steps?
- Because diagonal steps count as half a step.
~ There are no “half” steps in a grid; the straight line does not follow the grid lines at all.
+ Because $7$ is the length of the path along the lines (the two shorter sides), while the straight line is the hypotenuse: $\sqrt{9 + 16} = 5$.
- Because the straight-line distance is always $2$ shorter than the path along the grid.
~ This is true only by chance here. From $(0, 0)$ to $(1, 1)$ the path is $2$, but the straight-line distance is $\sqrt{2} \approx 1.4$.
> The path along the lines is the sum of the two shorter sides, the straight line is the hypotenuse. The hypotenuse is always shorter than the sum of the two shorter sides.

? The hypotenuse of a right-angled triangle measures $25\,\text{cm}$ and one of the shorter sides $7\,\text{cm}$. How long is the other shorter side?
- $18\,\text{cm}$
~ You must subtract the squares, not the sides: $25 - 7 = 18$ does not follow the theorem.
- about $26\,\text{cm}$
~ You added the squares, as if $25$ were one of the shorter sides. The side must be shorter than the hypotenuse.
+ $24\,\text{cm}$
> $b^2 = 625 - 49 = 576$, $b = 24\,\text{cm}$ (the triple $7$–$24$–$25$).

? A triangular biscuit cutter is isosceles: the equal sides measure $13\,\text{cm}$ and the base $10\,\text{cm}$. What is the area of the biscuit?
- $65\,\text{cm}^2$
~ You took the equal side as the height ($\dfrac{10 \cdot 13}{2}$). The equal side is slanted; the height is a shorter side of the hidden triangle.
- $120\,\text{cm}^2$
~ The height $12$ is correct, but you forgot to divide by $2$.
+ $60\,\text{cm}^2$
> Half of the base $5$, height $\sqrt{169 - 25} = 12$, area $\dfrac{10 \cdot 12}{2} = 60\,\text{cm}^2$.

:::simboli
a, b | the two shorter sides of a right-angled triangle | | | for a rectangle or a box, the sides (edges) of the base
c | the hypotenuse | c^2 = a^2 + b^2 | | for a box, the third edge (the height)
d | the diagonal (the straight-line distance in a grid) | d = \sqrt{\Delta x^2 + \Delta y^2} | |
x | the horizontal position in a grid (in grid squares) | | |
y | the vertical position in a grid (in grid squares) | | |
p_a, p_b | the areas of the squares on the two shorter sides | | |
p_c | the area of the square on the hypotenuse | p_c = p_a + p_b | |
p | the area of the triangle | p = \frac{a \cdot b}{2} | |
D | the space diagonal of the box | D^2 = d^2 + c^2 | |
A, B | the start and end points of the path | | |
B' | the mirror image of the point B in the edge of the worktop | | | the distance AB′ is the length of the shortest path
:::
