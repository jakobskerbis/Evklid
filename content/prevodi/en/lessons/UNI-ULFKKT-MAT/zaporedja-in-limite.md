---
izvirnik: 444e0f78a9b5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

We meet sequences wherever we observe something in steps: the balance of a savings account year by year, the number of bacteria after each generation, the amount of a drug in the body after each dose, the approximations to the solution of an equation that a computer calculates step by step. Often we are less interested in an individual term than in **where the sequence settles**: what the equilibrium amount of the drug will be, whether a numerical method really leads to the solution, what the limit of growth is.

The limit of a sequence is the simplest form of limit. Limits of functions, continuity, series and the integral are all built on it. The sequence $\left(1 + \frac{1}{n}\right)^n$ leads us to the number $e$, the base of the natural logarithm and of the exponential function, which describes growth, decay and compound interest.

Our route will be as follows: first we say precisely what it means for a sequence to **converge** and learn to calculate limits. Then we show why **monotonic and bounded** sequences always converge, and so arrive at **the number $e$**. Finally, with **Cauchy sequences**, we prove convergence without knowing the limit at all.

## Razlaga

**1. Sequence.** A **sequence** of real numbers is a function $a\colon \mathbb{N} \to \mathbb{R}$; the values $a_1, a_2, a_3, \dots$ are its **terms**, and $a_n$ is the **general term**. A sequence is given by a formula for the general term (e.g. $a_n = \frac{1}{n}$) or **recursively**, by an initial term and a rule for the next one (e.g. $a_1 = 1$, $a_{n+1} = 2a_n + 1$).

You know two special cases from secondary school. An **arithmetic sequence** has a constant difference $d$ between consecutive terms: $a_n = a_1 + (n - 1)d$. A **geometric sequence** has a constant ratio $q$: $a_n = a_1 q^{n-1}$. A geometric sequence describes any growth or decrease by a constant percentage in equal time steps, for example the multiplication of bacteria or radioactive decay measured in half-lives. The sum of the first $n$ terms of a geometric sequence is $S_n = a_1\frac{1 - q^n}{1 - q}$ for $q \neq 1$; since $q^n \to 0$ for $|q| < 1$, we have $S_n \to \frac{a_1}{1 - q}$. So, for example, $1 + \frac{1}{2} + \frac{1}{4} + \dots = 2$.

**2. Boundedness and monotonicity.** A sequence is

- **bounded above** if there is an $M$ with $a_n \le M$ for all $n$; **bounded below** if there is an $m$ with $a_n \ge m$; **bounded** if it is both,
- **increasing** if $a_{n+1} \ge a_n$ for all $n$, and **decreasing** if $a_{n+1} \le a_n$; **monotonic** if it is one or the other.

We check monotonicity with the difference $a_{n+1} - a_n$ (its sign) or, for positive terms, with the ratio $\frac{a_{n+1}}{a_n}$ (greater or less than $1$). For recursive sequences we often use **mathematical induction**.

The number $s$ is the **least upper bound** or supremum of the sequence, $s = \sup a_n$, if $s$ is an upper bound ($a_n \le s$ for all $n$) and no smaller number is an upper bound: for every $\varepsilon > 0$ there is an $n$ with $a_n > s - \varepsilon$. Similarly, the infimum $\inf a_n$ is the greatest lower bound. **The supremum axiom** (completeness of $\mathbb{R}$): every non-empty subset of $\mathbb{R}$ that is bounded above has a supremum in $\mathbb{R}$.

**3. Limit of a sequence.** **Definition.** Let $(a_n)$ be a sequence of real numbers and $L \in \mathbb{R}$. The number $L$ is the **limit** of the sequence $(a_n)$ if for every $\varepsilon > 0$ there is an $N \in \mathbb{N}$ such that

$$|a_n - L| < \varepsilon \quad \text{for all } n \ge N.$$

Loosely speaking: from some index onwards all the terms are arbitrarily close to $L$. We write $\lim_{n \to \infty} a_n = L$ or $a_n \to L$. A sequence with a limit is **convergent**, otherwise it is **divergent**. The interval $(L - \varepsilon, L + \varepsilon)$ is the **$\varepsilon$-neighbourhood** of the limit: only finitely many terms lie outside it.

Examples of divergence: $a_n = n$ grows without bound (we write $a_n \to \infty$, but this is not convergence), $a_n = (-1)^n$ jumps between $-1$ and $1$.

