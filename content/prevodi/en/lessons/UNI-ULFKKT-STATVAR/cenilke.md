---
izvirnik: 6bd622377585
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

During the Second World War the Allies wanted to know how many tanks German industry was producing each month. Intelligence reports gave very high figures. Statisticians had another source: consecutive serial numbers on the parts of captured tanks. From a few such numbers they estimated the total production. When the factory records were examined after the war, the statistical estimates turned out to be much closer to the truth than those of the intelligence services.

You know the same puzzle from a game. In a club raffle the tickets are numbered from $1$ to $N$, but you do not know $N$. Four tickets are drawn: $17$, $52$, $38$, $61$. How many tickets are there altogether? When you answer, you use an **estimator**: a rule that calculates an estimate of an unknown parameter from a sample.

In safety statistics the task is the same. From the number of accidents, faults or outages in a few months we estimate the frequency on which a risk assessment is based. We construct an estimator by the method of maximum likelihood, developed in the early 20th century by R. A. Fisher. Whether an estimator is systematically off in one direction is described by its bias (or unbiasedness).

## Razlaga

**A temptation.** In the raffle an answer suggests itself: “The largest number I have seen is $61$, so there are $61$ tickets.” It sounds reasonable, since there must be at least $61$ tickets.

:::premisli
Imagine the draw repeated many times. Does the estimate “$N \approx$ largest number” ever **overestimate** $N$? How often does it hit it exactly? So in which direction is it off on average?
---
It can never be greater than $N$, and it equals $N$ only if we happen to draw the very last ticket. So the largest number is always $\le N$ and often smaller. On average the estimate therefore **underestimates** $N$; it is systematically off in one direction.
:::

**Estimator and estimate.** A **simple random sample** of size $n$ consists of independent random variables $X_1, \dots, X_n$ with the same distribution as the observed variable $X$. (In the raffle, without replacement, they are not independent, but by symmetry each $X_i$ is uniformly distributed on $\{1, \dots, N\}$.) An **estimator** of the parameter $\theta$ is a function of the sample $\hat{\theta} = T(X_1, \dots, X_n)$ that contains no unknown parameters. It is therefore itself a random variable: it gives a different value for each new sample. An **estimate** is one particular value, for example $61$.

The **bias** of an estimator is the difference between its expected value and the true parameter:

$$b(\hat{\theta}) = E(\hat{\theta}) - \theta$$

An estimator is **unbiased** if $E(\hat{\theta}) = \theta$ for every possible value of $\theta$. This does not mean that it is spot on for your sample. It means that over many repetitions its estimates would on average agree with $\theta$.

**Theorem (sample mean).** Let $X_1, \dots, X_n$ be independent with $E(X_i) = \mu$ and $D(X_i) = \sigma^2$. Then for the sample mean $\bar X = \frac{1}{n}\sum X_i$ we have $E(\bar X) = \mu$ and $D(\bar X) = \frac{\sigma^2}{n}$.

*Proof.* Expectation is linear: $E(\bar X) = \frac{1}{n}\sum E(X_i) = \frac{1}{n} \cdot n\mu = \mu$. The variance of independent variables is additive and $D(aY) = a^2 D(Y)$, so $D(\bar X) = \frac{1}{n^2} \cdot n\sigma^2 = \frac{\sigma^2}{n}$. $\square$

For $E(\bar X) = \mu$ linearity is enough; independence is needed only for the variance.

For the raffle (a check on a small case is in “Step by step”, the derivation in “More precisely”): if we draw $k$ tickets without replacement and $M$ is the largest number, then

$$E(M) = \frac{k(N+1)}{k+1} < N.$$

The corrected estimator $\hat N = M \cdot \dfrac{k+1}{k} - 1$ is unbiased: when we substitute $E(M)$, we obtain $(N+1) - 1 = N$.

**A second temptation: “the most probable parameter”.** How do we find an estimator at all? The idea is to choose the value of the parameter for which **our data** would be most probable. A basketball player scores $8$ out of $10$ free throws. For a success rate of $p$, the probability of this outcome is $\binom{10}{8}p^8(1-p)^2$:

| $p$ | probability of the outcome “8 out of 10” |
|---|---|
| $0.5$ | $0.044$ |
| $0.6$ | $0.121$ |
| $0.7$ | $0.233$ |
| $0.8$ | $0.302$ |
| $0.9$ | $0.194$ |

It is largest at $p = 0.8$. But the table does **not** say that $p = 0.8$ is “the most probable”. The data are fixed and we vary $p$; the values in the column do not add up to $1$.

**Likelihood function.** For independent data $x_1, \dots, x_n$ with density or probability mass function $f(x,\theta)$ it is

$$L(\theta) = \prod_{i=1}^{n} f(x_i,\theta).$$

The **maximum likelihood estimator** (MLE) is the $\hat{\theta}$ for which $L$ is largest. Since the logarithm is increasing, it is easier to maximise $\ell(\theta) = \ln L(\theta)$: the product becomes a sum. The recipe:

1. write down $L(\theta)$ and $\ell(\theta)$,
2. solve $\ell'(\theta) = 0$,
3. check that it is a maximum, and also look at the boundaries of the permitted $\theta$.

**Invariance.** If $\hat\theta$ is the MLE of $\theta$ and $g$ is bijective, then $g(\hat\theta)$ is the MLE of $g(\theta)$: the likelihood written in terms of the parameter $g(\theta)$ takes the same values, so it is largest at $g(\hat\theta)$.

**An MLE is not necessarily unbiased.** For the normal distribution $\ell(\mu, \sigma^2) = -\frac{n}{2}\ln(2\pi\sigma^2) - \frac{1}{2\sigma^2}\sum (x_i - \mu)^2$. The equation $\frac{\partial \ell}{\partial \mu} = \frac{1}{\sigma^2}\sum (x_i - \mu) = 0$ gives $\hat\mu = \bar x$. The equation $\frac{\partial \ell}{\partial \sigma^2} = -\frac{n}{2\sigma^2} + \frac{1}{2\sigma^4}\sum (x_i - \mu)^2 = 0$ with $\mu = \bar x$ gives $\sigma^2 = \frac{1}{n}\sum (x_i - \bar x)^2$. So the method gives $\hat{\mu} = \bar X$ and

$$\hat{\sigma}^2 = \frac1n \sum_{i=1}^{n} (X_i - \bar X)^2.$$

$\bar X$ is unbiased, but $\hat{\sigma}^2$ is not: $E(\hat{\sigma}^2) = \dfrac{n-1}{n}\sigma^2$. What is unbiased is the **sample variance**, with division by $n-1$:

$$s^2 = \frac{1}{n-1}\sum_{i=1}^{n}(X_i - \bar X)^2.$$

**Theorem.** Let $X_1, \dots, X_n$ ($n \ge 2$) be independent with $E(X_i) = \mu$ and $D(X_i) = \sigma^2$. Then $E(s^2) = \sigma^2$ and $E(\hat\sigma^2) = \frac{n-1}{n}\sigma^2$. Normality is not required.

*Proof.* We have the identity $\sum (X_i - \bar X)^2 = \sum (X_i - \mu)^2 - n(\bar X - \mu)^2$ (derived in “More precisely”). The first term has expected value $n\sigma^2$, the second $n\,D(\bar X) = \sigma^2$. Together $E\big[\sum (X_i - \bar X)^2\big] = (n-1)\sigma^2$; dividing by $n - 1$ gives $\sigma^2$, and dividing by $n$ gives $\frac{n-1}{n}\sigma^2$. $\square$

:::premisli
Why does dividing by $n$ underestimate the variance on average? Hint: from which point are the data on average least distant?
---
The sum $\sum (x_i - c)^2$ is smallest exactly at $c = \bar x$. Since we do not know $\mu$, we measure deviations from $\bar x$, which is closer to the data than the true $\mu$. So the deviations are too small, and so is the sum. Dividing by $n-1$ corrects this exactly.
:::

The bias of $\hat{\sigma}^2$ is $-\sigma^2/n$ and tends to $0$ as $n$ grows. An estimator is **asymptotically unbiased** if its bias tends to $0$ as $n \to \infty$. For large samples the difference between $n$ and $n-1$ is negligible, but for five measurements it is not.

