---
izvirnik: 6f80e54287d6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

During five days of fieldwork you need at least one rainy day to test a new rain gauge. The forecast says that the probability of rain on each day of next week is $0.2$, and the days are independent of one another. How reliably will you succeed: certainly, with a probability of about two thirds, or barely every other week? Before you read on, make your own estimate.

The tempting calculation $5 \cdot 0.2 = 1$ would promise certainty, but it is wrong. The probability that a day is dry is $0.8$, and the probability that all five are dry is $0.8^5 \approx 0.328$. So there will be at least one rainy day with probability $1 - 0.328 = 0.672$, not with certainty.

From classical probability you already know how to calculate the probability of a single event. With weather, accidents or failures, however, we are interested in a *number*: how many rainy days, how many lightning strikes, how many minutes until the next gust of wind. For such questions we need random variables and a few typical distributions that keep recurring in nature.

## Razlaga

**From an event to a number.** In classical probability you ask “Will it rain on Monday?” and get one probability. Now you ask “How many days of the week will it rain?”. The answer is a number that we do not know in advance. Such a number, which depends on the outcome of an experiment, is called a **random variable** and is denoted by a capital letter, e.g. $X$.

**Definition.** Let $\Omega$ be the set of outcomes of an experiment with probability $P$. A **random variable** is a function $X\colon \Omega \to \mathbb{R}$ for which $\{X \le x\} = \{\omega \in \Omega : X(\omega) \le x\}$ is an event for every $x \in \mathbb{R}$. Its **distribution function** is $F(x) = P(X \le x)$. The function $F$ is non-decreasing and right-continuous, with $\lim_{x \to -\infty} F(x) = 0$ and $\lim_{x \to \infty} F(x) = 1$. For $a < b$, $\{X \le b\}$ is the disjoint union of the events $\{X \le a\}$ and $\{a < X \le b\}$, so $P(a < X \le b) = F(b) - F(a)$.

The **distribution** tells us which values $X$ takes and with what probabilities. The sum of all these probabilities is $1$.

**Discrete versus continuous.** The number of rainy days takes only the values $0, 1, 2, \ldots$. This is a **discrete** variable: each value has a probability $P(X = k)$. The time until the next lightning strike, however, can be $3.2$ or $3.21$ minutes, that is, any real number. This is a **continuous** variable. For it, $P(X = a) = 0$ for each individual $a$; the only meaningful question is whether $X$ falls in an *interval*. We describe it by its **density** $f(x)$: the probability of an interval is the area under the graph of the density over that interval.

Precisely: $X$ is **discrete** if it takes only finitely or countably many values $x_1, x_2, \ldots$; then $p_i = P(X = x_i) \ge 0$ and $\sum_i p_i = 1$. $X$ is **continuous** if there exists a function $f \ge 0$ with $\int_{-\infty}^{\infty} f(x)\,dx = 1$ such that $F(x) = \int_{-\infty}^{x} f(t)\,dt$ for every $x$. Then $P(a < X \le b) = \int_a^b f(x)\,dx$, and at every point where $f$ is continuous, $F'(x) = f(x)$ holds.

**Proposition.** If $X$ is continuous, then $P(X = a) = 0$ for every $a \in \mathbb{R}$.

*Proof.* For every $h > 0$ we have $\{X = a\} \subseteq \{a - h < X \le a\}$, so $0 \le P(X = a) \le F(a) - F(a - h)$. The function $F$, being an integral, is continuous, so the right-hand side tends to $0$ as $h \to 0$. $\square$

Consequence: for a continuous variable it makes no difference whether we write $<$ or $\le$.

| | discrete | continuous |
|---|---|---|
| values | $0, 1, 2, \ldots$ | an interval of real numbers |
| description | $P(X = k)$ | density $f(x)$ |
| probability | sum | area under $f$ |

