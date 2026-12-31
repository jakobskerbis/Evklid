---
izvirnik: f6b47397d3d4
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the beginning of the 20th century the chemist William Sealy Gosset worked at the Guinness brewery in Dublin. The brewery was testing varieties of barley and hops, but every experiment was expensive, so Gosset often had only a few measurements. The statistical methods of the time assumed large samples, in which the sample standard deviation is practically equal to the true one. With four or five measurements this is not the case, and the conclusions were too confident. Gosset calculated how the mean of a small sample behaves when the standard deviation is only estimated. Because the brewery did not want its competitors to learn about its methods, he published the result under the pseudonym “Student”. The distribution he found is still called Student's $t$ distribution today.

You ask yourself the same question in every physics lab course. With a pendulum you measure the gravitational acceleration twelve times and get a mean of $9.787\,\mathrm{m/s^2}$. The table says $9.81\,\mathrm{m/s^2}$. Is the difference just chance in the measurements, or does your experiment have a systematic error? The answer comes from two tools of statistical inference: the **confidence interval**, which tells you where the true value probably lies, and the **hypothesis test**, which tells you whether the data contradict a claim. In safety work we use the same two tools to decide whether a new procedure has really reduced the frequency of accidents or whether the difference is due to chance.

## Razlaga

### Picture: how the sample mean fluctuates

Imagine repeating the same experiment (25 pendulum measurements) many times and calculating the mean $\bar x$ each time. The means will not be equal; they are spread around the true value $\mu$ in a bell shape. From the lesson on expected value and variance you know that for independent measurements $E(\bar X) = \mu$ and $D(\bar X) = \sigma^2/n$, so the standard deviation of the mean is

$$\sigma_{\bar X} = \frac{\sigma}{\sqrt n},$$

which is called the **standard error**. On the number line:

:::risba graf
opis: Bell-shaped curve of the distribution of sample means above the number line. The centre is at μ, the limits are L = μ − 1.96·σ/√n on the left and U = μ + 1.96·σ/√n on the right. Between L and U lie 95% of the means, to the left of L 2.5% and to the right of U 2.5%.
x: -4 .. 4 | 1 | mean
y: 0 .. 1,2 | 0,5 | density
oznake: ne
oznakax: -1,96 | L
oznakax: 0 | μ
oznakax: 1,96 | U
f: exp(-x^2/2) | debelo
črta: -1,96; 0 -> -1,96; 0,146 | črtkano siva
črta: 1,96; 0 -> 1,96; 0,146 | črtkano siva
črta: 0; 0 -> 0; 1 | črtkano siva
napis: 0,12; 0,3 | 95 % | desno
napis: -3; 0,25 | 2,5 %
napis: 3; 0,25 | 2,5 %
podnapis: L = μ − 1.96·σ/√n, U = μ + 1.96·σ/√n
:::

If the measurements are normally distributed, $\bar X$ is normal; by the central limit theorem it is approximately normal for other distributions too, provided $n$ is large enough (in practice $n \gtrsim 30$). Between the limits $L$ and $U$ in the sketch, $\mu - 1.96\,\sigma/\sqrt n$ and $\mu + 1.96\,\sigma/\sqrt n$, fall $95\,\%$ of the means.

Now we turn the view around. If $\bar x$ is less than $1.96\,\sigma/\sqrt n$ from $\mu$, then $\mu$ is also less than $1.96\,\sigma/\sqrt n$ from $\bar x$. The interval around the **measured** mean therefore captures the true value in $95\,\%$ of repetitions. This is a confidence interval.

A second picture: twenty students each measure their own 25 pendulum swings and draw their interval. The intervals differ, while the true $\mu$ is one single vertical line. We expect about $19$ intervals to cross it and about $1$ to miss it, and none of the students knows whether theirs is the one that missed.

### Confidence intervals

**Definition.** Let $0 < \alpha < 1$. A random interval $[L, U]$, calculated from a sample, is a **confidence interval** for the parameter $\theta$ with **confidence level** $1 - \alpha$ if

$$P(L \leq \theta \leq U) = 1 - \alpha$$

for every possible value of $\theta$. The probability refers to the **procedure** (the limits $L$, $U$ are random), not to $\theta$, which is an unknown constant. Once we have calculated the two numbers, the interval either contains $\theta$ or it does not; we say that we are $95\,\%$ “confident”, not that the probability is $95\,\%$.

**Construction with a pivot.** We look for a function of the sample and the parameter whose distribution contains no unknowns. For normal measurements with known $\sigma$ this is

$$Z = \frac{\bar X - \mu}{\sigma/\sqrt n} \sim N(0, 1).$$

