---
izvirnik: b62b0a948035
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On the counter of a tourist office stands a neat, straight stack of folded maps. Each folded map measures $20\,\text{cm} \times 10\,\text{cm}$, and the stack is $15\,\text{cm}$ high. A passer-by bumps into the stack and makes it lean: each map slides a little further than the one below it. The stack is now slanted, and its side edges are $18\,\text{cm}$ long.

Does the leaning stack take up more space? At first sight yes, since it is “longer”. And yet it does not. There are as many maps as before and none of them has got bigger. Both stacks have volume $200\,\text{cm}^2 \cdot 15\,\text{cm} = 3000\,\text{cm}^3$.

The straight stack and the leaning stack are **prisms**. A suitcase, a shoebox, a tent and a cardboard map tube are prisms too. The surface area of a prism tells you how much fabric, cardboard or sheet metal you need. The volume tells you how much fits inside. We will extend everything you already know about the cuboid to any prism.

## Razlaga

**1. The first temptation: “longer edge, more space”.** Why is the calculation above correct? Think of the stack as layers. Each layer (map) has area $200\,\text{cm}^2$, and there are as many layers as fit up to the height $15\,\text{cm}$. When we make the stack lean, the layers only shift sideways. None disappears and none grows. So what matters is the **height** of the stack, not the length of the slanted edge. If you multiply by $18\,\text{cm}$, you get the wrong answer $3600\,\text{cm}^3$.

**2. What a prism is.** A prism is a geometric solid with two **bases**. These are congruent polygons in parallel planes. The other faces are the **lateral faces**; they are parallelograms. All the lateral faces together are called the **lateral surface**. The edges of the bases are called **base edges**, and the edges between two lateral faces **lateral edges**. The **height of the prism** $v$ is the distance between the planes of the two bases.

We name a prism after its base: triangular, quadrilateral, pentagonal, hexagonal and so on. A cuboid is a quadrilateral prism.

**3. Right prism.** The leaning stack is an **oblique** prism. In a **right prism** the lateral edges are perpendicular to the bases. The lateral faces are therefore rectangles, and each lateral edge is as long as the height $v$. A right prism whose base is a regular polygon (all sides and all angles equal) is a **regular prism**. From here on we calculate with right prisms.

**4. Symbols.**

- $O$ is the area of the base,
- $o$ is the perimeter of the base,
- $v$ is the height of the prism,
- $\mathrm{LSA}$ is the lateral surface area,
- $P$ is the surface area,
- $V$ is the volume.

**5. Volume.** The layers from point 1 give the rule for every prism, right or oblique: the volume is the area of the base multiplied by the height.

$$V = O \cdot v$$

For a cuboid $O = a \cdot b$ and $v = c$, so we get the familiar $V = a \cdot b \cdot c$.

:::premisli
You stand a suitcase with bottom $5\,\text{dm} \times 3\,\text{dm}$ and height $4\,\text{dm}$ upright, on the $3\,\text{dm} \times 4\,\text{dm}$ face. Both $O$ and $v$ change. First predict whether the volume changes too, then calculate $V$ in both positions.
---
No. Before, we had $V = 15 \cdot 4 = 60\,\text{dm}^3$; now $O = 3 \cdot 4 = 12\,\text{dm}^2$ and $v = 5\,\text{dm}$, so again $V = 12 \cdot 5 = 60\,\text{dm}^3$. The suitcase is the same solid. For a cuboid you can take any pair of opposite faces as the bases; the height is the distance between them.
:::

**6. Net.** We cut a right prism along some of its edges and unfold it into a plane. We get a **net**: two bases and the lateral surface, which is a row of rectangles side by side. There are as many rectangles as the base has sides: a triangular prism has 3, a pentagonal one 5.

:::risba skica
opis: Net of a right triangular prism. In the middle there are three rectangles side by side, 3, 4 and 5 units wide, all 6 units high; this is the lateral surface. Above and below the middle rectangle there is one right-angled triangle each, with shorter sides 3 and 4 and hypotenuse 5; these are the bases.
območje: -3; -4 .. 13; 10
enota: 19
pravokotnik: 0; 0 .. 3; 6 | modra
pravokotnik: 3; 0 .. 7; 6 | modra
pravokotnik: 7; 0 .. 12; 6 | modra
lik: 3; 6 -> 7; 6 -> 3; 9 | oranžna
lik: 3; 0 -> 7; 0 -> 3; -3 | oranžna
napis: 1,5; 3 | 3 · 6 | sredina
napis: 5; 3 | 4 · 6 | sredina
napis: 9,5; 3 | 5 · 6 | sredina
napis: 0; 3 | v = 6 | levo
napis: 4; 7 | O | sredina
napis: 4; -1 | O | sredina
napis: 6; -1,8 | o = 3 + 4 + 5 = 12 | desno
:::