:::premisli
The sequence $a_n = \frac{(-1)^n}{n}$ changes sign just as $(-1)^n$ does. Does it converge nevertheless and, if so, to what limit?
---
It converges to $0$. The terms jump from one side of zero to the other, but $|a_n - 0| = \frac{1}{n} < \varepsilon$ for all $n > \frac{1}{\varepsilon}$. A change of sign does not in itself mean divergence; $(-1)^n$ diverges because its jumps do not get smaller.
:::

**Theorem (uniqueness).** A convergent sequence has exactly one limit. *Proof.* Let $a_n \to L_1$ and $a_n \to L_2$ with $L_1 \ne L_2$. For $\varepsilon = \frac{|L_1 - L_2|}{2}$ there are $N_1$ and $N_2$ from the definition; for $n \ge \max\{N_1, N_2\}$ we have $|L_1 - L_2| \le |L_1 - a_n| + |a_n - L_2| < 2\varepsilon = |L_1 - L_2|$, a contradiction. $\square$ Changing finitely many terms does not change the limit (we only increase $N$).

**4. Rules for calculation.** **Theorem.** Let $(a_n)$ and $(b_n)$ be convergent, $a_n \to A$ and $b_n \to B$. Then

$$a_n \pm b_n \to A \pm B, \quad a_n b_n \to AB, \quad \frac{a_n}{b_n} \to \frac{A}{B} \ \text{if } B \neq 0.$$

(When $B \ne 0$, we have $b_n \ne 0$ from some index onwards.) *Proof for the sum.* For $\varepsilon > 0$ we choose $N_1$ with $|a_n - A| < \frac{\varepsilon}{2}$ for $n \ge N_1$ and $N_2$ with $|b_n - B| < \frac{\varepsilon}{2}$ for $n \ge N_2$. For $n \ge \max\{N_1, N_2\}$ we have $|(a_n + b_n) - (A + B)| \le |a_n - A| + |b_n - B| < \varepsilon$. For the product we use $a_n b_n - AB = a_n(b_n - B) + B(a_n - A)$ and the boundedness of $(a_n)$ (section 5). $\square$

For rational expressions in $n$ we divide by the highest power of $n$ in the denominator, because $\frac{1}{n^k} \to 0$ for $k > 0$.

**The squeeze theorem.** Suppose that $b_n \le a_n \le c_n$ for all $n \ge n_0$ and $\lim b_n = \lim c_n = L$. Then $(a_n)$ is convergent and $\lim a_n = L$. *Proof.* For $\varepsilon > 0$ there is an $N \ge n_0$ such that $b_n > L - \varepsilon$ and $c_n < L + \varepsilon$ for all $n \ge N$. Then $L - \varepsilon < b_n \le a_n \le c_n < L + \varepsilon$, so $|a_n - L| < \varepsilon$. $\square$

**Important limits:**

- $q^n \to 0$ for $|q| < 1$; $q^n \to \infty$ for $q > 1$; for $q \le -1$ it diverges,
- $\sqrt[n]{a} \to 1$ for $a > 0$ and $\sqrt[n]{n} \to 1$,
- $\frac{n^k}{a^n} \to 0$ for $a > 1$ (the exponential function grows faster than any power),
- $\frac{a^n}{n!} \to 0$ (the factorial grows faster than the exponential function).

*Proof of $q^n \to 0$ for $0 < |q| < 1$.* We write $\frac{1}{|q|} = 1 + h$ with $h > 0$. By Bernoulli's inequality, $(1 + h)^n \ge 1 + nh$ for $h > -1$ (proof by induction), we have $(1 + h)^n > nh$, so $0 < |q^n - 0| = |q|^n < \frac{1}{nh}$, and by the squeeze theorem $q^n \to 0$. $\square$

**5. Convergent sequences are bounded.** **Theorem.** Every convergent sequence is bounded. *Proof.* Let $a_n \to L$. For $\varepsilon = 1$ there is an $N$ such that $|a_n - L| < 1$ for $n \ge N$, so $|a_n| < |L| + 1$. Then $|a_n| \le M = \max\{|a_1|, \dots, |a_{N-1}|, |L| + 1\}$ for all $n$. $\square$ The converse is not true: $(-1)^n$ is bounded but does not converge.

**6. Monotonic and bounded sequences.** **Theorem.** Let $(a_n)$ be increasing and bounded above. Then it is convergent and $\lim a_n = \sup a_n$. Likewise, a sequence that is decreasing and bounded below is convergent with limit $\inf a_n$.

