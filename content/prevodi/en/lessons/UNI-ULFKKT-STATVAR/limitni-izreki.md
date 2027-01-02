---
izvirnik: 21acfcc3f033
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the end of the 17th century, Jakob Bernoulli came across a problem unknown to dice and cards. With a die, we count the probability from symmetry. But what is the probability that a person will live to be 60? There is no symmetry here, so all that is left is counting cases. Insurance companies and government offices needed exactly such numbers. Bernoulli therefore wanted to **prove** that the proportion in a long series of observations really does approach the unknown probability. The proof was published in 1713, after his death.

Abraham de Moivre then asked a more precise question: how large is a typical deviation? While calculating binomial probabilities for a large number of trials, he found the bell-shaped curve.

Today both answers are used wherever we draw conclusions from repetition: in measuring the current in a circuit, the proportion of infected animals, the load on a server, and a radiation alarm. The first tells us why averaging works, the second how much we may trust it.

## Razlaga

### One example from start to finish: fall time

A student uses a hand-held stopwatch to measure the fall time of a small ball. The true time $\mu$ is unknown. A single measurement has expected value $\mu$ and standard deviation $\sigma = 0.2\,\mathrm{s}$. The measurements are independent. How many does she need so that, with a probability of at least 0.95, the mean deviates from $\mu$ by less than $0.1\,\mathrm{s}$?

**First step: the mean fluctuates less.** For the mean $\bar X_n$ of the measurements $X_1, \dots, X_n$, the rules for expected value and variance give

$$E(\bar X_n) = \mu$$

$$D(\bar X_n) = \frac{n\sigma^2}{n^2} = \frac{\sigma^2}{n}$$

$$\sigma(\bar X_n) = \frac{\sigma}{\sqrt{n}}$$

| $n$ measurements | standard deviation of the mean |
|---|---|
| 1 | 0.2 s |
| 4 | 0.1 s |
| 25 | 0.04 s |
| 100 | 0.02 s |

:::premisli
The student has 25 measurements and would like to halve the uncertainty of the mean. A classmate suggests that she should double the number of measurements. Why is this not enough, and how many more does she really have to add?
---
Another 75. The standard deviation falls with the square root of $n$, so half the uncertainty requires four times as many measurements, 100 in total. Doubling to 50 would reduce the standard deviation only by a factor of $\sqrt{2}$.
:::

**Second step: from standard deviation to probability.** We know nothing about the shape of the distribution. Even so, we can bound the probability of a large deviation.

