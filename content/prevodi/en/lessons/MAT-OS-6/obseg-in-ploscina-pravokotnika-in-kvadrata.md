---
izvirnik: b9c4ccd7bd1c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An experiment for home: take a rectangular baking tin, a piece of string, a ruler and some square biscuits or sugar cubes. First run the string around the edge of the tin and measure the string with the ruler. Then cover the bottom of the tin tightly with biscuits and count them.

You have two numbers. Both describe the same tin, and yet they measure something quite different. The string tells you how much ribbon you would need to decorate the edge of a cake from this tin. The biscuits tell you how much baking paper goes on the bottom. The first number is called the **perimeter**, the second the **area**.

In the kitchen and elsewhere people often mix them up. They buy too much ribbon or too few tiles. Once you can tell them apart and calculate them, you do not make such mistakes.

## Razlaga

**Rectangle and square.** A rectangle has four right angles. Opposite sides are equally long, so two lengths are enough: $a$ (the length) and $b$ (the width). A square is a special rectangle: all four sides are equally long, and each measures $a$.

**The perimeter is the edge.** The perimeter $o$ is the length of the path around a shape, that is, the sum of the lengths of all its sides. This is your string. For a rectangle you go along the edge $a$, $b$, $a$, $b$:

$$o = a + b + a + b = 2 \cdot (a + b)$$

For a square you go four times along $a$, so $o = 4 \cdot a$. The perimeter is a length, so we measure it in $\text{mm}$, $\text{cm}$, $\text{m}$ or $\text{km}$.

**The area is the inside.** Here is the first big difference. The area $p$ does not measure the edge, it tells us how much surface the shape covers. These are your biscuits. We measure area with small squares: a **square centimetre** ($1\,\text{cm}^2$) is the area of a square with side $1\,\text{cm}$. It is similar for $1\,\text{mm}^2$ and $1\,\text{m}^2$.

**Why we multiply.** Imagine a $4\,\text{cm} \times 3\,\text{cm}$ rectangle on a square grid:

:::risba mreža
opis: A 4 cm by 3 cm rectangle on a square grid: 3 rows of 4 squares, 12 squares of 1 cm² in total.
vrstic: 3
stolpcev: 4
spodaj: 4 cm
desno: 3 cm
:::

There are $3$ rows, with $4$ squares in each. In total there are $3 \cdot 4 = 12$ squares, so $12\,\text{cm}^2$. In general, a rectangle has $b$ rows of $a$ squares:

$$p = a \cdot b$$

In a square both sides are $a$, so $p = a \cdot a = a^2$. We read $a^2$ as “$a$ squared”.

The edge of the same shape, however, measures $4 + 3 + 4 + 3 = 14\,\text{cm}$. The number $14$ is a different quantity from $12$ and has a different unit.

:::premisli
Why do we not get the area by adding $4 + 3$, as for the perimeter?
---
The sum $4 + 3 = 7$ tells us only how many squares there are in one row and how many in one column. The inside has $3$ whole rows of $4$ squares, so we have to multiply: $3 \cdot 4 = 12$.
:::

**The differences in one place.**

| | perimeter | area |
|---|---|---|
| what it measures | the length of the edge | the size of the inside |
| how I get it | I add the sides | I count the squares |
| rectangle | $o = 2 \cdot (a + b)$ | $p = a \cdot b$ |
| square | $o = 4 \cdot a$ | $p = a^2$ |
| unit | $\text{cm}$, $\text{m}$ | $\text{cm}^2$, $\text{m}^2$ |

**The same unit for both sides.** Before you calculate, $a$ and $b$ must be in the same unit. For a tin that is $0.4\,\text{m}$ long and $25\,\text{cm}$ wide, first write $40\,\text{cm}$ and $25\,\text{cm}$.

**In the simulation below** (“Perimeter and area of a rectangle”) set up a $4 \times 3$ rectangle, then double both sides to $8 \times 6$. Observe how many times larger the perimeter becomes, and how many times larger the area.

:::premisli
Predict before you look: we enlarge a $4\,\text{cm} \times 3\,\text{cm}$ rectangle to $8\,\text{cm} \times 6\,\text{cm}$. How many times larger is the perimeter, and how many times larger is the area?
---
The perimeter doubles: from $14\,\text{cm}$ to $28\,\text{cm}$, because each side is twice as long. The area, however, is four times larger: from $12\,\text{cm}^2$ to $48\,\text{cm}^2$. There are twice as many rows and each row is twice as long.
:::

