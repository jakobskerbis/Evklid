---
izvirnik: 5544ca500ed9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a box of identical cubes (sugar cubes, wooden cubes or building blocks) and build larger cubes from them. For a cube with an edge of $2$ small cubes you use $8$, for an edge of $3$ already $27$, and for an edge of $4$ as many as $64$. Compared with a single small cube, the edge has only become four times as long, but there are $64$ times as many cubes.

Turn the question round: you have $50$ small cubes. How big a solid cube can you build? The answer is not $50 : 3$, but the largest integer whose third power does not exceed $50$: this is $3$, because $4^3 = 64$ is already too many. The first task is the **power function** $V = a^3$, and the second is its inverse, the **root function** $a = \sqrt[3]{V}$. Both are used by carpenters, bricklayers and tilers: when they enlarge a plan, they need to know how fast the area and the volume grow.

## Razlaga

A **power function** is a function with the rule $f(x) = x^n$, where the exponent $n$ is an integer. When $n = 1$ we get the line $y = x$, and when $n = 0$ the constant $1$ (for $x \ne 0$). The other exponents are the interesting ones.

**Observe first.** Calculate a few values for three consecutive exponents:

| $x$ | $x^2$ | $x^3$ | $x^4$ |
|---|---|---|---|
| $-2$ | $4$ | $-8$ | $16$ |
| $-1$ | $1$ | $-1$ | $1$ |
| $0$ | $0$ | $0$ | $0$ |
| $1$ | $1$ | $1$ | $1$ |
| $2$ | $4$ | $8$ | $16$ |

The columns $x^2$ and $x^4$ are symmetric: $x$ and $-x$ give the same value. The column $x^3$, however, changes sign for $-x$.

**The rule for even exponents.** For even $n \ge 2$ we have $(-x)^n = x^n$, so the function is **even**: the graph is symmetric about the $y$-axis. The values are never negative, $Z_f = [0, \infty)$. The graph passes through the points $(-1, 1)$, $(0, 0)$ and $(1, 1)$. It decreases on $(-\infty, 0]$ and increases on $[0, \infty)$. Its shape resembles the parabola $y = x^2$.

**The rule for odd exponents.** For odd $n \ge 3$ we have $(-x)^n = -x^n$, and the function is **odd**: the graph is symmetric about the origin. The function increases everywhere and takes all real values, $Z_f = \mathbb{R}$. The graph passes through $(-1, -1)$, $(0, 0)$ and $(1, 1)$.

:::premisli
Which value is greater: $0.5^2$ or $0.5^4$? And $3^2$ or $3^4$? Predict what this means for the graph of $x^4$ compared with the graph of $x^2$.
---
$0.5^2 = 0.25$ is greater than $0.5^4 = 0.0625$, while for $3$ it is the other way round ($9 < 81$). Between $-1$ and $1$ the graph of $x^4$ is flatter along the $x$-axis, and outside this interval it is steeper. The graphs intersect at $(-1, 1)$, $(0, 0)$ and $(1, 1)$.
:::

In the simulation below, “Power functions with an integer exponent”, change the exponent from $2$ to $4$, then from $3$ to $5$. Observe how the graph becomes flatter around the origin, while outside the interval $[-1, 1]$ it rises more steeply. Finally, set $n = -2$ and find the asymptotes.

**A negative exponent.** For $n > 0$ we have

$$x^{-n} = \frac{1}{x^n}$$

We must not divide by $0$, so $D_f = \mathbb{R} \setminus \{0\}$. When $x$ is close to $0$, $x^n$ is very small in absolute value, and the fraction is very large: along the $y$-axis the graph rises (for odd $n$ it falls on the left of the axis) beyond all bounds. As $x$ moves away from $0$, the value tends to $0$. The graph is a **hyperbola** with two branches. The lines that the branches approach as closely as we like are the **asymptotes**: the $x$-axis ($y = 0$) and the $y$-axis ($x = 0$).

Here too, it matters whether the exponent is even or odd:

- $x^{-2}$, $x^{-4}$, … are even functions; both branches lie above the $x$-axis and pass through $(-1, 1)$ and $(1, 1)$.
- $x^{-1}$, $x^{-3}$, … are odd functions; the branches lie in the 1st and 3rd quadrants and pass through $(1, 1)$ and $(-1, -1)$.

**The root function as an inverse.** An inverse function exists only for an **injective** (one-to-one) function: one that takes each of its values at a single $x$. The function $x^3$ is injective on the whole of $\mathbb{R}$, so it has the inverse $\sqrt[3]{x}$, defined for all real numbers: $\sqrt[3]{-8} = -2$, because $(-2)^3 = -8$.

:::premisli
The function $f(x) = x^2$ gives the value $9$. Which $x$ should its inverse function return? What must we do to get an inverse function at all?
---
It cannot decide, because $x^2$ is not injective: $f(-3) = f(3) = 9$, so from the value $9$ we do not know whether $x$ was equal to $3$ or $-3$. So we restrict the domain to $[0, \infty)$. There $x^2$ increases, and the inverse function is $\sqrt{x}$.
:::

In general: for odd $n$ the inverse function of $x^n$ is the root $\sqrt[n]{x}$ with $D = \mathbb{R}$. For even $n$ we take $x^n$ only on $[0, \infty)$; its inverse $\sqrt[n]{x}$ has $D = [0, \infty)$. We have $\sqrt[n]{x} = x^{1/n}$ for $x \ge 0$.