**Theorem (Chebyshev's inequality).** If $Y$ has an expected value and a finite variance, then for every $\varepsilon > 0$

$$P(|Y - E(Y)| \ge \varepsilon) \le \frac{D(Y)}{\varepsilon^2}$$

**Proof.** Let $I = 1$ if $|Y - E(Y)| \ge \varepsilon$, and $I = 0$ otherwise. We always have $\varepsilon^2 I \le (Y - E(Y))^2$: for $I = 1$ by the definition of the event, for $I = 0$ because a square is not negative. We take the expected values of both sides and obtain $\varepsilon^2 P(|Y - E(Y)| \ge \varepsilon) \le D(Y)$. $\blacksquare$

**Third step: we substitute.** For the stopwatch, $D(\bar X_n) = \frac{0.04}{n}$ and $\varepsilon = 0.1$. The probability of too large a deviation is at most $\frac{0.04}{0.01\,n} = \frac{4}{n}$. The condition $\frac{4}{n} \le 0.05$ gives $n \ge 80$. Eighty measurements are certainly enough.

### Generalisation: the law of large numbers

The calculation above is not tied to the stopwatch. For every $\varepsilon$ the bound $\frac{\sigma^2}{n\varepsilon^2}$ tends to 0 as $n$ grows.

**Theorem (weak law of large numbers).** Let $X_1, X_2, \dots$ be independent random variables with the same expected value $\mu$ and the same finite variance $\sigma^2$. Then for every $\varepsilon > 0$

$$\lim_{n \to \infty} P(|\bar X_n - \mu| \ge \varepsilon) = 0$$

We say that $\bar X_n$ **converges to $\mu$ in probability**.

**Proof.** Because of independence, $D(\bar X_n) = \frac{\sigma^2}{n}$. By Chebyshev's inequality

$$0 \le P(|\bar X_n - \mu| \ge \varepsilon) \le \frac{\sigma^2}{n\varepsilon^2}$$

The right-hand side tends to 0, so the probability tends to 0 as well. $\blacksquare$

**Corollary (Bernoulli).** We repeat an experiment independently, and the event $A$ has probability $p$ each time. Let $X_i = 1$ if the event $A$ occurs in the $i$th trial, and 0 otherwise. Then $\mu = p$, and the mean is the **relative frequency** $\frac{S_n}{n}$, where $S_n = X_1 + \dots + X_n$ is the number of successes. The relative frequency converges in probability to $p$. This is what Bernoulli was looking for.

:::premisli
In the first 10 trials a detector registered 10 particles, although the probability of detection is $0.5$. Why does the law of large numbers not mean that it will now register fewer for a while?
---
The trials are independent and the detector has no memory. The surplus of 5 detections is not corrected, it is diluted: after the next 1000 trials the expected proportion is $\frac{510}{1010} \approx 0.505$. It is the proportion that evens out, not the number.
:::

### The shape of the fluctuation: the central limit theorem

Chebyshev does not know the shape of the distribution, so he is cautious. Let us see what shape arises when we add. The rounding error on the display of a measuring instrument is uniform. Let us add up one, two or many such errors and standardise the sum (subtract the expected value, divide by the standard deviation):

:::risba graf
opis: Three densities of standardised sums. For one error the density is a horizontal line at height 0.29 between −1.73 and 1.73. For two it is a triangle with its peak of 0.41 above 0 and base vertices at −2.45 and 2.45. The normal curve is bell-shaped, with a peak of 0.40, and already fits the triangle well.
x: -4 .. 4 | 1 | z
y: 0 .. 0,5 | 0,1 | density
črta: -1,7321; 0 -> -1,7321; 0,2887 -> 1,7321; 0,2887 -> 1,7321; 0 | siva
črta: -2,4495; 0 -> 0; 0,4082 -> 2,4495; 0 | oranžna črtkano
f: 0,39894*exp(-x^2/2) | modra debelo
napis: -2,5; 0,29 | n = 1 | sredina | siva
napis: 1,7; 0,42 | n = 2 (črtkano) | sredina | oranžna
napis: 2,9; 0,12 | normal | sredina | modra
podnapis: Standardised sum of one and two errors, and the normal curve
:::

One error is flat, two give a triangle, and with more terms the sum gets even closer to the normal curve. What is surprising is that this happens almost regardless of the initial shape.

**Theorem (central limit theorem, CLT).** Let $X_1, X_2, \dots$ be independent and **identically distributed** with expected value $\mu$ and finite variance $\sigma^2 > 0$. For every real number $z$

$$\lim_{n \to \infty} P\left(\frac{S_n - n\mu}{\sigma\sqrt{n}} \le z\right) = \Phi(z)$$

where $\Phi$ is the cumulative distribution function of the standard normal distribution. We say that the standardised sum **converges in distribution** (the proof is sketched in “More precisely”).

In practice, for sufficiently large $n$ we use the approximations (the brackets contain the expected value and the standard deviation)

$$S_n \approx N(n\mu,\ \sigma\sqrt{n})$$

$$\bar X_n \approx N\left(\mu,\ \frac{\sigma}{\sqrt{n}}\right)$$

**When is $n$ large enough?** There is no general limit. A common guideline is $n \ge 30$; for symmetric distributions that do not produce rare large deviations, less is often enough, while for strongly asymmetric ones we usually need more. For the binomial distribution (the de Moivre–Laplace theorem) we usually require $np \ge 10$ and $n(1-p) \ge 10$.

A strongly asymmetric example is the time a server takes to process one request: exponential, with an expected value and standard deviation of 2 ms. In the diagram, increase $n$ and compare the graphs. The first shows where the mean is heading, the second what shape its fluctuation has.

:::skica povprecja/oblika
opis: Interactive diagram with two graphs of the density of the mean of n exponential times with an expected value of 2 ms. The student changes n from 1 to 100. In milliseconds the curve narrows around 2, and the standard deviation falls from 2 ms to 0.2 ms. In standard deviations the width stays the same, while the asymmetric curve approaches the normal one. The area to the right of 1.5 standard deviations is 0.082 for n = 1 and 0.072 for n = 100; under the normal curve it is 0.067.
:::

**Continuity correction.** The binomial variable $X$ takes only integer values, the normal one takes all values. The bar at the integer $k$ extends from $k - 0.5$ to $k + 0.5$, so

$$P(X \ge k) \approx 1 - \Phi\left(\frac{k - 0.5 - np}{\sqrt{np(1-p)}}\right)$$

**Back to the stopwatch.** With the CLT we require $1.96 \cdot \frac{0.2}{\sqrt{n}} \le 0.1$, because $\Phi(1.96) = 0.975$ and 0.025 is left outside on each side. We obtain $\sqrt{n} \ge 3.92$ and $n \ge 15.4$, so 16 measurements instead of 80. Since 16 is a small number, this is only an estimate: it holds if the distribution of the mean is already close enough to normal. Symmetry of the errors alone does not guarantee this. Chebyshev needs no such assumption, so 80 is a proven bound, whereas 16 is not.

## Rešeni primeri

Values: $\Phi(1.19) = 0.8830$; $\Phi(1.5) = 0.9332$; $\Phi(1.96) = 0.975$; $\Phi(2) = 0.9772$.

### Example 1: the mean of a hundred current measurements

A current sensor in a power supply is noisy: a single measurement of the current has expected value $\mu$ and standard deviation $0.5\,\mathrm{mA}$. We measure the current independently 100 times. What is the probability that the mean is less than $0.1\,\mathrm{mA}$ away from $\mu$?

**Podatki:** $\sigma = 0.5\,\mathrm{mA}$, $n = 100$, deviation limit $\varepsilon = 0.1\,\mathrm{mA}$
**Iščemo:** $P(|\bar X_n - \mu| < \varepsilon)$

:::formula
$z = \frac{\varepsilon}{\sigma/\sqrt{n}}$

$P(|\bar X_n - \mu| < \varepsilon) \approx 2\Phi(z) - 1$
:::

**Rešitev:**

1. The standard deviation of the mean is $\frac{0.5}{\sqrt{100}} = 0.05$ (in mA).
2. The limit is $z = \frac{0.1}{0.05} = 2$ standard deviations away.
3. The normal curve is symmetric, so $2 \cdot 0.9772 - 1 = 0.9544$.
4. Answer: the probability is about 0.954.

### Example 2: accumulation of rounding errors

A bank calculates the interest on 300 accounts and rounds each amount to a whole cent. A program then adds up the rounded amounts. The rounding errors are independent and uniform on $[-0.5, 0.5]$ cents. What is the probability that the sum differs from the exact one by more than 10 cents?

**Podatki:** $n = 300$, error $X_i$ uniform on $[-0.5, 0.5]$ cents, limit 10 cents
**Iščemo:** $P(|S_n| > 10)$

:::formula
Uniform: $\mu = \frac{a+b}{2}$, $\sigma^2 = \frac{(b-a)^2}{12}$

$S_n \approx N(n\mu, \sigma\sqrt{n})$
:::

**Rešitev:**

1. A single error has $\mu = 0$ and $\sigma^2 = \frac{1}{12}$ (the interval has length 1).
2. For independent variables the variances add up: $D(S_n) = \frac{300}{12} = 25$, so the standard deviation of the sum is 5 cents.
3. $z = \frac{10}{5} = 2$. We take both tails into account: $2 \cdot (1 - 0.9772) = 0.0456$.
4. Answer: the probability is about 0.046. In the worst case the error would be 150 cents, but that is practically impossible.

### Example 3: infected ticks (exam level)

Biologists collect ticks in a meadow and use a molecular test to find out which of them carry borrelia (the bacterium that causes Lyme disease). Each tick is independently infected with probability $p$.

a) Let $p = 0.2$. What is the probability that at least 90 of 400 ticks are infected?

