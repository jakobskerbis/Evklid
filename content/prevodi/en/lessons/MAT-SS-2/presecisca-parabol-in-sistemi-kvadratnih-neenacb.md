---
izvirnik: 31159afed137
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Lara is practising golf on a course that rises up a hill. With a short shot she sends the ball uphill. Her coach tells her that the ball flies along the parabola $y = -0.1x^2 + 2x$, and the slope rises along the line $y = 0.5x$. Here $x$ is the horizontal distance from the place of the shot, and $y$ is the height above it, both in metres.

Lara needs to know where to look for the ball. A cable of a cable car is also stretched above the course, so she is worried about whether the ball will hit it. The two questions are really one: **where do two graphs meet?** You solve the same question when you compare two throws, two prices or two paths. Once you know how to find intersections, you will also be able to say where one curve is above another.

## Razlaga

**1. A tempting shortcut.** Lara's first thought is: “The ball lands when its height is zero.” She solves the equation $-0.1x^2 + 2x = 0$, factorises it into $x(-0.1x + 2) = 0$ and gets $x = 0$ or $x = 20$. Her conclusion: the ball lands $20\,\mathrm{m}$ away.

The conclusion is wrong. The zeros of the parabola tell you where the graph meets the $x$-axis. That would be the ground only on a flat course. Here the ground is the slope: at $x = 20$ the slope is already $0.5 \cdot 20 = 10\,\mathrm{m}$ high. The point $(20, 0)$ lies deep inside the hill.

:::risba graf
opis: The blue parabola is the path of the ball y = −0.1x² + 2x, and the thick green line is the slope y = 0.5x. The parabola and the line intersect at the origin and at the point (15, 7.5), where the ball lands. The parabola meets the x-axis at x = 20; there the slope is 10 m high, shown by the dashed vertical line segment from (20, 0) to (20, 10).
x: 0 .. 22 | 2 | x (m)
y: 0 .. 12 | 2 | y (m)
f: -0.1*x^2+2*x | modra | 0 .. 20
f: 0.5*x | zelena debelo | 0 .. 22
črta: 20; 0 -> 20; 10 | siva črtkano
točka: 15; 7,5 | pristanek (15; 7,5) | nad | modra
točka: 20; 0 | zero (20, 0) | levo | siva
napis: 20; 10 | 10 m | levo | siva
podnapis: The ball lands on the slope, not at the zero of the parabola.
:::

**2. The correction: we set the heights equal.** The ball lands where, at the same $x$, it is as high as the slope. A point that lies on both graphs is called an **intersection**. Its coordinates satisfy both equations at once, so we set the right-hand sides equal: the equation $-0.1x^2 + 2x = 0.5x$. We move everything to the left and get $-0.1x^2 + 1.5x = 0$, or $x(-0.1x + 1.5) = 0$. The solutions are $x = 0$ (the place of the shot) and $x = 15$.

We calculate the y-coordinate from the equation of the line, because it is simpler: $0.5 \cdot 15 = 7.5$. The ball lands at the point $(15, 7.5)$, that is, $15\,\mathrm{m}$ away horizontally and $7.5\,\mathrm{m}$ higher than the place of the shot.

**3. A parabola and any line.** We intersect the parabola $y = ax^2 + bx + c$ and the line $y = kx + n$ in the same way. We set the right-hand sides equal and move everything to the left:

$$ax^2 + (b - k)x + (c - n) = 0$$

This is a quadratic equation. The number of its solutions is given by its discriminant

$$D = (b - k)^2 - 4a(c - n)$$

- $D > 0$: two intersections, the line is a secant;
- $D = 0$: one intersection (the point of contact), the line is a tangent;
- $D < 0$: no intersections, the line is a non-intersecting line.

In Lara's case $a = -0.1$, $b - k = 1.5$ and $c - n = 0$, so $D = 1.5^2 - 0 = 2.25 > 0$ and the slope is a secant of the parabola. For each x-coordinate we also calculate the y-coordinate, because an intersection is a point, not a number.

:::premisli
Lara is interested in the line $y = 0.5x + n$, which we raise (we increase $n$). What happens to the intersections and to the discriminant? Predict.
---
The intersections move closer to each other. The discriminant decreases: in Lara's case $a = -0.1$ and $c = 0$, so $D = 2.25 - 0.4n$. When $D = 0$ the intersections merge into the point of contact (a tangent). When we raise the line even higher, $D < 0$ and there are no more common points (a non-intersecting line).
:::

