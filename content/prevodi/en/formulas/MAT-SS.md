---
izvirnik: 996f5711bd26
---
## Algebra

| | |
|---|---|
| Powers | $a^{-n} = \dfrac{1}{a^n}$, $\; a^0 = 1$, $\; a^{\frac{m}{n}} = \sqrt[n]{a^m}$ |
| Roots | $\sqrt[n]{a b} = \sqrt[n]{a}\,\sqrt[n]{b}$, $\; \sqrt[n]{\dfrac{a}{b}} = \dfrac{\sqrt[n]{a}}{\sqrt[n]{b}}$, $\; \sqrt[n]{\sqrt[m]{a}} = \sqrt[n m]{a}$ |
| Square and cube | $(a \pm b)^2 = a^2 \pm 2 a b + b^2$, $\; (a \pm b)^3 = a^3 \pm 3 a^2 b + 3 a b^2 \pm b^3$ |
| Factorising | $a^2 - b^2 = (a - b)(a + b)$, $\; a^3 \pm b^3 = (a \pm b)(a^2 \mp a b + b^2)$ |
| Absolute value | $\lvert x \rvert < a \iff -a < x < a$; $\; \lvert x \rvert > a \iff x < -a$ or $x > a$ |
| Real numbers and intervals | $[a, b] = \{x \in \mathbb{R},\ a \le x \le b\}$, $\; (a, b) = \{x \in \mathbb{R},\ a < x < b\}$ |
| | $[a, b) = \{x \in \mathbb{R},\ a \le x < b\}$, $\; (a, b] = \{x \in \mathbb{R},\ a < x \le b\}$, $\; [a, \infty) = \{x \in \mathbb{R},\ x \ge a\}$ |
| Power and root functions | $f(x) = x^n$: for even $n$, $f$ is even, $Z_f = [0, \infty)$; for odd $n$, $f$ is odd, $Z_f = \mathbb{R}$ |
| | $f(x) = x^{-n}$: $D_f = \mathbb{R} \setminus \{0\}$; for even $n$, $Z_f = (0, \infty)$, for odd $Z_f = \mathbb{R} \setminus \{0\}$ |
| | $f(x) = \sqrt[n]{x}$: for even $n$, $D_f = [0, \infty)$, for odd $D_f = \mathbb{R}$ |
| Complex numbers | $z = a + b i$, $\; i^2 = -1$, $\; \bar{z} = a - b i$, $\; \lvert z \rvert = \sqrt{a^2 + b^2}$, $\; z \bar{z} = \lvert z \rvert^2$ |

:::simboli
a, b | any real numbers (for an interval: endpoints, for $z = a + b i$: real and imaginary part) | | | for an interval $a < b$; for $a^{-n}$ and $a^0$, $a \ne 0$, for $a^{\frac{m}{n}}$, $a > 0$, in the denominator $b \ne 0$, under a root of even degree $a, b \ge 0$; for the absolute value $a > 0$
n, m | natural numbers (index of the root and exponent) | | | for power and root functions, $n$ is the exponent or the degree of the root; in $a^{\frac{m}{n}}$, $m$ is the exponent and $n \ge 2$ the degree of the root; in $\sqrt[n]{\sqrt[m]{a}}$ both are degrees of roots; for $a^{-n}$, $n$ is any natural number
x | any real number (the unknown in an inequality, the independent variable of a function) | | |
f | function | | |
D_f | domain of the function $f$ | | |
Z_f | range of the function $f$ | | |
z | complex number | z = a + b i | |
\bar{z} | complex conjugate | \bar{z} = a - b i | |
i | imaginary unit | i^2 = -1 | |
:::

## Sets

