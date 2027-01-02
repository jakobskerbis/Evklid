---
izvirnik: e453b3995281
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) In the Matura, extremal problems with a quadratic function are tested only at the Higher Level.*

A ticket for the Saturday show at the planetarium costs $8\,€$, and $300$ of them are sold every Saturday. The manager is thinking about raising the price. A survey of visitors shows that every euro of the increase puts off $20$ people. So at $9\,€$ there would be $280$ visitors, and at $12\,€$ only $220$. Is it worth raising the price? And if it is, up to what price?

Two forces pull in opposite directions. A higher price brings in more money from each visitor, but there are fewer visitors. The revenue is the product of the two, price times number of people, and such a product is often a quadratic function. Its vertex tells you the best choice.

The same question is hidden in a fence with which you want to enclose as large a space as possible, or in a board from which you cut out as large a rectangle as possible. Such tasks are called **extremal problems**, and they are one of the most important uses of the quadratic function.

## Razlaga

**1. What is different from before.** The greatest value of a function is called the **maximum**, the least the **minimum**, and together they are called **extrema**. In the lesson Quadratic function you read from the vertex form $f(x) = a(x - p)^2 + q$: for $a < 0$, $q$ is the greatest value of the function, for $a > 0$ the least. That stays the same. What is new is everything around it:

| | Before | Now |
|---|---|---|
| rule | given | from the text |
| $x$ | $\mathbb{R}$ | according to the text |
| extremum | vertex | an endpoint too |
| answer | $q$ | dimensions with a unit |

**2. The rule from the text.** Let us start with a task without a story: the sum of two numbers is $20$. When is their product greatest? First we try some numbers.

| $x$ | $20 - x$ | product |
|---|---|---|
| $2$ | $18$ | $36$ |
| $6$ | $14$ | $84$ |
| $10$ | $10$ | $100$ |
| $14$ | $6$ | $84$ |
| $18$ | $2$ | $36$ |

The product first increases, then decreases, and the values are symmetrical about $x = 10$. You know this pattern: it is a parabola.

To find the rule, we call one of the numbers $x$. The condition “the sum is $20$” is the **relation** between the two numbers. We use it to express the other number: $20 - x$. The product is now a function of just one variable:

$$P(x) = x(20 - x) = -x^2 + 20x$$

Without the relation we would be left with two unknowns and there would be no quadratic function.

**3. The extremum at the vertex.** We change the rule into vertex form by completing the square:

$$-x^2 + 20x = -(x^2 - 20x + 100) + 100$$

$$P(x) = -(x - 10)^2 + 100$$

The square $(x - 10)^2$ is never negative, so $P(x) \le 100$. Equality holds only for $x = 10$. The greatest product is $100$, and the numbers are $10$ and $10$.

You get the same $x$ more quickly: $p = -\dfrac{b}{2a} = -\dfrac{20}{2 \cdot (-1)} = 10$, or as the midpoint of the zeros $0$ and $20$. Completing the square, however, also proves that this really is the greatest value.

For $a > 0$ the parabola opens upwards and the vertex gives the **least** value. So check the sign of $a$ before you write “greatest”.

:::premisli
Does the product of two numbers with sum $20$ also have a least value? Make a prediction before you look.
---
If the numbers are any real numbers, no. For $x = 30$ the other number is $-10$ and the product is $-300$; for a larger $x$ it is even smaller, without limit. But if the numbers must be non-negative, then $x \in [0, 20]$ and the least product is $0$, at the endpoints $x = 0$ and $x = 20$. The answer depends on which $x$ are allowed.
:::

In the simulation below (“Vertex of a parabola: greatest and least value”) move the slider a from $1$ to $-1$. The vertex changes from the lowest point to the highest: the value at the vertex stays $q$, but it changes from the least value to the greatest. The sliders p and q move the vertex, that is, the position and the value of the extremum.

**4. A rectangle with a given perimeter.** An enclosure has the shape of a rectangle with perimeter $40\,\text{m}$. The length and width together measure half the perimeter, $20\,\text{m}$. If one side is $x$, the other is $20 - x$, and the area is again $P(x) = x(20 - x)$. It is greatest for $x = 10$: the enclosure is a square $10\,\text{m} \times 10\,\text{m}$ with area $100\,\text{m}^2$. Of all rectangles with the same perimeter, the square has the greatest area.

**5. The allowed $x$ and the endpoints.** Now let the enclosure stand on a strip of land only $6\,\text{m}$ wide. The side $x$ lies across the strip, so it measures at most $6\,\text{m}$, and it must also be positive. In this way the text determines the **domain** $(0, 6]$. The vertex at $x = 10$ lies outside it: the $10 \times 10$ square cannot be put up.