Let $z_{1-\alpha/2}$ be the quantile of the standard normal distribution ($\Phi(z_{1-\alpha/2}) = 1 - \alpha/2$; for $\alpha = 0.05$ we have $z_{0.975} = 1.960$). Then $P(-z_{1-\alpha/2} \leq Z \leq z_{1-\alpha/2}) = 1 - \alpha$. We solve the inequalities for $\mu$:

$$\bar X - z_{1-\alpha/2}\frac{\sigma}{\sqrt n} \leq \mu \leq \bar X + z_{1-\alpha/2}\frac{\sigma}{\sqrt n}.$$

**Unknown $\sigma$: Student's distribution.** Usually we do not know $\sigma$ and replace it by the sample standard deviation $s$ (dividing by $n - 1$; why exactly $n - 1$ is shown in the lesson on estimators).

**Theorem (Gosset).** Let $X_1, \dots, X_n$ be independent and distributed as $N(\mu, \sigma)$. Then

$$T = \frac{\bar X - \mu}{S/\sqrt n}$$

has Student's $t$ distribution with $n - 1$ degrees of freedom.

The $t$ distribution is symmetric and bell-shaped like the normal, but it has heavier tails: because of the uncertainty in $S$, large deviations are more frequent. As $n$ grows, it tends to $N(0, 1)$. The confidence interval for $\mu$ is

$$\bar x \pm t_{n-1,\,1-\alpha/2}\,\frac{s}{\sqrt n}.$$

Some quantiles for $95\,\%$ confidence:

| $n - 1$ | $t_{n-1,\,0.975}$ |
|---|---|
| $5$ | $2.571$ |
| $7$ | $2.365$ |
| $11$ | $2.201$ |
| $\infty$ | $1.960$ |

With six measurements ($n - 1 = 5$), using $t$ makes the interval about $31\,\%$ wider than it would be with $z$. This is Gosset's correction.

**Proportion.** For a proportion $p$ (the efficiency of a detector, the proportion of defective items) from $k$ successes in $n$ trials we have $\hat p = k/n$, and for large $n$ (in practice $n\hat p \geq 10$ and $n(1 - \hat p) \geq 10$) approximately

$$\hat p \pm z_{1-\alpha/2}\sqrt{\frac{\hat p(1 - \hat p)}{n}}.$$

**Sample size.** If we want the half-width of the interval for $\mu$ to be at most $E$, we need $z_{1-\alpha/2}\sigma/\sqrt n \leq E$, that is, $n \geq \left(z_{1-\alpha/2}\,\sigma/E\right)^2$. Precision grows only with the square root: for an interval half as wide we need four times as many measurements.

:::premisli
A student calculates the $95\,\%$ confidence interval $[9.771, 9.803]\,\mathrm{m/s^2}$ and writes: “With probability $95\,\%$ the true $g$ is in this interval.” What is wrong, and how should she say it correctly?
---
The true $g$ is not random, so there is no probability that it “falls” in this interval: it is either in it or not. It is the procedure that is random. Correct: “The interval was calculated by a procedure that captures the true value in $95\,\%$ of repetitions.” In short: “The $95\,\%$ confidence interval for $g$ is $[9.771, 9.803]\,\mathrm{m/s^2}$.”
:::

### Hypothesis testing

In a hypothesis test we do not estimate, we decide. The procedure is like a trial in court: the defendant is innocent until the evidence convincingly shows otherwise.

**Definitions.**

- The **null hypothesis** $H_0$ is the claim we are testing, usually “there is no effect” or “the parameter has the value $\theta_0$”, e.g. $H_0\colon \mu = 9.81\,\mathrm{m/s^2}$.
- The **alternative hypothesis** $H_1$ is what we accept if we reject $H_0$: two-sided $\mu \neq \mu_0$ or one-sided $\mu > \mu_0$ (or $\mu < \mu_0$).
- The **test statistic** is a function of the sample whose distribution is known under the assumption $H_0$, e.g. $t = (\bar x - \mu_0)/(s/\sqrt n)$.
- The **critical region** consists of the values of the statistic for which we reject $H_0$; the **significance level** $\alpha$ is the probability that the statistic falls in it when $H_0$ is true.
- The **$p$-value** is the probability that, if $H_0$ is true, we would get a statistic at least as extreme as the one observed. We reject $H_0$ if $p \leq \alpha$.

The outcome can be wrong in two ways:

| decision | $H_0$ is true | $H_0$ is not true |
|---|---|---|
| reject | type I error | correct |
| do not reject | correct | type II error |

