---
izvirnik: 9792bfc40a52
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a strength-testing laboratory a bar of high-strength aluminium alloy is being stretched. At five strains the stress in the material, that is, the force per unit cross-section, is read off:

| strain $x$ (in thousandths) | stress $y$ (MPa) |
|---|---|
| 1 | 72 |
| 2 | 138 |
| 3 | 213 |
| 4 | 279 |
| 5 | 352 |

The design engineer wants to know the stress at strain $6$, which was not measured. A colleague suggests: “Through five points there passes exactly one polynomial of degree four. Since it hits every measurement, it is the best possible model.” His polynomial predicts $482\,\mathrm{MPa}$. But to an unloaded bar, at strain $0$, it assigns a stress of $67\,\mathrm{MPa}$, which is nonsense.

An ordinary straight line passes close to all five measurements, although it hits none of them exactly. At $6$ it predicts $421.1\,\mathrm{MPa}$, and at $0$ it predicts $0.5\,\mathrm{MPa}$. Why is a model that misses the data better than one that hits them? The answer separates two problems that you meet with every table of numbers: **interpolation** and **approximation**.

## Razlaga

**Where the colleague goes wrong.** A measurement is not the true value, but the true value with a small error. Whoever demands that the curve hit every point also demands that it copy every error.

Between the measurements the two models are close to each other, but outside them, where nothing holds them, they part ways. In the app, change the measurement at $3$ by $10\,\mathrm{MPa}$ and compare how far the two predictions at $6$ move.

:::skica polinom-in-premica/napaka
opis: Interactive diagram. Five stress measurements at strains from 1 to 5. The straight line passes very close to all the points and reaches 421.1 MPa at 6. The polynomial of degree four passes through all the points; it has the value 67 MPa at 0 and 482 MPa at 6. The student changes each measurement by at most 10 MPa: when the middle one is changed, the polynomial moves by 100 MPa at both edges and the line by 2 MPa.
:::

The polynomial moves its prediction at $6$ by $100\,\mathrm{MPa}$, the straight line by only $2\,\mathrm{MPa}$.

**Two problems, two definitions.** We are given points $(x_i, y_i)$ with distinct $x_i$, which are called **nodes**.

- **Definition.** *Interpolation* is finding a function $p$ from a chosen family for which $p(x_i) = y_i$ holds at all the nodes.
- **Definition.** *Approximation* is finding a function from a chosen family that fits the data best according to a chosen criterion; it does not have to pass through the points.

We interpolate when the values are reliable: values from a standard, a tabulated function, precisely known positions. We approximate when the data are noisy and there are more of them than the model has unknown coefficients. Calculating within the range of the nodes is interpolation in the narrower sense; outside it, it is **extrapolation**, which is always risky.

**The simplest interpolation: a straight line between neighbours.** For steel in a fire, a standard gives the factor $k_y$. It tells us what fraction of the strength that steel has at room temperature still remains:

| temperature (°C) | $k_y$ |
|---|---|
| 500 | 0.78 |
| 600 | 0.47 |
| 700 | 0.23 |

At $550\,^\circ\mathrm{C}$, exactly halfway between the first two nodes, the straight line gives $k_y = \frac{0.78 + 0.47}{2} = 0.625$. The same calculation can be read differently: each of the two values contributes with its own **weight**, here $\frac{1}{2}$ and $\frac{1}{2}$. The closer we are to a node, the greater its weight. The straight line through $(x_0, y_0)$ and $(x_1, y_1)$ is therefore

$$p(x) = y_0 \cdot \frac{x - x_1}{x_0 - x_1} + y_1 \cdot \frac{x - x_0}{x_1 - x_0}$$

The first fraction equals $1$ at $x_0$ and $0$ at $x_1$. The second behaves exactly the other way round.

**Lagrange's idea: the same for more nodes.** For each node we find a polynomial that is $1$ there and $0$ at all the others. We get the zeros by multiplying factors $(x - x_j)$ and the value $1$ by dividing. For $n+1$ nodes $x_0, \dots, x_n$ the **Lagrange basis polynomial** is

$$L_i(x) = \prod_{j \ne i} \frac{x - x_j}{x_i - x_j}$$

The symbol $\prod$ means the product over all $j$ from $0$ to $n$ except $j = i$. The interpolating polynomial is then the sum of the values multiplied by the weights:

$$p(x) = \sum_{i=0}^{n} y_i L_i(x)$$

**Theorem (existence and uniqueness).** Let $x_0, \dots, x_n$ be pairwise distinct numbers and $y_0, \dots, y_n$ arbitrary. Then there exists exactly one polynomial $p$ of degree at most $n$ for which $p(x_i) = y_i$ for all $i$.

**Proof.** *Existence.* Each $L_i$ is a product of $n$ linear factors, so $p$ has degree at most $n$. At the node $x_k$ all $L_i$ with $i \ne k$ equal $0$, while $L_k$ is $1$, so $p(x_k) = y_k$. *Uniqueness.* If $p$ and $q$ were two such polynomials, the difference $p - q$ would have degree at most $n$ and $n+1$ distinct zeros. A non-zero polynomial of degree at most $n$ has at most $n$ zeros, so $p - q = 0$. $\square$

The condition “distinct nodes” is necessary: with equal nodes we would get zero in the denominator. “At most $n$” is also worded precisely, because the polynomial through three points on the same straight line has degree $1$ and not $2$.

