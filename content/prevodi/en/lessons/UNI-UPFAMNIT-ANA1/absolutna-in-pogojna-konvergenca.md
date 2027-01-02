---
izvirnik: 1f654366baa4
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Luka is programming the scoring for an online game with a tournament that runs without end. In the first round a player gains $1$ point, in the second loses $\frac12$, in the third gains $\frac13$, in the fourth loses $\frac14$, and so on. Luka writes two versions of the program. The first adds up the points in order. The second, to suit a faster server, takes two bonuses first and then one penalty. Both add the *same* terms, but the first settles at approximately $0.693$ and the second at approximately $1.040$.

Which one is right? Luka has to sort this out before he shows the leaderboard to the players. The answer is surprising: with infinite sums the order can change the result. This happens exactly for series that converge **conditionally**. For **absolutely** convergent series it never happens.

## Razlaga

**First, Luka's example.** The first version calculates the partial sums of the **alternating harmonic series**

$$1 - \frac12 + \frac13 - \frac14 + \cdots = \sum_{n=1}^{\infty} \frac{(-1)^{n+1}}{n}.$$

| $n$ | $S_n$ |
|---|---|
| $1$ | $1$ |
| $2$ | $0.5$ |
| $3$ | $0.8333$ |
| $4$ | $0.5833$ |
| $10$ | $0.6456$ |
| $100$ | $0.6882$ |

The partial sums jump up and down, but the jumps get smaller and smaller. On the number line: $S_2 < S_4 < \ldots$ creep to the right, $S_1 > S_3 > \ldots$ to the left, and between them there remains an ever narrower band around $\ln 2 \approx 0.6931$.

The second version adds $1 + \frac13 - \frac12 + \frac15 + \frac17 - \frac14 + \cdots$. After $1$, $2$, $3$ and $10$ triples it gets $0.8333$; $0.9262$; $0.9615$ and $1.0152$, and after $100\,000$ triples $1.0397$. This is $\frac32 \ln 2$.

What happens if Luka takes only the absolute values? He gets the harmonic series $1 + \frac12 + \frac13 + \cdots$, which diverges. The series converges only because the positive and negative terms partly cancel each other out.

**Generalisation 1: two kinds of convergence.** A series $\sum a_n$ **converges absolutely** if $\sum |a_n|$ converges. A series **converges conditionally** if $\sum a_n$ converges but $\sum |a_n|$ does not. Luka's series is conditionally convergent.

Absolute convergence is stronger: *it implies ordinary convergence.* The reason is Cauchy's condition: $|a_{n+1} + \cdots + a_m| \le |a_{n+1}| + \cdots + |a_m|$, and the right-hand side is arbitrarily small because $\sum |a_n|$ converges.

:::premisli
Why does the same inequality not prove the converse, that the convergence of $\sum a_n$ implies the convergence of $\sum |a_n|$? Make a prediction before you read on.
---
The inequality works in one direction only: a small sum $|a_{n+1} + \cdots + a_m|$ says nothing about the sum of the absolute values, because the terms can cancel out. Luka's series is a counterexample: it converges, but not absolutely.
:::

**Generalisation 2: tests for series with non-negative terms.** Because we check absolute convergence on $\sum |a_n|$, we need tests for series with $a_n \ge 0$:

- **Comparison.** If $0 \le a_n \le b_n$ and $\sum b_n$ converges, $\sum a_n$ converges too. If $\sum a_n$ diverges, $\sum b_n$ diverges too.
- **Ratio (d'Alembert).** Let $q = \lim \frac{a_{n+1}}{a_n}$. If $q < 1$, the series converges; if $q > 1$, it diverges; at $q = 1$ the test is inconclusive.
- **Root (Cauchy).** Let $q = \lim \sqrt[n]{a_n}$. The same conclusions as for the ratio test.

For a comparison you need well-known series: the geometric series $\sum q^n$ converges for $|q| < 1$; $\sum \frac{1}{n^p}$ converges for $p > 1$ and diverges for $p \le 1$. An example for the root test: for $\sum \left(\frac{n}{2n+1}\right)^n$ we have $\sqrt[n]{a_n} = \frac{n}{2n+1} \to \frac12 < 1$, so the series converges.

**Generalisation 3: Leibniz's test.** Luka's series does not converge absolutely, and yet it converges. **Leibniz's test** helps: if $a_n$ *decreases* to $0$, the series $\sum (-1)^{n+1} a_n$ converges. For the sum $S$ there is also the error estimate

$$|S - S_n| \le a_{n+1}.$$

The error is no larger than the first omitted term. For Luka the error after $100$ rounds is at most $\frac{1}{101} \approx 0.0099$; indeed $|0.6882 - 0.6931| \approx 0.005$.

**Generalisation 4: rearrangements.** A **rearrangement** of the series $\sum a_n$ is a series $\sum a_{\pi(n)}$, where $\pi$ is a bijection $\mathbb N \to \mathbb N$: the same terms, a different order.

- If $\sum a_n$ converges **absolutely**, every rearrangement has the same sum.
- If $\sum a_n$ converges **conditionally**, it can be rearranged so that it converges to *any* real number or diverges (**Riemann's theorem**).

:::premisli
Why can the sum of only the positive terms of a conditionally convergent series not be finite?
---
If the sum of the positive terms were finite, the sum of the negative ones would be finite too (a difference of two convergent series), and then $\sum |a_n|$, which is the sum of the absolute values of both, would also converge. That would mean absolute convergence.
:::

Now Luka knows: the result $0.693$ is the right one, because it is the sum of the series in the order of the rounds. The second version adds up a different series, a rearrangement. With conditional convergence the server must not change the order.

## Rešeni primeri

### Example 1 (easier): absolutely or not?

Does the series $\displaystyle\sum_{n=1}^{\infty} \frac{(-1)^{n+1}}{n^2}$ converge absolutely? Estimate the error if we take the first four terms.

**Podatki:** $a_n = \dfrac{(-1)^{n+1}}{n^2}$, $n = 4$ terms
**Iščemo:** the kind of convergence and an estimate of $|S - S_4|$

:::formula
$\sum \frac{1}{n^p}$ converges for $p > 1$; Leibniz: $|S - S_n| \le |a_{n+1}|$
:::

**Rešitev:**

1. Absolute values: $|a_n| = \frac{1}{n^2}$, which is the series with $p = 2 > 1$, and it converges.
2. So the series converges absolutely, and we can calculate its sum in any order.
3. $S_4 = 1 - \frac14 + \frac19 - \frac{1}{16} \approx 0.7986$.
4. Estimate: $|S - S_4| \le \frac{1}{25} = 0.04$, because $\frac{1}{n^2}$ decreases to $0$.
5. Answer: the series converges absolutely; $S \approx 0.80$ with an error of at most $0.04$ (the exact value is $S = \frac{\pi^2}{12} \approx 0.8225$).

### Example 2: the ratio test

Find out whether the series $\displaystyle\sum_{n=1}^{\infty} (-1)^n \frac{n^2}{2^n}$ converges absolutely.

**Podatki:** $a_n = (-1)^n \dfrac{n^2}{2^n}$
**Iščemo:** whether $\sum |a_n|$ converges

:::formula
$q = \lim\limits_{n\to\infty} \dfrac{|a_{n+1}|}{|a_n|}$; $q < 1 \Rightarrow$ converges
:::

**Rešitev:**

1. We take the absolute values, so that we may use the test for non-negative terms at all: $|a_n| = \frac{n^2}{2^n}$.
2. Ratio: $\dfrac{|a_{n+1}|}{|a_n|} = \dfrac{(n+1)^2}{2^{n+1}} \cdot \dfrac{2^n}{n^2} = \dfrac{(n+1)^2}{2n^2}$.
3. At $n = 10$ this is $\frac{121}{200} = 0.605$; in the limit $\left(1 + \frac1n\right)^2 \cdot \frac12 \to \frac12$.
4. Because $q = \frac12 < 1$, $\sum |a_n|$ converges.
5. Answer: the series converges absolutely.

### Example 3 (harder): running forwards and back

In training an athlete runs along a straight track: $100\,\mathrm{m}$ forwards, $50\,\mathrm{m}$ back, $\frac{100}{3}\,\mathrm{m}$ forwards, $25\,\mathrm{m}$ back; the $n$th section is $\frac{100}{n}\,\mathrm{m}$ long. Where does she end up if she runs infinitely many sections? After how many sections is she certain to be at most $1\,\mathrm{m}$ from the final position? Is the total distance she has run finite?

**Podatki:** section $n$: $\dfrac{100}{n}\,\mathrm{m}$, direction alternately forwards and back; permitted error $1\,\mathrm{m}$
**Iščemo:** the final position $S$, the number of sections $n$ with $|S - S_n| \le 1\,\mathrm{m}$, the total distance

:::formula
$S = 100\sum \frac{(-1)^{n+1}}{n} = 100 \ln 2$; Leibniz: $|S - S_n| \le \frac{100}{n+1}$
:::

**Rešitev:**

1. The position after $n$ sections is $100$ times the partial sum of Luka's series, so $S = 100 \ln 2 \approx 69.3\,\mathrm{m}$ from the start.
2. Leibniz: $\frac{100}{n+1} \le 1$ is enough, so $n + 1 \ge 100$, $n \ge 99$.
3. Check: after $99$ sections the position is $69.82\,\mathrm{m}$, and the distance from $69.31\,\mathrm{m}$ is $0.50\,\mathrm{m}$.
4. The total distance is $100 \sum \frac1n$, the harmonic series, which diverges. After just $99$ sections it is $517.7\,\mathrm{m}$.
5. Answer: she ends up approximately $69.3\,\mathrm{m}$ from the start, after $99$ sections she is less than $1\,\mathrm{m}$ from this point, and the distance run grows beyond all bounds. The position converges, the distance does not: this is conditional convergence.

### Example 4: your turn

Does the series $\displaystyle\sum_{n=1}^{\infty} \frac{(-1)^{n+1}}{\sqrt n}$ converge absolutely, converge conditionally or diverge?

**Podatki:** $a_n = \dfrac{(-1)^{n+1}}{\sqrt n}$
**Iščemo:** the kind of convergence (absolute, conditional or divergent)

:::formula
Leibniz for convergence; comparison with $\sum \frac1n$ for absolute convergence
:::

**Rešitev:**

1. $\frac{1}{\sqrt n}$ decreases and tends to $0$, so by Leibniz the series converges.
2. For absolute convergence compare $\frac{1}{\sqrt n}$ with $\frac1n$ and draw the conclusion yourself:

:::premisli
Does $\sum \frac{1}{\sqrt n}$ converge or not? What does this mean for the given series?
---
Because $\frac{1}{\sqrt n} \ge \frac1n$ and $\sum \frac1n$ diverges, by the comparison test $\sum \frac{1}{\sqrt n}$ diverges too (this is $p = \frac12 \le 1$). So the series converges **conditionally**.
:::

## Pogoste napake

- **“The terms tend to 0, so the series converges.”** This is only a necessary condition. The harmonic series has $\frac1n \to 0$, but it diverges.
- **“It converges, so it also converges absolutely.”** Only the converse is true. The alternating harmonic series converges, but $\sum \frac1n$ does not.
- **A ratio less than 1 for every $n$.** For $\sum\frac1n$ we have $\frac{n}{n+1} < 1$ for every $n$, but the limit is $1$ and the series diverges. The test requires a limit $q < 1$ (or at least $\frac{a_{n+1}}{a_n} \le r$ for the same $r < 1$ for all large $n$).
- **$q = 1$ means convergence.** At $q = 1$ the test says nothing: $\sum\frac1n$ diverges, $\sum\frac{1}{n^2}$ converges, and both have $q = 1$.
- **Rearranging as in a finite sum.** Commutativity of addition holds for infinite sums only under absolute convergence. Under conditional convergence a rearrangement can change the sum, as it did for Luka.

## Povzetek

- Absolute convergence: $\sum |a_n|$ converges. It implies the convergence of $\sum a_n$.
- Conditional convergence: $\sum a_n$ converges, $\sum |a_n|$ diverges (e.g. $\sum \frac{(-1)^{n+1}}{n} = \ln 2$).
- For $\sum |a_n|$: the comparison, ratio and root tests; at $q = 1$ the ratio and root tests are inconclusive.
- Leibniz: $a_n \searrow 0 \Rightarrow \sum (-1)^{n+1} a_n$ converges and $|S - S_n| \le a_{n+1}$.
- An absolutely convergent series may be rearranged without changing the sum; a conditionally convergent one can be rearranged to give any sum (Riemann).

## Za izpit

You must be able to state:
- the definitions of absolute and conditional convergence and the proof that absolute convergence implies convergence (Cauchy's condition and the triangle inequality);
- the comparison, ratio and root tests with all their conditions (non-negative terms, the limit $q$) and the examples showing that at $q = 1$ the last two are inconclusive;
- Leibniz's test with the error estimate $|S - S_n| \le a_{n+1}$ and its proof (the even partial sums increase, the odd ones decrease);
- the definition of a rearrangement, Dirichlet's theorem for absolutely convergent series and Riemann's theorem for conditionally convergent ones, with a sketch of the proof;
- why, for a conditionally convergent series, both the sum of the positive terms and the sum of the negative terms diverge.

### Task 1

We are given the series $\displaystyle\sum_{n=1}^{\infty} \frac{(x-2)^n}{n \cdot 3^n}$, $x \in \mathbb R$. (a) For every real $x$ find out whether the series converges absolutely, converges conditionally or diverges. (b) For $x = \frac12$ determine the smallest $n$ at which Leibniz's estimate guarantees $|S - S_n| \le 10^{-4}$, and calculate $S_n$ to four decimal places.

**Rešitev:**

1. Absolute values of the terms: $|a_n| = \dfrac{|x-2|^n}{n \cdot 3^n}$. At $x = 2$ all the terms are $0$ and the series converges absolutely; from now on let $x \ne 2$.
2. Ratio test: $\dfrac{|a_{n+1}|}{|a_n|} = \dfrac{|x-2|}{3} \cdot \dfrac{n}{n+1} \to \dfrac{|x-2|}{3} = q$.
3. $q < 1$ exactly for $|x - 2| < 3$, that is for $-1 < x < 5$: there the series converges absolutely.
4. $q > 1$ for $x < -1$ or $x > 5$: from some $n$ onwards $|a_n|$ increases, so the terms do not tend to $0$ and the series diverges.
5. $q = 1$ at $x = 5$ and $x = -1$; the test is inconclusive, so we examine the endpoints separately.
6. $x = 5$: $a_n = \dfrac{3^n}{n \cdot 3^n} = \dfrac1n$, the harmonic series, diverges.
7. $x = -1$: $a_n = \dfrac{(-3)^n}{n \cdot 3^n} = \dfrac{(-1)^n}{n}$. Because $\frac1n$ decreases to $0$, the series converges by Leibniz; $\sum |a_n| = \sum \frac1n$ diverges, so the convergence is conditional.
8. At $x = \frac12$ we have $x - 2 = -\frac32$ and $a_n = \dfrac{(-1)^n}{n \cdot 2^n}$. The sequence $b_n = \dfrac{1}{n \cdot 2^n}$ decreases to $0$, so $|S - S_n| \le b_{n+1}$.
9. $b_9 = \dfrac{1}{9 \cdot 512} = \dfrac{1}{4608} \approx 2.17 \cdot 10^{-4}$ is too much, $b_{10} = \dfrac{1}{10 \cdot 1024} = \dfrac{1}{10\,240} \approx 9.77 \cdot 10^{-5} \le 10^{-4}$. We need $n + 1 = 10$, so $n = 9$.
10. $S_9 = -\frac12 + \frac18 - \frac1{24} + \frac1{64} - \frac1{160} + \frac1{384} - \frac1{896} + \frac1{2048} - \frac1{4608} \approx -0.4055$.
11. Answer: the series converges absolutely for $-1 < x < 5$, conditionally at $x = -1$, and diverges for $x < -1$ and $x \ge 5$. At $x = \frac12$ it is enough to take $9$ terms, $S \approx -0.4055$ with an error of at most $10^{-4}$ (the exact value is $S = -\ln\frac32 \approx -0.40547$).

### Task 2

Let $A_n$ be the $n$th partial sum of the series $\sum_{n=1}^{\infty} \frac{(-1)^{n+1}}{n}$ with sum $\ln 2$, and let $T_n$ be the $n$th partial sum of the rearrangement $1 + \frac13 - \frac12 + \frac15 + \frac17 - \frac14 + \cdots$ (two consecutive positive terms, then one negative). Derive the relation $T_{3k} = A_{4k} + \frac12 A_{2k}$ and use it to prove that the rearrangement converges to $\frac32 \ln 2$. Justify why this does not contradict Dirichlet's theorem.

**Rešitev:**

1. Let $H_n = 1 + \frac12 + \cdots + \frac1n$. In $A_{2m}$ we add and subtract the even terms: $A_{2m} = H_{2m} - 2\left(\frac12 + \frac14 + \cdots + \frac1{2m}\right) = H_{2m} - H_m$.
2. After $k$ triples $T_{3k}$ contains the positive terms $1, \frac13, \ldots, \frac{1}{4k-1}$ (the first $2k$ odd denominators) and the negative ones $\frac12, \frac14, \ldots, \frac1{2k}$ (the first $k$ even ones).
3. Sum of the odd ones: $1 + \frac13 + \cdots + \frac1{4k-1} = H_{4k} - \frac12 H_{2k}$. Sum of the even ones: $\frac12 + \cdots + \frac1{2k} = \frac12 H_k$.
4. So $T_{3k} = H_{4k} - \frac12 H_{2k} - \frac12 H_k$.
5. By step 1 $A_{4k} + \frac12 A_{2k} = (H_{4k} - H_{2k}) + \frac12 (H_{2k} - H_k) = H_{4k} - \frac12 H_{2k} - \frac12 H_k = T_{3k}$.
6. Check at $k = 1$: $T_3 = 1 + \frac13 - \frac12 = \frac56$ and $A_4 + \frac12 A_2 = \frac7{12} + \frac14 = \frac56$.
7. Because $A_n \to \ln 2$, we have $T_{3k} \to \ln 2 + \frac12 \ln 2 = \frac32 \ln 2 \approx 1.0397$.
8. The remaining partial sums: $T_{3k+1} = T_{3k} + \frac{1}{4k+1}$ and $T_{3k+2} = T_{3k+1} + \frac{1}{4k+3}$. The added terms tend to $0$, so all three subsequences have the same limit and $T_n \to \frac32 \ln 2$.
9. Dirichlet's theorem requires absolute convergence. Here $\sum \left|\frac{(-1)^{n+1}}{n}\right| = \sum \frac1n$ is divergent, the series converges only conditionally, so the theorem cannot be used and a change of the sum is allowed (Riemann's theorem).
10. Answer: the rearrangement has the sum $\frac32 \ln 2$, half as much again as the original series.

### Task 3

State Leibniz's test precisely, together with the error estimate, and prove it. Justify with an example that the condition that the terms decrease must not be left out: find a sequence $a_n > 0$ with $a_n \to 0$ for which the series $\sum (-1)^{n+1} a_n$ diverges.

**Rešitev:**

1. Theorem: if a sequence $a_n \ge 0$ is decreasing and $\lim a_n = 0$, the series $\sum_{n=1}^{\infty} (-1)^{n+1} a_n$ converges; for its sum $S$ and partial sums $S_n$ we have $|S - S_n| \le a_{n+1}$.
2. The even partial sums increase: $S_{2n+2} - S_{2n} = a_{2n+1} - a_{2n+2} \ge 0$, because $a_n$ is decreasing.
3. The odd partial sums decrease: $S_{2n+1} - S_{2n-1} = -a_{2n} + a_{2n+1} \le 0$.
4. We have $S_{2n} \le S_{2n} + a_{2n+1} = S_{2n+1} \le S_1$. The sequence $S_{2n}$ is increasing and bounded above, so it has a limit $S$.
5. Because $S_{2n+1} = S_{2n} + a_{2n+1}$ and $a_{2n+1} \to 0$, we also have $S_{2n+1} \to S$. The even and odd partial sums have the same limit, so $S_n \to S$.
6. Error estimate: $S_{2n} \le S \le S_{2n+1}$ for every $n$, so $S$ lies between any two consecutive partial sums $S_n$ and $S_{n+1}$. Hence $|S - S_n| \le |S_{n+1} - S_n| = a_{n+1}$.
7. Counterexample: let $a_{2k-1} = \frac1k$ and $a_{2k} = \frac{1}{k^2}$, so the series is $1 - 1 + \frac12 - \frac14 + \frac13 - \frac19 + \cdots$. The terms are positive and tend to $0$, but the sequence is not decreasing (for example $a_4 = \frac14 < a_5 = \frac13$).
8. Its $2k$th partial sum is $S_{2k} = \sum_{j=1}^{k} \frac1j - \sum_{j=1}^{k} \frac1{j^2}$. The first sum grows beyond all bounds (the harmonic series), the second is bounded because $\sum \frac1{j^2}$ converges. So $S_{2k} \to +\infty$ and the series diverges.
9. Conclusion: the conditions $a_n > 0$ and $a_n \to 0$ alone are not enough; in the proof monotonicity is used in steps 2 and 3, and without it the theorem does not hold.

## Drugače: Z analogijo

Imagine a tug of war. The left team consists of the negative terms, the right team of the positive ones. The players join in one after another, each one weaker than the one before.

- **Absolute convergence:** the total strength of both teams is finite. No matter in what order the players arrive, the rope stops at the same place.
- **Conditional convergence:** each team has infinite total strength, but the players are weaker and weaker. A referee who chooses whose turn it is can bring the rope anywhere: when the rope is to the left of the desired point, the referee calls right-hand players until it passes the point, then left-hand ones. Because the players are weaker and weaker, the swinging around the chosen point dies away.

This is exactly the idea of the proof of Riemann's theorem.

## Drugače: Bolj natančno

**Absolute $\Rightarrow$ ordinary convergence.** Let $\varepsilon > 0$. Because $\sum|a_n|$ converges, by Cauchy's condition there exists $N$ such that $\sum_{k=n+1}^{m} |a_k| < \varepsilon$ for $m > n \ge N$. By the triangle inequality $\left|\sum_{k=n+1}^{m} a_k\right| < \varepsilon$, so $\sum a_n$ satisfies Cauchy's condition.

**Leibniz's test.** Let $a_n$ decrease to $0$. Then $S_{2n+2} - S_{2n} = a_{2n+1} - a_{2n+2} \ge 0$, so the even partial sums increase; similarly the odd ones decrease. We have $S_{2n} \le S_{2n+1} \le S_1$, so the even sums increase and are bounded, and therefore they have a limit $S$. Because $S_{2n+1} - S_{2n} = a_{2n+1} \to 0$, the odd ones have the same limit. $S$ lies between $S_n$ and $S_{n+1}$, hence $|S - S_n| \le a_{n+1}$.

**Ratio test.** If $\frac{a_{n+1}}{a_n} \to q < 1$, choose $r$ with $q < r < 1$. For $n \ge N$ we have $a_{n+1} \le r\,a_n$, so $a_n \le a_N r^{n-N}$; comparison with a geometric series gives convergence.

**Riemann's theorem (sketch).** Let $\sum a_n$ converge conditionally and let $c \in \mathbb R$. Let $p_k$ denote the positive and $-m_k$ the negative terms. Both series $\sum p_k$ and $\sum m_k$ diverge, $p_k, m_k \to 0$. We take positive terms until the partial sum exceeds $c$, then negative ones until it falls below $c$, and repeat. After every crossing the distance from $c$ is at most the last term used, and that tends to $0$.

**Dirichlet's theorem.** If $\sum a_n$ converges absolutely, every rearrangement has the same sum. Proof: for $\varepsilon > 0$ choose $N$ with $\sum_{n > N} |a_n| < \varepsilon$. Once a partial sum of the rearranged series contains all the terms $a_1, \ldots, a_N$, it differs from $S$ by less than $2\varepsilon$.

## Preveri se

? Which series does not belong with the others?
- $\sum \dfrac{(-1)^n}{n^2}$
~ $\sum \frac{1}{n^2}$ converges ($p = 2 > 1$), so this series converges absolutely, as do two of the others.
- $\sum \dfrac{(-1)^n}{2^n}$
~ A geometric series with $|q| = \frac12$ converges absolutely.
+ $\sum \dfrac{(-1)^n}{n}$
- $\sum \dfrac{(-1)^n}{n!}$
~ The ratio test gives $q = 0$, so the series converges absolutely.
> It is the only one that converges just conditionally: $\sum \frac1n$ diverges, but Leibniz guarantees convergence.

? How many of the first terms of the series $\sum \frac{(-1)^{n+1}}{n^2}$ are enough for the error to be certainly at most $0.01$?
- $10$
~ You took $|a_n| \le 0.01$ instead of the first omitted term $a_{n+1}$.
+ $9$
- $99$
~ It would be so for terms $\frac1n$. Here the terms are $\frac{1}{n^2}$, which decrease faster.
- $100$
~ This is $n^2$ at $n = 10$, not the number of terms; moreover, the error is measured by $a_{n+1}$, not $a_n$.
> Leibniz: $|S - S_n| \le \frac{1}{(n+1)^2} \le 0.01$, so $n + 1 \ge 10$ and $n \ge 9$.

? A series $\sum a_n$ converges conditionally. What follows for the sum of its positive terms only?
- It converges, because the whole series converges.
~ If the positive part converged, the negative part would converge too, and with it $\sum|a_n|$; that would be absolute convergence.
+ It diverges to $+\infty$.
- It converges to half the sum of the series.
~ There is no reason for a half; the positive and negative parts are both infinite.
> Under conditional convergence the sums of the positive and of the negative terms are both infinite; this is exactly why Riemann's theorem allows a rearrangement to any sum.

? A solution: “1) For $\sum\frac1n$ we have $\frac{a_{n+1}}{a_n} = \frac{n}{n+1}$. 2) This is less than $1$ for every $n$. 3) By the ratio test the series converges.” Which step is wrong?
- Step 1
~ The ratio is calculated correctly: $\frac{1/(n+1)}{1/n} = \frac{n}{n+1}$.
- Step 2
~ The inequality $\frac{n}{n+1} < 1$ does hold for every $n$.
+ Step 3
> The test requires a limit $q < 1$; here $q = \lim \frac{n}{n+1} = 1$, so the test is inconclusive, and the harmonic series diverges.

? In a game a player gains or loses $\frac{10}{2^n}$ points in the $n$th round, depending on the outcome. Can a server that adds up the rounds in a different order get a different final result?
- Yes, infinite sums can always change when they are rearranged.
~ This is true only for conditionally convergent series. Here $\sum \frac{10}{2^n} = 10$ is finite.
- Yes, if there are more minuses than pluses.
~ The ratio of the signs has no influence; what decides is whether the sum of the absolute values converges.
+ No, because the series converges absolutely.
> $\sum |a_n| = \sum \frac{10}{2^n} = 10$ converges, so every rearrangement has the same sum (Dirichlet).

:::simboli
n | index of the term
a_n, a_{n+1} | n-th (and the next) term of the series
S | sum of the series
S_n | n-th partial sum | S_n = a_1 + a_2 + \dots + a_n | | we estimate the error with the difference S − Sₙ
p | exponent in the series 1/nᵖ | | | converges for p > 1
q | limit of the ratio (root) of the terms | q = \lim\limits_{n\to\infty} \dfrac{\lvert a_{n+1} \rvert}{\lvert a_n \rvert} | | q < 1 converges, q > 1 diverges
:::