**4. Two parabolas.** The procedure does not change. For the parabolas $f(x) = x^2 - 2x - 3$ and $g(x) = -x^2 + 4x + 5$ we set $f(x) = g(x)$ and move everything to the left: the equation $2x^2 - 6x - 8 = 0$, divided by $2$ the equation $x^2 - 3x - 4 = 0$. The factorisation $(x - 4)(x + 1) = 0$ gives $x = 4$ or $x = -1$. The y-coordinates: $f(4) = 5$ and $f(-1) = 0$. The parabolas intersect at the points $(-1, 0)$ and $(4, 5)$.

:::risba graf
opis: The blue parabola y = f(x) = x² − 2x − 3 opens upwards, its vertex is at (1, −4) and its zeros at −1 and 3. The orange parabola y = g(x) = −x² + 4x + 5 opens downwards, its vertex is at (2, 9) and its zeros at −1 and 5. The parabolas intersect at the points (−1, 0) and (4, 5).
x: -3 .. 6 | 1 | x
y: -6 .. 10 | 2 | y
f: x^2-2*x-3 | modra | -2,7 .. 4,7
f: -x^2+4*x+5 | oranžna | -1,8 .. 5,8
točka: -1; 0 | (−1, 0) | levo
točka: 4; 5 | (4, 5) | desno
napis: 1; -4 | y = f(x) | pod | modra
napis: 2; 9 | y = g(x) | pod | oranžna
:::

Two parabolas can have two, one or no common points; once again the discriminant of the equation $f(x) - g(x) = 0$ decides.

:::premisli
What happens if the parabolas have the same leading coefficient, for example $y = x^2 + 1$ and $y = x^2 - 2x + 5$? Are they “parallel”?
---
They are not. When we set them equal, the $x^2$ term cancels out and the linear equation $2x = 4$ remains. The parabolas intersect at exactly one point, $(2, 5)$. They would have no intersection only if the $x$ term cancelled out too and the constant terms remained different. If the constant terms were also equal, the parabolas would be identical.
:::

**5. A system of quadratic inequalities (Higher Level).** A **system of inequalities** consists of inequalities that must hold at the same time. The solution of the system is made up of the numbers that satisfy *all* the inequalities, that is, the **intersection** of the solutions of the individual inequalities. It is tempting to combine the solutions; that would be the union and would give too many numbers.

Let's take the system $x^2 - 2x - 3 \le 0$ and $-x^2 + 4x + 5 > 0$. These are the inequalities $f(x) \le 0$ and $g(x) > 0$ for the parabolas in the picture above. We read the solutions from the graph:

- the graph of $f$ (blue) is below the $x$-axis or on it between the zeros: $x \in [-1, 3]$;
- the graph of $g$ (orange) is above the $x$-axis between the zeros, which we do not include: $x \in (-1, 5)$.

| $x$ | $f \le 0$ | $g > 0$ | both |
|---|---|---|---|
| $< -1$ | no | no | no |
| $-1$ | yes | no | no |
| $(-1, 3]$ | yes | yes | yes |
| $(3, 5)$ | no | yes | no |
| $\ge 5$ | no | no | no |

The solution of the system is the intersection $(-1, 3]$. The number $-1$ drops out, because $g(-1) = 0$ and the second inequality is strict.

:::risba premica
opis: A number line from −2 to 6. The interval from −1 to 3 is shaded. There is an open circle at −1 (not included) and a filled circle at 3 (included).
od: -2
do: 6
interval: -1 .. 3 | solution of the system | modra
točka: -1 | −1 | prazna
točka: 3 | 3
:::

In the simulation below (“The parabola and its position relative to the axis”), set a = 1, b = −2, c = −3 and the sign “≤ 0”: the solution is $[-1, 3]$. Then set a = −1, b = 4, c = 5 and the sign “> 0”: the solution is $(-1, 5)$. Observe that the intersection of the two, $(-1, 3]$, is the solution of the system in the picture above.

## Rešeni primeri

### Example 1 (easier): a parabola and a line

Find the intersections of the parabola $y = x^2 - 4x + 5$ and the line $y = x + 1$.

**Podatki:** the parabola $y = x^2 - 4x + 5$, the line $y = x + 1$
**Iščemo:** the number of intersections and their coordinates

:::formula
We set the right-hand sides equal; for the equation $ax^2 + (b - k)x + (c - n) = 0$ we have $D = (b - k)^2 - 4a(c - n)$.
:::

**Rešitev:**