:::premisli
A thermometer that displays whole degrees shows $28\,^\circ\mathrm{C}$. How is that possible if, for a continuous temperature, $P(X = 28) = 0$? Which probability does this reading actually describe?
---
The strip above a single point has width $0$, so the area under the density above it is $0$. Only an interval has a positive probability: the reading “28” means $27.5 \le X \le 28.5$.
:::

**Binomial distribution: we count successes in $n$ trials.** Let $n \in \mathbb{N}$ and $0 \le p \le 1$. We have $n$ independent repetitions of an experiment with two outcomes (a **Bernoulli process**), each of which “succeeds” with the same probability $p$ (e.g. a day is stormy). $X$ is the number of successes. One particular order with $k$ successes has probability $p^k(1-p)^{n-k}$, and there are $\binom{n}{k}$ such orders. Therefore
$$P(X = k) = \binom{n}{k} p^k (1-p)^{n-k}, \quad k = 0, \ldots, n.$$
We write $X \sim \mathrm{Bin}(n, p)$. The largest possible value is $n$. That this really is a distribution is shown by the binomial theorem: $\sum_{k=0}^{n} \binom{n}{k} p^k (1-p)^{n-k} = \big(p + (1-p)\big)^n = 1$.

**Poisson distribution: we count events in time.** We cannot divide the lightning strikes in one hour of a storm into “trials”. We know only the mean number in the interval, $\lambda$. Compared with the binomial, there is no upper limit and no number of trials. The Poisson distribution is the limit of the binomial when there are very many trials and each has a very small probability:
$$P(X = k) = \frac{\lambda^k}{k!}\, e^{-\lambda}, \quad k = 0, 1, 2, \ldots$$
The parameter must satisfy $\lambda > 0$; we write $X \sim \mathrm{Po}(\lambda)$. The sum is $1$ because of the Taylor series of the exponential function: $\sum_{k=0}^{\infty} \frac{\lambda^k}{k!} e^{-\lambda} = e^{\lambda} e^{-\lambda} = 1$.

**Theorem (Poisson).** Let $X_n \sim \mathrm{Bin}(n, p_n)$ and let $n p_n \to \lambda > 0$ as $n \to \infty$. Then for every fixed $k = 0, 1, 2, \ldots$ we have $P(X_n = k) \to \frac{\lambda^k}{k!} e^{-\lambda}$. The proof is in the section “More precisely”. In practice we replace the binomial by the Poisson distribution with $\lambda = np$ when $n$ is large and $p$ is small ($n \ge 50$ and $p \le 0.1$ are often quoted).

**Uniform distribution: no point is preferred.** If all we know is that a shower will start some time between 14:00 and 15:00, and no moment is more likely than another, the starting time is uniformly distributed on $[a, b]$. Precisely: let $a < b$; $X \sim U[a, b]$ if it has density $f(x) = \frac{1}{b-a}$ for $a \le x \le b$ and $f(x) = 0$ otherwise. For $a \le c \le d \le b$ we therefore have $P(c \le X \le d) = \frac{d - c}{b - a}$, so the probability is simply the fraction of the length: the probability of a start between 14:40 and 14:55 is $\frac{15}{60} = 0.25$.

**Exponential distribution: we wait for the next event.** The Poisson distribution counts *how many* strikes there will be; the exponential measures *when* the next one will come. If strikes arrive with a mean of $\lambda$ per unit time, the waiting time $T$ is exponentially distributed:
$$f(t) = \lambda e^{-\lambda t}, \qquad P(T > t) = e^{-\lambda t}, \quad t \ge 0.$$
Precisely: let $\lambda > 0$; $T \sim \mathrm{Exp}(\lambda)$ if it has density $f(t) = \lambda e^{-\lambda t}$ for $t \ge 0$ and $f(t) = 0$ for $t < 0$. Integrating, we get $F(t) = \int_0^t \lambda e^{-\lambda s}\,ds = \big[-e^{-\lambda s}\big]_0^t = 1 - e^{-\lambda t}$, so $P(T > t) = e^{-\lambda t}$. The same formula follows from the Poisson distribution: the number of strikes $X$ in time $t$ has mean $\lambda t$, and “we wait longer than $t$” means “there was no strike in time $t$”, $P(X = 0) = e^{-\lambda t}$.