:::premisli
You add up all the Lagrange basis polynomials for the same nodes. What do you get? Hint: which data $y_i$ give exactly this sum?
---
The constant $1$. The sum of all $L_i(x)$ is the interpolating polynomial for the data $y_i = 1$. The constant $1$ also interpolates these data, and by the theorem there is only one interpolating polynomial. So the weights always add up to $1$, although some of them may be negative.
:::

The weights also explain the diagram at the beginning. At $x = 6$ the middle one of the five measurements has weight $\frac{5 \cdot 4 \cdot 2 \cdot 1}{2 \cdot 1 \cdot (-1) \cdot (-2)} = 10$, so its error appears in the prediction magnified ten times.

**How large is the interpolation error?** Now let $y_i = f(x_i)$ be the exact values of some function $f$.

**Theorem (interpolation error).** Let $f$ be $(n+1)$ times continuously differentiable on $[a,\ b]$ and let all the nodes lie in $[a,\ b]$. For every $x \in [a,\ b]$ there exists $\xi \in [a,\ b]$ such that

$$f(x) - p(x) = \frac{f^{(n+1)}(\xi)}{(n+1)!}\,\omega(x)$$

where

$$\omega(x) = (x - x_0)(x - x_1) \cdots (x - x_n)$$

**Proof.** At the nodes both sides are $0$. If $x$ is not a node, we choose the constant $K$ so that $f(x) - p(x) = K\,\omega(x)$. The function $g(t) = f(t) - p(t) - K\,\omega(t)$ then has at least $n + 2$ zeros: all the nodes and $x$. By Rolle's theorem, the derivative has a zero between two neighbouring zeros, so $g'$ has at least $n+1$ zeros, $g''$ at least $n$, and so on up to $g^{(n+1)}$, which has at least one zero $\xi$. After $n+1$ differentiations the polynomial $p$ vanishes, while $(n+1)!$ remains of $\omega$. From $0 = f^{(n+1)}(\xi) - K (n+1)!$ we express $K$. $\square$

Take a straight line through neighbouring nodes a distance $h$ apart. Between them $|\omega(x)|$ is largest in the middle, where it equals $\frac{h^2}{4}$. If $|f''(x)| \le M_2$ everywhere there, then for every $x$ between the nodes we get the estimate used by compilers of tables:

$$|f(x) - p(x)| \le \frac{M_2 h^2}{8}$$

For a table twice as dense, this error bound is four times smaller.

**More nodes are not always better.** Higher derivatives can grow very quickly with $n$. A well-known example is Runge's function $\frac{1}{1 + 25x^2}$ on $[-1,\ 1]$ with equally spaced nodes. The table gives the largest errors of the polynomial of degree $n$ and of the piecewise linear function through the same nodes:

| $n$ | polynomial | piecewise linear |
|---|---|---|
| 4 | 0.44 | 0.18 |
| 8 | 1.05 | 0.064 |
| 16 | 14.4 | 0.054 |

Here a high-degree polynomial oscillates wildly near the edges, even though the data are completely exact. In practice, therefore, we prefer to divide the range into pieces and use a low-degree polynomial on each: a piecewise linear function or a spline (cubic polynomials joined smoothly).

**Approximation: which straight line is best?** Let us return to noisy data. We choose a straight line $y = c_0 + c_1 x$ and for each of the $N$ measurements calculate the **residual**, that is, the vertical deviation of the measurement from the line:

$$r_i = y_i - (c_0 + c_1 x_i)$$

The sum of the residuals is not a good measure, because positive and negative ones cancel. The **method of least squares** therefore chooses those $c_0$ and $c_1$ for which the sum of squares is smallest:

$$S(c_0, c_1) = \sum_{i=1}^{N} (y_i - c_0 - c_1 x_i)^2$$

In a load test of a beam, the deflections measured under forces of $1$, $2$, $3$ and $4\,\mathrm{kN}$ were $2$, $3$, $5$ and $6\,\mathrm{mm}$. In the picture the residuals are the vertical segments between the points and the line.

:::risba graf
opis: Four measurements of deflection (1, 2), (2, 3), (3, 5), (4, 6) and the line y = a + bx with initial values a = 1 and b = 1. The vertical segments are the residuals. In the app you change a and b with sliders; the sum of squares S is smallest, 0.2, at a = 0.5 and b = 1.4.
x: 0 .. 5 | 1 | force (kN)
y: 0 .. 8 | 1 | deflection (mm)
drsnik: a | -1 .. 2 | 0,1 | 1 | y-intercept of the line
drsnik: b | 0,5 .. 2 | 0,1 | 1 | gradient of the line
f: a + b*x | modra
črta: 1; 2 -> 1; a + b | rdeča debelo
črta: 2; 3 -> 2; a + 2*b | rdeča debelo
črta: 3; 5 -> 3; a + 3*b | rdeča debelo
črta: 4; 6 -> 4; a + 4*b | rdeča debelo
točka: 1; 2 | | nad
točka: 2; 3 | | nad
točka: 3; 5 | | nad
točka: 4; 6 | | nad
podnapis: a = {a}, b = {b}, sum of squares S = {30*b*b + 20*a*b + 4*a*a - 94*b - 32*a + 74}
:::

In the app, move the sliders and try to make the sum $S$ as small as possible. At $a = 1$, $b = 1$ we have $S = 2$. You will not get below $0.2$, and the value $0.2$ is reached by only one line.

