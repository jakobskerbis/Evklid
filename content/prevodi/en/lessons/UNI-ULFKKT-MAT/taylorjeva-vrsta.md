---
izvirnik: 1f273b0e5705
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A forward-biased silicon diode carries a current $I = I_\mathrm{S}\,\mathrm{e}^{U/U_T}$, where $U_T = 25.85\,\mathrm{mV}$ is the thermal voltage at room temperature. At the operating point the current is $I_0 = 1\,\mathrm{mA}$. We increase the voltage by $\Delta U$ and measure the new current:

| $\Delta U$ | measured $I$ | tangent |
|---|---|---|
| $5\,\mathrm{mV}$ | $1.213\,\mathrm{mA}$ | $1.193\,\mathrm{mA}$ |
| $10\,\mathrm{mV}$ | $1.472\,\mathrm{mA}$ | $1.387\,\mathrm{mA}$ |
| $20\,\mathrm{mV}$ | $2.168\,\mathrm{mA}$ | $1.774\,\mathrm{mA}$ |

The last column is the prediction of the **linear model** (the tangent), which electrical engineers use for “small signals”. At $5\,\mathrm{mV}$ it is excellent, but at $20\,\mathrm{mV}$ it is off by almost $20\,\%$. A Taylor polynomial of higher degree from the lesson on applications of the derivative helps, but two questions arise that the polynomial alone does not answer:

- can adding terms really make the error as small as we like, and
- for which $\Delta U$ is this true, only for small ones or for all?

The answer is the **Taylor series**: an infinite polynomial which, for well-behaved functions, equals the function itself. Computers use it to calculate $\mathrm{e}^x$, $\sin x$ and $\ln x$, and physicists and chemists get from it approximations with a reliable error estimate. You will learn:

- when the Taylor series of a function really converges to the function (the remainder $R_n \to 0$),
- the expansions of $\mathrm{e}^x$, $\sin x$, $\cos x$, $\ln(1 + x)$ and the binomial series $(1 + x)^\alpha$ with their regions of convergence,
- how to get new expansions from known ones without differentiating,
- how to estimate the error when you cut off the series.

## Razlaga

We will build up piece by piece. After each piece there is a short question to test yourself; the answer is in brackets.

**1. From polynomial to series.** From the lesson on applications of the derivative you know the Taylor polynomial $T_n$ and Taylor's formula $f(x) = T_n(x) + R_n(x)$ with the Lagrange remainder $R_n(x) = \frac{f^{(n+1)}(\xi)}{(n+1)!}(x - a)^{n+1}$, $\xi$ between $a$ and $x$. If $f$ has derivatives of all orders, we can increase $n$ without end.

**Definition.** Let $f$ have derivatives of all orders at the point $a$. The **Taylor series** of the function $f$ about $a$ is the power series

$$T(x) = \sum_{n=0}^{\infty} \frac{f^{(n)}(a)}{n!}(x - a)^n.$$

For $a = 0$ it is called the **Maclaurin series**. The partial sums of the Taylor series are precisely the Taylor polynomials $T_n$.

*Preizkus:* what is the Taylor series of the function $f(x) = x^3$ about $a = 1$? (Since $f(1) = 1$, $f'(1) = 3$, $f''(1) = 6$, $f'''(1) = 6$ and the higher derivatives are zero, the series is finite: $1 + 3(x - 1) + 3(x - 1)^2 + (x - 1)^3$.)

**2. When the series equals the function.** A Taylor series is a power series, so it has a radius of convergence. But even where it converges, it is not necessarily equal to $f$. The remainder decides this.

**Theorem.** Let $f$ have derivatives of all orders on an interval $I$ that contains $a$, and let $x \in I$. The Taylor series at the point $x$ converges to $f(x)$ if and only if $\lim_{n \to \infty} R_n(x) = 0$.

**Proof.** By Taylor's formula $T_n(x) = f(x) - R_n(x)$. So the partial sums $T_n(x)$ converge to $f(x)$ if and only if $R_n(x)$ tends to $0$. $\square$

To use this, we need a sufficient condition that we can check without $\xi$.

**Theorem (bounded derivatives).** If there is a constant $M$ such that $|f^{(n)}(t)| \le M$ for all $n$ and all $t \in I$, then $f$ is equal on $I$ to its Taylor series about $a$.

**Proof.** From the Lagrange form $|R_n(x)| \le \frac{M\,|x - a|^{n+1}}{(n+1)!}$. Let us show that $\frac{r^n}{n!} \to 0$ for every $r \ge 0$. For $n \ge N > 2r$ we have $\frac{r^{n+1}}{(n+1)!} = \frac{r^n}{n!} \cdot \frac{r}{n+1} \le \frac12 \cdot \frac{r^n}{n!}$, so from $N$ onwards the term is at least halved at every step and tends to $0$. With $r = |x - a|$ we get $R_n(x) \to 0$. $\square$

The condition that the derivatives are bounded is not superfluous. The function $f(x) = \mathrm{e}^{-1/x^2}$ (with $f(0) = 0$) has all its derivatives at $0$ equal to $0$, so its Maclaurin series equals $0$ for every $x$, while the function is positive for $x \ne 0$. The series converges everywhere, but to the wrong function. The proof is in Task 3 of the section “For the exam”.

:::premisli
The derivatives of the function $\sin x$ are $\pm\sin x$ and $\pm\cos x$. Why does it immediately follow that $\sin x$ equals its Maclaurin series for **every** real $x$, not only for small ones?
---
All the derivatives have absolute value at most $1$ on the whole real axis, so we can take $M = 1$ and an arbitrarily large interval $I$. The bound $|R_n(x)| \le \frac{|x|^{n+1}}{(n+1)!}$ tends to $0$ for every $x$, because the factorial grows faster than any power.
:::

