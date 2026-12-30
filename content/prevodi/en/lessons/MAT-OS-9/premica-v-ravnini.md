---
izvirnik: f9b0331c5f8c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a battery-powered toy, for example a small model of a Mars rover, and lay a tape measure on the floor beside it. Once the rover is already moving steadily along the tape, a friend starts the stopwatch. At $2\,\text{s}$ and at $6\,\text{s}$ you write down which mark the rover is at: $50\,\text{cm}$ and $110\,\text{cm}$.

Only two measurements. And yet with them you can answer questions that you did not measure. Where was the rover when the stopwatch started? Where will it be after $10$ seconds? Will another rover ever catch up with it? It is enough to get the **equation of a line** from two points and to be able to recognise **parallel lines**.

We reason in the same way with a real rover on Mars. If it drives steadily, two messages about its position let us calculate where it will be in a few minutes.

## Razlaga

**1. A pattern in the measurements.** The friend also measured at $4\,\text{s}$ and at $8\,\text{s}$. Let the time be $x$ and the position of the rover along the tape $y$.

| time $x$ (s) | position $y$ (cm) |
|---|---|
| $2$ | $50$ |
| $4$ | $80$ |
| $6$ | $110$ |
| $8$ | $140$ |

In every $2$ seconds the position increases by $30\,\text{cm}$, so in every second by $15\,\text{cm}$. Choose any two rows and divide the change in position by the change in time:

- from $2\,\text{s}$ to $6\,\text{s}$: $\dfrac{110 - 50}{6 - 2} = \dfrac{60}{4} = 15$,
- from $4\,\text{s}$ to $8\,\text{s}$: $\dfrac{140 - 80}{8 - 4} = \dfrac{60}{4} = 15$,
- from $2\,\text{s}$ to $8\,\text{s}$: $\dfrac{140 - 50}{8 - 2} = \dfrac{90}{6} = 15$.

Every time you get $15$. This is the familiar **gradient** $k$: it tells you by how much $y$ changes when $x$ increases by $1$.

**2. The rule for the gradient.** Let the points $A(x_1, y_1)$ and $B(x_2, y_2)$ lie on the same line and let $x_1 \ne x_2$. Then

$$k = \frac{y_2 - y_1}{x_2 - x_1}$$

The numerator tells us how far we move up (or down), the denominator how far to the right.

:::premisli
Do you get a different $k$ if you take $(6, 110)$ as the first point and $(2, 50)$ as the second? Make a prediction, then calculate.
---
No. $\dfrac{50 - 110}{2 - 6} = \dfrac{-60}{-4} = 15$. Both differences change sign, and the quotient stays the same. You only have to make sure that you subtract in the **same** order in the numerator and in the denominator.
:::

If $x_1 = x_2$, we would be dividing by $0$. Such a line is vertical, and we write it as $x = x_1$. It is not the graph of a linear function and has no gradient.

**3. The y-intercept $n$.** Where was the rover at $0\,\text{s}$? From $2\,\text{s}$ we go $2$ seconds back, so $50 - 2 \cdot 15 = 20$. You get the same if you substitute $k = 15$ and the point $(2, 50)$ into $y = kx + n$: $50 = 15 \cdot 2 + n$, so $n = 20$. The equation is $y = 15x + 20$. Check with the point $(8, 140)$: $15 \cdot 8 + 20 = 140$. So the number $n$ is the value of $y$ at $x = 0$, which is why we call it the y-intercept.

**4. The procedure for the equation of a line through two points.**

1. Calculate $k = \dfrac{y_2 - y_1}{x_2 - x_1}$.
2. Substitute $k$ and the coordinates of the first point into $y = kx + n$ and calculate $n$.
3. Write down $y = kx + n$.
4. Check with the second point.

**5. Parallel lines.** We put two more rovers on the floor. Rover B moves as fast as A, but at $0\,\text{s}$ it is at the mark $50\,\text{cm}$: $y = 15x + 50$. Rover C is at the mark $0$ at $0\,\text{s}$, but it moves faster: $y = 20x$.

