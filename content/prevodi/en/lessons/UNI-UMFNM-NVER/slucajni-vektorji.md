---
izvirnik: bc12c26b5f26
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A company has two servers with the same content. Each is unavailable $10\,\%$ of the time. For what fraction of the time is the website down because **both** are unavailable?

In another building a robot inserts a pin into an elongated slot. The measurement report says that the standard deviation of the error in the $x$-direction is $0.2\,\mathrm{mm}$ and in the $y$-direction also $0.2\,\mathrm{mm}$. How often will the pin miss a slot that lies at an angle?

The questions come from different fields, but they lack the same piece of information. We know everything we need about each quantity separately. What we do not know is how they behave **together**. For the servers the correct answer can be $0\,\%$, $1\,\%$ or $10\,\%$, and for the robot there may be two machines with identical reports and very different reject rates. (The numbers in this lesson are made up.)

## Razlaga

### Same margins, different interior

Let $X = 1$ if the first server is down (unavailable) and $X = 0$ if it is working. $Y$ means the same for the second. In setup A each server has its own power supply:

| A | $Y=0$ | $Y=1$ | total |
|---|---|---|---|
| $X=0$ | 0.81 | 0.09 | **0.90** |
| $X=1$ | 0.09 | 0.01 | **0.10** |
| total | **0.90** | **0.10** | 1 |

In setup B they are connected to the same power supply:

| B | $Y=0$ | $Y=1$ | total |
|---|---|---|---|
| $X=0$ | 0.88 | 0.02 | **0.90** |
| $X=1$ | 0.02 | 0.08 | **0.10** |
| total | **0.90** | **0.10** | 1 |

The totals in the margins are the same, but the interior is not. In setup A the website is down $1\,\%$ of the time, in B as much as $8\,\%$. We can calculate the margins from the interior, but in general not the interior from the margins. That is why we treat the pair $(X, Y)$ as a single object.

:::premisli
Two servers are each unavailable $10\,\%$ of the time. In setup A both are unavailable at once $1\,\%$ of the time, in setup B $8\,\%$. In which setup is the expected number of unavailable servers larger?
---
It is the same in both, $0.1 + 0.1 = 0.2$, because the expected value of a sum is the sum of the expected values regardless of dependence. What differs is the variance: in B outages are rarer but more often double. So the mean does not reveal the risk of a simultaneous outage.
:::

### Random vectors and the joint distribution

**Definition.** If $X_1, \dots, X_n$ are random variables on the same probability space, then $(X_1, \dots, X_n)$ is a **random vector**. The **joint distribution function** of the pair $(X, Y)$ is

$$F(x, y) = P(X \le x,\ Y \le y).$$

The distribution of an individual component is a **marginal distribution**.

A **discrete vector** is described by a table $p_{ij} = P(X = x_i, Y = y_j)$. The numbers are non-negative and their sum is $1$. The marginal probabilities are the row sum and the column sum:

$$P(X = x_i) = \sum_j p_{ij}$$

$$P(Y = y_j) = \sum_i p_{ij}$$

A **continuous vector** has a **joint density** $f \ge 0$. The probability that the pair falls in a region $A$ is the volume under the surface $z = f(x, y)$ above that region:

$$P\big((X, Y) \in A\big) = \iint_A f(x, y)\,dx\,dy$$

The total volume is $1$.

**Theorem (marginal densities).** If $(X, Y)$ has joint density $f$, then $X$ and $Y$ are also continuous, with densities

$$f_X(x) = \int_{-\infty}^{\infty} f(x, y)\,dy$$

$$f_Y(y) = \int_{-\infty}^{\infty} f(x, y)\,dx$$

**Proof.** The event $X \le x$ means that the pair is in the half-plane to the left of $x$. Hence $P(X \le x) = \int_{-\infty}^{x}\left(\int_{-\infty}^{\infty} f(u, y)\,dy\right)du$. The function in brackets is therefore the density of the variable $X$. For $Y$ we swap the roles. ∎

### Example: a defect on a silicon wafer

A speck of dust falls on a circular silicon wafer. We take the radius of the wafer as the unit and its centre as the origin. All positions are equally likely, so the density is constant: $f(x, y) = \frac{1}{\pi}$ on the disc and $0$ outside it.

:::risba graf
opis: A circle of radius 1, the wafer. At x = {s} a vertical chord of length {2*sqrt(1-s*s):.2} is drawn. The length of the chord divided by π is the marginal density at that x. In the app the position of the chord is changed with a slider.
x: -1,2 .. 1,2 | 0,4 | x
y: -1,2 .. 1,2 | 0,4 | y
enako: da
drsnik: s | -0,95 .. 0,95 | 0,05 | 0,6 | chord position x
krog: 0; 0 | 1 | modra
črta: s; -sqrt(1-s^2) -> s; sqrt(1-s^2) | oranžna debelo
točka: s; 0 | x = {s} | levo
podnapis: At x = {s} the chord has length {2*sqrt(1-s*s):.2}
:::

We get the marginal density by adding up everything along the chord at a given $x$:

$$f_X(x) = \frac{2\sqrt{1 - x^2}}{\pi}, \quad |x| \le 1.$$

Although the joint density is uniform, the marginal one is not. Near $x = 0$ the chord is long; at the edge it shrinks to a point.

### Conditional distribution

What do we know about $Y$ once we have measured $X$? In the table we take the corresponding row and divide it by its total, so that the total probability is again $1$. With a density we do the same with a cross-section.

**Definition.** If $P(X = x_i) > 0$ or $f_X(x) > 0$ respectively, the **conditional probability** and the **conditional density** are

$$P(Y = y_j \mid X = x_i) = \frac{p_{ij}}{P(X = x_i)}$$

$$f_{Y\mid X}(y \mid x) = \frac{f(x, y)}{f_X(x)}$$

In setup A $P(Y = 1 \mid X = 1) = 0.01/0.10 = 0.1$: an outage of the first server tells us nothing about the second. In B it is $0.08/0.10 = 0.8$.

On the wafer, for a known $x$, the density $f_{Y\mid X}$ equals $\frac{1}{2\sqrt{1 - x^2}}$ on the chord. The position along the chord is therefore uniformly distributed, while the length of the chord depends on $x$.

### Independence

