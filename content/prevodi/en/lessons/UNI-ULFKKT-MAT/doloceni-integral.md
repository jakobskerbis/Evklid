---
izvirnik: 7e880fce2978
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

During a summer storm, put a cylindrical glass in the garden and every ten minutes measure the height of the water in it with a ruler. Meanwhile, a weather station reports the **rainfall intensity** in millimetres per hour, which changes all the time during the storm. From the height of the water you get the intensity by differentiation. The other way round, you multiply the intensity in each short step by the length of the step and add up the contributions: the limit of such sums is the **definite integral**, which gives back the height of the water in the glass. On the graph of the intensity this is the **area** under the curve; the same idea gives us distance travelled from velocity, work from force, areas of regions, volumes of solids of revolution and **mean values**.

The idea is more than two thousand years old: Archimedes calculated the area of a segment of a parabola by filling it with smaller and smaller triangles. The precise definition with sums of rectangles was given in the 19th century by Bernhard Riemann, so we speak of the Riemann integral. The essential discovery of Newton and Leibniz, however, was that the integral need not be calculated as a limit of sums, because we get it from an antiderivative.

We assume that you can already find the indefinite integral (antiderivative) of the basic functions.

## Razlaga

The definite integral is easiest to understand if you put it next to two things you already know:

| | derivative | indefinite integral | definite integral |
|---|---|---|---|
| question | how fast does the quantity change? | which function has the given derivative? | how much has accumulated from $a$ to $b$? |
| result | function $f'$ | family of functions $F + C$ | one number |
| on the graph | gradient of the tangent | — | signed area |

We build the last column from sums, and its link with the middle one, the indefinite integral, is given by the Newton-Leibniz formula (point 6).

**1. The Riemann sum.** Let $f$ be a bounded function on $[a, b]$. We divide the interval by the points $a = x_0 < x_1 < \dots < x_n = b$ into $n$ subintervals of lengths $\Delta x_i = x_i - x_{i-1}$. In each subinterval we choose a point $\xi_i \in [x_{i-1}, x_i]$ and form the **Riemann sum**

$$R = \sum_{i=1}^{n} f(\xi_i)\, \Delta x_i.$$

Each term is the area of a rectangle with height $f(\xi_i)$ and width $\Delta x_i$. The sum is an approximation to the area under the graph.

:::premisli
The function $f$ is strictly increasing on $[a, b]$, and for $\xi_i$ you always take the left endpoint of the subinterval. Is the Riemann sum greater or smaller than the true area?
---
Smaller. On every subinterval an increasing function has its least value at the left endpoint, so every rectangle lies below the graph.
:::

**2. The definite integral.** Let $f$ be bounded on $[a, b]$. The function $f$ is **integrable** on $[a, b]$ if there exists a number $I$ with this property: for every $\varepsilon > 0$ there exists $\delta > 0$ such that $|R - I| < \varepsilon$ for every partition with $\max \Delta x_i < \delta$ and every choice of the points $\xi_i$. The number $I$ is the **definite integral** of the function $f$ on $[a, b]$:

$$\int_a^b f(x)\, dx = \lim_{\max \Delta x_i \to 0} \sum_{i=1}^{n} f(\xi_i)\, \Delta x_i.$$

The number $a$ is the lower limit, $b$ the upper limit, and $f$ is the integrand.

**Theorem (sufficient conditions for integrability).** If $f$ is continuous on the closed interval $[a, b]$, it is integrable on it. Every bounded function with finitely many points of discontinuity and every monotonic function on $[a, b]$ are also integrable. Boundedness alone is not enough (Dirichlet function in the section “More precisely”).

**Geometric meaning.** The integral is a **signed area**: the parts below the $x$-axis count as negative. That is why $\int_0^{2\pi} \sin x\, dx = 0$, although the region between the graph and the axis is not empty.

**3. Properties.** For integrable $f$ and $g$ and constants $\alpha$, $\beta$ the following hold:

- **linearity:** $\int_a^b (\alpha f + \beta g)\, dx = \alpha \int_a^b f\, dx + \beta \int_a^b g\, dx$,
- **additivity:** $\int_a^b f\, dx = \int_a^c f\, dx + \int_c^b f\, dx$,
- **convention:** $\int_a^a f\, dx = 0$ and $\int_b^a f\, dx = -\int_a^b f\, dx$,
- **monotonicity:** if $f \le g$ on $[a, b]$, then $\int_a^b f\, dx \le \int_a^b g\, dx$,
- **estimate:** if $m \le f(x) \le M$ on $[a, b]$, then $m(b - a) \le \int_a^b f\, dx \le M(b - a)$ (monotonicity applied to the constants $m$ and $M$),
- **absolute value:** $\left|\int_a^b f\, dx\right| \le \int_a^b |f|\, dx$ (from $-|f| \le f \le |f|$).

