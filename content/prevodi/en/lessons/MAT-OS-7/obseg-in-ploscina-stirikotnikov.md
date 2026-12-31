---
izvirnik: 413b527523f8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

During the night $20\,\text{cm}$ of snow fell. There are two flower beds in the school park. The first is a square with side $4\,\text{m}$. The second is a rhombus with side $4\,\text{m}$ that is quite “flattened”: the distance between its parallel sides is only $2\,\text{m}$.

Tilen claims: “There is the same amount of snow on both beds. Both have sides of $4\,\text{m}$, so the same perimeter and the same area.”

They do have the same perimeter: $4 \cdot 4 = 16\,\text{m}$. But what about the area? The area of the square is $16\,\text{m}^2$. For the rhombus Tilen must not simply copy this formula. Once you can work out the area of a parallelogram, a rhombus, a trapezium and a kite, you will check his claim yourself. You use the same knowledge when you estimate how much seed a field needs, how much water falls on a meadow or how much paper you need for a kite you can fly.

## Razlaga

**Building block 1: perimeter.** The perimeter of any quadrilateral is the sum of the lengths of all four sides: $o = a + b + c + d$. For shapes with equal sides the formula gets shorter. A parallelogram has two pairs of equal sides, so $o = 2(a + b)$. A rhombus has all four equal, so $o = 4a$. A kite has two pairs of equal adjacent sides, so $o = 2(a + b)$ holds for it too.

*Kratko vprašanje:* a parallelogram has sides $9\,\text{cm}$ and $5\,\text{cm}$. What is its perimeter? (Odgovor: $2 \cdot (9 + 5) = 28\,\text{cm}$.)

**Building block 2: parallelogram.** Cut a parallelogram with side $a$ out of paper. From one vertex draw the **height** $v_a$: a line segment that is perpendicular to the side $a$ and reaches the opposite side. Cut off the right-angled triangle along the height and move it to the other side. You get a rectangle with sides $a$ and $v_a$. There is no more and no less paper, so:

$$S = a \cdot v_a$$

The slanting side $b$ is not the height. It is longer than the height, so $a \cdot b$ would give too large an area.

*Kratko vprašanje:* a parallelogram has $a = 9\,\text{cm}$, $b = 5\,\text{cm}$ and $v_a = 4\,\text{cm}$. What is its area? (Odgovor: $9 \cdot 4 = 36\,\text{cm}^2$.)

In the simulation below (Areas of quadrilaterals), choose the parallelogram, set $a = 7$ and $v = 4$, then move the slider “shift of the top”. The shape leans over and the slanting side gets longer, but the area stays $7 \cdot 4 = 28$ squares.

:::premisli
You squeeze a parallelogram made of sticks with sides $6\,\text{cm}$ and $5\,\text{cm}$ so that its angle gets smaller. What happens to the perimeter, and what happens to the area?
---
The perimeter stays $2 \cdot (6 + 5) = 22\,\text{cm}$, because the sticks do not change. The area decreases, because the height decreases. So an equal perimeter does not mean an equal area.
:::

**Building block 3: trapezium.** A trapezium has parallel sides $a$ and $c$, which we call the **bases**. The other two sides, $b$ and $d$, are the **legs**. The height $v$ is the distance between the bases. Take two identical trapeziums and rotate the second by $180^\circ$. When you put them together, you get a parallelogram with base $a + c$ and height $v$. One trapezium is half of this parallelogram:

$$S = \frac{(a + c) \cdot v}{2}$$

The perimeter of a trapezium is the sum of all four sides, so here the legs are needed. In the area the legs do not appear.

*Kratko vprašanje:* a trapezium has bases $7\,\text{cm}$ and $3\,\text{cm}$ and height $4\,\text{cm}$. The area? (Odgovor: $\dfrac{(7 + 3) \cdot 4}{2} = 20\,\text{cm}^2$.)

