---
izvirnik: 69e0275d31be
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An exam question you cannot yet solve completely: *A transistor switch supplies a motor winding. For one millisecond it connects it to $24\,\mathrm{V}$, for the next millisecond to $0\,\mathrm{V}$, and so on. (a) What is the average voltage? (b) What are the amplitudes of the oscillations with frequencies $500\,\mathrm{Hz}$ and $1500\,\mathrm{Hz}$ hidden in this voltage? (c) What value does the series give exactly at the moment of switching? (d) Why does the sum of the first few terms exceed $24\,\mathrm{V}$, although the voltage never does?*

Part (a) you can guess. For (b) you must decompose a periodic function into sines, and for (c) and (d) you must know **in what sense** an infinite sum of functions converges at all. The same question arises when a financier adds up infinitely many future payments, when a physicist describes the sound of a string or when a program calculates $e^x$ with finitely many terms.

Below we build in small steps: first the convergence of sequences and series of functions, then power series, and finally Fourier series. Each step is tested along the way with a short question. The answer to the switch problem awaits you at the end of the explanation. You need limits, numerical series, derivatives and integration by parts.

## Razlaga

**1. Pointwise convergence.** Take the functions $f_n(x) = x^n$ on the interval $[0, 1]$. For every fixed $x < 1$ we have $x^n \to 0$, while at $x = 1$ the value is $1$ all the time. The limit function is therefore $0$ on $[0, 1)$ and $1$ at the point $1$. All the $f_n$ are continuous, but the limit has a jump.

**Definition.** A sequence $f_n$ on a set $D$ converges to $f$ **pointwise** if for every $x \in D$ and every $\varepsilon > 0$ there exists $N$ such that $|f_n(x) - f(x)| < \varepsilon$ for all $n \ge N$. The number $N$ may depend on $\varepsilon$ and on $x$.

*Quick check: which $n$ is enough for $x^n < 0.1$ at $x = 0.5$?* Already $n = 4$, since $0.5^4 = 0.0625$. At $x = 0.99$ you need $230$. The closer you are to the point $1$, the longer you wait.

**2. Uniform convergence.** Precisely this waiting without a common bound is the source of the jump. So we demand more.

**Definition.** A sequence $f_n$ converges to $f$ on $D$ **uniformly** if for every $\varepsilon > 0$ there exists $N$, independent of $x$, such that $|f_n(x) - f(x)| < \varepsilon$ for all $n \ge N$ and all $x \in D$. An equivalent condition is

$$\sup_{x \in D}|f_n(x) - f(x)| \to 0.$$

The series $\sum u_n(x)$ converges uniformly if the sequence of its partial sums $s_N(x)$ converges uniformly. As a picture: around the graph of $f$ you draw a band of width $2\varepsilon$, and from some $N$ onwards the **whole** graphs of $f_n$ lie within it.

*Quick check: does $x^n$ converge uniformly on $[0, 0.9]$?* Yes: the supremum is $0.9^n \to 0$. On $[0, 1)$ it does not, because the supremum is $1$ for every $n$.

**3. What we gain from uniformity.**

**Theorem (continuity of the limit).** If the $f_n$ are continuous on $D$ and converge to $f$ uniformly, then $f$ is continuous on $D$.

**Proof.** Let $a \in D$ and $\varepsilon > 0$. We choose $n$ such that $|f_n - f| < \frac{\varepsilon}{3}$ on the whole of $D$. Since $f_n$ is continuous, there exists $\delta$ such that $|f_n(x) - f_n(a)| < \frac{\varepsilon}{3}$ for $|x - a| < \delta$. We estimate the difference $|f(x) - f(a)|$ with three parts: $|f(x) - f_n(x)|$, $|f_n(x) - f_n(a)|$ and $|f_n(a) - f(a)|$. Each is less than $\frac{\varepsilon}{3}$, so by the triangle inequality $|f(x) - f(a)| < \varepsilon$. $\square$

**Theorem (term by term).** Let the $u_n$ be continuous on $[a, b]$.

- If $\sum u_n$ converges uniformly, we may integrate it term by term on $[a, b]$: $\int_a^b \sum u_n\,dx = \sum \int_a^b u_n\,dx$.
- If the $u_n$ are continuously differentiable, $\sum u_n$ converges at at least one point and $\sum u_n'$ converges **uniformly**, we may differentiate the series term by term.

The first claim is proved by a single estimate: the difference between the integrals of the sum $s$ and of the partial sum $s_N$ is at most $(b - a)\sup|s - s_N|$ in size, which tends to $0$. We obtain the second by applying the first to the series of derivatives.

The condition for the derivative applies to the series of derivatives, not to the original series. The functions $\frac{\sin nx}{n}$ tend uniformly to $0$, but their derivatives $\cos nx$ (except at multiples of $2\pi$) do not converge at all.

**4. A simple criterion.** Usually we cannot calculate the supremum of the remainder, but we can estimate an individual term.

**Theorem (Weierstrass test).** If $|u_n(x)| \le M_n$ for all $x \in D$ and all $n$, and the numerical series $\sum M_n$ converges, then $\sum u_n(x)$ converges on $D$ absolutely and uniformly.

**Proof.** By the comparison test the series converges absolutely for every $x$ to some sum $s(x)$. The remainder $s(x) - s_N(x)$ is the sum of the terms $u_n(x)$ with $n > N$, so

$$|s(x) - s_N(x)| \le \sum_{n > N} M_n.$$

The right-hand side does not depend on $x$ and tends to $0$, because it is the remainder of a convergent series. $\square$

*Quick check: does $\sum \frac{\cos nx}{n^2}$ converge uniformly on $\mathbb{R}$?* Yes, with $M_n = \frac{1}{n^2}$. For $\sum \frac{\sin nx}{n}$ the test fails, because $\sum \frac1n$ diverges; this by itself does not yet prove that there is no uniform convergence.

**5. A power series and its radius.**

**Definition.** A **power series** with centre $x_0$ and coefficients $c_n$ is $\sum_{n=0}^\infty c_n(x - x_0)^n$.

**Theorem (radius of convergence).** For every power series there exists exactly one $R \in [0, \infty]$ such that the series converges absolutely for $|x - x_0| < R$ and diverges for $|x - x_0| > R$. On every $[x_0 - r, x_0 + r]$ with $0 < r < R$ it converges uniformly. At the endpoints $x_0 \pm R$ the theorem says nothing.

