---
izvirnik: aa2d791ba7d3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a technology day a class made $24$ bird boxes: $12$ from spruce, $6$ from beech, $4$ from poplar and $2$ from oak. For an exhibition Neža would like to draw a pie chart that shows at a glance which wood most of the boxes were made from.

Her classmate Matic advises her: “Spruce is half of all the boxes, that is $50\,\%$. So draw a sector with an angle of $50^\circ$.”

Neža listens. For beech she draws $25^\circ$, and even less for poplar and oak. When she finishes, the sectors cover less than a third of the circle and the rest is empty. Where did Matic go wrong?

You meet pie charts in newspapers, in reports on how money was spent on a building project, on electricity bills. When you know how to read one, you quickly see what part of the whole belongs to each group. When you know how to draw one, you can show your own data to others.

## Razlaga

**The full circle is the whole group.** A pie chart is a circle divided into **sectors**. A sector is the part of a circle between two radii, like a slice of cake. Each sector represents one group of data. The full circle represents all the data together.

The size of a sector is determined by its **central angle**: the angle between the radii that bound the sector, with its vertex at the centre of the circle. The full turn around the centre measures $360^\circ$.

**A few examples.** See how large the sector is for a familiar part of the whole:

| part of the whole | as a percentage | central angle |
|---|---|---|
| $\frac{1}{2}$ | $50\,\%$ | $180^\circ$ |
| $\frac{1}{4}$ | $25\,\%$ | $90^\circ$ |
| $\frac{1}{8}$ | $12.5\,\%$ | $45^\circ$ |
| $\frac{1}{10}$ | $10\,\%$ | $36^\circ$ |

Half of the circle is a straight angle, a quarter is a right angle. For an eighth you halve the right angle.

:::premisli
What is the central angle of the sector for a third of the data? Predict it from the table before you look.
---
$120^\circ$. You divide the full circle into three equal parts: $360^\circ : 3 = 120^\circ$. In every row of the table the angle equals the part of the whole multiplied by $360^\circ$.
:::

**The rule.** The same holds in every row: you get the angle by multiplying the part of the whole by $360^\circ$. The part of the whole is a fraction: the number of data in the group divided by the number of all data.

$$\text{angle} = \frac{\text{number in group}}{\text{total number}} \cdot 360^\circ$$

Since the full circle is $100\,\%$ and at the same time $360^\circ$, $1\,\%$ equals $360^\circ : 100 = 3.6^\circ$. So for percentages: $\text{angle} = \text{percentage} \cdot 3.6^\circ$.

Now you can see where Matic went wrong. Spruce has $50\,\%$, but its sector measures $50 \cdot 3.6^\circ = 180^\circ$, not $50^\circ$. A percentage and a degree are not the same unit.

**Reading the chart** is the same calculation in the opposite direction. From the angle you get the part of the whole, and from the part of the whole you get the number:

$$\text{number in group} = \frac{\text{angle}}{360^\circ} \cdot \text{total number}$$

**Drawing step by step.** First calculate the angles for all the groups and check that their sum is $360^\circ$. Draw a circle with compasses and one radius in it, for example straight up. From this radius measure the first angle with a protractor and draw the second radius. You measure the next angle from the **new** radius, not from the starting one. Continue like this around the circle. Label each sector with the name of the group and with the number or percentage, not just with a colour.

In the simulation below (Pie chart) choose “Pie”. Then use the $+$ button to increase the number of votes for pear from $2$ to $8$. Watch the sector for apple: it still has $7$ votes, but the angle decreases from $105^\circ$ to $84^\circ$.

:::premisli
Why did the sector for apple get smaller, even though apple still has $7$ votes?
---
Because the total number of votes increased, from $24$ to $30$. Apple now has a smaller part of the whole: $\frac{7}{30}$ instead of $\frac{7}{24}$. A pie chart shows the share, not the number itself.
:::

## Rešeni primeri

### Example 1: drawing from numbers

Draw a pie chart for Neža's bird boxes: $12$ from spruce, $6$ from beech, $4$ from poplar and $2$ from oak.

**Podatki:** spruce $12$, beech $6$, poplar $4$, oak $2$ boxes
**Iščemo:** the central angles of the sectors and the chart

:::formula
$\text{angle} = \dfrac{\text{number in group}}{\text{total number}} \cdot 360^\circ$
:::

**Rešitev:**