| | |
|---|---|
| Sets, operations | $A \cup B = \{x,\ x \in A \lor x \in B\}$, $\; A \cap B = \{x,\ x \in A \land x \in B\}$ |
| | $A - B = \{x,\ x \in A \land x \notin B\}$, $\; A' = \{x \in U,\ x \notin A\}$ |
| Cardinality of a set | $m(A \cup B) = m(A) + m(B) - m(A \cap B)$, $\; m(A') = m(U) - m(A)$ |

:::simboli
A, B | sets | | |
x | element of a set | | |
U | universal set | | | all the sets considered are its subsets
A' | complement of the set $A$ | A' = U - A | |
m | cardinality of a set (number of elements) | | | for finite sets
:::

## Quadratic function and equation

| | |
|---|---|
| General form | $f(x) = a x^2 + b x + c$, $\; D = b^2 - 4 a c$ |
| Solutions of the equation | $x_{1{,}2} = \dfrac{-b \pm \sqrt{D}}{2 a}$ ($D > 0$ two, $D = 0$ one, $D < 0$ no real solutions) |
| Vertex | $T(p, q)$ |
| | $p = -\dfrac{b}{2 a}$ |
| | $q = -\dfrac{D}{4 a}$ |
| Vertex form | $f(x) = a (x - p)^2 + q$ |
| Factorised form | $f(x) = a (x - x_1)(x - x_2)$ |
| Vieta's formulas | $x_1 + x_2 = -\dfrac{b}{a}$, $\; x_1 x_2 = \dfrac{c}{a}$ |

:::simboli
f | quadratic function | f(x) = a x^2 + b x + c | |
x | independent variable | | |
a | leading coefficient | | | $a \ne 0$; for $a > 0$ the parabola opens upwards, for $a < 0$ downwards
b | linear coefficient | | |
c | constant term | | | $f(0) = c$: intersection of the graph with the $y$ axis
D | discriminant | D = b^2 - 4 a c | | its sign determines the number of real zeros
x_{1,2}, x_1, x_2 | zeros of the quadratic function (solutions of the quadratic equation) | x_{1{,}2} = \dfrac{-b \pm \sqrt{D}}{2 a} | |
T | vertex of the parabola | T(p, q) | |
p | x-coordinate of the vertex | p = -\dfrac{b}{2 a} | | the axis of symmetry of the parabola is the line $x = p$
q | y-coordinate of the vertex | q = -\dfrac{D}{4 a} | | extreme (minimum or maximum) value of the function
:::

## Exponential function and logarithms

| | |
|---|---|
| Definition | $\log_a x = y \iff a^y = x$ ($a > 0$, $a \ne 1$, $x > 0$) |
| Rules | $\log_a (x y) = \log_a x + \log_a y$, $\; \log_a \dfrac{x}{y} = \log_a x - \log_a y$, $\; \log_a x^n = n \log_a x$ |
| Change of base | $\log_a x = \dfrac{\log_b x}{\log_b a}$ |
| Special values | $\log_a 1 = 0$, $\; \log_a a = 1$, $\; \log x = \log_{10} x$, $\; \ln x = \log_e x$ |

:::simboli
a | base of the logarithm (and of the power) | | | $a > 0$, $a \ne 1$
x | argument of the logarithm (a positive real number) | | | $x > 0$
y | value of the logarithm (the exponent to which we raise the base) | y = \log_a x | | in the rules for a product and a quotient: the second argument, $y > 0$
n | any real number (exponent) | | |
b | new base of the logarithm | | | $b > 0$, $b \ne 1$
e | Euler's number | | | $e \approx 2.71828$; the base of the natural logarithm $\ln$
:::

## Trigonometric functions

| | |
|---|---|
| Right-angled triangle | $\sin \alpha = \dfrac{a}{c}$, $\; \cos \alpha = \dfrac{b}{c}$, $\; \tan \alpha = \dfrac{a}{b}$ |
| Identities | $\sin^2 x + \cos^2 x = 1$, $\; \tan x = \dfrac{\sin x}{\cos x}$, $\; 1 + \tan^2 x = \dfrac{1}{\cos^2 x}$ |
| Radians | $x\,[\text{rad}] = \dfrac{\pi}{180^\circ} \cdot \alpha\,[^\circ]$, $\; 180^\circ = \pi$ |
| Periodicity | $\sin (x + 2 k \pi) = \sin x$, $\; \cos (x + 2 k \pi) = \cos x$, $\; \tan (x + k \pi) = \tan x$, $\; \cot (x + k \pi) = \cot x$ |
| Sine curve | $f(x) = A \sin \omega (x - \varphi)$, $\; T = \dfrac{2 \pi}{\omega}$, zeros $x = \varphi + \dfrac{k \pi}{\omega}$ |
| Inverse trigonometric functions | $y = \arcsin x \iff x = \sin y$ and $-\dfrac{\pi}{2} \le y \le \dfrac{\pi}{2}$, $\; D_f = [-1, 1]$, $\; Z_f = \left[-\dfrac{\pi}{2}, \dfrac{\pi}{2}\right]$ |
| | $y = \arccos x$: $D_f = [-1, 1]$, $Z_f = [0, \pi]$; $\; y = \arctan x$: $D_f = \mathbb{R}$, $Z_f = \left(-\dfrac{\pi}{2}, \dfrac{\pi}{2}\right)$; $\; y = \operatorname{arccot} x$: $D_f = \mathbb{R}$, $Z_f = (0, \pi)$ |
| Addition formulas | $\sin (x \pm y) = \sin x \cos y \pm \cos x \sin y$, $\; \cos (x \pm y) = \cos x \cos y \mp \sin x \sin y$ |
| | $\tan (x \pm y) = \dfrac{\tan x \pm \tan y}{1 \mp \tan x \tan y}$ |
| Double angle | $\sin 2x = 2 \sin x \cos x$, $\; \cos 2x = \cos^2 x - \sin^2 x$ |
| Sine rule | $\dfrac{a}{\sin \alpha} = \dfrac{b}{\sin \beta} = \dfrac{c}{\sin \gamma} = 2 R$ |
| Cosine rule | $c^2 = a^2 + b^2 - 2 a b \cos \gamma$ |
| Area of a triangle | $S = \dfrac{a b \sin \gamma}{2}$, $\; S = \sqrt{s (s - a)(s - b)(s - c)}$, $\; s = \dfrac{a + b + c}{2}$ |
| Radii | $R = \dfrac{a b c}{4 S}$ (circumscribed circle), $\; r = \dfrac{S}{s}$ (inscribed circle) |

| $x$ | $0$ | $\frac{\pi}{6}$ | $\frac{\pi}{4}$ | $\frac{\pi}{3}$ | $\frac{\pi}{2}$ |
|---|---|---|---|---|---|
| $\sin x$ | $0$ | $\frac{1}{2}$ | $\frac{\sqrt{2}}{2}$ | $\frac{\sqrt{3}}{2}$ | $1$ |
| $\cos x$ | $1$ | $\frac{\sqrt{3}}{2}$ | $\frac{\sqrt{2}}{2}$ | $\frac{1}{2}$ | $0$ |
| $\tan x$ | $0$ | $\frac{\sqrt{3}}{3}$ | $1$ | $\sqrt{3}$ | undef. |

:::simboli
\alpha | angle at vertex $A$ (opposite side $a$) | | | in a right-angled triangle an acute angle; when converting to radians, the size of the angle in degrees
\beta, \gamma | angles at vertices $B$ and $C$ | | | $\beta$ lies opposite side $b$, $\gamma$ opposite side $c$
a, b | sides of the triangle (in a right-angled triangle, the two shorter sides) | | |
c | side of the triangle (in a right-angled triangle, the hypotenuse) | | |
x, y | any angles (real numbers in radians) | | | when converting, $x$ is the size of the angle in radians; for $\tan x$, $\cos x \ne 0$ is required; for inverse trigonometric functions, $x$ is the value of the trigonometric function and $y$ is the angle
k | any integer | | |
f | sine function | | |
A | amplitude (the greatest distance from the $x$ axis is $\lvert A \rvert$) | | | $A \ne 0$
\omega | angular frequency | \omega = \dfrac{2 \pi}{T} | | $\omega > 0$
\varphi | shift of the graph along the $x$ axis (for $\varphi > 0$ to the right) | | |
T | fundamental period | T = \dfrac{2 \pi}{\omega} | |
D_f | domain of the inverse trigonometric function | | |
Z_f | range of the inverse trigonometric function | | |
R | radius of the circumscribed circle of the triangle | R = \dfrac{a b c}{4 S} | |
r | radius of the inscribed circle of the triangle | r = \dfrac{S}{s} | |
S | area of the triangle | | |
s | semi-perimeter of the triangle | s = \dfrac{a + b + c}{2} | | appears in Heron's formula
:::

## Vectors and analytic geometry

| | |
|---|---|
| Length of a vector | $\lvert \vec{a} \rvert = \sqrt{a_1^2 + a_2^2 + a_3^2}$ |
| Dot product | $\vec{a} \cdot \vec{b} = \lvert \vec{a} \rvert \lvert \vec{b} \rvert \cos \varphi = a_1 b_1 + a_2 b_2 + a_3 b_3$ |
| Distance between points | $d(A, B) = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}$ |
| Midpoint | $S\left(\dfrac{x_1 + x_2}{2}, \dfrac{y_1 + y_2}{2}\right)$ |
| Line | $y = k x + n$, $\; k = \tan \varphi = \dfrac{y_2 - y_1}{x_2 - x_1}$, $\; y - y_1 = k (x - x_1)$ |
| Angle between two lines | $\tan \varphi = \left\lvert \dfrac{k_2 - k_1}{1 + k_1 k_2} \right\rvert$; parallel $k_1 = k_2$, perpendicular $k_1 k_2 = -1$ |
| Distance from a point to a line | $d = \dfrac{\lvert a x_0 + b y_0 + c \rvert}{\sqrt{a^2 + b^2}}$ for $a x + b y + c = 0$ |
| Area of a triangle | $S = \dfrac{1}{2} \lvert (x_2 - x_1)(y_3 - y_1) - (x_3 - x_1)(y_2 - y_1) \rvert$ |
| Circle | $(x - p)^2 + (y - q)^2 = r^2$ |
| Ellipse | $\dfrac{x^2}{a^2} + \dfrac{y^2}{b^2} = 1$, $\; e^2 = a^2 - b^2$ ($a > b$) |
| Hyperbola | $\dfrac{x^2}{a^2} - \dfrac{y^2}{b^2} = 1$, $\; e^2 = a^2 + b^2$, asymptotes $y = \pm \dfrac{b}{a} x$ |
| Parabola | $y^2 = 2 p x$, focus $G\left(\dfrac{p}{2}, 0\right)$, directrix $x = -\dfrac{p}{2}$ |