A type I error (we reject a true $H_0$) has probability $\alpha$, a type II error (we do not reject a false $H_0$) has probability $\beta$; the probability of a correct rejection, $1 - \beta$, is the **power** of the test.

We choose $\alpha$ in advance (usually $0.05$). $\beta$ depends on how far the truth is from $H_0$, on $\sigma$ and on $n$. A smaller $\alpha$ at the same $n$ increases $\beta$; both can be reduced at once only with a larger sample.

**Procedure ($t$-test for the mean).**

1. State $H_0\colon \mu = \mu_0$ and $H_1$; choose $\alpha$.
2. Calculate $t = \dfrac{\bar x - \mu_0}{s/\sqrt n}$.
3. In a two-sided test, reject $H_0$ if $|t| > t_{n-1,\,1-\alpha/2}$ (one-sided with $H_1\colon \mu > \mu_0$: if $t > t_{n-1,\,1-\alpha}$).
4. Write the decision in the language of the problem, not just “we reject $H_0$”.

“We do not reject $H_0$” does not mean “$H_0$ has been proved”. It only means that the data are not sufficient for rejection; perhaps the sample is too small.

**Theorem (duality).** A two-sided test at significance level $\alpha$ rejects $H_0\colon \mu = \mu_0$ if and only if $\mu_0$ does not lie in the confidence interval with level $1 - \alpha$.

**Proof.** The test does not reject $H_0$ when $|\bar x - \mu_0| \leq t_{n-1,\,1-\alpha/2}\,s/\sqrt n$. This is exactly the condition $\bar x - t_{n-1,\,1-\alpha/2}\,s/\sqrt n \leq \mu_0 \leq \bar x + t_{n-1,\,1-\alpha/2}\,s/\sqrt n$, that is, $\mu_0$ lies in the interval. $\square$

:::premisli
With $\alpha = 0.05$ you get $p = 0.03$ and reject $H_0$. A colleague would use $\alpha = 0.01$. What would he decide, and would his $95\,\%$ confidence interval be different from yours?
---
With $\alpha = 0.01$ we have $p = 0.03 > 0.01$, so he would not reject $H_0$. The $95\,\%$ interval is the same for both of you (it depends only on the data and the confidence level); instead of it, your colleague would use the wider $99\,\%$ interval, which still contains $\mu_0$. The decision depends on $\alpha$, but the $p$-value does not.
:::

## Rešeni primeri

### Example 1 (easier)

With a pendulum you measure the gravitational acceleration twenty-five times. The mean is $\bar x = 9.790\,\mathrm{m/s^2}$. From the specifications of the measuring equipment you know that the standard deviation of a single measurement is $\sigma = 0.050\,\mathrm{m/s^2}$. Find the $95\,\%$ confidence interval for the true value.

**Podatki:** $n = 25$, $\bar x = 9.790\,\mathrm{m/s^2}$, $\sigma = 0.050\,\mathrm{m/s^2}$ (known), $1 - \alpha = 0.95$, $z_{0.975} = 1.960$
**Iščemo:** the confidence interval for $\mu$

:::formula
$\bar x \pm z_{1-\alpha/2}\,\dfrac{\sigma}{\sqrt n}$
:::

**Rešitev:**

1. Standard error: $\sigma/\sqrt n = 0.050/5\,\mathrm{m/s^2} = 0.010\,\mathrm{m/s^2}$.
2. Half-width: $1.960 \cdot 0.010\,\mathrm{m/s^2} \approx 0.020\,\mathrm{m/s^2}$.
3. Interval: $9.790 \pm 0.020$, that is, $[9.770, 9.810]\,\mathrm{m/s^2}$.
4. Answer: the $95\,\%$ confidence interval for $g$ is $[9.770, 9.810]\,\mathrm{m/s^2}$. The table value $9.81\,\mathrm{m/s^2}$ is just above the upper limit (unrounded $9.8096\,\mathrm{m/s^2}$), so a two-sided test at $\alpha = 0.05$ would only just reject it ($z = -2.0$).

### Example 2

You measure the spring constant eight times by the static method: $24.8$; $25.3$; $25.1$; $24.6$; $25.4$; $25.0$; $24.9$ and $25.2\,\mathrm{N/m}$. You do not know the standard deviation of the method. Find the $95\,\%$ confidence interval for the true constant. The measurements are approximately normal.

**Podatki:** $n = 8$, measurements above, $\sigma$ unknown, $1 - \alpha = 0.95$, $t_{7,\,0.975} = 2.365$
**Iščemo:** $\bar x$, $s$, the confidence interval for $\mu$