**3. The exponential function.** For $f(x) = \mathrm{e}^x$ we have $f^{(n)}(x) = \mathrm{e}^x$ and $f^{(n)}(0) = 1$. On the interval $[-r, r]$ all the derivatives are bounded by $M = \mathrm{e}^r$, so by the theorem from part 2, for **every** real $x$:

$$\mathrm{e}^x = \sum_{n=0}^{\infty} \frac{x^n}{n!} = 1 + x + \frac{x^2}{2!} + \frac{x^3}{3!} + \dots$$

Now we understand the table for the diode: $I = I_0\,\mathrm{e}^{x}$ with $x = \Delta U / U_T$. At $\Delta U = 20\,\mathrm{mV}$ we have $x \approx 0.774$; the tangent takes only $1 + x$ into account, but the first omitted term $\frac{x^2}{2} \approx 0.30$ is not small at all. With each new term the prediction gets closer to the measurement: $1.774$; $2.073$; $2.150$ and on towards $2.168\,\mathrm{mA}$.

*Preizkus:* what is the sum $\sum_{n=0}^{\infty} \frac{2^n}{n!}$? (This is the series for $\mathrm{e}^x$ at $x = 2$, so $\mathrm{e}^2 \approx 7.389$.)

**4. Sine and cosine.** The derivatives of the sine repeat with period $4$: $\sin$, $\cos$, $-\sin$, $-\cos$. At $0$ they give the sequence $0, 1, 0, -1, 0, 1, \dots$ Since all the derivatives are bounded by $1$, for every real $x$:

$$\sin x = \sum_{k=0}^{\infty} \frac{(-1)^k x^{2k+1}}{(2k+1)!} = x - \frac{x^3}{3!} + \frac{x^5}{5!} - \dots$$

$$\cos x = \sum_{k=0}^{\infty} \frac{(-1)^k x^{2k}}{(2k)!} = 1 - \frac{x^2}{2!} + \frac{x^4}{4!} - \dots$$

The sine is odd and has only odd powers, the cosine is even and has only even ones. Differentiating the series for $\sin x$ term by term gives exactly the series for $\cos x$, as it must.

*Preizkus:* what is $\sin 1$ from the first two terms? ($1 - \frac16 \approx 0.8333$; the true value is $0.8415$, and the third term $\frac{1}{120}$ corrects almost the whole difference.)

**5. Uniqueness of the expansion.** We do not always have to calculate the series from derivatives.

**Theorem (uniqueness).** If $f(x) = \sum_{n=0}^{\infty} c_n (x - a)^n$ for all $x$ with $|x - a| < R$, where $R > 0$, then $c_n = \frac{f^{(n)}(a)}{n!}$ for every $n$. So every power series that represents $f$ about $a$ is its Taylor series.

**Proof.** Inside the interval of convergence we may differentiate a power series term by term. After differentiating $k$ times we have $f^{(k)}(x) = \sum_{n \ge k} n(n-1)\cdots(n-k+1)\,c_n (x - a)^{n-k}$. At $x = a$ only the term $n = k$ remains, so $f^{(k)}(a) = k!\,c_k$. $\square$

The consequence is very practical: we may **substitute into, multiply, differentiate and integrate** known series, and we always get the correct Taylor series. Example: from the series for $\mathrm{e}^u$ with $u = -x^2$ we get

$$\mathrm{e}^{-x^2} = 1 - x^2 + \frac{x^4}{2!} - \frac{x^6}{3!} + \dots$$

for every $x$, without differentiating. Conversely, we can read the derivatives from the coefficients: the coefficient of $x^6$ is $-\frac16$, so the sixth derivative of $\mathrm{e}^{-x^2}$ at $0$ equals $6! \cdot \left(-\frac16\right) = -120$.

*Preizkus:* what is the expansion of $\frac{1}{1 + x}$? (A geometric series with common ratio $-x$: $1 - x + x^2 - x^3 + \dots$ for $|x| < 1$.)

**6. The logarithm.** For $|t| < 1$ we have $\frac{1}{1 + t} = \sum_{n=0}^{\infty} (-1)^n t^n$. We integrate from $0$ to $x$ term by term (we may do this inside the interval of convergence):

$$\ln(1 + x) = \sum_{n=1}^{\infty} \frac{(-1)^{n+1} x^n}{n} = x - \frac{x^2}{2} + \frac{x^3}{3} - \dots$$

The radius of convergence is $R = 1$. At the endpoint $x = -1$ we get $-\sum \frac1n$, which diverges. At $x = 1$ the series converges by Leibniz's test, but does it converge to $\ln 2$? We prove this directly. From the sum of a geometric series

$$\frac{1}{1 + t} = \sum_{n=0}^{N} (-t)^n + \frac{(-t)^{N+1}}{1 + t}.$$

The integral of the last term from $0$ to $1$ has absolute value at most $\int_0^1 t^{N+1}\,\mathrm{d}t = \frac{1}{N+2} \to 0$. So the expansion holds on the interval $(-1, 1]$ and

$$\ln 2 = 1 - \frac12 + \frac13 - \frac14 + \dots$$

*Preizkus:* what is $\ln 1.1$ from two terms? ($0.1 - 0.005 = 0.095$; the true value is $0.09531$.)

**7. The binomial series.** For real $\alpha$ and natural $n$ we define the **generalised binomial coefficient**

$$\binom{\alpha}{n} = \frac{\alpha(\alpha - 1)\cdots(\alpha - n + 1)}{n!}, \qquad \binom{\alpha}{0} = 1.$$

**Theorem (binomial series).** For every real $\alpha$ and $|x| < 1$

$$(1 + x)^\alpha = \sum_{n=0}^{\infty} \binom{\alpha}{n} x^n = 1 + \alpha x + \frac{\alpha(\alpha - 1)}{2!}x^2 + \dots$$