*Proof.* The set of terms is non-empty and bounded above, so $s = \sup a_n$ exists by the supremum axiom. Let $\varepsilon > 0$. Since $s - \varepsilon$ is not an upper bound, there is an $N$ with $a_N > s - \varepsilon$. For $n \ge N$, because the sequence is increasing, $s - \varepsilon < a_N \le a_n \le s$, so $|a_n - s| < \varepsilon$. $\square$

The theorem is very useful for recursive sequences: first we show that the limit exists (monotonicity and boundedness), then we calculate it from the equation obtained by replacing all the terms in the recursive formula by $L$.

**7. The number $e$.** The sequence $e_n = \left(1 + \frac{1}{n}\right)^n$ is increasing and bounded above by $3$, so it converges. Its limit is **Euler's number**

$$e = \lim_{n \to \infty}\left(1 + \frac{1}{n}\right)^n \approx 2.718\,28.$$

*Proof that it is bounded and increasing.* By the binomial theorem

$$e_n = \sum_{k=0}^{n} \binom{n}{k}\frac{1}{n^k} = \sum_{k=0}^{n} \frac{1}{k!}\left(1 - \frac{1}{n}\right)\left(1 - \frac{2}{n}\right)\cdots\left(1 - \frac{k-1}{n}\right) \le \sum_{k=0}^{n} \frac{1}{k!}.$$

Since $k! \ge 2^{k-1}$, this is at most $1 + 1 + \frac{1}{2} + \frac{1}{4} + \dots < 3$. For larger $n$ each factor $1 - \frac{j}{n}$ is larger and there are more positive terms in the sum, so $e_{n+1} > e_n$. $\square$

We also have $\lim_{n \to \infty}\left(1 + \frac{x}{n}\right)^n = e^x$ for every real $x$. For expressions of the form $1^\infty$ we therefore try to obtain the form $\left(1 + \frac{1}{m}\right)^m$.

:::premisli
For $|q| < 1$ we have $q^n \to 0$. The base of the expression $\left(1 - \frac{1}{n}\right)^n$ is less than $1$ for every $n$. Does this expression also tend to $0$?
---
No, it tends to $e^{-1} \approx 0.368$ (the formula above with $x = -1$); for $n = 100$ we have $0.99^{100} \approx 0.366$. The rule $q^n \to 0$ holds for a *constant* base $q$. Here the base approaches $1$ as $n$ grows, so this is the indeterminate form $1^\infty$.
:::

**8. Subsequences and accumulation points.** Let $n_1 < n_2 < n_3 < \dots$ be an increasing sequence of natural numbers. The sequence $(a_{n_k})_k$ is a **subsequence** of the sequence $(a_n)$. **Proposition.** If $a_n \to L$, then every subsequence also tends to $L$. *Proof.* Let $\varepsilon > 0$ and let $N$ be as in the definition of the limit. Since the indices are strictly increasing, $n_k \ge k$, so for $k \ge N$ we have $n_k \ge N$ and therefore $|a_{n_k} - L| < \varepsilon$. $\square$ A number $s$ is an **accumulation point** if it is the limit of some subsequence. The sequence $(-1)^n$ has accumulation points $-1$ and $1$, so by the proposition it does not converge. **The Bolzano-Weierstrass theorem:** every bounded sequence of real numbers has at least one convergent subsequence.

**9. Cauchy sequences.** **Definition.** The sequence $(a_n)$ is a **Cauchy sequence** if for every $\varepsilon > 0$ there is an $N$ such that

$$|a_m - a_n| < \varepsilon \quad \text{for all } m, n \ge N.$$

So from some index onwards the terms are arbitrarily close to one another. **The Cauchy criterion.** A sequence of real numbers is convergent if and only if it is a Cauchy sequence. *Proof of the direction “convergent ⇒ Cauchy”.* Let $a_n \to L$ and $\varepsilon > 0$. For $\frac{\varepsilon}{2}$ there is an $N$ with $|a_n - L| < \frac{\varepsilon}{2}$ for $n \ge N$; for $m, n \ge N$ we have $|a_m - a_n| \le |a_m - L| + |L - a_n| < \varepsilon$. $\square$ The other direction needs the completeness of $\mathbb{R}$ (see “More precisely”). The advantage of the criterion: we can prove convergence without knowing the limit. This is not true in the rational numbers: the approximations $1$; $1.4$; $1.41$; $1.414$; ... of $\sqrt{2}$ are a Cauchy sequence of rational numbers, but their limit is not rational.

## Rešeni primeri

### Example 1 (easier)