**Deriving the normal equations.** At the minimum both partial derivatives (the derivative with respect to one coefficient while the other is held fixed) must equal $0$:

- with respect to $c_0$: $-2\sum (y_i - c_0 - c_1 x_i) = 0$,
- with respect to $c_1$: $-2\sum x_i (y_i - c_0 - c_1 x_i) = 0$.

We divide by $-2$ and rearrange. The result is a system of two linear equations, the **normal equations**:

$$N c_0 + c_1 \sum x_i = \sum y_i$$

$$c_0 \sum x_i + c_1 \sum x_i^2 = \sum x_i y_i$$

Its solution is

$$c_1 = \frac{N \sum x_i y_i - \sum x_i \sum y_i}{N \sum x_i^2 - \left(\sum x_i\right)^2}$$

$$c_0 = \frac{\sum y_i - c_1 \sum x_i}{N}$$

**Theorem (best line).** If at least two of $x_1, \dots, x_N$ are different, $S$ has exactly one minimum, namely at the unique solution of the normal equations.

**Proof.** Let $\bar{x}$ denote the mean of the numbers $x_i$. The denominator is $N\sum x_i^2 - (\sum x_i)^2 = N \sum (x_i - \bar{x})^2$, and it is positive because not all $x_i$ are equal. The system therefore has exactly one solution. By the normal equations its residuals satisfy the conditions $\sum r_i = 0$ and $\sum x_i r_i = 0$. Take any other line with coefficients $c_0 + \alpha$ and $c_1 + \beta$. Its sum of squares is

$$S' = \sum (r_i - \alpha - \beta x_i)^2 = \sum r_i^2 + \sum (\alpha + \beta x_i)^2$$

because the mixed terms $-2\alpha\sum r_i$ and $-2\beta\sum x_i r_i$ vanish. The sum is greater than $\sum r_i^2$ unless $\alpha + \beta x_i = 0$ for all $i$. With two different $x_i$ this is possible only for $\alpha = \beta = 0$. $\square$

From $\sum r_i = 0$ there also follows a useful check: the best line always passes through the point of means $(\bar{x}, \bar{y})$.

:::premisli
What is the smallest $S$ if you fit a least-squares line to only two points with different $x$? What does this tell you about the relationship between interpolation and approximation?
---
$S = 0$. A line passes exactly through two points, so both residuals are zero. Interpolation is the limiting case of approximation in which the model has as many coefficients as there are points. A zero sum of squares therefore does not prove that the model is good; it may only mean that the model has too much freedom.
:::

**Other models.** For a parabola $y = c_0 + c_1 x + c_2 x^2$ the same procedure gives three equations for three coefficients: we multiply the residuals by $1$, $x_i$ and $x_i^2$, and each sum must be $0$. The system is still linear, so you solve it by Gaussian elimination. The solution is unique if at least three of the $x_i$ are different.

The exponential model $y = A e^{bx}$ is not linear in its coefficients. If $A > 0$ and all the measured values $y_i$ are positive, the logarithm helps, because $\ln y = \ln A + b x$. We fit a line to the points $(x_i, \ln y_i)$. This is called **linearisation**. In doing so we no longer minimise the squares of the residuals for $y$ but for $\ln y$, so the result differs slightly from that of a direct fit.

The two problems differ in four respects:

- **Points:** interpolation hits them all, least squares passes close to them.
- **Data:** interpolation needs exact data, least squares tolerates noisy data.
- **Number of coefficients:** in interpolation there are as many as there are points, in least squares there are fewer.
- **Risk:** in interpolation, oscillation between the nodes; in least squares, a wrongly chosen family of functions.

## Rešeni primeri

### Example 1: a steel beam in a fire (easier)

A fire safety engineer needs the strength reduction factor of steel $k_y$ at $540\,^\circ\mathrm{C}$. The standard gives $0.78$ at $500\,^\circ\mathrm{C}$ and $0.47$ at $600\,^\circ\mathrm{C}$, and prescribes linear interpolation in between. At what temperature does the factor fall to $0.60$, which is what the beam still needs in order not to fail?

**Podatki:** $x_0 = 500\,^\circ\mathrm{C}$, $y_0 = 0.78$, $x_1 = 600\,^\circ\mathrm{C}$, $y_1 = 0.47$, the temperature sought corresponds to $k_y = 0.60$
**Iščemo:** $k_y$ at $540\,^\circ\mathrm{C}$ and the temperature at which $k_y = 0.60$

:::formula
$p(x) = y_0 \cdot \frac{x - x_1}{x_0 - x_1} + y_1 \cdot \frac{x - x_0}{x_1 - x_0}$
:::

**Rešitev:**

1. Weight of the first node: $\frac{540 - 600}{500 - 600} = 0.6$. Weight of the second: $\frac{540 - 500}{600 - 500} = 0.4$. The sum is $1$, as it must be.
2. We multiply the values by the weights and add:
   $$p(540) = 0.78 \cdot 0.6 + 0.47 \cdot 0.4 = 0.656$$
3. Over $100\,^\circ\mathrm{C}$ the factor decreases by $0.78 - 0.47 = 0.31$. From $0.78$ to $0.60$ the difference is $0.18$, so the required temperature increase is $100 \cdot \frac{0.18}{0.31} \approx 58.1$.
4. Answer: at $540\,^\circ\mathrm{C}$, $65.6\,\%$ of the strength remains, and the value $0.60$ is reached at about $558\,^\circ\mathrm{C}$.

