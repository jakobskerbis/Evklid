---
izvirnik: 88aca6b7c327
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A baker sells croissants for $1\,€$ each and sells $300$ of them every day. He has found that every $10$ cents of price increase costs him $20$ customers. So at $1.50\,€$ he would sell only $200$.

A surprise: at both prices he earns exactly the same, $300\,€$ per day. Fifty per cent more expensive, the same money. Even stranger, there is a price *between* them at which he earns more than at either.

Where is this price and how do we find it without guessing? The derivative gives the answer. From it we can read where a function is increasing, where it is decreasing and where it reaches its peak. In the same way shopkeepers look for the best price, manufacturers for the cheapest packaging and engineers for the lowest consumption.

## Razlaga

**A table instead of a formula.** Let $x$ be the price of a croissant in euros. Every euro of price increase drives away $200$ customers ($20$ for every $10$ cents), so $300 - 200(x - 1) = 500 - 200x$ croissants are sold. The revenue is the price times the number sold (price and revenue in euros):

| price $x$ | number sold | revenue |
|---|---|---|
| $1.00$ | $300$ | $300.00$ |
| $1.10$ | $280$ | $308.00$ |
| $1.20$ | $260$ | $312.00$ |
| $1.25$ | $250$ | $312.50$ |
| $1.30$ | $240$ | $312.00$ |
| $1.40$ | $220$ | $308.00$ |
| $1.50$ | $200$ | $300.00$ |

The revenue first rises, then falls. The peak is at $1.25\,€$. Around the peak the numbers hardly change: at $1.20\,€$ and $1.30\,€$ the revenue is the same.

**A picture of the graph.** Plot the points from the table. You get an arch that rises, levels out for an instant at the top and then descends. On the left slope a tangent would point upwards, on the right slope downwards. And what about the very top?

:::premisli
What is the gradient of the tangent at the top of the arch? Why exactly that much?
---
It equals $0$. To the left of the peak the gradients are positive, to the right negative. When the sign changes, the gradient passes through $0$ and the tangent is horizontal.
:::

**The tangent.** From the lesson on the derivative you know that $f'(a)$ is the gradient of the tangent to the graph at the point $\bigl(a, f(a)\bigr)$. The line through this point with this gradient has the equation

$$y = f(a) + f'(a)\,(x - a)$$

For the croissants the revenue is $R(x) = 500x - 200x^2$ and $R'(x) = 500 - 400x$. At a price of $1\,€$ we have $R'(1) = 100$. The tangent there is $y = 300 + 100(x - 1)$, or $y = 100x + 200$. The number $100$ tells us: for a small price increase the revenue rises by approximately $100\,€$ per euro of price increase, that is, by approximately $1\,€$ for every cent.

**The normal.** The normal is the line through the point of tangency, perpendicular to the tangent. The product of the gradients of perpendicular lines is $-1$, so for $k_t = f'(a) \ne 0$ the normal has gradient $k_n = -\frac{1}{k_t}$ and equation