Calculate $\displaystyle \lim_{n \to \infty} \frac{3n^2 - n + 2}{5n^2 + 4}$.

**Podatki:** $a_n = \dfrac{3n^2 - n + 2}{5n^2 + 4}$
**Iščemo:** $\lim_{n \to \infty} a_n$

:::formula
We divide the numerator and the denominator by the highest power in the denominator ($n^2$) and use $\frac{1}{n^k} \to 0$ for $k > 0$.
:::

**Rešitev:**

1. We divide by $n^2$: $a_n = \dfrac{3 - \frac{1}{n} + \frac{2}{n^2}}{5 + \frac{4}{n^2}}$.
2. As $n \to \infty$, the terms $\frac{1}{n}$, $\frac{2}{n^2}$ and $\frac{4}{n^2}$ tend to $0$.
3. By the rules for limits: $a_n \to \dfrac{3 - 0 + 0}{5 + 0} = \dfrac{3}{5}$.
4. Check: for $n = 10^6$ we have $a_n \approx 0.5999998$.
5. Answer: the limit is $\frac{3}{5} = 0.6$.

### Example 2

Prove from the definition that $\displaystyle \lim_{n \to \infty} \frac{2n + 1}{n + 3} = 2$, and find the smallest $N$ from which onwards $|a_n - 2| < 0.01$.

**Podatki:** $a_n = \dfrac{2n + 1}{n + 3}$, conjectured limit $L = 2$, $\varepsilon = 0.01$
**Iščemo:** a proof of convergence and the smallest index $N$

:::formula
$a_n \to L \iff \forall \varepsilon > 0\ \exists N:\ n \ge N \Rightarrow |a_n - L| < \varepsilon$
:::

**Rešitev:**

1. Difference: $a_n - 2 = \dfrac{2n + 1 - 2(n + 3)}{n + 3} = \dfrac{-5}{n + 3}$, so $|a_n - 2| = \dfrac{5}{n + 3}$.
2. In general: $\frac{5}{n + 3} < \varepsilon \iff n > \frac{5}{\varepsilon} - 3$. So for every $\varepsilon > 0$ there is a suitable $N$, and therefore the limit is $2$.
3. For $\varepsilon = 0.01$: $n > \frac{5}{0.01} - 3 = 500 - 3 = 497$.
4. Check: for $n = 497$ we have $|a_n - 2| = \frac{5}{500} = 0.01$, which is not strictly less than $0.01$; for $n = 498$ we have $\frac{5}{501} \approx 0.00998 < 0.01$. Since $\frac{5}{n + 3}$ is decreasing, the inequality also holds for all larger $n$.
5. Answer: the limit is $2$; from the index $N = 498$ onwards all the terms are less than $0.01$ away from $2$.

### Example 3 (harder)

A sequence is given recursively by $a_1 = c$ and $a_{n+1} = \sqrt{2 + a_n}$, where $c \ge 0$ is a real parameter. For which $c$ is the sequence monotonically increasing, and for which is it decreasing? Prove that it converges for every $c \ge 0$, and calculate the limit. Write down the first few terms for $c = 1$ and $c = 7$.

**Podatki:** $a_1 = c \ge 0$, $a_{n+1} = \sqrt{2 + a_n}$
**Iščemo:** the monotonicity depending on $c$, a proof of convergence and $L = \lim_{n \to \infty} a_n$

:::formula
A monotonic and bounded sequence converges. We obtain the limit from the equation $L = \sqrt{2 + L}$.
:::

**Rešitev:**

