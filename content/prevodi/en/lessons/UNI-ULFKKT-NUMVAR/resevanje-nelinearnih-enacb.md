---
izvirnik: c2ad7a97c2fb
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your classmate Matic claims: “Bisection belongs in a museum. Newton's method always finds the solution in three steps, no matter where you start.” Is he right? You will find the answer in an example from a workshop.

A tinsmith has a square metal sheet with side $30\,\mathrm{cm}$. In each corner he cuts out a small square with side $x$ and folds the edges up. The result is an open box with base $(30-2x) \times (30-2x)$ and height $x$. The customer wants a volume of $1\,\mathrm{L} = 1000\,\mathrm{cm^3}$, so the following must hold

$$V(x) = x(30-2x)^2 = 1000$$

This is an equation of the third degree. In a linear equation you simply isolate the unknown, but that does not work here: a formula for the cubic equation does exist, but it is very awkward. For equations such as $x = \cos x$ there is no formula for the solution at all. We solve such equations **numerically**: with a procedure that improves an approximation step by step until it is accurate enough. By the end you will be able to show Matic where he is wrong.

## Razlaga

**An equation as a zero.** We move all the terms to one side and obtain the form

$$f(x) = 0$$

For the box, $f(x) = x(30-2x)^2 - 1000$. The number $r$ for which $f(r) = 0$ is a **zero** (root) of the function $f$.

**Bisection: watch the lengths.** A tiler wants a square tile with area $2\,\mathrm{dm^2}$, so he is solving $x^2 - 2 = 0$. We have $f(1) = -1 < 0$ and $f(2) = 2 > 0$. A continuous function that changes sign must cross zero in between, so there is a zero in $[1,\ 2]$. We take the midpoint $1.5$: $f(1.5) = 0.25 > 0$. The sign now changes between $1$ and $1.5$, so we keep the left half. We continue:

| step | interval | midpoint | sign of $f$ |
|---|---|---|---|
| 1 | $[1,\ 2]$ | $1.5$ | $+$ |
| 2 | $[1,\ 1.5]$ | $1.25$ | $-$ |
| 3 | $[1.25,\ 1.5]$ | $1.375$ | $-$ |
| 4 | $[1.375,\ 1.5]$ | $1.4375$ | $+$ |

The lengths of the intervals are, in order, $1$; $0.5$; $0.25$; $0.125$, and after the fourth step $0.0625$. Each is half of the previous one.

The conclusion “a continuous function that changes sign has a zero in between” is a theorem that bisection needs at every step.

**Theorem (Bolzano).** Let $f$ be continuous on the closed interval $[a,\ b]$ and let $f(a)\,f(b) < 0$. Then there exists $r \in (a,\ b)$ such that $f(r) = 0$.

Without continuity the conclusion does not hold: the function $1/x$ (additionally defined at $0$ with the value $1$) changes sign on $[-1,\ 1]$, but it has no zero, because it is not continuous at $0$. Without a change of sign the theorem says nothing: $x^2 + 1$ has no zero on $[-1,\ 1]$.

This procedure is called **bisection** (repeated halving of the interval). The rule:

1. choose $[a,\ b]$ where $f(a)$ and $f(b)$ have opposite signs;
2. compute the midpoint $c$; if $f(c) = 0$, then $c$ is a zero and you are done;
3. if $f(a)$ and $f(c)$ have opposite signs, the new interval is $[a,\ c]$, otherwise $[c,\ b]$;
4. repeat until the interval is short enough.

$$c = \frac{a+b}{2}$$

After $n$ steps the interval has length

$$L_n = \frac{b-a}{2^n}$$

The zero stays trapped in the interval all the time. That is why bisection **always** converges for a continuous function; it is just not fast. Precisely:

**Theorem (convergence of bisection).** Let $f$ be continuous on $[a,\ b]$ and $f(a)\,f(b) < 0$. Let $[a_n,\ b_n]$ denote the interval after $n$ steps ($a_0 = a$, $b_0 = b$) and $c_n$ its midpoint. Then $c_n$ converges to a zero $r$ of the function $f$, and $|c_n - r| \le \frac{b-a}{2^{n+1}}$.

*Proof.* If at some point $f(c) = 0$, we have already found the zero. Otherwise, by rule 3, $f$ has opposite signs at the endpoints of every $[a_n,\ b_n]$, and the length is $L_n$. The sequence $a_n$ is increasing, $b_n$ is decreasing, both are bounded, so they converge; since $b_n - a_n$ tends to $0$, they have the same limit $r$, and $a_n \le r \le b_n$. From $f(a_n)\,f(b_n) < 0$ and continuity it follows that $f(r)^2 \le 0$, so $r$ is a zero. The midpoint $c_n$ and $r$ lie in the same interval of length $L_n$, so the distance between them is at most $\frac{L_n}{2}$. $\square$

