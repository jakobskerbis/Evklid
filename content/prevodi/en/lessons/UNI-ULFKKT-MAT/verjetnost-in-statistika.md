---
izvirnik: 0ba44522ec10
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

No measurement is perfectly exact. If you weigh the same sample five times, you get five slightly different values. If you plant ten seeds, the same number does not always germinate. Two laboratory measurements differ because many tiny, uncontrolled causes affect the result. Such phenomena are called **random**, and the tools for describing them are **probability theory** and **statistics**.

Probability theory starts from a known model and predicts how frequent the individual outcomes will be. Statistics goes in the opposite direction: from measured data (a **sample**) it draws conclusions about the properties of the whole **population** and tells us how reliable those conclusions are.

We will get to know:

- random variables and their **distributions** (binomial, Poisson, normal),
- the **mean**, **variance** and **standard deviation** of a sample,
- **linear regression**: how to draw the best line through measurements and how well it fits them.

You need this knowledge in every laboratory class, for calibration curves, in biology experiments and in quality control.

## Razlaga

**1. Events and probability.** An **experiment** is a procedure with an uncertain outcome (rolling a die, the germination of a seed, a measurement). The set of all outcomes is denoted by $\Omega$, and an **event** is a subset of $\Omega$. *Definition.* **Probability** is a map that assigns to each event $A$ a number $P(A) \in [0, 1]$ such that $P(\Omega) = 1$ and $P(A \cup B) = P(A) + P(B)$ whenever $A$ and $B$ are **mutually exclusive** ($A \cap B = \emptyset$); the same holds for countably many pairwise mutually exclusive events. It follows that $P(\bar A) = 1 - P(A)$ for the complementary event (since $A$ and $\bar A$ are mutually exclusive and $A \cup \bar A = \Omega$), and for any two events

$$P(A \cup B) = P(A) + P(B) - P(A \cap B).$$

*Proof:* $A \cup B$ is the union of the mutually exclusive events $A$ and $B \setminus A$, and the event $B$ is the union of the mutually exclusive $A \cap B$ and $B \setminus A$; hence $P(A \cup B) = P(A) + P(B \setminus A) = P(A) + P(B) - P(A \cap B)$.

When the outcomes are equally likely, the **classical** probability is $P(A) = \frac{\text{number of favourable outcomes}}{\text{number of all outcomes}}$. If $P(B) > 0$, the **conditional probability** is $P(A \mid B) = \frac{P(A \cap B)}{P(B)}$. Two events are **independent** if $P(A \cap B) = P(A)\,P(B)$; when $P(B) > 0$, this is the same as $P(A \mid B) = P(A)$.

**2. Random variable.** A **random variable** $X$ assigns a number to each outcome: the number of germinated seeds, the mass of a tablet, the number of decays in one second. It is **discrete** if it takes only finitely or countably many values $x_1, x_2, \dots$ with probabilities $p_i = P(X = x_i)$, $\sum p_i = 1$. It is **continuous** if it is described by a **density** $f(x) \ge 0$ with $\int_{-\infty}^{\infty} f(x)\,dx = 1$; then $P(a \le X \le b) = \int_a^b f(x)\,dx$.

**3. Expected value and variance.** The **expected value** is the theoretical mean:

$$E(X) = \sum_i x_i\, p_i \quad\text{or}\quad E(X) = \int_{-\infty}^{\infty} x f(x)\, dx.$$

It is also denoted by $\mu$. The **variance** measures the spread around $\mu$, and the **standard deviation** is its square root:

$$D(X) = \sigma^2 = E\big((X - \mu)^2\big) = E(X^2) - \mu^2, \qquad \sigma = \sqrt{D(X)}.$$

The standard deviation has the same unit as $X$, so it is easier to interpret. The expected value is linear, $E(aX + b) = aE(X) + b$, so $E\big((X - \mu)^2\big) = E(X^2) - 2\mu E(X) + \mu^2 = E(X^2) - \mu^2$. In a similar way we get $D(aX + b) = a^2 D(X)$; for **independent** $X$ and $Y$ we also have $D(X + Y) = D(X) + D(Y)$.

:::premisli
A temperature has standard deviation $\sigma = 2\,^\circ\mathrm{C}$. What is $\sigma$ if you write the same values in kelvins ($T = t + 273.15$), and what is it in degrees Fahrenheit ($t_F = 1.8\,t + 32$)?
---
From $D(aX + b) = a^2 D(X)$ it follows that $\sigma(aX + b) = |a|\,\sigma$. The shift $b$ does not change the spread: in kelvins $\sigma = 2\,\mathrm{K}$. The factor $1.8$ stretches it: $\sigma = 3.6\,^\circ\mathrm{F}$.
:::

**4. Important distributions.**

