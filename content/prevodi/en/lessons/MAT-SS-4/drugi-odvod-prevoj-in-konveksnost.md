---
izvirnik: bdb200096305
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) The Matura tests the second derivative, convexity, concavity and points of inflection only at Higher Level.*

At the astronomy club you launched a model rocket and used the recording to draw a graph of its height $h$ against time $t$. At first the graph rises more and more steeply, then more and more gently, and at the top it levels out.

Do an experiment. Draw such a curve on a sheet of paper, take a ruler and place it against the curve in several places as a tangent, so that it only touches it. On the lower part the curve lies **above** the ruler, on the upper part **below** it. But at one single place the ruler **crosses** the curve: on one side the curve is below it, on the other above it.

That is exactly where the rocket was moving fastest: the ruler is steepest there, and the gradient of the tangent is the velocity. The first derivative tells you whether the graph is increasing. How the graph is curved, and where the curvature reverses, is what the **second derivative** tells you. With it you can calculate this point without a ruler.

## Razlaga

**1. The derivative of the derivative.** The derivative $f'$ is again a function, so we can differentiate it once more. We get the **second derivative** $f''$:

$$f''(x) = \bigl(f'(x)\bigr)'$$

For $f(x) = x^3$ we have $f'(x) = 3x^2$ and $f''(x) = 6x$. The second derivative tells you how fast the gradient of the tangent changes. For the rocket $h'$ is the velocity and $h''$ the acceleration.

**2. Three graphs, one pattern.** Compare three familiar functions. For each one place a ruler (tangent) anywhere on the graph and write down whether the graph is above or below the tangent (from left to right).

| $f(x)$ | $f''(x)$ | graph |
|---|---|---|
| $x^2$ | $2 > 0$ | above |
| $-x^2$ | $-2 < 0$ | below |
| $x^3$ | $6x$ | below, then above |

Where $f''$ is positive, the graph lies above its tangents. Where it is negative, it lies below them. Why? For $f'' > 0$ the derivative $f'$ is increasing, the gradients of the tangents grow as $x$ increases, and the graph bends upwards, away from the tangent.

**3. The names.** A function is **convex** on an interval if its graph there lies above each of its tangents (a “cup” shape, $\cup$). It is **concave** if the graph lies below its tangents (a “dome” shape, $\cap$). For a twice differentiable function:

- $f''(x) > 0$ on an interval: $f$ is convex there;
- $f''(x) < 0$ on an interval: $f$ is concave there.

:::premisli
The function $g(x) = \ln x$ is always increasing. Predict: is it convex or concave? Check with the second derivative.
---
Concave. $g'(x) = \frac{1}{x}$ and $g''(x) = -\frac{1}{x^2} < 0$ for every $x > 0$. Whether a function increases is determined by the sign of the **first** derivative, and its curvature by the sign of the **second**. The graph of $\ln x$ rises more and more slowly, so it lies below its tangents.
:::

**4. Point of inflection.** A point on a graph where convexity changes to concavity (or the other way round) is a **point of inflection**, or an **inflection point**. There the tangent crosses the graph, like the ruler in the experiment.

The picture shows the graph of $f(x) = x^3 - 3x$ with three tangents.

:::risba graf
opis: The graph of the function f(x) = x³ − 3x for x from −2.5 to 2.5 and three dashed tangents. The tangent y = 2 at the point A(−1, 2) lies above the graph. The tangent y = −2 at the point B(1, −2) lies below the graph. The tangent y = −3x at the point P(0, 0) crosses the graph: to the left of P the graph is below it, to the right above it.
x: -2,5 .. 2,5 | 1 | x
y: -4 .. 4 | 1 | y
f: x^3 - 3*x | modra debelo
f: 2 | oranžna črtkano | -2 .. 0
f: -2 | zelena črtkano | 0 .. 2
f: -3*x | rdeča črtkano | -1,2 .. 1,2
točka: -1; 2 | A | nad
točka: 1; -2 | B | pod
točka: 0; 0 | P | desno
:::

Here $f''(x) = 6x$. To the left of $0$ it is negative (the graph is concave, the tangent at $A$ is above the graph), to the right positive (the graph is convex, the tangent at $B$ is below the graph). At $P(0, 0)$ it changes sign: this is a point of inflection.

The rule: at a point of inflection $f''$ **changes sign**. So if $f''(x_0)$ exists, $f''(x_0) = 0$. You therefore look for points of inflection among the zeros of the second derivative, and then check the change of sign.

:::premisli
For $f(x) = x^4$ we have $f''(x) = 12x^2$ and $f''(0) = 0$. Does the graph have a point of inflection at $(0, 0)$? First picture the graph of $x^4$, then check the sign of $f''$ to the left and right of $0$.
---
No. $12x^2 > 0$ on both sides of the zero, so $x^4$ is convex everywhere and has a minimum at $(0, 0)$. The condition $f''(x_0) = 0$ is **necessary but not sufficient**: the change of sign is what decides.
:::

**5. A point of inflection is usually not a stationary point.** At a point of inflection $f''$ changes sign, so $f'$ is increasing on one side and decreasing on the other. The gradient of the tangent there is the largest or smallest in the neighbourhood: $f'$ has an extremum. Only exceptionally is the tangent horizontal (for $x^3$ at $0$). For the rocket the point of inflection of the height graph is the moment of greatest velocity, not the top of the flight.

**6. The second derivative and extrema.** From the lesson Using the derivative you know that a stationary point $a$ is an extremum if $f'$ changes sign. The second derivative often tells you this faster:

- $f'(a) = 0$ and $f''(a) > 0$: around $a$ the graph is a cup, and at $a$ there is a **minimum**;
- $f'(a) = 0$ and $f''(a) < 0$: the graph is a dome, and at $a$ there is a **maximum**;
- $f'(a) = 0$ and $f''(a) = 0$: the second derivative test is inconclusive. For $x^4$, $-x^4$ and $x^3$ there is at $0$ a minimum, a maximum and no extremum respectively. Go back to the sign of $f'$.

**7. The simulation below**, “The derivative and the shape of the graph”, shows the function $x^3 - 3x$ and below it the graph of the derivative $f'$. Slowly move the point $x_0$ from $-2$ to $2$ and watch the point on the lower graph. The value of $f'$ first falls, at $x_0 = 0$ it reaches its smallest value $-3$, then it rises again. There the tangent crosses the graph: this is the point of inflection.

## Rešeni primeri

### Example 1 (easier): one point of inflection

Determine where the function $f(x) = x^3 - 3x^2 + 2$ is convex and where it is concave, and find its point of inflection.

**Podatki:** $f(x) = x^3 - 3x^2 + 2$, defined for all real $x$
**Iščemo:** the intervals of convexity and concavity, the point of inflection $T$

:::formula
$f''(x) > 0$: convex; $f''(x) < 0$: concave; point of inflection where $f''$ changes sign.
:::

**Rešitev:**

1. First derivative: $f'(x) = 3x^2 - 6x$.
2. Second derivative: $f''(x) = 6x - 6 = 6(x - 1)$.
3. We solve the equation $6x - 6 = 0$: $x = 1$, the only candidate for a point of inflection.
4. We check the sign on each side: $f''(0) = -6 < 0$, $f''(2) = 6 > 0$. The sign changes.
5. The y-coordinate of the point of inflection: $f(1) = 1 - 3 + 2 = 0$.
6. Answer: $f$ is concave on $(-\infty, 1)$ and convex on $(1, \infty)$; the point of inflection is $T(1, 0)$.

### Example 2: two points of inflection and the type of extrema

For $f(x) = x^4 - 6x^2$ find the points of inflection and the intervals of convexity. Then use the second derivative to determine the type of the stationary points.

**Podatki:** $f(x) = x^4 - 6x^2$, defined for all real $x$
**Iščemo:** the points of inflection, the intervals of convexity and concavity, the type of the extrema

:::formula
Point of inflection: $f''$ changes sign. Extremum: $f'(a) = 0$ and $f''(a) > 0$ (minimum) or $f''(a) < 0$ (maximum).
:::

**Rešitev:**

1. $f'(x) = 4x^3 - 12x = 4x(x^2 - 3)$.
2. $f''(x) = 12x^2 - 12 = 12(x - 1)(x + 1)$, the zeros are $x = -1$ and $x = 1$.
3. The sign of $f''$ on the intervals: $f''(-2) = 36 > 0$, $f''(0) = -12 < 0$, $f''(2) = 36 > 0$. It changes at each zero.
4. The y-coordinates: $f(1) = 1 - 6 = -5$ and likewise $f(-1) = -5$, because the function is even.
5. Stationary points from $f'(x) = 0$: $x = 0$ and $x = \pm\sqrt{3}$.
6. $f''(0) = -12 < 0$, so there is a maximum $f(0) = 0$ at $0$. $f''(\sqrt{3}) = 12 \cdot 3 - 12 = 24 > 0$, so there are minima $f(\pm\sqrt{3}) = 9 - 18 = -9$ at $\pm\sqrt{3}$.
7. Answer: $f$ is convex on $(-\infty, -1)$ and on $(1, \infty)$, and concave on $(-1, 1)$; the points of inflection are $T_1(-1, -5)$ and $T_2(1, -5)$. The maximum is $(0, 0)$, the minima are $(-\sqrt{3}, -9)$ and $(\sqrt{3}, -9)$.

### Example 3 (harder): when does the rocket move fastest?

The height of a model rocket in the first four seconds of flight is described by the simplified model $h(t) = 6t^2 - t^3$ (height in metres, time in seconds). When does the rocket rise fastest, at what velocity, and at what height is it then? What is the graph of $h$ like before and after this moment?

**Podatki:** $h(t) = 6t^2 - t^3$ in $\mathrm{m}$, $t$ in $\mathrm{s}$, $0 \le t \le 4\,\mathrm{s}$
**Iščemo:** the time $t$ of the greatest velocity, the velocity $v$, the height $h$ at that time, the shape of the graph

:::formula
$v(t) = h'(t)$, the acceleration is $h''(t)$. If $h''$ changes sign only once on the interval, from $+$ to $-$, the velocity is greatest there: this is the point of inflection of the graph of $h$.
:::

**Rešitev:**

1. Velocity: $v(t) = h'(t) = 12t - 3t^2$.
2. Acceleration: $h''(t) = 12 - 6t$.
3. We solve the equation $12 - 6t = 0$: $t = 2\,\mathrm{s}$. For $t < 2$ we have $h''(t) > 0$ (the rocket is speeding up, the graph of $h$ is convex), for $t > 2$ we have $h''(t) < 0$ (the rocket is slowing down, the graph is concave).
4. The velocity then: $v(2) = 12 \cdot 2 - 3 \cdot 4 = 12$, that is $12\,\mathrm{m/s}$.
5. The endpoints for comparison: $v(0) = 0$ and $v(4) = 48 - 48 = 0$, both less than $12\,\mathrm{m/s}$.
6. Height: $h(2) = 6 \cdot 4 - 8 = 16$, that is $16\,\mathrm{m}$.
7. Answer: the rocket rises fastest after $2\,\mathrm{s}$, with a velocity of $12\,\mathrm{m/s}$, at a height of $16\,\mathrm{m}$. The point $(2, 16)$ is the point of inflection of the height graph: before it the graph is convex, after it concave. The top of the flight at $t = 4\,\mathrm{s}$ is not a point of inflection but a maximum.

### Example 4: your turn

For $f(x) = x\,e^{-x}$ use the second derivative to determine the type of the stationary point, and find the point of inflection.

**Podatki:** $f(x) = x\,e^{-x}$, defined for all real $x$
**Iščemo:** the type of extremum, the point of inflection $T$

:::formula
$(u\,w)' = u'\,w + u\,w'$; point of inflection where $f''$ changes sign.
:::

**Rešitev:**

1. By the product rule: $f'(x) = e^{-x} - x\,e^{-x} = (1 - x)\,e^{-x}$. The stationary point is $x = 1$.
2. Once more: $f''(x) = -e^{-x} - (1 - x)\,e^{-x} = (x - 2)\,e^{-x}$.
3. Since $e^{-x} > 0$, $f''$ has the sign of the expression $x - 2$. Finish it yourself: the type of extremum at $x = 1$ and the point of inflection.

:::premisli
What is there at $x = 1$, and where is the point of inflection?
---
$f''(1) = -e^{-1} < 0$, so at $x = 1$ there is a maximum $f(1) = e^{-1} \approx 0.37$. $f''$ changes sign at $x = 2$ (negative to the left, positive to the right), so the point of inflection is $T(2, 2e^{-2}) \approx (2, 0.27)$. To the left of $2$ the function $f$ is concave, to the right convex.
:::

## Pogoste napake

- **“$f''(x_0) = 0$, so there is a point of inflection there.”** For $x^4$ we have $f''(0) = 0$, but $f'' = 12x^2$ is positive on both sides, so there is no point of inflection (there is a minimum there). A zero of $f''$ is only a candidate. Always check whether $f''$ changes sign.
- **“The function is increasing, so it is convex.”** Increasing is the sign of $f'$, curvature the sign of $f''$. The function $\ln x$ is increasing and concave, $e^{-x}$ is decreasing and convex. For the shape always calculate $f''$.
- **“The point of inflection is where the tangent is horizontal.”** Anyone who solves $f'(x) = 0$ finds stationary points, not points of inflection. At a point of inflection $f'$ has an extremum, so you solve $f''(x) = 0$ there. For the rocket this is the moment of greatest velocity, not the top.
- **A point of inflection where the function is not defined.** For $f(x) = \frac{1}{x}$ we have $f''(x) = \frac{2}{x^3}$, which changes sign at $0$. But there is no point on the graph there, so there is no point of inflection. A point of inflection is always a point $(x_0, f(x_0))$ of the graph.
- **“If $f''(a) = 0$, there is no extremum.”** For $f'(a) = 0$ and $f''(a) = 0$ the second derivative tells you nothing: $x^4$ has a minimum at $0$, $x^3$ has no extremum. The sign of $f'$ around $a$ decides.

## Povzetek

The **second derivative** is the derivative of the derivative:

$$f''(x) = \bigl(f'(x)\bigr)'$$

- It tells you how the gradient of the tangent changes (for motion: acceleration).

| $f''$ | function | shape |
|:-:|:-:|:-:|
| $> 0$ | convex | $\cup$ |
| $< 0$ | concave | $\cap$ |

- The graph of a convex function lies above its tangents, that of a concave function below them.

- A **point of inflection** is a point of the graph where convexity and concavity swap.
- At a point of inflection $f''$ changes sign and the tangent crosses the graph.
- $f''(x_0) = 0$ is only a **necessary** condition: for $x^4$ there is no point of inflection at $0$.
- **Finding a point of inflection**: $f''$, the zeros of $f''$, the sign on the intervals, the y-coordinate $f(x_0)$.

**Test for an extremum** when $f'(a) = 0$:

| $f''(a)$ | at $a$ there is |
|:-:|:-:|
| $> 0$ | a minimum |
| $< 0$ | a maximum |
| $= 0$ | the test is inconclusive |

## Ponovitev

**Formule**
- $f''(x) = \bigl(f'(x)\bigr)'$ (learn by heart)
- $f'' > 0$: convex ($\cup$); $f'' < 0$: concave ($\cap$) (learn by heart)
- Point of inflection: $f''(x_0) = 0$ and $f''$ changes sign (learn by heart)
- $f'(a) = 0$ and $f''(a) > 0$: minimum (learn by heart)
- $f'(a) = 0$ and $f''(a) < 0$: maximum (learn by heart)

**Postopek**
1. Calculate $f'$ and $f''$.
2. Solve $f''(x) = 0$.
3. Determine the sign of $f''$ on the intervals between the zeros.
4. Where $f''$ changes sign and $f(x_0)$ is defined, the point of inflection is $(x_0, f(x_0))$.

**Pazi na**
- A zero of $f''$ is only a candidate: for $x^4$ there is no point of inflection at $0$.
- For a point of inflection you solve $f''(x) = 0$, not $f'(x) = 0$.
- $f'$ tells you about increasing, $f''$ about convexity.

## Za maturo

### Question 1 (Higher Level): shorter structured question, 8 marks, Paper 1 (no calculator)

The function $f(x) = x^4 - 4x^3 + 10$ is given.

a) Calculate $f'(x)$ and $f''(x)$. (2 marks)
b) Determine the intervals on which $f$ is convex or concave, and the points of inflection of the function $f$. (3 marks)
c) Find the stationary points of the function $f$ and determine their type. Explain why the second derivative test is inconclusive at one of them. (3 marks)

