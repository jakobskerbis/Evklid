---
izvirnik: 5f77d23ae42f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The phone you want costs $300\,€$. In January the shop lowers its price by $20\,\%$, and in March it raises it by $20\,\%$. Does it cost $300\,€$ again?

Most people say “yes” without calculating. The right answer is “no”: after the reduction it costs $240\,€$, and after the increase $288\,€$. The second time we calculated $20\,\%$ of a smaller base: of $240\,€$, not of $300\,€$.

The problems in the NPZ (national assessment) are exactly like this. Each one takes something from several years of maths: percentages from Year 7 of primary school, equations from Year 8, solids from Year 9. The traps are small: the wrong base, the diameter instead of the radius, a forgotten unit conversion. Below we go through all the topics in turn, using problems from building sites and the home workshop.

## Razlaga

First a map. In the problem, look for the clue that tells you which topic you need:

| topic | clue in the problem | tool |
|---|---|---|
| percentages | discount, price rise, share | $\text{part} = p \cdot \text{base}$ |
| equations, function | “how many days”, price per unit | $y = kx + n$ |
| Pythagoras' theorem | right angle, diagonal, ladder | $c^2 = a^2 + b^2$ |
| solids | concrete, water, paint, box | $V$, $P$, unit conversion |
| data, probability | measurements, random | $\bar{x}$, $P(A)$ |

Before every calculation do three things: list the data with units, draw a sketch and write down what you are looking for. Five short blocks follow. Each ends with one quick question.

**Block 1: percentages.** You calculate the part by writing the percentage as a decimal and multiplying by the base. A reduction of $20\,\%$ means that $80\,\%$ remains, so you multiply by $0.8$. An increase of $20\,\%$ means multiplying by $1.2$. So in the end the phone is worth $300 \cdot 0.8 \cdot 1.2 = 288\,€$.

*Hitro vprašanje:* how much is $15\,\%$ of $60\,€$? *($0.15 \cdot 60 = 9\,€$.)*

:::premisli
What if the shop first raised the price of the phone by $20\,\%$ and only then lowered it by $20\,\%$? Would it end up more expensive than, cheaper than or the same as $288\,€$? Decide without calculating, then check.
---
The same: $300 \cdot 1.2 = 360$ and $360 \cdot 0.8 = 288$, so $288\,€$. In multiplication the order of the factors does not affect the result.
:::

**Block 2: equations and the linear function.** Hiring a concrete mixer costs $15\,€$ per day, plus a one-off delivery charge of $20\,€$. The price for $x$ days is $c = 15x + 20$. This is a linear function: $15$ is the price per day (the gradient), $20$ is the y-intercept. When you know the price and are looking for the days, you solve an equation.

*Hitro vprašanje:* how much does it cost to hire it for $3$ days? *($15 \cdot 3 + 20 = 65\,€$.)*

**Block 3: Pythagoras' theorem.** A bricklayer checks whether the corner of the foundations is a right angle like this: he measures $60\,\mathrm{cm}$ along one string and $80\,\mathrm{cm}$ along the other. The distance between the marks must be exactly $100\,\mathrm{cm}$, since $60^2 + 80^2 = 100^2$. The sketch in words: two shorter sides at the corner and the hypotenuse slanting across it. The hypotenuse lies opposite the right angle and is always the longest side.

*Hitro vprašanje:* the two shorter sides measure $6\,\mathrm{dm}$ and $8\,\mathrm{dm}$. How long is the hypotenuse? *($\sqrt{36 + 64} = 10\,\mathrm{dm}$.)*

**Block 4: solids and units.** The volume of a prism and a cylinder is the base area times the height: $V = O \cdot v$, for a cylinder $V = \pi r^2 v$. A pyramid and a cone have a third of that. Into the formula you always substitute the **radius**, not the diameter. Watch the units: between neighbouring units (mm, cm, dm, m) you convert lengths with $10$, areas with $100$, volumes with $1000$. We have $1\,\mathrm{m^2} = 10\,000\,\mathrm{cm^2}$ and $1\,\mathrm{dm^3} = 1\,\mathrm{L}$, so $1\,\mathrm{m^3} = 1000\,\mathrm{L}$.

*Hitro vprašanje:* how many litres does a cubic container with edge $0.5\,\mathrm{m}$ hold? *($0.5^3 = 0.125\,\mathrm{m^3} = 125\,\mathrm{L}$.)*

:::premisli
A carpenter is making a cylindrical planter for flowers for a garden bench. What happens to the volume if he doubles the radius and leaves the height the same?
---
The volume becomes four times larger. In the formula $V = \pi r^2 v$ the radius is squared: $(2r)^2 = 4r^2$.
:::