**7. The second temptation: “the lateral surface area is $O \cdot v$”.** Because the volume is $O \cdot v$, it seems that the lateral surface area is something similar. The net shows that it is not. All the rectangles of the lateral surface have the same height $v$, and their widths are the sides of the base. If we put them side by side, we get one large rectangle with width $o$ (the perimeter of the base) and height $v$:

$$\mathrm{LSA} = o \cdot v$$

In the drawing $\mathrm{LSA} = 12 \cdot 6 = 72$, which really is $18 + 24 + 30$. The base is a triangle with area $O = \dfrac{3 \cdot 4}{2} = 6$. The product $O \cdot v = 6 \cdot 6 = 36$ is the volume of this prism, not its lateral surface area.

**8. Surface area.** The surface area is the area of all the faces, that is the area of the net:

$$P = 2O + \mathrm{LSA}$$

In the drawing $P = 2 \cdot 6 + 72 = 84$.

:::premisli
Why is there $2O$ in the formula for surface area, but $O$ only once in the formula for volume?
---
Surface area counts every face that we have to cover, and there are two bases (bottom and top). For volume, $O$ is not a face to be covered but one layer. We stack the layers up to the height $v$, so $O \cdot v$.
:::

**9. Units.** The lateral surface area and the surface area are in square units ($\text{cm}^2$, $\text{m}^2$), the volume in cubic units ($\text{cm}^3$, $\text{m}^3$; $1\,\text{dm}^3 = 1\,\text{l}$). Express all lengths in the same unit before calculating.

## Rešeni primeri

### Example 1: a suitcase (easier)

A suitcase has the shape of a cuboid. The bottom measures $5\,\text{dm} \times 3\,\text{dm}$, and the suitcase is $4\,\text{dm}$ high. How much fabric is in its cover (surface area) and how many litres fit into it?

**Podatki:** $a = 5\,\text{dm}$, $b = 3\,\text{dm}$ (sides of the base), $v = 4\,\text{dm}$
**Iščemo:** the surface area $P$ and the volume $V$

:::formula
$O = a \cdot b$, $o = 2(a + b)$, $\mathrm{LSA} = o \cdot v$, $P = 2O + \mathrm{LSA}$, $V = O \cdot v$
:::

**Rešitev:**

1. Area of the base: $O = 5 \cdot 3 = 15\,\text{dm}^2$.
2. Perimeter of the base: $o = 2 \cdot (5 + 3) = 16\,\text{dm}$, because we need it for the lateral surface.
3. The lateral surface is a rectangle with base $o$ and height $v$: $\mathrm{LSA} = 16 \cdot 4 = 64\,\text{dm}^2$.
4. The surface area is two bases and the lateral surface: $P = 2 \cdot 15 + 64 = 94\,\text{dm}^2$.
5. Volume: $V = O \cdot v = 15 \cdot 4 = 60\,\text{dm}^3$, which is $60\,\text{l}$.
6. We check with the formula for the surface area of a cuboid: $P = 2(5 \cdot 3 + 5 \cdot 4 + 3 \cdot 4) = 2 \cdot 47 = 94\,\text{dm}^2$. ✓
7. Answer: the cover has $94\,\text{dm}^2$ of fabric, and $60\,\text{l}$ fits into the suitcase.

### Example 2: a triangular prism

The base of a right prism is a right-angled triangle with shorter sides $6\,\text{cm}$ and $8\,\text{cm}$. The height of the prism is $12\,\text{cm}$. Calculate the surface area and the volume.

**Podatki:** shorter sides $a = 6\,\text{cm}$, $b = 8\,\text{cm}$, height of the prism $v = 12\,\text{cm}$
**Iščemo:** the surface area $P$ and the volume $V$

:::formula
$c = \sqrt{a^2 + b^2}$, $O = \dfrac{a \cdot b}{2}$, $\mathrm{LSA} = o \cdot v$, $P = 2O + \mathrm{LSA}$, $V = O \cdot v$
:::

**Rešitev:**