:::premisli
There has been no lightning for $20$ minutes. Is the probability that it strikes in the next minute now greater than at the beginning?
---
No. The strikes are independent, so the waiting so far does not “build up” anything. The exponential distribution is **memoryless**: $P(T > s + t \mid T > s) = P(T > t)$.
:::

**Theorem (memorylessness).** If $T \sim \mathrm{Exp}(\lambda)$, then for all $s, t \ge 0$ we have $P(T > s + t \mid T > s) = P(T > t)$.

*Proof.* Since $\{T > s + t\} \subseteq \{T > s\}$, we have $P(T > s + t \mid T > s) = \frac{P(T > s + t)}{P(T > s)} = \frac{e^{-\lambda(s+t)}}{e^{-\lambda s}} = e^{-\lambda t} = P(T > t)$. $\square$

Among the continuous distributions on $[0, \infty)$, the exponential is the only one with this property.

**Normal distribution: the sum of many small influences.** The maximum daily temperature in July is the result of sun, wind, humidity and much else. Such quantities are often approximately normally distributed: the density is bell-shaped and symmetric about the centre $\mu$, and the width is determined by $\sigma$. Precisely: let $\mu \in \mathbb{R}$ and $\sigma > 0$; $X \sim N(\mu, \sigma)$ if for all $x \in \mathbb{R}$ it has the density
$$f(x) = \frac{1}{\sigma\sqrt{2\pi}}\, e^{-\frac{(x-\mu)^2}{2\sigma^2}}.$$
$N(0, 1)$ is the **standard normal** distribution; its distribution function $\Phi(z)$ is given in tables.

**Theorem (standardisation).** If $X \sim N(\mu, \sigma)$, then $Z = \frac{X - \mu}{\sigma} \sim N(0, 1)$, so $P(X \le x) = \Phi\big(\frac{x - \mu}{\sigma}\big)$.

*Proof.* $P(Z \le z) = P(X \le \mu + \sigma z) = \int_{-\infty}^{\mu + \sigma z} \frac{1}{\sigma\sqrt{2\pi}} e^{-\frac{(x-\mu)^2}{2\sigma^2}}\,dx$. Substituting the new variable $u = \frac{x - \mu}{\sigma}$, $dx = \sigma\,du$, the limit $\mu + \sigma z$ becomes $z$ and the integral becomes $\int_{-\infty}^{z} \frac{1}{\sqrt{2\pi}} e^{-u^2/2}\,du = \Phi(z)$. $\square$

Since the standard density is even, $\Phi(-z) = 1 - \Phi(z)$. We therefore read probabilities from the table once we have **standardised** the value: $z = \frac{x - \mu}{\sigma}$. For a rough estimate: approximately $68\,\%$ of the values lie within $\mu \pm \sigma$, approximately $95\,\%$ within $\mu \pm 2\sigma$ and approximately $99.7\,\%$ within $\mu \pm 3\sigma$.

## Rešeni primeri

### Example 1: stormy days

The probability that a July day is stormy is $0.3$, and the days are independent. What is the probability that there are exactly two stormy days in a week?

**Podatki:** $n = 7$ days, $p = 0.3$, $k = 2$
**Iščemo:** $P(X = 2)$ for $X \sim \mathrm{Bin}(7, 0.3)$

:::formula
$P(X = k) = \binom{n}{k} p^k (1-p)^{n-k}$
:::

**Rešitev:**

1. A fixed number of independent days with the same probability, hence binomial.
2. Choosing two days out of seven: $\binom{7}{2} = 21$.
3. The probability of one order: $0.3^2 \cdot 0.7^5 = 0.09 \cdot 0.16807 \approx 0.01513$.
4. $P(X = 2) = 21 \cdot 0.01513 \approx 0.318$.
5. Answer: there will be exactly two stormy days with a probability of approximately $0.32$.

### Example 2: earthquakes in a region

