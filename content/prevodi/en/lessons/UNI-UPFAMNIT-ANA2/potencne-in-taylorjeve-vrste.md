---
izvirnik: 7873ae47bb0a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

For centuries astronomers and sailors needed tables of sines. Without them there was no predicting the positions of the stars and no determining the position of a ship on the open sea. Every value was laboriously calculated with geometry, by halving angles and with roots.

In medieval India the school of the mathematician Madhava of Kerala discovered a shortcut: sine, cosine and arctangent can be written as “infinite polynomials”, sums of powers of the variable. Later, in Europe, Newton used series to calculate areas and roots. At the beginning of the 18th century Brook Taylor published a general recipe for obtaining such a series from the derivatives of a function.

The idea is still there in every hospital today. An infusion pump or a drug dosing program calculates the concentration $c_0 e^{-kt}$. But a processor can only add and multiply. So it replaces the exponential function with a polynomial that is close enough. How many terms are enough, and where such a polynomial works at all, is what this lesson tells you.

## Razlaga

**Steps towards $e$.** Let us add $1 + 1 + \frac{1}{2!} + \frac{1}{3!} + \dots$ and watch the partial sums $T_n(1)$:

| $n$ | $T_n(1)$ | $n$ | $T_n(1)$ |
|---|---|---|---|
| $0$ | $1$ | $4$ | $2.7083$ |
| $1$ | $2$ | $5$ | $2.7167$ |
| $2$ | $2.5$ | $6$ | $2.7181$ |
| $3$ | $2.6667$ | $7$ | $2.7183$ |

Each step adds a smaller stair. At $n = 7$ we already have four decimal places of the number $e \approx 2.71828$. On a graph imagine the curve $y = e^{x}$ and next to it the polynomials $T_0 = 1$, $T_1 = 1 + x$, $T_2 = 1 + x + \frac{x^{2}}{2}$, … They all touch the curve at the point $x = 0$. Each one follows it over a wider band than the one before, until it comes away.

:::premisli
Would the partial sums $\sum \frac{10^{n}}{n!}$ also reach $e^{10}$? Which term is the largest?
---
Yes, but more slowly. The term $\frac{10^{n}}{n!}$ grows as long as $\frac{10}{n} \ge 1$, and then decreases. The largest are the terms at $n = 9$ and $n = 10$, both approximately $2756$. After that $n!$ takes over and the sum converges, because the series for $e^{x}$ has radius of convergence $\infty$.
:::

**The number line of convergence.** With other series things are not so nice. The geometric series $1 + x + x^{2} + \dots$ has the sum $\frac{1}{1-x}$, but only for $|x| < 1$. For every series of powers around a centre $a$ there is a number $R$ between $0$ and $\infty$ for which the picture on the line is as follows:

| where on the line | series |
|---|---|
| to the left of $a-R$ | diverges |
| the point $a-R$ | check separately |
| between $a-R$ and $a+R$ | converges absolutely |
| the point $a+R$ | check separately |
| to the right of $a+R$ | diverges |

The number $R$ is the **radius of convergence**. The name “radius” is no coincidence: if instead of $x$ we substitute a complex $z$, the series converges on the disc $|z - a| < R$ in the complex plane and diverges outside it. The real interval is just the intersection of this disc with the real axis.

:::premisli
The series $\sum a_n x^{n}$ converges at $x = -4$. What can you say about convergence at $x = 3$ and at $x = 5$?
---
Because it converges at $-4$, we have $R \ge 4$. So at $x = 3$ it converges absolutely, since $|3| < 4$. At $x = 5$ we do not know: it may be that $R = 4$ (divergence) or that $R$ is larger (convergence).
:::

**Now the symbols.** A **power series** with centre $a$ is $\sum_{n=0}^{\infty} a_n (x-a)^{n}$. We get the radius of convergence with the Cauchy–Hadamard formula

$$\frac{1}{R} = \limsup_{n\to\infty} \sqrt[n]{|a_n|},$$

or, when the limit exists, with the ratio $R = \lim\limits_{n\to\infty} \left|\dfrac{a_n}{a_{n+1}}\right|$. On every closed interval $[a - r, a + r]$ with $r < R$ the series converges uniformly. So it may be differentiated and integrated term by term, and the new series has the same radius.