1. We set the right-hand sides equal, because the graphs have the same $y$ at an intersection: the equation $x^2 - 4x + 5 = x + 1$.
2. We move everything to the left: the equation $x^2 - 5x + 4 = 0$.
3. Discriminant: $D = 25 - 16 = 9 > 0$, so there are two intersections.
4. The factorisation $(x - 1)(x - 4) = 0$ gives $x = 1$ and $x = 4$.
5. The y-coordinates from the line: $1 + 1 = 2$ and $4 + 1 = 5$. Check on the parabola: $1 - 4 + 5 = 2$ and $16 - 16 + 5 = 5$.
6. Answer: the line is a secant and meets the parabola at the points $(1, 2)$ and $(4, 5)$.

### Example 2: two parabolas

Find the intersections of the parabolas $f(x) = x^2 + 2x - 1$ and $g(x) = -x^2 + 3$.

**Podatki:** $f(x) = x^2 + 2x - 1$, $g(x) = -x^2 + 3$
**Iščemo:** the intersections of the two parabolas

:::formula
$f(x) = g(x)$, then we move everything to one side and solve the quadratic equation.
:::

**Rešitev:**

1. We set them equal: the equation $x^2 + 2x - 1 = -x^2 + 3$.
2. We move everything to the left: the equation $2x^2 + 2x - 4 = 0$. We divide by $2$ to make the coefficients smaller: the equation $x^2 + x - 2 = 0$.
3. The factorisation $(x + 2)(x - 1) = 0$ gives $x = -2$ and $x = 1$.
4. The y-coordinates from the simpler function $g$: $g(-2) = -4 + 3 = -1$ and $g(1) = -1 + 3 = 2$. Check: $f(-2) = 4 - 4 - 1 = -1$ and $f(1) = 1 + 2 - 1 = 2$.
5. Answer: the parabolas intersect at the points $(-2, -1)$ and $(1, 2)$.

### Example 3 (harder): does the ball hit the cable?

Lara from the introduction is worried about the cable of the cable car, which runs above the course along the line $y = 0.5x + 6$. The ball flies along the parabola $y = -0.1x^2 + 2x$. a) Does the ball hit the cable? b) At what height $n$ would the cable $y = 0.5x + n$ have to be for the ball to just touch it? Where would it touch it?

**Podatki:** the parabola $y = -0.1x^2 + 2x$, the cable $y = 0.5x + 6$, the moved cable $y = 0.5x + n$ (units in metres)
**Iščemo:** a) whether there are common points; b) the $n$ for which the line is a tangent, and the point of contact

:::formula
$D < 0$: the line is a non-intersecting line; $D = 0$: the line is a tangent.
:::

**Rešitev:**

1. We set them equal: the equation $-0.1x^2 + 2x = 0.5x + 6$. We move everything to the left and multiply by $-10$ to get rid of the decimals: the equation $x^2 - 15x + 60 = 0$.
2. Discriminant: $D = 225 - 240 = -15 < 0$. The cable is a non-intersecting line, so the ball does not hit it.
3. For the line $y = 0.5x + n$ we get the equation $x^2 - 15x + 10n = 0$ in the same way, with the discriminant $D = 225 - 40n$.
4. Touching means $D = 0$: from $225 - 40n = 0$ it follows that $n = 5.625$. Check: $225 - 40 \cdot 5.625 = 0$.
5. When $D = 0$ the double solution is $x = -\dfrac{b}{2a} = \dfrac{15}{2} = 7.5$. The y-coordinate: $0.5 \cdot 7.5 + 5.625 = 9.375$. On the parabola: $-0.1 \cdot 7.5^2 + 2 \cdot 7.5 = 9.375$, which agrees.
6. Interpretation: the real cable is $6 - 5.625 = 0.375\,\mathrm{m}$ higher.
7. Answer: the ball does not hit the cable. It would just touch it if the cable were $y = 0.5x + 5.625$, at the point $(7.5, 9.375)$. So the ball passes below the cable with a vertical clearance of $37.5\,\mathrm{cm}$.

### Example 4 (Higher Level): your turn – a system

Solve the system of inequalities $x^2 - x - 6 < 0$ and $x^2 - 4x \ge 0$.

**Podatki:** the inequalities $x^2 - x - 6 < 0$ and $x^2 - 4x \ge 0$, which hold at the same time
**Iščemo:** the set of all $x$ that satisfy both inequalities

:::formula
For $a > 0$ and zeros $x_1 < x_2$ we have $ax^2 + bx + c < 0$ for $x \in (x_1, x_2)$, and it is positive to the left of $x_1$ and to the right of $x_2$.
:::