1. All the terms are non-negative: $a_1 = c \ge 0$, and if $a_n \ge 0$, then $a_{n+1} = \sqrt{2 + a_n} \ge \sqrt{2} > 0$. So the sequence is well defined.
2. Key identity (rationalisation): $a_{n+1} - 2 = \sqrt{2 + a_n} - 2 = \dfrac{a_n - 2}{\sqrt{2 + a_n} + 2}$. The denominator is positive, so $a_{n+1} - 2$ and $a_n - 2$ have the same sign. By induction: if $c < 2$, then $a_n < 2$ for all $n$; if $c > 2$, then $a_n > 2$ for all $n$; when $c = 2$, $a_n = 2$ for all $n$.
3. Monotonicity: $a_{n+1} > a_n \iff 2 + a_n > a_n^2 \iff (2 - a_n)(1 + a_n) > 0 \iff a_n < 2$, because $1 + a_n > 0$. So for $c < 2$ the sequence increases, and for $c > 2$ it decreases.
4. Convergence: for $c < 2$ it is increasing and bounded above by $2$, for $c > 2$ it is decreasing and bounded below by $2$. In both cases, by the theorem on monotonic sequences, it converges to some $L \ge 0$.
5. We square the recursive formula, $a_{n+1}^2 = 2 + a_n$, and by the rules for limits pass to the limit ($a_{n+1} \to L$ as well): $L^2 = 2 + L$, so $L^2 - L - 2 = 0$, $(L - 2)(L + 1) = 0$. The solution $L = -1$ is rejected because $L \ge 0$. This leaves $L = 2$.
6. For $c = 1$: $a_2 = \sqrt{3} \approx 1.7321$, $a_3 = \sqrt{3.7321} \approx 1.9319$, $a_4 \approx 1.9829$, $a_5 \approx 1.9957$ (increasing). For $c = 7$: $a_2 = \sqrt{9} = 3$, $a_3 = \sqrt{5} \approx 2.2361$, $a_4 \approx 2.0582$ (decreasing).
7. Answer: for $0 \le c < 2$ the sequence increases, for $c > 2$ it decreases, for $c = 2$ it is constant; for every $c \ge 0$ it converges to $L = 2$.

## Pogoste napake

- **Calculating the limit before we know that it exists.** For $a_1 = 1$, $a_{n+1} = 2a_n + 1$ the equation $L = 2L + 1$ gives $L = -1$, but the sequence $1, 3, 7, 15, \dots$ tends to $\infty$. Prove convergence first.
- **$1^\infty = 1$.** $\left(1 + \frac{1}{n}\right)^n \to e \approx 2.718$, not $1$. The base tends to $1$ but the exponent grows, and both effects matter.
- **Boundedness is enough for convergence.** $(-1)^n$ is bounded but diverges. Monotonicity (or another argument) is also needed.
- **An $N$ that depends on $n$.** In the definition of the limit $N$ may depend on $\varepsilon$, but never on $n$.
- **Dividing by the wrong power.** In $\frac{n^2 + 1}{2n^3 - n}$ we divide by $n^3$ (the highest power in the denominator); the limit is $0$, not $\frac{1}{2}$.
- **$\sqrt[n]{n} \to \infty$.** Although $n$ grows, taking the $n$-th root outweighs this growth; the limit is $1$.

## Povzetek

- $a_n \to L$: for every $\varepsilon > 0$ there is an $N$ such that $|a_n - L| < \varepsilon$ for $n \ge N$.
- A convergent sequence is bounded; the limit is unique.
- Rules for the sum, product and quotient; dividing by the highest power; the squeeze theorem.
- Important limits: $q^n \to 0$ ($|q| < 1$), $\sqrt[n]{n} \to 1$, $\frac{n^k}{a^n} \to 0$ ($a > 1$).
- A monotonic and bounded sequence converges; the limit of a recursive sequence is obtained from $L = f(L)$.
- $e = \lim \left(1 + \frac{1}{n}\right)^n \approx 2.718$, $\left(1 + \frac{x}{n}\right)^n \to e^x$.
- Cauchy sequence: the terms are arbitrarily close to one another; in $\mathbb{R}$ this is equivalent to convergence.

## Za izpit

You should be able to state:

- the definition of the limit of a sequence ($\varepsilon$–$N$) and the proof that the limit is unique;
- the theorem that a convergent sequence is bounded, with its proof, and a counterexample to the converse;
- the rules for the limit of a sum, product and quotient (with the condition $B \ne 0$) and the squeeze theorem with its proof;
- the theorem on monotonic and bounded sequences with its proof (supremum axiom) and the procedure for recursive sequences;
- the definition of the number $e$ and the proof that $\left(1 + \frac{1}{n}\right)^n$ is increasing and bounded by $3$;
- the definition of a Cauchy sequence, the Cauchy criterion and the proof of the direction “convergent ⇒ Cauchy”.

### Task 1

A sequence is given by $a_1 = c$ and $a_{n+1} = \dfrac{a_n^2 + 3}{4}$, where $c \ge 0$. For which $c$ does the sequence converge, and what is the limit then? What happens for the other $c$?

**Rešitev:**