:::risba graf
opis: The parabola P(x) = x(20 − x) from x = 0 to x = 20 with vertex T(10, 100), drawn in grey and dashed. Only the part above the interval from 0 to 6, which ends at the point (6, 84), is highlighted with a thick line. A vertical dashed line at x = 6 shows the limit set by the width of the strip.
x: 0 .. 20 | 2 | x (m)
y: 0 .. 120 | 20 | P (m^2)
f: x*(20 - x) | siva črtkano | 0 .. 20
f: x*(20 - x) | modra debelo | 0 .. 6
črta: 6; 0 -> 6; 120 | oranžna črtkano
točka: 6; 84 | (6, 84) | levo | modra
točka: 10; 100 | T(10, 100) | nad desno
podnapis: Only x up to 6 m are allowed; the vertex lies outside
:::

The graph shows that on $(0, 6]$ the greatest area is at the right endpoint: $P(6) = 6 \cdot 14 = 84$. The enclosure measures $6\,\text{m} \times 14\,\text{m}$, and its area is $84\,\text{m}^2$.

:::premisli
A graph is not a proof. Why do we not need to check all the $x$ between $0$ and $6$, and why is the endpoint $x = 6$ enough? And what would you get if the strip were $12\,\text{m}$ wide?
---
The function $P$ has $a = -1 < 0$, so it increases everywhere to the left of the vertex $x = 10$. The whole interval $(0, 6]$ lies to the left of $10$, so every larger $x$ is better and the best one is the largest allowed, $x = 6$. With the limit $12\,\text{m}$, however, the vertex would lie in the domain and the answer would again be the $10 \times 10$ square.
:::

The general rule for a closed interval $[m, n]$: calculate the value at the vertex, if it lies in the interval, and at both endpoints. The greatest of them is the maximum, the least is the minimum. An endpoint that is not included cannot be a solution: in our case we must have $x > 0$, because an enclosure with side $0$ is not an enclosure.

**6. The method.**

1. Choose a variable $x$ and write down what it means and in which unit.
2. Use the relation from the text to express all the other quantities in terms of $x$.
3. Write down the function for the quantity you are looking for (area, revenue, distance) and expand it.
4. Determine the domain from the text.
5. Find the vertex and check the sign of $a$.
6. If the vertex is not in the domain, compare the values at the endpoints.
7. Answer the question in the task with a unit and check whether the answer makes sense.

## Rešeni primeri

### Example 1 (easier): a space for telescopes beside the observatory

An astronomy club wants to fence off a rectangular space for telescopes beside a straight wall of the observatory. It has $40\,\text{m}$ of fence; no fence is needed along the wall. What should the dimensions be so that the space is as large as possible?

**Podatki:** length of the fence $40\,\text{m}$; one side of the rectangle lies along the wall, without a fence
**Iščemo:** the dimensions of the rectangle with the greatest area $P$, and this area

:::formula
$P(x) = x(40 - 2x)$, where $x$ is the side perpendicular to the wall; vertex at $p = -\dfrac{b}{2a}$
:::

**Rešitev:**

1. Let $x$ (in metres) be each of the two sides perpendicular to the wall. The fence covers two such sides and also the third one, parallel to the wall. For the third side $40 - 2x$ metres are left.
2. Area: $P(x) = x(40 - 2x) = -2x^2 + 40x$.
3. Both sides must be positive: $x > 0$ and $40 - 2x > 0$, so $0 < x < 20$.
4. Vertex: $p = -\dfrac{40}{2 \cdot (-2)} = 10$. It lies in the domain, $a = -2 < 0$, so there is a maximum here.
5. The side along the wall: $40 - 2 \cdot 10 = 20$; the area $P(10) = 10 \cdot 20 = 200$.
6. Answer: the space should extend $10\,\text{m}$ from the wall and $20\,\text{m}$ along it; the area is $200\,\text{m}^2$. This is not a square. The wall “gives away” one side, so it pays to make the side along the wall longer.

### Example 2 (medium): a solar cell on a satellite wing

The wing of a small satellite is a plate in the shape of a right-angled triangle with shorter sides $8\,\text{dm}$ and $6\,\text{dm}$. A rectangular solar cell is glued onto it so that two of its sides lie on these two sides and the opposite vertex lies on the hypotenuse. For which dimensions does the cell have the greatest area?

**Podatki:** shorter sides $8\,\text{dm}$ and $6\,\text{dm}$; the rectangle has two sides on them and one vertex on the hypotenuse
**Iščemo:** the sides $x$ and $y$ of the cell with the greatest area $P$

:::formula
similar triangles: $\dfrac{y}{8 - x} = \dfrac{6}{8}$; area $P = x \cdot y$
:::