**Block 5: data and probability.** A carpenter has $40$ screws in a box, and $6$ are bent. If he takes one at random, the probability that it is good is $P = \dfrac{34}{40} = 0.85$, since $40 - 6 = 34$ are good. You divide the favourable outcomes (good screws) by *all* outcomes ($40$), not just by the unfavourable ones ($6$). For measurements, remember the averages: mean, median (the middle value of the ordered data), mode (the most frequent).

*Hitro vprašanje:* what is the probability that the screw taken out is bent? *($1 - 0.85 = 0.15$.)*

The “Collection of simulations for revision” below has a simulation for each topic. Choose “Geometric solids” and double the edge of the cube from $3$ to $6$. Predict how many times larger the volume will be, then check: because all three edges get longer, it grows $2^3 = 8$ times. For a cylinder only the radius doubles, so only $2^2 = 4$ times.

## Rešeni primeri

### Example 1: a ladder against a wall

A ladder is $5\,\mathrm{m}$ long. Its bottom end stands $1.4\,\mathrm{m}$ from the wall. How high up the wall does the ladder reach?

**Podatki:** length of the ladder $c = 5\,\mathrm{m}$, distance from the wall $a = 1.4\,\mathrm{m}$, the wall is perpendicular to the ground
**Iščemo:** the height $b$ that the ladder reaches

:::formula
Pythagoras' theorem, we are looking for a shorter side: $b = \sqrt{c^2 - a^2}$
:::

**Rešitev:**

1. The ladder is the hypotenuse, because it lies opposite the right angle between the wall and the ground.
2. $c^2 - a^2 = 25 - 1.96 = 23.04$, in $\mathrm{m^2}$. We subtract because we are looking for a shorter side.
3. $b = \sqrt{23.04} = 4.8$, so $4.8\,\mathrm{m}$.
4. We check: $4.8\,\mathrm{m}$ is less than $5\,\mathrm{m}$, the side we found is shorter than the hypotenuse.
5. Answer: the ladder reaches $4.8\,\mathrm{m}$ high.

### Example 2: tiles for a bathroom

A bathroom floor measures $3.2\,\mathrm{m} \times 2.5\,\mathrm{m}$. The tiler buys $10\,\%$ more tiles, because some have to be cut. One box covers $1.5\,\mathrm{m^2}$ and costs $24\,€$. How many boxes does he buy and how much does he pay?

**Podatki:** $a = 3.2\,\mathrm{m}$, $b = 2.5\,\mathrm{m}$, extra $10\,\%$, one box $1.5\,\mathrm{m^2}$, price per box $24\,€$
**Iščemo:** the number of boxes and the price

:::formula
$S = a \cdot b$; with $10\,\%$ extra: $1.1 \cdot S$; number of boxes $= \dfrac{\text{required area}}{\text{area per box}}$, rounded up
:::

**Rešitev:**

1. Area of the floor: $3.2 \cdot 2.5 = 8$, so $8\,\mathrm{m^2}$.
2. With the extra: $1.1 \cdot 8 = 8.8$, so $8.8\,\mathrm{m^2}$.
3. Boxes: $8.8 : 1.5 \approx 5.87$. We round **up** to $6$, because with five boxes there would not be enough tiles.
4. Price: $6 \cdot 24 = 144$, so $144\,€$.
5. Answer: the tiler buys $6$ boxes and pays $144\,€$.

### Example 3: a concrete column

For a canopy, a cylindrical concrete column with diameter $40\,\mathrm{cm}$ and height $2.5\,\mathrm{m}$ is cast. One bag of dry mix gives $0.012\,\mathrm{m^3}$ of concrete. How many bags are needed?

**Podatki:** diameter $d = 40\,\mathrm{cm}$, height $v = 2.5\,\mathrm{m}$, one bag gives $0.012\,\mathrm{m^3}$
**Iščemo:** the volume of the column $V$ and the number of bags

:::formula
$r = \dfrac{d}{2}$, $V = \pi r^2 v$, number of bags $= \dfrac{V}{0.012\,\mathrm{m^3}}$, rounded up
:::

**Rešitev:**

1. Radius: $r = 40\,\mathrm{cm} : 2 = 20\,\mathrm{cm} = 0.2\,\mathrm{m}$. We convert all units to metres, because the bag is also given in $\mathrm{m^3}$.
2. Volume: $V = \pi \cdot 0.2^2 \cdot 2.5 = \pi \cdot 0.1 \approx 0.314\,\mathrm{m^3}$.
3. Bags: $0.314 : 0.012 \approx 26.2$.
4. We round up to $27$, since with $26$ bags there would not be enough concrete.
5. Answer: the column contains about $0.314\,\mathrm{m^3}$ ($314\,\mathrm{L}$) of concrete; $27$ bags are needed.