**Mean squared error.** Unbiasedness does not say how far from $\theta$ the estimates fall. This is measured by $\mathrm{MSE}(\hat\theta) = E\big[(\hat\theta - \theta)^2\big]$, and we have $\mathrm{MSE}(\hat\theta) = D(\hat\theta) + b(\hat\theta)^2$. *Proof:* $\hat\theta - \theta = \big(\hat\theta - E(\hat\theta)\big) + b$; after squaring and taking the expected value, the cross term is $2b\,E\big(\hat\theta - E(\hat\theta)\big) = 0$. For an unbiased estimator the MSE is simply the variance. Of two unbiased estimators, the better one is the one with the smaller variance.

The estimator $\hat\theta_n$ is **consistent** if for every $\varepsilon > 0$, $P(|\hat\theta_n - \theta| \ge \varepsilon)$ tends to $0$ as $n \to \infty$. It is enough that $\mathrm{MSE}(\hat\theta_n)$ tends to $0$, since by Markov's inequality applied to $(\hat\theta_n - \theta)^2$ we have $P(|\hat\theta_n - \theta| \ge \varepsilon) \le \frac{\mathrm{MSE}(\hat\theta_n)}{\varepsilon^2}$. Therefore $\bar X$ is a consistent estimator of $\mu$: $\mathrm{MSE} = \frac{\sigma^2}{n} \to 0$.

## Rešeni primeri

### Example 1 (easier): free throws

A basketball player scores $34$ out of $40$ free throws. The throws are independent, each with the same probability of scoring $p$. Find the MLE of $p$ and say whether it is unbiased.

**Podatki:** $n = 40$ throws, $k = 34$ scored, independent trials with probability $p$
**Iščemo:** $\hat p$ and $E(\hat p)$

:::formula
$\ell(p) = k \ln p + (n-k)\ln(1-p)$
:::

**Rešitev:**

1. Likelihood (without the constant $\binom{n}{k}$, which does not move the maximum): $L(p) = p^{k}(1-p)^{n-k}$.
2. Derivative: $\ell'(p) = \dfrac{k}{p} - \dfrac{n-k}{1-p} = 0$.
3. We multiply by $p(1-p)$: $k(1-p) = (n-k)p$, so $\hat p = \dfrac{k}{n}$.
4. $\hat p = \dfrac{34}{40} = 0.85$.
5. The number of successful throws $K$ is binomial, $E(K) = np$, so $E(\hat p) = \dfrac{np}{n} = p$: the estimator is unbiased.
6. Answer: $\hat p = 0.85$; the estimator $K/n$ is unbiased.

### Example 2: goals per match

In ten matches a team scored $2, 0, 3, 1, 1, 4, 2, 0, 1, 2$ goals. We model the number of goals per match by a Poisson distribution with parameter $\lambda$. Find the MLE of $\lambda$ and use it to estimate the probability that the team does not score in a match.

**Podatki:** $n = 10$, $\sum x_i = 16$, $X_i \sim \mathrm{Poisson}(\lambda)$, independent
**Iščemo:** $\hat\lambda$ and an estimate of $P(X = 0)$

:::formula
$\ell(\lambda) = -n\lambda + \Big(\sum x_i\Big)\ln\lambda - \sum \ln(x_i!)$
:::

**Rešitev:**

1. $f(x,\lambda) = e^{-\lambda}\lambda^x / x!$, so taking the logarithm of the product gives the $\ell(\lambda)$ above.
2. $\ell'(\lambda) = -n + \dfrac{\sum x_i}{\lambda} = 0$ gives $\hat\lambda = \dfrac{\sum x_i}{n} = \bar x$.
3. $\ell''(\lambda) = -\sum x_i / \lambda^2 < 0$, so it is a maximum.
4. $\hat\lambda = \dfrac{16}{10} = 1.6$ goals per match.
5. $P(X=0) = e^{-\lambda}$. By invariance we obtain the MLE of $e^{-\lambda}$ by substituting $\hat\lambda$: $e^{-1.6} \approx 0.202$.
6. Since $E(\bar X) = \lambda$, $\hat\lambda$ is unbiased.
7. Answer: $\hat\lambda = 1.6$; the team fails to score in about $20\,\%$ of its matches.