**Rešitev:**

1. First inequality: the factorisation $(x - 3)(x + 2) < 0$. The parabola opens upwards and is below the axis between the zeros: $x \in (-2, 3)$.
2. Second inequality: the factorisation $x(x - 4) \ge 0$. The parabola is above the axis or on it outside the zeros: $x \in (-\infty, 0] \cup [4, \infty)$.
3. Your turn: draw both sets on a number line and find their intersection. Is $0$ included? Is $-2$?

:::premisli
What is the solution of the system?
---
$x \in (-2, 0]$. The part $[4, \infty)$ does not intersect the interval $(-2, 3)$. The number $0$ is included, because $0 - 0 - 6 < 0$ and $0 \ge 0$ hold. The number $-2$ is not, because the left-hand side of the first inequality equals $0$ there, and the first inequality is strict. Test at $x = -1$: $1 + 1 - 6 = -4 < 0$ and $1 + 4 = 5 \ge 0$.
:::

## Pogoste napake

- **Zeros instead of the intersection.** Like Lara, you solve $f(x) = 0$ and get the point $(20, 0)$ inside the hill. Zeros are intersections with the $x$-axis, that is, with the line $y = 0$. For a different line or parabola, set $f(x) = g(x)$.
- **The discriminant of the parabola alone.** The student calculates $b^2 - 4ac$ for the parabola and uses it to draw a conclusion about the intersections with the line. That discriminant tells you only about the $x$-axis. First move everything to one side, then calculate $D = (b - k)^2 - 4a(c - n)$.
- **Only the x-coordinate.** “The intersection is $x = 4$.” An intersection is a point. Calculate the y-coordinate as well, most easily from the equation of the line, and check it on the parabola.
- **Parabolas with the same $a$ “are parallel”.** If the $x^2$ term cancels out, a linear equation remains. The parabolas then intersect at exactly one point, unless the $x$ term cancels out too.
- (Higher Level) **The union instead of the intersection, or the wrong side of the zeros.** The solution of a system is the intersection, not the union. When $a > 0$, $ax^2 + bx + c \ge 0$ holds *outside* the zeros: the inequality $x(x - 4) \ge 0$ has the solution $(-\infty, 0] \cup [4, \infty)$, not $[0, 4]$.

## Povzetek

- An **intersection** of graphs is a point that lies on both.
- You get the x-coordinates from the equation $f(x) = g(x)$, and the y-coordinate from the simpler function.

**Parabola** $y = ax^2 + bx + c$ and **line** $y = kx + n$:

$$ax^2 + (b - k)x + (c - n) = 0$$

$$D = (b - k)^2 - 4a(c - n)$$

- $D > 0$: **secant**, two intersections.
- $D = 0$: **tangent**, a point of contact.
- $D < 0$: **non-intersecting line**, no intersections.

- You intersect two parabolas in the same way; with the same leading coefficient you get a linear equation and at most one intersection (unless the parabolas are identical).
- The **zeros** of a parabola are only its intersections with the $x$-axis.

**System of quadratic inequalities** (Higher Level):

- Solve each inequality separately (sketch of the parabola).
- Draw the solutions on the same number line and take the intersection.
- Include an endpoint only if both inequalities include it.

## Ponovitev

**Formule**
- Intersections: $f(x) = g(x)$ (learn by heart)
- With the line $y = kx + n$: $ax^2 + (b - k)x + (c - n) = 0$ (learn by heart)
- $D = (b - k)^2 - 4a(c - n)$ (learn by heart)
- $D > 0$ secant, $D = 0$ tangent, $D < 0$ non-intersecting line (learn by heart)

**Postopek**
1. Set $f(x) = g(x)$ and move everything to one side.
2. Solve the equation; with the same $a$ it is linear.
3. Calculate the y-coordinate from the simpler function and check it on the other one.
4. Write the intersections as points $(x, y)$.
5. For the position of the line, calculate $D$: secant, tangent or non-intersecting line.
6. (Higher Level) System of inequalities: solve each one with a sketch of the parabola and take the intersection.

**Pazi na**
- Zeros are only intersections with the $x$-axis; for another graph, set $f(x) = g(x)$.
- Calculate $D$ only after moving everything to one side, not from the parabola alone.
- An intersection is a point: calculate the y-coordinate as well.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Calculate the coordinates of the intersections of the parabola $y = 2x^2 + x - 3$ and the line $y = 3x + 1$.

**Rešitev:**