### Example 4: your turn

A mixer was hired for the column. The bill was $95\,€$: $15\,€$ per day and $20\,€$ for delivery. For how many days was the mixer hired?

**Podatki:** price per day $15\,€$, delivery $20\,€$, total $c = 95\,€$
**Iščemo:** the number of days $x$

:::formula
$15x + 20 = 95$
:::

**Rešitev:**

1. We write an equation from the text: $15x + 20 = 95$.
2. We subtract $20$ on both sides: $15x = 75$.
3. Finish it yourself: calculate $x$ and check the result by substituting.

:::premisli
For how many days was the mixer hired?
---
$x = 75 : 15 = 5$ days. Check: $15 \cdot 5 + 20 = 95\,€$.
:::

## Pogoste napake

- **Percentages of the wrong base.** “$-20\,\%$ and $+20\,\%$ cancel out” is not true, because the base changes in between. The same goes for the reverse problem: if a drill costs $60\,€$ after a $25\,\%$ discount, the original price is not $60 + 15 = 75\,€$. We have $0.75 \cdot x = 60$, so $x = 80\,€$.
- **Diameter instead of radius.** In $V = \pi r^2 v$ you substitute $40\,\mathrm{cm}$ instead of $20\,\mathrm{cm}$ and get four times too much concrete. First write down $r = d : 2$.
- **Areas and volumes treated like lengths.** “$1\,\mathrm{m^2} = 100\,\mathrm{cm^2}$” is wrong. A square with side $1\,\mathrm{m}$ contains $100 \cdot 100 = 10\,000$ small squares with side $1\,\mathrm{cm}$.
- **Rounding down with whole items.** $5.87$ boxes is not $5$ boxes. With bags, boxes, boards and buses you round up, otherwise you run out.
- **Adding when looking for a shorter side.** For the ladder a pupil calculates $\sqrt{25 + 1.96}$ and gets more than $5\,\mathrm{m}$. The side you want is shorter than the hypotenuse, so you subtract.

## Povzetek

- First read: data with units, a sketch, what we are looking for, which topic.
- Percentages: a reduction of $20\,\%$ means multiplying by $0.8$, an increase of $20\,\%$ means multiplying by $1.2$; you multiply successive changes.
- Linear function $y = kx + n$: $k$ is the change per unit, $n$ the y-intercept; when the value is known, you solve an equation.
- Pythagoras' theorem: $c^2 = a^2 + b^2$; for a shorter side you subtract.
- Solids: $V = O \cdot v$ (prism, cylinder), a third of that (pyramid, cone); the radius goes into the formula.
- Units: $1\,\mathrm{m^2} = 10\,000\,\mathrm{cm^2}$, $1\,\mathrm{m^3} = 1000\,\mathrm{L}$.
- You round whole items (boxes, bags) up.
- Probability: favourable outcomes divided by all outcomes.

## Drugače: Na sliki

Imagine a problem as a building site in five phases:

1. **Plan:** read the problem to the end.
2. **Foundations:** list the data with units and draw a sketch.
3. **Framework:** choose the topic and write down the formula.
4. **Building:** calculate step by step.
5. **Handover:** check that the answer makes sense and check the units.

The sketch is the plan. For the concrete column draw a rectangle (a section of the cylinder) and write $d = 40\,\mathrm{cm}$ and $v = 2.5\,\mathrm{m}$ on it. You see at once that the units are different and that the diameter is given. For the ladder draw a right-angled triangle: the vertical side is the wall, the horizontal one the ground, the slanting one the ladder. The slanting side is the hypotenuse.

At handover compare the result with the sketch: a ladder cannot reach higher than its own length, and a column cannot contain more than a few cubic metres of concrete.

## Drugače: Bolj natančno

**Why the percentages do not cancel out.** A reduction and an increase by the same fraction $p$ give the factor $(1 - p)(1 + p) = 1 - p^2$. For $p = 0.2$ this is $1 - 0.04 = 0.96$. The price falls by $4\,\%$: $300 \cdot 0.96 = 288\,€$. Because $p^2$ is positive for every $p \neq 0$, the final price is always lower than the initial one, regardless of the order.

**Why you round only at the end.** For the column $V = 0.1\pi\,\mathrm{m^3}$. If you rounded $\pi$ to $3$, you would get $0.3\,\mathrm{m^3}$ and only $25$ bags, and there would not be enough concrete. So write intermediate results with more decimal places or leave $\pi$ in the expression, and round only the answer.

