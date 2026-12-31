---
izvirnik: 482da3f6b550
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You are writing a phone app that draws the sound signal $y = \sin x$ on the screen. The program should also display the area of the region between the curve and the $x$ axis on the interval $[0, 2\pi]$. The first thought comes quickly: “That is just the definite integral. $\int_0^{2\pi} \sin x\,dx = 0$, so the region has no area.”

On the screen, however, you clearly see two arches, one above the axis and one below it. Something is not right. By the end of the lesson you will be able to say what, and to calculate the true area.

The same idea as for the area also helps with two more questions from product development. How much space does the rounded housing of a loudspeaker take up? How long is the curved edge of a screen? Each time you get the answer by cutting the shape into thin pieces and adding them up with an integral.

## Razlaga

**Block 1: the area under a graph.** From the previous topic you know: if $f(x) \ge 0$ on $[a, b]$, then
$$A = \int_a^b f(x)\,dx$$
is the area of the region between the graph, the $x$ axis and the vertical lines $x = a$, $x = b$. We cut the region into vertical strips of width $dx$ and height $f(x)$; the integral adds up their areas.

*Hitro preverjanje:* what is the area under $y = x^2$ on $[0, 3]$? (Odgovor: $\left[\frac{x^3}{3}\right]_0^3 = 9$.)

**Block 2: when the graph goes below the axis.** Where $f(x) < 0$, the strip has the “height” $f(x)$, which is negative. The integral counts such a piece with a minus sign. For the sine $\int_0^{\pi} \sin x\,dx = 2$ and $\int_{\pi}^{2\pi} \sin x\,dx = -2$. The sum is $0$ because the two pieces cancel, not because there is no area.

Area is always positive, so we take the absolute value:
$$A = \int_a^b |f(x)|\,dx.$$
In practice we find the zeros of $f$, split the interval at them and add up the absolute values of the individual integrals. For the sine: $A = 2 + |-2| = 4$. This refutes the first thought from the introduction.

:::premisli
Predict what $\int_{-1}^{1} x^3\,dx$ gives, and what the area of the region between $y = x^3$ and the $x$ axis on $[-1, 1]$ is.
---
The integral is $0$, because $x^3$ is an odd function and the pieces to the left and right of $0$ cancel. The area, however, is $2 \cdot \int_0^1 x^3\,dx = 2 \cdot \frac{1}{4} = \frac{1}{2}$.
:::

**Block 3: the area between two curves.** Let the graph of $f$ lie above the graph of $g$ on $[a, b]$. The strip now has the height $f(x) - g(x)$, so
$$A = \int_a^b \big(f(x) - g(x)\big)\,dx.$$
The limits $a$ and $b$ are often the intersections of the curves: you solve the equation $f(x) = g(x)$. To check which curve is on top, use one point between the intersections. The position relative to the $x$ axis does not matter here; only the difference counts.

*Hitro preverjanje:* the area between $y = x$ and $y = x^2$ on $[0, 1]$? (Odgovor: $\frac{1}{2} - \frac{1}{3} = \frac{1}{6}$; $y = x$ is on top.)

**Block 4: solids of revolution.** We rotate the graph of $f \ge 0$ on $[a, b]$ about the $x$ axis. This produces a **solid of revolution**, for example the housing of a loudspeaker or a knob. We cut the solid into thin discs perpendicular to the axis. The disc at $x$ is a cylinder of radius $f(x)$ and thickness $dx$, so it has the volume $\pi f(x)^2\,dx$. The sum:
$$V = \pi \int_a^b f(x)^2\,dx.$$
If the solid is hollow and the inner wall is described by $g$ ($0 \le g \le f$), the disc is a ring, and its area is $\pi(f^2 - g^2)$:
$$V = \pi \int_a^b \big(f(x)^2 - g(x)^2\big)\,dx.$$

*Hitro preverjanje:* what do you get if you rotate $y = r$ on $[0, h]$? (Odgovor: $\pi r^2 h$, the volume of a cylinder.)

:::premisli
A designer doubles the height of the profile $f$ everywhere. By what factor does the area under the graph increase, and by what factor the volume of the solid of revolution?
---
The area doubles, while the volume becomes four times as large. The formula for the volume contains $f^2$, because the cross-section is a circle and the area of a circle is proportional to the square of the radius.
:::

