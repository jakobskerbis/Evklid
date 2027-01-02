---
izvirnik: 2f80bb809cf1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Two kitchen puzzles. Try to solve them before you read on.

**Puzzle 1.** You shape dough into loaves of $300\,\mathrm{g}$ each. What is left over you keep for the next baking. How many loaves do you get from $899\,\mathrm{g}$ of dough? And how many from $900\,\mathrm{g}$? One gram more, a whole loaf more. Would the graph of the number of loaves against the mass of the dough be a straight line?

(Higher Level) **Puzzle 2.** In a narrow kitchen everything stands along one worktop. The fridge is $2\,\mathrm{m}$ to the left of the sink, the cooker $1\,\mathrm{m}$ to the right of it. Where do you put the chopping board so that the sum of the distances from the board to the fridge and from the board to the cooker is as small as possible? Is there only one best place?

The first puzzle leads to **step functions**, which are also used to calculate parking fees and postage. The second leads to functions with several absolute values.

## Razlaga

**1. Old and new: a line versus steps.** The price of flour is directly proportional to its mass. Twice as much flour costs twice as much, and the graph is an unbroken straight line. The number of loaves behaves differently. It stays the same for a long time, then suddenly jumps by $1$:

| mass of dough $m$ in g | loaves $n$ |
|---|---|
| $0 \le m < 300$ | $0$ |
| $300 \le m < 600$ | $1$ |
| $600 \le m < 900$ | $2$ |
| $900 \le m < 1200$ | $3$ |

A function that is constant on successive intervals and jumps between them is a **step function**. Its graph consists of horizontal line segments, the steps.

**2. A filled dot or an empty circle.** From exactly $300\,\mathrm{g}$ of dough you get one loaf. The point $(300, 1)$ is on the graph, so we draw it as a **filled dot**. The lower step ($n = 0$) reaches as far as $300$, but the point $(300, 0)$ is not on the graph. We mark such an end with an **empty circle**: the step goes up to there, but does not contain the point itself.

:::risba graf
opis: The graph of the number of loaves n against the mass of the dough m from 0 to 1200 g. Four horizontal steps: n = 0 for m from 0 to 300 g, n = 1 from 300 to 600 g, n = 2 from 600 to 900 g, n = 3 from 900 to 1200 g. At the left end of each step there is a filled dot, at the right end an empty circle.
x: 0 .. 12 | 3 | m (g)
y: -0,5 .. 4 | 1 | n
oznake: ne
oznakax: 3 | 300
oznakax: 6 | 600
oznakax: 9 | 900
oznakax: 12 | 1200
oznakay: 1 | 1
oznakay: 2 | 2
oznakay: 3 | 3
črta: 0; 0 -> 3; 0 | modra debelo
črta: 3; 1 -> 6; 1 | modra debelo
črta: 6; 2 -> 9; 2 | modra debelo
črta: 9; 3 -> 12; 3 | modra debelo
krog: 3; 0 | 0,19 | modra ozadje
krog: 6; 1 | 0,19 | modra ozadje
krog: 9; 2 | 0,19 | modra ozadje
točka: 0; 0
točka: 3; 1
točka: 6; 2
točka: 9; 3
podnapis: Number of 300 g loaves from m grams of dough
:::

:::premisli
Why must the dots at $m = 600\,\mathrm{g}$ not both be filled, on the step $n = 1$ and on the step $n = 2$?
---
Then the mass $600\,\mathrm{g}$ would have two values, $1$ and $2$. But a function assigns exactly one value to every $m$. From $600\,\mathrm{g}$ you get exactly $2$ loaves, so the filled dot is on the upper step and the empty circle on the lower one.
:::

**3. The integer part of a number.** There are as many loaves as the number of whole times $300$ goes into $m$. We have a special function for this. The **integer part** (floor) of a number $x$, written $\lfloor x \rfloor$, is the largest integer that is not greater than $x$. Examples: $\lfloor 2.7 \rfloor = 2$, $\lfloor 5 \rfloor = 5$, $\lfloor -2.7 \rfloor = -3$. With a negative number you must not simply cut off the decimals: $-2$ is greater than $-2.7$, so it does not qualify. So for the loaves we have

$$n = \left\lfloor \frac{m}{300} \right\rfloor$$

and from $899\,\mathrm{g}$ you get $\lfloor 2.99\ldots \rfloor = 2$ loaves, but from $900\,\mathrm{g}$ you get $3$.

The graph of $y = \lfloor x \rfloor$ has steps that are $1$ unit wide and equally high. Compare it with the line $y = x$:

:::risba graf
opis: The graph of the integer part function for x from −2 to 3 and the dashed line y = x. The steps are 1 wide and 1 high: y = −2 for x from −2 to −1, y = −1 from −1 to 0, y = 0 from 0 to 1, y = 1 from 1 to 2, y = 2 from 2 to 3. The filled dot is at the left end of each step, the empty circle at the right end. The steps lie below the line y = x and touch it at the integers.
x: -2,5 .. 3,5 | 1
y: -2,5 .. 3,5 | 1
enako: da
f: x | siva črtkano
črta: -2; -2 -> -1; -2 | modra debelo
črta: -1; -1 -> 0; -1 | modra debelo
črta: 0; 0 -> 1; 0 | modra debelo
črta: 1; 1 -> 2; 1 | modra debelo
črta: 2; 2 -> 3; 2 | modra debelo
krog: -1; -2 | 0,1 | modra ozadje
krog: 0; -1 | 0,1 | modra ozadje
krog: 1; 0 | 0,1 | modra ozadje
krog: 2; 1 | 0,1 | modra ozadje
krog: 3; 2 | 0,1 | modra ozadje
točka: -2; -2
točka: -1; -1
točka: 0; 0
točka: 1; 1
točka: 2; 2
napis: 2,6; 3,2 | y = x | levo | siva
podnapis: Integer part: filled dot on the left, empty circle on the right
:::

