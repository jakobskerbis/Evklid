---
izvirnik: a7b112fafe2a
---
## Derivatives

| | |
|---|---|
| Definition | $f'(x) = \lim\limits_{h \to 0} \dfrac{f(x+h) - f(x)}{h}$ |
| Rules | $(f g)' = f' g + f g'$, $\; \left(\dfrac{f}{g}\right)' = \dfrac{f' g - f g'}{g^2}$, $\; \big(f(g(x))\big)' = f'(g(x))\, g'(x)$ |
| Powers, exponential, logarithm | $(x^a)' = a x^{a-1}$, $\; (e^x)' = e^x$, $\; (a^x)' = a^x \ln a$, $\; (\ln x)' = \dfrac{1}{x}$, $\; (\log_a x)' = \dfrac{1}{x \ln a}$ |
| Trigonometric functions | $(\sin x)' = \cos x$, $\; (\cos x)' = -\sin x$, $\; (\tan x)' = \dfrac{1}{\cos^2 x}$, $\; (\cot x)' = -\dfrac{1}{\sin^2 x}$ |
| Inverse trigonometric functions | $(\arcsin x)' = \dfrac{1}{\sqrt{1-x^2}}$, $\; (\arccos x)' = -\dfrac{1}{\sqrt{1-x^2}}$, $\; (\arctan x)' = \dfrac{1}{1+x^2}$ |
| Hyperbolic functions | $(\sinh x)' = \cosh x$, $\; (\cosh x)' = \sinh x$, $\; \cosh^2 x - \sinh^2 x = 1$ |
| L'Hôpital's rule | $\lim \dfrac{f}{g} = \lim \dfrac{f'}{g'}$ for $\dfrac{0}{0}$ or $\dfrac{\infty}{\infty}$ |
| Tangent | $y = f(x_0) + f'(x_0)(x - x_0)$ |

:::simboli
f, g | differentiable functions (for a composition: $f$ outer, $g$ inner) | | |
f', g' | derivatives of the functions $f$ and $g$ | f'(x) = \lim\limits_{h \to 0} \dfrac{f(x+h) - f(x)}{h} | |
x | independent variable | | |
h | increment of the independent variable | | | in the difference quotient $h \to 0$
a | real exponent (for $a^x$ and $\log_a x$: base) | | | as a base $a > 0$, $a \ne 1$
e | Euler's number | | | $e \approx 2.71828$
x_0 | x-coordinate of the point of tangency | | |
y | y-coordinate of a point on the tangent | | |
:::

## Important limits

| | |
|---|---|
| Trigonometric | $\lim\limits_{x \to 0} \dfrac{\sin x}{x} = 1$, $\; \lim\limits_{x \to 0} \dfrac{1 - \cos x}{x^2} = \dfrac{1}{2}$ |
| The number $e$ | $\lim\limits_{n \to \infty} \left(1 + \dfrac{1}{n}\right)^n = e$, $\; \lim\limits_{x \to 0} \dfrac{e^x - 1}{x} = 1$, $\; \lim\limits_{x \to 0} \dfrac{\ln(1+x)}{x} = 1$ |
| Growth | $\lim\limits_{x \to \infty} \dfrac{x^a}{e^x} = 0$, $\; \lim\limits_{x \to \infty} \dfrac{\ln x}{x^a} = 0$ ($a > 0$) |

:::simboli
x | real variable | | |
n | natural number (index of the sequence) | | |
e | Euler's number | e = \lim\limits_{n \to \infty} \left(1 + \dfrac{1}{n}\right)^n | | $e \approx 2.71828$
a | positive real number (exponent) | | |
:::

## Integrals

