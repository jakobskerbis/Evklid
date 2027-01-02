---
izvirnik: 4156a3629f1c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the school kitchen there is a graph on the wall that tells you how much rice to cook for a given number of people. The point $(4, 320)$ is highlighted on it. Your classmate Tine says: “The point $(4, 320)$ and the point $(320, 4)$ are the same point. Both say the same thing: $4$ people and $320$ grams of rice.”

Is Tine right? The two numbers really are the same. By the end of the lesson you will be able to show why he is still wrong.

You come across graphs on packaging, in recipes and on the oven display. A single picture tells you how one quantity changes with another. If you know how to draw a graph, you can present your measurements so that others understand them in a few seconds.

## Razlaga

**1. Three points from the same numbers.** On paper we draw two number lines that intersect at right angles. The horizontal one is the **axis of abscissas** or the $x$-axis. The vertical one is the **axis of ordinates** or the $y$-axis. They intersect at the **origin** $O(0, 0)$. Together they form a **rectangular coordinate system**.

We describe the position of a point with a pair of numbers. Compare three points:

| point | horizontal move | vertical move |
|---|---|---|
| $A(3, 2)$ | 3 right | 2 up |
| $B(2, 3)$ | 2 right | 3 up |
| $C(-3, 2)$ | 3 left | 2 up |

All three are built from the numbers $2$ and $3$, and yet they lie in three different places. The pattern is clear: the first number always gives the horizontal move, the second the vertical move. A positive number means right or up, a negative one left or down.

The first number is called the **abscissa**, the second the **ordinate**. Because the order matters, $(x, y)$ is an **ordered pair**.

:::premisli
Where does a point with ordinate $0$ lie, for example $(5, 0)$? And where does a point with abscissa $0$ lie, for example $(0, -4)$? Make a prediction before you look.
---
The point $(5, 0)$ moves $5$ to the right and not at all up or down, so it lies on the $x$-axis. The point $(0, -4)$ does not move left or right, so it lies on the $y$-axis, $4$ units below the origin.
:::

The axes divide the plane into four **quadrants**. We count them anticlockwise, starting at the top right:

- quadrant I: $x > 0$ and $y > 0$ (top right),
- quadrant II: $x < 0$ and $y > 0$ (top left),
- quadrant III: $x < 0$ and $y < 0$ (bottom left),
- quadrant IV: $x > 0$ and $y < 0$ (bottom right).

A point on an axis does not lie in any quadrant.

In the simulation below, “Coordinate system and dependence of quantities”, choose the *Point* mode. Place the point at $(3, -2)$, then at $(-2, 3)$. Watch how the quadrant changes even though the two numbers are the same.

**2. From a table to a graph.** For one person we cook $80\,\mathrm{g}$ of rice.

| number of people | rice [g] |
|---|---|
| 1 | 80 |
| 2 | 160 |
| 3 | 240 |
| 4 | 320 |

We write each row as a point: $(1, 80)$, $(2, 160)$, $(3, 240)$, $(4, 320)$.

We choose the number of people ourselves. The amount of rice, however, is calculated from the number of people, so it depends on it. That is why the number of people is the **independent quantity** and we plot it on the $x$-axis. Rice is the **dependent quantity** and belongs on the $y$-axis.

Now we can answer Tine. The point $(320, 4)$ would mean “$320$ people and $4$ grams of rice”: a different point and a very hungry crowd.

Before we draw, we choose the **scale**: how much one division on each axis stands for. On the $x$-axis let one division be $1$ person, and on the $y$-axis $40\,\mathrm{g}$. On the same axis all divisions must be equally large. We label each axis with the name of the quantity and its unit.

When we plot the points, we notice another pattern: they all lie on a line through the origin. When we double the number of people, the rice doubles too. Two such quantities are **directly proportional**. The graph of direct proportion is always a straight line through the origin.