**Rešitev:**

1. a) $f'(x) = 4x^3 - 12x^2 = 4x^2(x - 3)$.
2. a) $f''(x) = 12x^2 - 24x = 12x(x - 2)$.
3. b) The zeros of the second derivative are $x = 0$ and $x = 2$. Sign: $f''(-1) = 36 > 0$, $f''(1) = -12 < 0$, $f''(3) = 36 > 0$.
4. b) $f$ is convex on $(-\infty, 0)$ and on $(2, \infty)$, and concave on $(0, 2)$. At both zeros $f''$ changes sign.
5. b) $f(0) = 10$ and $f(2) = 16 - 32 + 10 = -6$, so the points of inflection are $P_1(0, 10)$ and $P_2(2, -6)$.
6. c) From $4x^2(x - 3) = 0$ we get the stationary points $x = 0$ and $x = 3$.
7. c) $f''(3) = 108 - 72 = 36 > 0$, so at $x = 3$ there is a local minimum $f(3) = 81 - 108 + 10 = -17$, the point $(3, -17)$.
8. c) $f''(0) = 0$, so the second derivative test is inconclusive. The expression $4x^2(x - 3)$ is negative both to the left and to the right of $0$, $f'$ does not change sign, so there is no extremum at $x = 0$: the point $(0, 10)$ is a point of inflection with a horizontal tangent.
9. Answer: $f$ is convex on $(-\infty, 0)$ and $(2, \infty)$, and concave on $(0, 2)$; the points of inflection are $P_1(0, 10)$ and $P_2(2, -6)$; the local minimum is $(3, -17)$, and there is no extremum at $x = 0$.

