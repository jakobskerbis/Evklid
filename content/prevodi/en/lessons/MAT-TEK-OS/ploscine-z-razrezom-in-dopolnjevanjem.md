---
izvirnik: 746e2b3bc1aa
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A nurse measures wounds by laying a transparent film with a grid of squares of side $1\,\text{cm}$ on them and tracing the edge. On the same film she has traced two wounds:

- wound A is a $4\,\text{cm} \times 4\,\text{cm}$ square,
- wound B is a long slanting cut in the shape of a parallelogram that stretches across as many as $14$ columns of the grid and looks a good deal larger.

The doctor says that the wounds are **equally large**: both have an area of $16\,\text{cm}^2$. Does that seem wrong to you? By the end of the explanation you will be able to prove it without a single measurement with a ruler, only by cutting and moving.

In competitions there are many problems with shapes on a grid or with shapes for which you do not know a formula. You solve them with two tricks: **dissection** (you cut the shape up and move the pieces) and **completing the shape** (you complete the shape to a rectangle and subtract what you added).

## Razlaga

**A tempting wrong idea.** The simplest thing seems to be to count all the squares that the outline of wound B covers at least a little. For wound B with vertices at the points $(0, 0)$, $(8, 0)$, $(14, 2)$ and $(6, 2)$ there are $22$ of them. This is more than $16$, because you counted every partly covered square as a whole one. At the left and right edges there are only bits of squares, and you must not count these as whole.

**Correction 1: dissection and moving.** Area is the amount of “paper” that the shape uses. If you cut the shape into pieces and put them together differently, there is neither more nor less paper. There are just two conditions: the pieces **do not overlap** and there are **no gaps** between them. The perimeter may change, but the area does not.

We cut wound B along the vertical line from the vertex $(6, 2)$ to the point $(6, 0)$. The left piece is a triangle, which we move $8$ squares to the right, where it exactly fills the empty space under the right slanting side. We get a rectangle with base $8\,\text{cm}$ and height $2\,\text{cm}$, so $16\,\text{cm}^2$, the same as wound A.

:::premisli
You move the top side of the parallelogram even further to the right along the same horizontal line, while the bottom side stays where it is. The shape looks even larger. What happens to the perimeter and what to the area? Justify it with the base and the height.
---
The perimeter increases, because the slanting sides are longer. The area stays $16\,\text{cm}^2$: the base and the height are the same. With a very slanted shape you need more cuts, but you put together the same $8 \times 2$ rectangle.
:::

**Correction 2: halves.** A diagonal divides a rectangle into two congruent triangles. So a right-angled triangle whose two shorter sides lie along the grid lines is **half of a rectangle**: the shorter sides $3$ and $2$ give the area $\dfrac{3 \cdot 2}{2} = 3$. The same holds for every triangle that has a side on a grid line: it is half of the rectangle with the same base and height. If the height falls on the base, it cuts the triangle into two right-angled triangles, and each of them is half of its own rectangle.

**Correction 3: completing the shape.** And what about a triangle with no side on a grid line? Around it we draw the smallest rectangle along the grid lines (the **frame**). Between the shape and the frame there are right-angled triangles in the corners, and each is half of a small rectangle. The diagram in words:

```
frame (rectangle)
 − corner triangle 1
 − corner triangle 2
 − corner triangle 3
 = the shape we want
```

When you complete a shape, the key point is that the corner triangles together with the shape fill the frame exactly: no overlaps and no gaps, just as in a dissection.

:::premisli
A square on the grid is tilted, and its vertices lie on the sides of a $4 \times 4$ frame. A classmate claims that such a square covers more than $16$ grid squares because of its slanting sides. Is he right? Why?
---
He is not right. The shape lies entirely inside the frame, so its area is the frame minus the corner triangles, which is less than $16$. The corner triangles always have a positive area.
:::

**The simulation below** (“Areas by dissection”): choose the parallelogram and move the slider slowly. Watch how the triangle that is cut off exactly fills the empty space on the other side. Then choose the trapezium and notice that two identical trapeziums make a parallelogram, so a trapezium is **half** of that parallelogram.

**Checking on a grid: Pick's formula.** For a polygon with its vertices at grid points we have $p = N + \dfrac{R}{2} - 1$. **Grid points** are the crossings of the grid lines; $N$ is the number of grid points inside, and $R$ the number of grid points on the edge. It is useful for a quick check of a result, not as the main method: it is easy to make a mistake when counting points.