The coefficients are the Taylor ones, since the $n$-th derivative of $(1 + x)^\alpha$ at $0$ equals $\alpha(\alpha - 1)\cdots(\alpha - n + 1)$. If $\alpha$ is a natural number or $0$, the coefficients from $n = \alpha + 1$ onwards equal $0$, and we get the familiar binomial formula, which holds for all $x$. Otherwise $\left|\binom{\alpha}{n} \big/ \binom{\alpha}{n+1}\right| = \left|\frac{n+1}{\alpha - n}\right| \to 1$, so $R = 1$. The proof that the series really converges to $(1 + x)^\alpha$ is in the section “More precisely”. The two most common examples:

$$\sqrt{1 + x} = 1 + \frac{x}{2} - \frac{x^2}{8} + \frac{x^3}{16} - \dots$$

$$\frac{1}{\sqrt{1 - x}} = 1 + \frac{x}{2} + \frac{3x^2}{8} + \frac{5x^3}{16} + \dots$$

*Preizkus:* what is the coefficient of $x^2$ in $(1 + x)^{1/2}$? ($\frac{\frac12 \cdot \left(-\frac12\right)}{2} = -\frac18$.)

**8. Error estimate.** When we cut off the series at $T_n$, we have two tools.

- **Lagrange estimate:** if $|f^{(n+1)}| \le M$ between $a$ and $x$, then $|f(x) - T_n(x)| \le \frac{M\,|x - a|^{n+1}}{(n+1)!}$. It works whenever we can bound the derivative.
- **Leibniz estimate:** if the series at the given $x$ is alternating and the absolute values of the terms decrease to $0$, the error is at most the absolute value of the **first omitted term**. This holds for $\sin x$, $\cos x$, $\mathrm{e}^{-x}$ with $x > 0$ and $\ln(1 + x)$ with $0 < x \le 1$ (for $\sin x$, $\cos x$ and $\mathrm{e}^{-x}$ only from the term at which the absolute values start to decrease).

When the series is not alternating and we cannot bound the derivatives, we bound the remainder with a geometric series (Example 3).

:::premisli
For $\ln 2$ we have the series $1 - \frac12 + \frac13 - \dots$. Roughly how many terms do you need for an error below $10^{-4}$? What does this say about how useful this series is in practice?
---
By Leibniz the error is at most the first omitted term $\frac{1}{n+1}$, so $n + 1 > 10\,000$ is certainly enough, that is, about $10\,000$ terms (in fact the error is approximately half of this bound, and about $5000$ terms are already enough). The series converges, but hopelessly slowly, because $x = 1$ is at the edge of the interval of convergence. In practice we choose a point far from the edge (Example 3).
:::

## Rešeni primeri

### Example 1 (easier)

A capacitor discharges through a resistor: $U(t) = U_0\,\mathrm{e}^{-t/\tau}$ with $U_0 = 12\,\mathrm{V}$. From the Maclaurin series of the exponential function calculate the voltage at time $t = 0.2\,\tau$ with the first three terms and estimate the error.

**Podatki:** $U_0 = 12\,\mathrm{V}$, $t = 0.2\,\tau$, we use the first three terms of the series
**Iščemo:** an approximation of $U$ and an upper bound for the error

:::formula
$\mathrm{e}^{x} = 1 + x + \dfrac{x^2}{2!} + \dfrac{x^3}{3!} + \dots$ for every $x$; in an alternating series with decreasing terms the error is at most the first omitted term.
:::

**Rešitev:**

1. We substitute $x = -t/\tau = -0.2$: $\mathrm{e}^{-0.2} = 1 - 0.2 + \frac{0.04}{2} - \frac{0.008}{6} + \dots$
2. The first three terms: $1 - 0.2 + 0.02 = 0.82$.
3. Voltage: $U \approx 12\,\mathrm{V} \cdot 0.82 = 9.84\,\mathrm{V}$.
4. The series is alternating and the terms $1$; $0.2$; $0.02$; $0.00133$ decrease to $0$, so the error of the factor is at most the first omitted term $\frac{0.008}{6} \approx 0.00133$.
5. The error of the voltage is therefore at most $12\,\mathrm{V} \cdot 0.00133 = 0.016\,\mathrm{V}$, and since the omitted term is negative, the approximation is too large.
6. Check with a calculator: $12 \cdot \mathrm{e}^{-0.2} \approx 9.825\,\mathrm{V}$; the difference $0.015\,\mathrm{V}$ is indeed below the bound.
7. Answer: $U \approx 9.84\,\mathrm{V}$, and the approximation is too large by at most $0.016\,\mathrm{V}$.

### Example 2

In the theory of relativity the kinetic energy of a body with mass $m$ and speed $v$ is $E_\mathrm{k} = mc^2\left(\frac{1}{\sqrt{1 - \beta^2}} - 1\right)$ with $\beta = v/c$. Expand $E_\mathrm{k}$ in powers of $\beta^2$ up to the second term, show that the first term is the classical energy $\frac12 mv^2$, and calculate the relative correction at $v = 0.1\,c$.

**Podatki:** $E_\mathrm{k} = mc^2\big((1 - \beta^2)^{-1/2} - 1\big)$, $\beta = v/c$, $v = 0.1\,c$
**Iščemo:** the first two terms of the expansion, the relative correction compared with $\frac12 mv^2$

:::formula
Binomial series: $(1 + x)^\alpha = 1 + \alpha x + \dfrac{\alpha(\alpha - 1)}{2!}x^2 + \dots$ for $|x| < 1$.
:::

**Rešitev:**