1. Possible limits: if $a_n \to L$, then $L = \frac{L^2 + 3}{4}$, so $L^2 - 4L + 3 = 0$ and $L \in \{1, 3\}$.
2. Difference of consecutive terms: $a_{n+1} - a_n = \dfrac{a_n^2 - 4a_n + 3}{4} = \dfrac{(a_n - 1)(a_n - 3)}{4}$.
3. The function $f(x) = \frac{x^2 + 3}{4}$ is increasing on $[0, \infty)$, $f(1) = 1$ and $f(3) = 3$. Hence, by induction: $0 \le a_n < 1$ implies $\frac{3}{4} \le a_{n+1} < 1$, $1 < a_n < 3$ implies $1 < a_{n+1} < 3$, and $a_n > 3$ implies $a_{n+1} > 3$.
4. $0 \le c < 1$: all the terms are in $[0, 1)$, the difference from step 2 is positive, so the sequence is increasing and bounded by $1$. It converges to $L \le 1$, so $L = 1$. For $c = 0$: $0$; $0.75$; $0.890625$; $0.9483$ and so on.
5. $1 < c < 3$: all the terms are in $(1, 3)$, the difference is negative, so the sequence is decreasing and bounded below by $1$. It converges to $L \le c < 3$, so $L = 1$.
6. $c = 1$ or $c = 3$: the sequence is constant with limit $c$.
7. $c > 3$: all the terms are greater than $3$, the difference is positive, so the sequence is increasing. If it converged, the limit would be $L \ge c > 3$, which is neither $1$ nor $3$. An increasing sequence that does not converge is not bounded above, so $a_n \to \infty$. For $c = 4$: $4$; $4.75$; $6.390625$ and so on.
8. Answer: the sequence converges if and only if $0 \le c \le 3$; the limit is $1$ for $0 \le c < 3$ and $3$ for $c = 3$. For $c > 3$ it diverges to $\infty$.

### Task 2

Calculate the limits: a) $\lim\limits_{n \to \infty}\left(\sqrt{n^2 + 3n} - n\right)$, b) $\lim\limits_{n \to \infty}\left(\dfrac{n + 3}{n - 1}\right)^{2n}$, c) $\lim\limits_{n \to \infty}\sqrt[n]{2^n + 3^n}$.

**Rešitev:**

1. a) The form $\infty - \infty$; we multiply by $\frac{\sqrt{n^2 + 3n} + n}{\sqrt{n^2 + 3n} + n}$ and obtain $\dfrac{3n}{\sqrt{n^2 + 3n} + n} = \dfrac{3}{\sqrt{1 + \frac{3}{n}} + 1} \to \dfrac{3}{2}$.
2. b) The form $1^\infty$: $\frac{n + 3}{n - 1} = 1 + \frac{4}{n - 1}$. With $m = n - 1$ the expression is $\left(1 + \frac{4}{m}\right)^{2m + 2} = \left[\left(1 + \frac{4}{m}\right)^m\right]^2 \cdot \left(1 + \frac{4}{m}\right)^2$.
3. The first factor tends to $(e^4)^2 = e^8$, the second to $1$; by the product rule the limit is $e^8 \approx 2981$.
4. c) Squeeze theorem: $3^n \le 2^n + 3^n \le 2 \cdot 3^n$, so $3 \le \sqrt[n]{2^n + 3^n} \le 3\sqrt[n]{2}$. Since $\sqrt[n]{2} \to 1$, both bounds tend to $3$.
5. Answer: a) $\frac{3}{2}$, b) $e^8$, c) $3$.

### Task 3

State the squeeze theorem precisely and prove it. Then prove: if $(a_n)$ is bounded and $b_n \to 0$, then $a_n b_n \to 0$. Decide, with justification, whether the assumption of boundedness can be omitted.

**Rešitev:**

1. Theorem: suppose that $b_n \le a_n \le c_n$ for all $n \ge n_0$ and $\lim b_n = \lim c_n = L$. Then $(a_n)$ is convergent and $\lim a_n = L$.
2. Proof: for $\varepsilon > 0$ there are $N_1$ with $b_n > L - \varepsilon$ for $n \ge N_1$ and $N_2$ with $c_n < L + \varepsilon$ for $n \ge N_2$. For $n \ge \max\{n_0, N_1, N_2\}$ we have $L - \varepsilon < b_n \le a_n \le c_n < L + \varepsilon$, so $|a_n - L| < \varepsilon$.
3. Let $|a_n| \le M$ for all $n$. Then $0 \le |a_n b_n| \le M|b_n|$ and $M|b_n| \to 0$, so by the squeeze theorem $|a_n b_n| \to 0$. Since $|a_n b_n - 0| = |a_n b_n|$, by definition $a_n b_n \to 0$ as well.
4. Example: $\frac{\sin n}{n} \to 0$, since $|\sin n| \le 1$ and $\frac{1}{n} \to 0$.
5. Boundedness must not be omitted: for $a_n = n$ and $b_n = \frac{1}{n} \to 0$ we have $a_n b_n = 1 \to 1 \ne 0$.
6. Answer: the statement is true for bounded $(a_n)$, but not without boundedness.