$$y = f(a) - \frac{1}{f'(a)}\,(x - a)$$

For $f'(a) = 0$ the normal is the vertical line $x = a$.

**The angle between curves.** The angle between the graphs of $f$ and $g$ at the intersection with x-coordinate $x_0$ is the angle between the tangents at this point. With $k_1 = f'(x_0)$ and $k_2 = g'(x_0)$ we have

$$\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$$

where $1 + k_1 k_2 \ne 0$ and $0^\circ \le \varphi < 90^\circ$. For $k_1 k_2 = -1$ the denominator is $1 + k_1 k_2 = 0$, so the formula does not apply: the tangents are perpendicular and the curves intersect **at right angles** ($\varphi = 90^\circ$). For $k_1 = k_2$ they touch ($\varphi = 0^\circ$).

**Increasing and decreasing.** The sign of the derivative tells us the direction of the graph:

- $f'(x) > 0$ on an interval: the function is **increasing** there,
- $f'(x) < 0$ on an interval: the function is **decreasing** there.

For the croissants we draw a number line for the price and above it the signs of $R'$:

:::risba premica
opis: A number line for the price x from €1.00 to €1.50. From 1.00 to 1.25, R′(x) > 0 and the revenue is increasing; at 1.25, R′(x) = 0 and there is a peak; from 1.25 to 1.50, R′(x) < 0 and the revenue is decreasing.
od: 1
do: 1,5
korak: 0,05
oznake: 0,25
oznaka: 1 | 1,00
oznaka: 1,5 | 1,50
interval: 1 .. 1,25 | R′ > 0 | zelena
interval: 1,25 .. 1,5 | R′ < 0 | rdeča
točka: 1,25 | peak | oranžna
podnapis: Price x in euros. To the left of 1.25 the revenue R is increasing, to the right it is decreasing; at 1.25, R′(x) = 0 and there is a peak.
:::

**Extrema.** A point at which $f'(a) = 0$ is called a **stationary point**. If the derivative changes sign there from $+$ to $-$, the function has a **local maximum** there; if from $-$ to $+$, a **local minimum**. The common name is **extremum**. Local means “the largest (or smallest) in the neighbourhood”, not necessarily the largest or smallest overall.

In the simulation below, “Derivative, increasing and extrema”, drag the point along the graph from left to right. Watch where the tangent is horizontal and what sign the derivative has just before this point and just after it.

:::premisli
The function $f(x) = x^3$ has $f'(0) = 0$. Does it have an extremum at $x = 0$? Predict before you calculate.
---
It does not. $f'(x) = 3x^2$ is positive to the left and right of $0$, the sign does not change. The function is increasing all the time; at the point $0$ it only levels out for an instant (a “terrace”).
:::

**Optimisation problem.** In a word problem you first set up a function of one variable that you want to make as large or as small as possible. Then you determine which values of the variable make sense (a price cannot be negative, the number of items cannot be less than zero). Finally you find the stationary points, check the sign of the derivative and also compare the values at the ends of the interval.

## Rešeni primeri

### Example 1 (easier): the tangent

Write the equation of the tangent to the graph of the function $f(x) = x^3 - 3x$ at the point with x-coordinate $a = 2$.

**Podatki:** $f(x) = x^3 - 3x$, $a = 2$
**Iščemo:** the equation of the tangent $y = kx + n$

:::formula
$y = f(a) + f'(a)\,(x - a)$
:::

**Rešitev:**

1. The y-coordinate of the point of tangency: $f(2) = 8 - 6 = 2$, the point is $(2, 2)$.
2. We differentiate: $f'(x) = 3x^2 - 3$, and only then substitute $2$.
3. Gradient: $f'(2) = 12 - 3 = 9$.
4. We substitute: $y = 2 + 9(x - 2) = 9x - 16$.
5. Answer: the equation of the tangent is $y = 9x - 16$.

### Example 2: where it is increasing and where the extrema are

For $f(x) = x^3 - 3x^2 - 9x + 2$ determine where it is increasing and where it is decreasing, and calculate the local extrema.

**Podatki:** $f(x) = x^3 - 3x^2 - 9x + 2$, defined for all real numbers
**Iščemo:** intervals of increase and decrease, local extrema

:::formula
$f'(x) > 0$: increasing, $f'(x) < 0$: decreasing; an extremum where $f'$ changes sign
:::

**Rešitev:**

1. Derivative: $f'(x) = 3x^2 - 6x - 9 = 3(x + 1)(x - 3)$.
2. The stationary points are $x_1 = -1$ and $x_2 = 3$, because one of the factors equals $0$ there.
3. We check the sign with one test point in each interval, in order $-2$, $0$ and $4$:

| interval | $f'$ | $f$ |
|---|---|---|
| $(-\infty, -1)$ | $15 > 0$ | increasing |
| $(-1, 3)$ | $-9 < 0$ | decreasing |
| $(3, \infty)$ | $15 > 0$ | increasing |

4. At $-1$ the sign changes from $+$ to $-$: local maximum $f(-1) = -1 - 3 + 9 + 2 = 7$.
5. At $3$ it changes from $-$ to $+$: local minimum $f(3) = 27 - 27 - 27 + 2 = -25$.
6. Answer: $f$ is increasing on $(-\infty, -1)$ and $(3, \infty)$ and decreasing on $(-1, 3)$; the local maximum is $T_1(-1, 7)$, the local minimum $T_2(3, -25)$.

### Example 3 (harder): the best price in an online shop

An online shop buys headphones for $20\,€$. If it sells them at a price of $c$ euros, it sells $600 - 10c$ pairs per week. At what price is the weekly profit greatest, and how much is it?

**Podatki:** purchase price $20\,€$ per pair, sales $600 - 10c$ pairs per week at price $c$ [€]
**Iščemo:** the price $c$ with the greatest profit $D$, and this profit

:::formula
$D(c) = (c - 20)(600 - 10c)$, then $D'(c) = 0$
:::

**Rešitev:**

1. The profit per pair is $c - 20$, so $D(c) = (c - 20)(600 - 10c) = -10c^2 + 800c - 12000$.
2. Prices that make sense: $c \ge 20$ (otherwise there is a loss on each pair) and $600 - 10c \ge 0$, so $c \le 60$.
3. Derivative: $D'(c) = -20c + 800$; $D'(c) = 0$ at $c = 40$.
4. Sign: $D'(30) = 200 > 0$, $D'(50) = -200 < 0$, so there is a maximum at $40$.
5. At the ends $D(20) = 0$ and $D(60) = 0$, which is less.
6. At $c = 40$ it sells $600 - 400 = 200$ pairs, $D(40) = 20 \cdot 200 = 4000$.
7. Answer: the greatest profit, $4000\,€$ per week, is reached at a price of $40\,€$.

### Example 4: your turn

The shop needs open boxes. From a square sheet of cardboard with side $30\,\mathrm{cm}$ it cuts a square with side $x$ out of each corner and folds up the edges. For which $x$ does the box have the greatest volume?

**Podatki:** side of the cardboard $30\,\mathrm{cm}$, squares cut out with side $x$ [cm]
**Iščemo:** $x$ with the greatest volume $V$, and this volume

:::formula
$V(x) = x\,(30 - 2x)^2$, $\ 0 < x < 15$
:::

**Rešitev:**

1. The base is a square with side $30 - 2x$, the height is $x$, so $V(x) = x(30 - 2x)^2$.
2. By the product rule: $V'(x) = (30 - 2x)^2 + x \cdot 2(30 - 2x) \cdot (-2)$, where $(-2)$ is the derivative of the inner function by the chain rule.
   So $V'(x) = (30 - 2x)^2 - 4x(30 - 2x)$; we take out the common factor $(30 - 2x)$ and get $V'(x) = (30 - 2x)(30 - 6x)$.
3. Inside the interval $V'(x) = 0$ only at $x = 5$; $x = 15$ is the end of the interval, where there is no box.
4. Check the sign and calculate the volume yourself:

:::premisli
Is there really a maximum at $x = 5$, and what is the volume?
---
For $x = 4$ both factors are positive, $V' > 0$; for $x = 6$ we have $30 - 6x < 0$, $V' < 0$. The sign goes from $+$ to $-$, so it is a maximum. $V(5) = 5 \cdot 20^2 = 2000\,\mathrm{cm^3}$, which is $2$ litres.
:::

### Example 5: normal and angle of intersection

The parabolas $f(x) = x^2$ and $g(x) = 2 - x^2$ intersect at $T(1, 1)$. (a) Write the equation of the normal to the graph of $f$ at $T$. (b) Calculate the angle between the parabolas at $T$.

**Podatki:** $f(x) = x^2$, $g(x) = 2 - x^2$, $T(1, 1)$
**Iščemo:** (a) the normal $y = kx + n$, (b) the angle $\varphi$

:::formula
$k_n = -\frac{1}{f'(a)}$; $\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$
:::

**Rešitev:**

1. $f'(x) = 2x$ and $g'(x) = -2x$, so $k_1 = f'(1) = 2$ and $k_2 = g'(1) = -2$.
2. (a) $k_n = -\frac{1}{2}$, $y = 1 - \frac{1}{2}(x - 1) = -\frac{1}{2}x + \frac{3}{2}$.
3. (b) $\tan\varphi = \left|\frac{-2 - 2}{1 + 2 \cdot (-2)}\right| = \frac{4}{3}$, $\varphi \approx 53.13^\circ$.
4. Answer: the normal is $y = -\frac{1}{2}x + \frac{3}{2}$, the parabolas intersect at an angle of $\varphi \approx 53.13^\circ$ ($53^\circ 8'$).

## Pogoste napake

- **“The derivative is zero, so it is an extremum.”** For $f(x) = x^3$ we have $f'(0) = 0$, but there is no extremum, because the derivative does not change sign. Always check the sign to the left and right of the stationary point.
- **A function instead of a number in the tangent.** Anyone who writes $y = f(a) + f'(x)(x - a)$ gets a curve, not a line. The gradient is the *number* $f'(a)$: first differentiate, then substitute $a$.
- **Positive function = increasing function.** The revenue at $1.40\,€$ is positive, but it is still decreasing. Whether a function is increasing is decided by the sign of $f'$, not the sign of $f$.
- **The x-coordinate instead of the value.** “The greatest profit is $40$” confuses the price with the profit. When you find the price $c = 40$, substitute it into the *function* $D$, not into $D'$, which gives $0$ there.
- **Forgotten ends.** In an optimisation problem the variable is restricted (a price between $20\,€$ and $60\,€$). The greatest value may also be at an end of the interval, so calculate it there and compare.

## Povzetek

The **tangent** at $\bigl(a, f(a)\bigr)$ has gradient $f'(a)$:

$$y = f(a) + f'(a)(x - a)$$

The **normal** is perpendicular to the tangent:

$$k_n = -\frac{1}{f'(a)}$$

- For $f'(a) = 0$ the normal is $x = a$.

The **angle of intersection** between the tangents:

$$\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$$

- For $k_1 k_2 = -1$ the tangents are perpendicular (the formula does not apply).

**Increasing, decreasing and extrema:**

- $f' > 0$ on an interval: $f$ is increasing; $f' < 0$: $f$ is decreasing.
- **Stationary point:** $f'(a) = 0$.
- There is an extremum there only if $f'$ changes sign: $+ \to -$ maximum, $- \to +$ minimum.
- You get the value of the extremum by substituting into $f$.
- **Optimisation problem:** set up a function of one variable, determine the interval that makes sense, solve $f' = 0$, check the sign and the ends, answer in a sentence with units.

## Ponovitev

**Formule**
- tangent: $y = f(a) + f'(a)(x - a)$ (learn by heart)
- normal: $k_n = -\frac{1}{f'(a)}$, $f'(a) \ne 0$ (learn by heart)
- $\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$, if $k_1 k_2 \ne -1$ (learn by heart)
- $f' > 0$: increasing, $f' < 0$: decreasing (learn by heart)
- extremum: $f'(a) = 0$ and $f'$ changes sign (learn by heart)

**Postopek**
1. Set up a function of one variable.
2. Determine the interval that makes sense.
3. Solve $f'(x) = 0$.
4. Check the sign of $f'$ to the left and right, and the values at the ends.
5. Substitute the point you found into $f$ and answer in a sentence with units.

**Pazi na**
- $f'(a) = 0$ is not yet an extremum ($x^3$ at $0$); check the change of sign.
- In the tangent the gradient is the number $f'(a)$, not $f'(x)$.
- Substitute the x-coordinate into $f$, not into $f'$; also compare the value with the values at the ends.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

On the graph of the function $f(x) = x^2 - 4x + 5$ find the point at which the tangent is parallel to the line $y = 2x - 1$, and write the equation of this tangent.

**Rešitev:**

1. Parallel lines have equal gradients, so we must have $f'(x) = 2$.
2. $f'(x) = 2x - 4$, and from $2x - 4 = 2$ it follows that $x = 3$. The y-coordinate: $f(3) = 9 - 12 + 5 = 2$, the point of tangency is $T(3, 2)$.
3. Tangent: $y = 2 + 2(x - 3) = 2x - 4$.
4. Answer: the tangent at the point $T(3, 2)$ is parallel to the given line, its equation is $y = 2x - 4$.

**Točkovanje:** 1 mark for the condition $f'(x) = 2$ with the derivative $2x - 4$, 1 mark for the point $T(3, 2)$, 1 mark for the equation of the tangent.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The function $f(x) = x^3 - 6x^2 + 9x$ is given.

a) Calculate the zeros of the function $f$. (2 marks)
b) Determine the intervals of increase and decrease and the local extrema of the function $f$. (3 marks)
c) Draw the graph of the function $f$. (2 marks)

**Rešitev:**

1. a) $f(x) = x(x^2 - 6x + 9) = x(x - 3)^2$.
2. a) The zeros are $x_1 = 0$ (simple) and $x_2 = 3$ (double; the graph only touches the $x$-axis there).
3. b) $f'(x) = 3x^2 - 12x + 9 = 3(x - 1)(x - 3)$, the stationary points are $x = 1$ and $x = 3$.
4. b) Sign of the derivative: $f'(0) = 9 > 0$, $f'(2) = -3 < 0$, $f'(4) = 9 > 0$. The function is increasing on $(-\infty, 1)$ and on $(3, \infty)$, and decreasing on $(1, 3)$.
5. b) At $x = 1$ the sign of $f'$ changes from $+$ to $-$: local maximum $f(1) = 1 - 6 + 9 = 4$. At $x = 3$ it changes from $-$ to $+$: local minimum $f(3) = 0$.
6. c) The graph comes from below, crosses the $x$-axis at the origin, rises to $T_1(1, 4)$, descends to $T_2(3, 0)$, where it touches the $x$-axis, and then increases without bound. For guidance: $f(-1) = -16$ and $f(4) = 4$.
7. Answer: the zeros are $0$ and $3$ (double); $f$ is increasing on $(-\infty, 1)$ and $(3, \infty)$ and decreasing on $(1, 3)$; the local maximum is $T_1(1, 4)$, the local minimum $T_2(3, 0)$.