In a certain region an average of $2$ stronger earthquakes are recorded per year, and the earthquakes are independent of one another. What is the probability that there will be at least two next year?

**Podatki:** $\lambda = 2$ per year, interval $1$ year
**Iščemo:** $P(X \ge 2)$

:::formula
$P(X = k) = \dfrac{\lambda^k}{k!} e^{-\lambda}$, $\quad P(X \ge 2) = 1 - P(X = 0) - P(X = 1)$
:::

**Rešitev:**

1. We count events in time with no upper limit, hence Poisson.
2. $P(X = 0) = e^{-2} \approx 0.1353$.
3. $P(X = 1) = 2 e^{-2} \approx 0.2707$.
4. The complement, because “at least two” covers infinitely many values: $P(X \ge 2) \approx 1 - 0.1353 - 0.2707 = 0.594$.
5. Answer: there will be at least two earthquakes with a probability of approximately $0.59$.

### Example 3: waiting for lightning

During a storm, lightning strikes near a measuring station $6$ times per hour on average, independently. (a) What is the probability that we wait more than $15$ minutes for the next strike? (b) How long must a measurement last for at least one strike to be recorded with probability $0.9$? (c) A measurement lasts $30$ minutes and there was no strike in the first $20$ minutes. What is the probability that we record at least two strikes in the remaining $10$ minutes?

**Podatki:** $\lambda = 6\,\mathrm{h^{-1}}$, $t_a = 15\,\mathrm{min}$, required probability $0.9$, $t_c = 10\,\mathrm{min}$ after $20$ minutes without a strike
**Iščemo:** $P(T > 15\,\mathrm{min})$, the time $t$ for which $P(T \le t) = 0.9$, and $P(X \ge 2)$ in the last $10$ minutes

:::formula
$P(T > t) = e^{-\lambda t}$, $\quad P(T \le t) = 1 - e^{-\lambda t}$, $\quad P(X = k) = \dfrac{(\lambda t)^k}{k!} e^{-\lambda t}$
:::

**Rešitev:**

1. We make the units match: $\lambda = \frac{6}{60\,\mathrm{min}} = 0.1\,\mathrm{min^{-1}}$.
2. (a) $\lambda t = 0.1 \cdot 15 = 1.5$, so $P(T > 15) = e^{-1.5} \approx 0.223$.
3. (b) We require $1 - e^{-0.1 t} = 0.9$, that is, $e^{-0.1 t} = 0.1$.
4. We take logarithms: $0.1\, t = \ln 10 \approx 2.303$, so $t \approx 23.0\,\mathrm{min}$.
5. (c) The strikes are independent and the exponential distribution is memoryless, so the $20$ quiet minutes do not affect what follows. The number of strikes $X$ in $10$ minutes is Poisson with parameter $\lambda t = 0.1 \cdot 10 = 1$.
6. $P(X = 0) = e^{-1} \approx 0.3679$ and $P(X = 1) = 1 \cdot e^{-1} \approx 0.3679$.
7. The complement: $P(X \ge 2) = 1 - 2e^{-1} \approx 0.264$.
8. Answer: we wait more than $15$ minutes with a probability of approximately $0.22$; the measurement must last at least approximately $23$ minutes; we record at least two strikes in the last $10$ minutes with a probability of approximately $0.26$, regardless of the $20$ quiet minutes before that.

### Example 4: your turn

The maximum daily temperature in July in a certain place is approximately normally distributed with centre $28\,^\circ\mathrm{C}$ and $\sigma = 3\,^\circ\mathrm{C}$. What is the probability that a chosen July day exceeds $34\,^\circ\mathrm{C}$? From the table: $\Phi(2) = 0.9772$.

**Podatki:** $\mu = 28\,^\circ\mathrm{C}$, $\sigma = 3\,^\circ\mathrm{C}$, limit $x = 34\,^\circ\mathrm{C}$, $\Phi(2) = 0.9772$
**Iščemo:** $P(X > 34)$