1. For the perimeter we need all three sides, so we calculate the hypotenuse with Pythagoras' theorem: $c = \sqrt{6^2 + 8^2} = \sqrt{100} = 10\,\text{cm}$.
2. Perimeter: $o = 6 + 8 + 10 = 24\,\text{cm}$.
3. Area of the base (the two shorter sides are perpendicular, so one is the height on the other): $O = \dfrac{6 \cdot 8}{2} = 24\,\text{cm}^2$.
4. Lateral surface area: $\mathrm{LSA} = o \cdot v = 24 \cdot 12 = 288\,\text{cm}^2$. These are three rectangles $6 \times 12$, $8 \times 12$ and $10 \times 12$; we check: $72 + 96 + 120 = 288$. ✓
5. Surface area: $P = 2 \cdot 24 + 288 = 336\,\text{cm}^2$.
6. Volume: $V = 24 \cdot 12 = 288\,\text{cm}^3$.
7. Answer: the surface area of the prism is $336\,\text{cm}^2$, the volume $288\,\text{cm}^3$. It is a coincidence that the numbers for the lateral surface area and the volume are equal; the units are different.

### Example 3: a shed (harder, do the last step yourself)

A shed has the shape of a right triangular prism lying on one of its lateral faces (the floor). The gable (the base) is an isosceles triangle with base side $6\,\text{m}$ and equal sides $5\,\text{m}$. The shed is $8\,\text{m}$ long. How many $\text{m}^3$ of air are in the shed, and how many $\text{m}^2$ of sheet metal do we need for the roof and both gables (without the floor)?

**Podatki:** base side of the gable $a = 6\,\text{m}$, equal sides $b = 5\,\text{m}$, length of the shed $v = 8\,\text{m}$
**Iščemo:** the volume $V$ and the area of the roof and gables together

:::formula
$h = \sqrt{b^2 - \left(\dfrac{a}{2}\right)^2}$, $O = \dfrac{a \cdot h}{2}$, $V = O \cdot v$
:::

**Rešitev:**

1. **Sketch.** The triangle stands on its base side. The prism lies on its side, so the length of the shed $8\,\text{m}$ is the height of the prism $v$.
2. **Height of the triangle.** The height on the base side bisects it. This gives a right-angled triangle with hypotenuse $5\,\text{m}$ and shorter sides $3\,\text{m}$ and $h$: $h = \sqrt{5^2 - 3^2} = \sqrt{16} = 4\,\text{m}$.
3. **Area of the gable:** $O = \dfrac{6 \cdot 4}{2} = 12\,\text{m}^2$.
4. **Volume:** $V = O \cdot v = 12 \cdot 8 = 96\,\text{m}^3$.
5. **Sheet metal.** The roof is two rectangles $5\,\text{m} \times 8\,\text{m}$. The third rectangle of the lateral surface ($6\,\text{m} \times 8\,\text{m}$) is the floor, which we do not count. The gables are two triangles with area $O$. Calculate it yourself:

:::premisli
How many $\text{m}^2$ of sheet metal do we need for the roof and both gables?
---
Roof: $2 \cdot 5 \cdot 8 = 80\,\text{m}^2$. Gables: $2 \cdot 12 = 24\,\text{m}^2$. Altogether $80 + 24 = 104\,\text{m}^2$. There is $96\,\text{m}^3$ of air in the shed.
:::

## Pogoste napake

- **The slanted edge instead of the height.** “A leaning stack of maps has longer edges, so it has more volume.” When the stack leans the layers only shift, so the volume stays the same. In $V = O \cdot v$ always substitute the height, that is the distance between the bases, not the length of the slanted edge.
- **One base too few.** “The surface area is the base and the lateral surface.” A prism has a bottom *and* a top base. Correct is $P = 2O + \mathrm{LSA}$.
- **Area instead of perimeter for the lateral surface.** “The lateral surface area is $O \cdot v$, like the volume.” The widths of the rectangles of the lateral surface are the sides of the base, so the lateral surface area is $o \cdot v$. You need the area $O$ for the volume and the perimeter $o$ for the lateral surface.
- **Always four rectangles in the lateral surface.** If you are used to cuboids, you draw four lateral faces for a triangular prism as well. There are as many rectangles as the base has sides.
- **Surface area and volume mixed up.** You calculate both from the same data, so it is easy to confuse them. Check the unit: surface area is in square units ($\text{cm}^2$), volume in cubic units ($\text{cm}^3$). With a triangular base do not forget to divide by $2$: $O = \dfrac{a \cdot h}{2}$.