From this it follows that the sum $f(x) = \sum a_n (x-a)^{n}$ is infinitely differentiable and that $f^{(n)}(a) = n!\,a_n$. Conversely: to a function $f$ we assign its **Taylor series**

$$\sum_{n=0}^{\infty} \frac{f^{(n)}(a)}{n!}(x-a)^{n}.$$

For $a = 0$ it is also called the Maclaurin series. Its partial sum $T_n$ is the Taylor polynomial. If $f$ is $(n+1)$ times differentiable between $a$ and $x$, the error is described by the Lagrange remainder (a consequence of the mean value theorem):

$$f(x) - T_n(x) = \frac{f^{(n+1)}(\xi)}{(n+1)!}(x-a)^{n+1}$$

for some $\xi$ between $a$ and $x$. The function is equal to the sum of its Taylor series exactly where the remainder tends to $0$.

**Series of elementary functions** (centre $0$):

| function | series | $R$ |
|---|---|---|
| $e^{x}$ | $\sum \frac{x^{n}}{n!}$ | $\infty$ |
| $\sin x$ | $\sum (-1)^{n}\frac{x^{2n+1}}{(2n+1)!}$ | $\infty$ |
| $\cos x$ | $\sum (-1)^{n}\frac{x^{2n}}{(2n)!}$ | $\infty$ |
| $\frac{1}{1-x}$ | $\sum x^{n}$ | $1$ |
| $\ln(1+x)$ | $\sum_{n\ge1} (-1)^{n+1}\frac{x^{n}}{n}$ | $1$ |
| $(1+x)^{\alpha}$ | $\sum \binom{\alpha}{n} x^{n}$ | $1$ (if $\alpha \notin \mathbb{N}_0$) |

**Elementary complex functions.** Because the series for $e^{x}$, $\sin x$ and $\cos x$ converge on the whole of $\mathbb{C}$, we use them to define $e^{z}$, $\sin z$ and $\cos z$ for every complex $z$. When we substitute $iz$ into the series for $e^{z}$ and separate the even and odd terms, we get Euler's formula $e^{iz} = \cos z + i\sin z$. The next lesson deals with it in more detail.

## Rešeni primeri

### Example 1 (easier): interval of convergence

Determine the radius of convergence and the interval of convergence of the series $\displaystyle\sum_{n=1}^{\infty} \frac{x^{n}}{n\,3^{n}}$.

**Podatki:** $a_n = \dfrac{1}{n\,3^{n}}$, centre $a = 0$
**Iščemo:** $R$ and the set of $x$ where the series converges

:::formula
$R = \lim\limits_{n\to\infty}\left|\dfrac{a_n}{a_{n+1}}\right|$, check the endpoints separately
:::

**Rešitev:**

1. Ratio: $\dfrac{a_n}{a_{n+1}} = \dfrac{(n+1)\,3^{n+1}}{n\,3^{n}} = 3\cdot\dfrac{n+1}{n} \to 3$, so $R = 3$.
2. For $|x| < 3$ the series converges absolutely, for $|x| > 3$ it diverges.
3. At $x = 3$ we get $\sum \frac{1}{n}$, the harmonic series, which diverges.
4. At $x = -3$ we get $\sum \frac{(-1)^{n}}{n}$, which converges by Leibniz's test (conditionally).
5. Answer: $R = 3$, the series converges exactly on $[-3, 3)$.

### Example 2: a smooth function with a small radius

Write down the Maclaurin series of the function $f(x) = \dfrac{1}{1+x^{2}}$, determine its radius and obtain from it the series for $\arctan x$. Why is the radius finite, although $f$ is smooth on the whole real axis?

**Podatki:** $f(x) = \dfrac{1}{1+x^{2}}$; $\dfrac{1}{1-q} = \sum q^{n}$ for $|q| < 1$; $(\arctan x)' = f(x)$, $\arctan 0 = 0$
**Iščemo:** the series for $f$, the radius $R$, the series for $\arctan x$, the reason for the finite $R$

:::formula
$\dfrac{1}{1-q} = \sum\limits_{n=0}^{\infty} q^{n}$ for $|q|<1$; term-by-term integration preserves $R$
:::

