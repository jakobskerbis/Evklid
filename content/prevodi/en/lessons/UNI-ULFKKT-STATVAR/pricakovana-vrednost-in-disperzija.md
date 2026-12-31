---
izvirnik: b8bc11928846
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An energy company has a small solar power plant and a small wind power plant. For five days in a row it records the energy delivered in megawatt-hours (MWh):

| Day | solar | wind | total |
|---|---|---|---|
| 1 | 8 | 3 | 11 |
| 2 | 2 | 7 | 9 |
| 3 | 6 | 6 | 12 |
| 4 | 4 | 6 | 10 |
| 5 | 10 | 3 | 13 |

The means are 6 and 5, and the mean of the sum is 11. No surprise there. What is strange is the fluctuation: solar varies between 2 and 10, wind between 3 and 7, but the total energy only between 9 and 13. The sum is steadier than the solar plant, which is a part of it.

The distribution of each variable separately does not explain this. We need three numbers: one for the centre, one for the spread and one for how two quantities fluctuate **together**. With them you can estimate the average cost of breakdowns, the noise in a circuit, the reliability of a measurement or the risk of an investment.

## Razlaga

### The centre: expected value

A safety shutdown stops a machine when it detects danger. Let $X$ be the number of shutdowns per day, with probabilities 0.5 (none), 0.3 (one), 0.15 (two) and 0.05 (three). In 100 days we expect about 50 days without a shutdown, 30 days with one, 15 with two and 5 with three. That is $30 + 30 + 15 = 75$ shutdowns altogether, or 0.75 per day. We get the same number if we multiply each value by its probability and add up.

**Definition.** The expected value of a discrete or continuous random variable is, respectively,

$$E(X) = \sum_k x_k\, P(X = x_k)$$

$$E(X) = \int_{-\infty}^{\infty} x\, f(x)\, dx$$

if the series or integral converges absolutely. Otherwise $E(X)$ does not exist.

The expected value is the centre of mass of the distribution. It is not necessarily a possible outcome: 0.75 of a shutdown never happens.

For a function of the variable we do not need a new distribution. We map the values and leave the probabilities as they are:

$$E(g(X)) = \sum_k g(x_k)\, P(X = x_k)$$

:::premisli
For the machine shutdowns, is $E(X^2)$ equal to the square of $0.75$? First predict, then calculate.
---
No:

$$\begin{aligned}E(X^2) &= 0.3 \cdot 1 + 0.15 \cdot 4 \\ &\quad + 0.05 \cdot 9 = 1.35\end{aligned}$$

The square of the expected value, on the other hand, is $0.5625$. Squaring gives larger values more influence, so we must not swap the order (square first or average first).
:::

### A rule that always holds: linearity

For the power plants $6 + 5 = 11$, even though the wind mostly blows just when there is no sun. Dependence does not spoil the mean of the sum.

**Theorem (linearity).** If $E(X)$ and $E(Y)$ exist, then for all numbers $a$, $b$, $c$

$$E(aX + bY + c) = a\,E(X) + b\,E(Y) + c$$

Independence is **not** required.

**Proof** (discrete case). Let $p_{ij} = P(X = x_i, Y = y_j)$. Then the expected value equals $\sum_{i,j} (a x_i + b y_j + c)\,p_{ij}$. We split the sum into three. In the first we sum over $j$ first and obtain $\sum_j p_{ij} = P(X = x_i)$, so the first sum is $a\,E(X)$. In the same way the second is $b\,E(Y)$. The third is $c$, because the sum of all the $p_{ij}$ equals 1. $\blacksquare$

### The spread: variance

Two servers have the same average response time, 5 ms. The first responds in 4, 5 or 6 ms, the second in 1, 5 or 9 ms (all times are equally likely). For both, the plain deviations from 5 cancel out: $-1 + 0 + 1 = 0$ and $-4 + 0 + 4 = 0$. If we square them, the difference shows: the mean of the squares is $\frac{2}{3}$ for the first and $\frac{32}{3}$ for the second.

**Definition.** The variance and the standard deviation are

$$D(X) = E\big((X - E(X))^2\big)$$

$$\sigma(X) = \sqrt{D(X)}$$

if the expected value $E(X^2)$ exists. The variance has the square of the unit (ms²), whereas the standard deviation has the same unit as $X$.

**Derivation** of the computational form. Write $\mu = E(X)$. By linearity

$$\begin{aligned}&E(X^2 - 2\mu X + \mu^2) \\ &\quad = E(X^2) - 2\mu \cdot \mu + \mu^2\end{aligned}$$