:::risba graf
opis: Graph of the positions of three rovers. The horizontal axis is time from 0 to 10 seconds, the vertical axis is position from 0 to 200 centimetres. Line A passes through (0, 20) and (8, 140). Line B is parallel to line A, 30 cm higher, and passes through (0, 50). Line C is steeper, passes through the origin and crosses line A at the point (4, 80).
x: 0 .. 10 | 1 | x (s)
y: 0 .. 200 | 20 | y (cm)
f: 15*x + 20 | modra
f: 15*x + 50 | oranžna črtkano
f: 20*x | zelena
točka: 4; 80 | (4, 80) | desno
napis: 8; 140 | A | pod desno
napis: 2; 80 | B | nad levo
napis: 9; 180 | C | desno
podnapis: A and B have the same k = 15 and are parallel; C has k = 20 and crosses A.
:::

At every $x$, rover B is $15x + 50 - (15x + 20) = 30$ centimetres ahead of A. The difference does not change, so they never meet: the lines are **parallel**. Rover C, however, gains $5\,\text{cm}$ every second. It catches up with A when $20x = 15x + 20$, that is at $x = 4$, at the mark $80\,\text{cm}$.

The rule: the lines $y = k_1 x + n_1$ and $y = k_2 x + n_2$ are parallel exactly when they have the same gradient:

$$k_1 = k_2$$

If in addition $n_1 \ne n_2$, the lines are different and have no common points. If $n_1 = n_2$ as well, they are one and the same line (the lines coincide); we count coinciding lines as parallel too. Two lines with different gradients intersect at exactly one point.

:::premisli
Rover D moves at a speed of $15\,\text{cm/s}$ and at $0\,\text{s}$ it is at the mark $0\,\text{cm}$. Will it ever meet rover A? If not, by how many centimetres will it be behind the whole time?
---
It will not. Line D is $y = 15x$: it has the same $k$ as A, but a different $n$. The lines are parallel; D is $20\,\text{cm}$ behind A the whole time.
:::

**6. A line through a point, parallel to a given line.** You copy the gradient from the given line, and you calculate $n$ by substituting the given point into $y = kx + n$.

In the simulation below, “A line through two points”, drag the points $A$ and $B$ so that $B$ is $2$ to the right of and $4$ higher than $A$. Then move both points, but keep this shift between them: $k = 2$ does not change. Also choose “Parallel line” and notice that the line through $C$ always has the same $k$ as the line $AB$.

## Rešeni primeri

### Example 1 (easier): parallelism

Which of the lines $y = 3x - 2$, $y = -3x + 1$, $y = 3x + 4$ is parallel to the line $y = 3x + 1$?

**Podatki:** the given line $y = 3x + 1$; the lines $y = 3x - 2$, $y = -3x + 1$ and $y = 3x + 4$
**Iščemo:** the lines parallel to the given line

:::formula
Two lines are parallel when they have the same gradient: $k_1 = k_2$.
:::

**Rešitev:**

1. Only the gradient determines parallelism. The given line has $k = 3$.
2. The line $y = 3x - 2$ has $k = 3$, so it is parallel.
3. The line $y = -3x + 1$ has $k = -3$. This is not equal to $3$, so it is not parallel. Because it has the same $n$, it crosses the given line on the $y$-axis, at the point $(0, 1)$.
4. The line $y = 3x + 4$ has $k = 3$, so it is parallel.
5. Answer: the lines parallel to the given line are $y = 3x - 2$ and $y = 3x + 4$.

### Example 2: a line through two points

Find the equation of the line through the points $A(-2, 5)$ and $B(4, -1)$.

**Podatki:** $A(-2, 5)$, $B(4, -1)$
**Iščemo:** the equation of the line $y = kx + n$

:::formula
$k = \dfrac{y_2 - y_1}{x_2 - x_1}$, then $n$ from $y_1 = k x_1 + n$
:::

**Rešitev:**