- **Binomial distribution** $B(n, p)$: an experiment with two outcomes (success with probability $p$) is repeated $n$ times independently, and $X$ is the number of successes.
$$P(X = k) = \binom{n}{k} p^k (1 - p)^{n - k}, \qquad E(X) = np, \qquad \sigma^2 = np(1 - p).$$
Because of independence, every sequence of outcomes with $k$ successes has probability $p^k(1 - p)^{n - k}$, and there are $\binom{n}{k}$ such sequences (we choose the positions of the successes).
- **Poisson distribution** with parameter $\lambda > 0$: the number of rare events in a given time or space (nuclear decays, mutations, calls to a switchboard).
$$P(X = k) = \frac{\lambda^k e^{-\lambda}}{k!}, \quad k = 0, 1, 2, \dots, \qquad E(X) = \sigma^2 = \lambda.$$
Indeed: $E(X) = \sum_{k \ge 1} k\,\frac{\lambda^k e^{-\lambda}}{k!} = \lambda \sum_{k \ge 1} \frac{\lambda^{k-1} e^{-\lambda}}{(k - 1)!} = \lambda$, because the last sum is the sum of all the probabilities.
- **Normal (Gaussian) distribution** $N(\mu, \sigma)$ with density
$$f(x) = \frac{1}{\sigma\sqrt{2\pi}}\, e^{-\frac{(x - \mu)^2}{2\sigma^2}}.$$
The graph is a bell-shaped curve, symmetric about $\mu$. By **standardisation** $Z = \frac{X - \mu}{\sigma}$ we obtain the standard normal distribution $N(0, 1)$, whose distribution function $\Phi(z) = P(Z \le z)$ is tabulated. By the rules from section 3, $E(Z) = 0$ and $D(Z) = 1$. Since $X \le b$ if and only if $Z \le \frac{b - \mu}{\sigma}$, we have $P(a \le X \le b) = \Phi\big(\frac{b - \mu}{\sigma}\big) - \Phi\big(\frac{a - \mu}{\sigma}\big)$ and, by the symmetry of the bell, $\Phi(-z) = 1 - \Phi(z)$. The **68–95–99.7 rule** holds: the interval $\mu \pm \sigma$ contains approximately $68\,\%$ of the values, $\mu \pm 2\sigma$ approximately $95\,\%$ and $\mu \pm 3\sigma$ approximately $99.7\,\%$.

The normal distribution is so important because of the **central limit theorem**. Let $X_1, \dots, X_n$ be independent and identically distributed with $E(X_i) = \mu$ and finite variance $D(X_i) = \sigma^2$, and let their mean be $\bar X = \frac{1}{n}\sum X_i$. Then for every $z$ we have $P\Big(\frac{\bar X - \mu}{\sigma/\sqrt n} \le z\Big) \to \Phi(z)$ as $n \to \infty$. The sum (and the mean) of many independent random influences is therefore approximately normally distributed, whatever the distribution of the individual influences. That is why measurements are often normally scattered around the true value.

**5. Sample and descriptive statistics.** From the population we choose a **sample** $x_1, x_2, \dots, x_n$. We do not know the population values $\mu$ and $\sigma$, so we estimate them with sample quantities:

$$\bar x = \frac{1}{n}\sum_{i=1}^n x_i, \qquad s^2 = \frac{1}{n - 1}\sum_{i=1}^n (x_i - \bar x)^2, \qquad s = \sqrt{s^2}.$$

$\bar x$ is the **sample mean** and $s$ the **sample standard deviation**. We divide by $n - 1$, not by $n$, because the deviations are measured from $\bar x$, which is itself calculated from the same data: the sum of the deviations is always $0$, so there are only $n - 1$ independent deviations (**degrees of freedom**). Division by $n - 1$ gives an **unbiased** estimate of $\sigma^2$: the mean of $s^2$ over all possible samples is exactly $\sigma^2$.

The precision of the mean is described by the **standard error of the mean** $s_{\bar x} = \frac{s}{\sqrt n}$: the more measurements we make, the more reliable the mean. Justification: for independent measurements $X_i$ with variance $\sigma^2$ we have $D(\bar X) = \frac{1}{n^2}\sum D(X_i) = \frac{\sigma^2}{n}$. The centre of the data can also be described by the **median** (the middle value of the ordered data), which is less sensitive to outliers, and the spread also by the **range** $x_{\max} - x_{\min}$.

**6. Linear regression.** We measure pairs $(x_i, y_i)$, for example concentration and absorbance. If the points lie approximately on a line, we look for the line $y = kx + n$ for which the sum of the squares of the vertical deviations is smallest (the **method of least squares**):

$$F(k, n) = \sum_{i=1}^n (y_i - kx_i - n)^2 \to \min.$$

At the minimum both partial derivatives are zero. The equation $F_n = -2\sum (y_i - kx_i - n) = 0$ gives $\bar y = k\bar x + n$, and the equation $F_k = -2\sum x_i(y_i - kx_i - n) = 0$, after substituting $n = \bar y - k\bar x$, gives the gradient as well:

$$k = \frac{\sum (x_i - \bar x)(y_i - \bar y)}{\sum (x_i - \bar x)^2} = \frac{n\sum x_i y_i - \sum x_i \sum y_i}{n\sum x_i^2 - \left(\sum x_i\right)^2}, \qquad n = \bar y - k\bar x.$$