**Točkovanje:** a) 1 mark for $f'$, 1 mark for $f''$; b) 1 mark for the zeros of $f''$ with the change of sign checked, 1 mark for the intervals of convexity and concavity, 1 mark for both points of inflection with their y-coordinates; c) 1 mark for the stationary points, 1 mark for the minimum $(3, -17)$ with justification, 1 mark for justifying that there is no extremum at $x = 0$ (at $f''(0) = 0$ the test is inconclusive, $f'$ does not change sign).

### Question 2 (Higher Level): structured question, 10 marks, Paper 2 (with a calculator)

The function $f(x) = (x^2 - 3)\,e^x$ is given. Round results that are not integers to two decimal places.

a) Calculate $f'(x)$ and $f''(x)$ and write both as a product of a polynomial and $e^x$. (2 marks)
b) Find the stationary points of the function $f$ and determine their type with the second derivative. (3 marks)
c) Calculate the points of inflection of the function $f$ and justify that they really are points of inflection. (3 marks)
d) Write down the intervals on which $f$ is convex or concave. (2 marks)

**Rešitev:**

1. a) By the product rule: $f'(x) = 2x\,e^x + (x^2 - 3)\,e^x = (x^2 + 2x - 3)\,e^x$.
2. a) Once more: $f''(x) = (2x + 2)\,e^x + (x^2 + 2x - 3)\,e^x = (x^2 + 4x - 1)\,e^x$.
3. b) Since $e^x > 0$, $f'(x) = 0$ exactly when $x^2 + 2x - 3 = (x + 3)(x - 1) = 0$, that is at $x = -3$ and $x = 1$.
4. b) $f''(-3) = (9 - 12 - 1)\,e^{-3} = -4e^{-3} < 0$: a local maximum $f(-3) = 6e^{-3} \doteq 0.2987$, the point $(-3, 0.30)$.
5. b) $f''(1) = 4e > 0$: a local minimum $f(1) = -2e \doteq -5.4366$, the point $(1, -5.44)$.
6. c) $f''(x) = 0$ when $x^2 + 4x - 1 = 0$: $x_{1{,}2} = -2 \pm \sqrt{5}$, so $x_1 \doteq -4.2361$ and $x_2 \doteq 0.2361$.
7. c) The zeros of the quadratic polynomial are simple, so $x^2 + 4x - 1$ changes sign at both of them; the factor $e^x > 0$ does not change the sign, so $f''$ changes sign as well. Both points are points of inflection.
8. c) $f(x_1) = (6 + 4\sqrt{5})\,e^{-2 - \sqrt{5}} \doteq 0.2162$ and $f(x_2) = (6 - 4\sqrt{5})\,e^{-2 + \sqrt{5}} \doteq -3.7282$. The points of inflection are $P_1(-4.24, 0.22)$ and $P_2(0.24, -3.73)$.
9. d) The polynomial $x^2 + 4x - 1$ is negative between its zeros and positive outside them. So $f$ is convex on $(-\infty, -2 - \sqrt{5})$ and on $(-2 + \sqrt{5}, \infty)$, and concave on $(-2 - \sqrt{5}, -2 + \sqrt{5})$, approximately on $(-4.24, 0.24)$.
10. Answer: maximum $(-3, 0.30)$, minimum $(1, -5.44)$, points of inflection $P_1(-4.24, 0.22)$ and $P_2(0.24, -3.73)$; $f$ is concave between the points of inflection and convex outside this interval.