## Rešeni primeri

### Example 1 (easier): a slanted graze

On the grid film a graze on a knee has the shape of a parallelogram with vertices $(0, 0)$, $(5, 0)$, $(8, 3)$ and $(3, 3)$. One square measures $1\,\text{cm}^2$. What is the area of the graze?

**Podatki:** vertices $(0, 0)$, $(5, 0)$, $(8, 3)$, $(3, 3)$; square $1\,\text{cm} \times 1\,\text{cm}$
**Iščemo:** the area $p$

:::formula
Dissection and moving: parallelogram $\to$ rectangle with the same base and height, $p = a \cdot v$
:::

**Rešitev:**

1. The bottom side lies on a grid line and measures $5\,\text{cm}$; the top one is $3\,\text{cm}$ higher.
2. We cut off the triangle between the points $(0, 0)$, $(3, 0)$ and $(3, 3)$ and move it $5$ to the right; there it exactly fills the empty space along the side from $(5, 0)$ to $(8, 3)$.
3. We get a $5\,\text{cm} \times 3\,\text{cm}$ rectangle, so $p = 5 \cdot 3 = 15$.
4. Answer: the graze has an area of $15\,\text{cm}^2$.

### Example 2: a burn with no side on the grid

The outline of a burn is a triangle with vertices $A(0, 1)$, $B(5, 0)$ and $C(3, 4)$ on a grid of $1\,\text{cm} \times 1\,\text{cm}$ squares. What is the area of the burn?

**Podatki:** $A(0, 1)$, $B(5, 0)$, $C(3, 4)$; square $1\,\text{cm}^2$
**Iščemo:** the area of the triangle $ABC$

:::formula
Completing the shape: $p = p_{\text{frame}} - (p_1 + p_2 + p_3)$, a corner triangle with the two shorter sides $m$ and $n$ has the area $\dfrac{m \cdot n}{2}$
:::

**Rešitev:**

1. The frame: $x$ goes from $0$ to $5$, $y$ from $0$ to $4$. The area of the frame is $5 \cdot 4 = 20$.
2. The corner triangle at $AB$: shorter sides $5$ and $1$, area $\dfrac{5 \cdot 1}{2} = 2.5$.
3. The corner triangle at $BC$: shorter sides $2$ and $4$, area $\dfrac{2 \cdot 4}{2} = 4$.
4. The corner triangle at $CA$: shorter sides $3$ and $3$, area $\dfrac{3 \cdot 3}{2} = 4.5$.
5. We subtract, because we added these triangles ourselves: $20 - (2.5 + 4 + 4.5) = 9$.
6. A check with Pick's formula: on the edge there are $R = 6$ grid points and inside $N = 7$, so $7 + 3 - 1 = 9$.
7. Answer: the burn has an area of $9\,\text{cm}^2$.

### Example 3 (harder): four triangular pieces of gauze

A square piece of gauze $ABCD$ has a side of $10\,\text{cm}$. A nurse chooses a point $P$ inside the gauze and cuts it along the segments $PA$, $PB$, $PC$ and $PD$ into four triangles. The triangle on the side $AB$ has an area of $18\,\text{cm}^2$. What is the area of the triangle on the opposite side $CD$?

**Podatki:** a square with side $a = 10\,\text{cm}$; $P$ inside; $p_{ABP} = 18\,\text{cm}^2$
**Iščemo:** $p_{CDP}$

:::formula
Halves: $p_{ABP} + p_{CDP} = \dfrac{a \cdot v_1}{2} + \dfrac{a \cdot v_2}{2} = \dfrac{a \cdot a}{2}$, because $v_1 + v_2 = a$
:::

**Rešitev:**

1. The height of the triangle $ABP$ is the distance $v_1$ from $P$ to $AB$, and the height of the triangle $CDP$ is the distance $v_2$ from $P$ to $CD$.
2. Since $AB$ and $CD$ are opposite sides, $v_1 + v_2 = 10\,\text{cm}$, wherever $P$ is.
3. So together they measure half of the square: $\dfrac{10 \cdot 10}{2} = 50$.
4. We subtract the known part: $50 - 18 = 32$.
5. Answer: the triangle on the side $CD$ has an area of $32\,\text{cm}^2$. The position of the point $P$ does not matter.

