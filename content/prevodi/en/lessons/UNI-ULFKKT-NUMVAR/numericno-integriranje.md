---
izvirnik: ce6dd692bc1e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A mechanical engineer stretches a steel wire and records the force in kilonewtons at every millimetre. He is interested in the energy the wire absorbs. A safety engineer in a paint shop records the concentration of solvent vapour in milligrams per cubic metre every hour. She is interested in the dose a worker has received. By chance they have the same numbers in their notebooks (on the left the extension or the time, on the right the force or the concentration):

| mm or h | kN or $\mathrm{mg/m^3}$ |
|---|---|
| 0 | 0 |
| 1 | 6 |
| 2 | 10 |
| 3 | 12 |
| 4 | 12 |

From a mathematical point of view the two problems are the same: the area under a curve, that is, an integral. For the wire the units are $\mathrm{kN \cdot mm} = \mathrm{J}$, in the paint shop $\mathrm{mg \cdot h/m^3}$.

The rule “find an antiderivative and substitute the limits” fails here, because you do not have a function at all, only five readings. But it also fails for some perfectly well-known functions: $e^{-x^2}$ has no antiderivative that could be written with elementary functions. In both cases you calculate the integral numerically. How far you can trust it is told by the **error estimate**.

## Razlaga

**A tempting shortcut.** The quickest way would be to take the mean of the readings and multiply it by the length of the interval: $\frac{0 + 6 + 10 + 12 + 12}{5} \cdot 4 = 32$. What is wrong? There are five readings, but only four strips between them. The mean assigns an equally wide strip to each reading, although the first and last readings border on only *one* strip and all the others on two. The end readings therefore get too much weight.

The correction is simple: we count the end readings with half weight and divide by four strips, $1 \cdot \left(\frac{0}{2} + 6 + 10 + 12 + \frac{12}{2}\right) = 34$. With this we have already discovered the trapezium rule.

**Notation.** We divide the interval $[a,\ b]$ into $n$ strips of equal width. The **step** is

$$h = \frac{b - a}{n}$$

the division points are $x_i = a + i h$ for $i = 0, 1, \dots, n$, and the values of the function at them are $y_i = f(x_i)$. So there are $n + 1$ values.

**Definition.** A *quadrature formula* is an approximation to $\int_a^b f(x)\,dx$ that is a weighted sum of the values $y_i$. Its *error* is the difference between the integral and the approximation.

**The trapezium rule.** In each strip we replace the curve by the straight line through the endpoints, that is, by linear interpolation. The figure under the line is a trapezium with area $h \cdot \frac{y_i + y_{i+1}}{2}$. When we add up all the trapezia, the interior values appear twice and the end ones once:

$$T_n = h\left(\frac{y_0 + y_n}{2} + y_1 + y_2 + \dots + y_{n-1}\right)$$

Our five readings lie on the curve $f(x) = 7x - x^2$. Many other curves pass through the same points, of course. To be able to check the error, let us assume that this one describes the force between the readings too. Then we know the true value, $\int_0^4 (7x - x^2)\,dx = \frac{104}{3} \approx 34.67$.

:::risba graf
opis: The curve of force against extension passes through the points (0, 0), (1, 6), (2, 10), (3, 12) and (4, 12). Below it a figure made of n trapezia is shaded, at first two of them with vertices at 0, 2 and 4. The trapezia stay below the curve. In the app you change n with a slider from 1 to 8.
x: 0 .. 4,5 | 1 | extension (mm)
y: 0 .. 14 | 2 | force (kN)
drsnik: n | 1 .. 8 | 1 | 2 | number of strips n
lik: 0; 0 -> min(4/n, 4); 7*min(4/n, 4) - min(4/n, 4)^2 -> min(8/n, 4); 7*min(8/n, 4) - min(8/n, 4)^2 -> min(12/n, 4); 7*min(12/n, 4) - min(12/n, 4)^2 -> min(16/n, 4); 7*min(16/n, 4) - min(16/n, 4)^2 -> min(20/n, 4); 7*min(20/n, 4) - min(20/n, 4)^2 -> min(24/n, 4); 7*min(24/n, 4) - min(24/n, 4)^2 -> min(28/n, 4); 7*min(28/n, 4) - min(28/n, 4)^2 -> 4; 12 -> 4; 0 | oranžna
f: 7*x - x*x | modra debelo | 0 .. 4
podnapis: Strips: {n}. The trapezium rule gives {104/3 - 32/(3*n*n):.2}, the true area is 34.67.
:::

In the app, move the slider: for $n = 2$ you get $32$, and for $n = 4$ you get $34$. When the number of strips doubles, the gap between the trapezia and the curve shrinks to a quarter.

:::premisli
The trapezia in the picture stay below the curve for every $n$. For what kind of curve will the trapezium rule certainly give too large a value, regardless of $n$?
---
For a convex one (curving upwards, $f'' > 0$), for example $x^2$. A chord of a convex curve lies above it, so every trapezium is too large. In the picture $f'' = -2 < 0$, the curve is concave and the chords are below it. So if $f''$ has the same sign over the whole interval, it tells you in which direction you are wrong.
:::

**Theorem (error of the trapezium rule).** Let $f$ be twice continuously differentiable on $[a,\ b]$. Then there exists $\xi \in [a,\ b]$ such that