**The picture in words.** You get the graph of the root when you reflect the graph of the power in the line $y = x$: the point $(2, 8)$ on the graph of $x^3$ goes to $(8, 2)$ on the graph of $\sqrt[3]{x}$. Since $x$ and $y$ swap places, the steepness is swapped too: the parabola is shallow near the origin, so $\sqrt{x}$ is steep there and then becomes shallower and shallower.

In the simulation below, “The root function as an inverse function”, set $n = 3$ and observe how the graphs of the power and the root are mirror images in the line $y = x$. Then set $n = 2$: to the left of the $y$-axis the root disappears.

Since $\sqrt{x}$ is the inverse of only the right half of the parabola, we have $\sqrt{x^2} = |x|$, not $x$.

**Transformations.** We translate and stretch powers and roots like other graphs. The graph of $\sqrt{x - 2} + 1$ is the graph of $\sqrt{x}$ translated $2$ to the right and $1$ up; it starts at the point $(2, 1)$.

We treat powers in the same way. You get the graph of $y = a \cdot (x - p)^n + q$ from the graph of $x^n$ by stretching it by the factor $a$ in the direction of the $y$-axis (when $a < 0$, you also reflect it in the $x$-axis), and then translating it $p$ to the right and $q$ up. The point $(0, 0)$ goes to $(p, q)$: for odd $n$ this is the new centre of symmetry, and when $n = 2$ it is the vertex. For a negative exponent the asymptotes are translated too, and their equations are $x = p$ and $y = q$. So $D = \mathbb{R} \setminus \{p\}$, and the function does not take the value $q$ (Example 6).

**Power dependence or direct proportion?** A quantity $y$ has a **power dependence** on a quantity $x$ when $y = c \cdot x^n$ holds with constant $c$ and $n$. Direct proportion $y = c \cdot x$ is just the special case with $n = 1$, and inverse proportion $y = \dfrac{c}{x}$ is the case with $n = -1$. The difference is easiest to see when we double $x$:

$$c \cdot (2x)^n = 2^n \cdot c \cdot x^n$$

In direct proportion $y$ only doubles, for $V = a^3$ it becomes $8$ times as large, and for $y = c \cdot x^{-2}$ it falls to a quarter.

You recognise a power dependence from a table by a constant quotient. In direct proportion $\frac{y}{x}$ is constant, and in a power dependence with the exponent $n$ it is $\frac{y}{x^n}$. A carpenter makes wooden cubes with edges of $1$, $2$ and $3\,\mathrm{dm}$, which have masses of $0.6$, $4.8$ and $16.2\,\mathrm{kg}$. The quotients $\frac{m}{a}$ are $0.6$, $2.4$ and $5.4$, so the mass is not directly proportional to the edge. The quotients $\frac{m}{a^3}$, however, are all equal to $0.6$: the mass has a power dependence on the edge, $m = 0.6 \cdot a^3$ (edge in dm, mass in kg).

Careful: the graph of every power $x^n$ with $n \ge 1$ passes through $(0, 0)$, but only when $n = 1$ is it a line.

**Modelling and choosing a model.** When we describe a phenomenon with a function, we are **modelling** it. We set up and check a power model $y = c \cdot x^n$ in three steps:

1. **Exponent.** We get it by reasoning (area grows with the square of the length, volume with the third power) or from the data: if doubling $x$ multiplies the value $y$ by $4$, then $2^n = 4$ and $n = 2$.
2. **Coefficient.** From one pair of data we calculate $c = \dfrac{y}{x^n}$.
3. **Critical evaluation.** We check the model on *all* the data, not only on the data we used to set it up. We consider whether the predictions make sense: a negative length or mass means that the model fails. We also write down that it holds only for the conditions in which we measured.

A line passes through two points, but so do a parabola and many other curves, so two measurements are not enough to choose a model. We choose the model that agrees with all the data and makes sense, as in Example 5.

## Rešeni primeri

### Example 1: properties from the exponent

For the function $f(x) = x^{-3}$ determine the domain, the range and whether it is even or odd. Calculate $f(2)$ and $f\left(-\tfrac{1}{2}\right)$.

**Podatki:** $f(x) = x^{-3}$, $x_1 = 2$, $x_2 = -\tfrac{1}{2}$
**Iščemo:** $D_f$, $Z_f$, the symmetry, $f(2)$, $f\left(-\tfrac{1}{2}\right)$

:::formula
$x^{-n} = \dfrac{1}{x^n}$; odd function: $f(-x) = -f(x)$
:::

**Rešitev:**

1. $f(x) = \dfrac{1}{x^3}$, we must not divide by $0$, so $D_f = \mathbb{R} \setminus \{0\}$.
2. The fraction $\dfrac{1}{x^3}$ is never $0$, but it takes all other values, so $Z_f = \mathbb{R} \setminus \{0\}$.
3. $(-x)^3 = -x^3$, so $f(-x) = -f(x)$: the function is odd, the exponent $-3$ is odd.
4. $f(2) = \dfrac{1}{2^3} = \dfrac{1}{8} = 0.125$.
5. $f\left(-\tfrac{1}{2}\right) = \dfrac{1}{\left(-\tfrac{1}{2}\right)^3} = \dfrac{1}{-\tfrac{1}{8}} = -8$; dividing by a fraction is multiplying by its reciprocal.
6. Answer: $D_f = Z_f = \mathbb{R} \setminus \{0\}$, the function is odd, $f(2) = 0.125$ and $f\left(-\tfrac{1}{2}\right) = -8$.

### Example 2: an inverse function with a cube root

Find the inverse function of $f(x) = x^3 - 2$ and calculate $f^{-1}(6)$ and $f^{-1}(-6)$.