:::risba skica
opis: A right-angled triangle with the right angle at the bottom left, a horizontal side of 8 dm and a vertical side of 6 dm. Inside it is a rectangle with its lower side x on the horizontal side and its left side y on the vertical side; its upper right vertex lies on the hypotenuse. To the right of the rectangle there is a smaller right-angled triangle with shorter sides 8 − x and y.
območje: -1,25; -1 .. 9; 7
enota: 30
lik: 0; 0 -> 8; 0 -> 0; 6 | modra
pravokotnik: 0; 0 .. 3; 3,75 | oranžna ozadje
črta: 3; 0 -> 3; 3,75 | zelena črtkano
pravikot: 0; 0 | 1; 0 | 0; 1
napis: 1,5; 0 | x | pod
napis: 5,5; 0 | 8 − x | pod
napis: 0; 1,9 | y | levo
napis: 0; 5 | 6 dm | levo
napis: 4,5; 3,4 | hypotenuse | desno
:::

**Rešitev:**

1. Let the side along the longer of the two shorter sides be $x$ (in dm) and the other one $y$. To the right of the cell there is a right-angled triangle with shorter sides $8 - x$ and $y$. It has the same angles as the whole plate, so it is similar to it: $\dfrac{y}{8 - x} = \dfrac{6}{8}$.
2. From this $y = \dfrac{3}{4}(8 - x) = 6 - \dfrac{3}{4}x$. The relation between $x$ and $y$ is now written down.
3. Area: $P(x) = x\left(6 - \dfrac{3}{4}x\right) = -\dfrac{3}{4}x^2 + 6x$. Domain: $0 < x < 8$.
4. The zeros of the function are $0$ and $8$, and the vertex lies in the middle: $p = \dfrac{0 + 8}{2} = 4$. Because $a = -\dfrac{3}{4} < 0$, there is a maximum there.
5. $y = 6 - \dfrac{3}{4} \cdot 4 = 3$ and $P(4) = 4 \cdot 3 = 12$.
6. Answer: the cell should measure $4\,\text{dm} \times 3\,\text{dm}$, and its area is $12\,\text{dm}^2$. This is exactly half of the plate, which has $\dfrac{8 \cdot 6}{2} = 24\,\text{dm}^2$; the sides of the cell are half as long as the two shorter sides of the triangle.

### Example 3 (harder): the price of a planetarium ticket

Let us return to the planetarium from the introduction. At a price of $8\,€$ there are $300$ visitors; every euro of a price increase puts off $20$ of them, and every euro of a price cut attracts $20$ new ones.

a) At what price is the Saturday revenue greatest?
b) The municipality, which co-finances the planetarium, allows a price of at most $10\,€$. Which price should they choose now?

**Podatki:** starting price $8\,€$ and $300$ visitors; $20$ visitors fewer (more) for every euro of a price increase (cut); in b) a price of at most $10\,€$
**Iščemo:** the price $x$ with the greatest revenue $R$ in a) and in b)

:::formula
$R(x) = x \cdot N(x)$, where $N(x)$ is the number of visitors at the price $x$
:::

**Rešitev:**

1. At a price of $x$ euros the ticket is $x - 8$ euros more expensive, so $N(x) = 300 - 20(x - 8) = 460 - 20x$ people come. Check: $N(8) = 300$. The formula is also valid for a price cut: for $x < 8$ we have $x - 8 < 0$, so more than $300$ people come.
2. Revenue: $R(x) = x(460 - 20x) = -20x^2 + 460x$.
3. Domain: the price is not negative and there are not fewer than zero visitors: $460 - 20x \ge 0$, so $x \in [0, 23]$.
4. a) Vertex: $p = -\dfrac{460}{2 \cdot (-20)} = 11.5$ lies in the domain, and $a < 0$ means a maximum. Then $460 - 20 \cdot 11.5 = 230$ people come and $R(11.5) = 11.5 \cdot 230 = 2645$.
5. a) Now they earn $8 \cdot 300 = 2400$ euros; with the price increase they would earn $245\,€$ more.
6. b) The new domain is $[0, 10]$ and the vertex $11.5$ lies outside it. The whole interval is to the left of the vertex, where $R$ increases, so the greatest revenue is at the endpoint $x = 10$.
7. b) $N(10) = 460 - 200 = 260$ and $R(10) = 10 \cdot 260 = 2600$. At the other endpoint $R(0) = 0$, which is less.
8. Answer: without a limit the best price is $11.50\,€$ with a revenue of $2645\,€$. With the limit they should choose the highest allowed price, $10\,€$, and earn $2600\,€$. The model is only an approximation: “$20$ people per euro” does not hold for just any price.

### Example 4: your turn

Two numbers differ by $8$. Which numbers are they if their product is the least possible?

**Podatki:** the difference of the numbers is $8$; the numbers are any real numbers
**Iščemo:** the numbers with the least product $P$, and this product