**Number of steps.** The condition $L_n < \varepsilon$ is the same as $2^n > \frac{b-a}{\varepsilon}$, that is, $n > \log_2 \frac{b-a}{\varepsilon}$. The number of steps is known in advance and does not depend on $f$.

:::premisli
How many bisection steps on $[1,\ 2]$ do you need for the interval to be shorter than $0.001$? Estimate first.
---
$10$ steps. Since $2^{10} = 1024$, we have $L_{10} = \frac{1}{1024} \approx 0.00098$. After $9$ steps, $L_9 = \frac{1}{512} \approx 0.002$, which is not yet enough. Roughly: every $10$ steps give about $3$ decimal places.
:::

**Newton's method: watch the errors.** Instead of trapping the zero in an interval, we take a single approximation $x_n$ and replace the curve there by its tangent. Imagine the picture: the curve crosses the $x$-axis at the point $r$. At the point $(x_n, f(x_n))$ it is touched by a line with gradient $f'(x_n)$. This line reaches the $x$-axis at the point $x_{n+1}$, which is usually closer to $r$ than $x_n$ is. The tangent is $y = f(x_n) + f'(x_n)(x - x_n)$; substituting $y = 0$ gives

$$x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$$

For the tile, $f'(x) = 2x$, so the rule simplifies to $x_{n+1} = \frac{1}{2}\left(x_n + \frac{2}{x_n}\right)$. We start at $x_0 = 1$. The **error** is the distance to the true zero $r = \sqrt{2} = 1.41421356\ldots$:

$$e_n = |x_n - r|$$

| $n$ | $x_n$ | $e_n$ |
|---|---|---|
| 0 | $1$ | $0.41$ |
| 1 | $1.5$ | $0.086$ |
| 2 | $1.41667$ | $0.0025$ |
| 3 | $1.4142157$ | $2.1 \cdot 10^{-6}$ |
| 4 | $1.41421356237$ | $1.6 \cdot 10^{-12}$ |

Look at the exponents of the errors: approximately $10^{-1}$, $10^{-3}$, $10^{-6}$, $10^{-12}$. The exponent doubles each time, so the number of correct decimal places doubles too. The error is approximately proportional to the **square** of the previous one: $0.0025^2 \approx 6 \cdot 10^{-6}$, which is of the same order as $2.1 \cdot 10^{-6}$.

**Convergence.** The procedure **converges** if $e_n$ tends to zero. How fast is described by the **order of convergence**: a sequence $x_n \to r$ converges with order $p \ge 1$ if there is a constant $C > 0$ (for $p = 1$ also $C < 1$) such that $\frac{e_{n+1}}{e_n^p}$ tends to $C$ as $n \to \infty$. The two most important cases:

- linear convergence: $e_{n+1} \approx q\, e_n$ with $0 < q < 1$; in bisection the error bound halves at each step, so $q = \frac{1}{2}$;
- quadratic convergence: $e_{n+1} \approx C\, e_n^2$; Newton's method has this near a zero if $f'(r) \ne 0$.

$$e_{n+1} \approx q\, e_n$$

$$e_{n+1} \approx C\, e_n^2$$