**Podatki:** $f(x) = x^3 - 2$, $D_f = \mathbb{R}$
**Iščemo:** the rule $f^{-1}(x)$, the values $f^{-1}(6)$ and $f^{-1}(-6)$

:::formula
From $y = f(x)$ we express $x$, then we swap the letters; the inverse of $x^3$ is $\sqrt[3]{x}$.
:::

**Rešitev:**

1. The graph of $f$ is the graph of $x^3$ translated $2$ down; $f$ remains injective, so the inverse exists.
2. $y = x^3 - 2$, we add $2$: $x^3 = y + 2$.
3. The cube root of both sides: $x = \sqrt[3]{y + 2}$, which also holds for negative $y + 2$.
4. We swap the letters: $f^{-1}(x) = \sqrt[3]{x + 2}$, $D_{f^{-1}} = \mathbb{R}$.
5. $f^{-1}(6) = \sqrt[3]{8} = 2$; check: $2^3 - 2 = 6$.
6. $f^{-1}(-6) = \sqrt[3]{-4} \approx -1.59$.
7. Answer: $f^{-1}(x) = \sqrt[3]{x + 2}$, $f^{-1}(6) = 2$ and $f^{-1}(-6) \approx -1.59$.

### Example 3: a sand box

A bricklayer nails together a cube-shaped box from boards, with a volume of $0.5\,\mathrm{m^3}$. How long must the inner edge be? How many times as long an edge does he need if he wants a box with twice the volume?

**Podatki:** $V_1 = 0.5\,\mathrm{m^3}$, $V_2 = 2 V_1 = 1\,\mathrm{m^3}$
**Iščemo:** the edge $a_1$ and the ratio $\dfrac{a_2}{a_1}$

:::formula
$V = a^3$, so $a = \sqrt[3]{V}$
:::

**Rešitev:**

1. The edge is the inverse function of the volume: $a_1 = \sqrt[3]{0.5}\,\mathrm{m} \approx 0.794\,\mathrm{m}$.
2. Check: $0.794^3 \approx 0.5$, which agrees.
3. For $V_2 = 1\,\mathrm{m^3}$ we have $a_2 = \sqrt[3]{1}\,\mathrm{m} = 1\,\mathrm{m}$.
4. Ratio: $\dfrac{a_2}{a_1} \approx \dfrac{1}{0.794} \approx 1.26$; the exact value is $\sqrt[3]{2}$, because the volume has doubled.
5. Answer: the inner edge is about $79\,\mathrm{cm}$. For twice the volume the edge is only about $1.26$ times as long, not twice.

### Example 4: your turn

A carpenter has to cut out a rectangular board with an area of $1.2\,\mathrm{m^2}$. The width $b$ depends on the length $a$. What is the width for a length of $0.8\,\mathrm{m}$, and what is it for $1.6\,\mathrm{m}$?

**Podatki:** $S = 1.2\,\mathrm{m^2}$, $a_1 = 0.8\,\mathrm{m}$, $a_2 = 1.6\,\mathrm{m}$
**Iščemo:** the widths $b_1$ and $b_2$

:::formula
$S = a \cdot b$, so $b = S \cdot a^{-1}$
:::

**Rešitev:**

1. The width is a power function of the length with the exponent $-1$, stretched by the factor $1.2$; the graph is a branch of a hyperbola.
2. $b_1 = \dfrac{1.2\,\mathrm{m^2}}{0.8\,\mathrm{m}}$; calculate it yourself.
3. For $a_2$ the length is twice as large. Predict $b_2$, then check:

:::premisli
What are $b_1$ and $b_2$?
---
$b_1 = 1.5\,\mathrm{m}$. For a board twice as long, the width is half as large: $b_2 = 0.75\,\mathrm{m}$ (check: $1.6 \cdot 0.75 = 1.2$).
:::

### Example 5: braking distance – which model?

A driving instructor measured the braking distance of a car on a dry road several times (from the start of braking until the car stops). The simplified (rounded) averages for speeds of $30$, $60$, $90$ and $120\,\mathrm{km/h}$ are $4.5$, $18$, $40.5$ and $72\,\mathrm{m}$. Jan set up a linear model from the first two measurements. Is the braking distance directly proportional to the speed? Check Jan's model, set up a better one and use it to estimate the braking distance at $50\,\mathrm{km/h}$. When is the model valid?

**Podatki:** measurements $(v, s)$: $(30, 4.5)$; $(60, 18)$; $(90, 40.5)$; $(120, 72)$, $v$ in km/h, $s$ in m; estimate at $v = 50\,\mathrm{km/h}$
**Iščemo:** direct proportion or not, an evaluation of the linear model, a power model $s = c \cdot v^n$, the braking distance at $50\,\mathrm{km/h}$

:::formula
Direct proportion: constant quotient $\dfrac{s}{v}$. Power model $s = c \cdot v^n$: when the speed doubles, the distance is multiplied by $2^n$; $c = \dfrac{s}{v^n}$.
:::

**Rešitev:**