**Block 5: arc length.** We cut the curve $y = f(x)$ into short pieces. Along a piece $x$ changes by $dx$ and $y$ by approximately $f'(x)\,dx$. The piece is almost straight, so by Pythagoras' theorem its length is
$$\sqrt{dx^2 + \big(f'(x)\,dx\big)^2} = \sqrt{1 + f'(x)^2}\,dx.$$
The sum is the arc length:
$$L = \int_a^b \sqrt{1 + f'(x)^2}\,dx.$$
The formula contains the derivative $f'$, not $f$, because the length is determined by the gradient, not by the height.

*Hitro preverjanje:* the length of $y = \frac{3}{4}x$ on $[0, 4]$? (Odgovor: $4 \cdot \sqrt{1 + \frac{9}{16}} = 4 \cdot \frac{5}{4} = 5$, which is the hypotenuse of a $3$–$4$–$5$ triangle.)

**Everything together in a table.** Every application is the same procedure with a different slice:

| What we calculate | Thin slice | Contribution of the slice |
|---|---|---|
| area between $f$ and $g$ | rectangle | $(f - g)\,dx$ |
| volume of a solid of revolution | cylinder or ring | $\pi(f^2 - g^2)\,dx$ |
| arc length | sloping line segment | $\sqrt{1 + f'^2}\,dx$ |

## Rešeni primeri

### Example 1: an app icon

An app icon has the shape of the region between the line $y = 2x$ and the parabola $y = x^2$. The unit on both axes is $1\,\mathrm{cm}$. What is the area of the icon?

**Podatki:** $f(x) = 2x$, $g(x) = x^2$, unit $1\,\mathrm{cm}$
**Iščemo:** the area $A$ of the region between the curves

:::formula
$A = \displaystyle\int_a^b \big(f(x) - g(x)\big)\,dx$, where $f$ is on top
:::

**Rešitev:**

1. Intersections: $x^2 = 2x \Rightarrow x(x - 2) = 0$, so $a = 0$, $b = 2$.
2. Which one is on top: at $x = 1$ we have $2x = 2$ and $x^2 = 1$, so the line is above the parabola.
3. $A = \int_0^2 (2x - x^2)\,dx = \left[x^2 - \frac{x^3}{3}\right]_0^2 = 4 - \frac{8}{3} = \frac{4}{3}$.
4. Answer: the area of the icon is $\frac{4}{3}\,\mathrm{cm^2} \approx 1.33\,\mathrm{cm^2}$.

### Example 2: a loudspeaker housing

The profile of the housing of a small loudspeaker is the graph of $y = \sqrt{x}$ for $0 \le x \le 4$ (in centimetres). The housing is produced by rotating the profile about the $x$ axis. What is the volume of the housing?

**Podatki:** $f(x) = \sqrt{x}$, $a = 0\,\mathrm{cm}$, $b = 4\,\mathrm{cm}$, rotation about the $x$ axis
**Iščemo:** the volume $V$

:::formula
$V = \pi \displaystyle\int_a^b f(x)^2\,dx$
:::

**Rešitev:**

1. Square the profile: $f(x)^2 = (\sqrt{x})^2 = x$. The square is welcome, because the root disappears.
2. $V = \pi \int_0^4 x\,dx = \pi \left[\frac{x^2}{2}\right]_0^4 = 8\pi$.
3. Numerically: $8\pi \approx 25.13$.
4. Answer: the volume of the housing is $8\pi\,\mathrm{cm^3} \approx 25.1\,\mathrm{cm^3}$.

### Example 3: a strip for a curved screen (the reverse question)

The edge of a curved screen has the profile $y = \frac{2}{3}x^{3/2}$ (in centimetres), which starts at $x = 0$. The manufacturer has a sealing strip of length $\frac{14}{3}\,\mathrm{cm}$ and will stick it along the edge starting at $x = 0$. Up to which $x = b$ does the strip reach?

**Podatki:** $f(x) = \frac{2}{3}x^{3/2}$, start $a = 0$, length of the strip $L = \frac{14}{3}\,\mathrm{cm}$
**Iščemo:** the end point $b$

:::formula
$L = \displaystyle\int_a^b \sqrt{1 + f'(x)^2}\,dx$, then we express $b$ from $L(b)$
:::

**Rešitev:**

1. Derivative: $f'(x) = \frac{2}{3} \cdot \frac{3}{2} x^{1/2} = \sqrt{x}$, so $1 + f'(x)^2 = 1 + x$.
2. Length up to the point $b$: $L(b) = \int_0^b \sqrt{1 + x}\,dx = \frac{2}{3}\left[(1 + x)^{3/2}\right]_0^b = \frac{2}{3}\left((1 + b)^{3/2} - 1\right)$.
3. The equation $\frac{2}{3}\left((1 + b)^{3/2} - 1\right) = \frac{14}{3}$ gives $(1 + b)^{3/2} = 8$.
4. Raise to the power of $\frac{2}{3}$: $1 + b = 8^{2/3} = 4$, so $b = 3$.
5. Plausibility check: the straight line segment from $(0, 0)$ to $(3, 2\sqrt{3})$ measures $\sqrt{21} \approx 4.58$, which is slightly less than $\frac{14}{3} \approx 4.67$. The arc is indeed somewhat longer than the chord.
6. Answer: the strip reaches to $x = 3\,\mathrm{cm}$.

### Example 4: your turn

The app draws the signal $y = x^3 - 4x$ on $[-2, 2]$. What is the area of the region between the signal and the $x$ axis?

**Podatki:** $f(x) = x^3 - 4x$, $a = -2$, $b = 2$
**Iščemo:** the area $A$

:::formula
$A = \displaystyle\int_a^b |f(x)|\,dx$; split the interval at the zeros of $f$
:::

**Rešitev:**

1. Zeros: $x^3 - 4x = x(x - 2)(x + 2) = 0$, so $x = -2$, $0$, $2$.
2. On $[-2, 0]$: $\int_{-2}^{0} (x^3 - 4x)\,dx = \left[\frac{x^4}{4} - 2x^2\right]_{-2}^{0} = 0 - (4 - 8) = 4$.
3. Now calculate the integral on $[0, 2]$ and put the area together.

:::premisli
What is the area?
---
$\int_0^2 (x^3 - 4x)\,dx = (4 - 8) - 0 = -4$, the graph is below the axis there. The area is $A = 4 + |-4| = 8$. The integral over the whole interval would give $0$, the same mistake as the first thought in the introduction.
:::

## Pogoste napake

- **Taking the integral to be the area.** “$\int_{-2}^{2} (x^3 - 4x)\,dx = 0$, so the area is $0$.” The pieces below the axis count as negative and are subtracted from the pieces above the axis. Correction: find the zeros, integrate piece by piece and add up the absolute values.
- **Lower minus upper.** Anyone who calculates $\int (g - f)\,dx$ gets a negative “area”, or else swaps the limits to fix the sign blindly. Correction: use a point between the intersections to check which curve is on top, and subtract upper minus lower.
- **Forgotten square for a solid of revolution.** $V = \pi \int f\,dx$ is wrong, because the cross-section is a circle with area $\pi f^2$. Equally wrong is $\pi \left(\int f\,dx\right)^2$: we square the function, not the integral.
- **The ring as the square of the difference.** For a hollow solid it is not $\pi \int (f - g)^2\,dx$, because the area of a ring is not $\pi(f - g)^2$. The correct expression is $\pi(f^2 - g^2)$: the large circle minus the hole.
- **$f$ instead of $f'$ in the arc length.** $\int \sqrt{1 + f^2}\,dx$ confuses height with gradient. The horizontal line $y = 5$ has the length $1$ on $[0, 1]$, not $\sqrt{26}$. Correction: under the root there is always the derivative.

## Povzetek

- Area between $f$ (upper) and $g$ (lower) on $[a, b]$: $A = \int_a^b (f - g)\,dx$; the limits are often the intersections.
- The definite integral is not the area when the graph crosses the axis; the area is $\int_a^b |f|\,dx$, calculated piece by piece between the zeros.
- Solid of revolution about the $x$ axis: $V = \pi \int_a^b f^2\,dx$, hollow: $V = \pi \int_a^b (f^2 - g^2)\,dx$.
- Arc length: $L = \int_a^b \sqrt{1 + f'^2}\,dx$; an arc is always at least as long as its chord.
- The common idea: cut into thin slices, write down the contribution of one slice, integrate.

## Za izpit

You must be able to state:
- the formula for the area between the graphs of continuous functions $f \ge g$ on $[a, b]$, with an explanation using vertical strips of height $f - g$;
- why $\int_a^b f(x)\,dx$ is not the area when $f$ changes sign, and how you calculate $\int_a^b |f(x)|\,dx$ piece by piece between the zeros;
- the derivation of the formula $V = \pi \int_a^b f(x)^2\,dx$ using slices, and the formula for a hollow solid with the condition $0 \le g \le f$;
- the derivation of the formula $L = \int_a^b \sqrt{1 + f'(x)^2}\,dx$ using Pythagoras' theorem, and the condition that $f$ is continuously differentiable;
- the justification that an arc is at least as long as its chord and that $L \ge b - a$.

### Task 1

A region is bounded by the parabola $y = x^2 + 1$ and the line $y = x + 3$. (a) Calculate the area of the region. (b) The region is rotated about the $x$ axis. Calculate the volume of the resulting hollow solid.

**Rešitev:**

1. Intersections: $x^2 + 1 = x + 3 \Rightarrow x^2 - x - 2 = (x - 2)(x + 1) = 0$, so $a = -1$, $b = 2$.
2. Which one is on top: at $x = 0$ we have $x + 3 = 3$ and $x^2 + 1 = 1$, so the line is above the parabola. On $[-1, 2]$ both functions are positive, so $0 \le g \le f$ holds for $f(x) = x + 3$, $g(x) = x^2 + 1$.
3. Area: $A = \int_{-1}^{2} (x + 2 - x^2)\,dx = \left[\frac{x^2}{2} + 2x - \frac{x^3}{3}\right]_{-1}^{2} = \frac{10}{3} - \left(-\frac{7}{6}\right) = \frac{9}{2}$.
4. Difference of the squares: $f^2 - g^2 = (x^2 + 6x + 9) - (x^4 + 2x^2 + 1) = -x^4 - x^2 + 6x + 8$.
5. Integral: $\int_{-1}^{2} (-x^4 - x^2 + 6x + 8)\,dx = \left[-\frac{x^5}{5} - \frac{x^3}{3} + 3x^2 + 8x\right]_{-1}^{2} = \frac{284}{15} - \left(-\frac{67}{15}\right) = \frac{117}{5}$.
6. Volume: $V = \pi \cdot \frac{117}{5} = \frac{117\pi}{5} \approx 73.51$.
7. Answer: $A = \frac{9}{2}$, $V = \frac{117\pi}{5} \approx 73.5$. The calculation $\pi \int (f - g)^2\,dx$ would be wrong, because the cross-section is not a circle but a ring.

### Task 2

Calculate the arc length of the curve $y = \frac{x^2}{4} - \frac{\ln x}{2}$ on the interval $[1, e]$. Check the result with the length of the chord.

**Rešitev:**

1. Derivative: $f'(x) = \frac{x}{2} - \frac{1}{2x}$.
2. The expression under the root: $1 + f'(x)^2 = 1 + \frac{x^2}{4} - \frac{1}{2} + \frac{1}{4x^2} = \frac{x^2}{4} + \frac{1}{2} + \frac{1}{4x^2} = \left(\frac{x}{2} + \frac{1}{2x}\right)^2$.
3. On $[1, e]$ we have $\frac{x}{2} + \frac{1}{2x} > 0$, so $\sqrt{1 + f'(x)^2} = \frac{x}{2} + \frac{1}{2x}$.
4. Length: $L = \int_1^e \left(\frac{x}{2} + \frac{1}{2x}\right)dx = \left[\frac{x^2}{4} + \frac{\ln x}{2}\right]_1^e = \frac{e^2}{4} + \frac{1}{2} - \frac{1}{4} = \frac{e^2 + 1}{4}$.
5. Numerically: $L \approx 2.097$.
6. Chord: the endpoints are $\left(1, \frac{1}{4}\right)$ and $\left(e, \frac{e^2}{4} - \frac{1}{2}\right)$, and the differences of the coordinates are $e - 1 \approx 1.718$ and $\frac{e^2}{4} - \frac{3}{4} \approx 1.097$. The chord measures $\sqrt{(e - 1)^2 + \left(\frac{e^2}{4} - \frac{3}{4}\right)^2} \approx 2.039$.
7. Answer: $L = \frac{e^2 + 1}{4} \approx 2.10$, which is slightly more than the chord $2.04$, as it must be.

### Task 3

Derive the formula for the volume of the solid produced by rotating the graph of a function $f$ about the $x$ axis on $[a, b]$. State the conditions on $f$ precisely. Then use the formula to derive the volume of a sphere of radius $r$, and explain why the calculation $\pi \left(\int_a^b f(x)\,dx\right)^2$ does not give the volume.

**Rešitev:**

1. Conditions: $f$ is continuous on $[a, b]$ and $f \ge 0$.
2. Slice: we cut the solid with planes perpendicular to the $x$ axis. The cross-section at $x$ is a circle of radius $f(x)$ and area $\pi f(x)^2$, and a slice of thickness $dx$ is almost a cylinder with the volume $\pi f(x)^2\,dx$.
3. Sum: the sum of the volumes of the slices is a Riemann sum for the function $\pi f^2$. Since $f$ is continuous, $\pi f^2$ is continuous too, so the sums converge to $V = \pi \int_a^b f(x)^2\,dx$ as the thickness of the slices tends to $0$.
4. Sphere: it is produced by rotating the semicircle $f(x) = \sqrt{r^2 - x^2}$ on $[-r, r]$; there $f$ is continuous and $f \ge 0$.
5. $V = \pi \int_{-r}^{r} (r^2 - x^2)\,dx = \pi \left[r^2 x - \frac{x^3}{3}\right]_{-r}^{r} = \pi \left(\frac{2r^3}{3} + \frac{2r^3}{3}\right) = \frac{4\pi r^3}{3}$.
6. The wrong calculation: $\pi \left(\int_a^b f\,dx\right)^2$ squares the area under the graph, not the radius of each slice. A counterexample is the cylinder $f(x) = r$ on $[0, h]$: the correct result is $V = \pi r^2 h$, while the wrong calculation gives $\pi (rh)^2 = \pi r^2 h^2$, which agrees only for $h = 1$ and also has the wrong unit.
7. Conclusion: we square the function under the integral, because the contribution of each slice is proportional to the square of its radius.

## Drugače: Na sliki

Imagine three pictures drawn one below the other.

- **Area.** Between two curves stands a narrow upright rectangle. Its lower edge touches $g$, the upper one $f$, and its width is $dx$. When you move it from $a$ to $b$, it colours the whole region.
- **Solid of revolution.** The same rectangle rotates about the $x$ axis and becomes a thin coin of radius $f(x)$. If there is also $g$ below, the coin has a hole of radius $g(x)$, like a washer. The stack of coins from $a$ to $b$ is the solid.
- **Arc.** On the curve there is a short sloping segment. Below it is a right-angled triangle: the horizontal side is $dx$, the vertical side is $f'(x)\,dx$, and the hypotenuse is the segment. The hypotenuses strung together give the curve.

In all three, the integral is just a machine that adds up infinitely many thin pieces. The only difference is what one piece is.

## Drugače: Bolj natančno

**Area.** Let $f, g$ be continuous on $[a, b]$ and $f \ge g$. For a partition $a = x_0 < x_1 < \dots < x_n = b$ and points $\xi_i \in [x_{i-1}, x_i]$, $\sum_i \big(f(\xi_i) - g(\xi_i)\big)\Delta x_i$ is the area of a union of rectangles. As the longest $\Delta x_i$ tends to $0$, this Riemann sum converges to $\int_a^b (f - g)\,dx$, so this is how we define the area of the region.

**Volume.** The disc on $[x_{i-1}, x_i]$ lies between two cylinders with radii $m_i = \min f$ and $M_i = \max f$ on this subinterval. The volume of the solid is therefore between $\sum \pi m_i^2 \Delta x_i$ and $\sum \pi M_i^2 \Delta x_i$. These two sums are the lower and the upper Darboux sum for $\pi f^2$ and converge to $\pi \int_a^b f^2\,dx$.

**Arc length.** Let $f$ be continuously differentiable. We define the length as the supremum of the lengths of the inscribed polygonal lines. The segment between $\big(x_{i-1}, f(x_{i-1})\big)$ and $\big(x_i, f(x_i)\big)$ measures $\sqrt{\Delta x_i^2 + \Delta y_i^2}$. By the mean value theorem (Lagrange's theorem) $\Delta y_i = f'(\xi_i)\Delta x_i$ for some $\xi_i$, so the length of the polygonal line is $\sum \sqrt{1 + f'(\xi_i)^2}\,\Delta x_i$, a Riemann sum for $\sqrt{1 + f'^2}$. Since $\sqrt{1 + f'^2} \ge 1$, it follows that $L \ge b - a$; since a segment is the shortest path, $L$ is also at least the length of the chord.

## Preveri se

? Which statement is correct?
- $\int_a^b f(x)\,dx$ is always the area of the region between the graph of $f$ and the $x$ axis.
~ This holds only if $f \ge 0$ on $[a, b]$. The pieces below the axis make a negative contribution.
+ If $f \ge g$ on $[a, b]$, the area of the region between the graphs is $\int_a^b (f - g)\,dx$, whether or not the graphs cross the $x$ axis.
- The volume of a solid of revolution about the $x$ axis is $\pi$ times the area under the graph.
~ That would be $\pi \int f\,dx$. The cross-section is a circle with area $\pi f^2$, so there is a square in the integral.
> Only the height of the strip $f - g$ counts, and it is positive wherever the region lies relative to the axis.

? What is the area of the region between the parabola $y = x^2$ and the line $y = 4$?
- $\frac{16}{3}$
~ That is $\int_{-2}^{2} x^2\,dx$, the area under the parabola. The region you are looking for is above the parabola and below the line.
+ $\frac{32}{3}$
- $-\frac{32}{3}$
~ You subtracted the upper curve from the lower one ($x^2 - 4$). An area cannot be negative.
> The intersections are $x = \pm 2$, the line is on top: $\int_{-2}^{2} (4 - x^2)\,dx = 16 - \frac{16}{3} = \frac{32}{3}$.

? Where is the mistake? “We rotate $y = 2x$ on $[0, 1]$ about the $x$ axis. $V = \pi \int_0^1 2x\,dx = \pi$.”
+ The square is missing in the integral: the correct result is $\pi \int_0^1 4x^2\,dx = \frac{4\pi}{3}$.
- The limits are wrong, we should integrate from $0$ to $2$.
~ The limits are the values of $x$, which are given: $[0, 1]$. The number $2$ is the radius at the end, not a limit.
- There is no mistake, the volume of the cone really is $\pi$.
~ A cone of radius $2$ and height $1$ has $V = \frac{1}{3}\pi \cdot 2^2 \cdot 1 = \frac{4\pi}{3}$.
> The cross-section at $x$ is a circle of radius $2x$ and area $\pi(2x)^2$. The result agrees with the formula for a cone.

? Compare the arc length of the parabola $y = x^2$ from $(0, 0)$ to $(1, 1)$ with the length of the line segment between the same two points.
+ The arc is longer than the line segment.
- The line segment is longer than the arc.
~ A line segment is the shortest path between two points, so it cannot be longer than any curve.
- They are equally long, because they have the same endpoints.
~ The same endpoints do not mean the same length; the arc bends and covers more.
> The line segment measures $\sqrt{2} \approx 1.41$, the arc $\int_0^1 \sqrt{1 + 4x^2}\,dx \approx 1.48$.

? An engineer wants to calculate how much metal trim is needed for the curved edge of a phone case with the profile $y = f(x)$, $a \le x \le b$. Which integral should be used?
- $\int_a^b f(x)\,dx$
~ That is the area under the edge, not its length.
- $\pi \int_a^b f(x)^2\,dx$
~ That is the volume of the solid produced by rotating the profile.
- $\int_a^b \sqrt{1 + f(x)^2}\,dx$
~ Under the root there must be the derivative. The length is determined by the gradient, not by the height.
+ $\int_a^b \sqrt{1 + f'(x)^2}\,dx$
> The length of the trim is the arc length. Each short piece is the hypotenuse of a triangle with the shorter sides $dx$ and $f'(x)\,dx$.

:::simboli
A | area of the region | A = \int_a^b \big(f(x) - g(x)\big)\,dx | | below the x axis we integrate the absolute value of f
a, b | limits of integration (endpoints of the interval)
f | function (upper curve) | | | for a solid of revolution, the function being rotated
g | function (lower curve) | | | the graph of f lies above the graph of g
f' | derivative of the function f | | | determines the gradient of the curve
x | independent variable
d | symbol of the differential (dx) in the integral
V | volume of the solid of revolution about the x axis | V = \pi \int_a^b f(x)^2\,dx
L | arc length of the curve | L = \int_a^b \sqrt{1 + f'(x)^2}\,dx
:::