**Symmetry.** Let $f$ be integrable on $[-a, a]$. If $f$ is odd, then $\int_{-a}^{a} f(x)\, dx = 0$, because the areas to the left and right of the $y$-axis cancel out (with the substitution $x = -t$ we get $\int_{-a}^0 f\,dx = \int_0^a f(-t)\,dt = -\int_0^a f\,dt$). If $f$ is even, then $\int_{-a}^{a} f(x)\, dx = 2\int_0^a f(x)\, dx$. This often saves calculation: $\int_{-2}^{2} x^5 \cos x\, dx = 0$ without looking for an antiderivative.

The estimate is useful when we cannot calculate the integral exactly. For example, for $f(x) = e^{-x^2}$ on $[0, 1]$ we have $e^{-1} \le f(x) \le 1$, so $0.367 < \int_0^1 e^{-x^2}\, dx \le 1$. This integral appears with the normal distribution in statistics and cannot be expressed in terms of elementary functions.

**4. The mean value theorem for integrals.** If $f$ is continuous on $[a, b]$, there exists $\xi \in [a, b]$ such that

$$\int_a^b f(x)\, dx = f(\xi)(b - a).$$

The number $\bar f = \dfrac{1}{b - a} \displaystyle\int_a^b f(x)\, dx$ is the **mean value** of the function on $[a, b]$. A rectangle with height $\bar f$ has the same area as the region under the graph.

*Proof.* A continuous function on $[a, b]$ attains its least value $m$ and its greatest value $M$. By the estimate, $m \le \bar f \le M$, and by the intermediate value theorem there exists $\xi \in [a, b]$ with $f(\xi) = \bar f$. Without continuity the theorem does not hold: for $f = 0$ on $[0, 1)$ and $f = 1$ on $[1, 2]$ we have $\bar f = \frac{1}{2}$, but $f$ does not take the value $\frac12$.

**5. The fundamental theorem of calculus.** Let $f$ be continuous on $[a, b]$. The function

$$F(x) = \int_a^x f(t)\, dt$$

is differentiable on $[a, b]$ (one-sidedly at the endpoints) and $F'(x) = f(x)$. An integral with a variable upper limit is therefore an antiderivative of the integrand. Differentiation and integration are inverse operations.

*Proof.* For $h \neq 0$, by additivity and the mean value theorem,
$$\frac{F(x + h) - F(x)}{h} = \frac{1}{h} \int_x^{x+h} f(t)\, dt = f(\xi_h)$$
for some $\xi_h$ between $x$ and $x + h$. As $h \to 0$, $\xi_h \to x$, and by continuity $f(\xi_h) \to f(x)$.

If the upper limit is a differentiable function $u(x)$, the chain rule gives $\frac{d}{dx}\int_a^{u(x)} f(t)\,dt = f(u(x))\,u'(x)$.

:::premisli
What is $F(a)$? Explain using area, not the derivative: why is $F$ increasing when $f > 0$?
---
$F(a) = \int_a^a f(t)\, dt = 0$. When you move the upper limit to the right, you add a positive area, so $F$ increases; $F' = f > 0$ says the same.
:::

**6. The Newton-Leibniz formula.** If $F$ is any antiderivative of a continuous function $f$ on $[a, b]$ (that is, $F' = f$), then

$$\int_a^b f(x)\, dx = F(b) - F(a) = \Big[F(x)\Big]_a^b.$$

*Proof.* By the fundamental theorem, the function $\Phi(x) = \int_a^x f(t)\,dt$ is an antiderivative of $f$. Since $(F - \Phi)' = 0$, $F - \Phi$ is constant on the interval (a consequence of Lagrange's mean value theorem), so $F(b) - F(a) = \Phi(b) - \Phi(a) = \int_a^b f(t)\,dt - 0$.

Method: (1) find the indefinite integral, (2) substitute the upper limit, (3) subtract the value at the lower limit. The constant $C$ cancels in the subtraction, so we do not write it. If $f$ is not bounded on $[a, b]$, we must not use the formula.

**Substitution in a definite integral.** Let $g$ be continuously differentiable on $[a, b]$ and $f$ continuous on $g([a, b])$. If we introduce $t = g(x)$, we also change the limits: $\int_a^b f(g(x)) g'(x)\, dx = \int_{g(a)}^{g(b)} f(t)\, dt$. (If $F' = f$, then $(F \circ g)' = f(g)\,g'$, so both sides are equal to $F(g(b)) - F(g(a))$.) This way there is no need to return to the old variable. Example: for $\int_0^1 2x e^{x^2}\, dx$ we introduce $t = x^2$, $dt = 2x\, dx$; the limits become $t = 0$ and $t = 1$, so the integral is $\int_0^1 e^t\, dt = e - 1 \approx 1.718$.