**Definition.** $X$ and $Y$ are **independent** if $F(x, y) = F_X(x)\,F_Y(y)$ for all $x$, $y$. Here $F_X$ and $F_Y$ are the distribution functions of the components.

**Theorem.** (a) Discrete $X$ and $Y$ are independent if and only if $p_{ij} = P(X = x_i)\,P(Y = y_j)$ for **every** pair $i$, $j$. (b) If $(X, Y)$ has a joint density, they are independent if and only if

$$f(x, y) = f_X(x)\,f_Y(y)$$

everywhere, except possibly on a set of area $0$.

**Proof of (b).** If the equality holds, the integral over $(-\infty, x] \times (-\infty, y]$ splits into the product $F_X(x)\,F_Y(y)$. Conversely, if $F = F_XF_Y$, then $f_X(x)f_Y(y)$ is also a density of the same vector. A density is determined up to a set of area $0$, so the two functions agree. ∎

Often we do not even need to calculate the marginal densities.

**Theorem (factorisation).** If $f(x, y) = g(x)\,h(y)$ for **all** $(x, y) \in \mathbb{R}^2$, where $g, h \ge 0$, then $X$ and $Y$ are independent.

**Proof.** Let $c_1 = \int g(x)\,dx$ and $c_2 = \int h(y)\,dy$. Since the integral of a density is $1$, we have $c_1c_2 = 1$. The marginal densities are $f_X = c_2\,g$ and $f_Y = c_1\,h$. Their product is $c_1c_2\,g\,h = f$. ∎

The word “all” is important. The formula $\frac{1}{\pi}$ on the wafer looks like a product of two constants, but it holds only inside the disc. In a corner, for example at $(0.9, 0.9)$ and in its neighbourhood, $f = 0$, while the product $f_X(x)f_Y(y)$ is positive. The coordinates of the speck are therefore **dependent**. A quick test: if the region where $f > 0$ is, for example, a disc or a triangle with a slanted side, the variables are not independent. A rectangle with sides parallel to the axes allows independence but does not yet guarantee it.

### The covariance matrix

Recall: the covariance is $K(X, Y) = E(XY) - E(X)E(Y)$ and the variance is $D(X) = K(X, X)$. For a vector we also need the expected value of a function of both components. If the integral converges absolutely, it is

$$E(g(X, Y)) = \iint g(x, y)\,f(x, y)\,dx\,dy$$

In the discrete case the integral is replaced by the sum $\sum_{i,j} g(x_i, y_j)\,p_{ij}$, with the same condition.

**Definition.** Let the components of the column $\mathbf X = (X_1, \dots, X_n)^{\mathsf T}$ have a variance. The **covariance matrix** $\mathbf\Sigma$ has the elements $\Sigma_{ij} = K(X_i, X_j)$. The variances are on the diagonal, and the matrix is symmetric.

**Theorem (linear map).** For a matrix of numbers $\mathbf A$ and a column $\mathbf b$, $\mathbf Y = \mathbf A\mathbf X + \mathbf b$ has expected value $\mathbf A\,E(\mathbf X) + \mathbf b$ and covariance matrix

$$\mathbf\Sigma_Y = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$$

**Proof.** The first part is linearity applied row by row. Let $\mathbf U = \mathbf X - E(\mathbf X)$ be the column of deviations; then $\mathbf\Sigma = E(\mathbf U\mathbf U^{\mathsf T})$. The deviation of the vector $\mathbf Y$ is $\mathbf A\mathbf U$, so its covariance matrix is $E(\mathbf A\mathbf U\mathbf U^{\mathsf T}\mathbf A^{\mathsf T}) = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$. ∎

If $\mathbf A$ is a single row $\mathbf a^{\mathsf T}$, we get $D(\mathbf a^{\mathsf T}\mathbf X) = \mathbf a^{\mathsf T}\mathbf\Sigma\,\mathbf a \ge 0$. This holds for every column of numbers $\mathbf a$; we say that the covariance matrix is **positive semidefinite**. A symmetric table of numbers without this property therefore cannot be a covariance matrix.

### What the correlation coefficient measures

We already know the correlation coefficient $\rho = K(X, Y)/(\sigma_X\sigma_Y)$ as covariance without units. Here it acquires a precise meaning: it tells us how well we can predict $Y$ with a line $aX + b$.

**Theorem (best linear prediction).** Let $D(X) > 0$ and $D(Y) > 0$. The mean squared error $E\big((Y - aX - b)^2\big)$ is smallest for

$$a = \frac{K(X, Y)}{D(X)}, \qquad b = E(Y) - a\,E(X)$$

and it then equals $D(Y)\,(1 - \rho^2)$.

**Proof.** For the error $W = Y - aX - b$ we have $E(W^2) = D(W) + \big(E(W)\big)^2$. The second term becomes $0$ with a suitable choice of $b$, and $b$ has no effect on the first. We complete the square in the first term:

$$D(W) = D(X)\left(a - \frac{K}{D(X)}\right)^2 + D(Y) - \frac{K^2}{D(X)}$$

where $K = K(X, Y)$. It is smallest when the bracket is $0$. What remains is $D(Y) - K^2/D(X) = D(Y)(1 - \rho^2)$. ∎

The error is not negative, so it follows at once that $|\rho| \le 1$. For $|\rho| = 1$ the error is $0$: then $Y = aX + b$ with probability $1$. For $\rho = 0$ a line does not help at all; the best linear prediction is simply $E(Y)$. A curve, however, may help: if $X$ is standard normal and $Y = X^2$, then $\rho = 0$, yet the curve $y = x^2$ predicts $Y$ without error. On the wafer $K(X, Y) = 0$ because of symmetry, and a curve does not help either, since the midpoint of every chord is at $y = 0$. The coordinates are nevertheless dependent: $x$ determines how long the chord is.

The bound $|\rho| \le 1$ holds for every pair with variances, but it does not tell us whether the given marginal distributions can actually attain it. The sketch again shows the two servers from the introduction. You move the outage of the second one so that each is still down $10\,\%$ of the time; all that changes is how much the outages overlap. First predict: does $\rho$ reach $-1$ when you move the outages completely apart? The mean number of servers that are down does not change as you move it. But in which extreme position is the variance of this number larger, and why? Then try both extreme positions and watch the table.