**Točkovanje:** a) 1 mark for the factorisation $x(x - 3)^2$, 1 mark for both zeros; b) 1 mark for the derivative and the stationary points, 1 mark for the intervals of increase and decrease, 1 mark for both extrema with their type and y-coordinate; c) 1 mark for the zeros and extrema in the right places, 1 mark for the correct shape of the graph (touching the $x$-axis at $x = 3$, behaviour for large $\lvert x \rvert$).

### Question 3 (Higher Level): structured question, 10 marks, Paper 2 (with a calculator)

Cylindrical containers without a lid and with a volume of $2$ litres are made from sheet metal. The base is made of thicker sheet: a square decimetre of sheet for the base costs $0.60\,€$, and for the curved surface $0.30\,€$. The radius of the base is denoted by $r$ (in decimetres).

a) Show that the cost of sheet metal for one container in euros is $C(r) = 0.6\pi r^2 + \dfrac{1.2}{r}$, $r > 0$. (3 marks)
b) Calculate the radius of the base for which the cost is lowest, and justify that at this radius it really is lowest. Round the radius to the nearest millimetre. (4 marks)
c) Calculate the height of this container (to the nearest millimetre) and the lowest cost (to the nearest cent). What do you find when you compare the height with the diameter of the base? (3 marks)