The line always passes through the **centroid** of the data $(\bar x, \bar y)$. (Careful: here the letter $n$ means the y-intercept of the line, but in the sums it means the number of measurements. Tables often write $y = a + bx$.)

How well the line describes the data is given by **Pearson's correlation coefficient**

$$r = \frac{\sum (x_i - \bar x)(y_i - \bar y)}{\sqrt{\sum (x_i - \bar x)^2 \sum (y_i - \bar y)^2}}, \qquad -1 \le r \le 1.$$

The inequality $|r| \le 1$ is the Cauchy-Schwarz inequality $|\vec u \cdot \vec v| \le |\vec u|\,|\vec v|$ for the vectors of deviations $(x_i - \bar x)$ and $(y_i - \bar y)$. When $r = \pm 1$, all points lie on the line; when $r \approx 0$, there is no linear relationship. The sign of $r$ is the same as the sign of the gradient. The square $r^2$ (the **coefficient of determination**) tells us what proportion of the spread of $y$ is explained by the line. Correlation does not mean causation: two quantities can increase together because both are caused by a third.

:::premisli
We multiply all the $y_i$ by $1000$ (e.g. we change the unit). How do the gradient $k$ and the correlation coefficient $r$ change?
---
In the formula for $k$ only the numerator is multiplied by $1000$, so the gradient is $1000$ times larger. For $r$ both the numerator and the denominator are multiplied by $1000$ (through $\sqrt{\sum (y_i - \bar y)^2}$), so $r$ does not change: it has no unit and measures only how closely the points lie to the line.
:::

## Rešeni primeri

### Example 1 (easier)

A student weighed the same tablet five times and obtained $4.8\,\mathrm{g}$; $5.1\,\mathrm{g}$; $5.0\,\mathrm{g}$; $4.9\,\mathrm{g}$ and $5.2\,\mathrm{g}$. Calculate the mean, the sample standard deviation and the standard error of the mean.

**Podatki:** $n = 5$; $x_1 = 4.8\,\mathrm{g}$, $x_2 = 5.1\,\mathrm{g}$, $x_3 = 5.0\,\mathrm{g}$, $x_4 = 4.9\,\mathrm{g}$, $x_5 = 5.2\,\mathrm{g}$
**Iščemo:** the mean $\bar x$, the standard deviation $s$ and the standard error $s_{\bar x}$

:::formula
$\bar x = \frac{1}{n}\sum x_i$, $s = \sqrt{\frac{1}{n - 1}\sum (x_i - \bar x)^2}$, $s_{\bar x} = \frac{s}{\sqrt n}$
:::

**Rešitev:**

1. Sum: $4.8 + 5.1 + 5.0 + 4.9 + 5.2 = 25.0\,\mathrm{g}$, mean $\bar x = \frac{25.0\,\mathrm{g}}{5} = 5.00\,\mathrm{g}$.
2. Deviations from the mean: $-0.2$; $0.1$; $0$; $-0.1$; $0.2$ (in grams). Their sum is $0$, which is a check.
3. Squares of the deviations: $0.04 + 0.01 + 0 + 0.01 + 0.04 = 0.10\,\mathrm{g^2}$.
4. Variance: $s^2 = \frac{0.10\,\mathrm{g^2}}{5 - 1} = 0.025\,\mathrm{g^2}$, standard deviation $s = \sqrt{0.025}\,\mathrm{g} = 0.158\,\mathrm{g}$.
5. Standard error: $s_{\bar x} = \frac{0.158\,\mathrm{g}}{\sqrt 5} = 0.071\,\mathrm{g}$.
6. Answer: the mean mass is $5.00\,\mathrm{g}$, the standard deviation of a single measurement $0.16\,\mathrm{g}$ and the standard error of the mean $0.07\,\mathrm{g}$; we write the result as $(5.00 \pm 0.07)\,\mathrm{g}$.

### Example 2

The probability that a seed germinates is $0.8$, and the seeds germinate independently. We plant $10$ seeds. What is the probability that exactly $8$ germinate, and what is the probability that at least $9$ germinate? How many seeds germinate on average, and what is the standard deviation?

**Podatki:** $n = 10$ seeds, probability of germination $p = 0.8$, independence
**Iščemo:** $P(X = 8)$, $P(X \ge 9)$, the expected value $E(X)$ and the standard deviation $\sigma$

:::formula
$X \sim B(n, p)$: $P(X = k) = \binom{n}{k} p^k (1 - p)^{n - k}$, $E(X) = np$, $\sigma = \sqrt{np(1 - p)}$
:::

**Rešitev:**