:::skica dva-izpada/prekrivanje
opis: Interactive sketch. The first server is down 10 % of the time, the second 10 % or 30 %; the student changes how much of the time both are down at once, while the marginal probabilities stay the same. At the start the servers are independent: both are down 1 % of the time, ρ is 0 and the variance of the number of servers down is 0.18. With an overlap of 8 %, ρ is approximately 0.78 and the variance is 0.32. With margins of 10 % and 10 %, ρ ranges from −0.11 to 1; with 10 % and 30 %, from −0.22 to 0.51. The mean number of servers down is the same throughout.
:::

### The bivariate normal distribution

**Definition.** Let $\sigma_X, \sigma_Y > 0$, $|\rho| < 1$ and $u = \frac{x - \mu_X}{\sigma_X}$, $v = \frac{y - \mu_Y}{\sigma_Y}$. The vector $(X, Y)$ is **bivariate normal** if it has the density

$$f(x, y) = \frac{1}{2\pi\sigma_X\sigma_Y\sqrt{1 - \rho^2}}\;e^{-q/2}$$

$$q = \frac{u^2 - 2\rho uv + v^2}{1 - \rho^2}$$

The marginal distributions are $N(\mu_X, \sigma_X)$ and $N(\mu_Y, \sigma_Y)$, and the parameter $\rho$ is the correlation coefficient. An invertible linear map sends such a vector to a normal vector again. (We do not prove this here.) Points with equal density lie on ellipses.

:::risba graf
opis: An ellipse of equal density for a standardised normal vector with correlation ρ = {r}. For every ρ the ellipse touches the sides of the square from −2 to 2. For ρ = 0 it is a circle, for large ρ it is narrow along the diagonal. The line through the origin with gradient ρ is the best linear prediction. In the app ρ is changed with a slider.
x: -3 .. 3 | 1 | u
y: -3 .. 3 | 1 | v
enako: da
drsnik: r | -0,95 .. 0,95 | 0,05 | 0,75 | correlation coefficient ρ
pravokotnik: -2; -2 .. 2; 2 | siva črtkano
f: r*x + sqrt((1-r^2)*(4-x^2)) | modra debelo | -2 .. 2
f: r*x - sqrt((1-r^2)*(4-x^2)) | modra debelo | -2 .. 2
f: r*x | oranžna črtkano | -2 .. 2
podnapis: The ellipse q = 4 for ρ = {r}; the dashed line is the prediction
:::

In the app move $\rho$ from $0$ towards $0.95$ and watch the square. The ellipse touches it for every $\rho$: the marginal distributions do not change, although the vector is completely reshaped. This is the continuous version of the two tables from the beginning.

**Theorem.** The components of a bivariate normal vector are independent if and only if $\rho = 0$.

**Proof.** For $\rho = 0$ we have $q = u^2 + v^2$, so the density splits into the product of a function of $x$ and a function of $y$ on the whole plane. By the factorisation theorem the components are independent. Conversely, independence implies $K(X, Y) = 0$, so $\rho = 0$. ∎

:::premisli
The errors of two sensors are each normally distributed and have correlation coefficient $0$. An engineer concludes that they are independent. What information is missing?
---
The engineer must know that the **vector** of both errors is normal, not just each error separately. Example: $X$ is standard normal, the sign $S = \pm 1$ is determined by tossing a coin, and $Y = SX$. Then $Y$ is also standard normal and the covariance is $0$, but $|Y| = |X|$, which is a very strong dependence.
:::

## Rešeni primeri

### Example 1 (easier): a bit sent twice

A transmitter sends a bit $X$, which is $0$ or $1$ with equal probability. Because of interference it sends the bit twice. Each copy is corrupted, independently of the other, with probability $0.1$. The receiver counts the ones received, $Y$. Determine the joint distribution, the marginal distribution of $Y$, the probabilities $P(X = 1 \mid Y = 2)$ and $P(X = 1 \mid Y = 1)$, and the correlation coefficient.

**Podatki:** $P(X = 0) = P(X = 1) = 0.5$, probability of an error in a copy $0.1$, two copies
**Iščemo:** the table $p_{ij}$, the distribution of $Y$, both conditional probabilities, $\rho(X, Y)$

:::formula
$P(X = x, Y = y) = P(X = x)\,P(Y = y \mid X = x)$

$\rho = \dfrac{E(XY) - E(X)E(Y)}{\sqrt{D(X)\,D(Y)}}$
:::

**Rešitev:**

1. For $X = 1$, $Y$ is binomial with $n = 2$ and $p = 0.9$: the values $0$, $1$, $2$ have probabilities $0.01$; $0.18$; $0.81$. For $X = 0$ the order is reversed.
2. We multiply each row by $0.5$:

   | | $Y=0$ | $Y=1$ | $Y=2$ |
   |---|---|---|---|
   | $X=0$ | 0.405 | 0.09 | 0.005 |
   | $X=1$ | 0.005 | 0.09 | 0.405 |

3. The column totals are $0.41$; $0.18$; $0.41$.
4. $P(X = 1 \mid Y = 2) = 0.405/0.41 \approx 0.988$ and $P(X = 1 \mid Y = 1) = 0.09/0.18 = 0.5$. A single one tells us nothing about the bit that was sent.
5. Expected values: $E(X) = 0.5$, $E(Y) = 0.18 + 2 \cdot 0.41 = 1$, $E(XY) = 0.09 + 2 \cdot 0.405 = 0.9$. Hence $K(X, Y) = 0.9 - 0.5 = 0.4$.
6. Variances: $D(X) = 0.25$ and $D(Y) = 0.18 + 4 \cdot 0.41 - 1 = 0.82$.
7. $\rho = 0.4/\sqrt{0.25 \cdot 0.82} \approx 0.883$.
8. Answer: two received ones mean that a one was sent with probability $98.8\,\%$. The bit and the number of ones are dependent, $\rho \approx 0.88$. For $Y = 1$ the receiver detects the error but cannot correct it.

### Example 2: a robot and a slanted slot

The insertion error $(X, Y)$ is bivariate normal with mean $0$. Both robots have $\sigma_X = \sigma_Y = 0.2\,\mathrm{mm}$. For robot A $K(X, Y) = 0$, for robot B it is $0.03\,\mathrm{mm^2}$. The slot is elongated in the direction $(1, 1)$; perpendicular to it the pin may deviate by at most $0.2\,\mathrm{mm}$. There is enough room along the slot. What fraction of the pins go into the slot?