For continuously differentiable $u$ and $v$ we also have **integration by parts** with limits: $\int_a^b u v'\, dx = \Big[uv\Big]_a^b - \int_a^b u' v\, dx$.

**7. Area.** The area of the region between the graph of $f$ and the $x$-axis on $[a, b]$ is $\int_a^b |f(x)|\, dx$; we split the interval at the zeros and take the parts below the axis with the opposite sign. The area of the region between the graphs $f \ge g$ on $[a, b]$ is

$$S = \int_a^b \big(f(x) - g(x)\big)\, dx.$$

The limits are often the points of intersection of the graphs, which we get from the equation $f(x) = g(x)$. If the graphs cross in between, we split the interval and on each part subtract the lower graph from the upper one; in general $S = \int_a^b |f(x) - g(x)|\, dx$. For the area of the region between the sine curve and the $x$-axis on $[0, 2\pi]$ we get $\int_0^{\pi} \sin x\, dx - \int_{\pi}^{2\pi} \sin x\, dx = 2 + 2 = 4$.

**8. Volume of a solid of revolution.** When the region under the graph of $f \ge 0$ on $[a, b]$ is rotated about the $x$-axis, a solid of revolution is formed. The cross-section at $x$ is a circle with radius $f(x)$ and area $\pi f(x)^2$. We add up thin slices:

$$V = \pi \int_a^b f(x)^2\, dx.$$

**9. Other uses.** Distance from velocity $s = \int_{t_1}^{t_2} v(t)\, dt$, work done by a variable force $W = \int_{x_1}^{x_2} F(x)\, dx$, change in a quantity from its rate of change $\Delta Q = \int Q'(t)\, dt$, length of a curve $\ell = \int_a^b \sqrt{1 + f'(x)^2}\, dx$.

## Rešeni primeri

### Example 1 (easier)

Calculate $\displaystyle \int_1^3 (3x^2 - 2x)\, dx$.

**Podatki:** integrand $f(x) = 3x^2 - 2x$, lower limit $a = 1$, upper limit $b = 3$
**Iščemo:** the value of the definite integral

:::formula
The Newton-Leibniz formula: $\int_a^b f(x)\, dx = F(b) - F(a)$, where $F' = f$. For powers: $\int x^n\, dx = \frac{x^{n+1}}{n + 1}$.
:::

**Rešitev:**

1. Antiderivative: $F(x) = 3 \cdot \frac{x^3}{3} - 2 \cdot \frac{x^2}{2} = x^3 - x^2$.
2. Check by differentiating: $F'(x) = 3x^2 - 2x = f(x)$.
3. Substitute the upper and lower limits: $F(3) = 27 - 9 = 18$ and $F(1) = 1 - 1 = 0$.
4. $\int_1^3 (3x^2 - 2x)\, dx = 18 - 0 = 18$.
5. Answer: the integral is equal to $18$. Since $f > 0$ on $[1, 3]$, this is also the area of the region under the graph.

### Example 2

Calculate the area of the region bounded by the parabola $y = 4 - x^2$ and the line $y = x + 2$.

**Podatki:** $f(x) = 4 - x^2$, $g(x) = x + 2$
**Iščemo:** the area $S$ of the region between the graphs

:::formula
$S = \int_a^b \big(f(x) - g(x)\big)\, dx$, where $f \ge g$ on $[a, b]$, and the limits $a$ and $b$ are the solutions of the equation $f(x) = g(x)$.
:::

**Rešitev:**

1. Points of intersection: $4 - x^2 = x + 2 \iff x^2 + x - 2 = 0 \iff (x + 2)(x - 1) = 0$, so $a = -2$, $b = 1$.
2. Which graph is on top: at $x = 0$ we have $f(0) = 4 > g(0) = 2$, so the parabola is above the line.
3. The difference (upper graph minus lower, so that the integrand is non-negative): $f(x) - g(x) = 2 - x - x^2$.
4. Antiderivative: $F(x) = 2x - \frac{x^2}{2} - \frac{x^3}{3}$.
5. $F(1) = 2 - \frac{1}{2} - \frac{1}{3} = \frac{7}{6}$ and $F(-2) = -4 - 2 + \frac{8}{3} = -\frac{10}{3}$.
6. $S = \frac{7}{6} + \frac{10}{3} = \frac{7}{6} + \frac{20}{6} = \frac{27}{6} = \frac{9}{2}$.
7. Answer: the area of the region is $\frac{9}{2} = 4.5$ square units.

### Example 3 (harder)

The region between the graph of $f(x) = \sqrt{x}$, the $x$-axis and the line $x = 4$ is rotated about the $x$-axis. Lengths are in decimetres. We stand the resulting vessel upright, with its vertex at the bottom, so that $x$ is the height above the bottom. Calculate the volume of the vessel in litres and the mean area of its cross-section. How high does the water reach when the vessel is filled to half its volume? How fast does the water level rise at a height of $2\,\mathrm{dm}$ if water flows in at $0.5\,\mathrm{L/s}$?