**Rešitev:**

1. a) $2\,\mathrm{L} = 2\,\mathrm{dm^3}$, so $\pi r^2 h = 2$ and $h = \dfrac{2}{\pi r^2}$.
2. a) The area of the base is $\pi r^2$, the area of the curved surface $2\pi r h$. The cost is $C = 0.6 \cdot \pi r^2 + 0.3 \cdot 2\pi r h$.
3. a) We substitute $h$: $0.3 \cdot 2\pi r \cdot \dfrac{2}{\pi r^2} = \dfrac{1.2}{r}$, so $C(r) = 0.6\pi r^2 + \dfrac{1.2}{r}$.
4. b) $C'(r) = 1.2\pi r - \dfrac{1.2}{r^2}$.
5. b) $C'(r) = 0$ gives $1.2\pi r^3 = 1.2$, so $r^3 = \dfrac{1}{\pi}$ and $r = \sqrt[3]{\dfrac{1}{\pi}} \doteq 0.68278\,\mathrm{dm}$.
6. b) For smaller $r$ we have $\pi r^3 < 1$ and $C'(r) < 0$, for larger $r$ we have $C'(r) > 0$: the cost first decreases, then increases, so this is a minimum. Since the cost grows without bound as $r \to 0$ and as $r \to \infty$, this is also the smallest value on $(0, \infty)$.
7. b) $r \doteq 0.683\,\mathrm{dm} \doteq 6.8\,\mathrm{cm}$.
8. c) $h = \dfrac{2}{\pi r^2} \doteq \dfrac{2}{\pi \cdot 0.68278^2} \doteq 1.3656\,\mathrm{dm} \doteq 13.7\,\mathrm{cm}$.
9. c) $C(0.68278) \doteq 2.6363$, that is approximately $2.64\,€$.
10. c) If $\pi r^3 = 1$, then $h = \dfrac{2}{\pi r^2} = \dfrac{2r^3}{r^2} = 2r$: the height equals the diameter of the base.
11. Answer: the cost is lowest at a base radius of $6.8\,\mathrm{cm}$ and a height of $13.7\,\mathrm{cm}$ and is approximately $2.64\,€$ per container; the cheapest container is as high as the diameter of its base.