**Točkovanje:** a) 1 mark for $f'$, 1 mark for $f''$; b) 1 mark for $x = -3$ and $x = 1$, 1 mark for the maximum with justification and y-coordinate, 1 mark for the minimum with justification and y-coordinate; c) 1 mark for the x-coordinates $-2 \pm \sqrt{5}$, 1 mark for justifying the change of sign, 1 mark for the y-coordinates; d) 1 mark for the intervals of convexity, 1 mark for the interval of concavity.

### Oral question 1

:::premisli
(Higher Level) When is a function convex on an interval and when is it concave, and how do you find this out with the second derivative?
---
A function is convex on an interval if its graph there lies above each of its tangents, and concave if it lies below them. For a twice differentiable function: if $f''(x) > 0$ on an interval, $f$ is convex there. If $f''(x) < 0$ on an interval, $f$ is concave there. The reason is that for $f'' > 0$ the derivative $f'$ is increasing, the gradients of the tangents grow and the graph bends upwards, away from the tangents.
:::

### Oral question 2

:::premisli
(Higher Level) What is a point of inflection of a function and how do you find it? Give an example showing that a zero of the second derivative is not necessarily a point of inflection.
---
A point of inflection is a point of the graph where convexity changes to concavity or the other way round; the tangent at that point crosses the graph. At a point of inflection the second derivative changes sign, so $f''(x_0) = 0$ there, if $f''(x_0)$ exists. You look for points of inflection among the zeros of the second derivative and check for each whether $f''$ changes sign there. For $f(x) = x^4$ we have $f''(0) = 0$, but $f''(x) = 12x^2$ is positive on both sides, so at $(0, 0)$ there is no point of inflection but a minimum.
:::