:::premisli
May we join the points for the rice with a line? What about points that show the temperature of water on the hob every minute?
---
For the rice, no. The number of people is a whole number; a point between $(2, 160)$ and $(3, 240)$ would mean, for example, $2.5$ people. For the water, yes: time passes continuously and the water has a temperature between two measurements as well, so we join the points with a line.
:::

**3. Not always a straight line.** We take a bag of vegetables out of the freezer and measure its temperature:

| time [min] | temperature [°C] |
|---|---|
| 0 | $-18$ |
| 10 | $-10$ |
| 20 | $-4$ |
| 30 | $0$ |

The first point lies on the $y$-axis below the origin, the next two in quadrant IV, the last one on the $x$-axis. In the first ten minutes the vegetables warm up by $8\,^\circ\mathrm{C}$, in the next ten by $6\,^\circ\mathrm{C}$, then by only $4\,^\circ\mathrm{C}$. So the points do not lie on a straight line. The graph is a curve that rises more and more slowly.

When the graph goes up from left to right, the dependent quantity **increases**. When it goes down, the quantity **decreases**. A horizontal graph means that the quantity does not change. A steeper graph means that the quantity changes more in the same time.

**4. Reading a graph.** From the given value on one axis we go perpendicular to that axis until we reach the graph. From there we go perpendicular to the other axis and read off the value. We take the scale into account: value = number of divisions $\cdot$ value of one division.

## Rešeni primeri

### Example 1: points in the plane (easier)

Draw the points $A(4, 1)$, $B(-2, 3)$, $C(-1, -4)$ and $D(0, -3)$ in a coordinate system. For each one, say which quadrant or which axis it lies in or on.

**Podatki:** $A(4, 1)$, $B(-2, 3)$, $C(-1, -4)$, $D(0, -3)$
**Iščemo:** the position of each point (quadrant or axis)

:::formula
$T(x, y)$: first $x$ (horizontal), then $y$ (vertical). Signs $(+,+)$: quadrant I, $(-,+)$: quadrant II, $(-,-)$: quadrant III, $(+,-)$: quadrant IV. If a coordinate is $0$, the point lies on an axis.
:::

**Rešitev:**

1. $A(4, 1)$: $4$ right, $1$ up. Both coordinates are positive, so $A$ is in quadrant I.
2. $B(-2, 3)$: $2$ left, $3$ up. The signs $(-,+)$ mean quadrant II.
3. $C(-1, -4)$: $1$ left, $4$ down. Both are negative, so $C$ is in quadrant III.
4. $D(0, -3)$: there is no horizontal move, because $x = 0$. The point lies on the $y$-axis, $3$ units below the origin.
5. Answer: $A$ is in quadrant I, $B$ in quadrant II, $C$ in quadrant III, and $D$ is on the $y$-axis.

### Example 2: milk for pancakes

For pancake batter we add $150\,\mathrm{ml}$ of milk for each egg. Make a table for $1$ to $4$ eggs and draw the graph. On the $y$-axis your notebook has room for $15$ squares. Read from the graph how much milk you need for $5$ eggs.

**Podatki:** $150\,\mathrm{ml}$ of milk per egg, $1$ to $4$ eggs, $15$ squares on the $y$-axis, the question is about $5$ eggs
**Iščemo:** the table, the scale, the graph and the amount of milk for $5$ eggs

:::formula
milk $=$ $150\,\mathrm{ml} \cdot$ number of eggs

scale: value of one square $=$ largest value $:$ number of squares
:::

**Rešitev:**