1. We substitute $\alpha = -\frac12$ and $x = -\beta^2$; since $\beta < 1$, we have $|x| < 1$ and the expansion holds.
2. Coefficients: $\alpha = -\frac12$, $\frac{\alpha(\alpha - 1)}{2} = \frac{\left(-\frac12\right)\left(-\frac32\right)}{2} = \frac38$.
3. So $(1 - \beta^2)^{-1/2} = 1 + \frac12\beta^2 + \frac38\beta^4 + \dots$
4. We subtract $1$ and multiply by $mc^2$: $E_\mathrm{k} = \frac12 mc^2\beta^2 + \frac38 mc^2\beta^4 + \dots = \frac12 mv^2 + \frac38 \frac{mv^4}{c^2} + \dots$
5. The first term is the classical kinetic energy. The relative correction is the ratio of the second term to the first: $\frac{3/8\,\beta^4}{1/2\,\beta^2} = \frac34\beta^2$.
6. At $\beta = 0.1$: $\frac34 \cdot 0.01 = 0.0075$.
7. Check: exactly, $\frac{1}{\sqrt{0.99}} - 1 \approx 0.0050378$, and the approximation $0.005 + 0.0000375 = 0.0050375$ agrees to six decimal places; the difference $3 \cdot 10^{-7}$ is explained by the next term $\frac{5}{16}\beta^6$.
8. Answer: $E_\mathrm{k} = \frac12 mv^2 + \frac38\frac{mv^4}{c^2} + \dots$; at $v = 0.1\,c$ the relativistic correction is $0.75\,\%$ of the classical energy.

### Example 3 (harder)

(a) Expand $f(x) = \ln\dfrac{1 + x}{1 - x}$ in a Maclaurin series and determine its region of convergence. (b) Use the series to calculate $\ln 2$ with an error of less than $10^{-4}$, and justify the error.

**Podatki:** $f(x) = \ln(1 + x) - \ln(1 - x)$, required error $< 10^{-4}$
**Iščemo:** the series, the region of convergence, the number of terms needed and an approximation of $\ln 2$

:::formula
$\ln(1 + x) = \sum_{n=1}^{\infty} \dfrac{(-1)^{n+1}x^n}{n}$ for $-1 < x \le 1$; geometric series $\sum_{j=0}^{\infty} q^j = \dfrac{1}{1 - q}$ for $|q| < 1$.
:::

**Rešitev:**

1. From the expansion with $x \to -x$: $\ln(1 - x) = -x - \frac{x^2}{2} - \frac{x^3}{3} - \dots$ for $-1 \le x < 1$.
2. We subtract: the even terms cancel and the odd ones double: $f(x) = 2\left(x + \frac{x^3}{3} + \frac{x^5}{5} + \dots\right) = \sum_{k=0}^{\infty} \frac{2x^{2k+1}}{2k+1}$.
3. Both expansions hold at the same time for $|x| < 1$. At $x = \pm1$ the series is $\pm 2\sum \frac{1}{2k+1}$, which diverges (comparison with the harmonic series). The region is $(-1, 1)$.
4. (b) We look for $x$ with $\frac{1 + x}{1 - x} = 2$: $1 + x = 2 - 2x$, so $x = \frac13$, which is far from the edge.
5. The remainder after the terms $k = 0, \dots, m - 1$ is not alternating, so we bound it with a geometric series. Since $2k + 1 \ge 2m + 1$ for $k \ge m$:
$$|R| = \sum_{k=m}^{\infty} \frac{2x^{2k+1}}{2k+1} \le \frac{2x^{2m+1}}{2m+1}\sum_{j=0}^{\infty} x^{2j} = \frac{2x^{2m+1}}{(2m+1)(1 - x^2)}.$$
6. At $x = \frac13$ we have $1 - x^2 = \frac89$. For $m = 3$ the bound is $\frac{2 \cdot 3^{-7}}{7 \cdot 8/9} \approx 1.5 \cdot 10^{-4}$, not good enough; for $m = 4$ it is $\frac{2 \cdot 3^{-9}}{9 \cdot 8/9} = \frac{2}{8 \cdot 19\,683} \approx 1.27 \cdot 10^{-5}$, good enough.
7. We add four terms: $\frac23 \approx 0.6666667$, $\frac{2}{81} \approx 0.0246914$, $\frac{2}{1215} \approx 0.0016461$, $\frac{2}{15\,309} \approx 0.0001306$.
8. Sum: $0.6666667 + 0.0246914 + 0.0016461 + 0.0001306 = 0.6931348$.
9. Since all the omitted terms are positive, the true value is between $0.6931348$ and $0.6931348 + 0.0000127$. Check: $\ln 2 \approx 0.6931472$.
10. Answer: $f(x) = 2\sum_{k=0}^{\infty} \frac{x^{2k+1}}{2k+1}$ on $(-1, 1)$; four terms at $x = \frac13$ give $\ln 2 \approx 0.69313$ with an error below $1.3 \cdot 10^{-5}$. The series from part 6 of the Explanation would need almost $40\,000$ terms for the same accuracy.

### Example 4: your turn

Calculate $\displaystyle\lim_{x \to 0} \frac{\sin x - x\cos x}{x^3}$ with the series for the sine and cosine.

**Podatki:** numerator $\sin x - x\cos x$, denominator $x^3$, $x \to 0$
**Iščemo:** the limit

:::formula
$\sin x = x - \dfrac{x^3}{6} + \dots$, $\quad \cos x = 1 - \dfrac{x^2}{2} + \dots$
:::

**Rešitev:**

1. $x\cos x = x - \frac{x^3}{2} + \frac{x^5}{24} - \dots$
2. Numerator: $\sin x - x\cos x = \left(x - \frac{x^3}{6}\right) - \left(x - \frac{x^3}{2}\right) + (\text{terms in } x^5 \text{ and higher})$.
3. Finish it yourself: simplify the numerator, divide by $x^3$ and let $x \to 0$.

:::premisli
What is the limit?
---
The numerator is $\left(-\frac16 + \frac12\right)x^3 + \dots = \frac13 x^3 + \dots$, and after dividing by $x^3$ we are left with $\frac13$ plus terms that tend to $0$ together with $x$. The limit is $\frac13$. With L'Hôpital's rule you would have to differentiate three times.
:::