## Povzetek

- A prism has two congruent, parallel bases; the lateral faces together form the lateral surface. In a right prism the lateral faces are rectangles.
- The height of the prism $v$ is the distance between the bases, not the length of a slanted edge.
- The net of a right prism: two bases and the lateral surface (as many rectangles as the base has sides).
- Lateral surface area: $\mathrm{LSA} = o \cdot v$. Surface area: $P = 2O + \mathrm{LSA}$.
- Volume: $V = O \cdot v$ (also holds for an oblique prism).
- In problems, first calculate $O$ and $o$ of the base, then the lateral surface area, the surface area and the volume.

## Drugače: Kot zgodba

Before a journey, Nika is making a cardboard box for maps in the shape of a triangular prism. The end is a right-angled triangle with shorter sides $3\,\text{dm}$ and $4\,\text{dm}$ and hypotenuse $5\,\text{dm}$, and the box is $10\,\text{dm}$ long.

“I need $O \cdot v$ of cardboard,” she says to herself. The triangle has area $\dfrac{3 \cdot 4}{2} = 6\,\text{dm}^2$, so $6 \cdot 10 = 60$. But when she cuts out the strips for the sides, she sees that there are three: $3 \times 10$, $4 \times 10$ and $5 \times 10$. Together they have $30 + 40 + 50 = 120\,\text{dm}^2$, twice as much as she thought. The strips are as wide as the sides of the triangle, not as wide as its area. So the lateral surface area is perimeter times length: $12 \cdot 10 = 120\,\text{dm}^2$.

She adds the two triangles and has $P = 2 \cdot 6 + 120 = 132\,\text{dm}^2$ of cardboard. But her first calculation was not wasted: $6 \cdot 10 = 60\,\text{dm}^3$ is the volume of the box, so $60\,\text{l}$ of space for maps.

## Drugače: Korak za korakom s številkami

A recipe for every right prism. Example: the base is an isosceles trapezium with parallel sides $10\,\text{cm}$ and $4\,\text{cm}$ and legs $5\,\text{cm}$, and the height of the prism is $10\,\text{cm}$. The height of the trapezium is $4\,\text{cm}$, because $\dfrac{10 - 4}{2} = 3$ and $\sqrt{5^2 - 3^2} = 4$.

| Step | What I calculate | Calculation | Result |
|---|---|---|---|
| 1 | Area of the trapezium | $O = \dfrac{(10 + 4) \cdot 4}{2}$ | $28\,\text{cm}^2$ |
| 2 | Perimeter of the trapezium | $o = 10 + 4 + 5 + 5$ | $24\,\text{cm}$ |
| 3 | Lateral surface area | $\mathrm{LSA} = 24 \cdot 10$ | $240\,\text{cm}^2$ |
| 4 | Surface area | $P = 2 \cdot 28 + 240$ | $296\,\text{cm}^2$ |
| 5 | Volume | $V = 28 \cdot 10$ | $280\,\text{cm}^3$ |

At the end check the units and whether the results make sense: surface area is in $\text{cm}^2$, volume in $\text{cm}^3$.

## Drugače: Na sliki

Imagine a box in the shape of a triangular prism that you cut along its edges and unfold on a table. You get:

- in the middle, a row of three rectangles side by side (the lateral surface); together they are as wide as the perimeter of the base and as high as the height of the prism,
- one triangle each at the top and at the bottom (the bases).

The surface area is the area of all these shapes together. If you join the rectangles of the lateral surface into one large rectangle, it has base $o$ and height $v$. So the lateral surface area is exactly $o \cdot v$.

Think of the volume as a **stack of layers**. The base is one very thin layer. The prism is a stack of such layers up to the height $v$. The larger the base and the higher the stack, the more space the solid takes up.

## Drugače: Bolj natančno

**Why is the lateral surface area $o \cdot v$?** The lateral surface of a right prism is made up of rectangles with the same height $v$ and widths $a_1, a_2, \dots, a_n$, which are the sides of the base. Their total area is

$$a_1 v + a_2 v + \dots + a_n v = (a_1 + a_2 + \dots + a_n)\, v = o \cdot v.$$

**Why is the volume $O \cdot v$?** For a cuboid with base $a \times b$ and height $c$ you already know that $V = (a \cdot b) \cdot c = O \cdot v$. We can cut any prism into very thin layers parallel to the base. Each layer is congruent to the base, so it has area $O$. A cuboid with the same base area and the same height has a layer of equal area at every height, so both solids have the same volume. This is **Cavalieri's principle**: two solids of equal height whose cross-sections have equal area at every height have the same volume. The same principle tells us why the leaning stack of maps has the same volume as the straight one.