so

$$D(X) = E(X^2) - \big(E(X)\big)^2$$

**Theorem.** $D(X) \ge 0$ and

$$D(aX + b) = a^2\, D(X)$$

**Proof.** The deviation of the variable $aX + b$ from its expected value is $a(X - \mu)$, because $b$ cancels. The square of the deviation gains a factor of $a^2$. $\blacksquare$

So a shift does not change the spread, while a factor $a$ multiplies the standard deviation by $|a|$.

### Fluctuating together: covariance

Let us return to the power plants. Let all five days have the same weight $\frac{1}{5}$.

:::risba graf
opis: Five points (solar; wind): (8; 3), (2; 7), (6; 6), (4; 6), (10; 3). Dashed lines show the means 6 and 5. The points fall from the upper left to the lower right.
x: 0 .. 12 | 2 | solar
y: 0 .. 9 | 1 | wind
črta: 6; 0 -> 6; 9 | siva črtkano
črta: 0; 5 -> 12; 5 | siva črtkano
točka: 8; 3 | day 1 | levo
točka: 2; 7 | day 2 | nad
točka: 6; 6 | day 3 | desno
točka: 4; 6 | day 4 | nad
točka: 10; 3 | day 5 | pod
podnapis: Daily solar and wind energy (in MWh); the dashed lines are the means
:::

When solar is above its mean, wind is mostly below its own. The product of the two deviations is then negative. The mean product of the deviations therefore measures whether the quantities fluctuate in the same direction or in opposite directions.

**Definition.** If $X$ and $Y$ have a variance, their covariance is

$$K(X, Y) = E\big((X - E(X))(Y - E(Y))\big)$$

Using linearity (we multiply out the brackets), we obtain the computational form

$$K(X, Y) = E(XY) - E(X)\,E(Y)$$

We have $K(X, X) = D(X)$, $K(X, Y) = K(Y, X)$ and $K(aX + b, cY + d) = ac\,K(X, Y)$.

**Theorem (variance of a sum).** If $X$ and $Y$ have a variance, then

$$\begin{aligned}D(aX + bY) ={} & a^2 D(X) + b^2 D(Y) \\ & + 2ab\,K(X, Y)\end{aligned}$$

**Proof.** Denote the deviations by $U = X - E(X)$ and $V = Y - E(Y)$. The deviation of the variable $aX + bY$ is $aU + bV$. Its square is $a^2U^2 + 2ab\,UV + b^2V^2$, and by linearity its expected value gives the claim. $\blacksquare$

For the power plants the variances are 8 (solar) and $2.8$ (wind), and the covariance is $-4.4$. The variance of the sum is $8 + 2.8 - 2 \cdot 4.4 = 2$. The puzzle is solved: the negative covariance cancels most of the fluctuation.

But what if the same wind blows on different days? In the diagram, swap the wind blocks between the days. Pay attention to what stays the same and what changes.

:::skica elektrarni/dnevi
opis: Interactive diagram. Bars show the total energy for five days, 11, 9, 12, 10 and 13 MWh: solar at the bottom, with a block of wind on top. The student moves the wind blocks between the days. The mean of the sum stays 11, and the variances of solar and wind stay 8 and 2.8. The covariance changes from −4.4 (the days from the table) to 4.4 (most wind with most sun), and the variance of the sum from 2 to 19.6.
:::

**Theorem (independence).** If $X$ and $Y$ are independent and have expected values, then $E(XY) = E(X)\,E(Y)$. Therefore $K(X, Y) = 0$ and, if the variances exist, $D(X + Y) = D(X) + D(Y)$.

**Proof** (discrete case). Because of independence $p_{ij} = P(X = x_i)\,P(Y = y_j)$, so the double sum $\sum_{i,j} x_i y_j\, p_{ij}$ splits into a product of two sums. $\blacksquare$

**The converse does not hold.** Let $X$ take the values $-1$, $0$, $1$ with probability $\frac{1}{3}$ each, and let $Y = X^2$. Then $E(X) = 0$ and $E(XY) = E(X^3) = 0$, so the covariance is 0. Yet $X$ completely determines $Y$. We call such variables **uncorrelated**, but they are not independent.

:::premisli
The errors $X$ and $Y$ of two river level gauges are independent, with variances of 9 and 16 mm². We are interested in the difference of the levels. Why is $D(X - Y)$ equal to 25 and not $-7$?
---
With $a = 1$, $b = -1$ the $b$ is squared: $D(X - Y) = D(X) + D(Y) = 25$. It makes sense in terms of content too: the uncertainty of the subtracted measurement does not cancel, it adds its own fluctuation. A negative variance is not possible at all.
:::