1. The number of germinated seeds has a binomial distribution, $X \sim B(10,\ 0.8)$.
2. $P(X = 8) = \binom{10}{8} \cdot 0.8^8 \cdot 0.2^2 = 45 \cdot 0.16777 \cdot 0.04 = 0.302$.
3. $P(X = 9) = \binom{10}{9} \cdot 0.8^9 \cdot 0.2 = 10 \cdot 0.13422 \cdot 0.2 = 0.268$.
4. $P(X = 10) = 0.8^{10} = 0.107$.
5. $P(X \ge 9) = 0.2684 + 0.1074 = 0.3758 \approx 0.376$.
6. $E(X) = 10 \cdot 0.8 = 8$ seeds, $\sigma = \sqrt{10 \cdot 0.8 \cdot 0.2} = \sqrt{1.6} = 1.26$ seeds.
7. Answer: exactly $8$ seeds germinate with probability $0.302$, at least $9$ with probability $0.376$; on average $8$ seeds germinate, with a standard deviation of $1.26$.

### Example 3 (harder)

For a calibration line we measured the absorbance $A$ of solutions with mass concentrations $\gamma = 0$, $1$, $2$, $3$ and $4\,\mathrm{mg/L}$ and obtained $A = 0.02$; $0.21$; $0.39$; $0.62$; $0.80$. Determine the regression line $A = k\gamma + n$, the correlation coefficient and the proportion of the spread of the absorbances that is explained by the line. We diluted an unknown sample before the measurement: $2.00\,\mathrm{mL}$ of the sample was made up to $10.0\,\mathrm{mL}$, and the diluted solution had an absorbance of $0.50$. What is the mass concentration in the original sample, and why was the dilution necessary?

**Podatki:** $\gamma_i = 0,\ 1,\ 2,\ 3,\ 4\,\mathrm{mg/L}$, $A_i = 0.02,\ 0.21,\ 0.39,\ 0.62,\ 0.80$, $A_\mathrm{samp} = 0.50$, number of measurements $5$, $V_1 = 2.00\,\mathrm{mL}$, $V_2 = 10.0\,\mathrm{mL}$
**Iščemo:** the gradient $k$, the y-intercept $n$, the correlation coefficient $r$, $r^2$, the concentration of the diluted solution $\gamma_\mathrm{samp}$ and of the original sample $\gamma_0$

:::formula
$k = \frac{\sum (x_i - \bar x)(y_i - \bar y)}{\sum (x_i - \bar x)^2}$, $n = \bar y - k\bar x$, $r = \frac{\sum (x_i - \bar x)(y_i - \bar y)}{\sqrt{\sum (x_i - \bar x)^2 \sum (y_i - \bar y)^2}}$, $\gamma_0 = \gamma_\mathrm{samp} \cdot \frac{V_2}{V_1}$
:::

**Rešitev:**

1. Means: $\bar\gamma = \frac{0 + 1 + 2 + 3 + 4}{5} = 2\,\mathrm{mg/L}$, $\bar A = \frac{2.04}{5} = 0.408$.
2. Deviations $\gamma_i - \bar\gamma$: $-2, -1, 0, 1, 2$; sum of squares $S_{xx} = 4 + 1 + 0 + 1 + 4 = 10$.
3. Deviations $A_i - \bar A$: $-0.388$; $-0.198$; $-0.018$; $0.212$; $0.392$.
4. Mixed sum: $S_{xy} = (-2)(-0.388) + (-1)(-0.198) + 0 + 1 \cdot 0.212 + 2 \cdot 0.392 = 0.776 + 0.198 + 0.212 + 0.784 = 1.970$.
5. Gradient: $k = \frac{1.970}{10} = 0.197\,\mathrm{L/mg}$; y-intercept: $n = 0.408 - 0.197 \cdot 2 = 0.014$.
6. Sum of the squares of the deviations of $A$: $S_{yy} = 0.150544 + 0.039204 + 0.000324 + 0.044944 + 0.153664 = 0.38868$.
7. Correlation coefficient: $r = \frac{1.970}{\sqrt{10 \cdot 0.38868}} = \frac{1.970}{1.9715} = 0.9992$.
8. Unknown sample: $\gamma_\mathrm{samp} = \frac{A_\mathrm{samp} - n}{k} = \frac{0.50 - 0.014}{0.197\,\mathrm{L/mg}} = 2.47\,\mathrm{mg/L}$.
9. Coefficient of determination: $r^2 = \frac{S_{xy}^2}{S_{xx}S_{yy}} = \frac{1.970^2}{10 \cdot 0.38868} = 0.9985$, so the line explains $99.85\,\%$ of the spread of the absorbances.
10. Dilution: the mass of the substance does not change, $\gamma_0 V_1 = \gamma_\mathrm{samp} V_2$, the factor is $\frac{10.0\,\mathrm{mL}}{2.00\,\mathrm{mL}} = 5$, so $\gamma_0 = 5 \cdot 2.467\,\mathrm{mg/L} = 12.3\,\mathrm{mg/L}$.
11. Why dilute: the undiluted sample would have an absorbance of approximately $0.197 \cdot 12.3 + 0.014 = 2.44$, which is far above the largest calibration value $0.80$; there the line no longer holds (and the photometer also measures inaccurately).
12. Answer: the line is $A = 0.197\,\mathrm{L/mg} \cdot \gamma + 0.014$, $r = 0.9992$ and $r^2 = 0.9985$ (very good linearity), the diluted solution contains $2.47\,\mathrm{mg/L}$, and the original sample $12.3\,\mathrm{mg/L}$.