:::simboli
\vec{a}, \vec{b} | vectors | | |
a_1, a_2, a_3 | components of the vector $\vec{a}$ | | |
b_1, b_2, b_3 | components of the vector $\vec{b}$ | | |
\varphi | angle between the vectors (for a line: angle of inclination; for two lines: the angle between them) | | |
d | distance (between two points or from a point to a line) | | |
A, B | points (endpoints of the line segment) | | |
x, y | coordinates of any point on the line or curve | | |
x_1, y_1 | coordinates of the first point (vertex $A$) | | |
x_2, y_2 | coordinates of the second point (vertex $B$) | | |
x_3, y_3 | coordinates of the third vertex of the triangle | | |
x_0, y_0 | coordinates of the given point | | | the point whose distance from the line we calculate
S | midpoint of the line segment $AB$ (for a triangle: area) | | |
k | gradient of the line | k = \tan \varphi | |
k_1, k_2 | gradients of the lines | | |
n | y-intercept (intercept on the $y$ axis) | | |
a | coefficient of $x$ in the equation of the line (for an ellipse and a hyperbola: semi-major or real semi-axis) | | | in the equation of the line, $a$ and $b$ are not both 0
b | coefficient of $y$ in the equation of the line (for an ellipse and a hyperbola: semi-minor or imaginary semi-axis) | | |
c | constant term in the implicit equation of the line | | | $a x + b y + c = 0$
p, q | coordinates of the centre of the circle (for a parabola: $p$ is the parameter of the parabola) | | |
r | radius of the circle | | |
e | linear eccentricity | | | distance of a focus from the centre of the ellipse or hyperbola
G | focus of the parabola | G\left(\dfrac{p}{2}, 0\right) | |
:::