**The reverse problem.** Sometimes you know the area and one side. Since $p = a \cdot b$, you get the other side by dividing: $b = p : a$. If you know the perimeter of a rectangle and one side, you first calculate $a + b = o : 2$ and then subtract the known side.

## Rešeni primeri

### Example 1: a chopping board

A chopping board is a rectangle $30\,\text{cm}$ long and $20\,\text{cm}$ wide. You want to stick protective tape around its edge and cover the top surface with film. How much tape and how much film do you need?

**Podatki:** $a = 30\,\text{cm}$, $b = 20\,\text{cm}$
**Iščemo:** the perimeter $o$ (tape) and the area $p$ (film)

:::formula
$o = 2 \cdot (a + b)$, $\quad p = a \cdot b$
:::

**Rešitev:**

1. The tape goes along the edge, so we calculate the perimeter: $o = 2 \cdot (30 + 20) = 2 \cdot 50 = 100\,\text{cm}$.
2. The film covers the surface, so we calculate the area: $p = 30 \cdot 20 = 600\,\text{cm}^2$.
3. Answer: you need $100\,\text{cm}$ of tape and $600\,\text{cm}^2$ of film.

### Example 2: a square napkin

A square kitchen napkin has a side of $32\,\text{cm}$. Grandmother wants to sew lace around its edge. How many metres of lace does she need, and what is the area of the napkin?

**Podatki:** $a = 32\,\text{cm}$, a square
**Iščemo:** the perimeter $o$ in metres and the area $p$

:::formula
$o = 4 \cdot a$, $\quad p = a^2$, $\quad 1\,\text{m} = 100\,\text{cm}$
:::

**Rešitev:**

1. The lace goes along the edge, and all four sides are equal: $o = 4 \cdot 32 = 128\,\text{cm}$.
2. To metres we convert from a smaller unit to a larger one, so we divide by $100$: $128\,\text{cm} = 1.28\,\text{m}$.
3. Area: $p = 32 \cdot 32 = 1024\,\text{cm}^2$.
4. Answer: Grandmother needs $1.28\,\text{m}$ of lace, and the napkin has an area of $1024\,\text{cm}^2$.

### Example 3: the unknown width of a tin

The bottom of a rectangular baking tin has an area of $1200\,\text{cm}^2$. The tin is $40\,\text{cm}$ long. How wide is it? How much ribbon do you need to decorate the edge of a cake from this tin?

**Podatki:** $p = 1200\,\text{cm}^2$, $a = 40\,\text{cm}$
**Iščemo:** the width $b$ and the perimeter $o$

:::formula
$b = p : a$, then $o = 2 \cdot (a + b)$
:::

**Rešitev:**

1. The area is $a \cdot b$, so we get the unknown side by dividing: $b = 1200 : 40 = 30\,\text{cm}$.
2. We check: $40 \cdot 30 = 1200$, correct.
3. Now we know both sides: $o = 2 \cdot (40 + 30) = 2 \cdot 70 = 140\,\text{cm}$.
4. Answer: the tin is $30\,\text{cm}$ wide, and for the edge you need $140\,\text{cm}$ of ribbon.

### Example 4: your turn

A strip of wall $3\,\text{m}$ long and $60\,\text{cm}$ high above a kitchen worktop is going to be tiled. The tiles are square, with side $20\,\text{cm}$. How many tiles are needed?

**Podatki:** $a = 3\,\text{m}$, $b = 60\,\text{cm}$, tile: a square with side $20\,\text{cm}$
**Iščemo:** the number of tiles

:::formula
number of tiles in a row $\cdot$ number of rows (or: area of the strip $:$ area of a tile)
:::

**Rešitev:**

1. Both lengths in the same unit: $3\,\text{m} = 300\,\text{cm}$.
2. $300 : 20 = 15$ tiles fit into one row.
3. The number of rows is $60 : 20 = 3$.
4. Calculate it yourself, then check:

:::premisli
How many tiles altogether? Why do you get the same result if you divide the area of the strip by the area of one tile?
---
$15 \cdot 3 = 45$ tiles. You get the same with areas, because every tile covers an equally large piece of the wall: the strip measures $300 \cdot 60 = 18000\,\text{cm}^2$, a tile $20 \cdot 20 = 400\,\text{cm}^2$, and $18000 : 400 = 45$.
:::