b) Now $p$ is not known. What is the smallest number of ticks we have to examine so that, with a probability of at least 0.95, the relative frequency differs from $p$ by at most 0.02, whatever $p$ is? Compare the CLT and Chebyshev estimates.

**Podatki:** a) $n = 400$, $p = 0.2$, $k = 90$; b) $\varepsilon = 0.02$, probability at least $0.95$, $p$ unknown
**Iščemo:** a) $P(X \ge 90)$; b) the smallest $n$

:::formula
$z = \frac{k - 0.5 - np}{\sqrt{np(1-p)}}$

$n \ge \frac{1.96^2\,p(1-p)}{\varepsilon^2}$ and $p(1-p) \le \frac{1}{4}$
:::

**Rešitev:**

1. a) $np = 400 \cdot 0.2 = 80$ and $n(1-p) = 320$, both more than 10, so we may use the normal approximation.
2. The standard deviation is $\sqrt{400 \cdot 0.2 \cdot 0.8} = 8$.
3. With the continuity correction: $z = \frac{89.5 - 80}{8} \approx 1.19$.
4. The required probability is
   $$\begin{aligned}P(X \ge 90) &\approx 1 - 0.8830 \\ &= 0.117\end{aligned}$$
   (the exact binomial value is 0.118).
5. b) The function $p(1-p)$ has its maximum $\frac{1}{4}$ at $p = \frac{1}{2}$. Anyone who takes this worst case has, by the normal approximation, a large enough sample for every $p$.
6. CLT: for $p = \frac{1}{2}$ the standard deviation of the proportion is $\frac{1}{2\sqrt{n}}$. We require
   $$1.96 \cdot \frac{1}{2\sqrt{n}} \le 0.02$$
   so $\sqrt{n} \ge \frac{1.96}{0.04} = 49$ and $n \ge 49^2 = 2401$.