$$\int_a^b f(x)\,dx - T_n = -\frac{b - a}{12}\,h^2 f''(\xi)$$

If $|f''(x)| \le M_2$ on $[a,\ b]$, the estimate follows:

$$\left|\int_a^b f(x)\,dx - T_n\right| \le \frac{(b-a)\,M_2}{12}\,h^2$$

**Proof.** For one strip $[x_i,\ x_{i+1}]$ we use the formula for the error of linear interpolation:

$$f(x) - p(x) = \frac{1}{2} f''(\xi_x)(x - x_i)(x - x_{i+1})$$

The product of the brackets is never positive on the strip, and its integral is $-\frac{h^3}{6}$. Let $m$ and $M$ be the smallest and largest values of $f''$ on $[a,\ b]$. The error $E_i$ on one strip therefore lies between $-\frac{M h^3}{12}$ and $-\frac{m h^3}{12}$. We add up $n$ strips and use $nh = b - a$: the total error $E$ lies between $-\frac{(b-a)h^2}{12} M$ and $-\frac{(b-a)h^2}{12} m$. The number $-\frac{12E}{(b-a)h^2}$ is therefore between $m$ and $M$. Since $f''$ is continuous, it takes this value at some point $\xi$. $\square$

Check with the wire: $f'' = -2$, $b - a = 4$, $h = 1$, so the formula predicts an error of $\frac{4}{12} \cdot 2 = \frac{2}{3}$. Indeed, $\frac{104}{3} - 34 = \frac{2}{3}$.

**Simpson's rule: a parabola instead of a straight line.** Take two neighbouring strips and shift them so that the middle is at $0$. Through the points $(-h, y_0)$, $(0, y_1)$ and $(h, y_2)$ we draw the parabola $p(x) = Ax^2 + Bx + C$.

*Derivation.* The integral of the parabola from $-h$ to $h$ is $\frac{2Ah^3}{3} + 2Ch$, since the odd term drops out. From the points we read $C = y_1$ and $y_0 + y_2 = 2Ah^2 + 2C$, so $2Ah^2 = y_0 - 2y_1 + y_2$. We substitute:

$$\int_{-h}^{h} p(x)\,dx = \frac{h}{3}(y_0 + 4y_1 + y_2)$$

For the whole interval we need pairs of strips, so $n$ must be an **even number**. When we add up the pairs, we get the composite Simpson's rule:

$$S_n = \frac{h}{3}\left(y_0 + 4y_1 + 2y_2 + 4y_3 + \dots + 4y_{n-1} + y_n\right)$$

The weights are, in order,

$$1, 4, 2, 4, \dots, 4, 1$$

Odd indices get $4$, interior even ones $2$, the ends $1$.

For the wire,

$$S_4 = \frac{1}{3}(0 + 24 + 20 + 48 + 12) = \frac{104}{3}$$

This is the exact value, because the curve itself is a parabola.