:::formula
$P(x) = x(x + 8)$; vertex form by completing the square
:::

**Rešitev:**

1. Let the smaller number be $x$; the larger one is $x + 8$. Product: $P(x) = x(x + 8) = x^2 + 8x$.
2. The domain is all real numbers. Because $a = 1 > 0$, the parabola opens upwards and the vertex gives the least value.
3. Complete the square (half of $8$ is $4$) and read off the vertex yourself.

:::premisli
What is the vertex form, which numbers are they and what is the least product?
---
$x^2 + 8x = (x + 4)^2 - 16$, the vertex is $T(-4, -16)$. The numbers are $-4$ and $4$, and the least product is $-16$. It is negative because the numbers have different signs.
:::

## Pogoste napake

- **The vertex without looking at the domain.** “The maximum is at the vertex” holds only if the vertex lies among the allowed $x$. In Example 3 b) the price $11.50\,€$ would break the limit. First write down the domain, then check whether the vertex lies in it; if not, calculate the values at the endpoints.
- **Two unknowns in the rule.** $P = x \cdot y$ is not a function of one variable, so you cannot calculate the vertex. Use the relation (sum, perimeter, length of the fence, similarity) to express $y$ in terms of $x$.
- **The wrong relation.** With a perimeter of $40\,\text{m}$ the sides are not $x$ and $40 - x$ but $x$ and $20 - x$, because the perimeter counts each side twice. With a fence beside a wall, however, the fence covers only three sides. Draw a sketch and write on each side its length in terms of $x$.
- **“The greatest value is always at the vertex.”** For $a > 0$ the least value is at the vertex, and on all the real numbers there is no greatest value at all. Check the sign of $a$ every time.
- **A table instead of a proof.** From $P(9) < P(10)$ and $P(11) < P(10)$ it does not yet follow that $10$ is the best: among the numbers you have not tried there could be a better one. The proof comes from the vertex form $P(x) = -(x - 10)^2 + 100$ or from the formula for the vertex together with the sign of $a$.

## Povzetek

- **An extremal problem**: we are looking for the greatest (**maximum**) or least (**minimum**) value of a quantity, e.g. an area, a revenue or a product.
- We choose the variable $x$ ourselves.
- With a relation (sum, perimeter, length of the fence, similarity) we express the other quantities in terms of $x$ and get a quadratic function.
- The **domain** is determined by the text: lengths are positive, a number of people is non-negative, and there may be additional limits.

**The extremum is at the vertex** $T(p, q)$ (read $p$ from the vertex form or calculate it):

$$p = -\dfrac{b}{2a}$$

| $a < 0$ | $a > 0$ |
|:-:|:-:|
| maximum | minimum |

- If the vertex is not in the domain, the extremum is at an endpoint.
- On $[m, n]$ we compare the values at the vertex and at both endpoints.
- Of all rectangles with the same perimeter, the **square** has the greatest area.
- With a fence beside a wall, the area is greatest when the side along the wall is twice as long as each of the other two.
- The **answer** is the dimensions, the price or the time with a unit, not just the value $q$.

## Ponovitev

*(Higher Level)*

**Formule**
- vertex: $p = -\dfrac{b}{2a}$, $q = f(p)$ (learn by heart)
- vertex form $f(x) = a(x - p)^2 + q$ (learn by heart)
- $a < 0$: maximum $q$; $a > 0$: minimum $q$ (learn by heart)
- on $[m, n]$: compare $f(p)$, $f(m)$, $f(n)$ (learn by heart)

**Postopek**
1. Draw a sketch and write every length in terms of $x$.
2. Use the relation (perimeter, sum, fence) to express the other quantity in terms of $x$.
3. Set up the quadratic function and write down the domain for $x$ from the text.
4. Calculate the vertex and check whether it lies in the domain.
5. If not, calculate the values at the endpoints.
6. Answer with the dimensions and a unit, not just with $q$.

**Pazi na**
- Use the vertex only if it lies in the domain; otherwise the extremum is at an endpoint.
- With a perimeter of $40\,\text{m}$ the sides are $x$ and $20 - x$, not $40 - x$.
- For $a > 0$ there is a minimum at the vertex, not a maximum.

## Za maturo

### Task 1 (Higher Level): shorter structured question, 7 marks, Paper 2 (with a calculator)

A small greenhouse has the shape of a cuboid with a square base. All $12$ edges are made of an aluminium profile, of which there is $6\,\text{m}$ altogether. The four side faces and the top face are made of glass; the base is not. Let the edge of the base be $x$ and the height of the greenhouse $h$, both in metres, and let the area of the glass be $S$.