7. Chebyshev: $\frac{1}{4n \cdot 0.02^2} \le 0.05$ gives $n \ge \frac{1}{4 \cdot 0.0004 \cdot 0.05} = 12500$.
8. Answer: a) about 0.117; b) 2401 ticks by the CLT, 12 500 by Chebyshev. Chebyshev's bound is proved for every $n$, the CLT estimate is an approximation.

### Example 4: your turn

A server processes requests one after another. The processing times are independent and exponential with an expected value of 2 ms. What is the probability that processing 100 requests takes more than 230 ms?

**Podatki:** $E(X_i) = 2\,\mathrm{ms}$, exponential distribution, $n = 100$, limit 230 ms
**Iščemo:** $P(S_n > 230)$

:::formula
Exponential: $\sigma = \mu$

$z = \frac{s - n\mu}{\sigma\sqrt{n}}$
:::

**Rešitev:**

1. For the exponential distribution the standard deviation equals the expected value, so $\sigma = 2\,\mathrm{ms}$.
2. The sum has expected value $100 \cdot 2 = 200$ and standard deviation $2 \cdot \sqrt{100} = 20$ (in ms).
3. Standardise the limit and read off the probability:

:::premisli
What is the probability? Do you need a continuity correction?
---
The limit is at $z = \frac{230 - 200}{20} = 1.5$, so

$$\begin{aligned}P(S_n > 230) &\approx 1 - 0.9332 \\ &= 0.0668\end{aligned}$$

There is no correction, because time is a continuous quantity.
:::

## Pogoste napake

- **“It has to even out.”** After a run of failures, some people expect more successes because the proportion is supposed to correct itself. The law of large numbers is about the proportion for large $n$, not about the next trial.
- **Dividing by $n$ instead of $\sqrt{n}$.** The variance of the mean is $\frac{\sigma^2}{n}$, so the standard deviation is $\frac{\sigma}{\sqrt{n}}$. For a standard deviation ten times smaller you need a hundred times as many measurements.
- **“For large $n$ the data are normal.”** The individual data keep their own distribution. What becomes normal is the distribution of the **sum** or the **mean**.
- **Mixing up the sum and the mean.** The standard deviation of the sum is $\sigma\sqrt{n}$ and increases, the standard deviation of the mean decreases. Before calculating, write down which quantity you are standardising.
- **Using the theorems without their conditions.** The mean of measurements with the same zero offset approaches not the true value but the shifted one. More repetitions do not remove a systematic error.