**Podatki:** $D(X) = D(Y) = 0.04\,\mathrm{mm^2}$, $K_A = 0$, $K_B = 0.03\,\mathrm{mm^2}$, permitted deviation $0.2\,\mathrm{mm}$
**Iščemo:** $P(|U| \le 0.2\,\mathrm{mm})$ for the deviation $U$ perpendicular to the slot

:::formula
$U = \dfrac{X - Y}{\sqrt 2}$, $V = \dfrac{X + Y}{\sqrt 2}$, $\mathbf\Sigma_{UV} = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$
:::

**Rešitev:**

1. The vector $\frac{1}{\sqrt 2}(1, -1)$ is perpendicular to the slot and has length $1$, so $U$ really is the (signed) distance from the axis of the slot. The rows of the matrix $\mathbf A$ are $\frac{1}{\sqrt 2}(1, -1)$ and $\frac{1}{\sqrt 2}(1, 1)$.
2. Robot B, in units of $0.01\,\mathrm{mm^2}$:
   $$\frac{1}{2}\begin{pmatrix} 1 & -1 \\ 1 & 1 \end{pmatrix}\begin{pmatrix} 4 & 3 \\ 3 & 4 \end{pmatrix}\begin{pmatrix} 1 & 1 \\ -1 & 1 \end{pmatrix} = \begin{pmatrix} 1 & 0 \\ 0 & 7 \end{pmatrix}$$
3. So $D(U) = 0.01\,\mathrm{mm^2}$ and $\sigma_U = 0.1\,\mathrm{mm}$. Along the slot the standard deviation is $\sqrt{0.07} \approx 0.265\,\mathrm{mm}$.
4. Robot A: $\mathbf\Sigma$ is $0.04$ times the identity matrix, so it is the same after the rotation and $\sigma_U = 0.2\,\mathrm{mm}$.
5. $U$ is normal because an invertible linear map sends a normal vector to a normal vector. For B the limit is $2\sigma_U$, so the probability is $2\Phi(2) - 1 \approx 0.954$. For A the limit is $1\sigma_U$ and the probability is $2\Phi(1) - 1 \approx 0.683$.
6. Answer: robot B succeeds in $95.4\,\%$ of cases and robot A in $68.3\,\%$, although they have the same precision along the axes. For a slot rotated by $90^\circ$, B would be worse than A, because the standard deviation perpendicular to it would be $0.265\,\mathrm{mm}$.

### Example 3 (exam level): the first and the second request

A server records the time $X$ of the first request and the time $Y$ of the second request, measured in minutes from start-up. The joint density is $f(x, y) = c\,e^{-2y}$ for $0 < x < y$ and $0$ elsewhere. (a) Determine $c$. (b) Calculate the marginal densities and assess independence. (c) Calculate $\rho(X, Y)$. (d) What is the probability that more than a minute passes between the requests?

**Podatki:** $f(x, y) = c\,e^{-2y}$ on the region $0 < x < y$, time in minutes
**Iščemo:** $c$, $f_X$, $f_Y$, $\rho(X, Y)$, $P(Y - X > 1)$

:::formula
$f_X(x) = \int f(x, y)\,dy$, $\quad \iint f(x, y)\,dx\,dy = 1$

$\int_0^\infty y^m e^{-2y}\,dy = \dfrac{m!}{2^{m+1}}$
:::

:::risba graf
opis: The region 0 < x < y is an infinite wedge between the vertical axis and the line y = x. At x = 1 a vertical ray is drawn upwards from the point (1, 1): we integrate along it for the marginal density of X. At y = 2 a horizontal line segment is drawn from 0 to 2: we integrate along it for the marginal density of Y.
x: 0 .. 3 | 1 | x
y: 0 .. 3 | 1 | y
enako: da
lik: 0; 0 -> 3; 3 -> 0; 3 | modra
f: x | modra debelo
puščica: 1; 1 -> 1; 2,9 | | desno | oranžna debelo
črta: 0; 2 -> 2; 2 | zelena debelo
napis: 1,1; 2,6 | over y | desno
napis: 0,5; 1,8 | over x | sredina
napis: 2,1; 1,6 | y = x | desno
podnapis: Limits of integration on the region 0 < x < y
:::

**Rešitev:**

1. (a) For a given $y$, $x$ runs from $0$ to $y$, so $\int_0^\infty c\,y\,e^{-2y}\,dy = \frac{c}{4} = 1$ and $c = 4$.
2. (b) For a given $x$, $y$ runs from $x$ onwards:
   $$f_X(x) = \int_x^\infty 4e^{-2y}\,dy = 2e^{-2x}, \quad x > 0$$
3. For a given $y$ the integrand is constant on a line segment of length $y$: $f_Y(y) = 4y\,e^{-2y}$ for $y > 0$.
4. The variables are dependent. The expression $4e^{-2y}$ does look like a product, but it holds only above the line $y = x$; below it $f = 0$, while the marginal densities are positive.
5. (c) $X$ is exponential with $\lambda = 2$, so $E(X) = \frac{1}{2}$ and $D(X) = \frac{1}{4}$.
6. $E(Y) = \int_0^\infty 4y^2e^{-2y}\,dy = 1$ and $E(Y^2) = \int_0^\infty 4y^3e^{-2y}\,dy = \frac{3}{2}$, so $D(Y) = \frac{1}{2}$.
7. We integrate first over $x$: $E(XY) = \int_0^\infty 4y\,e^{-2y} \cdot \frac{y^2}{2}\,dy = \int_0^\infty 2y^3e^{-2y}\,dy = \frac{3}{4}$. Hence $K(X, Y) = \frac{3}{4} - \frac{1}{2} = \frac{1}{4}$.
8. $\rho = \dfrac{1/4}{\sqrt{1/4 \cdot 1/2}} = \dfrac{1}{\sqrt 2} \approx 0.707$.
9. (d) The condition is $y > x + 1$:
   $$P(Y - X > 1) = \int_0^\infty 2e^{-2(x + 1)}\,dx = e^{-2} \approx 0.135$$