1. The gradient: $k = \dfrac{-1 - 5}{4 - (-2)} = \dfrac{-6}{6} = -1$. Be careful when subtracting a negative number: $4 - (-2) = 6$.
2. The y-intercept: we substitute $A(-2, 5)$, because it is the first point: $5 = (-1) \cdot (-2) + n$, so $5 = 2 + n$ and $n = 3$.
3. The equation: $y = -x + 3$.
4. Check with the point $B$: $-4 + 3 = -1$ ✓.
5. Answer: the line through $A$ and $B$ has the equation $y = -x + 3$.

### Example 3 (harder): a rover on Mars

A rover stands a few metres from the landing module. At time $t = 0$ it sets off and moves steadily away from the module. After $2$ minutes it is $7\,\text{m}$ from the module, and after $6$ minutes $15\,\text{m}$. How many metres from the module was it standing? After how many minutes will it be $25\,\text{m}$ from the module?

**Podatki:** $t_1 = 2\,\text{min}$, $d_1 = 7\,\text{m}$; $t_2 = 6\,\text{min}$, $d_2 = 15\,\text{m}$; the motion is uniform; target distance $25\,\text{m}$
**Iščemo:** the distance $n$ at $t = 0$ and the time $t$ when $d = 25\,\text{m}$

:::formula
$k = \dfrac{d_2 - d_1}{t_2 - t_1}$ and $d = kt + n$
:::

**Rešitev:**

1. Time is the independent quantity, distance the dependent one. The measurements are the points $(2, 7)$ and $(6, 15)$.
2. $k = \dfrac{15 - 7}{6 - 2} = \dfrac{8}{4} = 2$. Because the drive is uniform, the rover moves away by the same $2\,\text{m}$ every minute.
3. We substitute the first point: $7 = 2 \cdot 2 + n$, so $n = 3$. At $t = 0$ the rover was $3\,\text{m}$ from the module.
4. The equation is $d = 2t + 3$. Check: $2 \cdot 6 + 3 = 15$ ✓.
5. Now $d = 25$ is known and we are looking for $t$: $25 = 2t + 3$, so $2t = 22$ and $t = 11$.
6. Answer: the rover was standing $3\,\text{m}$ from the module; it will be $25\,\text{m}$ away after $11$ minutes.

### Example 4 – your turn

Find the equation of the line $q$ that is parallel to the line $p\colon y = -x + 3$ from Example 2 and passes through the point $C(1, 4)$.

**Podatki:** $p\colon y = -x + 3$, $C(1, 4)$
**Iščemo:** the equation of the line $q$

:::formula
A parallel line has the same gradient as $p$; we get $n$ from $y = kx + n$ by substituting the point $C$.
:::

**Rešitev:**

1. The line $q$ is parallel to the line $p$, so it has $k = -1$.
2. Substitute $k = -1$ and $C(1, 4)$ into $y = kx + n$, calculate $n$ and write down the equation. Then check.

:::premisli
What is $n$ and what is the equation of the line $q$?
---
$4 = -1 \cdot 1 + n$, so $n = 5$ and $q\colon y = -x + 5$. Check: $-1 + 5 = 4$ ✓. The gradients are the same but the $n$ are different, so $q$ and $p$ are not the same line.
:::

## Pogoste napake

- **Inverted fraction.** If you calculate $\dfrac{x_2 - x_1}{y_2 - y_1}$, then for $(3, 10)$ and $(7, 22)$ you get the number $\dfrac{1}{3}$ instead of $k = 3$. You always write the change in $y$ (up) in the numerator and the change in $x$ (right) in the denominator.
- **Mixed order.** With $y_2 - y_1$ in the numerator but $x_1 - x_2$ in the denominator, you get the opposite sign. Start both differences from the same point.
- **Forgetting to divide.** The difference in $y$ alone is not the gradient: it tells you by how much $y$ changes over the whole way to the right, not per step of $1$. You must divide by the difference in $x$.
- **$n$ is simply the $y$-coordinate of the point.** For the point $(1, 5)$ this is not true in general: $n$ is the value of $y$ at $x = 0$. It is true only if the point lies on the $y$-axis, for example $(0, 4)$, or if the line is horizontal ($k = 0$). Otherwise calculate $n$ by substituting.
- **Parallel = same $n$.** Parallel lines have the same $k$. With the same $n$ and different $k$, the lines cross on the $y$-axis.