## Povzetek

- The **mean** of $n$ independent measurements has expected value $\mu$ and standard deviation $\frac{\sigma}{\sqrt{n}}$.
- **Chebyshev's inequality** holds for every distribution with a finite variance:
$$P(|Y - E(Y)| \ge \varepsilon) \le \frac{D(Y)}{\varepsilon^2}$$
- **Law of large numbers:** $\bar X_n$ converges in probability to $\mu$, and the relative frequency to $p$.
- **Central limit theorem:** for independent, identically distributed variables with a finite positive variance, for large $n$
$$S_n \approx N(n\mu,\ \sigma\sqrt{n})$$
- **Continuity correction:** for integer-valued variables, shift the limit by 0.5.
- **Systematic errors** are not removed by repetition.

## Za izpit

You must be able to state:

- Chebyshev's inequality with its conditions and proof;
- the weak law of large numbers with its conditions and proof, and Bernoulli's corollary;
- the central limit theorem with its conditions (independence, identical distribution, $0 < \sigma^2 < \infty$);
- the difference: the law tells us **where** the mean is heading, the CLT **how** it fluctuates around that value;
- when and why you use the continuity correction.

### Task 1

A safety engineer is setting up a radiation detector at the entrance to a scrap metal collection centre. Because of the natural background, the detector counts a Poisson number of pulses, 4 per second on average. A hidden weak source adds 0.5 pulses per second on average.

a) We measure for 100 s. What is the smallest number of pulses $c$ at which the alarm should be triggered so that the probability of a false alarm (without a source) is at most 0.01? Use the continuity correction.

b) What is the probability that this alarm detects the source?

c) How long do we have to measure for the probability of a false alarm to be 0.01 and the probability of detection 0.95? Neglect the correction.

Values: $\Phi(2.326) = 0.99$; $\Phi(1.645) = 0.95$; $\Phi(0.12) = 0.5478$.

**Rešitev:**

1. The number of pulses in 100 s is the sum of 100 independent Poisson numbers for 1 s each, so the CLT applies. For the Poisson distribution the expected value and the variance are equal.
2. a) Without a source the expected value is $4 \cdot 100 = 400$ and the standard deviation $\sqrt{400} = 20$. Requirement: $\frac{c - 0.5 - 400}{20} \ge 2.326$.
3. It follows that
   $$\begin{aligned}c &\ge 400.5 + 20 \cdot 2.326 \\ &= 447.02\end{aligned}$$
   The smallest integer is $c = 448$.
4. b) With a source the expected value is $4.5 \cdot 100 = 450$ and the standard deviation $\sqrt{450} \approx 21.21$. The limit with the correction, $448 - 0.5$, is at $z = \frac{447.5 - 450}{21.21} \approx -0.12$. The probability of detection is
   $$\begin{aligned}1 - \Phi(-0.12) &= \Phi(0.12) \\ &\approx 0.548\end{aligned}$$
5. c) In a time of $t$ seconds the limit has to lie 2.326 standard deviations above the background mean and 1.645 standard deviations below the mean with a source. So the same limit is both $4t + 2.326\sqrt{4t}$ (false alarm) and $4.5t - 1.645\sqrt{4.5t}$ (detection).
6. We equate them and divide by $\sqrt{t}$:
   $$\begin{aligned}0.5\sqrt{t} &= 2.326 \cdot 2 \\ &\quad + 1.645 \cdot \sqrt{4.5} \\ &\approx 8.142\end{aligned}$$
7. We obtain $\sqrt{t} \approx 16.28$ and $t \approx 265$ s.
8. Answer: an alarm at 448 pulses detects the source in only about 55% of cases; for reliable detection we measure for about 265 s.

### Task 2

State the weak law of large numbers precisely and prove it from Chebyshev's inequality. Show where in the proof you use independence, and say whether it can be weakened. Then apply it: the nitrate concentration in river water has a standard deviation of 3 mg/L in a single sample. According to Chebyshev, how many independent samples are enough for the probability that the mean deviates by at least 1 mg/L to be at most 0.05?

**Rešitev:**