## Pogoste napake

- **Dividing by $n$ instead of by $n - 1$.** For the sample standard deviation we divide by $n - 1$. In Example 1, dividing by $5$ would give $0.141\,\mathrm{g}$ instead of $0.158\,\mathrm{g}$. On a calculator these are the keys $\sigma_{n-1}$ (or $s_x$) and $\sigma_n$.
- **Confusing the standard deviation with the standard error.** $s$ describes the spread of individual measurements, while $s/\sqrt n$ describes the uncertainty of the mean.
- **Binomial distribution without the binomial coefficient.** $P(X = 8) \neq 0.8^8 \cdot 0.2^2$, because eight successes among ten trials can be arranged in $\binom{10}{8} = 45$ ways.
- **“At least” calculated as “exactly”.** $P(X \ge 9) = P(X = 9) + P(X = 10)$. For “at least one” it is quicker to use $1 - P(X = 0)$.
- **The probability of a point for a continuous variable.** For a continuous $X$ we have $P(X = a) = 0$; only the probability of an interval is meaningful.
- **Predicting outside the range of measurements.** A calibration line is valid only between the smallest and the largest calibration concentration; at higher concentrations the relationship is often no longer linear.
- **A large $r$ means causation.** The number of storks and the number of births in regions can be correlated because both increase with the size of the region.

## Povzetek

- Probability: $0 \le P(A) \le 1$, $P(\bar A) = 1 - P(A)$, independence $P(A \cap B) = P(A)P(B)$.
- Expected value $\mu = E(X)$, variance $\sigma^2 = E(X^2) - \mu^2$, standard deviation $\sigma$.
- Binomial $B(n, p)$: $E = np$, $\sigma^2 = np(1 - p)$. Poisson: $E = \sigma^2 = \lambda$. Normal $N(\mu, \sigma)$: standardisation $Z = \frac{X - \mu}{\sigma}$, the $68$–$95$–$99.7$ rule.
- Sample: $\bar x = \frac{1}{n}\sum x_i$, $s = \sqrt{\frac{1}{n - 1}\sum (x_i - \bar x)^2}$, standard error $\frac{s}{\sqrt n}$.
- Linear regression: $k = \frac{S_{xy}}{S_{xx}}$, $n = \bar y - k\bar x$; the line passes through $(\bar x, \bar y)$; the quality of the fit is described by $r$ or $r^2$.

## Za izpit

You should be able to state:

- the definitions of probability, conditional probability and independence, and the derivation of $P(\bar A) = 1 - P(A)$ and $P(A \cup B) = P(A) + P(B) - P(A \cap B)$;
- the definitions of expected value and variance (discrete and continuous), and the derivation of $D(X) = E(X^2) - \mu^2$, $E(aX + b)$ and $D(aX + b)$;
- the binomial, Poisson and normal distributions with their conditions of use, the derivation of $E(X) = np$ and $D(X) = np(1 - p)$, and standardisation;
- the central limit theorem with all its conditions, $D(\bar X) = \frac{\sigma^2}{n}$ and why for $s^2$ we divide by $n - 1$;
- the method of least squares with the derivation of $n = \bar y - k\bar x$ and $k = \frac{S_{xy}}{S_{xx}}$, and the meaning of $r$ and $r^2$.

### Task 1

A machine fills packets; the mass of the contents is normally distributed with standard deviation $\sigma = 4\,\mathrm{g}$, and the mean $\mu$ can be set. The packet is labelled $500\,\mathrm{g}$. (a) To what value of $\mu$ must we set the machine so that only $1\,\%$ of the packets are lighter than $500\,\mathrm{g}$? (b) At this setting an inspector takes $20$ packets at random. What is the probability that at least one of them is underweight? (c) What is the probability that the mean mass of $4$ random packets is less than $505\,\mathrm{g}$? Use $\Phi(2.33) = 0.9901$ and $\Phi(2.16) = 0.9846$.

**Rešitev:**

1. (a) We require $P(X < 500) = \Phi\big(\frac{500 - \mu}{4}\big) = 0.01$. Since $\Phi(-2.33) = 1 - 0.9901 = 0.0099 \approx 0.01$, we must have $\frac{500 - \mu}{4} = -2.33$.
2. Hence $\mu = 500 + 2.33 \cdot 4 = 509.3\,\mathrm{g}$.
3. (b) The packets are independent and each is underweight with probability $p = 0.01$, so the number of underweight packets is $Y \sim B(20,\ 0.01)$.
4. Using the complementary event: $P(Y \ge 1) = 1 - P(Y = 0) = 1 - 0.99^{20} = 1 - 0.818 = 0.182$. (The Poisson approximation with $\lambda = 0.2$ gives $1 - e^{-0.2} = 0.181$.)
5. (c) The sum (and therefore the mean) of independent normal variables is again normal; the mean of $4$ masses has $E(\bar X) = 509.32\,\mathrm{g}$ and $\sigma_{\bar X} = \frac{4\,\mathrm{g}}{\sqrt 4} = 2\,\mathrm{g}$.
6. Standardisation: $z = \frac{505 - 509.32}{2} = -2.16$, so $P(\bar X < 505) = \Phi(-2.16) = 1 - 0.9846 = 0.0154$.
7. Answer: (a) $\mu = 509.3\,\mathrm{g}$; (b) there is at least one underweight packet among $20$ with probability $0.182$; (c) the mean of four is below $505\,\mathrm{g}$ with probability $0.015$, although a single packet is below $505\,\mathrm{g}$ considerably more often.