1. We set the right-hand sides equal: $2x^2 + x - 3 = 3x + 1$, so $2x^2 - 2x - 4 = 0$ and, after dividing by $2$, the equation $x^2 - x - 2 = 0$.
2. The factorisation $(x - 2)(x + 1) = 0$ gives $x_1 = -1$ and $x_2 = 2$.
3. The y-coordinates from the equation of the line: $3 \cdot (-1) + 1 = -2$ and $3 \cdot 2 + 1 = 7$. Check on the parabola: $2 - 1 - 3 = -2$ and $8 + 2 - 3 = 7$.
4. Answer: the intersections are $(-1, -2)$ and $(2, 7)$.

**Točkovanje:** 1 mark for the equation $x^2 - x - 2 = 0$ (or $2x^2 - 2x - 4 = 0$), 1 mark for the x-coordinates $-1$ and $2$, 1 mark for both points with their y-coordinates.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The functions $f(x) = x^2 - 4x + 3$ and $g(x) = -x^2 + 2x + 3$ are given.

a) Calculate the intersections of the graphs of the functions $f$ and $g$. (2 marks)
b) Draw the graphs of both functions in the same coordinate system. Mark the zeros and the vertices. (2 marks)
c) Read from the graph for which $x$ the graph of the function $f$ lies below the graph of the function $g$. (1 mark)
d) Determine the number $n$ so that the line $y = 4x + n$ is a tangent to the graph of the function $f$, and calculate the point of contact. (2 marks)

**Rešitev:**

1. a) $x^2 - 4x + 3 = -x^2 + 2x + 3$ gives $2x^2 - 6x = 0$, so $2x(x - 3) = 0$ and $x = 0$ or $x = 3$.
2. a) $f(0) = 3$ and $f(3) = 9 - 12 + 3 = 0$, so the intersections are $(0, 3)$ and $(3, 0)$.
3. b) The graph of $f$: zeros $1$ and $3$, vertex $(2, -1)$, because $f(2) = 4 - 8 + 3 = -1$; the parabola opens upwards.
4. b) The graph of $g$: from $x^2 - 2x - 3 = 0$ the zeros $-1$ and $3$, vertex $(1, 4)$, because $g(1) = -1 + 2 + 3 = 4$; the parabola opens downwards.
5. c) Between the intersections the parabola $f$ is below the parabola $g$: $x \in (0, 3)$.
6. d) $x^2 - 4x + 3 = 4x + n$ gives $x^2 - 8x + 3 - n = 0$ with the discriminant $D = 64 - 4(3 - n) = 52 + 4n$.
7. d) A tangent means $D = 0$, so $n = -13$. The double solution is $x = \dfrac{8}{2} = 4$, the y-coordinate is $4 \cdot 4 - 13 = 3$; check: $f(4) = 16 - 16 + 3 = 3$.
8. Answer: a) $(0, 3)$ and $(3, 0)$; c) $x \in (0, 3)$; d) $n = -13$, the point of contact is $(4, 3)$.

**Točkovanje:** a) 1 mark for the x-coordinates $0$ and $3$, 1 mark for both points; b) 1 mark for the graph of $f$ (zeros, vertex, direction), 1 mark for the graph of $g$ (zeros, vertex, direction); c) 1 mark for $(0, 3)$; d) 1 mark for $n = -13$ from the condition $D = 0$, 1 mark for the point of contact $(4, 3)$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The functions $f(x) = x^2 - 4$ and $g(x) = -x^2 + 2x + 8$ are given.

a) Calculate the intersections of the graphs of the functions $f$ and $g$. (2 marks)
b) Draw the graphs of both functions in the same coordinate system. Mark the zeros, the vertices and the intersections. (2 marks)
c) Solve the system of inequalities $f(x) < 0$ and $g(x) \ge 5$. (3 marks)
d) Find all $x$ for which $0 \le f(x) \le g(x)$ holds, and explain the result with the graph. (3 marks)

**Rešitev:**