**Točkovanje:** a) 1 mark for $h = \frac{2}{\pi r^2}$, 1 mark for writing the cost of the base and the curved surface, 1 mark for substituting and simplifying; b) 1 mark for the derivative, 1 mark for the equation $r^3 = \frac{1}{\pi}$, 1 mark for justifying the minimum, 1 mark for $r \doteq 6.8\,\mathrm{cm}$; c) 1 mark for the height, 1 mark for the cost with its unit, 1 mark for finding $h = 2r$.

### Oral question 1

:::premisli
Derive the equation of the tangent to the graph of a function $f$ at the point $(a, f(a))$, and from it the equation of the normal.
---
The tangent passes through the point $(a, f(a))$, and its gradient is the derivative $f'(a)$. The line with gradient $k$ through the point $(a, f(a))$ has the equation $y - f(a) = k(x - a)$, so the tangent is $y = f(a) + f'(a)(x - a)$. The normal passes through the same point and is perpendicular to the tangent, so for $f'(a) \ne 0$ the product of their gradients is $-1$ and the normal is $y = f(a) - \frac{1}{f'(a)}(x - a)$. For $f'(a) = 0$ the tangent is horizontal and the normal is the vertical line $x = a$.
:::

### Oral question 2

:::premisli
What is a stationary point of a function, and when does the function have a local extremum there? Give an example of a stationary point that is not an extremum.
---
A stationary point is a point $a$ at which $f'(a) = 0$; the tangent is horizontal there. The function has a local maximum there if the derivative changes sign from $+$ to $-$, and a local minimum if it changes from $-$ to $+$. If the derivative does not change sign, there is no extremum. An example is $f(x) = x^3$ at the point $0$: $f'(0) = 0$, but $f'(x) = 3x^2$ is positive on both sides, so the function is increasing all the time.
:::