### Task 2

State precisely the definitions of the expected value and the variance of a discrete random variable. Derive that for $X \sim B(n, p)$ we have $E(X) = np$ and $D(X) = np(1 - p)$.

**Rešitev:**

1. If $X$ takes the values $x_i$ with probabilities $p_i$, then $E(X) = \sum_i x_i p_i$ (if the series converges absolutely) and $D(X) = E\big((X - \mu)^2\big)$ with $\mu = E(X)$.
2. We write $X = X_1 + X_2 + \dots + X_n$, where $X_i = 1$ if the $i$-th trial was successful, and $X_i = 0$ otherwise; the $X_i$ are independent.
3. $E(X_i) = 1 \cdot p + 0 \cdot (1 - p) = p$ and, since $X_i^2 = X_i$, also $E(X_i^2) = p$, so $D(X_i) = E(X_i^2) - E(X_i)^2 = p - p^2 = p(1 - p)$.
4. By the linearity of the expected value, $E(X) = \sum E(X_i) = np$.
5. Since the $X_i$ are independent, the variances add: $D(X) = \sum D(X_i) = np(1 - p)$.
6. Check with Example 2: $B(10,\ 0.8)$ has $E(X) = 8$ and $D(X) = 1.6$, which agrees.

### Task 3

Decide, with justification, whether the following is true: (a) two mutually exclusive events with positive probabilities are independent; (b) if the events $A$ and $B$ are independent, then $A$ and $\bar B$ are also independent.

**Rešitev:**

1. (a) Not true. For mutually exclusive events $P(A \cap B) = P(\emptyset) = 0$, while independence would require $P(A)P(B) = 0$, which is not the case for positive probabilities.
2. Example: rolling a die, $A$ = “a $6$ is rolled”, $B$ = “a $1$ is rolled”: $P(A \cap B) = 0 \neq \frac{1}{6} \cdot \frac{1}{6} = \frac{1}{36}$. Mutually exclusive events are in fact strongly dependent: if $B$ happens, $A$ certainly does not.
3. (b) True. The event $A$ is the union of the mutually exclusive $A \cap B$ and $A \cap \bar B$, so $P(A \cap \bar B) = P(A) - P(A \cap B)$.
4. By the independence of $A$ and $B$: $P(A \cap \bar B) = P(A) - P(A)P(B) = P(A)\big(1 - P(B)\big) = P(A)P(\bar B)$.
5. Answer: (a) is not true, (b) is true.

## Drugače: Na sliki

**Histogram.** If we measure the same quantity many times and sort the measurements into classes, we get a histogram. For many measurements its bars approach the bell-shaped curve of the normal distribution. The peak of the bell is at $\mu$, and the points of inflection of the curve are exactly at $\mu - \sigma$ and $\mu + \sigma$. A larger $\sigma$ means a lower and wider bell; the area under the curve is always $1$.

**The binomial distribution** $B(10,\ 0.8)$ is drawn with bars at $k = 0, 1, \dots, 10$. The tallest bar is at $k = 8$ ($0.302$), and its neighbours are at $k = 7$ ($0.201$) and $k = 9$ ($0.268$). The distribution is skewed to the left because $p$ is not $\frac{1}{2}$.

**Scatter diagram.** In regression we draw the points $(x_i, y_i)$ and the line through them. The vertical segments from the points to the line are the **residuals**; the method of least squares finds the line for which the sum of the squares of the lengths of these segments is smallest. If the residuals show a pattern (for example first positive, then negative, then positive again), the relationship is not linear, even if $r$ is close to $1$.

## Drugače: Uporaba v stroki

**Quality control.** In the production of tablets with a nominal mass, the mass is approximately normally distributed; only about $0.3\,\%$ of the tablets lie outside the band $\mu \pm 3\sigma$. On a **control chart** we plot the means of samples of $n$ tablets with the limits $\mu \pm 3\frac{\sigma}{\sqrt n}$: for $\sigma = 10\,\mathrm{mg}$ and $n = 4$ this is $\mu \pm 15\,\mathrm{mg}$. A point outside the limits triggers an inspection of the machine.

**Counting decays.** A counter detects $3$ decays per second on average. The number of decays has a Poisson distribution with $\lambda = 3$, so the probability that it detects none in a given second is $e^{-3} = 0.050$, and for exactly one decay it is $3e^{-3} = 0.149$. Since $\sigma = \sqrt\lambda$, a measurement with $N$ counts has a relative uncertainty of approximately $\frac{1}{\sqrt N}$: for a precision of $1\,\%$ we must record $10\,000$ counts.