10. Answer: $c = 4$, the variables are dependent, $\rho \approx 0.71$, and more than a minute passes between the requests with probability $13.5\,\%$. Check: $K(X, Y) = D(X)$, which we expect if the second time is the sum of the first and an independent gap.

### Example 4: your turn – signal and noise

A signal $X$ (a voltage) has $E(X) = 0$ and $D(X) = 9\,\mathrm{V^2}$. Noise $N$, independent of the signal, with $E(N) = 0$ and $D(N) = 3\,\mathrm{V^2}$, is added to it. We measure $Y = X + N$. Find the best linear prediction of the signal from the measurement, and its error.

**Podatki:** $E(X) = E(N) = 0$, $D(X) = 9\,\mathrm{V^2}$, $D(N) = 3\,\mathrm{V^2}$, $K(X, N) = 0$, $Y = X + N$
**Iščemo:** $\rho(X, Y)$, the factor $a$ in the prediction $aY$, the mean squared error

:::formula
$a = \dfrac{K(X, Y)}{D(Y)}$, error $D(X)(1 - \rho^2)$ (this time we predict $X$ from $Y$)
:::

**Rešitev:**

1. $K(X, Y) = K(X, X) + K(X, N) = 9\,\mathrm{V^2}$, because covariance is linear in each variable.
2. Because of independence $D(Y) = 9 + 3 = 12\,\mathrm{V^2}$.
3. Continue on your own: calculate $\rho$, the factor $a$ and the error.

:::premisli
A signal $X$ has variance $9\,\mathrm{V^2}$ and independent noise $N$ has variance $3\,\mathrm{V^2}$; both have mean $0$. We measure $Y = X + N$. Is $Y$ itself the best linear estimate of the signal?
---
No. The factor is $a = 9/12 = 0.75$ and the best linear estimate is $0.75\,Y$. The correlation coefficient is $9/\sqrt{9 \cdot 12} \approx 0.866$ and the error is $9 \cdot (1 - 0.75) = 2.25\,\mathrm{V^2}$. If we simply took $Y$, the error would equal the variance of the noise, $3\,\mathrm{V^2}$. Large measured values are partly due to noise, so we reduce them somewhat.
:::

## Pogoste napake

- **The joint distribution as a product of the marginals.** Anyone who writes $0.1 \cdot 0.1 = 0.01$ for a simultaneous outage has assumed independence. With a shared power supply the probability is $0.08$. You may use the product only once you know or have justified independence.
- **A forgotten region.** $f(x, y) = 4e^{-2y}$ for $0 < x < y$ is not of the form $g(x)h(y)$ on the whole plane. The region is part of the formula; draw it first.
- **Wrong limits.** For $f_X$ we integrate over $y$, but the limits can depend on $x$. If $y$ remains in the result for $f_X(x)$, a limit or the variable of integration is wrong.
- **From $\rho = 0$ to independence.** The conclusion holds for a bivariate normal vector. For the speck on the wafer $\rho = 0$, yet the coordinates are dependent.
- **A large covariance as a strong relationship.** If you replace metres with millimetres for one of the quantities, the covariance increases a thousandfold, but the relationship stays the same. Compare $\rho$.

## Povzetek

- The **joint distribution** of a vector determines the marginal distributions; the converse does not hold in general.
- The **marginal density** is the integral of the joint density over the other variable:

$$f_X(x) = \int_{-\infty}^{\infty} f(x, y)\,dy$$

- The **conditional density** is a cross-section divided by the marginal density:

$$f_{Y\mid X}(y \mid x) = \frac{f(x, y)}{f_X(x)}$$

- **Independence** means that the joint density is the product of the marginal densities on the whole plane.
- Under a linear map the **covariance matrix** changes to

$$\mathbf\Sigma_Y = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$$

- The **correlation coefficient** measures linear predictability; the smallest mean squared error is $D(Y)(1 - \rho^2)$.
- **Uncorrelatedness** follows from independence (if the variances exist), but the converse does not hold in general.
- For a **bivariate normal** vector $\rho = 0$ and independence are equivalent.

## Za izpit

You must be able to state:

- the definitions of a random vector and of the joint, marginal and conditional distributions (discrete and continuous);
- the definition of independence and the factorisation theorem with its proof and the role of the region;
- the definition of the covariance matrix and the derivation of $\mathbf A\mathbf\Sigma\mathbf A^{\mathsf T}$;
- the theorem on the best linear prediction with its proof and the consequence $|\rho| \le 1$;
- the density of the bivariate normal distribution and the proof that $\rho = 0$ implies independence;
- a counterexample: uncorrelated but dependent variables.

### Task 1

Two processes on a processor use fractions $X$ and $Y$ of the time, and the rest is idle. The joint density is $f(x, y) = c\,xy$ for $x > 0$, $y > 0$, $x + y < 1$ and $0$ elsewhere. (a) Determine $c$ and the marginal densities. Are $X$ and $Y$ independent? (b) Calculate $\rho(X, Y)$. (c) Find the density of the total load $S = X + Y$ and $P(S > 0.9)$. (d) Use the result from (c) to check the covariance.

**Rešitev:**

1. (a) $\int_0^{1-x} xy\,dy = \frac{x(1-x)^2}{2}$ and $\int_0^1 \frac{x(1-x)^2}{2}\,dx = \frac{1}{24}$, so $c = 24$.
2. The marginal density is $f_X(x) = 12x(1-x)^2$ for $0 < x < 1$. By symmetry $f_Y(y) = 12y(1-y)^2$.
3. The region is a triangle with a slanted side: at points with $x + y > 1$ inside the unit square $f = 0$, while the product of the marginals is positive. The variables are dependent.
4. (b) $E(X) = \int_0^1 12x^2(1-x)^2\,dx = \frac{2}{5}$ and $E(X^2) = \int_0^1 12x^3(1-x)^2\,dx = \frac{1}{5}$. Hence $D(X) = \frac{1}{5} - \frac{4}{25} = \frac{1}{25}$, and the same for $Y$.
5. $E(XY) = \iint 24x^2y^2\,dx\,dy = \int_0^1 8x^2(1-x)^3\,dx = \frac{2}{15}$.
6. $K(X, Y) = \frac{2}{15} - \frac{4}{25} = -\frac{2}{75}$ and $\rho = -\frac{2}{75} \cdot 25 = -\frac{2}{3}$. A negative value is expected: if one process takes more, less is left for the other.
7. (c) Let $0 < s < 1$. For a given $x$, $y$ runs from $0$ to $s - x$, and the integral over $y$ is $12x(s - x)^2$. Hence
   $$P(S \le s) = \int_0^s 12x(s - x)^2\,dx = s^4$$
   The density is $f_S(s) = 4s^3$ on $(0, 1)$. $P(S > 0.9) = 1 - 0.9^4 \approx 0.344$.