### Oral question 3

:::premisli
How do you calculate the angle at which the graphs of two functions intersect, and when do the graphs intersect at right angles?
---
First you find the intersection of the graphs, say with x-coordinate $x_0$. The angle between the graphs is the angle between their tangents at the intersection, which have gradients $k_1 = f'(x_0)$ and $k_2 = g'(x_0)$. If $1 + k_1 k_2 \ne 0$, then $\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$, where $0^\circ \le \varphi < 90^\circ$. The graphs intersect at right angles when $k_1 k_2 = -1$, because then the tangents are perpendicular.
:::

## Drugače: Z analogijo

Imagine a hiker on a ridge in the fog. She cannot see the summit, but she can feel the slope of the path under her feet. That is the derivative.

- The path goes up: the derivative is positive, the hiker is still climbing.
- The path goes down: the derivative is negative, the summit is already behind her.
- The path is level for an instant: the derivative is $0$. This may be the summit, the bottom of a hollow or just a flat ledge in the middle of the climb, after which the path rises again. Only the next step tells which of these it is: whether the path then goes down or up.

The tangent is a stick that the hiker lays on the ground at each point: it shows the direction of the path right there.

## Drugače: Iz vsakdanjega življenja

Think of the temperature on a summer day. In the morning it warms up, in the afternoon it cools down.