Covariance depends on the units. A measure without a unit is the **correlation coefficient**, for which we always have $-1 \le \rho \le 1$ (when $\sigma(X), \sigma(Y) > 0$):

$$\rho(X, Y) = \frac{K(X, Y)}{\sigma(X)\,\sigma(Y)}$$

### Known distributions

| Distribution | $E(X)$ | $D(X)$ |
|---|---|---|
| binomial $(n, p)$ | $np$ | $np(1-p)$ |
| Poisson $(\lambda)$ | $\lambda$ | $\lambda$ |
| uniform $[a, b]$ | $\frac{a+b}{2}$ | $\frac{(b-a)^2}{12}$ |
| exponential $(\lambda)$ | $\frac{1}{\lambda}$ | $\frac{1}{\lambda^2}$ |
| normal $(\mu, \sigma)$ | $\mu$ | $\sigma^2$ |

**Derivation for the binomial.** We write $X = I_1 + \dots + I_n$, where the **indicator** $I_i = 1$ if the $i$th trial is a success, and $0$ otherwise. We have $E(I_i) = p$. Since $I_i^2 = I_i$, $D(I_i) = p - p^2 = p(1-p)$. We add the expected values because of linearity, and the variances because of independence.

## Rešeni primeri

### Example 1: the cost of safety shutdowns

The machine from the explanation has 0, 1, 2 or 3 safety shutdowns per day with probabilities 0.5; 0.3; 0.15; 0.05. The daily inspection of the safeguards costs €50, and each shutdown costs a further €200 because of the downtime. What are the expected daily cost and its standard deviation?

**Podatki:** $P(X=0) = 0.5$, $P(X=1) = 0.3$, $P(X=2) = 0.15$, $P(X=3) = 0.05$; cost $S = 200X + 50$ (in €)
**Iščemo:** $E(S)$ and $\sigma(S)$

:::formula
$E(aX+b) = a\,E(X) + b$

$D(aX+b) = a^2 D(X)$
:::

**Rešitev:**

1. Expected number of shutdowns:
   $$\begin{aligned}E(X) &= 0.3 \cdot 1 + 0.15 \cdot 2 \\ &\quad + 0.05 \cdot 3 = 0.75\end{aligned}$$
2. From $E(X^2) = 1.35$ it follows that $D(X) = 1.35 - 0.75^2 = 0.7875$.
3. By linearity $E(S) = 200 \cdot 0.75 + 50 = 200$.
4. The fixed €50 does not fluctuate, so $D(S) = 200^2 \cdot 0.7875 = 31500$ and $\sigma(S) = \sqrt{31500} \approx 177.5$.
5. Answer: the expected cost is €200 per day, the standard deviation about €177.5.

### Example 2: how many batches of culture medium to prepare

Every morning a microbiology laboratory prepares fresh culture medium (a nutrient base on which bacteria from a sample grow). A batch costs €20, an analysis using it brings in €50, and unused batches are thrown away in the evening. The number of analyses ordered $X$ is 1, 2, 3 or 4 with probabilities 0.2; 0.4; 0.3; 0.1. The laboratory can prepare 2 or 3 batches. Which is better?

**Podatki:** cost of a batch €20, income from an analysis €50; $P(X=1) = 0.2$, $P(X=2) = 0.4$, $P(X=3) = 0.3$, $P(X=4) = 0.1$; number of batches $n = 2$ or $n = 3$
**Iščemo:** the expected profit and the variance of the profit $Z_n$ for both options

:::formula
$Z_n = 50 \cdot \min(X, n) - 20n$

$D(Z) = E(Z^2) - \big(E(Z)\big)^2$
:::

**Rešitev:**

1. For $n = 2$ the profit is €10 (one analysis, probability 0.2) or €60 (two or more orders, probability 0.8):
   $$\begin{aligned}E(Z_2) &= 0.2 \cdot 10 + 0.8 \cdot 60 \\ &= 50\end{aligned}$$
2. For $n = 3$ the profit is $-10$, 40 or 90 euros (one, two, at least three analyses) with probabilities 0.2; 0.4; 0.4:
   $$\begin{aligned}E(Z_3) &= 0.2 \cdot (-10) + 0.4 \cdot 40 \\ &\quad + 0.4 \cdot 90 \\ &= 50\end{aligned}$$