The line rises steadily, the integer part jumps. The filled dots lie on the line, everything else lies below it, but by less than $1$: $\lfloor x \rfloor \le x < \lfloor x \rfloor + 1$.

**4. Tariffs: the filled dot on the right.** A parking fee “for every hour or part of an hour” or postage “up to $50\,\mathrm{g}$” works the opposite way from the integer part. For exactly $1$ hour you pay for one hour, but for $1$ hour and $1$ second you already pay for two. So the filled dot is at the right endpoint of the step. You read off a value by finding the step above $x$ and reading its height.

**5. Absolute value case by case (Higher Level).** You already know the graph of $y = a|x - p| + q$: it is a shifted and stretched “V”. The function $f(x) = |x - 1| + |x + 2|$, however, is the sum of two absolute values and is not a shift of the graph of $y = |x|$. We draw it case by case. The starting point is the definition:

$$|a| = a, \quad \text{if } a \ge 0$$

$$|a| = -a, \quad \text{if } a < 0$$

The expression $|x - 1|$ changes its form at $x = 1$, where $x - 1 = 0$. The expression $|x + 2|$ changes it at $x = -2$. These two points divide the real line into three intervals. On each one we remove the absolute values:

- $x < -2$: $\lvert x - 1 \rvert = 1 - x$ and $\lvert x + 2 \rvert = -x - 2$, so $f(x) = -2x - 1$;
- $-2 \le x < 1$: $\lvert x - 1 \rvert = 1 - x$ and $\lvert x + 2 \rvert = x + 2$, so $f(x) = 3$;
- $x \ge 1$: $\lvert x - 1 \rvert = x - 1$ and $\lvert x + 2 \rvert = x + 2$, so $f(x) = 2x + 1$.

The graph is not a “V” but a trough with a flat bottom:

:::risba graf
opis: The graph of the function f, the sum of the absolute values of x − 1 and x + 2, for x from −4 to 3. On the left it falls (y = −2x − 1), between −2 and 1 it is horizontal at height 3, on the right it rises (y = 2x + 1). The points (−2, 3) and (1, 3) are marked. Both component graphs, V-shaped with vertices at (1, 0) and (−2, 0), are drawn dashed.
x: -4 .. 3 | 1
y: 0 .. 8 | 1
f: abs(x-1) | siva črtkano
f: abs(x+2) | siva črtkano
f: abs(x-1)+abs(x+2) | modra
točka: -2; 3 | (−2, 3) | nad levo
točka: 1; 3 | (1, 3) | nad desno
podnapis: The sum of two “V”s (dashed) is a trough (solid)
:::

This is the answer to the second puzzle. The worktop is a number line: the kitchen sink is at $0$, the fridge at $-2$, the cooker at $1$. The distances from a board at $x$ are $|x - 1|$ and $|x + 2|$. The sum is least, $3\,\mathrm{m}$, anywhere between the fridge and the cooker: there are infinitely many best places.

In the simulation below (“Shifting and reflecting a graph”) choose the basic function $f(x) = |x|$ and set p = 2, q = −1 and a = −1. Watch how the vertex of the “V” moves to $(2, -1)$ and how the graph turns downwards, as the form $y = -|x - 2| - 1$ predicts.

**6. $|f(x)|$ or $f(|x|)$ (Higher Level).** The two expressions look alike, but they mean something completely different.

- $y = |f(x)|$: we take the absolute value at the end, of the **value**. What is above the $x$-axis stays. What is below it we reflect upwards in the $x$-axis.
- $y = f(|x|)$: we take the absolute value of the **variable**. For $x \ge 0$ we have $f(|x|) = f(x)$, so the right half stays. For $x < 0$ we have $f(|x|) = f(-x)$, so the left half is the mirror image of the right half in the $y$-axis.

For $f(x) = x - 2$ we get $|x - 2|$ with its vertex at $(2, 0)$ and $|x| - 2$ with its vertex at $(0, -2)$:

:::risba graf
opis: Dashed: the line y = x − 2. Solid: the graph of y = the absolute value of x − 2: the part of the line below the x-axis is reflected upwards, and the vertex is at the point (2, 0).
x: -3 .. 5 | 1
y: -3 .. 5 | 1
višina: 170
f: x-2 | siva črtkano
f: abs(x-2) | modra
točka: 2; 0 | vertex (2, 0) | pod desno
podnapis: y = |f(x)|: reflection in the x-axis
:::

:::risba graf
opis: Dashed: the line y = x − 2. Solid: the graph of y = the absolute value of x, minus 2: the right half of the line stays, the left half is its mirror image in the y-axis, and the vertex is at the point (0, −2).
x: -3 .. 5 | 1
y: -3 .. 5 | 1
višina: 170
f: x-2 | siva črtkano
f: abs(x)-2 | oranžna
točka: 0; -2 | vertex (0, −2) | desno
podnapis: y = f(|x|): the left half mirrors the right
:::

:::premisli
Predict: what does the graph of $y = f(|x|)$ look like for $f(x) = x^2 - 4$? Does anything change?
---
Nothing changes. The function $x^2 - 4$ is even, because $(-x)^2 = x^2$. Its left half is already the mirror image of the right half, so reflecting the right half gives the same graph. The function $|x^2 - 4|$, however, is different; see Example 2.
:::

**7. Equations and inequalities from the graph (Higher Level).** You solve the equation $f(x) = c$ by drawing the horizontal line $y = c$. The x-coordinates of its intersections with the graph are the solutions, and the number of intersections is the number of solutions. The inequality $f(x) \le c$ is solved by those $x$ for which the graph lies below the line or on it. You calculate the exact boundary from the rule of the part on which the intersection lies. For example, the equation $|x - 1| + |x + 2| = 2$ has no solution, since the line $y = 2$ is below the bottom of the trough.