**Theorem (error of Simpson's rule).** Let $f$ be four times continuously differentiable on $[a,\ b]$ and $n$ even. Then there exists $\xi \in [a,\ b]$ such that

$$\int_a^b f(x)\,dx - S_n = -\frac{b - a}{180}\,h^4 f^{(4)}(\xi)$$

If $|f^{(4)}(x)| \le M_4$, the absolute value of the error is at most

$$\frac{(b-a)\,M_4}{180}\,h^4$$

The proof is in the section “More precisely”. The consequence is surprising: the fourth derivative of a cubic polynomial is $0$, so Simpson's rule is exact for all polynomials up to degree three, although it uses only parabolas. The trapezium rule is exact only up to degree one.

**Order of a method.** For a sufficiently smooth function and a small step, the trapezium error is approximately proportional to $h^2$ (second order) and Simpson's to $h^4$ (fourth order). When you halve the step, the first decreases by a factor of about $4$ and the second by a factor of about $16$. The magnitudes of the errors (without sign) for $\int_0^1 e^x\,dx = e - 1$ confirm this:

| $n$ | error of $T_n$ | error of $S_n$ |
|---|---|---|
| 2 | $3.6 \cdot 10^{-2}$ | $5.8 \cdot 10^{-4}$ |
| 4 | $8.9 \cdot 10^{-3}$ | $3.7 \cdot 10^{-5}$ |
| 8 | $2.2 \cdot 10^{-3}$ | $2.3 \cdot 10^{-6}$ |

With the same function values, Simpson is as a rule much more accurate, provided the function is sufficiently smooth and the step sufficiently small.

In the app, keep halving the step and watch both errors. First choose the smooth function $t e^{-t}$, which describes the power of a burning crate, then $\sqrt{x}$, whose derivative is unbounded at $0$. Check whether the factors $4$ and $16$ still hold.

:::skica pasovi-in-red/napaka
opis: Interactive diagram. The power curve of a burning crate from 0 to 2 minutes, with four trapezia and two parabolas below it. The trapezia are wrong by 0.023 and the parabolas by 0.00095 MW·min. The second graph shows both errors on a logarithmic scale. The student changes the number of strips from 1 to 32: when the step is halved, the error of the trapezia decreases by a factor of about 4 and that of the parabolas by a factor of about 16, but for the function √x both decrease by a factor of only about 3.
:::

:::premisli
You have six equally spaced readings. Why can you not use Simpson's rule on the whole interval, and how could you get round this?
---
Six readings mean five strips, an odd number, and you cannot divide the strips into pairs. Use Simpson's rule on the first four strips and add the last one with the trapezium rule. So always count the strips first, not the points.
:::

**Estimating the error without derivatives.** With measurements you do not know the derivatives. Two calculations help, one with step $h$ and one with $\frac{h}{2}$. Let $I$ denote the integral. If the function is sufficiently smooth and the step sufficiently small, then

- $I - T_n \approx K h^2$,
- $I - T_{2n} \approx K \frac{h^2}{4}$, that is, a quarter of the first error.

Subtracting the two equations, we get $T_{2n} - T_n \approx \frac{3}{4} K h^2$. This is three times the error still left in $T_{2n}$. **Runge's estimate** follows:

$$I - T_{2n} \approx \frac{T_{2n} - T_n}{3}$$

For Simpson's rule the ratio of the errors is $16$, so the denominator is $16 - 1$:

$$I - S_{2n} \approx \frac{S_{2n} - S_n}{15}$$

You can add the estimate to $T_{2n}$ and get a better approximation. This is called Richardson extrapolation. The better approximation is precisely Simpson's, because

$$S_{2n} = \frac{4T_{2n} - T_n}{3}$$

**Measurements with unequal steps.** The formulas for $T_n$ and $S_n$ require strips of equal width. If the spacings differ, add up the trapezia one by one, $\frac{y_i + y_{i+1}}{2}(x_{i+1} - x_i)$. With very noisy data the factors $4$ and $16$ no longer hold, because the measurement error dominates.

## Rešeni primeri

### Example 1: electricity consumption (easier)

A meter in a workshop records the electric power every half hour: $1.2$; $2.0$; $3.6$; $2.8$ and $1.6\,\mathrm{kW}$. Use the trapezium rule to estimate the energy consumed in two hours and the average power.

**Podatki:** $y_0 = 1.2$, $y_1 = 2.0$, $y_2 = 3.6$, $y_3 = 2.8$, $y_4 = 1.6$ (in kW), $h = 0.5\,\mathrm{h}$, $n = 4$
**Iščemo:** the energy $W = \int_0^2 P(t)\,dt$ and the average power

:::formula
$T_n = h\left(\frac{y_0 + y_n}{2} + y_1 + \dots + y_{n-1}\right)$
:::

**Rešitev:**

1. We count the end readings by half, because they border on only one strip: $\frac{1.2 + 1.6}{2} = 1.4$.
2. Interior readings: $2.0 + 3.6 + 2.8 = 8.4$.
3. $T_4 = 0.5 \cdot (1.4 + 8.4) = 4.9$. The unit is $\mathrm{kW \cdot h}$, that is, the kilowatt-hour.
4. The average power is the energy divided by the time: $\frac{4.9}{2} = 2.45$.
5. Answer: the workshop uses about $4.9\,\mathrm{kWh}$, and the average power is $2.45\,\mathrm{kW}$.

### Example 2: probability of a daily price change

In a simple financial model the daily changes in a share price are normally distributed (a bell curve) around $0$. The probability that the price rises by at most one standard deviation (the usual range of fluctuation) is

$$P = \frac{1}{\sqrt{2\pi}} \int_0^1 e^{-z^2/2}\,dz$$

This function has no elementary antiderivative. Calculate $P$ using Simpson's rule and $n = 4$.

**Podatki:** $f(z) = e^{-z^2/2}$, $a = 0$, $b = 1$, $n = 4$ (even), $\frac{1}{\sqrt{2\pi}} \approx 0.398942$
**Iščemo:** the probability $P$

:::formula
$S_4 = \frac{h}{3}(y_0 + 4y_1 + 2y_2 + 4y_3 + y_4)$
:::

**Rešitev:**

1. Step: $h = \frac{1 - 0}{4} = 0.25$.
2. The values at $0$; $0.25$; $0.5$; $0.75$; $1$ are $1$; $0.969233$; $0.882497$; $0.754840$; $0.606531$.
3. Odd indices:
   $$4 \cdot (0.969233 + 0.754840) = 6.896292$$
   Even interior index: $2 \cdot 0.882497 = 1.764994$.
4. We add the end values:
   $$6.896292 + 1.764994 + 1 + 0.606531 = 10.267817$$
   It follows that $S_4 = \frac{0.25}{3} \cdot 10.267817 \approx 0.855651$.
5. We multiply by the factor in front of the integral, $0.398942$: $P \approx 0.34136$.
6. Answer: the probability is about $34.1\,\%$. The exact value is $0.341345$, so we are wrong only in the fifth decimal place.

### Example 3: extension of a bar with a varying cross-section (exam level)

A steel bar of length $L = 1\,\mathrm{m}$ widens uniformly from one end to the other: the cross-section at distance $x$ is $A(x) = A_0\left(1 + \frac{x}{L}\right)$, $A_0 = 200\,\mathrm{mm^2}$. We pull it with a force $F = 40\,\mathrm{kN}$; its modulus of elasticity (the stiffness of the material) is $E = 200\,\mathrm{GPa}$. The extension is $\Delta L = \int_0^L \frac{F}{E A(x)}\,dx$. How many strips guarantee an error in the extension of at most $10^{-4}\,\mathrm{mm}$ with the trapezium rule, and how many with Simpson's rule? Calculate $\Delta L$ using Simpson's rule.

**Podatki:** $L = 1\,\mathrm{m}$, $A_0 = 200\,\mathrm{mm^2} = 2 \cdot 10^{-4}\,\mathrm{m^2}$, $F = 4 \cdot 10^4\,\mathrm{N}$, $E = 2 \cdot 10^{11}\,\mathrm{Pa}$, permissible error $10^{-4}\,\mathrm{mm}$
**Iščemo:** the required $n$ for both rules, and $\Delta L$

:::formula
Conditions: $\frac{(b-a) M_2}{12} h^2 \le 10^{-4}$ (trapezium) and $\frac{(b-a) M_4}{180} h^4 \le 10^{-4}$ (Simpson), where $h = \frac{b-a}{n}$
:::

**Rešitev:**

1. We introduce $u = \frac{x}{L}$ to get rid of the units: $\Delta L = \frac{FL}{E A_0} \int_0^1 \frac{du}{1+u}$.
2. The factor in front of the integral: $\frac{4 \cdot 10^4 \cdot 1}{2 \cdot 10^{11} \cdot 2 \cdot 10^{-4}} = 10^{-3}$ (m), that is, $1\,\mathrm{mm}$. The integral must therefore have an error of at most $10^{-4}$.
3. Derivatives of the function $f(u) = \frac{1}{1+u}$: $f''(u) = \frac{2}{(1+u)^3}$ and $f^{(4)}(u) = \frac{24}{(1+u)^5}$. Both are decreasing on $[0,\ 1]$, so they reach their greatest value at $u = 0$: $M_2 = 2$, $M_4 = 24$.
4. Trapezium: $\frac{2}{12 n^2} \le 10^{-4}$ gives $n^2 \ge 1666.7$, so $n \ge 40.8$. We take $n = 41$.
5. Simpson: $\frac{24}{180 n^4} \le 10^{-4}$ gives $n^4 \ge 1333.3$, so $n \ge 6.04$. Since $n$ must be even and $6$ is not enough ($6^4 = 1296$), we take $n = 8$.
6. For $n = 8$ we have $h = 0.125$. Sum of the odd-index values: $\frac{8}{9} + \frac{8}{11} + \frac{8}{13} + \frac{8}{15} \approx 2.764880$. Sum of the interior even-index values: $\frac{8}{10} + \frac{8}{12} + \frac{8}{14} \approx 2.038095$.
7. With the weights $4$ and $2$ we get $11.059520$ and $4.076190$, and together with the end values $1$ and $0.5$ we get $16.635710$. Therefore
   $$S_8 = \frac{0.125}{3} \cdot 16.635710 \approx 0.693155$$
8. Answer: according to the error estimate, the required accuracy is guaranteed by $41$ strips with the trapezium rule and $8$ with Simpson's rule. In reality fewer might be enough, because the estimate takes the worst possible derivative. The extension is $\Delta L \approx 0.6932\,\mathrm{mm}$. The exact value is $\ln 2 \approx 0.693147$ millimetres, so the error is well below the permissible one.

### Example 4: your turn

In a vehicle safety laboratory a test trolley with a mass of several tens of kilograms hits a buffer. A sensor measures the force during the first $8\,\mathrm{ms}$: at times $0$; $2$; $4$; $6$; $8\,\mathrm{ms}$ it shows $0$; $5$; $8$; $9$; $8\,\mathrm{kN}$. The impulse (the integral of force over time) tells us by how much the momentum of the trolley has changed. Calculate $T_2$ and $T_4$, then estimate the error of $T_4$ and improve the result.

**Podatki:** $y_i = 0$; $5$; $8$; $9$; $8$ (kN), step $2\,\mathrm{ms}$ for $T_4$ and $4\,\mathrm{ms}$ for $T_2$
**Iščemo:** $T_2$, $T_4$, the error estimate and the improved impulse

:::formula
$I - T_{2n} \approx \frac{T_{2n} - T_n}{3}$
:::

**Rešitev:**

1. With step $4\,\mathrm{ms}$ we use only the first, middle and last readings: $T_2 = 4 \cdot \left(\frac{0 + 8}{2} + 8\right) = 48$.
2. With step $2\,\mathrm{ms}$ we use them all:
   $$T_4 = 2 \cdot (4 + 5 + 8 + 9) = 52$$
3. The unit is $\mathrm{kN \cdot ms} = \mathrm{N \cdot s}$, because the thousand and the thousandth cancel.
4. Calculate the error estimate and the improved value yourself, then check:

:::premisli
What is Runge's estimate of the error of $T_4$, and what is the improved impulse?
---
The error estimate is $\frac{52 - 48}{3} \approx 1.33$. The improved impulse is $52 + 1.33 = 53.33$, so about $53.3\,\mathrm{N \cdot s}$. Simpson gives the same: the weighted sum is $0 + 20 + 16 + 36 + 8 = 80$ and $S_4 = \frac{2}{3} \cdot 80 \approx 53.33$.
:::

## Pogoste napake

- **Mean of the readings times the length.** With $n + 1$ readings there are only $n$ strips. An ordinary mean gives the end readings full weight instead of half. The correct “mean” is $\frac{T_n}{b - a}$.
- **Confusing the number of points with the number of strips.** If you take $n = 5$ for five readings, you get the wrong step. Mark the points on a line and count the gaps between them.
- **Simpson with odd $n$.** With an odd number of strips the weights $1, 4, 2, 4, \dots$ do not end in $4, 1$. The result looks reasonable but is wrong. Before calculating, check that $n$ is even.
- **A derivative at the wrong point put into the estimate.** $M_2$ and $M_4$ are the greatest absolute values on the *whole* interval, not the value at whichever endpoint is to hand. Check whether the derivative is increasing or decreasing.
- **“A smaller step always helps by a factor of 4 or 16.”** This is true only for smooth functions. For $\sqrt{x}$ near $0$ the derivatives are unbounded, and with noisy measurements the error is determined by the noise.

## Povzetek

- The **step** is $h = \frac{b-a}{n}$; there are $n$ strips and $n + 1$ values.
- The **trapezium rule** adds up trapezia:

$$T_n = h\left(\frac{y_0 + y_n}{2} + y_1 + \dots + y_{n-1}\right)$$

- **Simpson's rule** uses parabolas; $n$ must be even:

$$S_n = \frac{h}{3}\left(y_0 + 4y_1 + 2y_2 + \dots + 4y_{n-1} + y_n\right)$$

- The **error of the trapezium rule** is at most $\frac{(b-a)M_2}{12}h^2$.
- The **error of Simpson's rule** is at most $\frac{(b-a)M_4}{180}h^4$.
- Halving the step reduces the error by a factor of about $4$ (trapezium) or $16$ (Simpson) if the function is smooth.
- **Runge's estimate** without derivatives:

$$I - T_{2n} \approx \frac{T_{2n} - T_n}{3}$$

## Za izpit

You must be able to state:

- the derivation of the trapezium rule from linear interpolation and of Simpson's rule from a parabola through three points;
- the error theorems for both rules with all their conditions (a function twice or four times continuously differentiable, respectively; even $n$ for Simpson);
- the proof of the error theorem for the trapezium rule;
- up to what degree of polynomial each rule is exact, and why;
- the derivation of Runge's error estimate and when it must not be trusted.

### Task 1

The rate of heat release of a burning crate is described by the function $f(t) = t e^{-t}$ (in MW), with the time $t$ in minutes. The energy released in the first two minutes is $I = \int_0^2 t e^{-t}\,dt$. (a) Calculate $T_4$ and $S_4$. (b) Use the theorems to estimate both errors. (c) Calculate $I$ exactly, compare the actual errors with the estimates and express the energy in megajoules. (d) What is the smallest number of strips for which the estimate from the theorem guarantees an error of Simpson's rule of at most $10^{-6}$?

**Rešitev:**

1. (a) $h = 0.5$. The values at $0$; $0.5$; $1$; $1.5$; $2$ are $0$; $0.303265$; $0.367879$; $0.334695$; $0.270671$.
2. We add half the sum of the end values and the interior values:
   $$0.135336 + 1.005839 = 1.141175$$
   So $T_4 = 0.5 \cdot 1.141175 \approx 0.57059$.
3. The odd-index values with weight $4$ give $2.551840$. The middle value gives $2 \cdot 0.367879 = 0.735758$ and the ends $0.270671$. Together this is $3.558269$, so
   $$S_4 = \frac{0.5}{3} \cdot 3.558269 \approx 0.593045$$
4. (b) We differentiate: $f'(t) = (1 - t)e^{-t}$, $f''(t) = (t - 2)e^{-t}$, $f'''(t) = (3 - t)e^{-t}$, $f^{(4)}(t) = (t - 4)e^{-t}$.
5. On $[0,\ 2]$, $|f''(t)| = (2 - t)e^{-t}$ is a product of two non-negative decreasing functions, so it is greatest at $t = 0$: $M_2 = 2$. In the same way, $|f^{(4)}(t)| = (4 - t)e^{-t}$ and $M_4 = 4$.
6. Estimates: trapezium $\frac{2 \cdot 2}{12} \cdot 0.5^2 \approx 0.0833$, Simpson $\frac{2 \cdot 4}{180} \cdot 0.5^4 \approx 0.00278$.
7. (c) Integration by parts gives the antiderivative $-(t + 1)e^{-t}$, so $I = 1 - 3e^{-2} \approx 0.593994$.
8. Actual errors: $I - T_4 \approx 0.0234$ and $I - S_4 \approx 0.00095$. Both are smaller than the estimates.
9. Since $1\,\mathrm{MW \cdot min} = 60\,\mathrm{MJ}$, the energy is $60 \cdot 0.593994 \approx 35.6\,\mathrm{MJ}$.
10. (d) $h = \frac{2}{n}$, so the condition is $\frac{8}{180} \cdot \frac{16}{n^4} \le 10^{-6}$, that is, $n^4 \ge 711111$. Since $29^4 = 707281$ is too small and $n$ must be even, $n = 30$.
11. Answer: $T_4 \approx 0.5706$, $S_4 \approx 0.5930$, the energy is about $35.6\,\mathrm{MJ}$; for an error of $10^{-6}$, $30$ strips are enough.

### Task 2

State precisely the theorem on the error of the composite trapezium rule and prove it. Then show that for a convex, twice continuously differentiable function $T_n \ge \int_a^b f(x)\,dx$ holds.

**Rešitev:**

1. Theorem: if $f$ is twice continuously differentiable on $[a,\ b]$ and $h = \frac{b-a}{n}$, there exists $\xi \in [a,\ b]$ such that the error $E = \int_a^b f(x)\,dx - T_n$ equals $-\frac{b-a}{12}h^2 f''(\xi)$.
2. Let $p$ be the straight line through the endpoints of the strip $[x_i,\ x_{i+1}]$. By the interpolation error theorem, on this strip
   $$f(x) - p(x) = \frac{1}{2}f''(\xi_x)(x - x_i)(x - x_{i+1})$$
3. We introduce $s = x - x_i$ and integrate the product of the brackets:
   $$\int_0^h s(s - h)\,ds = \frac{h^3}{3} - \frac{h^3}{2} = -\frac{h^3}{6}$$
   The integrand does not change sign.
4. Let $m \le f'' \le M$ on $[a,\ b]$, where $m$ and $M$ are values that are attained. The error of one strip is between $-\frac{Mh^3}{12}$ and $-\frac{mh^3}{12}$.
5. We add up $n$ strips and use $nh = b - a$:
   $$-\frac{(b-a)h^2}{12}M \le E \le -\frac{(b-a)h^2}{12}m$$
6. The number $-\frac{12E}{(b-a)h^2}$ lies between $m$ and $M$. The continuous function $f''$ takes all intermediate values, so this number equals $f''(\xi)$ for some $\xi$. This proves the theorem.
7. For a convex function $f''(x) \ge 0$ everywhere, so $E = -\frac{b-a}{12}h^2 f''(\xi) \le 0$.
8. Answer: $\int_a^b f(x)\,dx \le T_n$; for a convex function the trapezium rule never underestimates the integral.

### Task 3

A screen does not encode brightness linearly: in gamma correction with exponent $\frac{1}{2}$, the brightness $x \in [0,\ 1]$ is stored as $\sqrt{x}$. The mean stored value of a uniform gradient from black to white is $I = \int_0^1 \sqrt{x}\,dx$. With smaller and smaller steps a program gets $T_2 = 0.60355$, $T_4 = 0.64328$ and $T_8 = 0.65813$. (a) Calculate the errors and find the factor by which they decrease when the step is halved. (b) Justify whether this contradicts the error theorem. (c) Suggest a substitution that removes the problem and calculate $S_2$.

**Rešitev:**

1. (a) The exact value is $I = \frac{2}{3} \approx 0.66667$. The errors are $0.06312$; $0.02339$; $0.00854$.
2. The factors: $\frac{0.06312}{0.02339} \approx 2.70$ and $\frac{0.02339}{0.00854} \approx 2.74$. For second order we would expect about $4$.
3. (b) For $f(x) = \sqrt{x}$ we have $f''(x) = -\frac{1}{4x\sqrt{x}}$. As $x$ tends to $0$, $|f''(x)|$ grows without bound.
4. So the function is not twice continuously differentiable on $[0,\ 1]$, and $M_2$ does not exist. The condition of the theorem is not met, so the theorem says nothing about this case. There is no contradiction.
5. For the same reason Runge's estimate with the denominator $3$ underestimates the error here: it gives $\frac{0.65813 - 0.64328}{3} \approx 0.005$, while the true error is $0.0085$.
6. (c) We take $x = u^2$, $dx = 2u\,du$. We get $I = \int_0^1 u \cdot 2u\,du = \int_0^1 2u^2\,du$. The new function is a polynomial.
7. $S_2 = \frac{0.5}{3}(0 + 4 \cdot 0.5 + 2) = \frac{2}{3}$, which is exact, because Simpson's rule is exact up to degree three.
8. Answer: the error decreases by a factor of only about $2.7$, because the second derivative is unbounded near $0$; after the substitution $x = u^2$, Simpson with two strips gives the exact value $\frac{2}{3}$.

## Drugače: Uporaba v stroki

- **Occupational safety.** Exposure to a gas or to noise is an integral over time. A meter on the worker's collar stores readings, and a program adds them up by the trapezium rule and compares the dose with the permissible one. Since the spacings are sometimes unequal, it adds strip by strip.
- **Mechanical engineering.** The area under the curve of force against extension is the energy the test piece absorbs before it breaks. The testing machine records several thousand points, so the trapezium rule is sufficient.
- **Electrical engineering.** A smart meter calculates energy from samples of power, and a meter in an electric vehicle calculates the battery charge from samples of current. Over a long integration a small constant error in the current accumulates, so the charge estimate is corrected from time to time.
- **Finance.** An option is the right to buy or sell later at a price set in advance. Its value is the expected payoff discounted to today, that is, the integral of the payoff multiplied by a probability density. The payoff graph has a kink, so the integral is split into two parts there to keep each piece smooth.
- **Sound and images.** The loudness of a section of a recording is determined by the mean square of the signal, calculated from samples that are equally spaced from the start.

## Drugače: Korak za korakom s številkami

The energy of the wire from the introduction by both rules. We multiply the values by the weights and add:

| $i$ | $y_i$ | weight in $T_4$ | weight in $S_4$ |
|---|---|---|---|
| 0 | 0 | 1/2 | 1 |
| 1 | 6 | 1 | 4 |
| 2 | 10 | 1 | 2 |
| 3 | 12 | 1 | 4 |
| 4 | 12 | 1/2 | 1 |

1. The number of strips is $n = 4$, the step is $h = \frac{4 - 0}{4} = 1$.
2. Trapezium sum: $0 + 6 + 10 + 12 + 6 = 34$. Times $h$ this is $T_4 = 34$, so $34\,\mathrm{J}$.
3. Simpson sum: $0 + 24 + 20 + 48 + 12 = 104$. Times $\frac{h}{3}$ this is $S_4 \approx 34.67$, so $34.67\,\mathrm{J}$.
4. Check of the weights: for a constant function each rule must give the length of the interval. Trapezium weights: $\frac{1}{2} + 1 + 1 + 1 + \frac{1}{2} = 4$. Simpson weights: $\frac{1 + 4 + 2 + 4 + 1}{3} = 4$.
5. Error estimate: with step $2$ we get $T_2 = 2 \cdot \left(\frac{0 + 12}{2} + 10\right) = 32$, so Runge's estimate is $\frac{34 - 32}{3} \approx 0.67$. Added to $T_4$ it gives exactly Simpson's value.

For the worker in the paint shop, the same calculation means a dose of $34.67\,\mathrm{mg \cdot h/m^3}$, or an average concentration of $\frac{34.67}{4} \approx 8.67$ milligrams per cubic metre.

## Drugače: Bolj natančno

Why does Simpson's rule have fourth order and not third? Take one pair of strips $[-h,\ h]$. The integral $\int_{-h}^{h} x^3\,dx$ is $0$, and so is the Simpson sum $\frac{h}{3}(-h^3 + 0 + h^3)$. The cubic term thus cancels because of symmetry.

Let $q$ be the polynomial of degree at most $3$ that agrees with $f$ at $-h$, $0$ and $h$ and also has the same derivative at $0$. As with the interpolation error, using Rolle's theorem (the zero at $0$ counts twice), we get

$$f(x) - q(x) = \frac{f^{(4)}(\xi_x)}{24}\,x^2 (x^2 - h^2)$$

The product $x^2(x^2 - h^2)$ is not positive on $[-h,\ h]$, and its integral is $\frac{2h^5}{5} - \frac{2h^5}{3} = -\frac{4h^5}{15}$. Since Simpson's rule is exact for $q$, and $q$ has the same values as $f$ at three points, the error on a pair of strips is

$$-\frac{1}{24} \cdot \frac{4h^5}{15} f^{(4)}(\xi) = -\frac{h^5}{90} f^{(4)}(\xi)$$

There are $\frac{n}{2}$ pairs. We add them up by the same reasoning as for the trapezium rule, and from $nh = b - a$ we get the factor $\frac{b-a}{180}h^4$.

## Preveri se

? A technician records the concentration of a gas at six successive hours ($6$ readings, equal spacing) and uses the trapezium rule. What does $n$ mean in his calculation?
- The number of readings, that is, $6$.
~ There are $n + 1$ readings. If you take $n = 6$, the step comes out too short.
+ The number of strips between the readings, that is, $5$.
- The number of interior readings, that is, $4$.
~ There are $n - 1$ interior readings. They have full weight in the formula, but $n$ counts the strips.
> Between six points there are five gaps. The step is $h = \frac{b-a}{n}$, where $n$ is the number of strips.

? We calculate the integral $\int_0^1 \frac{dx}{1+x}$ in four ways. Without exact calculation, using only the error estimates, order the approximations from the largest error to the smallest.
1. $T_2$
2. $T_4$
3. $S_2$
4. $S_4$
> With $M_2 = 2$ and $M_4 = 24$ the estimates are approximately $0.042$; $0.010$; $0.0083$ and $0.0005$. The actual errors ($0.015$; $0.0039$; $0.0013$; $0.0001$) are in the same order.

? The function is very smooth. What happens to the error of Simpson's rule if we reduce the step to one third?
- It decreases by a factor of about $3$.
~ This would be so if the error were proportional to $h$. For Simpson it is proportional to $h^4$.
- It decreases by a factor of about $9$.
~ This is true for the trapezium rule, where the error is proportional to $h^2$.
- It decreases by a factor of about $16$.
~ The factor $16$ holds for halving the step, $2^4$. Here we divide the step by $3$.
+ It decreases by a factor of about $81$.
> The error is proportional to $h^4$, so the factor is $3^4 = 81$.

? The graph shows the speed of a delivery robot, measured every second. Read off the values and use the trapezium rule to calculate the distance travelled in four seconds (in metres).
:::risba graf
opis: Five measured speeds joined by line segments: at time 0 the speed is 2, at 1 it is 5, at 2 it is 6, at 3 it is 4 and at 4 it is 2.
x: 0 .. 5 | 1 | time (s)
y: 0 .. 7 | 1 | speed (m/s)
črta: 0; 2 -> 1; 5 -> 2; 6 -> 3; 4 -> 4; 2 | modra
točka: 0; 2 | | nad | modra
točka: 1; 5 | | nad | modra
točka: 2; 6 | | nad | modra
točka: 3; 4 | | nad | modra
točka: 4; 2 | | nad | modra
:::
= 17 m | 0.05
~ 19 | You gave the end speeds full weight. Each borders on only one strip, so they count by half.
~ 15.2 | This is the mean of the five readings multiplied by $4$. The end readings have too much weight in it.
~ 17.33 | This is Simpson's rule, but the question asks for the trapezium rule.
> $T_4 = 1 \cdot \left(\frac{2 + 2}{2} + 5 + 6 + 4\right) = 17$, so $17\,\mathrm{m}$.

? A program first estimated an energy (in kWh) as $T_n = 20.4$, then with half the step as $T_{2n} = 20.1$. Use Runge's error estimate to calculate the improved value of the energy.
= 20.0 kWh | 0.01
~ 20.2 | You added the correction with the wrong sign. The difference $T_{2n} - T_n$ is negative; the approximations are decreasing.
~ 19.8 | You added the whole difference $T_{2n} - T_n$. The remaining error is only a third of it.
~ 20.25 | The mean of the two values makes the result worse, because $T_n$ is less accurate.
> The correction is $\frac{20.1 - 20.4}{3} = -0.1$, so the improved value is $20.1 - 0.1 = 20.0$.

:::simboli
a, b | limits of the interval of integration | | |
n | number of strips | n = \frac{b-a}{h} | – | there are $n+1$ readings
h | step (width of a strip) | h = \frac{b-a}{n} | |
x | variable of integration | | | in the examples extension, length …
x_i, x_{i+1} | division points of the interval | x_i = a + ih | |
i | index of a point | | – |
m, M | smallest and largest values of $f''$ on the interval | | |
E, E_i | error of the rule (total, on one strip) | E = \int_a^b f(x)\,dx - T_n | | in Example 3 $E$ is the modulus of elasticity
s | distance from the left endpoint of the strip | s = x - x_i | |
y_i, y_0, y_1, y_2, y_3, y_4, y_{n-1}, y_n | values of the function at the division points | y_i = f(x_i) | |
f | function being integrated | | |
p | interpolating polynomial (straight line or parabola) | | |
q | auxiliary polynomial of degree at most $3$ | | |
A, B, C | coefficients of the parabola in the derivation | | |
T_n, T_{2n}, T_2, T_4 | approximation by the trapezium rule | | | the index is the number of strips
S_n, S_{2n}, S_2, S_4, S_8 | approximation by Simpson's rule | | | the number of strips must be even
I | exact value of the integral | I = \int_a^b f(x)\,dx | |
K | constant in the leading term of the error | | |
M_2 | upper bound for $\lvert f'' \rvert$ on the interval | | |
M_4 | upper bound for $\lvert f^{(4)} \rvert$ on the interval | | |
\xi, \xi_x | some point in the interval | | |
P | probability (in Example 2) | | – |
z | number of standard deviations | | – |
d | differential sign in an integral | | |
e | base of the natural logarithm | | – | approximately $2.718$
\pi | the number pi | | – | approximately $3.14159$
:::

<<RACUN
integral: 7*x-x^2 | x | 0 | 4 | 104/3
vrednost: 0/2+6+10+12+12/2 | 34
vrednost: (0+4*6+2*10+4*12+12)/3 | 34.67
integral: x*(x-h) | x | 0 | h | -h^3/6
integral: a*x^2+b*x+c | x | -h | h | 2*a*h^3/3+2*c*h
integral: x^2*(x^2-h^2) | x | -h | h | -4*h^5/15
vrednost: 0.5*((1.2+1.6)/2+2.0+3.6+2.8) | 4.9
vrednost: (1+4*exp(-1/32)+2*exp(-1/8)+4*exp(-9/32)+exp(-1/2))/12/sqrt(2*pi) | 0.34136
odvod: 2/(1+x)^3 | x | -6/(1+x)^4
vrednost: (1+4*(8/9+8/11+8/13+8/15)+2*(8/10+8/12+8/14)+1/2)/24 | 0.693155
integral: 1/(1+x) | x | 0 | 1 | ln(2)
vrednost: 52+(52-48)/3 | 53.33
integral: x*exp(-x) | x | 0 | 2 | 1-3*exp(-2)
odvod: (1-x)*exp(-x) | x | (x-2)*exp(-x)
odvod: (3-x)*exp(-x) | x | (x-4)*exp(-x)
vrednost: (4*0.5*exp(-0.5)+2*exp(-1)+4*1.5*exp(-1.5)+2*exp(-2))/6 | 0.593045
vrednost: 0.5/3*3.558269 | 0.593045
vrednost: (0.5*exp(-0.5)+exp(-1)+1.5*exp(-1.5)+exp(-2))/2 | 0.57059
integral: sqrt(x) | x | 0 | 1 | 2/3
vrednost: (1/2+sqrt(1/4)+sqrt(1/2)+sqrt(3/4))/4 | 0.64328
vrednost: (2+2)/2+5+6+4 | 17
vrednost: 20.1+(20.1-20.4)/3 | 20
>>