**Podatki:** $f(x) = \sqrt{x}$, interval $[0, 4]$, unit of length $1\,\mathrm{dm}$, $1\,\mathrm{dm^3} = 1\,\mathrm{L}$, inflow $\frac{dV}{dt} = 0.5\,\mathrm{L/s}$
**Iščemo:** the volume $V$, the mean cross-sectional area $\bar A$, the height $h_{1/2}$ at half the volume and the rate of rise of the water level $\frac{dh}{dt}$ at $h = 2\,\mathrm{dm}$

:::formula
$V = \pi \int_a^b f(x)^2\, dx$; mean value $\bar A = \dfrac{1}{b - a} \displaystyle\int_a^b A(x)\, dx$, where $A(x) = \pi f(x)^2$. Fundamental theorem: $\frac{d}{dh}\int_0^h A(x)\,dx = A(h)$.
:::

**Rešitev:**

1. We need the square of the function because the cross-section is a circle with radius $f(x)$: $f(x)^2 = (\sqrt{x})^2 = x$.
2. $V = \pi \int_0^4 x\, dx = \pi \Big[\frac{x^2}{2}\Big]_0^4 = \pi \cdot \frac{16}{2} = 8\pi$.
3. Numerically: $8\pi \approx 25.13$, so $V \approx 25.1\,\mathrm{dm^3} = 25.1\,\mathrm{L}$.
4. The cross-section at $x$ is a circle with area $A(x) = \pi x$ (in $\mathrm{dm^2}$).
5. Mean area: $\bar A = \frac{1}{4 - 0} \cdot 8\pi = 2\pi \approx 6.28\,\mathrm{dm^2}$. A cylinder with height $4\,\mathrm{dm}$ and this base area has the same volume.
6. The volume of water up to height $h$ is an integral with a variable upper limit: $V(h) = \pi \int_0^h x\, dx = \frac{\pi h^2}{2}$.
7. Half the volume: $\frac{\pi h^2}{2} = 4\pi$, so $h^2 = 8$ and $h_{1/2} = 2\sqrt{2} \approx 2.83\,\mathrm{dm}$. At half the volume the water level is above half the height, because the vessel is wider at the top.
8. Speed of the water level: by the fundamental theorem $\frac{dV}{dh} = A(h) = \pi h$, and by the chain rule $\frac{dV}{dt} = \pi h \frac{dh}{dt}$.
9. At $h = 2\,\mathrm{dm}$: $\frac{dh}{dt} = \frac{0.5\,\mathrm{dm^3/s}}{2\pi\,\mathrm{dm^2}} = 0.0796\,\mathrm{dm/s} \approx 0.80\,\mathrm{cm/s}$.
10. Answer: the vessel has a volume of $8\pi\,\mathrm{dm^3} \approx 25.1\,\mathrm{L}$; the mean cross-sectional area is $2\pi\,\mathrm{dm^2} \approx 6.28\,\mathrm{dm^2}$; half the volume reaches a height of $2.83\,\mathrm{dm}$, and at a height of $2\,\mathrm{dm}$ the water level rises at about $0.80\,\mathrm{cm/s}$.

### Example 4: your turn

A summer storm lasts $2$ hours. The rainfall intensity at a weather station is described by the model $i(t) = 6t - 3t^2$ (in $\mathrm{mm/h}$, time $t$ in hours). How many millimetres of rain fall, and what is the mean rainfall intensity during the storm?

**Podatki:** $i(t) = 6t - 3t^2$ in $\mathrm{mm/h}$, $t$ in hours, interval $[0, 2]\,\mathrm{h}$
**Iščemo:** the depth of rainfall $h$ and the mean intensity $\bar i$

:::formula
$h = \int_0^2 i(t)\, dt$ (Newton-Leibniz: $F(b) - F(a)$); $\bar i = \dfrac{1}{b - a} \displaystyle\int_a^b i(t)\, dt$.
:::

**Rešitev:**

1. Antiderivative: $F(t) = 6 \cdot \frac{t^2}{2} - 3 \cdot \frac{t^3}{3} = 3t^2 - t^3$; checking by differentiation gives $6t - 3t^2$.
2. Substitute the limits $0$ and $2$, then divide the result by the length of the interval.

:::premisli
How much rain falls, and what is the mean intensity?
---
$h = F(2) - F(0) = 12 - 8 - 0 = 4\,\mathrm{mm}$, which is $4$ litres of water per square metre. The mean intensity is $\bar i = \frac{4\,\mathrm{mm}}{2\,\mathrm{h}} = 2\,\mathrm{mm/h}$, less than the maximum $i(1) = 3\,\mathrm{mm/h}$.
:::