## Rešeni primeri

### Example 1 (easier): a car park

In a car park the first hour costs $1\,\text{€}$, and every further hour or part of an hour costs $1.50\,\text{€}$. You can park for at most $4$ hours. Draw the graph of the price $C$ against the time $t$. How much do you pay for $2.5$ hours? What is the longest you can park for $4\,\text{€}$?

**Podatki:** first hour $1\,\text{€}$, every further hour or part of an hour $1.50\,\text{€}$; $0 < t \le 4\,\mathrm{h}$
**Iščemo:** the graph of $C(t)$, the price $C(2.5)$, the longest time for $4\,\text{€}$

:::formula
With “every hour or part of an hour” the price is constant on the intervals $(0, 1]$, $(1, 2]$, $(2, 3]$ and $(3, 4]$. The right endpoint belongs to the step (filled dot), the left one does not (empty circle).
:::

**Rešitev:**

1. For $0 < t \le 1$ you pay $1\,\text{€}$. At exactly $1$ hour the second hour has not started yet.
2. For $1 < t \le 2$: $1 + 1.5 = 2.5$, so $2.50\,\text{€}$.
3. For $2 < t \le 3$: $1 + 2 \cdot 1.5 = 4$, so $4\,\text{€}$. For $3 < t \le 4$: $1 + 3 \cdot 1.5 = 5.5$, so $5.50\,\text{€}$.
4. We draw four steps, with a filled dot at the right end of each one:

:::risba graf
opis: The graph of the parking fee C in euros against the time t in hours. Steps: €1 for t from 0 to 1; €2.50 from 1 to 2; €4 from 2 to 3; €5.50 from 3 to 4. At the left end of each step there is an empty circle, at the right end a filled dot.
x: -0,5 .. 4,5 | 1 | t (h)
y: 0 .. 6 | 1 | C (€)
črta: 0; 1 -> 1; 1 | modra debelo
črta: 1; 2,5 -> 2; 2,5 | modra debelo
črta: 2; 4 -> 3; 4 | modra debelo
črta: 3; 5,5 -> 4; 5,5 | modra debelo
krog: 0; 1 | 0,08 | modra ozadje
krog: 1; 2,5 | 0,08 | modra ozadje
krog: 2; 4 | 0,08 | modra ozadje
krog: 3; 5,5 | 0,08 | modra ozadje
točka: 1; 1
točka: 2; 2,5
točka: 3; 4
točka: 4; 5,5
podnapis: Parking fee: filled dot at the right end of the step
:::

5. The time of $2.5$ hours lies in the interval $(2, 3]$, so $C(2.5) = 4\,\text{€}$.
6. The step above $(2, 3]$ has the height $4\,\text{€}$. Its right end, $t = 3$, is a filled dot, so $3$ hours still cost $4\,\text{€}$.

Answer: for $2.5$ hours you pay $4\,\text{€}$, and for $4\,\text{€}$ you can park for at most $3$ hours.

### Example 2 (Higher Level): the graph of $|x^2 - 4|$

Write the rule of the function $f(x) = |x^2 - 4|$ without the absolute value, case by case. Draw its graph and read off the zeros, $f(0)$, $f(1)$ and $f(3)$.

**Podatki:** $f(x) = |x^2 - 4|$, $D_f = \mathbb{R}$
**Iščemo:** the rule case by case, the graph, the zeros and the values $f(0)$, $f(1)$, $f(3)$

:::formula
$|a| = a$ if $a \ge 0$, and $|a| = -a$ if $a < 0$. Here $a = x^2 - 4$.
:::

**Rešitev:**

1. Where is $x^2 - 4$ negative? The graph of $y = x^2 - 4$ is the parabola $y = x^2$ shifted down by $4$. It crosses the $x$-axis where $x^2 = 4$: at $x = -2$ and $x = 2$. In between it is below the axis.
2. For $x \le -2$ or $x \ge 2$ we have $x^2 - 4 \ge 0$, so $f(x) = x^2 - 4$.
3. For $-2 < x < 2$ we have $x^2 - 4 < 0$, so $f(x) = -(x^2 - 4) = 4 - x^2$. This part of the parabola is reflected in the $x$-axis.
4. The graph:

:::risba graf
opis: Dashed: the parabola y = x² − 4 with its vertex at (0, −4). Solid: the graph of y = the absolute value of x² − 4: outside the interval from −2 to 2 it coincides with the parabola, between −2 and 2 the part of the parabola is reflected upwards and has its top at (0, 4). The zeros are −2 and 2.
x: -3 .. 3 | 1
y: -4 .. 5 | 1
f: x^2-4 | siva črtkano
f: abs(x^2-4) | modra
točka: -2; 0 | −2 | pod levo
točka: 2; 0 | 2 | pod desno
točka: 0; 4 | (0, 4) | nad desno
podnapis: The part of the parabola below the x-axis is folded upwards
:::

5. Values: $f(0) = 4 - 0 = 4$, $f(1) = 4 - 1 = 3$ (middle part), $f(3) = 9 - 4 = 5$ (outer part).

Answer: $f(x) = x^2 - 4$ for $|x| \ge 2$ (that is, $x \le -2$ or $x \ge 2$), $f(x) = 4 - x^2$ for $|x| < 2$. Zeros: $-2$ and $2$; $f(0) = 4$, $f(1) = 3$, $f(3) = 5$.

### Example 3 (harder, Higher Level): where the board can be