## Pogoste napake

- **Swapping perimeter and area.** “For the baking paper I calculate the perimeter.” The paper covers the bottom, not the edge. Before calculating, ask yourself: am I looking for the edge (ribbon, fence, lace) or the inside (paper, film, tiles)?
- **Adding only two sides.** “The perimeter of $6 \times 4$ is $10\,\text{cm}$.” This way you go only halfway around the edge. There are four sides: $o = 2 \cdot (6 + 4) = 20\,\text{cm}$.
- **The wrong unit.** “The area is $24\,\text{cm}$.” We measure area with small squares, so the unit is $\text{cm}^2$. The perimeter is a length and has the unit $\text{cm}$.
- **Same perimeter, same area.** “Two tins with the same edge hold the same amount of batter.” Not true: $20 \times 20$ and $30 \times 10$ both have the perimeter $80\,\text{cm}$, but the areas are $400\,\text{cm}^2$ and $300\,\text{cm}^2$.
- **Subtracting in the reverse problem.** “The area is $600$, one side is $30$, the other is $600 - 30$.” The area is the product of the sides, so you get the other side by dividing: $600 : 30 = 20$.

## Povzetek

- The perimeter is the length of the edge, the sum of all the sides. Rectangle: $o = 2 \cdot (a + b)$. Square: $o = 4 \cdot a$. Units: $\text{mm}$, $\text{cm}$, $\text{m}$, $\text{km}$.
- The area tells us how many small squares cover a shape. Rectangle: $p = a \cdot b$. Square: $p = a^2$. Units: $\text{mm}^2$, $\text{cm}^2$, $\text{m}^2$.
- Before calculating, write both sides in the same unit.
- Unknown side: $b = p : a$ or $b = o : 2 - a$.
- If you double both sides, the perimeter doubles and the area becomes four times larger.
- The same perimeter does not mean the same area.
- In a word problem first decide: the edge (perimeter) or the inside (area)?

## Drugače: Na sliki

Draw two baking tins on squared paper, letting one square stand for $1\,\text{cm}$ (scaled down):

:::risba mreža
opis: Tin A on squared paper: a rectangle of 6 by 2 squares, 12 squares in total.
vrstic: 2
stolpcev: 6
spodaj: 6 cm
desno: 2 cm
podnapis: tin A: 6 × 2
:::

:::risba mreža
opis: Tin B on squared paper: a square of 4 by 4 squares, 16 squares in total.
vrstic: 4
stolpcev: 4
spodaj: 4 cm
desno: 4 cm
barva: oranžna
podnapis: tin B: 4 × 4
:::

Run your finger around the edge of each one. For A you make $6 + 2 + 6 + 2 = 16$ steps, for B $4 + 4 + 4 + 4 = 16$ steps. The edges are equally long.

Now count the squares. A has $12$ of them, B has $16$. The square tin holds more batter, although its edge is the same length.

So you count the perimeter **along the edge** (line segments), and the area **inside** (squares).

## Drugače: Iz vsakdanjega življenja

**The edge: fence, frame, tape.** You want to stick decorative tape around a $40\,\text{cm} \times 25\,\text{cm}$ picture. You need $2 \cdot (40 + 25) = 130\,\text{cm}$ of tape. How large the picture inside is does not matter to you.

**The inside: parquet, paint, carpet.** A room measures $4\,\text{m} \times 3\,\text{m}$. For the parquet you need $4 \cdot 3 = 12\,\text{m}^2$. For the skirting boards along the wall, however, you would calculate the perimeter, $14\,\text{m}$.

The same room, two numbers, two units. That is why shops sell skirting boards in metres and parquet in square metres.

## Drugače: Bolj natančno

**Why the unit $\text{cm}^2$?** We measure area with squares with side $1\,\text{cm}$. When we multiply a length by a length, the unit is multiplied too: $\text{cm} \cdot \text{cm} = \text{cm}^2$.

**The square as a special rectangle.** If you put $b = a$ in the formulas for a rectangle, you get $o = 2 \cdot (a + a) = 4 \cdot a$ and $p = a \cdot a = a^2$. There are no new rules to remember.