## Pogoste napake

- **Area as an integral without the absolute value.** $\int_0^{2\pi} \sin x\, dx = 0$, but the area of the region is $4$. When calculating an area, split the interval at the zeros of the function.
- **Wrong order of subtraction.** The Newton-Leibniz formula is $F(b) - F(a)$: upper limit minus lower limit. For the area between two graphs, subtract the lower graph from the upper one.
- **Forgotten limits in substitution.** When you introduce $t = g(x)$, change the limits to $g(a)$ and $g(b)$, or else return to $x$ before substituting. Mixing the two gives a wrong result.
- **The square in a solid of revolution.** The formula is $\pi \int f^2\, dx$, not $\pi \int f\, dx$ or $\left(\int f\, dx\right)^2$.
- **Integrating across a pole.** $\int_{-1}^{1} \frac{1}{x^2}\, dx$ is not equal to $\Big[-\frac{1}{x}\Big]_{-1}^{1} = -2$. The integrand is not bounded at $0$, so we must not use the Newton-Leibniz formula; this improper integral diverges.
- **Confusing the integral with the area below the axis.** If $f < 0$ on the whole interval, the integral is negative; the area is its absolute value. A negative area as a final answer is always a sign of a mistake.
- **Wrong factor in the mean.** The mean value is the integral divided by the length of the interval $b - a$, not by the number of points.

## Povzetek

- The definite integral is the limit of Riemann sums $\sum f(\xi_i) \Delta x_i$; geometrically it is a signed area.
- Properties: linearity, additivity, monotonicity, $\int_b^a = -\int_a^b$.
- Fundamental theorem of calculus: $\frac{d}{dx} \int_a^x f(t)\, dt = f(x)$ for continuous $f$.
- Newton-Leibniz: $\int_a^b f(x)\, dx = F(b) - F(a)$, $F' = f$.
- Area between two graphs: $\int_a^b (f - g)\, dx$, $f \ge g$; the limits are the points of intersection.
- Solid of revolution about the $x$-axis: $V = \pi \int_a^b f(x)^2\, dx$.
- Mean value: $\bar f = \frac{1}{b - a} \int_a^b f(x)\, dx$.

## Za izpit

You must be able to state:

- the definition of a Riemann sum, of integrability and of the definite integral, and the sufficient conditions for integrability;
- the properties of the integral (linearity, additivity, monotonicity, estimate) and how the estimate follows from monotonicity;
- the mean value theorem for integrals with all its conditions and its proof;
- the fundamental theorem of calculus and the Newton-Leibniz formula with their proofs;
- substitution in a definite integral, and the derivation of the formulas for the area between two graphs and the volume of a solid of revolution.

### Task 1

The parabola $y = 2x - x^2$ and the $x$-axis bound a region. (a) For which value of the parameter $k$ does the line $y = kx$ divide the region into two parts of equal area? (b) Calculate the volume of the solid of revolution formed when the whole region is rotated about the $x$-axis.

**Rešitev:**

1. The zeros of the parabola are $x = 0$ and $x = 2$, and on $[0, 2]$ we have $2x - x^2 \ge 0$. Area of the region: $S = \int_0^2 (2x - x^2)\, dx = \Big[x^2 - \frac{x^3}{3}\Big]_0^2 = 4 - \frac{8}{3} = \frac{4}{3}$.
2. The line through the origin meets the parabola again at $kx = 2x - x^2$, so $x = 2 - k$; for the point of intersection to be in $(0, 2)$, we need $0 < k < 2$.
3. On $[0, 2 - k]$ the parabola is above the line. The area in between: $\int_0^{2-k} \big((2 - k)x - x^2\big)\, dx = \frac{(2 - k)^3}{2} - \frac{(2 - k)^3}{3} = \frac{(2 - k)^3}{6}$.
4. The condition for half: $\frac{(2 - k)^3}{6} = \frac{2}{3}$, so $(2 - k)^3 = 4$ and $k = 2 - \sqrt[3]{4} \approx 2 - 1.587 = 0.413$.
5. Volume: $V = \pi \int_0^2 (2x - x^2)^2\, dx = \pi \int_0^2 (4x^2 - 4x^3 + x^4)\, dx$.
6. $V = \pi\Big[\frac{4x^3}{3} - x^4 + \frac{x^5}{5}\Big]_0^2 = \pi\left(\frac{32}{3} - 16 + \frac{32}{5}\right) = \frac{16\pi}{15} \approx 3.35$.
7. Answer: (a) $k = 2 - \sqrt[3]{4} \approx 0.413$; (b) $V = \frac{16\pi}{15} \approx 3.35$ cubic units.

### Task 2