1. The quotients $\dfrac{s}{v}$ are $\dfrac{4.5}{30} = 0.15$; $\dfrac{18}{60} = 0.3$; $\dfrac{40.5}{90} = 0.45$ and $\dfrac{72}{120} = 0.6$. They are not constant, so the braking distance is not directly proportional to the speed.
2. Jan's line through $(30, 4.5)$ and $(60, 18)$ has the gradient $k = \dfrac{18 - 4.5}{60 - 30} = 0.45$, and its rule is $s = 0.45 \cdot v - 9$.
3. Test at $90\,\mathrm{km/h}$: $0.45 \cdot 90 - 9 = 31.5$, but the measured value was $40.5\,\mathrm{m}$. At $10\,\mathrm{km/h}$ the distance would be $0.45 \cdot 10 - 9 = -4.5$ metres, which makes no sense. We reject the linear model.
4. When the speed doubles (from $30$ to $60$ and from $60$ to $120\,\mathrm{km/h}$), the distance becomes four times as long: $4 \cdot 4.5 = 18$ and $4 \cdot 18 = 72$. From $2^n = 4$ it follows that $n = 2$.
5. $c = \dfrac{4.5}{30^2} = \dfrac{4.5}{900} = 0.005$, the model is $s = 0.005 \cdot v^2$.
6. Check: $0.005 \cdot 90^2 = 40.5$ and $0.005 \cdot 120^2 = 72$. The model agrees with all the measurements, and at $v = 0$ it sensibly gives a distance of $0$.
7. Estimate: $0.005 \cdot 50^2 = 12.5$.
8. Answer: the braking distance is not directly proportional to the speed, and the linear model fails. The model $s = 0.005 \cdot v^2$ gives about $12.5\,\mathrm{m}$ at $50\,\mathrm{km/h}$. It is valid only for this car on a dry road between $30$ and $120\,\mathrm{km/h}$; on a wet road $c$ is larger, and outside the measurements the prediction is only a rough estimate.

:::risba graf
opis: The measured braking distances are four points: (30, 4.5), (60, 18), (90, 40.5) and (120, 72). The dashed line s = 0.45v − 9 passes through the first two points, at 90 km/h it is only at 31.5 m, below the third point, and at speeds below 20 km/h it falls below the horizontal axis. The solid curve s = 0.005v² passes through all four points.
x: 0 .. 130 | 30 | v (km/h)
y: -10 .. 90 | 10 | s (m)
f: 0.45*x - 9 | oranžna črtkano | 0 .. 130
f: 0.005*x^2 | modra debelo | 0 .. 130
točka: 30; 4,5
točka: 60; 18
točka: 90; 40,5 | (90; 40,5) | levo
točka: 120; 72 | (120; 72) | levo
napis: 105; 30 | linear model | sredina | oranžna
napis: 85; 65 | s = 0,005v^2 | sredina | modra
podnapis: The solid curve (power model) passes through all the measurements, the dashed line (linear model) only through the first two.
:::

### Example 6: the graph of a translated power

Draw the graph of the function $f(x) = \dfrac{2}{x - 1} - 1$ and analyse it: domain, asymptotes, range, intersections with the axes and monotonicity.

**Podatki:** $f(x) = \dfrac{2}{x - 1} - 1$, that is, $f(x) = 2 \cdot (x - 1)^{-1} - 1$
**Iščemo:** the graph, $D_f$, the asymptotes, $Z_f$, the zero, the intersection with the $y$-axis, the intervals of monotonicity

:::formula
The graph of $y = a \cdot (x - p)^n + q$: we stretch the graph of $x^n$ by the factor $a$ in the direction of the $y$-axis and translate it $p$ to the right and $q$ up; for negative $n$ the asymptotes have the equations $x = p$ and $y = q$.
:::

**Rešitev:**

1. The basic graph is the hyperbola $y = x^{-1}$ with branches in the 1st and 3rd quadrants.
2. The factor $2$ stretches it in the direction of the $y$-axis: $(1, 1)$ goes to $(1, 2)$. The translation $1$ to the right and $1$ down moves $(1, 2)$ to $(2, 1)$, and the centre $(0, 0)$ to $(1, -1)$.
3. The asymptotes have the equations $x = 1$ and $y = -1$. So $D_f = \mathbb{R} \setminus \{1\}$. The fraction $\frac{2}{x - 1}$ is never $0$, but it takes all other values, so $Z_f = \mathbb{R} \setminus \{-1\}$.
4. The zero is the solution of the equation $\dfrac{2}{x - 1} = 1$: $x - 1 = 2$, so $x = 3$.
5. Intersection with the $y$-axis: $f(0) = \dfrac{2}{-1} - 1 = -3$, the point $(0, -3)$.
6. A few more points: $f(-1) = -2$; $f(2) = 1$; $f(5) = -0.5$.
7. The function $x^{-1}$ decreases on $(-\infty, 0)$ and on $(0, \infty)$; a stretch by a positive factor and translations do not change this. So $f$ decreases on $(-\infty, 1)$ and on $(1, \infty)$, but not on the whole of $D_f$: $f(0) = -3 < f(2) = 1$.
8. Answer: a hyperbola with the centre $(1, -1)$ and the asymptotes $x = 1$, $y = -1$; $D_f = \mathbb{R} \setminus \{1\}$, $Z_f = \mathbb{R} \setminus \{-1\}$, the zero is $x = 3$, the intersection with the $y$-axis is $(0, -3)$, and the function decreases on both intervals.