Let us return to the kitchen from the second puzzle. The fridge is at $-2$, the cooker at $1$ (in metres; the kitchen sink is at $0$). The cook wants the sum of the distances from the board to the fridge and to the cooker to be no more than $5\,\mathrm{m}$. What are all the places where the board can be?

**Podatki:** fridge at $x = -2$, cooker at $x = 1$, sum of the distances at most $5\,\mathrm{m}$
**Iščemo:** all the positions $x$ of the board

:::formula
The distance between the points $x$ and $a$ on a line is $|x - a|$. We solve the inequality $|x - 1| + |x + 2| \le 5$.
:::

**Rešitev:**

1. The distance to the cooker is $|x - 1|$, to the fridge $|x - (-2)| = |x + 2|$. This is the function $f$ from the explanation (point 5).
2. At the bottom of the trough, for $-2 \le x < 1$, we have $f(x) = 3 \le 5$. All these positions are suitable.
3. On the left $f(x) = -2x - 1$ holds. Boundary: $-2x - 1 = 5$, so $x = -3$.
4. On the right $f(x) = 2x + 1$ holds. Boundary: $2x + 1 = 5$, so $x = 2$.
5. Check: $f(-3) = |-3 - 1| + |-3 + 2| = 4 + 1 = 5$ and $f(2) = 1 + 4 = 5$.
6. On the graph the trough lies below the line $y = 5$ or on it from $-3$ to $2$:

:::risba graf
opis: The graph of the function f, the sum of the absolute values of x − 1 and x + 2, and the dashed line y = 5. The line crosses the graph at the points (−3, 5) and (2, 5). On the x-axis the interval from −3 to 2 is highlighted, where the graph lies below the line or on it.
x: -4 .. 3 | 1
y: 0 .. 8 | 1
f: abs(x-1)+abs(x+2) | modra
f: 5 | oranžna črtkano
črta: -3; 0 -> 2; 0 | zelena debelo
točka: -3; 5 | (−3, 5) | nad
točka: 2; 5 | (2, 5) | nad
podnapis: The solution of the inequality is the interval [−3, 2]
:::

Answer: $x \in [-3, 2]$. The board can be anywhere from $1\,\mathrm{m}$ to the left of the fridge to $1\,\mathrm{m}$ to the right of the cooker.

### Example 4 (Higher Level): your turn

Solve the equation $|x^2 - 4| = 3$. Use the graph from Example 2 to help you.

**Podatki:** equation $|x^2 - 4| = 3$, the graph of $y = |x^2 - 4|$ from Example 2
**Iščemo:** all the solutions $x$

:::formula
$|a| = 3$ exactly when $a = 3$ or $a = -3$.
:::

**Rešitev:**

1. The line $y = 3$ is lower than the top $(0, 4)$, so it crosses the graph at four points: two are on the outer branches, two on the folded part. The equation has $4$ solutions.
2. The outer branches: solve $x^2 - 4 = 3$.
3. The folded part: solve $4 - x^2 = 3$.

:::premisli
Which are the solutions from step 2 and which from step 3?
---
From $x^2 - 4 = 3$ it follows that $x^2 = 7$, so $x = -\sqrt{7}$ or $x = \sqrt{7}$ ($\sqrt{7} \approx 2.65$). From $4 - x^2 = 3$ it follows that $x^2 = 1$, so $x = -1$ or $x = 1$. All four solutions: $-\sqrt{7}$, $-1$, $1$, $\sqrt{7}$. Check from the graph: $f(1) = 3$, as we calculated in Example 2.
:::

## Pogoste napake

- **Filled dots at both ends of a jump.** A student draws the steps with two filled dots. In this way the boundary $x$ would get two values, and that is not a function. Exactly one dot is filled. The text tells you which one: “every hour or part of an hour” on the right, the integer part on the left.
- **The integer part as cut-off decimals.** “$\lfloor -2.3 \rfloor = -2$, because I cut off $0.3$.” For positive numbers this works, for negative ones it does not: $-2$ is greater than $-2.3$. The integer part is the largest integer that is not greater than $x$, so $\lfloor -2.3 \rfloor = -3$.
- (Higher Level) **Merging absolute values.** “$|x - 1| + |x + 2| = |2x + 1|$.” For $x = 0$ the left side is $3$ and the right side is $1$. You split a sum of absolute values into cases; you do not combine it into one absolute value.
- (Higher Level) **Forgotten brackets with a sign.** For $x < 1$ a student writes $|x - 1| = -x - 1$. The correct form is $-(x - 1) = -x + 1$: the minus changes the sign of **both** terms. A quick check: a sum of absolute values is never negative.
- (Higher Level) **Mixing up $|f(x)|$ and $f(|x|)$.** For $y = |x| - 2$ a student reflects the part below the $x$-axis upwards, as for $|x - 2|$. But for $f(|x|)$ the right half is reflected in the $y$-axis; the graph can also be below the $x$-axis.

## Povzetek

- A **step function** is constant on successive intervals and jumps between them; its graph consists of horizontal steps.
- **Filled dot**: the point is on the graph.
- **Empty circle**: the point is not on the graph.
- At every jump exactly one dot is filled.

The **integer part** $\lfloor x \rfloor$ is the largest integer that is not greater than $x$:

$$\lfloor -2.7 \rfloor = -3$$

- With the integer part the filled dot is on the left.
- Tariffs “every hour or part of an hour” or “up to $50\,\mathrm{g}$”: the filled dot is on the right.

**Higher Level:**

- You draw a function with several absolute values case by case: the zeros of the expressions in $|\ldots|$ divide the axis.
- On each interval you remove the absolute value by the definition.
- $y = |x - 1| + |x + 2|$ is a trough with its bottom at $3$ on $[-2, 1]$.
- $y = |f(x)|$: you reflect the part below the $x$-axis upwards.
- $y = f(|x|)$: you reflect the right half to the left.
- You solve an equation or inequality with $|\ldots|$ by means of the horizontal line $y = c$.
- You calculate the exact boundaries from the rule of the corresponding part.