**Limit of detection.** In instrumental analysis we estimate the limit of detection as the concentration that corresponds to three times the standard deviation of the blank signal: $\gamma_\mathrm{LOD} = \frac{3s_\mathrm{blank}}{k}$. With the gradient from Example 3 and $s_\mathrm{blank} = 0.004$ we get $\gamma_\mathrm{LOD} = \frac{3 \cdot 0.004}{0.197\,\mathrm{L/mg}} \approx 0.061\,\mathrm{mg/L}$.

**Genetics.** In the cross $Aa \times Aa$ the probability of the recessive phenotype is $\frac{1}{4}$, and the number of recessive offspring among $20$ is $B(20,\ 0.25)$ with $E = 5$. If we get $12$ or more, the probability of this according to the model is only about $0.0009$, so the Mendelian model is questionable for this gene (perhaps the parents are not both heterozygotes, or there is an error in determining the phenotype).

## Drugače: Korak za korakom s številkami

The mass of tablets is normally distributed with $\mu = 500\,\mathrm{mg}$ and $\sigma = 10\,\mathrm{mg}$. What proportion of the tablets has a mass above $520\,\mathrm{mg}$, and what proportion between $480\,\mathrm{mg}$ and $520\,\mathrm{mg}$?

1. **Standardisation:** $z = \frac{520 - 500}{10} = 2$ and $z = \frac{480 - 500}{10} = -2$.
2. **Table:** $\Phi(2) = 0.9772$.
3. **Above $520\,\mathrm{mg}$:** $P(X > 520) = 1 - \Phi(2) = 1 - 0.9772 = 0.0228$, that is, $2.3\,\%$.
4. **Symmetry:** $\Phi(-2) = 1 - \Phi(2) = 0.0228$.
5. **Between the limits:** $P(480 < X < 520) = \Phi(2) - \Phi(-2) = 0.9772 - 0.0228 = 0.9544$, that is, $95.4\,\%$.
6. **Check with the rule:** the interval $\mu \pm 2\sigma$ contains approximately $95\,\%$ of the values, which agrees.

## Drugače: Bolj natančno

**The axioms of probability (Kolmogorov).** A probability space is a triple $(\Omega, \mathcal F, P)$, where $\mathcal F$ is a family of events (a $\sigma$-algebra) and $P\colon \mathcal F \to [0, 1]$ satisfies $P(\Omega) = 1$ and $P\left(\bigcup_i A_i\right) = \sum_i P(A_i)$ for every sequence of pairwise mutually exclusive events. A random variable is a measurable function $X\colon \Omega \to \mathbb R$, and its distribution function is $F(x) = P(X \le x)$.

**Why $n - 1$.** Let $X_1, \dots, X_n$ be independent with $E(X_i) = \mu$ and $D(X_i) = \sigma^2$. Then $E(\bar X) = \mu$ and $D(\bar X) = \frac{\sigma^2}{n}$, which gives the standard error $\frac{\sigma}{\sqrt n}$. From the decomposition $\sum (X_i - \mu)^2 = \sum (X_i - \bar X)^2 + n(\bar X - \mu)^2$ we obtain
$$E\left(\sum (X_i - \bar X)^2\right) = n\sigma^2 - n \cdot \frac{\sigma^2}{n} = (n - 1)\sigma^2,$$
so $E(S^2) = \sigma^2$ exactly when we divide by $n - 1$.

**Derivation of the regression.** The normal equations $F_n = -2\sum (y_i - kx_i - n) = 0$ and $F_k = -2\sum x_i(y_i - kx_i - n) = 0$ give $n = \bar y - k\bar x$ (the line passes through the centroid) and, after substitution, $k = \frac{S_{xy}}{S_{xx}}$. The Hessian matrix of the function $F$ is $2\begin{bmatrix} \sum x_i^2 & \sum x_i \\ \sum x_i & n \end{bmatrix}$ with determinant $4nS_{xx} > 0$ if the $x_i$ are not all equal, so the point found is a minimum. We also have $r^2 = 1 - \frac{\sum (y_i - \hat y_i)^2}{S_{yy}}$, where $\hat y_i = kx_i + n$; in Example 3 $r^2 = 0.9985$.

**Binomial and Poisson.** If $n \to \infty$ and $p \to 0$ in such a way that $np = \lambda$ is constant, then $\binom{n}{k} p^k (1 - p)^{n - k} \to \frac{\lambda^k e^{-\lambda}}{k!}$. The Poisson distribution therefore describes rare events among very many opportunities. For large $np(1 - p)$ (in practice above $9$), on the other hand, the binomial distribution is well approximated by the normal distribution with $\mu = np$ and $\sigma = \sqrt{np(1 - p)}$ (the de Moivre-Laplace theorem, a special case of the central limit theorem).