1. a) $x^2 - 4 = -x^2 + 2x + 8$ gives $2x^2 - 2x - 12 = 0$, so $x^2 - x - 6 = 0$ and $(x - 3)(x + 2) = 0$: $x = -2$ or $x = 3$.
2. a) $f(-2) = 0$ and $f(3) = 5$, so the intersections are $(-2, 0)$ and $(3, 5)$.
3. b) The graph of $f$: zeros $-2$ and $2$, vertex $(0, -4)$, opens upwards. The graph of $g$: from $x^2 - 2x - 8 = (x + 2)(x - 4) = 0$ the zeros $-2$ and $4$, vertex $(1, 9)$, opens downwards. The graphs intersect at $(-2, 0)$ and $(3, 5)$.
4. c) $f(x) < 0$: the parabola $f$ is below the axis between the zeros, $x \in (-2, 2)$.
5. c) $g(x) \ge 5$: $-x^2 + 2x + 3 \ge 0$, so $x^2 - 2x - 3 \le 0$ and $(x + 1)(x - 3) \le 0$, $x \in [-1, 3]$.
6. c) Intersection: $x \in [-1, 2)$. The number $-1$ is included, because $f(-1) = -3 < 0$ and $g(-1) = 5$ hold; the number $2$ is not, because $f(2) = 0$.
7. d) $f(x) \ge 0$: outside the zeros, including the zeros, $x \in (-\infty, -2] \cup [2, \infty)$.
8. d) $f(x) \le g(x)$: $x^2 - x - 6 \le 0$, $x \in [-2, 3]$ (between the intersections of the graphs).
9. d) The intersection is $\{-2\} \cup [2, 3]$. On the graph: the parabola $f$ is on or above the $x$-axis and at the same time on or below the graph of $g$ only at the common zero $-2$ and on the arc from the zero $2$ to the intersection $(3, 5)$.
10. Answer: a) $(-2, 0)$ and $(3, 5)$; c) $[-1, 2)$; d) $\{-2\} \cup [2, 3]$.

**Točkovanje:** a) 1 mark for the x-coordinates $-2$ and $3$, 1 mark for both points; b) 1 mark for the graph of $f$, 1 mark for the graph of $g$ (zeros, vertex, direction); c) 1 mark for $(-2, 2)$, 1 mark for $[-1, 3]$, 1 mark for the intersection $[-1, 2)$ with the correct endpoints; d) 1 mark for $f(x) \ge 0$, 1 mark for $f(x) \le g(x)$, 1 mark for $\{-2\} \cup [2, 3]$ (including the isolated point $-2$).

### Oral question 1

:::premisli
Explain how we find the intersections of the parabola $y = ax^2 + bx + c$ and the line $y = kx + n$, and what the discriminant tells us about them.
---
An intersection lies on both graphs, so we set the right-hand sides equal and get the quadratic equation $ax^2 + (b - k)x + (c - n) = 0$. Its solutions are the x-coordinates of the intersections, and we get the y-coordinates by substituting into the equation of the line. When $D > 0$ there are two intersections and the line is a secant. When $D = 0$ there is one common point and the line is a tangent. When $D < 0$ there are no common points and the line is a non-intersecting line.
:::

### Oral question 2

:::premisli
Give an example of two parabolas that have exactly one common point, and explain why this is so.
---
The parabolas $y = x^2$ and $y = x^2 + 2x - 4$ have exactly one common point. When we set the right-hand sides equal, the $x^2$ term cancels out and the linear equation $2x - 4 = 0$ remains, with the single solution $x = 2$. The common point is $(2, 4)$. Parabolas with different leading coefficients have exactly one common point when the quadratic equation we get by setting the rules equal has the discriminant $0$.
:::

### Oral question 3

:::premisli
(Higher Level) What is the solution of a system of quadratic inequalities, and how do we find it?
---
The solution of the system is all the real numbers that satisfy all the inequalities of the system at the same time. We solve each inequality separately with a sketch of the parabola and write the solution with intervals. We draw the solutions on the same number line and take their intersection, not their union. An endpoint belongs to the solution of the system only if all the inequalities include it.
:::

## Drugače: Kot zgodba

The next day Lara talks to the man who maintains the cable car. “What if we lower the cable?” she asks. Together they imagine the line $y = 0.5x + n$ and slowly lower it.

When $n = 6$ the ball flies below the cable and does not hit it: the equation $x^2 - 15x + 60 = 0$ has no real solution, $D = -15$. When they lower the cable to $n = 5.625$, the ball just touches it at the point $(7.5, 9.375)$: $D = 0$. When $n = 5$, however, the ball meets it twice: the equation $x^2 - 15x + 50 = 0$ has $D = 25$ and the solutions $x = 5$ and $x = 10$. The ball reaches it for the first time at the point $(5, 7.5)$ and for the second time at the point $(10, 10)$.

The story has three endings, just like the discriminant: a non-intersecting line, a tangent, a secant. The maintenance man is glad that the cable is staying at $n = 6$.

## Drugače: Korak za korakom s številkami

The intersections of the parabola $y = x^2 - 2x + 3$ and the line $y = 2x$:

1. We set them equal: the equation $x^2 - 2x + 3 = 2x$.
2. Everything to the left: the equation $x^2 - 4x + 3 = 0$.
3. Discriminant: $D = 16 - 12 = 4 > 0$, two intersections.
4. The factorisation $(x - 1)(x - 3) = 0$: $x = 1$ or $x = 3$.
5. The y-coordinates from the line: $2 \cdot 1 = 2$ and $2 \cdot 3 = 6$. The points are $(1, 2)$ and $(3, 6)$.

**A system step by step (Higher Level).** The system $x^2 - 9 \le 0$ and $x^2 + x - 2 > 0$:

1. First: $(x - 3)(x + 3) \le 0$, the solution is between the zeros with the endpoints included: $[-3, 3]$.
2. Second: $(x + 2)(x - 1) > 0$, the solution is outside the zeros without the endpoints: $(-\infty, -2) \cup (1, \infty)$.
3. Intersection: the numbers that are in both sets.

:::risba premica
opis: A number line from −4 to 4. Two parts are shaded: from −3 to −2 and from 1 to 3. There are filled circles at −3 and 3 (included) and open circles at −2 and 1 (not included).
od: -4
do: 4
interval: -3 .. -2 | part 1 | modra
interval: 1 .. 3 | part 2 | modra
točka: -3 | −3
točka: -2 | −2 | prazna
točka: 1 | 1 | prazna
točka: 3 | 3
:::

4. Solution: $x \in [-3, -2) \cup (1, 3]$.

## Preveri se

? Which line differs from the other three in its position relative to the parabola $y = x^2$?
- $y = 2x - 1$
~ The equation $x^2 - 2x + 1 = 0$ has $D = 0$: the line is a tangent, just like two of the others.
- $y = -4x - 4$
~ The negative gradient does not matter. The equation $x^2 + 4x + 4 = 0$ has $D = 0$, so this line is a tangent too.
- $y = 6x - 9$
~ Steepness does not decide. The equation $x^2 - 6x + 9 = 0$ has $D = 0$, the line is a tangent.
+ $y = x + 2$
> The equation $x^2 - x - 2 = 0$ has $D = 9 > 0$, so $y = x + 2$ is a secant (intersections $(-1, 1)$ and $(2, 4)$). The other three are tangents.

? (no calculator) The parabola $y = x^2 - 3x + 1$ and the line $y = 2x - 3$ intersect at two points. Enter the y-coordinate of the one with the larger x-coordinate.
= 5 | 0
~ 4 | This is the x-coordinate $x = 4$. An intersection is a point: you get the y-coordinate by substituting into the equation of the line, $2 \cdot 4 - 3 = 5$.
~ -1 | This is the y-coordinate of the intersection with the smaller x-coordinate, $x = 1$.
> The equation $x^2 - 5x + 4 = 0$ has the solutions $1$ and $4$. At $x = 4$ we have $y = 2 \cdot 4 - 3 = 5$; check on the parabola: $16 - 12 + 1 = 5$.

? The picture shows the parabola $y = x^2$ and the line $y = 2x + n$. As we lower the line (decrease $n$), its intersections with the parabola move closer together. For which $n$ do they merge into one point?
:::risba graf
opis: The blue parabola y = x² and the orange line y = 2x + n. In the app you change n with a slider; the chosen value is n = {n}. At the starting value n = 2 the line meets the parabola at two points.
x: -3 .. 4 | 1 | x
y: -4 .. 10 | 2 | y
drsnik: n | -3 .. 3 | 0,5 | 2 | intercept n
f: x^2 | modra
f: 2*x + n | oranžna
podnapis: The parabola y = x² and the line y = 2x + n for n = {n}
:::
= -1 | 0
~ 1 | You got the sign wrong when moving the terms. The equation is $x^2 - 2x - n = 0$, so $D = 4 + 4n$.
~ 0 | When $n = 0$ the line still has two common points with the parabola, $(0, 0)$ and $(2, 4)$.
> The equation $x^2 = 2x + n$, or $x^2 - 2x - n = 0$, has $D = 4 + 4n$. The intersections merge when $D = 0$, so $n = -1$; then the line is a tangent with the point of contact $(1, 1)$.