8. (d) $E(S) = \int_0^1 4s^4\,ds = \frac{4}{5}$, $E(S^2) = \int_0^1 4s^5\,ds = \frac{2}{3}$, so $D(S) = \frac{2}{3} - \frac{16}{25} = \frac{2}{75}$. By the theorem on the variance of a sum $D(S) = \frac{2}{25} - \frac{4}{75} = \frac{2}{75}$. The results agree.
9. Answer: $c = 24$, $\rho = -\frac{2}{3}$, and the load exceeds $90\,\%$ with probability approximately $0.34$.

### Task 2

a) State precisely and prove the factorisation theorem for a joint density. b) A vector has density $f(x, y) = 8xy$ for $0 < x < y < 1$. A student claims: “$8xy$ is the product of $8x$ and $y$, so the variables are independent.” Assess this. c) Justify whether this is true: “If $X$ and $Y$ are normal and uncorrelated, they are independent.”

**Rešitev:**

1. a) Theorem: if there exist $g, h \ge 0$ such that $f(x, y) = g(x)h(y)$ for all $(x, y) \in \mathbb{R}^2$ (up to a set of area $0$), then $X$ and $Y$ are independent.
2. Proof: $c_1 = \int g$, $c_2 = \int h$. From $\iint f = 1$ it follows that $c_1c_2 = 1$. The marginal densities are $f_X = c_2g$, $f_Y = c_1h$, so $f_Xf_Y = c_1c_2\,gh = f$. Integration over $(-\infty, x] \times (-\infty, y]$ gives $F(x, y) = F_X(x)F_Y(y)$.
3. b) The claim is wrong because the factorisation does not hold on the whole plane. The marginal densities are $f_X(x) = \int_x^1 8xy\,dy = 4x(1 - x^2)$ and $f_Y(y) = \int_0^y 8xy\,dx = 4y^3$ on $(0, 1)$. In a neighbourhood of the point $(0.8, 0.5)$ we have $f = 0$, while the product $f_Xf_Y$ is positive. The variables are dependent.
4. c) It is not true. Let $X \sim N(0, 1)$ and let $S$ be an independent sign, $P(S = 1) = P(S = -1) = \frac{1}{2}$. For $Y = SX$, by symmetry, $P(Y \le y) = \frac{1}{2}P(X \le y) + \frac{1}{2}P(-X \le y) = \Phi(y)$, so $Y \sim N(0, 1)$.
5. Covariance: $E(XY) = E(SX^2) = E(S)E(X^2) = 0$, so $\rho = 0$.
6. Dependence: $P(|X| \le 1, |Y| > 1) = 0$ because $|Y| = |X|$, but the product of the probabilities is not $0$. The theorem requires the vector to be bivariate normal. Here it is not: $X + Y$ is $0$ with probability $\frac{1}{2}$, which would not be possible with a joint density.

### Task 3

a) Derive the covariance matrix of the vector $\mathbf A\mathbf X + \mathbf b$ and prove that every covariance matrix is positive semidefinite. b) Which of these matrices can be covariance matrices?

$$\mathbf\Sigma_1 = \begin{pmatrix} 4 & -3 \\ -3 & 9 \end{pmatrix}, \quad \mathbf\Sigma_2 = \begin{pmatrix} 4 & 7 \\ 7 & 9 \end{pmatrix}$$

c) For a vector with matrix $\mathbf\Sigma_1$ find the number $a$ for which $W = Y - aX$ is uncorrelated with $X$, and calculate $D(W)$. When are $W$ and $X$ also independent?

**Rešitev:**

1. a) Let $\mathbf U = \mathbf X - E(\mathbf X)$. The deviation of the vector $\mathbf A\mathbf X + \mathbf b$ is $\mathbf A\mathbf U$. By linearity $E(\mathbf A\mathbf U\mathbf U^{\mathsf T}\mathbf A^{\mathsf T}) = \mathbf A\,E(\mathbf U\mathbf U^{\mathsf T})\,\mathbf A^{\mathsf T} = \mathbf A\mathbf\Sigma\mathbf A^{\mathsf T}$.
2. For $\mathbf A = \mathbf a^{\mathsf T}$ the result is the number $D(\mathbf a^{\mathsf T}\mathbf X) = \mathbf a^{\mathsf T}\mathbf\Sigma\mathbf a$. A variance is not negative, so $\mathbf\Sigma$ is positive semidefinite.
3. b) The determinant of $\mathbf\Sigma_1$ is $4 \cdot 9 - 9 = 27 > 0$, and the diagonal is positive too. The matrix is positive definite and can be a covariance matrix; $\rho = -3/\sqrt{4 \cdot 9} = -\frac{1}{2}$.
4. For $\mathbf\Sigma_2$ the determinant is $36 - 49 = -13 < 0$. We would get $\rho = \frac{7}{6} > 1$, so it cannot be a covariance matrix. The variance shows the same: for $\mathbf a = (-3, 2)^{\mathsf T}$ it would be $36 - 84 + 36 = -12$.
5. c) $K(W, X) = K(X, Y) - aD(X) = -3 - 4a = 0$, so $a = -\frac{3}{4}$. This is the coefficient of the best linear prediction.
6. $D(W) = D(Y)(1 - \rho^2) = 9 \cdot \frac{3}{4} = 6.75$.
7. Independence follows from uncorrelatedness if $(X, Y)$ is bivariate normal: then so is $(X, W)$, because the map is invertible.

## Drugače: Z analogijo

**An object and its shadows.** We illuminate an object from the front and from the side. On two walls we get two shadows. The object determines the shadows, but the shadows do not determine the object: a cylinder and a cube can cast the same square on both walls. The joint distribution is the object, the marginals are its shadows. An engineer who reads only the standard deviations along the axes in the report has seen the shadows.