:::formula
$\bar x = \dfrac{1}{n}\sum x_i$, $s^2 = \dfrac{1}{n-1}\sum(x_i - \bar x)^2$, interval $\bar x \pm t_{n-1,\,1-\alpha/2}\,\dfrac{s}{\sqrt n}$
:::

**Rešitev:**

1. Mean: the sum is $200.3\,\mathrm{N/m}$, so $\bar x = 200.3/8 \approx 25.04\,\mathrm{N/m}$.
2. The sum of the squared deviations is approximately $0.499\,\mathrm{(N/m)^2}$, so $s^2 \approx 0.499/7 \approx 0.0713$ and $s \approx 0.267\,\mathrm{N/m}$.
3. Since we estimate $\sigma$, we use $t$ with $7$ degrees of freedom. Standard error: $s/\sqrt 8 \approx 0.0944\,\mathrm{N/m}$.
4. Half-width: $2.365 \cdot 0.0944 \approx 0.223\,\mathrm{N/m}$.
5. Interval: $25.04 \pm 0.22$, that is, $[24.81, 25.26]\,\mathrm{N/m}$.
6. Answer: the $95\,\%$ confidence interval for the spring constant is approximately $[24.81, 25.26]\,\mathrm{N/m}$. With $z = 1.96$ instead of $t$ the interval would be too narrow by about $17\,\%$.

### Example 3 (harder)

Twelve measurements of the gravitational acceleration with a pendulum give (in $\mathrm{m/s^2}$): $9.78$; $9.83$; $9.76$; $9.80$; $9.79$; $9.75$; $9.82$; $9.77$; $9.78$; $9.81$; $9.76$ and $9.79$. At significance level $0.05$, test whether the true value of the experiment differs from $9.81\,\mathrm{m/s^2}$. Estimate the $p$-value, find the $95\,\%$ confidence interval and check the duality. What do you conclude about the experiment?

**Podatki:** $n = 12$, measurements above, $\mu_0 = 9.81\,\mathrm{m/s^2}$, $\alpha = 0.05$, $t_{11,\,0.975} = 2.201$, $t_{11,\,0.995} = 3.106$
**Iščemo:** the decision about $H_0$, an estimate of $p$, the confidence interval

:::formula
$H_0\colon \mu = \mu_0$, $H_1\colon \mu \neq \mu_0$; $t = \dfrac{\bar x - \mu_0}{s/\sqrt n}$; reject if $|t| > t_{n-1,\,1-\alpha/2}$; interval $\bar x \pm t_{n-1,\,1-\alpha/2}\,s/\sqrt n$
:::

**Rešitev:**

1. Hypotheses: $H_0\colon \mu = 9.81\,\mathrm{m/s^2}$ (the experiment has no systematic error), $H_1\colon \mu \neq 9.81\,\mathrm{m/s^2}$. Two-sided, because the error can go in either direction.
2. Mean: the sum is $117.44$, so $\bar x = 117.44/12 \approx 9.7867\,\mathrm{m/s^2}$.
3. The sum of the squared deviations is approximately $0.006867$, so $s = \sqrt{0.006867/11} \approx 0.0250\,\mathrm{m/s^2}$.
4. Standard error: $s/\sqrt{12} \approx 0.0250/3.464 \approx 0.00721\,\mathrm{m/s^2}$.
5. Test statistic: $t = (\bar x - 9.81)/(s/\sqrt{12}) \approx -3.24$ (with unrounded $\bar x$ and $s$; with the rounded values $9.7867$ and $0.00721$ we would get $-3.23$).
6. Since $|t| = 3.24 > 2.201$, we reject $H_0$. Since even $3.24 > 3.106$, the two-sided $p$-value is less than $0.01$.
7. Confidence interval: $9.7867 \pm 2.201 \cdot 0.00721$, that is, $9.7867 \pm 0.0159$ or $[9.771, 9.803]\,\mathrm{m/s^2}$.
8. Duality: $9.81$ lies outside the interval, which agrees with the rejection. ✓
9. Answer: the difference from $9.81\,\mathrm{m/s^2}$ is statistically significant ($t \approx -3.24$, $p < 0.01$); the experiment probably has a systematic error that gives too low a value (e.g. too large an amplitude, or a wrongly measured length to the centre of mass). More measurements do not remove this error; they only narrow the interval around the wrong value.

### Example 4: your turn

A manufacturer claims that a detector registers $90\,\%$ of particles. In a calibration experiment with a known source, $500$ particles pass through the detector and it registers $435$ of them. Test the claim at significance level $0.05$ (two-sided).