## Pogoste napake

- **“The series converges, so it equals the function.”** Convergence of the series and equality with the function are two different things. For $\mathrm{e}^{-1/x^2}$ the Maclaurin series converges everywhere to $0$, but the function is not $0$. You prove equality with $R_n \to 0$, or by uniqueness when you build the series from known expansions.
- **An expansion used outside the region of convergence.** $\ln 3 = \ln(1 + 2)$ is not $2 - \frac42 + \frac83 - \dots$: the terms $\frac{2^n}{n}$ grow and the series diverges, although $\ln 3$ exists. For $\ln(1 + x)$ and the binomial series (when $\alpha$ is not $0$ or a natural number) $R = 1$; rewrite the problem (e.g. $\ln 3 = \ln\frac{1 + 1/2}{1 - 1/2}$).
- **Forgotten factorial when reading off derivatives.** From the coefficient $c_n$ the derivative is $f^{(n)}(a) = n!\,c_n$, not $c_n$. For $\mathrm{e}^{-x^2}$ the coefficient of $x^6$ is $-\frac16$, but the sixth derivative is $-120$.
- **Wrong substitution.** For $\mathrm{e}^{-x^2}$ you substitute $u = -x^2$ into **every** term: $\frac{u^2}{2!} = \frac{x^4}{2}$, not $\frac{-x^4}{2}$ and not $\frac{x^2}{2}$. The sign is $(-1)^n$, the power $x^{2n}$.
- **The Leibniz estimate where it does not hold.** The error “first omitted term” holds only for an alternating series with decreasing terms. For $\mathrm{e}^{x}$ with $x > 0$ or for the series from Example 3 all the terms are positive and the true error is larger than the first omitted term; use the Lagrange estimate or a comparison with a geometric series.

## Povzetek

- The Taylor series $\sum \frac{f^{(n)}(a)}{n!}(x - a)^n$ equals $f(x)$ if and only if $R_n(x) \to 0$; it is sufficient that $|f^{(n)}| \le M$ for all $n$ (because $\frac{r^n}{n!} \to 0$).
- For all $x \in \mathbb{R}$: $\mathrm{e}^x = \sum \frac{x^n}{n!}$, $\sin x = \sum \frac{(-1)^k x^{2k+1}}{(2k+1)!}$, $\cos x = \sum \frac{(-1)^k x^{2k}}{(2k)!}$.
- $\ln(1 + x) = \sum_{n \ge 1} \frac{(-1)^{n+1}x^n}{n}$ on $(-1, 1]$; binomial series $(1 + x)^\alpha = \sum \binom{\alpha}{n}x^n$ for $|x| < 1$.
- Uniqueness: every power series that represents $f$ is its Taylor series; we get new expansions by substitution, differentiation and integration; $f^{(n)}(a) = n!\,c_n$.
- Error: Lagrange $\frac{M|x - a|^{n+1}}{(n+1)!}$; for an alternating series with decreasing terms, the first omitted term; otherwise comparison with a geometric series.
- The series converges quickly far from the edge of the interval of convergence, and slowly near the edge.

## Za izpit

You need to be able to state:

- the definition of the Taylor and Maclaurin series, and Taylor's formula with the Lagrange remainder;
- the theorem “the series equals $f$ if and only if $R_n \to 0$” and the sufficient condition with bounded derivatives, with a proof (including $\frac{r^n}{n!} \to 0$);
- the expansions of $\mathrm{e}^x$, $\sin x$, $\cos x$, $\ln(1 + x)$, $(1 + x)^\alpha$ with their regions of convergence, and the derivation for $\ln(1 + x)$;
- the theorem on the uniqueness of a power series expansion with a proof, and the counterexample $\mathrm{e}^{-1/x^2}$;
- both error estimates (Lagrange and Leibniz) with their conditions.

### Task 1

Let $g(x) = \dfrac{\ln(1 + x)}{x}$ for $x \ne 0$ and $g(0) = 1$. (a) Expand $g$ in a Maclaurin series and determine the radius of convergence. (b) Calculate $g^{(6)}(0)$. (c) Calculate $\displaystyle\int_0^{1/2} g(x)\,\mathrm{d}x$ with an error of less than $10^{-4}$, and justify the error.

**Rešitev:**

1. (a) For $0 < |x| < 1$ we divide the series for $\ln(1 + x)$ by $x$: $g(x) = 1 - \frac{x}{2} + \frac{x^2}{3} - \dots = \sum_{n=0}^{\infty} \frac{(-1)^n x^n}{n+1}$. At $x = 0$ the sum is $1 = g(0)$, so the expansion holds on the whole of $(-1, 1)$.
2. Radius: $\left|\frac{c_n}{c_{n+1}}\right| = \frac{n+2}{n+1} \to 1$, so $R = 1$.
3. (b) By uniqueness $g^{(6)}(0) = 6!\,c_6 = 720 \cdot \frac17 = \frac{720}{7} \approx 102.86$ (sign $(-1)^6 = 1$).
4. (c) The interval $[0, \frac12]$ lies inside $(-1, 1)$, so we may integrate term by term: $\int_0^{1/2} g = \sum_{n=0}^{\infty} \frac{(-1)^n (1/2)^{n+1}}{(n+1)^2} = \sum_{k=1}^{\infty} \frac{(-1)^{k+1}}{k^2\,2^k}$.
5. The series is alternating and the absolute values $b_k = \frac{1}{k^2 2^k}$ decrease to $0$, so the error is at most the first omitted term.
6. $b_7 = \frac{1}{49 \cdot 128} \approx 1.59 \cdot 10^{-4}$ is still too large, $b_8 = \frac{1}{64 \cdot 256} \approx 6.1 \cdot 10^{-5} < 10^{-4}$. We add the terms $k = 1, \dots, 7$.
7. Terms: $0.5$; $-0.0625$; $0.0138889$; $-0.0039063$; $0.00125$; $-0.000434$; $0.0001594$.
8. Sum: $0.5 - 0.0625 + 0.0138889 - 0.0039063 + 0.00125 - 0.000434 + 0.0001594 = 0.448458$.
9. Answer: $g(x) = \sum_{n \ge 0} \frac{(-1)^n x^n}{n+1}$, $R = 1$; $g^{(6)}(0) = \frac{720}{7}$; the integral is approximately $0.44846$ with an error below $6.1 \cdot 10^{-5}$ (true value $0.448414$).