## Sequences and interest

| | |
|---|---|
| Arithmetic sequence | $a_n = a_1 + (n - 1) d$, $\; s_n = \dfrac{n}{2} (2 a_1 + (n - 1) d) = \dfrac{n (a_1 + a_n)}{2}$ |
| Geometric sequence | $a_n = a_1 q^{n - 1}$, $\; s_n = a_1 \dfrac{q^n - 1}{q - 1}$ ($q \ne 1$) |
| Geometric series | $s = \dfrac{a_1}{1 - q}$ for $\lvert q \rvert < 1$ |
| Simple interest | $o = \dfrac{G_0 \cdot p \cdot n}{100}$ |
| Compound interest | $G_n = G_0 \cdot r^n$, $\; r = 1 + \dfrac{p}{100}$ |

:::simboli
a_1 | first term of the sequence | | |
a_n | general ($n$-th) term of the sequence | | |
n | number of the term (number of terms; for interest, the number of years) | | |
d | common difference of the arithmetic sequence | d = a_{n+1} - a_n | |
q | common ratio of the geometric sequence | q = \dfrac{a_{n+1}}{a_n} | | $q \ne 0$; for $s_n$, $q \ne 1$, for a geometric series $\lvert q \rvert < 1$
s_n | sum of the first $n$ terms | | |
s | sum of the geometric series | | |
o | interest | | |
G_0 | initial principal | | |
G_n | principal after $n$ years | | |
p | annual interest rate | | \% |
r | interest factor | r = 1 + \dfrac{p}{100} | |
:::