:::formula
$z = \dfrac{x - \mu}{\sigma}$, $\quad P(X > x) = 1 - \Phi(z)$
:::

**Rešitev:**

1. We standardise: $z = \frac{34 - 28}{3} = 2$.
2. The table gives the probability *below* the limit; we are interested in the probability *above* it.
3. Calculate it yourself, then check:

:::premisli
What is $1 - \Phi(2)$ and what does it tell you?
---
$1 - 0.9772 = 0.0228$. Approximately $2.3\,\%$ of July days, that is, on average less than one day per month, exceed $34\,^\circ\mathrm{C}$.
:::

## Pogoste napake

- **Adding the probabilities of independent days.** “Five days at $0.2$ make $1$” would mean that the events cannot happen together. We add only the probabilities of mutually exclusive events. For “at least once”, take the complement: $1 - (1-p)^n$.
- **Leaving out the binomial coefficient.** Anyone who calculates only $0.3^2 \cdot 0.7^5$ for two stormy days in a week takes into account a single order (e.g. Monday and Tuesday). The days can be chosen in $\binom{7}{2} = 21$ ways.
- **Density is not probability.** $f(28)$ is not $P(X = 28)$; for a continuous variable the latter is $0$. The density can even be greater than $1$. Only the area under $f$ over an interval is a probability.
- **“Lightning is due by now.”** A long wait does not increase the probability of a strike in the next minute; the exponential distribution is memoryless.
- **Mixing up units or $\sigma$.** With $\lambda$ per hour and $t$ in minutes, first make the units match. With the normal distribution we divide by $\sigma$, not by $\sigma^2$.

## Povzetek

- A random variable is a number determined by the outcome of an experiment; its distribution tells us with what probabilities it takes its values.
- Discrete: $P(X = k)$, we add probabilities. Continuous: density $f$, the probability is the area under it; $P(X = a) = 0$.
- Binomial $\mathrm{Bin}(n, p)$: the number of successes in $n$ independent trials, $P(X=k) = \binom{n}{k}p^k(1-p)^{n-k}$.
- Poisson with parameter $\lambda$: the number of events in an interval, $P(X=k) = \frac{\lambda^k}{k!}e^{-\lambda}$.
- Uniform on $[a,b]$: $f = \frac{1}{b-a}$, the probability is the fraction of the length.
- Exponential: the time until the next event, $P(T > t) = e^{-\lambda t}$, memoryless.
- Normal $N(\mu, \sigma)$: a bell-shaped curve; standardise $z = \frac{x-\mu}{\sigma}$ and read off $\Phi(z)$.

## Za izpit

You must be able to state:

- the definition of a random variable and of the distribution function $F$ with its properties, and $P(a < X \le b) = F(b) - F(a)$;
- the definition of a discrete and a continuous variable, and the proof that $P(X = a) = 0$ for a continuous one;
- the binomial, Poisson, uniform, exponential and normal distributions with the conditions on their parameters, and for the binomial, Poisson and exponential also the proof that the total probability is $1$;
- Poisson's theorem with its conditions and proof (the binomial tends to the Poisson distribution);
- the derivation of $P(T > t) = e^{-\lambda t}$ and the proof that the exponential distribution is memoryless;
- the standardisation theorem with its proof and the relation $\Phi(-z) = 1 - \Phi(z)$.

### Problem 1

In summer, the maximum daily temperature in a production hall is normally distributed with unknown $\mu$ and $\sigma$. From many years of measurements we know that $10\,\%$ of days are above $32\,^\circ\mathrm{C}$ and $5\,\%$ of days are below $20\,^\circ\mathrm{C}$. (a) Determine $\mu$ and $\sigma$. (b) Under the company's internal rules, working hours are shortened on a day above $32\,^\circ\mathrm{C}$. What is the probability that in a working week with $5$ independent days the working hours will be shortened at least twice? From the table: $\Phi(1.2816) = 0.90$, $\Phi(1.6449) = 0.95$.

**Rešitev:**