Note on (b): the mistake “$g^{(6)}(0) = -\frac{720}{7}$” arises if you mix up the index: the coefficient of $x^6$ is $\frac{(-1)^6}{7}$, not $\frac{(-1)^7}{7}$.

### Task 2

State precisely Taylor's formula with the Lagrange remainder. Prove that the Maclaurin series of the function $\mathrm{e}^x$ converges to $\mathrm{e}^x$ for every real $x$. How many terms do you need to calculate $\mathrm{e}$ with an error below $10^{-6}$?

**Rešitev:**

1. Theorem: let $f$ have derivatives up to order $n + 1$ on an interval containing $a$ and $x$. Then $f(x) = T_n(x) + R_n(x)$ with $R_n(x) = \frac{f^{(n+1)}(\xi)}{(n+1)!}(x - a)^{n+1}$ for some $\xi$ between $a$ and $x$.
2. For $f = \exp$, $a = 0$ and a chosen $x$ we have $f^{(n+1)}(\xi) = \mathrm{e}^\xi \le \mathrm{e}^{|x|}$, because $|\xi| \le |x|$.
3. So $|R_n(x)| \le \mathrm{e}^{|x|}\,\frac{|x|^{n+1}}{(n+1)!}$.
4. For $r = |x|$ and $n \ge N > 2r$ we have $\frac{r^{n+1}}{(n+1)!} \le \frac12 \cdot \frac{r^n}{n!}$, so $\frac{r^{N+j}}{(N+j)!} \le 2^{-j}\frac{r^N}{N!} \to 0$ as $j \to \infty$.
5. So $R_n(x) \to 0$, and by the theorem from part 2 of the Explanation the series converges to $\mathrm{e}^x$.
6. At $x = 1$ we have $|R_n(1)| \le \frac{\mathrm{e}}{(n+1)!} < \frac{3}{(n+1)!}$. We require $(n+1)! > 3\,000\,000$.
7. $9! = 362\,880$ is not enough, $10! = 3\,628\,800$ is enough, so $n + 1 = 10$ and $n = 9$.
8. Answer: we add the terms from $\frac{1}{0!}$ to $\frac{1}{9!}$ (ten terms); the sum $2.7182815$ differs from $\mathrm{e} \approx 2.7182818$ by $3 \cdot 10^{-7}$.

### Task 3

Justify whether the following are true: (a) If $f$ has derivatives of all orders on $\mathbb{R}$, then on some neighbourhood of the point $0$ it equals its Maclaurin series. (b) If the power series $\sum c_n x^n$ converges to $f(x)$ on $(-1, 1)$, then $c_n = \frac{f^{(n)}(0)}{n!}$.

**Rešitev:**

1. (a) Not true. Counterexample: $f(x) = \mathrm{e}^{-1/x^2}$ for $x \ne 0$ and $f(0) = 0$.
2. For $x \ne 0$, by induction every derivative has the form $f^{(n)}(x) = P_n\!\left(\frac1x\right)\mathrm{e}^{-1/x^2}$, where $P_n$ is a polynomial: the derivative of a product of a polynomial in $\frac1x$ and $\mathrm{e}^{-1/x^2}$ is again such a product.
3. With $u = \frac1x$ we have $\lim_{x \to 0} \left(\frac1x\right)^k \mathrm{e}^{-1/x^2} = \lim_{|u| \to \infty} u^k \mathrm{e}^{-u^2} = 0$ for every $k$, because the exponential dominates the power.
4. At $0$, by definition: $f'(0) = \lim_{h \to 0} \frac{f(h) - 0}{h} = \lim \frac1h \mathrm{e}^{-1/h^2} = 0$; in the same way, by induction, $f^{(n+1)}(0) = \lim \frac{f^{(n)}(h)}{h} = 0$.
5. All the coefficients of the Maclaurin series are $0$, so the series equals $0$, but the function is positive for every $x \ne 0$. They do not agree on any neighbourhood of $0$.
6. (b) True: this is the uniqueness theorem. Inside the interval of convergence we may differentiate the series term by term $n$ times; at $x = 0$ only $n!\,c_n$ remains, so $f^{(n)}(0) = n!\,c_n$.
7. Answer: (a) is not true, derivatives of all orders are not enough and the condition $R_n \to 0$ is needed; (b) is true.

## Drugače: Na sliki

Draw the graph of $y = \sin x$ and next to it the Taylor polynomials $T_1 = x$, $T_3 = x - \frac{x^3}{6}$ and $T_5$. If by “follows” we mean an error below $0.05$, the line $T_1$ follows the sine up to $|x| \approx 0.7$, $T_3$ up to $|x| \approx 1.45$ (then it falls towards $-\infty$), and $T_5$ up to $|x| \approx 2.2$. Each further polynomial “hugs” the sine over a longer stretch, because the series converges for every $x$.

For $\ln(1 + x)$ the picture is different: the polynomials hug the function only on $(-1, 1]$. Outside this interval they move further and further away with each new term and oscillate more and more wildly.

Regions of convergence on the number line (thick line: converges, dashed line: diverges; a filled circle is an included endpoint, an empty one is excluded or, on the third axis, depends on $\alpha$):