### Example 3 (harder): the raffle

Tickets are numbered from $1$ to $N$. We draw $k = 4$ tickets without replacement: $17$, $52$, $38$, $61$. Find the MLE of $N$ and the unbiased estimate from the largest number. A classmate also suggests the estimator $\tilde N = 2\bar X - 1$. Prove that it is unbiased too, calculate the estimate and decide which estimator you trust more. The variances are known: $D(\hat N) = \frac{(N-k)(N+1)}{k(k+2)}$ and $D(\tilde N) = \frac{(N-k)(N+1)}{3k}$.

**Podatki:** $k = 4$, drawn $17, 52, 38, 61$, largest number $m = 61$, every set of four is equally probable; the variances of both estimators above
**Iščemo:** $\hat N_\mathrm{ML}$, the unbiased $\hat N$, the estimate $\tilde N$ and a comparison of the estimators

:::formula
$L(N) = \dfrac{1}{\binom{N}{k}}$ for $N \ge m$, otherwise $0$; $\quad \hat N = m \cdot \dfrac{k+1}{k} - 1$; $\quad \mathrm{MSE} = D + b^2$
:::

**Rešitev:**

1. For $N < 61$, ticket $61$ could not have been drawn, so $L(N) = 0$.
2. For $N \ge 61$ we have $L(N) = 1/\binom{N}{4}$; as $N$ grows, $\binom{N}{4}$ grows and $L$ falls.
3. We do not set the derivative equal to $0$: the maximum is at the boundary, at the smallest permitted $N$. So $\hat N_\mathrm{ML} = 61$.
4. From the explanation we know that $E(M) < N$, so this estimator underestimates.
5. Correction: $\hat N = 61 \cdot \dfrac{5}{4} - 1 = 75.25$.
6. The second estimator: each $X_i$ is uniformly distributed on $\{1, \dots, N\}$, so $E(X_i) = \frac{N+1}{2}$ and by linearity $E(\bar X) = \frac{N+1}{2}$. It follows that $E(\tilde N) = 2 \cdot \frac{N+1}{2} - 1 = N$: $\tilde N$ is unbiased too. We do not need independence for this.
7. Estimate: $\bar x = \frac{168}{4} = 42$, $\tilde N = 2 \cdot 42 - 1 = 83$.
8. Both estimators are unbiased, so the MSE is simply the variance. The ratio $\frac{D(\hat N)}{D(\tilde N)} = \frac{3}{k+2} = \frac{1}{2}$ is less than $1$ for every $k > 1$.
9. For $N \approx 75$: $D(\hat N) \approx \frac{71 \cdot 76}{24} \approx 225$, standard deviation about $15$; $D(\tilde N) \approx \frac{71 \cdot 76}{12} \approx 450$, standard deviation about $21$.
10. Answer: the MLE gives $61$ (it underestimates), the unbiased estimate from the largest number is about $75$ tickets, and $\tilde N$ gives $83$. We trust $\hat N$ more, because with the same (zero) bias it has half the variance.

### Example 4: your turn

In four $100\,\mathrm{m}$ races a sprinter ran $11.2$; $11.5$; $11.0$ and $11.3\,\mathrm{s}$. We model the times by a normal distribution. Calculate $\hat{\sigma}^2$ (MLE) and the unbiased $s^2$.

**Podatki:** $n = 4$, times $11.2$; $11.5$; $11.0$; $11.3\,\mathrm{s}$
**Iščemo:** $\hat{\sigma}^2$ and $s^2$

:::formula
$\hat{\sigma}^2 = \dfrac{1}{n}\sum (x_i - \bar x)^2$, $\quad s^2 = \dfrac{1}{n-1}\sum (x_i - \bar x)^2$
:::

**Rešitev:**

1. $\bar x = \dfrac{45}{4} = 11.25\,\mathrm{s}$.
2. Squares of the deviations: $0.0025$; $0.0625$; $0.0625$; $0.0025$; sum $0.13\,\mathrm{s^2}$.
3. Now do the division yourself, then check:

:::premisli
Which of the two estimates is larger, and by how much? Calculate $\hat{\sigma}^2$ and $s^2$.
---
$\hat{\sigma}^2 = 0.13/4 = 0.0325\,\mathrm{s^2}$, $s^2 = 0.13/3 \approx 0.0433\,\mathrm{s^2}$. For $n = 4$ the difference is as much as a third.
:::

## Pogoste napake

- **The likelihood is the probability of the parameter.** “$L(0.8) = 0.30$, so $p = 0.8$ with a probability of $30\,\%$.” Wrong: $L$ is the probability of the **data** for a given $p$; over $p$ it does not add up to $1$. Right: the MLE is the value for which the data are most probable.
- **Unbiased means accurate.** “My estimate is unbiased, so it is the true value.” Wrong: unbiasedness is a property of the average over all possible samples. Right: an individual estimate can miss; the precision is described by the variance of the estimator.
- **An MLE is always unbiased.** Counterexamples are $\hat{\sigma}^2$ with division by $n$ and the largest number in the raffle. Right: always check the bias with $E(\hat{\theta})$.
- **I always look for a zero of the derivative.** In the raffle $L(N)$ is decreasing and the derivative has no zero. Right: the maximum can be at the boundary of the permitted values; check the boundaries.

## Povzetek

- An estimator $\hat{\theta} = T(X_1,\dots,X_n)$ is a random variable; an estimate is its value for a given sample.
- Bias $b = E(\hat{\theta}) - \theta$; unbiased if $E(\hat{\theta}) = \theta$ for every $\theta$.
- MLE: maximise $L(\theta) = \prod f(x_i,\theta)$ or $\ell = \ln L$; solve $\ell' = 0$ and check the boundaries.
- Bernoulli: $\hat p = k/n$; Poisson: $\hat\lambda = \bar x$; normal: $\hat{\mu} = \bar x$, $\hat{\sigma}^2 = \frac1n\sum(x_i-\bar x)^2$.
- $\hat{\sigma}^2$ is biased ($E = \frac{n-1}{n}\sigma^2$); $s^2$ with $n-1$ is unbiased.
- Raffle: the MLE $= M$ underestimates; $M\frac{k+1}{k} - 1$ is unbiased.

## Za izpit

You must be able to state:

- the precise definitions of a simple random sample, an estimator, bias, an unbiased, an asymptotically unbiased and a consistent estimator, and the mean squared error;
- the likelihood function and the maximum likelihood estimator, the recipe including boundaries, and the invariance property;
- the theorems $E(\bar X) = \mu$, $D(\bar X) = \frac{\sigma^2}{n}$ and $E(s^2) = \sigma^2$ with their conditions and proofs;
- the derivation of the MLE for the Bernoulli, Poisson and normal distributions;
- the decomposition $\mathrm{MSE} = D + b^2$ with its proof, and why an MLE is not necessarily unbiased.

### Exercise 1

The lifetimes of five gas sensors are $120$, $340$, $80$, $210$ and $250\,\mathrm{h}$. We model them by an exponential distribution with density $f(x,\lambda) = \lambda e^{-\lambda x}$ for $x \ge 0$. (a) Find the MLE of $\lambda$ and check that it is a maximum. (b) Estimate the probability that a sensor works for more than $100\,\mathrm{h}$. (c) For $S = X_1 + \dots + X_n$ ($n \ge 2$) we have $E(1/S) = \frac{\lambda}{n-1}$. Is $\hat\lambda$ unbiased? Find an unbiased estimator of the form $c/S$ and calculate the estimate.

**Rešitev:**