1. Theorem: if $X_1, X_2, \dots$ are independent with the same expected value $\mu$ and the same finite variance $\sigma^2$, then $P(|\bar X_n - \mu| \ge \varepsilon)$ tends to 0 for every $\varepsilon > 0$.
2. By linearity $E(\bar X_n) = \mu$; here we do not need independence.
3. In the variance, independence makes the covariances vanish: $D(\bar X_n) = \frac{1}{n^2} \cdot n\sigma^2 = \frac{\sigma^2}{n}$.
4. Chebyshev's inequality for $Y = \bar X_n$ gives the bound $\frac{\sigma^2}{n\varepsilon^2}$, which tends to 0 for fixed $\varepsilon$. $\blacksquare$
5. We used independence only in point 3, so it is enough for the variables to be pairwise uncorrelated.
6. For the river we need $\frac{3^2}{n \cdot 1^2} \le 0.05$, so $n \ge \frac{9}{0.05} = 180$ samples.
7. Samples taken within the same hour have positive covariances. The variance of the mean is then greater than $\frac{\sigma^2}{n}$, and 180 samples may not be enough.

### Task 3

A random bit generator for encryption keys independently returns 0 and 1, each with probability $\frac{1}{2}$. Let $S_n$ be the number of ones among $n$ bits. Decide, with reasons, whether this statement is correct: “As $n$ grows, the probability that $S_n$ differs from $\frac{n}{2}$ by at most 5 tends to 1.”

**Rešitev:**

1. The statement is wrong. The law of large numbers is about the deviation of the proportion $\frac{S_n}{n}$ from $\frac{1}{2}$, not about the deviation of the number.
2. The variance of the number of ones is $n \cdot \frac{1}{2} \cdot \frac{1}{2} = \frac{n}{4}$, so the standard deviation is $\frac{\sqrt{n}}{2}$ and grows without bound.
3. A deviation of 5 is $5 : \frac{\sqrt{n}}{2} = \frac{10}{\sqrt{n}}$ standard deviations, which tends to 0. Let $\delta > 0$ be arbitrary. Once $\frac{10}{\sqrt{n}} \le \delta$, the required probability is at most the probability that the standardised sum lies in $[-\delta, \delta]$. By the CLT this tends to $2\Phi(\delta) - 1$.
4. For small $\delta$ the number $2\Phi(\delta) - 1$ is arbitrarily close to 0, so the required probability tends to **0**, not to 1.

## Drugače: Z analogijo

Imagine a person in thick fog. Every second they toss a coin and take a step to the left or a step to the right.

- The **position** after $n$ steps is the sum $S_n$. The person slowly moves away from the starting point, but not by $n$ steps, because most of them cancel out. The typical distance is $\sqrt{n}$: about 10 after 100 steps, about 100 after 10 000.
- The **average step** is $\frac{S_n}{n}$. After 100 steps its typical size is 0.1, after 10 000 only 0.01. It tends to 0, and this is the law of large numbers.
- **A crowd of people.** Let a thousand people set off from the same point. After a long time most of them are near the starting point, and fewer and fewer towards the edges. The outline of the crowd is a bell, and this is the central limit theorem.

The fog also explains “evening out”: a person who has strayed 10 steps to the right does not know where the starting point is, and nothing pulls them back. We observe the same random motion of molecules as diffusion.

The analogy has its limits: the steps have to be independent and without a preferred direction. If the wind pushes everyone to the right, the average step approaches the average drift caused by the wind, not 0. This is how a systematic error works.

## Drugače: Uporaba v stroki

- **Microbiology.** The number of colonies (clusters of bacteria, each grown from a single cell) on a culture plate is Poisson. With 100 colonies counted, the relative standard deviation is $\frac{1}{\sqrt{100}} = 10\,\%$, so we add up several plates.
- **Electronics.** An oscilloscope, which plots voltage against time, averages repetitions of the same signal. With 16 repetitions, independent noise is reduced to a quarter.
- **Insurance.** With more independent policies the average loss stabilises. In a flood the losses are not independent, so the theorem does not help there.

## Drugače: Bolj natančno