## Ponovitev

**Formule**
- $\lfloor x \rfloor \le x < \lfloor x \rfloor + 1$, e.g. $\lfloor -2.7 \rfloor = -3$ (learn by heart)
- $|x| = x$ for $x \ge 0$, $|x| = -x$ for $x < 0$ (learn by heart)
- Higher Level: $y = |f(x)|$ reflects the part below the $x$-axis upwards (learn by heart)
- Higher Level: $y = f(|x|)$ reflects the right half to the left (learn by heart)

**Postopek**
1. Steps: on each interval draw a horizontal line segment.
2. At every jump draw exactly one filled dot.
3. Integer part: filled dot at the left end of the step; “every hour or part of an hour”: at the right end.
4. Higher Level: the zeros of the expressions in $|\ldots|$ divide the axis into intervals.
5. On each interval remove the absolute value and draw that part of the graph.

**Pazi na**
- At a jump only one dot is filled, otherwise it is not a function.
- The integer part is not the number with its decimals cut off: $\lfloor -2.3 \rfloor = -3$.
- Higher Level: the minus applies to both terms; for $x < 1$ we have $|x - 1| = -x + 1$.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

Determine all real numbers $x$ for which $\left\lfloor \dfrac{x + 1}{2} \right\rfloor = -1$. Write the solution as an interval.

**Rešitev:**

1. The integer part of a number is $-1$ exactly when the number is at least $-1$ and less than $0$: $-1 \le \dfrac{x + 1}{2} < 0$.
2. We multiply by $2$: $-2 \le x + 1 < 0$, then we subtract $1$: $-3 \le x < -1$.
3. Checking the endpoints: for $x = -3$ we have $\left\lfloor -1 \right\rfloor = -1$, but for $x = -1$ we have $\left\lfloor 0 \right\rfloor = 0$, so $-3$ is one of the solutions and $-1$ is not.
4. Answer: $x \in [-3, -1)$.

**Točkovanje:** 1 mark for the double inequality $-1 \le \dfrac{x + 1}{2} < 0$, 1 mark for $-3 \le x < -1$, 1 mark for the interval $[-3, -1)$ with the correct endpoints.

### Task 2: shorter structured question, 7 marks, Paper 1 (no calculator)

Hiring an electric scooter costs $1\,\text{€}$ for unlocking and another $0.50\,\text{€}$ for every $10$ minutes of riding or part of them. A ride lasts at most $40$ minutes. The price of a ride lasting $s$ minutes is $K(s)$, where $0 < s \le 40$.

a) How much does a ride of $10$ minutes cost, and how much a ride of $25$ minutes? (2 marks)
b) Write $K(s)$ interval by interval and draw the graph of the function $K$. Take care with the endpoints of the steps. (3 marks)
c) A classmate claims that the price is described by the rule $K(s) = 1 + 0.5\left(\left\lfloor \dfrac{s}{10} \right\rfloor + 1\right)$. Show that this is right for $s = 25$ but not for $s = 10$, and write down all $s$ for which the rule gives the wrong price. (2 marks)

**Rešitev:**

1. a) At $10$ minutes one interval of $10$ minutes has been started: $K(10) = 1 + 0.5 = 1.50\,\text{€}$.
2. a) At $25$ minutes three intervals have been started (from $0$ to $10$, from $10$ to $20$ and from $20$ to $25$ minutes): $K(25) = 1 + 3 \cdot 0.5 = 2.50\,\text{€}$.
3. b) $K(s) = 1.50\,\text{€}$ for $0 < s \le 10$, $K(s) = 2\,\text{€}$ for $10 < s \le 20$, $K(s) = 2.50\,\text{€}$ for $20 < s \le 30$ and $K(s) = 3\,\text{€}$ for $30 < s \le 40$.
4. b) The graph consists of four horizontal steps. With “every $10$ minutes or part of them” the right endpoint belongs to the step (filled dot), the left one does not (empty circle):

:::risba graf
opis: The graph of the price K in euros against the duration of the ride s in minutes. Steps: €1.50 for s from 0 to 10 min, €2 from 10 to 20 min, €2.50 from 20 to 30 min, €3 from 30 to 40 min. At the left end of each step there is an empty circle, at the right end a filled dot.
x: -0,5 .. 4,5 | 1 | s (min)
y: 0 .. 3,5 | 1 | K (€)
oznake: ne
oznakax: 1 | 10
oznakax: 2 | 20
oznakax: 3 | 30
oznakax: 4 | 40
oznakay: 1 | 1
oznakay: 2 | 2
oznakay: 3 | 3
črta: 0; 1,5 -> 1; 1,5 | modra debelo
črta: 1; 2 -> 2; 2 | modra debelo
črta: 2; 2,5 -> 3; 2,5 | modra debelo
črta: 3; 3 -> 4; 3 | modra debelo
krog: 0; 1,5 | 0,08 | modra ozadje
krog: 1; 2 | 0,08 | modra ozadje
krog: 2; 2,5 | 0,08 | modra ozadje
krog: 3; 3 | 0,08 | modra ozadje
točka: 1; 1,5
točka: 2; 2
točka: 3; 2,5
točka: 4; 3
podnapis: Price of a scooter ride: filled dot at the right end of the step
:::