**Proof.** Let the series converge at a point $x_1 \ne x_0$ and denote $\rho = |x_1 - x_0|$. The terms of a convergent series are bounded, $|c_n|\rho^n \le K$. For $|x - x_0| \le r < \rho$ we have $|c_n(x - x_0)^n| \le |c_n|r^n$, which is $|c_n|\rho^n$ multiplied by the $n$th power of the ratio $r/\rho$. Therefore

$$|c_n(x - x_0)^n| \le K\left(\frac{r}{\rho}\right)^n.$$

The geometric series on the right converges, so by the Weierstrass test the convergence on $[x_0 - r, x_0 + r]$ is absolute and uniform. For $R$ we take the supremum of all such $\rho$ (or $0$ if the series converges only at the centre). Convergence at a point outside $R$ would, by the same argument, give a larger supremum, which is a contradiction. $\square$

If from some $n$ onwards the coefficients are different from $0$ and the limit exists (it may also be $\infty$), you calculate the radius like this:

$$R = \lim_{n \to \infty}\left|\frac{c_n}{c_{n+1}}\right|$$

An example: $\sum_{n=1}^\infty \frac{(x - 2)^n}{n\,3^n}$. Here $R = \lim \frac{(n+1)3^{n+1}}{n\,3^n} = 3$, and the open interval is $(-1, 5)$. You check the endpoints **separately**: at $x = 5$ we get the harmonic series $\sum \frac1n$, which diverges; at $x = -1$ the alternating series $\sum \frac{(-1)^n}{n}$, which converges. The region of convergence is $[-1, 5)$.

**6. We calculate with a power series as with a polynomial.** Inside the interval of convergence we may differentiate and integrate it term by term, and the radius stays the same. (The radius of the series of derivatives is the same because $\sqrt[n]{n} \to 1$; then we apply the theorem from step 3 on a smaller closed interval.) From the geometric series $\frac{1}{1 - x} = \sum_{n=0}^\infty x^n$, differentiation immediately gives a new one that also holds for $|x| < 1$:

$$\frac{1}{(1 - x)^2} = \sum_{n=1}^\infty n x^{n-1}.$$

Let $f$ be the sum of a power series. If you differentiate it $n$ times and substitute $x = x_0$, a single term remains, $n!\,c_n$. Hence $c_n = \frac{f^{(n)}(x_0)}{n!}$, and every power series with a positive radius is the Taylor series of its sum.

:::premisli
The series $\sum x^n$ and its differentiated series $\sum n x^{n-1}$ have the same radius $1$. So does the integrated series $\sum \frac{x^{n+1}}{n+1}$, but at the point $x = -1$ it behaves differently from the original. How, and why does this not contradict the theorem?
---
At $x = -1$ the series $\sum (-1)^n$ diverges (its terms do not tend to $0$), while the integrated one is the alternating harmonic series and converges. The theorem on term-by-term integration preserves the **radius** but says nothing about the endpoints. Dividing by $n + 1$ reduces the terms just enough for an endpoint to be “repaired”.
:::

**7. Why sines and cosines.** A power series describes a smooth function well near one point. The voltage of the switch is not smooth, but it is periodic, so the natural building blocks are oscillations with period $T$. We write $\omega_0 = \frac{2\pi}{T}$ (the **fundamental angular frequency**); the term with angular frequency $n\omega_0$ is called the **$n$th harmonic**. The key is **orthogonality**: the integral of the product of two different functions from the family $1, \cos n\omega_0 t, \sin n\omega_0 t$ over one period is $0$, while for $n \ge 1$

$$\int_0^T \cos^2 n\omega_0 t\,dt = \frac{T}{2}$$

and the same for $\sin^2 n\omega_0 t$.

This follows from the product formulas, for example: $2\sin\alpha\sin\beta$ equals the difference $\cos(\alpha - \beta) - \cos(\alpha + \beta)$. The integral of a cosine over a whole number of oscillations is zero.

**8. The coefficients.**

**Derivation.** Let

$$\begin{aligned} f(t) = \frac{a_0}{2} + \sum_{n=1}^\infty \big(&a_n\cos n\omega_0 t \\ {}+{} &b_n\sin n\omega_0 t\big) \end{aligned}$$

and let the series converge uniformly. We multiply by $\sin m\omega_0 t$ (uniformity is preserved, because the sine is bounded) and integrate term by term over a period. Because of orthogonality a single term survives: $\int_0^T f\sin m\omega_0 t\,dt = b_m\frac{T}{2}$. The same goes for the cosines. Hence the **Fourier coefficients**:

$$a_n = \frac{2}{T}\int_0^T f(t)\cos n\omega_0 t\,dt$$

$$b_n = \frac{2}{T}\int_0^T f(t)\sin n\omega_0 t\,dt$$

**Definition.** The **Fourier series** of an integrable $T$-periodic function $f$ is the series with these coefficients. It is always defined; whether it converges to $f$ is a separate question. You may integrate over any whole period.

Two shortcuts: an even function has all $b_n = 0$, an odd one all $a_n = 0$. The term $\frac{a_0}{2}$ is the **average** of the function. *Quick check: what is the average voltage of the switch?* Half of the time $24\,\mathrm{V}$, half $0$, so $12\,\mathrm{V}$.

**Complex form.** With Euler's formula $e^{i\varphi} = \cos\varphi + i\sin\varphi$ the series shrinks to $\sum_{n=-\infty}^\infty \gamma_n e^{in\omega_0 t}$, where

$$\gamma_n = \frac1T\int_0^T f(t)e^{-in\omega_0 t}\,dt.$$

For $n \ge 1$ we have $\gamma_n = \frac{a_n - ib_n}{2}$. This form leads straight to the Fourier transform.

**9. When and to what the series converges.** A function is **piecewise smooth** if on a period, with the exception of finitely many points, a continuous derivative exists, and at the exceptional points $f$ and $f'$ have finite left and right limits.

**Theorem (Dirichlet).** The Fourier series of a $T$-periodic piecewise smooth function converges at every point $t$, namely to

$$\frac{f(t^-) + f(t^+)}{2}.$$

Where $f$ is continuous, the sum equals $f(t)$; at a jump the sum is the **midpoint of the jump**.

**Theorem (uniform convergence).** If in addition $f$ is **continuous** on the whole of $\mathbb{R}$, its Fourier series converges absolutely and uniformly.