State precisely the fundamental theorem of calculus and prove it. Then for $G(x) = \int_0^{x^2} e^{-t^2}\, dt$ calculate $G'(x)$ and $\lim_{x \to 0} \frac{G(x)}{x^2}$.

**Rešitev:**

1. Theorem: let $f$ be continuous on $[a, b]$; then $F(x) = \int_a^x f(t)\, dt$ is differentiable on $[a, b]$ and $F'(x) = f(x)$.
2. Proof: $\frac{F(x + h) - F(x)}{h} = \frac{1}{h}\int_x^{x+h} f(t)\, dt = f(\xi_h)$ for some $\xi_h$ between $x$ and $x + h$ (mean value theorem for integrals); as $h \to 0$, $\xi_h \to x$ and by continuity $f(\xi_h) \to f(x)$.
3. The function $e^{-t^2}$ is continuous, so $\Phi(u) = \int_0^u e^{-t^2}\, dt$ is differentiable with $\Phi'(u) = e^{-u^2}$, and $G(x) = \Phi(x^2)$.
4. Chain rule: $G'(x) = \Phi'(x^2) \cdot 2x = 2x\, e^{-x^4}$.
5. The limit has the form $\frac{0}{0}$, since $G(0) = 0$. By L'Hôpital's rule: $\lim_{x \to 0} \frac{G(x)}{x^2} = \lim_{x \to 0} \frac{2x\, e^{-x^4}}{2x} = \lim_{x \to 0} e^{-x^4} = 1$.
6. Answer: $G'(x) = 2x\, e^{-x^4}$, the limit is $1$.

### Task 3

Justify whether this is true: if $f$ is continuous and non-negative on $[a, b]$ and $\int_a^b f(x)\, dx = 0$, then $f(x) = 0$ for all $x \in [a, b]$. Is the statement also true without the assumption of continuity, or of non-negativity?

**Rešitev:**

1. The statement is true; we prove it by contradiction. Suppose that $f(c) > 0$ for some $c \in [a, b]$.
2. By continuity there exists an interval $J \subseteq [a, b]$ of length $\delta > 0$ that contains $c$ and on which $f(x) > \frac{f(c)}{2}$.
3. Since $f \ge 0$, additivity and the estimate give $\int_a^b f\, dx \ge \int_J f\, dx \ge \frac{f(c)}{2}\,\delta > 0$, which contradicts the assumption.
4. Without continuity it is not true: $f(x) = 0$ for $x \neq 1$ and $f(1) = 1$ on $[0, 2]$ is non-negative and integrable with integral $0$ (the point $1$ lies in at most two subintervals, so every Riemann sum is between $0$ and $2\max \Delta x_i$, which tends to $0$).
5. Without non-negativity it is not true: $f(x) = \sin x$ is continuous on $[0, 2\pi]$, $\int_0^{2\pi} \sin x\, dx = 0$, but $f \not\equiv 0$.
6. Answer: the statement is true for continuous non-negative functions, but not without either one of the two assumptions.

## Drugače: Na sliki

Draw the graph of $y = x^2$ on $[0, 1]$ and under it four equally wide rectangles of width $0.25$. If you take the height at the **right** endpoint of each subinterval, the rectangles reach above the graph; their sum is an **upper estimate**. If you take the height at the **left** endpoint, the rectangles are below the graph; you get a **lower estimate**. The true area is in between.

As we make the subintervals narrower, the “steps” fit the curve more and more closely and the difference between the upper and lower estimates disappears. This common limit is the integral.

For the area between two graphs, imagine thin vertical strips: each has height $f(x) - g(x)$ (from the lower to the upper curve) and width $dx$. For a solid of revolution, each strip is rotated into a thin coin with radius $f(x)$ and thickness $dx$; its volume is $\pi f(x)^2\, dx$.

## Drugače: Uporaba v stroki

**Pharmacokinetics.** The area under the curve of the concentration of a drug in plasma, $\mathrm{AUC} = \int c(t)\, dt$, measures the total exposure to the drug. In the simple model $c(t) = 6t - t^2$ (in $\mathrm{mg/L}$, $t$ in hours, $0 \le t \le 6\,\mathrm{h}$) it is

$$\mathrm{AUC} = \int_0^6 (6t - t^2)\, dt = \Big[3t^2 - \frac{t^3}{3}\Big]_0^6 = 108 - 72 = 36\,\mathrm{mg\,h/L}, \qquad \bar c = \frac{36}{6} = 6\,\mathrm{mg/L},$$

and the maximum concentration is $c(3) = 9\,\mathrm{mg/L}$. The ratio of the AUC after oral administration to that after an intravenous injection of the same dose is the **bioavailability** of the drug.

**Chromatography.** The detector records the signal as a function of time. The area of a peak, $\int_{t_1}^{t_2} s(t)\, dt$, is proportional to the amount of substance; the software calculates it numerically (trapezium rule) and determines the concentration from the calibration line.