## Combinatorics, probability, statistics

| | |
|---|---|
| Permutations | $P_n = n!$; with repetition $P_n^{k_1, k_2, \dots} = \dfrac{n!}{k_1!\, k_2! \cdots}$ |
| Variations (ordered selections) | $V_n^r = \dfrac{n!}{(n - r)!}$; with repetition $n^r$ |
| Combinations | $C_n^r = \dbinom{n}{r} = \dfrac{n!}{r!\,(n - r)!}$ |
| Binomial theorem | $(a + b)^n = \sum_{k=0}^{n} \dbinom{n}{k} a^{n-k} b^k$ |
| Probability | $P(A) = \dfrac{m}{n}$, $\; P(A') = 1 - P(A)$, $\; P(A \cup B) = P(A) + P(B) - P(A \cap B)$ |
| Conditional, independent | $P(A \mid B) = \dfrac{P(A \cap B)}{P(B)}$; independent: $P(A \cap B) = P(A) P(B)$ |
| Bernoulli trials | $P_n(k) = \dbinom{n}{k} p^k (1 - p)^{n - k}$ |
| Mean, deviation | $\bar{x} = \dfrac{1}{N} \sum x_i$, $\; \sigma = \sqrt{\dfrac{1}{N} \sum (x_i - \bar{x})^2}$ |

:::simboli
P_n | number of permutations of $n$ elements (for Bernoulli trials: $P_n(k)$ is the probability of $k$ successes in $n$ trials) | | |
n | number of elements (for probability the number of all outcomes, for Bernoulli trials the number of trials, for the binomial theorem the exponent) | | |
k_1, k_2 | numbers of repetitions of the individual elements | | |
V_n | number of variations (ordered selections) of $r$ elements out of $n$ | | | the order of the chosen elements matters
C_n | number of combinations of $r$ elements out of $n$ | | | the order of the chosen elements does not matter
r | size of the selection (number of chosen elements) | | |
a, b | any numbers (terms of the binomial) | | |
k | summation index in the binomial expansion, exponent of $b$ (for Bernoulli trials: number of successes) | | |
P | probability | | | for conditional probability, $P(B) > 0$ is required
A, B | events | | |
A' | complement of the event $A$ | | |
m | number of favourable outcomes | | |
p | probability of success in a single trial | | |
\bar{x} | arithmetic mean | | |
N | number of data values | | |
x_i | individual data values | | |
\sigma | standard deviation | | |
:::

## Derivative and integral

| | |
|---|---|
| Limit of a function | $\lim\limits_{x \to a} f(x) = b$: for every $\varepsilon > 0$ there exists a $\delta > 0$ such that $\lvert f(x) - b \rvert < \varepsilon$ for every $x \in D_f$ for which $0 < \lvert x - a \rvert < \delta$ |
| Definition of the derivative | $f'(x) = \lim\limits_{\Delta x \to 0} \dfrac{f(x + \Delta x) - f(x)}{\Delta x}$ |
| Derivatives | $(x^n)' = n x^{n-1}$, $(\sin x)' = \cos x$, $(\cos x)' = -\sin x$, $(\tan x)' = \dfrac{1}{\cos^2 x}$ |
| | $(e^x)' = e^x$, $(a^x)' = a^x \ln a$, $(\ln x)' = \dfrac{1}{x}$, $(\log_a x)' = \dfrac{1}{x \ln a}$ |
| Rules | $(u v)' = u' v + u v'$, $\; \left(\dfrac{u}{v}\right)' = \dfrac{u' v - u v'}{v^2}$, $\; (f(g(x)))' = f'(g(x))\, g'(x)$ |
| Tangent | $y - y_0 = f'(x_0)(x - x_0)$ |
| Extremum | $f'(x_0) = 0$ and $f''(x_0) < 0$: maximum; $f'(x_0) = 0$ and $f''(x_0) > 0$: minimum |
| Differential | $d f = f'(x)\,d x$, $\; d x = \Delta x$; $\; \Delta f = f(x + \Delta x) - f(x) \approx d f$ for small $\lvert \Delta x \rvert$ |
| Integrals | $\int x^n\,dx = \dfrac{x^{n+1}}{n + 1} + C$ ($n \ne -1$), $\int \dfrac{dx}{x} = \ln \lvert x \rvert + C$ |
| | $\int e^x\,dx = e^x + C$, $\int \sin x\,dx = -\cos x + C$, $\int \cos x\,dx = \sin x + C$ |
| Newton–Leibniz | $\int_a^b f(x)\,dx = F(b) - F(a)$ |
| Trapezium rule | $\int_a^b f(x)\,dx \approx \dfrac{h}{2} \big(f(a) + 2 f(a + h) + 2 f(a + 2 h) + \dots + 2 f(b - h) + f(b)\big)$, $\; h = \dfrac{b - a}{n}$ |
| Area, solid of revolution | $S = \int_a^b \lvert f(x) - g(x) \rvert\,dx$, $\; V = \pi \int_a^b f(x)^2\,dx$ |

:::simboli
x | independent variable | | | for $\ln x$ and $\log_a x$, $x > 0$
n | any real number (exponent; for the trapezium rule the number of subintervals, a natural number) | | | for the integral $n \ne -1$
e | Euler's number | | | $e \approx 2.71828$
a | base of the power and the logarithm (for a definite integral: lower limit; for a limit: the point that $x$ approaches) | | | as a base $a > 0$, $a \ne 1$
b | upper limit of the definite integral (for a limit: the limit of the function) | | |
u, v | functions of the variable $x$ | | | in the derivative of a quotient $v \ne 0$
u', v' | derivatives of the functions $u$ and $v$ | | |
f, g | functions (for a composite function: $f$ outer, $g$ inner) | | |
f', g' | derivatives of the functions $f$ and $g$ | | |
f'' | second derivative of the function $f$ | | |
x_0 | x-coordinate of the point of tangency (for an extremum: stationary point) | | |
y_0 | y-coordinate of the point of tangency | y_0 = f(x_0) | |
y | y-coordinate of a point on the tangent | | |
d | symbol for a differential | | | $dx$ tells you which variable we integrate with respect to; for the differential $d x = \Delta x$, $d f = f'(x)\,d x$
\varepsilon | allowed deviation of the values from the limit | | | an arbitrarily small positive number
\delta | radius of the neighbourhood of the point $a$ in which the values of the function differ from $b$ by less than $\varepsilon$ | | | depends on $\varepsilon$
D_f | domain of the function $f$ | | |
\Delta x | change in the independent variable | | |
\Delta f | change in the value of the function | \Delta f = f(x + \Delta x) - f(x) | |
h | length of a subinterval (width of a trapezium) | h = \dfrac{b - a}{n} | |
C | constant of integration (any real number) | | |
F | antiderivative of the function $f$ | | | $F' = f$
S | area of the figure between the graphs | | |
V | volume of the solid of revolution | | | rotation about the $x$ axis
:::

## Solids

| Solid | Surface area | Volume |
|---|---|---|
| Prism | $P = 2 O + S_{lat}$ | $V = O v$ |
| Pyramid | $P = O + S_{lat}$ | $V = \dfrac{O v}{3}$ |
| Truncated pyramid | $P = O_1 + O_2 + S_{lat}$ | $V = \dfrac{v}{3} \left(O_1 + \sqrt{O_1 O_2} + O_2\right)$ |
| Cylinder | $P = 2 \pi r (r + v)$ | $V = \pi r^2 v$ |
| Cone | $P = \pi r (r + s)$ | $V = \dfrac{\pi r^2 v}{3}$ |
| Sphere | $P = 4 \pi r^2$ | $V = \dfrac{4 \pi r^3}{3}$ |

| | |
|---|---|
| Constants | $\pi \approx 3.14159$, $\; e \approx 2.71828$ |

:::simboli
P | surface area of the solid | | |
O | area of the base | | |
O_1, O_2 | areas of the lower and the upper base of the truncated pyramid | | |
S_{lat} | lateral surface area | | |
V | volume of the solid | | |
v | height of the solid | | |
r | radius (of the base or of the sphere) | | |
s | slant height of the cone | s^2 = r^2 + v^2 | |
e | Euler's number | | | the base of the natural logarithm
:::