**Proof.** Let $a_n'$, $b_n'$ be the coefficients of the derivative $f'$. Integration by parts (the boundary terms drop out because $f$ is continuous and periodic) gives $|a_n| = \frac{|b_n'|}{n\omega_0}$ and $|b_n| = \frac{|a_n'|}{n\omega_0}$. Into the inequality $2xy \le x^2 + y^2$ we substitute $x = \frac{1}{n\omega_0}$ and $y = |a_n'|$, then also $y = |b_n'|$. We add up and get

$$|a_n| + |b_n| \le \frac{1}{n^2\omega_0^2} + \frac{a_n'^2 + b_n'^2}{2}.$$

The series on the right converges: the first part is $\sum\frac{1}{n^2}$, the second by Bessel's inequality (below). The Weierstrass test follows; by Dirichlet the sum is $f$. $\square$

Bessel's inequality says that the sum of the squares of the coefficients is bounded by the “energy” of the function. For piecewise continuous functions even equality holds, **Parseval's identity**:

$$\frac{2}{T}\int_0^T f(t)^2\,dt = \frac{a_0^2}{2} + \sum_{n=1}^\infty\left(a_n^2 + b_n^2\right)$$

Smoothness can therefore be read from the rate at which the coefficients decrease. The table holds if the first and second derivatives are also piecewise smooth; in the last row only the second derivative has a jump, so the series for $f'$ also converges uniformly. The last column tells whether the convergence is uniform.

| $f$ | $a_n$, $b_n$ | Uniform |
|---|---|---|
| jump | as $\frac1n$ | no |
| corner | as $\frac{1}{n^2}$ | yes |
| continuous $f'$ | as $\frac{1}{n^3}$ | yes |

:::premisli
The partial sums of a Fourier series are continuous functions. What follows immediately from the theorem in step 3 for the voltage of the switch, before you have calculated a single coefficient?
---
The limit is discontinuous, so the convergence **cannot** be uniform. If it were, the sum of continuous functions would be continuous. Near a switching moment every partial sum therefore keeps an error that you cannot remove by adding terms.
:::

**10. The answer to the exam question.** The period is $T = 2\,\mathrm{ms}$, $\omega_0 = 1000\pi\,\mathrm{s^{-1}}$, and the voltage is $u = U = 24\,\mathrm{V}$ on the first half of the period and $0$ on the second. The deviation $u - 12$ is an odd function, so all the $a_n$ with $n \ge 1$ equal $0$. For the sines

$$\begin{aligned} b_n &= \frac{2U}{T}\int_0^{T/2}\sin n\omega_0 t\,dt \\ &= \frac{U}{n\pi}\left(1 - (-1)^n\right). \end{aligned}$$

The even harmonics vanish, the odd ones have $b_n = \frac{2U}{n\pi}$:

$$u(t) = 12 + \frac{48}{\pi}\sum_{n\ \text{odd}}\frac{\sin n\omega_0 t}{n}$$

(a) The average is $12\,\mathrm{V}$. (b) At $500\,\mathrm{Hz}$ the amplitude is $\frac{48}{\pi} = 15.3\,\mathrm{V}$, at $1500\,\mathrm{Hz}$ it is $\frac{16}{\pi} = 5.09\,\mathrm{V}$. (c) At the moment of switching all the sines are $0$ and the series gives $12\,\mathrm{V}$, the midpoint of the jump. (d) Because of the non-uniform convergence, the partial sums “overshoot” near the jump. This is the **Gibbs phenomenon**: with more terms the peak approaches the switching moment, but its height stays at approximately $9\,\%$ of the jump, here around $26.1\,\mathrm{V}$.

:::skica gibbsov-vrh/harmoniki
opis: Interactive sketch. The voltage of the switch, which is 24 V between 0 and 1 ms and 0 V between 1 and 2 ms, and the sum of the 12 V average with the first three odd harmonics. The student changes the number of harmonics from 1 to 30 and switches individual ones off. A magnified view shows the peak just after switching: with more harmonics it narrows and moves towards the switching moment, while its height settles at 26.1 V.
:::

Increase the number of harmonics and watch two places at once: the middle of the flat part, where the ripple settles down, and the peak right next to the switching moment, which narrows but does not fall below $26\,\mathrm{V}$. Then switch off a single harmonic: losing the one at $500\,\mathrm{Hz}$ destroys the shape, losing the one at $5500\,\mathrm{Hz}$ is hardly noticeable.

## Rešeni primeri

### Example 1 (easier): the present value of an increasing annuity

A pension fund promises a perpetual annuity: at the end of the first year it pays $100\,€$, at the end of the second $200\,€$, at the end of the $n$th $100n\,€$. The annual interest rate is $5\,\%$. The present value of a payment is the amount that would have to be invested today in order to grow, with interest, into that payment; a payment in $n$ years' time is therefore multiplied by $x^n$, where $x = \frac{1}{1.05}$. Is the total present value finite, and how large is it?

**Podatki:** payments $100n\,€$ for $n = 1, 2, 3, \dots$, interest rate $5\,\%$, $x = \frac{1}{1.05}$
**Iščemo:** the radius of convergence of the series $\sum n x^n$ and the sum $S = 100\sum_{n=1}^\infty n x^n$

:::formula
$R = \lim\left|\frac{c_n}{c_{n+1}}\right|$; $\sum_{n=1}^\infty n x^{n-1} = \frac{1}{(1-x)^2}$ for $|x| < 1$
:::

**Rešitev:**

1. The coefficients are $c_n = n$, so $R = \lim \frac{n}{n+1} = 1$.
2. Our $x = \frac{1}{1.05} \approx 0.952$ lies inside the interval of convergence, so the sum is finite.
3. We multiply the differentiated geometric series by $x$ so that the power matches: $\sum_{n=1}^\infty n x^n = \frac{x}{(1 - x)^2}$.
4. We multiply the numerator and the denominator by $1.05^2$, because this gets rid of the compound fraction: $\frac{x}{(1-x)^2} = \frac{1.05}{(1.05 - 1)^2}$.
5. We substitute: $\frac{1.05}{0.05^2} = 420$, so $S = 100 \cdot 420 = 42\,000\,€$.
6. Answer: although the payments grow beyond all bounds, their total present value is $42\,000\,€$. At an interest rate of $0\,\%$ we would have $x = 1$, an endpoint of the interval, and the sum would not be finite.

### Example 2: the temperature in a heat storage tank

During use, a hot-water storage tank cools at a constant rate: $\vartheta(t) = 62 - 2t$ (in $\mathrm{°C}$, $t$ in hours) for $0 < t < 6$. A gas boiler then heats it very quickly back to $62\,\mathrm{°C}$ and the cycle repeats. Expand the temperature in a Fourier series and say what value the series gives at $t = 0$.

**Podatki:** $\vartheta(t) = 62 - 2t$ for $0 < t < 6$, period $T = 6\,\mathrm{h}$, $\omega_0 = \frac{\pi}{3}\,\mathrm{h^{-1}}$
**Iščemo:** the coefficients $a_0$, $a_n$, $b_n$ and the sum of the series at $t = 0$

:::formula
$a_n = \frac2T\int_0^T \vartheta\cos n\omega_0 t\,dt$; $b_n = \frac2T\int_0^T \vartheta\sin n\omega_0 t\,dt$; at a jump the sum is $\frac{\vartheta(t^-) + \vartheta(t^+)}{2}$
:::

**Rešitev:**

1. The average of a linear function is the midpoint between the extreme values: $\frac{a_0}{2} = \frac{62 + 50}{2} = 56$.
2. The deviation $\vartheta - 56 = 6 - 2t$ is odd with respect to the middle of the period $t = 3$. The cosines $\cos n\omega_0 t$ are even with respect to it, so $a_n = 0$ for $n \ge 1$.
3. The constant does not contribute to $b_n$, and what remains is $b_n = \frac{2}{6}\int_0^6 (-2t)\sin n\omega_0 t\,dt$.
4. By parts: the boundary term is $-\frac{t\cos n\omega_0 t}{n\omega_0}$ between $0$ and $6$, and the remaining integral of the cosine over whole periods is $0$. Therefore $\int_0^6 t\sin n\omega_0 t\,dt = -\frac{6}{n\omega_0}$, which is $-\frac{18}{n\pi}$.
5. It follows that $b_n = -\frac23 \cdot \left(-\frac{18}{n\pi}\right) = \frac{12}{n\pi}$.
6. The series: $\vartheta(t) = 56 + \frac{12}{\pi}\sum_{n=1}^\infty \frac{1}{n}\sin\frac{n\pi t}{3}$. The first harmonic has the amplitude $\frac{12}{\pi} = 3.82\,\mathrm{°C}$.
7. At $t = 0$ the temperature jumps from $50$ to $62\,\mathrm{°C}$. The sum of the series is $\frac{50 + 62}{2} = 56\,\mathrm{°C}$.
8. Answer: the series has only sines, with amplitudes $\frac{12}{n\pi}\,\mathrm{°C}$; at the moment of reheating it gives $56\,\mathrm{°C}$, the midpoint of the jump, and not the temperature just before or just after it. The coefficients decrease as $\frac1n$, as is proper for a jump.

### Example 3 (harder): the lift of a cam

A cam is a rotating part with a shaped edge that lifts a valve as it turns. At a rotation $\varphi$ the lift is $h(\varphi) = 9\left(\frac{\varphi}{\pi}\right)^2$ in millimetres for $-\pi \le \varphi \le \pi$, and it then repeats periodically. (a) Expand $h$ in a Fourier series. (b) Prove that it converges uniformly. (c) How many harmonics are certainly enough for the error to be at most $0.01\,\mathrm{mm}$ everywhere? (d) From the series calculate $\sum_{n=1}^\infty \frac{1}{n^2}$.

**Podatki:** $h(\varphi) = 9\left(\frac{\varphi}{\pi}\right)^2\,\mathrm{mm}$ on $[-\pi, \pi]$, period $2\pi$, permitted error $0.01\,\mathrm{mm}$
**Iščemo:** the Fourier series, a proof of uniformity, the number of harmonics $N$ and the sum $\sum\frac{1}{n^2}$

:::formula
$a_n = \frac{2}{\pi}\int_0^\pi h\cos n\varphi\,d\varphi$ (even function); $|u_n| \le M_n$, $\sum M_n < \infty$; $\sum_{n > N}\frac{1}{n^2} < \frac1N$
:::

**Rešitev:**

1. The function is even, so $b_n = 0$. The average: $\frac{a_0}{2} = \frac{1}{\pi}\int_0^\pi \frac{9\varphi^2}{\pi^2}\,d\varphi = 3$.
2. Twice by parts: $\int_0^\pi \varphi^2\cos n\varphi\,d\varphi = \frac{2\pi(-1)^n}{n^2}$. In the first step the boundary term drops out because $\sin n\pi = 0$, in the second $\cos n\pi = (-1)^n$ remains.
3. We multiply by the factor $\frac{2}{\pi} \cdot \frac{9}{\pi^2} = \frac{18}{\pi^3}$ and get $a_n = \frac{36(-1)^n}{\pi^2n^2}$.
4. (a) The lift is $h = 3 + \frac{36}{\pi^2}\sum \frac{(-1)^n}{n^2}\cos n\varphi$, where we sum from $n = 1$; the first harmonic has the amplitude $\frac{36}{\pi^2} = 3.65\,\mathrm{mm}$.
5. (b) Since $|\cos n\varphi| \le 1$, the $n$th term is at most $M_n = \frac{36}{\pi^2n^2}$ in size, and $\sum M_n$ converges. By the Weierstrass test the convergence is uniform on $\mathbb{R}$. Since $h$ is continuous and piecewise smooth, the sum is $h$ everywhere.
6. (c) The sum $\sum_{n > N}\frac{1}{n^2}$ is bounded by the integral $\int_N^\infty\frac{dx}{x^2} = \frac1N$. The remainder after $N$ terms is therefore at most $\frac{36}{\pi^2}\sum_{n > N}\frac{1}{n^2} < \frac{36}{\pi^2N}$. The condition $\frac{36}{\pi^2N} \le 0.01$ gives $N \ge \frac{3600}{\pi^2} = 364.8$, so $N = 365$.
7. (d) At the point $\varphi = \pi$ we have $\cos n\pi = (-1)^n$, and the signs cancel: $9 = 3 + \frac{36}{\pi^2}\sum\frac{1}{n^2}$.
8. Hence $\sum_{n=1}^\infty\frac{1}{n^2} = \frac{6\pi^2}{36} = \frac{\pi^2}{6}$.
9. Answer: the series from step 4 converges uniformly, $365$ harmonics guarantee an accuracy of $0.01\,\mathrm{mm}$ at every rotation, and the sum of the reciprocal squares is $\frac{\pi^2}{6}$. The slow decrease $\frac{1}{n^2}$ reveals the corner of the lift at $\varphi = \pi$, where the valve in the machine would reverse abruptly.

### Example 4: your turn – a plucked string

We displace a string of length $l$ by $4\,\mathrm{mm}$ at the middle and release it. The initial shape is a triangle: from the end to the middle the displacement grows uniformly, then it falls in the same way. The string is fixed at its ends, so we continue the shape as an odd function with period $2l$ and expand it in the sines $\sin\frac{n\pi x}{l}$. What are the amplitudes of the fundamental oscillation ($n = 1$) and of the third harmonic?

**Podatki:** height of the triangle $H = 4\,\mathrm{mm}$ in the middle, fixed ends, period of the extension $2l$
**Iščemo:** $b_1$ and $b_3$

:::formula
$b_n = \frac{2}{l}\int_0^l y(x)\sin\frac{n\pi x}{l}\,dx$; for the triangle $b_n = \frac{8H}{\pi^2n^2}\sin\frac{n\pi}{2}$
:::

**Rešitev:**

1. The odd extension has only sines; the integral over the period $2l$ is twice the integral from $0$ to $l$.
2. The triangle is symmetric about the middle. For even $n$ the sine is odd with respect to the middle, so the even coefficients are $0$.
3. For odd $n$ we integrate $y = \frac{2Hx}{l}$ from $0$ to $\frac{l}{2}$ and double the result. By parts we get $b_n = \frac{8H}{\pi^2n^2}\sin\frac{n\pi}{2}$.
4. Substitute $n = 1$ and $n = 3$ and compare the sizes.

:::premisli
What are $b_1$ and $b_3$ in millimetres, and what does the sign mean?
---
$b_1 = \frac{32}{\pi^2} = 3.24\,\mathrm{mm}$ and $b_3 = -\frac{32}{9\pi^2} = -0.360\,\mathrm{mm}$. The third harmonic is nine times smaller than the fundamental. In the middle of the string $\sin\frac{3\pi}{2} = -1$, so the negative coefficient gives an upward displacement there: the third harmonic adds to the fundamental and sharpens the peak of the triangle.
:::

## Pogoste napake

- **“It converges at every point, so it converges uniformly.”** A student checks the limit at a fixed $x$ and stops. For $x^n$ on $[0, 1)$ the limit is $0$ at every point, but the supremum of the error is $1$ all the time. Always estimate $\sup|f_n - f|$, that is, the worst $x$ for a given $n$.
- **Endpoints without checking.** From $R = 3$ and the centre $2$ only the open interval $(-1, 5)$ follows. At the endpoints the ratio test gives $1$ and decides nothing. Substitute each endpoint and treat it as a numerical series.
- **At a jump the series “takes” the value of the function.** The series has no idea how we defined $f$ at a single point, since one point does not change an integral. The sum is the midpoint between the left and right limits.
- **The forgotten half with $a_0$.** For $n = 0$ the formula with $\frac2T$ gives twice the average. That is why the series contains $\frac{a_0}{2}$. Check: the constant term must lie between the smallest and the largest value of the function.
- **Wrong period.** You must not use the coefficients with $\frac1\pi$ and $\cos nx$ for a period of $6\,\mathrm{h}$. First write down $T$ and $\omega_0 = \frac{2\pi}{T}$, and only then integrate.

## Povzetek

- **Uniform convergence**: $\sup_{x}|f_n(x) - f(x)| \to 0$; one $N$ is valid for all $x$. The limit of continuous functions is then continuous.
- **Weierstrass test**: $|u_n(x)| \le M_n$ and $\sum M_n < \infty$ imply absolute and uniform convergence.
- **Radius of convergence** of a power series, if the limit exists:

$$R = \lim\left|\frac{c_n}{c_{n+1}}\right|$$

- **The endpoints** $x_0 \pm R$ are checked separately; inside the interval we differentiate and integrate term by term.
- **The Fourier coefficients** for period $T$ and $\omega_0 = \frac{2\pi}{T}$:

$$a_n = \frac2T\int_0^T f\cos n\omega_0 t\,dt$$

$$b_n = \frac2T\int_0^T f\sin n\omega_0 t\,dt$$

- **Dirichlet's theorem**: for a piecewise smooth function the sum is $\frac{f(t^-) + f(t^+)}{2}$.
- **Smoothness**: a jump gives coefficients $\frac1n$ and the Gibbs phenomenon, a corner $\frac{1}{n^2}$ and uniform convergence.

## Za izpit

You must be able to state:

- the definitions of pointwise and uniform convergence and the difference in the order in which $N$ and $x$ are chosen,
- the theorem on the continuity of a uniform limit and the Weierstrass test, both with proof,
- the theorem on the radius of convergence with proof (comparison with a geometric series),
- the derivation of the Fourier coefficients from orthogonality and the role of uniform convergence in it,
- Dirichlet's theorem with its conditions and the value at a jump,
- the theorem on the uniform convergence of the Fourier series of a continuous piecewise smooth function, and Parseval's identity.

### Task 1

The motor winding from the introduction has resistance $R_0 = 2\,\Omega$ and inductance $L = 4\,\mathrm{mH}$. The current satisfies the equation $L\,i' + R_0 i = u(t)$, where $u$ is the voltage of the switch ($24\,\mathrm{V}$ for one millisecond, $0$ for the next). (a) Use a Fourier series to find the periodic (steady-state) current. (b) Calculate the average current and the amplitudes at $500\,\mathrm{Hz}$ and $1500\,\mathrm{Hz}$. (c) Prove that the series for the current converges uniformly, and explain what this says about the current at the moment of switching.

**Rešitev:**

1. From the explanation: $u = 12 + \sum_{n\ \text{odd}} \frac{48}{n\pi}\sin n\omega_0 t$, $\omega_0 = 1000\pi\,\mathrm{s^{-1}}$.
2. The equation is linear, so we find the response to each term separately. For the constant $12\,\mathrm{V}$ the response is $\frac{12}{2} = 6\,\mathrm{A}$.
3. For the right-hand side $\sin n\omega_0 t$ we take the trial solution $\alpha\sin n\omega_0 t + \beta\cos n\omega_0 t$. Comparing coefficients gives $R_0\alpha - n\omega_0L\beta = 1$ and $R_0\beta + n\omega_0L\alpha = 0$.
4. The solution of the system: $\alpha = \frac{R_0}{Z_n^2}$, $\beta = -\frac{n\omega_0L}{Z_n^2}$, where $Z_n = \sqrt{R_0^2 + (n\omega_0L)^2}$. The amplitude of the response is $\sqrt{\alpha^2 + \beta^2} = \frac{1}{Z_n}$.
5. (a) The current is $i(t) = 6 + \sum_{n\ \text{odd}} \frac{48}{n\pi}\,w_n(t)$, where $w_n = \frac{R_0\sin n\omega_0 t - n\omega_0L\cos n\omega_0 t}{Z_n^2}$.
6. (b) For $L = 0.004\,\mathrm{H}$ we have $\omega_0L = 12.57\,\Omega$. The impedances are $Z_1 = \sqrt{2^2 + 12.57^2} = 12.72$ and $Z_3 = \sqrt{2^2 + 37.70^2} = 37.75$, both in $\Omega$.
7. The amplitudes: $I_1 = \frac{15.28}{12.72} = 1.20\,\mathrm{A}$ and $I_3 = \frac{5.093}{37.75} = 0.135\,\mathrm{A}$. The average current is $6\,\mathrm{A}$.
8. (c) Since $Z_n \ge n\omega_0L$, the terms are at most $\frac{48}{\pi\omega_0L} \cdot \frac{1}{n^2}$ in size. By the Weierstrass test the series for $i$ converges uniformly, and its sum is continuous.
9. The series of derivatives has terms of order $\frac1n$ and does not converge uniformly near a switching moment, otherwise $i'$ would be continuous there. The current therefore satisfies the equation $L\,i' + R_0i = u$ on the sections between switching moments, while at the switching moment itself it has no derivative.
10. Answer: the current oscillates around $6\,\mathrm{A}$ and has no jump at the moment of switching, but it does have a corner. Compared with the first harmonic, the winding weakens the third another three times more, so the ratio of the amplitudes increases from $3$ to $8.9$. The coil acts as a filter.

### Task 2

Expand the function $f(x) = x(\pi - x)$ on $[0, \pi]$ in a sine series (odd extension with period $2\pi$). Use the series to calculate $S_3 = \sum_{k=1}^\infty \frac{(-1)^{k+1}}{(2k-1)^3}$ and $S_6 = \sum_{k=1}^\infty \frac{1}{(2k-1)^6}$.

**Rešitev:**

1. $b_n = \frac{2}{\pi}\int_0^\pi x(\pi - x)\sin nx\,dx$.
2. By parts, the first time: the boundary term is $0$, because $f(0) = f(\pi) = 0$. What remains is $\frac1n\int_0^\pi (\pi - 2x)\cos nx\,dx$.
3. By parts, the second time: the boundary term is $0$, because $\sin 0 = \sin n\pi = 0$. What remains is $\frac{2}{n^2}\int_0^\pi \sin nx\,dx$, which is $\frac{2}{n^2} \cdot \frac{1 - (-1)^n}{n}$.
4. $b_n = \frac{4\left(1 - (-1)^n\right)}{\pi n^3}$, that is, $\frac{8}{\pi n^3}$ for odd $n$ and $0$ for even.
5. The extension is continuous and piecewise smooth, so the sum is $f$ everywhere: $x(\pi - x) = \frac{8}{\pi}\sum_{k=1}^\infty \frac{\sin(2k-1)x}{(2k-1)^3}$ on $[0, \pi]$.
6. We substitute $x = \frac{\pi}{2}$, where $\sin\frac{(2k-1)\pi}{2} = (-1)^{k+1}$: $\frac{\pi^2}{4} = \frac{8}{\pi}S_3$, so $S_3 = \frac{\pi^3}{32} \approx 0.969$.
7. Parseval's identity for an odd function: $\frac{2}{\pi}\int_0^\pi x^2(\pi - x)^2\,dx = \sum b_n^2$.
8. The integrand is $\pi^2x^2 - 2\pi x^3 + x^4$, the integral $\frac{\pi^5}{3} - \frac{\pi^5}{2} + \frac{\pi^5}{5} = \frac{\pi^5}{30}$. The left-hand side is $\frac{\pi^4}{15}$.
9. The right-hand side is $\frac{64}{\pi^2}S_6$, so $S_6 = \frac{\pi^6}{960} \approx 1.0014$.
10. Answer: $S_3 = \frac{\pi^3}{32}$, $S_6 = \frac{\pi^6}{960}$. Both values make sense: the first term is $1$, the second contributes $-\frac{1}{27}$ and $\frac{1}{729}$ respectively.

### Task 3

In a library, a programmer calculates $\frac{1}{1 - x}$ as the partial sum $s_N(x) = \sum_{n=0}^N x^n$ with a predetermined number of terms. (a) State precisely and prove the Weierstrass test. (b) Justify whether there exists an $N$ that guarantees an error below $10^{-3}$ for all $x \in [0, 0.5]$, and find the smallest such $N$. (c) Justify whether such an $N$ exists for all $x \in [0, 1)$.

**Rešitev:**

1. (a) If $|u_n(x)| \le M_n$ for all $x \in D$ and all $n$, and $\sum M_n$ converges, then $\sum u_n$ converges on $D$ absolutely and uniformly.
2. Proof: for every $x$ the series is absolutely convergent by the comparison test; let $s(x)$ be its sum. For every $x \in D$ we have $|s(x) - s_N(x)| \le \sum_{n > N} M_n$. For $\varepsilon > 0$ we choose $N_0$ such that $\sum_{n > N_0}M_n < \varepsilon$. The same $N_0$ is valid for all $x \in D$, which is the definition of uniform convergence.
3. (b) On $[0, 0.5]$ we have $x^n \le 0.5^n = M_n$ and $\sum M_n = 2$. The test guarantees that a common $N$ exists.
4. The error is exactly $\frac{1}{1 - x} - s_N(x) = \frac{x^{N+1}}{1 - x}$ and increases with $x$. It is largest at $x = 0.5$: $\frac{0.5^{N+1}}{0.5} = 0.5^N$.
5. $0.5^9 = 0.001953$ is too much, $0.5^{10} = 0.000977$ is enough. The smallest is $N = 10$.
6. (c) On $[0, 1)$ the error $\frac{x^{N+1}}{1 - x} \to \infty$ as $x \to 1^-$, for every fixed $N$. The supremum of the error is infinite, so such an $N$ does not exist.
7. Answer: on $[0, 0.5]$, $N = 10$ is enough; on $[0, 1)$ no $N$ is. There the series converges pointwise but not uniformly, so for $x$ close to $1$ the program must use another method.

## Drugače: Na sliki

Imagine the graph of the limit function as a road with a band of width $2\varepsilon$ around it. Uniform convergence means that from some $N$ onwards every graph $s_N$ stays in the band along its whole length. If the convergence is only pointwise, at every place on the road the graph sooner or later stays in the band, but for a sufficiently narrow band no $N$ suits the whole road at once.

Below are the graphs of $x^2$, $x^6$ and $x^{20}$ with a band of height $0.2$ above zero.

:::risba graf
opis: The graphs of the functions x², x⁶ and x²⁰ on the interval from 0 to 1 and a horizontal dashed limit at 0.2. The higher the exponent, the longer the graph stays below the limit, but each one exceeds it before the point 1 and ends at the point (1, 1).
x: 0 .. 1 | 0,2 | x
y: 0 .. 1 | 0,2 | y
f: x^2 | modra
f: x^6 | zelena
f: x^20 | oranžna debelo
črta: 0; 0,2 -> 1; 0,2 | siva črtkano
napis: 0,45; 0,28 | x^2 | levo
napis: 0,75; 0,3 | x^6 | levo
napis: 0,9; 0,08 | x^20 | levo
:::

Every graph leaves the band before the point $1$. The place of exit moves to the right but never disappears. The same picture explains the Gibbs peak: it too is squeezed into an ever narrower space next to the jump without disappearing. If you cut off the neighbourhood of the troublesome point, for example by staying on $[0, 0.9]$, the convergence becomes uniform.

## Drugače: Uporaba v stroki

- **Power electronics.** The inverters of solar power plants and motor drives compose the voltage from rectangular pulses. The harmonics heat the windings and disturb the grid, so the designer calculates $b_n$ and chooses switching moments or a coil that weaken them.
- **Mechanical engineering.** The force of an unbalanced or a reciprocating machine is periodic. If one of the harmonics $n\omega_0$ comes close to a natural frequency of the structure, the structure starts to vibrate, although the fundamental frequency is safely far away.
- **Power engineering.** The daily consumption of electrical energy is described by its average and by harmonics with periods $24\,\mathrm{h}$, $12\,\mathrm{h}$ and $8\,\mathrm{h}$; a few coefficients replace a long table and help with forecasting.
- **Financial mathematics.** A power series whose coefficient $c_n$ is the probability of $n$ loss events is a generating function. Its derivative at $x = 1$ gives the expected number of events, if the series converges there.
- **Numerical computing.** Libraries first reduce the argument to a small interval, where a single estimate of the remainder guarantees accuracy for all inputs.

## Drugače: Bolj natančno

**The Cauchy-Hadamard formula.** The radius always exists, even if the limit of the ratios does not: $\frac1R = \limsup\sqrt[n]{|c_n|}$, with the convention $\frac10 = \infty$ and $\frac1\infty = 0$. In $\sum 2^nx^{2n}$ the odd powers are missing and we cannot even write down the ratios; the formula gives $\frac1R = \sqrt2$.

**A complex view.** The function $\frac{1}{1 + x^2}$ is smooth on the whole of $\mathbb{R}$, but its series around $0$ has a radius of only $1$. The reason lies in the points $\pm i$ in the complex plane, where the denominator is zero: the radius is the distance from the centre to the nearest singularity.

**Abel's theorem.** If a power series also converges at an endpoint, its sum is continuous there from the appropriate side. That is why we may substitute $x = 1$ into $\ln(1 + x) = x - \frac{x^2}{2} + \dots$, and we get $\ln 2$.

**Convergence in the mean.** Among all trigonometric polynomials of degree $N$, the partial sum $s_N$ of a Fourier series is the best approximation in the sense of $\int_0^T|f - s_N|^2\,dt$; it is the orthogonal projection onto a finite-dimensional space. Parseval's identity says that this error tends to $0$ for every square-integrable function, so also for the voltage of the switch, although the supremum of the error near the jump does not tend to $0$. Continuity alone, however, is not enough for pointwise convergence: there exist continuous periodic functions whose Fourier series diverges at some point.

## Preveri se

? The graph shows one period of the voltage at the output of a digital circuit, which then repeats periodically. What value in volts does its Fourier series give at the moment $t = 2\,\mathrm{ms}$?
:::risba graf
opis: Voltage against time in milliseconds. From 0 to 2 ms it is a constant 1 V, at 2 ms it jumps to 5 V and is constant until 4 ms.
x: 0 .. 4 | 1 | t [ms]
y: 0 .. 6 | 1 | u [V]
črta: 0; 1 -> 2; 1 | modra debelo
črta: 2; 5 -> 4; 5 | modra debelo
črta: 2; 1 -> 2; 5 | siva črtkano
:::
= 3 | 0
~ 5 | This is the right limit. At a jump the series does not choose one side but gives the midpoint.
~ 1 | This is the left limit. At a jump the series takes both sides into account equally.
~ 4 | This is the size of the jump $5 - 1$, not the midpoint between the values.
> By Dirichlet's theorem the sum at the jump is $\frac{1 + 5}{2} = 3\,\mathrm{V}$.

? After a time $t$ the voltage on a capacitor falls to the fraction $e^{-t/\tau}$. Estimate this fraction at $t = 0.2\tau$ with the first three terms of the power series for $e^{x}$. Enter a decimal number to two decimal places.
= 0.82 | 0.005
~ 0.80 | You took only two terms, $1 - 0.2$. The third term contributes a further $\frac{0.2^2}{2}$.
~ 1.22 | You substituted $x = 0.2$ instead of $x = -0.2$; the fraction would grow.
~ 0.84 | You forgot the $2!$ in the denominator of the third term.
> $e^{-0.2} \approx 1 - 0.2 + \frac{0.2^2}{2} = 0.82$. The exact value is $0.8187$.

? Why can the Fourier series of a rectangular voltage not converge uniformly?
- Because the coefficients do not tend to $0$.
~ They do, namely as $\frac1n$. The trouble is that they decrease too slowly.
+ Because the partial sums are continuous, while the limit function has a jump.
- Because the series diverges at the point of the jump.
~ At the jump it converges, namely to the midpoint of the jump. Pointwise convergence holds everywhere.
- Because a periodic function never has a uniformly convergent series.
~ The lift of the cam from Example 3 is periodic, and its series converges uniformly.
> A uniform limit of continuous functions is continuous. A limit with a jump therefore rules out uniform convergence.

? A power series has the region of convergence exactly $[1, 5)$. Which one can it be?
- $\sum_{n=1}^\infty \frac{(x - 3)^n}{2^n}$
~ The centre and the radius are right, but at $x = 1$ we get $\sum(-1)^n$, which diverges. The region is $(1, 5)$.
+ $\sum_{n=1}^\infty \frac{(x - 3)^n}{n\,2^n}$
- $\sum_{n=1}^\infty \frac{(x - 3)^n}{n^2\,2^n}$
~ At $x = 5$ we get $\sum\frac{1}{n^2}$, which converges. The region contains both endpoints.
- $\sum_{n=1}^\infty \frac{(x + 3)^n}{n\,2^n}$
~ The centre of this series is $-3$, not $3$. The sign in the brackets is reversed.
> The centre is $3$, the radius $2$. At $x = 5$ the series is harmonic (diverges), at $x = 1$ alternating harmonic (converges).

? An engineer analyses four periodic signals of devices. Order them from the one whose harmonics decrease most slowly to the one whose harmonics decrease fastest.
1. the rectangular voltage of a switch (jumps)
2. a triangular current through a winding (continuous, with corners)
3. a displacement made only of parabolas joined together, like $x(\pi - x)$ with its odd extension (the derivative is also continuous)
4. the pure sine tone of a tuning fork
> A jump gives $\frac1n$, a corner $\frac{1}{n^2}$, a jump only in the second derivative $\frac{1}{n^3}$. A pure sine has a single harmonic, all further coefficients are $0$.

:::simboli
f | the function we expand; the limit function | |
f_n | the $n$th function of the sequence | |
u_n | the $n$th term of the series of functions | |
x | variable; in Example 1 the discount factor | |
t | time | | s
D | the set on which we observe convergence | |
s | sum of the series | |
s_N | partial sum | s_N = \sum_{n \le N} u_n | | sum of the terms up to $N$
N | number of terms or bound for the index | |
n, m | natural-number indices | |
a, b | points on the axis (endpoints of an interval) | |
\varepsilon | permitted error | | | arbitrarily small, positive
M_n | upper bound for the size of the $n$th term | | | independent of $x$
K | upper bound of the terms of a convergent series | |
c_n | coefficient of the power series | c_n = \frac{f^{(n)}(x_0)}{n!} |
c_{n+1} | next coefficient of the power series | |
x_0 | centre of the power series | |
R_0 | resistance of the winding | | Ω
L | inductance of the winding | | H
Z_n | impedance of the winding at the $n$th harmonic | Z_n = \sqrt{R_0^2 + (n\omega_0L)^2} | Ω
w_n | share of the $n$th harmonic in the current | |
\alpha, \beta | coefficients of the trial solution in Task 1; angles in the product formula | |
r | radius of a smaller closed interval | | | $0 < r < R$
\rho | distance of a point of convergence from the centre | \rho = \lvert x_1 - x_0 \rvert |
R | radius of convergence | R = \lim\left\lvert\frac{c_n}{c_{n+1}}\right\rvert |
T | period | T = \frac{2\pi}{\omega_0} | s
\omega_0 | fundamental angular frequency | \omega_0 = \frac{2\pi}{T} | s^{-1}
a_0 | twice the average of the function | a_0 = \frac2T\int_0^T f\,dt |
a_n | Fourier coefficient of the cosine | |
b_n | Fourier coefficient of the sine | |
a_n', b_n' | Fourier coefficients of the derivative | |
\gamma_n | complex Fourier coefficient | \gamma_n = \frac{a_n - ib_n}{2} | | for $n \ge 1$
u | voltage of the switch | | V
U | voltage of the source | | V | here $24\,\mathrm{V}$
\vartheta | temperature in the storage tank | | °C
h | lift of the cam | | mm
\varphi | rotation of the cam | | rad
H | displacement of the string at the middle | | mm
l | length of the string | | m
y | displacement of the string | | mm
S | present value of the annuity | | €
\pi | the number pi | | | $\pi \approx 3.14$
e | Euler's number | | | $e \approx 2.718$
i | imaginary unit; in Task 1 the current | | | $i^2 = -1$
d | differential symbol in an integral | |
:::

<<RACUN
enako: 1.05/0.05^2 | 420
enako: 100*420 | 42000
odvod: 1/(1-x) | x | 1/(1-x)^2
limita: n/(n+1) | n | oo | 1
limita: (n+1)*3^(n+1)/(n*3^n) | n | oo | 3
vrednost: 48/pi | 15.28
vrednost: 16/pi | 5.093
integral: (62-2*t)/6 | t | 0 | 6 | 56
integral: (62-2*t)*sin(pi*t/3)/3 | t | 0 | 6 | 12/pi
vrednost: 12/pi | 3.82
integral: 9*x^2/pi^3 | x | 0 | pi | 3
integral: x^2*cos(x) | x | 0 | pi | -2*pi
integral: x^2*cos(2*x) | x | 0 | pi | pi/2
vrednost: 36/pi^2 | 3.65
vrednost: 3600/pi^2 | 364.8
vrednost: 32/pi^2 | 3.24
vrednost: 32/(9*pi^2) | 0.360
vrednost: sqrt(4+(4*pi)^2) | 12.72
vrednost: sqrt(4+(12*pi)^2) | 37.75
vrednost: 48/pi/sqrt(4+(4*pi)^2) | 1.20
vrednost: 16/pi/sqrt(4+(12*pi)^2) | 0.135
integral: x*(pi-x)*sin(x) | x | 0 | pi | 4
integral: x^2*(pi-x)^2 | x | 0 | pi | pi^5/30
vrednost: pi^3/32 | 0.969
vrednost: pi^6/960 | 1.0014
vrednost: 0.5^9 | 0.001953
vrednost: 0.5^10 | 0.000977
enako: 1-0.2+0.2^2/2 | 0.82
>>