**Podatki:** $n = 500$, $k = 435$, $p_0 = 0.90$, $\alpha = 0.05$, $z_{0.975} = 1.960$
**Iščemo:** the test statistic $z$ and the decision

:::formula
$\hat p = \dfrac{k}{n}$; $z = \dfrac{\hat p - p_0}{\sqrt{p_0(1 - p_0)/n}}$; reject if $|z| > z_{1-\alpha/2}$
:::

**Rešitev:**

1. Estimate: $\hat p = 435/500 = 0.87$.
2. Standard error under $H_0$: $\sqrt{0.90 \cdot 0.10/500} \approx 0.0134$. (In the test we take $p_0$, because we calculate the distribution under the assumption that $H_0$ is true.)
3. Your turn: calculate $z$, decide, and say what this means for the manufacturer's claim.

:::premisli
What is $z$ and what is the decision?
---
$z = (0.87 - 0.90)/0.0134 \approx -2.24$. Since $|z| > 1.960$, we reject $H_0$; $p \approx 2(1 - \Phi(2.24)) \approx 0.025$. The data show that the efficiency is lower than $90\,\%$. At $\alpha = 0.01$ we would not reject $H_0$.
:::

## Pogoste napake

- **“$p$ is the probability that $H_0$ is true.”** The $p$-value is the probability of data this extreme under the assumption that $H_0$ is true, not the probability of $H_0$ given the data.
- **“We do not reject it, so $H_0$ is true.”** A small sample often fails to detect even large effects (large $\beta$). Correct: the data do not show a difference.
- **$z$ instead of $t$ with a small sample.** When we estimate $\sigma$ by $s$ from a few measurements, the interval with the quantile $z$ is too narrow; use $t_{n-1}$.
- **Standard deviation instead of standard error.** The interval for $\mu$ contains $s/\sqrt n$, not $s$. The interval $\bar x \pm 1.96\,s$ describes the spread of individual measurements, not the precision of the mean.
- **Taking statistical significance for the size of the effect.** With a huge $n$ even a negligible difference is significant. Always give the confidence interval as well; it tells you how large the difference is.

## Povzetek

- The standard error of the mean is $\sigma/\sqrt n$; the mean is (approximately) normal.
- Confidence interval with level $1 - \alpha$: a procedure that captures the parameter in a proportion $1 - \alpha$ of repetitions.
- For $\mu$: $\bar x \pm z_{1-\alpha/2}\,\sigma/\sqrt n$ (known $\sigma$) or $\bar x \pm t_{n-1,\,1-\alpha/2}\,s/\sqrt n$ (unknown $\sigma$, normal measurements).
- For a proportion: $\hat p \pm z_{1-\alpha/2}\sqrt{\hat p(1-\hat p)/n}$; sample size $n \geq (z\sigma/E)^2$.
- Test: $H_0$, $H_1$, test statistic, $\alpha$, critical region or $p$-value; type I error $\alpha$, type II error $\beta$, power $1 - \beta$.
- Duality: a two-sided test rejects $\mu_0$ if and only if $\mu_0$ is outside the confidence interval.

## Za izpit

You must be able to state:

- the definition of a confidence interval and the correct interpretation of the confidence level;
- the construction of the interval for $\mu$ with a pivot for known and unknown $\sigma$, and the conditions (normality, independence, large $n$);
- the definitions of the null and alternative hypotheses, the significance level, the $p$-value, type I and type II errors, and power;
- the theorem on the duality between the test and the interval, with its proof;
- how the sample size affects the width of the interval and the power of the test.

### Problem 1

In measurements of the gravitational acceleration the standard deviation of a single measurement is known, $\sigma = 0.050\,\mathrm{m/s^2}$. We test $H_0\colon \mu = 9.81\,\mathrm{m/s^2}$ against the two-sided alternative at $\alpha = 0.05$. (a) What is the power of the test for $n = 25$ if the true value is $9.79\,\mathrm{m/s^2}$? (b) How many measurements do we need to detect such a deviation ($\delta = 0.020\,\mathrm{m/s^2}$) with power $0.90$? Use $z_{0.975} = 1.960$, $z_{0.90} = 1.2816$, $\Phi(0.04) \approx 0.516$.

**Rešitev:**