## Drugače: Na sliki

Draw the terms of the sequence as points $(n, a_n)$ in the plane. For $a_n = \frac{2n + 1}{n + 3}$ you get the points $(1,\ 0.75)$; $(2,\ 1)$; $(3,\ 1.17)$; $(10,\ 1.62)$, which approach the horizontal line $y = 2$ from below. Around this line draw a band of width $2\varepsilon$. The definition of the limit says: no matter how narrow a band you choose, from some $N$ onwards all the points lie in the band.

The second way is the number line: mark the terms on the axis. For a convergent sequence the points cluster around $L$. For $(-1)^n$, however, they jump between two points, $-1$ and $1$, and do not gather at either of them.

Imagine the recursive sequence $a_{n+1} = \sqrt{2 + a_n}$ as a “cobweb”: draw $y = \sqrt{2 + x}$ and $y = x$. From $a_1$ go vertically to the curve, then horizontally to the line, and then vertically again. The steps climb towards the intersection $(2, 2)$.

## Drugače: Uporaba v stroki

**Multiple extraction.** We extract a substance from $100\,\mathrm{mL}$ of an aqueous solution with a total of $100\,\mathrm{mL}$ of organic solvent; the distribution coefficient is $D = 4$. With a single extraction, a fraction $\frac{1}{1 + 4} = 0.2$ remains in the water. If we divide the solvent into $n$ equal portions, $\left(1 + \frac{4}{n}\right)^{-n}$ remains: for $n = 3$ this is $\left(\frac{3}{7}\right)^3 \approx 0.0787$. The sequence decreases towards $e^{-4} \approx 0.0183$: however finely we divide the solvent, we cannot remove more than approximately $98\,\%$ of the substance. The limit involving the number $e$ thus tells us when further extractions are no longer worthwhile.

**Iterative calculation of equilibrium.** Laboratory programs calculate the concentration $x = [\mathrm{H_3O^+}]$ in $0.10\,\mathrm{M}$ acetic acid ($K_a = 1.8 \cdot 10^{-5}$) with the iteration $x_{n+1} = \sqrt{K_a(c - x_n)}$ (a rearrangement of $K_a = \frac{x^2}{c - x}$), $x_0 = 0$: $x_1 \approx 1.342 \cdot 10^{-3}$, $x_2 \approx 1.333 \cdot 10^{-3}\,\mathrm{M}$, $\mathrm{pH} \approx 2.88$. The program does not know the limit, so it stops calculating when $|x_{n+1} - x_n|$ is below a prescribed threshold: this is a practical approximation of the Cauchy condition (a small difference between consecutive terms does not in itself guarantee convergence).

**Pharmacokinetics.** A patient takes $100\,\mathrm{mg}$ of a drug every $12\,\mathrm{h}$, and between doses the body eliminates half of it. The amount immediately after a dose is $a_1 = 100\,\mathrm{mg}$, $a_{n+1} = 0.5 a_n + 100\,\mathrm{mg}$: $100$; $150$; $175$; $187.5$ ... The limit from $L = 0.5L + 100$ is $L = 200\,\mathrm{mg}$, the **steady state**, which pharmacologists use to determine the dose.

## Drugače: Korak za korakom s številkami

Let us calculate a few terms of the sequence $e_n = \left(1 + \frac{1}{n}\right)^n$.

1. $n = 1$: $(1 + 1)^1 = 2$.
2. $n = 2$: $1.5^2 = 2.25$.
3. $n = 5$: $1.2^5 = 2.48832$.
4. $n = 10$: $1.1^{10} \approx 2.59374$.
5. $n = 100$: $1.01^{100} \approx 2.70481$.
6. $n = 1000$: $1.001^{1000} \approx 2.71692$.
7. **Observation.** The terms increase, but more and more slowly, and stay below $3$. They approach $e \approx 2.71828$.
8. **Rate of convergence.** At $n = 1000$ the difference from $e$ is still approximately $0.00136$. For calculating the number $e$ accurately, the series $1 + 1 + \frac{1}{2!} + \frac{1}{3!} + \dots$ is therefore much better: after only ten terms it gives six correct decimal places (the error is approximately $3 \cdot 10^{-7}$).

## Drugače: Bolj natančno