## Preveri se

? A cardboard map tube has the shape of a triangular prism. What is its **lateral surface**?
- The two triangles at the ends of the tube.
~ The triangles are the bases. The lateral surface is the lateral faces.
+ The three rectangular lateral faces together.
- All five faces together.
~ All the faces together are the surface area. The lateral surface is the surface without the two bases.
> The lateral surface is all the lateral faces together. In a right triangular prism these are three rectangles.

? Arrange three solids from the smallest to the largest volume. A: a cuboid $4\,\text{cm} \times 3\,\text{cm} \times 10\,\text{cm}$. B: an oblique prism with base $4\,\text{cm} \times 3\,\text{cm}$, height $8\,\text{cm}$ and lateral edges $13\,\text{cm}$. C: a right prism whose base is a right-angled triangle with shorter sides $6\,\text{cm}$ and $5\,\text{cm}$, with height $7\,\text{cm}$.
- C, A, B
~ For B you multiplied by the lateral edge $13\,\text{cm}$ ($12 \cdot 13 = 156$). The volume depends on the height, not on the slanted edge.
+ B, C, A
- B, A, C
~ For C you forgot to divide by $2$ ($6 \cdot 5 \cdot 7 = 210$). The area of the triangle is half the product of the two shorter sides.
> $V_A = 12 \cdot 10 = 120\,\text{cm}^3$, $V_B = 12 \cdot 8 = 96\,\text{cm}^3$, $V_C = 15 \cdot 7 = 105\,\text{cm}^3$. So B, C, A.

? The height of a right prism is doubled while the base stays the same. What happens to the volume?
- It stays the same.
~ The base stays the same, but the height does not. Twice as many layers means twice as much space.
+ It doubles.
- It becomes four times larger.
~ You would get four times as much if both sides of the base doubled. Here only one factor, $v$, doubles.
> The volume is $V = O \cdot v$. If $v$ doubles and $O$ stays the same, $V$ doubles too.

? The base of a right prism is a $4\,\text{cm} \times 3\,\text{cm}$ rectangle, and the height of the prism is $5\,\text{cm}$. What is the volume?
- $12\,\text{cm}^3$
~ $12\,\text{cm}^2$ is only the area of the base. You still have to multiply it by the height.
- $94\,\text{cm}^3$
~ $94$ is the surface area in $\text{cm}^2$, not the volume. Surface area covers the faces, volume measures space.
+ $60\,\text{cm}^3$
- $47\,\text{cm}^3$
~ $47 = 12 + 20 + 15$ is the sum of the areas of three different faces, that is half of the surface area. Volume is not a sum of areas.
> $V = O \cdot v = (4 \cdot 3) \cdot 5 = 60\,\text{cm}^3$.

? The base of a right prism is an equilateral triangle with side $5\,\text{cm}$, and the height of the prism is $10\,\text{cm}$. What is the lateral surface area?
- $50\,\text{cm}^2$
~ This is the area of just one lateral face. The lateral surface has three.
- $200\,\text{cm}^2$
~ You calculated with four lateral faces, as for a cuboid. A triangle has three sides, so the lateral surface has three rectangles.
+ $150\,\text{cm}^2$
> The perimeter of the base is $3 \cdot 5 = 15\,\text{cm}$, so $\mathrm{LSA} = o \cdot v = 15 \cdot 10 = 150\,\text{cm}^2$.

:::simboli
P | surface area of the prism | P = 2O + \mathrm{LSA} | |
O | area of the base | | |
\mathrm{LSA} | lateral surface area | \mathrm{LSA} = o \cdot v | | holds for a right prism
o | perimeter of the base | | |
v | height of the prism | | | distance between the bases
V | volume of the prism | V = O \cdot v | |
a, b | sides of the base | | | rectangle, shorter sides, or the base side and equal side of a triangle
c | hypotenuse of the base | c = \sqrt{a^2 + b^2} | | right-angled triangle in Example 2; for the cuboid in the explanation, the third edge (height)
h | height of the triangle (gable) | h = \sqrt{b^2 - \left(\frac{a}{2}\right)^2} | | isosceles triangle in Example 3
a_1, a_2, a_n | sides of the base | | | widths of the rectangles that make up the lateral surface
:::