:::premisli
What does the formula for a trapezium give if $c = a$? Why does that make sense?
---
$\dfrac{(a + a) \cdot v}{2} = \dfrac{2a \cdot v}{2} = a \cdot v$, which is the area of a parallelogram. A trapezium with bases of equal length has two pairs of parallel sides, so it is a parallelogram.
:::

**Building block 4: rhombus.** A rhombus is a parallelogram, so $S = a \cdot v$ holds. But it has another property: the diagonals $e$ and $f$ are perpendicular. Around the rhombus draw a rectangle whose sides are as long as the diagonals. The diagonals divide the rectangle into four smaller rectangles. A side of the rhombus halves each of them: one part is in the rhombus, the other outside. So the rhombus is exactly half of the large rectangle:

$$S = \frac{e \cdot f}{2}$$

*Kratko vprašanje:* a rhombus has diagonals $10\,\text{cm}$ and $4\,\text{cm}$. The area? (Odgovor: $\dfrac{10 \cdot 4}{2} = 20\,\text{cm}^2$.)

**Building block 5: kite.** A kite also has perpendicular diagonals, so the same picture with the rectangle and the same formula $S = \dfrac{e \cdot f}{2}$ apply to it. But a kite is not a parallelogram, so the formula $a \cdot v$ does not apply to it.

*Kratko vprašanje:* a kite has diagonals $9\,\text{cm}$ and $4\,\text{cm}$. The area? (Odgovor: $\dfrac{9 \cdot 4}{2} = 18\,\text{cm}^2$.)

**Back to the snow.** The rhombus in the flower bed is a parallelogram with $a = 4\,\text{m}$ and $v = 2\,\text{m}$: $S = 4 \cdot 2 = 8\,\text{m}^2$. The square has $16\,\text{m}^2$. There is half as much snow on the rhombus, so Tilen was wrong.

## Rešeni primeri

### Example 1: a field

A field has the shape of a parallelogram. Its sides are $120\,\text{m}$ and $75\,\text{m}$ long, and the distance between the longer sides is $60\,\text{m}$. Work out the perimeter and the area of the field.

**Podatki:** $a = 120\,\text{m}$, $b = 75\,\text{m}$, $v_a = 60\,\text{m}$
**Iščemo:** the perimeter $o$ and the area $S$

:::formula
$o = 2(a + b)$, $S = a \cdot v_a$
:::

**Rešitev:**

1. Perimeter: opposite sides are equal, so $o = 2 \cdot (120 + 75) = 2 \cdot 195 = 390\,\text{m}$.
2. Area: the height $60\,\text{m}$ is the distance between the sides $a$, so we multiply by $a$: $S = 120 \cdot 60 = 7200\,\text{m}^2$.
3. The side $b = 75\,\text{m}$ does not appear in the area, because it is not perpendicular to $a$.
4. Answer: the perimeter of the field is $390\,\text{m}$, its area $7200\,\text{m}^2$.

### Example 2: a meadow by a stream

A meadow has the shape of a right-angled trapezium. It is $80\,\text{m}$ long beside a stream and $50\,\text{m}$ beside a path; the stream and the path are parallel. The leg that is perpendicular to both bases measures $40\,\text{m}$, and the slanting leg $50\,\text{m}$. After a storm, water flooded the whole meadow. What is the flooded area, and how much fence is there around the meadow?

**Podatki:** $a = 80\,\text{m}$, $c = 50\,\text{m}$, $d = 40\,\text{m}$ (the perpendicular leg), $b = 50\,\text{m}$
**Iščemo:** the area $S$ and the perimeter $o$

:::formula
$S = \dfrac{(a + c) \cdot v}{2}$, $o = a + b + c + d$
:::

**Rešitev:**

1. The perpendicular leg is also the distance between the bases, so $v = 40\,\text{m}$.
2. The sum of the bases: $80 + 50 = 130\,\text{m}$.
3. We multiply by the height: $130 \cdot 40 = 5200$.
4. We divide by $2$, because a trapezium is half of a parallelogram: $5200 : 2 = 2600$, so $S = 2600\,\text{m}^2$.
5. Perimeter: $80 + 50 + 50 + 40 = 220\,\text{m}$.
6. Answer: the flooded area is $2600\,\text{m}^2$, and there is $220\,\text{m}$ of fence.