1. The test rejects $H_0$ if $|Z| > 1.960$, where $Z = (\bar X - 9.81)/(\sigma/\sqrt n)$.
2. If the true value is $\mu = 9.79$, $Z$ has the distribution $N(-\Delta, 1)$ with $\Delta = \delta\sqrt n/\sigma$.
3. (a) For $n = 25$: $\Delta = 0.020 \cdot 5/0.050 = 2.0$.
4. Power: $P(Z < -1.960) + P(Z > 1.960) = \Phi(-1.960 + 2.0) + \Phi(-1.960 - 2.0) \approx \Phi(0.04) + \Phi(-3.96) \approx 0.516 + 0.00004 \approx 0.516$.
5. With $25$ measurements we detect such a deviation in only about half of the experiments.
6. (b) Power $0.90$ (we neglect the other tail): $\Phi(\Delta - 1.960) = 0.90$, that is, $\Delta - 1.960 = 1.2816$ and $\Delta = 3.2416$.
7. From $\Delta = \delta\sqrt n/\sigma$: $n = (\Delta\sigma/\delta)^2 = (3.2416 \cdot 0.050/0.020)^2 \approx 8.104^2 \approx 65.7$.
8. Answer: (a) the power is about $0.52$; (b) we need at least $66$ measurements. The formula $n = \left((z_{1-\alpha/2} + z_{1-\beta})\,\sigma/\delta\right)^2$ holds in general.

### Problem 2

Give a precise definition of a confidence interval with level $1 - \alpha$ and, using a pivot, derive the interval for the mean of a normal distribution with unknown $\sigma$. State all the assumptions. Then prove that the two-sided $t$-test at significance level $\alpha$ rejects $H_0\colon \mu = \mu_0$ if and only if $\mu_0$ is not in this interval. Explain, with justification, whether for the same data the $99\,\%$ interval is wider or narrower than the $95\,\%$ one.

**Rešitev:**

1. Definition: $[L, U]$, functions of the sample, with $P(L \leq \theta \leq U) = 1 - \alpha$ for all $\theta$.
2. Assumptions: $X_1, \dots, X_n$ independent, $N(\mu, \sigma)$; $\mu$ and $\sigma$ unknown; $n \geq 2$.
3. Pivot: by Gosset's theorem, $T = (\bar X - \mu)/(S/\sqrt n)$ has the distribution $t_{n-1}$, which does not contain $\mu$ or $\sigma$.
4. By symmetry, $P(-t_{n-1,\,1-\alpha/2} \leq T \leq t_{n-1,\,1-\alpha/2}) = 1 - \alpha$.
5. We solve for $\mu$: with probability $1 - \alpha$, $\bar X - t_{n-1,\,1-\alpha/2}\,S/\sqrt n \leq \mu$ and $\mu \leq \bar X + t_{n-1,\,1-\alpha/2}\,S/\sqrt n$ hold simultaneously.
6. Duality: we do not reject $H_0$ when $|\bar x - \mu_0|/(s/\sqrt n) \leq t_{n-1,\,1-\alpha/2}$; this is equivalent to $\mu_0 \in [\bar x - t\,s/\sqrt n,\ \bar x + t\,s/\sqrt n]$.
7. The $99\,\%$ interval uses $t_{n-1,\,0.995} > t_{n-1,\,0.975}$, so it is wider: we pay for greater certainty with a less precise statement.

### Problem 3

We compare two thermometers on six samples; the differences (thermometer A minus thermometer B) are $0.3$; $0.1$; $0.4$; $0.2$; $0.5$ and $0.3\,\mathrm{K}$. Do the thermometers measure differently? Use $\alpha = 0.05$ and $t_{5,\,0.975} = 2.571$. Explain why this test is better than comparing the means of the two thermometers as independent samples.

**Rešitev:**

1. The measurements are paired (the same sample), so we analyse the differences $d_i$: $H_0\colon \mu_d = 0$, $H_1\colon \mu_d \neq 0$.
2. $\bar d = 1.8/6 = 0.30\,\mathrm{K}$.
3. Squared deviations: $0$; $0.04$; $0.01$; $0.01$; $0.04$; $0$, sum $0.10$; $s_d = \sqrt{0.10/5} \approx 0.141\,\mathrm{K}$.
4. $t = 0.30/(0.141/\sqrt 6) \approx 0.30/0.0577 \approx 5.20$.
5. $|t| = 5.20 > 2.571$: we reject $H_0$. The $95\,\%$ interval for $\mu_d$ is $0.30 \pm 2.571 \cdot 0.0577 \approx 0.30 \pm 0.15$, that is, $[0.15, 0.45]\,\mathrm{K}$.
6. The paired test removes the differences between the samples (one is warmer, another cooler), which in a comparison of independent samples would increase the spread and hide a small systematic offset.
7. Answer: thermometer A reads systematically higher, by about $0.3\,\mathrm{K}$ (between $0.15$ and $0.45\,\mathrm{K}$).

## Drugače: Z analogijo