a) Express $h$ in terms of $x$, show that $S(x) = -7x^2 + 6x$, and write down for which $x$ the model makes sense. (3 marks)
b) Calculate the $x$ for which there is the most glass, and this area. Round both results to two decimal places. (2 marks)
c) The greenhouse must stand on a window sill $35\,\text{cm}$ deep, so $x \le 0.35$. Now calculate the greatest area of glass and the height of the greenhouse. (2 marks)

**Rešitev:**

1. a) The base and the top face together have $8$ edges of length $x$, and there are $4$ vertical edges of length $h$. From $8x + 4h = 6$ it follows that $h = 1.5 - 2x$.
2. a) The glass consists of the top face $x^2$ and four side faces $xh$, so $S(x) = x^2 + 4x(1.5 - 2x) = x^2 + 6x - 8x^2 = -7x^2 + 6x$.
3. a) We must have $x > 0$ and $h > 0$, so $1.5 - 2x > 0$, that is, $x < 0.75$. The model makes sense for $0 < x < 0.75$.
4. b) The leading coefficient $-7$ is negative, so there is a maximum at the vertex. Vertex: $x = -\dfrac{6}{2 \cdot (-7)} = \dfrac{3}{7} = 0.42857\ldots$, which lies in the domain; $x \doteq 0.43\,\text{m}$.
5. b) The greatest area: $S\left(\dfrac{3}{7}\right) = \dfrac{9}{7} = 1.28571\ldots$, so $S \doteq 1.29\,\text{m}^2$.
6. c) The interval $(0, 0.35]$ lies to the left of the vertex $0.43$, where $S$ increases, since the parabola opens downwards. The greatest area is therefore at the endpoint $x = 0.35$: $S(0.35) = -7 \cdot 0.1225 + 2.1 = 1.2425$, so $S \doteq 1.24\,\text{m}^2$.
7. c) Height: $h = 1.5 - 2 \cdot 0.35 = 0.8\,\text{m}$.
8. Answer: the model makes sense for $0 < x < 0.75$; the greenhouse with a base edge of $0.43\,\text{m}$ has the most glass, $1.29\,\text{m}^2$; on the sill it has at most $1.24\,\text{m}^2$ of glass, with a base edge of $0.35\,\text{m}$ and a height of $0.8\,\text{m}$.

**Točkovanje:** a) 1 mark for $h = 1.5 - 2x$, 1 mark for deriving $S(x)$, 1 mark for $0 < x < 0.75$; b) 1 mark for $x \doteq 0.43\,\text{m}$ with a justification of the maximum, 1 mark for $S \doteq 1.29\,\text{m}^2$; c) 1 mark for justifying that the greatest area is at the right endpoint of the interval, 1 mark for $S \doteq 1.24\,\text{m}^2$ and $h = 0.8\,\text{m}$.

### Task 2 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

Two straight roads cross at a right angle at the crossroads $K$. At time $t = 0$ cyclist A is $10\,\text{km}$ north of $K$ and rides towards $K$ at a constant speed of $12\,\text{km/h}$. At time $t = 0$ cyclist B is at $K$ and rides east at a constant speed of $16\,\text{km/h}$. We measure the time $t$ in hours and the distance between the cyclists $d$ in kilometres.

a) Show that $d^2 = 400t^2 - 240t + 100$, and write down the interval of times from the start until cyclist A reaches the crossroads. (3 marks)
b) When are the cyclists closest to each other and what is the distance between them then? Explain why it is enough to find the least value of $d^2$. (3 marks)
c) When are the cyclists $10\,\text{km}$ apart again, as at the start? (2 marks)
d) After $12$ minutes cyclist A turns off the road. What is the least distance between the cyclists from $t = 0$ to this moment? (2 marks)

**Rešitev:**

1. a) After $t$ hours A is $10 - 12t$ kilometres from $K$, and B is $16t$ kilometres from it. The roads are perpendicular, so by Pythagoras' theorem $d^2 = (10 - 12t)^2 + (16t)^2$.
2. a) We expand: $d^2 = 100 - 240t + 144t^2 + 256t^2 = 400t^2 - 240t + 100$.
3. a) A reaches $K$ when $10 - 12t = 0$, so at $t = \dfrac{5}{6}$. The interval is $\left[0, \dfrac{5}{6}\right]$.
4. b) The distance is non-negative and $d = \sqrt{d^2}$, and the square root is an increasing function. So $d$ is least exactly when $d^2$ is least.
5. b) Vertex: $t = -\dfrac{-240}{2 \cdot 400} = 0.3$. It lies in the interval, and $a = 400 > 0$ means a minimum. This is after $18$ minutes.
6. b) $d^2 = 400 \cdot 0.09 - 240 \cdot 0.3 + 100 = 36 - 72 + 100 = 64$, so $d = 8\,\text{km}$.
7. c) From $400t^2 - 240t + 100 = 100$ it follows that $400t^2 - 240t = 0$, that is, $80t(5t - 3) = 0$. The solutions are $t = 0$ (the start) and $t = 0.6$, which lies in the interval; this is after $36$ minutes.
8. d) $12$ minutes is $0.2$ hours. The interval $[0, 0.2]$ lies to the left of the vertex $0.3$, where the function $d^2$, with a positive leading coefficient, decreases. The least value is therefore at the endpoint $t = 0.2$.
9. d) $d^2 = 400 \cdot 0.04 - 240 \cdot 0.2 + 100 = 16 - 48 + 100 = 68$, so $d = \sqrt{68} = 2\sqrt{17}\,\text{km}$.
10. Answer: they are closest after $18$ minutes, $8\,\text{km}$ apart; they are $10\,\text{km}$ apart again after $36$ minutes; if A turns off after $12$ minutes, the least distance is $2\sqrt{17}\,\text{km}$, at the moment when A turns off.