### Oral question 3

:::premisli
(Higher Level) How do you use the second derivative to find the type of extremum at a stationary point, and when does this test not decide?
---
Let $a$ be a stationary point, so $f'(a) = 0$. If $f''(a) > 0$, there is a local minimum at $a$: $f'$ is increasing at $a$, so it is negative just to the left of $a$ and positive just to the right. If $f''(a) < 0$, there is a local maximum at $a$, because $f'$ passes from positive to negative values there. If $f''(a) = 0$, the test is inconclusive: $x^4$, $-x^4$ and $x^3$ have at $0$ a minimum, a maximum and no extremum respectively, so you look at the sign of $f'$ to the left and right of $a$.
:::

## Drugače: Korak za korakom s številkami

Compare $x^3$ and $x^4$ near the point $0$, where $f''(0) = 0$ for both. Calculate the second derivative a little to the left and a little to the right; $(x^3)'' = 6x$ and $(x^4)'' = 12x^2$.

| $x$ | $(x^3)''$ | $(x^4)''$ |
|---|---|---|
| $-0.1$ | $-0.6$ | $0.12$ |
| $0$ | $0$ | $0$ |
| $0.1$ | $0.6$ | $0.12$ |

1. For $x^3$ the sign changes from $-$ to $+$: there is a point of inflection at $(0, 0)$.
2. For $x^4$ the sign is $+$ on both sides: there is no point of inflection, the function is convex everywhere.
3. Check with the tangent: the tangent to $x^3$ at $0$ is the $x$-axis. The value $(-0.1)^3 = -0.001$ is below it, $0.1^3 = 0.001$ above it: the tangent really does cross the graph.
4. For $x^4$ both values $0.0001$ are above the $x$-axis: the graph lies above the tangent, which does not cross it.