**Converting units of area.** Since $1\,\text{m} = 100\,\text{cm}$, a square with side $1\,\text{m}$ is made of $100$ rows of $100$ square centimetres: $1\,\text{m}^2 = 100 \cdot 100\,\text{cm}^2 = 10000\,\text{cm}^2$. The conversion factor for area is not $100$ but $10000$.

## Preveri se

? A tray measures $6\,\text{cm} \times 4\,\text{cm}$ (a scaled-down model). Which of these matches it?
- $o = 24\,\text{cm}$, $p = 20\,\text{cm}^2$
~ You have swapped the perimeter and the area: $24$ is the number of squares, and $20$ is the length of the edge.
- $o = 10\,\text{cm}$, $p = 24\,\text{cm}^2$
~ $10$ is the sum of only two sides. The edge has four sides: $2 \cdot (6 + 4)$.
+ $o = 20\,\text{cm}$, $p = 24\,\text{cm}^2$
- $o = 20\,\text{cm}^2$, $p = 24\,\text{cm}$
~ The numbers are right, but the units are swapped. The perimeter is a length ($\text{cm}$), the area is measured with small squares ($\text{cm}^2$).
> $o = 2 \cdot (6 + 4) = 20\,\text{cm}$, $p = 6 \cdot 4 = 24\,\text{cm}^2$.

? A chopping board measures $38\,\text{cm} \times 21\,\text{cm}$. Approximately what is its area?
- approximately $60\,\text{cm}^2$
~ This is the sum of two sides. You get the area by multiplying, not by adding.
- approximately $120\,\text{cm}^2$
~ This is approximately the perimeter of the board ($118\,\text{cm}$), that is, the length of the edge, not the area.
+ approximately $800\,\text{cm}^2$
- approximately $8000\,\text{cm}^2$
~ In your estimate you added one zero too many. Round to $40$ and $20$ and multiply them.
> We round: $40 \cdot 20 = 800$. Exactly: $38 \cdot 21 = 798\,\text{cm}^2$.

? A square $20\,\text{cm} \times 20\,\text{cm}$ tin and a rectangular $30\,\text{cm} \times 10\,\text{cm}$ tin have the same perimeter, $80\,\text{cm}$. Why does the square one hold more batter?
- Because a square has more sides than a rectangle.
~ Both have four sides. It is the inside that decides, not the number of sides.
+ Because its area is larger: $400\,\text{cm}^2$ instead of $300\,\text{cm}^2$.
- It does not, with the same perimeter the area is the same too.
~ The same edge does not mean the same inside. Count the squares: $20 \cdot 20 = 400$, $30 \cdot 10 = 300$.
- Because a side of $30\,\text{cm}$ is too long for the oven.
~ The size of the oven does not affect how much batter the tin holds. Compare the areas of the bottoms.
> The amount of batter is determined by the area of the bottom. With the same perimeter, a square has a larger area than an elongated rectangle.

? The bottom of a tin has an area of $600\,\text{cm}^2$, and the tin is $30\,\text{cm}$ long. How wide is it?
- $570\,\text{cm}$
~ You subtracted. The area is the product of the sides, so you get the other side by dividing.
+ $20\,\text{cm}$
- $270\,\text{cm}$
~ This is how you would calculate with a perimeter ($600 : 2 - 30$). Here $600$ is the area, not the perimeter.
- $18000\,\text{cm}$
~ You multiplied instead of dividing. We are looking for the side that gives $600$ when multiplied by $30$.
> $b = p : a = 600 : 30 = 20\,\text{cm}$. Check: $30 \cdot 20 = 600$.

? We cut a square cake with side $24\,\text{cm}$ into square pieces with side $6\,\text{cm}$. How many pieces do we get?
- $4$
~ This is only one row of pieces. There are also $4$ rows.
- $8$
~ You added the pieces along two edges. The inside has $4$ rows of $4$ pieces, so we multiply.
+ $16$
- $24$
~ $24$ is the length of the side in centimetres, not the number of pieces.
> Along a side there are $24 : 6 = 4$ pieces, and there are $4$ rows, so in total $4 \cdot 4 = 16$. With areas: $576 : 36 = 16$.

:::simboli
o | perimeter of the shape | o = 2 \cdot (a + b) | | square: o = 4 · a
p | area of the shape | p = a \cdot b | | square: p = a²
a | length of the rectangle (side of the square) | |
b | width of the rectangle | b = p : a |
:::