**Točkovanje:** a) 1 mark for the distances $10 - 12t$ and $16t$, 1 mark for Pythagoras' theorem and the expanded $d^2$, 1 mark for the interval $\left[0, \frac{5}{6}\right]$; b) 1 mark for the justification with $d^2$, 1 mark for $t = 0.3$ (18 minutes) with a justification of the minimum, 1 mark for $d = 8\,\text{km}$; c) 1 mark for the equation $400t^2 - 240t = 0$, 1 mark for $t = 0.6$ (36 minutes); d) 1 mark for justifying that the minimum is at the endpoint $t = 0.2$; 1 mark for $d = 2\sqrt{17}\,\text{km}$.

### Oral question 1

:::premisli
(Higher Level) Describe how we solve an extremal problem with a quadratic function, and explain the role of the domain.
---
We choose a variable and use the relation from the text to express all the other quantities in terms of it. We write the quantity we are optimising as a quadratic function $f(x) = ax^2 + bx + c$. From the text we determine the domain, for example that lengths are positive. We look for the extremum at the vertex $p = -\frac{b}{2a}$, which is a maximum for $a < 0$ and a minimum for $a > 0$. If the vertex does not lie in the domain, the extremum is at an endpoint of the domain, so we compare the values at the endpoints.
:::

### Oral question 2

:::premisli
(Higher Level) Prove that of all rectangles with the same perimeter the square has the greatest area.
---
Let the perimeter be $2s$, so the sum of the length and width is $s$ and the sides are $x$ and $s - x$. The area is $P(x) = x(s - x) = -x^2 + sx$. By completing the square we get $P(x) = \frac{s^2}{4} - \left(x - \frac{s}{2}\right)^2$. Because a square is not negative, $P(x) \le \frac{s^2}{4}$, and equality holds only for $x = \frac{s}{2}$. Then the other side is also $\frac{s}{2}$, so the rectangle is a square.
:::

### Oral question 3

:::premisli
(Higher Level) Explain why the greatest value of a quadratic function on a closed interval is not always at the vertex, and give an example.
---
On a closed interval that does not contain the vertex, a quadratic function is monotonic, since on each side of the vertex it only increases or only decreases. A monotonic function has its greatest and least values at the endpoints of the interval. For $a > 0$ it is even the least value that is at the vertex, so the greatest value on a closed interval is always at one of the endpoints. For example, the function $f(x) = -x^2 + 4x$ has its vertex at $x = 2$, but on the interval $[3, 5]$ it decreases. So its greatest value on this interval is $f(3) = 3$, and its least is $f(5) = -5$.
:::

## Drugače: Na sliki

There are infinitely many rectangles with perimeter $20\,\text{cm}$. Three of them:

:::risba skica
opis: Three rectangles with perimeter 20 cm side by side. The first is elongated, 9 cm × 1 cm, with area 9 cm². The second measures 7 cm × 3 cm, area 21 cm². The third is a square 5 cm × 5 cm with area 25 cm².
območje: 0; -1 .. 24; 7
enota: 12
pravokotnik: 0; 0 .. 9; 1 | modra ozadje
pravokotnik: 10; 0 .. 17; 3 | modra ozadje
pravokotnik: 18; 0 .. 23; 5 | oranžna ozadje
napis: 4,5; 1 | 9 · 1 = 9 | nad
napis: 13,5; 3 | 7 · 3 = 21 | nad
napis: 20,5; 5 | 5 · 5 = 25 | nad
:::

The fence is always the same length, but there is almost three times as much space in the square as in the narrow strip. Each rectangle is one point on the parabola $P(x) = x(10 - x)$:

:::risba graf
opis: The parabola P(x) = x(10 − x) for rectangles with perimeter 20 cm, with vertex (5, 25). In the app a slider chooses the side x; the chosen value is x = {s} cm, the other side measures {10 - s} cm, and the area is {s*(10 - s)} cm². A vertical dashed line leads from the x-axis to this point on the parabola.
x: 0 .. 10 | 1 | x (cm)
y: 0 .. 30 | 5 | P (cm^2)
drsnik: s | 0,5 .. 9,5 | 0,5 | 3 | side x
f: x*(10 - x) | modra | 0 .. 10
črta: s; 0 -> s; s*(10 - s) | siva črtkano
točka: s; s*(10 - s) | {s*(10 - s)} | nad
podnapis: The rectangle {s} cm × {10 - s} cm has area {s*(10 - s)} cm²
:::

In the app move the slider from left to right. The point climbs until the rectangle becomes a square, then it goes down. Notice also that $x = 3$ and $x = 7$ give points at the same height: the $3 \times 7$ rectangle is the same as the $7 \times 3$ one, only turned round. That is why the parabola is symmetrical about $x = 5$.

## Drugače: Iz vsakdanjega življenja

When a result is the product of two quantities and one increases as the other decreases, the best choice is somewhere in between. The extremes are bad on both sides.

- **Tickets.** At a price of $0\,€$ the hall is full, but the earnings are zero. At too high a price nobody comes. Somewhere in between is the price with the greatest revenue, at the planetarium $11.50\,€$.
- **An orchard.** A fruit grower has $20$ apple trees, and each gives $300$ apples. Every additional tree shades the others, so each tree gives $10$ fewer apples. With $x$ additional trees the crop is $(20 + x)(300 - 10x)$. It is greatest for $x = 5$: $25$ trees with $250$ apples each, $6250$ altogether instead of $6000$.
- **An enclosure.** With the same fence, a narrow strip has almost no space, while the square offers the most.

In all three cases one factor increases as the other decreases steadily. The vertex of the parabola is the point of balance.

## Preveri se

? Why does the product $P(x) = x(20 - x)$ have its greatest value exactly at $x = 10$?
- Because $P(9) = 99$ and $P(11) = 99$ are less than $P(10) = 100$.
~ Comparing with two neighbours does not rule out that some other $x$ could be even better. Only the vertex form gives a proof.
+ Because $P(x) = 100 - (x - 10)^2$, and the square is least, equal to $0$, at $x = 10$.
- Because $10$ is a zero of the function $P$.
~ The zeros are $0$ and $20$, and there the product is $0$. The vertex lies midway between the zeros.
> $(x - 10)^2 \ge 0$, so $P(x) \le 100$, and equality holds only for $x = 10$.

? The club's earnings from selling calendars with astrophotographs are described by the function $Z(x) = -(x - 8)^2 + 64$ (in euros), where $x$ is the price of a calendar in euros. The school allows a price from $2\,€$ to $6\,€$. Read from the graph at what price the earnings are greatest.
:::risba graf
opis: The parabola Z(x) = −(x − 8)² + 64, opening downwards, with vertex T(8, 64), drawn in grey and dashed from x = 0 to x = 12. Only the allowed part from x = 2 to x = 6, from the point (2, 28) to the point (6, 60), is highlighted with a thick line.
x: 0 .. 12 | 2 | price (€)
y: 0 .. 80 | 10 | Z (€)
f: -(x - 8)^2 + 64 | siva črtkano | 0 .. 12
f: -(x - 8)^2 + 64 | modra debelo | 2 .. 6
točka: 2; 28 | (2, 28) | desno | modra
točka: 6; 60 | (6, 60) | pod desno | modra
točka: 8; 64 | T(8, 64) | nad
:::
- At $8\,€$, earnings $64\,€$.
~ This is the vertex, but the price $8\,€$ is not allowed. Find the highest point on the allowed part of the graph.
+ At $6\,€$, earnings $60\,€$.
- At $2\,€$, earnings $28\,€$.
~ On the interval $[2, 6]$ the earnings increase, so at $2\,€$ they are least, not greatest.
> The interval $[2, 6]$ lies to the left of the vertex, where a parabola opening downwards increases. The greatest earnings are at the right endpoint: $Z(6) = 60$.

? (no calculator) Of all rectangles with the same perimeter, the largest has area $81\,\text{cm}^2$. What is this perimeter?
= 36 cm | 0
~ 18 | This is the sum of the length and width, $9 + 9$, so half of the perimeter. The perimeter counts each side twice.
~ 20.25 | You divided the area by $4$. The square has the greatest area, and its side is $\sqrt{81} = 9$.
~ 9 | This is the side of the square, not the perimeter.
> The square has the greatest area: $x^2 = 81$, $x = 9\,\text{cm}$, and the perimeter is $4 \cdot 9 = 36\,\text{cm}$.