1. (a) $L(\lambda) = \prod \lambda e^{-\lambda x_i} = \lambda^n e^{-\lambda \sum x_i}$, so $\ell(\lambda) = n\ln\lambda - \lambda\sum x_i$.
2. $\ell'(\lambda) = \frac{n}{\lambda} - \sum x_i$; the zero of the derivative is $\hat\lambda = \frac{n}{\sum x_i} = \frac{1}{\bar x}$.
3. $\ell''(\lambda) = -\frac{n}{\lambda^2} < 0$, so the only critical point on $\lambda > 0$ is a maximum.
4. $\sum x_i = 1000\,\mathrm{h}$, $\hat\lambda = \frac{5}{1000} = 0.005\,\mathrm{h^{-1}}$.
5. (b) $P(X > 100) = e^{-100\lambda}$; the function $\lambda \mapsto e^{-100\lambda}$ is bijective, so by invariance the MLE is $e^{-0.5} \approx 0.607$.
6. (c) $\hat\lambda = n/S$, so $E(\hat\lambda) = n\,E(1/S) = \frac{n}{n-1}\lambda > \lambda$: the estimator is biased (it overestimates), the bias is $\frac{\lambda}{n-1}$ and tends to $0$, so it is asymptotically unbiased.
7. From $E(c/S) = \frac{c\lambda}{n-1} = \lambda$ for every $\lambda$ it follows that $c = n - 1$; $\tilde\lambda = \frac{n-1}{S}$ is unbiased.
8. Estimate: $\tilde\lambda = \frac{4}{1000} = 0.004\,\mathrm{h^{-1}}$.
9. Answer: $\hat\lambda = 0.005\,\mathrm{h^{-1}}$ (biased), the estimated probability of working beyond $100\,\mathrm{h}$ is about $61\,\%$, and the unbiased estimate is $0.004\,\mathrm{h^{-1}}$.

### Exercise 2

Let $X_1, \dots, X_n$ ($n \ge 2$) be independent with $E(X_i) = \mu$ and $D(X_i) = \sigma^2 > 0$. (a) State precisely and prove the theorem on the unbiasedness of $s^2$. (b) Decide, with reasons, whether $s$ is an unbiased estimator of $\sigma$. (c) For a normal sample $D(s^2) = \frac{2\sigma^4}{n-1}$. Calculate the MSE of the estimators $s^2$ and $\hat\sigma^2$ and explain whether an unbiased estimator is always better.

**Rešitev:**

1. (a) Theorem: under the given conditions $E(s^2) = \sigma^2$. Identity: $X_i - \bar X = (X_i - \mu) - (\bar X - \mu)$; we square and add up, the cross term is $-2(\bar X - \mu)\sum (X_i - \mu) = -2n(\bar X - \mu)^2$, so $\sum (X_i - \bar X)^2 = \sum (X_i - \mu)^2 - n(\bar X - \mu)^2$.
2. $E\big[\sum (X_i - \mu)^2\big] = n\sigma^2$ and $E\big[n(\bar X - \mu)^2\big] = n\,D(\bar X) = \sigma^2$, so $E\big[\sum (X_i - \bar X)^2\big] = (n-1)\sigma^2$ and $E(s^2) = \sigma^2$.
3. (b) For every random variable $D(s) = E(s^2) - E(s)^2 \ge 0$, so $E(s)^2 = \sigma^2 - D(s)$.
4. For $\sigma^2 > 0$, $s$ is not a constant (for a normal sample it takes different values), so $D(s) > 0$ and $E(s) < \sigma$. The estimator $s$ is biased: on average it underestimates $\sigma$.
5. (c) $s^2$ is unbiased, so $\mathrm{MSE}(s^2) = D(s^2) = \frac{2\sigma^4}{n-1}$.
6. $\hat\sigma^2 = \frac{n-1}{n}s^2$, so $D(\hat\sigma^2) = \frac{(n-1)^2}{n^2} \cdot \frac{2\sigma^4}{n-1} = \frac{2(n-1)\sigma^4}{n^2}$; the bias is $-\frac{\sigma^2}{n}$.
7. $\mathrm{MSE}(\hat\sigma^2) = \frac{2(n-1)\sigma^4}{n^2} + \frac{\sigma^4}{n^2} = \frac{(2n-1)\sigma^4}{n^2}$.
8. Comparison: $\frac{2n-1}{n^2} < \frac{2}{n-1}$ is the same as $(2n-1)(n-1) < 2n^2$, that is, $2n^2 - 3n + 1 < 2n^2$ or $3n > 1$, which holds for every $n$. For $n = 4$: $\mathrm{MSE}(s^2) \approx 0.667\,\sigma^4$, $\mathrm{MSE}(\hat\sigma^2) = 0.4375\,\sigma^4$.
9. Answer: $s^2$ is unbiased, but $s$ is not ($E(s) < \sigma$). For a normal sample the biased $\hat\sigma^2$ has a smaller mean squared error for every $n$, so an unbiased estimator is not always better.