1. The total number of boxes is $12 + 6 + 4 + 2 = 24$. This is the whole, and the full circle belongs to it.
2. Spruce: $\dfrac{12}{24} \cdot 360^\circ = 180^\circ$, because this is a half.
3. Beech: $\dfrac{6}{24} \cdot 360^\circ = 90^\circ$, because this is a quarter.
4. Poplar: $\dfrac{4}{24} \cdot 360^\circ = 60^\circ$.
5. Oak: $\dfrac{2}{24} \cdot 360^\circ = 30^\circ$.
6. Check: $180^\circ + 90^\circ + 60^\circ + 30^\circ = 360^\circ$, the whole circle is divided up.
7. Draw a circle and a radius straight up. From it measure $180^\circ$ (spruce), from the new radius $90^\circ$ (beech), then $60^\circ$ (poplar). What is left is oak, and it must measure $30^\circ$.
8. Answer: the sectors measure $180^\circ$, $90^\circ$, $60^\circ$ and $30^\circ$; label each one with the name of the wood and the number of boxes.

### Example 2: drawing from percentages

A family is building a garage. They spend $45\,\%$ of the money on materials, $35\,\%$ on labour, and $20\,\%$ on permits and plans. What are the angles of the sectors?

**Podatki:** materials $45\,\%$, labour $35\,\%$, permits $20\,\%$
**Iščemo:** the central angles of the three sectors

:::formula
$\text{angle} = \text{percentage} \cdot 3.6^\circ$ (because $100\,\%$ corresponds to the angle $360^\circ$)
:::

**Rešitev:**

1. We check that all the costs are included: $45 + 35 + 20 = 100$, so $100\,\%$.
2. Materials: $45 \cdot 3.6^\circ = 162^\circ$.
3. Labour: $35 \cdot 3.6^\circ = 126^\circ$.
4. Permits: $20 \cdot 3.6^\circ = 72^\circ$.
5. Check: $162^\circ + 126^\circ + 72^\circ = 360^\circ$.
6. Answer: the sectors measure $162^\circ$, $126^\circ$ and $72^\circ$. Materials have the largest sector, but less than half of the circle.

### Example 3: from one sector to the whole

A carpenter made a wooden wardrobe. On the pie chart of the costs the sector for fittings (hinges and handles) measures $48^\circ$. He paid $64\,€$ for the fittings. How much did the whole job cost? How much did the wood cost if its sector measures $225^\circ$?

**Podatki:** fittings $48^\circ$ and $64\,€$, wood $225^\circ$
**Iščemo:** the total cost and the cost of the wood

:::formula
$\text{whole} = \text{amount} \cdot \dfrac{360^\circ}{\text{angle}}$, then $\text{amount} = \dfrac{\text{angle}}{360^\circ} \cdot \text{whole}$
:::

**Rešitev:**

1. The full circle is $\dfrac{360^\circ}{48^\circ} = 7.5$ times as large as the sector for fittings, so the whole is also $7.5$ times as large.
2. The whole: $64 \cdot 7.5 = 480$, so $480\,€$.
3. Wood takes up $\dfrac{225^\circ}{360^\circ}$ of the circle.
4. Wood: $\dfrac{225}{360} \cdot 480 = 300$, so $300\,€$.
5. Check: $\dfrac{48}{360} \cdot 480 = 64$, which agrees with the given amount.
6. Answer: the job cost $480\,€$, of which the wood was $300\,€$.

### Example 4: your turn

A painter used $20$ litres of paint when renovating a house. On the pie chart of the paint used, the sectors measure: walls $216^\circ$, ceiling $108^\circ$, doors $36^\circ$. How many litres went on the walls and what percentage of the paint went on the ceiling?

**Podatki:** total $20\,\ell$; walls $216^\circ$, ceiling $108^\circ$, doors $36^\circ$
**Iščemo:** litres for the walls, percentage for the ceiling

:::formula
$\text{quantity} = \dfrac{\text{angle}}{360^\circ} \cdot \text{whole}$, $\text{percentage} = \dfrac{\text{angle}}{3.6^\circ}$
:::

**Rešitev:**

1. Check of the angles: $216^\circ + 108^\circ + 36^\circ = 360^\circ$, the chart is complete.
2. The doors for comparison: $\dfrac{36}{360} \cdot 20 = 2$, so $2\,\ell$.
3. Work out the walls and the ceiling too, then check:

:::premisli
How many litres for the walls and what percentage for the ceiling?
---
Walls: $\dfrac{216}{360} \cdot 20 = 12$, so $12\,\ell$. Ceiling: $108 : 3.6 = 30$, so $30\,\%$ (that is $6\,\ell$). Check: $12 + 6 + 2 = 20$ litres.
:::

## Pogoste napake

- **The percentage straight into degrees.** “$25\,\%$ is $25^\circ$.” This is how Matic was thinking. The full circle has $360^\circ$, not $100^\circ$, so all the sectors together would cover only a little over a quarter of the circle. Correct: $25 \cdot 3.6^\circ = 90^\circ$.
- **The number straight into degrees.** “$12$ boxes, so $12^\circ$.” The angle is not the number of data but their part of the whole multiplied by $360^\circ$. Correct: $\dfrac{12}{24} \cdot 360^\circ = 180^\circ$.
- **Every angle from the starting radius.** If you measure all the angles from the same radius, the sectors overlap and the last part of the circle stays empty. Measure each new angle from the radius you have just drawn.
- **The sum is not $360^\circ$.** A forgotten group or a wrong calculation shows up when you add the angles. With rounding, a difference of a degree or two is allowed: for $1$, $3$ and $3$ out of $7$ boards you get $51^\circ$, $154^\circ$ and $154^\circ$, altogether $359^\circ$. In that case adjust one of the largest sectors by $1^\circ$.
- **Equal sector, equal number.** Two pie charts with an equally large sector do not mean an equal number if the wholes are different. A quarter of $24$ is $6$, a quarter of $32$ is $8$.

## Povzetek

- A pie chart is a circle divided into sectors; the full circle ($360^\circ$) is all the data.
- Drawing: $\text{angle} = \dfrac{\text{number in group}}{\text{total number}} \cdot 360^\circ$; from percentages $\text{angle} = \text{percentage} \cdot 3.6^\circ$.
- Reading: $\text{number} = \dfrac{\text{angle}}{360^\circ} \cdot \text{whole}$; from one known sector you get the whole.
- The angles add up to $360^\circ$ (approximately, when rounding).
- When drawing, measure each angle from the previous radius; label the sectors with a name and a number, not just with a colour.
- The chart shows shares; you do not compare two charts with different wholes by the size of their sectors.

## Drugače: Korak za korakom s številkami

At a craft fair a woodcarver sold $50$ items: $20$ bowls, $15$ spoons, $10$ small boards and $5$ small chests.

1. **Add everything.** $20 + 15 + 10 + 5 = 50$.
2. **For each group write the part of the whole.** Bowls $\frac{20}{50}$, spoons $\frac{15}{50}$, boards $\frac{10}{50}$, chests $\frac{5}{50}$.
3. **Multiply by $360^\circ$.**

| item | number | share | angle |
|---|---|---|---|
| bowls | $20$ | $40\,\%$ | $144^\circ$ |
| spoons | $15$ | $30\,\%$ | $108^\circ$ |
| boards | $10$ | $20\,\%$ | $72^\circ$ |
| chests | $5$ | $10\,\%$ | $36^\circ$ |

4. **Check the sum.** $144^\circ + 108^\circ + 72^\circ + 36^\circ = 360^\circ$.
5. **Draw.** A circle, a radius straight up, then in turn $144^\circ$, $108^\circ$, $72^\circ$, each time from the new radius. The last sector ($36^\circ$) is left over by itself.
6. **Label.** In each sector write the name of the item and the number or percentage.

## Drugače: Kot zgodba

The carpenter Ivo is making a round table with a pattern of three kinds of wood. In his workshop he has $12$ equal small boards: $6$ of walnut, $4$ of maple and $2$ of cherry. He wants to use them all, and the table top must be complete, with no holes.

Ivo thinks: “If each board is an equal piece of the table top, I cut the circle into $12$ equal wedges. The full circle is $360^\circ$, so one wedge is $360^\circ : 12 = 30^\circ$.”

Then he puts the wedges together by type of wood. The walnut ones take up $6 \cdot 30^\circ = 180^\circ$, half of the table. The maple ones $4 \cdot 30^\circ = 120^\circ$, a third. The two cherry wedges together $60^\circ$, a sixth.

When guests look at the table, they see at once which wood there is most of. This is a pie chart made of wood: every item of data gets an equally large piece, and pieces of the same kind lie together.

## Preveri se