3. The expected values are equal, so the risk decides:
   $$\begin{aligned}D(Z_2) &= 0.2 \cdot 100 + 0.8 \cdot 3600 \\ &\quad - 50^2 = 400\end{aligned}$$
4. For three batches
   $$\begin{aligned}D(Z_3) &= 0.2 \cdot 100 + 0.4 \cdot 1600 \\ &\quad + 0.4 \cdot 8100 - 50^2 \\ &= 1400\end{aligned}$$
5. Answer: both options bring in €50 on average. The standard deviation is €20 for two batches and about €37.4 for three, so a cautious laboratory prepares two.

### Example 3: two investments (exam level)

An investor is choosing between two funds. Their annual returns $X$ and $Y$ (in %) have the joint distribution:

| | $Y=0$ | $Y=2$ | $Y=4$ |
|---|---|---|---|
| $X=1$ | 0,1 | 0,1 | 0,3 |
| $X=3$ | 0,2 | 0,2 | 0,1 |

Calculate the covariance and the correlation coefficient. What fraction $w$ of the money should be invested in $X$ (the rest in $Y$) for the variance of the return to be smallest?

**Podatki:** table of probabilities $P(X = x, Y = y)$; return $Z = wX + (1-w)Y$, $0 \le w \le 1$
**Iščemo:** $K(X,Y)$, $\rho(X,Y)$ and the $w$ with the smallest $D(Z)$

:::formula
$K(X,Y) = E(XY) - E(X)E(Y)$

$D(Z) = w^2 D(X) + (1-w)^2 D(Y) + 2w(1-w)K(X,Y)$
:::

**Rešitev:**

1. The marginal distributions are the sums of the rows and columns: $X$ is 1 or 3 with probabilities 0.5 and 0.5; $Y$ is 0, 2, 4 with probabilities 0.3; 0.3; 0.4.
2. For $X$ we obtain
   $$E(X) = 0.5 \cdot 1 + 0.5 \cdot 3 = 2$$
   $$\begin{aligned}D(X) &= 0.5 \cdot 1 + 0.5 \cdot 9 - 2^2 \\ &= 1\end{aligned}$$
3. For $Y$ we obtain
   $$E(Y) = 0.3 \cdot 2 + 0.4 \cdot 4 = 2.2$$
   $$\begin{aligned}D(Y) &= 0.3 \cdot 4 + 0.4 \cdot 16 \\ &\quad - 2.2^2 = 2.76\end{aligned}$$
4. The product requires the joint table (the cells with $Y = 0$ contribute 0):
   $$\begin{aligned}E(XY) &= 0.1 \cdot 2 + 0.3 \cdot 4 \\ &\quad + 0.2 \cdot 6 + 0.1 \cdot 12 \\ &= 3.8\end{aligned}$$
5. $K(X,Y) = 3.8 - 2 \cdot 2.2 = -0.6$ and $\rho = \frac{-0.6}{\sqrt{1 \cdot 2.76}} \approx -0.36$.
6. We substitute into the variance and arrange by powers of $w$:
   $$D(Z) = 4.96w^2 - 6.72w + 2.76$$
7. The derivative $9.92w - 6.72$ is zero at $w = \frac{6.72}{9.92} \approx 0.677$. The leading coefficient is positive, so this is a minimum.
8. Answer: about 67.7% of the money should be invested in $X$. The variance is then about 0.48, less than for either investment on its own (1 and 2.76).

### Example 4: your turn

A water reservoir holds 900 m³. At the start of the dry season it is filled to a fraction $X$ that has the density $f(x) = 2x$ on $[0, 1]$ (0 elsewhere). A reserve of 400 m³ has to be kept for firefighting, so $Z = 900X - 400$ cubic metres are available for irrigation; a negative value means a shortage. Calculate $E(Z)$ and $\sigma(Z)$.

**Podatki:** $f(x) = 2x$ for $0 \le x \le 1$; $Z = 900X - 400$ (in m³)
**Iščemo:** $E(Z)$ and $\sigma(Z)$

:::formula
$E(X^m) = \int_0^1 x^m f(x)\,dx$

$D(X) = E(X^2) - \big(E(X)\big)^2$
:::

**Rešitev:**

1. $E(X) = \int_0^1 2x^2\,dx = \frac{2}{3}$, because we weight the value $x$ by the density.
2. $E(X^2) = \int_0^1 2x^3\,dx = \frac{1}{2}$.
3. Calculate $D(X)$, then convert both to volume:

:::premisli
What are $E(Z)$ and $\sigma(Z)$?
---
$D(X) = \frac{1}{2} - \left(\frac{2}{3}\right)^2 = \frac{1}{18}$.