:::risba skica
opis: Three number lines with the points −1 and 1 marked. The first, for eˣ, sin x and cos x: a thick line along the whole axis, the series converges for all x. The second, for ln(1 + x): a thick line only between −1 and 1, an empty circle at −1 (endpoint not included), a filled circle at 1 (endpoint included); outside this the series diverges. The third, for (1 + x) to the power α, where α is not 0 or a natural number: a thick line between −1 and 1, an empty circle at both ends, because convergence at the endpoints depends on α.
območje: 0; 0 .. 320; 200
napis: 10; 184 | e^x, sin x, cos x: all x | desno
črta: 20; 160 -> 300; 160 | debelo modra
črta: 120; 155 -> 120; 165
črta: 200; 155 -> 200; 165
napis: 120; 160 | −1 | pod
napis: 200; 160 | 1 | pod
napis: 10; 118 | ln(1 + x) | desno
črta: 20; 94 -> 300; 94 | črtkano siva
črta: 120; 94 -> 200; 94 | debelo modra
krog: 120; 94 | 4,5 | ozadje
točka: 200; 94 | | | modra
napis: 120; 94 | −1 | pod
napis: 200; 94 | 1 | pod
napis: 10; 52 | (1 + x)^α, α ≠ 0, 1, 2, …; endpoints depend on α | desno
črta: 20; 28 -> 300; 28 | črtkano siva
črta: 120; 28 -> 200; 28 | debelo modra
krog: 120; 28 | 4,5 | ozadje
krog: 200; 28 | 4,5 | ozadje
napis: 120; 28 | −1 | pod
napis: 200; 28 | 1 | pod
:::

At the endpoints the binomial series depends on $\alpha$: for $\alpha > 0$ it converges at both endpoints.

## Drugače: Uporaba v stroki

**Small-signal model of a diode.** From $I = I_0\,\mathrm{e}^{\Delta U/U_T}$ we get $I \approx I_0\left(1 + \frac{\Delta U}{U_T}\right)$: for small $\Delta U$ the diode behaves like a resistor $r_\mathrm{d} = \frac{U_T}{I_0}$, about $26\,\Omega$ at $I_0 = 1\,\mathrm{mA}$. The next term $\frac12\left(\frac{\Delta U}{U_T}\right)^2$ tells us how much the diode **distorts** a sinusoidal signal: the square of a sine contains twice the frequency. This is why engineers limit the input voltage of amplifiers to a few millivolts.

**How a calculator computes $\mathrm{e}^x$.** Libraries do not add up the series for large $x$. First they write $x = k\ln 2 + r$ with $|r| \le \frac{\ln 2}{2} \approx 0.35$, then $\mathrm{e}^x = 2^k\,\mathrm{e}^r$. Since $r$ is small, a polynomial of degree about $12$ is enough for double precision ($10^{-16}$). Similarly, the function `log1p(x)` in programming languages computes $\ln(1 + x)$ for small $x$ using the series, because at $x = 10^{-12}$ the very sum $1 + x$ would lose most of the reliable digits of $x$ in the computer.

**Physical chemistry and energy engineering.** When charging a capacitor, $U = U_0\left(1 - \mathrm{e}^{-t/\tau}\right)$, for $t \ll \tau$ the expansion gives $U \approx U_0\,\frac{t}{\tau}$: at the start the voltage rises linearly, as when charging with a constant current. In the Arrhenius equation for the rate constant $k = A\,\mathrm{e}^{-E_\mathrm{a}/(RT)}$ the expansion $\frac{1}{T + \Delta T} \approx \frac1T - \frac{\Delta T}{T^2}$ shows that for a small rise in temperature $k$ increases by a factor of $\mathrm{e}^{E_\mathrm{a}\Delta T/(RT^2)}$. The binomial series gives relativistic corrections (Example 2) and the approximation $\sqrt{1 + x} \approx 1 + \frac{x}{2}$, which we use in every estimate of a “small correction”.

## Drugače: Bolj natančno