## Drugače: Kot zgodba

A rover is driving across the landscape of Mars with the profile $y = f(x)$, from left to right. First it drives into a hollow. At the bottom it is almost horizontal, then its nose rises more and more. The gradient is growing, which is $f'' > 0$: the landscape here is convex, a cup.

The slope takes it to a place where its nose is raised the most, while the vehicle is still climbing. From here on the gradient gets smaller: the rover is approaching the ridge and its nose slowly drops towards the horizontal. Now $f'' < 0$: the landscape is concave, a dome.

The place where the nose was raised the most is the point of inflection. The slope was not horizontal there, it was steepest. A camera fixed to the rover parallel to the ground would for a moment look exactly along the tangent there and see the ground below it on one side and above it on the other.

## Preveri se

? On some interval $f''(x) < 0$. What is certainly true of the graph of the function $f$ on this interval?
- The function is decreasing on the interval.
~ Decreasing is the sign of the first derivative ($f' < 0$). The sign of the second derivative tells you the curvature.
+ The graph is concave: it lies below its tangents.
- The graph is convex: it lies above its tangents.
~ You swapped the names: the graph lies above its tangents (a cup) when $f'' > 0$.
> $f'' < 0$ means that the derivative $f'$ is decreasing, the gradients of the tangents get smaller and the graph bends downwards, below its tangents. The function itself can be increasing or decreasing.

? The picture shows the graph of the **derivative** $f'$ of a function $f$, not the graph of $f$. From the graph estimate the x-coordinate of the point of inflection of the function $f$ (to one decimal place).
:::risba graf
opis: The graph of the derivative f′ (not of the function f). A parabola opening upwards crosses the x-axis at approximately 0.4 and 2.6; its vertex lies below the x-axis, exactly halfway between these two zeros, at y = −1.25.
x: -1 .. 4 | 1 | x
y: -2 .. 5 | 1 | y
f: x^2 - 3*x + 1 | modra debelo
napis: 3,3; 4 | f′ | levo
:::
= 1.5 | 0.1
~ 0.4 | That is a zero of $f'$, so a stationary point of the function $f$ (there is an extremum there), not a point of inflection.
~ 2.6 | That is a zero of $f'$: there $f$ has an extremum. The point of inflection is where $f'$ has an extremum.
> At a point of inflection $f'$ has an extremum. The lowest point of the parabola is halfway between the zeros, at $x = 1.5$. To the left of it $f'$ is decreasing ($f'' < 0$), to the right increasing ($f'' > 0$).

? Why does the function $f(x) = x^4$ have no point of inflection at $(0, 0)$, even though $f''(0) = 0$?
- Because $f'(0) = 0$, and there cannot be a point of inflection at a stationary point.
~ There can be: $x^3$ has a horizontal tangent and a point of inflection at $0$. The sign of $f''$ decides, not that of $f'$.
+ Because $f''(x) = 12x^2$ is positive on both sides of the zero, so the curvature does not change.
- Because a point of inflection exists only where $f''(x_0) \ne 0$.
~ Just the opposite: if $f''(x_0)$ exists, then at a point of inflection always $f''(x_0) = 0$. This condition is necessary but not sufficient.
> A point of inflection requires a change of sign of $f''$. For $x^4$, $f''$ is positive to the left and right of $0$, the graph is convex everywhere and has a minimum at $0$.

? (no calculator) For which value of the parameter $k$ does the function $f(x) = x^3 + k x^2 + 1$ have a point of inflection at $x = 2$?
= -6 | 0
~ -3 | You solved $f'(2) = 0$ and got a stationary point. For a point of inflection you solve $f''(2) = 0$.
~ 6 | The sign: from $12 + 2k = 0$ it follows that $k = -6$.
> $f''(x) = 6x + 2k$. From $f''(2) = 12 + 2k = 0$ it follows that $k = -6$. Then $f''(x) = 6x - 12$, which really does change sign at $x = 2$.

? Suppose the brightness $L(t)$ of a distant supernova falls after its peak, at first faster and faster, then more and more slowly. What is true of the graph of $L$ at the moment $t_0$ when the brightness is falling fastest?
- $L$ has a minimum at $t_0$, because $L'(t_0) = 0$.
~ $L'(t_0) = 0$ would mean that the brightness is not changing at that moment. When it is falling fastest, $L'$ is at its most negative, not $0$.
- $L''(t_0) < 0$, because the brightness is falling.
~ The sign of $L'$, not of $L''$, tells you whether it is falling. Before $t_0$ the second derivative $L''$ is negative, after it positive.
+ The graph has a point of inflection at $t_0$: $L''$ changes sign from $-$ to $+$.
> As long as the fall is speeding up, $L'$ is getting smaller ($L'' < 0$, concave graph); then the fall eases off ($L'' > 0$, convex graph). The change is a point of inflection, where $L'$ has a minimum.

<<RACUN
odvod: x^3-3*x^2+2 | x | 3*x^2-6*x
odvod: 3*x^2-6*x | x | 6*x-6
resi: 6*x-6=0 | x | 1
vrednost: 1^3-3*1^2+2 | 0
odvod: x^4-6*x^2 | x | 4*x^3-12*x
odvod: 4*x^3-12*x | x | 12*x^2-12
resi: 12*x^2-12=0 | x | -1, 1
neenacba: 12*x^2-12<0 | x | (-1, 1)
resi: 4*x^3-12*x=0 | x | -sqrt(3), 0, sqrt(3)
vrednost: (sqrt(3))^4-6*(sqrt(3))^2 | -9
vrednost: 12*(sqrt(3))^2-12 | 24
odvod: 6*t^2-t^3 | t | 12*t-3*t^2
odvod: 12*t-3*t^2 | t | 12-6*t
resi: 12-6*t=0 | t | 2
vrednost: 12*2-3*2^2 | 12
vrednost: 6*2^2-2^3 | 16
odvod: x*exp(-x) | x | (1-x)*exp(-x)
odvod: (1-x)*exp(-x) | x | (x-2)*exp(-x)
vrednost: exp(-1) | 0.37
vrednost: 2*exp(-2) | 0.27
odvod: ln(x) | x | 1/x
odvod: 1/x | x | -1/x^2
odvod: x^2-3*x+1 | x | 2*x-3
resi: 2*x-3=0 | x | 1.5
resi: 6*2+2*k=0 | k | -6
odvod: x^4-4*x^3+10 | x | 4*x^3-12*x^2
odvod: 4*x^3-12*x^2 | x | 12*x^2-24*x
resi: 12*x^2-24*x=0 | x | 0, 2
neenacba: 12*x^2-24*x<0 | x | (0, 2)
vrednost: 2^4-4*2^3+10 | -6
resi: 4*x^3-12*x^2=0 | x | 0, 3
vrednost: 12*3^2-24*3 | 36
vrednost: 3^4-4*3^3+10 | -17
odvod: (x^2-3)*exp(x) | x | (x^2+2*x-3)*exp(x)
odvod: (x^2+2*x-3)*exp(x) | x | (x^2+4*x-1)*exp(x)
resi: x^2+2*x-3=0 | x | -3, 1
vrednost: (9-12-1)*exp(-3) | -4*exp(-3)
vrednost: ((-3)^2-3)*exp(-3) | 0.2987
vrednost: (1-3)*exp(1) | -5.4366
resi: x^2+4*x-1=0 | x | -2-sqrt(5), -2+sqrt(5)
vrednost: (6+4*sqrt(5))*exp(-2-sqrt(5)) | 0.2162
vrednost: (6-4*sqrt(5))*exp(-2+sqrt(5)) | -3.7282
neenacba: x^2+4*x-1<0 | x | (-2-sqrt(5), -2+sqrt(5))
>>

:::simboli
f | function | | | 
f' | first derivative of the function | | | gradient of the tangent
f'' | second derivative of the function | f''(x) = \bigl(f'(x)\bigr)' | | its sign tells you the curvature
x | independent variable | | | 
x_0 | x-coordinate of a candidate for a point of inflection | | | 
a | x-coordinate of a stationary point | f'(a) = 0 | | 
h | height of the rocket | h(t) = 6t^2 - t^3 | m | 
t | time since launch | | s | 
v | velocity at which the rocket rises | v = h' | m/s | 
u | first factor of a product | | | in Example 4 $u = x$
u' | derivative of the first factor | | | 
w | second factor of a product | | | in Example 4 $w = e^{-x}$
k | parameter in the function | | | 
:::