**Work done by a gas.** In the isothermal expansion of an ideal gas, $p = \frac{nRT}{V}$ and $W = \int_{V_1}^{V_2} p\, dV = nRT \ln\frac{V_2}{V_1}$. For $n = 1\,\mathrm{mol}$, $T = 300\,\mathrm{K}$ and a doubling of the volume we have $W = 8.314\,\mathrm{J/(mol\,K)} \cdot 1\,\mathrm{mol} \cdot 300\,\mathrm{K} \cdot \ln 2 \approx 1729\,\mathrm{J}$.

**Mass balance of a flow.** If we measure the flow rate $Q(t)$ and the concentration $\gamma(t)$ in the outflow, the volume that has flowed out is $\int_{t_1}^{t_2} Q\, dt$ and the mass of the pollutant is $\int_{t_1}^{t_2} \gamma(t)\,Q(t)\, dt$. This is how wastewater treatment plants calculate daily loads and hydrologists the amount of water in a flood.

## Drugače: Korak za korakom s številkami

Let us calculate $\int_0^1 x^2\, dx$ approximately with Riemann sums for $n = 4$ and compare it with the exact value.

1. **Partition.** $\Delta x = \frac{1 - 0}{4} = 0.25$; the points of division are $0$; $0.25$; $0.5$; $0.75$; $1$.
2. **Left sum** (height at the left endpoint): $0.25 \cdot (0^2 + 0.25^2 + 0.5^2 + 0.75^2) = 0.25 \cdot 0.875 = 0.21875$.
3. **Right sum:** $0.25 \cdot (0.25^2 + 0.5^2 + 0.75^2 + 1^2) = 0.25 \cdot 1.875 = 0.46875$.
4. **Midpoint sum** ($0.125$; $0.375$; $0.625$; $0.875$): $0.25 \cdot (0.015625 + 0.140625 + 0.390625 + 0.765625) = 0.25 \cdot 1.3125 = 0.328125$.
5. **Exactly**, by Newton-Leibniz: $\Big[\frac{x^3}{3}\Big]_0^1 = \frac{1}{3} \approx 0.33333$.
6. **Comparison.** The left sum is too low, the right one too high (the function is increasing). The midpoint sum differs by only about $0.0052$. For larger $n$ all three approach $\frac{1}{3}$.

## Drugače: Bolj natančno

**Darboux sums.** For a partition $P$ let $m_i = \inf_{[x_{i-1}, x_i]} f$ and $M_i = \sup_{[x_{i-1}, x_i]} f$. The **lower** and **upper** sums are $s(P) = \sum m_i \Delta x_i$ and $S(P) = \sum M_i \Delta x_i$. The function is integrable if and only if for every $\varepsilon > 0$ there exists a partition $P$ with $S(P) - s(P) < \varepsilon$. The integral is then the common value $\sup_P s(P) = \inf_P S(P)$.

For a continuous function on $[a, b]$ this follows from **uniform continuity**: for $\varepsilon > 0$ there exists $\delta$ such that $|f(x) - f(y)| < \frac{\varepsilon}{b - a}$ whenever $|x - y| < \delta$. For a partition with subintervals shorter than $\delta$, $M_i - m_i < \frac{\varepsilon}{b - a}$ and therefore $S(P) - s(P) < \varepsilon$.

**A non-integrable function.** Boundedness is not enough for integrability. The Dirichlet function $D(x)$ has the value $1$ for rational and $0$ for irrational $x$. Every subinterval contains both rational and irrational numbers, so for every partition of $[0, 1]$ the lower sum is $0$ and the upper sum $1$. The sums do not approach each other, so $D$ is not integrable in the Riemann sense. (In the Lebesgue theory of the integral, which mathematics students meet in later years, its integral is $0$.)

**The improper integral.** If a limit of integration is infinite or the integrand is not bounded, we define the integral by a limit, e.g. $\int_1^\infty \frac{dx}{x^2} = \lim_{b \to \infty} \Big[-\frac{1}{x}\Big]_1^b = 1$. The integral $\int_1^\infty \frac{dx}{x}$, however, diverges, because $\ln b \to \infty$.

## Preveri se

? What is $\displaystyle \int_0^{\pi} \sin x\, dx$?
- $0$
~ That is true on $[0, 2\pi]$; on $[0, \pi]$ the sine is entirely above the axis, so nothing cancels out.
- $1$
~ You substituted only the upper limit, $-\cos\pi = 1$, and forgot to subtract $F(0) = -\cos 0 = -1$.
+ $2$
> $\Big[-\cos x\Big]_0^{\pi} = -\cos\pi + \cos 0 = 1 + 1 = 2$.