**The binomial series really converges to $(1 + x)^\alpha$.** Let $S(x) = \sum_{n=0}^{\infty} \binom{\alpha}{n}x^n$ for $|x| < 1$. From $(n + 1)\binom{\alpha}{n+1} = (\alpha - n)\binom{\alpha}{n}$, by differentiating term by term, we get $(1 + x)S'(x) = \alpha S(x)$. For $h(x) = S(x)(1 + x)^{-\alpha}$ we therefore have $h'(x) = (1 + x)^{-\alpha - 1}\big((1 + x)S' - \alpha S\big) = 0$, so $h$ is constant, $h(0) = S(0) = 1$, and $S(x) = (1 + x)^\alpha$. We do not need the remainder at all.

**Analytic functions.** A function is **analytic** at $a$ if it equals its Taylor series on some neighbourhood of $a$. Polynomials, $\mathrm{e}^x$, $\sin x$, $\cos x$, $\ln x$ (for $x > 0$) and rational functions away from the zeros of the denominator are analytic. The function $\mathrm{e}^{-1/x^2}$ is smooth, but it is not analytic at $0$.

**Why $\frac{1}{1 + x^2}$ has radius $1$.** The function is well behaved on the whole real axis, yet its series $1 - x^2 + x^4 - \dots$ converges only for $|x| < 1$. The reason lies in the complex plane: the denominator is $0$ at $x = \pm\mathrm{i}$, which are at a distance of $1$ from $0$. In complex analysis the radius of convergence is the distance from the centre to the nearest point where the function is not analytic. The same explains $R = 1$ for $\ln(1 + x)$ (the point $-1$).

**The remainder in integral form.** By repeated integration by parts, from $f(x) = f(a) + \int_a^x f'(t)\,\mathrm{d}t$ we get

$$R_n(x) = \frac{1}{n!}\int_a^x (x - t)^n f^{(n+1)}(t)\,\mathrm{d}t.$$

This form does not need the unknown point $\xi$, and from it the mean value theorem gives the Lagrange form.

## Preveri se

? Which series is the Maclaurin series of the function $\mathrm{e}^{-x^2}$?
+ $1 - x^2 + \dfrac{x^4}{2!} - \dfrac{x^6}{3!} + \dots$
- $1 - \dfrac{x^2}{2!} + \dfrac{x^4}{4!} - \dots$
~ This is the series for $\cos x$: its denominators are $(2k)!$, while for $\mathrm{e}^{-x^2}$ they are $k!$, because you substitute $u = -x^2$ into $\frac{u^k}{k!}$.
- $1 - x^2 + x^4 - x^6 + \dots$
~ This is the geometric series for $\frac{1}{1 + x^2}$; the factorials from the series for $\mathrm{e}^u$ are missing.
> We substitute $u = -x^2$ into $\mathrm{e}^u = \sum \frac{u^k}{k!}$: the term is $\frac{(-1)^k x^{2k}}{k!}$. By uniqueness this is the correct Maclaurin series.

? Estimate the error of the approximation $\sqrt{1.02} \approx 1.01$.
+ about $5 \cdot 10^{-5}$
- about $1 \cdot 10^{-2}$
~ This is the size of the term $\frac{x}{2}$, which we have already taken into account; the error is the first omitted term $\frac{x^2}{8}$.
- about $2 \cdot 10^{-4}$
~ This is $x^2/2$, as in the series for $\mathrm{e}^x$; the binomial coefficient of $x^2$ for $\alpha = \frac12$ is $-\frac18$.
> $\sqrt{1 + x} = 1 + \frac{x}{2} - \frac{x^2}{8} + \dots$; at $x = 0.02$ the omitted term is $\frac{0.0004}{8} = 5 \cdot 10^{-5}$. Indeed, $\sqrt{1.02} \approx 1.009950$.

? Why does the series $2 - \frac{2^2}{2} + \frac{2^3}{3} - \dots$ not give $\ln 3$, although it is the series for $\ln(1 + x)$ at $x = 2$?
- Because the series is alternating and therefore converges to a different value.
~ An alternating series converges only if its terms tend to $0$; here the terms $\frac{2^n}{n}$ grow.
+ Because $x = 2$ is outside the interval of convergence $(-1, 1]$ and the series diverges.
- Because $\ln 3$ cannot be written with any series.
~ It can: $\ln 3 = \ln\frac{1 + 1/2}{1 - 1/2} = 2\left(\frac12 + \frac{1}{24} + \dots\right)$, as in Example 3.
> The expansion holds only for $-1 < x \le 1$. At $x = 2$ the terms $\frac{2^n}{n}$ do not tend to $0$, so by the necessary condition the series diverges. The existence of the function value does not guarantee that the series converges.

? The Taylor series of a function about $0$ is $1 + 2x + 2x^2 + \frac43 x^3 + \dots = \sum \frac{(2x)^n}{n!}$. Which function is it?
- $(1 + x)^2$
~ $(1 + x)^2 = 1 + 2x + x^2$ is a polynomial, and its coefficient of $x^2$ is $1$, not $2$.
+ $\mathrm{e}^{2x}$
- $\dfrac{1}{1 - 2x}$
~ This function has the series $\sum (2x)^n$ without factorials: $1 + 2x + 4x^2 + \dots$
> $\sum \frac{u^n}{n!} = \mathrm{e}^u$ with $u = 2x$. By uniqueness this is the only function with this series (on the region of convergence, which is the whole real axis).

? What is $f^{(6)}(0)$ for $f(x) = \sin(x^2)$?
- $-\dfrac16$
~ This is the coefficient of $x^6$; the derivative is $6!$ times larger: $f^{(6)}(0) = 6!\,c_6$.
- $0$
~ $\sin(x^2)$ is an even function, so it is the odd derivatives that are zero; the sixth derivative is of even order.
+ $-120$
> $\sin(x^2) = x^2 - \frac{x^6}{6} + \dots$, so $c_6 = -\frac16$ and $f^{(6)}(0) = 720 \cdot \left(-\frac16\right) = -120$.

:::simboli
f | function that we expand | | |
T | Taylor series of the function | | |
T_n | Taylor polynomial of degree $n$ | | | partial sum of the Taylor series
R_n | remainder in Taylor's formula | R_n = f - T_n | | the series equals $f$ when $R_n \to 0$
a | centre of the expansion | | | for $a = 0$ a Maclaurin series
x | variable | | |
n, k, j | summation indices | | |
N | index from which the terms are halved | | |
\xi | intermediate point between $a$ and $x$ | | |
t | variable of integration (time in Example 1) | | |
M | bound for the absolute values of the derivatives | | |
r | distance $\lvert x - a \rvert$ | | |
c_n | coefficient of the power series | c_n = \frac{f^{(n)}(a)}{n!} | |
\alpha | exponent of the binomial series | | | a real number
q | common ratio of the geometric series | | |
R | radius of convergence; also the remainder in Example 3 | | |
S | sum of the binomial series | | |
h | auxiliary function $S(x)(1 + x)^{-\alpha}$ | | |
g | the function $\ln(1 + x)/x$ | | |
U | voltage across the capacitor | U = U_0\,\mathrm{e}^{-t/\tau} | V
U_0 | initial voltage | | V
\tau | time constant | | s
U_T | thermal voltage | | V | at room temperature $25.85\,\mathrm{mV}$
I | current through the diode | I = I_\mathrm{S}\,\mathrm{e}^{U/U_T} | A
I_0 | current at the operating point | | A
I_\mathrm{S} | reverse saturation current | | A
\Delta U | change in voltage | | V
E_\mathrm{k} | kinetic energy | | J
m | mass of the body (in Example 3 the number of terms used) | | kg | without a unit in Example 3
v | speed | | m/s
c | speed of light | | m/s
\beta | ratio of the speeds | \beta = \frac{v}{c} | –
:::