**Rešitev:**

1. We substitute $q = -x^{2}$: $f(x) = \sum_{n=0}^{\infty} (-1)^{n} x^{2n} = 1 - x^{2} + x^{4} - \dots$. There was no need to differentiate, because the expansion is unique.
2. The condition $|q| < 1$ means $x^{2} < 1$, so $R = 1$.
3. We integrate term by term from $0$ to $x$: $\arctan x = \sum_{n=0}^{\infty} (-1)^{n}\dfrac{x^{2n+1}}{2n+1}$, also with $R = 1$.
4. The reason for $R = 1$ lies in the complex plane: $1 + z^{2} = 0$ at $z = \pm i$. There $f$ has poles, which are at a distance of $1$ from the centre. The disc of convergence cannot extend beyond a pole.
5. Answer: $f(x) = \sum (-1)^{n} x^{2n}$ and $\arctan x = \sum (-1)^{n}\frac{x^{2n+1}}{2n+1}$, both with $R = 1$; the radius is limited by the complex points $\pm i$.

### Example 3 (harder): the concentration of a drug

After a rapid injection the concentration of a drug in the blood is $c(t) = c_0 e^{-kt}$, where $c_0 = 80\,\mathrm{mg/L}$ and $k = 0.2\,\mathrm{h^{-1}}$. A program estimates $c$ after $t = 0.5\,\mathrm{h}$ with a Taylor polynomial for $e^{-x}$. What is the estimate with a polynomial of degree $1$ and of degree $2$? Which degree guarantees an error below $0.1\,\mathrm{mg/L}$?

**Podatki:** $c_0 = 80\,\mathrm{mg/L}$, $k = 0.2\,\mathrm{h^{-1}}$, $t = 0.5\,\mathrm{h}$, permitted error $0.1\,\mathrm{mg/L}$
**Iščemo:** the estimates $c_1$ and $c_2$, and the smallest sufficient degree

:::formula
$e^{-x} = 1 - x + \dfrac{x^{2}}{2} - \dfrac{x^{3}}{6} + \dots$; for an alternating series with decreasing terms the error is less than the first omitted term.
:::

**Rešitev:**

1. Exponent: $x = kt = 0.2 \cdot 0.5 = 0.1$ (no units, because the h cancels).
2. Degree $1$: $c_1 = 80 \cdot (1 - 0.1) = 72$ mg/L.
3. Degree $2$: $c_2 = 80 \cdot (1 - 0.1 + 0.005) = 72.4$ mg/L.
4. The error for degree $1$ is less than $80 \cdot 0.005 = 0.4$ mg/L. This bound is above $0.1$, so degree $1$ is not guaranteed to be enough.
5. The error for degree $2$ is less than $80 \cdot \frac{0.001}{6} \approx 0.0133$ mg/L, which is below $0.1$.
6. Answer: the estimates are $72$ and $72.4\,\mathrm{mg/L}$ respectively; a polynomial of degree $2$ is enough (the exact value is $72.387\,\mathrm{mg/L}$).

### Example 4: your turn

A physiotherapist measures how high a patient raises an outstretched arm after shoulder surgery. The arm is $L = 0.6\,\mathrm{m}$ long and rises from the horizontal position by an angle $\varphi = 0.3$ rad. The palm rises by $h = L\sin\varphi$. Estimate $h$ with two terms of the series for sine and estimate the error.

**Podatki:** $L = 0.6\,\mathrm{m}$, $\varphi = 0.3$ rad
**Iščemo:** an approximation for $h$ and an error bound

:::formula
$\sin\varphi \approx \varphi - \dfrac{\varphi^{3}}{6}$, error less than $\dfrac{\varphi^{5}}{120}$
:::

**Rešitev:**

1. $\varphi^{3} = 0.027$, so $\frac{\varphi^{3}}{6} = 0.0045$.
2. $\sin 0.3 \approx 0.3 - 0.0045 = 0.2955$.
3. Now calculate $h$ and the error bound for $h$, then check:

:::premisli
What is $h$, and how large can the error be?
---
$h \approx 0.6 \cdot 0.2955 \approx 0.1773\,\mathrm{m}$, so approximately $17.7\,\mathrm{cm}$. The error is less than $0.6 \cdot \frac{0.3^{5}}{120} \approx 0.000012\,\mathrm{m}$, which is less than two hundredths of a millimetre.
:::