**Confidence intervals.** For a normal population with unknown $\sigma$, the quantity $\frac{\bar X - \mu}{S/\sqrt n}$ follows Student's $t$-distribution with $n - 1$ degrees of freedom. The confidence interval for $\mu$ is $\bar x \pm t_{n-1}\, \frac{s}{\sqrt n}$, where $t_{n-1}$ is a tabulated value (for $95\,\%$ and $n = 5$ it is $t_4 = 2.78$).

## Preveri se

? A sample of measurements is $2$, $4$, $4$, $6$. What is the sample standard deviation (dividing by $n - 1$)?
- $1.41$
+ $1.63$
- $2.67$
- $4.00$
> $\bar x = 4$, deviations $-2, 0, 0, 2$, sum of squares $8$, $s^2 = \frac{8}{3} = 2.67$, $s = 1.63$. The value $1.41$ is obtained by dividing by $4$; $2.67$ is the variance, not the standard deviation.

? Approximately what proportion of the values of a normally distributed variable lies in the interval $\mu \pm 2\sigma$?
- $68\,\%$
+ $95\,\%$
- $99.7\,\%$
- $50\,\%$
> The $68$–$95$–$99.7$ rule: $\mu \pm \sigma$ contains $68\,\%$, $\mu \pm 2\sigma$ contains $95\,\%$ and $\mu \pm 3\sigma$ contains $99.7\,\%$ of the values.

? A random variable has a binomial distribution with $n = 20$ and $p = 0.25$. What is its expected value?
- $4$
+ $5$
- $3.75$
- $15$
> $E(X) = np = 20 \cdot 0.25 = 5$. The number $3.75 = np(1 - p)$ is the variance.

? In a regression we obtained the correlation coefficient $r = -0.95$. What does this mean?
- there is almost no relationship between the quantities
+ there is a strong linear relationship between the quantities; as $x$ increases, $y$ decreases
- it is proven that a change in $x$ causes a change in $y$
- the line explains $5\,\%$ of the spread of $y$
> $|r|$ close to $1$ means a strong linear relationship, and the negative sign means a negative gradient. The line explains $r^2 = 0.9025$, that is, about $90\,\%$ of the spread; correlation does not prove causation.

:::simboli
E | expected value | E(X) = \sum_i x_i\, p_i | |
X | random variable | | | assigns a number to each outcome
i | index of a value or measurement | | |
x_i | i-th value (data point) | | | in regression the independent variable, e.g. concentration
p_i | probability of the value xᵢ | p_i = P(X = x_i) | | Σ pᵢ = 1
x | value of a continuous random variable | | |
f | probability density | | | f(x) ≥ 0 and ∫ f(x) dx = 1
d | differential symbol (dx) | | |
D | variance | D(X) = E\big((X - \mu)^2\big) = E(X^2) - \mu^2 | |
\sigma | standard deviation | \sigma = \sqrt{D(X)} | |
\mu | expected value of the distribution | \mu = E(X) | |
P | probability | | | a number between 0 and 1
k | number of successes (value of X) | | | in the regression y = kx + n, the gradient
n | number of repetitions of the experiment or of measurements | | | in the regression y = kx + n, the y-intercept
p | probability of success in one trial | | |
\lambda | parameter of the Poisson distribution | | | E(X) = σ² = λ
e | Euler's number | | | e ≈ 2{,}718
\bar x | sample mean | \bar x = \frac{1}{n}\sum x_i | |
s | sample standard deviation | s = \sqrt{\frac{1}{n - 1}\sum (x_i - \bar x)^2} | |
F | sum of the squares of the vertical deviations from the line | F(k, n) = \sum_{i=1}^n (y_i - kx_i - n)^2 | | elsewhere the distribution function F(x) = P(X ≤ x)
y_i | measured value at xᵢ (e.g. absorbance) | | |
\bar y | mean of the values yᵢ | \bar y = \frac{1}{n}\sum y_i | |
r | correlation coefficient | r = \frac{\sum (x_i - \bar x)(y_i - \bar y)}{\sqrt{\sum (x_i - \bar x)^2 \sum (y_i - \bar y)^2}} | | -1 ≤ r ≤ 1
X_i | independent random variables (individual measurements) | | | E(Xᵢ) = μ, D(Xᵢ) = σ²
\bar X | mean of the random variables Xᵢ | \bar X = \frac{1}{n}\sum X_i | | its expected value is μ
s_{\bar x} | standard error of the mean | s_{\bar x} = \frac{s}{\sqrt n} | |
B | binomial distribution B(n, p) | | | in P(A ∪ B), the label of an event
A | event | | | in Example 3, absorbance
\gamma_\mathrm{samp} | mass concentration of the diluted sample | \gamma_\mathrm{samp} = \frac{A_\mathrm{samp} - n}{k} | mg/L |
\gamma_0 | mass concentration of the original sample | \gamma_0 = \gamma_\mathrm{samp} \cdot \frac{V_2}{V_1} | mg/L |
V_1 | volume of the pipetted sample | | mL |
V_2 | volume after dilution | | mL |
Z | standardised random variable | Z = \frac{X - \mu}{\sigma} | | distributed as N(0, 1)
\Phi | distribution function of N(0, 1) | \Phi(z) = P(Z \le z) | |
:::