$E(Z) = 900 \cdot \frac{2}{3} - 400 = 200$ and $D(Z) = 900^2 \cdot \frac{1}{18} = 45000$.

We expect 200 m³ of water for irrigation, and the standard deviation is $\sqrt{45000} \approx 212.1$ m³. A shortage is not rare: it occurs when $X < \frac{4}{9}$, that is, with probability $\left(\frac{4}{9}\right)^2 \approx 0.20$.
:::

## Pogoste napake

- **Adding standard deviations.** For independent $X$ and $Y$ with standard deviations 3 and 4, some people write 7 for the standard deviation of the sum, because expected values add up. It is the variances that add up: $9 + 16 = 25$, so the standard deviation is 5.
- **The variance of a difference as a difference.** The minus in front of $Y$ is squared, so for independent variables $D(X-Y) = D(X) + D(Y)$.
- **The factor without the square.** The conclusion “amounts twice as large, variance twice as large” overlooks the fact that variance measures squares. Correctly, $D(2X) = 4D(X)$.
- **From covariance 0 to independence.** Covariance detects only linear association. For $Y = X^2$ from the explanation it is 0, but the variables are dependent.
- **The forgotten two.** In $D(X+Y)$ the cross term appears twice, as in the square of a binomial.

## Povzetek

- The **expected value** is the centre of mass of the distribution: $E(X) = \sum x_k P(X = x_k)$ or $\int x f(x)\,dx$.
- **Linearity** also holds for dependent variables:
$$\begin{aligned}&E(aX+bY+c) \\ &\quad = a\,E(X) + b\,E(Y) + c\end{aligned}$$
- The **variance** measures the spread, and $\sigma = \sqrt{D}$ has the unit of the variable:
$$D(X) = E(X^2) - \big(E(X)\big)^2$$
- **Shift and factor:** $D(aX+b) = a^2 D(X)$.
- The **covariance** measures how variables fluctuate together:
$$K(X,Y) = E(XY) - E(X)E(Y)$$
- The **variance of a sum** contains the covariance:
$$\begin{aligned}D(X+Y) ={} & D(X) + D(Y) \\ & + 2K(X,Y)\end{aligned}$$
- **Independence** gives covariance 0; the converse does not hold.

## Za izpit

You must be able to state:

- the definitions of $E(X)$, $D(X)$, $K(X,Y)$ and $\rho(X,Y)$ with the conditions for their existence;
- the linearity theorem and its proof, with the remark that independence is not required;
- the derivation of $D(X) = E(X^2) - (E(X))^2$ and $D(aX+b) = a^2D(X)$;
- the theorem on the variance of a sum, with its proof;
- why independent variables are uncorrelated, and a counterexample to the converse.

### Exercise 1

A warehouse has 10 personal gas detectors, 3 of which are faulty. A safety engineer randomly chooses 4 detectors **without replacement**. Let $X$ be the number of faulty ones among those chosen. Inspecting all four together costs €10, and repairing each faulty one a further €30. Using indicators, calculate $E(X)$ and $D(X)$, and the expected value and standard deviation of the cost. Compare the variance with that for choosing with replacement.

**Rešitev:**

1. Let $I_i = 1$ if the $i$th detector chosen is faulty. Every position has the same chance: $E(I_i) = 0.3$. Therefore $E(X) = 4 \cdot 0.3 = 1.2$, even though the indicators are dependent.
2. $D(I_i) = 0.3 \cdot 0.7 = 0.21$.
3. For $i \ne j$ we have $E(I_iI_j) = \frac{3}{10} \cdot \frac{2}{9} = \frac{1}{15}$, so $K(I_i, I_j) = \frac{1}{15} - \frac{9}{100} = -\frac{7}{300}$.
4. As with the sum of two variables, we add to the variances the covariance of each pair, counted twice: as $(i, j)$ and as $(j, i)$. There are $4 \cdot 3 = 12$ such ordered pairs, so
   $$\begin{aligned}D(X) &= 4 \cdot 0.21 + 12 \cdot \left(-\frac{7}{300}\right) \\ &= 0.56\end{aligned}$$
5. The cost is $S = 30X + 10$: $E(S) = 30 \cdot 1.2 + 10 = 46$ and $\sigma(S) = 30 \cdot \sqrt{0.56} \approx 22.4$.
6. With replacement, $X$ is binomial and $D(X) = 4 \cdot 0.3 \cdot 0.7 = 0.84$. Without replacement the variance is smaller, because each faulty detector found reduces the chance for the next one.
7. Answer: the expected cost is €46, the standard deviation about €22.4.