## Pogoste napake

- **Forgetting $n!$.** The coefficient of the Taylor series is $\frac{f^{(n)}(a)}{n!}$, not $f^{(n)}(a)$. Anyone who writes $\sum 2^{n}x^{n}$ for $e^{2x}$ gets a series with radius $\frac12$ instead of $\infty$. A check: differentiate your series $n$ times at the centre; it must give $f^{(n)}(a)$.
- **Endpoints “by feel”.** The formula for $R$ tells you nothing about the points $a \pm R$. In Example 1 one endpoint is in the interval, the other is not. Always check the endpoints separately.
- **Every smooth function is equal to its Taylor series.** Not true. For $f(x) = e^{-1/x^{2}}$, $f(0) = 0$, all the derivatives at $0$ are equal to $0$, so the Taylor series is zero, but the function is not. You prove equality only when you show that the remainder tends to $0$.
- **The radius from the real graph.** The function $\frac{1}{1+x^{2}}$ has no trouble on $\mathbb{R}$, but $R = 1$. The radius is the distance to the nearest “bad” point in the complex plane, not just on the real axis.
- **The polynomial far from the centre.** The approximation $c \approx c_0(1 - kt)$ is good for small $kt$. At $kt = 2$ it would give a negative concentration $-c_0$, which is nonsense.

## Povzetek

- A power series $\sum a_n (x-a)^{n}$ converges absolutely for $|x - a| < R$ and diverges for $|x - a| > R$; we check the endpoints separately. In $\mathbb{C}$ the region of convergence is a disc.
- $\frac{1}{R} = \limsup \sqrt[n]{|a_n|}$ or $R = \lim |a_n / a_{n+1}|$, if the limit exists.
- Inside the radius the series may be differentiated and integrated term by term; the radius does not change.
- Taylor series: $a_n = \frac{f^{(n)}(a)}{n!}$; the error of $T_n$ is the Lagrange remainder.
- $e^{x}$, $\sin x$, $\cos x$: $R = \infty$; $\frac{1}{1-x}$, $\ln(1+x)$ and $(1+x)^{\alpha}$ for $\alpha \notin \mathbb{N}_0$: $R = 1$.
- With the same series we define $e^{z}$, $\sin z$, $\cos z$ for all $z \in \mathbb{C}$.

## Za izpit

You must be able to state:
- the definition of a power series and of the radius of convergence $R$: absolute convergence for $|x-a| < R$, divergence for $|x-a| > R$, the endpoints separately;
- the Cauchy–Hadamard formula $\frac{1}{R} = \limsup \sqrt[n]{|a_n|}$ and the ratio formula (which holds only if the limit exists);
- the theorem on term-by-term differentiation and integration: the radius stays the same, the sum is infinitely differentiable and $f^{(n)}(a) = n!\,a_n$ (uniqueness of the expansion);
- the Taylor series and the Lagrange remainder with their conditions, and when a function is equal to the sum of its Taylor series (counterexample $e^{-1/x^{2}}$);
- the series for $e^{x}$, $\sin x$, $\cos x$, $\frac{1}{1-x}$, $\ln(1+x)$ and $(1+x)^{\alpha}$ with their radii.

### Task 1

Expand the function $f(x) = \ln\dfrac{1+x}{1-x}$ into a Maclaurin series and determine its radius of convergence. Then, by choosing $x = \frac13$, calculate $\ln 2$ with an error of less than $10^{-4}$. Estimate the error with a geometric series and justify how many terms have to be added.

**Rešitev:**