**Why area is converted with $100$.** If you make a length $k$ times larger, the area becomes $k^2$ times larger and the volume $k^3$ times larger. Because $1\,\mathrm{m} = 10\,\mathrm{dm}$, we have $1\,\mathrm{m^2} = 10^2\,\mathrm{dm^2}$ and $1\,\mathrm{m^3} = 10^3\,\mathrm{dm^3}$. The same reason explains why the volume of a cylinder becomes four times larger when you double the radius.

## Preveri se

? Hiring a ladder costs $8\,€$ per day plus a one-off $12\,€$ for delivery. Which table (days: price) fits?
- $1$: $8\,€$, $2$: $16\,€$, $3$: $24\,€$
~ The delivery is missing here. This would be direct proportion, but the price also has the initial amount $12\,€$.
+ $1$: $20\,€$, $2$: $28\,€$, $3$: $36\,€$
- $1$: $20\,€$, $2$: $40\,€$, $3$: $60\,€$
~ Here the delivery is paid every day. You pay for delivery once; each day adds only $8\,€$.
> The price is $c = 8x + 12$: each day adds $8\,€$, and the delivery $12\,€$ is always included.

? A cylindrical rainwater barrel has diameter $60\,\mathrm{cm}$ and height $90\,\mathrm{cm}$. Approximately how much water does it hold?
- approximately $25\,\mathrm{L}$
~ A conversion error: $1\,\mathrm{m^3}$ is $1000\,\mathrm{L}$, not $100\,\mathrm{L}$.
+ approximately $250\,\mathrm{L}$
- approximately $1000\,\mathrm{L}$
~ You took the diameter $0.6\,\mathrm{m}$ as the radius. The radius is $0.3\,\mathrm{m}$, so the volume is four times smaller.
> $V = \pi \cdot 0.3^2 \cdot 0.9 \approx 0.25\,\mathrm{m^3}$, which is approximately $250\,\mathrm{L}$.

? Why is $1\,\mathrm{m^3} = 1000\,\mathrm{L}$?
- Because $1\,\mathrm{m} = 1000\,\mathrm{mm}$.
~ A litre is not a millimetre. A litre is a cubic decimetre, $1\,\mathrm{L} = 1\,\mathrm{dm^3}$.
+ Because $1\,\mathrm{L} = 1\,\mathrm{dm^3}$, and $10 \cdot 10 \cdot 10 = 1000$ cubes with edge $1\,\mathrm{dm}$ fit into a cube with edge $1\,\mathrm{m}$.
- Because a metre has $10$ decimetres, a cubic metre has $10$ litres.
~ With volume you convert in three directions: length, width and height, so the factor is $10^3$.
> In each of the three directions there are $10$ decimetres, altogether $1000$ cubic decimetres, which is $1000$ litres.

? After a $25\,\%$ discount a drill costs $60\,€$. How much did it cost before?
- $75\,€$
~ Adding $25\,\%$ of $60\,€$ does not work, because the discount is calculated from the original, higher price.
+ $80\,€$
- $85\,€$
~ $25$ is a percentage, not euros. You have to add the amount of the discount, which you do not know yet.
> After the discount $75\,\%$ of the price remains: $0.75 \cdot x = 60$, so $x = 80\,€$. Check: $25\,\%$ of $80\,€$ is $20\,€$, $80 - 20 = 60$.

? A carpenter counted the bent screws in five boxes of $50$ screws each: $2$, $0$, $3$, $1$, $4$. Estimate the probability that a randomly chosen screw is bent.
- $0.2$
~ You divided the bent screws by $50$, as if there were only one box. The total number of screws is $5 \cdot 50 = 250$.
- $2$
~ This is the mean number of bent screws in a box. A probability cannot be greater than $1$.
+ $0.04$
- $0.96$
~ This is the probability that a screw is good, so the complementary event.
> There are $2 + 0 + 3 + 1 + 4 = 10$ bent screws out of $250$. The relative frequency $\dfrac{10}{250} = 0.04$ is an estimate of the probability.

:::simboli
c | hypotenuse (length of the ladder) | | | elsewhere c = 15x + 20 is the hire price in €
a | shorter side (distance of the ladder from the wall) | | | in S = a · b the length of the rectangle
b | shorter side (height reached by the ladder) | b = \sqrt{c^2 - a^2} | | in S = a · b the width of the rectangle
S | area of a rectangular surface | S = a \cdot b | |
r | radius of the column | r = \frac{d}{2} | |
d | diameter of the column | | |
V | volume of the cylinder (column) | V = \pi r^2 v | | first convert both lengths to the same unit
v | height of the column | | |
x | number of days of hire | | |
:::