**A confidence interval as a ring toss.** The true parameter is a peg driven into the ground that you cannot see. Each sample is one throw of a ring. You cannot say that the peg is inside a ring that has already landed “with probability $95\,\%$”: the peg is either inside or not. But you can say that your way of throwing succeeds in $95\,\%$ of throws. A larger ring (a higher confidence level) succeeds more often but tells you less precisely where the peg is. A better thrower (more measurements) succeeds just as often with a smaller ring.

**A hypothesis test as a trial in court.** $H_0$ is “the defendant is innocent”. The data are the evidence. We convict only if the evidence is so strong that it would be very unlikely if the defendant were innocent ($p \leq \alpha$). A type I error is convicting an innocent person, a type II error is acquitting a guilty one. An acquittal does not mean proven innocence, only too little evidence. A stricter judge (smaller $\alpha$) convicts an innocent person less often but acquits a guilty one more often.

## Drugače: Uporaba v stroki

**Safety and risk.** When a company introduces a new safety procedure, it uses a one-sided test to check whether the frequency of accidents has decreased; for rare events we use the Poisson model and a confidence interval for the frequency. In a risk assessment the designer gives the upper limit of the confidence interval for the probability of failure, not just the point estimate.

**Physics experiments.** In particle physics the threshold for a “discovery” is very strict, five standard deviations ($p \approx 3 \cdot 10^{-7}$), because in large data sets we search in many places at once and would get a great many false discoveries with $\alpha = 0.05$. In practice the result of a measurement is given as a value with its standard uncertainty; an interval with coverage factor $2$ corresponds to approximately $95\,\%$.

**Quality and the laboratory.** Control charts in production are successive hypothesis tests: the limits of the chart are $\mu_0 \pm 3\sigma/\sqrt n$. When validating an analytical method, we use a $t$-test to check whether the result for a reference material differs from the certified value.

## Drugače: Korak za korakom s številkami

Five measurements of a resistance: $99.6$; $100.4$; $100.1$; $99.8$ and $100.6\,\Omega$. Does the true value differ from the nominal $100.0\,\Omega$? ($\alpha = 0.05$, $t_{4,\,0.975} = 2.776$.)

1. **Hypotheses:** $H_0\colon \mu = 100.0\,\Omega$, $H_1\colon \mu \neq 100.0\,\Omega$.
2. **Mean:** the sum is $500.5\,\Omega$, $\bar x = 500.5/5 = 100.1\,\Omega$.
3. **Deviations from the mean:** $-0.5$; $0.3$; $0$; $-0.3$; $0.5$; squares $0.25$; $0.09$; $0$; $0.09$; $0.25$, sum $0.68$.
4. **Standard deviation:** $s = \sqrt{0.68/4} = \sqrt{0.17} \approx 0.412\,\Omega$.
5. **Standard error:** $s/\sqrt 5 \approx 0.412/2.236 \approx 0.184\,\Omega$.
6. **Test statistic:** $t = (100.1 - 100.0)/0.184 \approx 0.54$.
7. **Decision:** $|t| = 0.54 < 2.776$, we do not reject $H_0$.
8. **Interval:** $100.1 \pm 2.776 \cdot 0.184 \approx 100.1 \pm 0.51$, that is, $[99.59, 100.61]\,\Omega$; it contains $100.0$, which agrees with the decision.
9. **Meaning:** the data do not show a deviation, but the interval is wide; with only five measurements we could easily miss even a deviation of $0.4\,\Omega$ (that is only about $2.2$ standard errors, less than the critical value $2.776$).

## Preveri se

? Which quantity does not belong in the same group as the other three?
- the significance level $\alpha$
~ $\alpha$ is the probability of a type I error, a probability that describes the decision procedure, like the others.
- the power of the test $1 - \beta$
~ Power is the probability that the test rejects a false $H_0$; it is a probability of the procedure, just like $\alpha$ and $\beta$.
+ the sample mean $\bar x$
- the probability of a type II error $\beta$
~ $\beta$ describes the procedure: how often the test misses a real effect.
> $\alpha$, $\beta$ and $1 - \beta$ are probabilities that describe the test. $\bar x$ is a value calculated from the data.

? From $n = 16$ measurements we get $\bar x = 50.0$, with known $\sigma = 4.0$. What is the $95\,\%$ confidence interval for $\mu$?
- $[42.2, 57.8]$
~ You used $\sigma$ instead of the standard error $\sigma/\sqrt n$; this is the range of individual measurements.
+ $[48.04, 51.96]$
- $[49.51, 50.49]$
~ You divided by $n$ instead of by $\sqrt n$; the standard error is $4.0/4 = 1.0$, not $0.25$.
> $\sigma/\sqrt n = 4.0/4 = 1.0$; $1.96 \cdot 1.0 = 1.96$; interval $50.0 \pm 1.96$.