1. $P(X > 32) = 0.10$, so $\Phi\big(\frac{32 - \mu}{\sigma}\big) = 0.90$ and $\frac{32 - \mu}{\sigma} = 1.2816$.
2. $P(X < 20) = 0.05$, so $\Phi\big(\frac{20 - \mu}{\sigma}\big) = 0.05$. Since $\Phi(-1.6449) = 1 - 0.95 = 0.05$, we have $\frac{20 - \mu}{\sigma} = -1.6449$.
3. We subtract the equations: $32 - 20 = (1.2816 + 1.6449)\,\sigma$, so $\sigma = 12/2.9265 \approx 4.10\,^\circ\mathrm{C}$.
4. $\mu = 32 - 1.2816 \cdot 4.100 \approx 26.7\,^\circ\mathrm{C}$.
5. (b) The number of days with shortened working hours $Y$ counts the successes in $5$ independent trials with the same probability $0.10$, so $Y \sim \mathrm{Bin}(5, 0.1)$.
6. $P(Y = 0) = 0.9^5 = 0.59049$, $P(Y = 1) = 5 \cdot 0.1 \cdot 0.9^4 = 0.32805$.
7. The complement: $P(Y \ge 2) = 1 - 0.59049 - 0.32805 = 0.08146$.
8. Answer: $\mu \approx 26.7\,^\circ\mathrm{C}$, $\sigma \approx 4.1\,^\circ\mathrm{C}$; working hours will be shortened at least twice in a week with a probability of approximately $0.081$.

### Problem 2

Give a precise definition of a continuous random variable and of the exponential distribution with parameter $\lambda$. Prove that its density really is a density, derive $P(T > t)$ and prove that the exponential distribution is memoryless. Explain, with justification, whether the uniform distribution on $[0, 10]$ is also memoryless.

**Rešitev:**

1. $X$ is continuous if there exists $f \ge 0$ with $\int_{-\infty}^{\infty} f = 1$ such that $F(x) = P(X \le x) = \int_{-\infty}^{x} f(t)\,dt$ for every $x$.
2. Let $\lambda > 0$. $T \sim \mathrm{Exp}(\lambda)$ has density $f(t) = \lambda e^{-\lambda t}$ for $t \ge 0$ and $f(t) = 0$ for $t < 0$.
3. Clearly $f \ge 0$ and $\int_0^{\infty} \lambda e^{-\lambda t}\,dt = \big[-e^{-\lambda t}\big]_0^{\infty} = 0 - (-1) = 1$.
4. For $t \ge 0$: $P(T > t) = \int_t^{\infty} \lambda e^{-\lambda s}\,ds = \big[-e^{-\lambda s}\big]_t^{\infty} = e^{-\lambda t}$.
5. For $s, t \ge 0$ we have $\{T > s + t\} \subseteq \{T > s\}$, so $P(T > s + t \mid T > s) = \frac{e^{-\lambda(s+t)}}{e^{-\lambda s}} = e^{-\lambda t} = P(T > t)$.
6. Uniform on $[0, 10]$: $P(T > t) = \frac{10 - t}{10}$ for $0 \le t \le 10$. A counterexample with $s = 5$, $t = 2$: $P(T > 7 \mid T > 5) = \frac{P(T > 7)}{P(T > 5)} = \frac{0.3}{0.5} = 0.6$, but $P(T > 2) = 0.8$.
7. Answer: the exponential distribution is memoryless, the uniform is not; with the uniform, the waiting so far increases the probability that the event will happen soon, because the time is bounded by $10$.

## Drugače: Na sliki

Draw a bar chart for $\mathrm{Bin}(7, 0.3)$:

| $k$ | $P(X = k)$ |
|---|---|
| 0 | 0,082 |
| 1 | 0,247 |
| 2 | 0,318 |
| 3 | 0,227 |
| 4 | 0,097 |
| 5–7 | 0,029 |