? What is $\displaystyle \frac{d}{dx} \int_0^x e^{t^2}\, dt$?
+ $e^{x^2}$
- $2x e^{x^2}$
~ This is the derivative of the function $e^{x^2}$ by the chain rule; but you are differentiating an integral, which simply gives back the integrand at the upper limit.
- $e^{x^2} - 1$
~ It would be so if $e^{t^2}$ were an antiderivative of the integrand; it is not, its derivative is $2t e^{t^2}$.
> By the fundamental theorem of calculus, the derivative of an integral with a variable upper limit is equal to the integrand at that limit.

? What is the mean value of the function $f(x) = x^2$ on the interval $[0, 3]$?
+ $3$
- $9$
~ This is the integral; for the mean value you still have to divide it by the length of the interval, $3$.
- $4.5$
~ This is the mean of the values at the endpoints $\frac{0 + 9}{2}$; for a curved graph this is not the mean value of the function.
> $\int_0^3 x^2\, dx = \frac{27}{3} = 9$, divided by the length of the interval $3$, gives $3$.

? What is the area of the region between the graph of $y = x^3$ and the $x$-axis on the interval $[-1, 1]$?
- $0$
~ This is the signed integral; for area, the part below the axis counts as positive.
+ $\frac{1}{2}$
- $\frac{1}{4}$
~ This is the area on $[0, 1]$ only; you have left out the equally large part on $[-1, 0]$.
> $\int_{-1}^{1} x^3\, dx = 0$, because the signed parts cancel out. The area is $2 \int_0^1 x^3\, dx = 2 \cdot \frac{1}{4} = \frac{1}{2}$.

? Which row “we integrate over time → we get” is correct?
- acceleration → distance travelled
~ The integral of acceleration gives the change in velocity; for distance you must integrate velocity.
+ rainfall intensity in $\mathrm{mm/h}$ → depth of rainfall in $\mathrm{mm}$
- distance travelled → velocity
~ Velocity is the derivative of distance, and the integral goes the other way; the unit would be $\mathrm{m \cdot s}$, not $\mathrm{m/s}$.
> The definite integral of a rate of change gives the accumulated quantity; the units agree: $\mathrm{mm/h} \cdot \mathrm{h} = \mathrm{mm}$.

:::simboli
f | function being integrated (integrand) | |
x | variable of integration | |
a | lower limit of integration | |
b | upper limit of integration | |
d | differential symbol | | | dx tells us the variable with respect to which we integrate
R | Riemann sum | R = \sum_{i=1}^{n} f(\xi_i)\, \Delta x_i | | for the work done by a gas, the molar gas constant
n | number of subintervals | | | in ∫xⁿ dx the exponent of the power, n ≠ −1; for the work done by a gas, the amount of substance
i | index of the subinterval; in Example 4 the rainfall intensity (in mm/h) | | | i = 1, …, n
\xi_i | chosen point in the i-th subinterval | |
\Delta x_i | length of the i-th subinterval | \Delta x_i = x_i - x_{i-1} |
\Delta x | length of a subinterval in a uniform partition | \Delta x = \frac{b - a}{n} |
\xi | point from the mean value theorem | | | ξ lies in [a, b]
F | antiderivative of the function f | F' = f | | in point 9 $F(x)$ is a force
F' | derivative of the antiderivative | F' = f |
t | variable under the integral sign | | | in the drug example, time in hours
h | increment of the variable x; in Example 3 the height of the water level, in Example 4 the depth of rainfall | | | h ≠ 0, then h → 0
\bar i | mean rainfall intensity | \bar i = \frac{1}{b - a} \int_a^b i(t)\, dt | mm/h |
\xi_h | point between x and x + h | |
S | area of the region between the graphs | S = \int_a^b \big(f(x) - g(x)\big)\, dx | | valid if f ≥ g on [a, b]; $S(P)$ is the upper sum
g | lower function (lower graph) | | | in substitution, the inner function $t = g(x)$
V | volume of the solid of revolution | V = \pi \int_a^b f(x)^2\, dx | | for the work done by a gas, the volume of the gas
A | cross-sectional area of the solid of revolution | A(x) = \pi f(x)^2 |
\bar A | mean cross-sectional area | \bar A = \frac{1}{b - a} \int_a^b A(x)\, dx |
k | gradient of the line y = kx | | | Task 1
G | integral with upper limit x² | G(x) = \int_0^{x^2} e^{-t^2}\, dt | | Task 2
\Phi | integral with a variable upper limit | \Phi(x) = \int_a^x f(t)\, dt | | antiderivative of f
Q | volumetric flow rate | | m³/s | in point 9 an arbitrary quantity
\bar c | mean concentration of the drug in plasma | \bar c = \frac{1}{b - a} \int_a^b c(t)\, dt | mg/L | in the example, on the interval from 0 to 6 h
:::