5. c) For $s = 25$: $\left\lfloor 2.5 \right\rfloor = 2$ and $1 + 0.5 \cdot 3 = 2.50\,\text{€}$, which is the right price.
6. c) For $s = 10$: $\left\lfloor 1 \right\rfloor = 1$ and $1 + 0.5 \cdot 2 = 2\,\text{€}$, but the right price is $1.50\,\text{€}$.
7. c) When $s$ is not a multiple of $10$, $\left\lfloor \frac{s}{10} \right\rfloor + 1$ is exactly the number of intervals started. When $s$ is a multiple of $10$, this number is too large by $1$, because the next interval has not started yet. The rule is wrong for $s = 10$, $20$, $30$ and $40$, where it gives a price that is $0.50\,\text{€}$ too high.
8. Answer: $K(10) = 1.50\,\text{€}$, $K(25) = 2.50\,\text{€}$; the classmate's rule is wrong for $s \in \{10, 20, 30, 40\}$.

**Točkovanje:** a) 1 mark for the price $1.50\,\text{€}$ and 1 mark for the price $2.50\,\text{€}$; b) 1 mark for the heights of the steps, 1 mark for the boundaries of the intervals, 1 mark for the graph with filled dots at the right endpoints and empty circles at the left ones; c) 1 mark for the calculation for $s = 25$ and $s = 10$, 1 mark for the values $10$, $20$, $30$, $40$.

### Task 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The function $f(x) = |x + 1| - |x - 3|$ is given.

a) Write the rule of the function $f$ case by case, without absolute values. (3 marks)
b) Draw the graph of the function $f$ and write down its zero and its range. (2 marks)
c) Solve the inequality $f(x) > 2$. (2 marks)
d) Write the rule of the function $y = |f(x)|$ case by case. Solve the equation $|f(x)| = 2$ and find out how many solutions the equation $|f(x)| = 4$ has. (3 marks)

**Rešitev:**

1. a) The expressions in the absolute values are equal to $0$ at $x = -1$ and $x = 3$. These points divide the axis into three intervals.
2. a) For $x < -1$ we have $|x + 1| = -x - 1$ and $|x - 3| = -x + 3$, so $f(x) = (-x - 1) - (-x + 3) = -4$.
3. a) For $-1 \le x < 3$ we have $|x + 1| = x + 1$ and $|x - 3| = -x + 3$, so $f(x) = (x + 1) - (-x + 3) = 2x - 2$.
4. a) For $x \ge 3$ we have $f(x) = (x + 1) - (x - 3) = 4$.
5. b) The graph is a horizontal ray at height $-4$ up to the point $(-1, -4)$, a line segment from $(-1, -4)$ to $(3, 4)$ and a horizontal ray at height $4$ from the point $(3, 4)$ onwards:

:::risba graf
opis: The graph of the function f, the difference of the absolute values of x + 1 and x − 3, for x from −4 to 6. To the left of −1 it is horizontal at height −4, between −1 and 3 it is the line 2x − 2, which crosses the x-axis at the point 1, and to the right of 3 it is horizontal at height 4.
x: -4 .. 6 | 1
y: -5 .. 5 | 1
f: abs(x+1)-abs(x-3) | modra
točka: -1; -4 | (−1, −4) | pod levo
točka: 3; 4 | (3, 4) | nad levo
točka: 1; 0 | 1 | pod desno
podnapis: f(x) = |x + 1| − |x − 3|
:::

6. b) On the outer intervals $f$ is constant, $-4$ and $4$ respectively, so a zero can only be on the middle one: $2x - 2 = 0$ gives $x = 1$. The range is $Z_f = [-4, 4]$.
7. c) For $x < -1$ we have $f(x) = -4$, and the inequality does not hold. For $-1 \le x < 3$ it follows from $2x - 2 > 2$ that $x > 2$, so $2 < x < 3$. For $x \ge 3$ we have $f(x) = 4 > 2$, and the inequality holds. The solution is $x \in (2, \infty)$.
8. d) We reflect the part of the graph below the $x$-axis upwards: $|f(x)| = 4$ for $x < -1$, $|f(x)| = 2 - 2x$ for $-1 \le x < 1$, $|f(x)| = 2x - 2$ for $1 \le x < 3$ and $|f(x)| = 4$ for $x \ge 3$.
9. d) $|f(x)| = 2$: from $2 - 2x = 2$ it follows that $x = 0$, from $2x - 2 = 2$ it follows that $x = 2$; on the outer intervals the value is $4$. The solutions are $0$ and $2$.
10. d) For $-1 < x < 3$ we have $|2x - 2| < 4$, but for all $x \le -1$ and all $x \ge 3$ we have $|f(x)| = 4$. The equation $|f(x)| = 4$ has infinitely many solutions.
11. Answer: $f(x) = -4$ for $x < -1$, $f(x) = 2x - 2$ for $-1 \le x < 3$, $f(x) = 4$ for $x \ge 3$; zero $1$, $Z_f = [-4, 4]$; $f(x) > 2$ for $x \in (2, \infty)$; $|f(x)| = 2$ for $x = 0$ and $x = 2$; $|f(x)| = 4$ has infinitely many solutions ($x \le -1$ or $x \ge 3$).

**Točkovanje:** a) 1 mark for each correct rule on one of the three intervals; b) 1 mark for the graph, 1 mark for the zero $1$ and $Z_f = [-4, 4]$; c) 1 mark for $x > 2$ on the middle interval, 1 mark for the solution $(2, \infty)$; d) 1 mark for the rule of the function $|f(x)|$, 1 mark for the solutions $0$ and $2$, 1 mark for justifying that the equation $|f(x)| = 4$ has infinitely many solutions.

### Oral question 1

:::premisli
What is the integer part of a real number? Explain why the integer part of $-2.3$ is $-3$ and not $-2$.
---
The integer part of a number $x$, written $\lfloor x \rfloor$, is the largest integer that is not greater than $x$. The number $-2$ is greater than $-2.3$, so it does not qualify. The largest integer that is not greater than $-2.3$ is $-3$. So for negative numbers we do not get the integer part by cutting off the decimals.
:::