:::risba graf
opis: The graph of the function f(x) = 2/(x − 1) − 1 for x from −4 to 6. The thin grey curve is the basic hyperbola y = 2/x with its asymptotes on the axes and its centre at the origin. A grey arrow shows the translation of the centre from (0, 0) to (1, −1), 1 to the right and 1 down. The dashed lines are the asymptotes x = 1 and y = −1, which intersect at the centre (1, −1). The left branch lies to the lower left of the centre and passes through the points (−1, −2) and (0, −3). The right branch lies to the upper right, passes through the points (2, 1) and (3, 0) and on the right approaches the asymptote y = −1 from above.
x: -4 .. 6 | 1 | x
y: -6 .. 5 | 1 | y
f: 2/x | siva | -2,8 .. -0,35
f: 2/x | siva | 0,42 .. 2,8
napis: -0,1; 4,5 | y = 2/x | levo | siva
puščica: 0; 0 -> 1; -1 | | | siva
f: 2/(x-1) - 1 | modra debelo | -4 .. 0,59
f: 2/(x-1) - 1 | modra debelo | 1,36 .. 6
črta: 1; -6 -> 1; 5 | oranžna črtkano
črta: -4; -1 -> 6; -1 | oranžna črtkano
točka: 1; -1 | (1, −1) | pod desno | oranžna
točka: -1; -2 | (−1, −2) | levo
točka: 0; -3 | (0, −3) | levo
točka: 2; 1 | (2, 1) | nad desno
točka: 3; 0 | (3, 0) | nad desno
podnapis: The grey hyperbola y = 2/x, translated 1 to the right and 1 down, gives the hyperbola y = 2/(x − 1) − 1 with the centre (1, −1); the dashed lines are the asymptotes.
:::

## Pogoste napake

- **“$x^{-2}$ is negative.”** The student reads the minus in the exponent as a minus in front of the number: $2^{-2} = -4$. A negative exponent means the reciprocal: $2^{-2} = \frac{1}{4}$. The graph of $x^{-2}$ lies entirely above the $x$-axis.
- **“All the graphs pass through $(-1, 1)$.”** This holds only for even exponents. For odd $n$ we have $(-1)^n = -1$, and the graph passes through $(-1, -1)$. Before you draw, check whether the exponent is even or odd.
- **“$\sqrt{x^2} = x$” (wrong).** For $x = -3$ we get $\sqrt{9} = 3$, not $-3$. The root is the inverse of only the right half of the parabola, so $\sqrt{x^2} = |x|$.
- **“$\sqrt[3]{-8}$ does not exist.”** The ban on negative numbers applies to roots of even degree. An odd power is injective on the whole of $\mathbb{R}$, so $\sqrt[3]{-8} = -2$.
- **“Twice the edge, twice as much wood.”** The volume grows with the third power: an edge twice as long gives $2^3 = 8$ times the volume. Conversely, when the volume doubles, the edge grows only by a factor of $\sqrt[3]{2} \approx 1.26$.

## Povzetek

**Power function:**

$$f(x) = x^n,\quad n \in \mathbb{Z}$$

For $n \ge 2$:

| | even $n$ | odd $n$ |
|---|:-:|:-:|
| type | even | odd, increasing |
| $Z_f$ | $[0, \infty)$ | $\mathbb{R}$ |

- Even $n$: the graph passes through $(-1, 1)$ and $(1, 1)$.
- Odd $n$: the graph passes through $(-1, -1)$ and $(1, 1)$.
- A larger exponent: a flatter graph on $(-1, 1)$, a steeper one outside.

**Negative exponent:**

$$x^{-n} = \frac{1}{x^n}$$

- $D_f = \mathbb{R} \setminus \{0\}$, the graph is a hyperbola with the asymptotes $x = 0$ and $y = 0$.

- The **root** $\sqrt[n]{x}$ is the inverse of $x^n$; we reflect the graph in $y = x$.
- Odd $n$: $D = \mathbb{R}$. Even $n$: only for $x \ge 0$, we restrict the power to $[0, \infty)$.

$$\sqrt{x^2} = |x|$$

- In modelling: $V = a^3$ has the inverse $a = \sqrt[3]{V}$.
- For $y = a \cdot (x - p)^n + q$ the point $(0, 0)$ goes to $(p, q)$; when $n < 0$ the asymptotes are $x = p$ and $y = q$.
- **Model** $y = c \cdot x^n$: the quotient $\frac{y}{x^n}$ is constant, doubling $x$ multiplies $y$ by $2^n$.
- Direct proportion has $n = 1$. Check the model on all the data.

## Ponovitev

**Formule**
- $x^{-n} = \frac{1}{x^n}$, $x \ne 0$ (learn by heart)
- $\sqrt[n]{x}$ is the inverse of $x^n$; for even $n$ only for $x \ge 0$ (learn by heart)
- $\sqrt{x^2} = |x|$ (learn by heart)
- $y = a \cdot (x - p)^n + q$: $(0, 0)$ goes to $(p, q)$ (learn by heart)
- $y = c \cdot x^n$: doubling $x$ multiplies $y$ by $2^n$ (learn by heart)

**Postopek**
1. Check whether the exponent $n$ is even or odd, positive or negative.
2. Draw the basic graph through $(1, 1)$ and $(-1, 1)$ or $(-1, -1)$.
3. Translate it so that $(0, 0)$ goes to $(p, q)$.
4. When $n < 0$, draw in the asymptotes $x = p$ and $y = q$.
5. Read off the domain, the range, whether the function is even or odd, and the monotonicity.

**Pazi na**
- $2^{-2} = \frac{1}{4}$, not $-4$: a negative exponent gives the reciprocal.
- The graph passes through $(-1, 1)$ only for even $n$; for odd it passes through $(-1, -1)$.
- $\sqrt{x^2} = |x|$, not $x$; $\sqrt[3]{-8} = -2$ does exist.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

The function $g(x) = (x - 1)^{-2} + 2$ is given. Write down its domain, its range and the equations of both asymptotes.

**Rešitev:**