### Example 2: the yield curve of bonds

An analyst has yields to maturity for government bonds (the annual return if you hold the bond until it is repaid): $2.0\,\%$ for $1$ year, $2.4\,\%$ for $2$ years and $3.0\,\%$ for $5$ years. Estimate the yield for $3$ years with the Lagrange polynomial through all three points. Also check what the same polynomial predicts for $15$ years.

**Podatki:** $x_0 = 1$, $x_1 = 2$, $x_2 = 5$ (years); $y_0 = 2.0$, $y_1 = 2.4$, $y_2 = 3.0$ (in per cent)
**Iščemo:** $p(3)$ and $p(15)$

:::formula
$p(x) = y_0 L_0(x) + y_1 L_1(x) + y_2 L_2(x)$, where $L_i(x) = \prod_{j \ne i} \frac{x - x_j}{x_i - x_j}$
:::

**Rešitev:**

1. The basis polynomials at $x = 3$:
   $L_0(3) = \frac{(3-2)(3-5)}{(1-2)(1-5)} = -\frac{1}{2}$, $L_1(3) = \frac{(3-1)(3-5)}{(2-1)(2-5)} = \frac{4}{3}$, $L_2(3) = \frac{(3-1)(3-2)}{(5-1)(5-2)} = \frac{1}{6}$.
2. Check of the weights: $-\frac{1}{2} + \frac{4}{3} + \frac{1}{6} = 1$.
3. The contributions of the three nodes are $2.0 \cdot \left(-\frac{1}{2}\right) = -1$; $2.4 \cdot \frac{4}{3} = 3.2$ and $3.0 \cdot \frac{1}{6} = 0.5$. Together:
   $$p(3) = -1 + 3.2 + 0.5 = 2.7$$
4. At $15$ years the weights are huge: $L_0(15) = \frac{13 \cdot 10}{4} = 32.5$, $L_1(15) = -\frac{14 \cdot 10}{3} = -\frac{140}{3}$, $L_2(15) = \frac{14 \cdot 13}{12} = \frac{91}{6}$.
5. The contributions are $2.0 \cdot 32.5 = 65$; $-2.4 \cdot \frac{140}{3} = -112$ and $3.0 \cdot \frac{91}{6} = 45.5$. Together:
   $$p(15) = 65 - 112 + 45.5 = -1.5$$
6. Answer: for $3$ years the estimate is $2.7\,\%$, which lies sensibly between $2.4\,\%$ and $3.0\,\%$. The prediction of $-1.5\,\%$ for $15$ years is a consequence of extrapolation and must not be used.

### Example 3: time constant of a discharging capacitor (exam level)

A capacitor discharges through a resistor $R = 100\,\mathrm{k\Omega}$. The voltage falls according to the law $U = U_0 e^{-t/\tau}$, where $\tau = RC$ is the time constant (the time in which the voltage falls to about $37\,\%$). An oscilloscope, whose internal resistance is much greater than $R$ and which therefore hardly disturbs the discharge, shows:

| $t$ (s) | $U$ (V) |
|---|---|
| 0 | 10.1 |
| 2 | 6.4 |
| 4 | 4.3 |
| 6 | 2.8 |

Use linearisation and the method of least squares to determine $U_0$, $\tau$ and the capacitance $C$. Then predict the voltage at $t = 3\,\mathrm{s}$.

**Podatki:** four pairs $(t_i, U_i)$ from the table, $N = 4$, $R = 100\,\mathrm{k\Omega} = 10^5\,\Omega$
**Iščemo:** $U_0$, $\tau$, $C$, $U(3\,\mathrm{s})$

:::formula
$\ln U = c_0 + c_1 t$, where $c_0 = \ln U_0$ and $c_1 = -\frac{1}{\tau}$; we obtain the coefficients from the normal equations, $C = \frac{\tau}{R}$
:::

**Rešitev:**

1. We take logarithms, because only then is the model linear in its coefficients. The values $z_i = \ln U_i$ are $2.313$; $1.856$; $1.459$; $1.030$.
2. Sums: $\sum t_i = 12$, $\sum t_i^2 = 56$ and $\sum z_i = 6.658$.
3. The products $t_i z_i$ are $0$; $3.712$; $5.836$; $6.180$, so $\sum t_i z_i = 15.728$.
4. Gradient:
   $$c_1 = \frac{4 \cdot 15.728 - 12 \cdot 6.658}{4 \cdot 56 - 12^2} = \frac{-16.984}{80} = -0.2123$$
5. Intercept: $c_0 = \frac{6.658 + 0.2123 \cdot 12}{4} = 2.3014$.
6. We return to the original quantities: $U_0 = e^{2.3014} \approx 9.99\,\mathrm{V}$ and $\tau = \frac{1}{0.2123} \approx 4.71\,\mathrm{s}$.
7. $C = \frac{4.71\,\mathrm{s}}{10^5\,\Omega} = 4.71 \cdot 10^{-5}\,\mathrm{F}$, so about $47\,\mathrm{\mu F}$, which is a common standard value.
8. At $3\,\mathrm{s}$ the exponent is $2.3014 - 0.2123 \cdot 3 = 1.6645$, so $U = e^{1.6645} \approx 5.28\,\mathrm{V}$. The point lies between the measurements.
9. Answer: $U_0 \approx 9.99\,\mathrm{V}$, $\tau \approx 4.71\,\mathrm{s}$, $C \approx 47\,\mathrm{\mu F}$ and $U(3\,\mathrm{s}) \approx 5.28\,\mathrm{V}$.