## Povzetek

- A line: $y = kx + n$, where $k$ is the gradient and $n$ the y-intercept.
- Through the points $A(x_1, y_1)$ and $B(x_2, y_2)$ with $x_1 \ne x_2$, $k = \dfrac{y_2 - y_1}{x_2 - x_1}$; for $x_1 = x_2$ the line is vertical, $x = x_1$.
- You get $n$ by substituting the coordinates of one point into $y = kx + n$. Check the result with the other point.
- Two lines are parallel exactly when they have the same gradient: $k_1 = k_2$. If their $n$ are different they have no common point; if they are the same, the lines coincide.
- A parallel line through a given point: you copy $k$ and calculate $n$ from the point.

## Drugače: Korak za korakom s številkami

Find the equation of the line through $A(2, 1)$ and $B(6, 9)$.

| Step | What we do | Calculation |
|---|---|---|
| 1 | Difference in $y$ | $9 - 1 = 8$ |
| 2 | Difference in $x$ | $6 - 2 = 4$ |
| 3 | Gradient | $k = 8 : 4 = 2$ |
| 4 | We substitute $A$ and $k$ | $1 = 2 \cdot 2 + n$ |
| 5 | We calculate $n$ | $1 = 4 + n$, so $n = -3$ |
| 6 | Equation | $y = 2x - 3$ |
| 7 | We check $B$ | $2 \cdot 6 - 3 = 9$ ✓ |

The parallel line through $C(0, 4)$ has $k = 2$, and because $C$ is on the $y$-axis, $n = 4$. So $y = 2x + 4$.

## Drugače: Kot zgodba

In the control centre of a space agency, Ana and Bor are tracking two probes flying away from the Earth. In this story both fly uniformly. For probe A they already have the equation $d = 40t + 10$, where $d$ is the distance in thousands of kilometres and $t$ is the time in hours. For probe B they have only two measurements: after $1$ hour it is $70$ thousand km away, after $3$ hours $150$ thousand km.

“B is further away now, but A will catch up with it,” Ana guesses. Bor calculates. The gradient for B is $\dfrac{150 - 70}{3 - 1} = \dfrac{80}{2} = 40$, the same as for A. From $70 = 40 \cdot 1 + n$ he gets $n = 30$, so $d = 40t + 30$.

“It won't,” says Bor. “Both move away by $40$ thousand km every hour. The lines have the same $k$, so they are parallel. B is $20$ thousand km ahead of A the whole time.” Ana draws both lines on a grid and indeed gets two parallel lines that do not meet anywhere.

## Drugače: Bolj natančno

**Why does the formula for $k$ hold?** Let the points $A(x_1, y_1)$ and $B(x_2, y_2)$ be on the line $y = kx + n$. Then
$$y_1 = kx_1 + n \quad \text{and} \quad y_2 = kx_2 + n.$$
From the second equation we subtract the first:
$$y_2 - y_1 = k(x_2 - x_1).$$
If $x_2 \ne x_1$, we divide by $x_2 - x_1$ and get
$$k = \frac{y_2 - y_1}{x_2 - x_1}.$$

**Why are two lines with the same $k$ and different $n$ parallel?** They would have a common point at the $x$ where the values are equal: $kx + n_1 = kx + n_2$. We subtract $kx$ and get $n_1 = n_2$. This is a contradiction if $n_1 \ne n_2$, so there is no common point. But if $n_1 = n_2$, the lines are one and the same.

## Preveri se

? Which table of points belongs to a line that is parallel to the line $y = 2x + 1$ and is not the same line?
- $(0, 1)$, $(1, 4)$, $(2, 7)$
~ Here the value of $y$ increases by $3$ per step, so $k = 3$. The same start $n = 1$ is not enough for the lines to be parallel.
+ $(0, 4)$, $(1, 6)$, $(2, 8)$
- $(0, 4)$, $(1, 5)$, $(2, 6)$
~ Here $y$ increases by only $1$ per step, so $k = 1$. The points lie on a line, but it is not parallel.
> For $(0, 4)$, $(1, 6)$, $(2, 8)$, $y$ increases by $2$ for every step to the right, so $k = 2$ as for the given line, and $n = 4 \ne 1$. The line is $y = 2x + 4$.