The constant is $C = \left|\frac{f''(r)}{2 f'(r)}\right|$; for the tile, $C = \frac{1}{2\sqrt{2}} \approx 0.35$. If $f''(r) = 0$, then $C = 0$ and convergence is even faster. Where $C$ comes from is explained by the theorem.

**Theorem (local quadratic convergence of Newton's method).** Let $f$ be twice continuously differentiable in a neighbourhood of a zero $r$ and let $f'(r) \ne 0$. Then there exists $\delta > 0$ such that for every initial approximation with $|x_0 - r| < \delta$ the Newton sequence converges to $r$; if no approximation is equal to $r$, then $\frac{e_{n+1}}{e_n^2}$ tends to $C$.

*Proof.* Taylor's formula about $x_n$, evaluated at $r$, gives $0 = f(r) = f(x_n) + f'(x_n)(r - x_n) + \frac{1}{2}f''(\xi_n)(r - x_n)^2$, where $\xi_n$ lies between $x_n$ and $r$. We divide by $f'(x_n)$ and use the rule for $x_{n+1}$:

$$x_{n+1} - r = \frac{f''(\xi_n)}{2 f'(x_n)}(x_n - r)^2$$

Since $f'$ and $f''$ are continuous and $f'(r) \ne 0$, there is an interval $I = [r - \delta,\ r + \delta]$ on which $|f'| \ge m_1 > 0$ and $|f''| \le M_2$. Hence for $x_n \in I$ we have $e_{n+1} \le K e_n^2$ with $K = \frac{M_2}{2 m_1}$. If we choose $\delta$ such that $K\delta < 1$, then $e_{n+1} \le K\delta \cdot e_n < e_n$: the next approximation stays in $I$ and the errors decrease at least geometrically towards $0$. As $x_n$ and $\xi_n$ tend to $r$, the fraction in front of the square tends to $\frac{f''(r)}{2 f'(r)}$. $\square$

The condition $f'(r) \ne 0$ means that the zero is simple. At a multiple zero Newton's method converges only linearly (Task 2 in the “For the exam” section), and for a poor $x_0$ the theorem promises nothing.

:::premisli
What happens to the tangent and to $x_{n+1}$ when $f'(x_n) = 0$? And when $f'(x_n)$ is merely very small?
---
The tangent is horizontal and does not cross the $x$-axis at all; in the rule you would be dividing by zero. Even when $f'(x_n)$ is just small, the tangent is almost horizontal and $x_{n+1}$ flies far away.
:::

**When we stop.** We denote the required accuracy by $\varepsilon$. In bisection we stop when $L_n < \varepsilon$. In Newton's method we stop when $|x_{n+1} - x_n| < \varepsilon$ and $|f(x_{n+1})|$ is small. Just in case, we also set a maximum number of steps, so that the program does not run for ever.

| | bisection | Newton |
|---|---|---|
| needs | $a$, $b$ with opposite signs | $x_0$ and $f'$ |
| convergence | always, linear | near a zero, quadratic |
| risk | slowness | running away, division by $0$ |

## Rešeni primeri

### Example 1: bisection for cubic formwork (easier)

A carpenter is building cubic formwork for a concrete footing with volume $20\,\mathrm{dm^3}$. The side $x$ satisfies the equation $x^3 - 20 = 0$. Carry out $4$ steps of bisection on the interval $[2,\ 3]$.

**Podatki:** $f(x) = x^3 - 20$, $a = 2\,\mathrm{dm}$, $b = 3\,\mathrm{dm}$, number of steps $n = 4$
**Iščemo:** the interval that contains the side $x$ after $4$ steps, and its length

:::formula
$c = \dfrac{a+b}{2}$; keep the half on which $f$ changes sign; $L_n = \dfrac{b-a}{2^n}$
:::

**Rešitev:**

1. Start: $f(2) = -12 < 0$ and $f(3) = 7 > 0$, so there is a zero in $[2,\ 3]$.
2. $c = 2.5$: $2.5^3 = 15.625$, so $f(2.5) = -4.375 < 0$. The sign changes on the right, and the new interval is $[2.5,\ 3]$.
3. $c = 2.75$: $2.75^3 = 20.796875$, $f > 0$. The new interval is $[2.5,\ 2.75]$.
4. $c = 2.625$: $2.625^3 = 18.087890625$, $f < 0$. The new interval is $[2.625,\ 2.75]$.
5. $c = 2.6875$: $2.6875^3 \approx 19.41$, $f < 0$. The new interval is $[2.6875,\ 2.75]$.
6. Length: $L_4 = \frac{1}{16} = 0.0625\,\mathrm{dm}$, which agrees with four halvings.
7. Answer: the side of the formwork is between $2.6875\,\mathrm{dm}$ and $2.75\,\mathrm{dm}$. The midpoint $2.71875\,\mathrm{dm}$ differs from the true value by at most $0.03125\,\mathrm{dm}$, that is, by about $3\,\mathrm{mm}$.

### Example 2: Newton's method for the tinsmith's box

For the box from the introduction we are solving $x(30-2x)^2 - 1000 = 0$ ($x$ in cm). The tinsmith expects a shallow box, so he starts at $x_0 = 1\,\mathrm{cm}$. Calculate until two successive approximations differ by less than $0.001\,\mathrm{cm}$.

**Podatki:** $f(x) = x(30-2x)^2 - 1000$, $x_0 = 1\,\mathrm{cm}$, $\varepsilon = 0.001\,\mathrm{cm}$
**Iščemo:** the height of the box $x$

:::formula
$x_{n+1} = x_n - \dfrac{f(x_n)}{f'(x_n)}$, where by the product rule $f'(x) = (30-2x)^2 - 4x(30-2x) = (30-2x)(30-6x)$
:::

**Rešitev:**

1. $f(1) = 1 \cdot 28^2 - 1000 = -216$ and $f'(1) = 28 \cdot 24 = 672$.
2. $x_1 = 1 - \frac{-216}{672} \approx 1.3214$. The approximation moved to the right, because $f$ is negative and increasing there.
3. $f(x_1) \approx -11.03$ and $f'(x_1) \approx 603.8$, so $x_2 \approx 1.3214 + 0.0183 = 1.3397$. The difference $|x_2 - x_1| \approx 0.018$ is still too large.
4. $f(x_2) \approx -0.035$, so $x_3 \approx 1.339746$. The difference $|x_3 - x_2| \approx 0.00006 < 0.001$, so we stop.
5. Check: the base has side $30 - 2 \cdot 1.34 = 27.32\,\mathrm{cm}$, and the volume is $1.34 \cdot 27.32^2 \approx 1000.2\,\mathrm{cm^3}$.
6. Answer: for a shallow box we cut out squares with side approximately $1.34\,\mathrm{cm}$. The equation also has the solution $x = 10\,\mathrm{cm}$ (a tall, narrow box, $10 \cdot 10^2 = 1000$); Newton's method finds it if you start near it.

### Example 3: Matic starts in the middle (harder)

Matic solves the same equation and takes $x_0 = 5\,\mathrm{cm}$, “because that is halfway between $0$ and $10$”. Then he also tries $x_0 = 6\,\mathrm{cm}$. What happens? How many steps on the interval $[0,\ 5]$ would bisection alone need for an accuracy of $0.01\,\mathrm{cm}$? The master craftsman suggests a combination: three steps of bisection on $[0,\ 5]$, then Newton's method from the midpoint of the resulting interval, until two successive approximations differ by less than $0.001\,\mathrm{cm}$. How many Newton steps are needed and how large is the final error?

**Podatki:** $f(x) = x(30-2x)^2 - 1000$, $f'(x) = (30-2x)(30-6x)$, starting points $x_0 = 5\,\mathrm{cm}$ and $x_0 = 6\,\mathrm{cm}$, interval $[0,\ 5]$, $\varepsilon = 0.01\,\mathrm{cm}$; combination: $3$ steps of bisection, then Newton until $|x_{n+1} - x_n| < 0.001\,\mathrm{cm}$; $C \approx 0.173$ for the zero $r \approx 1.34\,\mathrm{cm}$
**Iščemo:** the behaviour of Newton's method, the number of bisection steps $n$ and the result of the combined method

:::formula
$x_{n+1} = x_n - \dfrac{f(x_n)}{f'(x_n)}$, $\quad L_n = \dfrac{b-a}{2^n} < \varepsilon$, $\quad e_{n+1} \approx C\, e_n^2$
:::

**Rešitev:**

1. At $x_0 = 5$: $f'(5) = 20 \cdot 0 = 0$. We are dividing by zero, so the method stops immediately. Here the box has its largest volume ($2000\,\mathrm{cm^3}$), which is why the tangent is horizontal.
2. At $x_0 = 6$: $f(6) = 6 \cdot 18^2 - 1000 = 944$ and $f'(6) = 18 \cdot (-6) = -108$. We get $x_1 = 6 + \frac{944}{108} \approx 14.74$, which is almost at the edge of the sheet. The next step gives $x_2 \approx -18.1$: the approximations jump far away from both solutions and only after seven more steps return to $r \approx 1.34$, even though the zero $10$ was closer.
3. Bisection: $f(0) = -1000 < 0$ and $f(5) = 1000 > 0$, so there is a zero in $[0,\ 5]$.
4. We need $\frac{5}{2^n} < 0.01$, that is, $2^n > 500$. Since $2^8 = 256$ and $2^9 = 512$, the smallest is $n = 9$, with length $L_9 \approx 0.0098\,\mathrm{cm}$.
5. Combination, bisection: $f(2.5) = 562.5 > 0$, so $[0,\ 2.5]$; $f(1.25) \approx -54.69 < 0$, so $[1.25,\ 2.5]$; $f(1.875) \approx 292.0 > 0$, so $[1.25,\ 1.875]$ with midpoint $x_0 = 1.5625$.
6. On this interval both factors $30 - 2x$ and $30 - 6x$ are positive (because $x < 5$), so $f' > 0$ and the tangent is nowhere horizontal. First step: $f(1.5625) \approx 128.54$, $f'(1.5625) \approx 554.30$, $x_1 \approx 1.5625 - 0.2319 = 1.3306$.
7. $f(x_1) \approx -5.495$, $f'(x_1) \approx 601.9$, $x_2 \approx 1.33973$. The difference $|x_2 - x_1| \approx 0.0091$ is still too large.
8. $f(x_2) \approx -0.0087$, $f'(x_2) \approx 600.0$, $x_3 \approx 1.339746$. The difference $\approx 0.0000144 < 0.001$, so we stop after $3$ Newton steps.
9. Error: $x_3$ is much closer to the zero than $x_2$, so $e_2 \approx |x_3 - x_2| \approx 1.44 \cdot 10^{-5}$. By the quadratic estimate, $e_3 \approx C e_2^2 \approx 0.173 \cdot (1.44 \cdot 10^{-5})^2 \approx 3.6 \cdot 10^{-11}\,\mathrm{cm}$.
10. Answer: Matic is wrong twice. Newton's method depends on the starting point: from $x_0 = 5$ it divides by zero, from $x_0 = 6$ it jumps far away and returns only after many steps. Bisection alone needs $9$ steps for $0.01\,\mathrm{cm}$. The combination of $3$ bisection steps and $3$ Newton steps gives $x \approx 1.339746\,\mathrm{cm}$ with an error of the order of $10^{-11}\,\mathrm{cm}$. Bisection provides a reliable start, Newton provides the accuracy.

### Example 4: your turn

Return to the formwork from Example 1 and solve $x^3 - 20 = 0$ with Newton's method from $x_0 = 3\,\mathrm{dm}$. Carry out two steps.

**Podatki:** $f(x) = x^3 - 20$, $x_0 = 3\,\mathrm{dm}$, two steps
**Iščemo:** the approximation $x_2$

:::formula
$x_{n+1} = x_n - \dfrac{f(x_n)}{f'(x_n)}$ with $f'(x) = 3x^2$
:::

**Rešitev:**

1. $f(3) = 27 - 20 = 7$ and $f'(3) = 3 \cdot 9 = 27$.
2. $x_1 = 3 - \frac{7}{27} \approx 2.7407$.
3. Work out $f(x_1)$, $f'(x_1)$ and $x_2$ yourself, then check:

:::premisli
What is $x_2$?
---
$f(x_1) \approx 0.5875$, $f'(x_1) \approx 22.535$, so $x_2 = x_1 - \frac{f(x_1)}{f'(x_1)} \approx 2.7147\,\mathrm{dm}$. The true value is $2.7144\,\mathrm{dm}$: after two Newton steps the error is $0.0003\,\mathrm{dm}$, whereas after four bisection steps the error bound was $0.03\,\mathrm{dm}$.
:::

## Pogoste napake

- **Wrong sign in Newton's rule.** Many people write $x_{n+1} = x_n + \frac{f(x_n)}{f'(x_n)}$, because they remember the “correction” but not its direction. The approximations then move away from the zero. Correct: subtract the quotient; the check is that $|f|$ must decrease in the next step.
- **Bisection keeps the wrong half.** A student sees $f(a) < 0$ and $f(c) < 0$ and keeps $[a,\ c]$, “because both are negative”. But the zero is where the sign **changes**, that is, in $[c,\ b]$. Compare the signs at the endpoints, not the values with the midpoint.
- **“The same sign at the endpoints means there is no zero.”** For $x^2 - 2$ on $[-2,\ 2]$ we have $f(-2) = f(2) = 2$, yet there are two zeros. The same sign only means that you cannot start bisection on this interval. Split the interval or draw a graph.
- **“Newton always converges to the nearest zero.”** From $x_0 = 6$ the approximations jumped to $-18$ and ended at the more distant zero $1.34$, and from $x_0 = 5$ we divided by zero. The quadratic speed holds only close enough to a zero; far from it the method can jump around or move away.
- **Wrong derivative.** For $x(30-2x)^2$ some people write $f'(x) = 2(30-2x)$ and forget the product rule. The method then converges slowly or not at all. Check the derivative with the numerical estimate $\frac{f(x+h) - f(x)}{h}$ for a small $h$.

## Povzetek

- We write a nonlinear equation as $f(x) = 0$ and look for a zero $r$.
- Bisection: start with $[a,\ b]$ where $f$ changes sign, and keep halving it; $L_n = \frac{b-a}{2^n}$. It always converges (for continuous $f$), linearly with $q = \frac{1}{2}$.
- Newton's method: $x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$. Near a zero with $f'(r) \ne 0$ it converges quadratically ($e_{n+1} \approx C\,e_n^2$, the number of correct decimal places doubles).
- Newton's method can fail: $f'(x_n) = 0$ or a poor starting point. A safe strategy: bisection for the start, Newton for accuracy.
- Stopping: $L_n < \varepsilon$ or $|x_{n+1} - x_n| < \varepsilon$ respectively, plus a limit on the number of steps.

## Za izpit

You must be able to state:

- Bolzano's theorem with its conditions (continuous $f$ on $[a,\ b]$, $f(a)\,f(b) < 0$) and why both conditions are necessary;
- the theorem on the convergence of bisection with its proof (nested intervals), the estimate $|c_n - r| \le \frac{b-a}{2^{n+1}}$ and the number of steps $n > \log_2 \frac{b-a}{\varepsilon}$;
- the derivation of Newton's method from the equation of the tangent;
- the definition of the order of convergence $p$ and the constant $C$;
- the theorem on the local quadratic convergence of Newton's method with its conditions ($f$ twice continuously differentiable, $f'(r) \ne 0$, $x_0$ close enough to $r$) and the proof using Taylor's formula;
- when Newton's method fails or slows down: $f'(x_n) = 0$, a poor initial approximation, a multiple zero.

### Task 1

You are given the equation $x^3 - 2x - 5 = 0$. (a) Show that it has exactly one solution $r$ on $[2,\ 3]$. (b) How many steps of bisection on $[2,\ 3]$ guarantee that the midpoint of the last interval differs from $r$ by less than $10^{-6}$? (c) Carry out three steps of Newton's method from $x_0 = 2$. (d) Using the estimate $e_{n+1} \le K e_n^2$, where $K = \frac{M_2}{2 m_1}$, $M_2$ is the maximum of $|f''|$ and $m_1$ the minimum of $|f'|$ on $[2,\ 3]$, show that the error of $x_3$ is guaranteed to be less than $10^{-8}$.

**Rešitev:**

1. (a) $f(x) = x^3 - 2x - 5$ is continuous, $f(2) = -1 < 0$ and $f(3) = 16 > 0$, so by Bolzano's theorem it has a zero in $(2,\ 3)$.
2. $f'(x) = 3x^2 - 2 \ge 3 \cdot 4 - 2 = 10 > 0$ on $[2,\ 3]$, so $f$ is strictly increasing there and there is only one zero.
3. (b) By the bisection theorem, $|c_n - r| \le \frac{1}{2^{n+1}}$. We need $2^{n+1} > 10^6$. Since $2^{19} = 524288$ and $2^{20} = 1048576$, we have $n + 1 = 20$, so $19$ steps are enough.
4. (c) The rule: $x_{n+1} = x_n - \frac{x_n^3 - 2x_n - 5}{3x_n^2 - 2}$. From $x_0 = 2$: $f(2) = -1$, $f'(2) = 10$, $x_1 = 2 + 0.1 = 2.1$.
5. $f(2.1) = 9.261 - 4.2 - 5 = 0.061$, $f'(2.1) = 11.23$, $x_2 \approx 2.1 - 0.005432 = 2.094568$.
6. $f(x_2) \approx 1.857 \cdot 10^{-4}$, $f'(x_2) \approx 11.1616$, $x_3 \approx 2.094568 - 0.0000166 \approx 2.0945515$.
7. (d) $f''(x) = 6x$, so $M_2 = 18$; $f'$ is increasing on $[2,\ 3]$, so $m_1 = f'(2) = 10$ and $K = \frac{18}{20} = 0.9$. All the approximations lie in $[2,\ 3]$, so the estimate holds at every step.
8. Since $f(2) < 0 < f(2.1)$, we have $r \in (2,\ 2.1)$ and $e_0 < 0.1$. It follows that $e_1 \le 0.9 \cdot 0.1^2 = 0.009$, $e_2 \le 0.9 \cdot 0.009^2 \approx 7.29 \cdot 10^{-5}$ and $e_3 \le 0.9 \cdot (7.29 \cdot 10^{-5})^2 \approx 4.8 \cdot 10^{-9} < 10^{-8}$.
9. Answer: there is exactly one solution on $[2,\ 3]$. Bisection needs $19$ steps, whereas Newton's method after three steps gives $x_3 \approx 2.0945515$ with a guaranteed error below $10^{-8}$ (the actual error is about $1.6 \cdot 10^{-10}$).

### Task 2

State precisely the theorem on the local quadratic convergence of Newton's method and prove it. Then justify whether Newton's method for $f(x) = (x - 1)^2$ from $x_0 = 2$ converges quadratically.

**Rešitev:**

1. Theorem: let $f$ be twice continuously differentiable in a neighbourhood of a zero $r$ and $f'(r) \ne 0$. Then there exists $\delta > 0$ such that for every $x_0$ with $|x_0 - r| < \delta$ the Newton sequence converges to $r$; if no approximation is equal to $r$, then $\frac{e_{n+1}}{e_n^2}$ tends to $\left|\frac{f''(r)}{2 f'(r)}\right|$.
2. Taylor's formula about $x_n$, evaluated at $r$: $0 = f(x_n) + f'(x_n)(r - x_n) + \frac{1}{2} f''(\xi_n)(r - x_n)^2$ with $\xi_n$ between $x_n$ and $r$.
3. Division by $f'(x_n)$ and the rule for $x_{n+1}$ give $x_{n+1} - r = \frac{f''(\xi_n)}{2 f'(x_n)}(x_n - r)^2$.
4. By continuity and $f'(r) \ne 0$, on $I = [r - \delta,\ r + \delta]$ we have $|f'| \ge m_1 > 0$ and $|f''| \le M_2$, so $e_{n+1} \le K e_n^2$ with $K = \frac{M_2}{2 m_1}$. We choose $\delta$ with $K\delta < 1$; then $e_{n+1} \le K\delta \cdot e_n$, the approximations stay in $I$ and $e_n \le (K\delta)^n e_0 \to 0$.
5. As $x_n \to r$, also $\xi_n \to r$, so for $e_n \ne 0$ the ratio $\frac{e_{n+1}}{e_n^2}$ tends to $\left|\frac{f''(r)}{2 f'(r)}\right|$.
6. For $f(x) = (x - 1)^2$ we have $r = 1$ and $f'(1) = 0$, so the condition of the theorem is not satisfied. The rule: $x_{n+1} = x_n - \frac{(x_n - 1)^2}{2(x_n - 1)}$, so the deviation satisfies the equation $x_{n+1} - 1 = \frac{1}{2}(x_n - 1)$.
7. From $x_0 = 2$ we get $x_1 = 1.5$, $x_2 = 1.25$, $x_3 = 1.125$, and in general $e_n = \frac{1}{2^n}$. Hence $\frac{e_{n+1}}{e_n} = \frac{1}{2}$, whereas $\frac{e_{n+1}}{e_n^2} = 2^{n-1}$ grows without bound.
8. Answer: the method converges, but only linearly with $q = \frac{1}{2}$, just as fast as bisection. There is no quadratic convergence, because $r = 1$ is a double zero ($f'(r) = 0$).

## Drugače: Korak za korakom s številkami

We find the tall box ($x = 10\,\mathrm{cm}$) with Newton's method from $x_0 = 9$. Every step is the same trio of calculations: $f(x_n)$, $f'(x_n)$, then the new approximation.

| $n$ | $x_n$ | $f(x_n)$ | $f'(x_n)$ |
|---|---|---|---|
| 0 | $9$ | $296$ | $-288$ |
| 1 | $10.0278$ | $-8.33$ | $-300.0$ |
| 2 | $9.9999994$ | $0.00017$ | $-300.0$ |
| 3 | $10.0000000$ | $0$ | $-300$ |

1. $f(9) = 9 \cdot 12^2 - 1000 = 296$, $f'(9) = 12 \cdot (-24) = -288$.
2. $x_1 = 9 - \frac{296}{-288} \approx 10.0278$; error $0.028$.
3. $x_2 = x_1 - \frac{f(x_1)}{f'(x_1)} \approx 9.9999994$; error $6 \cdot 10^{-7}$.
4. The errors $1$; $0.028$; $0.0000006$: the exponent more than doubles. Here $f''(10) = 0$, so $C = 0$ and the error falls even faster than quadratically. With the tile ($C \approx 0.35$) we saw pure quadratic convergence.

In a spreadsheet you do this with three columns: $x_n$, $f(x_n)$ and $f'(x_n)$; in the next row $x_{n+1}$ is a formula that reads the cells of the previous row. You simply copy the formula down.

## Drugače: Kot zgodba

Bara and Nik work in the workshop. Both have to find exactly where to cut out the corners.

Bara is careful. She knows that at $0\,\mathrm{cm}$ the box is too small, and at $5\,\mathrm{cm}$ it is too large. So she tries the middle, at $2.5\,\mathrm{cm}$. Too large. Now she knows that the right measure is between $0$ and $2.5$. Again she tries the middle. Each attempt halves her uncertainty; after nine she has the measure accurate to a tenth of a millimetre.

Nik is quick. At $1\,\mathrm{cm}$ he measures how much volume is missing and how fast the volume changes when he moves the cut. From this he estimates the correction and in two moves arrives at $1.3397\,\mathrm{cm}$. But when he next starts at $5\,\mathrm{cm}$, where the volume does not change at all, he does not know which way to go. And at $6\,\mathrm{cm}$ he jumps over the edge of the sheet.

The master craftsman advises them: “Let Bara narrow down the region first, then let Nik finish.” That is also how computer programs for solving equations work.

## Preveri se

? What is certainly true of bisection for a continuous function?
- It needs the derivative of the function at every step.
~ It is Newton's method that needs the derivative. Bisection only compares the signs of the values of $f$.
+ Every step halves the interval that contains the zero.
- It converges quadratically, so it doubles the number of decimal places per step.
~ That is true of Newton's method near a zero. Bisection converges linearly; the error bound halves.
- It also works if $f(a)$ and $f(b)$ have the same sign.
~ Without a change of sign we do not know that there is a zero in the interval, so we cannot start bisection.
> Bisection keeps the zero trapped: after $n$ steps the interval has length $\frac{b-a}{2^n}$.

? For $f(x) = x^2 - 5$ carry out one step of Newton's method from $x_0 = 2$. What is $x_1$?
- $1.75$
~ You mixed up adding and subtracting: $2 + \frac{-1}{4}$. The correct rule is $x_1 = x_0 - \frac{f(x_0)}{f'(x_0)}$.
+ $2.25$
- $2.5$
~ You took $f'(x) = x$ instead of $2x$, so the correction is twice as large as it should be.
> $f(2) = -1$, $f'(2) = 4$, $x_1 = 2 - \frac{-1}{4} = 2.25$. The true zero is $\sqrt{5} \approx 2.236$.

? Find the mistake. “I am solving $x^3 - 20 = 0$ on $[2,\ 3]$. $f(2) = -12$, $f(2.5) = -4.375$. Since both values are negative, the zero is in $[2,\ 2.5]$.”
- The value $f(2.5)$ has been calculated incorrectly.
~ $2.5^3 = 15.625$, so $f(2.5) = -4.375$ is correct.
- There is no mistake, the interval $[2,\ 2.5]$ is the right one.
~ On $[2,\ 2.5]$ the function $f$ is negative everywhere, so there is no zero there.
+ They should have kept $[2.5,\ 3]$, because the sign changes between $2.5$ and $3$.
> The zero is where $f$ changes sign: $f(2.5) < 0$ and $f(3) = 7 > 0$.

? Starting from an interval of length $1$ you want an accuracy of $10^{-6}$. How do the two methods compare if Newton's method starts near the zero?
- Both need about $6$ steps, because we want $6$ decimal places.
~ That would hold for a method that adds one decimal place at each step. Bisection adds only $\log_{10} 2 \approx 0.3$ of a decimal place per step.
+ Bisection about $20$ steps, Newton about $4$.
- Bisection about $4$ steps, Newton about $20$.
~ You swapped the speeds. Bisection halves ($2^{20} \approx 10^6$), Newton doubles the number of decimal places.
> $2^{20} = 1048576 > 10^6$, so bisection needs $20$ steps; Newton doubles the decimal places ($1 \to 2 \to 4 \to 8$) and reaches the accuracy in a few steps.

? An engineer is calculating the sag of a steel cable on a building site. From his $x_0$ Newton's method jumps far away, because $f'(x_0)$ is almost zero. What is the most sensible thing to do?
- Carry out even more Newton steps from the same $x_0$, since Newton always converges.
~ Newton's method does not always converge; from a poor starting point the approximations can run away indefinitely.
- Take $x_0$ exactly where $f'(x_0) = 0$, because the function is flattest there.
~ There the tangent is horizontal and in the rule you would be dividing by zero.
+ Find an interval with a change of sign, carry out a few bisection steps and continue with Newton's method from the resulting midpoint.
> Bisection reliably brings us close to the zero, where Newton's method then converges quadratically.

:::simboli
f | the function whose zero we are looking for | | | we write the equation as $f(x) = 0$
x | the unknown (for the box, the side of the cut-out square) | | cm
V | the volume of the box | V(x) = x(30-2x)^2 | cm^3
a | the left endpoint of the interval | | | $f(a)$ and $f(b)$ have opposite signs
b | the right endpoint of the interval | | |
c | the midpoint of the interval | c = \frac{a+b}{2} | |
L_n | the length of the interval after $n$ steps of bisection | L_n = \frac{b-a}{2^n} | |
n | the number of the step | | – |
x_n | the approximation after $n$ steps | | |
x_{n+1} | the next approximation | x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)} | |
f' | the derivative of the function (gradient of the tangent) | | |
r | a zero of the function | f(r) = 0 | |
e_n | the error of the approximation | e_n = \lvert x_n - r \rvert | |
e_{n+1} | the error of the next approximation | | |
q | the factor of linear convergence | | – | for bisection $q = \frac{1}{2}$
C | the constant of quadratic convergence | C = \left\lvert\frac{f''(r)}{2 f'(r)}\right\rvert | |
\varepsilon | the required accuracy | | |
\xi_n | a point between $x_n$ and $r$ from Taylor's formula | | |
:::