- The rate of warming (degrees per hour) is the derivative of the temperature. In the morning it is positive, in the evening negative.
- It is not hottest when it is warming up fastest, but when the warming *stops*: the derivative is $0$ and turns negative. That is why it is hottest only at about three in the afternoon, not at noon.
- A weather presenter who says at eleven o'clock “it is warming up by $2\,°\mathrm{C}$ per hour” is giving the gradient of the tangent to the temperature graph at eleven o'clock.

It is the same with the price of croissants: the revenue is greatest where a price increase stops bringing in extra money.

## Preveri se

? A shopkeeper calculates that the derivative of the revenue at a price of $3\,€$ equals $R'(3) = -40$. What does this mean?
- The revenue at a price of $3\,€$ is negative.
~ It is the derivative that is negative, not the revenue. The sign of $R'$ tells you the direction of change, not of the value.
- At a price of $3\,€$ the revenue is greatest.
~ At the peak the derivative would be $0$, not $-40$.
+ With a slight price increase the revenue would decrease; the price is already to the right of the peak.
> $R'(3) < 0$ means that $R$ is decreasing at $3\,€$: every small price increase reduces the revenue, so it would make sense to lower the price.

? We draw tangents to the graph of $f(x) = x^2$ at the points with x-coordinates $-1$, $0$ and $2$. Order them by gradient from the smallest to the largest.
- $0$, $-1$, $2$
~ This is how you order the values $f(x)$ ($0$, $1$, $4$). But the gradient of the tangent is $f'(x) = 2x$.
+ $-1$, $0$, $2$
- $2$, $0$, $-1$
~ That is the reverse order. At $-1$ the graph is decreasing, so the gradient there is negative and the smallest.
> $f'(x) = 2x$ gives the gradients $-2$, $0$ and $4$.