1. Table: $1 \to 150$, $2 \to 300$, $3 \to 450$, $4 \to 600$ (ml), because each egg adds $150\,\mathrm{ml}$. For $4$ eggs: $150 \cdot 4 = 600$.
2. The milk depends on the number of eggs, so we plot the eggs on the $x$-axis and the milk on the $y$-axis.
3. The graph should reach $5$ eggs, that is $150 \cdot 5 = 750$ ml. Scale: $750 : 15 = 50$, so let one square on the $y$-axis be $50\,\mathrm{ml}$.
4. The point $(1, 150)$ is $1$ division to the right and $150 : 50 = 3$ squares high. The point $(4, 600)$ is $600 : 50 = 12$ squares high.
5. We do not join the points, because we do not split eggs, but they do lie on a line through the origin. Each egg adds $3$ squares of height, so the point for $5$ eggs is $12 + 3 = 15$ squares high, $15 \cdot 50 = 750$ ml.
6. Answer: for $5$ eggs we need $750\,\mathrm{ml}$ of milk.

### Example 3: water on the hob (harder)

We pour water at a temperature of $20\,^\circ\mathrm{C}$ into a pot and turn on the hob. Up to minute $10$ the temperature graph is a straight line from the point $(0, 20)$ to the point $(10, 100)$, then it is horizontal. At which minute is the water at $60\,^\circ\mathrm{C}$? What is the temperature at minute $12$?

**Podatki:** start $(0, 20)$, point $(10, 100)$, a straight line between them, a horizontal graph after minute $10$
**Iščemo:** the time $t$ when the temperature is $60\,^\circ\mathrm{C}$, and the temperature at minute $12$

:::formula
On a straight line the temperature changes by the same amount every minute:

change per minute $=$ change in temperature $:$ change in time
:::

**Rešitev:**

1. From minute $0$ to minute $10$ the water warms up by $100 - 20 = 80$ degrees.
2. Because the graph is a straight line, the heating is uniform: $80 : 10 = 8$ degrees per minute.
3. To reach $60\,^\circ\mathrm{C}$ it must warm up by $60 - 20 = 40$ degrees. This takes $40 : 8 = 5$ minutes.
4. On the graph we check this the opposite way round from usual: from $60$ on the $y$-axis we go horizontally to the line, then vertically down to the $x$-axis, and arrive at $5$.
5. After minute $10$ the graph is horizontal, the temperature no longer changes. The water is boiling, so at minute $12$ it is still at $100\,^\circ\mathrm{C}$.
6. Answer: the water is at $60\,^\circ\mathrm{C}$ after $5$ minutes, and at minute $12$ it is at $100\,^\circ\mathrm{C}$.

### Example 4: your turn – a pot of soup

There are $3\,\mathrm{l}$ of soup in a pot. We fill plates with a ladle, and $0.25\,\mathrm{l}$ goes into each one. Draw a graph: the number of plates on the $x$-axis, the soup left in the pot on the $y$-axis. Where does the graph reach the $x$-axis?

**Podatki:** initially $3\,\mathrm{l}$ of soup, $0.25\,\mathrm{l}$ per plate
**Iščemo:** the number of plates when the pot is empty (the intersection of the graph with the $x$-axis)

:::formula
remainder $=$ $3\,\mathrm{l} - 0.25\,\mathrm{l} \cdot$ number of plates
:::

**Rešitev:**

1. Table: $0$ plates $\to 3\,\mathrm{l}$; $4$ plates $\to 3 - 4 \cdot 0.25 = 2$ (l); $8$ plates $\to 3 - 8 \cdot 0.25 = 1$ (l).
2. The points $(0, 3)$, $(4, 2)$ and $(8, 1)$ lie on a **decreasing** line: for every $4$ plates there is $1\,\mathrm{l}$ less.
3. Continue the pattern yourself and find the point on the $x$-axis.

:::premisli
At how many plates does the graph reach the $x$-axis? Write down this point.
---
At $12$ plates: for every $4$ plates $1\,\mathrm{l}$ less, so from $(8, 1)$ another $4$ plates to $(12, 0)$. Calculation: $3 : 0.25 = 12$. The point is $(12, 0)$, the pot is empty after $12$ plates.
:::

## Pogoste napake