**Sketch of the proof of the CLT.** Assume that the **moment generating function** $M(t) = E(e^{tY})$ of the standardised variable $Y = \frac{X_i - \mu}{\sigma}$ exists in a neighbourhood of 0. Since $E(Y) = 0$ and $E(Y^2) = 1$, its expansion is $M(t) = 1 + \frac{t^2}{2} + o(t^2)$. Because of independence, the function of the standardised sum is a product of $n$ equal factors:

$$\left(M\left(\frac{t}{\sqrt{n}}\right)\right)^n = \left(1 + \frac{t^2}{2n} + o\left(\frac{1}{n}\right)\right)^n \to e^{t^2/2}$$

The limit is the moment generating function of the standard normal distribution. The continuity theorem tells us that the distribution functions therefore converge as well. The general proof uses characteristic functions, which always exist.

**Rate of convergence.** If $E(|X_i - \mu|^3)$ exists, the error of the normal approximation is at most of order $\frac{1}{\sqrt{n}}$ (the Berry–Esseen inequality). The bound increases with the ratio $\frac{E(|X_i - \mu|^3)}{\sigma^3}$, which is large for strongly asymmetric distributions, so the general guideline $n \ge 30$ is no guarantee.

**The strong law.** For independent, identically distributed variables with expected value $\mu$ we even have $P(\lim \bar X_n = \mu) = 1$. The variance is not needed for this, but the expected value is.

**When everything fails.** The Cauchy distribution has no expected value. The mean of $n$ such independent measurements has exactly the same distribution as a single one, so repetition does not help.

## Preveri se

? Which of the quantities listed does **not** belong with the others, because its distribution is not approximately normal?
- the total number of spots in 200 throws of a die
~ This is the sum of 200 independent, identically distributed numbers with a finite variance, so the CLT applies.
- the mean of 100 exponential times between decays
~ An individual time is not normal, but the mean of a hundred of them already is, approximately.
+ the time to the first decay, if it is measured once
- the number of photons detected out of 1000, if the probability of detection is 0.3
~ This is the sum of 1000 indicators; $np = 300$ and $n(1-p) = 700$ are large enough.
> A single time is not a sum of many contributions. It remains exponentially distributed and strongly asymmetric.

? A single distance measurement has a standard deviation of 0.6 mm. What is the smallest number of independent measurements you need for the standard deviation of the mean to be at most 0.05 mm?
= 144
~ 12 | This is $\sqrt{n}$. You still have to square the ratio $0.6 : 0.05 = 12$.
~ 4 | You took the square root of the ratio 12 ($\sqrt{12} \approx 3.5$) instead of squaring it. The unknown $n$ is under the root, so we square the equation.
> $\sqrt{n} \ge \frac{0.6}{0.05} = 12$, so $n \ge 144$.

? The curves show the densities of the deviation of the mean $d = \bar X_n - \mu$ for two series of measurements with the same instrument. Why is curve B narrower than curve A?
:::risba graf
opis: Two bell-shaped curves centred at 0; the horizontal axis d is the deviation of the mean from the true value. Curve A is wider, dashed, with a peak of 0.4. Curve B is half as wide, solid, with a peak of 0.8.
x: -4 .. 4 | 1 | d
y: 0 .. 1 | 0,2 | density
f: 0,39894*exp(-x^2/2) | oranžna črtkano
f: 0,79788*exp(-2*x^2) | modra debelo
napis: 2,1; 0,2 | A | sredina | oranžna
napis: 0,9; 0,7 | B | sredina | modra
:::
- Series B has twice as many measurements.
~ Twice as many measurements narrow the curve only by a factor of $\sqrt{2} \approx 1.4$, not 2.
+ Series B has four times as many measurements.
- The individual measurements in series B are more precise, because there are more of them.
~ The instrument is the same, so the standard deviation of an individual measurement is the same. Only the standard deviation of the mean is smaller.
> The peak of B is twice as high and the curve half as wide. The standard deviation $\frac{\sigma}{\sqrt{n}}$ halves when $n$ is four times larger.