### Example 3: a kite in the wind (harder)

A toy kite has the shape of a geometric kite. Its cross stick (the diagonal $f$) is $40\,\text{cm}$ long. The paper of the kite has an area of $1260\,\text{cm}^2$. How long is the lengthwise stick (the diagonal $e$)? The sides of the kite measure $25\,\text{cm}$ and $52\,\text{cm}$. How much tape do we need for the edge of the kite?

**Podatki:** $f = 40\,\text{cm}$, $S = 1260\,\text{cm}^2$, $a = 25\,\text{cm}$, $b = 52\,\text{cm}$
**Iščemo:** the diagonal $e$ and the perimeter $o$

:::formula
$S = \dfrac{e \cdot f}{2}$, $o = 2(a + b)$
:::

**Rešitev:**

1. The formula is used in reverse: we know the area and are looking for a diagonal. We put in the data: $1260 = \dfrac{e \cdot 40}{2}$.
2. We multiply both sides by $2$: $e \cdot 40 = 2 \cdot 1260 = 2520$.
3. We divide by $40$: $e = 2520 : 40 = 63\,\text{cm}$.
4. Check: $\dfrac{63 \cdot 40}{2} = 1260$. ✓
5. Perimeter: $o = 2 \cdot (25 + 52) = 2 \cdot 77 = 154\,\text{cm}$. We do not count the diagonals in the perimeter, because they are not on the edge.
6. Answer: the lengthwise stick is $63\,\text{cm}$ long, and we need $154\,\text{cm}$ of tape.

### Example 4: your turn

A pond in the shape of a rhombus has frozen over. The side of the rhombus measures $10\,\text{m}$, and the diagonals $16\,\text{m}$ and $12\,\text{m}$. What is the area of the ice, and what is the distance between opposite sides of the rhombus (the height)?

**Podatki:** $a = 10\,\text{m}$, $e = 16\,\text{m}$, $f = 12\,\text{m}$
**Iščemo:** the area $S$ and the height $v$

:::formula
$S = \dfrac{e \cdot f}{2}$ and $S = a \cdot v$
:::

**Rešitev:**

1. From the diagonals: $S = \dfrac{16 \cdot 12}{2} = 96\,\text{m}^2$.
2. A rhombus is a parallelogram, so $S = a \cdot v$ also holds, and therefore $96 = 10 \cdot v$.
3. Work out $v$ and write the answer.

:::premisli
What is the height of the rhombus?
---
$v = 96 : 10 = 9.6\,\text{m}$. Answer: the ice covers $96\,\text{m}^2$, and the height of the rhombus is $9.6\,\text{m}$. The height is shorter than the side, which is right for a rhombus that is not a square.
:::

## Pogoste napake

- **A side instead of the height.** Like Tilen: for a parallelogram or a rhombus you multiply adjacent sides. This gives you the area of a rectangle, which is larger. Put in the height that is perpendicular to the base.
- **An equal perimeter, “so” an equal area.** A parallelogram made of the same sticks has a different area at different angles. Perimeter and area are different quantities, and you work them out separately.
- **Not dividing by $2$, or dividing where you should not.** For a trapezium, a rhombus (with diagonals) and a kite the formula contains division by $2$. For a parallelogram it does not, $S = a \cdot v_a$. Dividing by $2$ for a parallelogram is a mix-up with the formula for a triangle.
- **Multiplying the bases instead of adding them.** For a trapezium the numerator is $(a + c) \cdot v$, not $a \cdot c \cdot v$.
- **Diagonals or heights in the perimeter.** The perimeter is only the edge of the shape. A diagonal and a height are inside the shape.

## Povzetek