- **Swapping the order of the coordinates.** A pupil thinks: “The numbers are the same, so it doesn't matter.” That is how Tine reasoned. But the points $(2, 5)$ and $(5, 2)$ lie in different places. Fix: the first number is always $x$ (horizontal), the second $y$ (vertical). The independent quantity belongs on the $x$-axis.
- **Uneven divisions.** You write $0$, $100$, $200$, $400$ on the axis at equal spacings, because these are the numbers from the table. The graph bends, although it should be a straight line. Fix: every division on the same axis stands for the same value.
- **Counting squares instead of the value.** The point is $7$ squares high and a pupil reads off “$7$ grams”. With a scale of $50\,\mathrm{g}$ per square this is $7 \cdot 50 = 350$ grams. Fix: always multiply by the value of one division.
- **Joining points wrongly.** A pupil joins the points for the number of people and reads the value for $2.5$ people. Or does not join the points for temperature, which the water has at every moment. Fix: ask yourself whether an in-between value on the $x$-axis has a meaning.

## Povzetek

- Rectangular coordinate system: the $x$-axis (abscissas, horizontal), the $y$-axis (ordinates, vertical), the origin $O(0, 0)$.
- A point $T(x, y)$ is an ordered pair: first the abscissa, then the ordinate. $(2, 5) \ne (5, 2)$.
- Quadrants by signs: I $(+,+)$, II $(-,+)$, III $(-,-)$, IV $(+,-)$. A point with one coordinate equal to $0$ lies on an axis.
- The independent quantity goes on the $x$-axis, the dependent one on the $y$-axis. Scale: equal divisions, axes labelled with name and unit.
- We join the points only when in-between values have a meaning (time, temperature), not when counting (people, eggs).
- The graph of an increasing quantity goes up, of a decreasing one down, of a constant one horizontally. Two directly proportional quantities give a straight line through the origin.

## Drugače: Korak za korakom s številkami

A recipe: for $10$ biscuits we need $120\,\mathrm{g}$ of flour. We draw the graph for $10$, $20$ and $30$ biscuits in six steps.

1. **Table.** $10 \to 120$, $20 \to 240$, $30 \to 360$ (grams of flour).
2. **Axes.** The flour depends on the number of biscuits: biscuits on the $x$-axis, flour on the $y$-axis.
3. **Scale on the $x$-axis.** One square $= 10$ biscuits. To reach $30$ biscuits we need $3$ squares.
4. **Scale on the $y$-axis.** The largest value is $360$. If one square is $40\,\mathrm{g}$, we need $360 : 40 = 9$ squares. That works out nicely.
5. **Plotting.** The point $(20, 240)$: $2$ squares right, $240 : 40 = 6$ squares up. The same for the other two.
6. **Checking.** The points lie on a line through the origin, because twice as many biscuits take twice as much flour. Label the axes: “number of biscuits”, “flour [g]”.

## Drugače: Kot zgodba

Sunday lunch. Mum turns on the oven, which is at $20\,^\circ\mathrm{C}$. The temperature graph tells a story in three chapters.

**Chapter one: heating.** From minute $0$ to minute $15$ the graph climbs to $180\,^\circ\mathrm{C}$. The oven is warming up, the temperature is increasing.

**Chapter two: roasting.** From minute $15$ to minute $60$ the graph is horizontal at $180\,^\circ\mathrm{C}$. The chicken is roasting.

**Chapter three: the end.** At minute $60$ Mum turns the oven off and opens the door. The graph starts to fall, steeply at first, then more and more gently, because a hot oven cools faster than one that is almost cold.

The time of the story runs along the $x$-axis, and on the $y$-axis lives the heroine, temperature. A climb means increasing, a horizontal part means standing still, a descent means decreasing.

## Preveri se