? The revenue from croissants is greatest at $1.25\,€$, where $R'(1.25) = 0$. What happens to the revenue if the baker raises the price to $1.40\,€$?
- It rises, because each croissant is more expensive.
~ A more expensive croissant does not mean more money, because customers disappear faster. To the right of the peak $R$ is decreasing.
- It stays the same, because the derivative at the peak is $0$.
~ The derivative is $0$ only at the peak itself, not on an interval. For $x > 1.25$ we have $R'(x) < 0$.
+ It falls, from $312.50\,€$ to $308\,€$.
> To the right of the maximum $R' < 0$, the revenue is decreasing: $R(1.40) = 1.40 \cdot 220 = 308\,€$.

? The tangent to the graph of $f(x) = x^2 - 2x$ at the point with x-coordinate $3$ has the equation $y = kx + n$. What is $n$?
= -9 | 0
~ -6 | The value $f(3) = 3$ was taken as the gradient instead of $f'(3) = 4$, which gives $y = 3x - 6$.
~ 3 | $f(3)$ was taken as the y-intercept $n$, and the shift $(x - 3)$ was left out.
> $f(3) = 3$, $f'(x) = 2x - 2$, $f'(3) = 4$; $y = 3 + 4(x - 3) = 4x - 9$.

? (no calculator) The daily profit of a workshop is $D(x) = -2x^2 + 120x - 1000$ euros, where $x$ is the number of products. What is the greatest profit?
= 800 € | 0
~ 30 | $30$ is the number of products at which the profit is greatest, not the profit.
~ 0 | That is $D'(30)$. You get the value of the profit when you substitute $30$ into $D$, not into $D'$.
> $D'(x) = -4x + 120 = 0$ gives $x = 30$; $D(30) = -1800 + 3600 - 1000 = 800$, the sign of $D'$ goes from $+$ to $-$.

:::simboli
f | function | |
f' | derivative of the function | |
a | x-coordinate of the point of tangency | |
x | independent variable; price; side of the square cut out | | | the meaning depends on the example
y | y-coordinate of a point on the tangent | |
R | revenue | R(x) = 500x - 200x^2 | €
c | selling price of the headphones | | €
D | profit (weekly in Example 3) | D(c) = (c - 20)(600 - 10c) | €
D' | derivative of the profit | D'(c) = -20c + 800 |
V | volume of the box | V(x) = x\,(30 - 2x)^2 | cm^3
k_t | gradient of the tangent | k_t = f'(a) |
k_n | gradient of the normal | k_n = -\frac{1}{k_t} |
g | second function | |
x_0 | x-coordinate of the intersection | |
k_1, k_2 | gradients of the tangents | |
\varphi | angle between the curves | | °
:::

<<RACUN
odvod: 2-x^2 | x | -2*x
enako: 1-(1/2)*(x-1) | -x/2+3/2
vrednost: abs((-2-2)/(1+2*(-2))) | 4/3
vrednost: atan(4/3)*180/pi | 53.13
odvod: x^2-4*x+5 | x | 2*x-4
resi: 2*x-4=2 | x | 3
vrednost: 3^2-4*3+5 | 2
enako: 2+2*(x-3) | 2*x-4
enako: x^3-6*x^2+9*x | x*(x-3)^2
odvod: x^3-6*x^2+9*x | x | 3*(x-1)*(x-3)
resi: 3*x^2-12*x+9=0 | x | 1, 3
neenacba: 3*x^2-12*x+9<0 | x | (1, 3)
vrednost: 1^3-6*1^2+9*1 | 4
vrednost: (-1)^3-6*(-1)^2+9*(-1) | -16
vrednost: 4^3-6*4^2+9*4 | 4
enako: 0.6*pi*r^2+0.3*2*pi*r*2/(pi*r^2) | 0.6*pi*r^2+1.2/r
odvod: 0.6*pi*r^2+1.2/r | r | 1.2*pi*r-1.2/r^2
vrednost: (1/pi)^(1/3) | 0.68278
vrednost: 2/(pi*0.68278^2) | 1.3656
vrednost: 0.6*pi*0.68278^2+1.2/0.68278 | 2.6363
enako: 2/(pi*r^2)*pi*r^3 | 2*r
>>