### Exercise 2

State precisely and prove the theorem on the variance of the sum of two random variables. Then judge this conclusion: at the output of an amplifier, an engineer measures that the variance of the sum of two noise voltages equals $D(X+Y) = D(X) + D(Y)$, and writes that the noises $X$ and $Y$ are therefore independent.

**Rešitev:**

1. Theorem: if $E(X^2)$ and $E(Y^2)$ exist, then
   $$\begin{aligned}D(X+Y) ={} & D(X) + D(Y) \\ & + 2K(X,Y)\end{aligned}$$
2. Proof: let $U = X - E(X)$ and $V = Y - E(Y)$. By linearity $X + Y - E(X+Y) = U + V$.
3. Therefore
   $$\begin{aligned}D(X+Y) &= E((U+V)^2) \\ &= E(U^2) + 2E(UV) \\ &\quad + E(V^2)\end{aligned}$$
   By the definitions these are $D(X)$, $2K(X,Y)$ and $D(Y)$.
4. The equality $D(X+Y) = D(X) + D(Y)$ means exactly that $K(X,Y) = 0$, that is, that the variables are uncorrelated.
5. The conclusion is wrong: independence does not follow. Counterexample: $X \in \{-1, 0, 1\}$ with probabilities $\frac{1}{3}$ and $Y = X^2$. The covariance is 0, but $P(X = 0, Y = 0) = \frac{1}{3}$, whereas the product $P(X=0)P(Y=0)$ is $\frac{1}{9}$.

### Exercise 3

The time to failure of a server power supply has density $f(x) = \lambda e^{-\lambda x}$ for $x \ge 0$, $\lambda > 0$. Derive the expected value and the variance. The manufacturer quotes an expected time to failure of 50 000 hours: what is the standard deviation, and what fraction of the power supplies survive this time?

**Rešitev:**

1. By parts ($u = x$, $dv = \lambda e^{-\lambda x}dx$, $v = -e^{-\lambda x}$): $E(X) = \left[-x e^{-\lambda x}\right]_0^\infty + \int_0^\infty e^{-\lambda x}dx$.
2. The first term is 0, because the exponential function dominates $x$. What remains is $E(X) = \frac{1}{\lambda}$.
3. By parts again:
   $$\begin{aligned}E(X^2) &= 2\int_0^\infty x e^{-\lambda x}dx \\ &= \frac{2}{\lambda} \cdot E(X) = \frac{2}{\lambda^2}\end{aligned}$$
4. $D(X) = \frac{2}{\lambda^2} - \frac{1}{\lambda^2} = \frac{1}{\lambda^2}$. The standard deviation equals the expected value, so 50 000 hours.
5. The fraction that survives is $P(X > \frac{1}{\lambda}) = e^{-1} \approx 0.368$. So the expected time is not a guaranteed lifetime: only just over a third of the power supplies reach it.

## Drugače: Korak za korakom s številkami

Let us calculate all three quantities for the power plants. The deviations from the means 6 and 5 are $u$ and $v$:

| Day | $u$ | $v$ | $u \cdot v$ |
|---|---|---|---|
| 1 | 2 | −2 | −4 |
| 2 | −4 | 2 | −8 |
| 3 | 0 | 1 | 0 |
| 4 | −2 | 1 | −2 |
| 5 | 4 | −2 | −8 |

1. Variance of solar: $\frac{4 + 16 + 0 + 4 + 16}{5} = 8$.
2. Variance of wind: $\frac{4 + 4 + 1 + 1 + 4}{5} = 2.8$.
3. Covariance: $\frac{-4 - 8 + 0 - 2 - 8}{5} = -4.4$.
4. Prediction for the sum: $8 + 2.8 + 2 \cdot (-4.4) = 2$.
5. Directly: the sums 11, 9, 12, 10, 13 have deviations $0$, $-2$, $1$, $-1$, $2$ and variance $\frac{0 + 4 + 1 + 1 + 4}{5} = 2$. It agrees.
6. Correlation coefficient: $\frac{-4.4}{\sqrt{8 \cdot 2.8}} \approx -0.93$, so a strong inverse association.

## Drugače: Uporaba v stroki