? Which statement about the point $T(-3, 2)$ is correct?
- It lies in quadrant III, because it has a negative coordinate.
~ For quadrant III both coordinates must be negative. Here the ordinate $2$ is positive.
+ It lies in quadrant II, $3$ units to the left of the $y$-axis and $2$ units above the $x$-axis.
- It is the same point as $(2, -3)$.
~ The order in an ordered pair matters. The point $(2, -3)$ lies at the bottom right, in quadrant IV.
- It lies $3$ units above the $x$-axis.
~ The first number gives the horizontal move, not the vertical one. It is $2$ units above the $x$-axis.
> The abscissa $-3$ means $3$ units left, the ordinate $2$ means $2$ units up. The signs $(-,+)$ mean quadrant II.

? On a graph of sugar consumption, one square on the $y$-axis is $50\,\mathrm{g}$. A point lies $7$ squares above the $x$-axis. How much sugar does it stand for?
- $7\,\mathrm{g}$
~ The counted squares are not yet the value. Each square stands for $50\,\mathrm{g}$.
- $57\,\mathrm{g}$
~ The number of squares and the value of a square have been added. They need to be multiplied.
+ $350\,\mathrm{g}$
- $50\,\mathrm{g}$
~ This is the value of just one square, but the point is $7$ of them away.
> Value $=$ number of squares $\cdot$ value of a square $= 7 \cdot 50\,\mathrm{g} = 350\,\mathrm{g}$.

? Maja drew a graph of the flour for biscuits. On the $y$-axis she wrote $0$, $100$, $200$, $400$, $800$ at equal spacings. She found that the points do not lie on a straight line. Where is the mistake?
- The flour should be on the $x$-axis.
~ The flour depends on the number of biscuits, so it correctly belongs on the $y$-axis.
- She should not have joined the points.
~ Joining the points does not change their position.
+ The divisions are not uniform: the same spacing stands once for $100\,\mathrm{g}$, another time for $200\,\mathrm{g}$ or $400\,\mathrm{g}$.
- There is no mistake; flour and biscuits are simply not directly proportional.
~ In a recipe they are directly proportional: twice as many biscuits, twice as much flour. The curve is the result of a wrong scale.
> On the same axis every division must stand for the same value. With a uniform scale the points would lie on a line through the origin.

? In $10$ minutes tea A cools from $90\,^\circ\mathrm{C}$ to $50\,^\circ\mathrm{C}$, and tea B in the same time from $90\,^\circ\mathrm{C}$ to $70\,^\circ\mathrm{C}$. What is true of their graphs ($x$-axis: time, $y$-axis: temperature)?
- Graph B falls more steeply, because tea B is warmer at the end.
~ Steepness tells you how fast the temperature changes, not how high the graph ends.
- The graphs are equally steep, because both start at $90\,^\circ\mathrm{C}$.
~ An equal start only means the same starting point. Steepness depends on the change.
+ Graph A falls more steeply, because in the same time tea A cools by $40\,^\circ\mathrm{C}$ and B by only $20\,^\circ\mathrm{C}$.
- Graph A increases, because A changes more.
~ The temperature of both teas goes down, so both graphs decrease.
> A larger change in the same time means a steeper graph. Both decrease, because the temperature is falling.

? The oven display shows a temperature graph. From minute $15$ to minute $40$ there is a horizontal line at $180\,^\circ\mathrm{C}$. What does this mean?
- The oven was switched off.
~ An oven that is switched off would cool down and the graph would fall.
- The oven was heating up uniformly the whole time.
~ During heating the temperature would increase and the graph would go up.
- The temperature was $0\,^\circ\mathrm{C}$ at that time.
~ The horizontal line lies at height $180$, not on the $x$-axis. Horizontal means constant, not zero.
+ The temperature was constant the whole time, $180\,^\circ\mathrm{C}$.
> A horizontal graph means that the dependent quantity does not change. The temperature stayed at $180\,^\circ\mathrm{C}$ for $25$ minutes.

:::simboli
T | point in a coordinate system | | | T(x, y): first x, then y
x | abscissa (first coordinate) | | | the x-axis is horizontal
y | ordinate (second coordinate) | | | the y-axis is vertical
:::