1. $g(x) = \dfrac{1}{(x - 1)^2} + 2$; the graph of the function $g$ is the graph of the function $y = x^{-2}$ translated $1$ to the right and $2$ up.
2. The denominator is $0$ when $x = 1$, so $D_g = \mathbb{R} \setminus \{1\}$.
3. The function $y = x^{-2}$ has the range $(0, \infty)$; the translation $2$ up gives $Z_g = (2, \infty)$.
4. The asymptotes of the function $y = x^{-2}$ are $x = 0$ and $y = 0$; after the translation they are the lines $x = 1$ and $y = 2$.
5. Answer: $D_g = \mathbb{R} \setminus \{1\}$, $Z_g = (2, \infty)$, the asymptotes are $x = 1$ and $y = 2$.

**Točkovanje:** 1 mark for $D_g = \mathbb{R} \setminus \{1\}$, 1 mark for $Z_g = (2, \infty)$, 1 mark for both asymptotes $x = 1$ and $y = 2$.

### Question 2: shorter structured question, 7 marks, Paper 2 (with a calculator)

Students measured the period $T$ of a pendulum as a function of the length of the string $l$. They rounded the measured times to a tenth of a second:

| $l$ (m) | $T$ (s) |
|---|---|
| $0.25$ | $1.0$ |
| $1.00$ | $2.0$ |
| $2.25$ | $3.0$ |
| $4.00$ | $4.0$ |

a) Justify that the period is not directly proportional to the length of the string. (2 marks)
b) Show that the data fit the model $T = c \cdot \sqrt{l}$, and determine the constant $c$. (2 marks)
c) Use the model to calculate the period of a pendulum with a length of $1.5\,\mathrm{m}$. Round the result to a hundredth of a second. (1 mark)
d) From the model, express $l$ as a function of $T$ and calculate the length of a pendulum with a period of $1.5\,\mathrm{s}$. Round the result to the nearest centimetre. (2 marks)

**Rešitev:**

1. a) In direct proportion the quotient $\dfrac{T}{l}$ would be constant. From the table we have $\dfrac{1.0}{0.25} = 4$; $\dfrac{2.0}{1.00} = 2$; $\dfrac{3.0}{2.25} \approx 1.33$ and $\dfrac{4.0}{4.00} = 1$.
2. a) The quotient is not constant: when the length increases from $1\,\mathrm{m}$ to $4\,\mathrm{m}$ (four times), the period only doubles. So $T$ is not directly proportional to $l$.
3. b) We take the square roots of the lengths: $\sqrt{0.25} = 0.5$; $\sqrt{1} = 1$; $\sqrt{2.25} = 1.5$; $\sqrt{4} = 2$. The quotients $\dfrac{T}{\sqrt{l}}$ are $\dfrac{1.0}{0.5} = \dfrac{2.0}{1} = \dfrac{3.0}{1.5} = \dfrac{4.0}{2} = 2$, so they are constant.
4. b) The data fit the model $T = 2\sqrt{l}$, and the constant is $c = 2$ (for $l$ in metres and $T$ in seconds).
5. c) $T = 2\sqrt{1.5} \approx 2.4495$, that is, about $2.45\,\mathrm{s}$.
6. d) From $T = 2\sqrt{l}$ we get $\sqrt{l} = \dfrac{T}{2}$ and, after squaring, $l = \dfrac{T^2}{4}$. The length is a power function of the period with the exponent $2$, the inverse of the root function $T = 2\sqrt{l}$.
7. d) For $T = 1.5\,\mathrm{s}$: $l = \dfrac{1.5^2}{4} = \dfrac{2.25}{4} = 0.5625\,\mathrm{m}$, that is, about $56\,\mathrm{cm}$.
8. Answer: the quotient $\frac{T}{l}$ is not constant; the model is $T = 2\sqrt{l}$; a pendulum with a length of $1.5\,\mathrm{m}$ has a period of about $2.45\,\mathrm{s}$; $l = \frac{T^2}{4}$, for $T = 1.5\,\mathrm{s}$ we have $l \approx 56\,\mathrm{cm}$.

**Točkovanje:** a) 1 mark for the calculated quotients $\frac{T}{l}$ (or for comparing four times the length with twice the time), 1 mark for the conclusion that the quotient is not constant; b) 1 mark for the constant quotient $\frac{T}{\sqrt{l}}$, 1 mark for $c = 2$; c) 1 mark for $2.45\,\mathrm{s}$; d) 1 mark for $l = \frac{T^2}{4}$, 1 mark for $56\,\mathrm{cm}$.

### Oral question 1

:::premisli
Describe the properties of the power function $f(x) = x^{-n}$ with a negative integer exponent, where $n$ is a natural number.
---
The function is $f(x) = \frac{1}{x^n}$, so it is defined for all $x \ne 0$ and never takes the value $0$. Its graph is a hyperbola with the asymptotes $x = 0$ and $y = 0$. For even $n$ the function is even, all the values are positive and the graph passes through the points $(-1, 1)$ and $(1, 1)$. For odd $n$ the function is odd, $Z_f = \mathbb{R} \setminus \{0\}$, the branches lie in the 1st and 3rd quadrants and the graph passes through the points $(-1, -1)$ and $(1, 1)$.
:::

### Oral question 2

:::premisli
Explain when the power function $f(x) = x^n$ with a natural exponent $n \ge 2$ has an inverse function, and which function this is.
---
An inverse function exists only for an injective function, which takes each value at a single $x$. For odd $n$ the function $x^n$ increases on the whole of $\mathbb{R}$, so it has the inverse function $\sqrt[n]{x}$, defined for all real numbers. For even $n$ we have $(-x)^n = x^n$, so the function is not injective. We therefore restrict it to $[0, \infty)$, and its inverse function is $\sqrt[n]{x}$ for $x \ge 0$. We get the graph of the root function by reflecting the graph of the power in the line $y = x$.
:::