## Drugače: Kot zgodba

Ana and Bor are guessing how many tickets there are in the raffle drum. Every evening four are drawn, and every evening the drum is unknown to them. Ana always says the largest number she sees. Bor takes the largest, adds a quarter of it and subtracts one.

After a month they look at their records. Ana's estimates were never too high, but almost always too low. Bor's were sometimes too high and sometimes too low, but on average they agreed with the true number. Ana followed the likelihood: every evening her number was the one for which the outcome drawn was most probable. Bor was unbiased. Neither was right every evening. The difference was whether the error had a direction.

## Drugače: Korak za korakom s številkami

Let us take a small drum: $N = 5$ tickets, of which we draw $k = 2$. There are $\binom{5}{2} = 10$ possible pairs, all equally probable.

| largest $M$ | no. of pairs | $\hat N = 1.5M - 1$ |
|---|---|---|
| $2$ | $1$ | $2$ |
| $3$ | $2$ | $3.5$ |
| $4$ | $3$ | $5$ |
| $5$ | $4$ | $6.5$ |

1. $E(M) = \dfrac{2 \cdot 1 + 3 \cdot 2 + 4 \cdot 3 + 5 \cdot 4}{10} = 4$, less than $N = 5$.
2. Check with the formula: $\dfrac{k(N+1)}{k+1} = \dfrac{2 \cdot 6}{3} = 4$.
3. Corrected: $E(\hat N) = \dfrac{2 \cdot 1 + 3.5 \cdot 2 + 5 \cdot 3 + 6.5 \cdot 4}{10} = 5$. Exactly $N$.

## Drugače: Bolj natančno

The identity from the proof of the theorem on $s^2$: we write $X_i - \bar X = (X_i - \mu) - (\bar X - \mu)$ and square. Since $\sum (X_i - \mu) = n(\bar X - \mu)$, the sum of the cross terms is $-2n(\bar X - \mu)^2$, and the sum of the last terms is $n(\bar X - \mu)^2$:

$$\sum (X_i - \bar X)^2 = \sum (X_i - \mu)^2 - n(\bar X - \mu)^2.$$

The same decomposition for an arbitrary $c$ instead of $\mu$ tells us that $\sum (x_i - c)^2$ is smallest at $c = \bar x$. So the sum of the squared deviations from $\bar X$ is smaller than from $\mu$, and dividing by $n$ underestimates. The number $n - 1$ is the number of degrees of freedom: the deviations $X_i - \bar X$ add up to $0$, so only $n - 1$ of them are free.

For the raffle: $P(M \le j) = \binom{j}{k}/\binom{N}{k}$, so $P(M = j) = \binom{j-1}{k-1}/\binom{N}{k}$. Using the identity $\sum_{j=k}^{N} j\binom{j-1}{k-1} = k\binom{N+1}{k+1}$ we obtain $E(M) = \frac{k(N+1)}{k+1}$.

## Preveri se

? Three of the statements below describe an unbiased estimator $\hat{\theta}$. Which one does not belong?
- Its expected value is $\theta$ for every value of $\theta$.
~ This is the very definition of unbiasedness, so it belongs.
- Its bias $E(\hat{\theta}) - \theta$ equals $0$.
~ This is the same definition written as a difference; it belongs.
+ For every sample it gives exactly the value $\theta$.
- Over many repetitions its estimates agree on average with $\theta$.
~ This is the meaning of the expected value in words; it belongs.
> Unbiasedness is about the average over samples. An individual estimate almost always differs from $\theta$.

? In a match a shooter scores with $18$ out of $24$ shots. What is the MLE of the probability of scoring $p$?
- $0.25$
~ This is the proportion of missed shots, $6/24$. The likelihood for $p$ contains $p^{18}$, so it counts the successful ones.
+ $0.75$
- $1.33$
~ This is $24/18$, the fraction upside down; a probability cannot be greater than $1$.
- $0.5$
~ $0.5$ is a “fair” coin, but it ignores the data. The MLE chooses the $p$ for which the data are most probable.
> $\hat p = k/n = 18/24 = 0.75$.

