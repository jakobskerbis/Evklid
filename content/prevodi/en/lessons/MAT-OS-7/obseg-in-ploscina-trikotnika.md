---
izvirnik: ffdb4d0316c3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A nurse has two triangular plasters in a drawer. In both, two sides are $13\,\text{cm}$ long. In the first the third side measures $10\,\text{cm}$, in the second $24\,\text{cm}$. So the edge of the second is $14\,\text{cm}$ longer. Which one covers more skin?

Almost everyone would say: the second, because it is bigger. Surprise: both cover **exactly the same** amount of skin, $60\,\text{cm}^2$ each. The first is narrow and tall, the second wide and low.

In this topic you find out why. You learn to work out the **perimeter** of a triangle (the length of its edge, e.g. of the sticky tape around a wound) and its **area** (how much surface the shape covers, e.g. how much skin a plaster covers). In healthcare, in sewing, in painting or in the garden these are two different questions, and you often need both.

## Razlaga

**Perimeter.** The perimeter is the length of the path around a shape. For a triangle we add all three sides:

$$o = a + b + c$$

The first plaster has a perimeter of $10 + 13 + 13 = 36\,\text{cm}$, the second $24 + 13 + 13 = 50\,\text{cm}$. We measure perimeter in units of length: $\text{mm}$, $\text{cm}$, $\text{m}$.

**A tempting wrong idea.** You already know the area of a rectangle: $p = a \cdot b$. So it is tempting to think that a triangle is “half of the rectangle made from two sides”, that is $p = \dfrac{a \cdot b}{2}$ for any two sides. Let us test this on the first plaster: $\dfrac{13 \cdot 13}{2} = 84.5$. For the second we get the same, $84.5$, although the plasters have completely different shapes. But the correct area of both is $60\,\text{cm}^2$. So the idea is not true.

**Where the mistake is.** The sides $13\,\text{cm}$ are slanting. But the area does not depend on the slanting edges, it depends on how **high** the triangle is above the chosen side. Remember the height from the previous topic: the height is the perpendicular from a vertex to the opposite side.

- The side on which the height falls is called the **base**.
- We denote the height on the side $a$ by $v_a$, on $b$ by $v_b$, on $c$ by $v_c$.
- A side and the height that falls on it are **corresponding**.

**Area.** Around the triangle draw a rectangle that has the base $a$ as one side and the height $v_a$ as the other. The height divides the triangle into two right-angled triangles. Each one is exactly half of its part of the rectangle (the diagonal halves it). So altogether the triangle is half of the rectangle:

$$p = \frac{a \cdot v_a}{2}$$

The same holds for the other two sides: $p = \dfrac{b \cdot v_b}{2}$ and $p = \dfrac{c \cdot v_c}{2}$. We measure area in square units: $\text{cm}^2$, $\text{m}^2$.

Now the paradox is no longer a mystery. The first plaster has the height $12\,\text{cm}$ above the side $10\,\text{cm}$, the second has the height $5\,\text{cm}$ above the side $24\,\text{cm}$:

| Plaster | Base | Height | Area |
|---|---|---|---|
| narrow | $10\,\text{cm}$ | $12\,\text{cm}$ | $60\,\text{cm}^2$ |
| wide | $24\,\text{cm}$ | $5\,\text{cm}$ | $60\,\text{cm}^2$ |

:::premisli
The plaster from the table has base $10\,\text{cm}$ and height $12\,\text{cm}$. What happens to the area if you cut the plaster in half along the height? Predict before you calculate.
---
Each piece has base $5\,\text{cm}$ and the same height $12\,\text{cm}$, so its area is $\dfrac{5 \cdot 12}{2} = 30\,\text{cm}^2$, half of $60\,\text{cm}^2$. The pieces are right-angled triangles.
:::

**Right-angled triangle.** The two shorter sides (legs) are perpendicular, so one is simply the height on the other. Only here may you multiply two sides: $p = \dfrac{a \cdot b}{2}$, where $a$ and $b$ are the two shorter sides.

**Obtuse-angled triangle.** The heights on the sides next to the obtuse angle fall outside the triangle, on the extension of the side. The formula is still true, but you have to measure the height to the extension.

In the simulation below (“Area of a triangle”), set $a = 6$ and $v = 4$. Then move the slider “shift of the top”. Watch: the slanting sides get longer or shorter and the perimeter changes, but the area stays $12$.