| shape | perimeter | area |
|---|---|---|
| parallelogram | $2(a + b)$ | $a \cdot v_a$ |
| trapezium | $a + b + c + d$ | $\dfrac{(a + c) \cdot v}{2}$ |
| rhombus | $4a$ | $a \cdot v$ or $\dfrac{e \cdot f}{2}$ |
| kite | $2(a + b)$ | $\dfrac{e \cdot f}{2}$ |

- The height is perpendicular to the base; a slanting side is not the height.
- A parallelogram is a rectangle once a triangle has been moved; a trapezium is half a parallelogram; a rhombus and a kite are half of the rectangle made from the diagonals.
- An equal perimeter does not mean an equal area.
- Perimeter is in units of length ($\text{m}$), area in square units ($\text{m}^2$). Before calculating, express the measurements in the same unit.

## Drugače: Na sliki

Imagine all four shapes drawn on squared paper, where one square is $1\,\text{cm}^2$.

**Parallelogram** ($a = 7$, $v_a = 4$): on the left side there is a right-angled triangle that sticks out beyond the vertical line of the height. Cut it off and move it to the right. The shape becomes a rectangle $7$ by $4$, which is $28$ squares.

**Trapezium** ($a = 7$, $c = 3$, $v = 4$): next to it draw an identical trapezium turned upside down. Together they form a parallelogram with base $7 + 3 = 10$ and height $4$, which is $40$ squares. One trapezium is half: $20$ squares.

**Rhombus and kite** ($e = 8$, $f = 6$): around the shape draw a rectangle $8$ by $6$, which has $48$ squares. The diagonals divide it into four rectangles. A side of the shape cuts each of them into two equal triangles: one is in the shape, the other outside. The shape has $24$ squares, half of the rectangle.

## Drugače: Bolj natančno

**Where does the formula for a trapezium come from?** We rotate a trapezium with bases $a$, $c$ and height $v$ by $180^\circ$ about the midpoint of the leg $b$. The copy and the original together form a parallelogram with base $a + c$ and height $v$. Its area is $(a + c) \cdot v$, and the trapezium is half of it.

**Where does $\dfrac{e \cdot f}{2}$ come from?** The diagonal $e$ divides a rhombus or a kite into two triangles with base $e$. The diagonal $f$ is perpendicular to $e$, so its parts $f_1$ and $f_2$ are the heights of these triangles, $f_1 + f_2 = f$:

$$S = \frac{e \cdot f_1}{2} + \frac{e \cdot f_2}{2}$$

$$S = \frac{e \cdot (f_1 + f_2)}{2} = \frac{e \cdot f}{2}$$

**Both formulas for a rhombus agree.** A rhombus with side $5\,\text{cm}$ and diagonals $8\,\text{cm}$ and $6\,\text{cm}$ has $S = \dfrac{8 \cdot 6}{2} = 24\,\text{cm}^2$. So its height is $24 : 5 = 4.8\,\text{cm}$, and indeed $5 \cdot 4.8 = 24$.

**Why does the square have the largest area?** In a parallelogram with sides $a$ and $b$ the height $v_a$ is at most as long as $b$; it is equal only if the angle is a right angle. So $S = a \cdot v_a \le a \cdot b$. Among all rhombuses with side $4\,\text{m}$, the square therefore has the largest area, $16\,\text{m}^2$.

## Preveri se

? A trapezium has bases $9\,\text{cm}$ and $5\,\text{cm}$ and height $6\,\text{cm}$. What is its area?
- $84\,\text{cm}^2$
~ You forgot to divide by $2$. A trapezium is half a parallelogram.
+ $42\,\text{cm}^2$
- $135\,\text{cm}^2$
~ You multiplied the bases. In the formula we add them: $(a + c) \cdot v$.
- $20\,\text{cm}^2$
~ That is the sum $9 + 5 + 6$. We get the area by multiplying.
> $S = \dfrac{(9 + 5) \cdot 6}{2} = \dfrac{84}{2} = 42\,\text{cm}^2$.