1. For $|x| < 1$ we have $\ln(1+x) = \sum_{n\ge1} (-1)^{n+1}\dfrac{x^{n}}{n}$. We substitute $-x$: $\ln(1-x) = -\sum_{n\ge1} \dfrac{x^{n}}{n}$.
2. We subtract: $f(x) = \ln(1+x) - \ln(1-x) = \sum_{n\ge1} \big((-1)^{n+1} + 1\big)\dfrac{x^{n}}{n}$. The even terms drop out, the odd ones double: $f(x) = 2\sum_{n=0}^{\infty} \dfrac{x^{2n+1}}{2n+1}$.
3. Radius: both series converge for $|x| < 1$, so $R \ge 1$. At $x = 1$ we get $2\sum \frac{1}{2n+1}$, which diverges, so $R = 1$.
4. From $\dfrac{1+x}{1-x} = 2$ it follows that $1 + x = 2 - 2x$, $x = \frac13$. This point is inside the radius. The terms of the series are $\dfrac{2}{(2n+1)\,3^{2n+1}}$: $\dfrac{2}{3} \approx 0.666667$, $\dfrac{2}{81} \approx 0.024691$, $\dfrac{2}{1215} \approx 0.001646$, $\dfrac{2}{15309} \approx 0.000131$.
5. Estimate of the remainder after $N$ terms ($n = 0, \dots, N-1$): all the terms are positive, so Leibniz's estimate does not apply. In the remainder $\frac{1}{2n+1} \le \frac{1}{2N+1}$, and what is left is a geometric series with ratio $x^{2} = \frac19$:
   $0 < r_N < \dfrac{2}{2N+1}\cdot\dfrac{x^{2N+1}}{1 - x^{2}}$.
6. For $N = 3$: $\dfrac{2}{7}\cdot\dfrac{3^{-7}}{8/9} \approx 0.000147$, which is not yet below $10^{-4}$. For $N = 4$: $\dfrac{2}{9}\cdot\dfrac{3^{-9}}{8/9} \approx 0.000013 < 10^{-4}$. Four terms are needed.
7. The sum of the four terms: $0.666667 + 0.024691 + 0.001646 + 0.000131 = 0.693135$.
8. Answer: $f(x) = 2\sum_{n=0}^{\infty} \dfrac{x^{2n+1}}{2n+1}$, $R = 1$; $\ln 2 \approx 0.693135$ with an error below $1.3 \cdot 10^{-5}$ (the exact value is $0.693147$). The series for $\ln(1+x)$ at $x = 1$ would need about $4 \cdot 10^{4}$ terms for the same accuracy (the error is approximately half of the first omitted term).

### Task 2

Determine all real $x$ for which the series $\displaystyle\sum_{n=1}^{\infty} \frac{(-1)^{n}(x-1)^{n}}{\sqrt{n}\,4^{n}}$ converges. For each endpoint state whether the convergence is absolute or conditional. What is the radius of the series you get by differentiating term by term?

**Rešitev:**

1. The centre is $a = 1$, the coefficients are $a_n = \dfrac{(-1)^{n}}{\sqrt{n}\,4^{n}}$.
2. Cauchy–Hadamard: $\sqrt[n]{|a_n|} = \dfrac{1}{4\,n^{1/(2n)}} \to \dfrac14$, because $n^{1/(2n)} = \sqrt{\sqrt[n]{n}}$ tends to $1$. So $R = 4$. The ratio gives the same: $\left|\dfrac{a_n}{a_{n+1}}\right| = 4\sqrt{\dfrac{n+1}{n}} \to 4$.
3. The series converges absolutely for $|x - 1| < 4$, that is on $(-3, 5)$, and diverges for $|x - 1| > 4$.
4. Endpoint $x = 5$: $(x-1)^{n} = 4^{n}$, we get $\sum \dfrac{(-1)^{n}}{\sqrt{n}}$. The terms $\frac{1}{\sqrt n}$ decrease to $0$, so by Leibniz's test the series converges. The series of absolute values $\sum \frac{1}{\sqrt n}$ diverges (its terms are greater than or equal to the terms of the harmonic series), so the convergence is conditional.
5. Endpoint $x = -3$: $(x-1)^{n} = (-4)^{n}$, we get $\sum \dfrac{(-1)^{n}(-1)^{n}}{\sqrt{n}} = \sum \dfrac{1}{\sqrt{n}}$, which diverges.
6. The term-by-term derivative is $\sum_{n\ge1} \dfrac{(-1)^{n}\,n\,(x-1)^{n-1}}{\sqrt{n}\,4^{n}}$; by the theorem it has the same radius $R = 4$. The behaviour at the endpoints may change: at $x = 5$ the terms of the derivative are $\dfrac{(-1)^{n}\sqrt{n}}{4}$, they do not tend to $0$, so the differentiated series diverges there.
7. Answer: the series converges exactly for $x \in (-3, 5]$; on $(-3, 5)$ absolutely, at $x = 5$ conditionally. The differentiated series has radius $4$.