:::premisli
Why does the area not change when the top vertex slides parallel to the base?
---
The base stays the same, and the vertex is at the same height above it all the time, so the height does not change. There are no slanting sides in the formula $p = \dfrac{a \cdot v_a}{2}$, so making them longer does not change the area.
:::

**Units.** Before calculating, express all the lengths in the same unit. You write the perimeter in $\text{cm}$ and the area in $\text{cm}^2$, because we multiply two lengths.

## Rešeni primeri

### Example 1: a triangular bandage

A triangular bandage from a first-aid cabinet is a right-angled triangle. The two shorter sides measure $96\,\text{cm}$, the hypotenuse approximately $136\,\text{cm}$. How much tape do you need to edge the bandage, and how much fabric is in it?

**Podatki:** shorter sides $a = 96\,\text{cm}$, $b = 96\,\text{cm}$, hypotenuse $c = 136\,\text{cm}$
**Iščemo:** the perimeter $o$ (tape) and the area $p$ (fabric)

:::formula
$o = a + b + c$

Right-angled triangle: $p = \dfrac{a \cdot b}{2}$ ($a$, $b$ the two shorter sides)
:::

**Rešitev:**

1. The tape goes along the edge, so we work out the perimeter: $o = 96 + 96 + 136 = 328\,\text{cm}$.
2. The two shorter sides are perpendicular, so one is the height on the other: $p = \dfrac{96 \cdot 96}{2} = 4608\,\text{cm}^2$.
3. Answer: you need $328\,\text{cm}$ of tape, and there is $4608\,\text{cm}^2$ of fabric in the bandage.

### Example 2: an elbow plaster, the height outside

An elbow plaster is an obtuse-angled triangle with sides $a = 5\,\text{cm}$, $b = 5\,\text{cm}$ and $c = 8\,\text{cm}$. The height on the side $a$ falls outside the triangle and measures $v_a = 4.8\,\text{cm}$. Work out the perimeter and the area.

**Podatki:** $a = 5\,\text{cm}$, $b = 5\,\text{cm}$, $c = 8\,\text{cm}$, $v_a = 4.8\,\text{cm}$
**Iščemo:** the perimeter $o$ and the area $p$

:::formula
$o = a + b + c$

$p = \dfrac{a \cdot v_a}{2}$
:::

**Rešitev:**

1. Perimeter: $o = 5 + 5 + 8 = 18\,\text{cm}$.
2. We know the height on $a$, so $a$ is the base. We must not take the side $c$, because $v_a$ does not fall on it.
3. $p = \dfrac{5 \cdot 4.8}{2} = 12\,\text{cm}^2$.
4. Check: the height on $c$ measures $3\,\text{cm}$, and indeed $\dfrac{8 \cdot 3}{2} = 12$. The area is the same whichever base we choose.
5. Answer: the perimeter is $18\,\text{cm}$, the area $12\,\text{cm}^2$.

### Example 3: a physiotherapy cushion

A physiotherapist cuts a triangular cushion out of foam to support a knee. The area of the cushion must be $750\,\text{cm}^2$, and the base measures $0.5\,\text{m}$. How high must the cushion be above its base?

**Podatki:** $p = 750\,\text{cm}^2$, $a = 0.5\,\text{m}$
**Iščemo:** the height $v_a$

:::formula
$p = \dfrac{a \cdot v_a}{2}$, so $v_a = \dfrac{2 \cdot p}{a}$
:::

**Rešitev:**

1. We convert to the same units, because the area is in $\text{cm}^2$: $a = 0.5\,\text{m} = 50\,\text{cm}$.
2. The area is half of the product, so the product $a \cdot v_a$ is $2 \cdot 750 = 1500\,\text{cm}^2$.
3. We divide the product by the base: $v_a = 1500 : 50 = 30\,\text{cm}$.
4. Check: $\dfrac{50 \cdot 30}{2} = 750$. ✓
5. Answer: the cushion must be $30\,\text{cm}$ high.

### Example 4: your turn

A plaster has the shape of an isosceles triangle. The perimeter measures $16\,\text{cm}$, the base $c = 6\,\text{cm}$, the height on the base $v_c = 4\,\text{cm}$. How long is each of the equal sides, and what is the area?