| | |
|---|---|
| Basic | $\int x^a\,dx = \dfrac{x^{a+1}}{a+1} + C$ ($a \ne -1$), $\; \int \dfrac{dx}{x} = \ln\lvert x\rvert + C$, $\; \int e^x\,dx = e^x + C$ |
| Trigonometric | $\int \sin x\,dx = -\cos x + C$, $\; \int \cos x\,dx = \sin x + C$, $\; \int \dfrac{dx}{\cos^2 x} = \tan x + C$ |
| Rational | $\int \dfrac{dx}{1+x^2} = \arctan x + C$, $\; \int \dfrac{dx}{a^2 + x^2} = \dfrac{1}{a}\arctan\dfrac{x}{a} + C$, $\; \int \dfrac{dx}{\sqrt{1-x^2}} = \arcsin x + C$ |
| Integration by parts | $\int u\,dv = u v - \int v\,du$ |
| Substitution | $\int f(g(x))\, g'(x)\,dx = \int f(t)\,dt$ ($t = g(x)$) |
| Newton–Leibniz | $\int_a^b f(x)\,dx = F(b) - F(a)$ ($F' = f$) |
| Area, volume | $S = \int_a^b \lvert f(x) - g(x)\rvert\,dx$, $\; V = \pi \int_a^b f(x)^2\,dx$ (rotation about the $x$ axis) |
| Arc length | $s = \int_a^b \sqrt{1 + f'(x)^2}\,dx$ |

:::simboli
x | variable of integration | | |
a | real parameter (for a definite integral: lower limit) | | | in $\int x^a\,dx$, $a \ne -1$, in $\int \frac{dx}{a^2 + x^2}$, $a \ne 0$
b | upper limit of integration | | |
d | symbol for a differential | | | in $dx$, $du$, $dv$, $dt$
C | constant of integration | | | any real number
e | Euler's number | | |
u, v | differentiable functions (for integration by parts) | | | $du = u'\,dx$, $dv = v'\,dx$
f, g | functions (integrand; for substitution, $g$ is the inner function) | | |
f', g' | derivatives of the functions $f$ and $g$ | | |
t | new variable of integration | t = g(x) | |
F | antiderivative of the function $f$ | | | $F' = f$
S | area of the region between the graphs | | |
V | volume of the solid of revolution | | |
s | arc length of the graph | | |
:::

## Series

| | |
|---|---|
| Geometric | $\sum\limits_{n=0}^{\infty} q^n = \dfrac{1}{1-q}$ ($\lvert q\rvert < 1$) |
| Taylor | $f(x) = \sum\limits_{n=0}^{\infty} \dfrac{f^{(n)}(a)}{n!}(x-a)^n$ |
| Expansions at $0$ | $e^x = \sum \dfrac{x^n}{n!}$, $\; \sin x = x - \dfrac{x^3}{3!} + \dfrac{x^5}{5!} - \dots$, $\; \cos x = 1 - \dfrac{x^2}{2!} + \dfrac{x^4}{4!} - \dots$ |
| | $\ln(1+x) = x - \dfrac{x^2}{2} + \dfrac{x^3}{3} - \dots$ ($-1 < x \le 1$), $\; (1+x)^a = \sum \binom{a}{n} x^n$ ($\lvert x\rvert < 1$) |
| Convergence | ratio test: $\lim \left\lvert \dfrac{a_{n+1}}{a_n} \right\rvert < 1$; root test: $\lim \sqrt[n]{\lvert a_n\rvert} < 1$; $\sum \dfrac{1}{n^p}$ converges for $p > 1$ |

:::simboli
n | summation index (integer, $n \ge 0$) | | | in the series $\sum \frac{1}{n^p}$, $n \ge 1$
q | common ratio of the geometric series | | |
f | function that is infinitely differentiable in a neighbourhood of the point $a$ | | | $f^{(n)}$ is its $n$-th derivative
x | real variable | | |
a | centre of the expansion (for the binomial series: real exponent) | | |
e | Euler's number | | |
a_n | general term of the series | | |
a_{n+1} | next term of the series | | |
p | real exponent in the series $\sum \frac{1}{n^p}$ | | |
:::

## Functions of several variables

| | |
|---|---|
| Gradient | $\nabla f = \left(\dfrac{\partial f}{\partial x}, \dfrac{\partial f}{\partial y}, \dfrac{\partial f}{\partial z}\right)$, directional derivative $\dfrac{\partial f}{\partial \vec{e}} = \nabla f \cdot \vec{e}$ |
| Total differential | $df = \dfrac{\partial f}{\partial x}dx + \dfrac{\partial f}{\partial y}dy$ |
| Extrema | $\nabla f = 0$; $D = f_{xx} f_{yy} - f_{xy}^2$: $D > 0$ and $f_{xx} > 0$ minimum, $D > 0$ and $f_{xx} < 0$ maximum, $D < 0$ saddle point |
| Constrained extrema | $\nabla f = \lambda \nabla g$ and $g = 0$ (Lagrange) |
| Double, triple integral | polar coordinates: $dx\,dy = r\,dr\,d\varphi$; cylindrical $dV = r\,dr\,d\varphi\,dz$; spherical $dV = r^2 \sin\vartheta\,dr\,d\vartheta\,d\varphi$ |

:::simboli
f | function of several variables | | |
x, y, z | independent variables (Cartesian coordinates) | | |
\vec{e} | unit vector of the direction | | | $\lvert \vec{e} \rvert = 1$
d | symbol for a differential | | | $df$ is the total differential, $dV$ the volume element
D | determinant of the Hessian matrix | D = f_{xx} f_{yy} - f_{xy}^2 | | at the stationary point
f_{xx}, f_{yy} | second partial derivatives with respect to $x$ and $y$ respectively | | |
f_{xy} | mixed second partial derivative | | |
\lambda | Lagrange multiplier | | |
g | constraint function | | | the constraint is $g = 0$
r | distance from the $z$ axis (for spherical coordinates: from the origin) | | | polar or cylindrical coordinate
\varphi | polar angle (for spherical coordinates: azimuth) | | |
\vartheta | zenith (polar) angle, measured from the positive $z$ axis | | | spherical coordinates
V | volume | | | $dV$ is the volume element
:::

## Differential equations

| | |
|---|---|
| Separable variables | $y' = f(x)\,g(y) \Rightarrow \int \dfrac{dy}{g(y)} = \int f(x)\,dx$ |
| First-order linear | $y' + p(x)\,y = q(x)$: $\; y = e^{-\int p\,dx}\left(\int q\,e^{\int p\,dx}\,dx + C\right)$ |
| Second-order linear with constant coefficients | $a y'' + b y' + c y = 0$, characteristic equation $a\lambda^2 + b\lambda + c = 0$ |
| Solutions | $\lambda_1 \ne \lambda_2$ real: $y = C_1 e^{\lambda_1 x} + C_2 e^{\lambda_2 x}$; repeated $\lambda$: $y = (C_1 + C_2 x)e^{\lambda x}$; $\lambda = \alpha \pm i\beta$: $y = e^{\alpha x}(C_1 \cos\beta x + C_2 \sin\beta x)$ |

:::simboli
y | unknown function of the variable $x$ | | |
y', y'' | first and second derivative of the unknown function | | |
x | independent variable | | |
f, g | given functions (for separable variables: $f$ of $x$, $g$ of $y$) | | |
p, q | given continuous functions of the variable $x$ | | | $p$ is the coefficient of $y$, $q$ the right-hand side (forcing term)
d | symbol for a differential | | |
e | Euler's number | | |
C | constant of integration | | |
C_1, C_2 | arbitrary constants of the general solution | | | determined from the initial or boundary conditions
a, b, c | constant real coefficients | | | $a \ne 0$
\lambda | unknown of the characteristic equation or its root (repeated or complex $\alpha \pm i\beta$) | | |
\lambda_1, \lambda_2 | distinct real roots of the characteristic equation | | |
\alpha | real part of the complex roots $\lambda = \alpha \pm i\beta$ | | |
\beta | imaginary part of the complex roots ($\beta > 0$) | | |
i | imaginary unit | i^2 = -1 | |
:::

## Linear algebra

| | |
|---|---|
| Dot product | $\vec{a} \cdot \vec{b} = a_1 b_1 + a_2 b_2 + a_3 b_3 = \lvert\vec{a}\rvert\,\lvert\vec{b}\rvert \cos\varphi$ |
| Cross product | $\vec{a} \times \vec{b} = (a_2 b_3 - a_3 b_2,\ a_3 b_1 - a_1 b_3,\ a_1 b_2 - a_2 b_1)$, $\; \lvert\vec{a} \times \vec{b}\rvert = \lvert\vec{a}\rvert\,\lvert\vec{b}\rvert \sin\varphi$ |
| Scalar triple product | $(\vec{a}, \vec{b}, \vec{c}) = (\vec{a} \times \vec{b}) \cdot \vec{c}$ = volume of the parallelepiped |
| Projection | $\operatorname{proj}_{\vec{b}} \vec{a} = \dfrac{\vec{a} \cdot \vec{b}}{\vec{b} \cdot \vec{b}}\,\vec{b}$ |
| Line, plane | $\vec{r} = \vec{r}_0 + t\,\vec{s}$; $\; \vec{n} \cdot (\vec{r} - \vec{r}_0) = 0$, $\; a x + b y + c z = d$ |
| Distance from a point to a plane | $d = \dfrac{\lvert a x_0 + b y_0 + c z_0 - d\rvert}{\sqrt{a^2 + b^2 + c^2}}$ |
| Determinant $2 \times 2$ | $\begin{vmatrix} a & b \\ c & d \end{vmatrix} = a d - b c$ |
| Inverse $2 \times 2$ | $A^{-1} = \dfrac{1}{a d - b c}\begin{pmatrix} d & -b \\ -c & a \end{pmatrix}$ |
| Rules | $(A B)^{-1} = B^{-1} A^{-1}$, $\; (A B)^T = B^T A^T$, $\; \det(A B) = \det A \det B$ |
| Eigenvalues | $A\vec{v} = \lambda\vec{v}$, $\; \det(A - \lambda I) = 0$, $\; \sum \lambda_i = \operatorname{tr} A$, $\; \prod \lambda_i = \det A$ |
| Cramer's rule | $x_i = \dfrac{\det A_i}{\det A}$ |
| Rank | $A\vec{x} = \vec{b}$ is solvable $\iff \operatorname{rank} A = \operatorname{rank}[A \mid \vec{b}]$ |

:::simboli
\vec{a}, \vec{c} | vectors in space | | |
\vec{b} | vector in space (for the system $A\vec{x} = \vec{b}$: vector of the right-hand sides) | | |
a_1, a_2, a_3 | components of the vector $\vec{a}$ | | |
b_1, b_2, b_3 | components of the vector $\vec{b}$ | | |
\varphi | angle between the vectors | | |
\vec{r} | position vector of any point of the line or plane | | |
\vec{r}_0 | position vector of the given point | | |
t | real parameter | | |
\vec{s} | direction vector of the line | | |
\vec{n} | normal vector of the plane | | |
x, y, z | coordinates of a point on the plane | | |
x_0, y_0, z_0 | coordinates of the given point | | |
a, b, c | coefficients in the equation of the plane (in a $2 \times 2$ matrix: entries) | | | $(a, b, c)$ is a normal vector of the plane
d | distance from the point to the plane (in the equation of the plane: constant term; in a matrix: entry) | | |
A, B | matrices (in Cramer's rule $A$ is the matrix of the system) | | | $A^{-1}$ exists if and only if $\det A \ne 0$; Cramer's rule requires this too
A_i | the matrix $A$ with its $i$-th column replaced by $\vec{b}$ | | |
T | symbol for the transpose | | | $A^T$ is the transposed matrix
I | identity (unit) matrix | | |
\vec{v} | eigenvector | | | $\vec{v} \ne \vec{0}$
\lambda | eigenvalue of the matrix $A$ | | |
\lambda_i | $i$-th eigenvalue | | |
\vec{x} | vector of unknowns | | |
x_i | $i$-th unknown of the system | | |
:::

## Complex numbers

| | |
|---|---|
| Forms | $z = a + b i = r(\cos\varphi + i \sin\varphi) = r e^{i\varphi}$, $\; r = \sqrt{a^2 + b^2}$ |
| De Moivre | $z^n = r^n (\cos n\varphi + i \sin n\varphi)$ |
| Roots | $\sqrt[n]{z} = \sqrt[n]{r}\left(\cos\dfrac{\varphi + 2k\pi}{n} + i \sin\dfrac{\varphi + 2k\pi}{n}\right)$ ($k = 0, \dots, n-1$) |
| Euler | $e^{i\varphi} = \cos\varphi + i \sin\varphi$ |

:::simboli
z | complex number | | |
a | real part | | | $a = \operatorname{Re} z$
b | imaginary part | | | $b = \operatorname{Im} z$
i | imaginary unit | i^2 = -1 | |
r | absolute value (modulus) | r = \sqrt{a^2 + b^2} | |
\varphi | argument of the complex number | | | the angle between the positive part of the real axis and the position vector of the number
e | Euler's number | | |
n | natural number (exponent of the power or degree of the root) | | |
k | index of the root | | | $k = 0, 1, \dots, n - 1$ gives all $n$ different roots
:::

## Probability and statistics

| | |
|---|---|
| Combinatorics | $P_n = n!$, $\; V_n^r = \dfrac{n!}{(n-r)!}$, $\; C_n^r = \binom{n}{r} = \dfrac{n!}{r!\,(n-r)!}$ |
| Conditional probability | $P(A \mid B) = \dfrac{P(A \cap B)}{P(B)}$, $\; P(A \cup B) = P(A) + P(B) - P(A \cap B)$ |
| Bayes | $P(H_i \mid A) = \dfrac{P(A \mid H_i)\,P(H_i)}{\sum_j P(A \mid H_j)\,P(H_j)}$ |
| Expected value, variance | $E(X) = \sum x_i p_i$, $\; D(X) = E(X^2) - E(X)^2$, $\; \sigma = \sqrt{D(X)}$ |
| Binomial $B(n, p)$ | $P(X = k) = \binom{n}{k} p^k (1-p)^{n-k}$, $\; E = n p$, $\; D = n p (1-p)$ |
| Poisson $\mathrm{Po}(\lambda)$ | $P(X = k) = \dfrac{\lambda^k e^{-\lambda}}{k!}$, $\; E = D = \lambda$ |
| Normal $N(\mu, \sigma^2)$ | $f(x) = \dfrac{1}{\sigma\sqrt{2\pi}} e^{-\frac{(x-\mu)^2}{2\sigma^2}}$, $\; Z = \dfrac{X - \mu}{\sigma}$ |
| Exponential | $f(x) = \lambda e^{-\lambda x}$ ($x \ge 0$), $\; E = \dfrac{1}{\lambda}$, $\; D = \dfrac{1}{\lambda^2}$ |
| Sample | $\bar{x} = \dfrac{1}{n}\sum x_i$, $\; s^2 = \dfrac{1}{n-1}\sum (x_i - \bar{x})^2$ |
| Confidence interval for $\mu$ | $\bar{x} \pm t_{n-1,\,\alpha/2}\,\dfrac{s}{\sqrt{n}}$ (for known $\sigma$: $\bar{x} \pm z_{\alpha/2}\,\dfrac{\sigma}{\sqrt{n}}$; $z_{0.025} = 1.96$) |
| Linear regression | $y = k x + n$, $\; k = \dfrac{\sum (x_i - \bar{x})(y_i - \bar{y})}{\sum (x_i - \bar{x})^2}$, $\; n = \bar{y} - k \bar{x}$ |
| Correlation coefficient | $r = \dfrac{\sum (x_i - \bar{x})(y_i - \bar{y})}{\sqrt{\sum (x_i - \bar{x})^2 \sum (y_i - \bar{y})^2}}$ |

:::simboli
P_n | number of permutations of $n$ elements | | |
V_n | number of variations (ordered selections) of $r$ elements out of $n$ | | |
C_n | number of combinations of $r$ elements out of $n$ | | |
n | number of elements (for the binomial distribution the number of trials, for a sample the sample size; in regression: y-intercept of the line) | | |
r | size of the selection in variations and combinations (for correlation: Pearson correlation coefficient) | | |
P | probability | | | in conditional probability, $P(B) > 0$ is required
A | event | | |
B | event (in $B(n, p)$: symbol for the binomial distribution) | | |
H_i, H_j | hypotheses (a complete system of events) | | |
j | summation index over the hypotheses | | |
X | random variable | | |
x_i | values of the random variable (for a sample and in regression: measured values) | | |
p_i | probability of the value $x_i$ | p_i = P(X = x_i) | |
E | expected value | | |
D | variance | | |
\sigma | standard deviation | \sigma = \sqrt{D(X)} | |
p | probability of success in a single trial | | |
k | number of successes (value of the random variable; in regression: gradient of the line) | | |
\lambda | parameter of the Poisson or exponential distribution | | |
e | Euler's number | | |
N | symbol for the normal distribution | | |
\mu | expected value of the normal distribution | | |
f | probability density | | |
x | real variable (in regression: independent variable) | | |
Z | standardised random variable | Z = \dfrac{X - \mu}{\sigma} | | distributed as $N(0, 1)$
\bar{x} | sample mean | | |
s | sample standard deviation | | | $s^2$ is the sample variance
t_{n-1,\,\alpha/2} | quantile of Student's t-distribution with $n - 1$ degrees of freedom | | | $\alpha$ is the significance level, the confidence level of the interval is $1 - \alpha$
z_{\alpha/2}, z_{0{,}025} | quantile of the standard normal distribution | | | $z_{0.025} = 1.96$ gives a 95 per cent confidence interval
y | dependent variable in the regression | | |
y_i | measured values of the dependent variable | | |
\bar{y} | mean of the values $y_i$ | | |
:::