### Task 3

State Taylor's formula with the Lagrange remainder precisely. Use it to prove that $e^{x} = \sum_{n=0}^{\infty} \dfrac{x^{n}}{n!}$ for every $x \in \mathbb{R}$. Also justify whether every infinitely differentiable function is equal to the sum of its Taylor series in a neighbourhood of the centre.

**Rešitev:**

1. Theorem: if $f$ is $(n+1)$ times differentiable between $a$ and $x$, there exists $\xi$ between $a$ and $x$ such that $f(x) = T_n(x) + \dfrac{f^{(n+1)}(\xi)}{(n+1)!}(x-a)^{n+1}$, where $T_n(x) = \sum_{k=0}^{n} \dfrac{f^{(k)}(a)}{k!}(x-a)^{k}$.
2. For $f(x) = e^{x}$ and $a = 0$ we have $f^{(k)}(x) = e^{x}$ for every $k$, so $f^{(k)}(0) = 1$ and $T_n(x) = \sum_{k=0}^{n} \dfrac{x^{k}}{k!}$.
3. Remainder: $e^{x} - T_n(x) = \dfrac{e^{\xi}}{(n+1)!}x^{n+1}$ for some $\xi$ between $0$ and $x$. Because $\xi \le |x|$ and the exponential function is increasing, we have $e^{\xi} \le e^{|x|}$, so $|e^{x} - T_n(x)| \le e^{|x|}\dfrac{|x|^{n+1}}{(n+1)!}$.
4. For a chosen $x$, $e^{|x|}$ is a constant. The sequence $b_n = \dfrac{|x|^{n}}{n!}$ tends to $0$: we have $\dfrac{b_{n+1}}{b_n} = \dfrac{|x|}{n+1} \le \dfrac12$ for $n + 1 \ge 2|x|$, and from there on the terms are at least halved each time.
5. So the remainder tends to $0$ for every $x \in \mathbb{R}$, and therefore $e^{x} = \lim T_n(x) = \sum_{n=0}^{\infty} \dfrac{x^{n}}{n!}$.
6. The general statement does not hold. Counterexample: $f(x) = e^{-1/x^{2}}$ for $x \neq 0$ and $f(0) = 0$. The function is infinitely differentiable and $f^{(n)}(0) = 0$ for every $n$, so its Maclaurin series is zero and converges everywhere. But $f(x) > 0$ for $x \neq 0$, so $f$ is equal to the sum of the series only at the point $0$.
7. Conclusion: the convergence of the Taylor series is not enough. A function is equal to the sum of its Taylor series exactly at those points where the remainder $f(x) - T_n(x)$ tends to $0$; for $e^{x}$ we proved this, for $e^{-1/x^{2}}$ the remainder is simply $f(x)$ and does not tend to $0$.

## Drugače: Z analogijo

Imagine a microscope focused on one point of the specimen, the centre $a$. At this point you see the value of the function and all its derivatives: these are the data from which you build the Taylor series. The more you magnify (the more terms), the more accurately you see the surroundings.

But the microscope's field of view is round and has an edge: this is the radius of convergence. The edge is set by the nearest “flaw in the specimen”, a point where the function fails. It can be hidden in another plane, like the poles $\pm i$ for $\frac{1}{1+x^{2}}$. You do not see them on the real axis, but they limit the field of view all the same. For $e^{x}$, $\sin x$ and $\cos x$ there are no flaws anywhere, so the field of view is unlimited.

## Drugače: Uporaba v stroki

For a short time after an injection the concentration of a drug decreases almost in a straight line: $c \approx c_0(1 - kt)$. This is the Taylor polynomial of degree $1$, the linear approximation $f(a) + f'(a)(x - a)$. After a longer time, however, the line falls below zero, while the true curve $c_0 e^{-kt}$ only slowly approaches zero. That is why programs that calculate doses do not use one polynomial for all times. They divide the time into short steps, and in each step they use a few terms of the series where the remainder is reliably small.