**Podatki:** $o = 16\,\text{cm}$, $c = 6\,\text{cm}$, $v_c = 4\,\text{cm}$, the two remaining sides are equal
**Iščemo:** the equal side $a$ and the area $p$

:::formula
$o = c + 2a$

$p = \dfrac{c \cdot v_c}{2}$
:::

**Rešitev:**

1. The equal sides together measure $16 - 6 = 10\,\text{cm}$, because the perimeter also contains the base.
2. Work out one of the equal sides and the area yourself, then check:

:::premisli
How long is each of the equal sides, and what is the area of the plaster?
---
Equal side: $10 : 2 = 5\,\text{cm}$. Area: $p = \dfrac{6 \cdot 4}{2} = 12\,\text{cm}^2$. The equal side does not enter into the area, because it is not the height.
:::

## Pogoste napake

- **Two sides instead of a side and a height.** The calculation $\dfrac{13 \cdot 13}{2}$ looks sensible, but a slanting side is not the height. The rule $\dfrac{a \cdot b}{2}$ applies only to the two shorter sides of a right-angled triangle. Correction: always find the height that falls on the chosen base.
- **Forgetting to divide by 2.** The product $a \cdot v_a$ is the area of the whole rectangle around the triangle. The triangle is only half of it.
- **“A longer edge, a larger area.”** Perimeter and area are not linked so simply: a wide, low plaster can have a longer edge and an equal or even smaller area. Correction: for the area look at the base and the height, not at the perimeter.
- **A height that does not belong to the base.** In an obtuse-angled triangle pupils multiply the height that falls on the extension of the side $a$ by some other side. The height and the base must be a pair.
- **Units.** Perimeter is in $\text{cm}$, area in $\text{cm}^2$. If one measurement is in $\text{m}$ and the other in $\text{cm}$, first convert them to the same unit.

## Povzetek

- Perimeter of a triangle: $o = a + b + c$, in units of length.
- Area: $p = \dfrac{a \cdot v_a}{2} = \dfrac{b \cdot v_b}{2} = \dfrac{c \cdot v_c}{2}$, in square units.
- The base and the height must be corresponding; a slanting side is not the height.
- Right-angled triangle: $p = \dfrac{a \cdot b}{2}$, where $a$, $b$ are the two shorter sides.
- In an obtuse-angled triangle the height can fall on the extension of a side.
- You get an unknown height or base from $a \cdot v_a = 2p$.
- An edge (tape, fence, seam) is a perimeter; a surface (fabric, skin, paint) is an area.

## Drugače: Kot zgodba

At a first-aid camp Nika got a square cloth with side $96\,\text{cm}$. The instructor cut it along the diagonal and said: “Now you have two triangular bandages for two arms in a sling.”

Nika thought: the square has $96 \cdot 96 = 9216\,\text{cm}^2$ of fabric. The bandages are identical, so each has half, $4608\,\text{cm}^2$. In this bandage the two shorter sides are the sides of the square, so they are also the base and the height.

Then she was given a plaster with a strange, obtuse-angled shape. Here no side was perpendicular to another. Nika placed a ruler perpendicular to the longest side and measured how high the opposite vertex was. She drew a rectangle with the same bottom and this height and saw that the plaster fills exactly half of the rectangle. Since then she has first asked about every triangle: “How high is the vertex above the bottom?”

## Drugače: Korak za korakom s številkami

The procedure for every problem:

1. Write down the data with units and convert them to the same unit.
2. Decide: edge (perimeter) or surface (area)?
3. For the perimeter, add all three sides.
4. For the area, find a pair: a side and its height.
5. Multiply them and divide by $2$.
6. Answer in a sentence with a unit ($\text{cm}$ or $\text{cm}^2$).

What happens when the top vertex slides parallel to the base $a = 6\,\text{cm}$ at the height $v_a = 4\,\text{cm}$:

| Position of the vertex | $a \cdot v_a$ | Area | Perimeter |
|---|---|---|---|
| above the middle | $6 \cdot 4 = 24$ | $12\,\text{cm}^2$ | smallest |
| above an end of the base | $6 \cdot 4 = 24$ | $12\,\text{cm}^2$ | larger |
| far to the side | $6 \cdot 4 = 24$ | $12\,\text{cm}^2$ | even larger |

The area is the same in all the rows, but the perimeter grows, because the sum of the slanting sides increases.