**The conditional distribution** is a slice of the object. For independent variables all slices have the same shape once divided by their size. For dependent ones the shape changes from slice to slice.

Where the analogy fails: a shadow only tells us whether there is any matter along a ray. A marginal distribution, however, adds up all the probability along the ray, much like an X-ray image.

## Drugače: Uporaba v stroki

**Electrical engineering.** The interference on two neighbouring wires of the same cable is often strongly correlated. A differential amplifier measures the voltage difference: from $D(X - Y) = D(X) + D(Y) - 2K(X, Y)$ we see that little of the interference remains if the variances are almost equal and $\rho$ is close to $1$.

**Automation and robotics.** When measurements are combined with a Kalman filter, the uncertainty of the position has the form of a covariance matrix. In a linear model it is recalculated at every move with $\mathbf A\mathbf\Sigma\mathbf A^{\mathsf T}$, and the uncertainty of the move is added to it.

**Computer science.** Principal component analysis finds the eigenvectors of the covariance matrix. In these directions the coordinates are uncorrelated, as $U$ and $V$ were in Example 2. The naive Bayes classifier assumes that the features are independent given the class; the calculation is therefore fast, but the assumption is often only an approximation.

**Simulations.** Do you need a vector with covariance matrix $\mathbf\Sigma$? Generate independent standard normal $\mathbf Z$, factorise $\mathbf\Sigma = \mathbf L\mathbf L^{\mathsf T}$ (Cholesky) and take $\mathbf L\mathbf Z$. Its covariance matrix is $\mathbf L\mathbf I\mathbf L^{\mathsf T} = \mathbf\Sigma$.

## Drugače: Bolj natančno

**From the distribution function to the probability of a rectangle.** For $a < b$ and $c < d$, $P(a < X \le b,\ c < Y \le d)$ equals

$$F(b, d) - F(a, d) - F(b, c) + F(a, c).$$

The last term has a plus sign because we subtracted it twice. Where the density is continuous and the mixed derivative exists, $f = \frac{\partial^2F}{\partial x\,\partial y}$.

**Continuous components but no joint density.** If $X$ is uniform on $[0, 1]$ and $Y = X$, both components are continuous. But with probability $1$ the vector lies on the diagonal, which has area $0$. A joint density therefore does not exist.

**Conditional expected value.** The mean of the conditional distribution $E(Y \mid X = x)$ is a function of $x$. If $E(Y)$ exists, then $E(Y) = E\big(E(Y \mid X)\big)$. Among **all** functions, not only linear ones, this prediction has the smallest mean squared error (if $E(Y^2) < \infty$). For a bivariate normal vector it is linear:

$$E(Y \mid X = x) = \mu_Y + \rho\,\frac{\sigma_Y}{\sigma_X}(x - \mu_X)$$

**How much probability is in the ellipse.** For a bivariate normal vector $P(q \le c^2) = 1 - e^{-c^2/2}$, independently of $\rho$. For the ellipse in the picture ($c = 2$) we get $1 - e^{-2} \approx 0.865$, less than the $0.954$ that we know from one dimension for a deviation of up to $2\sigma$.

## Preveri se

? A vector $(X, Y)$ has constant density on the triangle in the picture, and elsewhere the density is $0$. What is the probability $P(X < 1)$? Enter it as a decimal number.
:::risba graf
opis: A right-angled triangle with vertices (0, 0), (2, 0) and (2, 1). At x = 1 a vertical dashed line is drawn, which cuts the triangle up to a height of 0.5.
x: 0 .. 2,4 | 1 | x
y: 0 .. 1,4 | 0,5 | y
enako: da
lik: 0; 0 -> 2; 0 -> 2; 1 | modra
črta: 1; 0 -> 1; 0,5 | oranžna črtkano debelo
točka: 2; 1 | (2; 1) | nad
:::
= 0.25
~ 0.5 | You halved the width, not the area. The triangle is narrower on the left, so there is less probability there.
~ 0.75 | This is the probability $P(X > 1)$, the right-hand part of the triangle.
> The area of the whole triangle is $1$, so the density is $1$. The left-hand part is a triangle with area $\frac{1 \cdot 0.5}{2} = 0.25$.

? A network monitor counts lost packets $X$ and reconnections $Y$ in one minute; each of the quantities is $0$, $1$ or $2$. What does it mean for $X$ and $Y$ to be independent?
- In one cell of the table, $(0, 0)$, the probability equals the product of the marginals.
~ One cell is not enough in a $3 \times 3$ table. Other cells can differ from the product while the row and column totals still agree.
- The marginal distributions of $X$ and $Y$ are equal.
~ Equal distributions say nothing about the relationship. The servers on a shared power supply have equal marginal distributions and are dependent.
+ In every cell of the table the probability equals the product of its row total and its column total.
- The covariance $K(X, Y)$ is $0$.
~ This is a consequence of independence, not its meaning. The covariance can be $0$ for dependent variables too.
> The definition requires the product for all pairs of values. Then every row, divided by its total, has the same conditional distribution.

? The covariance matrix of the vector $(X, Y)$ has variances $D(X) = 4$, $D(Y) = 9$ and covariance $K(X, Y) = 3$. What is the variance $D(2X - Y)$?
= 13
~ 37 | The sign of the mixed term: $2 \cdot 2 \cdot (-1) \cdot 3 = -12$, not $+12$.
~ 25 | You left out the covariance. You get only the sum $4 \cdot 4 + 9$ for uncorrelated variables.
~ 19 | The factor 2 is missing in the mixed term: $2ab\,K$, not $ab\,K$.
> $\mathbf a = (2, -1)^{\mathsf T}$: $4 \cdot 4 + 9 - 2 \cdot 2 \cdot 3 = 13$.

? In a vector (length, temperature) we write the length in millimetres instead of metres. What happens to the covariance and the correlation coefficient?
- Both quantities increase a thousandfold.
~ The correlation coefficient divides the covariance by $\sigma_X\sigma_Y$. $\sigma_X$ is also a thousand times larger, so the factor cancels.
+ The covariance increases a thousandfold, the correlation coefficient stays the same.
- The covariance increases a millionfold, the correlation coefficient stays the same.
~ It is the variance of the length that increases a millionfold, because the factor appears squared. In the covariance the length appears in only one factor.
- Nothing changes, since the measurements are the same.
~ The measurements are the same, but the covariance has a unit (previously m·K, now mm·K), so its numerical value changes.
> $K(1000X, Y) = 1000\,K(X, Y)$ and $\sigma(1000X) = 1000\,\sigma(X)$.