? What happens to the bias of the estimator $\hat{\sigma}^2 = \frac1n\sum(X_i - \bar X)^2$ as the sample size $n$ grows?
- It grows, because we add up more squares.
~ We also divide more squares by a larger $n$; the bias is $-\sigma^2/n$.
- It stays the same, because the estimator is biased whatever $n$ is.
~ It is indeed biased for every finite $n$, but the size of the bias decreases.
+ It tends to $0$: the estimator is asymptotically unbiased.
> $E(\hat{\sigma}^2) - \sigma^2 = -\sigma^2/n \to 0$ as $n \to \infty$.

? Derivation of the MLE of the Poisson $\lambda$ from $n$ data values. Step 1: $L(\lambda) = \prod e^{-\lambda}\lambda^{x_i}/x_i!$. Step 2: $\ell(\lambda) = -\lambda + (\sum x_i)\ln\lambda - \sum\ln(x_i!)$. Step 3: $\ell'(\lambda) = -1 + \sum x_i/\lambda$. Step 4: $\hat\lambda = \sum x_i$. In which step did the mistake occur?
- Step 1
~ Step 1 is correct: the data are independent, so the probabilities are multiplied.
+ Step 2
- Step 3
~ Step 3 is the correct derivative of step 2; the mistake came earlier.
- Step 4
~ Step 4 follows from step 3. It is wrong, but only as a consequence of the earlier mistake.
> In step 2 an $n$ is missing: $\prod e^{-\lambda} = e^{-n\lambda}$, so $\ell = -n\lambda + \dots$ and $\hat\lambda = \bar x$.

? A plant has had no accidents for half a year. A Poisson model holds for the monthly number of accidents. What is correct?
- The risk is zero, because $\hat\lambda = 0$ is an unbiased estimate.
~ Unbiased does not mean accurate. The estimate $0$ is one value of a random variable.
+ $\hat\lambda = 0$ is the MLE and an unbiased estimate, but the true $\lambda$ can be greater than $0$.
- The MLE does not exist, because the derivative $\ell'(\lambda)$ has no zero.
~ The maximum is at the boundary, at $\lambda = 0$. A zero of the derivative is not necessary.
> For $\sum x_i = 0$ we have $L(\lambda) = e^{-6\lambda}$, which is largest at $\lambda = 0$. A small $\lambda$ can easily give half a year without accidents, so the estimate does not prove that there is no risk.

:::simboli
\theta | unknown parameter of the distribution | | |
\hat{\theta} | estimator of the parameter θ | | | a function of the sample, so a random variable
b | bias of the estimator | b(\hat{\theta}) = E(\hat{\theta}) - \theta | | unbiased if b = 0
E | expected value | | |
D | variance | | |
M | largest number drawn (random variable) | | |
k | number of tickets drawn | | | in the binomial example, the number of successful throws
N | total number of tickets (unknown parameter) | | |
\hat N | unbiased estimator of N | \hat N = m \cdot \dfrac{k+1}{k} - 1 | |
m | largest number observed | | | N ≥ m
L | likelihood function | L(\theta) = \prod_{i=1}^{n} f(x_i,\theta) | | the maximum likelihood estimator is the θ̂ for which L is largest
i | index of the data value | | |
n | sample size | | |
f | density or probability mass function | | |
x_i | measured data | | |
X_i | data as random variables | | | independent, E(Xᵢ) = μ, D(Xᵢ) = σ²
\bar X | sample mean (random variable) | \bar X = \frac{1}{n}\sum X_i | | unbiased estimator of μ
\bar x | mean of the measured data | \bar x = \frac{1}{n}\sum x_i | |
\sigma | standard deviation of the distribution | | |
\hat{\sigma} | maximum likelihood estimator of the standard deviation | \hat{\sigma}^2 = \frac1n \sum_{i=1}^{n} (X_i - \bar X)^2 | | σ̂² is biased: E(σ̂²) = (n − 1)σ²/n
s | sample standard deviation | s^2 = \frac{1}{n-1}\sum_{i=1}^{n}(X_i - \bar X)^2 | | s² is an unbiased estimator of σ²
\mu | expected value of the distribution | | |
p | proportion of successful throws (probability of success) | | |
\lambda | parameter of the Poisson distribution | | | average number of events
:::