? For 64 independent measurements with $\sigma = 4$ we are looking for $P(\bar X_n > \mu + 1)$. In which step is the mistake?
- Step 1: $E(\bar X_n) = \mu$.
~ This step is correct: because of linearity the expected value of the mean equals $\mu$.
+ Step 2: the standard deviation of the mean is $4 : 64 = 0.0625$.
- Step 3: we standardise the limit by dividing the deviation 1 by the standard deviation of the mean.
~ The standardisation procedure is correct. Only the number that comes from step 2 is wrong.
- Step 4: the probability is $1 - \Phi(z)$, because we are looking for the right tail.
~ This is true too: $\Phi(z)$ is the area to the left of $z$, but we want the area to the right.
> We have to divide by $\sqrt{64} = 8$: the standard deviation is 0.5, $z = 2$ and the probability is about 0.023.

? Put in order the steps for calculating $P(X \ge k)$ for a binomial distribution using the normal approximation.
1. Check that $np$ and $n(1-p)$ are large enough.
2. Calculate the expected value $np$ and the standard deviation $\sqrt{np(1-p)}$.
3. Because of the integers, shift the limit to $k - 0.5$ and subtract $np$ from it.
4. Divide the difference by the standard deviation to get $z$.
5. Read off $\Phi(z)$ and calculate $1 - \Phi(z)$.
> We check the condition before calculating. We make the correction before dividing by the standard deviation, because 0.5 is expressed in units of the number of successes, not in standard deviations.

:::simboli
X_i, X_1, X_2 | individual measurement or term of the sum | | | the unit is given in the example
X | number of successes (binomial variable) | | –
\bar X_n | mean of $n$ measurements | \bar X_n = \frac{S_n}{n} | | unit of one measurement
S_n | sum of $n$ measurements | S_n = X_1 + \dots + X_n | | unit of one measurement
Y | random variable with a finite variance | | 
E | expected value | | 
D | variance | | | square of the unit of the variable
\mu | expected value of one measurement | \mu = E(X_i) | 
\sigma | standard deviation of one measurement | \sigma = \sqrt{D(X_i)} | 
n | number of measurements or trials | | –
\varepsilon | deviation limit | | | same unit as the measurement
P | probability | | –
c | limit for triggering the alarm | | –
\Phi | cumulative distribution function of the standard normal distribution | | –
z | standardised limit | z = \frac{s - n\mu}{\sigma\sqrt{n}} | – | number of standard deviations from the expected value
s | limit for the sum | | 
N | normal distribution | | | in brackets the expected value and the standard deviation
p | probability of success in one trial | | –
k | integer limit for the number of successes | | –
a, b | endpoints of the interval of the uniform distribution | | 
\delta | arbitrarily small positive number (Task 3) | | –
M | moment generating function | M(t) = E(e^{tY}) | –
t | variable of the moment generating function | | – | in Task 1, $t$ is time
o | term negligible compared with the expression in brackets | | 
e | base of natural logarithms | | –
:::

<<RACUN
resi: 4/n=0.05 | n | 80
vrednost: (1.96*0.2/0.1)^2 | 15.4
vrednost: 510/1010 | 0.505
vrednost: 0.1/(0.5/sqrt(100)) | 2
vrednost: 2*0.9772-1 | 0.9544
vrednost: sqrt(300/12) | 5
vrednost: 2*(1-0.9772) | 0.0456
vrednost: sqrt(400*0.2*0.8) | 8
vrednost: (89.5-80)/8 | 1.19
vrednost: 1-0.8830 | 0.117
vrednost: (1.96/(2*0.02))^2 | 2401
resi: 1/(4*n*0.0004)=0.05 | n | 12500
vrednost: (230-200)/(2*sqrt(100)) | 1.5
vrednost: 1-0.9332 | 0.0668
vrednost: 400.5+20*2.326 | 447.02
vrednost: (447.5-450)/sqrt(450) | -0.12
vrednost: 2.326*2+1.645*sqrt(4.5) | 8.142
vrednost: (2*(2.326*2+1.645*sqrt(4.5)))^2 | 265
vrednost: 3^2/0.05 | 180
vrednost: (0.6/0.05)^2 | 144
vrednost: 1/(4/sqrt(64)) | 2
limita: (1+t^2/(2*n))^n | n | oo | exp(t^2/2)
integral: x^2 | x | -1/2 | 1/2 | 1/12
>>
