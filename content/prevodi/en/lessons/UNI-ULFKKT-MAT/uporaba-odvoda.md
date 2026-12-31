---
izvirnik: a0751fb433dc
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Once we know how to differentiate, the derivative becomes a tool for answering very practical questions. When is the concentration of a drug in the blood highest? What dimensions should a can have so that we use as little material as possible? At what temperature is the rate of an enzyme reaction highest? How do we calculate $\sin(0.1)$ or $\ln(1.2)$ without a calculator? What is the limit of an expression that gives $\frac{0}{0}$ when no algebraic simplification helps?

We answer all these questions with the derivative. The sign of the derivative tells us where the function increases and decreases, and the zeros of the derivative point to **extrema**. The second derivative tells us how the graph is curved. Higher-order derivatives give the **Taylor polynomial**, which locally replaces the function with a simple polynomial.

You will learn:

- the **mean value theorem** (Lagrange's theorem) and what follows from it about monotonicity,
- to find local and global **extrema** and solve optimisation problems,
- to **sketch the curve of a function**,
- to calculate limits with **L'Hôpital's rule**,
- to approximate a function with a **Taylor polynomial** and estimate the error.

## Razlaga

**1. Rolle's theorem and the mean value theorem.** Let $f$ be continuous on $[a, b]$ and differentiable on $(a, b)$.

- **Rolle's theorem:** if $f(a) = f(b)$, there is a $\xi \in (a, b)$ with $f'(\xi) = 0$.
- **Mean value theorem (Lagrange's theorem):** there is a $\xi \in (a, b)$ such that

$$f'(\xi) = \frac{f(b) - f(a)}{b - a}.$$

Somewhere the tangent is parallel to the secant through the endpoints of the graph. Physically: if the average speed of a car over a stretch is $90\,\mathrm{km/h}$, then at some moment its instantaneous speed is also exactly $90\,\mathrm{km/h}$.

*Proof of Rolle's theorem.* By the extreme value theorem (Weierstrass's theorem) $f$ reaches its largest value $M$ and its smallest value $m$ on $[a, b]$. If $M = m$, then $f$ is constant and $f' = 0$ everywhere on $(a, b)$. Otherwise, because $f(a) = f(b)$, at least one of them is reached at an interior point $\xi$, and there $f'(\xi) = 0$ by Fermat's theorem (part 2). $\square$

*Proof of the mean value theorem.* The function $\varphi(x) = f(x) - \frac{f(b) - f(a)}{b - a}(x - a)$ is continuous on $[a, b]$, differentiable on $(a, b)$, and $\varphi(a) = \varphi(b) = f(a)$. By Rolle's theorem there is a $\xi$ with $0 = \varphi'(\xi) = f'(\xi) - \frac{f(b) - f(a)}{b - a}$. $\square$

**Consequences for monotonicity.** Let $f$ be continuous on the interval $I$ and differentiable at its interior points.

- If $f' > 0$ in the interior of $I$, then $f$ is strictly increasing on $I$,
- if $f' < 0$, then $f$ is strictly decreasing,
- if $f' = 0$, then $f$ is constant.

*Proof.* For $x_1 < x_2$ from $I$ the mean value theorem on $[x_1, x_2]$ gives: $f(x_2) - f(x_1) = f'(\xi)(x_2 - x_1)$. The second factor is positive, so the difference has the sign of $f'(\xi)$; when $f' = 0$, $f(x_2) = f(x_1)$. $\square$ The converse does not hold strictly: $x^3$ is strictly increasing, but $f'(0) = 0$.

The mean value theorem also gives the estimate $|f(b) - f(a)| \le M |b - a|$, where $M$ is an upper bound for $|f'|$.

**2. Local extrema.** A function has a **local maximum** at $x_0$ if $f(x) \le f(x_0)$ for all $x$ near $x_0$, and a **local minimum** if $f(x) \ge f(x_0)$. **Fermat's theorem:** let $x_0$ be an interior point of the domain, let $f$ be differentiable at $x_0$ and let $f$ have a local extremum at $x_0$; then $f'(x_0) = 0$. *Proof* (for a maximum): for small $h > 0$ we have $\frac{f(x_0 + h) - f(x_0)}{h} \le 0$, and for small $h < 0$ the quotient is $\ge 0$. The limit as $h \to 0$ exists, so $f'(x_0) \le 0$ and $f'(x_0) \ge 0$ at the same time, and therefore $f'(x_0) = 0$. $\square$ Points with $f'(x_0) = 0$ are **stationary points**. An extremum can also occur where the derivative does not exist (for example $|x|$ at $0$).

A zero of the derivative does not yet mean an extremum: $f(x) = x^3$ has $f'(0) = 0$, but no extremum at $0$. So we test a stationary point:

- **with the first derivative:** if $f'$ changes sign at $x_0$ from $+$ to $-$, there is a maximum there; from $-$ to $+$ a minimum; if the sign does not change, there is no extremum,
- **with the second derivative** (let $f$ be twice differentiable at $x_0$): if $f'(x_0) = 0$ and $f''(x_0) < 0$, there is a local maximum there; if $f''(x_0) > 0$, a local minimum; if $f''(x_0) = 0$, the test is inconclusive.

**3. Global extrema on a closed interval.** A continuous function on $[a, b]$ reaches a largest and a smallest value (the extreme value theorem). We find them by calculating the values at the stationary points in $(a, b)$, at the points where the derivative does not exist, and at the **endpoints** $a$ and $b$. The largest of these values is the global maximum, the smallest the global minimum.

**Optimisation.** In word problems we (1) choose a variable, (2) use the conditions of the problem to write the quantity to be optimised as a function of one variable, (3) determine a sensible domain, (4) find the stationary points and check that they give the required extremum.

**4. Convexity and inflection points.** **Definition.** A function $f$ is **convex** on the interval $I$ if for all $x, y \in I$ and $\lambda \in [0, 1]$ we have $f\big(\lambda x + (1 - \lambda)y\big) \le \lambda f(x) + (1 - \lambda)f(y)$ (the graph lies below every chord), and **concave** if the opposite inequality holds. **Theorem.** Let $f$ be twice differentiable on $I$. If $f'' > 0$ on the interval, then $f$ is **convex** there (the graph lies above its tangents, a “cup”); if $f'' < 0$, it is **concave** (a “cap”). A point at which the convexity changes is an **inflection point**; there $f'' = 0$ (if it exists).

**5. Curve sketching.** We draw the graph of a function step by step:

1. domain, even or odd symmetry, periodicity,
2. zeros and y-intercept $f(0)$,
3. poles and vertical asymptotes, behaviour as $x \to \pm\infty$ (horizontal or oblique asymptotes),
4. first derivative: stationary points, intervals of increase and decrease, extrema,
5. second derivative: intervals of convexity and concavity, inflection points,
6. a sketch of the graph that agrees with all the findings.

**6. L'Hôpital's rule.** The basis is **Cauchy's theorem:** if $f$ and $g$ are continuous on $[a, b]$ and differentiable on $(a, b)$, there is a $\xi \in (a, b)$ with $\big(f(b) - f(a)\big)g'(\xi) = \big(g(b) - g(a)\big)f'(\xi)$. Let $f$ and $g$ be differentiable in a neighbourhood of $a$ (except perhaps at $a$), let $g'(x) \neq 0$ for $x \neq a$ in this neighbourhood, and let $\lim f = \lim g = 0$ or $\lim |g| = \infty$. If the limit $\lim_{x \to a} \frac{f'(x)}{g'(x)}$ exists, then

$$\lim_{x \to a} \frac{f(x)}{g(x)} = \lim_{x \to a} \frac{f'(x)}{g'(x)}.$$

The rule also holds for $a = \pm\infty$ and for one-sided limits. We differentiate the numerator and the denominator **separately**, not as a quotient. We can use the rule several times in a row. We first convert other indeterminate forms to $\frac{0}{0}$ or $\frac{\infty}{\infty}$: we write $0 \cdot \infty$ as $\frac{f}{1/g}$, and for $1^\infty$, $0^0$, $\infty^0$ we take logarithms. Example: $\lim_{x \to 0^+} x \ln x = \lim \frac{\ln x}{1/x} = \lim \frac{1/x}{-1/x^2} = \lim (-x) = 0$.

**7. Taylor polynomial.** Let $f$ have derivatives up to order $n$ at the point $a$. The **Taylor polynomial** of degree $n$ about $a$ is

$$T_n(x) = f(a) + f'(a)(x - a) + \frac{f''(a)}{2!}(x - a)^2 + \dots + \frac{f^{(n)}(a)}{n!}(x - a)^n.$$

This is the only polynomial of degree at most $n$ that has at $a$ the same value and the same derivatives up to order $n$ as $f$. *Derivation:* for $p(x) = \sum_{k=0}^{n} c_k (x - a)^k$ we have $p^{(k)}(a) = k!\, c_k$, since after differentiating $k$ times all the other terms give $0$ at $a$; the condition $p^{(k)}(a) = f^{(k)}(a)$ gives $c_k = \frac{f^{(k)}(a)}{k!}$. For $n = 1$ this is the tangent. About $a = 0$ (Maclaurin polynomial) the most important ones are:

$$e^x \approx 1 + x + \frac{x^2}{2!} + \frac{x^3}{3!}, \quad \sin x \approx x - \frac{x^3}{3!},$$

$$\cos x \approx 1 - \frac{x^2}{2!}, \quad \ln(1 + x) \approx x - \frac{x^2}{2} + \frac{x^3}{3}.$$

**Taylor's formula with remainder.** Let $f$ have derivatives up to order $n + 1$ on an interval containing $a$ and $x$. Then $f(x) = T_n(x) + R_n(x)$, where the remainder in **Lagrange form** is

$$R_n(x) = \frac{f^{(n+1)}(\xi)}{(n + 1)!}(x - a)^{n+1}$$

for some $\xi$ between $a$ and $x$. If $|f^{(n+1)}| \le M$, the error is at most $\frac{M}{(n + 1)!}|x - a|^{n+1}$. For $n = 0$ this is exactly the mean value theorem.

## Rešeni primeri

### Example 1 (easier)

Find the local extrema and the inflection point of the function $f(x) = x^3 - 3x^2 - 9x + 5$, and determine the intervals of increase and decrease.

**Podatki:** $f(x) = x^3 - 3x^2 - 9x + 5$, $D_f = \mathbb{R}$
**Iščemo:** the stationary points, the type of extrema, the intervals of monotonicity and the inflection point

:::formula
Stationary points: $f'(x) = 0$. Second-derivative test: $f''(x_0) < 0$ maximum, $f''(x_0) > 0$ minimum. Inflection point: $f''$ changes sign.
:::

**Rešitev:**

1. $f'(x) = 3x^2 - 6x - 9 = 3(x^2 - 2x - 3) = 3(x - 3)(x + 1)$; the stationary points are $x = -1$ and $x = 3$.
2. Sign of $f'$: positive for $x < -1$, negative for $-1 < x < 3$, positive for $x > 3$. The function increases on $(-\infty, -1)$ and $(3, \infty)$ and decreases on $(-1, 3)$.
3. $f''(x) = 6x - 6$; $f''(-1) = -12 < 0$, so at $x = -1$ there is a local maximum $f(-1) = -1 - 3 + 9 + 5 = 10$.
4. $f''(3) = 12 > 0$, so at $x = 3$ there is a local minimum $f(3) = 27 - 27 - 27 + 5 = -22$.
5. $f''(x) = 0$ at $x = 1$, where $f''$ changes sign; the inflection point is $(1, f(1)) = (1, -6)$.
6. Answer: local maximum $T_{\max}(-1, 10)$, local minimum $T_{\min}(3, -22)$, inflection point $P(1, -6)$; the function decreases on $(-1, 3)$ and increases elsewhere.

### Example 2

Calculate $\displaystyle \lim_{x \to 0} \frac{e^x - 1 - x}{x^2}$.

**Podatki:** $f(x) = e^x - 1 - x$, $g(x) = x^2$, $x \to 0$
**Iščemo:** the limit $\lim_{x \to 0} \frac{f(x)}{g(x)}$

:::formula
L'Hôpital's rule: for $\frac{0}{0}$ or $\frac{\infty}{\infty}$ we have $\lim \frac{f}{g} = \lim \frac{f'}{g'}$ if the limit on the right exists.
:::

**Rešitev:**

1. At $x = 0$: $f(0) = 1 - 1 - 0 = 0$ and $g(0) = 0$. The indeterminate form $\frac{0}{0}$.
2. We differentiate the numerator and the denominator for the first time: $\frac{f'(x)}{g'(x)} = \frac{e^x - 1}{2x}$. At $x = 0$ this is again $\frac{0}{0}$.
3. The second time: $\frac{e^x}{2}$, which is continuous at $0$ and has the value $\frac{1}{2}$.
4. Since the last limit exists, by L'Hôpital's rule the previous limits also exist and are equal to it.
5. Check with the Taylor polynomial: $e^x - 1 - x = \frac{x^2}{2} + \frac{x^3}{6} + \dots$, divided by $x^2$, tends to $\frac{1}{2}$.
6. Answer: the limit is $\frac{1}{2}$.

### Example 3 (harder)

Write down the third-degree Taylor polynomial of the function $f(x) = \ln(1 + x)$ about $a = 0$, use it to calculate $\ln 1.2$ approximately, and estimate the error with the Lagrange form of the remainder. Then determine the lowest degree $n$ for which the estimate of the remainder guarantees an error of less than $10^{-4}$, and calculate this approximation.

**Podatki:** $f(x) = \ln(1 + x)$, $a = 0$, degree $n = 3$, point $x = 0.2$, permitted error $10^{-4}$
**Iščemo:** $T_3(x)$, the approximation $T_3(0.2)$, an upper bound for the error $|R_3(0.2)|$, the smallest $n$ with $|R_n(0.2)| < 10^{-4}$, and $T_n(0.2)$

:::formula
$T_n(x) = \sum_{k=0}^{n} \dfrac{f^{(k)}(0)}{k!} x^k$, $\quad R_n(x) = \dfrac{f^{(n+1)}(\xi)}{(n + 1)!} x^{n+1}$, $\xi$ between $0$ and $x$.
:::

**Rešitev:**

1. Derivatives: $f'(x) = \frac{1}{1 + x}$, $f''(x) = -\frac{1}{(1 + x)^2}$, $f'''(x) = \frac{2}{(1 + x)^3}$, $f^{(4)}(x) = -\frac{6}{(1 + x)^4}$.
2. Values at $0$: $f(0) = 0$, $f'(0) = 1$, $f''(0) = -1$, $f'''(0) = 2$.
3. $T_3(x) = 0 + x - \frac{1}{2!}x^2 + \frac{2}{3!}x^3 = x - \frac{x^2}{2} + \frac{x^3}{3}$.
4. $T_3(0.2) = 0.2 - 0.02 + \frac{0.008}{3} \approx 0.2 - 0.02 + 0.002667 = 0.182667$.
5. Estimate of the remainder: $|R_3(0.2)| = \frac{6}{(1 + \xi)^4 \cdot 4!} \cdot 0.2^4 \le \frac{6}{24} \cdot 0.0016 = 0.0004$, because $(1 + \xi)^4 \ge 1$ for $\xi \in (0,\ 0.2)$.
6. Comparison: exactly, $\ln 1.2 \approx 0.182322$; the actual error is approximately $0.000345$, which is below the estimate $0.0004$. This is more than $10^{-4}$, so we need a higher degree.
7. General derivative (induction from step 1): $f^{(k)}(x) = \frac{(-1)^{k-1}(k - 1)!}{(1 + x)^k}$. So $|R_n(0.2)| = \frac{n!}{(1 + \xi)^{n+1}(n + 1)!}\, 0.2^{n+1} \le \frac{0.2^{n+1}}{n + 1}$.
8. For $n = 3$ the bound is $\frac{0.0016}{4} = 0.0004$ (as above), and for $n = 4$ it is $\frac{0.00032}{5} = 0.000064 < 10^{-4}$. The lowest degree is $n = 4$.
9. The coefficient of $x^4$ is $\frac{f^{(4)}(0)}{4!} = -\frac{6}{24} = -\frac{1}{4}$, so $T_4(0.2) = T_3(0.2) - \frac{0.2^4}{4} = 0.182667 - 0.0004 = 0.182267$.
10. Check: $0.182322 - 0.182267 = 0.000055$, which is below the bound $0.000064$.
11. Answer: $T_3(x) = x - \frac{x^2}{2} + \frac{x^3}{3}$ gives $\ln 1.2 \approx 0.1827$ with an error of at most $0.0004$; for an error below $10^{-4}$ we need $n = 4$, which gives $\ln 1.2 \approx 0.18227$.

## Pogoste napake

- **Zero of the derivative = extremum.** For $x^3$ we have $f'(0) = 0$, but there is no extremum. Always check the change of sign of $f'$ or the sign of $f''$.
- **Forgotten endpoints.** For a global extremum on $[a, b]$ the largest value is often at an endpoint, where the derivative is not $0$.
- **L'Hôpital applied to the quotient.** A student differentiates $\frac{f}{g}$ by the quotient rule. Correct: differentiate the numerator and the denominator separately.
- **L'Hôpital without an indeterminate form.** For $\lim_{x \to 0} \frac{\cos x}{x + 1} = 1$ we must not use the rule; differentiating would give the wrong value $\frac{-\sin 0}{1} = 0$.
- **Forgotten factorials in the Taylor polynomial.** The coefficient of $(x - a)^k$ is $\frac{f^{(k)}(a)}{k!}$, not $f^{(k)}(a)$.
- **A Taylor approximation far from the centre of expansion.** The polynomial is good only near $a$. For $\ln(1 + x)$ at $x = 2$ the polynomials about $0$ do not converge to the true value at all.
- **An inflection point from $f'' = 0$ alone.** For $x^4$ we have $f''(0) = 0$, but there is no inflection point, because $f''$ does not change sign.

## Povzetek

- Mean value theorem: $f'(\xi) = \frac{f(b) - f(a)}{b - a}$ for some $\xi \in (a, b)$; hence $f' > 0 \Rightarrow$ increasing, $f' < 0 \Rightarrow$ decreasing.
- Stationary points: $f'(x_0) = 0$; maximum for $f''(x_0) < 0$, minimum for $f''(x_0) > 0$.
- Global extrema on $[a, b]$: compare the values at the stationary points and at the endpoints.
- $f'' > 0$ convex, $f'' < 0$ concave; inflection point where $f''$ changes sign.
- L'Hôpital: for $\frac{0}{0}$ or $\frac{\infty}{\infty}$ we have $\lim \frac{f}{g} = \lim \frac{f'}{g'}$.
- Taylor: $T_n(x) = \sum_{k=0}^{n} \frac{f^{(k)}(a)}{k!}(x - a)^k$, error $R_n = \frac{f^{(n+1)}(\xi)}{(n + 1)!}(x - a)^{n+1}$.

## Za izpit

You need to be able to state:

- Rolle's theorem and the mean value theorem with all the conditions (continuous on $[a, b]$, differentiable on $(a, b)$) and their proofs,
- Fermat's theorem with a proof, and an example showing that $f'(x_0) = 0$ is not a sufficient condition for an extremum,
- the theorem on monotonicity ($f' > 0 \Rightarrow$ strictly increasing, $f' = 0 \Rightarrow$ constant) with a proof from the mean value theorem,
- the definition of convexity and the sufficient conditions for an extremum with the first and second derivatives,
- L'Hôpital's rule with all the conditions,
- Taylor's formula with the Lagrange remainder, the derivation of the coefficients $\frac{f^{(k)}(a)}{k!}$ and the error estimate.

### Task 1

Sketch the curve of the function $f(x) = x^2 e^{-x}$: determine the zeros, asymptotes, intervals of monotonicity, extrema, intervals of convexity and inflection points. Then find the global maximum and minimum of the function on the interval $[-1, 4]$.

**Rešitev:**

1. $D_f = \mathbb{R}$, the function is neither even nor odd. The only zero is $x = 0$ (double), and $f(x) \ge 0$ everywhere.
2. As $x \to \infty$, the expression $\frac{x^2}{e^x}$ has the form $\frac{\infty}{\infty}$; L'Hôpital twice: $\frac{2x}{e^x} \to \frac{2}{e^x} \to 0$. On the right there is a horizontal asymptote $y = 0$. As $x \to -\infty$, $f(x) \to \infty$ (both factors grow); there are no vertical asymptotes, because $f$ is continuous.
3. $f'(x) = 2x e^{-x} - x^2 e^{-x} = x(2 - x)e^{-x}$; stationary points $x = 0$ and $x = 2$. Since $e^{-x} > 0$, the sign of $f'$ equals the sign of $x(2 - x)$: $f$ decreases on $(-\infty, 0)$, increases on $(0, 2)$ and decreases on $(2, \infty)$.
4. At $x = 0$ the sign of $f'$ changes from $-$ to $+$: local minimum $f(0) = 0$. At $x = 2$ it changes from $+$ to $-$: local maximum $f(2) = 4e^{-2} \approx 0.541$.
5. $f''(x) = (2 - 2x)e^{-x} - (2x - x^2)e^{-x} = (x^2 - 4x + 2)e^{-x}$, zeros $x = 2 \pm \sqrt{2}$, so $x \approx 0.586$ and $x \approx 3.414$.
6. $f'' > 0$ on $(-\infty, 2 - \sqrt2)$ and $(2 + \sqrt2, \infty)$ (convex), $f'' < 0$ in between (concave). Inflection points: $(0.586,\ 0.191)$ and $(3.414,\ 0.384)$.
7. Global extrema on $[-1, 4]$: both stationary points lie in the interval, so we compare $f(-1) = e \approx 2.718$, $f(0) = 0$, $f(2) \approx 0.541$ and $f(4) = 16e^{-4} \approx 0.293$.
8. Answer: local minimum $(0, 0)$, local maximum $(2,\ 0.541)$, inflection points at $x = 2 \pm \sqrt2$, asymptote $y = 0$ as $x \to \infty$. On $[-1, 4]$ the global maximum is $e \approx 2.718$ at the endpoint $x = -1$ (not at the local maximum), and the global minimum is $0$ at $x = 0$.

### Task 2

State the mean value theorem precisely and prove it using Rolle's theorem. Then prove: if $f$ is differentiable on an interval $I$ and $f'(x) = 0$ for all $x \in I$, then $f$ is constant on $I$. Also justify whether the equation $e^x = 2 - x$ has exactly one real solution.

**Rešitev:**

1. Theorem: let $f$ be continuous on $[a, b]$ and differentiable on $(a, b)$. Then there is a $\xi \in (a, b)$ such that $f'(\xi) = \frac{f(b) - f(a)}{b - a}$.
2. Proof: $\varphi(x) = f(x) - \frac{f(b) - f(a)}{b - a}(x - a)$ is continuous on $[a, b]$, differentiable on $(a, b)$, $\varphi(a) = f(a)$ and $\varphi(b) = f(b) - \big(f(b) - f(a)\big) = f(a)$. By Rolle's theorem $\varphi'(\xi) = 0$ for some $\xi$, and this is $f'(\xi) = \frac{f(b) - f(a)}{b - a}$. $\square$
3. Corollary: choose any $x_1 < x_2$ from $I$. On $[x_1, x_2]$ the conditions are satisfied, so $f(x_2) - f(x_1) = f'(\xi)(x_2 - x_1) = 0$. Since $x_1$, $x_2$ are arbitrary, $f$ is constant. $\square$
4. Equation: let $g(x) = e^x + x - 2$. Since $g(0) = -1 < 0$ and $g(1) = e - 1 > 0$ and $g$ is continuous, by the intermediate value theorem (Bolzano's theorem: a continuous function that changes sign on an interval has a zero there) it has a zero in $(0, 1)$.
5. Uniqueness: $g'(x) = e^x + 1 > 0$, so $g$ is strictly increasing and has at most one zero. (Alternatively: by Rolle's theorem two zeros would give $g'(\xi) = 0$, which is not possible.)
6. Answer: the equation $e^x = 2 - x$ has exactly one real solution, and it lies in the interval $(0, 1)$.

## Drugače: Na sliki

Draw the graph from Example 1. For large negative $x$ it is deep below, then it rises to the top $(-1, 10)$, where the tangent is horizontal. From there it falls through the inflection point $(1, -6)$, where the fall is steepest, to the bottom $(3, -22)$, where the tangent is horizontal again, and then it rises again towards $+\infty$. To the left of the inflection point the graph is a “cap” (concave), to the right a “cup” (convex).

The mean value theorem in a picture: join the endpoints of the graph on $[a, b]$ with a secant. If you move the secant parallel to itself, it will touch the graph as a tangent at least once; there $f'(\xi)$ equals the gradient of the secant.

Taylor polynomials for $e^x$ about $0$: the tangent $1 + x$ agrees with the graph only in a neighbourhood of the point $(0, 1)$; the parabola $1 + x + \frac{x^2}{2}$ fits over a wider region; each further polynomial hugs the graph even further.

## Drugače: Uporaba v stroki

**Consecutive reactions in a reactor.** For $\mathrm{A} \xrightarrow{k_1} \mathrm{B} \xrightarrow{k_2} \mathrm{C}$ (first order, $k_1 \neq k_2$) the concentration of the intermediate is $c_B(t) = \frac{c_{A,0}k_1}{k_2 - k_1}\left(e^{-k_1 t} - e^{-k_2 t}\right)$. From $c_B'(t) = 0$ it follows that $k_1 e^{-k_1 t} = k_2 e^{-k_2 t}$ and $t_{\max} = \frac{\ln(k_2/k_1)}{k_2 - k_1}$. For $k_1 = 0.20\,\mathrm{min^{-1}}$ and $k_2 = 0.10\,\mathrm{min^{-1}}$ we have $t_{\max} = \frac{\ln 0.5}{-0.10} \approx 6.9\,\mathrm{min}$: this is when we stop the reaction if B is the desired product.

**Pharmacokinetics.** For oral intake the concentration of a drug in the blood is often described by $c(t) = A t e^{-kt}$. The derivative $c'(t) = A e^{-kt}(1 - kt)$ equals $0$ at $t = \frac{1}{k}$; before that the concentration rises, afterwards it falls. For $k = 0.25\,\mathrm{h^{-1}}$ the peak is after $4\,\mathrm{h}$.

**Propagation of measurement error.** The differential (the first-degree Taylor polynomial) gives $\Delta f \approx f'(x)\,\Delta x$. For $\mathrm{pH} = -\log_{10} c$ we have $|\Delta\mathrm{pH}| \approx \frac{1}{\ln 10}\frac{|\Delta c|}{c} \approx 0.434\,\frac{|\Delta c|}{c}$: a relative error of the concentration of $2\,\%$ gives an uncertainty in pH of approximately $0.009$.

**Packaging.** A cylindrical can with volume $V$ has the smallest surface area $S(r) = 2\pi r^2 + \frac{2V}{r}$ at $r = \sqrt[3]{\frac{V}{2\pi}}$ and $h = 2r$. The calculation with numbers is in the section “Step by step”.

## Drugače: Korak za korakom s številkami

A can is to have a volume of $V = 1\,\mathrm{L} = 1000\,\mathrm{cm^3}$. What should the radius and height be for the surface area to be smallest?

1. **Variable.** The radius $r > 0$ in $\mathrm{cm}$.
2. **Height from the condition.** $h = \frac{V}{\pi r^2} = \frac{1000}{\pi r^2}$.
3. **Surface area.** $S(r) = 2\pi r^2 + 2\pi r h = 2\pi r^2 + \frac{2000}{r}$.
4. **Derivative.** $S'(r) = 4\pi r - \frac{2000}{r^2}$.
5. **Stationary point.** $4\pi r^3 = 2000$, $r^3 = \frac{500}{\pi} \approx 159.15$, $r \approx 5.42\,\mathrm{cm}$.
6. **Type of extremum.** $S''(r) = 4\pi + \frac{4000}{r^3} > 0$, so this is a minimum.
7. **Height.** $h = \frac{1000}{\pi \cdot 5.419^2} \approx 10.84\,\mathrm{cm} = 2r$.
8. **Surface area.** $S \approx 2\pi \cdot 5.419^2 + \frac{2000}{5.419} \approx 184.5 + 369.1 \approx 553.6\,\mathrm{cm^2}$.

Real cans are often taller, because the bottom and the lid are thicker and more expensive than the side.

## Drugače: Bolj natančno

**Proof of Rolle's theorem.** By the extreme value theorem $f$ reaches a maximum and a minimum on $[a, b]$. If both are at the endpoints, then because $f(a) = f(b)$ the function is constant and $f' = 0$ everywhere. Otherwise at least one extremum is at an interior point $\xi$. There the difference quotient is $\ge 0$ on one side and $\le 0$ on the other (for example at a maximum), so $f'(\xi) = 0$. $\square$

**Proof of the mean value theorem.** The auxiliary function $\varphi(x) = f(x) - \frac{f(b) - f(a)}{b - a}(x - a)$ satisfies $\varphi(a) = \varphi(b) = f(a)$. By Rolle's theorem there is a $\xi$ with $\varphi'(\xi) = 0$, which is exactly the statement of the theorem. $\square$

**Cauchy's theorem and L'Hôpital.** A generalisation: there is a $\xi \in (a, b)$ with $\big(f(b) - f(a)\big)g'(\xi) = \big(g(b) - g(a)\big)f'(\xi)$; the proof uses $\psi = f - \frac{f(b) - f(a)}{g(b) - g(a)} g$. For L'Hôpital's rule in the case $\frac{0}{0}$ we define $f(a) = g(a) = 0$ and get $\frac{f(x)}{g(x)} = \frac{f'(\xi_x)}{g'(\xi_x)}$ for $\xi_x$ between $a$ and $x$. As $x \to a$, also $\xi_x \to a$.

**Taylor series.** If $R_n(x) \to 0$ as $n \to \infty$, then $f(x) = \sum_{k=0}^{\infty} \frac{f^{(k)}(a)}{k!}(x - a)^k$. For $e^x$ we have $|R_n(x)| \le \frac{e^{|x|}|x|^{n+1}}{(n + 1)!} \to 0$ for every $x$, so the series converges on the whole of $\mathbb{R}$. For $\ln(1 + x)$ it converges only for $-1 < x \le 1$. There are also functions, such as $e^{-1/x^2}$ (with the value $0$ at $0$), all of whose derivatives at $0$ equal $0$ although they are not zero functions: the Taylor series does not always represent the function.

## Preveri se

? Where does the function $f(x) = x^2 - 4x + 1$ have a local minimum?
+ at $x = 2$
- at $x = -2$
- at $x = 4$
> $f'(x) = 2x - 4 = 0$ at $x = 2$, $f''(x) = 2 > 0$. The minimum value is $f(2) = -3$.

? What is $\displaystyle \lim_{x \to 0} \frac{\sin x - x}{x^3}$?
+ $-\frac{1}{6}$
- $0$
- $\frac{1}{6}$
> L'Hôpital three times: $\frac{\cos x - 1}{3x^2} \to \frac{-\sin x}{6x} \to \frac{-\cos x}{6} \to -\frac{1}{6}$. The same follows from $\sin x = x - \frac{x^3}{6} + \dots$.

? Which is the second-degree Taylor polynomial of the function $e^x$ about $0$?
+ $1 + x + \frac{x^2}{2}$
- $1 + x + x^2$
- $x + \frac{x^2}{2}$
> All the derivatives of $e^x$ at $0$ equal $1$, and the coefficients are $\frac{1}{k!}$: $1$, $1$, $\frac{1}{2}$.

? For a function $f$ we have $f'(x_0) = 0$ and $f''(x_0) = -3$. What does $f$ have at the point $x_0$?
+ a local maximum
- a local minimum
- an inflection point
> A stationary point with a negative second derivative is a local maximum: the graph is concave there.

:::simboli
f | function continuous on [a, b] and differentiable on (a, b) | | |
f' | derivative of the function f | | | f′ > 0: f increases; f′ < 0: f decreases
f'' | second derivative of the function f | | | f″ > 0: convex; f″ < 0: concave
\xi | intermediate point | | | lies between a and b (in the remainder between a and x)
a | left endpoint of the interval | | | for the Taylor polynomial the centre of the expansion
b | right endpoint of the interval | | |
x | independent variable | | |
g | function in the denominator (L'Hôpital's rule) | | | g'(x) ≠ 0
T_n | Taylor polynomial of degree n | T_n(x) = \sum_{k=0}^{n} \dfrac{f^{(k)}(a)}{k!} (x - a)^k | |
n | degree of the Taylor polynomial | | |
e | Euler's number | | | e ≈ 2{,}718
R_n | remainder in Taylor's formula | R_n(x) = \frac{f^{(n+1)}(\xi)}{(n + 1)!}(x - a)^{n+1} | | f(x) = Tₙ(x) + Rₙ(x)
x_0 | stationary point (candidate for an extremum) | f'(x_0) = 0 | | f″(x₀) < 0: maximum, f″(x₀) > 0: minimum
k | index of the term (order of the derivative) | | |
:::