:::risba stolpci
opis: Bar chart of the probabilities P(X = k) for Bin(7; 0.3). Vertical axis from 0 to 0.4 in steps of 0.1. Bars: k = 0 has 0.082, k = 1 has 0.247, k = 2 has 0.318 (the tallest), k = 3 has 0.227, k = 4 has 0.097, k from 5 to 7 together 0.029.
os: P(X = k)
korak: 0,1
stolpec: 0 | 0,082
stolpec: 1 | 0,247
stolpec: 2 | 0,318
stolpec: 3 | 0,227
stolpec: 4 | 0,097
stolpec: 5–7 | 0,029
:::

The heights of the bars add up to $1$. For a continuous distribution, imagine making the bars narrower until there are infinitely many of them: you get a smooth curve, the density. The exponential density falls from its greatest value at $t = 0$ like a ski jump; the normal is a bell with its peak at $\mu$; the uniform is a horizontal rectangle over $[a, b]$ with height $\frac{1}{b-a}$, so that its area is $1$.

## Drugače: Uporaba v stroki

In safety engineering all five distributions come up every day.

- **Equipment reliability.** A gas detector with a constant failure rate $\lambda = 2 \cdot 10^{-5}\,\mathrm{h^{-1}}$ has an exponentially distributed time to failure. The mean time to failure is $1/\lambda = 50\,000\,\mathrm{h}$, and it works for a whole year ($8760\,\mathrm{h}$) without failure with probability $e^{-0.1752} \approx 0.84$. A constant $\lambda$ holds only in the middle part of the “bathtub curve”; once wear sets in, the model is no longer memoryless.
- **Statistics of accidents at work.** The number of accidents in a plant per year is often modelled by a Poisson distribution. With a mean of $3$ per year, $P(X \ge 7) \approx 0.034$, so a year with seven accidents is not just “bad luck” but a reason for an investigation.
- **Acceptance sampling.** From a batch of fire extinguishers or safety harnesses we take a sample of $n$ items and reject the batch if more than $c$ are defective. For a large batch, the probability of accepting it is the binomial sum $\sum_{k=0}^{c} \binom{n}{k} p^k (1-p)^{n-k}$, where $p$ is the proportion of defective items.
- **Exposure to substances.** Concentrations of airborne substances in the workplace are often lognormal (their logarithm is normal); we estimate the proportion of shifts above the limit value by standardising the logarithm.
- The **uniform** distribution describes the moment of a random inspection or sampling during a shift.

When you do not know which distribution to use, first answer this: am I counting or measuring? If I am counting, do I have a fixed number of trials?

## Drugače: Bolj natančno

*Proof of Poisson's theorem.* Let $\lambda_n = n p_n$, so that $\lambda_n \to \lambda$ and $p_n = \lambda_n / n \to 0$; for sufficiently large $n$ we have $0 < p_n < 1$. For fixed $k$ and $n \ge k$ we have
$$\binom{n}{k} p_n^k (1 - p_n)^{n-k} = \frac{\lambda_n^k}{k!} \cdot \frac{n(n-1)\cdots(n-k+1)}{n^k} \cdot (1 - p_n)^{n} \cdot (1 - p_n)^{-k}.$$
As $n \to \infty$, $\lambda_n^k \to \lambda^k$. The middle fraction is a product of $k$ factors $1 - \frac{j}{n}$, $j = 0, \ldots, k-1$, all of which tend to $1$. Also $(1 - p_n)^{-k} \to 1$. We write the last factor as $(1 - p_n)^n = e^{n \ln(1 - p_n)} = e^{\lambda_n \ln(1 - p_n)/p_n}$; since $\lim_{u \to 0} \frac{\ln(1 - u)}{u} = -1$, it tends to $e^{-\lambda}$. Altogether $P(X_n = k) \to \frac{\lambda^k}{k!} e^{-\lambda}$. $\square$ Most often we take $p_n = \lambda / n$.

Memorylessness of the exponential: $P(T > s + t \mid T > s) = \frac{e^{-\lambda(s+t)}}{e^{-\lambda s}} = e^{-\lambda t}$.

## Preveri se