? Which statement about a pie chart is true?
- The sector for $10\,\%$ of the data has a central angle of $10^\circ$.
~ A percentage is not a degree. The full circle is $360^\circ$, so $10\,\%$ corresponds to the angle $36^\circ$.
+ The central angles of all the sectors together measure $360^\circ$.
- The central angle of a sector equals the number of data in the group.
~ The angle depends on the part of the whole, not on the number itself. $5$ out of $10$ is half of the circle, but $5$ out of $100$ is a small sector.
- The larger the circle, the more data it shows.
~ You choose the radius yourself so that the chart is clear. The data are carried by the angles, not by the size of the circle.
> The full circle represents all the data, and around the centre there are $360^\circ$. So the angles of all the sectors add up to $360^\circ$.

? In a school workshop there are $40$ tools, of which $14$ are screwdrivers. What is the central angle of the sector for screwdrivers?
- $14^\circ$
~ This is the number of tools, not the angle. First calculate the part of the whole: $\frac{14}{40}$.
- $35^\circ$
~ This is the percentage ($35\,\%$) written as degrees. Multiply the percentage by $3.6^\circ$.
+ $126^\circ$
- $50.4^\circ$
~ Here you treated the number $14$ as a percentage ($14 \cdot 3.6$). Screwdrivers are $35\,\%$ of the tools, not $14\,\%$.
> $\dfrac{14}{40} \cdot 360^\circ = 126^\circ$ or, since this is $35\,\%$ of the tools, $35 \cdot 3.6^\circ = 126^\circ$.

? Maja is drawing a chart of $36$ boards, of which $9$ are pine. She writes: “The part of the whole is $\frac{9}{36}$. The angle is $\frac{9}{36} \cdot 100 = 25^\circ$.” Where is the mistake?
- The fraction should be $\frac{36}{9}$.
~ The part of the whole is the group divided by the whole: $\frac{9}{36}$ is correct.
+ She should have multiplied the part of the whole by $360^\circ$, not by $100$.
- There is no mistake, $25^\circ$ is correct.
~ $25$ is the percentage of pine boards. The angle for them is $25 \cdot 3.6^\circ = 90^\circ$.
> $\frac{9}{36}$ is a quarter. A quarter of the circle is $\frac{1}{4} \cdot 360^\circ = 90^\circ$, a right angle.

? The pie charts for class 7.a ($24$ pupils) and class 7.b ($32$ pupils) both have a sector “woodcarving” with an angle of $90^\circ$. What is true?
- The same number of pupils chose woodcarving in both classes.
~ An equal angle means an equal share, not an equal number. The wholes are different.
- More pupils chose woodcarving in 7.a.
~ In both it is a quarter of the class. A quarter of a smaller class is fewer pupils, not more.
+ In 7.b, $2$ more pupils chose woodcarving than in 7.a.
> $90^\circ$ is a quarter of the circle. A quarter of $24$ is $6$, a quarter of $32$ is $8$, and the difference is $2$.

? A builder spent $2400\,€$ on a renovation. On the pie chart the sector for cement measures $60^\circ$. How much did the cement cost?
- $40\,€$
~ This is $2400 : 60$. The angle is not the number of parts you divide the money into; the share is $\frac{60}{360}$.
- $1440\,€$
~ You get this if you read $60^\circ$ as $60\,\%$. First divide the degrees by $360$.
+ $400\,€$
> $\dfrac{60^\circ}{360^\circ} = \dfrac{1}{6}$, so the cement cost $\dfrac{1}{6} \cdot 2400\,€ = 400\,€$.

:::simboli
\text{angle} | central angle of the sector | \text{angle} = \dfrac{\text{number in group}}{\text{total number}} \cdot 360^\circ | ^\circ | the full circle is $360^\circ$
\text{number in group} | how many data are in one group | \text{number in group} = \dfrac{\text{angle}}{360^\circ} \cdot \text{total number} |
\text{total number} | the number of all data (the whole) | | | the sum of all groups
\text{percentage} | the group's share as a percentage | \text{percentage} = \dfrac{\text{angle}}{3{,}6^\circ} | \% | $1\,\%$ of the whole is $3.6^\circ$
\text{whole} | the total amount or quantity shown by the circle | \text{whole} = \text{amount} \cdot \dfrac{360^\circ}{\text{angle}} | | corresponds to $360^\circ$
\text{amount}, \text{quantity} | the part of the whole shown by one sector | \text{amount} = \dfrac{\text{angle}}{360^\circ} \cdot \text{whole} |
:::