? From a plate in the shape of a right-angled triangle with shorter sides $1.5\,\text{m}$ and $0.9\,\text{m}$ a rectangle is cut out that has two sides on them and a vertex on the hypotenuse. Calculate the greatest area of the rectangle in $\text{m}^2$ and round it to the nearest hundredth.
= 0.34 m² | 0.01
~ 0.68 | This is the area of the whole triangle. The largest rectangle covers only half of it.
~ 1.35 | This is the product of the two shorter sides, twice the area of the triangle.
> As with the solar cell: the sides are half as long as the two shorter sides, $0.75\,\text{m}$ and $0.45\,\text{m}$, and the area is $0.75 \cdot 0.45 = 0.3375$, approximately $0.34\,\text{m}^2$.

? The sum of two real numbers is $10$. For which first number $x$ is the sum of their squares $x^2 + (10 - x)^2$ least?
- For $x = 0$ or $x = 10$, when one of the numbers is zero.
~ There the sum of the squares is $100$, but for $x = 5$ it is only $50$. You check endpoints when the vertex is not in the domain; here all real numbers are allowed.
+ For $x = 5$.
- There is no least value; the function has only a greatest one.
~ The function $2x^2 - 20x + 100$ has $a = 2 > 0$. The parabola opens upwards, it has its least value at the vertex, and it has no greatest value.
> $x^2 + (10 - x)^2 = 2x^2 - 20x + 100 = 2(x - 5)^2 + 50$, the least value is $50$ at $x = 5$.

:::simboli
x | variable of the task | | | a side, the first number or a price; the task determines the meaning
P | area or product | | | in the explanation $P(x) = x(20 - x)$
p | first coordinate of the vertex | p = -\frac{b}{2a} | | the extremum is here
q | second coordinate of the vertex | | | the greatest or least value
a | leading coefficient | | | $a < 0$: maximum, $a > 0$: minimum
b | linear coefficient | | |
y | second side of the solar cell | y = 6 - \frac{3}{4}x | dm | in Example 2
R | revenue of the planetarium | R = x \cdot N | € | in Example 3; $x$ is the price in €
N | number of visitors | N = 460 - 20x | – | in Example 3
Z | earnings of the club | | € | in the quiz
S | area of the glass of the greenhouse | S = -7x^2 + 6x | m^2 | in the Matura task; $x$ is the edge of the base in m
h | height of the greenhouse | h = 1.5 - 2x | m | in the Matura task
t | time | | h | in the Matura task
d | distance between the cyclists | | km | in the Matura task
:::

<<RACUN
enako: x*(20-x) | -x^2+20*x
enako: -x^2+20*x | -(x-10)^2+100
vrednost: 30*(20-30) | -300
vrednost: 6*(20-6) | 84
enako: x*(40-2*x) | -2*x^2+40*x
neenacba: x*(40-2*x)>0 | x | (0, 20)
vrednost: -40/(2*(-2)) | 10
vrednost: 10*(40-2*10) | 200
resi: y/(8-x)=6/8 | y | 6-3*x/4
enako: x*(6-3*x/4) | -3*x^2/4+6*x
vrednost: -6/(2*(-3/4)) | 4
vrednost: 4*(6-3*4/4) | 12
enako: 300-20*(x-8) | 460-20*x
enako: x*(460-20*x) | -20*x^2+460*x
vrednost: -460/(2*(-20)) | 11.5
vrednost: 11.5*(460-20*11.5) | 2645
vrednost: 11.5*230-8*300 | 245
vrednost: 10*(460-20*10) | 2600
enako: x^2+8*x | (x+4)^2-16
vrednost: -(6-8)^2+64 | 60
vrednost: -(2-8)^2+64 | 28
vrednost: 4*sqrt(81) | 36
vrednost: 1.5*0.9/4 | 0.3375
enako: x^2+(10-x)^2 | 2*(x-5)^2+50
resi: 8*x+4*h=6 | h | 3/2-2*x
enako: x^2+4*x*(3/2-2*x) | -7*x^2+6*x
neenacba: x*(3/2-2*x)>0 | x | (0, 3/4)
vrednost: -6/(2*(-7)) | 0.42857
vrednost: -7*(3/7)^2+6*(3/7) | 9/7
vrednost: -7*0.35^2+6*0.35 | 1.2425
vrednost: 1.5-2*0.35 | 0.8
enako: (20+x)*(300-10*x) | -10*(x-5)^2+6250
vrednost: 25*250 | 6250
enako: (10-12*t)^2+(16*t)^2 | 400*t^2-240*t+100
vrednost: 240/800 | 0.3
vrednost: 400*0.3^2-240*0.3+100 | 64
resi: 400*t^2-240*t+100=100 | t | 0, 0.6
vrednost: sqrt(400*0.2^2-240*0.2+100) | 2*sqrt(17)
vrednost: -(3)^2+4*3 | 3
vrednost: -(5)^2+4*5 | -5
>>