? Which statement about a continuous random variable $X$ with density $f$ is correct?
- $f(a)$ is the probability that $X = a$.
~ Density is not probability; it can even be greater than $1$. Probability is the area under $f$.
+ $P(X = a) = 0$ for each individual $a$.
- The sum of all the values $f(x)$ is $1$.
~ There are infinitely many values and we do not add them up; what equals $1$ is the area under the whole graph.
> The area above a single point is $0$, so only an interval has a positive probability.

? A solution to a problem reads: “The probability of hail is $0.1$ each day, and the days are independent. The probability of hail at least once in $10$ days is $10 \cdot 0.1 = 1$.” Where is the mistake?
- There is no mistake, since $10 \cdot 0.1 = 1$.
~ The arithmetic is correct, the conclusion is not: hail would be certain, which makes no sense, since all $10$ days may be free of it.
- We should have used the Poisson distribution with $\lambda = 0.1$.
~ $\lambda = 0.1$ applies to one day, not to ten; and we have a fixed number of days, so the binomial is the natural choice.
+ The probabilities were added although the events are not mutually exclusive; the correct result is $1 - 0.9^{10} \approx 0.65$.
> Hail can occur on several days, so adding counts some outcomes more than once. The complement: the probability that all $10$ days are free of hail is $0.9^{10}$.

? At station A lightning strikes $2$ times per hour on average, at station B $4$ times per hour. Compare the probabilities that there is no strike in the next $30$ minutes.
- At B the probability is exactly half of that at A.
~ This is linear reasoning. The probability $e^{-\lambda t}$ is not proportional to $\lambda$.
+ At A it is $e^{-1} \approx 0.37$, at B $e^{-2} \approx 0.14$, which is the square of the probability at A.
- Both are equal, since the time interval is the same.
~ The interval is the same, but the frequency of strikes is not; with more frequent strikes a quiet half hour is less likely.
> $P(T > t) = e^{-\lambda t}$: at A $\lambda t = 1$, at B $\lambda t = 2$, and $e^{-2} = (e^{-1})^2$.

? A shower starts at a random moment between 14:00 and 16:00, uniformly. What is the probability that it starts between 14:30 and 15:15?
- $0.75$
~ This is $\frac{45}{60}$: you are dividing by one hour, but the interval lasts two hours.
+ $0.375$
- $0.5$
~ This probability would apply to an interval one hour long; here it is $45$ minutes long.
> For the uniform distribution the probability is the fraction of the length: $\frac{45\,\mathrm{min}}{120\,\mathrm{min}} = 0.375$.

? A meteorologist models the number of days with a storm in the $30$ days of June. Each day is stormy with probability $0.25$, independently of the others. Which distribution is the right one?
- Poisson, because we are counting events.
~ The Poisson distribution has no upper limit; here there are exactly $30$ days and each has the same probability, which is binomial.
- Exponential, because it involves time.
~ The exponential measures the waiting time until an event, whereas here we are counting days.
+ Binomial $\mathrm{Bin}(30, 0.25)$.
- Normal, because the weather is the sum of many influences.
~ The normal distribution is continuous, whereas the number of days is an integer from $0$ to $30$.
> A fixed number of independent trials with the same probability of success is exactly the binomial setting.

:::simboli
P | probability | | | a number between 0 and 1
X | random variable | | |
k | value of a discrete variable (number of successes or events) | | |
n | number of independent trials | | |
p | probability of success in one trial | | |
\lambda | mean number of events in the interval | | | for the exponential distribution, per unit time
e | Euler's number | | | e ≈ 2{,}718
f | probability density | | |
t | time | | | t ≥ 0
T | waiting time until the first event | | | exponentially distributed
x | value of a continuous variable | | |
\mu | expected value (centre of the normal distribution) | | |
\sigma | standard deviation (width of the normal distribution) | | |
z | standardised value | z = \dfrac{x - \mu}{\sigma} | |
\Phi | distribution function of the standard normal distribution | | | Φ(z) = P(Z ≤ z), from tables
:::