? A rover is $10\,\text{m}$ from the module after $3$ minutes, and $22\,\text{m}$ after $7$ minutes. It drives steadily. Approximately how far away will it be after $20$ minutes?
- approximately $16\,\text{m}$
~ You get this with the inverted fraction $\dfrac{7 - 3}{22 - 10} = \dfrac{1}{3}$. The change in $y$ (distance) goes in the numerator.
+ approximately $60\,\text{m}$
- approximately $210\,\text{m}$
~ Here the difference $22 - 10 = 12$ itself was taken as $k$, without dividing by $7 - 3 = 4$.
> $k = \dfrac{22 - 10}{7 - 3} = 3$, and from $10 = 3 \cdot 3 + n$ we get $n = 1$. After $20$ minutes: $3 \cdot 20 + 1 = 61$, so approximately $60\,\text{m}$.

? Why do the lines $y = 2x + 3$ and $y = 2x - 1$ have no common point?
- Because their $n$ are different.
~ Different $n$ are not enough: $y = x + 3$ and $y = 2x - 1$ have different $n$, yet they intersect at the point $(4, 7)$.
- Because one lies above the $x$-axis and the other below it.
~ Both lines cross the $x$-axis and have points above it and below it. The position relative to the axis does not decide.
+ Because at every $x$ their values differ by the same number $4$.
> At every $x$ we have $(2x + 3) - (2x - 1) = 4$. The difference is never $0$, so there is no common point. This is true because they have the same $k = 2$.

? The line through the points $(1, 2)$ and $(3, a)$ is parallel to the line $y = 3x$. What is $a$?
- $5$
~ The gradient $3$ gives the change per step of $1$ to the right. From $x = 1$ to $x = 3$ there are two steps, so the second coordinate increases by $6$, not by $3$.
- $9$
~ This is a point on the line $y = 3x$. The line we are looking for has the same $k$ but must pass through $(1, 2)$, so $n = -1$.
+ $8$
> A parallel line has $k = 3$, so $\dfrac{a - 2}{3 - 1} = 3$. Hence $a - 2 = 6$ and $a = 8$. The line is $y = 3x - 1$.

? Probe A moves away from the Earth according to the rule $d = 30t + 5$ ($d$ in thousands of km, $t$ in hours). Probe B flies equally fast and is $80$ thousand km away after $2$ hours. Which equation holds for B?
- $d = 30t + 80$
~ The distance $80$ itself was taken as $n$. It is valid at $t = 2$, not at $t = 0$.
- $d = 40t$
~ This is direct proportion $\dfrac{80}{2} = 40$, as if the probe had started on the Earth. But equal speed means $k = 30$.
+ $d = 30t + 20$
> Equal speed means the same $k = 30$. From $80 = 30 \cdot 2 + n$ we get $n = 20$. The lines are parallel: B is $15$ thousand km ahead of A the whole time.

:::simboli
y | dependent variable (ordinate of a point) | y = kx + n | |
x | independent variable (abscissa of a point) | | |
k | gradient of the line | k = \frac{y_2 - y_1}{x_2 - x_1} | | tells you by how much $y$ changes per step of $1$ to the right
n | y-intercept (where the line meets the y-axis) | | | the value of $y$ at $x = 0$
k_1, k_2 | gradients of two lines | | | equal for parallel lines
n_1, n_2 | y-intercepts of two lines | | |
x_1, x_2 | abscissas of two points on the line | | | $x_1 \ne x_2$
y_1, y_2 | ordinates of two points on the line | | |
d | distance (of the rover from the module or of the probe from the Earth) | d = kt + n | | in Example 3 in m, for the probes in thousands of km
t | time from the start of the motion | | | in Example 3 in min, for the probes in h
d_1, d_2 | distances at the first and second measurement | | m
t_1, t_2 | times of the first and second measurement | | min
p | the given line from Example 2 | y = -x + 3 | |
C | the given point through which the parallel line passes | | | $C(1, 4)$
:::