? (Higher Level) Miha is solving the system $x^2 - 4 < 0$ and $x^2 - 3x \ge 0$. Step 1: the first inequality has the solution $(-2, 2)$. Step 2: the second inequality has the solution $[0, 3]$. Step 3: the intersection is $[0, 2)$. Which step is wrong?
- Step 1
~ Step 1 is correct: the parabola $y = x^2 - 4$ is below the axis between the zeros $-2$ and $2$, and the endpoints drop out because the inequality is strict.
+ Step 2
- Step 3
~ The intersection of the sets from steps 1 and 2 is indeed $[0, 2)$. The mistake comes earlier, so this result is wrong too.
- None, the solution is correct.
~ Test with $x = 1$: $1 - 3 = -2$, which is not $\ge 0$. So the number $1$ is not a solution, although it is in $[0, 2)$.
> The parabola $y = x^2 - 3x$ opens upwards, so $x(x - 3) \ge 0$ outside the zeros: $(-\infty, 0] \cup [3, \infty)$. The correct intersection with $(-2, 2)$ is $(-2, 0]$.

? Put the steps for finding the intersections of a parabola and a line in order.
1. You set the right-hand sides of the equations of the parabola and the line equal.
2. You move all the terms to one side, so that the other side is $0$.
3. From the discriminant you find out how many intersections there are.
4. You solve the quadratic equation and get the x-coordinates.
5. You substitute the x-coordinates into the equation of the line and get the y-coordinates.
> You can calculate the discriminant only once the equation is in the form $ax^2 + bx + c = 0$. You get the y-coordinate at the end, when you know the x-coordinate.

:::simboli
a, b, c | coefficients of the parabola $y = ax^2 + bx + c$ | | | $a \ne 0$
k | gradient of the line | | |
n | y-intercept of the line (intercept on the $y$-axis) | | |
D | discriminant of the equation for the intersections | D = (b - k)^2 - 4a(c - n) | | determines the number of intersections
x | x-coordinate (in Lara's case the horizontal distance) | | |
y | y-coordinate (in Lara's case the height) | | |
f, g | functions whose graphs we intersect | | |
x_1, x_2 | zeros of the quadratic trinomial | | | $x_1 < x_2$
:::

<<RACUN
resi: -0.1*x^2+2*x=0 | x | 0, 20
resi: -0.1*x^2+2*x=0.5*x | x | 0, 15
vrednost: 0.5*15 | 7.5
resi: x^2-2*x-3=-x^2+4*x+5 | x | -1, 4
resi: x^2+1=x^2-2*x+5 | x | 2
neenacba: x^2-2*x-3<=0 | x | [-1, 3]
neenacba: -x^2+4*x+5>0 | x | (-1, 5)
resi: x^2-4*x+5=x+1 | x | 1, 4
resi: x^2+2*x-1=-x^2+3 | x | -2, 1
resi: -0.1*x^2+2*x=0.5*x+6 | x | none
resi: 225-40*n=0 | n | 5.625
vrednost: -0.1*7.5^2+2*7.5 | 9.375
neenacba: x^2-x-6<0 | x | (-2, 3)
neenacba: x^2-4*x>=0 | x | (-oo, 0] U [4, oo)
resi: x^2-15*x+50=0 | x | 5, 10
neenacba: x^2+x-2>0 | x | (-oo, -2) U (1, oo)
resi: x^2-3*x+1=2*x-3 | x | 1, 4
resi: 4+4*n=0 | n | -1
neenacba: x^2-3*x>=0 | x | (-oo, 0] U [3, oo)
resi: 2*x^2+x-3=3*x+1 | x | -1, 2
vrednost: 3*(-1)+1 | -2
vrednost: 3*2+1 | 7
resi: x^2-4*x+3=-x^2+2*x+3 | x | 0, 3
resi: x^2-4*x+3=0 | x | 1, 3
vrednost: 2^2-4*2+3 | -1
resi: -x^2+2*x+3=0 | x | -1, 3
vrednost: -(1^2)+2*1+3 | 4
neenacba: x^2-4*x+3<-x^2+2*x+3 | x | (0, 3)
resi: 52+4*n=0 | n | -13
resi: x^2-4*x+3=4*x-13 | x | 4
vrednost: 4*4-13 | 3
resi: x^2-4=-x^2+2*x+8 | x | -2, 3
vrednost: 3^2-4 | 5
resi: -x^2+2*x+8=0 | x | -2, 4
vrednost: -(1^2)+2*1+8 | 9
neenacba: x^2-4<0 | x | (-2, 2)
neenacba: -x^2+2*x+8>=5 | x | [-1, 3]
neenacba: x^2-4>=0 | x | (-oo, -2] U [2, oo)
neenacba: x^2-4<=-x^2+2*x+8 | x | [-2, 3]
resi: x^2=x^2+2*x-4 | x | 2
>>