? What is true of the area of shapes with perpendicular diagonals?
- The area of a rhombus is $e + f$.
~ The sum of the diagonals is not the area; we multiply the diagonals and divide by $2$.
- The area of a kite is $a \cdot v$, as for a parallelogram.
~ A kite is not a parallelogram, so $a \cdot v$ does not apply to it.
+ The area of a rhombus and of a kite is $\dfrac{e \cdot f}{2}$.
- The area of a kite is $e \cdot f$.
~ That is the area of the rectangle around the kite. The kite is exactly half of it.
> A rhombus and a kite take up half of the rectangle with sides $e$ and $f$.

? Rok worked out the area of a parallelogram with $a = 12\,\text{cm}$, $b = 7\,\text{cm}$ and $v_a = 5\,\text{cm}$: $S = 12 \cdot 7 = 84\,\text{cm}^2$. Where is the mistake?
+ He took the slanting side instead of the height; the correct answer is $S = 12 \cdot 5 = 60\,\text{cm}^2$.
- He forgot to divide by $2$; the correct answer is $42\,\text{cm}^2$.
~ Division by $2$ belongs to a triangle and a trapezium, not to a parallelogram.
- There is no mistake.
~ The side $b$ is slanting, so it is not the distance between the parallel sides.
- He should have worked out $2 \cdot (12 + 7) = 38\,\text{cm}^2$.
~ That is the perimeter, and its unit is $\text{cm}$, not $\text{cm}^2$.
> The area of the parallelogram is $a \cdot v_a = 12 \cdot 5 = 60\,\text{cm}^2$.

? A rhombus has diagonals $10\,\text{cm}$ and $6\,\text{cm}$. A parallelogram has sides $10\,\text{cm}$ and $5\,\text{cm}$, and the height on the longer side is $3\,\text{cm}$. Which shape has the larger area?
- The rhombus, because $10 \cdot 6 = 60$ is more than $30$.
~ For a rhombus the product of the diagonals has to be divided by $2$.
- The parallelogram, because $10 \cdot 5 = 50$ is more than $30$.
~ $5\,\text{cm}$ is the slanting side, not the height.
+ The areas are equal.
> Rhombus: $\dfrac{10 \cdot 6}{2} = 30\,\text{cm}^2$. Parallelogram: $10 \cdot 3 = 30\,\text{cm}^2$.

? The roof of a mountain hut has the shape of an isosceles trapezium with bases $14\,\text{m}$ and $8\,\text{m}$, legs of $5\,\text{m}$ each and height $4\,\text{m}$. After snowfall there is $50\,\text{kg}$ of snow on every square metre. How much snow is on the roof?
- $4400\,\text{kg}$
~ You forgot to divide by $2$; the area is $44\,\text{m}^2$, not $88\,\text{m}^2$.
- $2750\,\text{kg}$
~ You put in the leg $5\,\text{m}$ instead of the height $4\,\text{m}$.
- $1600\,\text{kg}$
~ That is the perimeter of the roof $32\,\text{m}$ times $50$. The snow covers a surface, so you need the area.
+ $2200\,\text{kg}$
> $S = \dfrac{(14 + 8) \cdot 4}{2} = 44\,\text{m}^2$, and there is $44 \cdot 50 = 2200\,\text{kg}$ of snow.

:::simboli
S | area of the quadrilateral | | | parallelogram a · v_a, trapezium (a + c) · v : 2
o | perimeter of the quadrilateral | o = a + b + c + d | | parallelogram: o = 2(a + b)
a | side (base) | | | in a trapezium one of the bases
b | adjacent side | | | in a trapezium a leg
c | the other base of a trapezium | | | parallel to a
d | the other leg of a trapezium | |
v_a | height on the side a | |
v | height (distance between the bases) | | | in a rhombus the height on the side a
e, f | diagonals | | | perpendicular in a rhombus and a kite: S = e · f : 2
f_1, f_2 | parts of the diagonal f | | | f₁ + f₂ = f
:::