? $X$ and $N$ are independent with equal positive variance. Order the variables $Y$ from the smallest to the largest correlation coefficient $\rho(X, Y)$.
1. $Y = -2X + 3$
2. $Y = -X + N$
3. $Y = N$
4. $Y = X + N$
5. $Y = 100X$
> The coefficients are $-1$; $-0.71$; $0$; $0.71$; $1$. The size of $\rho$ does not tell us how steep the line is but how closely $Y$ follows the line.

<<RACUN
vrednost: 0.08/0.10 | 0.8
integral: 1/pi | y | -sqrt(1-x^2) | sqrt(1-x^2) | 2*sqrt(1-x^2)/pi
integral: 2*sqrt(1-x^2)/pi | x | -1 | 1 | 1
enako: d*(a-k/d)^2+s-k^2/d | s-2*a*k+a^2*d
vrednost: 0.405/0.41 | 0.988
vrednost: 0.09+2*0.405-0.5*1 | 0.4
vrednost: 0.18+4*0.41-1 | 0.82
vrednost: 0.4/sqrt(0.25*0.82) | 0.883
vrednost: (0.04+0.04-2*0.03)/2 | 0.01
vrednost: sqrt((0.04+0.04+2*0.03)/2) | 0.265
integral: 4*exp(-2*y) | x | 0 | y | 4*y*exp(-2*y)
integral: 4*y*exp(-2*y) | y | 0 | oo | 1
integral: 4*y^2*exp(-2*y) | y | 0 | oo | 1
integral: 4*y^3*exp(-2*y) | y | 0 | oo | 3/2
integral: 2*y^3*exp(-2*y) | y | 0 | oo | 3/4
vrednost: 0.25/sqrt(0.25*0.5) | 0.707
integral: 2*exp(-2*(x+1)) | x | 0 | oo | exp(-2)
vrednost: 9/sqrt(9*12) | 0.866
vrednost: 9*(1-0.75) | 2.25
integral: 24*x*y | y | 0 | 1-x | 12*x*(1-x)^2
integral: 12*x*(1-x)^2 | x | 0 | 1 | 1
integral: 12*x^2*(1-x)^2 | x | 0 | 1 | 2/5
integral: 12*x^3*(1-x)^2 | x | 0 | 1 | 1/5
integral: 24*x^2*y^2 | y | 0 | 1-x | 8*x^2*(1-x)^3
integral: 8*x^2*(1-x)^3 | x | 0 | 1 | 2/15
enako: 2/15-4/25 | -2/75
integral: 12*x*(s-x)^2 | x | 0 | s | s^4
enako: 2/3-16/25 | 2/25-4/75
vrednost: 1-0.9^4 | 0.344
integral: 8*x*y | y | x | 1 | 4*x*(1-x^2)
integral: 8*x*y | x | 0 | y | 4*y^3
vrednost: 9*4-2*3*2*7+4*9 | -12
vrednost: 9*(1-0.25) | 6.75
vrednost: 1-exp(-2) | 0.865
vrednost: 4*4+9-2*2*3 | 13
>>

:::simboli
X, Y | random variables, the components of the vector | | | each example gives the meaning and the unit
x, y | values of the variables $X$ and $Y$ | |
F | joint distribution function | F(x, y) = P(X \le x, Y \le y) | –
P | probability | | –
A | matrix of the linear map | | | in the probability $P((X, Y) \in A)$, $A$ is a region in the plane
T | symbol for the transpose | | | rows become columns
p_{ij} | joint probability in the table | p_{ij} = P(X = x_i, Y = y_j) | –
x_i | possible value of the variable $X$ | |
y_j | possible value of the variable $Y$ | |
i, j | index of the row, of the column | | –
f | joint probability density | |
f_X, f_Y | marginal densities | f_X(x) = \int f(x, y)\,dy |
f_{Y\mid X} | conditional density of the variable $Y$ for a known $X$ | f_{Y\mid X}(y \mid x) = \frac{f(x, y)}{f_X(x)} |
g | function of two variables | |
E | expected value | | | unit of the variable
D | variance | D(X) = E(X^2) - (E(X))^2 | | square of the unit of the variable
K | covariance | K(X, Y) = E(XY) - E(X)E(Y) | | product of the units of both variables
\Sigma | covariance matrix | \Sigma_{ij} = K(X_i, X_j) |
\Sigma_Y | covariance matrix of the mapped vector | \Sigma_Y = \mathbf A\,\Sigma\,\mathbf A^{\mathsf T} |
\Sigma_{UV} | covariance matrix of the deviations $U$ and $V$ | | mm^2
\Sigma_1, \Sigma_2 | matrices from Task 3 | |
a | factor in the linear prediction | a = \frac{K(X, Y)}{D(X)} |
b | y-intercept in the linear prediction | b = E(Y) - a\,E(X) | | in the section “More precisely”, a limit of an interval
W | error of the linear prediction | W = Y - aX - b |
\rho | correlation coefficient | \rho = \frac{K(X, Y)}{\sigma_X\sigma_Y} | – | between $-1$ and $1$
\sigma_X, \sigma_Y | standard deviations of the components | \sigma_X = \sqrt{D(X)} | | unit of the variable
\mu_X, \mu_Y | expected values of the components | \mu_X = E(X) | | unit of the variable
u, v | standardised values | u = \frac{x - \mu_X}{\sigma_X} | –
q | exponent of the normal density | q = \frac{u^2 - 2\rho uv + v^2}{1 - \rho^2} | – | constant on an ellipse
e | base of the natural logarithm | | –
\pi | ratio of the circumference of a circle to its diameter | | –
U | deviation perpendicular to the slot | U = \frac{X - Y}{\sqrt 2} | mm
V | deviation along the slot | V = \frac{X + Y}{\sqrt 2} | mm
c | constant in the density | | | in the section “More precisely”, a limit of an interval
d | upper limit of the interval for $Y$ | |
m | power in the integral | | –
s | value of the total load | | –
S | total load | S = X + Y | –
:::