### Oral question 3

:::premisli
Give an example of a power dependence from everyday life and explain how you tell it apart from direct proportion.
---
An example is the volume of a cube as a function of its edge, $V = a^3$. In direct proportion the quotient $\frac{y}{x}$ is constant, so when $x$ is twice as large, $y$ is also twice as large. In a power dependence $y = c \cdot x^n$ the quotient $\frac{y}{x^n}$ is constant, so when $x$ is twice as large, the value $y$ becomes $2^n$ times as large. For a cube, an edge twice as long gives eight times the volume, so the volume is not directly proportional to the edge.
:::

## Drugače: Korak za korakom s številkami

You can draw the graph of a root from the table of a power, without calculating a single root.

1. Write a table for $y = x^3$:

| $x$ | $x^3$ |
|---|---|
| $-2$ | $-8$ |
| $-1$ | $-1$ |
| $0$ | $0$ |
| $1$ | $1$ |
| $2$ | $8$ |

2. Swap the columns. You get points on the graph of $y = \sqrt[3]{x}$: $(-8, -2)$, $(-1, -1)$, $(0, 0)$, $(1, 1)$, $(8, 2)$.
3. Plot them and join them up. Between $-1$ and $1$ the graph is steep, while further from the origin it is very shallow: for $y$ to grow from $1$ to $2$, $x$ must grow from $1$ to $8$.
4. For $\sqrt{x}$ you take only the rows with $x \ge 0$ from the table of $x^2$: $(0, 0)$, $(1, 1)$, $(4, 2)$, $(9, 3)$.

## Drugače: Kot zgodba

Maja, a tiler, gets an order for a square terrace. The customer asks: “If we extend the side from $2$ to $4$ metres, do I need twice as many tiles?” Maja draws a square and divides it into quarters: four times as many. The area is $a^2$, an even power; the length of a side is never negative, so only the right half of the parabola counts.

The following week the customer buys $20\,\mathrm{m^2}$ of tiles on special offer and asks how big a terrace they will cover. Maja now calculates backwards, with a root: $\sqrt{20} \approx 4.5$, so a side of about $4.5\,\mathrm{m}$. The power tells her how much material she needs for a given size, and the root what size she gets from the given material. These are inverse functions.

## Preveri se

? Which function has the table of values $x$: $-2, -1, 1, 2$ and $y$: $\frac{1}{4}, 1, 1, \frac{1}{4}$?
- $f(x) = x^2$
~ $x^2$ is indeed even, but at $x = 2$ it gives the value $4$, not $\frac{1}{4}$.
- $f(x) = x^{-1}$
~ $x^{-1}$ is odd: at $x = -1$ it gives $-1$, but the table has $1$.
+ $f(x) = x^{-2}$
- $f(x) = -x^2$
~ The minus in front of the power gives negative values; the table has only positive ones.
> $x^{-2} = \frac{1}{x^2}$ is even: $f(\pm 1) = 1$ and $f(\pm 2) = \frac{1}{4}$.

? Approximately how much is $\sqrt[3]{30}$?
- $10$
~ The cube root is not division by $3$: $10^3 = 1000$, which is far too much.
- $5.5$
~ This is approximately the square root: $5.5^2 \approx 30$, but $5.5^3 \approx 166$.
+ $3.1$
- $2.5$
~ $2.5^3 \approx 15.6$, which is half of $30$; since $30$ is close to $27$, the root is close to $3$.
> $3^3 = 27$ and $4^3 = 64$, $30$ is a little above $27$, so $\sqrt[3]{30}$ is a little above $3$ (about $3.11$).

? Why does $x^3$ have an inverse function on the whole of $\mathbb{R}$, while $x^2$ does not?
+ Because $x^3$ is injective and $x^2$ is not: $(-2)^2 = 2^2$.
- Because we cannot take roots of negative numbers.
~ This is true only for even roots and concerns the domain of the inverse, not the existence of the inverse. What decides is injectivity.
- Because the graph of $x^3$ is steeper than the graph of $x^2$.
~ Steepness does not matter. The inverse exists when each value belongs to only one $x$.
> The horizontal line $y = 4$ meets the parabola twice, while every horizontal line meets the graph of $x^3$ only once.

? The graph of $f(x) = x^n$ with an integer $n$ passes through the point $\left(2, \frac{1}{8}\right)$. What is $n$?
- $3$
~ $2^3 = 8$, not $\frac{1}{8}$; you forgot that the fraction means the reciprocal.
- $-8$
~ The exponent is not the value of the function: $2^{-8} = \frac{1}{256}$.
+ $-3$
- $-4$
~ $2^{-4} = \frac{1}{16}$; the fraction $\frac{1}{8}$ corresponds to $2^3$ in the denominator.
> $2^{-3} = \frac{1}{2^3} = \frac{1}{8}$.

? A carpenter makes a wooden cube, then another one with an edge three times as long. How many times as much wood does he use for the second cube?
- $3$ times
~ The edge becomes three times as long, but the volume grows with the third power of the edge.
- $9$ times
~ $3^2 = 9$ is the ratio of the areas of one face, not of the volumes.
+ $27$ times
> $V = a^3$, so $(3a)^3 = 27a^3$.

? (no calculator) There is a power dependence $y = c \cdot x^n$ between two quantities. For $x = 1$, $2$ and $4$ the values are $y = 3$, $24$ and $192$. Enter the exponent $n$.
= 3 | 0
~ 8 | $8$ is the factor by which $y$ is multiplied when you double $x$. This factor is $2^n$, and the exponent is $n$.
~ 1 | With $n = 1$ it would be direct proportion: $y$ would only double when $x$ doubles, but here it becomes $8$ times as large.
> When $x$ doubles, $y$ becomes $8$ times as large: $\frac{24}{3} = \frac{192}{24} = 8 = 2^3$. So $n = 3$ and $c = 3$, and the dependence is $y = 3x^3$.

