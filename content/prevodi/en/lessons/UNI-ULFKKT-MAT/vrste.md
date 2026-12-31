---
izvirnik: 3bf450a9928c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Can we add up infinitely many numbers and get a finite result? You already saw at grammar school that $0{,}\overline{3} = 0.3 + 0.03 + 0.003 + \dots = \tfrac13$. Such an infinite sum is called a **series**. Series are one of the central tools of mathematical analysis and its applications: with them we calculate the values of functions such as $\mathrm{e}^x$, $\sin x$ and $\ln x$ (this is how a calculator does it), solve differential equations, approximate integrals that we cannot calculate exactly, and describe periodic phenomena.

In applications you meet series at every turn: in the accumulation of a drug in the body when it is taken regularly, in calculating interest, in population models in biology, in approximations in physics and chemistry (“for small $x$ we have $\ln(1 + x) \approx x$”) and in estimating the error of numerical methods. The key question is always the same: does the series **converge**, and what is its sum?

You will learn:

- what a **number series** is, what its **partial sums** are and when it **converges**,
- how to sum a **geometric series**,
- how to use the **convergence tests** (necessary condition, comparison, ratio, root, integral, Leibniz),
- how to distinguish **absolute** from **conditional convergence**,
- how to determine the **radius of convergence** and the interval of convergence of a **power series**.

## Razlaga

**1. Number series and partial sums.** Let $(a_n)_{n \ge 1}$ be a sequence of real numbers. The expression

$$\sum_{n=1}^{\infty} a_n = a_1 + a_2 + a_3 + \dots$$

is called a **number series**, and $a_n$ is its **general term**. For each $n$ we define the **partial sum** $S_n = a_1 + a_2 + \dots + a_n$. The series **converges** if the sequence of partial sums $(S_n)$ converges; the limit $S = \lim_{n \to \infty} S_n$ is called the **sum of the series** and we write $\sum a_n = S$. If the limit does not exist (or is infinite), the series **diverges**.

A series is therefore just another way of writing the sequence of partial sums. The sum of a series is not “the total of infinitely many terms” but a limit.

**2. Geometric series.** For $a \ne 0$ and common ratio $q$ this is

$$\sum_{n=0}^{\infty} a\,q^n = a + aq + aq^2 + \dots$$

*Theorem.* Let $a \ne 0$. The geometric series converges if and only if $|q| < 1$, and in that case

$$\sum_{n=0}^{\infty} a\,q^n = \frac{a}{1 - q}, \qquad |q| < 1.$$

*Proof.* For $q \ne 1$ we subtract $S_n = a + aq + \dots + aq^n$ and $qS_n = aq + \dots + aq^{n+1}$: $(1 - q)S_n = a(1 - q^{n+1})$, so $S_n = a\,\dfrac{1 - q^{n+1}}{1 - q}$. If $|q| < 1$, then $q^{n+1} \to 0$ and $S_n \to \frac{a}{1 - q}$. If $|q| \ge 1$, then $|aq^n| \ge |a| > 0$, the terms do not tend to $0$, and by the necessary condition (section 4) the series diverges. The rule “sum = first term divided by $(1 - q)$” holds regardless of the index at which the series starts.

:::premisli
What is $0{,}\overline{9} = 0.9 + 0.09 + 0.009 + \dots$? Is it really less than $1$?
---
This is a geometric series with first term $0.9$ and $q = 0.1$, so its sum is $\frac{0.9}{1 - 0.1} = 1$. Every partial sum is less than $1$, but the limit of the partial sums is exactly $1$.
:::

**3. Properties.** If $\sum a_n$ and $\sum b_n$ converge, then $\sum(\alpha a_n + \beta b_n) = \alpha\sum a_n + \beta\sum b_n$ also converges. Convergence does not change if we alter, add or remove finitely many terms (the sum does change, of course).

**4. The necessary condition.** *Theorem.* If the series $\sum a_n$ converges, then $\lim_{n \to \infty} a_n = 0$. *Proof:* $a_n = S_n - S_{n-1} \to S - S = 0$. The converse is not true: the **harmonic series** $\sum \dfrac1n$ has $a_n \to 0$ and yet it diverges, because $S_{2^k} = 1 + \frac12 + \big(\frac13 + \frac14\big) + \big(\frac15 + \dots + \frac18\big) + \dots \ge 1 + \frac{k}{2}$ (each group contributes at least $\frac12$), so the partial sums are not bounded. We therefore use the condition only to prove divergence: if $a_n \not\to 0$, the series diverges.

**5. Series with positive terms.** If $a_n \ge 0$, the partial sums are increasing; since an increasing sequence converges if and only if it is bounded, the series converges if and only if its partial sums are bounded. For such series we have the following tests:

- **Comparison test.** Let $0 \le a_n \le b_n$ for all sufficiently large $n$. If $\sum b_n$ converges, then $\sum a_n$ also converges. If $\sum a_n$ diverges, then $\sum b_n$ also diverges. *Proof:* the partial sums of the series $\sum a_n$ are (up to finitely many initial terms) bounded above by the sum $\sum b_n$; the second part is the contrapositive of the first.
- **Limit comparison test.** If $a_n, b_n > 0$ and $\lim a_n/b_n = L$ with $0 < L < \infty$, then the two series either both converge or both diverge.
- **Ratio test (d'Alembert).** Let $a_n > 0$ and suppose that $L = \lim \dfrac{a_{n+1}}{a_n}$ exists. If $L < 1$ the series converges, if $L > 1$ it diverges, and if $L = 1$ the test is inconclusive. *Idea of the proof:* for $L < q < 1$ we have $a_{n+1} \le q\,a_n$ from some point on, so the series is bounded above by a convergent geometric series.
- **Root test (Cauchy).** Let $a_n \ge 0$ and suppose that $L = \lim \sqrt[n]{a_n}$ exists. If $L < 1$ the series converges, if $L > 1$ it diverges, and if $L = 1$ the test is inconclusive.
- **Integral test.** If $f$ is positive and decreasing on $[1, \infty)$ and $a_n = f(n)$, then $\sum a_n$ converges if and only if the improper integral $\int_1^\infty f(x)\,\mathrm{d}x$ converges. *Proof:* since $f$ is decreasing, $f(k + 1) \le \int_k^{k+1} f(x)\,\mathrm{d}x \le f(k)$; summing over $k = 1, \dots, n - 1$ gives $S_n - a_1 \le \int_1^n f(x)\,\mathrm{d}x \le S_{n-1}$, so the partial sums are bounded if and only if the integral is bounded.

From the integral test we obtain an important family for comparison: the **generalised harmonic series** (p-series)

$$\sum_{n=1}^{\infty} \frac{1}{n^p} \quad \text{converges if and only if } p > 1.$$

So $\sum \frac{1}{n^2}$ converges (its sum is $\pi^2/6$), while $\sum \frac{1}{\sqrt n}$ diverges.

**How to choose a test.** For rational expressions in $n$ (e.g. $\frac{n}{n^3 + 1}$), compare with $\frac{1}{n^p}$, where $p$ is the difference between the degrees of the denominator and the numerator. For powers $c^n$ and factorials $n!$ use the ratio test, and for expressions of the form $(\dots)^n$ the root test.

:::premisli
Does the series $\sum \frac{\sqrt n}{n^2 + 1}$ converge? Which series do you compare it with?
---
The degree of the numerator is $\frac12$ and that of the denominator $2$, so we compare with $\frac{1}{n^{3/2}}$: $\frac{\sqrt n}{n^2 + 1} \cdot n^{3/2} = \frac{n^2}{n^2 + 1} \to 1$. Since $p = \frac32 > 1$, the series converges (limit comparison test).
:::

**6. Alternating series.** A series of the form $\sum (-1)^{n+1} b_n$ with $b_n > 0$ is **alternating**. **Leibniz's test:** let $b_n > 0$, let the sequence $(b_n)$ be decreasing and $\lim b_n = 0$; then the series $\sum (-1)^{n+1} b_n$ converges and the error satisfies the estimate $|S - S_n| \le b_{n+1}$. (The proof is in Task 2 of the exam section.) Example: $1 - \frac12 + \frac13 - \frac14 + \dots$ converges (its sum is $\ln 2$).

**7. Absolute and conditional convergence.** The series $\sum a_n$ **converges absolutely** if $\sum |a_n|$ converges. *Theorem:* **absolute convergence implies convergence**. *Proof:* $0 \le a_n + |a_n| \le 2|a_n|$, so $\sum (a_n + |a_n|)$ converges by the comparison test, and $\sum a_n = \sum (a_n + |a_n|) - \sum |a_n|$ is a difference of convergent series. A series that converges, but not absolutely, **converges conditionally**; an example is $\sum \frac{(-1)^{n+1}}{n}$. In absolutely convergent series we can rearrange the terms in any way and the sum stays the same; in conditionally convergent ones we cannot.

**8. Power series.** A series of the form

$$\sum_{n=0}^{\infty} c_n\,(x - x_0)^n$$

is a **power series** with centre $x_0$. *Theorem.* For every power series there is a **radius of convergence** $R \in [0, \infty]$: the series converges absolutely for $|x - x_0| < R$ and diverges for $|x - x_0| > R$. *Core of the proof:* if the series converges at a point $x_1$, the terms $c_n (x_1 - x_0)^n$ tend to $0$ (necessary condition), so their absolute values are bounded by some $M$; for $|x - x_0| < |x_1 - x_0|$ we therefore have $|c_n (x - x_0)^n| \le M\theta^n$ with $\theta = \frac{|x - x_0|}{|x_1 - x_0|} < 1$, which is a term of a convergent geometric series. On the boundary ($|x - x_0| = R$) it may converge or diverge, so we check the two endpoints separately. The radius is often calculated from

$$R = \lim_{n \to \infty}\left|\frac{c_n}{c_{n+1}}\right| \qquad \text{or} \qquad \frac1R = \lim_{n \to \infty}\sqrt[n]{|c_n|},$$

if the limits exist. The first formula follows from the ratio test for $\sum |c_n|\,|x - x_0|^n$: the limit of the ratios is $\frac{|x - x_0|}{R}$, which is less than $1$ exactly when $|x - x_0| < R$. Well-known power (Taylor) series:

$$\frac{1}{1 - x} = \sum_{n=0}^\infty x^n\ (|x| < 1), \quad \mathrm{e}^x = \sum_{n=0}^\infty \frac{x^n}{n!}\ (x \in \mathbb{R}), \quad \ln(1 + x) = \sum_{n=1}^\infty \frac{(-1)^{n+1}x^n}{n}\ (-1 < x \le 1).$$

Inside the interval of convergence a power series can be differentiated and integrated term by term; the radius does not change.

## Rešeni primeri

### Example 1 (easier)

Calculate the sum of the series $\displaystyle\sum_{n=1}^{\infty} \frac{2^{n+1}}{3^n}$.

**Podatki:** general term $a_n = \dfrac{2^{n+1}}{3^n}$, summed from $n = 1$ to $\infty$
**Iščemo:** the sum of the series $S$

:::formula
Geometric series: $\displaystyle\sum a\,q^{k} = \frac{\text{first term}}{1 - q}$ for $|q| < 1$.
:::

**Rešitev:**

1. We write the term as a power: $\dfrac{2^{n+1}}{3^n} = 2 \cdot \left(\dfrac23\right)^n$.
2. This is a geometric series with common ratio $q = \frac23$; since $|q| < 1$, it converges.
3. First term ($n = 1$): $a_1 = 2 \cdot \frac23 = \frac43$.
4. Sum: $S = \dfrac{4/3}{1 - 2/3} = \dfrac{4/3}{1/3} = 4$.
5. Check with partial sums: $S_1 = 1.333$, $S_2 = 1.333 + 0.889 = 2.222$, $S_3 = 2.815$; the values approach $4$.
6. Answer: the series converges and its sum is $4$.

### Example 2

Find out whether the series (a) $\displaystyle\sum_{n=1}^{\infty} \frac{n}{n^2 + 1}$ and (b) $\displaystyle\sum_{n=1}^{\infty} \frac{n^2}{2^n}$ converge.

**Podatki:** (a) $a_n = \dfrac{n}{n^2 + 1}$, (b) $a_n = \dfrac{n^2}{2^n}$; both series have positive terms, $n \ge 1$
**Iščemo:** the convergence or divergence of each series

:::formula
Limit comparison test: $\lim \dfrac{a_n}{b_n} = L \in (0, \infty)$ ⇒ $\sum a_n$ and $\sum b_n$ behave in the same way. $\quad$ Ratio test: $L = \lim \dfrac{a_{n+1}}{a_n} < 1$ ⇒ convergence.
:::

**Rešitev:**

1. (a) For large $n$ we have $\dfrac{n}{n^2 + 1} \approx \dfrac{n}{n^2} = \dfrac1n$, so we compare with $b_n = \frac1n$.
2. $\dfrac{a_n}{b_n} = \dfrac{n^2}{n^2 + 1} \to 1$, which is between $0$ and $\infty$.
3. The harmonic series $\sum \frac1n$ diverges, so series (a) also diverges, even though $a_n \to 0$.
4. (b) Because of the power $2^n$ we use the ratio test: $\dfrac{a_{n+1}}{a_n} = \dfrac{(n+1)^2}{2^{n+1}} \cdot \dfrac{2^n}{n^2} = \dfrac12\left(1 + \dfrac1n\right)^2$.
5. Limit: $L = \frac12 \cdot 1 = \frac12 < 1$, so series (b) converges.
6. Answer: series (a) diverges, series (b) converges (its sum, as can be shown by differentiating the geometric series, is $6$).

### Example 3 (harder)

Determine the radius of convergence and the interval of convergence of the power series $\displaystyle\sum_{n=1}^{\infty} \frac{(x - 2)^n}{n \cdot 3^n}$. At which points does the series converge absolutely, and at which conditionally? Calculate the sum of the series $S(x)$ on the whole interval of convergence and use it to find the sum at the left endpoint.

**Podatki:** power series with coefficients $c_n = \dfrac{1}{n \cdot 3^n}$ and centre $x_0 = 2$, $n \ge 1$
**Iščemo:** the radius of convergence $R$, the interval of convergence, the type of convergence at the endpoints, the sum $S(x)$

:::formula
$R = \lim\limits_{n \to \infty}\left|\dfrac{c_n}{c_{n+1}}\right|$; the endpoints $x_0 \pm R$ are checked separately (generalised harmonic series, Leibniz's test); $\ln(1 + u) = \sum_{n=1}^\infty \frac{(-1)^{n+1}u^n}{n}$ for $-1 < u \le 1$.
:::

**Rešitev:**

1. $\dfrac{c_n}{c_{n+1}} = \dfrac{(n+1)\,3^{n+1}}{n\,3^n} = 3 \cdot \dfrac{n+1}{n} \to 3$, so $R = 3$.
2. The series converges absolutely for $|x - 2| < 3$, i.e. for $-1 < x < 5$, and diverges for $|x - 2| > 3$.
3. Endpoint $x = 5$: $(x - 2)^n = 3^n$, the series is $\sum \dfrac{3^n}{n\,3^n} = \sum \dfrac1n$, the harmonic series, which diverges.
4. Endpoint $x = -1$: $(x - 2)^n = (-3)^n$, the series is $\sum \dfrac{(-1)^n}{n} = -\sum \dfrac{(-1)^{n+1}}{n}$. Since $\frac1n$ decreases monotonically to $0$, it converges by Leibniz's test; the series of absolute values $\sum \frac1n$ diverges, however, so the convergence is conditional.
5. Sum: let $t = \frac{x - 2}{3}$; the term is $\frac{t^n}{n}$, and the interval $[-1, 5)$ corresponds to $-1 \le t < 1$.
6. In the series for $\ln(1 + u)$ we substitute $u = -t$: $\ln(1 - t) = \sum \frac{(-1)^{n+1}(-t)^n}{n} = -\sum \frac{t^n}{n}$, which holds for $-1 < -t \le 1$, that is, precisely for $-1 \le t < 1$.
7. Hence $S(x) = -\ln\big(1 - \frac{x - 2}{3}\big) = \ln\dfrac{3}{5 - x}$ for $-1 \le x < 5$. Check: $S(2) = \ln 1 = 0$, which agrees, since at $x = 2$ all the terms are $0$.
8. Left endpoint: $S(-1) = \ln\frac{3}{6} = -\ln 2 \approx -0.693$. The partial sums $-1$; $-0.5$; $-0.833$; $-0.583$ do indeed oscillate around this value, as predicted by Leibniz's estimate.
9. Answer: $R = 3$; the series converges on the interval $[-1, 5)$, absolutely on $(-1, 5)$ and conditionally at the point $x = -1$; at $x = 5$ and outside the interval it diverges; the sum is $S(x) = \ln\frac{3}{5 - x}$, and at $x = -1$ it is $-\ln 2$.

## Pogoste napake

- **“The terms tend to zero, so the series converges.”** Wrong: the harmonic series is a counterexample. The condition $a_n \to 0$ is only necessary.
- **Confusing a sequence with a series.** The sequence $a_n = \frac1n$ converges (to $0$), but the series $\sum \frac1n$ diverges. For a series we are interested in the limit of the partial sums.
- **A geometric series with the wrong first term.** In $\sum_{n=1}^\infty q^n$ the first term is $q$, not $1$, so the sum is $\dfrac{q}{1 - q}$.
- **The ratio test when $L = 1$.** When $L = 1$ we cannot conclude anything; both $\sum \frac1n$ and $\sum \frac1{n^2}$ have $L = 1$, but the first diverges and the second converges.
- **Forgotten endpoints of a power series.** The ratio test gives only the open interval. The endpoints must be checked with other tests.
- **The comparison test in the wrong direction.** If $a_n \le b_n$ and $\sum b_n$ **diverges**, we know nothing about $\sum a_n$. The smaller series inherits convergence, the larger one divergence.
- **Comparison tests for series with negative terms.** The tests from section 5 are valid for series with positive terms. For other series, apply them to $\sum |a_n|$ (absolute convergence).

## Povzetek

- $\sum a_n$ converges if the partial sums $S_n = a_1 + \dots + a_n$ converge; the sum is $\lim S_n$.
- Geometric series: $\sum_{n=0}^\infty aq^n = \dfrac{a}{1 - q}$ for $|q| < 1$, otherwise it diverges.
- Necessary condition: convergence ⇒ $a_n \to 0$ (the converse is not true).
- $\sum \frac{1}{n^p}$ converges exactly for $p > 1$; the harmonic series diverges.
- Tests for positive series: comparison, limit comparison, ratio, root ($L < 1$ conv., $L > 1$ div., $L = 1$ inconclusive), integral. Alternating: Leibniz.
- Absolute convergence ($\sum |a_n|$ conv.) ⇒ convergence; convergent but not absolutely: conditional.
- The power series $\sum c_n(x - x_0)^n$ has radius $R$ ($R = \lim |c_n/c_{n+1}|$); check the endpoints separately.

## Za izpit

You should be able to state:

- the definition of convergence and of the sum of a series, and the theorem on the geometric series with its proof;
- the necessary condition for convergence with its proof, and the proof that the harmonic series diverges;
- the comparison, ratio, root and integral tests with all their conditions (positive terms, monotonicity), and the proofs of the comparison and integral tests;
- Leibniz's test with the error estimate and proof, and the theorem “absolute convergence ⇒ convergence” with its proof;
- the theorem on the radius of convergence of a power series, and term-by-term differentiation and integration inside the interval.

### Task 1

Given is the power series $\displaystyle\sum_{n=1}^{\infty} n^2 x^n$. (a) Determine the radius of convergence and the interval of convergence. (b) By differentiating the geometric series, calculate its sum for $|x| < 1$. (c) Calculate $\displaystyle\sum_{n=1}^{\infty} \frac{n^2}{2^n}$ and $\displaystyle\sum_{n=1}^{\infty} \frac{(-1)^n n^2}{3^n}$.

**Rešitev:**

1. (a) $\left|\dfrac{c_n}{c_{n+1}}\right| = \dfrac{n^2}{(n + 1)^2} \to 1$, so $R = 1$.
2. Endpoints: at $x = \pm 1$ the absolute values of the terms $n^2(\pm 1)^n$ are $n^2 \not\to 0$, so by the necessary condition the series diverges. The interval of convergence is $(-1, 1)$.
3. (b) For $|x| < 1$ we have $\sum_{n=0}^\infty x^n = \frac{1}{1 - x}$. We differentiate term by term (the radius does not change) and multiply by $x$: $\sum_{n=1}^\infty n x^n = \dfrac{x}{(1 - x)^2}$.
4. We differentiate once more: $\Big(\dfrac{x}{(1 - x)^2}\Big)' = \dfrac{(1 - x)^2 + 2x(1 - x)}{(1 - x)^4} = \dfrac{1 + x}{(1 - x)^3}$, which is $\sum_{n=1}^\infty n^2 x^{n-1}$.
5. We multiply by $x$: $\displaystyle\sum_{n=1}^\infty n^2 x^n = \frac{x(1 + x)}{(1 - x)^3}$ for $|x| < 1$.
6. (c) At $x = \frac12$: $\dfrac{\frac12 \cdot \frac32}{\left(\frac12\right)^3} = \dfrac{3/4}{1/8} = 6$, which confirms the claim from Example 2.
7. At $x = -\frac13$: $\dfrac{-\frac13 \cdot \frac23}{\left(\frac43\right)^3} = \dfrac{-2/9}{64/27} = -\dfrac{3}{32} = -0.09375$.
8. Answer: $R = 1$, interval of convergence $(-1, 1)$, sum $\frac{x(1 + x)}{(1 - x)^3}$; $\sum \frac{n^2}{2^n} = 6$ and $\sum \frac{(-1)^n n^2}{3^n} = -\frac{3}{32}$.

### Task 2

State Leibniz's test precisely and prove it together with the error estimate. How many terms of the series $\displaystyle\sum_{n=1}^{\infty} \frac{(-1)^{n+1}}{n^2}$ must we add for the error to be certainly less than $10^{-3}$?

**Rešitev:**

1. Theorem: let $b_n > 0$, $(b_n)$ be decreasing and $\lim b_n = 0$. Then $\sum (-1)^{n+1} b_n$ converges and $|S - S_n| \le b_{n+1}$.
2. Even partial sums: $S_{2m} = (b_1 - b_2) + (b_3 - b_4) + \dots + (b_{2m-1} - b_{2m})$; every bracket is $\ge 0$, so $(S_{2m})$ is increasing.
3. At the same time $S_{2m} = b_1 - (b_2 - b_3) - \dots - (b_{2m-2} - b_{2m-1}) - b_{2m} \le b_1$, so $(S_{2m})$ is bounded and converges to some $S$.
4. Odd ones: $S_{2m+1} = S_{2m} + b_{2m+1} \to S + 0 = S$. Since the even and the odd partial sums both converge to $S$, we have $\lim S_n = S$.
5. Estimate: in the same way, the odd partial sums are decreasing. So the even ones increase to $S$ and the odd ones decrease to $S$; hence $S_{2m} \le S \le S_{2m+1}$, and $S$ always lies between the consecutive partial sums $S_n$ and $S_{n+1}$, so $|S - S_n| \le |S_{n+1} - S_n| = b_{n+1}$.
6. For $b_n = \frac{1}{n^2}$ the conditions are satisfied. We require $b_{n+1} = \frac{1}{(n + 1)^2} < 10^{-3}$, so $(n + 1)^2 > 1000$. Since $31^2 = 961$ and $32^2 = 1024$, we must have $n + 1 \ge 32$.
7. Answer: $31$ terms are enough (the error is then less than $\frac{1}{1024} < 10^{-3}$; the true sum is $\frac{\pi^2}{12} \approx 0.8225$).

### Task 3

Decide, with justification, whether the following is true: (a) if $a_n > 0$ and $\sum a_n$ converges, then $\sum a_n^2$ also converges; (b) if $\sum a_n$ converges (the terms may have any sign), then $\sum a_n^2$ also converges.

**Rešitev:**

1. (a) True. Since the series converges, $a_n \to 0$ (necessary condition), so from some $N$ onwards $0 < a_n < 1$.
2. For $n \ge N$ we then have $a_n^2 = a_n \cdot a_n \le a_n$, and by the comparison test $\sum a_n^2$ converges.
3. (b) Not true. Counterexample: $a_n = \frac{(-1)^{n+1}}{\sqrt n}$; $\frac{1}{\sqrt n}$ decreases to $0$, so $\sum a_n$ converges by Leibniz's test.
4. But the squares of the terms are $\frac{1}{n}$, so the series of squares is the harmonic series and diverges.
5. Answer: (a) is true, (b) is not true; in (a) the positivity of the terms is essential, while in (b) the convergence comes only from the alternating signs.

## Drugače: Na sliki

Imagine the series $\sum_{n=1}^\infty \frac{1}{2^n} = \frac12 + \frac14 + \frac18 + \dots$ as a line segment of length $1$. First you colour half of it, then half of the remainder, then again half of the remainder:

:::risba skica
opis: A line segment of length 1, drawn as a strip from 0 to 1. The parts coloured in turn have lengths 1/2 (from 0 to 0.5), 1/4 (from 0.5 to 0.75), 1/8 (from 0.75 to 0.875) and 1/16 (from 0.875 to 0.9375). Only a narrow part up to 1 remains uncoloured, and it is halved with every step.
območje: -0,5; -1,2 .. 16,5; 4
pravokotnik: 0; 0 .. 8; 1,6 | modra
pravokotnik: 8; 0 .. 12; 1,6 | oranžna
pravokotnik: 12; 0 .. 14; 1,6 | zelena
pravokotnik: 14; 0 .. 15; 1,6 | rdeča
pravokotnik: 15; 0 .. 16; 1,6
napis: 4; 0,8 | 1/2 | sredina
napis: 10; 0,8 | 1/4 | sredina
napis: 13; 0,8 | 1/8 | sredina
napis: 14,5; 2,1 | 1/16 | sredina
napis: 15,6; 0,8 | … | sredina
puščica: 0; 2,8 -> 16; 2,8
puščica: 16; 2,8 -> 0; 2,8
napis: 8; 3,45 | total length 1 | sredina
napis: 0; -0,7 | 0 | sredina
napis: 8; -0,7 | 0,5 | sredina
napis: 12; -0,7 | 0,75 | sredina
napis: 14; -0,7 | 0,875 | sredina
napis: 16; -0,7 | 1 | sredina
podnapis: Each coloured part is half of the remainder.
:::

The coloured part approaches the whole segment but never exceeds it: the partial sums $0.5$; $0.75$; $0.875$; $0.9375$ approach $1$.

You can also draw the partial sums as points $(n, S_n)$. For a convergent series the points approach the horizontal line $y = S$. For the harmonic series the points rise more and more slowly (like $\ln n$), but they never stop: after a million terms $S_n \approx 14.4$, after a billion approximately $21$, and so on without bound.

## Drugače: Uporaba v stroki

**Pharmacokinetics.** A patient takes $100\,\mathrm{mg}$ of a drug every $12\,\mathrm{h}$. In $12$ hours so much is eliminated that $25\,\%$ of the previous amount remains. Immediately after the $n$-th dose the body contains $100 + 100 \cdot 0.25 + 100 \cdot 0.25^2 + \dots + 100 \cdot 0.25^{n-1}\,\mathrm{mg}$. After a long time this is a geometric series with sum $\dfrac{100}{1 - 0.25} \approx 133\,\mathrm{mg}$ (the maximum amount), and just before a dose there is $133 - 100 = 33\,\mathrm{mg}$ (the minimum). This is how pharmacologists determine doses so that the steady-state concentration is within the therapeutic range.

**Physical chemistry.** The vibrational partition function of a diatomic molecule is a geometric series: $q = \sum_{v=0}^\infty \mathrm{e}^{-vx} = \frac{1}{1 - \mathrm{e}^{-x}}$ with $x = \frac{hc\tilde\nu}{k_\mathrm{B}T}$. For $\mathrm{I_2}$ ($\tilde\nu = 214\,\mathrm{cm^{-1}}$) at $298\,\mathrm{K}$ we have $x \approx 1.033$ and $q \approx 1.55$, and the fraction of molecules in the vibrational ground state is $\frac{1}{q} \approx 0.64$. From $q$ we then calculate the vibrational contribution to the internal energy and the entropy.

**Approximations with an error estimate.** From $\ln(1 - x) = -x - \frac{x^2}{2} - \dots$ we obtain, for dilute solutions with solute mole fraction $x_B$, the approximation $\ln(1 - x_B) \approx -x_B$, on which the derivations of freezing-point depression, boiling-point elevation and osmotic pressure rest. For $x_B = 0.01$ the first omitted term is $5 \cdot 10^{-5}$, so the relative error of the approximation is about $0.5\,\%$.

## Drugače: Korak za korakom s številkami

Sum the series $\displaystyle\sum_{n=1}^{\infty} \frac{1}{n(n+1)}$ using partial sums.

1. **Decompose the term** into partial fractions: $\dfrac{1}{n(n+1)} = \dfrac1n - \dfrac{1}{n+1}$ (check: $\dfrac{(n+1) - n}{n(n+1)}$).
2. **The first partial sums numerically:** $S_1 = 0.5$, $S_2 = 0.5 + 0.1667 = 0.6667$, $S_3 = 0.75$, $S_4 = 0.8$.
3. **The general partial sum:** $S_n = \left(1 - \tfrac12\right) + \left(\tfrac12 - \tfrac13\right) + \dots + \left(\tfrac1n - \tfrac{1}{n+1}\right)$. The inner terms cancel (a **telescoping sum**), leaving $S_n = 1 - \dfrac{1}{n+1} = \dfrac{n}{n+1}$.
4. **Preizkus:** $S_4 = \frac45 = 0.8$ and $S_{10} = \frac{10}{11} = 0.9091$.
5. **Limit:** $S = \lim_{n \to \infty} \dfrac{n}{n+1} = 1$.
6. **Comparison:** since $\frac{1}{n(n+1)} \le \frac{1}{n^2}$ and, conversely, $\frac{1}{n^2} \le \frac{2}{n(n+1)}$, the convergence of $\sum \frac{1}{n^2}$ also follows from this series by the comparison test.

## Drugače: Bolj natančno

**The Cauchy criterion.** Since $\mathbb{R}$ is complete, a sequence converges if and only if it is a Cauchy sequence. For series: $\sum a_n$ converges if and only if for every $\varepsilon > 0$ there is an $N$ such that

$$\left|a_{n+1} + a_{n+2} + \dots + a_{m}\right| < \varepsilon \qquad \text{for all } m > n \ge N.$$

For $m = n + 1$ we get $|a_{n+1}| < \varepsilon$, which is a proof of the necessary condition $a_n \to 0$.

**The harmonic series diverges.** We combine the terms into groups of length $2^k$:

$$S_{2^k} = 1 + \tfrac12 + \left(\tfrac13 + \tfrac14\right) + \left(\tfrac15 + \dots + \tfrac18\right) + \dots \ge 1 + \tfrac12 + \tfrac12 + \dots + \tfrac12 = 1 + \tfrac{k}{2}.$$

So the partial sums are not bounded. For $\sum \frac{1}{n^p}$ with $p > 1$ the same method (groups from $2^k$ to $2^{k+1} - 1$) gives an upper bound by a geometric series with common ratio $2^{1-p} < 1$.

**Absolute convergence ⇒ convergence.** If $\sum |a_n|$ converges, then for $m > n \ge N$: $\left|\sum_{k=n+1}^m a_k\right| \le \sum_{k=n+1}^m |a_k| < \varepsilon$ (the triangle inequality and the Cauchy criterion for $\sum |a_n|$). So $\sum a_n$ satisfies the Cauchy criterion.

**Proof of the ratio test.** Let $\lim a_{n+1}/a_n = L < 1$ and choose $q$ with $L < q < 1$. From some $N$ onwards $a_{n+1} \le q\,a_n$, so $a_{N+k} \le a_N q^k$. From $N$ onwards the series is bounded by the geometric series $a_N\sum q^k$, which converges. If $L > 1$, the terms increase from some point on, so $a_n \not\to 0$.

**Riemann's rearrangement theorem.** If a series converges conditionally, its terms can be rearranged so that the sum becomes any real number chosen in advance, or so that the series diverges. Conditionally convergent series must therefore not be treated like finite sums.

**The Cauchy-Hadamard formula.** The radius of convergence of a power series is always given by

$$\frac{1}{R} = \limsup_{n \to \infty} \sqrt[n]{|c_n|}$$

(with the convention $1/0 = \infty$, $1/\infty = 0$), even when the ordinary limit does not exist. On every closed interval $[x_0 - r, x_0 + r]$ with $r < R$ the series converges **uniformly** (the Weierstrass test with the comparison series $\sum |c_n| r^n$). The sum of a power series is therefore continuous, and inside $(x_0 - R, x_0 + R)$ we may differentiate and integrate it term by term.

## Preveri se

? What is the sum of the series $\displaystyle\sum_{n=0}^{\infty} \left(\frac13\right)^n$?
- $\dfrac12$
~ You started summing at $n = 1$ (first term $\frac13$); here the first term is $1$.
+ $\dfrac32$
- $3$
~ This is $\frac1q$; the sum is $\frac{a}{1 - q}$ with first term $a = 1$.
> A geometric series with first term $1$ and $q = \frac13$: $\dfrac{1}{1 - 1/3} = \dfrac32$. You would get $\frac12$ if you started summing at $n = 1$.

? Which series diverges?
+ $\displaystyle\sum_{n=1}^{\infty} \frac{1}{\sqrt n}$
- $\displaystyle\sum_{n=1}^{\infty} \frac{1}{n^2}$
~ This is the generalised harmonic series with $p = 2 > 1$, which converges.
- $\displaystyle\sum_{n=1}^{\infty} \frac{(-1)^{n+1}}{n}$
~ This series converges by Leibniz's test; only the series of its absolute values diverges.
> $\sum \frac{1}{n^p}$ converges only for $p > 1$; for $\frac{1}{\sqrt n}$ we have $p = \frac12$. The series $\sum \frac{1}{n^2}$ converges ($p = 2$), and the alternating harmonic series converges by Leibniz's test (conditionally).

? For the series $\sum a_n$ we know that $\lim_{n \to \infty} a_n = 0$. What can we conclude?
- The series certainly converges.
~ You confused the necessary condition with a sufficient one: the harmonic series has $a_n \to 0$ but diverges.
- The series certainly diverges.
~ The condition $a_n \to 0$ does not rule out convergence: $\sum \frac{1}{n^2}$ converges.
+ We cannot conclude from this whether the series converges.
> The condition $a_n \to 0$ is necessary but not sufficient: $\sum \frac1{n^2}$ converges, $\sum \frac1n$ diverges, and in both the terms tend to $0$.

? What is the radius of convergence of the power series $\displaystyle\sum_{n=0}^{\infty} \frac{x^n}{n!}$?
- $R = 0$
~ The radius would be $0$ for a series with coefficients $n!$; here $c_n = \frac{1}{n!}$ and the ratio $\left|\frac{c_n}{c_{n+1}}\right|$ grows without bound.
- $R = 1$
~ The radius is $1$ for the geometric series $\sum x^n$ with coefficients $1$; here the coefficients $\frac{1}{n!}$ decrease rapidly.
+ $R = \infty$
> $\left|\dfrac{c_n}{c_{n+1}}\right| = \dfrac{(n+1)!}{n!} = n + 1 \to \infty$. The series converges for every real $x$; its sum is $\mathrm{e}^x$.

:::simboli
n | index (position number) of the term | | |
a_n | general term of the series | | | necessary condition for convergence: aₙ → 0
a_1, a_2, a_3 | first, second and third terms of the series | | |
a | first term of the geometric series | | | a ≠ 0
q | common ratio of the geometric series | | | the series converges for |q| < 1; in Applications in the field: the partition function
p | exponent in the series Σ 1/nᵖ | | | converges exactly for p > 1
c_n | coefficients of the power series | | |
x | variable of the power series | | |
x_0 | centre of the power series | | |
R | radius of convergence | R = \lim_{n \to \infty}\left\lvert\frac{c_n}{c_{n+1}}\right\rvert | | convergence for |x − x₀| < R
c_{n+1} | next coefficient of the power series | | |
a_{n+1}, a_{n+2}, a_m | terms of the series after index n | | |
\varepsilon | arbitrarily small positive number | | | ε > 0
m | index greater than n (Cauchy criterion) | | |
N | index from which the estimate holds | | |
S_{2^k} | partial sum of the first 2ᵏ terms of the harmonic series | | | at least 1 + k/2, so the series diverges
k | exponent in a power (2ᵏ or qᵏ) | | |
b_n | general term of the comparison series | | |
L | limit of the ratio in the tests | L = \lim \dfrac{a_{n+1}}{a_n} | | L < 1: convergence; in the limit comparison test L = lim aₙ/bₙ
u | variable in the series for ln(1 + u) | | | −1 < u ≤ 1
t | new variable in Example 3 | t = \frac{x - 2}{3} | |
S | sum of the series; S(x) is the sum of the power series | S = \lim_{n \to \infty} S_n | |
S_n | n-th partial sum | S_n = a_1 + a_2 + \dots + a_n | |
\theta | common ratio of the comparison geometric series | | | 0 ≤ θ < 1
:::