- **Biology and microbiology.** For randomly distributed individuals, the number per sampling plot is Poisson, so the mean and the variance are equal. If the variance is considerably greater than the mean, the individuals are not distributed randomly and uniformly; they often live in clusters.
- **Electronics.** The power of noise with expected value 0 is proportional to the variance of the voltage. For independent noise sources we therefore add the powers, not the voltages.
- **Finance.** The standard deviation of the return is a measure of risk. Diversifying investments helps most when the covariances are small or negative.
- **Water management.** The high waters of two tributaries after the same rainfall have a positive covariance. Anyone who treats them as independent underestimates the fluctuation of the flow below the confluence.

## Drugače: Bolj natančno

**Why $|\rho| \le 1$.** Let $D(Y) > 0$. For every number $t$ we have $D(X + tY) \ge 0$, so $D(X) + 2t\,K(X,Y) + t^2D(Y) \ge 0$. A quadratic function of the variable $t$ that is nowhere negative does not have a positive discriminant: $4K(X,Y)^2 - 4D(X)D(Y) \le 0$. Hence $|K(X,Y)| \le \sigma(X)\sigma(Y)$. Equality occurs if and only if $X + tY$ is constant with probability 1 for some $t$, that is, for a linear relation.

**More terms.** For arbitrary $X_1, \dots, X_n$ with a variance we have

$$D\Big(\sum_i X_i\Big) = \sum_i D(X_i) + 2\sum_{i<j} K(X_i, X_j)$$

So for the variances to add up it is enough for the variables to be pairwise uncorrelated.

**When the expected value does not exist.** The Cauchy density $\frac{1}{\pi(1+x^2)}$ is symmetric about 0, but the integral $\int |x| f(x)\,dx$ diverges. So $E(X)$ does not exist; symmetry alone is not enough.

## Preveri se

? From the bar chart, read off the distribution of the daily number $X$ of security incidents in a network and calculate $E(X)$. Give the result to one decimal place.
:::risba stolpci
opis: Bars of the probabilities for the number of incidents: 0 incidents 0.2; 1 incident 0.3; 2 incidents 0.4; 3 incidents 0.1.
stolpec: 0 | 0,2
stolpec: 1 | 0,3
stolpec: 2 | 0,4
stolpec: 3 | 0,1
os: probability
korak: 0,1
:::
= 1.4 | 0.01
~ 1.5 | This is the ordinary average of the values 0, 1, 2, 3. You have to weight each value by its probability.
~ 2 | This is the most probable value (the highest bar), not the centre of mass of the distribution.
~ 2.8 | This is $E(X^2)$: you squared the values.
> $E(X) = 0.3 \cdot 1 + 0.4 \cdot 2 + 0.1 \cdot 3 = 1.4$.

? The daily amounts of data transferred on a server are independent, each with a standard deviation of 12 GB. Estimate the standard deviation of the total amount in 100 days (in GB).
= 120 | 5
~ 1200 | You added the standard deviations. For independent variables it is the variances that add up.
~ 14400 | This is the variance of the sum in GB². For the standard deviation, take its square root.
~ 12 | The sum of 100 days fluctuates more than a single day.
> The variance of the sum is $100 \cdot 12^2 = 14400$, and its square root is 120 GB.

? Why may we add the expected energies of the solar and wind power plants, even though they are dependent?
- Because dependent variables are always uncorrelated.
~ Not true: for the power plants the covariance is $-4.4$. Besides, the variables need not be uncorrelated for this rule.
+ Because summing over the joint table gives the marginal distributions, regardless of dependence.
- Because deviations cancel out on average only when the covariance is negative.
~ Deviations from the expected value always have mean 0. The sign of the covariance affects the variance of the sum, not its expected value.
> In the proof of linearity we sum $p_{ij}$ over one index and obtain the marginal probability. We did not use independence anywhere.

? We know that $D(X) = 4$, $D(Y) = 9$ and $D(X+Y) = 7$. What is the covariance $K(X,Y)$?
= -3
~ -6 | This is $2K(X,Y)$. The cross term has a factor of 2, so divide by 2 as well.
~ 3 | The sign: the sum fluctuates less than $4 + 9 = 13$, so the covariance is negative.
~ 0 | The covariance would be 0 only if the variance of the sum were 13.
> $7 = 4 + 9 + 2K(X,Y)$, so $K(X,Y) = -3$.

? In a laboratory, a single measurement of mass has a variance of 4 mg². We denote two independent measurements of the same mass by $M_1$ and $M_2$. Arrange the quantities from the smallest to the largest variance.
1. the mean $\frac{1}{2}(M_1 + M_2)$
2. a single measurement $M_1$
3. the sum $M_1 + M_2$
4. the double $2M_1$
> The variances are 2, 4, 8 and 16 mg². The sum of two independent measurements is not the same as double a single one: in the double, the same error is doubled; in the sum, the errors partly cancel.