? A researcher increases the number of measurements from $25$ to $100$, and everything else stays the same. What happens?
+ The confidence interval narrows to half its width, and the power of the test increases.
- The confidence interval narrows to a quarter of its width.
~ The width is proportional to $1/\sqrt n$; four times as many measurements give an interval half as wide.
- The significance level $\alpha$ decreases.
~ We choose $\alpha$ ourselves and it does not depend on $n$. With a larger $n$, it is $\beta$ that decreases.
> The standard error $\sigma/\sqrt n$ is halved, so the interval is half as wide, and at the same $\alpha$ the test detects a real difference more often.

? Which step of the solution is wrong? Problem: $8$ measurements, $\bar x = 25.04$, $s = 0.267$; the $95\,\%$ interval for $\mu$. (1) Standard error $0.267/\sqrt 8 \approx 0.0944$. (2) Since $\sigma$ is unknown, I take the quantile $z_{0.975} = 1.96$. (3) Interval $25.04 \pm 0.185$.
- step 1
~ $s/\sqrt n = 0.267/2.828 \approx 0.0944$ is correct.
+ step 2
- step 3
~ Step 3 only applies the quantile from step 2 consistently; the mistake is in the choice of quantile.
> With unknown $\sigma$ and a small sample we must take $t_{7,\,0.975} = 2.365$. The correct interval is $25.04 \pm 0.223$; with $z$ it is too narrow.

? After introducing new protective equipment, a construction site recorded hand injuries for half a year. A test comparing this with the earlier period gives $p = 0.21$. The manager concludes: “The equipment does not work.” Which is correct?
- The manager is right: $p > 0.05$ proves that there is no effect.
~ Not rejecting $H_0$ is not a proof of $H_0$. With few injuries the test has low power.
- The equipment works with probability $79\,\%$.
~ $1 - p$ is not the probability that an effect exists; $p$ is not the probability of a hypothesis.
+ The data are not sufficient for a conclusion about the effect; longer observation or a confidence interval for the reduction is needed.
> $p = 0.21$ only means that we would often get such a difference even without any effect. A confidence interval for the change in frequency tells us whether both useful and negligible effects are plausible.

:::simboli
\mu | expected (true) value | | – | population parameter
\mu_0 | value from the null hypothesis | | –
\mu_d | expected value of the difference | | K
\sigma | standard deviation of a single measurement | | –
\sigma_{\bar X} | standard error of the mean | \sigma_{\bar X} = \frac{\sigma}{\sqrt n} | –
n | sample size | | –
\bar X | sample mean (random variable) | \bar X = \frac{1}{n}\sum X_i | –
\bar x | calculated mean | \bar x = \frac{1}{n}\sum x_i | –
\bar d | mean of the differences | | K
x_i | the i-th measurement | | –
s | sample standard deviation | s^2 = \frac{1}{n-1}\sum(x_i - \bar x)^2 | –
s_d | standard deviation of the differences | | K
S | sample standard deviation (random variable) | | –
\alpha | significance level | | – | probability of a type I error
\beta | probability of a type II error | | –
\theta | parameter | | –
L, U | lower and upper limits of the interval | | –
Z | standardised mean | Z = \frac{\bar X - \mu}{\sigma/\sqrt n} | – | $N(0, 1)$
z | test statistic for a proportion | z = \frac{\hat p - p_0}{\sqrt{p_0(1 - p_0)/n}} | –
z_{1-\alpha/2} | quantile of the standard normal distribution | | – | $\Phi(z) = 1 - \alpha/2$
T | Student's statistic | T = \frac{\bar X - \mu}{S/\sqrt n} | – | $t$ with $n-1$ degrees of freedom
t | calculated test statistic | t = \frac{\bar x - \mu_0}{s/\sqrt n} | –
t_{n-1,\,1-\alpha/2} | quantile of Student's distribution | | –
t_{n-1,\,1-\alpha} | one-sided quantile of Student's distribution | | –
\Phi | distribution function of $N(0, 1)$ | | –
\hat p | estimate of the proportion | \hat p = \frac{k}{n} | –
p_0 | proportion from the null hypothesis | | –
p | proportion (parameter) | | –
k | number of successes | | –
E | permitted half-width of the interval | | –
\delta | deviation of the true value from $\mu_0$ | | m/s^2
H_0 | null hypothesis | | –
H_1 | alternative hypothesis | | –
P | probability | | –
N | normal distribution | | – | $N(\mu, \sigma)$
:::