**The Bolzano-Weierstrass theorem (sketch of the proof).** Let all the terms be in $[m, M]$. We halve the interval; at least one half contains infinitely many terms, so we choose it, and in it one term with an index greater than the one chosen before. We repeat the procedure: we get nested intervals with lengths $\frac{M - m}{2^k} \to 0$ and a subsequence whose terms lie in these intervals. The left endpoints form an increasing bounded sequence, which therefore has a limit $L$ (completeness of $\mathbb{R}$); the right endpoints differ from the left ones by a length that tends to $0$, so they also tend to $L$. By the squeeze theorem the chosen subsequence tends to $L$.

**The Cauchy criterion, direction “Cauchy ⇒ convergent”.** A Cauchy sequence is bounded (for $\varepsilon = 1$ all the terms from $N$ onwards are in $(a_N - 1, a_N + 1)$). By the Bolzano-Weierstrass theorem it has a subsequence $a_{n_k} \to L$. For $\varepsilon > 0$ we choose $N$ from the Cauchy condition for $\frac{\varepsilon}{2}$ and $k$ with $n_k \ge N$ and $|a_{n_k} - L| < \frac{\varepsilon}{2}$; for $n \ge N$ we have $|a_n - L| \le |a_n - a_{n_k}| + |a_{n_k} - L| < \varepsilon$. The completeness of the real numbers is essential here.

## Preveri se

? What is $\displaystyle \lim_{n \to \infty} \left(1 + \frac{1}{n}\right)^{2n}$?
- $e$
~ You overlooked the exponent $2n$: the expression is the square of a sequence that tends to $e$.
+ $e^2$
- $1$
~ The base tends to $1$, but the exponent grows without bound; $1^\infty$ is an indeterminate form, not $1$.
> $\left(1 + \frac{1}{n}\right)^{2n} = \left[\left(1 + \frac{1}{n}\right)^n\right]^2 \to e^2$. The answer $1$ is a false “solution” of the indeterminate form $1^\infty$.

? What is $\displaystyle \lim_{n \to \infty} \frac{n^2 + 1}{2n^3 - n}$?
+ $0$
- $\frac{1}{2}$
~ You compared only the coefficients $1$ and $2$; this works only for equal degrees, but here the denominator has the higher degree.
- $\infty$
~ The numerator does grow without bound, but the denominator ($n^3$) grows faster, so the fraction gets smaller and smaller.
> The denominator has the higher degree; after dividing by $n^3$ we get $\frac{1/n + 1/n^3}{2 - 1/n^2} \to \frac{0}{2} = 0$.

? Which statement is true for sequences of real numbers?
+ Every convergent sequence is bounded.
- Every bounded sequence is convergent.
~ The converse of the theorem is not true: $(-1)^n$ is bounded but jumps between $-1$ and $1$.
- Every monotonic sequence is convergent.
~ Monotonicity alone is not enough, boundedness is also needed: $a_n = n$ is increasing and tends to $\infty$.
> Counterexamples to the second and third statements are $(-1)^n$ (bounded, does not converge) and $a_n = n$ (monotonic, does not converge).

? The sequence $a_1 = 2$, $a_{n+1} = 0.5\, a_n + 3$ is convergent. What is its limit?
+ $6$
- $3$
~ This is only the added term; in the equation $L = 0.5L + 3$ you still have to solve for $L$.
- $1.5$
~ From $0.5L = 3$ you multiplied $3$ by $0.5$ instead of dividing.
> From $L = 0.5L + 3$ it follows that $0.5L = 3$, so $L = 6$.

:::simboli
a_n | general (n-th) term of the sequence | | |
L | limit of the sequence | L = \lim_{n \to \infty} a_n | |
\varepsilon | arbitrarily small positive number (radius of the neighbourhood) | | | ε > 0
n | index of the term | | | a natural number
N | index from which onwards all the terms are close to L | | | depends on ε
b_n | general term of the second sequence | | |
A | limit of the sequence (aₙ) | A = \lim_{n \to \infty} a_n | |
B | limit of the sequence (bₙ) | B = \lim_{n \to \infty} b_n | | for the quotient, B ≠ 0
e | Euler's number | e = \lim_{n \to \infty}\left(1 + \frac{1}{n}\right)^n | | e ≈ 2{,}718 28
a_m | term of the sequence with index m | | |
m | second index (Cauchy condition) | | | m, n ≥ N
k | exponent of a power (also the summation index) | | | 1/nᵏ → 0 holds for k > 0
:::