### Oral question 2

:::premisli
Give an example of a step function from everyday life and explain what a filled dot and an empty circle mean on its graph.
---
An example of a step function is the price of parking when we pay for every hour or part of an hour. Within each hour the price is constant, and at the transition to a new hour it jumps. Its graph consists of horizontal line segments, the steps. A filled dot means that the endpoint of the step belongs to the graph, an empty circle that it does not. At every jump exactly one dot is filled, because a function assigns exactly one value to every $x$. When we pay for every hour or part of an hour, the filled dot is at the right endpoint of the step, because for parking that lasts exactly one hour we still pay for only one hour.
:::

### Oral question 3

:::premisli
(Higher Level) Explain how we draw the graph of the function $y = |f(x)|$ from the graph of the function $f$, and how we draw the graph of the function $y = f(|x|)$.
---
For $y = |f(x)|$ we take the absolute value of the value of the function. The part of the graph above the $x$-axis stays, and the part below the $x$-axis is reflected upwards in the $x$-axis, so the graph does not lie below the $x$-axis. For $y = f(|x|)$ we take the absolute value of the variable, so for $x \ge 0$ we have $f(|x|) = f(x)$ and the right half of the graph stays. We get the left half as the mirror image of the right half in the $y$-axis, so $f(|x|)$ is an even function.
:::

## Drugače: Na sliki

**A vertical line.** Move a vertical ruler across the graph of a step function. It always touches the graph exactly once, even at a jump: there it hits one filled dot, and the empty circle does not count.

(Higher Level) **Distances on a line.** Let us draw the kitchen with the worktop as a number line:

:::risba premica
opis: A number line from −4 to 3. The fridge F is at −2, the cooker C at 1, the board B at 2. The line segment from −2 to 1 is 3 long.
od: -4
do: 3
točka: -2 | F
točka: 1 | C
točka: 2 | B | oranžna
interval: -2 .. 1 | 3 m
:::

If the board is between F and C, the distances to them together cover exactly the line segment FC, so $3\,\mathrm{m}$. If it is outside, for example at $2$, the path to F crosses the whole line segment and another $1\,\mathrm{m}$, and the path to C is again $1\,\mathrm{m}$: altogether $3 + 2 \cdot 1 = 5$. That is why the bottom of the trough-shaped graph is flat, at height $3$, which is the length of the line segment FC.

(Higher Level) **A fold and a mirror.** Draw the graph of $y = f(x)$ on tracing paper. For $|f(x)|$ fold it along the $x$-axis so that only the part below the axis goes up. For $f(|x|)$ cut off the left half and put a mirror on the $y$-axis.

## Drugače: Iz vsakdanjega življenja

You buy flour in one-kilogram bags. For a recipe with $2.2\,\mathrm{kg}$ of flour you need $3$ bags, for $2\,\mathrm{kg}$ only $2$. The steps are like those of the parking fee, with the filled dot on the right. The integer part, however, counts full trays: if $12$ biscuits fit on a tray, then $35$ biscuits make $\lfloor 35/12 \rfloor = 2$ full trays.

(Higher Level) An oven is set to $180\,{}^\circ\mathrm{C}$. The thermostat acts (switches the heater on or off) only when the deviation $|T - 180|$ is greater than $5\,{}^\circ\mathrm{C}$. The graph of the deviation is a “V” with its vertex at $180$. The thermostat does nothing as long as $|T - 180| \le 5$, so from $175$ to $185\,{}^\circ\mathrm{C}$.

## Preveri se

? The graph of a step function has a jump at $x = 4$: there is a filled dot on one step and an empty circle on the other. Which statement is correct?
- $f(4)$ is the height of the step with the empty circle.
~ An empty circle means precisely the opposite: the point is not on the graph.
+ $f(4)$ is the height of the step with the filled dot.
- $f(4)$ has two values, one for each step.
~ A function assigns exactly one value to every $x$. That is why only one dot is filled at a jump.
- $f(4)$ is not defined, because the graph jumps there.
~ A jump is not a hole: the filled dot at $x = 4$ is a point of the graph, so $f(4)$ is defined.
> A filled dot says that the point lies on the graph, an empty circle that it does not. The value $f(4)$ is the height of the step with the filled dot.

? A delivery service charges for parcels according to the made-up price list in the picture. Read from the graph how much you pay altogether for two parcels with masses $2\,\mathrm{kg}$ and $5.2\,\mathrm{kg}$.
:::risba graf
opis: The graph of the price of a parcel in euros against the mass m in kilograms. Steps: €3 for a mass from 0 to 2 kg, €4 from 2 to 5 kg, €6 from 5 to 10 kg. At the left end of each step there is an empty circle, at the right end a filled dot.
x: -0,5 .. 10,5 | 1 | m (kg)
y: 0 .. 7 | 1 | price (€)
črta: 0; 3 -> 2; 3 | modra debelo
črta: 2; 4 -> 5; 4 | modra debelo
črta: 5; 6 -> 10; 6 | modra debelo
krog: 0; 3 | 0,17 | modra ozadje
krog: 2; 4 | 0,17 | modra ozadje
krog: 5; 6 | 0,17 | modra ozadje
točka: 2; 3
točka: 5; 4
točka: 10; 6
:::
= 9 € | 0
~ 10 | You read the parcel with mass $2\,\mathrm{kg}$ on the higher step. At $m = 2$ there is an empty circle there; the filled dot is on the step $3\,\text{€}$.
~ 7 | You read the parcel with mass $5.2\,\mathrm{kg}$ on the step $4\,\text{€}$. That step ends at $5\,\mathrm{kg}$; $5.2\,\mathrm{kg}$ is already on the step $6\,\text{€}$.
~ 8 | You read both parcels on the step $4\,\text{€}$. At $2\,\mathrm{kg}$ the filled dot is on the lower step ($3\,\text{€}$), and $5.2\,\mathrm{kg}$ is above $5\,\mathrm{kg}$ ($6\,\text{€}$).
> At $m = 2$ the filled dot is on the step $3\,\text{€}$. The mass $5.2\,\mathrm{kg}$ lies on the step $6\,\text{€}$. Altogether $3 + 6 = 9\,\text{€}$.