? (no calculator) The picture shows the graph of the function $f(x) = (x - p)^3 + q$. Read the centre of symmetry from the graph, write down the rule and enter $f(4)$.
:::risba graf
opis: The increasing graph of the function f(x) = (x − p)³ + q in the shape of a cubic parabola for x from 0.3 to 3.7. The centre of symmetry is the marked point (2, 1), where the graph is horizontal for a moment. The graph also passes through the points (1, 0) and (3, 2).
x: -2 .. 5 | 1 | x
y: -4 .. 6 | 1 | y
f: (x-2)^3 + 1 | modra debelo | 0,3 .. 3,7
točka: 2; 1
točka: 1; 0
točka: 3; 2
:::
= 9 | 0
~ 217 | The sign: the centre $(2, 1)$ means a translation $2$ to the right, so $p = 2$ and the rule is $(x - 2)^3 + 1$, not $(x + 2)^3 + 1$.
~ 29 | $p$ and $q$ are swapped: $p$ is the x-coordinate of the centre ($2$), $q$ is its y-coordinate ($1$).
~ 7 | A translation $1$ up means $+1$, not $-1$.
> The centre is $(2, 1)$, so $p = 2$, $q = 1$ and $f(x) = (x - 2)^3 + 1$. So $f(4) = 2^3 + 1 = 9$.

? The braking distance model $s = 0.005 \cdot v^2$ was set up from measurements on a dry road between $30$ and $120\,\mathrm{km/h}$. Which conclusion is justified?
+ The prediction at $50\,\mathrm{km/h}$ on a dry road makes sense, but not for an icy road.
- The model is valid for every road, because it agrees with all the measurements.
~ The measurements are only from a dry road. On ice the braking distance is longer, $c$ would be larger.
- The linear model would be better, because it is simpler.
~ The line does not agree with all the measurements, and at low speeds it gives a negative distance.
- The model is wrong, because at $v = 0$ it gives a distance of $0$.
~ A car that is standing still has no braking distance, so this makes sense.
> The model is valid for the conditions in which the measurements were made: $50\,\mathrm{km/h}$ lies among the measurements, while ice is outside these conditions.

:::simboli
x | independent variable | |
n | exponent | | | an integer
f | power function; in Example 6 $f(x) = \dfrac{2}{x - 1} - 1$, in the quiz $f(x) = (x - p)^3 + q$ | f(x) = x^n |
y | value of the function | y = f(x) |
a | edge of the cube (in Example 4 the length of the board; in the transformations $y = a \cdot (x - p)^n + q$ the stretch factor) | a = \sqrt[3]{V} | m | the relation holds for a cube
a_1 | inner edge of the first box (in Example 4 the first length of the board) | | m
a_2 | edge of the larger box (in Example 4 the board twice as long) | | m
V | volume of the cube | V = a^3 | m^3
V_1 | volume of the first box | | m^3
V_2 | twice the volume | V_2 = 2 V_1 | m^3
S | area of the board | S = a \cdot b | m^2
b | width of the board | b = S \cdot a^{-1} | m
g | translated power function | g(x) = (x - 1)^{-2} + 2 |
T | period of the pendulum | T = c \cdot \sqrt{l} | s
l | length of the pendulum string | l = \dfrac{T^2}{4} | m
c | constant coefficient of the power dependence | c = \dfrac{y}{x^n} | | for the pendulum $c = 2$ for $l$ in m and $T$ in s, for the braking distance $c = 0.005$
m | mass of the wooden cube | m = 0.6 \cdot a^3 | kg | edge $a$ in dm
v | speed of the car | | km/h
s | braking distance | s = 0.005 \cdot v^2 | m | on a dry road
k | gradient of the line (linear model) | | |
p | translation of the graph in the direction of the $x$-axis | | | for negative $n$ the asymptote $x = p$
q | translation of the graph in the direction of the $y$-axis | | | for negative $n$ the asymptote $y = q$
D_f, Z_f | domain and range of the function $f$ | | |
:::

<<RACUN
limita: (x-1)^(-2)+2 | x | oo | 2
limita: (x-1)^(-2)+2 | x | 1 | oo
vrednost: 3.0/2.25 | 1.33
vrednost: 3.0/sqrt(2.25) | 2
vrednost: 1.0/sqrt(0.25) | 2
vrednost: 2*sqrt(1.5) | 2.4495
resi: 2*sqrt(l)=1.5 | l | 0.5625
vrednost: 1.5^2/4 | 0.5625
vrednost: 0.6*3^3 | 16.2
vrednost: 16.2/3 | 5.4
vrednost: 4.5/30^2 | 0.005
vrednost: (18-4.5)/(60-30) | 0.45
vrednost: 0.45*90-9 | 31.5
vrednost: 0.45*10-9 | -4.5
vrednost: 0.005*90^2 | 40.5
vrednost: 0.005*120^2 | 72
vrednost: 0.005*50^2 | 12.5
resi: 2^n=4 | n | 2
resi: 2/(x-1)-1=0 | x | 3
vrednost: 2/(0-1)-1 | -3
vrednost: 2/(5-1)-1 | -0.5
limita: 2/(x-1)-1 | x | oo | -1
resi: 3*2^n=24 | n | 3
vrednost: (4-2)^3+1 | 9
>>