### Example 4: your turn

A steel bar one metre long is heated and its extension is measured. For temperature rises of $10$; $20$; $30$ and $40\,\mathrm{K}$ the measured values are $0.13$; $0.23$; $0.37$ and $0.47\,\mathrm{mm}$. From the gradient of the best line determine the coefficient of linear thermal expansion (the relative extension per kelvin).

**Podatki:** $x_i = 10$; $20$; $30$; $40$ (K), $y_i = 0.13$; $0.23$; $0.37$; $0.47$ (mm), $N = 4$, length $1\,\mathrm{m} = 1000\,\mathrm{mm}$
**Iščemo:** the gradient $c_1$ and the coefficient of expansion $\frac{c_1}{1000\,\mathrm{mm}}$

:::formula
$c_1 = \frac{N \sum x_i y_i - \sum x_i \sum y_i}{N \sum x_i^2 - (\sum x_i)^2}$
:::

**Rešitev:**

1. Sums: $\sum x_i = 100$, $\sum y_i = 1.20$, $\sum x_i^2 = 3000$.
2. The products $x_i y_i$ are $1.3$; $4.6$; $11.1$; $18.8$, so $\sum x_i y_i = 35.8$.
3. The last two steps are yours: calculate the gradient and divide it by the length of the bar.

:::premisli
What are $c_1$ and the coefficient of expansion?
---
The gradient is

$$c_1 = \frac{4 \cdot 35.8 - 100 \cdot 1.20}{4 \cdot 3000 - 100^2} = \frac{23.2}{2000} = 0.0116$$

that is, $0.0116\,\mathrm{mm/K}$. Divided by $1000\,\mathrm{mm}$ this is $1.16 \cdot 10^{-5}\,\mathrm{K^{-1}}$, as expected for structural steel (around $1.2 \cdot 10^{-5}\,\mathrm{K^{-1}}$).
:::

## Pogoste napake

- **“The curve that hits every point is the best one.”** With noisy measurements this fits the model to the errors. Ask yourself whether the values are exact. If not, choose a model with fewer coefficients than there are points.
- **Swapped nodes in the denominator.** In $L_i$ the denominator always contains $x_i - x_j$, so “its own” node comes first. If you write $x_j - x_i$, you get the wrong sign when the number of factors is odd. Check: the sum of all the weights must be $1$.
- **Confusing $\sum x_i^2$ and $(\sum x_i)^2$.** For $x = 1$; $2$; $3$; $4$ the first is $30$ and the second $100$. The first means “square, then add”, the second “add, then square”.
- **Trusting extrapolation.** The error estimate contains $\omega(x)$, which grows quickly outside the nodes. A good fit within the measured range does not guarantee the behaviour outside it.
- **Forgetting to undo the logarithm.** In linearisation $c_0 = \ln U_0$ and not $U_0$. A result of $2.30\,\mathrm{V}$ instead of $9.99\,\mathrm{V}$ should arouse suspicion as soon as you look at the first measurement.

## Povzetek

- **Interpolation** hits every point; it is suitable for exact data.
- **Approximation** passes close to the points; it is suitable for noisy measurements.
- The **Lagrange polynomial** is the sum of the values with weights:

$$p(x) = \sum_{i=0}^{n} y_i L_i(x)$$

- Through $n+1$ points with distinct $x_i$ there passes exactly one polynomial of degree at most $n$.
- The **error of linear interpolation** between neighbouring nodes is at most $\frac{M_2 h^2}{8}$ if $|f''(x)| \le M_2$ there.
- A high degree and extrapolation are risky.
- **Least squares** minimises $S = \sum r_i^2$; the gradient of the line is

$$c_1 = \frac{N \sum x_i y_i - \sum x_i \sum y_i}{N \sum x_i^2 - \left(\sum x_i\right)^2}$$

- **Linearisation:** $y = A e^{bx}$ becomes $\ln y = \ln A + bx$.

## Za izpit

You must be able to state:

- the definitions of interpolation and approximation, and when to choose which;
- the theorem on the existence and uniqueness of the interpolating polynomial, with proof;
- the formula for the interpolation error with its conditions and proof, and the estimate $\frac{M_2 h^2}{8}$ for the linear case;
- why a higher degree with equally spaced nodes does not necessarily reduce the error (Runge's phenomenon);
- the derivation of the normal equations and the proof that their solution really gives the smallest sum of squares.

### Task 1

The controller in a measuring device has no built-in function $\ln x$, so it calculates its values on $[1,\ 3]$ from a table. (a) Write down the Lagrange polynomial of degree two with nodes $1$, $2$, $3$ and calculate the approximation to $\ln 1.5$. (b) Use the error formula to estimate the largest possible error at $x = 1.5$ and compare it with the actual one; $\ln 2 = 0.693147$, $\ln 3 = 1.098612$, $\ln 1.5 = 0.405465$. (c) What is the smallest number of subintervals of equal width the table must have for the estimate for linear interpolation to guarantee an error of at most $10^{-4}$?

**Rešitev:**

1. (a) Since $\ln 1 = 0$, the first term drops out. What remains is
   $$p(x) = \ln 2 \cdot L_1(x) + \ln 3 \cdot L_2(x)$$
   Here $L_1(x) = -(x-1)(x-3)$ and $L_2(x) = \frac{1}{2}(x-1)(x-2)$.
2. Values at $x = 1.5$: $L_1(1.5) = 0.5 \cdot 1.5 = 0.75$ and $L_2(1.5) = \frac{0.5 \cdot (-0.5)}{2} = -0.125$.
3. The terms are $0.75 \cdot 0.693147 \approx 0.519860$ and $0.125 \cdot 1.098612 \approx 0.137327$. Their difference gives $p(1.5) \approx 0.382534$.
4. (b) For $n = 2$ we need the third derivative: $f'''(x) = \frac{2}{x^3}$. On $[1,\ 3]$ it is decreasing, so $|f'''(x)| \le 2$.
5. The product of the distances to the nodes is
   $$|\omega(1.5)| = 0.5 \cdot 0.5 \cdot 1.5 = 0.375$$
   So the error is at most $\frac{2}{6} \cdot 0.375 = 0.125$.
6. The difference $0.405465 - 0.382534$ gives the actual error $0.022931$. The estimate holds, but it is cautious, because it took the worst possible $\xi$.
7. (c) $f''(x) = -\frac{1}{x^2}$, so $M_2 = 1$. The condition $\frac{h^2}{8} \le 10^{-4}$ gives $h \le \sqrt{8 \cdot 10^{-4}} \approx 0.02828$.
8. The number of subintervals is at least $\frac{2}{0.02828} \approx 70.7$, so $71$.
9. Answer: $\ln 1.5 \approx 0.3825$ with an error of $0.023$ (estimate $0.125$); the table needs $71$ subintervals, that is, $72$ values.

### Task 2

A camera films a ball thrown vertically. Its height is read off in five frames $0.1\,\mathrm{s}$ apart; time is counted from the middle frame in steps of $x = \frac{t}{0.1\,\mathrm{s}}$:

| $x$ | height $y$ (m) |
|---|---|
| $-2$ | 0.99 |
| $-1$ | 1.15 |
| $0$ | 1.20 |
| $1$ | 1.16 |
| $2$ | 1.02 |

(a) For the model $y = c_0 + c_1 x + c_2 x^2$ write down the normal equations and solve them. (b) From $c_2$ determine the acceleration of free fall. (c) Determine the sum of squares of the residuals and justify why a straight line is not suitable for these data.

**Rešitev:**

1. (a) We require $\sum r_i = 0$, $\sum x_i r_i = 0$ and $\sum x_i^2 r_i = 0$. Because the $x_i$ are symmetric, $\sum x_i = 0$ and $\sum x_i^3 = 0$; in addition, $\sum x_i^2 = 10$ and $\sum x_i^4 = 34$.
2. Right-hand sides: $\sum y_i = 5.52$; $\sum x_i y_i = 0.07$; $\sum x_i^2 y_i = 10.35$.
3. Normal equations: the equation $5c_0 + 10c_2 = 5.52$, the equation $10c_1 = 0.07$ and the equation $10c_0 + 34c_2 = 10.35$.
4. The second gives $c_1 = 0.007$. From the third we subtract twice the first and get the equation $14c_2 = -0.69$, so $c_2 \approx -0.04929$. Then $c_0 = \frac{5.52 + 0.4929}{5} \approx 1.2026$.
5. (b) For a throw, $y = y_0 + v_0 t - \frac{1}{2} g t^2$. Since $t = 0.1\,x$ (in seconds), $c_2 = -\frac{1}{2} g \cdot 0.01$, so $g = -200\,c_2 \approx 9.86\,\mathrm{m/s^2}$.
6. (c) The residuals are approximately $-0.0014$; $0.0037$; $-0.0026$; $-0.0003$; $0.0006$ (m). The sum of their squares is $S \approx 2.3 \cdot 10^{-5}\,\mathrm{m^2}$.
7. With these symmetric $x_i$ the best straight line has coefficients $c_0 = \frac{5.52}{5} = 1.104$ and $c_1 = 0.007$. Its residuals are $-0.100$; $0.053$; $0.096$; $0.049$; $-0.098$, and the sum of squares is $0.034\,\mathrm{m^2}$, approximately $1500$ times larger.
8. The residuals of the straight line are not scattered at random but form an arc: minus at the edges, plus in the middle. This is a sign of the wrong family of functions.
9. Answer: the model is
   $$y \approx 1.2026 + 0.007x - 0.0493x^2$$
   The acceleration of free fall is $g \approx 9.86\,\mathrm{m/s^2}$, which is $0.5\,\%$ above the tabulated value $9.81\,\mathrm{m/s^2}$.

### Task 3

A data analyst predicts the memory usage of a server from eight daily measurements. She uses a polynomial of degree seven and reports: “The sum of squares of the residuals is $0$, so the model is perfect.” (a) State precisely the theorem from which it follows that $S = 0$ is guaranteed in advance, and prove it. (b) Justify whether her conclusion is correct, and suggest a better test.

**Rešitev:**

1. (a) Theorem: for pairwise distinct $x_0, \dots, x_n$ and arbitrary $y_0, \dots, y_n$ there exists exactly one polynomial of degree at most $n$ for which $p(x_i) = y_i$ for all $i$.
2. Existence: $p(x) = \sum y_i L_i(x)$ has degree at most $n$. Since $L_i(x_k) = 0$ for $k \ne i$ and $L_k(x_k) = 1$, we have $p(x_k) = y_k$.
3. Uniqueness: the difference of two such polynomials has degree at most $n$ and at least $n + 1$ zeros, so it is the zero polynomial.
4. The eight days are distinct nodes, so $n = 7$ and a polynomial of degree at most seven hits all eight measurements. All the residuals are $0$, *no matter what the values* $y_i$ *are*.
5. (b) The conclusion is wrong. She would get $S = 0$ even for eight random numbers, so this value says nothing about the quality of the model.
6. A better test: she sets aside some of the measurements, fits the model to the rest and compares the predictions with those set aside. She chooses a family with few coefficients, for example a straight line, and checks whether the residuals are scattered at random.
7. Answer: $S = 0$ is a consequence of the interpolation theorem and not proof of a good model; only data that the model has not seen can show whether its predictions are valid.

## Drugače: Uporaba v stroki

- **Fire safety.** The strength of steel, the conductivity of insulation and permissible loads are given in standards as tables. A fire analysis program interpolates the intermediate values linearly.
- **Sensors and electronics.** Calibrating a pressure gauge means reading the voltage at known pressures and determining a line by least squares. The gradient is the sensitivity of the sensor.
- **Finance.** Yields between traded maturities are interpolated piecewise. The sensitivity of a share to market movements (the beta coefficient) is the gradient of the least-squares line through the pairs “market return, share return”.
- **Computing.** Enlarging an image interpolates the colours between neighbouring pixels. In machine learning the mistake from the introduction is called *overfitting*.

## Drugače: Korak za korakom s številkami

The best line for the beam deflection from the explanation, written as a table:

| $x$ | $y$ | $x^2$ | $xy$ |
|---|---|---|---|
| 1 | 2 | 1 | 2 |
| 2 | 3 | 4 | 6 |
| 3 | 5 | 9 | 15 |
| 4 | 6 | 16 | 24 |
| **10** | **16** | **30** | **47** |

The last row contains the sums. From here on there are only four calculations left:

1. Numerator: $4 \cdot 47 - 10 \cdot 16 = 28$.
2. Denominator: $4 \cdot 30 - 10^2 = 20$.
3. Gradient: $c_1 = \frac{28}{20} = 1.4$ (millimetres per kilonewton).
4. Intercept: $c_0 = \frac{16 - 1.4 \cdot 10}{4} = 0.5$ (mm).

Check with the residuals. The line predicts $1.9$; $3.3$; $4.7$; $6.1$. The residuals are $0.1$; $-0.3$; $0.3$; $-0.1$. Their sum is $0$ and the sum of squares is $0.01 + 0.09 + 0.09 + 0.01 = 0.2$. The point of means $(2.5, 4)$ lies on the line, since $0.5 + 1.4 \cdot 2.5 = 4$.

## Preveri se

? Three of these statements about the Lagrange basis polynomials $L_i(x)$ are always true. Which is the odd one out?
- At its own node $L_i$ has the value $1$.
~ This is always true: at $x_i$ the numerator and the denominator of each factor are equal.
- At all the other nodes $L_i$ has the value $0$.
~ This is always true: at the node $x_j$ the factor $x - x_j$ equals zero.
+ Everywhere between the nodes the value of $L_i$ is between $0$ and $1$.
- The sum of all $L_i(x)$ equals $1$ for every $x$.
~ This is always true: the sum interpolates data that are all equal to $1$, so it is the constant $1$.
> The restriction to values between $0$ and $1$ holds only for two nodes. With three nodes a weight can already be negative, for example $L_0(3) = -\frac{1}{2}$ in Example 2.

? The controller of a robotic arm knows the position $y$ (in cm) at three times $x$ (in s). Read the nodes from the graph and use the Lagrange polynomial of degree two to calculate the position at $x = 2$.
:::risba graf
opis: Three nodes on a graph of position against time: at time 0 the position is 2, at time 1 it is 5, at time 3 it is 5.
x: 0 .. 4 | 1 | time (s)
y: 0 .. 7 | 1 | position (cm)
točka: 0; 2 | | desno | modra
točka: 1; 5 | | nad | modra
točka: 3; 5 | | nad | modra
:::
= 6 cm | 0.05
~ 5 | This is linear interpolation between the last two nodes. The first node shows that the path curves, so the calculation must take it into account.
~ 7.33 | You lost the minus in $L_0(2)$: $(2-1)(2-3)$ is $-1$, so $L_0(2) = -\frac{1}{3}$.
> $L_0(2) = -\frac{1}{3}$, $L_1(2) = 1$, $L_2(2) = \frac{1}{3}$, so $p(2) = -\frac{2}{3} + 5 + \frac{5}{3} = 6$.

? When calibrating a sensor, you accidentally recorded one of ten measurements ten times too large. Why does it shift the least-squares line so much?
- Because the line must pass through all the points, including the wrong one.
~ That is true of interpolation. In general the least-squares line does not pass through any of the points.
+ Because the residuals are squared, so one large residual dominates the sum $S$.
- Because the method assigns a greater weight to the largest values $y$ in advance.
~ It assigns the same weight to all the measurements. The dominance arises only from squaring the large deviation.
> A residual ten times larger contributes a hundred times more to $S$. The method reduces it by pulling the line towards the wrong point. So always plot the data before fitting.

? For the measurements $(0, 1)$, $(2, 4)$, $(4, 9)$ a student is looking for the best line. In which step did the student make a mistake?
- Step 1: $\sum x_i = 6$, $\sum y_i = 14$, $\sum x_i^2 = 20$, $\sum x_i y_i = 44$
~ The sums are correct: $0 + 4 + 16 = 20$ and $0 + 8 + 36 = 44$.
+ Step 2: substitutes $3 \cdot 20 - 20 = 40$ into the denominator of the gradient
- Step 3: substitutes $3 \cdot 44 - 6 \cdot 14 = 48$ into the numerator of the gradient
~ The numerator $N\sum x_i y_i - \sum x_i \sum y_i$ is calculated correctly.
- Step 4: calculates $c_0$ as $\frac{14 - 6 c_1}{3}$
~ The formula is right: the first normal equation gives $c_0 = \frac{\sum y_i - c_1 \sum x_i}{N}$.
> From $N \sum x_i^2$ you must subtract the square of the sum, $6^2 = 36$, and not the sum of the squares. The denominator is $60 - 36 = 24$ and the gradient $c_1 = \frac{48}{24} = 2$.

? The voltage of a capacitor falls exponentially. Put in order the steps for determining the time constant from measurements.
1. Take the logarithms of the measured voltages.
2. Calculate the sums of the times, of their squares, of the logarithms and of the products.
3. From the normal equations calculate the gradient $c_1$ and the intercept $c_0$.
4. Return to the original model: $\tau = -\frac{1}{c_1}$ and $U_0 = e^{c_0}$.
5. Compare the model's predictions with the measured voltages.
> Without the logarithm the model is not linear in its coefficients, so linearisation comes first. The time constant follows only from the gradient, and checking needs the final model.

:::simboli
x | independent quantity (where we calculate the value) | | | in the examples temperature, time, force …
y | dependent (measured or tabulated) quantity | | |
x_i, x_j, x_0, x_1, x_2, x_n | nodes, or values of the independent quantity in the measurements | | |
y_i, y_0, y_1, y_2, y_n | given values at the nodes | | |
p | interpolating polynomial | p(x) = \sum_{i=0}^{n} y_i L_i(x) | |
L_i, L_0, L_1, L_2 | Lagrange basis polynomial (weight of a node) | L_i(x) = \prod_{j \ne i} \frac{x - x_j}{x_i - x_j} | – | $1$ at its own node, $0$ at the others
n | highest degree of the polynomial | | – | there are $n+1$ nodes
f | function being interpolated | | |
M_2 | upper bound for $\lvert f'' \rvert$ | | |
h | distance between neighbouring nodes | | |
\xi | some point in the interval $[a,\ b]$ | | | exists by Rolle's theorem
\omega | product of the differences to the nodes | \omega(x) = (x - x_0)(x - x_1) \cdots (x - x_n) | |
N | number of measurements | | – |
c_0 | intercept of the best line | c_0 = \frac{\sum y_i - c_1 \sum x_i}{N} | |
c_1 | gradient of the best line | | |
r_i | residual (vertical deviation of a measurement) | r_i = y_i - (c_0 + c_1 x_i) | |
S' | sum of squares for another line (in the proof) | | |
S | sum of squares of the residuals | S = \sum r_i^2 | |
\alpha, \beta | changes in the coefficients of the line in the proof | | |
U | voltage of the capacitor | U = U_0 e^{-t/\tau} | V
U_0 | initial voltage | | V
t | time | | s
\tau | time constant | \tau = RC | s
R | resistance | | \Omega
C | capacitance | C = \frac{\tau}{R} | F
i, j | indices of a node or measurement | | – |
:::

<<RACUN
vrednost: 5*352-10*279+10*213-5*138+72 | 482
vrednost: 5*72-10*138+10*213-5*279+352 | 67
resi: 5*q+15*k=1054, 15*q+55*k=3863 | q, k | q=0.5, k=70.1
vrednost: 70.1*6+0.5 | 421.1
vrednost: 0.78*0.6+0.47*0.4 | 0.656
vrednost: 500+100*0.18/0.31 | 558.06
vrednost: 2*(-1/2)+2.4*4/3+3/6 | 2.7
vrednost: 2*32.5-2.4*140/3+3*91/6 | -1.5
resi: 4*q+12*k=6.658, 12*q+56*k=15.728 | q, k | q=2.3014, k=-0.2123
vrednost: exp(2.3014) | 9.99
vrednost: 1/0.2123 | 4.71
vrednost: exp(1.6645) | 5.28
resi: 4*q+100*k=1.2, 100*q+3000*k=35.8 | q, k | q=0.01, k=0.0116
vrednost: 0.75*ln(2)-0.125*ln(3) | 0.382534
vrednost: 2/sqrt(8*10^(-4)) | 70.71
odvod: ln(x) | x | 1/x
resi: 5*a+10*c=5.52, 10*b=0.07, 10*a+34*c=10.35 | a, b, c | a=(5.52+6.9/14)/5, b=0.007, c=-0.69/14
vrednost: 200*0.69/14 | 9.86
resi: 4*q+10*k=16, 10*q+30*k=47 | q, k | q=0.5, k=1.4
enako: 2*(x-1)*(x-3)/3+5*x*(x-3)/(-2)+5*x*(x-1)/6 | 2+4*x-x^2
resi: 3*q+6*k=14, 6*q+20*k=44 | q, k | q=2/3, k=2
>>