## Preveri se

? Which of these functions has a Maclaurin series with a **finite** radius of convergence?
- $e^{x}$
~ The series $\sum \frac{x^{n}}{n!}$ converges for every $x$, because $n!$ grows faster than $|x|^{n}$.
- $\sin x$
~ The sine, too, has factorials in the denominators, so $R = \infty$.
- $\cos x$
~ The cosine, like the sine, has $R = \infty$.
+ $\ln(1+x)$
> The series $\sum (-1)^{n+1}\frac{x^{n}}{n}$ has $R = 1$: at $x = -1$ the function $\ln(1+x)$ is not defined.

? What is the radius of convergence of the series $\sum_{n=0}^{\infty} 2^{n} x^{n}$?
- $2$
~ This is the reciprocal of the correct result: $\sqrt[n]{2^{n}} = 2$ is $\frac{1}{R}$, not $R$.
+ $\frac12$
- $1$
~ Radius $1$ belongs to the geometric series $\sum x^{n}$; here the ratio is $2x$.
> The series is geometric with ratio $2x$ and converges for $|2x| < 1$, so $R = \frac12$.

? Why does the Maclaurin series of the function $\frac{1}{1+x^{2}}$ diverge at $x = 2$, although $f(2) = 0.2$?
- Because $f$ is not differentiable at the point $x = 1$.
~ $f$ is differentiable everywhere on $\mathbb{R}$; the trouble is not on the real axis.
+ Because in the complex plane $f$ has poles $\pm i$, which are at a distance of $1$ from the centre, so $R = 1$.
- Because every power series has radius of convergence $1$.
~ The series for $e^{x}$ has $R = \infty$, and the series $\sum 2^{n}x^{n}$ has $R = \frac12$.
> The disc of convergence reaches to the nearest point where the function fails; for $\frac{1}{1+z^{2}}$ these are $\pm i$.

? What is the coefficient of $x^{3}$ in the Maclaurin series of the function $e^{2x}$?
- $8$
~ This is $f'''(0) = 2^{3}$ without division by $3!$: $n!$ has been forgotten.
+ $\frac43$
- $\frac16$
~ Here the factor $2^{3}$ is missing, which the chain rule gives in three derivatives of $e^{2x}$.
- $\frac83$
~ Divided by $3$ instead of by $3! = 6$.
> $a_3 = \frac{f'''(0)}{3!} = \frac{2^{3}}{6} = \frac43$; in full $e^{2x} = \sum \frac{(2x)^{n}}{n!}$ with $R = \infty$.

? A pharmacist estimates the concentration with $c \approx c_0(1 - kt)$ for $c_0 = 100\,\mathrm{mg/L}$, $k = 0.1\,\mathrm{h^{-1}}$ and $t = 1\,\mathrm{h}$ and gets $90\,\mathrm{mg/L}$. What is this estimate like?
- Too high, because the omitted terms always reduce the value.
~ The first omitted term $+\frac{x^{2}}{2}$ is positive, so the true value lies above the estimate.
+ Too low by approximately $0.5\,\mathrm{mg/L}$, because the first omitted term $+\frac{x^{2}}{2}$ is positive.
- Exact, because $kt$ is small.
~ A small $kt$ means a small error, not a zero one: $100 \cdot \frac{0.1^{2}}{2} = 0.5$.
> The exact value is $100\,e^{-0.1} \approx 90.48\,\mathrm{mg/L}$; the linear estimate is too low by approximately $0.48\,\mathrm{mg/L}$.

:::simboli
R | radius of convergence | R = \lim\limits_{n\to\infty}\left\lvert \dfrac{a_n}{a_{n+1}} \right\rvert | | we check the endpoints separately
a_n, a_{n+1} | coefficients of the power series
a | centre of the power series
n | index of the term (degree)
x | variable of the series
f | function (sum of the series) | f(x) = \sum a_n (x-a)^{n}
T_n | Taylor polynomial of degree n
\xi | intermediate point between a and x
q | ratio of the geometric series | | | the series converges for −1 < q < 1
e | Euler's number | | | e ≈ 2{,}718
\varphi | angle by which the arm is raised | | rad
:::