? (Higher Level) Nejc wrote the function $f(x) = |x - 3| + |x|$ case by case. In which step did he make a mistake?

1. The expressions in the absolute values have the zeros $0$ and $3$, so we distinguish three cases.
2. For $x < 0$: $f(x) = (-x - 3) + (-x) = -2x - 3$.
3. For $0 \le x < 3$: $f(x) = (-x + 3) + x = 3$.
4. For $x \ge 3$: $f(x) = (x - 3) + x = 2x - 3$.
- In step 1.
~ The zeros really are $0$ and $3$, and they really do divide the axis into three intervals.
+ In step 2.
- In step 3.
~ For $0 \le x < 3$ we have $|x - 3| = -x + 3$ and $|x| = x$, and the sum really is $3$.
- In step 4.
~ For $x \ge 3$ both expressions are non-negative; $2x - 3$ is correct.
> For $x < 0$ we have $|x - 3| = -(x - 3) = -x + 3$, so $f(x) = -2x + 3$. For $x = -1$ Nejc's rule gives the negative value $-1$; the correct one is $5$.

? (Higher Level) Let $f(x) = 2x - 4$. Compare the functions $g(x) = |f(x)|$ and $h(x) = f(|x|)$. Which statement is correct?
- The graphs of $g$ and $h$ coincide for every $x$.
~ They coincide only for $x \ge 2$. For $x = 0$ we have $g(0) = 4$, $h(0) = -4$.
- Both graphs lie above the $x$-axis or on it.
~ That is true only for $g$. For $h$ the right half of the line stays, including the part below the axis: $h(0) = -4$.
+ $g$ has the least value $0$ at $x = 2$, and $h$ has the least value $-4$ at $x = 0$.
- $h$ has the least value $0$ at $x = 2$, and $g$ has $-4$ at $x = 0$.
~ You mixed up $|f(x)|$ and $f(|x|)$. An absolute value at the end ($g$) gives only non-negative values.
> $g(x) = |2x - 4|$ is a “V” with vertex $(2, 0)$. $h(x) = 2|x| - 4$ is a “V” with vertex $(0, -4)$, since for $x \ge 0$ it is the line $2x - 4$, and the left half is its mirror image in the $y$-axis.

? (no calculator) Calculate $\lfloor -3.7 \rfloor + \lfloor 3.7 \rfloor$.
= -1 | 0
~ 0 | You cut off the decimals ($-3 + 3$) or rounded to the nearest integer ($-4 + 4$). The integer part always rounds down: $\lfloor -3.7 \rfloor = -4$, because $-3$ is greater than $-3.7$.
~ 1 | You rounded both numbers up ($-3 + 4$). The integer part rounds down: $\lfloor -3.7 \rfloor = -4$, $\lfloor 3.7 \rfloor = 3$.
> $\lfloor -3.7 \rfloor = -4$ and $\lfloor 3.7 \rfloor = 3$, so the sum is $-1$.

<<RACUN
vrednost: floor(899/300) | 2
vrednost: floor(900/300) | 3
vrednost: floor(-2.7) | -3
vrednost: 1+3*1.5 | 5.5
enako: -(x-1)-(x+2) | -2*x-1
enako: -(x-1)+(x+2) | 3
enako: (x-1)+(x+2) | 2*x+1
vrednost: abs(0-1)+abs(0+2) | 3
resi: x^2-4=0 | x | -2, 2
vrednost: abs(3^2-4) | 5
vrednost: abs(1^2-4) | 3
resi: -2*x-1=5 | x | -3
resi: 2*x+1=5 | x | 2
neenacba: abs(x-1)+abs(x+2)<=5 | x | [-3, 2]
resi: abs(x^2-4)=3 | x | -sqrt(7), -1, 1, sqrt(7)
vrednost: floor(-3.7)+floor(3.7) | -1
neenacba: (x+1)/2>=-1 | x | [-3, oo)
neenacba: (x+1)/2<0 | x | (-oo, -1)
vrednost: floor((-3+1)/2) | -1
vrednost: floor((-1+1)/2) | 0
vrednost: 1+0.5 | 1.5
vrednost: 1+3*0.5 | 2.5
vrednost: 1+0.5*(floor(25/10)+1) | 2.5
vrednost: 1+0.5*(floor(10/10)+1) | 2
enako: (-x-1)-(-x+3) | -4
enako: (x+1)-(-x+3) | 2*x-2
enako: (x+1)-(x-3) | 4
resi: abs(x+1)-abs(x-3)=0 | x | 1
neenacba: abs(x+1)-abs(x-3)>2 | x | (2, oo)
resi: abs(abs(x+1)-abs(x-3))=2 | x | 0, 2
>>

:::simboli
m | mass of the dough | | g
n | number of loaves | n = \left\lfloor \frac{m}{300} \right\rfloor | –
x | independent variable (in the kitchen the position on the worktop) | |
a | any real number inside the absolute value | |
f | function | |
C | price of parking | | €
t | parking time | | h
c | constant value on the right side of the equation $f(x) = c$ (height of the horizontal line) | |
T | temperature in the oven | | ^\circ\mathrm{C}
K | price of a scooter ride (Matura task) | | €
s | duration of a scooter ride (Matura task) | | min
:::