:::simboli
X, Y | random variables | | | the meaning and unit are given in each example
Z | return on the mixed investment | Z = wX + (1-w)Y | | in Example 4, water for irrigation
Z_n | profit with $n$ batches prepared | Z_n = 50\min(X,n) - 20n | €
E | expected value | E(X) = \sum_k x_k P(X = x_k) | | unit of the variable
D | variance | D(X) = E(X^2) - (E(X))^2 | | square of the unit of the variable
\sigma | standard deviation | \sigma(X) = \sqrt{D(X)} | | unit of the variable
\mu | expected value, short notation | \mu = E(X) | 
K | covariance | K(X,Y) = E(XY) - E(X)E(Y) | | product of the units of the two variables
S | cost | S = 200X + 50 | € | in Exercise 1, $S = 30X + 10$
I_i | indicator of success in the $i$th trial | E(I_i) = p | – | 1 for success, otherwise 0
p | probability of success in one trial | | –
M_1, M_2 | independent measurements of the same mass | | mg
U, V | deviations of the variables $X$ and $Y$ | U = X - E(X) | | likewise $V = Y - E(Y)$
\lambda | parameter of the exponential or Poisson distribution | | 
e | base of natural logarithms | | –
\rho | correlation coefficient | \rho = \frac{K(X,Y)}{\sigma(X)\sigma(Y)} | – | between $-1$ and $1$
P | probability | | –
f | probability density | | 
g | function of a random variable | | 
x_k | possible value of the variable | | 
x | value of the variable $X$ | | 
X_i, X_j | variables in a sum of several terms | | 
a, b, c, d | arbitrary numbers (factors and shifts) | | 
n | number of batches prepared or number of trials | | –
m | power in $E(X^m)$ | | –
t | arbitrary number in the proof that $\lvert \rho \rvert \le 1$ | | 
w | fraction of the money in the first investment | | – | between 0 and 1
k, i, j | summation indices | | –
:::

<<RACUN
vrednost: 0.3*1+0.15*4+0.05*9 | 1.35
vrednost: 0.1*2+0.3*4+0.2*6+0.1*12 | 3.8
vrednost: 0.5*1+0.5*9-2^2 | 1
vrednost: 0.3*1+0.15*2+0.05*3 | 0.75
vrednost: 0.3+0.15*4+0.05*9-0.75^2 | 0.7875
vrednost: 200*0.75+50 | 200
vrednost: sqrt(200^2*0.7875) | 177.5
vrednost: 0.2*10+0.8*60 | 50
vrednost: 0.2*(-10)+0.4*40+0.4*90 | 50
vrednost: 0.2*100+0.8*3600-50^2 | 400
vrednost: 0.2*100+0.4*1600+0.4*8100-50^2 | 1400
vrednost: sqrt(1400) | 37.4
vrednost: 0.3*4+0.4*16-2.2^2 | 2.76
vrednost: 0.1*2+0.3*4+0.2*6+0.1*12-2*2.2 | -0.6
vrednost: -0.6/sqrt(2.76) | -0.36
enako: w^2+2.76*(1-w)^2-1.2*w*(1-w) | 4.96*w^2-6.72*w+2.76
odvod: 4.96*w^2-6.72*w+2.76 | w | 9.92*w-6.72
vrednost: 6.72/9.92 | 0.677
vrednost: 2.76-6.72^2/(4*4.96) | 0.48
integral: 2*x^2 | x | 0 | 1 | 2/3
integral: 2*x^3 | x | 0 | 1 | 1/2
enako: 1/2-(2/3)^2 | 1/18
vrednost: 900*2/3-400 | 200
vrednost: sqrt(900^2/18) | 212.1
vrednost: (4/9)^2 | 0.20
vrednost: 4*0.21+12*(3/10*2/9-0.09) | 0.56
vrednost: 30*1.2+10 | 46
vrednost: 30*sqrt(0.56) | 22.4
vrednost: exp(-1) | 0.368
vrednost: (4+16+0+4+16)/5 | 8
vrednost: (4+4+1+1+4)/5 | 2.8
vrednost: (-4-8+0-2-8)/5 | -4.4
vrednost: 8+2.8-2*4.4 | 2
vrednost: -4.4/sqrt(8*2.8) | -0.93
vrednost: 0.3*1+0.4*2+0.1*3 | 1.4
vrednost: sqrt(100*12^2) | 120
resi: 4+9+2*k=7 | k | -3
>>