### Example 4: your turn – a plaster stuck on at a slant

A square plaster is stuck on at a slant. On the grid film it has the vertices $(1, 0)$, $(4, 1)$, $(3, 4)$ and $(0, 3)$. What is its area?

**Podatki:** vertices $(1, 0)$, $(4, 1)$, $(3, 4)$, $(0, 3)$; square $1\,\text{cm}^2$
**Iščemo:** the area of the plaster

:::formula
Completing the shape: the frame minus four corner triangles
:::

**Rešitev:**

1. The frame: $x$ and $y$ go from $0$ to $4$, so $4 \cdot 4 = 16$.
2. All four corner triangles have the shorter sides $3$ and $1$, and each has the area $\dfrac{3 \cdot 1}{2} = 1.5$.
3. Subtract yourself and write down the answer.

:::premisli
What is the area of the plaster?
---
$16 - 4 \cdot 1.5 = 16 - 6 = 10$, so $10\,\text{cm}^2$. The area is not the square of a whole number, so the side of the plaster is not a whole number of centimetres.
:::

## Pogoste napake

- **Counting all the squares that are touched.** “The shape touches $22$ squares, so its area is $22$.” Partly covered squares are not whole, so such a count is always too large. Correction: cut up the shape or complete it, so that you get only whole squares and halves of rectangles.
- **Equal perimeter means equal area (or the other way round).** When you cut and move, the perimeter changes but the area does not. The slanting cut B has a larger perimeter than the square wound A, but the same area. Correction: always work out the area and the perimeter separately.
- **The forgotten half.** You take a corner triangle with the shorter sides $5$ and $1$ as $5$ instead of $2.5$. Then you subtract too much and get an area that is too small (perhaps even negative). Correction: every corner triangle is *half* of a rectangle.
- **The slanting side as the height.** For a parallelogram you multiply the base by the slanting side. The height is the perpendicular distance between the parallel sides. Correction: read the height as the number of grid rows between the sides.
- **“It can't be done without the position of the point.”** In Example 3 it seems that the answer depends on the position of $P$. The sum of the heights to opposite sides is constant, so the sum of the areas is constant too.

## Povzetek

- Cutting and moving keeps the area the same if the pieces do not overlap and there are no gaps; the perimeter may change.
- By dissection a parallelogram becomes a rectangle: $p = a \cdot v$. A triangle and a trapezium are halves of a parallelogram.
- A right-angled triangle with its two shorter sides along the grid lines is half of a rectangle: $\dfrac{m \cdot n}{2}$.
- Completing the shape: the frame along the grid lines minus the corner triangles.
- A point $P$ in a rectangle: the triangles on opposite sides together have half of the area of the rectangle.
- Checking on a grid: $p = N + \dfrac{R}{2} - 1$.
- Never count partly covered squares as whole ones.

## Drugače: Kot zgodba

Maja, a dermatologist, gets a patient on her ward with a burn of an unusual shape. She has no ruler at hand, only the grid film. She traces the burn and sees a triangle that the grid lines cross on all sides.

First she tries to count the squares, but she soon gets stuck: what about those that are covered only by a third? So she changes her plan. Around the triangle she draws in pencil the smallest rectangle along the grid lines, $5$ squares wide and $4$ high, so $20$ squares.

Between the triangle and the rectangle there are three right-angled triangles, each in its own corner. She knows that each is half of a rectangle: $2.5$, $4$ and $4.5$ squares. Together $11$. What is left is $20 - 11 = 9$. She writes $9\,\text{cm}^2$ in the patient's notes without counting a single partly covered square.

## Drugače: Korak za korakom s številkami

The triangle with vertices $(0, 0)$, $(6, 2)$ and $(2, 5)$:

1. The smallest and the largest $x$: $0$ and $6$, width of the frame $6$.
2. The smallest and the largest $y$: $0$ and $5$, height of the frame $5$.
3. The frame: $6 \cdot 5 = 30$.
4. The side from $(0, 0)$ to $(6, 2)$: differences $6$ and $2$, corner triangle $\dfrac{6 \cdot 2}{2} = 6$.
5. The side from $(6, 2)$ to $(2, 5)$: differences $4$ and $3$, corner triangle $\dfrac{4 \cdot 3}{2} = 6$.
6. The side from $(2, 5)$ to $(0, 0)$: differences $2$ and $5$, corner triangle $\dfrac{2 \cdot 5}{2} = 5$.
7. The sum of the corner triangles: $6 + 6 + 5 = 17$.
8. The area: $30 - 17 = 13$.