## Preveri se

? A nurse measures a triangular wound. Next to the side $c$ she also writes down $v_c$. What is $v_c$?
- The length of the longest side of the wound.
~ The longest side is one of the sides $a$, $b$, $c$, not a height.
+ The distance from the opposite vertex to the side $c$, measured perpendicular to it.
- The length of the slanting side next to the side $c$.
~ The slanting side is not perpendicular to $c$, so it is not the height, although it meets it.
- Half of the perimeter of the wound.
~ The perimeter is the sum of the sides; the height has no direct link with it.
> The height $v_c$ is the perpendicular from vertex $C$ to the side $c$ (or its extension). Together with $c$ it gives the area $\dfrac{c \cdot v_c}{2}$.

? Three plasters: A has $a = 9\,\text{cm}$, $v_a = 2\,\text{cm}$; B has $a = 4\,\text{cm}$, $v_a = 6\,\text{cm}$; C has $a = 6\,\text{cm}$, $v_a = 5\,\text{cm}$. Order them from the smallest to the largest area.
+ A, B, C
- B, C, A
~ This is the order by base. A longer base alone does not mean a larger area; what counts is the product with the height.
- A, C, B
~ This is the order by height. The height alone does not decide either; you have to consider both measurements.
> The areas are $\dfrac{9 \cdot 2}{2} = 9$, $\dfrac{4 \cdot 6}{2} = 12$ and $\dfrac{6 \cdot 5}{2} = 15\,\text{cm}^2$, so A, B, C.

? What happens if you move the top vertex of a triangle parallel to the base while the base stays the same?
- The area and the perimeter increase.
~ This is the idea “a longer edge, a larger area”. The height does not change, so neither does the area.
+ The area stays the same, the perimeter can change.
- The area decreases, because the triangle leans over.
~ A leaning triangle looks smaller, but its top vertex is still at the same height above the base.
- The area and the perimeter stay the same.
~ The slanting sides get longer or shorter as the vertex moves, so in general the perimeter changes.
> The base and the height stay the same, so $p = \dfrac{a \cdot v_a}{2}$ stays the same. The two sides change, so the perimeter changes.

? A plaster has sides $5\,\text{cm}$, $5\,\text{cm}$ and $8\,\text{cm}$. The height on the side $8\,\text{cm}$ measures $3\,\text{cm}$. What is the area?
- $24\,\text{cm}^2$
~ That is $8 \cdot 3$ without dividing by $2$: the area of the whole rectangle around the triangle.
- $20\,\text{cm}^2$
~ That is $\dfrac{5 \cdot 8}{2}$: the product of two sides. The side $5\,\text{cm}$ is not the height.
+ $12\,\text{cm}^2$
- $18\,\text{cm}$
~ That is the perimeter ($5 + 5 + 8$), not the area; its unit is a unit of length as well.
> $p = \dfrac{8 \cdot 3}{2} = 12\,\text{cm}^2$: the base $8\,\text{cm}$ and its height $3\,\text{cm}$ are a pair.

? A triangular plaster has area $21\,\text{cm}^2$ and base $7\,\text{cm}$. What is the corresponding height?
- $3\,\text{cm}$
~ That is $21 : 7$. You forgot that the area is half of the product, so you must first double $21$.
+ $6\,\text{cm}$
- $10.5\,\text{cm}$
~ That is $21 : 2$. The area has to be doubled, then divided by the base.
- $147\,\text{cm}$
~ That is $21 \cdot 7$. You get an unknown height by dividing, not by multiplying.
> $a \cdot v_a = 2 \cdot 21 = 42$, so $v_a = 42 : 7 = 6\,\text{cm}$. Check: $\dfrac{7 \cdot 6}{2} = 21$.

:::simboli
o | perimeter of the triangle | o = a + b + c | | isosceles with base c: o = c + 2a
p | area of the triangle | p = \frac{a \cdot v_a}{2} | | right-angled: p = a · b : 2 (a, b the two shorter sides)
a, b | sides of the triangle | | | in a right-angled triangle the two shorter sides; in Example 4 a is one of the equal sides
c | third side | | | in Example 4 the base of the isosceles triangle
v_a | height on the side a | v_a = \dfrac{2 \cdot p}{a} |
v_b | height on the side b | |
v_c | height on the side c | |
:::