When one vertex is in a corner of the frame and the other two are on its sides, there are exactly three corner triangles. If the shape touches the frame in a different way, draw a picture and check whether a small rectangle is also left over, which you must subtract as well.

## Preveri se

? What does **completing the shape** mean when we work with areas?
- We cut the shape into pieces and put them together into a rectangle.
~ That is dissection and moving. When we complete a shape, we do not cut it but add pieces to it.
+ We surround the shape with a rectangle along the grid lines and subtract the added pieces from its area.
- We count all the squares that the shape touches.
~ This counts partly covered squares as whole ones and gives an area that is too large.
> We complete it to a shape we know (the frame) and subtract what we added; the corner triangles are halves of rectangles.

? Put the shapes in order of area, from the smallest to the largest. A: a parallelogram with base $4$ and height $3$. B: a triangle with base $4$ and height $5$. C: a $4 \times 4$ square from which we cut off a corner triangle with the shorter sides $3$ and $3$.
- C, A, B
~ For B you forgot to divide by $2$ ($4 \cdot 5 = 20$). A triangle is half of a rectangle.
+ B, C, A
- C, B, A
~ For C you cut off a whole $3 \times 3$ square ($16 - 9 = 7$) instead of half of it. The corner triangle has the area $\dfrac{3 \cdot 3}{2} = 4.5$.
> B: $\dfrac{4 \cdot 5}{2} = 10$; C: $16 - 4.5 = 11.5$; A: $4 \cdot 3 = 12$.

? We put two identical trapeziums with bases $6$ and $2$ and height $3$ together (the second one turned round) into a parallelogram. What is the area of one trapezium?
- $24$
~ This is the area of the parallelogram with base $6 + 2 = 8$ and height $3$. The trapezium is half of it.
+ $12$
- $18$
~ You took only the longer base ($6 \cdot 3$). The parallelogram made of two trapeziums has the base $6 + 2$.
- $9$
~ This is the triangle with base $6$ and height $3$. The trapezium also has the shorter base $2$, which you must add.
> The parallelogram measures $(6 + 2) \cdot 3 = 24$, and the trapezium is half of it: $12$.

? A triangle has the vertices $(0, 0)$, $(4, 1)$ and $(1, 3)$. What is its area?
- $12$
~ This is the area of the $4 \times 3$ frame. You still have to subtract the corner triangles.
- $7$
~ You subtracted only two corner triangles. There are three around the triangle.
+ $5.5$
- $6.5$
~ This is the sum of the corner triangles that we subtract, not the area of the shape.
> Frame $4 \cdot 3 = 12$, corner triangles $2 + 3 + 1.5 = 6.5$, area $12 - 6.5 = 5.5$.

? The rectangle $ABCD$ measures $8\,\text{cm} \times 6\,\text{cm}$ ($AB = 8\,\text{cm}$). The point $P$ lies somewhere on the side $CD$. What is the area of the triangle $ABP$?
- It cannot be worked out, because we do not know where $P$ is.
~ The height to $AB$ is always $6\,\text{cm}$, wherever on $CD$ the point $P$ is.
- $48\,\text{cm}^2$
~ This is the area of the whole rectangle. A triangle with the same base and height is half of it.
+ $24\,\text{cm}^2$
- $12\,\text{cm}^2$
~ You divided twice. The triangle is half of the rectangle, not a quarter.
> $p = \dfrac{8 \cdot 6}{2} = 24\,\text{cm}^2$, whatever the position of $P$ on $CD$.

:::simboli
p | the area of the shape | p = a \cdot v | | p = a · v holds for a parallelogram
a | the base (the side of a square) | | |
v | the height to the base | | |
p_{\text{frame}} | the area of the frame rectangle | | |
p_1, p_2, p_3 | the areas of the corner triangles that are cut off | | |
m, n | the two shorter sides of a corner triangle | | |
p_{ABP} | the area of the triangle ABP | | |
p_{CDP} | the area of the triangle CDP | | |
v_1 | the distance of the point P from the side AB | | |
v_2 | the distance of the point P from the side CD | | | v₁ + v₂ = a
:::
